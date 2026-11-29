# A short charge-potential certificate for high-only-31

This candidate covers v₃(n)=13 with 3 the only repeated odd prime, 31∣n, 23∤n, 43∤n, on the published high cells v₂(a)=20, v₂(a)=24 or 2³³∣a, with a=v₂(n). For this calculation take a≥64. The normalized 31 support has least member p=47,53 or 61. Remove p and the exceptional charged seed exceeding 260000000000000. The [published audit](GAP-45.md) explains the remaining budget at 3. The table gives an independent exact-arithmetic certificate for the sharp numerical bound on the remaining charged-prime product.

| p | Remaining budget b | Multiplier λ | Primes with positive excess | Strict zero-charge gap |
|---|---|---|---|---|
| 47 | 6 | 174/173 | 53, 71, 131 | M₀>299/298 |
| 53 | 4 | 192/191 | 71, 131, 173 | M₀>55/54 |
| 61 | 7 | 282/281 | 71, 131, 173, 191, 263 | M₀>119/118 |

For a charged prime q write c(q)=v₃(q+1)≥1, w(q)=(q+1)/q and E(q)=max(1,w(q)/λ^c(q)). For a finite set Q of distinct eligible charged primes with ∑c(q)≤b, multiply the pointwise inequalities to obtain ∏w(q)≤λ^b·∏E(q), where the last product runs over the finite positive-excess list in the table. Once q is at least the denominator of λ, w(q)≤λ and hence E(q)=1. Enumerating smaller q requires only primality, q>p, q≡2 mod 3 and the listed forbidden successor factors. Exact rational evaluation gives exactly the three upper bounds found by the independent knapsack method.

The source and complete output can be replayed with Python 3 in this directory. The script requires only the standard library and compares all six strict bounds against the original candidate output. [Dual calculation](high31_potential.py) · [Exact output](high31-potential.json) · [Independent knapsack calculation](high31_zero_charge.py)

To finish in Lean, formalize the finite-pointwise inequality and multiply over the genuine charged set. Derive its distinctness, exclusions and cost bound from the original number, then split the exact balance into the prime p, exceptional seed, charged product, and all remaining zero-charge primes. Applying the finite-complement lemma finally bounds one zero-charge prime by (d+1)k₀−2. The gap does not provide an absolute upper bound on k₀. Both numerical certificates are exact and agree. Their original-number composition is pending kernel verification.
