import Joint23and47
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace OMA.MassForest

def weight (p : ℕ) : ℚ := 1/(↑(p-1):ℚ)
def cost (l : List ℕ) : ℚ := (l.map weight).sum
def atom (p : ℕ) : ℚ := ((p:ℚ)+1)/p
def abundance (l : List ℕ) : ℚ := (l.map atom).prod
def inverse (l : List ℕ) : ℚ := (l.map fun p => (p:ℚ)/(p+1)).prod

theorem cost_nonnegative (l : List ℕ) : 0≤cost l := by
  induction l with
  | nil => simp [cost]
  | cons p l ih =>
    change 0 ≤ weight p + cost l
    exact add_nonneg (by unfold weight; positivity) ih

private theorem atom_bounds (p : ℕ) (hp : 2≤p) :
    1-weight p ≤ (p:ℚ)/(p+1) ∧ (p:ℚ)/(p+1)≤1 := by
  have pr : (2:ℚ)≤p := by exact_mod_cast hp
  simp only [weight,Nat.cast_sub (by omega : 1≤p),Nat.cast_one]
  constructor
  · have p1 : (0:ℚ)<p-1 := by linarith
    apply (le_div_iff₀ (by linarith)).mpr
    field_simp
    nlinarith
  · apply (div_le_iff₀ (by linarith)).mpr; linarith

theorem inverse_lower {xs : List ℕ} (hs : ∀p∈xs, 2≤p) : 1-cost xs ≤ inverse xs := by
  induction xs with
  | nil => simp [cost,inverse]
  | cons p xs ih =>
    have hp := hs p (by simp)
    have tail := ih (fun j hj=>hs j (by simp [hj]))
    have b:=atom_bounds p hp
    have non : (0:ℚ) ≤ p/(p+1) := by positivity
    have mass := mul_le_mul_of_nonneg_left tail non
    have err := mul_nonneg (cost_nonnegative xs) (sub_nonneg.mpr b.2)
    change 1-(weight p+cost xs) ≤ ((p:ℚ)/(p+1))*inverse xs
    linarith only [show 1 - (weight p + cost xs) ≤ ((p:ℚ)/(p+1)) * (1-cost xs) by
      nlinarith [b.1,err],mass]

theorem inverse_identity {xs : List ℕ} (hs : ∀p∈xs, 2≤p) : abundance xs * inverse xs=1 := by
  induction xs with
  | nil => simp [abundance,inverse]
  | cons p xs ih =>
    have hp := hs p (by simp)
    have tail := ih (fun j hj=>hs j (by simp [hj]))
    change ((((p:ℚ)+1)/p)*abundance xs)*(((p:ℚ)/(p+1))*inverse xs)=1
    have key : (((p:ℚ)+1)/p)*((p:ℚ)/(p+1))=1 := by
      have : (0:ℚ)<p := by exact_mod_cast (show 0<p by omega)
      field_simp
    calc
      _ = ((((p:ℚ)+1)/p)*((p:ℚ)/(p+1)))*(abundance xs * inverse xs) := by ring
      _ = 1 := by rw [key,tail,mul_one]

/-- A finite sequence of generations. K ≥ 1 encodes transmission of at most
(K−1)/K of the reciprocal weight to the next row. -/
inductive Layers (K : ℕ) : List ℕ → List (List ℕ) → Prop
| stop (row : List ℕ) : Layers K row []
| next {row next : List ℕ} {rest : List (List ℕ)}
    (contract : (K:ℚ)*cost next ≤ ((K:ℚ)-1)*cost row)
    (tail : Layers K next rest) : Layers K row (next::rest)

theorem cost_append (a b : List ℕ) : cost (a++b)=cost a+cost b := by simp [cost]

theorem forest_cost {K row rest} (hk : 1≤K) (f : Layers K row rest) :
    cost (row++rest.flatten) ≤ (K:ℚ)*cost row := by
  induction f with
  | stop row =>
    simp only [List.flatten_nil,List.append_nil]
    have k : (1:ℚ)≤K := by exact_mod_cast hk
    simpa using mul_le_mul_of_nonneg_right k (cost_nonnegative row)
  | @next row next rest c t ih =>
    simp only [List.flatten_cons,cost_append]
    rw [cost_append] at ih
    linarith

