# Abundance bounds for arbitrarily long paths and branching prime graphs

## Results

Start with the normalized 31 balance, a≥32, and two distinguished ordinary paths rooted at 23 and 47. Every later vertex on those two paths is a prime ≥929. Their factors are counted with their true multiplicity. The previous certificate proves the additional factor product M satisfies M>3693/3692. The present results apply to arbitrary covers of this complement. Let r≥2 be a lower bound for the roots, or use their actual minimum if the forest is nonempty.

| Complement and conditions | Result for r | Depth and width |
| --- | --- | --- |
| s increasing paths satisfying q+1≥2p | r≤7386s | Any length, independently variable. Distinct paths may overlap. |
| Layers of at most W vertices with every edge q+1≥2p | r≤7386W | Any depth and degree. The first layer has floor r. Each subsequent layer’s floor is at least twice the preceding floor minus one. |
| R rooted trees, at most two distinct children per parent, children q odd with p odd and p dividing q+1 | r≤14772R | Any depth and level width, including trees that branch repeatedly. |
| Same conditions, at most three distinct children per parent | r≤44316R | Any depth and level width. |
| R rooted trees, at most b distinct children per parent, each edge q+1=2^k p, k positive | r≤3693·2^b·R | Any fixed finite degree b, arbitrary depth and level width. |

The generic theorems apply to any true complementary mass M>1+1/d for a positive integer d. Replace 3693 by d+1 throughout. The bound for s paths or width W becomes 2(d+1)s or 2(d+1)W. The conclusion controls the least root. The size of individual exponents, path lengths, the greatest prime and the number of roots still need separate arguments. For unbounded s, W, R or b the corresponding formula need not give a uniform bound. A common root lower bound r with an empty forest is incompatible with the mass gap.

## Why branching contracts

Give a vertex p the weight w(p)=1/(p−1). If q+1≥t p with t≥2, then tw(q)≤w(p). For distinct odd children with p dividing q+1, their quotients are distinct even numbers. Sort these as 2m₁<2m₂<..., with mⱼ≥j. Consequently for two children the total weight is at most (1/2+1/4)w(p). For three the factor is 1/2+1/4+1/6=11/12. Only divisibility is needed for these two conclusions. At degree four the elementary reciprocal quotient sum is 25/24; this particular contraction stops working. It gives no impossibility theorem for degree four. With ordinary power-of-two edges, the ordered multipliers instead satisfy 2^kⱼ≥2^j, yielding contraction by 1−2^(-b) for every finite b.

Write K for the reciprocal of the loss in one generation. Summing the geometric estimate over all layers gives a total vertex weight at most K times the sum of the root weights. For fixed width W, the ith generation separately contributes at most W/[2^i(r−1)]. The product comparison uses the elementary finite-product inequality
     
    1 / ∏(1+1/p) ≥ 1 − ∑ 1/(p−1).

Therefore M>1+1/d needs total weight strictly greater than 1/(d+1). These inequalities yield the bounds in the table. The measured product is the actual product of the individual shifted-prime factors. No exponential approximation or finite-depth cutoff is used.

## Covers and multiplicities

A union of paths need not be disjoint to give an upper bound on the product M. The lemma mass_of_covered_support proves that covering all the distinct simple complementary primes at least once gives M≤the cover product, even if a vertex occurs repeatedly in the cover. The multiplicity-aware sublist lemma can alternatively be used when the actual list has nontrivial multiplicities and inclusion respects them. Exact equality in the normalized balance still uses the *actual* complementary product. An overlapping list must not be substituted there with equality. If a large-prime forest omits other factors, those factors have to enter the source separately. Every branching theorem also counts root occurrences in its chosen unfolding. Per-parent children must be distinct for the ranked-quotient bounds. Overlap between different parents can safely increase the upper estimate.

The proved root bounds hold when the proposed cover has been constructed. They do not prove that any physical exponent-13 number admits one with bounded size, width or degree. High-degree divisibility edges with extra odd cofactors do not obey the arbitrary-degree power-of-two rule. No root-source certificate or uniform exponent bound is claimed.

## Prior results and novelty

The [Subbarao–Warren fixed-total-prime-count theorem](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/unitary-perfect-numbers/741FD190AF22FFAC67645BCB29324531) and [Goto](https://doi.org/10.1216/rmjm/1194275935) assume control of the total prime count. The project results [#51294](https://github.com/lefttosolve2/open-math-agents/pull/51294) and [#52152](https://github.com/lefttosolve2/open-math-agents/pull/52152) study a variable path and simpler complements in a different normalized family. [#56116](https://github.com/lefttosolve2/open-math-agents/pull/56116) treats one unbounded path with a bounded outside complement in the normalized 31 family. [#44080](https://github.com/lefttosolve2/open-math-agents/pull/44080) uses a terminal-weight estimate in the repeated-3 exponent-7 case. [#57212](https://github.com/lefttosolve2/open-math-agents/pull/57212) was reviewed on its different repeated-prime hypotheses. These results do not give the explicit finite-family or branching-root bounds here. The estimates use standard reciprocal and finite-product inequalities. No independent claim of historical priority is made.

The base certificate and primary normalization were checked against [Mason’s earlier archive](https://github.com/masonhargrave/open-math-agents/blob/4a471c92d4585884b5b973d627fb8f460755b75c/research/Erdos1052/exponent13/automation/coverage/passes/20261129T032310Z-structure/TwoPathCut.zip) and [#48327](https://github.com/lefttosolve2/open-math-agents/pull/48327). The new formal results are in MassForest.lean, Children.lean, Paths.lean, Branching.lean and Width.lean; the three imported local dependencies are included verbatim. All new proof modules were checked with Lean 4.33.1.

## Replay and continuation

Use the supplied manifest (mathlib 0df444a360eaa60ab8c11dca51a86af692955474), lean-toolchain and a compatible Lake dependency checkout. Run:

    MATHLIB_ROOT=/path/to/pinned/formal-conjectures bash replay.sh /tmp/fresh-forest-objects

Each individual command, toolchain identity, and compiler output are saved in the fresh output directory. The relevant audits permit propext, Classical.choice, and Quot.sound. Output from failed exploratory invocations can be distinguished from the passing source audits by its attempt filename.

The next open step is to build or bound an actual covering forest using uniqueness of simple suppliers, and to use small-root exclusions or exact closure to improve a uniform bound on R or W. In particular, a two-parent merge cannot be treated as an ordinary edge without verifying its odd cofactor.

## Companion finite-simple-prime theorem

The elementary reciprocal product step is a Weierstrass product inequality. The complementary [finite-list theorem by Mason’s odd-prime researcher](https://github.com/masonhargrave/open-math-agents/blob/431acce87a67f2d3b39dd88b095c9f4e5b33bff6/research/Erdos1052/exponent13/automation/coverage/passes/20261129T030447Z/finite-complement/FiniteComplement.lean#L93) reuses MassForest.inverse_identity and works with the exact deficit 1/(p+1). For k simple factors it proves p≤3693k−2 for at least one factor. The forest results instead bound a root using path count, maximum width, or a root count and degree bound, even if the total number of vertices is unbounded.
