# A small prime in a finite normalized-31 complement

Suppose the two distinguished ordinary prime paths start at 23 and 47. Every successor v is prime, at least 929, and satisfies v + 1 = 2ᵉu with e ≥ 1 for its predecessor u. At exponent a ≥ 32 assume the exact normalized-31 product equation

    (2ᵃ + 1) · mass(path23) · mass(path47) · M = (2237301/2097152) · 2ᵃ.

Here M is precisely the product of (p + 1)/p over the remaining finite list of simple primes. If the list has length k, it contains a prime p ≤ 3693k − 2. For k = 1 this recovers 3691. For k = 2 it gives 7384. No upper bound for k or the exponent a follows from this result alone. To apply the theorem to an original unitary perfect number, both paths and the stated factorization of the complete complementary mass still have to be exhibited.

The general theorem holds for any positive integer d and list of integers at least two: a product greater than (d+1)/d forces an entry at most (d+1)k − 2. It allows any ordering and does not assume distinct entries. The strict mass gap itself rules out the empty list. The reciprocal of each abundance factor is 1 − 1/(p+1). The finite product of these reciprocals is at least 1 − Σ 1/(p+1). The mass gap therefore implies Σ 1/(p+1) > 1/(d+1). If every p+1 were at least (d+1)k, this sum would be at most k/((d+1)k), a contradiction.

The product inequality is the classical Weierstrass product inequality. The formalization reuses Mathlib's list sum comparison and inverse monotonicity, Mason's normalized31_extra_mass in Joint23and47, and the inverse-product identity in MassForest. The new contribution here is the formal quantitative corollary with the additive constant −2 in this normalized branch. No literature-priority claim is made for the elementary general inequality. [Weierstrass product inequality](https://mathworld.wolfram.com/WeierstrassProductInequality.html)

The three new declarations in namespace OMA.MassForest are reciprocal_product_lower, small_factor_of_abundance_gap and normalized31_finite_complement. They were checked with the standard Lean axioms propext, Classical.choice and Quot.sound. The complete local dependency chain is Cut, Balance, Joint23and47, MassForest, FiniteComplement. Independent arbitrary-length chain and branching arguments are separate.

With the pinned Lean and Mathlib project installed, extract the source archive and run from that directory:

    MATHLIB_ROOT=/path/to/pinned/formal-conjectures bash replay.sh /tmp/finite-complement-verification

The archive contains complete Lean sources, exact verified compiler logs, toolchain pins, SHA-256 checksums, and records of the two superseded development failures. This is a verified intermediate lemma; it is not an official upstream result or a closure of the original exponent-13 assignment.
