import Cut
import Mathlib.Data.Real.Basic

namespace OMA.TwoPathCut

/-- Exact rational product: a pair of nontrivial real tails cannot both begin
with an arbitrarily large binary jump relative to the opposite current vertex. -/
theorem rational_limit_next_edge {u v D H k h : ℕ} {x y : ℝ}
    (hD : 0<D) (hv : 0<v)
    (xp : 0<x) (xu : x≤u) (yp : 0≤y)
    (xcap : x*(2:ℝ)^k≤2) (ycap : y*(2:ℝ)^h≤2)
    (source : (D:ℝ)*((u:ℝ)-x)*((v:ℝ)-y)=H) :
    2^k ≤ 4*D*v ∨ 2^h ≤ 4*D*u := by
  have dpos : (0:ℝ)<D := by exact_mod_cast hD
  have vpos : (0:ℝ)<v := by exact_mod_cast hv
  have part := mul_le_mul_of_nonneg_left (show (v:ℝ)-y≤v by linarith)
    (show 0≤(u:ℝ)-x by linarith)
  have smaller := mul_lt_mul_of_pos_right (show (u:ℝ)-x<u by linarith) vpos
  have strict := mul_lt_mul_of_pos_left (lt_of_le_of_lt part smaller) dpos
  have less : (H:ℝ)<D*u*v := by simpa [← source,mul_assoc] using strict
  have integer : H<D*u*v := by exact_mod_cast less
  have pay : (H:ℝ)+1≤D*u*v := by exact_mod_cast Nat.succ_le_of_lt integer
  have non := mul_nonneg (mul_nonneg dpos.le xp.le) yp
  have gap : 1≤(D:ℝ)*v*x + (D:ℝ)*u*y := by nlinarith [source,pay,non]
  by_contra! fail
  obtain ⟨fk,fh⟩ := fail
  have fk' : (4:ℝ)*D*v < 2^k := by exact_mod_cast fk
  have fh' : (4:ℝ)*D*u < 2^h := by exact_mod_cast fh
  have little {m t : ℕ} {b:ℝ} (bp : 0≤b) (bc : b*2^t≤2)
      (c : (4:ℝ)*D*m<2^t) : (D:ℝ)*m*b<1/2 := by
    by_cases zero : b=0
    · simp [zero]
    have strict' := mul_lt_mul_of_pos_right c (lt_of_le_of_ne bp (Ne.symm zero))
    nlinarith
  linarith [little xp.le xcap fk',little yp ycap fh']

#print axioms OMA.TwoPathCut.rational_limit_next_edge
end OMA.TwoPathCut
