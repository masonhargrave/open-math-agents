import CutBoundary
import Branching
namespace OMA.CutBoundary
open Finset Classical
open OMA.MassForest (weight)

/-- Root mass controls the whole residual graph, with no limit on indegree,
width or length, and without postulating a separate covering family. -/
theorem residual_weight {C U : Finset ℕ} {a : ℕ}
    (prime : ∀r∈U,r.Prime ∧ r≠2 ∧ r∉({3,11,31}:Finset ℕ))
    (E : (2^a+1)*2^22*(∏ r∈U,(r+1))=2^(a+1)*(3^8*11*31)*(∏ r∈U,r))
    (sub : C⊆U) :
    (∑q∈C, weight q) ≤ 2*(∑q∈C.filter (ordinaryRoot C), weight q) := by
  classical
  let R:=C.filter (ordinaryRoot C)
  let N:=C \ R
  have link (q) (hq : q∈N) : ∃p∈C,p∣q+1 := by
    have m:=mem_sdiff.mp hq
    by_contra no
    exact m.2 (mem_filter.mpr ⟨m.1,no⟩)
  let f := fun q=> if h:q∈N then Classical.choose (link q h) else 0
  have source (q) (hq : q∈N) : f q∈C ∧ f q∣q+1 := by
    simpa [f,hq] using Classical.choose_spec (link q hq)
  have inj : Set.InjOn f N := by
    intro q hq t ht eq
    obtain ⟨m,d⟩:=source q hq
    obtain ⟨n,x⟩:=source t ht
    obtain ⟨pp,p2,clean⟩:=prime (f q) (sub m)
    have b:=(capacity (fun i hi=>(prime i hi).1) pp p2 clean E).1
    apply Finset.card_le_one.mp b q (mem_filter.mpr ⟨sub (mem_sdiff.mp hq).1,d⟩) t
    exact mem_filter.mpr ⟨sub (mem_sdiff.mp ht).1,eq ▸ x⟩
  have smaller (q) (hq : q∈N) : 2*weight q≤weight (f q) := by
    obtain ⟨m,d⟩:=source q hq
    have q1:=prime q (sub (mem_sdiff.mp hq).1)
    have p1:=prime (f q) (sub m)
    obtain ⟨k,hk,e⟩:=OMA.MassForest.even_quotient (p1.1.odd_of_ne_two p1.2.1) (q1.1.odd_of_ne_two q1.2.1) d
    have ed : 2*f q ≤ q+1 := by rw [e]; nlinarith [Nat.mul_le_mul_right (f q) (show 2≤2*k by omega)]
    simpa using OMA.MassForest.edge_charge p1.1.two_le (by decide : 2≤2) ed
  have imageSub : N.image f ⊆ C := by
    intro p hp
    obtain ⟨q,hq,rfl⟩:=mem_image.mp hp
    exact (source q hq).1
  have high : (∑q∈N,weight (f q))≤∑q∈C,weight q := by
    rw [← Finset.sum_image inj]
    exact sum_le_sum_of_subset_of_nonneg imageSub (fun p _ _=>by unfold OMA.MassForest.weight; positivity)
  have small := Finset.sum_le_sum smaller
  rw [← Finset.mul_sum] at small
  have split:=Finset.sum_sdiff (f:=weight) (s:=R) (t:=C) (filter_subset _ _)
  change (∑q∈N, weight q)+(∑q∈R,weight q)=∑q∈C,weight q at split
  change (∑q∈C,weight q)≤2*(∑q∈R,weight q)
  linarith

#print axioms OMA.CutBoundary.residual_weight
end OMA.CutBoundary
