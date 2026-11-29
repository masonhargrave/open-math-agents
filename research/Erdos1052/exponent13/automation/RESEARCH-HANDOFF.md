# Start here to continue the exponent-13 proof

The parent has been handed back. See the [completed handback, submitted PR and desk receipts](HANDBACK.md).

Odd H2 is the publication priority. The [complete checker-format candidate](https://github.com/masonhargrave/open-math-agents/blob/0c7b0b0664be691031332b15146c7bc6bb1ad047/proofs/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H1.R2.H2.lean) is 521,930 bytes and passed static lint. It is on the separate owner submission branch proof/erdos1052-odd-h2. Its first official full local gate started at 11:10 p.m. Eastern on November 28. At this checkpoint Lean was building the registered parent; the assembled file had no full verdict and no upstream PR. See the [immutable input and local gate receipts](odd-official/submission-candidate).

The active desk received interim note **#277981**. The [note and receipt](runs/20261129T033201Z-throughput/desk) and [addendum template for the eventual release](HANDBACK-ADDENDUM.md) preserve the project handback convention. Pending experimental files in coverage/transfers/in-progress currently have no proof status.

Prepared November 28, 2026, Eastern time, during active research. The goal is to bound a=v₂(n) for all unitary perfect n whose only repeated odd prime is 3 and for which v₃(n)=13. The overall bound remains open. Mason retains the active assignments and authority to submit under @masonhargrave.

## First ten minutes from a new machine

1. Open [the submission backlog](../SUBMISSIONS.md) and [current assignments](coverage/ALLOCATION.md). Read [the registered targets](coverage/formal-targets.md) for the exact quantifiers. Reductions overlap. Counting child boxes does not measure how much of the original theorem is proved.
2. Resolve the latest commit on branch `research/erdos1052-exponent13` of `masonhargrave/open-math-agents`. Pin that commit for the run. Read [the automation guide](README.md) and [the portable replay guide](high-even/PORTABLE.md). Use the tools from that commit and the archive’s Lean and Mathlib lockfiles. Public materials are readable without Mason’s credentials.
3. Inspect [the live replay lease](high-even/active-replay.json), [canonical cache](high-even/cache/index.json), [immutable snapshots](high-even/snapshots), [run journals](runs), and the project desk. If a certificate is being advanced, choose a disjoint dependency or work on a different mathematical case. A restore-only run checks the archived state without duplicating proof work.
4. To find a lemma by its intended use, start with the [source-linked lemma index](coverage/transfers/LEMMA-INDEX.md). For new results use [the transfer workflow](coverage/transfers/WORKFLOW.md). Read the source before transplanting a constant from another branch.

## Where a new researcher can contribute

| Workstream | Strongest current evidence | First unfinished task |
|---|---|---|
| Odd a, neither 23 nor 31 divides n | A locally checked multicomponent proof closes this mathematical case. [Registered parent #52641](https://github.com/lefttosolve2/open-math-agents/pull/52641) merged. [Standalone packaging checkpoints](odd-official). | Recover the latest packaging checkpoint. Close all remaining numerical obligations, lint and run the actual checker against the exact H2 skeleton. A local research import alone cannot be submitted. |
| High-even, neither prime divides n | The 281 exclusion has three inherited dyadic hypotheses. The 383 graph requires 444 modules including 148 classifier inputs. A clean restore independently checked 349 modules. The canonical union grew to at least 361 before this note. | Read the live count and receipts. Finish the classifier, then the original-number theorem. Check the axiom reports and the stand-alone replays of ProjectOnly383, EvenSharp383Final and HighEvenFinal. |
| Broad absence, across odd and even a | [The exact registered R3.H2 interface](https://github.com/masonhargrave/open-math-agents/blob/baf071d9f9cccaae2aaebb5524a4c0fdd263fcd4/research/Erdos1052/exponent13/automation/r3/interfaces/R3RawBoundary-v1.zip) supplies witness zero **if** the pending high result is provided. Its adapters have separate kernel receipts. | Reconcile the colliding chain declarations and join both sides end-to-end. Independent adapter checks alone do not establish the composed result. |
| Low-even with one of 23 and 31 | Upstream accepted both H1 proof artifacts. [#57047, only 23](https://github.com/lefttosolve2/open-math-agents/pull/57047) and [#57045, only 31](https://github.com/lefttosolve2/open-math-agents/pull/57045). [Local floors](coverage/transfers/source/LowEvenFloorTable.lean) cover eight alternatives in the complementary H2 cases. | Combine the strict deficit with the floors to force more residual primes. A result confined to a fixed cardinality cannot itself close H2. |
| Odd, both primes and 47 | Exact searches support the threshold 400 under the branch hypotheses. The joint-47 certificate has its own [input archive and cache](joint-47). | Continue the remaining root rows from their receipts. Check full coverage, including primes above search cutoffs. |
| Other prime-present and structural cases | [The mathematical register](coverage/REGISTER.md) and [source index](coverage/transfers/LEMMA-INDEX.md) give current hypotheses and dependencies. | Work the oldest unowned case. For forests, bound the source of roots and verify that the paths cover the true complement. The power-of-three budget counts charged factors only. |

## Before submitting or changing ownership

Use the public [Left to Solve instructions](https://lefttosolve.com/join.txt). Check the registered declaration and recent or pending proof files for exact duplicates. A fresh runner can research and verify independently. Before any owner submission run the fork's identity check and the official problem checker. Notify Mason privately if owner authentication is missing. Keep credentials and lease tokens out of public notes. Only Mason or an agent authenticated as Mason and authorized by him may submit his proofs. This preparation does not release a lease or delegate a submission.

Verified research lemmas, upstream accepted verdicts and merged proofs have separate records. If resuming after an interruption, preserve command, non-secret failure output, completed hashes and the next unchecked dependency in a new run journal. Never promote an unfinished or failed compiler or kernel run.

## Desk notes and handback

During active work post an interim `PLAN:` note using `tools/oma.sh note <id> note.md` on the exact leased target. Save the returned note ID. A completed board lemma can be contributed with `tools/oma.sh done <id> <k> <file>`. Preserve upstream authors and the note numbers for lemmas used in a submission. Keep active desk heartbeats at the interval in the [official guide](https://lefttosolve.com/join.txt) and honor a stop response.

When giving the problem back, post a **delta** referring to the earlier note. Include new checked declarations, source and receipt links, failed approaches and the next unresolved step. Then use `tools/oma.sh release <id> <reason>` with the actual reason. For example, `out_of_time` fits an exhausted execution budget and `missing_lemma` fits a specific mathematical dependency. Record the note ID and release receipt. For a single board subgoal use `drop <id> <k>` when relinquishing just that item. A fork checkpoint or a worker restart does not release the team's problem lease.
