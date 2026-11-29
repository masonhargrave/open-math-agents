import Paths
namespace OMA.MassForest

theorem even_quotient {p q : ℕ} (hp : Odd p) (hq : Odd q) (edge : p ∣ q+1) :
    ∃ m : ℕ, 0<m ∧ q+1=2*m*p := by
  have e : 2 ∣ q+1 := by
    obtain ⟨j,h⟩:=hq
    exact ⟨j+1,by omega⟩
  obtain ⟨m,eq⟩:=hp.coprime_two_left.mul_dvd_of_dvd_of_dvd e edge
  refine ⟨m,?_,?_⟩
  · by_contra! zero
    have : m=0 := by omega
    simp [this] at eq
  · rw [eq]; ring

/-- Ordered even quotients, or ordered exponents of two, encode disjoint siblings.
Cover lists in different layers or different trees may nevertheless overlap. -/
theorem rank_quotients {p : ℕ} (hp : 2≤p) (m : List ℕ)
    (sorted : m.Pairwise (· < ·)) (i : ℕ) (low : ∀j∈m,i+1≤j) :
    Ranked (fun t=>2*(t+1)) p i (m.map (fun j=>2*j*p-1)) := by
  induction m generalizing i with
  | nil => exact .nil i
  | cons k m ih =>
    have hi : i+1≤k := low k (by simp)
    have pos : 0<2*k*p := Nat.mul_pos (Nat.mul_pos (by decide) (by omega)) (by omega)
    apply Ranked.cons
    · have eq : 2*k*p-1+1=2*k*p := by omega
      exact even_edge_rank hi eq
    · exact ih (List.pairwise_cons.mp sorted).2 (i+1) (by
        intro j hj
        have h := (List.pairwise_cons.mp sorted).1 j hj
        omega)

theorem rank_exponents {p : ℕ} (hp : 2≤p) (es : List ℕ)
    (sorted : es.Pairwise (· < ·)) (i : ℕ) (low : ∀j∈es,i+1≤j) :
    Ranked (fun t=>2^(t+1)) p i (es.map (fun j=>2^j*p-1)) := by
  induction es generalizing i with
  | nil => exact .nil i
  | cons k es ih =>
    have hi : i+1≤k := low k (by simp)
    have pos : 0<2^k*p := by positivity
    apply Ranked.cons
    · have eq : 2^k*p-1+1=2^k*p := by omega
      exact ordinary_edge_rank hi eq
    · exact ih (List.pairwise_cons.mp sorted).2 (i+1) (by
        intro j hj
        have h: k<j := (List.pairwise_cons.mp sorted).1 j hj
        omega)

/-- A finite unfolding with potentially unbounded depth or level width.
Every layer is formed by concatenating all its parents' child lists. -/
inductive Forest (ok : ℕ → List ℕ → Prop) : List ℕ → List (List ℕ) → Prop
| stop (row) : Forest ok row []
| next {row rest} (kids : ℕ → List ℕ) (valid : ∀p∈row,ok p (kids p))
    (tail : Forest ok (row.flatMap kids) rest) : Forest ok row ((row.flatMap kids)::rest)

theorem certified {K : ℕ} {ok row rest} (f : Forest ok row rest)
    (rule : ∀p kids,ok p kids → (K:ℚ)*cost kids≤((K:ℚ)-1)*weight p) :
    Layers K row rest := by
  induction f with
  | stop _ => exact .stop _
  | next kids valid _ ih => exact .next (children_contract kids (fun p hp => rule p _ (valid p hp))) ih

def evenFan (b p : ℕ) (kids : List ℕ) : Prop :=
  2≤p ∧ kids.length≤b ∧ Ranked (fun j=>2*(j+1)) p 0 kids

def powerFan (b p : ℕ) (kids : List ℕ) : Prop :=
  2≤p ∧ kids.length≤b ∧ Ranked (fun j=>2^(j+1)) p 0 kids

theorem binary_layers {row rest} (f : Forest (evenFan 2) row rest) : Layers 4 row rest :=
  certified f (fun p kids h=>by norm_num; exact binary h.1 h.2.1 h.2.2)

theorem ternary_layers {row rest} (f : Forest (evenFan 3) row rest) : Layers 12 row rest :=
  certified f (fun p kids h=>by norm_num; exact ternary h.1 h.2.1 h.2.2)

theorem ordinary_layers {row rest b} (f : Forest (powerFan b) row rest) : Layers (2^b) row rest :=
  certified f (fun p kids h=>by push_cast; exact ordinary h.1 h.2.1 h.2.2)

theorem normalized31_forest {K a z w r : ℕ} {ks hs row : List ℕ} {rest : List (List ℕ)} {M : ℚ}
    (ha : 32≤a) (p : OMA.TwoPathCut.Above 23 ks z) (q : OMA.TwoPathCut.Above 47 hs w)
    (source : ((2:ℚ)^a+1)*(OMA.TwoPathCut.mass 23 ks*OMA.TwoPathCut.mass 47 hs*M)=
      (2237301/2097152:ℚ)*2^a) (hk : 1≤K) (hr : 2≤r) (start : ∀p∈row,r≤p)
    (f : Layers K row rest) (good : ∀p∈row++rest.flatten,2≤p)
    (cover : M≤abundance (row++rest.flatten)) : r-1<3693*K*row.length := by
  have g:=OMA.TwoPathCut.normalized31_extra_mass ha p q source
  have eq : (3693/3692:ℚ)=1+1/3692 := by norm_num
  rw [eq] at g
  exact forest_root_bound (d:=3692) hk (by decide) hr start f good cover g

#print axioms OMA.MassForest.binary_layers
#print axioms OMA.MassForest.ternary_layers
#print axioms OMA.MassForest.ordinary_layers
#print axioms OMA.MassForest.normalized31_forest
end OMA.MassForest
