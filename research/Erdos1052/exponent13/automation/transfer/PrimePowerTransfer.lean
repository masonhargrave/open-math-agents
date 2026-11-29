import UnitaryBalance
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Nat.ModEq

open Finset
namespace OMA.PrimePowerTransfer

def component (n p : ℕ) := 1 + p ^ n.factorization p

def cost (n r p : ℕ) := (component n p).factorization r

/-- Maciejewski's incoming valuation equality, from Subbarao–Warren's product formula. -/
theorem incoming_eq {n r : ℕ} (hn : Erdos1052.IsUnitaryPerfect n) (hr : r.Prime) (h2 : r ≠ 2) :
    (∑ p ∈ n.primeFactors, cost n r p) = n.factorization r := by
  have hprod : (∏ p ∈ n.primeFactors, component n p) = 2 * n :=
    OMA.R_Erdos1052_erdos_1052_R1.prod_eq_two_mul hn
  have hz : ∀ p ∈ n.primeFactors, component n p ≠ 0 := fun p _ => by simp [component]
  have hr2 : ¬ r ∣ 2 := fun d => h2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp d)
  calc
    _ = (∏ p ∈ n.primeFactors, component n p).factorization r :=
      (Nat.factorization_prod_apply hz).symm
    _ = n.factorization r := by
      rw [hprod, Nat.factorization_mul (by decide : (2:ℕ) ≠ 0) hn.2.ne', Finsupp.add_apply,
        Nat.factorization_eq_zero_of_not_dvd hr2, zero_add]

/-- A saturated set of prime-power sources forbids every other incoming source. -/
theorem outside_not_dvd_of_saturated {n r : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hr : r.Prime) (h2 : r ≠ 2) {S : Finset ℕ} (hS : S ⊆ n.primeFactors)
    (sat : n.factorization r ≤ ∑ p ∈ S, cost n r p)
    {x : ℕ} (hx : x ∈ n.primeFactors) (fresh : x ∉ S) : ¬ r ∣ component n x := by
  intro d
  have hxpos := hr.factorization_pos_of_dvd (by simp [component]) d
  have hbound : (∑ p ∈ insert x S, cost n r p) ≤ ∑ p ∈ n.primeFactors, cost n r p :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.insert_subset hx hS) (by simp)
  rw [Finset.sum_insert fresh, incoming_eq hn hr h2] at hbound
  change 0 < cost n r x at hxpos
  omega

private theorem component_dvd {n p : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hp : p ∈ n.primeFactors) : component n p ∣ 2*n := by
  rw [← OMA.R_Erdos1052_erdos_1052_R1.prod_eq_two_mul hn]
  exact Finset.dvd_prod_of_mem (component n) hp

