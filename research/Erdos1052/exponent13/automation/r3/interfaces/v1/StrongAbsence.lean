import RegisteredFloor
import OddTransfer
import LowStrength

namespace OMA.RegisteredAbsenceJoin

/-- Full 23-or-31 divisibility assuming only the high-family exclusion. The low
case uses the numerical witness from @aroth01's #48667 together with the
accepted absolute exponent floor. -/
theorem present_of_high_excluded (high : HighExcluded) {n : ℕ}
    (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) : 23 ∣ n ∨ 31 ∣ n := by
  by_contra! excluded
  rcases all_registered_classes n hn one he with odd | ⟨low, _⟩ | family
  · exact odd_component n hn one he excluded.1 excluded.2 odd
  · have mandatory := (((OMA.ChainCertificate.exponent_thirteen_cases hn one he).2.resolve_left excluded.1).resolve_left excluded.2).2.1
    have upper := OMA.P_Erdos1052_z3_e13_13h3.low_explicit_sixty_three hn one he low mandatory excluded.1 excluded.2
    have lower := padic_floor hn one he
    omega
  · exact high n hn one he excluded.1 excluded.2 family

end OMA.RegisteredAbsenceJoin
#print axioms OMA.RegisteredAbsenceJoin.present_of_high_excluded
