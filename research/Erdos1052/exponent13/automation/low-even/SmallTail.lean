import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace OMA.LowEvenSmallTail

private theorem divisor_bound {L R t s : ℕ} (hL : 0 < L) (hs : 0 < s)
    (E : L*(t+1)*s = R*t) : t ≤ L*s := by
  have E' : t*(L*s) + L*s = t*R := by linarith only [E]
  have dvd : t ∣ t*(L*s) + L*s := ⟨R,E'⟩
  exact Nat.le_of_dvd (Nat.mul_pos hL hs) ((Nat.dvd_add_right (Nat.dvd_mul_right t (L*s))).mp dvd)

private theorem lone {L R t z : ℕ} (hL : 0<L) (hz : 0<z) (large : 2*L≤t)
    (E : L*(t+1)*(z+1)=R*t*z) : t≤5*L^2 := by
  have hR : L+1≤R := by
    by_contra! h
    have h₁ := Nat.mul_le_mul_right (t*z) (show R≤L by omega)
    have h₂ : 0<L*(t+z+1) := by positivity
    linarith only [E,h₁,h₂]
  have h₁ := Nat.mul_le_mul_right (t*z) hR
  have h₂ := Nat.mul_le_mul_right z large
  have ht : 0<t := by omega
  have h₃ := Nat.mul_le_mul_left L (show t+1≤2*t by omega)
  have cancel : z*t ≤ (4*L)*t := by linarith only [h₁,h₂,h₃,E]
  have bound : z≤4*L := Nat.le_of_mul_le_mul_right cancel ht
  have e : L*(t+1)*(z+1)=(R*z)*t := by linarith only [E]
  have hdiv := divisor_bound hL (Nat.succ_pos z) e
  have h₄ := Nat.mul_le_mul_left L (show z+1≤5*L by omega)
  linarith only [hdiv,h₄]

private theorem two_least {L R t y z : ℕ} (hL : 0<L) (hy : 0<y) (hyz : y≤z) (large : 2*L≤t)
    (E : L*(t+1)*(y+1)*(z+1)=R*t*y*z) : y≤12*L := by
  have hR : L+1≤R := by
    by_contra! h
    have h₁ := Nat.mul_le_mul_right (t*y*z) (show R≤L by omega)
    have h₂ : 0<L*(y*z+(t+1)*(y+z+1)) := by positivity
    linarith only [E,h₁,h₂]
  have h₁ := Nat.mul_le_mul_right (t*y*z) hR
  have h₂ := Nat.mul_le_mul_right (y*z) large
  have ht : 0<t := by omega
  have e := Nat.mul_le_mul (show t+1≤2*t by omega) (show y+z+1≤3*z by omega)
  have h₃ := Nat.mul_le_mul_left L e
  have cancel : y*(t*z) ≤ (12*L)*(t*z) := by linarith only [E,h₁,h₂,h₃]
  exact Nat.le_of_mul_le_mul_right cancel (Nat.mul_pos ht (lt_of_lt_of_le hy hyz))

private theorem two {L R t y z : ℕ} (hL : 0<L) (hy : 0<y) (hz : 0<z)
    (large : 2^262≤t) (lim : L≤2^51)
    (E : L*(t+1)*(y+1)*(z+1)=R*t*y*z) : False := by
  have sorted {v w : ℕ} (hv : 0<v) (hw : 0<w) (hvw : v≤w)
      (F : L*(t+1)*(v+1)*(w+1)=R*t*v*w) : False := by
    have tc : 2*L≤t := by omega
    have small := two_least hL hv hvw tc F
    have bm : L*(v+1)≤(2^51)*(12*2^51+1) := Nat.mul_le_mul lim (by omega)
    have bmax : L*(v+1)≤2^106 := bm.trans (by decide)
    have eq : (L*(v+1))*(t+1)*(w+1)=(R*v)*t*w := by linarith only [F]
    have cut := lone (Nat.mul_pos hL (Nat.succ_pos v)) hw (by omega : 2*(L*(v+1))≤t) eq
    have cap : t ≤ 5*((2:ℕ)^106)^2 := cut.trans (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_left bmax 2))
    exact (by decide : ¬ (2:ℕ)^262 ≤ 5*(2^106)^2) (large.trans cap)
  rcases le_total y z with h|h
  · exact sorted hy hz h E
  · apply sorted hz hy h
    linarith only [E]

private theorem at_most_two {L R t : ℕ} (ys : List ℕ) (positive : 0<L)
    (big : 2^262≤t) (lim : L≤2^51) (valid : ∀y∈ys, 0<y) (len : ys.length≤2)
    (E : L*(t+1)*(ys.map (fun p => p+1)).prod=R*t*ys.prod) : False := by
  cases ys with
  | nil =>
    simp only [List.map_nil,List.prod_nil,Nat.mul_one] at E
    have cut := divisor_bound (R:=R) (t:=t) positive (by decide : 0<(1:ℕ)) (by simpa using E)
    omega
  | cons y tail =>
    have hy : 0<y := valid y (by simp)
    cases tail with
    | nil =>
      simp only [List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,Nat.mul_one] at E
      have cut := lone positive hy (by omega : 2*L≤t) E
      have cap : t ≤ 5*((2:ℕ)^51)^2 := cut.trans (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_left lim 2))
      exact (by decide : ¬ (2:ℕ)^262 ≤ 5*(2^51)^2) (big.trans cap)
    | cons z more =>
      have hz : 0<z := valid z (by simp)
      cases more with
      | nil =>
        simp only [List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,Nat.mul_one] at E
        apply two (R:=R) positive hy hz big lim
        linarith only [E]
      | cons w tail =>
        simp only [List.length_cons] at len
        omega

/-- If the least factor of a positive list obeys the complement-gap bound and the
initial dyadic scale bounds the first stripped coefficient, four factors are necessary. -/
theorem four_le {A B t d : ℕ} {ps : List ℕ}
    (apos : 0<A) (big : 2^262≤t) (scale : A*(3*d+2) ≤ 2^51)
    (good : ∀ p∈ps, 0<p)
    (small : ∃ x∈ps, x≤(d+1)*ps.length-2)
    (E : A*(t+1)*(ps.map (fun p => p+1)).prod = B*t*ps.prod) : 4≤ps.length := by
  by_contra! hlen
  obtain ⟨x,hx,bx⟩ := small
  have perm := List.perm_cons_erase hx
  let rest := ps.erase x
  have p : ps.Perm (x::rest) := perm
  have plen := p.length_eq
  have bl := Nat.mul_le_mul_left (d+1) (show ps.length≤3 by omega)
  have xmax : x≤3*d+1 := by omega
  have slim : A*(x+1)≤2^51 :=
    (Nat.mul_le_mul_left A (show x+1≤3*d+2 by omega)).trans scale
  have positive : 0<A*(x+1) := Nat.mul_pos apos (Nat.succ_pos _)
  have len : rest.length≤2 := by simpa using (show (x::rest).length≤3 by omega)
  have valid : ∀ y∈rest, 0<y := fun y hy => good y (p.mem_iff.mpr (List.mem_cons_of_mem _ hy))
  have eqp := (p.map (fun p : ℕ => p+1)).prod_eq
  have eqr := p.prod_eq
  rw [eqp,eqr] at E
  simp only [List.map_cons,List.prod_cons] at E
  apply at_most_two (R:=B*x) rest positive big slim valid len
  linarith only [E]

#print axioms four_le
end OMA.LowEvenSmallTail
