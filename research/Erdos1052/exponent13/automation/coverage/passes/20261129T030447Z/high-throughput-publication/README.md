# Publishing a high-even verification batch

Run the publisher against a fully checked local cache and the source archive pinned to Mason's research fork. It reads the index once, freezes that index with its immutable packs, checks the source and dependency identities, and validates every stored product and compiler receipt using the project's checkpoint verifier. The supplied evidence directory should contain the raw compiler logs, kernel output and per-module timing or verification records for the completed batch.

    python3 publish_parallel.py \
        --cache /absolute/path/to/verified/cache \
        --source /absolute/path/to/high-even/sources.zip \
        --mathlib-root /absolute/path/to/formal-conjectures \
        --lean /absolute/path/to/bin/lean \
        --evidence /absolute/path/to/batch-evidence \
        --work /absolute/path/to/publication-work \
        --run-id 20261129T034000Z-high-even \
        --tools /absolute/path/to/automation/tools

The first JSON record reports a durable commit and immutable receipt path. That commit includes the SHA-256-named snapshot, every referenced pack, and a deterministic compressed evidence archive. The publisher rereads their Git object IDs. Evidence larger than eight million bytes is split into consecutive parts. The receipt records their order and SHA-256 digests and the digest of every uncompressed evidence file.

The second JSON record reports the canonical index commit and module count after readback. If the donor is an exact superset, a single expected-head commit advances the canonical index. If the canonical state already contains every donor record, the canonical write is skipped. A divergent canonical index goes through the existing merge_to_fork.reconcile and merge_checkpoint payload validation. An unrelated branch update triggers another compare-and-swap attempt. All canonical readbacks must contain each incoming module with the same source/dependency key. Timings distinguish validation, immutable archival and canonical reconciliation.

After an interruption between the two records, restore the saved high-even/snapshots/<sha256>.json as index.json plus its corresponding high-even/cache/blobs files. Re-run the publisher with the same evidence and run ID, or perform the official merge_to_fork.py --branch high-even workflow on that restored cache. Reusing the same inputs is idempotent.

The race test constructs two incomparable 311-module snapshots from authentic high-even inputs with a common 310-module base. It injects an unrelated concurrent leaf during the first attempt to advance the canonical index. The official merge and payload verifier recover both leaves and produce 312 modules. Repeating the same archive creates zero writes. The fixture uses a local fork adapter and performs no Lean compilations. The live smoke uses the already saved 091C03 result and records actual GitHub timings in live-smoke.log.

In the preceding high-even 091C03 run the publication log spanned 53.355 seconds and the restoration/checking log spanned 40.222 seconds. Separately recorded joint-47 module publication times are given in publication-timings.json. Those are elapsed invocation times measured from log creation to its final write, covering validation and readback as applicable. The new single-commit batch path reduces the number of canonical write round trips. End-to-end speedup depends on batch size, payload volume, concurrent changes and GitHub latency.


The live smoke at commit 0f524ffdc655f6c11ca34c17899daf7e43cf24df confirmed a canonical state of 312 modules. It added the immutable publication evidence and preserved the existing canonical index. Source and payload validation took 2.24 seconds, archival plus blob-ID readback took 24.32 seconds, and the canonical check and receipt readback took 13.77 seconds. Total elapsed time was 40.33 seconds. This was an existing-result smoke, so the times do not measure the cost of introducing a new canonical module.

For the portable race test, read automation/high-even/cache/index.json at that same commit as the full-cache index (SHA-256 9db1ff25a2a4195f2cc529de4b2c5c698aaf0751d157dcdf578234f677dec079). Read automation/high-even/snapshots/815bbd7508269d6e0d8001c6e4e6ce391927482614096d0e0c0418b3c32c0e44.json as the base-cache index. Place all referenced content-addressed packs in each cache's blobs directory. Run the test with --tools, --full-cache, --base-cache, --source, --mathlib-root and --lean pointing to the pinned tools, restored caches, original high-even archive and matching toolchain. The fixture also exercises ambiguous GitHub responses in all three possible outcomes. Matching intended content at the reread head succeeds, an unrelated head change retries, and an unchanged head with different bytes propagates the exact diagnostic.
