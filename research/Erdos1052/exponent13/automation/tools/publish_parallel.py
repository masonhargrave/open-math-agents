#!/usr/bin/env python3
"""Durably publish a frozen batch of verified high-even receipts, then reconcile its index."""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import time
from urllib.parse import quote
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

FAMILY = 'high-even'
INDEX = FAMILY + '/cache/index.json'
SMALL = 2_000_000
EVIDENCE_PART = 8_000_000


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def hardlink_or_copy(src, dst):
    dst.parent.mkdir(parents=True, exist_ok=True)
    try:
        os.link(src, dst)
    except OSError:
        shutil.copy2(src, dst)


def freeze_evidence(folder, target):
    entries = sorted(folder.rglob('*'))
    if any(p.is_symlink() for p in entries):
        raise ValueError('Evidence contains a symbolic link')
    rows = []
    with ZipFile(target, 'w') as archive:
        for path in entries:
            if not path.is_file():
                continue
            name = path.relative_to(folder).as_posix()
            if name.split('/')[0].startswith('.'):
                raise ValueError('Unexpected hidden input in explicit evidence directory: '+name)
            raw = path.read_bytes()
            info = ZipInfo(name,(1980,1,1,0,0,0))
            info.external_attr = 0o100644 << 16
            archive.writestr(info,raw,compress_type=ZIP_DEFLATED,compresslevel=4)
            rows.append({'file':name,'bytes':len(raw),'sha256':sha256(raw)})
    if not rows:
        raise ValueError('Evidence directory is empty')
    return rows


def contents(fs, name, at):
    obj = fs.api(fs.API+'/contents/'+quote(fs.ROOT+'/'+name,safe='/')+'?ref='+at)
    data = base64.b64decode(obj.get('content') or '')
    if fs.git_hash(data) != obj['sha']:
        blob = fs.api(fs.API+'/git/blobs/'+obj['sha'])
        data = base64.b64decode(blob['content'])
    if fs.git_hash(data) != obj['sha']:
        raise ValueError('GitHub readback differs for '+name)
    return data


def commit_files(fs, base, files, message):
    """Expected-head atomic commit for small payloads; caller handles branch changes."""
    query = 'mutation($input:CreateCommitOnBranchInput!){createCommitOnBranch(input:$input){commit{oid}}}'
    additions = [{'path':fs.ROOT+'/'+name,'contents':base64.b64encode(raw).decode()} for name, raw in files.items()]
    args = {'branch':{'repositoryNameWithOwner':fs.REPO,'branchName':fs.BRANCH},
            'expectedHeadOid':base,'message':{'headline':message},'fileChanges':{'additions':additions}}
    try:
        response = fs.api('graphql', {'query':query,'variables':{'input':args}})
        if response.get('errors'):
            raise RuntimeError('GitHub GraphQL errors: '+json.dumps(response['errors']))
        return response['data']['createCommitOnBranch']['commit']['oid']
    except (RuntimeError, KeyError, TypeError, OSError, TimeoutError, subprocess.TimeoutExpired) as error:
        # A server can commit and then return an error, including an opaque GraphQL failure.
        try:
            head,_ = fs.head()
            written = fs.inventory(head)
        except Exception as read_error:
            raise RuntimeError(f'GitHub commit error: {error}; readback failed: {read_error}') from error
        if all(written.get(name) == fs.git_hash(raw) for name,raw in files.items()):
            return head
        if head != base:
            raise RuntimeError(f'Concurrent owner-branch change after GitHub response: {error}') from error
        raise UnchangedHeadError(f'GitHub left head {head} unchanged; intended files absent or different: {error}') from error


class UnchangedHeadError(RuntimeError):
    pass


def retryable(error):
    if isinstance(error,UnchangedHeadError):
        return False
    return any(word in str(error).lower() for word in ('expected branch','concurrent','changed since','http 409','not a fast forward'))


