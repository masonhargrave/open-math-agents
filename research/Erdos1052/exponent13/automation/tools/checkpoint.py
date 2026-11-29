#!/usr/bin/env python3
"""Build, check or restore compiled Lean replay state from immutable binary packs."""
import argparse
from contextlib import contextmanager
import fcntl
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
from zipfile import ZipFile, BadZipFile
import zlib

LIMIT = 10_000_000
SCHEMA = 1
MOD = re.compile(r"[A-Za-z_][A-Za-z0-9_]*\Z")
HASH = re.compile(r"[0-9a-f]{64}\Z")
AUX = (".olean", ".olean.private", ".olean.server", ".ir", ".ilean")
UNSAFE = ("sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler", "error:")


def digest(data):
    return sha256(data).hexdigest()


def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":")).encode()


def insist(condition, explanation):
    if not condition:
        raise ValueError(explanation)


def atomic(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as out:
        tmp = Path(out.name)
        try:
            out.write(data)
            out.flush()
            os.fsync(out.fileno())
        except BaseException:
            tmp.unlink(missing_ok=True)
            raise
    os.replace(tmp, path)


@contextmanager
def lock(path):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("a") as out:
        fcntl.flock(out, fcntl.LOCK_EX)
        yield


def output(command):
    return subprocess.check_output(command, text=True).strip()


def source_info(source, lean, mathlib):
    src = Path(source)
    z = ZipFile(src) if src.is_file() else None
    def read(name):
        insist(not name.startswith("/") and ".." not in Path(name).parts, f"unsafe source path {name}")
        return z.read(name) if z else (src / name).read_bytes()
    try:
        if z:
            insist(z.testzip() is None, "damaged source archive")
        row = json.loads(read("audit/manifest.json"))
        order = read("modules.txt").decode().splitlines()
        mods = row["modules"]
        insist(len(order) == len(set(order)) and set(order) == set(mods), "invalid module order")
        lean_pin = read("lean-toolchain").decode().strip()
        lake_lock = json.loads(read("lake-manifest.json"))
        pine = {item["name"]: item["rev"] for item in lake_lock["packages"]}
        insist(pine["mathlib"] == row["mathlib"], "inconsistent mathlib revision")
        version = output([str(lean), "--version"])
        insist(f"version {row['lean']}," in version and lean_pin.endswith(":v"+row["lean"]), "Lean version mismatch")
        for pkg, rev in pine.items():
            checkout = mathlib / ".lake" / "packages" / pkg
            if pkg == "mathlib" and mathlib.joinpath("Mathlib.lean").exists():
                checkout = mathlib
            insist(output(["git","-C",str(checkout),"rev-parse","HEAD"]) == rev, f"revision mismatch for {pkg}")
        keys = {}
        logs = {}
        for name in order:
            m = mods[name]
            insist(MOD.fullmatch(name) and m["source"] == "src/"+name+".lean", f"unsafe module {name}")
            insist(digest(read(m["source"])) == m["sha256"], f"source hash mismatch: {name}")
            insist(all(dep in keys for dep in m["imports"]), f"invalid dependency order: {name}")
            keys[name] = digest(canonical([version,row["mathlib"],m["sha256"],*[keys[d] for d in m["imports"]]]))
            log = m.get("historical_log")
            if log:
                payload = read(log["file"])
                insist(digest(payload) == log["sha256"] and len(payload) == log["bytes"], f"invalid source log: {name}")
                logs[name] = payload
        pins = {"lean":version,"toolchain":lean_pin,"packages":pine}
        family = digest(canonical([pins,[[n,keys[n]] for n in order]]))
        return mods, order, keys, logs, pins, family
    finally:
        if z:
            z.close()


def has_bad_log(content):
    return any(t.encode() in content for t in UNSAFE)


class Writer:
    """Append immutable packs, retaining stable offsets and old shared payloads."""
    def __init__(self, root, index):
        self.root = root
        self.index = index
        self.buffer = bytearray()
        self.pending = []

    def flush(self):
        if not self.buffer:
            return
        blob = digest(self.buffer)
        target = self.root / "blobs" / (blob+".bin")
        if target.exists():
            insist(target.stat().st_size == len(self.buffer) and digest(target.read_bytes()) == blob,
                   f"corrupt existing blob {blob}")
        else:
            atomic(target, self.buffer)
        self.index["blobs"][blob] = len(self.buffer)
        for part in self.pending:
            part[0] = blob
        self.buffer.clear()
        self.pending.clear()

    def put(self, raw):
        h = digest(raw)
        if h in self.index["files"]:
            return h
        compressed = zlib.compress(raw, 6)
        parts = []
        pos = 0
        while pos < len(compressed):
            take = min(len(compressed)-pos, LIMIT-len(self.buffer))
            chunk = [None, len(self.buffer), take]
            parts.append(chunk)
            self.pending.append(chunk)
            self.buffer.extend(compressed[pos:pos+take])
            pos += take
            if len(self.buffer)==LIMIT:
                self.flush()
        self.index["files"][h] = {"bytes":len(raw),"crc32":zlib.crc32(raw),"parts":parts}
        return h


def get_index(cache, family, pins):
    path = cache / "index.json"
    if path.exists():
        index = json.loads(path.read_bytes())
        insist(index["schema"] == SCHEMA and index["identity"] == family and index["pins"] == pins,
               "existing cache is from a different source or toolchain; use a new cache directory")
        return index
    return {"schema":SCHEMA,"identity":family,"pins":pins,"modules":{},"order":[],"blobs":{},"files":{}}


def check_products(name, products):
    insist(MOD.fullmatch(name) and name+".olean" in products, f"missing principal object: {name}")
    allowed={name+suffix for suffix in AUX}
    insist(set(products)<=allowed and all(HASH.fullmatch(h) for h in products.values()), f"invalid product name or hash: {name}")


def verified_state(state, name, key):
    if not state:
        return None
    stamp = state / "stamps" / (name+".json")
    if not stamp.exists():
        return None
    info = json.loads(stamp.read_bytes())
    if info.get("key") != key:
        return None
    products = info["products"]
    check_products(name, products)
    contents = {f:(state / "objects" / f).read_bytes() for f in products}
    insist(all(digest(b)==products[f] for f,b in contents.items()), f"changed replay products: {name}")
    log = (state / "logs" / (name+".log")).read_bytes()
    insist(not has_bad_log(log), f"failed replay log: {name}")
    return contents, log, "replay-stamp"


# Pinned here because these original workers predate replay-state stamps.
# Future portable workers use verified_state instead.
LAUNCHER_SHA = "df25bbb58fcac98c0a77786d075d86831355936ea3411fac7020835fa6a6db30"
WORKERS = {"parallel.py":"beea6bd5b1cbd83776bdf2e311ec8e6cf85519992844f15f3a4732bf8d2c0bfa",
           "replay.py":"aa4334af5268cde0d081627f3936119eeed77421ae11d48e3e8351a072452ba7"}
PASS = re.compile(r"PASS ([1-9][0-9]*)/148 ([A-Za-z_][A-Za-z0-9_]*) ([0-9]+(?:\.[0-9]+)?)s\Z")


def classifier_sources(mods):
    return {n:m["sha256"] for n,m in mods.items() if m["snapshot_result"].startswith("classifier replay")}


def live_receipts(args, mods, roots):
    folder=args.live_classifier
    if not folder:
        return {}, {}
    folder=folder.resolve()
    inputs=classifier_sources(mods)
    insist(len(inputs)==148 and json.loads((folder/"input-manifest.json").read_bytes())==inputs,
           "live classifier input manifest differs from the 148 frozen source hashes")
    frozen=digest(canonical(inputs))
    for n,h in inputs.items():
        insist(digest((folder/(n+".lean")).read_bytes())==h, f"live classifier source mismatch: {n}")
    insist(digest((folder.parent/"check.sh").read_bytes())==LAUNCHER_SHA,"live Lean launcher changed")
    pinned=folder.parents[2]/"resume/lean-4.33.1-linux/bin/lean"
    insist(pinned.samefile(args.lean),"live worker binary differs from the validated compiler")
    # Four external imports are resolved by the original configured path order.
    external={d for n in inputs for d in mods[n]["imports"] if d not in inputs}
    for dep in external:
        expected=mods[dep]["historical_object_sha256"]
        file=next((root/(dep+".olean") for root in roots if (root/(dep+".olean")).is_file()),None)
        insist(file and digest(file.read_bytes())==expected, f"live external import differs: {dep}")
    good=set((folder/"replay-good.txt").read_text().splitlines())
    insist(good<=inputs.keys() and all(set(mods[n]["imports"]).intersection(inputs)<=good for n in good),
           "live completion list is not closed under classifier imports")
    found={}
    for script,wsha in WORKERS.items():
        insist(digest((folder/script).read_bytes())==wsha,f"live worker changed: {script}")
        logfile=folder/(Path(script).stem+".log")
        if not logfile.exists():
            continue
        for line in logfile.read_text().splitlines():
            match=PASS.fullmatch(line)
            if match and int(match[1])<=148 and match[2] in good:
                found[match[2]]={"worker":script,"worker_sha256":wsha,"launcher_sha256":LAUNCHER_SHA,
                                 "source_manifest_sha256":frozen,"pass_line":line}
    return found,inputs


def compiler_outputs(folder,name):
    source=folder/(name+".lean"); obj=folder/(name+".olean"); log=folder/(name+".log")
    paths=[source,obj,log]
    def stat():
        return [(p.stat().st_size,p.stat().st_mtime_ns) for p in paths]
    before=stat()
    insist(before[1][0]>0 and before[0][1]<=before[1][1],f"unusable worker object: {name}")
    payload=obj.read_bytes(); stdout=log.read_bytes()
    insist(before==stat() and not has_bad_log(stdout),f"worker output changed during snapshot: {name}")
    return {name+".olean":payload},stdout,"classifier-worker"


def build(args, data):
    mods, order, keys, logs, pins, family = data
    roots = list(args.object_root or [])
    if args.inventory:
        from importlib.util import spec_from_file_location, module_from_spec
        spec=spec_from_file_location("workspace_replay_inventory",args.inventory)
        local=module_from_spec(spec)
        spec.loader.exec_module(local)
        roots += local.paths
    live,live_inputs=live_receipts(args,mods,roots)
    cache=args.cache.resolve()
    with lock(cache / ".build.lock"):
        index = get_index(cache,family,pins)
        verify(cache,index,data,check_payload=True)
        w=Writer(cache,index)
        original=len(index["modules"])
        reasons={}
        for n in order:
            if n in index["modules"]:
                continue
            row=mods[n]
            result=verified_state(args.state,n,keys[n])
            if result is None and n in live:
                result=compiler_outputs(args.live_classifier,n)
            if result is None:
                ok=row["snapshot_result"] in {"compiled object recorded","classifier replay passed"}
                if not ok or not row.get("historical_object_sha256") or n not in logs:
                    reasons[n]="no exact certified source/object/log triple"
                    continue
                expected=row["historical_object_sha256"]
                raw=None
                for root in roots:
                    f=root/(n+".olean")
                    if f.is_file():
                        possible=f.read_bytes()
                        if digest(possible)==expected:
                            raw=possible
                            break
                if raw is None:
                    reasons[n]="recorded object unavailable"
                    continue
                if any((root/(n+s)).is_file() for s in AUX[1:]):
                    reasons[n]="separate auxiliary products require a replay stamp"
                    continue
                log=logs[n]
                insist(not has_bad_log(log),f"invalid historical log: {n}")
                result=({n+".olean":raw},log,"archived-compiler-receipt")
            objects,log,provenance=result
            products={f:w.put(raw) for f,raw in sorted(objects.items())}
            index["modules"][n]={"key":keys[n],"source":row["sha256"],"products":products,
                                 "log":w.put(log),"receipt":provenance}
            if provenance=="classifier-worker":
                index["modules"][n]["worker_receipt"]=live[n]
        w.flush()
        index["order"]=[n for n in order if n in index["modules"]]
        verify(cache,index,data,check_payload=True)
        encoded=canonical(index)+b"\n"
        atomic(cache/"index.json",encoded)
        if args.report:
            atomic(args.report,canonical({"new":len(index["modules"])-original,"skipped":reasons})+b"\n")
        print(f"{len(index['order'])}/{len(order)} cached modules, {len(index['order'])-original} added, "
              f"{len(index['blobs'])} immutable blobs, {sum(index['blobs'].values())} compressed bytes")
        print("index sha256",digest(encoded))


class Reader:
    def __init__(self, cache, index):
        self.cache=cache
        self.index=index
        self.last=None
        self.blob=None

    def read(self, h):
        info=self.index["files"][h]
        dec=zlib.decompressobj()
        raw=bytearray()
        for token,start,length in info["parts"]:
            if self.last!=token:
                self.blob=(self.cache/"blobs"/(token+".bin")).read_bytes()
                insist(len(self.blob)==self.index["blobs"][token] and digest(self.blob)==token,
                       f"bad or truncated blob {token}")
                self.last=token
            insist(0<=start and 0<length and start+length<=len(self.blob),"invalid blob slice")
            raw.extend(dec.decompress(self.blob[start:start+length],info["bytes"]+1-len(raw)))
            insist(len(raw)<=info["bytes"] and not dec.unconsumed_tail,"oversize decompressed file")
        raw.extend(dec.flush())
        insist(dec.eof and not dec.unused_data and len(raw)==info["bytes"] and
               zlib.crc32(raw)==info["crc32"] and digest(raw)==h,"bad file CRC, size or SHA256: "+h)
        return raw


def verify(cache,index,data,check_payload):
    mods,order,keys,logs,pins,family=data
    insist(index["schema"]==SCHEMA and index["identity"]==family and index["pins"]==pins,"incompatible index")
    names=index["modules"]
    insist(set(names)<=set(mods) and index["order"]==[n for n in order if n in names],"incorrect cache dependency order")
    for b,size in index["blobs"].items():
        insist(HASH.fullmatch(b) and 0<size<=LIMIT and (cache/"blobs"/(b+".bin")).stat().st_size==size,"invalid blob or size")
    used=set()
    for n in index["order"]:
        r=names[n]
        insist(r["key"]==keys[n] and r["source"]==mods[n]["sha256"],"source or dependency identity mismatch: "+n)
        check_products(n,r["products"])
        insist(r["receipt"] in {"replay-stamp","archived-compiler-receipt","classifier-worker"} and HASH.fullmatch(r["log"]),f"invalid receipt: {n}")
        if r["receipt"]=="classifier-worker":
            detail=r["worker_receipt"]
            line=PASS.fullmatch(detail["pass_line"])
            inputs=classifier_sources(mods)
            insist(n in inputs and line and line[2]==n and int(line[1])<=len(inputs)
                   and detail["launcher_sha256"]==LAUNCHER_SHA
                   and detail["worker_sha256"]==WORKERS.get(detail["worker"])
                   and detail["source_manifest_sha256"]==digest(canonical(inputs)),f"invalid worker receipt: {n}")
        if r["receipt"]=="archived-compiler-receipt" and mods[n].get("historical_object_sha256"):
            insist(r["products"][n+".olean"]==mods[n]["historical_object_sha256"],"historical object differs: "+n)
            if n in logs:
                insist(r["log"]==digest(logs[n]), "historical log differs: "+n)
        used.update(r["products"].values());used.add(r["log"])
    insist(used==set(index["files"]),"missing or unused file descriptors")
    referenced=set()
    for h,info in index["files"].items():
        insist(HASH.fullmatch(h) and 0<=info["bytes"] and info["parts"],"invalid file descriptor")
        for b,pos,length in info["parts"]:
            insist(b in index["blobs"] and 0<=pos and length>0 and pos+length<=index["blobs"][b], "bad part descriptor")
            referenced.add(b)
    insist(referenced==set(index["blobs"]), "unused blob")
    if check_payload:
        reader=Reader(cache,index)
        for h in sorted(index["files"], key=lambda value: index["files"][value]["parts"][0][:2]):
            reader.read(h)


def restore(args,data,index):
    check_payload=True
    verify(args.cache,index,data,check_payload)
    if args.command=="verify":
        print(f"Verified all {len(index['order'])} modules and {len(index['blobs'])} binary blobs.")
        return
    mods,order,keys,_,_,_=data
    wanted=set()
    def add(n):
        insist(n in mods,"unknown target "+n)
        if n not in wanted:
            wanted.add(n)
            for dep in mods[n]["imports"]:
                add(dep)
    for n in args.target or order:
        add(n)
    destination=args.destination.resolve()
    insist(destination.is_dir() and (destination/"src").is_dir(), "extract the matching source archive into --destination first")
    dest=source_info(destination,args.lean,args.mathlib_root)
    insist(dest[-1]==data[-1],"destination sources do not match the checkpoint")
    state=destination / "replay-state"
    with lock(state/"lock"):
        reader=Reader(args.cache,index)
        count=0
        for n in index["order"]:
            if n not in wanted:
                continue
            r=index["modules"][n]
            try:
                existing=verified_state(state,n,keys[n])
            except (OSError,ValueError,KeyError):
                existing=None
            if existing is not None:
                continue
            log=reader.read(r["log"])
            insist(not has_bad_log(log),"invalid compiler log: "+n)
            for f,h in r["products"].items():
                atomic(state/"objects"/f,reader.read(h))
            atomic(state/"logs"/(n+".log"),log)
            atomic(state/"stamps"/(n+".json"),canonical({"key":keys[n],"products":r["products"]})+b"\n")
            count+=1
        missing=[n for n in order if n in wanted and n not in index["modules"] and not verified_state(state,n,keys[n])]
        print(f"Restored {count} modules. {len(missing)} requested prerequisites require source replay.")
        if missing:
            print("First required source rebuild:",missing[0])


def main():
    p=argparse.ArgumentParser(description=__doc__)
    sub=p.add_subparsers(dest="command",required=True)
    for command in ("build","verify","restore"):
        q=sub.add_parser(command)
        q.add_argument("--source",required=True,type=Path,help="source archive or extracted source directory")
        q.add_argument("--cache",required=True,type=Path)
        q.add_argument("--lean",required=True,type=Path)
        q.add_argument("--mathlib-root",required=True,type=Path)
        if command=="build":
            q.add_argument("--live-classifier",type=Path,help="original high-even classifier directory with pinned PASS receipts")
            q.add_argument("--inventory",type=Path,help="trusted local resolver defining a paths list")
            q.add_argument("--object-root",type=Path,action="append",help="local historical object directory")
            q.add_argument("--state",type=Path,help="existing replay-state with dependency-aware stamps")
            q.add_argument("--report",type=Path)
        if command!="build":
            q.add_argument("--index-sha256",help="require this exact SHA-256 of index.json")
        if command=="restore":
            q.add_argument("--destination",required=True,type=Path,help="extraction which will receive replay-state/")
            q.add_argument("--target",action="append")
    args=p.parse_args()
    data=source_info(args.source,args.lean,args.mathlib_root)
    if args.command=="build":
        build(args,data)
    else:
        raw_index=(args.cache/"index.json").read_bytes()
        insist(not args.index_sha256 or digest(raw_index)==args.index_sha256,"index SHA-256 does not match the requested snapshot")
        index=json.loads(raw_index)
        restore(args,data,index)


if __name__=="__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, subprocess.CalledProcessError, RuntimeError, zlib.error, BadZipFile) as exc:
        print(f"checkpoint: {exc}",file=sys.stderr)
        sys.exit(1)
