# Official submission for the odd exponent-13 absent-primes child

This workstream is dedicated to H2 of Mason’s reduction #52641. It proceeds independently of the high-even 383 replay. A locally audited proof with bound zero is preserved in OddChargeH2.lean, using the 244-module source archive OddExponent13Forces23Or31.tar.xz. The official submission must rebuild using only the parent import and the project checker’s permitted dependencies. On the current checker this step has a hard 524,288-byte raw file limit. A pre-merge package can be tested against the exact accepted parent from Mason’s fork.

The research source archive is available in the enclosing exponent13 directory on the research branch and at commit 77db26e2780e538cb628c4ad0dd1f656e79f9d9a. The source-only archive includes its dependency order and ordinary proof replay. The standalone actual-child adapter is in this folder together with its axiom log. Keep experimental dependencies out of the one official Lean file. The tracked child is Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R2.H2.

## Reproduce the checker

From this folder, fetch the official scripts, catalog data and all unmodified reduction imports. Before parent merge the last reduction comes from the exact head that passed upstream. The fixture records the revision and SHA-256 of every input.

```sh
python3 prepare_checker.py ./fixture --main 75c17b9bf54a2b828e2eb2fff6645a4269cd822f
```

Run the compact candidate in an isolated checkout of formal-conjectures at the upstreamCommit in fixture/data/catalog.json, with the pinned Lean toolchain and Mathlib cache. An independent checkout prevents unrelated local Lean modules from entering the proof. The emitted result binds the exact Lean file, parent and checker hashes.

```sh
python3 check_child.py ./fixture /path/to/pinned/formal-conjectures ./candidate.lean ./report
```

The required top-level theorem is OMA.solution with the exact type OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H1_R2.H2. Research-only imports are ineligible. A receipt is ready when the unmodified project checker returns accepted on that exact candidate. Save its source, stdout.log, verdict.json and verification.json and any commands, failed attempts, completed work and recovery instructions to the owner’s fork. A partial table, compressed byte count or standalone local axiom audit is a checkpoint.

## Registration and owner submission

The GitHub merge wake-up is scoped to Mason’s PR #52641. The standing research task also checks readiness and registration so either event can arrive first. Recheck the project brief and active leases, then the exact upstream proof path and pending PRs. Verify the authenticated GitHub owner without exposing credentials. When the parent is on main, refresh the fixture and rerun the candidate if checker inputs changed. Never submit a placeholder.

```sh
python3 submit_child.py --status
python3 prepare_checker.py ./merged-fixture --merged
python3 check_child.py ./merged-fixture /path/to/pinned/formal-conjectures ./candidate.lean ./report
python3 submit_child.py --proof ./candidate.lean --fixture ./merged-fixture --report ./report --submit
```

The submitter checks registration, official input and file hashes, existing exact-path submissions and authenticated owner. It creates or reuses a clean single-file branch on masonhargrave/open-math-agents. Before opening the upstream PR it writes the prefilled manual link, exact title and complete body to report/manual-submission.txt. If an existing owner branch differs, inspect and reconcile it. Record the receipt and follow the official verifier. Cite the authors of any additional mathematics actually used in the final file in pr-body.md. Desk note #250603 records the original branch closure.
