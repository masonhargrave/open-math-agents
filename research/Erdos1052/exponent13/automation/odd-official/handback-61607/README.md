# Odd exponent-13 handback
Mason's upstream pull request is https://github.com/lefttosolve2/open-math-agents/pull/61607. Its signed-in author controls the submission. This checkpoint belongs to @masonhargrave.

The official local checker started at 2026-11-29T04:10:32Z on the exact 521,930-byte submission (SHA-256 c00400524211c1c13323e15c844bbabce71974ffd0fdd8fb0f00943bdded34e9). Static lint passed. After the checker's 1,200-second import phase, it exited 2 with a dependency fault. Its last recorded successes were Mathlib imports. The candidate's mathematical obligations were never evaluated by this invocation. Upstream CI retains its own verdict.

The complete submitted source is on Mason's fork at commit 0c7b0b0664be691031332b15146c7bc6bb1ad047 in proofs/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R2.H2.lean. Independently verified readable copies of the first and revised full candidates are on his research branch at 271dfa59939e0feb061b42a228a67a887f89dd18 in research/Erdos1052/exponent13/automation/odd-official/current-candidate. The exact upstream tools and reduction ancestry are obtained from the source commit's parent 17d6fe12190afa05b1d94073740db1147ff2a7b7. The project pins formal-conjectures to 9097e2f90e66d2f6244209cb1c07f7120d17ec53, Mathlib to 0df444a360eaa60ab8c11dca51a86af692955474, and Lean to 4.33.1.

## Manual cold replay
Check out the submitted commit in the project repository. With a complete pinned formal-conjectures checkout and its matching official Mathlib cache, run the normal project command from the project root:

```sh
OMA_FC=/absolute/path/to/pinned/formal-conjectures bash tools/check.sh proofs/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R2.H2.lean /absolute/path/to/verdict.json
```

This uses unmodified project lint, reduction imports, checker time limits, statement guard and axiom audit. To fill the matching standard dependency cache in a fresh environment, follow the pinned Mathlib project's cache-get instructions from the pinned Lake environment. The optional CacheMap.lean in the archive emits source-derived cache keys. The cache manifest covers all 8312 Mathlib modules. 1522 staged .olean files have recorded SHA-256 digests; their original archives are reproducible at the official cache by those source keys. The staged store was never installed as a whole into the local checker. An interrupted first fetch could have linked a small number of previously missing normal upstream-cache artifacts into the local dependency checkout before all extraction was redirected to staging.

The supplied workspace-specific staging scripts document the interrupted recovery. For a fresh cold replay, the standard official cache suffices. No worker runs automatically from this archive. A future owner-authorized manual local restart can remove the handback marker and reserve the shared checker lock. The active investigation has been handed back and this worker holds no desk leases.
