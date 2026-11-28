import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Ring

namespace OMA.Exponent13Sieve

private theorem odd_multiple_residue {a d : ℕ} (ha : a % 2 = 1) (hd : 0 < d)
    (hdiv : d ∣ a) : a % (2 * d) = d := by
  obtain ⟨k, rfl⟩ := hdiv
  have hk : k % 2 = 1 := by
    rcases Nat.mod_two_eq_zero_or_one k with h | h
    · rw [Nat.mul_mod, h] at ha
      simp at ha
    · exact h
  obtain ⟨j, rfl⟩ : ∃ j, k = 2*j + 1 := ⟨k / 2, by omega⟩
  rw [show d * (2*j+1) = 2*d*j+d by ring, Nat.mul_add_mod]
  exact Nat.mod_eq_of_lt (by omega)

/-- The odd exponent-13 branch's sieve through 400 forces a large prime
    factor once every exponent prime is 1 modulo 3. -/
theorem odd_large_prime {a : ℕ} (ha : a % 2 = 1) (lower : 128 ≤ a)
    (residues : ∀ p : ℕ, p.Prime → p ∣ a → p % 3 = 1)
    (sieve : ∀ d : ℕ, 1 ≤ d → d ≤ 400 →
      d ∉ ({1,3,5,7,8,269,353,383} : Finset ℕ) → a % (2*d) ≠ d) :
    ∃ t : ℕ, t.Prime ∧ t ∣ a ∧ 400 < t := by
  by_contra missing
  have unique {p : ℕ} (hp : p.Prime) (hd : p ∣ a) : p = 7 := by
    have hle : p ≤ 400 := by
      by_contra! too_large
      exact missing ⟨p, hp, hd, too_large⟩
    have h : p ∈ ({1,3,5,7,8,269,353,383} : Finset ℕ) := by
      by_contra absent
      exact sieve p hp.one_le hle absent (odd_multiple_residue ha hp.pos hd)
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    have hr := residues p hp hd
    have hl := hp.two_le
    omega
  have only := Nat.eq_prime_pow_of_unique_prime_dvd (by omega : a ≠ 0) unique
  have hk : 2 ≤ a.primeFactorsList.length := by
    by_contra! small
    rcases (show a.primeFactorsList.length = 0 ∨ a.primeFactorsList.length = 1 by omega) with h|h
    · rw [h, pow_zero] at only; omega
    · rw [h, pow_one] at only; omega
  have square : 49 ∣ a := by
    change (7 : ℕ)^2 ∣ a
    conv_rhs => rw [only]
    exact pow_dvd_pow 7 hk
  exact sieve 49 (by decide) (by decide) (by decide)
    (odd_multiple_residue ha (by decide) square)

#print axioms odd_large_prime
end OMA.Exponent13Sieve
