# Coverage of the exponent-13 research

Reviewed November 28, 2026, at about 9:52 p.m. Eastern. The family consists of unitary perfect n with v₃(n)=13 and 3 its sole repeated odd prime. Throughout a=v₂(n). The assignment asks for a single upper bound for every such a. The project desk still lists it as open.

| Region of the family | Mathematical and publication status | Work to pick up |
| --- | --- | --- |
| Odd a, neither 23 nor 31 | The 244-module research proof excludes the family locally. Mason's #52641 reduction has an accepted verdict and awaits merge. Its H2 submission is being packaged. | Resume the dedicated [official-proof queue](../odd-official). |
| Odd a, exactly one of 23 or 31 | No uniform bound was identified. When 43 occurs, compare the original-number hypotheses to #48327 and the open #54414 43-balance and its separately published odd-primality theorem. | Track the branch with and without 43. A proof of primality of a still leaves its size open. |
| Odd a, 23,31,47 present | A 14-row ordinary search excludes a≥401 exactly. A separate refined evaluator closes all 14. The Lean coverage theorem already places actual solutions into the rows. The joined numerical exclusions await kernel replay. | Reuse the separate [joint-47 checkpoint](../joint-47). Desk note 199455 supplies a complementary small-exponent exclusion. |
| Odd a, 23 and 31 present, 47 absent | For a≥64 at least one of 53,61,71,107,127,131,137 divides n. The original-number result excludes 43 whenever 23 and 31 both occur. | Use the 31-normalization and the existing fixed-exponent closure result. Check active work there before running a new finite search. |
| Even a≡8 mod 16 in the registered low-even tree | Its ancestors impose a≥262, a residue sieve and forced prime factors. Merged #43224 excludes joint presence. The registered neither-present child closed via #48667. Owner reductions #51917 and #51942 are checker-accepted and await merge. Each first child has a local proof giving a≤63, contrary to a≥262. | Submit these proofs once their children register and pass the checker. The siblings with at least one of the additional listed primes still need a bound. Track reusable residue exclusions on the parallel sieve tree. |
| Other even a with neither 23 nor 31 | For the three high-even hypotheses v₂(a)=20, v₂(a)=24, or 2³³ dividing a, Lean has eliminated 281 and forced 383. The 383 certificate and its final assembly remain open. | Retain the exact classification and original-number bridge when joining to the rest of the even branch. |
| Other even a with 23 or 31 present | No bound for this entire region was identified. The normalized 31 and 43 work may apply to particular subfamilies. | Match normalizations, check registration, look for overlapping contributors and target a genuinely unresolved structural restriction. |

The [cross-branch review](cross-branch.md) gives contributor credits, exact hypotheses, time of the lease snapshot and the limits of the search. The [literature table](literature.md) separates earlier classifications from results whose hypotheses still have to be proved.

## General method

A cap K on the number of distinct primes of n would imply a < 2^K by Goto's theorem. Another route is to use an existing bound for the entire remaining support on a single chain and ask whether a bounded collection of chains with controlled branch points admits a common bound. The constant, starting primes, paths and endpoint hypotheses must match the normalized product equation.

WallBudget.lean checks the known example with repeated component 5⁴. Its list of prime powers is verified, as is the arithmetic product giving twice n. The component factors 2¹⁸+1, 19+1, 79+1 and 109+1 each supply one 5. These four independent sources illustrate how an incorrect generalization of single-source uniqueness would lose a genuine example. The historical example is due to C. R. Wall. In any project with the matching Mathlib and Lean 4.33.1, run `lake env lean WallBudget.lean` and compare with WallBudget.log.

## Refresh in each scheduled pass

Use the previous run's timestamp and inspect recent accepted and pending Erdős 1052 submissions, changed Lean files, desk notes, failed attempts and active leases across these branches and the neighboring repeated-prime-power work. Follow the parent chain of candidate results to inspect their actual assumptions, including parallel reductions of the same original problem. Record a useful or superseding theorem, how it applies, author and source, and any still-missing implication. Rotate detailed review among the open regions, including the two odd exactly-one-present families, 47 absent, and other even prime-present families, alongside the dedicated certificate checks. Only count new residue exclusions once across sibling reductions. A lack of public updates is not evidence that a branch has no active researchers.
