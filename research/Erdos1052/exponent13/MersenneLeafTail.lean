import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

namespace Erdos1052.Research

open Finset

private theorem product_lower_bound (s : Finset ℕ) (f : ℕ → ℚ)
    (nonnegative : ∀ j, 0 ≤ f j) (atMostOne : ∀ j, f j ≤ 1) :
    1 - ∑ j ∈ s, f j ≤ ∏ j ∈ s, (1 - f j) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [sum_insert hj, prod_insert hj]
    have sum0 : 0 ≤ ∑ k ∈ s, f k := Finset.sum_nonneg (fun i _ => nonnegative i)
    have mul := mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr (atMostOne j))
    nlinarith [mul_nonneg (nonnegative j) sum0]

/-- Bound all omitted Mersenne leaves with exponents K+2j at once. For such a leaf
the chain upper bound is (1 - x*(1/4)^j)⁻¹, with x = 2/2^K. -/
theorem mersenne_leaf_tail (s : Finset ℕ) {x : ℚ} (hx : 0 ≤ x) (hx' : x < 3/4) :
    ∏ j ∈ s, (1 - x*(1/4 : ℚ)^j)⁻¹ ≤ (1 - (4/3)*x)⁻¹ := by
  obtain ⟨n, sub⟩ := Finset.exists_nat_subset_range s
  have geo := geom_sum_mul_of_le_one (by norm_num : (1/4 : ℚ) ≤ 1) n
  have small := Finset.sum_le_sum_of_subset_of_nonneg sub
    (f := fun j : ℕ => (1/4 : ℚ)^j) (fun j _ _ => by positivity)
  have rem : 0 ≤ (1/4 : ℚ)^n := by positivity
  have sum_bound : ∑ j ∈ s, (1/4 : ℚ)^j ≤ 4/3 := by linarith
  have sum_mul := mul_le_mul_of_nonneg_left sum_bound hx
  rw [Finset.mul_sum] at sum_mul
  have prod_bound := product_lower_bound s (fun j => x*(1/4 : ℚ)^j)
    (fun j => by positivity) (fun j => by
      have h := pow_le_one₀ (by norm_num : (0:ℚ)≤1/4) (by norm_num : (1/4:ℚ)≤1) (n:=j)
      nlinarith [mul_le_mul_of_nonneg_left h hx])
  have lower : 1-(4/3)*x ≤ ∏ j ∈ s, (1 - x*(1/4 : ℚ)^j) := by linarith
  have pos : 0 < 1-(4/3)*x := by linarith
  rw [Finset.prod_inv_distrib]
  exact inv_anti₀ pos lower

#print axioms mersenne_leaf_tail

end Erdos1052.Research