def archive(fs, files, tmp, message, source_git_sha):
    """Files are immutable, so matching copies are reusable and mismatches are errors."""
    stage = tmp/'archive-stage'
    for _ in range(8):
        base,_ = fs.head()
        remote = fs.inventory(base)
        if remote.get(FAMILY+'/sources.zip') != source_git_sha:
            raise ValueError('Source archive differs from the pinned fork snapshot')
        changes = {}
        for name, path in files.items():
            raw = path.read_bytes()
            old = remote.get(name)
            if old is None:
                changes[name] = raw
            elif old != fs.git_hash(raw):
                raise ValueError('Immutable fork path has different contents: '+name)
        if not changes:
            return base
        if sum(map(len,changes.values())) > SMALL:
            for name, raw in changes.items():
                fs.atomic_write(stage/name,raw)
            result,_ = fs.publish(stage,message,expected={name:None for name in changes})
            return result
        try:
            return commit_files(fs,base,changes,message)
        except RuntimeError as e:
            if not retryable(e):
                raise
    raise RuntimeError('Concurrent changes prevented archival; retry the same frozen inputs')


def same_record(current, incoming):
    return (current['identity'] == incoming['identity'] and current['pins'] == incoming['pins']
            and all(incoming['modules'].get(n) == row for n,row in current['modules'].items()))


