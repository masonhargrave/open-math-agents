import Balance
import Mathlib.Data.Nat.Prime.Basic

set_option maxRecDepth 40000
namespace OMA.TwoPathCut

/-- The two distinguished starts are exempt from the common 929 floor. -/
inductive Above : ℕ → List ℕ → ℕ → Prop
  | stop (u : ℕ) : Above u [] u
  | next {u v z k : ℕ} {ks : List ℕ} (positive : 0<k)
    (edge : v+1=2^k*u) (prime : v.Prime) (floor : 929≤v)
    (rest : Above v ks z) : Above u (k::ks) z

theorem Above.chain {u ks z} (p : Above u ks z) : Chain u ks z := by
  induction p with
  | stop u => exact .stop u
  | next pos edge _ _ _ ih => exact .next pos edge ih

private theorem gap_after {u k ks z} (p : Above u (k::ks) z) {K : ℕ}
    (h : K≤k) : loss (k::ks) ≤ 2/(2:ℚ)^K := by
  have L := first_edge_loss p.chain
  apply (le_div_iff₀ (by positivity)).mpr
  exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) h) L.1).trans L.2

private theorem loss47 {ks z} (p : Above 47 ks z) : loss ks ≤ 1/512 := by
  cases p with
  | stop => norm_num [loss]
  | @next _ v z k ks pos edge prime floor tail =>
    have hk : 10≤k := by
      by_contra! e
      have table : ∀ i : Fin 10, 929≤2^i.val*47-1 → ¬Nat.Prime (2^i.val*47-1) := by decide +kernel
      have eq : 2^k*47-1=v := by omega
      exact table ⟨k,e⟩ (by simpa only [eq] using floor) (by simpa only [eq] using prime)
    simpa only [show (2/(2:ℚ)^10)=1/512 by norm_num] using
      gap_after (Above.next pos edge prime floor tail) hk

private theorem loss1471 {ks z} (p : Above 1471 ks z) : loss ks ≤ 1/8 := by
  cases p with
  | stop => norm_num [loss]
  | @next _ v z k ks pos edge prime floor tail =>
    have hk : 4≤k := by
      by_contra! e
      have table : ∀ i : Fin 4, ¬Nat.Prime (2^i.val*1471-1) := by decide +kernel
      have eq : 2^k*1471-1=v := by omega
      exact table ⟨k,e⟩ (by simpa only [eq] using prime)
    simpa only [show (2/(2:ℚ)^4)=1/8 by norm_num] using
      gap_after (Above.next pos edge prime floor tail) hk

private theorem loss23 {ks z} (p : Above 23 ks z) : loss ks ≤ 9/512 := by
  cases p with
  | stop => norm_num [loss]
  | @next _ v z k ks pos edge prime floor tail =>
    by_cases hk : 7≤k
    · have x := gap_after (Above.next pos edge prime floor tail) hk
      norm_num at x
      linarith
    · have table : ∀ i : Fin 7, 929≤2^i.val*23-1 → Nat.Prime (2^i.val*23-1) → i.val=6 := by decide +kernel
      have eq : 2^k*23-1=v := by omega
      have six := table ⟨k,by omega⟩ (by simpa only [eq] using floor) (by simpa only [eq] using prime)
      change k=6 at six
      subst k
      norm_num at edge
      have eqv : v=1471 := by omega
      subst v
      have small := loss1471 tail
      simp only [loss]
      norm_num
      linarith

private theorem mass_cap {u z ks} {c : ℚ} (hu : 0<u) (p : Above u ks z)
    (hx : loss ks≤c) (hc : c < u) : mass u ks ≤ ((u:ℚ)+1)/(u-c) := by
  have hpos : (0:ℚ)<u-c := by linarith
  have e := endpoint p.chain
  have eq : mass u ks=((u:ℚ)+1)/((u:ℚ)-loss ks) := by
    rw [telescope p.chain hu,←e,div_div_eq_mul_div]
  rw [eq]
  apply div_le_div_of_nonneg_left (by positivity) hpos
  linarith

