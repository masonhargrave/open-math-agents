# Portable compiled checkpoint for the high-even 383 replay

The published checkpoint has two parts. HighEven383Resume.zip contains every local Lean source in dependency order. The cache directory contains index.json and immutable binary packs under blobs/. The index SHA-256 reported by the publisher pins a particular snapshot. Matching it before reuse also rejects a rollback to an older valid snapshot.

## Restore on another machine

Install the Lean toolchain named in the source archive. Extract the source archive into a fresh directory, then install its locked Lake dependencies and mathlib build cache as described in its README. Obtain the cache index and all of its named blobs from the same published revision. Set PROOF to the extracted directory, CACHE to the cache directory and PINNED_PROJECT to a Lake checkout with the pinned dependencies installed.

```sh
LEAN_BIN=$(cd "$PINNED_PROJECT" && lake env which lean)
python3 checkpoint.py verify --source "$PROOF" --cache "$CACHE" \
    --lean "$LEAN_BIN" --mathlib-root "$PINNED_PROJECT" --index-sha256 "$INDEX_SHA256"
python3 checkpoint.py restore --source "$PROOF" --destination "$PROOF" --cache "$CACHE" \
    --lean "$LEAN_BIN" --mathlib-root "$PINNED_PROJECT" --index-sha256 "$INDEX_SHA256"
python3 "$PROOF/replay.py" --mathlib-root "$PINNED_PROJECT" --object-audit
```

Restore checks every pack checksum, compressed slice, output length, CRC32 and individual file SHA-256 before it changes replay state. It checks the entire source DAG, full Lean version and architecture, all nine pinned dependency commits and the source identities at the destination. It restores existing receipts in prerequisite order under the replay lock. Missing prerequisites are compiled from the archive before their dependents are used. Add `--target NumericHigh45` to restore and replay to reproduce the small independent proof test. Use `EvenSharp383Final` or the archive's default targets for the research replay.

A module stamp includes its source hash indirectly through its key, the full Lean version, Mathlib commit and ordered recursive dependency keys. Every product and the exact original compiler log are content-addressed in the external index, including legitimate zero-byte logs. On interruption, the replayer only reuses the stamp written after all corresponding files. The builder reads existing stamped products, rejects a bad product or a failed log, and can capture new portable replay work using only the extracted source and replay-state.

## Capture progress from a portable run

First fetch the latest published index and its blobs into the writable cache. Then run

```sh
python3 checkpoint.py build --source "$PROOF" --cache "$CACHE" \
    --state "$PROOF/replay-state" --lean "$LEAN_BIN" --mathlib-root "$PINNED_PROJECT"
```

With the same source/toolchain identity, the builder merges receipts into the old index, retaining every old module and blob. It checks cached bytes again, writes new packs, then atomically replaces index.json. A publisher must compare the remote index immediately before updating the upstream branch and retry a concurrent advancement using a merged snapshot. A missing local index does not itself prove the remote cache is empty. The builder reports the resulting index SHA-256, module count and new modules. Unavailable and stale objects are deliberate omissions and will be replayed from source.

The index stores stable raw-file SHA-256 identities. Files are individually compressed with zlib and occupy one or more slices in packs named by their SHA-256. Every pack is at most 10,000,000 bytes. Reusing an existing cache preserves previously published packs byte-for-byte. Adding a new receipt only requires its previously unseen file payloads and the new index.

## Capture from the original legacy worker

The original workspace additionally supports `--inventory ../high-even-support/resume_inventory.py` to look up archive-attested historical object bytes. Add `--live-classifier ../high-even-support/sharp383` to ingest completions after the source archive was frozen. The importer matches the 148 inputs, the compiler and checker launch scripts, the four external import objects, the worker PASS line, completion list, stable emitted object and exact compiler log. The portable replay-state path does not require either original workspace option.

The tool uses exit 0 for a successful build, verification or restore, exit 1 for invalid data or an incompatible environment, and exit 2 for invalid command-line usage. The smoke test changes one byte in a disposable copy to verify rejection, repairs a damaged restored object and rechecks a theorem in an extraction with only the restored local objects on its Lean path.
