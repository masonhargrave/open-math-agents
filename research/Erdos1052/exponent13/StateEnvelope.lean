import SupportEnvelope

namespace Erdos1052.Research
open Finset
open OMA.ExponentThirteenParent (firstParent)

private theorem continuation_one {T p : ℕ} {B : ℕ → ℚ} (hp : 3<p)
    (b : p≤T → 1≤B p) : 1≤supportContinuation T B p := by
  by_cases h : p≤T
  · exact (if_pos h ▸ b h : 1 ≤ if p≤T then B p else (p:ℚ)/(p-1:ℚ))
  · have pos : (1:ℚ)<p := by exact_mod_cast (by omega : 1<p)
    rw [supportContinuation,if_neg h]
    apply (le_div_iff₀ (by linarith)).mpr
    linarith

/-- A finite search node can bound the whole support using only locally
checked weights below T. Its remaining unbounded terminal primes occur in G.
Both the incoming-source constraints and the above-cutoff parent estimates
apply to genuine primes, including primes absent from the candidate table. -/
theorem state_envelope {P I U C L G : Finset ℕ} {T : ℕ} {B : ℕ → ℚ}
    (prime : ∀ p∈P, p.Prime ∧ 3<p)
    (residue : ∀ p∈P \ I, p%3=1)
    (cover : ∀ p∈P, p≤T → p∈C)
    (b1 : ∀ p∈C, 1≤B p)
    (inU : ∀ p∈U, p∈C ∧ p≤T)
    (inL : ∀ p∈L, p∈C ∧ p≤T ∧ 3<p)
    (inG : ∀ p∈G, T<p ∧ 3<p)
    (leaf : ∀ p∈P \ I, (∀ c∈P, 3<c → ¬c∣p+1) → p∈L ∪ G)
    (single : ∀ p∈P \ I, ∀ q∈P \ I, ∀ c∈P, 3<c → c∣p+1 → c∣q+1 → p=q)
    (slots : ∀ p∈P \ I, ∀ c∈I, 3<c → c∣p+1 → c∈U)
    (smallEdge : ∀ p∈C, p∉I → ∀ c∈C, p%3=1 → 3<c → c∣p+1 → supportFactor p * B p ≤ B c)
    (cross : ∀ c∈C, ((firstParent T c:ℚ)+1)/((firstParent T c:ℚ)-1) ≤ B c) :
    ∏ p∈P \ I, supportFactor p ≤ (∏ c∈U,B c) * (∏ p∈L,supportFactor p * B p) *
      ∏ p∈G, ((p:ℚ)+1)/((p:ℚ)-1) := by
  classical
  have sf1 (p : ℕ) (hp : 3<p) : 1≤supportFactor p := by
    have h : 0<(p:ℚ) := by exact_mod_cast (by omega : 0<p)
    unfold supportFactor
    apply (le_div_iff₀ h).mpr
    linarith
  have liftp (p : ℕ) (hp : p∈P) : 1≤supportContinuation T B p :=
    continuation_one (prime p hp).2 (fun h => b1 p (cover p hp h))
  have orLeaf (p : ℕ) (hp : p∈P \ I) :
      (∃ c∈P, 3<c ∧ c∣p+1) ∨ p∈L∪G := by
    by_cases h : ∃ c∈P, 3<c ∧ c∣p+1
    · exact Or.inl h
    · exact Or.inr (leaf p hp (fun c cp c3 d => h ⟨c,cp,c3,d⟩))
  have e (p : ℕ) (hp : p∈P \ I) (c : ℕ) (hc : c∈P) (c3 : 3<c) (d : c∣p+1) :
      supportFactor p * supportContinuation T B p ≤ supportContinuation T B c := by
    have pm := mem_sdiff.mp hp
    apply parent_envelope_edge (prime c hc).1 c3 (prime p pm.1).1 (prime p pm.1).2 (residue p hp) d
    · intro pt
      have cq : c≤p := by
        obtain ⟨k,eq,_,_⟩ := OMA.ExponentThirteenParent.uncharged_parent_parameter
          (prime c hc).1 c3 (prime p pm.1).1 (residue p hp) d
        have kp : 0<k := by
          by_contra! no
          have hz : k=0 := by omega
          rw [hz,zero_mul] at eq
          omega
        have grow := Nat.mul_le_mul_right (2*c) kp
        simp only [Nat.one_mul] at grow
        omega
      exact smallEdge p (cover p pm.1 pt) pm.2 c (cover c hc (le_trans cq pt)) (residue p hp) c3 d
    · exact fun ct _ => cross c (cover c hc ct)
  have tl (p : ℕ) (hp : p∈L∪G) : 1≤supportFactor p * supportContinuation T B p := by
    rcases mem_union.mp hp with sm|big
    · have h := inL p sm
      exact one_le_mul_of_one_le_of_one_le (sf1 p h.2.2) (continuation_one h.2.2 (fun _ => b1 p h.1))
    · have h := inG p big
      exact one_le_mul_of_one_le_of_one_le (sf1 p h.2) (continuation_one h.2 (fun t => False.elim (Nat.not_le_of_gt h.1 t)))
  have result := support_envelope orLeaf single slots e
    (fun p hp => le_trans (by decide : (0:ℚ)≤1) (sf1 p (prime p (mem_sdiff.mp hp).1).2))
    (fun p hp => liftp p (mem_sdiff.mp hp).1)
    (fun p hp => by simpa [supportContinuation,(inU p hp).2] using b1 p (inU p hp).1) tl
  have dis : Disjoint L G := Finset.disjoint_left.mpr (fun p pl pg => (Nat.not_le_of_gt (inG p pg).1) (inL p pl).2.1)
  rw [Finset.prod_union dis] at result
  have a : (∏ p∈U,supportContinuation T B p) = ∏ p∈U,B p := by
    exact prod_congr rfl (fun p hp => if_pos (inU p hp).2)
  have b : (∏ p∈L,supportFactor p * supportContinuation T B p) = ∏ p∈L,supportFactor p * B p := by
    exact prod_congr rfl (fun p hp => by rw [supportContinuation,if_pos (inL p hp).2.1])
  have g : (∏ p∈G,supportFactor p * supportContinuation T B p) = ∏ p∈G, ((p:ℚ)+1)/((p:ℚ)-1) := by
    apply prod_congr rfl
    intro p hp
    have h := inG p hp
    rw [supportContinuation,if_neg (Nat.not_le_of_gt h.1)]
    have pos : (0:ℚ)<p := by exact_mod_cast (by omega : 0<p)
    unfold supportFactor
    field_simp
  rwa [a,b,g,←mul_assoc] at result
end Erdos1052.Research
#print axioms Erdos1052.Research.state_envelope
