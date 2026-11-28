import Mathlib.Algebra.Ring.GeomSum

namespace Erdos1052.Research

/-- Repeated prime-index cyclotomic layers have residue one modulo eight:
take m = p^(j-1), with p odd prime and j at least two. -/
theorem repeated_index_layer_mod_eight {m p : ℕ} (hm : 3 ≤ m) (hp : Odd p) :
    ((2 ^ (m * p) + 1) / (2 ^ m + 1)) % 8 = 1 := by
  have layer : 2 ^ m + 1 ∣ 2 ^ (m * p) + 1 := by
    simpa [pow_mul] using hp.nat_add_dvd_pow_add_pow (x := 2 ^ m) (y := 1)
  have oneMod {k : ℕ} (hk : 3 ≤ k) : (2 ^ k + 1) % 8 = 1 := by
    obtain ⟨v, rfl⟩ := Nat.exists_eq_add_of_le hk
    rw [pow_add]
    omega
  have hp1 : 1 ≤ p := by obtain ⟨v, hv⟩ := hp; omega
  have hmp := (Nat.mul_le_mul_left m hp1)
  have eqn := congrArg (fun z : ℕ => z % 8) (Nat.div_mul_cancel layer)
  change (((2 ^ (m * p) + 1) / (2 ^ m + 1)) * (2 ^ m + 1)) % 8 =
    (2 ^ (m * p) + 1) % 8 at eqn
  rw [Nat.mul_mod, oneMod hm, oneMod (k := m*p) (by omega), Nat.mul_one, Nat.mod_mod] at eqn
  exact eqn

end Erdos1052.Research

#print axioms Erdos1052.Research.repeated_index_layer_mod_eight
