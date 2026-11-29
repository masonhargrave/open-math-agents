import JointOddBound139
import JointPresence

namespace OMA.JointPresence
open Finset OMA.Erdos1052.JointOddWindow
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts prime_dvd_prime_pow)

def oddCover : Finset ℕ := {47,53,61,71,107,127,131,137}

private theorem odd_table : ∀ p : Fin 139, p.val.Prime → p.val≠2 → p.val≠3 →
    p.val ∉ initial → p.val≠43 →
    (∀ q : Fin 139, q.val.Prime → q.val≠2 → q.val≠3 → q.val∣p.val+1 →
      q.val∈({11,23,31}:Finset ℕ)) →
    p.val ∈ oddCover := by decide +kernel

/-- In joint presence, some simple prime outside the mandatory core belongs to the
eight-element list for odd dyadic exponent. -/
theorem joint_odd_factor_cover {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (h23 : 23 ∣ n) (h31 : 31 ∣ n)
    (odd : padicValNat 2 n % 2 = 1) (ha : 64 ≤ padicValNat 2 n) : ∃ p ∈ oddCover, p ∣ n := by
  classical
  obtain ⟨u,up,ud,u2,u3,ux,ul⟩ := extra_prime_lt_139 hn one he h23 h31 ha odd
  obtain ⟨R,full,sub,pr,E,_⟩ := OMA.E1052.Thirteen.saturated_complete hn one he
  let A : Finset ℕ := {11,23,31}
  let T := R \ A
  have forbidden_subset : ({5,7,13,17,19,103,617,398581}:Finset ℕ) ⊆ initial.toFinset := by decide +kernel
  have ucrit : u ∉ ({3,5,7,13,17,19,103,617,398581}:Finset ℕ) := by
    intro h
    obtain e|rest := mem_insert.mp h
    · exact u3 e
    · exact ux (List.mem_toFinset.mp (forbidden_subset rest))
  have uR := full u (Nat.mem_primeFactors.mpr ⟨up,ud,hn.2.ne'⟩) u2 ucrit
  have Asub : A ⊆ initial.toFinset := by decide +kernel
  have uT : u ∈ T := mem_sdiff.mpr ⟨uR,fun h => ux (List.mem_toFinset.mp (Asub h))⟩
  let m := T.min' ⟨u,uT⟩
  have mt : m ∈ T := Finset.min'_mem _ _
  obtain ⟨mR,ma⟩ := mem_sdiff.mp mt
  have mle (x : ℕ) (hx : x ∈ T) : m ≤ x := Finset.min'_le _ _ hx
  have ml : m < 139 := (mle u uT).trans_lt ul
  obtain ⟨mp,m2,mf⟩ := pr m mR
  have md : m ∣ n := Nat.dvd_of_mem_primeFactors (sub mR)
  have m3 : m≠3 := fun e => mf (mem_insert.mpr (Or.inl e))
  have mx : m ∉ initial := by
    have initSub : initial.toFinset ⊆ ({3,5,7,13,17,19,103,617,398581}:Finset ℕ) ∪ A := by decide +kernel
    intro h
    exact (mem_union.mp (initSub (List.mem_toFinset.mpr h))).elim mf ma
  have m43 : m ≠ 43 := fun e => excludes43 hn one he h23 h31 (e ▸ md)
  obtain ⟨closed,_,_,_,_,_,_,_⟩ := facts (fun p hp => ⟨(pr p hp).1,(pr p hp).2.1⟩)
      (prime_dvd_prime_pow (e:=9) Nat.prime_three) E
  refine ⟨m,odd_table ⟨m,ml⟩ mp m2 m3 mx m43 ?_,md⟩
  intro q qp q2 q3 qd
  have qR := closed q.val qp q2 (fun h => q3 (mem_singleton.mp h)) m mR qd
  by_contra qA
  have less := OMA.JointGraham.two_mul_le qp q2 mp m2 qd
  have h := mle q.val (mem_sdiff.mpr ⟨qR,qA⟩)
  have pos := qp.two_le
  omega
end OMA.JointPresence
#print axioms OMA.JointPresence.joint_odd_factor_cover
