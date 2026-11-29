import JointPresence
import Mathlib.Data.Nat.ModEq
namespace OMA.Joint71
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open Finset OMA.ChainCertificate
private theorem successor_supplier {r n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (rp : Nat.Prime r) (rd : r∣n) (r2 : r≠2)
    (out : r∉({3,5,7,13,17,19,103,617,398581}:Finset ℕ))
    (off : ¬r∣2^(padicValNat 2 n)+1) :
    ∃ q : ℕ, q.Prime ∧ q∣n ∧ r∣q+1 ∧ q≠2 := by
  obtain ⟨R,full,sub,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have mem := full r (Nat.mem_primeFactors.mpr ⟨rp,rd,hn.2.ne'⟩) r2 out
  have pd : r ∣ ∏ p ∈ R,p := Finset.dvd_prod_of_mem id mem
  have lhs : r∣(2^(padicValNat 2 n)+1)*2^15*(∏ p ∈ R,(p+1)) := by
    rw [E]
    exact pd.mul_left _
  have right := (rp.dvd_mul.mp lhs).resolve_left (fun hd =>
    (rp.dvd_mul.mp hd).elim off (fun h => r2 ((Nat.prime_dvd_prime_iff_eq rp Nat.prime_two).mp (rp.dvd_of_dvd_pow h))))
  obtain ⟨q,mq,dq⟩ := rp.prime.exists_mem_finset_dvd right
  exact ⟨q,(pr q mq).1,Nat.dvd_of_mem_primeFactors (sub mq),dq,(pr q mq).2.1⟩


open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts prime_dvd_prime_pow)

private theorem no709 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h709 : 709∣n) : False := by
  obtain ⟨R,full,_,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have m := full 709 (Nat.mem_primeFactors.mpr ⟨by decide,h709,hn.2.ne'⟩) (by decide) (by decide)
  obtain ⟨closed,_,_,_,_,_,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
    (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  have m5 := closed 5 (by decide) (by decide) (by decide) 709 m (by decide)
  exact (pr 5 m5).2.2 (by decide)

private theorem no1987 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h1987 : 1987∣n) : False := by
  obtain ⟨R,full,_,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have m := full 1987 (Nat.mem_primeFactors.mpr ⟨by decide,h1987,hn.2.ne'⟩) (by decide) (by decide)
  obtain ⟨closed,_,_,_,_,_,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
    (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  have m7 := closed 7 (by decide) (by decide) (by decide) 1987 m (by decide)
  exact (pr 7 m7).2.2 (by decide)

private theorem no2129 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h2129 : 2129∣n) : False := by
  obtain ⟨R,full,_,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  have m := full 2129 (Nat.mem_primeFactors.mpr ⟨by decide,h2129,hn.2.ne'⟩) (by decide) (by decide)
  obtain ⟨closed,_,_,_,_,_,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
    (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  have m5 := closed 5 (by decide) (by decide) (by decide) 2129 m (by decide)
  exact (pr 5 m5).2.2 (by decide)

theorem seed_avoids71 (a : ℕ) : ¬71∣2^a+1 := by
  let k : Fin 35 := ⟨a % 35,Nat.mod_lt _ (by decide)⟩
  have period : Nat.ModEq 71 (2^a) (2^k.val) := by
    have base : Nat.ModEq 71 (2^35) 1 := by decide
    have h : Nat.ModEq 71 ((2^35)^(a/35)) 1 := by simpa using base.pow (a/35)
    have shifted := h.mul_left (2^k.val)
    rw [mul_one, ←pow_mul,←pow_add] at shifted
    change Nat.ModEq 71 (2^(a%35+35*(a/35))) (2^(a%35)) at shifted
    rw [Nat.mod_add_div] at shifted
    exact shifted
  have table : ∀ k : Fin 35, ¬ 71 ∣ 2^k.val+1 := by decide +kernel
  exact fun dvd => table k (Nat.modEq_zero_iff_dvd.mp ((period.add_right 1).symm.trans (Nat.modEq_zero_iff_dvd.mpr dvd)))

theorem supplier71 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h71 : 71 ∣ n) :
    ∃ q : ℕ, q.Prime ∧ q∣n ∧ 71∣q+1 ∧ (q=283 ∨ q=1277 ∨ 3407≤q) := by
  obtain ⟨q,qp,qd,dq,_⟩ := successor_supplier hn one he (by decide : Nat.Prime 71) h71
    (by decide) (by decide) (seed_avoids71 _)
  refine ⟨q,qp,qd,dq,?_⟩
  by_cases high : 3407≤q
  · exact Or.inr (Or.inr high)
  obtain ⟨k,hk⟩ := dq
  have small : k<48 := by omega
  have qs : q=71*k-1 := by omega
  have table : ∀ j : Fin 48, Nat.Prime (71*j.val-1) →
      j.val=4 ∨ j.val=10 ∨ j.val=18 ∨ j.val=28 ∨ j.val=30 := by decide +kernel
  have key := table ⟨k,small⟩ (qs ▸ qp)
  change k=4 ∨ k=10 ∨ k=18 ∨ k=28 ∨ k=30 at key
  rcases key with e|e|e|e|e
  · exact Or.inl (by omega)
  · exact (no709 hn one he ((show q=709 by omega) ▸ qd)).elim
  · exact Or.inr (Or.inl (by omega))
  · exact (no1987 hn one he ((show q=1987 by omega) ▸ qd)).elim
  · exact (no2129 hn one he ((show q=2129 by omega) ▸ qd)).elim
private theorem residue_283 (a : ℕ) (ha : a%94≠47) : ¬283∣2^a+1 := by
  let k : Fin 94 := ⟨a % 94,Nat.mod_lt _ (by decide)⟩
  have period : Nat.ModEq 283 (2^a) (2^k.val) := by
    have base : Nat.ModEq 283 (2^94) 1 := by decide
    have h : Nat.ModEq 283 ((2^94)^(a/94)) 1 := by simpa using base.pow (a/94)
    have shifted := h.mul_left (2^k.val)
    rw [mul_one, ←pow_mul,←pow_add] at shifted
    change Nat.ModEq 283 (2^(a%94+94*(a/94))) (2^(a%94)) at shifted
    rw [Nat.mod_add_div] at shifted
    exact shifted
  have table : ∀ k : Fin 94, k.val ≠ 47 → ¬ 283 ∣ 2^k.val+1 := by decide +kernel
  have hk : k.val≠47 := ha
  exact fun dvd => table k hk (Nat.modEq_zero_iff_dvd.mp ((period.add_right 1).symm.trans (Nat.modEq_zero_iff_dvd.mpr dvd)))

theorem with283_supplier_of_residue {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h283 : 283∣n) (inherited : (padicValNat 2 n)%94 ≠ 47) :
    ∃ q : ℕ, q.Prime ∧ q∣n ∧ 283∣q+1 ∧ 1697≤q := by
  obtain ⟨q,qp,qd,dq,_⟩ := successor_supplier hn one he (by decide : Nat.Prime 283) h283
    (by decide) (by decide) (residue_283 _ inherited)
  refine ⟨q,qp,qd,dq,?_⟩
  by_contra! low
  obtain ⟨k,hk⟩ := dq
  have ksmall : k<6 := by omega
  have qs : q=283*k-1 := by omega
  have table : ∀ j : Fin 6, ¬ Nat.Prime (283*j.val-1) := by decide +kernel
  exact table ⟨k,ksmall⟩ (qs ▸ qp)
private theorem residue_1277 (a : ℕ) (ha : a%1276≠638) : ¬1277∣2^a+1 := by
  let k : Fin 1276 := ⟨a % 1276,Nat.mod_lt _ (by decide)⟩
  have period : Nat.ModEq 1277 (2^a) (2^k.val) := by
    have base : Nat.ModEq 1277 (2^1276) 1 := by decide
    have h : Nat.ModEq 1277 ((2^1276)^(a/1276)) 1 := by simpa using base.pow (a/1276)
    have shifted := h.mul_left (2^k.val)
    rw [mul_one, ←pow_mul,←pow_add] at shifted
    change Nat.ModEq 1277 (2^(a%1276+1276*(a/1276))) (2^(a%1276)) at shifted
    rw [Nat.mod_add_div] at shifted
    exact shifted
  have table : ∀ k : Fin 1276, k.val ≠ 638 → ¬ 1277 ∣ 2^k.val+1 := by decide +kernel
  have hk : k.val≠638 := ha
  exact fun dvd => table k hk (Nat.modEq_zero_iff_dvd.mp ((period.add_right 1).symm.trans (Nat.modEq_zero_iff_dvd.mpr dvd)))

theorem with1277_supplier_of_residue {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h1277 : 1277∣n) (inherited : (padicValNat 2 n)%1276 ≠ 638) :
    ∃ q : ℕ, q.Prime ∧ q∣n ∧ 1277∣q+1 ∧ 5107≤q := by
  obtain ⟨q,qp,qd,dq,_⟩ := successor_supplier hn one he (by decide : Nat.Prime 1277) h1277
    (by decide) (by decide) (residue_1277 _ inherited)
  refine ⟨q,qp,qd,dq,?_⟩
  by_contra! low
  obtain ⟨k,hk⟩ := dq
  have ksmall : k<4 := by omega
  have qs : q=1277*k-1 := by omega
  have table : ∀ j : Fin 4, ¬ Nat.Prime (1277*j.val-1) := by decide +kernel
  exact table ⟨k,ksmall⟩ (qs ▸ qp)
theorem odd_1277_second_supplier {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h : 1277∣n) (odd : Odd (padicValNat 2 n)) :
    ∃ q : ℕ, q.Prime ∧ q∣n ∧ 1277∣q+1 ∧ 5107≤q := by
  obtain ⟨t,ht⟩ := odd
  apply with1277_supplier_of_residue hn one he h
  omega
end OMA.Joint71
#print axioms OMA.Joint71.supplier71
#print axioms OMA.Joint71.with283_supplier_of_residue
#print axioms OMA.Joint71.odd_1277_second_supplier
