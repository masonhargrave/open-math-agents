import Paths
import Mathlib.Data.List.Perm.Subperm

namespace OMA.MassForest

private theorem atom_ge_one {p : ℕ} (hp : 2≤p) : 1≤atom p := by
  have h : (0:ℚ)<p := by exact_mod_cast (show 0<p by omega)
  exact (le_div_iff₀ h).mpr (by linarith)

private theorem abundance_nonnegative (l : List ℕ) : 0 ≤ abundance l := by
  induction l with
  | nil => simp [abundance]
  | cons p l ih => exact mul_nonneg (show 0≤atom p by unfold atom; positivity) ih

theorem sublist_mass {l k : List ℕ} (s : l.Sublist k) (good : ∀p∈k,2≤p) :
    abundance l≤abundance k := by
  induction s with
  | slnil => rfl
  | @cons l k a _ ih =>
    have cap:=ih (fun p hp=>good p (by simp [hp]))
    have atLeast:=atom_ge_one (good a (by simp))
    have n := abundance_nonnegative k
    exact cap.trans (by simpa [abundance] using mul_le_mul_of_nonneg_right atLeast n)
  | @cons_cons _ _ a _ ih =>
    exact mul_le_mul_of_nonneg_left (ih (fun p hp=>good p (by simp [hp]))) (by unfold atom; positivity)

/-- A set of distinct complementary prime vertices can be covered by a
multiset with overlaps; every excess occurrence contributes a factor ≥1. -/
theorem mass_of_covered_support {actual cover : List ℕ} (distinct : actual.Nodup)
    (all : actual ⊆ cover) (good : ∀p∈cover,2≤p) : abundance actual ≤ abundance cover := by
  obtain ⟨l,perm,sub⟩:=List.subperm_iff.mp (distinct.subperm all)
  have transfer : abundance l=abundance cover := (perm.map atom).prod_eq
  rw [← transfer]
  exact sublist_mass sub (fun p hp=>good p (perm.mem_iff.mp hp))

/-- The edge inequality v+1≥2p gives this floor for the next generation.
No degree bound is used in the width theorem. -/
theorem next_generation_floor {r p v : ℕ} (hp : r≤p) (edge : 2*p≤v+1) :
    2*r-1≤v := by omega

inductive Width (W : ℕ) : ℕ → List (List ℕ) → Prop
| done (r : ℕ) : Width W r []
| next {r row tails} (size : List.length row≤W) (floor : ∀p∈row,r≤p)
    (next : Width W (2*r-1) tails) : Width W r (row::tails)

theorem width_cost {W r levels} (hw : Width W r levels) (hr : 2≤r) :
    cost levels.flatten ≤ 2*(W:ℚ)*weight r := by
  induction hw with
  | done r =>
    simp only [List.flatten_nil,cost,List.map_nil,List.sum_nil]
    unfold weight; positivity
  | @next r row tail size floor rest ih =>
    have rpos : (0:ℚ)<↑(r-1) := by exact_mod_cast (show 0<r-1 by omega)
    have one := cost_at_floor hr floor
    have size' : (row.length:ℚ)≤W := by exact_mod_cast size
    have first : cost row ≤ (W:ℚ)*weight r := by
      simp only [weight,mul_one_div]
      apply (le_div_iff₀ rpos).mpr
      rw [mul_comm]; exact one.trans size'
    have other := ih (show 2≤2*r-1 by omega)
    have equal : weight (2*r-1)=weight r/2 := by
      simp only [weight,show 2*r-1-1=2*(r-1) by omega,Nat.cast_mul,Nat.cast_ofNat]
      ring
    rw [equal] at other
    simp only [List.flatten_cons,cost_append]
    nlinarith only [first,other]

theorem normalized31_width {a z w r W : ℕ} {ks hs : List ℕ} {levels : List (List ℕ)} {M : ℚ}
    (ha : 32≤a) (p : OMA.TwoPathCut.Above 23 ks z) (q : OMA.TwoPathCut.Above 47 hs w)
    (source : ((2:ℚ)^a+1)*(OMA.TwoPathCut.mass 23 ks*OMA.TwoPathCut.mass 47 hs*M)=
      (2237301/2097152:ℚ)*2^a) (hr : 2≤r) (width : Width W r levels)
    (good : ∀p∈levels.flatten,2≤p) (cover : M≤abundance levels.flatten) : r-1<7386*W := by
  have g:=OMA.TwoPathCut.normalized31_extra_mass ha p q source
  have eq : (3693/3692:ℚ)=1+1/3692 := by norm_num
  rw [eq] at g
  have bound := width_cost width hr
  have cap : cost levels.flatten≤((2*W:ℕ):ℚ)*cost [r] := by simpa [cost] using bound
  have roots : ∀j∈[r],r≤j := by simp
  have result:=root_bound_of_cost (d:=3692) (by decide) hr roots cap good cover g
  simpa [← Nat.mul_assoc] using result

#print axioms OMA.MassForest.mass_of_covered_support
#print axioms OMA.MassForest.normalized31_width
end OMA.MassForest
