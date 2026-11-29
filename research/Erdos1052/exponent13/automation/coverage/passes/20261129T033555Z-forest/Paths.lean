import Children
namespace OMA.MassForest

/-- Increasing paths need only q+1≥2p. In particular this covers simple odd
prime divisors p of q+1 even if odd cofactors are present. -/
inductive Growing : ℕ → List ℕ → Prop
| stop (p : ℕ) : Growing p []
| next {p q : ℕ} {tail : List ℕ} (edge : 2*p≤q+1) (rest : Growing q tail) :
    Growing p (q::tail)

theorem path_cost {p l} (start : 2≤p) (path : Growing p l) :
    cost (p::l) ≤ 2*weight p := by
  induction path with
  | stop u => change weight u + 0 ≤ 2*weight u; linarith [show 0≤weight u by unfold weight; positivity]
  | @next p q tail e _ ih =>
    have c:=edge_charge start (by decide) e
    norm_num at c
    have tailCap:=ih (show 2≤q by omega)
    change weight p+cost (q::tail)≤2*weight p
    linarith

def roots (paths : List (ℕ × List ℕ)) : List ℕ := paths.map Prod.fst
def vertices (paths : List (ℕ × List ℕ)) : List ℕ := paths.flatMap (fun v=>v.1::v.2)

theorem paths_cost {paths : List (ℕ × List ℕ)}
    (good : ∀x∈paths,2≤x.1 ∧ Growing x.1 x.2) :
    cost (vertices paths) ≤ 2*cost (roots paths) := by
  induction paths with
  | nil => simp [cost,vertices,roots]
  | cons x l ih =>
    obtain ⟨h,p⟩:=good x (by simp)
    have tail:=ih (fun y hy=>good _ (by simp [hy]))
    have c:=path_cost h p
    change cost ((x.1::x.2)++vertices l)≤2*(weight x.1+cost (roots l))
    rw [cost_append]
    linarith

/-- Product mass of the counted complement may be smaller than its path cover's
product. Overlaps can therefore be counted several times in this upper bound. -/
theorem many_paths_root {d r : ℕ} {paths : List (ℕ × List ℕ)} {M : ℚ}
    (hd : 0<d) (hr : 2≤r) (start : ∀p∈roots paths,r≤p)
    (paths_good : ∀x∈paths,2≤x.1 ∧ Growing x.1 x.2)
    (good : ∀p∈vertices paths,2≤p)
    (cover : M≤abundance (vertices paths)) (gap : 1+1/(d:ℚ)<M) :
    r-1 < 2*(d+1)*paths.length := by
  have h:=root_bound_of_cost hd hr start (paths_cost paths_good) good cover gap
  simpa [roots,Nat.mul_comm 2 (d+1)] using h

/-- Original normalized 31 abundance equation, two distinguished paths as in
Joint23and47 plus any finite number of arbitrarily long additional paths. -/
theorem normalized31_many_paths {a z w r : ℕ} {ks hs : List ℕ}
    {paths : List (ℕ × List ℕ)} {M : ℚ} (ha : 32≤a)
    (p : OMA.TwoPathCut.Above 23 ks z) (q : OMA.TwoPathCut.Above 47 hs w)
    (source : ((2:ℚ)^a+1)*(OMA.TwoPathCut.mass 23 ks*OMA.TwoPathCut.mass 47 hs*M)=
      (2237301/2097152:ℚ)*2^a) (hr : 2≤r) (start : ∀p∈roots paths,r≤p)
    (paths_good : ∀x∈paths,2≤x.1 ∧ Growing x.1 x.2) (good : ∀p∈vertices paths,2≤p)
    (cover : M≤abundance (vertices paths)) : r-1<7386*paths.length := by
  have g:=OMA.TwoPathCut.normalized31_extra_mass ha p q source
  have eq : (3693/3692:ℚ)=1+1/3692 := by norm_num
  rw [eq] at g
  exact many_paths_root (d:=3692) (by decide) hr start paths_good good cover g

#print axioms OMA.MassForest.normalized31_many_paths
end OMA.MassForest
