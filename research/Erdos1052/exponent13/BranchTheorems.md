# Exponent-13 branch theorems

All theorems concern a positive unitary perfect integer n with v₃(n)=13, with 3 the only repeated odd prime, and with neither 23 nor 31 dividing n. Write a=v₂(n).

* For odd a, OMA.ChainCertificate.actual_optional_prime_mem_rows in OuterApplication gives the list of 54 possibilities for the unique additional prime r congruent to 2 modulo 3 outside the mandatory residual set. The result constructs the actual residual support, with the saturation and uniqueness laws and its exact abundancy equation. The 54-way split uses OddChargeBalance, OuterBridge, and OuterCover.
* AllCases proves that 24 of the 54 primes cannot divide any n satisfying these odd-branch hypotheses. Split144383 and Split18047 prove two further exclusions. Actual180623 is a short standalone instance for 180623. Every small-prime coverage assumption and the upper bound on the product over the remaining primes are discharged in this result.
* InventoryBridge identifies the 36 potential small seeds or four large-seed slots provided the 26,692-entry inventory covers all actual bounded primes. PairTable verifies a separate 1,292-case interior slice of this inventory.
* SingletonLink, RootErasure and ChargedSlotLink prove the single-prime-order witness and the arithmetic needed to remove a large witness while reserving the child it supplies.
* FixedSets derives all 55 forced finite subsets, including the degenerate row of the original numerical search, from the elementary closure rules. The fact that each of these forced sets is present does not exhaust the possible larger primes.
* For v₂(a)=20, EvenFermat constructs a prime q dividing both the Fermat number F₂₀ and 2ᵃ+1, with q congruent to 2 modulo 3 and to 1 modulo 2²². EvenActual proves this is the unique prime congruent to 2 modulo 3 in 2ᵃ+1. Its shift q+1 contains exactly one factor of 3, and every other prime divisor r of n congruent to 2 modulo 3 satisfies r≤28620.
