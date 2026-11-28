import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum.Prime

namespace Erdos1052.Research
open Finset

/-- Every selected set supplies a certified lower bound for the dyadic exponent
in the residual balance, even if there are further prime divisors. -/
theorem fixed_dyadic_floor {P F : Finset ℕ} {a k : ℕ} (fixed : F⊆P)
    (prime : ∀ p∈P, p.Prime ∧ p≠2) (cost : 2^k ∣ ∏ p∈F,(p+1))
    (E : (2^a+1)*2^15*(∏ p∈P,(p+1))=2^(a+1)*3^9*(∏ p∈P,p)) :
    14+k ≤ a := by
  have cp : (2^(15+k)).Coprime (3^9*(∏ p∈P,p)) := by
    apply Nat.Coprime.pow_left
    apply Nat.Coprime.mul_right (by decide : Nat.Coprime 2 (3^9))
    exact Nat.Coprime.prod_right (fun p hp =>
      (Nat.coprime_primes Nat.prime_two (prime p hp).1).mpr (prime p hp).2.symm)
  have sub : (∏ p∈F,(p+1)) ∣ ∏ p∈P,(p+1) := by
    rw [← Finset.prod_sdiff (f:=fun p : ℕ => p+1) fixed]
    exact dvd_mul_left _ _
  have d : 2^(15+k)∣2^(a+1)*(3^9*(∏ p∈P,p)) := by
    rw [←mul_assoc,←E,mul_assoc,pow_add]
    exact (mul_dvd_mul_left (2^15) (cost.trans sub)).mul_left _
  have lower := Nat.le_of_dvd (by positivity : 0<2^(a+1)) (cp.dvd_of_dvd_mul_right d)
  have h : 15+k≤a+1 := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp lower
  omega
end Erdos1052.Research
#print axioms Erdos1052.Research.fixed_dyadic_floor
