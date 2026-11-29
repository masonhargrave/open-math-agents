import VerifyRelease

/-! Joint 23 and 31 branch, using @masonhargrave's exponent-13 normalization. -/
namespace OMA.JointPresence
open Finset OMA.ChainCertificate

theorem mass_lt {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) {F : Finset ℕ}
    (each : ∀ p ∈ F, p.Prime ∧ p ∣ n ∧ p ≠ 2 ∧
      p ∉ ({3,5,7,13,17,19,103,617,398581}:Finset ℕ)) :
    (2:ℚ)^15/3^9 * (∏ p ∈ F, factor p) < 2 := by
  classical
  obtain ⟨R,full,_,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have fs : F ⊆ R := by
    intro p hp
    obtain ⟨prime,dv,ne,out⟩ := each p hp
    exact full p (Nat.mem_primeFactors.mpr ⟨prime,dv,hn.2.ne'⟩) ne out
  have mono := prod_le_prod_of_subset_of_one_le (f:=factor) fs
    (fun p _ => factor_nonneg p) (fun p h _ => by
      have pos : (0:ℚ) < p := by exact_mod_cast (pr p h).1.pos
      exact (le_div_iff₀ pos).mpr (by linarith))
  have vy : (0 : ℚ) < ∏ p ∈ R, (p:ℚ) := prod_pos fun p h => by exact_mod_cast (pr p h).1.pos
  let a := padicValNat 2 n
  have e := congrArg (Nat.cast : ℕ → ℚ) E
  push_cast at e
  change ((2:ℚ)^a + 1) * 2^15 * (∏ p ∈ R, ((p:ℚ)+1)) = 2^(a+1)*3^9*(∏ p ∈ R, (p:ℚ)) at e
  rw [pow_succ (2:ℚ) a] at e
  have eq : (1+1/(2:ℚ)^a) * ((2^15/3^9)*(∏ p ∈ R, factor p))=2 := by
    simp only [factor, prod_div_distrib]
    field_simp
    linarith only [e]
  have pos : 0 < (2:ℚ)^15/3^9 * ∏ p ∈ R, factor p := by
    apply mul_pos (by norm_num)
    apply prod_pos
    intro p h
    unfold factor
    have : (0:ℚ)<p := by exact_mod_cast (pr p h).1.pos
    positivity
  have big : (1:ℚ)<1+1/(2:ℚ)^a := lt_add_of_pos_right _ (by positivity)
  calc
    _ ≤ _ := mul_le_mul_of_nonneg_left mono (by norm_num : (0:ℚ) ≤ 2^15/3^9)
    _ < _ := by simpa using mul_lt_mul_of_pos_right big pos
    _ = 2 := eq

def excluded : Finset ℕ := {3,5,7,11,13,17,19,23,31,103,617,398581}

theorem excludes43 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h23 : 23 ∣ n) (h31 : 31 ∣ n) : ¬43 ∣ n := by
  intro h43
  have h11 := (forced_primes_of_exponent_thirteen_strong hn one he).1
  have e := mass_lt hn one he (F:=({11,23,31,43}:Finset ℕ)) (by
    intro p hp
    simp only [mem_insert,mem_singleton] at hp
    rcases hp with k|k|k|k <;> subst p
    · exact ⟨by norm_num,h11,by decide,by decide⟩
    · exact ⟨by norm_num,h23,by decide,by decide⟩
    · exact ⟨by norm_num,h31,by decide,by decide⟩
    · exact ⟨by norm_num,h43,by decide,by decide⟩)
  exact (by decide +kernel : ¬((2:ℚ)^15 / 3^9 * (∏ p ∈ ({11,23,31,43}:Finset ℕ),factor p) < 2)) e

theorem with47_floor {n t : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h23 : 23 ∣ n) (h31 : 31 ∣ n) (h47 : 47 ∣ n)
    (tp : t.Prime) (td : t ∣ n) (tout : t ∉ excluded) (t2 : t ≠ 2) (t47 : t ≠ 47) :
    929 ≤ t := by
  have h11 := (forced_primes_of_exponent_thirteen_strong hn one he).1
  have n11 : t ≠ 11 := fun e => tout (e ▸ by decide)
  have n23 : t ≠ 23 := fun e => tout (e ▸ by decide)
  have n31 : t ≠ 31 := fun e => tout (e ▸ by decide)
  let F : Finset ℕ := {t, 11, 23, 31, 47}
  have e := mass_lt hn one he (F:=F) (by
    intro p hp
    simp only [F,mem_insert,mem_singleton] at hp
    rcases hp with e|e|e|e|e <;> subst p
    · have sub : ({3,5,7,13,17,19,103,617,398581}:Finset ℕ) ⊆ excluded := by decide +kernel
      exact ⟨tp,td,t2,fun bad => tout (sub bad)⟩
    · exact ⟨by norm_num,h11,by decide,by decide⟩
    · exact ⟨by norm_num,h23,by decide,by decide⟩
    · exact ⟨by norm_num,h31,by decide,by decide⟩
    · exact ⟨by norm_num,h47,by decide,by decide⟩)
  have d : t ∉ ({11,23,31,47}:Finset ℕ) := by simp [n11,n23,n31,t47]
  rw [show F=insert t ({11,23,31,47}:Finset ℕ) by rfl, prod_insert d] at e
  have c : (2:ℚ)^15/3^9 * (∏ p ∈ ({11,23,31,47}:Finset ℕ),factor p) =
      536870912/268724709 := by decide +kernel
  rw [← mul_left_comm] at e
  rw [c] at e
  unfold factor at e
  have tp' : (0:ℚ)<t := by exact_mod_cast tp.pos
  field_simp at e
  by_contra! small
  have : (t:ℚ) ≤ 928 := by exact_mod_cast (show t≤928 by omega)
  linarith

end OMA.JointPresence
#print axioms OMA.JointPresence.with47_floor
