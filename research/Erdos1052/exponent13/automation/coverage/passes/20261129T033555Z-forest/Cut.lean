import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace OMA.TwoPathCut

/-- Binary displacement from the first vertex after dividing the final vertex
by 2 raised to the cumulative exponent of all edges. -/
def loss : List ℕ → ℚ
  | [] => 0
  | k :: ks => (1 + loss ks) / 2^k

inductive Chain : ℕ → List ℕ → ℕ → Prop
  | stop (u : ℕ) : Chain u [] u
  | next {u v z k : ℕ} {ks : List ℕ} (positive : 0 < k)
    (edge : v + 1 = 2^k*u) (rest : Chain v ks z) : Chain u (k::ks) z

theorem endpoint {u ks z} (p : Chain u ks z) :
    (z:ℚ) / 2^ks.sum = (u:ℚ) - loss ks := by
  induction p with
  | stop u => simp [loss]
  | @next u v z k ks _ edge _ ih =>
    have eqn : (v:ℚ)+1=2^k*u := by exact_mod_cast edge
    simp only [List.sum_cons,pow_add,loss]
    rw [mul_comm ((2:ℚ)^k),← div_div, ih]
    field_simp
    linarith [eqn]

theorem loss_bounds {u ks z} (p : Chain u ks z) : 0 ≤ loss ks ∧ loss ks ≤ 1 := by
  induction p with
  | stop u => norm_num [loss]
  | @next u v z k ks hk _ _ ih =>
    have two : (2:ℚ) ≤ 2^k := by exact_mod_cast (Nat.pow_le_pow_right (by decide : 0<2) hk : 2^1 ≤ 2^k)
    constructor
    · exact div_nonneg (by linarith [ih.1]) (by positivity)
    · change (1+loss ks)/2^k≤1
      rw [div_le_iff₀ (by positivity)]; linarith [ih.2]

theorem first_edge_loss {u k ks z} (p : Chain u (k::ks) z) :
    0 ≤ loss (k::ks) ∧ loss (k::ks) * (2:ℚ)^k ≤ 2 := by
  constructor
  · exact (loss_bounds p).1
  · cases p with
    | next _ _ tail =>
      have h := (loss_bounds tail).2
      simp [loss, (by positivity : (2:ℚ)^k ≠ 0)]
      linarith

/-- Integer separation for two positive normalized endpoints. At a cut, any
dyadic correction and first-edge errors must pay the full integer gap. -/
theorem cut_gap {u v D H : ℕ} {x y E : ℚ}
    (hD : 0<D) (hH : 0<H) (hE : 0<E) (hx : 0≤x) (hy : 0≤y)
    (_xu : x≤u) (yv : y≤v)
    (eqn : (D:ℚ)*((u:ℚ)-x)*((v:ℚ)-y)=H+E) :
    1 ≤ (D:ℚ)*v*x + (D:ℚ)*u*y + E := by
  have hD' : (0:ℚ)<D := by exact_mod_cast hD
  have hH' : (0:ℚ)<H := by exact_mod_cast hH
  have ma := mul_le_mul (show (u:ℚ)-x ≤ u by linarith) (show (v:ℚ)-y≤v by linarith)
    (show 0≤(v:ℚ)-y by linarith) (show (0:ℚ)≤u by positivity)
  have da := mul_le_mul_of_nonneg_left ma hD'.le
  have lt : H < D*u*v := by exact_mod_cast (show (H:ℚ)<D*u*v by nlinarith)
  have one : (H:ℚ)+1 ≤ (D:ℚ)*u*v := by exact_mod_cast Nat.succ_le_of_lt lt
  nlinarith [mul_nonneg (mul_nonneg hD'.le hx) hy]

/-- If the binary correction is small, one of the next edge exponents on
two independently varying ordinary paths is bounded by the opposite vertex. -/
theorem next_edge {u v D H a k h z w : ℕ} {ks hs : List ℕ}
    (hu : 0<u) (hv : 0<v) (hD : 0<D) (hH : 0<H)
    (p : Chain u (k::ks) z) (q : Chain v (h::hs) w)
    (source : (D:ℚ)*((z:ℚ)/2^(k::ks).sum)*((w:ℚ)/2^(h::hs).sum) =
      H+(H:ℚ)/2^a) :
    2^a ≤ 3*H ∨ 2^k ≤ 6*D*v ∨ 2^h ≤ 6*D*u := by
  rw [endpoint p,endpoint q] at source
  have xp:=first_edge_loss p
  have yp:=first_edge_loss q
  have gap := cut_gap hD hH (show (0:ℚ)<(H:ℚ)/2^a by positivity) xp.1 yp.1
    ((loss_bounds p).2.trans (by exact_mod_cast hu)) ((loss_bounds q).2.trans (by exact_mod_cast hv)) source
  by_contra! fail
  obtain ⟨fa,fk,fh⟩ := fail
  have fa' : (3:ℚ)*H < 2^a := by exact_mod_cast fa
  have fk' : (6:ℚ)*D*v < 2^k := by exact_mod_cast fk
  have fh' : (6:ℚ)*D*u < 2^h := by exact_mod_cast fh
  have smallE : (H:ℚ)/2^a < 1/3 := (div_lt_iff₀ (by positivity)).mpr (by linarith)
  have little {m k : ℕ} {t : ℚ} (ht : 0≤t) (htk : t*(2:ℚ)^k≤2)
      (cap : (6:ℚ)*D*m<2^k) : (D:ℚ)*m*t<1/3 := by
    by_cases zero : t=0
    · simp [zero]
    have zpos : 0<t := lt_of_le_of_ne ht (Ne.symm zero)
    have strict := mul_lt_mul_of_pos_right cap zpos
    nlinarith
  linarith [little xp.1 xp.2 fk',little yp.1 yp.2 fh']

#print axioms OMA.TwoPathCut.endpoint
#print axioms OMA.TwoPathCut.next_edge
end OMA.TwoPathCut