/-- A forced odd prime r either repeats or transmits the square s² dividing r+1.
This form imposes no global restriction on the number of repeated odd primes. -/
theorem successor_square {n p r s : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (hp : p ∈ n.primeFactors) (hr : r.Prime) (hr2 : r ≠ 2) (edge : r ∣ component n p)
    (hs : s.Prime) (hs2 : s ≠ 2) (square : s^2 ∣ r+1) : r^2 ∣ n ∨ s^2 ∣ n := by
  by_cases repeated : r^2 ∣ n
  · exact Or.inl repeated
  right
  have rd2 := edge.trans (component_dvd hn hp)
  have r2 : ¬ r ∣ 2 := fun h => hr2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h)
  have rd := (hr.dvd_mul.mp rd2).resolve_left r2
  have pos := hr.factorization_pos_of_dvd hn.2.ne' rd
  have small : ¬ 2 ≤ n.factorization r := fun h => repeated ((hr.pow_dvd_iff_le_factorization hn.2.ne').mpr h)
  have rr : n.factorization r=1 := by omega
  have rc := component_dvd hn (Nat.mem_primeFactors.mpr ⟨hr,rd,hn.2.ne'⟩)
  simp only [component,rr,pow_one,add_comm 1] at rc
  have s2 : ¬ s ∣ 2 := fun h => hs2 ((Nat.prime_dvd_prime_iff_eq hs Nat.prime_two).mp h)
  exact ((hs.coprime_iff_not_dvd.mpr s2).pow_left 2).dvd_of_dvd_mul_left (square.trans rc)

private theorem base_plus_one_dvd {b e d : ℕ} (he : e % (2*d)=d) :
    b^d+1 ∣ 1+b^e := by
  have eq : e = d * (2 * (e / (2*d)) + 1) := by
    have h := Nat.mod_add_div e (2*d)
    rw [he] at h
    exact h.symm.trans (by ring)
  have odd : Odd (2*(e/(2*d))+1) := ⟨e/(2*d), by omega⟩
  have dvd := odd.nat_add_dvd_pow_add_pow (b^d) 1
  rw [eq, pow_mul, add_comm 1]
  simpa using dvd

/-- A row (d,r,s) excludes every exponent congruent to d modulo 2d.
The dyadic exponent of n is unrestricted. -/
theorem repeated_exponent_sieve {n q d r s : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (only : ∀ t : ℕ, t.Prime → t ≠ 2 → t^2 ∣ n → t=q)
    (hq : q ∈ n.primeFactors)
    (hr : r.Prime) (hr2 : r ≠ 2) (hrq : r ≠ q) (edge : r ∣ q^d+1)
    (hs : s.Prime) (hs2 : s ≠ 2) (hsq : s ≠ q) (square : s^2 ∣ r+1) :
    n.factorization q % (2*d) ≠ d := by
  intro he
  rcases successor_square hn hq hr hr2 (edge.trans (base_plus_one_dvd he)) hs hs2 square with h|h
  · exact hrq (only r hr hr2 h)
  · exact hsq (only s hs hs2 h)

theorem five_two_residues {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (only : ∀ t : ℕ, t.Prime → t ≠ 2 → t^2 ∣ n → t=5) (hq : 5 ∈ n.primeFactors) :
    n.factorization 5 % 10 ≠ 5 ∧ n.factorization 5 % 16 ≠ 8 := by
  constructor
  · exact repeated_exponent_sieve (d:=5) (r:=521) (s:=3) hn only hq
      (by decide +kernel) (by decide) (by decide) (by decide +kernel) (by decide) (by decide) (by decide) (by decide)
  · exact repeated_exponent_sieve (d:=8) (r:=17) (s:=3) hn only hq
      (by decide) (by decide) (by decide) (by decide +kernel) (by decide) (by decide) (by decide) (by decide)

/-- For each nontrivial residue u modulo 17, d is the exponent with
u^d=-1 in its cyclic subgroup of units. Return 0 for residues 0 and 1. -/
def halfOrder17 (u : ℕ) : ℕ :=
  if u = 16 then 1 else if u ∈ ([4,13] : List ℕ) then 2
  else if u ∈ ([2,8,9,15] : List ℕ) then 4
  else if u ∈ ([3,5,6,7,10,11,12,14] : List ℕ) then 8 else 0

/-- A single forced-prime witness excludes a residue in the exponent for
each of the fifteen possible nonidentity residue classes modulo 17.
No upper bound on the repeated prime or exponent enters. -/
theorem mod17_sieve {n q : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (h9 : ¬ 3^2 ∣ n) (h289 : ¬ 17^2 ∣ n) (hq : q ∈ n.primeFactors)
    (hnonzero : halfOrder17 (q%17) ≠ 0) :
    n.factorization q % (2 * halfOrder17 (q%17)) ≠ halfOrder17 (q%17) := by
  have table : ∀ u : Fin 17, halfOrder17 u.val ≠ 0 →
      17 ∣ u.val ^ halfOrder17 u.val + 1 := by decide +kernel
  let u : Fin 17 := ⟨q%17, Nat.mod_lt _ (by decide)⟩
  have hd : 17 ∣ u.val ^ halfOrder17 u.val + 1 := table u hnonzero
  have modq : Nat.ModEq 17 (q ^ halfOrder17 u.val + 1) (u.val ^ halfOrder17 u.val + 1) :=
    (((Nat.mod_modEq q 17).symm).pow _).add_right 1
  have edge := Nat.modEq_zero_iff_dvd.mp (modq.trans hd.modEq_zero_nat)
  intro he
  rcases successor_square (r:=17) (s:=3) hn hq (by decide) (by decide)
    (edge.trans (base_plus_one_dvd he)) (by decide) (by decide) (by decide) with h|h
  · exact h289 h
  · exact h9 h

end OMA.PrimePowerTransfer
