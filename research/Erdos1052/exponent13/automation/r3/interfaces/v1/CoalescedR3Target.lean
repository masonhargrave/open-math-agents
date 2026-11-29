import RawBoundary
import Erdos1052OddExponentStructure

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H2_R2
def H3 : Prop :=
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    n.factorization 3 = 13 →
    padicValNat 2 n % 16 = 8 →
    262 ≤ padicValNat 2 n →
    (∀ d, 1 ≤ d → d ≤ 400 → d ∉ ({1, 3, 5, 7, 8, 269, 353, 383} : Finset ℕ) →
      padicValNat 2 n % (2 * d) ≠ d) →
    (∀ p ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), p ∣ n) →
    47 ∣ n → ¬ 23 ∣ n → ¬ 31 ∣ n →
    padicValNat 2 n ≤ A
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H2_R2

namespace OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R3
def H2 : Prop :=
  ∃ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
    (∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3) →
    n.factorization 3 = 13 →
    (∀ d ∈ ({10, 12, 14, 18, 20, 22, 24, 25, 26, 27, 28, 29, 32, 33, 34, 35, 37, 38, 39, 45, 46, 48,
        51, 52, 55, 56, 57, 59, 62, 63, 64, 65, 67, 68, 69, 74, 76, 77, 80, 82, 83, 85, 86, 91,
        94, 95, 97, 106, 112, 115, 116, 118, 119, 121, 122, 123, 124, 131, 133, 134, 141, 142,
        143, 146, 147, 149, 152, 155, 157} : Finset ℕ),
      padicValNat 2 n % (2 * d) ≠ d) →
    (∀ d ∈ ({2, 4, 16} : Finset ℕ), padicValNat 2 n % (2 * d) ≠ d) →
    (∀ d ∈ ({9, 11, 13, 15, 17, 19, 21, 41, 73, 88, 89, 107, 113, 136, 137, 159, 173, 181, 200,
        213, 227, 232, 233, 237, 239, 241, 248, 263, 271, 283, 293, 296, 301, 305, 309, 311, 327,
        329, 331, 337, 344, 367, 373, 381, 395, 397} : Finset ℕ),
      padicValNat 2 n % (2 * d) ≠ d) →
    11 ∣ n → ¬23 ∣ n → ¬31 ∣ n → 43 ∣ n → 47 ∣ n → 53 ∣ n → 71 ∣ n → padicValNat 2 n % 6 ≠ 3 → padicValNat 2 n % 10 ≠ 5 → (∀ d ∈ (({3391,6011,288307,770047,781567} : Finset ℕ) ∪ {1327,1567,1987,2203,2347,2551,2851,1021,3307,3547,3583,3631,3691,1621,6163,2221,6991,7963,8167}), padicValNat 2 n % (2*d) ≠ d) → padicValNat 2 n ≤ A
end OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R3

namespace OMA.RegisteredAbsenceJoin
def HighFamily (a : ℕ) : Prop := a%2^21=2^20 ∨ a%2^25=2^24 ∨ 2^33∣a
def LowPremises (n a : ℕ) : Prop := (∀ d : ℕ, 1≤d → d≤400 → d∉({1,3,5,7,8,269,353,383}:Finset ℕ) → a%(2*d)≠d) ∧ (∀ p ∈ ({5,7,11,13,17,19,43,103,257,617,398581}:Finset ℕ), p∣n)
def PointwiseClasses : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
  (∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → n.factorization 3=13 →
  (padicValNat 2 n%2=1 ∨ padicValNat 2 n%16=8 ∧ LowPremises n (padicValNat 2 n) ∨
   HighFamily (padicValNat 2 n))
def OddExcluded : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
  (∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → n.factorization 3=13 → ¬23∣n → ¬31∣n → padicValNat 2 n%2=1 → False
def HighExcluded : Prop := ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n →
  (∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) → n.factorization 3=13 → ¬23∣n → ¬31∣n → HighFamily (padicValNat 2 n) → False
/- The accepted parent contains all three congruence sieves and the later
24 exclusions. The proof requires its explicit 47 divisor in the low-even case. -/
set_option maxHeartbeats 2000000 in
theorem bound (classes : PointwiseClasses) (odd : OddExcluded) (high : HighExcluded)
    (low : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R1_H2_R2.H3) : OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R3.H2 := by
  obtain ⟨A, hA⟩ := low
  refine ⟨max 261 A, ?_⟩
  intro n hn one he _ _ _ _ no23 no31 _ p47 _ _ _ _ _
  by_cases small : padicValNat 2 n ≤ 261
  · exact small.trans (Nat.le_max_left _ _)
  obtain hodd | ⟨h8,hs,hf⟩ | hhigh := classes n hn one he
  · exact False.elim (odd n hn one he no23 no31 hodd)
  · exact (hA n hn one he h8 (Nat.lt_of_not_ge small) hs hf p47 no23 no31).trans (Nat.le_max_right _ _)
  · exact False.elim (high n hn one he no23 no31 hhigh)
end OMA.RegisteredAbsenceJoin
#print axioms OMA.RegisteredAbsenceJoin.bound

namespace Mason.ExponentThirteen
theorem high_registrations_compatible : OMA.RegisteredAbsenceJoin.HighExcluded ↔ RawHigh := Iff.rfl
theorem high_environment_zero (strong : Presence) :
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R3.H2 := by
  refine ⟨0,?_⟩
  intro n hn one he _ _ _ _ h23 h31
  exact False.elim ((strong n hn one he).elim h23 h31)
#print axioms high_environment_zero
end Mason.ExponentThirteen
