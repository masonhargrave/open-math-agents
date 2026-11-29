import Paths
import Mathlib.NumberTheory.LucasLehmer

namespace OMA.MassForest
open Finset

private def decay (e : ℕ) : ℚ := 1/(2:ℚ)^e

/-- At floor 929, the exponent 13 is isolated from the remaining odd-prime exponents. -/
theorem mersenne_shape {e : ℕ} (hp : (mersenne e).Prime) (floor : 929 ≤ mersenne e) :
    e=13 ∨ ∃ j, e=17+2*j := by
  by_cases small : e<17
  · have ten : 10≤e := by
      by_contra! little
      have lim := (mersenne_le_mersenne (p:=e) (q:=9)).mpr (by omega)
      norm_num [mersenne] at lim
      omega
    have table : ∀ i : Fin 17, 10≤i.val → i.val.Prime → i.val=11 ∨ i.val=13 := by decide +kernel
    rcases table ⟨e,small⟩ ten hp.of_mersenne with h|h
    · change e=11 at h
      rw [h] at hp
      exact ((by norm_num [mersenne] : ¬(mersenne 11).Prime) hp).elim
    · exact Or.inl h
  · have odd := hp.of_mersenne.odd_of_ne_two (by omega)
    obtain ⟨j,eq⟩ := odd
    exact Or.inr ⟨j-8,by omega⟩

private theorem odd_tail (k : ℕ) :
    ∑ j∈range k, decay (17+2*j) ≤ 1/98304 := by
  have exactsum (n : ℕ) :
      (∑ j∈range n, decay (17+2*j)) + 4/3 * decay (17+2*n) = 1/98304 := by
    induction n with
    | zero => norm_num [decay]
    | succ n ih =>
      rw [sum_range_succ]
      have move : decay (17+2*(n+1))=decay (17+2*n)/4 := by
        rw [show 17+2*(n+1)=17+2*n+2 by omega]
        unfold decay
        rw [pow_add]; ring
      rw [move]; linarith only [ih]
  have pos : 0≤decay (17+2*k) := by unfold decay; positivity
  linarith only [exactsum k,pos]

private theorem cost_atom (e : ℕ) (h : 13≤e) :
    weight (mersenne e) ≤ (4096/4095:ℚ)*decay e := by
  have floor : (8192:ℕ)≤2^e := (show 2^13≤2^e from Nat.pow_le_pow_right (by decide) h)
  have cast₁ : (↑(mersenne e-1):ℚ)=(2:ℚ)^e-2 := by
    unfold mersenne
    have low : 1≤2^e-1 := by omega
    rw [Nat.cast_sub low,Nat.cast_sub (by omega : 1≤2^e)]
    push_cast
    ring
  have big : (8192:ℚ)≤(2:ℚ)^e := by exact_mod_cast floor
  unfold weight decay
  rw [cast₁]
  have a : (0:ℚ)<2^e-2 := by linarith
  have b : (0:ℚ)<2^e := by positivity
  field_simp
  linarith

theorem mersenne_root_weights (S : Finset ℕ)
    (valid : ∀ e∈S, (mersenne e).Prime ∧ 929≤mersenne e) :
    ∑ e∈S, weight (mersenne e) ≤ 13/98280 := by
  let k := S.sup id + 1
  let T := (range k).image (fun j => 17+2*j)
  have inj : Function.Injective (fun j : ℕ => 17+2*j) := fun x y eq => by omega
  have sub : S ⊆ insert 13 T := by
    intro e he
    rcases mersenne_shape (valid e he).1 (valid e he).2 with eq|⟨j,eq⟩
    · exact mem_insert.mpr (Or.inl eq)
    · have hle : e≤S.sup id := le_sup (f:=id) he
      have jk : j<k := by dsimp [k]; omega
      exact mem_insert.mpr (Or.inr (mem_image.mpr ⟨j,mem_range.mpr jk,eq.symm⟩))
  have no13 : 13∉T := by
    intro h; obtain ⟨j,_,eq⟩ := mem_image.mp h; omega
  have sumT : ∑ e∈T, decay e = ∑ j∈range k, decay (17+2*j) :=
    sum_image (fun _ _ _ _ eq => inj eq)
  have gap := sum_le_sum_of_subset_of_nonneg (f:=decay) sub (fun _ _ _ => by unfold decay; positivity)
  rw [sum_insert no13,sumT] at gap
  have weighted : ∑ e∈S, weight (mersenne e) ≤ ∑ e∈S, (4096/4095:ℚ)*decay e := by
    apply sum_le_sum
    intro e he
    apply cost_atom
    rcases mersenne_shape (valid e he).1 (valid e he).2 with h|⟨j,h⟩ <;> omega
  rw [←mul_sum] at weighted
  have lim := odd_tail k
  have at13 : decay 13 = 1/8192 := by norm_num [decay]
  rw [at13] at gap
  linarith

end OMA.MassForest
#print axioms OMA.MassForest.mersenne_shape
#print axioms OMA.MassForest.mersenne_root_weights
