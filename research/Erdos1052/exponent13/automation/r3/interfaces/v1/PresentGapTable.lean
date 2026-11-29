import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

namespace Mason.ExponentThirteen

/-- The two last positive factors account for the dyadic factor and charged massive seed. -/
theorem gap_after_seed {b f u z : ℚ} {d : ℕ}
    (bf : 0≤b) (ff : 0≤f) (uu : 0≤u) (zz : 0≤z)
    (bd : b ≤ 1+1/2^20) (ud : u ≤ 1+1/260000000000000)
    (balance : b*f*u*z = 2)
    (row : ((1+1/2^20)*f*(1+1/260000000000000))*(1+1/(d:ℚ)) < 2) :
    1+1/(d:ℚ) < z := by
  by_contra! short
  have one := mul_le_mul_of_nonneg_right bd ff
  have two := mul_le_mul one ud uu (by positivity)
  have three := mul_le_mul two short zz (by positivity)
  linarith only [balance,row,three]

def baseMass : ℚ := (2^15/3^9) * (12/11)

/-- The rows are respectively a fixed 23, fixed 31, both primes, and both with 47. -/
theorem present_rows (f : ℚ) (d : ℕ)
    (select : (f = baseMass*(24/23) ∧ d=19) ∨
      (f = baseMass*(32/31) ∧ d=15) ∨
      (f = baseMass*(24/23)*(32/31) ∧ d=45) ∨
      (f = baseMass*(24/23)*(32/31)*(48/47) ∧ d=929)) :
    ((1+1/2^20)*f*(1+1/260000000000000))*(1+1/(d:ℚ)) < 2 := by
  rcases select with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num [baseMass]

#print axioms gap_after_seed
#print axioms present_rows
end Mason.ExponentThirteen
