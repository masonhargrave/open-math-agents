# Closing the large support table

This note concerns the proposed 26,692-entry support at optional charged prime 383 in the odd exponent-13 branch with both 23 and 31 absent. The cutoff is $T=10^{14}$. The support table has six fixed vertices, $11,43,47,53,71,383$. The only unavailable child is 11, already supplied by 43.

## Size of the exhaustive calculation

Each nonfixed prime $p$ has $p+1=2^i m$ with $i>0$ and $m$ a squarefree product of permitted children smaller than $p$. The bound $m\le (T+1)/2$ allows a sorted subset recursion with early termination. The following counts come from the Python replay.

| Number of children | Bounded subsets |
|---:|---:|
| 0 | 1 |
| 1 | 21,633 |
| 2 | 97,674 |
| 3 | 126,555 |
| 4 | 62,753 |
| 5 | 11,125 |
| 6 | 479 |
| **Total** | **320,220** |

These subsets yield 1,322,781 dyadic shifts at or below $T$. Among them, 639,709 fail the necessary residue $p\equiv1\pmod3$. Of the 683,072 remaining shifts, the source-conflict check removes 385,585 before any primality calculation. On the surviving child sets there are 26,686 listed parents, two forbidden primes and 270,799 composites. The Python classification can be reproduced with `python3 census.py` and `python3 fermat_census.py` beside the other project source files.

A child pair conflicts when the two descendant branches supply one child from distinct parents, or when one direct child is also supplied inside the other child's descendants. The 50,476 incompatible child pairs have witnesses at 84 different shared children. They eliminate 202,463 of the bounded subsets. The complete count includes 34,748 prime shifts excluded by such conflicts.

## Compact compositeness test

First test the 24 odd primes up to 97 for proper divisibility. This eliminates 205,284 of the 270,799 composite shifts on compatible child sets. A failure of $2^{p-1}\equiv1\pmod p$ eliminates another 65,510. Each of the five exceptions has a short factor witness.

| Candidate | Proper divisor |
|---:|---:|
| 196093 | 157 |
| 536870911 | 233 |
| 137438953471 | 223 |
| 2199023255551 | 13367 |
| 8796093022207 | 431 |

The Lean theorem `OMA.BigSupport.not_prime_of_compositeCheck` proves the soundness of the combined trial-factor and Fermat test for every input. The concrete theorem `pseudoprime_exceptions` checks all five exceptions. The complete count of 270,799 is external arithmetic until the subset-to-test enumeration is replayed by the kernel.

## How to complete the finite proof

1. Use `support_enumeration_complete` to reduce actual support membership to downward closure under the admissible shift rule. Store the candidate inventory in sorted order and check the actual fixed vertices and the one occupied source against it.
2. Enumerate increasing child lists with a running product, stopping whenever the next candidate would exceed $(T+1)/2$. Prove the streaming computation covers every bounded squarefree product. The project has a generic completeness theorem for sorted streaming and a bounded dyadic-exponent theorem.
3. Reject incompatible subsets by certifying explicit descending edges to a repeated source. A path checker validates prime membership, divisibility of the preceding successor, and strict decrease. Shared primality certificates and previously checked paths can service more than one child pair.
4. For each compatible product, check only powers $2^i$ below the product-dependent cutoff. Accept the shifted number if it lies in the concrete support, if it is forbidden under the branch hypotheses, if it fails the residue test, or if the sound compositeness test succeeds. The checked lookup tree in `FastSupport.lean` provides sound membership tests. Its numeric product recursion can share the same dyadic tests without rebuilding a finset at each node.
5. Partition the remaining workload by a specified child, an interval for another child, or the least child. Verify exhaustive coverage of these blocks with the streaming theorem. The upper-quarter single-child block illustrates a region where the cutoff determines the dyadic exponent without enumeration. All subsequent abundancy tests rely on separate inequalities.

The table projections already checked by Lean identify all 2,603 possible residue-19 anchor entries and all 4,115 upper-quarter children in the full literal inventory. The upper-quarter prime-parent theorem leaves 284 possible parents, all in that inventory. Arithmetic coverage for the other child products and formal interval closure are separate obligations.

## First interior block

Fix 43 as one child and take another child $y>(T+1)/172$. The two distinct odd primes 43 and $y$ divide $p+1$. If $p≤ T$, then $p+1=86y$ and $y≤ (T+1)/86$. The literal inventory has 1,292 such $y$. Exactly 50 candidate parents occur in the inventory. For 937 rejected parents the trial list supplies a proper divisor. Another 258 fail base-2 Fermat. The remaining 47 candidates have a descending path from $y$ to an earlier supplier $s$ of 43, with $s≤ y<p$. These use 37 intermediate primes; their Lucas certificates share dependencies. The distinct vertices $s$ and $p$ would supply the same child in an actual support.

## Size of a complete collision certificate

For each incompatible pair, choose a shortest path witness and share equal paths. Only 6,465 possible children need annotations. A row records the starting child, the shared child whose supplier is in conflict, and an index to the descending path. The 20,853 rows share 3,303 paths. The paths contain 7,830 vertex indices in total and have length at most eight. A starting child has at most ten annotations. A checker can compare annotations for two nominated children and also detect when a direct child already has a supplier inside another child’s descendants.

Using 16-bit indices into the 26,692-vertex inventory, the annotations take 125,118 bytes. The shared paths take 18,963 bytes with one length byte per path. These two tables compress separately to 70,593 and 10,664 bytes. Alternatively, explicitly listing both endpoint indices, the shared child, and two path indices for every conflicting pair would use 504,760 bytes before compression. The explicit pair table is optional.

Across all selected paths, 1,479 distinct primes occur as intermediate vertices or shared children. Building Lucas–Pratt certificates recursively with direct primality tests below 10,000 gives 3,475 distinct prime-proof nodes, including 2,831 above the direct-test cutoff. Their factorizations contain 15,622 prime-factor occurrences. These size estimates come from `witness_sizes.py`. The abstract soundness of a path does not require it to be shortest.
