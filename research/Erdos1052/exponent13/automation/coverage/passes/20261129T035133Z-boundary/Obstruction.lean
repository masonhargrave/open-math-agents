import Init

namespace OMA.DivisorObstruction

def children : List Nat := [5,11,17,23,29,41]
def trialPrime (n : Nat) : Bool :=
    decide (2≤n) && (List.range (n-2)).all (fun j => n%(j+2) != 0)

/-- The trial divisors checked are exactly 2 through n−1. Every normalized
reciprocal weight below is represented with the common denominator 6160. -/
theorem certificate :
    children.all trialPrime = true ∧
    (children.map (fun q => (q+1)/6)) = [1,2,3,4,5,7] ∧
    children.all (fun q => (q+1)%6 == 0) = true ∧
    children.all (fun q => 6160%(q-1)==0) = true ∧
    (children.map (fun q=>6160/(q-1))).sum=3195 ∧
    6160/(3-1)=3080 ∧ 3080<3195 ∧
    (children.map (fun q=>q+1)).prod=2^9 * 3^7 * 5 * 7 := by decide

#print axioms OMA.DivisorObstruction.certificate
end OMA.DivisorObstruction