theorem cost_at_floor {r : ℕ} (hr : 2≤r) {xs : List ℕ} (floor : ∀p∈xs,r≤p) :
    (↑(r-1):ℚ) * cost xs ≤ xs.length := by
  induction xs with
  | nil => simp [cost]
  | cons p xs ih =>
    have hp:=floor p (by simp)
    have ht:= ih (fun j hj=>floor j (by simp [hj]))
    have dpos : (0:ℚ)<↑(p-1) := by exact_mod_cast (show 0<p-1 by omega)
    have low : (↑(r-1):ℚ)≤↑(p-1) := by exact_mod_cast Nat.sub_le_sub_right hp 1
    have bound : (↑(r-1):ℚ)*weight p≤1 := by
      simp only [weight,mul_one_div]; exact (div_le_one dpos).mpr low
    change (↑(r-1):ℚ)*(weight p+cost xs)≤↑(xs.length+1)
    push_cast
    linarith only [show (↑(r-1):ℚ)*(weight p+cost xs) =
        (↑(r-1):ℚ)*weight p + (↑(r-1):ℚ)*cost xs by ring,bound,ht]

/-- M may be bounded by the listed product, allowing a cover that counts some
vertices more than once. The count is of root occurrences in the cover. -/
theorem root_bound_of_cost {K d r : ℕ} {row xs : List ℕ} {M : ℚ}
    (hd : 0<d) (hr : 2≤r) (floor : ∀p∈row,r≤p)
    (hcost : cost xs≤(K:ℚ)*cost row) (good : ∀p∈xs,2≤p)
    (cover : M≤abundance xs) (gap : 1+1/(d:ℚ)<M) :
    r-1 < (d+1)*K*row.length := by
  have pos : (0:ℚ)<d := by exact_mod_cast hd
  have invnon : ∀ l : List ℕ, 0≤inverse l := by
    intro l; induction l with
    | nil => simp [inverse]
    | cons j l ih => exact mul_nonneg (show (0:ℚ)≤j/(j+1) by positivity) ih
  have h1 := inverse_identity good
  change abundance xs * inverse xs=1 at h1
  have a : 1+1/(d:ℚ)<abundance xs := lt_of_lt_of_le gap cover
  have invpos : 0<inverse xs := by
    by_contra! n
    rw [le_antisymm n (invnon xs),mul_zero] at h1; norm_num at h1
  have strict := mul_lt_mul_of_pos_right a invpos
  rw [h1] at strict
  have inv : (d+1:ℚ)*inverse xs < d := by
    field_simp at strict
    linarith
  have lower := inverse_lower good
  change 1-cost xs ≤ inverse xs at lower
  have hl := mul_le_mul_of_nonneg_left lower (show (0:ℚ)≤d+1 by positivity)
  have high : 1 < ((d:ℚ)+1)*(K:ℚ)*cost row := by
    have scaled := mul_le_mul_of_nonneg_left hcost (show (0:ℚ)≤d+1 by positivity)
    nlinarith only [inv,hl,scaled]
  have rootpos : (0:ℚ)<↑(r-1) := by exact_mod_cast (show 0<r-1 by omega)
  have small := mul_lt_mul_of_pos_right high rootpos
  have cap := mul_le_mul_of_nonneg_left (cost_at_floor hr floor) (show 0≤((d:ℚ)+1)*(K:ℚ) by positivity)
  exact_mod_cast (show (↑(r-1):ℚ)<((d:ℚ)+1)*K*row.length by nlinarith only [small,cap])

theorem forest_root_bound {K d r : ℕ} {row : List ℕ} {rest : List (List ℕ)} {M : ℚ}
    (hk : 1≤K) (hd : 0<d) (hr : 2≤r) (floor : ∀p∈row,r≤p)
    (f : Layers K row rest) (good : ∀p∈row++rest.flatten,2≤p)
    (cover : M≤abundance (row++rest.flatten)) (gap : 1+1/(d:ℚ)<M) :
    r-1 < (d+1)*K*row.length :=
  root_bound_of_cost hd hr floor (forest_cost hk f) good cover gap

#print axioms OMA.MassForest.forest_root_bound
end OMA.MassForest
