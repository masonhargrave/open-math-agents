/-!
Pending source checkpoint. Initial run stopped at a local addition monotonicity elaboration; that line has been replaced. The following retry was interrupted to release the shared Lean execution lock for the odd official checker. No verified object or axiom audit is claimed for this file. Depends on the separately verified PresentGapTable and the pinned joint and high-even modules. When capacity permits, compile this file with Lean 4.33.1, then inspect #print axioms for both theorems before using them.
-/
import PresentGapTable
import UnifiedExtended
import HighSupport
import JointPresence

namespace Mason.ExponentThirteen
open Finset OMA.ChainCertificate OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

private def fixed47 : Finset ℕ := {11,23,31,47}

theorem high_joint47_original_tail {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (he : n.factorization 3=13)
    (h23 : 23∣n) (h31 : 31∣n) (h47 : 47∣n)
    (family : padicValNat 2 n % 2^21 = 2^20 ∨ padicValNat 2 n % 2^25 = 2^24 ∨
              2^33 ∣ padicValNat 2 n) :
    ∃ (q : ℕ) (T : Finset ℕ), q.Prime ∧ q%3=2 ∧ q∣n ∧ 260000000000000<q ∧
      q∉T ∧ T ⊆ n.primeFactors ∧ (∀ p∈T, 929≤p) ∧
      1+1/929 < ∏ p ∈ T, factor p := by
  classical
  obtain ⟨q,qp,qm,qs,big⟩ := OMA.EvenHigh.high_seed_large_for_project_children hn one he family
  obtain ⟨R,full,sub,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have m (p : ℕ) (pp : p.Prime) (p2 : p≠2) (out : p∉({3,5,7,13,17,19,103,617,398581}:Finset ℕ)) (dv : p∣n) :=
    full p (Nat.mem_primeFactors.mpr ⟨pp,dv,hn.2.ne'⟩) p2 out
  have h11 := (exponent_thirteen_cases hn one he).1
  have fR : fixed47 ⊆ R := by
    intro p hp
    simp only [fixed47,mem_insert,mem_singleton] at hp
    rcases hp with rfl|rfl|rfl|rfl <;> exact m _ (by norm_num1) (by decide) (by decide) (by assumption)
  obtain ⟨_,seeds,_,_,_,_,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
    (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  have qR := seeds q qp (by omega) (by simp only [mem_singleton]; omega) qs
  have qF : q∉fixed47 := by simp only [fixed47,mem_insert,mem_singleton]; omega
  let T := R \ insert q fixed47
  have subs : insert q fixed47 ⊆ R := insert_subset qR fR
  have Tsub : T ⊆ R := sdiff_subset
  have vy : (0 : ℚ) < ∏ p ∈ R, (p:ℚ) := prod_pos fun p h => by exact_mod_cast (pr p h).1.pos
  let a := padicValNat 2 n
  have e := congrArg (Nat.cast : ℕ → ℚ) E
  push_cast at e
  change ((2:ℚ)^a + 1)*2^15*(∏ p ∈ R, ((p:ℚ)+1))=2^(a+1)*3^9*(∏ p∈R,(p:ℚ)) at e
  rw [pow_succ (2:ℚ) a] at e
  have eq : (1+1/(2:ℚ)^a)*((2^15/3^9)*(∏ p∈R,factor p))=2 := by
    simp only [factor,prod_div_distrib]; field_simp; linarith only [e]
  have ps := prod_sdiff (f:=factor) subs
  change (∏ p∈T,factor p)*(∏ p∈insert q fixed47,factor p)=_ at ps
  rw [prod_insert qF] at ps
  have fv : ((2:ℚ)^15/3^9)*(∏ p∈fixed47, factor p)=baseMass*(24/23)*(32/31)*(48/47) := by decide +kernel
  have bal : (1+1/(2:ℚ)^a)*(baseMass*(24/23)*(32/31)*(48/47))*factor q*(∏p∈T,factor p)=2 := by
    calc
      _ = (1+1/(2:ℚ)^a)*((2^15/3^9)*(∏ p∈R,factor p)) := by rw [← fv,← ps]; ring
      _ = 2 := eq
  have aHi := OMA.EvenHigh.exponent_floor_for_project_children hn family
  have a20 : 20≤a := by change 20≤padicValNat 2 n; omega
  have dy : 1+1/(2:ℚ)^a ≤ 1+1/(2:ℚ)^20 := by
    have em : 1/(2:ℚ)^a ≤ 1/(2:ℚ)^20 :=
      one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) a20)
    linarith
  have qC : (260000000000000:ℚ) < q := by exact_mod_cast big
  have fq : factor q ≤ 1+1/260000000000000 := by
    unfold factor
    have qpos : (0:ℚ)<q := by linarith
    field_simp
    linarith
  have tail := gap_after_seed (b:=1+1/(2:ℚ)^a) (f:=baseMass*(24/23)*(32/31)*(48/47))
    (u:=factor q) (z:=∏p∈T,factor p) (d:=929) (by positivity) (by norm_num [baseMass])
    (factor_nonneg _) (prod_nonneg fun p _ => factor_nonneg p) dy fq bal
    (present_rows _ _ (Or.inr (Or.inr (Or.inr ⟨rfl,rfl⟩))))
  refine ⟨q,T,qp,qm,Nat.dvd_of_mem_primeFactors (sub qR),big,?_,Tsub.trans sub,?_,tail⟩
  · simp [T]
  · intro p hp
    have pR := Tsub hp
    have out := (mem_sdiff.mp hp).2
    simp only [mem_insert,fixed47,mem_singleton,not_or] at out
    obtain ⟨pp,p2,others⟩ := pr p pR
    apply OMA.JointPresence.with47_floor hn one he h23 h31 h47 pp (Nat.dvd_of_mem_primeFactors (sub pR)) _ p2 out.2.2.2.2
    simp only [OMA.JointPresence.excluded,mem_insert,mem_singleton,not_or] at *
    tauto

theorem high_joint47_two_further {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (he : n.factorization 3=13)
    (h23 : 23∣n) (h31 : 31∣n) (h47 : 47∣n)
    (family : padicValNat 2 n % 2^21 = 2^20 ∨ padicValNat 2 n % 2^25 = 2^24 ∨
              2^33 ∣ padicValNat 2 n) :
    ∃ (q : ℕ) (T : Finset ℕ), q.Prime ∧ q%3=2 ∧ q∣n ∧ 260000000000000<q ∧
      q∉T ∧ T ⊆ n.primeFactors ∧ (∀ p∈T, 929≤p) ∧ 2≤T.card := by
  classical
  obtain ⟨q,T,qp,qm,qd,large,out,sub,floor,gap⟩ :=
    high_joint47_original_tail hn one he h23 h31 h47 family
  refine ⟨q,T,qp,qm,qd,large,out,sub,floor,?_⟩
  by_contra! small
  rcases (show T.card = 0 ∨ T.card = 1 by omega) with hz|ho
  · have ht := Finset.card_eq_zero.mp hz
    rw [ht, prod_empty] at gap
    norm_num at gap
  · obtain ⟨p,rfl⟩ := Finset.card_eq_one.mp ho
    have bound : (929:ℚ) ≤ p := by exact_mod_cast floor p (mem_singleton_self p)
    have pp : 0<(p:ℚ) := by linarith
    have m : factor p ≤ 1+1/929 := by
      unfold factor
      apply (div_le_iff₀ pp).mpr
      linarith
    rw [prod_singleton] at gap
    exact (not_lt_of_ge m) gap

#print axioms high_joint47_two_further
#print axioms high_joint47_original_tail
end Mason.ExponentThirteen
