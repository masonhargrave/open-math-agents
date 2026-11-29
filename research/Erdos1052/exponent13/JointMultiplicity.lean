import JointPresence

namespace OMA.JointPresence
open Finset OMA.ChainCertificate

def jointNine : Finset ℕ := {47,53,61,71,107,127,131,137,191}

private def jointCore : Finset ℕ := {11,23,31}

private def supportedMass (U : Finset ℕ) : ℚ :=
  (2:ℚ)^15/3^9 * (∏ p ∈ jointCore ∪ U, factor p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem finite_mass_table :
    ∀ U ∈ jointNine.powerset, supportedMass U < 2 →
      U.card ≤ 3 ∧ (U.erase 191).card ≤ 2 ∧
      ((47 ∈ U ∨ 53 ∈ U) → U.card ≤ 1) ∧
      (61 ∈ U → U ⊆ ({61,191}:Finset ℕ)) := by decide +kernel

/-- Bounds for simultaneous occurrences in the nine-prime cover. These upper
bounds also hold below a=64, where the cover's nonemptiness is not assumed. -/
theorem joint_multiplicities {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h23 : 23 ∣ n) (h31 : 31 ∣ n) :
    let U := jointNine.filter (fun p => p ∣ n)
    U.card ≤ 3 ∧ (U.erase 191).card ≤ 2 ∧
      ((47 ∈ U ∨ 53 ∈ U) → U.card ≤ 1) ∧
      (61 ∈ U → U ⊆ ({61,191}:Finset ℕ)) := by
  let U := jointNine.filter (fun p => p ∣ n)
  have us : U ⊆ jointNine := Finset.filter_subset _ _
  have h11 := (forced_primes_of_exponent_thirteen_strong hn one he).1
  apply finite_mass_table U (mem_powerset.mpr us)
  apply mass_lt hn one he
  intro p hp
  have prop : ∀ q ∈ jointCore ∪ jointNine, Nat.Prime q ∧ q≠2 ∧
      q ∉ ({3,5,7,13,17,19,103,617,398581}:Finset ℕ) := by decide +kernel
  have hp' := (union_subset_union (Subset.rfl) us) hp
  obtain ⟨pr,ne,out⟩ := prop p hp'
  refine ⟨pr,?_,ne,out⟩
  rcases mem_union.mp hp with h|h
  · simp only [jointCore,mem_insert,mem_singleton] at h
    rcases h with rfl|rfl|rfl <;> assumption
  · exact (mem_filter.mp h).2

end OMA.JointPresence
#print axioms OMA.JointPresence.joint_multiplicities
