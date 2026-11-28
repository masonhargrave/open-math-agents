import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace OMA.ExponentThirteenParent

/-- First multiplier at or above j for which k*c = 1 modulo three.
When c is coprime to three, one of the three tested residues works. -/
def adjust (j c : ℕ) : ℕ :=
  if (j*c)%3=1 then j else if ((j+1)*c)%3=1 then j+1 else j+2

/-- First allowed parent integer above the cutoff. Primality is not required
when using this integer to upper-bound the contribution of a prime parent. -/
def firstParent (T c : ℕ) : ℕ :=
  adjust ((T+1)/(2*c)+1) c * (2*c) - 1

theorem adjust_spec {j c : ℕ} (hc : c%3≠0) :
    j ≤ adjust j c ∧ adjust j c ≤ j+2 ∧ (adjust j c*c)%3=1 := by
  have cj : c%3=1 ∨ c%3=2 := by have := Nat.mod_lt c (by decide : 0<3); omega
  have jj : j%3=0 ∨ j%3=1 ∨ j%3=2 := by have := Nat.mod_lt j (by decide : 0<3); omega
  have residue : (j*c)%3=1 ∨ ((j+1)*c)%3=1 ∨ ((j+2)*c)%3=1 := by
    rw [Nat.mul_mod j c, Nat.mul_mod (j+1) c, Nat.mul_mod (j+2) c,
      Nat.add_mod j 1, Nat.add_mod j 2]
    rcases cj with c1|c2 <;> rcases jj with j0|j1|j2 <;>
      simp only [*] <;> decide
  unfold adjust
  split
  · exact ⟨le_rfl,by omega,by assumption⟩
  · split
    · exact ⟨by omega,by omega,by assumption⟩
    · rename_i h1
      exact ⟨by omega,le_rfl,(residue.resolve_left (by assumption)).resolve_left h1⟩

theorem adjust_minimal {j c k : ℕ} (hj : j ≤ k) (hk : (k*c)%3=1) : adjust j c ≤ k := by
  unfold adjust
  split
  · exact hj
  · rename_i h0
    split
    · by_contra! bad
      have : k=j := by omega
      exact h0 (this ▸ hk)
    · rename_i h1
      by_contra! bad
      have : k=j ∨ k=j+1 := by omega
      rcases this with h|h
      · exact h0 (h ▸ hk)
      · exact h1 (h ▸ hk)

/-- The exact parameterization used to skip impossible large parents in the
support enumeration. -/
theorem uncharged_parent_parameter {p c : ℕ} (pc : c.Prime) (hc : 3<c)
    (pp : p.Prime) (hp : p%3=1) (edge : c∣p+1) :
    ∃ k : ℕ, p+1=k*(2*c) ∧ p=2*k*c-1 ∧ (k*c)%3=1 := by
  have co := (Nat.Prime.mod_two_eq_one_iff_ne_two pc).mpr (show c≠2 by omega)
  have po := (Nat.Prime.mod_two_eq_one_iff_ne_two pp).mpr (show p≠2 by rintro rfl; contradiction)
  obtain ⟨v,ev⟩ := edge
  have e : (p+1)%2=0 := by omega
  rw [ev,Nat.mul_mod,co,one_mul,Nat.mod_mod] at e
  let k := v/2
  have vk : v=2*k := by dsimp [k]; omega
  have repr : p+1=k*(2*c) := by rw [ev,vk]; ring
  have repr' : p+1=2*(k*c) := by rw [repr]; ring
  have m : (2*(k*c))%3=2 := by rw [←repr',Nat.add_mod,hp]
  rw [Nat.mul_mod] at m
  have hrs : (k*c)%3=1 := by have := Nat.mod_lt (k*c) (by decide : 0<3); omega
  refine ⟨k,repr,?_,hrs⟩
  rw [mul_assoc,←repr']
  omega

theorem firstParent_gt {T c : ℕ} (hc : 3<c) (hmod : c%3≠0) : T < firstParent T c := by
  let j := (T+1)/(2*c)+1
  have hpos : 0<2*c := by omega
  have hsmall : (T+1)/(2*c)<j := by dsimp [j]; omega
  have base := (Nat.div_lt_iff_lt_mul hpos).mp hsmall
  have growth := Nat.mul_le_mul_right (2*c) (adjust_spec (j:=j) hmod).1
  change T < adjust j c * (2*c) - 1
  omega

theorem firstParent_le {T p c : ℕ} (pc : c.Prime) (hc : 3<c) (pp : p.Prime)
    (pT : T<p) (hp : p%3=1) (edge : c∣p+1) : firstParent T c ≤ p := by
  obtain ⟨k,repr,_,rk⟩ := uncharged_parent_parameter pc hc pp hp edge
  have hpos : 0<2*c := by omega
  have hsmall : T+1 < k*(2*c) := by omega
  have base := (Nat.div_lt_iff_lt_mul hpos).mpr hsmall
  have strong := Nat.mul_le_mul_right (2*c) (adjust_minimal (j:=(T+1)/(2*c)+1) (by omega) rk)
  unfold firstParent
  omega

/-- Standalone rational form of the monotone tail bound used by the
earlier OMA.ChainCertificate.tail_anti chain lemma. -/
theorem uncharged_parent_weight_le {T p c : ℕ} (pc : c.Prime) (hc : 3<c) (pp : p.Prime)
    (pT : T<p) (hp : p%3=1) (edge : c∣p+1) :
    ((p:ℚ)+1)/((p:ℚ)-1) ≤ ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) := by
  have c3 : c%3≠0 := by
    intro z
    have e := (Nat.prime_dvd_prime_iff_eq Nat.prime_three pc).mp (Nat.dvd_of_mod_eq_zero z)
    omega
  have positive : 2 ≤ firstParent T c := by
    have first := (adjust_spec (j:=(T+1)/(2*c)+1) c3).1
    have atLeast : 1 ≤ adjust ((T+1)/(2*c)+1) c := (Nat.le_add_left 1 _).trans first
    have h := Nat.mul_le_mul_right (2*c) atLeast
    rw [Nat.one_mul] at h
    unfold firstParent
    omega
  have hmn := firstParent_le pc hc pp pT hp edge
  have a : (1:ℚ)<firstParent T c := by exact_mod_cast positive
  have b : (firstParent T c:ℚ) ≤ p := by exact_mod_cast hmn
  apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
  nlinarith

end OMA.ExponentThirteenParent
#print axioms OMA.ExponentThirteenParent.uncharged_parent_parameter
#print axioms OMA.ExponentThirteenParent.adjust_spec
#print axioms OMA.ExponentThirteenParent.firstParent_gt
#print axioms OMA.ExponentThirteenParent.firstParent_le
#print axioms OMA.ExponentThirteenParent.uncharged_parent_weight_le
