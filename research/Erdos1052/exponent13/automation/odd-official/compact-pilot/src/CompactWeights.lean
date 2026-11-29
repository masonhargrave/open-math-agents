import SharpLocal
import BranchTools
import CompactSearch

namespace OMA.CompactOdd
open Finset OMA.SharpNode OMA.ChainCertificate Erdos1052.Research OMA.Exponent13Sieve

/-- Compute continuation weights with no explicit rational table for each branch. -/
def buildWeights (T : Nat) (descending : List Nat) : List (Nat × ℚ) :=
  descending.foldl (fun tab c =>
    let first := OMA.ExponentThirteenParent.firstParent T c
    let head : ℚ := ((first:ℚ)+1)/((first:ℚ)-1)
    let bound := tab.foldl (fun b item =>
      if item.1%3=1 ∧ c∣item.1+1 then max b (supportFactor item.1*item.2) else b) head
    (c,bound)::tab) []

def readWeight (w : List (Nat × ℚ)) (p : Nat) : ℚ :=
  ((w.lookup p).getD 1)

def unused (I : List Nat) : List Nat := I.filter (fun c => !(I.any (fun s => s% c=c-1)))

def pureLeaves (I C : List Nat) : List Nat := C.filter (fun p =>
  !I.contains p && decide (p+1=2^((p+1).log2)))

/-- Every finite arithmetic condition used by the existing envelope proof is checked. -/
def weightsOK (I U C L : Finset Nat) (B : Nat → ℚ) (T b K : Nat) (ds : List Nat) : Prop :=
    (∀ c∈I, c∉U → ∃ s∈I,c∣s+1) ∧
    (∀ p∈C, 1≤B p) ∧ (∀ p∈U, p∈C ∧ p≤T) ∧
    (∀ p∈L, p∈C ∧ p≤T ∧ 3<p) ∧
    (∀ p∈C, p∉I → p+1=2^((p+1).log2) → p∈L) ∧
    (∀ p∈C, ∀ c∈C, p%3=1 → 3<c → c∣p+1 → supportFactor p*B p≤B c) ∧
    (∀ c∈C, ((OMA.ExponentThirteenParent.firstParent T c:ℚ)+1)/((OMA.ExponentThirteenParent.firstParent T c:ℚ)-1)≤B c) ∧
    K%2=1 ∧ (2:ℚ)/2^K<3/4 ∧
    (∀ i∈List.range K, 2^i-1≤T ∨ ∃ d∈ds, 2≤d ∧ d<2^i-1 ∧ d∣2^i-1) ∧
    (1+1/(2:ℚ)^b)*(2^15/3^9)*(∏ p∈I,supportFactor p)*
      (∏ c∈U,B c)*(∏ p∈L,(supportFactor p*B p))*(1-(4/3:ℚ)*(2/(2:ℚ)^K))⁻¹<2

instance (I U C L : Finset Nat) (B : Nat → ℚ) (T b K : Nat) (ds : List Nat) : Decidable (weightsOK I U C L B T b K ds) := by unfold weightsOK; infer_instance

def checkUpper (T b K : Nat) (ds : List Nat) (z : Row) : Bool :=
  let I := z.found.toFinset
  let C := z.possible.toFinset
  let weights := buildWeights T z.possible.reverse
  decide (weightsOK I (unused z.found).toFinset C (pureLeaves z.found z.possible).toFinset (readWeight weights) T b K ds)

theorem upper_sound {P : Finset Nat} {a T b K : Nat} {ds : List Nat} {z : Row}
    (r : Residual P a) (hz : z.Holds P T) (hb : b≤a)
    (res : ∀ p∈P,p∉z.found.toFinset → p%3=1) (pass : checkUpper T b K ds z=true) : False := by
  unfold checkUpper at pass
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11⟩ := of_decide_eq_true pass
  exact rejects r (fun p h => hz.1 p (List.mem_toFinset.mp h)) res
    (fun p hp ht => List.mem_toFinset.mpr (hz.2 p hp ht)) hb h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11

#print axioms upper_sound
end OMA.CompactOdd
