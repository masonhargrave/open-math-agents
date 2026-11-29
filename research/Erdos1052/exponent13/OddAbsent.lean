import JoinedTwo
import R281Proof
import Sharp383Final

namespace OMA.ChainCertificate

/-- Every exponent-13 unitary-perfect number with an odd dyadic exponent
contains either 23 or 31 in its prime support. -/
theorem odd_forces_23_or_31 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (odd : padicValNat 2 n % 2 = 1) :
    23 ∣ n ∨ 31 ∣ n := by
  by_contra! missing
  have h := odd_two_dvd hn one he missing.1 missing.2 odd
  exact h.elim (OMA.R281Final.excludes_dvd hn one he missing.1 missing.2 odd)
    (OMA.R383Final.excludes_dvd hn one he missing.1 missing.2 odd)

/-- A uniform odd bound needs only the two remaining prime-support cases.
The second input may assume that 23 is absent. -/
theorem odd_bound_from_present {a23 a31 : ℕ}
    (at23 : ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
      (∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3) → n.factorization 3 = 13 →
      padicValNat 2 n % 2 = 1 → 23 ∣ n → padicValNat 2 n ≤ a23)
    (at31 : ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
      (∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3) → n.factorization 3 = 13 →
      padicValNat 2 n % 2 = 1 → ¬23 ∣ n → 31 ∣ n → padicValNat 2 n ≤ a31) :
    ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
      (∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3) → n.factorization 3 = 13 →
      padicValNat 2 n % 2 = 1 → padicValNat 2 n ≤ max a23 a31 := by
  intro n hn one he odd
  by_cases p23 : 23 ∣ n
  · exact (at23 n hn one he odd p23).trans (Nat.le_max_left _ _)
  · have p31 := (odd_forces_23_or_31 hn one he odd).resolve_left p23
    exact (at31 n hn one he odd p23 p31).trans (Nat.le_max_right _ _)

end OMA.ChainCertificate
#print axioms OMA.ChainCertificate.odd_forces_23_or_31
#print axioms OMA.ChainCertificate.odd_bound_from_present
