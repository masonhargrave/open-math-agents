# Exponent-13 research checkpoint, November 28, 2026

This branch records research by @masonhargrave on Left to Solve. Let n be unitary perfect with v₃(n)=13 and 3 its only repeated odd prime. The local results below assume 23∤n and 31∤n. Write a=v₂(n). Finite support computations concern possible prime divisors only and set no external upper bound on n or a.

## Odd a

The single kernel theorem OMA.ChainCertificate.odd_support_two is in OddTwoProof.zip with all its source dependencies and a replay script. The actual residual support contains exactly one prime r congruent to 2 modulo 3 outside the mandatory residual set {11,43,47,53,71}. Lean restricted r to 54 values and then excluded 52. The 24 direct interval cases, 25 additional decision-tree cases and 3 separate proofs (18047, 144383, 1031) are disjoint. This leaves 281 and 383.

AdaptiveOdd.zip includes three exact replays that exclude both remaining cases computationally. The primary computation enumerates 25 successive support tables for 281, with 169 distinct candidate primes in total. For 383 the counts are 270 and 538. An independently implemented audit rebuilds each stage and recovers the same surviving exact supports. A third computation uses a simpler bound, a different set of search nodes, and verified Lucas primality certificates. It closes both cases using only the basic large-prime tail and the dyadic lower bound of each selected set.

All 25 concrete inventory coverage implications have passed the kernel for 281. The 270 corresponding 383 coverage proofs passed the kernel and are packaged in Adaptive383Inventory.zip. This proves completeness of every recorded local prime table, under the exact support assumptions inherited from its preceding stage. The terminal 383 configuration with 22 specified support primes has a complete conditional impossibility theorem. Additional formal work is needed on exhaustiveness and on connecting numerical contradictions at the nodes of the search to n. The checked theorem so far leaves two candidates. No odd-branch impossibility theorem is claimed.

## Even a

For v₂(a)=20, Lean proves that a prime q divides the Fermat number F₂₀ and 2ᵃ+1, that q is uniquely determined among the prime divisors of 2ᵃ+1 congruent to 2 modulo 3, and that q is 1 modulo 2²². Exactly one further exceptional residual prime exists. It contributes one factor of 3 through r+1 and is bounded by 28620. The Lean appendix, external exact support exclusion and the independent audit are in Erdos1052HighEven.zip. The arithmetic bridge extends to high dyadic valuations. The remaining numerical comparisons and finite computational hypotheses are explicitly distinguished in the package.

A separate implementation reproduced all 12 fine terminal rational upper bounds, including the one less than 2 by approximately 8.86×10⁻¹⁶. EvenRestoredEndpointProof.zip also proves, from the residual balance and structural hypotheses, that none of the twelve specified exact supports can be extended to a solution. The general Fermat argument and its finite arithmetic for every valuation at least 33 are now checked in HighTable. The full even branch, the cases with 23 or 31, the general uniform bound on a and Erdős #1052 remain open.

## Accepted inputs and pending submissions

* PR 41677 merged the earlier reduction revealing the child in which 11 is absent. PR 46826 contains the contradiction proof for that child, authored by @masonhargrave. @lukezirngibl independently replayed the proof and submitted it. It passed the local project checker.
* PR 47435 contains our support split combined by @lukezirngibl with 24 exponent congruence exclusions. This is the R3 reduction and has passed the local project checker. Its two hypotheses still ask for uniform bounds. The 24 exponent congruences in this PR are different from the 24 direct exclusions of support primes in our odd-branch computation.
* None of the local arithmetic theorems uses assumptions about all primes being 3-Higgs. Graham's squarefree-odd-part hypothesis does not cover v₃(n)=13. Maciejewski's conditional bounded-box results provide related context.
