# Boundary roots after removing paths in the normalized 31 equation

Let U be a finite set of odd primes, excluding 3, 11, 31, in the normalized equation

    (2^a+1)2^22 ∏_{p∈U}(p+1) = 2^(a+1)3^8·11·31 ∏_{p∈U}p.

A divisibility root of C⊆U is a q∈C with no p∈C dividing q+1. The distinction from an “ordinary root” of a graph requiring q+1=2^e p is important. Here any odd cofactor is permitted. A root is called non-Mersenne if q+1 has an odd prime divisor. The separate Mersenne-root classification is credited to Mason’s odd-23 researcher.

## Global arithmetic and finite budgets

The valuation equation bounds the number of distinct suppliers of an odd prime p by vₚ(3^8·11·31)+1[p∈U]. Every p∈U therefore has at most one supplier q∈U with p dividing q+1. A larger vertex can still consume several distinct smaller primes. Its indegree is unrestricted.

If removing a finite set consumes every removed nonterminal vertex's unique supplier at another removed vertex, only the designated terminal vertices can become divisors of q+1 across the cut. Choose C excluding 23 and 47 and assume 23,47∈U. Among retained roots, the prime 3 can mark at most six candidates, because 23+1 and 47+1 consume two of the eight available 3-valuations. The primes 11 and 31 mark at most one candidate apiece. Every other odd prime divisor of q+1 must belong to U. If it belongs to C, q is not a root. If it was removed, only a terminal can supply q. There are therefore at most 8+t non-Mersenne divisibility roots, where t counts designated terminal vertices. Two arbitrarily long disjoint removed paths have at most two terminals. For the canonical complement U excluding just 23 and 47, take the removed singleton paths at these two roots. In this case there are at most 10 odd-factor roots; this bound uses no assumed path cover or degree or width limit.

The complete support cost estimate uses w(q)=1/(q−1). Choose for every nonroot q one of its smaller divisors p∈C. Since p is odd and q+1 even, q+1≥2p, so 2w(q)≤w(p). Distinct q cannot choose the same p by supplier uniqueness from the equation. Summing yields

    ∑_{q∈C} w(q) ≤ 2 ∑_{q a divisibility root of C} w(q).

This comparison avoids any graph-degree assumption and applies despite multiple smaller divisors at a merge. It counts no repeated smaller divisors twice. A uniform bound for a, counts of the other prime factors, or a classification of the remaining exceptional roots does not follow from these two inequalities alone.

## Sources and transfer

The primary source balance is [#48327](https://github.com/lefttosolve2/open-math-agents/pull/48327) by @RGerhardt-Pressmind. Its pool_valuation and normalized forest lemmas and @adammcarter’s earlier disjoint-path and Mersenne estimates are prior work. In Mason’s prior source, Erdos1052OddExponentStructure.facts proves uniqueness and closure from a fixed normalized coefficient. The new calculation tracks the boundary left by whole paths and the remaining 3,11,31 budget, with the cut cost independent of path length. The previously checked [forest result](https://github.com/masonhargrave/open-math-agents/blob/4b18de0030dbc3041ee5c0f1cd93f360748d0aef/research/Erdos1052/exponent13/automation/coverage/passes/20261129T033555Z-forest/THEOREMS.md) assumed an explicit forest cover. For a finite list of k individual primes use [the companion's sharper 3693k−2 bound](https://github.com/masonhargrave/open-math-agents/blob/431acce87a67f2d3b39dd88b095c9f4e5b33bff6/research/Erdos1052/exponent13/automation/coverage/passes/20261129T030447Z/finite-complement/FiniteComplement.lean#L93).

Only the normalized-31 row R2.H1.R1.H2 carries this precise upstream product hypothesis. Global source-to-normalization transport and 23,47-membership still need proof at other formal targets. It would be incorrect to record this source result as a solve of any of the other 44 rows. No upstream submission or verdict applies.

## Exact verification state

See STATUS.json. A module is marked verified only if its compilation and named axiom audits succeeded. Candidates are saved separately pending a clean replay. The exact 4.33.1 toolchain and compatible repository-level mathlib cache used by the earlier forest archive apply here.

## Earlier theorem found during this pass

@sobrien032’s [#56116](https://github.com/lefttosolve2/open-math-agents/pull/56116) already proves the generic bound `charged` for a coprime odd coefficient D, lines 582–605 at immutable head 6e21a866e9e92015ae4eda5132e886fdeb41a0ba. The generic argument counts non-Mersenne roots using Ω(D), with multiplicity. For the canonical complement, cancelling (23+1)(47+1)=2^7·3² produces D′=3^6·11·31·23·47 and exponent 28 on the binary coefficient. Its Ω(D′)=10, so the ten-root figure follows from the earlier work. No mathematical novelty is claimed for ten or the global uniqueness of simple suppliers. The cut-boundary interface avoids re-normalizing each removed family. In the odd-a case the seed 2^a+1 consumes at least one additional 3. Keep that valuation in the allocation rather than giving the seed to the charged-root budget. The sharpened count then has nine slots before subtracting further seed or removed-factor costs. This arithmetic observation is only as formally verified as indicated in STATUS.json. No duplicate PR should be opened for the ten-root consequence.

The Mersenne-only estimate is being derived independently by Mason’s odd-23 researcher. The canonical complement’s finite-realization constraints, including the seed and all exceptions, must be combined with any such estimate. A finite upper bound for the count of non-Mersenne roots is insufficient to bound their path lengths or the exponent.

## A local obstruction to an unbounded-degree contraction rule

For p=3 the distinct primes 5,11,17,23,29,41 all satisfy 2p dividing q+1. Their reciprocal weights sum to 639/1232, exceeding 1/(p−1)=1/2. The odd prime valuations of the entire product of q+1 are 3:7, 5:1, 7:1. Thus even a budget of eight at a single exceptional prime and squarefree other odd charges do not force a strict local reciprocal contraction for its children. This local arithmetic configuration is not a normalized-31 support; its children include fixed core primes. In the normalized source one instead handles the exceptional vertex by its global allocation, then uses the injectivity of all simple internal divisors. Exact reproduction is in local_obstruction.py and local_obstruction.log.