def publish(a,fs,ck,official_merge):
    if fs.api('user')['login'] != fs.OWNER:
        raise ValueError('Owner GitHub identity required')
    a.work.mkdir(parents=True,exist_ok=True)
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix='publish-',dir=a.work) as scratch:
        tmp = Path(scratch)
        frozen = tmp/'frozen'
        (frozen/'blobs').mkdir(parents=True)
        raw_index = (a.cache/'index.json').read_bytes()
        idx = json.loads(raw_index)
        (frozen/'index.json').write_bytes(raw_index)
        snapshot = sha256(raw_index)
        for blob in idx['blobs']:
            if not re.fullmatch(r'[0-9a-f]{64}',blob):
                raise ValueError('Invalid pack identifier')
            name = blob+'.bin'
            hardlink_or_copy(a.cache/'blobs'/name,frozen/'blobs'/name)
        data = ck.source_info(a.source,a.lean,a.mathlib_root)
        ck.verify(frozen,idx,data,check_payload=True)
        elapsed_verify = time.monotonic()-started
        bundle = tmp/'evidence.zip'
        entries = freeze_evidence(a.evidence,bundle)
        archive_id = sha256(bundle.read_bytes())
        prefix = FAMILY+'/receipts/'+a.run_id+'/'+snapshot+'/'+archive_id+'/'
        files = {FAMILY+'/snapshots/'+snapshot+'.json':frozen/'index.json'}
        for blob in idx['blobs']:
            files[FAMILY+'/cache/blobs/'+blob+'.bin'] = frozen/'blobs'/(blob+'.bin')
        parts = []
        with bundle.open('rb') as stream:
            while chunk := stream.read(EVIDENCE_PART):
                name = 'evidence.zip' if bundle.stat().st_size <= EVIDENCE_PART else 'evidence.zip.part%04d'%len(parts)
                part = tmp/name
                if part != bundle:
                    part.write_bytes(chunk)
                files[prefix+name] = part
                parts.append({'file':name,'sha256':sha256(chunk),'bytes':len(chunk)})
        receipt = {'run':a.run_id,'source_sha256':sha256(a.source.read_bytes()),'index_sha256':snapshot,
                   'module_count':len(idx['modules']),'archive_sha256':archive_id,'parts':parts,'files':entries}
        receipt_file = tmp/'receipt.json'
        receipt_file.write_text(json.dumps(receipt,sort_keys=True,indent=2)+'\n')
        files[prefix+'receipt.json'] = receipt_file
        t = time.monotonic()
        archived = archive(fs,files,tmp,'Archive verified high-even batch '+a.run_id,fs.git_hash(a.source.read_bytes()))
        recorded = fs.inventory(archived)
        for name, path in files.items():
            if recorded.get(name) != fs.git_hash(path.read_bytes()):
                raise ValueError('Immutable research object missing from readback: '+name)
        archive_time = time.monotonic()-t
        # This receipt is sufficient to recover an interrupted merge from any workspace.
        print(json.dumps({'stage':'durable','commit':archived,'snapshot':snapshot,'receipt':prefix+'receipt.json',
                          'verified_seconds':elapsed_verify,'archive_seconds':archive_time}),flush=True)
        t = time.monotonic()
        previous_input=None
        previous_union=None
        for _ in range(8):
            base,_ = fs.head()
            current_raw = contents(fs,INDEX,base)
            current = json.loads(current_raw)
            if current_raw == raw_index or same_record(idx,current):
                final = base
                break
            changes={INDEX:raw_index}
            if not same_record(current,idx):
                import warm_reconcile
                config=warm_reconcile.configuration(a)
                if config is None:
                    final,_ = official_merge(FAMILY,frozen,a.source,a.mathlib_root,a.lean,tmp/'merge')
                    break
                if previous_input==current_raw and previous_union is not None:
                    if fs.inventory(base).get(FAMILY+'/sources.zip')!=fs.git_hash(a.source.read_bytes()):
                        raise ValueError('Source archive changed during a canonical-head retry')
                    combined=previous_union
                    print(json.dumps({'stage':'reuse_warm_union','canonical_input':base,
                                      'identical_index_sha256':sha256(current_raw),'union_index_sha256':sha256(combined)}),flush=True)
                else:
                    combined=warm_reconcile.union(a,fs,ck,sys.modules[__name__],base,current_raw,frozen,config)
                    previous_input=current_raw
                    previous_union=combined
                changes={INDEX:combined,FAMILY+'/snapshots/'+sha256(combined)+'.json':combined}
            try:
                final = commit_files(fs,base,changes,'Advance high-even verified batch '+a.run_id)
                break
            except RuntimeError as e:
                if not retryable(e):
                    raise
        else:
            raise RuntimeError('Verified fork receipt saved. Canonical branch remained busy; retry its snapshot.')
        result = json.loads(contents(fs,INDEX,final))
        if any(n not in result['modules'] or result['modules'][n]['key'] != v['key'] for n,v in idx['modules'].items()):
            raise ValueError('Canonical readback omitted a verified module')
        if contents(fs,prefix+'receipt.json',archived) != receipt_file.read_bytes():
            raise ValueError('Immutable receipt readback differs')
        print(json.dumps({'stage':'canonical','commit':final,'modules':len(result['modules']),
                          'merge_seconds':time.monotonic()-t,'total_seconds':time.monotonic()-started}),flush=True)
        return final


def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('cache','source','mathlib-root','lean','evidence','work'):
        p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--run-id',required=True)
    p.add_argument('--publication-cache',type=Path,help='Persistent, content-verified immutable pack mirror')
    p.add_argument('--seed-cache',type=Path,action='append',default=[],help='Optional local cache to seed missing mirror packs')
    p.add_argument('--tools',type=Path,help='Directory containing the pinned automation Python tools')
    a=p.parse_args()
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9._-]{0,127}',a.run_id):
        p.error('Invalid run ID')
    for key in ('cache','source','mathlib_root','lean','evidence','work'):
        setattr(a,key,getattr(a,key).resolve())
    opts=[a.tools] if a.tools else [Path(__file__).parent,Path(__file__).resolve().parents[1]/'tools',
        a.source.parent.parent/'tools',Path.cwd()/'tools']
    tools=next((v for v in opts if v and (v/'merge_to_fork.py').is_file()),None)
    if tools is None:
        p.error('Provide --tools pointing to the current owner-fork automation/tools directory')
    sys.path.insert(0,str(tools.resolve()))
    import checkpoint
    import fork_sync
    from merge_to_fork import reconcile
    publish(a,fork_sync,checkpoint,reconcile)

if __name__=='__main__':
    main()
