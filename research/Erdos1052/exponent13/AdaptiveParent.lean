import SupportEnumeration
import UnchargedParentCutoff

namespace OMA.Exponent13Sieve
open Finset

/-- At a completed search node the actual small-prime support I is known.
Any parent above T that supplies c either has a second child above T, or
has a shift entirely built from the available small primes. -/
theorem parent_cutoff_split {P I used : Finset ℕ} {T p c : ℕ}
    (hp : p∈P) (above : T<p) (pp : p.Prime) (p2 : p≠2) (pres : p%3=1)
    (cp : c.Prime) (c3 : 3<c) (edge : c∣p+1)
    (small : ∀ q∈P, q≤T → q∈I)
    (fixed : I⊆P) (bounded : ∀ q∈I, q≤T)
    (reserved : ∀ q∈used, ∃ s∈I, q∣s+1)
    (closure : ∀ q, q.Prime → 3<q → q∣p+1 → q∈P)
    (sq : ∀ q, q.Prime → 3<q → ¬q*q∣p+1)
    (uniq : ∀ s∈P, ∀ q, q.Prime → 3<q → q∣p+1 → q∣s+1 → p=s) :
    2*c*(T+1) ≤ p+1 ∨
      ∃ i : ℕ, ∃ K : Finset ℕ, 0<i ∧ K ⊆ (I \ used).erase c ∧
        p+1 = 2^i*c*∏ q∈K,q := by
  have hc : c∈oddChildren p := mem_erase.mpr ⟨by omega,Nat.mem_primeFactors.mpr ⟨cp,edge,by omega⟩⟩
  let K := (oddChildren p).erase c
  have shape := uncharged_successor_product pp p2 pres sq
  let i := (p+1).factorization 2
  have hs : p+1 = 2^i*c*∏ q∈K,q := by
    rw [shape.2, ← mul_prod_erase _ (fun q : ℕ => q) hc, ←mul_assoc]
  by_cases big : ∃ q∈K, T<q
  · obtain ⟨q,hq,large⟩ := big
    have hd : q∣∏ z∈K,z := dvd_prod_of_mem (fun z : ℕ => z) hq
    have positive : 0<∏ z∈K,z := prod_pos (fun z hz =>
      (child_facts pp p2 pres (mem_erase.mp hz).2).1.pos)
    have qle := Nat.le_of_dvd positive hd
    have i1 : 2≤2^i := by
      have h := Nat.pow_le_pow_right (by decide : 0<2) shape.1
      simpa [i] using h
    exact Or.inl (hs ▸ Nat.mul_le_mul (Nat.mul_le_mul_right c i1) (by omega))
  · refine Or.inr ⟨i,K,shape.1,?_,hs⟩
    intro q hq
    obtain ⟨hne,old⟩ := mem_erase.mp hq
    obtain ⟨pr,q3,d,_⟩ := child_facts pp p2 pres old
    have qt : q≤T := by by_contra! g; exact big ⟨q,hq,g⟩
    refine mem_erase.mpr ⟨hne,mem_sdiff.mpr ⟨small q (closure q pr q3 d) qt,?_⟩⟩
    intro present
    obtain ⟨s,sm,ds⟩ := reserved q present
    have eq := uniq s (fixed sm) q pr q3 d ds
    exact (Nat.not_le_of_gt above) (eq ▸ bounded s sm)

/-- A verified finite subset and dyadic test gives a numerical lower bound
for every possible large parent in this completed search state. -/
theorem complete_state_floor {I used : Finset ℕ} {T L c p : ℕ}
    (large : T<p) (prime : p.Prime) (residue : p%3=1)
    (cap : L+1 ≤ 2*c*(T+1))
    (split : 2*c*(T+1) ≤ p+1 ∨
      ∃ i : ℕ, ∃ K : Finset ℕ, 0<i ∧ K ⊆ (I \ used).erase c ∧ p+1=2^i*c*∏ q∈K,q)
    (test : ∀ i K, 0<i → K ⊆ (I \ used).erase c →
      ∀ z : ℕ, T<z → z<L → z+1=2^i*c*∏ q∈K,q → z%3=1 → ¬z.Prime) : L≤p := by
  by_contra! lt
  rcases split with h|⟨i,K,pos,sub,repr⟩
  · omega
  · exact test i K pos sub p large lt repr residue prime
end OMA.Exponent13Sieve
#print axioms OMA.Exponent13Sieve.parent_cutoff_split
#print axioms OMA.Exponent13Sieve.complete_state_floor
