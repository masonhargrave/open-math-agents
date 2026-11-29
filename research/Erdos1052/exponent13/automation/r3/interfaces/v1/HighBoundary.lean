import RawBoundary
import ProjectHighConditional
namespace Mason.ExponentThirteen

theorem raw_high_of_restored_rejection
    (reject383 : ∀ {P : Finset ℕ}, OMA.HighSupport.Strong.Restored 383 260000000000000 P → False) :
    RawHigh := fun _ hn one he no23 no31 family =>
  OMA.HighSupport.project_impossible_of_383 reject383 hn one he no23 no31 family

/-- Small high-side proof for cross-environment kernel replay. -/
theorem high_floor (n : ℕ) (hn : Perfect n) (hi : HighIndex (padicValNat 2 n)) :
    1048576 ≤ padicValNat 2 n := OMA.EvenHigh.exponent_floor_for_project_children hn hi

#print axioms raw_high_of_restored_rejection
#print axioms high_floor
end Mason.ExponentThirteen
