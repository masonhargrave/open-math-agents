import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Order.Interval.Finset.Nat

namespace Mason.ExponentThirteen
open Finset

def Perfect (n : ℕ) : Prop :=
  (∑ i ∈ (Finset.Ico 1 n).filter (fun d => d ∣ n ∧ d.Coprime (n / d)), i) = n ∧ 0 < n

def OneRepeated (n : ℕ) : Prop := ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3

def HighIndex (a : ℕ) : Prop := a%2^21=2^20 ∨ a%2^25=2^24 ∨ 2^33∣a

def RawHigh : Prop := ∀ n : ℕ, Perfect n → OneRepeated n → n.factorization 3=13 →
  ¬23∣n → ¬31∣n → HighIndex (padicValNat 2 n) → False

def Presence : Prop := ∀ n : ℕ, Perfect n → OneRepeated n → n.factorization 3=13 → 23∣n ∨ 31∣n
end Mason.ExponentThirteen
