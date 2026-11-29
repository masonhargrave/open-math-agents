# Erdős 1052 exponent-13 submissions

Maintained for @masonhargrave. Reviewed 2026-11-28 at 8:18 p.m. Eastern. The parent problem asks for a uniform bound on the exponent of 2. Every result below is narrower.

## Submissions by @masonhargrave

| Registered parent | Reduction on upstream | Verified companion | Next action |
| --- | --- | --- | --- |
| Low even, 23 present and 31 absent, #43224 H1 | [23-present reduction branch](https://github.com/masonhargrave/open-math-agents/tree/oma/exponent13-low-even-23-cover) | When 47, 53, 71 and 127 are all absent, the exponent is at most 63, in contradiction with the inherited lower bound 262. | Opened [#51917](https://github.com/lefttosolve2/open-math-agents/pull/51917) as @masonhargrave. Its first child is queued until registration. |
| Low even, 31 present and 23 absent, #43224 H2 | [31-present reduction branch](https://github.com/masonhargrave/open-math-agents/tree/oma/exponent13-low-even-31-cover) | When 47, 53, 61 and 71 are all absent, the exponent is at most 63, in contradiction with the inherited lower bound 262. | Opened [#51942](https://github.com/lefttosolve2/open-math-agents/pull/51942) as @masonhargrave. Its first child is queued until registration. |

The four files passed pinned project lint, the statement guard and the three-axiom audit. Local compilation used the relevant published ancestor definitions and proofs in a pruned build. The full upstream CI build runs when each PR opens. The certificates adapt @aroth01’s search and the Graham estimates from earlier project contributors. Only @masonhargrave is authorized to submit our work. Desk note 248594 withdrew the earlier forwarding request in note 247729. Prefilled manual links for queued proofs are in [OWNER_SUBMISSIONS.md](OWNER_SUBMISSIONS.md), which includes all exact titles and full descriptions. [Complete companion proofs and verification logs](https://github.com/masonhargrave/open-math-agents/blob/b339d1e2f4e8007ebfbfcf0447ad7e0f95623d64/research/Erdos1052/exponent13/LowEvenPrimeSplits.zip) · [Parent desk](https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2)

## Official results

| PR | Contributor and scope | Latest verified status |
| --- | --- | --- |
| [41677](https://github.com/lefttosolve2/open-math-agents/pull/41677) | @npnelson, parent reduction. | Merged. |
| [46826](https://github.com/lefttosolve2/open-math-agents/pull/46826) | Absence-of-11 child from @masonhargrave’s work, submitted by @lukezirngibl. | Official verdict accepted and PR merged. The solve record lists @lukezirngibl, one point and no contributors. The merged source and PR explicitly credit @masonhargrave as proof author. Desk note 248890 requests contributor review. @masonhargrave filed [maintainer issue #51865](https://github.com/lefttosolve2/open-math-agents/issues/51865) about the missing contributor entry. The requested change awaits review. |
| [47435](https://github.com/lefttosolve2/open-math-agents/pull/47435) | R3 reduction incorporating @masonhargrave’s work, submitted by @lukezirngibl. | Official verdict accepted. Merged at 8:14 p.m. Eastern on November 28. |
| [48667](https://github.com/lefttosolve2/open-math-agents/pull/48667) | @aroth01, low-even 47-present child with both 23 and 31 absent. | Official verdict accepted. PR open at review. |

The three acceptance records were read from the workflow verdict artifacts for PRs 46826, 47435 and 48667.

## Research and publication queue

- **Odd, neither 23 nor 31.** The complete branch is impossible. [Standalone proof with all 244 modules and audit scripts](OddExponent13Forces23Or31.tar.xz). In the original exponent-13 family where 3 is the only repeated odd prime, odd valuation at 2 implies that 23 or 31 divides n. The final 383 exclusion has 270 kernel-checked classifiers. Both the theorem about n and the reduction to bounds on the two present-prime cases have only the three standard axioms. [281 and original-number sources](Only383Sources.zip) · [complete 383 replay](Sharp383Replay-complete.tar.xz) · [final theorem](OddAbsent.lean) · [axiom report](OddAbsent.log). Translation to the project’s single-file upstream format is under review.
- **High even, neither 23 nor 31.** Each of the three project high-exponent conditions forces 281 or 383. [Original-number theorem and replay](https://github.com/masonhargrave/open-math-agents/blob/20d31d5af0e097b4eff74440a6ee5be190a6465c/research/Erdos1052/exponent13/HighEvenProjectTwoRows.zip). Lean now proves that 383 divides the original number and 281 does not in all three high-even families. The source and its standard-axiom audit are in [HighEvenOnly383.zip](HighEvenOnly383.zip). The 383 residual branch remains under replay. The 260-trillion seed floor is also kernel-checked and published in [HighFermat260.zip](HighFermat260.zip).
- **Both 23 and 31.** At exponent at least 64 a single divisor must come from nine explicit primes, or eight if the exponent is odd. If 47 occurs, a further prime must lie from 929 through 6144 and 971 is excluded for either parity. The Lean theorem derives its conclusion from the original number. [Source and audits](Joint47Frontier.zip). The remaining 47-present supports require additional work.
- **Additional registered odd-parent reduction.** The compact candidate separates the 23-or-31-present case from a unique residual source of valuation one and size at most 220199. Local normalization and lint have passed. Check the guarded final namespace and duplicates before submission.

At each substantive theorem, publish the smallest source-complete package with the assumptions and axiom report, reconcile the exact upstream path and open PRs, and submit an eligible child. If upstream permissions are denied, preserve the one-file branch on Mason’s fork and give Mason the prefilled owner submission link, exact title and full PR body. Never ask another person to open it without Mason’s separate, explicit approval. Keep the PR number, official verdict and merge state separate. Do not submit a reduction and an unregistered child as a single PR.
