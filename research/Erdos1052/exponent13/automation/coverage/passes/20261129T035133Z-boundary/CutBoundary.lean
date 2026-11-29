import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity

namespace OMA.CutBoundary
open Finset

def suppliers (U : Finset ℕ) (p : ℕ) : Finset ℕ := U.filter (fun q=>p ∣ q+1)
def ordinaryRoot (C : Finset ℕ) (q : ℕ) : Prop := ¬∃ p ∈ C, p ∣ q+1
def hasOddFactor (q : ℕ) : Prop := ∃ p : ℕ, p.Prime ∧ p≠2 ∧ p ∣ q+1

/-- Fixed-coefficient generalization of the project pool_valuation bookkeeping.
The factor count on the left uses distinct factors of the simple odd support. -/
theorem budget {U : Finset ℕ} {X Y r : ℕ} (prime : ∀ p∈U,p.Prime)
    (px : 0<X) (py : 0<Y) (pr : r.Prime)
    (eqn : X*(∏ q∈U,(q+1))=Y*(∏ q∈U,q)) :
    (suppliers U r).card ≤ Y.factorization r + (if r∈U then 1 else 0) := by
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
  exact low.trans ((Nat.le_add_left _ _).trans_eq value)

theorem normalized_budget {U : Finset ℕ} {a r : ℕ} (prime : ∀ p∈U,p.Prime)
    (pr : r.Prime) (odd : r≠2)
    (E : (2^a+1)*2^22*(∏ q∈U,(q+1))=2^(a+1)*(3^8*11*31)*(∏ q∈U,q)) :
    (suppliers U r).card ≤ (3^8*11*31:ℕ).factorization r + (if r∈U then 1 else 0) := by
  have bound:=budget prime (by positivity) (by positivity) pr E
  have free : (2^(a+1)).factorization r=0 := Nat.factorization_eq_zero_of_not_dvd (fun d =>
    odd ((Nat.prime_dvd_prime_iff_eq pr Nat.prime_two).mp (pr.dvd_of_dvd_pow d)))
  simpa only [Nat.factorization_mul (by positivity : 2^(a+1)≠0) (by decide : (3^8*11*31:ℕ)≠0),
              Finsupp.add_apply,free,zero_add] using bound

private theorem fixed_factors (r : ℕ) (pr : r.Prime) (clean : r∉({3,11,31}:Finset ℕ)) :
    (3^8*11*31:ℕ).factorization r=0 := by
  apply Nat.factorization_eq_zero_of_not_dvd
  intro d
  rcases pr.dvd_mul.mp d with h|h
  · rcases pr.dvd_mul.mp h with h|h
    · have y: r=3 := (Nat.prime_dvd_prime_iff_eq pr Nat.prime_three).mp (pr.dvd_of_dvd_pow h)
      exact clean (by simp [y])
    · have y: r=11 := (Nat.prime_dvd_prime_iff_eq pr (by decide)).mp h
      exact clean (by simp [y])
  · have y: r=31 := (Nat.prime_dvd_prime_iff_eq pr (by decide)).mp h
    exact clean (by simp [y])

private theorem suppliers_mono {C U : Finset ℕ} (sub : C⊆U) (r : ℕ) : suppliers C r ⊆ suppliers U r :=
  fun _ hp => mem_filter.mpr ⟨sub (mem_filter.mp hp).1,(mem_filter.mp hp).2⟩

/-- A simple divisor p can supply at most one vertex, independent of degree
limits; conversely if p actually supplies q outside the fixed coefficients,
it must occur in the full normalized support. -/
theorem capacity {U : Finset ℕ} {a p : ℕ} (prime : ∀ r∈U,r.Prime)
    (pp : p.Prime) (p2 : p≠2) (clean : p∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ q∈U,(q+1))=2^(a+1)*(3^8*11*31)*(∏ q∈U,q)) :
    (suppliers U p).card ≤ 1 ∧ (∀q∈U,p∣q+1 → p∈U) := by
  have b:=normalized_budget prime pp p2 E
  rw [fixed_factors p pp clean,zero_add] at b
  constructor
  · split at b <;> omega
  · intro q hq d
    by_contra h
    simp [h] at b
    have m : q∈suppliers U p := mem_filter.mpr ⟨hq,d⟩
    simp [b] at m

/-- When every non-tip deleted vertex already has a supplier among deleted
vertices, a crossing supplier exposed by deletion must come from a tip. -/
theorem crossing_uses_tip {U C tips : Finset ℕ} {a p q : ℕ}
    (prime : ∀r∈U, r.Prime ∧ r≠2 ∧ r∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ r∈U,(r+1))=2^(a+1)*(3^8*11*31)*(∏ r∈U,r))
    (sub : C⊆U) (interior : ∀u∈U,u∉C → u∉tips → ∃v∈U,v∉C ∧ u∣v+1)
    (pu : p∈U) (pc : p∉C) (qc : q∈C) (edge : p∣q+1) : p∈tips := by
  by_contra no
  obtain ⟨v,vu,vc,ev⟩:=interior p pu pc no
  obtain ⟨pp,p2,cl⟩:=prime p pu
  have b:=(capacity (fun t ht=>(prime t ht).1) pp p2 cl E).1
  have eq := Finset.card_le_one.mp b q (mem_filter.mpr ⟨sub qc,edge⟩) v (mem_filter.mpr ⟨vu,ev⟩)
  exact vc (eq ▸ qc)

#print axioms OMA.CutBoundary.normalized_budget
#print axioms OMA.CutBoundary.crossing_uses_tip
end OMA.CutBoundary
