import JointPresence
import Mathlib.Data.Nat.Factorization.Basic

namespace OMA.Normalized31Orientation
open Finset OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

def coefficient : Finset ℕ := {3,11,31}
def Equation (a : ℕ) (U : Finset ℕ) : Prop :=
  (2^a+1)*2^22*(∏ q∈U,(q+1)) = 2^(a+1)*(3^8*11*31)*(∏ q∈U,q)
def Ordinary (U : Finset ℕ) : Prop := ∀ p∈U,p.Prime ∧ p≠2 ∧ p∉coefficient

private theorem kpr (p : ℕ) (hp : Nat.Prime p) (h : p∣3^8*11*31) : p∈coefficient := by
  rcases hp.dvd_mul.mp h with left|right
  · rcases hp.dvd_mul.mp left with a|b
    · have e := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp (hp.dvd_of_dvd_pow a)
      rw [e]; decide
    · have e := (Nat.prime_dvd_prime_iff_eq hp (by decide : Nat.Prime 11)).mp b
      rw [e]; decide
  · have e := (Nat.prime_dvd_prime_iff_eq hp (by decide : Nat.Prime 31)).mp right
    rw [e]; decide

theorem unique_successor_or_seed {a p : ℕ} {U : Finset ℕ}
    (E : Equation a U) (pr : Ordinary U) (hp : p∈U) :
    (p∣2^a+1 ∧ ∀q∈U,¬p∣q+1) ∨
    (¬p∣2^a+1 ∧ ∃!q, q∈U ∧ p∣q+1) := by
  obtain ⟨pp,p2,pc⟩ := pr p hp
  obtain ⟨_,_,unique,avoid,_,_,_,_⟩ := facts (fun q h => ⟨(pr q h).1,(pr q h).2.1⟩) kpr E
  by_cases seed : p∣2^a+1
  · exact Or.inl ⟨seed,avoid p pp p2 pc seed⟩
  have pd : p∣∏ q∈U,q := Finset.dvd_prod_of_mem id hp
  have rhs : p∣(2^a+1)*2^22*(∏ q∈U,(q+1)) := by
    rw [show (2^a+1)*2^22*(∏ q∈U,(q+1)) = _ from E]
    exact pd.mul_left _
  have no2 : ¬p∣2^22 := fun d => p2 ((Nat.prime_dvd_prime_iff_eq pp Nat.prime_two).mp (pp.dvd_of_dvd_pow d))
  have hit := (pp.dvd_mul.mp rhs).resolve_left (fun d => (pp.dvd_mul.mp d).elim seed no2)
  obtain ⟨q,qm,qd⟩ := pp.prime.exists_mem_finset_dvd hit
  exact Or.inr ⟨seed,q,⟨qm,qd⟩,fun r hr => unique p pp p2 pc r hr.1 q qm hr.2 qd⟩

/-- For an induced subgraph the missing third root type is a predecessor outside that subset.
For the full graph the last alternative is empty. -/
theorem induced_roots {a q : ℕ} {U S : Finset ℕ}
    (E : Equation a U) (pr : Ordinary U) (qU : q∈U)
    (root : ∀ p∈S, ¬p∣q+1) :
    (∃ e, q+1=2^e) ∨ (∃ p∈coefficient, p∣q+1) ∨ (∃ p∈U, p∉S ∧ p∣q+1) := by
  obtain ⟨e,u,no2,shape⟩ := Nat.exists_eq_pow_mul_and_not_dvd (n:=q+1) (by omega) 2 (by decide)
  by_cases unit : u=1
  · exact Or.inl ⟨e,by simpa [unit] using shape⟩
  obtain ⟨p,pp,pu⟩ := Nat.exists_prime_and_dvd unit
  have p2 : p≠2 := fun eq => no2 (eq ▸ pu)
  have pq : p∣q+1 := by rw [shape]; exact pu.mul_left _
  by_cases fixed : p∈coefficient
  · exact Or.inr (Or.inl ⟨p,fixed,pq⟩)
  obtain ⟨closed,_,_,_,_,_,_,_⟩ := facts (fun r h => ⟨(pr r h).1,(pr r h).2.1⟩) kpr E
  exact Or.inr (Or.inr ⟨p,closed p pp p2 fixed q qU pq,fun h => root p h pq,pq⟩)

end OMA.Normalized31Orientation
#print axioms OMA.Normalized31Orientation.unique_successor_or_seed
#print axioms OMA.Normalized31Orientation.induced_roots