/-- The complete normalized-31 source cannot consist exactly of two ordinary
paths rooted at 23 and 47 if every later vertex is prime at least 929, a ≥ 12.
The paths may both be arbitrarily long, or either may stop at its initial root. -/
theorem normalized31_excludes_exact_two_paths {a z w : ℕ} {ks hs : List ℕ}
    (ha : 12≤a) (p : Above 23 ks z) (q : Above 47 hs w) :
    ((2:ℚ)^a+1)*(mass 23 ks * mass 47 hs) ≠ (2237301/2097152 : ℚ)*2^a := by
  have pcap := mass_cap (by decide) p (loss23 p) (by norm_num)
  have qcap := mass_cap (by decide) q (loss47 q) (by norm_num)
  have non : (0:ℚ) ≤ mass 47 hs := by rw [telescope q.chain (by decide)]; positivity
  have both := mul_le_mul pcap qcap non (by norm_num)
  have final := mul_le_mul_of_nonneg_left both (show 0≤(2:ℚ)^a+1 by positivity)
  intro eq
  rw [eq] at final
  have floor : (4096:ℚ) ≤ 2^a := by
    calc (4096:ℚ) = 2^12 := by norm_num
         _ ≤ 2^a := pow_le_pow_right₀ (by norm_num) ha
  norm_num at final
  linarith

/-- If extra support has total multiplicative mass M beyond the two paths,
the exact joint-31 source requires a quantitative lower bound on M. -/
theorem normalized31_extra_mass {a z w : ℕ} {ks hs : List ℕ} {M : ℚ}
    (ha : 32≤a) (p : Above 23 ks z) (q : Above 47 hs w)
    (source : ((2:ℚ)^a+1)*(mass 23 ks * mass 47 hs * M) =
      (2237301/2097152 : ℚ)*2^a) : 3693/3692 < M := by
  by_contra! tiny
  have pcap := mass_cap (by decide) p (loss23 p) (by norm_num)
  have qcap := mass_cap (by decide) q (loss47 q) (by norm_num)
  have nonP : (0:ℚ) ≤ mass 23 ks := by rw [telescope p.chain (by decide)]; positivity
  have nonQ : (0:ℚ) ≤ mass 47 hs := by rw [telescope q.chain (by decide)]; positivity
  have both := mul_le_mul pcap qcap nonQ (by norm_num)
  have m1 := mul_le_mul_of_nonneg_left tiny (mul_nonneg nonP nonQ)
  have cap := m1.trans (mul_le_mul_of_nonneg_right both (by norm_num))
  have final := mul_le_mul_of_nonneg_left cap (show 0≤(2:ℚ)^a+1 by positivity)
  rw [source] at final
  have big : (2:ℚ)^32 ≤ 2^a := pow_le_pow_right₀ (by norm_num) ha
  norm_num at final big
  linarith

theorem normalized31_single_extra_prime {a z w t : ℕ} {ks hs : List ℕ}
    (ha : 32≤a) (p : Above 23 ks z) (q : Above 47 hs w) (ht : 0<t)
    (source : ((2:ℚ)^a+1)*(mass 23 ks * mass 47 hs * (((t:ℚ)+1)/t)) =
      (2237301/2097152 : ℚ)*2^a) : t≤3691 := by
  have floor := normalized31_extra_mass ha p q source
  have tpos : (0:ℚ)<t := by exact_mod_cast ht
  rw [lt_div_iff₀ tpos] at floor
  have : (t:ℚ) < 3692 := by linarith
  exact Nat.le_of_lt_succ (by exact_mod_cast this)

#print axioms OMA.TwoPathCut.normalized31_excludes_exact_two_paths
#print axioms OMA.TwoPathCut.normalized31_extra_mass
#print axioms OMA.TwoPathCut.normalized31_single_extra_prime
end OMA.TwoPathCut
