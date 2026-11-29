import RootCount
namespace OMA.CutBoundary
open Finset Classical

theorem reserved_budget {U : Finset ℕ} {X Y r : ℕ} (prime : ∀ p∈U,p.Prime)
    (px : 0<X) (py : 0<Y) (pr : r.Prime)
    (eqn : X*(∏ q∈U,(q+1))=Y*(∏ q∈U,q)) :
    X.factorization r + (suppliers U r).card ≤ Y.factorization r + (if r∈U then 1 else 0) := by
  classical
  have nz : (∏ p∈U,p) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun p h => (prime p h).ne_zero)
  have nu : (∏ p∈U,(p+1)) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun p _ => Nat.succ_ne_zero p)
  have value := congrArg (fun v:ℕ=>v.factorization r) eqn
  simp only [Nat.factorization_mul px.ne' nu,Nat.factorization_mul py.ne' nz,
     Finsupp.add_apply,Nat.factorization_prod_apply (fun q (_ : q∈U) => Nat.succ_ne_zero q),
     Nat.factorization_prod_apply (fun q (hq : q∈U) => (prime q hq).ne_zero)] at value
  have ones : (∑ p∈U,p.factorization r) = if r∈U then 1 else 0 := by
    calc _ = ∑ p∈U, (if p=r then 1 else 0) := by
            apply Finset.sum_congr rfl
            intro p hp
            rw [(prime p hp).factorization,Finsupp.single_apply]
         _ = _ := by simp
  have low : (suppliers U r).card ≤ ∑ q∈U, (q+1).factorization r := by
    calc _ = ∑ q∈suppliers U r, 1 := by simp
         _ ≤ ∑ q∈suppliers U r, (q+1).factorization r := by
           apply Finset.sum_le_sum
           intro q hq
           exact pr.factorization_pos_of_dvd (Nat.succ_ne_zero q) (Finset.mem_filter.mp hq).2
         _ ≤ _ := Finset.sum_le_sum_of_subset (Finset.filter_subset _ _)
  change X.factorization r+(∑ q∈U,(q+1).factorization r)=Y.factorization r+(∑ q∈U,q.factorization r) at value
  rw [ones] at value
  exact (Nat.add_le_add_left low _).trans_eq value


theorem three_reserved {U : Finset ℕ} {a : ℕ}
    (prime : ∀r∈U,r.Prime ∧ r≠2 ∧ r∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ r∈U,(r+1))=2^(a+1)*(3^8*11*31)*(∏ r∈U,r)) :
    (2^a+1).factorization 3 + (suppliers U 3).card ≤ 8 := by
  have b:=reserved_budget (fun p h=>(prime p h).1) (by positivity) (by positivity) Nat.prime_three E
  have no : 3∉U := fun h=>(prime 3 h).2.2 (by decide)
  have powzero (n : ℕ) : (2^n).factorization 3=0 :=
    Nat.factorization_eq_zero_of_not_dvd (fun d=>(by decide : ¬3∣2) (Nat.prime_three.dvd_of_dvd_pow d))
  have fixed : (3^8*11*31:ℕ).factorization 3=8 := by
    simp only [Nat.factorization_mul (by decide : 3^8*11≠0) (by decide : (31:ℕ)≠0),
      Nat.factorization_mul (by decide : (3:ℕ)^8≠0) (by decide : (11:ℕ)≠0),Finsupp.add_apply,
      Nat.factorization_pow_self Nat.prime_three,
      Nat.factorization_eq_zero_of_not_dvd (by decide : ¬3∣11),
      Nat.factorization_eq_zero_of_not_dvd (by decide : ¬3∣31),Nat.add_zero]
  simpa only [Nat.factorization_mul (by positivity : 2^a+1≠0) (by decide : (2:ℕ)^22≠0),
    Nat.factorization_mul (by positivity : 2^(a+1)≠0) (by decide : (3^8*11*31:ℕ)≠0),Finsupp.add_apply,
    powzero,fixed,if_neg no,Nat.zero_add,Nat.add_zero] using b

theorem odd_seed_three (a : ℕ) (ha : Odd a) : 0<(2^a+1).factorization 3 := by
  apply Nat.prime_three.factorization_pos_of_dvd (Nat.succ_ne_zero _)
  obtain ⟨t,ht⟩:=ha
  have eq : 2^a+1=2*(4^t)+1 := by rw [ht,pow_succ,pow_mul]; ring
  rw [eq]
  have m : Nat.ModEq 3 (4^t) 1 := by simpa using (Nat.ModEq.pow t (by decide : Nat.ModEq 3 4 1))
  have e := (m.mul_left 2).add_right 1
  exact Nat.modEq_zero_iff_dvd.mp (e.trans (by decide))

#print axioms OMA.CutBoundary.three_reserved
#print axioms OMA.CutBoundary.odd_seed_three
end OMA.CutBoundary
