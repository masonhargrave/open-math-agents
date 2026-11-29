import MassForest
namespace OMA.MassForest

/-- The i-th listed child has a certified lower bound on its edge multiplier,
where i is zero based. The raw bound is on vertex values, not on the mass. -/
inductive Ranked (rank : ℕ → ℕ) (p : ℕ) : ℕ → List ℕ → Prop
| nil (i : ℕ) : Ranked rank p i []
| cons {i v : ℕ} {vs : List ℕ} (edge : rank i*p ≤ v+1)
    (tail : Ranked rank p (i+1) vs) : Ranked rank p i (v::vs)

theorem edge_charge {t p q : ℕ} (hp : 2≤p) (ht : 2≤t) (edge : t*p≤q+1) :
    (t:ℚ)*weight q ≤ weight p := by
  have hq : 2≤q := by nlinarith
  have d : t*(p-1)≤q-1 := by
    have e : t*(p-1)+t=t*p := by rw [← Nat.mul_succ, show (p-1).succ=p by omega]
    omega
  have a : (0:ℚ)<↑(p-1) := by exact_mod_cast (show 0<p-1 by omega)
  have b : (0:ℚ)<↑(q-1) := by exact_mod_cast (show 0<q-1 by omega)
  simp only [weight,mul_one_div]
  rw [div_le_div_iff₀ b a,one_mul]
  exact_mod_cast d

/-- Actual higher-endpoint arcs with even quotient. Sorting distinct child
quotients in increasing order puts the ith quotient at least 2(i+1). -/
theorem even_edge_rank {i m p q : ℕ} (rank : i+1≤m) (edge : q+1=2*m*p) :
    (2*(i+1))*p≤q+1 := by rw [edge]; gcongr

theorem ordinary_edge_rank {i k p q : ℕ} (rank : i+1≤k) (edge : q+1=2^k*p) :
    (2^(i+1))*p≤q+1 := by rw [edge]; gcongr; norm_num

theorem binary {p : ℕ} {xs : List ℕ} (hp : 2≤p) (deg : xs.length≤2)
    (ranks : Ranked (fun i=>2*(i+1)) p 0 xs) : 4*cost xs ≤ 3*weight p := by
  cases ranks with
  | nil => simpa [cost] using (show 0≤3*weight p by unfold weight; positivity)
  | @cons _ q xs e ranks =>
    have first := edge_charge hp (by decide) e
    norm_num at first
    cases ranks with
    | nil =>
      change 4*(weight q+0)≤3*weight p
      linarith [show 0≤weight p by unfold weight; positivity]
    | @cons _ s xs e r =>
      have second := edge_charge hp (by decide) e
      norm_num at second
      have empty : xs=[] := List.length_eq_zero_iff.mp (by simpa using deg)
      subst xs
      change 4*(weight q+(weight s+0))≤3*weight p
      linarith

theorem ternary {p : ℕ} {xs : List ℕ} (hp : 2≤p) (deg : xs.length≤3)
    (ranks : Ranked (fun i=>2*(i+1)) p 0 xs) : 12*cost xs ≤ 11*weight p := by
  cases ranks with
  | nil => simpa [cost] using (show 0≤11*weight p by unfold weight; positivity)
  | @cons _ q xs e ranks =>
    have f := edge_charge hp (by decide) e
    norm_num at f
    cases ranks with
    | nil =>
      change 12*(weight q+0)≤11*weight p
      linarith [show 0≤weight p by unfold weight; positivity]
    | @cons _ s xs e ranks =>
      have g:=edge_charge hp (by decide) e
      norm_num at g
      cases ranks with
      | nil =>
        change 12*(weight q+(weight s+0))≤11*weight p
        linarith [show 0≤weight p by unfold weight; positivity]
      | @cons _ t xs e ranks =>
        have h:=edge_charge hp (by decide) e
        norm_num at h
        have empty : xs=[] := List.length_eq_zero_iff.mp (by simpa using deg)
        subst xs
        change 12*(weight q+(weight s+(weight t+0)))≤11*weight p
        linarith

private theorem ordinary_sum {p i : ℕ} {xs : List ℕ} (hp : 2≤p)
    (ranks : Ranked (fun j=>2^(j+1)) p i xs) :
    (2:ℚ)^(i+xs.length)*cost xs ≤ ((2:ℚ)^xs.length-1)*weight p := by
  induction ranks with
  | nil => simp [cost]
  | @cons i q xs e _ ih =>
    have hi : 2≤2^(i+1) := Nat.pow_le_pow_right (by decide : 0<2) (show 1≤i+1 by omega)
    have edge := edge_charge hp hi e
    push_cast at edge
    have head := mul_le_mul_of_nonneg_left edge (show (0:ℚ)≤2^xs.length by positivity)
    change (2:ℚ)^(i+(xs.length+1))*(weight q+cost xs) ≤ ((2:ℚ)^(xs.length+1)-1)*weight p
    rw [show i+(xs.length+1)=(i+1)+xs.length by omega, pow_add _ (i+1) xs.length] at *
    rw [pow_succ (2:ℚ) xs.length]
    nlinarith only [head,ih]

/-- Binary powers permit arbitrary fixed finite outdegree b. Each layer's
reciprocal cost contracts by at least 2^(-b) of the preceding layer's cost. -/
theorem ordinary {p b : ℕ} {xs : List ℕ} (hp : 2≤p) (deg : xs.length≤b)
    (ranks : Ranked (fun j=>2^(j+1)) p 0 xs) :
    (2:ℚ)^b*cost xs ≤ ((2:ℚ)^b-1)*weight p := by
  have a:=ordinary_sum hp ranks
  simp only [Nat.zero_add] at a
  have wp : 0≤weight p := by unfold weight; positivity
  have cp : cost xs≤weight p := by
    have le : (2:ℚ)^xs.length*cost xs ≤ (2:ℚ)^xs.length*weight p := by linarith
    exact le_of_mul_le_mul_left le (by positivity)
  have big := pow_le_pow_right₀ (by norm_num : (1:ℚ)≤2) deg
  have der:=mul_nonneg (sub_nonneg.mpr big) (sub_nonneg.mpr cp)
  nlinarith only [a,der]

theorem children_contract {K : ℕ} {row : List ℕ} (kids : ℕ→List ℕ)
    (localBound : ∀p∈row,(K:ℚ)*cost (kids p) ≤ ((K:ℚ)-1)*weight p) :
    (K:ℚ)*cost (row.flatMap kids) ≤ ((K:ℚ)-1)*cost row := by
  induction row with
  | nil => simp [cost]
  | cons p row ih =>
    have first:=localBound p (by simp)
    have tail:=ih (fun q h=>localBound q (by simp [h]))
    rw [List.flatMap_cons,cost_append]
    change (K:ℚ)*(cost (kids p)+cost (List.flatMap kids row))≤((K:ℚ)-1)*(weight p+cost row)
    nlinarith only [first,tail]

#print axioms OMA.MassForest.binary
#print axioms OMA.MassForest.ternary
#print axioms OMA.MassForest.ordinary
#print axioms OMA.MassForest.children_contract
end OMA.MassForest
