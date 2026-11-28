import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Logic.Relation
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace OMA.Exponent13Sieve

open Finset

/-- The distinct odd factors of the successor. On uncharged vertices
the successor has no factor 3. -/
def oddChildren (p : ℕ) : Finset ℕ := (p+1).primeFactors.erase 2

theorem child_facts {p q : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hres : p % 3 = 1)
    (hq : q ∈ oddChildren p) : q.Prime ∧ 3 < q ∧ q ∣ p+1 ∧ q < p := by
  obtain ⟨neq,mem⟩ := mem_erase.mp hq
  have qp := Nat.prime_of_mem_primeFactors mem
  have dv := Nat.dvd_of_mem_primeFactors mem
  have three : q ≠ 3 := by
    rintro rfl
    omega
  have even : 2 ∣ p+1 := by
    have := hp.eq_two_or_odd.resolve_left hp2
    omega
  have jointly : 2*q ∣ p+1 := Nat.Coprime.mul_dvd_of_dvd_of_dvd
    ((Nat.coprime_primes Nat.prime_two qp).mpr neq.symm) even dv
  have := Nat.le_of_dvd (by omega : 0 < p+1) jointly
  have := qp.two_le
  exact ⟨qp,by omega,dv,by omega⟩

theorem uncharged_successor_product {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hres : p%3=1) (sq : ∀ q, q.Prime → 3 < q → ¬q*q ∣ p+1) :
    0 < (p+1).factorization 2 ∧
    p+1 = 2^((p+1).factorization 2) * ∏ q ∈ oddChildren p, q := by
  have nz : p+1 ≠ 0 := by omega
  have even : 2 ∣ p+1 := by
    have := hp.eq_two_or_odd.resolve_left hp2
    omega
  have mem : 2 ∈ (p+1).primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_two,even,nz⟩
  refine ⟨Nat.prime_two.factorization_pos_of_dvd nz even, ?_⟩
  have factorization := Nat.prod_primeFactors_pow_factorization nz
  rw [← mul_prod_erase _ (fun q => q^((p+1).factorization q)) mem] at factorization
  refine factorization.trans (congrArg _ (prod_congr rfl ?_))
  intro q hq
  have info := child_facts hp hp2 hres hq
  have pos := info.1.factorization_pos_of_dvd nz info.2.2.1
  have upper : ¬2 ≤ (p+1).factorization q := fun h =>
    sq q info.1 info.2.1 (by simpa [pow_two] using (info.1.pow_dvd_iff_le_factorization nz).mpr h)
  rw [show (p+1).factorization q = 1 by omega, pow_one]

