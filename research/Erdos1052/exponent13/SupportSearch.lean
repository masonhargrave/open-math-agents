import Mathlib.Data.Finset.Basic

namespace Erdos1052.Research

/-- A finite pruning certificate. The positive branch can include every prime in the
successor closure at once. The negative branch excludes the chosen prime. -/
inductive PruningCertificate (impossible : Finset ℕ → Finset ℕ → Prop)
    (closure : ℕ → Finset ℕ) : Finset ℕ → Finset ℕ → Prop where
  | leaf {included excluded} : impossible included excluded →
      PruningCertificate impossible closure included excluded
  | split {included excluded} (p : ℕ) :
      PruningCertificate impossible closure (included ∪ closure p) excluded →
      PruningCertificate impossible closure included (insert p excluded) →
      PruningCertificate impossible closure included excluded

/-- If every pruned leaf has a valid reason, the entire finite certificate excludes
every compatible actual support, independently of the order of branching. -/
theorem PruningCertificate.sound {impossible : Finset ℕ → Finset ℕ → Prop}
    {closure : ℕ → Finset ℕ} {included excluded actual : Finset ℕ}
    (certificate : PruningCertificate impossible closure included excluded)
    (closed : ∀ p ∈ actual, closure p ⊆ actual)
    (leaf_sound : ∀ I E, impossible I E → I ⊆ actual → Disjoint actual E → False)
    (contains : included ⊆ actual) (avoids : Disjoint actual excluded) : False := by
  induction certificate with
  | leaf reason => exact leaf_sound _ _ reason contains avoids
  | split p _ _ yes no =>
      by_cases hp : p ∈ actual
      · exact yes (Finset.union_subset contains (closed p hp)) avoids
      · apply no contains
        rw [Finset.disjoint_left] at avoids ⊢
        intro q hq hin
        rcases Finset.mem_insert.mp hin with h | h
        · exact hp (h ▸ hq)
        · exact avoids hq h

end Erdos1052.Research

#print axioms Erdos1052.Research.PruningCertificate.sound
