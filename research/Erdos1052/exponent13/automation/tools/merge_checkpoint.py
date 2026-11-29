#!/usr/bin/env python3
"""Append validated receipts from another copy of the same Lean checkpoint."""
import argparse
import json
import sys
from pathlib import Path
from checkpoint import atomic, canonical, digest, insist, lock, source_info, verify


def read_index(folder, expected):
    raw = (folder / 'index.json').read_bytes()
    if expected:
        insist(digest(raw) == expected, f'unexpected index SHA-256 in {folder}')
    return json.loads(raw)


def merge(args):
    primary = args.cache.resolve()
    incoming = args.incoming.resolve()
    insist(primary != incoming, 'primary and incoming caches must differ')
    data = source_info(args.source, args.lean, args.mathlib_root)
    order = data[1]
    # Published blobs are immutable after an index commits to them. An atomic index read
    # freezes the donor snapshot, even when a different worker subsequently advances it.
    donor = read_index(incoming, args.incoming_sha256)
    verify(incoming, donor, data, check_payload=True)
    with lock(primary / '.build.lock'):
        current = read_index(primary, args.index_sha256)
        verify(primary, current, data, check_payload=True)
        added = []
        retained = []
        added_blobs = set()
        for name in donor['order']:
            src = donor['modules'][name]
            if name in current['modules']:
                original = current['modules'][name]
                if (src['products'], src['log']) != (original['products'], original['log']):
                    retained.append(name)
                continue
            current['modules'][name] = src
            added.append(name)
            for file in [*src['products'].values(), src['log']]:
                if file in current['files']:
                    continue
                desc = donor['files'][file]
                current['files'][file] = desc
                for blob, _, _ in desc['parts']:
                    if blob in current['blobs']:
                        continue
                    payload = (incoming / 'blobs' / (blob + '.bin')).read_bytes()
                    insist(digest(payload) == blob, 'incoming pack changed: ' + blob)
                    output = primary / 'blobs' / (blob + '.bin')
                    if output.exists():
                        insist(digest(output.read_bytes()) == blob, 'damaged orphan pack: ' + blob)
                    else:
                        atomic(output, payload)
                    current['blobs'][blob] = len(payload)
                    added_blobs.add(blob)
        current['order'] = [n for n in order if n in current['modules']]
        verify(primary, current, data, check_payload=True)
        encoded = canonical(current) + b'\n'
        if added:
            atomic(primary / 'index.json', encoded)
        print(json.dumps({'added_modules': added, 'added_blobs': sorted(added_blobs),
                          'retained_primary_outputs_on_overlap': retained,
                          'total_modules': len(current['order']),
                          'index_sha256': digest((primary / 'index.json').read_bytes())}, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache', required=True, type=Path, help='latest primary cache to advance')
    parser.add_argument('--incoming', required=True, type=Path, help='validated additive snapshot')
    parser.add_argument('--source', required=True, type=Path)
    parser.add_argument('--lean', required=True, type=Path)
    parser.add_argument('--mathlib-root', required=True, type=Path)
    parser.add_argument('--index-sha256', help='expected primary index digest immediately before merge')
    parser.add_argument('--incoming-sha256', help='expected incoming snapshot digest')
    try:
        merge(parser.parse_args())
    except (OSError, ValueError, KeyError, TypeError, RuntimeError) as exc:
        print('Checkpoint merge failed:', exc, file=sys.stderr)
        sys.exit(1)