/-- A fixed-point table which inserts every admissible positive two-power times a
squarefree product of available children covers every true residual prime below T.
The predicate ok separates any further compatibility checks from the arithmetic
of generating the squarefree products. -/
theorem support_enumeration_complete
    {P F U C : Finset ℕ} {T : ℕ} {ok : ℕ → Finset ℕ → Prop}
    (fixed : F ⊆ C)
    (prime : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (res : ∀ p ∈ P, p ∉ F → p%3=1)
    (successor : ∀ p ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q∈P)
    (squarefree : ∀ p ∈ P, ∀ q, q.Prime → 3<q → ¬q*q ∣ p+1)
    (available : ∀ p ∈ P, p ∉ F → ∀ q ∈ oddChildren p, q ∉ U)
    (compatible : ∀ p ∈ P, p ∉ F → ok p (oddChildren p))
    (insertRule : ∀ p i K, p ≤ T → p.Prime → p%3=1 → 0<i → K ⊆ C \ U →
      p+1 = 2^i * ∏ q ∈ K,q → ok p K → p ∈ C) :
    ∀ p ∈ P, p ≤ T → p ∈ C := by
  intro p
  induction p using Nat.strong_induction_on with
  | h p ih =>
    intro hp small
    by_cases f : p∈F
    · exact fixed f
    have pr := prime p hp
    have res' := res p hp f
    have shape := uncharged_successor_product pr.1 pr.2 res' (squarefree p hp)
    refine insertRule _ _ _ small pr.1 res' shape.1 ?_ shape.2 (compatible p hp f)
    intro q hq
    have d := child_facts pr.1 pr.2 res' hq
    exact mem_sdiff.mpr ⟨ih q d.2.2.2 (successor p hp q d.1 d.2.1 d.2.2.1)
      ((Nat.le_of_lt d.2.2.2).trans small),available p hp f q hq⟩

/-- A child already supplied by a fixed vertex cannot be generated a second time
by a nonfixed vertex in any actual support. -/
theorem child_available_of_fixed_supplier {P F U : Finset ℕ}
    (fixed : F ⊆ P)
    (used : ∀ q ∈ U, ∃ s ∈ F, q ∣ s+1)
    (unique : ∀ p ∈ P, ∀ s ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q ∣ s+1 → p=s)
    {p q : ℕ} (hp : p∈P) (nonfixed : p∉F)
    (prime : p.Prime) (odd : p≠2) (res : p%3=1) (child : q∈oddChildren p) : q∉U := by
  intro reserve
  obtain ⟨s,fs,divs⟩ := used q reserve
  have h := child_facts prime odd res child
  exact nonfixed ((unique p hp s (fixed fs) q h.1 h.2.1 h.2.2.1 divs) ▸ fs)

/-- Child edges carry an actual odd prime factor greater than three. -/
def childEdge (p q : ℕ) : Prop := q.Prime ∧ 3<q ∧ q ∣ p+1

/-- The full descendant data attached to a genuine candidate stays in its actual
support. This also covers charged vertices in the fixed selected. -/
theorem descendant_mem {P : Finset ℕ}
    (closure : ∀ p ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q∈P)
    {p s : ℕ} (hp : p∈P) (h : Relation.ReflTransGen childEdge p s) : s∈P := by
  induction h with
  | refl => exact hp
  | tail _ e ih => exact closure _ ih _ e.1 e.2.1 e.2.2

/-- Merging the successor dictionaries of two descendant branches cannot reject
a genuine candidate. Any two recorded parents of a child must actually agree. -/
theorem descendant_sources_agree {P : Finset ℕ}
    (closure : ∀ p ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q∈P)
    (unique : ∀ p ∈ P, ∀ s ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q ∣ s+1 → p=s)
    {p x y q : ℕ} (hp : p∈P)
    (hx : Relation.ReflTransGen childEdge p x) (hy : Relation.ReflTransGen childEdge p y)
    (ex : childEdge x q) (ey : childEdge y q) : x=y :=
  unique x (descendant_mem closure hp hx) y (descendant_mem closure hp hy) q
    ex.1 ex.2.1 ex.2.2 ey.2.2

/-- Enumerate the subsets with bounded product. The inclusion branch divides
the current bound by its chosen factor before processing the remaining list. -/
def boundedSets : List ℕ → ℕ → Finset (Finset ℕ)
  | [], b => if 1≤b then {∅} else ∅
  | q::xs, b =>
    let skipped := boundedSets xs b
    if 0<q ∧ q≤b then skipped ∪ (boundedSets xs (b/q)).image (insert q)
    else skipped

theorem boundedSets_complete (xs : List ℕ) (b : ℕ) (K : Finset ℕ)
    (sub : K ⊆ xs.toFinset) (pos : ∀ q∈K, 0<q)
    (bound : (∏ q ∈ K,q) ≤ b) : K ∈ boundedSets xs b := by
  induction xs generalizing b K with
  | nil =>
    have e : K=∅ := by simpa using sub
    subst K
    simp [boundedSets,show 1≤b by simpa using bound]
  | cons q xs ih =>
    simp only [List.toFinset_cons] at sub
    by_cases inK : q∈K
    · let L := K.erase q
      have sL : L⊆xs.toFinset := by
        intro z hz
        exact (mem_insert.mp (sub (mem_of_mem_erase hz))).resolve_left (ne_of_mem_erase hz)
      have pL (z : ℕ) (h : z∈L) : 0<z := pos _ (mem_of_mem_erase h)
      have prodL : 0 < ∏ z ∈ L,z := prod_pos pL
      have split : q * (∏ z ∈ L,z) = ∏ z ∈ K,z := mul_prod_erase _ (fun z : ℕ => z) inK
      have qb : q ≤ b := by
        have step := Nat.le_mul_of_pos_right q prodL
        omega
      have small : (∏ z ∈ L,z) ≤ b/q := by
        apply (Nat.le_div_iff_mul_le (pos q inK)).mpr
        rw [Nat.mul_comm,split]
        exact bound
      have hit := ih (b/q) L sL pL small
      simp only [boundedSets, if_pos (And.intro (pos q inK) qb), mem_union, mem_image]
      exact Or.inr ⟨L,hit,insert_erase inK⟩
    · have s : K ⊆ xs.toFinset := by
        intro z hz
        exact (mem_insert.mp (sub hz)).resolve_left (fun eq => inK (eq ▸ hz))
      have hit := ih b K s pos bound
      simp only [boundedSets]
      split
      · exact mem_union_left _ hit
      · exact hit

/-- A coverage certificate may check finitely many child subsets and positive
dyadic exponents instead of scanning all naturals up to a cutoff. -/
theorem support_enumeration_finite
    {P F U C : Finset ℕ} {T : ℕ} {xs : List ℕ} {ok : ℕ → Finset ℕ → Prop}
    (listC : C \ U ⊆ xs.toFinset)
    (fixed : F⊆C)
    (prime : ∀ p ∈ P, p.Prime ∧ p ≠ 2)
    (res : ∀ p ∈ P, p ∉ F → p%3=1)
    (closure : ∀ p ∈ P, ∀ q, q.Prime → 3<q → q ∣ p+1 → q∈P)
    (squarefree : ∀ p ∈ P, ∀ q, q.Prime → 3<q → ¬q*q ∣ p+1)
    (available : ∀ p ∈ P, p ∉ F → ∀ q ∈ oddChildren p, q ∉ U)
    (compatible : ∀ p ∈ P, p ∉ F → ok p (oddChildren p))
    (tests : ∀ K ∈ boundedSets xs ((T+1)/2), ∀ i ∈ range ((T+1).log2+1),
      ∀ p, p+1=2^i * ∏ q ∈ K,q → p≤T → p.Prime → p%3=1 → 0<i → ok p K → p∈C) :
    ∀ p∈P, p≤T → p∈C := by
  apply support_enumeration_complete fixed prime res closure squarefree available compatible
  intro p i K hT hp h3 hi hK shape good
  have productpos : 0 < ∏ q ∈ K,q := by
    by_contra! h
    have hz : (∏ q ∈ K,q)=0 := Nat.eq_zero_of_le_zero h
    rw [hz,mul_zero] at shape
    omega
  have entries (q : ℕ) (hq : q∈K) : 0<q := by
    by_contra! h
    have hz : q=0 := Nat.eq_zero_of_le_zero h
    have e : (∏ q ∈ K,q) = 0 := prod_eq_zero hq hz
    omega
  have dpow : 2 ≤ 2^i := by
    simpa using Nat.pow_le_pow_right (by decide : 0<2) (show 1≤i by omega)
  have dprod := Nat.mul_le_mul_right (∏ q ∈ K,q) dpow
  have dsmall : (∏ q ∈ K,q) ≤ (T+1)/2 := by omega
  have kbound : 2^i ≤ T+1 := by
    have z := Nat.le_mul_of_pos_right (2^i) productpos
    omega
  have ibound := (Nat.le_log2 (show T+1≠0 by omega)).mpr kbound
  exact tests K (boundedSets_complete xs _ K (Subset.trans hK listC) entries dsmall)
    i (mem_range.mpr (by omega)) p shape hT hp h3 hi good

/-- A streaming, sorted implementation of bounded-subset checking. No powerset
is allocated. Once the least remaining factor exceeds the budget, the only
possible extension by positive factors is empty. -/
def checkSortedSubsets (test : Finset ℕ → Bool) : List ℕ → ℕ → Finset ℕ → Bool
  | [], _, selected => test selected
  | q::xs,b,selected =>
    if q > b then test selected
    else checkSortedSubsets test xs b selected &&
      checkSortedSubsets test xs (b/q) (insert q selected)

theorem checkSortedSubsets_complete (test : Finset ℕ → Bool) (xs : List ℕ)
    (sorted : xs.Pairwise (·≤·)) (b : ℕ) (A K : Finset ℕ) (sub : K⊆xs.toFinset)
    (pos : ∀ q∈K,0<q) (bound : (∏ q ∈ K,q) ≤ b)
    (passed : checkSortedSubsets test xs b A = true) : test (A∪K) = true := by
  induction xs generalizing b A K with
  | nil =>
    have z : K=∅ := by simpa using sub
    simpa [checkSortedSubsets,z] using passed
  | cons q xs ih =>
    have sort := List.pairwise_cons.mp sorted
    simp only [List.toFinset_cons] at sub
    simp only [checkSortedSubsets] at passed
    split at passed
    · rename_i high
      have z : K=∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro v hv
        have vq : q≤v := by
          rcases mem_insert.mp (sub hv) with e|rest
          · exact le_of_eq e.symm
          · exact sort.1 v (List.mem_toFinset.mp rest)
        have positive : 0 < ∏ z ∈ K.erase v,z :=
          prod_pos (fun z hz => pos z (mem_of_mem_erase hz))
        have splitv := mul_prod_erase K (fun z : ℕ => z) hv
        have lower := Nat.le_mul_of_pos_right v positive
        change v * (∏ z ∈ K.erase v,z) = ∏ z ∈ K,z at splitv
        omega
      simpa [checkSortedSubsets,z] using passed
    · obtain ⟨skipped,taken⟩ := Bool.and_eq_true_iff.mp passed
      by_cases qK : q∈K
      · let L := K.erase q
        have subL : L⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub (mem_of_mem_erase hz))).resolve_left (ne_of_mem_erase hz)
        have posL (z : ℕ) (hz : z∈L) := pos z (mem_of_mem_erase hz)
        have splitq : q*(∏ z ∈ L,z) = ∏ z ∈ K,z := mul_prod_erase _ (fun z : ℕ => z) qK
        have small : (∏ z ∈ L,z) ≤ b/q := by
          apply (Nat.le_div_iff_mul_le (pos q qK)).mpr
          rw [Nat.mul_comm,splitq]
          exact bound
        have hit := ih sort.2 (b/q) (insert q A) L subL posL small taken
        have sets : insert q A ∪ L = A∪K := by
          ext z
          by_cases eq : z=q
          · simp [eq,qK]
          · simp [L,eq]
        rwa [sets] at hit
      · have small : K⊆xs.toFinset := by
          intro z hz
          exact (mem_insert.mp (sub hz)).resolve_left (fun eq => qK (eq ▸ hz))
        exact ih sort.2 b A K small pos bound skipped

#print axioms checkSortedSubsets_complete
#print axioms support_enumeration_finite

#print axioms descendant_sources_agree
#print axioms support_enumeration_complete
#print axioms child_available_of_fixed_supplier
end OMA.Exponent13Sieve
