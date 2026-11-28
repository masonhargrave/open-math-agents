import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith

namespace Erdos1052.Research
open Finset

/-- An injection sends each vertex either to a continuation inside the support or
to a terminal slot. Multiply the local chain estimates and cancel all continuation
weights. Unused terminal slots are allowed provided their weights are at least one. -/
theorem terminal_product_bound {α β : Type*} [DecidableEq α] [DecidableEq β]
    (P : Finset α) (terminals : Finset β) (slot : α → α ⊕ β)
    (atom continuation : α → ℚ) (terminal : β → ℚ)
    (assigned : ∀ p ∈ P, slot p ∈ P.disjSum terminals)
    (unique : Set.InjOn slot (P : Set α))
    (localBound : ∀ p ∈ P, atom p * continuation p ≤
      Sum.elim continuation terminal (slot p))
    (positive : ∀ p ∈ P, 0 ≤ atom p)
    (cont : ∀ p ∈ P, 1 ≤ continuation p)
    (term : ∀ q ∈ terminals, 1 ≤ terminal q) :
    (∏ p ∈ P, atom p) ≤ ∏ q ∈ terminals, terminal q := by
  classical
  let W := Sum.elim continuation terminal
  have w1 : ∀ s ∈ P.disjSum terminals, 1 ≤ W s := by
    rintro (p|q) hs
    · exact cont p (by simpa using hs)
    · exact term q (by simpa using hs)
  have sub : P.image slot ⊆ P.disjSum terminals := by
    intro x hx
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
    exact assigned p hp
  have first : (∏ p ∈ P, atom p * continuation p) ≤ ∏ s ∈ P.image slot, W s := by
    rw [Finset.prod_image unique]
    exact Finset.prod_le_prod (fun p hp => mul_nonneg (positive p hp) (by linarith [cont p hp])) localBound
  have second : (∏ s ∈ P.image slot, W s) ≤ ∏ s ∈ P.disjSum terminals, W s :=
    Finset.prod_le_prod_of_subset_of_one_le sub
      (fun s hs => le_trans (by decide : (0:ℚ)≤1) (w1 s (sub hs)))
      (fun s hs _ => w1 s hs)
  have all := first.trans second
  rw [Finset.prod_mul_distrib, Finset.prod_disjSum] at all
  change (∏ p ∈ P, atom p) * (∏ p ∈ P, continuation p) ≤
    (∏ p ∈ P, continuation p) * (∏ q ∈ terminals, terminal q) at all
  rw [mul_comm (∏ p ∈ P, continuation p)] at all
  have hpos : 0 < ∏ p ∈ P, continuation p :=
    Finset.prod_pos (fun p hp => lt_of_lt_of_le (by decide : (0:ℚ)<1) (cont p hp))
  exact (le_of_mul_le_mul_right all hpos)

#print axioms terminal_product_bound
end Erdos1052.Research
