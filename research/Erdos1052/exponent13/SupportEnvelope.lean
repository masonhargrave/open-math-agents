import SupportProduct
import UnchargedParentCutoff
import Mathlib.Tactic.FieldSimp

namespace Erdos1052.Research
open Finset
open OMA.ExponentThirteenParent (firstParent uncharged_parent_weight_le)

def supportFactor (p : ℕ) : ℚ := ((p:ℚ)+1)/p
def supportContinuation (T : ℕ) (B : ℕ → ℚ) (p : ℕ) : ℚ :=
  if p≤T then B p else (p:ℚ)/(p-1 : ℚ)

private theorem large_factor {p : ℕ} (h : 3 < p) :
    supportFactor p * ((p:ℚ)/(p-1 : ℚ)) = ((p:ℚ)+1)/(p-1 : ℚ) := by
  have hp : (0:ℚ) < p := by exact_mod_cast (by omega : 0<p)
  unfold supportFactor
  field_simp

/-- The local inequality for the two-cutoff parent recurrence. A parent above
the cutoff can be accounted for without storing it in a candidate inventory. -/
theorem parent_envelope_edge {T c p : ℕ} {B : ℕ → ℚ}
    (cp : c.Prime) (c3 : 3<c) (pp : p.Prime) (p3 : 3<p) (pm : p%3=1)
    (edge : c ∣ p+1)
    (small : p≤T → ((p:ℚ)+1)/p * B p ≤ B c)
    (cross : c≤T → T<p →
      ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) ≤ B c) :
    supportFactor p * supportContinuation T B p ≤ supportContinuation T B c := by
  obtain ⟨k,hk,_,_⟩ := OMA.ExponentThirteenParent.uncharged_parent_parameter cp c3 pp pm edge
  have pk : 0<k := by
    by_contra! hn
    have hz : k=0 := by omega
    rw [hz, zero_mul] at hk
    omega
  have growth : 2*c ≤ p+1 := by
    rw [hk]
    simpa using Nat.mul_le_mul_right (2*c) pk
  by_cases hp : p≤T
  · have hc : c≤T := by omega
    simpa [supportContinuation,hp,hc,supportFactor] using small hp
  · have ht : T<p := by omega
    rw [supportContinuation,if_neg hp,large_factor p3]
    by_cases hc : c≤T
    · rw [supportContinuation,if_pos hc]
      exact (uncharged_parent_weight_le cp c3 pp ht pm edge).trans (cross hc ht)
    · rw [supportContinuation,if_neg hc]
      have h1 : (1:ℚ)<p := by exact_mod_cast (by omega : 1<p)
      have h2 : (1:ℚ)<c := by exact_mod_cast (by omega : 1<c)
      have grow : 2*(c:ℚ) ≤ p+1 := by exact_mod_cast growth
      apply (div_le_div_iff₀ (by linarith) (by linarith)).mpr
      nlinarith

/-- Choose a child on each remaining nonterminal. Distinct parents cannot
supply the same child. An available included child contributes at most its
continuation, and a terminal contributes its factor times its continuation. -/
theorem support_envelope {P I free leaves : Finset ℕ} {A B : ℕ → ℚ}
    (childOrLeaf : ∀ p ∈ P \ I, (∃ c∈P, 3<c ∧ c∣p+1) ∨ p∈leaves)
    (unique : ∀ p∈P \ I, ∀ q∈P \ I, ∀ c∈P, 3<c → c∣p+1 → c∣q+1 → p=q)
    (available : ∀ p∈P \ I, ∀ c∈I, 3<c → c∣p+1 → c∈free)
    (edgeBound : ∀ p∈P \ I, ∀ c∈P, 3<c → c∣p+1 → A p*B p ≤ B c)
    (pa : ∀ p∈P \ I, 0≤A p) (cb : ∀ p∈P \ I, 1≤B p)
    (pf : ∀ c∈free, 1≤B c) (pl : ∀ p∈leaves, 1≤A p*B p) :
    ∏ p∈P \ I, A p ≤ (∏ c∈free,B c) * ∏ p∈leaves,A p*B p := by
  classical
  let D := P \ I
  let has := fun p : ℕ => ∃ c∈P, 3<c ∧ c∣p+1
  let next := fun p : ℕ => if h : has p then Classical.choose h else 0
  have spec {p : ℕ} (h : has p) : next p ∈ P ∧ 3 < next p ∧ next p ∣ p+1 := by
    simpa [next,h] using Classical.choose_spec h
  let slot := fun p : ℕ => if has p then
    if next p∈I then Sum.inr (Sum.inl (next p)) else Sum.inl (next p)
    else Sum.inr (Sum.inr p)
  let W : ℕ ⊕ ℕ → ℚ := Sum.elim B (fun p => A p*B p)
  have assigned : ∀ p∈D, slot p ∈ D.disjSum (free.disjSum leaves) := by
    intro p hp
    by_cases h : has p
    · obtain ⟨pm,p3,pe⟩ := spec h
      by_cases hi : next p∈I
      · simpa [slot,h,hi] using available p hp _ hi p3 pe
      · simpa [slot,h,hi,D] using (mem_sdiff.mpr ⟨pm,hi⟩ : next p∈P \ I)
    · simpa [slot,h] using (childOrLeaf p hp).resolve_left h
  have inj : Set.InjOn slot (D : Set ℕ) := by
    intro p hp q hq he
    by_cases ph : has p <;> by_cases qh : has q
    · have same : next p=next q := by
        by_cases pi : next p∈I <;> by_cases qi : next q∈I <;> simpa [slot,ph,qh,pi,qi] using he
      have ep := (spec ph).2
      exact unique p hp q hq _ (spec ph).1 ep.1 ep.2 (same ▸ (spec qh).2.2)
    · by_cases pi : next p∈I <;> simp [slot,ph,qh,pi] at he
    · by_cases qi : next q∈I <;> simp [slot,ph,qh,qi] at he
    · simpa [slot,ph,qh] using he
  have localBound : ∀ p∈D, A p*B p ≤ Sum.elim B W (slot p) := by
    intro p hp
    by_cases h : has p
    · obtain ⟨hm,h3,he⟩ := spec h
      by_cases hi : next p∈I <;> simpa [W,slot,h,hi] using edgeBound p hp _ hm h3 he
    · simp [W,slot,h]
  have wt : ∀ s∈free.disjSum leaves, 1≤W s := by
    rintro (c|p) h
    · exact pf c (by simpa using h)
    · exact pl p (by simpa using h)
  simpa [W,Finset.prod_disjSum] using
    terminal_product_bound D (free.disjSum leaves) slot A B W assigned inj localBound pa cb wt
end Erdos1052.Research
#print axioms Erdos1052.Research.parent_envelope_edge
#print axioms Erdos1052.Research.support_envelope
