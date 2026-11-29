import JoinedTwo
import R281Proof

namespace OMA.ChainCertificate

/-- The original odd exponent-13 branch omitting 23 and 31 forces 383 ∣ n. -/
theorem odd_absent_forces_383 {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (no23 : ¬23 ∣ n) (no31 : ¬31 ∣ n)
    (odd : padicValNat 2 n % 2 = 1) : 383 ∣ n := by
  exact (odd_two_dvd hn one he no23 no31 odd).resolve_left
    (OMA.R281Final.excludes_dvd hn one he no23 no31 odd)

end OMA.ChainCertificate
#print axioms OMA.ChainCertificate.odd_absent_forces_383
