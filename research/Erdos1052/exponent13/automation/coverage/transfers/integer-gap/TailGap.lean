import FiniteComplement
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
namespace OMA.TailGap
open OMA.MassForest
open Finset
/-- Transfer a dyadic integer balance to the abundance-gap theorem on the actual finite set. -/
theorem balance_to_small {t A B d : ℕ} {Q : Finset ℕ} (hd : 0<d) (hA : 0<A)
    (pos : ∀ p∈Q,2≤p)
    (eqn : A*(t+1)*(∏ p ∈ Q, (p+1)) = B*t*(∏ p ∈ Q, p))
    (gap : A*(d+1)*(t+1)<d*t*B) : ∃p∈Q, p≤(d+1)*Q.card-2 := by
  let N : ℚ := ∏ p ∈ Q, ((p:ℚ)+1)
  let D : ℚ := ∏ p ∈ Q, (p:ℚ)
  have dpos : (0:ℚ) < d := by exact_mod_cast hd
  have apos : (0:ℚ) < A := by exact_mod_cast hA
  have dp : 0 < D := Finset.prod_pos fun p hp => by exact_mod_cast (show 0<p by have := pos p hp; omega)
  have e : (A:ℚ)*(t+1)*N = B*t*D := by
    have e := congrArg (fun x : ℕ => (x:ℚ)) eqn
    simpa [N,D,Nat.cast_prod] using e
  have g : (A:ℚ)*(d+1)*(t+1) < d*t*B := by exact_mod_cast gap
  have ag : (A:ℚ)*(t+1) > 0 := by positivity
  have h : ((d:ℚ)+1)/d < abundance Q.toList := by
    rw [abundance,Finset.prod_map_toList]
    unfold atom
    rw [Finset.prod_div_distrib]
    change ((d:ℚ)+1)/d < N/D
    apply (div_lt_div_iff₀ dpos dp).mpr
    apply (mul_lt_mul_iff_right₀ ag).mp
    calc
      (A:ℚ)*(t+1)*((d+1)*D) = (A*(d+1)*(t+1))*D := by ring
      _ < d*t*B*D := mul_lt_mul_of_pos_right g dp
      _ = d*(A*(t+1)*N) := by rw [e]; ring
      _ = A*(t+1)*(N*d) := by ring
  simpa using small_factor_of_abundance_gap hd (xs := Q.toList) (by simpa using pos) h

/-- Original-natural-number input to the finite-complement bound. -/
theorem small_of_balance {t A B d : ℕ} {X : Finset ℕ} (hd : 0<d) (apos : 0<A)
    (good : ∀ p∈X,2≤p) (e : (t+1)*A*(∏ p ∈ X, (p+1)) = t*B*(∏ p ∈ X, p))
    (gap : A*(d+1)*(t+1)<d*t*B) : ∃p∈X, p ≤ (d+1)*X.card-2 := by
  apply balance_to_small hd apos good _ gap
  simpa [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc] using e

/-- A strict integer margin verified at t₀ stays strict at every larger t. -/
theorem transfer_margin {A B t s d : ℕ} (ht : s ≤ t) (hs : A*(d+1)*(s+1)<d*s*B) :
    A*(d+1)*(t+1)<d*t*B := by
  have hc : A*(d+1) ≤ d*B := by
    by_contra! h
    have le := Nat.mul_le_mul_right s h.le
    nlinarith only [hs,le]
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le ht
  have extra := Nat.mul_le_mul_right j hc
  nlinarith only [hs,extra]

end OMA.TailGap
#print axioms OMA.TailGap.small_of_balance
#print axioms OMA.TailGap.transfer_margin
