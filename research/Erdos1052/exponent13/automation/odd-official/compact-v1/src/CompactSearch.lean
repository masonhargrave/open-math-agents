import Mathlib.Data.Finset.Basic
import Mathlib.Data.List.Basic

namespace OMA.CompactOdd

/-- Every unbounded prime support induces a path in this finite tree. -/
inductive Tree where
  | leaf (tag : Nat)
  | split (p : Nat) (yes no : Tree)
  deriving Inhabited

structure Row where
  found : List Nat
  possible : List Nat

/-- A row is valid when all found primes occur and all small actual primes are possible. -/
def Row.Holds (z : Row) (P : Finset Nat) (T : Nat) : Prop :=
  (∀ x∈z.found, x∈P) ∧ (∀ x∈P, x≤T → x∈z.possible)

structure Relations where
  forces : Nat → List Nat
  conflicts : Nat → Nat → Bool

structure Relations.Sound (d : Relations) (P : Finset Nat) : Prop where
  forces : ∀ p∈P, ∀ q∈d.forces p, q∈P
  conflicts : ∀ p∈P, ∀ q∈P, d.conflicts p q = false

def Row.yes (z : Row) (d : Relations) (p : Nat) : Row :=
  ⟨z.found ++ d.forces p, z.possible.filter fun q => !(d.conflicts p q)⟩

def Row.no (z : Row) (d : Relations) (p : Nat) : Row :=
  ⟨z.found, z.possible.filter fun q => !(d.forces q).contains p⟩

theorem Row.Holds.yes {z : Row} {P : Finset Nat} {T p : Nat} {d : Relations}
    (h : z.Holds P T) (s : d.Sound P) (hp : p∈P) : (z.yes d p).Holds P T := by
  constructor
  · intro q hq
    exact (List.mem_append.mp hq).elim (h.1 _) (s.forces p hp q)
  · intro q hq ht
    exact List.mem_filter.mpr ⟨h.2 q hq ht, by simp [s.conflicts p hp q hq]⟩

theorem Row.Holds.no {z : Row} {P : Finset Nat} {T p : Nat} {d : Relations}
    (h : z.Holds P T) (s : d.Sound P) (hp : p∉P) : (z.no d p).Holds P T := by
  refine ⟨h.1, ?_⟩
  intro q hq ht
  exact List.mem_filter.mpr ⟨h.2 q hq ht, by simpa using (fun he => hp (s.forces q hq p he) : p∉d.forces q)⟩

def Tree.check (d : Relations) (test : Nat → Row → Bool) : Tree → Row → Bool
  | .leaf k, z => test k z
  | .split p left right, z => left.check d test (z.yes d p) && right.check d test (z.no d p)

theorem Tree.check_sound {d : Relations} {test : Nat → Row → Bool} {P : Finset Nat} {T : Nat}
    (s : d.Sound P) {goal : Prop} (leaf : ∀ k z, z.Holds P T → test k z = true → goal)
    (tree : Tree) (z : Row) (h : z.Holds P T) (ok : tree.check d test z = true) : goal := by
  induction tree generalizing z with
  | leaf k => exact leaf k z h ok
  | split p l r left right =>
    obtain ⟨y,n⟩ := Bool.and_eq_true_iff.mp ok
    by_cases hp : p∈P
    · exact left (z.yes d p) (h.yes s hp) y
    · exact right (z.no d p) (h.no s hp) n

/-- Postfix serialization uses 0..3 for the different leaves and `p+4` for a split. -/
def push (stack : List Tree) (token : Nat) : List Tree :=
  if token<4 then Tree.leaf token :: stack else
    match stack with
    | no :: yes :: more => Tree.split (token-4) yes no :: more
    | _ => []

def treeOf (tokens : List Nat) : Tree :=
  (tokens.foldl push []).headD (.leaf 4)

end OMA.CompactOdd
