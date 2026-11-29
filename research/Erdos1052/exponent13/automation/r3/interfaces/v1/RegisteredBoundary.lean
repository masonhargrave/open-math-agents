import RawBoundary
import StrongAbsence
namespace Mason.ExponentThirteen
open OMA.RegisteredAbsenceJoin
theorem registered_high_iff_raw : HighExcluded ↔ RawHigh := Iff.rfl

theorem presence_of_raw_high (h : RawHigh) : Presence :=
  fun _ hn one he => present_of_high_excluded (registered_high_iff_raw.mpr h) hn one he

/-- The existential witness for the exact registered predicate is explicitly zero. -/
theorem registered_bound_zero (h : RawHigh) :
    OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H1_R1_H2_R1_H2_R3.H2 := by
  refine ⟨0, ?_⟩
  intro n hn one he _ _ _ _ h23 h31
  exact False.elim ((presence_of_raw_high h n hn one he).elim h23 h31)

#print axioms presence_of_raw_high
#print axioms registered_bound_zero
end Mason.ExponentThirteen
