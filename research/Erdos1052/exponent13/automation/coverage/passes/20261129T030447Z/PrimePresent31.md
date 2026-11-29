# Transporting the normalized 31 theorem to actual prime factors of n

This is an independently replayable research certificate for the exponent-13 unitary perfect problem. No finiteness result or official child verdict is claimed.

Let n be unitary perfect with 3 its only repeated odd prime and v3(n)=13, and set a=v2(n). Write U for the prime factors of n other than 2, 11, 31 and the core {3,5,7,13,17,19,103,617,398581}. If 31 divides n and 43 does not, U has a least prime p in {23,47,53,61}. Its value is 23 exactly when 23 divides n. This version quantifies over the actual prime factor set and requires no parity assumption. The proof normalizes an exact identity on U and applies the existing theorem of @sobrien032's #56116. The original-number transport is new project work; the four-prime admissible list belongs to the cited contributor.

If 2^t divides a, each ordinary prime p|n outside the fixed core, other than 2, with p≤2^(t+1) has an ordinary prime supplier q|n such that p|(q+1) and q≥2p−1. This uses Mathlib’s Fermat progression for every factor of the seed 2^a+1, including factors congruent to 1 modulo 3. For t=20, the least prime p above has a supplier q, and q>2^21 or q itself must have a supplier. A high child with both 23 and 31 applies this 31 normal form only when the separate original-number exclusion of 43 is available.

The eight concrete supplier thresholds distinguish a positive cost v3(q+1) from cost zero. They constrain suppliers in all three high-even families. For example, if 487 divides n, a supplier carrying no factor of 3 in q+1 must be at least 15,583, whereas one carrying a factor of 3 must be at least 5,843. These are necessary lower limits, not existence claims for primes at the minima. The bound on a in every prime-present high cell is still open.

| p | positive cost | zero cost |
|---|---:|---:|
| 23 | 137 | 367 |
| 47 | 281 | 751 |
| 53 | 317 | 211 |
| 61 | 1097 | 487 |
| 137 | 821 | 547 |
| 281 | 3371 | 1123 |
| 211 | 2531 | 421 |
| 487 | 5843 | 15583 |

## Provenance and replay

- Original-number kernel and 3^13 saturation from @npnelson's #41677, the prior contributors recorded in Erdos1052OddExponentStructure, and the complete-support refinement VerifyRelease are preserved verbatim inside src. Both are also available in Mason's fork's joint-47 automation source archive.
- ForestPrerequisites includes existing factor forest lemmas from reductions/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.lean (lines 201–343, 352–360, 675–750) and ThirteenEleven.erase_member_balance (lines 958–967 of #48327). The original exact coefficient normalization appeared in #48327.
- ForestFirstFour reproduces lines 562–1350 of PR #56116 at commit 6e21a866e9e92015ae4eda5132e886fdeb41a0ba, with a single namespace import adjusted to the identical ancestor theorems collected in ForestPrerequisites. Credit to @sobrien032, Robbyn Gerhardt and the referenced notes 261438/262110. The search and its completeness replay under the kernel. Upstream links: https://github.com/lefttosolve2/open-math-agents/pull/56116 and https://github.com/lefttosolve2/open-math-agents/pull/48327 .
- OriginalTransport, PrimePresent, and SupplierCharge contain this pass's bridges and supplier windows. The latter two use no prospective upstream results as assumptions.

Run `bash replay.sh` with Lean 4.33.1 and the pinned Mathlib environment (run `lake exe cache get` after obtaining dependencies if necessary). An existing compatible project can be supplied as `bash replay.sh /absolute/path/to/project`. All non-Mathlib dependencies are included in src and are recompiled by the script. The source manifest contains SHA-256 for every input and original verification log. Each compilation's exact output is preserved. The compiler prints the standard axiom audit for the final theorems.

The next research question is bounding the total contribution of the remaining zero-charge chains, especially those with first factor 47 or 61. Continue to check the normalized-31 project desk before launching a duplicate finite-tree search.
