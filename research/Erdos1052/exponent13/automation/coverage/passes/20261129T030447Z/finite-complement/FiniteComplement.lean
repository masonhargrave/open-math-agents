import MassForest
import Mathlib.Algebra.Order.BigOperators.Group.List

namespace OMA.MassForest

/-- Exact reciprocal loss of a single ordinary prime factor. -/
def reciprocalLoss (p : ℕ) : ℚ := 1 / ((p:ℚ)+1)

def reciprocalSum (xs : List ℕ) : ℚ := (xs.map reciprocalLoss).sum

theorem reciprocal_product_lower (xs : List ℕ) :
    1 - reciprocalSum xs ≤ inverse xs := by
  induction xs with
  | nil => simp [reciprocalSum,inverse]
  | cons p xs ih =>
    have pos : 0 < (p:ℚ)+1 := by positivity
    have non : 0 ≤ (p:ℚ)/(p+1) := by positivity
    have q : (p:ℚ)/(p+1) = 1 - reciprocalLoss p := by
      unfold reciprocalLoss
      field_simp
      ring
    have tail : 0 ≤ reciprocalSum xs := by
      unfold reciprocalSum
      apply List.sum_nonneg
      intro j hj
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp hj
      unfold reciprocalLoss
      positivity
    have single : 0 ≤ reciprocalLoss p := by unfold reciprocalLoss; positivity
    have step := mul_le_mul_of_nonneg_left ih non
    rw [q] at step
    change 1-(reciprocalLoss p+reciprocalSum xs) ≤ (p:ℚ)/(p+1)*inverse xs
    rw [q]
    nlinarith only [step,mul_nonneg single tail]

/-- A reciprocal-mass gap forces an explicit small member in any finite complement. -/
theorem small_factor_of_abundance_gap {xs : List ℕ} {d : ℕ} (hd : 0<d)
    (good : ∀ p∈xs,2≤p) (gap : ((d:ℚ)+1)/d < abundance xs) :
    ∃ p∈xs, p≤(d+1)*xs.length-2 := by
  have dp : (0:ℚ)<d := by exact_mod_cast hd
  have dp1 : 0<(d:ℚ)+1 := by positivity
  have nonempty : 0<xs.length := by
    by_contra! empty
    have e : xs=[] := List.length_eq_zero_iff.mp (by omega)
    subst xs
    simp only [abundance,List.map_nil,List.prod_nil] at gap
    have m := (div_lt_iff₀ dp).mp gap
    linarith
  have kp : (0:ℚ)<xs.length := by exact_mod_cast nonempty
  have non : ∀ ys : List ℕ, 0 ≤ inverse ys := by
    intro ys
    induction ys with
    | nil => simp [inverse]
    | cons p ys ih => exact mul_nonneg (show (0:ℚ) ≤ p/(p+1) by positivity) ih
  have id := inverse_identity good
  have invpos : 0<inverse xs := by
    have ne : inverse xs ≠ 0 := by
      rintro zero
      rw [zero,mul_zero] at id
      norm_num at id
    exact lt_of_le_of_ne (non xs) ne.symm
  have invlt := mul_lt_mul_of_pos_right ((div_lt_iff₀ dp).mp gap) invpos
  have rhs : abundance xs*(d:ℚ)*inverse xs=d := by
    rw [mul_comm (abundance xs),mul_assoc,id,mul_one]
  rw [rhs] at invlt
  have lower := mul_le_mul_of_nonneg_left (reciprocal_product_lower xs) dp1.le
  have sgt : 1<((d:ℚ)+1)*reciprocalSum xs := by linarith only [invlt,lower]
  by_contra! far
  let D : ℚ := ((d:ℚ)+1)*xs.length
  have denom : 0<D := mul_pos dp1 kp
  have per (p : ℕ) (hp : p∈xs) : reciprocalLoss p≤1/D := by
    have big := far p hp
    have n : (d+1)*xs.length ≤ p+1 := by omega
    have nr := (show ((d:ℚ)+1)*xs.length ≤ (p:ℚ)+1 by exact_mod_cast n)
    exact one_div_le_one_div_of_le denom nr
  have upper := List.sum_le_sum per
  change reciprocalSum xs ≤ (xs.map (fun _ => 1/D)).sum at upper
  have csum (ys : List ℕ) : (ys.map (fun _ => 1/D)).sum=(ys.length:ℚ)*(1/D) := by
    induction ys with
    | nil => simp
    | cons p ys ih => simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_succ,ih]; ring
  rw [csum] at upper
  have cap := mul_le_mul_of_nonneg_left upper dp1.le
  have close : ((d:ℚ)+1)*(xs.length*(1/D))=1 := by
    dsimp [D]
    field_simp
  rw [close] at cap
  exact (not_lt_of_ge cap) sgt

open OMA.TwoPathCut

/-- Normalized joint-31 source after two supplied 23/47 paths and any finite complement. -/
theorem normalized31_finite_complement {a z w : ℕ} {ks hs extra : List ℕ}
    (ha : 32≤a) (p : Above 23 ks z) (q : Above 47 hs w)
    (simple : ∀ t∈extra, t.Prime)
    (source : ((2:ℚ)^a+1)*(mass 23 ks * mass 47 hs * abundance extra) =
      (2237301/2097152 : ℚ)*2^a) :
    ∃ t∈extra, t≤3693*extra.length-2 := by
  exact small_factor_of_abundance_gap (d:=3692) (by decide)
    (fun t ht => (simple t ht).two_le) (by convert! normalized31_extra_mass ha p q source using 1; norm_num)

end OMA.MassForest
#print axioms OMA.MassForest.reciprocal_product_lower
#print axioms OMA.MassForest.small_factor_of_abundance_gap
#print axioms OMA.MassForest.normalized31_finite_complement
