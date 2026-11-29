# Reading the two-path and forest proofs

The starting equation is the normalized 31 equation with ordinary prime paths from 23 and 47, with every later vertex on these paths at least 929. See the exact [two-path hypotheses](Joint23and47.lean#L83) and [source identity](Joint23and47.lean#L101). The coverage conclusions below use an honest account of the full complementary product. They do not imply an exponent bound without a bound on the complexity and structure of the remaining support.

| Mathematical result | Lean source |
| --- | --- |
| Two distinguished paths alone cannot reach the required abundance for a≥12 | [normalized31_excludes_exact_two_paths](Joint23and47.lean#L83) |
| For a≥32, the remaining product exceeds 3693/3692; a single additional prime is at most 3691 | [normalized31_extra_mass](Joint23and47.lean#L101) and [single_extra_prime](Joint23and47.lean#L119) |
| For any finite s, some root of a complementary cover by s paths is at most 7386s, independently of the individual lengths | [normalized31_many_paths](Paths.lean#L51) |
| For maximum layer width W, the first generation has a vertex at most 7386W, independently of the number of generations | [normalized31_width](Width.lean#L68) |
| For a finite forest with R roots and the specified generation contraction K, some root is at most 3693KR | [normalized31_forest](Branching.lean#L79) |
| For general odd divisibility edges and up to two or three children per parent, K is 4 or 12 | [binary and ternary bounds](Children.lean#L31), [even quotients](Branching.lean#L4) |
| For exact ordinary edges and any fixed maximum degree b, K is 2^b, without a bound on generation width | [ordinary contraction](Children.lean#L93) |
| Cover paths may overlap when used to upper-bound the true product | [mass_of_covered_support](Width.lean#L29) |
| The product-to-weight inequality works for any rational gap 1+1/d | [root_bound_of_cost](MassForest.lean#L98) |
| A finite complementary list of k individual factors contains a prime at most 3693k−2 | [FiniteComplement.lean, independent companion proof](https://github.com/masonhargrave/open-math-agents/blob/431acce87a67f2d3b39dd88b095c9f4e5b33bff6/research/Erdos1052/exponent13/automation/coverage/passes/20261129T030447Z/finite-complement/FiniteComplement.lean#L93) |

Here “ordinary” means q+1=2ᵉp with e≥1. For the path and width bounds it suffices that q+1≥2p. All roots, edges and other factors used to represent the remaining product must be supplied or justified separately. A width bound follows from a covering graph with that many vertices per generation and the specified growth in successive lower bounds. R is the number of root occurrences if an unfolding repeats vertices. For an empty cover, the strict mass gap and source equality are incompatible.

The older general two-path cut results may also be inspected directly. [Cut.lean](Cut.lean) contains the integral separation and the next-edge alternative. [Balance.lean](Balance.lean) proves the telescoping formula and connects it to the exact mass. [LimitCut.lean](LimitCut.lean) gives a next-edge restriction for a rational product of two real limits with explicit tail bounds. [README.md](README.md) records the prior-work comparisons, constants, coverage caveats and clean replay command. The byte-exact complete compilation receipts for the forest and its dependencies are in [ManyPathForest.zip](ManyPathForest.zip).
