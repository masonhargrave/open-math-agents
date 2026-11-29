import MersenneTail
namespace OMA.MassForest
open Finset

theorem pure_path_cover_cost {es : List ℕ} {paths : List (ℕ × List ℕ)}
    (repr : roots paths = es.map mersenne) (distinct : es.Nodup)
    (valid : ∀e∈es, (mersenne e).Prime ∧ 128≤mersenne e)
    (pGood : ∀x∈paths, 2≤x.1 ∧ Growing x.1 x.2) :
    cost (vertices paths) ≤ 13/49140 := by
  have rsum : cost (roots paths) = ∑ e∈es.toFinset,weight (mersenne e) := by
    rw [repr]
    unfold cost
    rw [List.map_map,List.sum_toFinset _ distinct] <;> rfl
  have h := mersenne_root_weights es.toFinset (fun e he => valid e (List.mem_toFinset.mp he))
  have c := paths_cost pGood
  rw [rsum] at c
  linarith

/-- A cover consisting entirely of paths from distinct pure roots cannot
supply the exact residual mass above two distinguished ordinary paths. -/
theorem normalized31_not_all_mersenne_paths {a z w : ℕ} {ks hs : List ℕ}
    {es : List ℕ} {paths : List (ℕ × List ℕ)} {M : ℚ} (ha : 32≤a)
    (p : OMA.TwoPathCut.Above 23 ks z) (q : OMA.TwoPathCut.Above 47 hs w)
    (source : ((2:ℚ)^a+1)*(OMA.TwoPathCut.mass 23 ks*OMA.TwoPathCut.mass 47 hs*M)=
      (2237301/2097152:ℚ)*2^a)
    (repr : roots paths = es.map mersenne) (distinct : es.Nodup)
    (valid : ∀e∈es, (mersenne e).Prime ∧ 128≤mersenne e)
    (pGood : ∀x∈paths, 2≤x.1 ∧ Growing x.1 x.2)
    (good : ∀p∈vertices paths,2≤p) : ¬ M≤abundance (vertices paths) := by
  intro cover
  have gap := OMA.TwoPathCut.normalized31_extra_mass ha p q source
  have lim := pure_path_cover_cost repr distinct valid pGood
  have lower := inverse_lower good
  have pos : 0 < inverse (vertices paths) := by linarith
  have mass := lt_of_lt_of_le gap cover
  have mul := mul_lt_mul_of_pos_right mass pos
  rw [inverse_identity good] at mul
  linarith

#print axioms pure_path_cover_cost
#print axioms normalized31_not_all_mersenne_paths
end OMA.MassForest
