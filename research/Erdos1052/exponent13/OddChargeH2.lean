import OddAbsent

namespace OMA.ChainCertificate

/-- The exact H2 type of the proposed odd-parent R2, in the shared research environment. -/
theorem odd_charge_H2 :
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    n.factorization 3 = 13 →
    padicValNat 2 n % 2 = 1 →
    262 ≤ padicValNat 2 n →
    (∀ d, 1 ≤ d → d ≤ 400 → d ∉ ({1, 3, 5, 7, 8, 269, 353, 383} : Finset ℕ) →
      padicValNat 2 n % (2 * d) ≠ d) →
    (((padicValNat 2 n).primeFactors.filter (fun p => p % 3 = 2)).card ≤ 8) →
    ¬23∣n → ¬31∣n → (∃ r : ℕ, (r.Prime ∧ r∣n ∧ r%3=2 ∧ r∉({2,3,5,7,13,17,19,103,617,398581} : Finset ℕ) ∧ r∉({11,43,47,53,71} : Finset ℕ)) ∧ r≤220199 ∧ (r+1).factorization 3=1 ∧
      (∀ q : ℕ, q.Prime ∧ q∣n ∧ q%3=2 ∧ q∉({2,3,5,7,13,17,19,103,617,398581} : Finset ℕ) ∧ q∉({11,43,47,53,71} : Finset ℕ) → q=r)) → padicValNat 2 n ≤ A := by
  refine ⟨0, ?_⟩
  intro n hn one he odd _ _ _ no23 no31 _
  exact False.elim ((odd_forces_23_or_31 hn one he odd).elim no23 no31)

end OMA.ChainCertificate
#print axioms OMA.ChainCertificate.odd_charge_H2
