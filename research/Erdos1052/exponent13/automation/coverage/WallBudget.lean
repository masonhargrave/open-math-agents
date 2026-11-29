import Mathlib.Data.Nat.Prime.Basic

namespace Exponent13Research.WallExample

/-- The prime-power components of Wall's fifth unitary perfect number. -/
def components : List (Nat × Nat) :=
  [(2,18),(3,1),(5,4),(7,1),(11,1),(13,1),(19,1),(37,1),(79,1),(109,1),(157,1),(313,1)]

def number : Nat := 146361946186458562560000

theorem exact_components :
    (components.map Prod.fst).Nodup ∧
    components.all (fun pe => decide (Nat.Prime pe.1 ∧ 0 < pe.2)) = true ∧
    (components.map (fun pe => pe.1 ^ pe.2)).prod = number ∧
    (components.map (fun pe => pe.1 ^ pe.2 + 1)).prod = 2 * number := by decide +kernel

/-- The repeated prime has four different sources, each of valuation exactly one. -/
theorem sources_of_five :
    ((components.filter (fun pe => (pe.1 ^ pe.2 + 1) % 5 == 0)).map Prod.fst) =
      [2,19,79,109] ∧
    components.all (fun pe => (pe.1 ^ pe.2 + 1) % 25 != 0) = true := by decide +kernel

end Exponent13Research.WallExample

#print axioms Exponent13Research.WallExample.exact_components
#print axioms Exponent13Research.WallExample.sources_of_five
