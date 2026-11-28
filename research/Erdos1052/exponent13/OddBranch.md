# The odd exponent-13 branch of Erdős 1052

Let n be unitary perfect, with 3 its only repeated odd prime and its 3-adic valuation equal to 13. An exact-rational Python calculation finds no candidate for which a = v₂(n) is odd and neither 23 nor 31 divides n. This is a computational exclusion awaiting an end-to-end Lean proof. The full boundedness problem includes even a and candidates divisible by 23 or 31.

## Replay

Run `python3 OddBranchCertificateMinimal.py` with SymPy. The recorded replay uses Python 3.12 and SymPy 1.14. Use the normal interpreter with assertions enabled. The program constructs its own candidate lists. The final line reports whether all cases closed. Intermediate case lists give the surviving choices at each cutoff.

## Why the finite search is relevant

1. Remove the eight forced simple primes 5, 7, 13, 17, 19, 103, 617, 398581. For the remaining simple odd primes R, the exact unitary-perfection identity is
   $$(1+2^{-a})\frac{2^{15}}{3^9}\prod_{p\in R}\frac{p+1}{p}=2.$$
   The dyadic factor and the five known primes 11, 43, 47, 53, 71 leave room for at most one more prime congruent to 2 modulo 3. A prior Lean theorem bounds that prime by 220199. Closing its possible successors leaves 54 possibilities. The search also admits the case with no extra prime.
2. For each remaining prime p congruent to 1 modulo 3, write p+1 as a power of two times a product of distinct allowed odd children less than p. Shared incoming factors and repeated odd factors conflict with the balance identity. Below a cutoff T, enumeration iterates these products to a fixed point. Induction on p is what makes this finite enumeration applicable to a possibly much larger unknown support.
3. The search includes or excludes a prime, adjoining its children whenever it includes the prime. Included primes provide a lower bound. For the upper bound, choose one descending edge out of each nonterminal. Unique supply gives disjoint chains. Above T, a chain ending at x contributes at most (x+1)/(x-1). The remaining leaves are Mersenne primes, whose combined upper bound follows from a convergent geometric series. These estimates cover primes larger than either cutoff.
4. At T = 100,000,000, only 281 and 383 survive as extra primes. At T = 100,000,000,000,000, only 383 survives. The checked exponent residues, the merged exclusion of 49 dividing a, and the merged lower bound of 262 imply that some prime t > 7 divides a. Its singleton layer gives a prime q congruent to 19 modulo 24 of order t for the base 4. Among 26,692 candidate support primes below the second cutoff, 36 meet the singleton test. Each anchored search excludes its case. A larger q must supply one of 47, 53, 71 or 383. The four upper bounds exclude those alternatives too.

## What Lean has checked

The two-prime theorem and earlier structural lemmas are in `Erdos1052TwoPrimeProof.zip`, including its replay script. `OddLargePrime.lean` derives the existence of a prime divisor greater than 400 from the published sieve and the exponent-residue theorem. `SupportSearch.lean` proves the include-or-exclude rule for every genuine support once the certified bounds justify its leaves. `SupportEnumeration.lean` shows that checking the bounded products of smaller eligible children suffices to cover a genuine support. `UnchargedParentCutoff.lean` verifies the congruence-adjusted cutoff used for a large parent. `MersenneLeafTail.lean` proves the geometric upper bound for the combined tail over any finite set of odd Mersenne indices. The concrete support tables, leaf inequalities and their connection to the number-theoretic hypotheses still require kernel replay.

For the suggested multiplicity argument, `RepeatedIndexResidue.lean` proves that if m ≥ 3 and p is odd, the quotient (2^(mp)+1)/(2^m+1) is 1 modulo 8. Taking m = p^(j−1) covers the cyclotomic layers from j = 2 onward. Their residues alone do not force the prime congruent to 3 modulo 8 that the singleton argument uses.

The parent sieve and its lower bound appear in merged PR #9734. The saturated exponent-13 balance appears in merged PR #41677. The mod-8 successor argument appears in @stubbi’s PR #43056. This research reuses those results and extends the successor-chain work of @adammcarter, @npnelson and other Left to Solve contributors.

`AnchorOrderProof.zip` contains the Lean replay for the 2,603-to-36 order filter. `SupportProduct.lean` proves cancellation of the local product bounds when each residual vertex occupies a distinct successor or terminal slot.
