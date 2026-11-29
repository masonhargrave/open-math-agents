import SeedCharge

namespace OMA.CutBoundary
open Finset Classical

private theorem fixed_values_odd :
    (3^8*11*31:ℕ).factorization 3=8 ∧
    (3^8*11*31:ℕ).factorization 11=1 ∧
    (3^8*11*31:ℕ).factorization 31=1 := by
  have e3 : Nat.Prime 3 := by decide
  have e11 : Nat.Prime 11 := by decide
  have e31 : Nat.Prime 31 := by decide
  simp only [Nat.factorization_mul (by decide : 3^8*11≠0) (by decide : (31:ℕ)≠0),
    Nat.factorization_mul (by decide : (3:ℕ)^8≠0) (by decide : (11:ℕ)≠0),
    e3.factorization_pow,e11.factorization,e31.factorization,Finsupp.add_apply,Finsupp.single_apply]
  decide

/-- With 23 and 47 erased, six of the eight 3-units remain available, plus
one each for 11 and 31. Every other non-Mersenne root is charged to an end
of the removed paths. No bound on the degrees of the internal graph is used. -/
theorem roots_with_free_seed {C U tips : Finset ℕ} {a : ℕ}
    (prime : ∀r∈U,r.Prime ∧ r≠2 ∧ r∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ r∈U,(r+1))=2^(a+1)*(3^8*11*31)*(∏ r∈U,r))
    (sub : C⊆U) (tipSub : tips⊆U) (u23 : 23∈U) (u47 : 47∈U) (c23 : 23∉C) (c47 : 47∉C)
    (interior : ∀u∈U,u∉C → u∉tips → ∃v∈U,v∉C ∧ u∣v+1) :
    (C.filter (fun q=>ordinaryRoot C q ∧ hasOddFactor q)).card + (2^a+1).factorization 3 ≤ 8+tips.card := by
  classical
  let S := fun p=>suppliers C p
  have ssub (p) : S p ⊆ suppliers U p := fun _ h=>
    mem_filter.mpr ⟨sub (mem_filter.mp h).1,(mem_filter.mp h).2⟩
  have avoid (r) (t : r∈({3,11,31}:Finset ℕ)) : r∉U := fun h=>(prime r h).2.2 t
  have b (r) (pp : Nat.Prime r) (p2 : r≠2) (fixed : r∈({3,11,31}:Finset ℕ)) :
      (suppliers U r).card ≤ (3^8*11*31:ℕ).factorization r := by
    simpa [avoid r fixed] using normalized_budget (fun p hp=>(prime p hp).1) pp p2 E
  obtain ⟨f3,f11,f31⟩:=fixed_values_odd
  have b3 := b 3 (by decide) (by decide) (by decide)
  have b11:= b 11 (by decide) (by decide) (by decide)
  have b31:= b 31 (by decide) (by decide) (by decide)
  rw [f3] at b3; rw [f11] at b11; rw [f31] at b31
  have bseed:=three_reserved prime E
  have s3 : (S 3).card+(2^a+1).factorization 3≤6 := by
    have b23 : 23∉S 3 := fun h=>c23 (mem_filter.mp h).1
    have b47 : 47∉insert 23 (S 3) := by simp [S,suppliers,c47]
    have ss : insert 47 (insert 23 (S 3)) ⊆ suppliers U 3 := by
      apply insert_subset_iff.mpr
      refine ⟨mem_filter.mpr ⟨u47,by decide⟩,?_⟩
      exact insert_subset_iff.mpr ⟨mem_filter.mpr ⟨u23,by decide⟩,ssub 3⟩
    have count:=card_le_card ss
    rw [card_insert_of_notMem b47,card_insert_of_notMem b23] at count
    omega
  have tipcap : (tips.biUnion S).card ≤ tips.card := by
    have cap (p) (hp : p∈tips) : (S p).card≤1 := by
      obtain ⟨pp,p2,clean⟩:=prime p (tipSub hp)
      exact (card_le_card (ssub p)).trans ((capacity (fun q h=>(prime q h).1) pp p2 clean E).1)
    exact card_biUnion_le.trans ((sum_le_sum cap).trans_eq (by simp))
  have covers : C.filter (fun q=>ordinaryRoot C q ∧ hasOddFactor q) ⊆
      ((S 3 ∪ S 11) ∪ S 31) ∪ tips.biUnion S := by
    intro q hq
    obtain ⟨qc,root,r,rp,r2,edge⟩:=mem_filter.mp hq
    have src : q∈S r := mem_filter.mpr ⟨qc,edge⟩
    by_cases cl : r∈({3,11,31}:Finset ℕ)
    · simp only [mem_insert,mem_singleton] at cl
      rcases cl with rfl|rfl|rfl <;> simp [src]
    · have ru:=(capacity (fun p h=>(prime p h).1) rp r2 cl E).2 q (sub qc) edge
      have rc : r∉C := fun h=>root ⟨r,h,edge⟩
      have inTips:=crossing_uses_tip prime E sub interior ru rc qc edge
      exact mem_union_right _ (mem_biUnion.mpr ⟨r,inTips,src⟩)
  have count:=card_le_card covers
  have a1:=card_union_le (S 3) (S 11)
  have a2:=card_union_le (S 3 ∪ S 11) (S 31)
  have a3:=card_union_le ((S 3 ∪ S 11) ∪ S 31) (tips.biUnion S)
  have d1:=(card_le_card (ssub 11)).trans b11
  have d2:=(card_le_card (ssub 31)).trans b31
  omega

/-- Canonical complement after erasing only the two roots. The inequality
follows directly from the normalized integer equation and simple support. -/
theorem nine_roots_odd {U : Finset ℕ} {a : ℕ}
    (prime : ∀r∈U,r.Prime ∧ r≠2 ∧ r∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ r∈U,(r+1))=2^(a+1)*(3^8*11*31)*(∏ r∈U,r))
    (u23 : 23∈U) (u47 : 47∈U) (ha : Odd a) :
    let C:=U \ ({23,47}:Finset ℕ)
    (C.filter (fun q=>ordinaryRoot C q ∧ hasOddFactor q)).card ≤ 9 := by
  classical
  let tips:Finset ℕ:={23,47}
  have ts : tips⊆U := insert_subset_iff.mpr ⟨u23,singleton_subset_iff.mpr u47⟩
  have t := roots_with_free_seed (C:=U \ tips) (tips:=tips) prime E sdiff_subset ts u23 u47
      (by simp [tips]) (by simp [tips]) (fun u hu hnu htip=>False.elim (hnu (mem_sdiff.mpr ⟨hu,htip⟩)))
  have r:=odd_seed_three a ha
  have cardT : tips.card=2 := by decide
  rw [cardT] at t
  change ((U \ tips).filter (fun q=>ordinaryRoot (U \ tips) q ∧ hasOddFactor q)).card≤9
  omega

#print axioms OMA.CutBoundary.roots_with_free_seed
#print axioms OMA.CutBoundary.nine_roots_odd
end OMA.CutBoundary
