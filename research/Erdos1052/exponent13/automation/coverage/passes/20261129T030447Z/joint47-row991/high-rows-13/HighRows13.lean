import HighOddRows
import TripleOddTrimmed

/-! Connect the established Final2591 original-number exclusion to both high search contexts.
The invariant construction follows Mason Hargrave's HighOddRows with the certified reduced least-prime theorem. -/
namespace OMA.Erdos1052.JointOddWindow
set_option maxHeartbeats 0
set_option maxRecDepth 20000
def remainingHighRows : List ℕ := [991,1103,1151,1187,1471,1487,1583,2111,2161,2207,2851,3167,3967]
private theorem row_floor {p q : ℕ} (hp : p∈remainingHighRows) (low : p<q)
    (m : 268435456*(p+q+1) < 289253*p*q) : rowFloor p≤q := by
  simp only [remainingHighRows,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num [rowFloor] at * <;> omega

private theorem within_row {n p : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ x : ℕ, x.Prime ∧ x≠2 ∧ x^2∣n ↔ x=3) (he : n.factorization 3=13)
    (c23 : 23∣n) (c31 : 31∣n) (c47 : 47∣n)
    (rows : p∈remainingHighRows) (pr : p.Prime) (pd : p∣n) (px : p∉core)
    (least : ∀ q, q.Prime → q≠2 → q≠3 → q∣n → q∉core → p≤q)
    (q : ℕ) (qp : q.Prime) (q2 : q≠2) (q3 : q≠3) (qd : q∣n) (small : q<rowFloor p) : q∈p::core := by
  by_contra missing
  have qx : q∉core := fun hmem => missing (List.mem_cons_of_mem _ hmem)
  have ne : q≠p := fun eq => missing (eq ▸ List.mem_cons_self)
  have rows_large : remainingHighRows.all (fun x => decide (3<x)) = true := by decide
  have pl : 3<p := of_decide_eq_true (List.all_eq_true.mp rows_large p rows)
  have out (x : ℕ) (x3 : x≠3) (notcore : x∉core) : x∉OMA.JointPresence.excluded := by
    have sub : OMA.JointPresence.excluded ⊆ insert 3 core.toFinset := by decide +kernel
    intro bad
    exact (Finset.mem_insert.mp (sub bad)).elim x3 (fun z => notcore (List.mem_toFinset.mp z))
  have z47 (x : ℕ) (notcore : x∉core) : x≠47 := fun eq => notcore (eq ▸ List.mem_cons_self)
  have pb := OMA.JointPresence.pair_bound h hS he c23 c31 c47 pr pd (out p (by omega) px)
    (by omega) (z47 p px) qp qd (out q q3 qx) q2 (z47 q qx) ne.symm
  have first := least q qp q2 q3 qd qx
  exact (not_lt_of_ge (row_floor rows (by omega) pb)) small

/-- Every large odd solution supplies a genuine initial invariant to one of these thirteen remaining finite searches. -/
theorem high_case_1_has_remaining_row {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ x : ℕ, x.Prime ∧ x≠2 ∧ x^2∣n ↔ x=3) (he : n.factorization 3=13)
    (c23 : 23∣n) (c31 : 31∣n) (c47 : 47∣n) (high : 401≤padicValNat 2 n)
    (odd : padicValNat 2 n %2=1)  :
    ∃ p ∈ remainingHighRows, ∃ P : Finset ℕ, OMA.Erdos1052.JointHighOdd1.Ctx P (padicValNat 2 n) ∧
      let X := p::core
      let N := rowFloor p
      OMA.Erdos1052.JointHighOdd1.Inv P X N (2^Nat.log2 N) 2 (OMA.Erdos1052.JointHighOdd1.keepGe N X) (OMA.Erdos1052.JointHighOdd1.mkOQ X)
        (OMA.Erdos1052.JointHighOdd1.succProd X) X.prod := by
  have lo : 64≤padicValNat 2 n := by omega
  obtain ⟨p,rows,pr,pd,px,least⟩ := least_prime_after_rows h hS he c23 c31 c47 lo odd
  change p∈remainingHighRows at rows
  obtain ⟨P,C,full,init⟩ := joint_realization h hS he c23 c31 lo odd
  have D := high_context_one C high
  refine ⟨p,rows,P,D,?_⟩
  have lits : remainingHighRows.all (fun x => decide (3<x ∧ 1≤rowFloor x ∧ 2*rowFloor x≤256^2))=true := by decide +kernel
  have ⟨pl,valid,size⟩ := of_decide_eq_true (List.all_eq_true.mp lits p rows)
  apply OMA.Erdos1052.JointHighOdd1.inv_root D (fun q hq => ?_) (List.nodup_cons.mpr ⟨px,by decide +kernel⟩) (fun q hq l => ?_) valid size
  · rcases List.mem_cons.mp hq with eq|hx
    · exact eq ▸ (full p).mpr ⟨pr,by omega,by omega,pd⟩
    rcases List.mem_cons.mp hx with eq|hc
    · exact eq ▸ (full 47).mpr ⟨by norm_num,by decide,by decide,c47⟩
    exact init q hc
  · obtain ⟨qp,q2,q3,qd⟩ := (full q).mp hq
    exact within_row h hS he c23 c31 c47 rows pr pd px least q qp q2 q3 qd l

/-- Every large odd solution supplies a genuine initial invariant to one of these thirteen remaining finite searches. -/
theorem high_case_2_has_remaining_row {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ x : ℕ, x.Prime ∧ x≠2 ∧ x^2∣n ↔ x=3) (he : n.factorization 3=13)
    (c23 : 23∣n) (c31 : 31∣n) (c47 : 47∣n) (high : 401≤padicValNat 2 n)
    (odd : padicValNat 2 n %2=1) (three : 3∣padicValNat 2 n) :
    ∃ p ∈ remainingHighRows, ∃ P : Finset ℕ, OMA.Erdos1052.JointHighOdd2.Ctx P (padicValNat 2 n) ∧
      let X := p::core
      let N := rowFloor p
      OMA.Erdos1052.JointHighOdd2.Inv P X N (2^Nat.log2 N) 2 (OMA.Erdos1052.JointHighOdd2.keepGe N X) (OMA.Erdos1052.JointHighOdd2.mkOQ X)
        (OMA.Erdos1052.JointHighOdd2.succProd X) X.prod := by
  have lo : 64≤padicValNat 2 n := by omega
  obtain ⟨p,rows,pr,pd,px,least⟩ := least_prime_after_rows h hS he c23 c31 c47 lo odd
  change p∈remainingHighRows at rows
  obtain ⟨P,C,full,init⟩ := joint_realization h hS he c23 c31 lo odd
  have D := high_context_two C high (Nat.odd_iff.mpr odd) three
  refine ⟨p,rows,P,D,?_⟩
  have lits : remainingHighRows.all (fun x => decide (3<x ∧ 1≤rowFloor x ∧ 2*rowFloor x≤256^2))=true := by decide +kernel
  have ⟨pl,valid,size⟩ := of_decide_eq_true (List.all_eq_true.mp lits p rows)
  apply OMA.Erdos1052.JointHighOdd2.inv_root D (fun q hq => ?_) (List.nodup_cons.mpr ⟨px,by decide +kernel⟩) (fun q hq l => ?_) valid size
  · rcases List.mem_cons.mp hq with eq|hx
    · exact eq ▸ (full p).mpr ⟨pr,by omega,by omega,pd⟩
    rcases List.mem_cons.mp hx with eq|hc
    · exact eq ▸ (full 47).mpr ⟨by norm_num,by decide,by decide,c47⟩
    exact init q hc
  · obtain ⟨qp,q2,q3,qd⟩ := (full q).mp hq
    exact within_row h hS he c23 c31 c47 rows pr pd px least q qp q2 q3 qd l


/-- Refuting these thirteen row roots suffices to bound every high-odd joint-47 solution. -/
theorem odd_joint47_bounded_of_remaining {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ x : ℕ, x.Prime ∧ x≠2 ∧ x^2∣n ↔ x=3) (he : n.factorization 3=13)
    (c23 : 23∣n) (c31 : 31∣n) (c47 : 47∣n) (odd : padicValNat 2 n%2=1)
    (rows : ∀ q∈remainingHighRows, ∀ {P : Finset ℕ} {m : ℕ}, OMA.Erdos1052.JointHighOdd1.Ctx P m →
        let X := q::core
        let N := rowFloor q
        ¬OMA.Erdos1052.JointHighOdd1.Inv P X N (2^Nat.log2 N) 2
          (OMA.Erdos1052.JointHighOdd1.keepGe N X) (OMA.Erdos1052.JointHighOdd1.mkOQ X)
          (OMA.Erdos1052.JointHighOdd1.succProd X) X.prod) :
    padicValNat 2 n ≤ 400 := by
  by_contra! high
  obtain ⟨q,mq,P,C,inv⟩ := high_case_1_has_remaining_row h hS he c23 c31 c47 (by omega) odd
  exact rows q mq C inv
end OMA.Erdos1052.JointOddWindow
#print axioms OMA.Erdos1052.JointOddWindow.high_case_1_has_remaining_row
#print axioms OMA.Erdos1052.JointOddWindow.high_case_2_has_remaining_row
#print axioms OMA.Erdos1052.JointOddWindow.odd_joint47_bounded_of_remaining
