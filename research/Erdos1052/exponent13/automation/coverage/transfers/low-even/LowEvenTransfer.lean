import LowEvenFloorTable
import TailGap
namespace OMA.LowEvenTransfer
open Finset
open OMA.LowEven23And47 (strip_thirteen)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one)
-- Reuse the original-number balance proof in the checked LowEvenFloorTable module.
private abbrev C : Finset ℕ := {5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581}
private abbrev residue (n : ℕ) : Finset ℕ :=
  ((n.primeFactors.erase 2).filter (fun r => ¬ r ∈ ({3} : Finset ℕ))) \ C

private theorem balance {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (hc : ∀ r ∈ C, r ∣ n) :
    (∀ q ∈ residue n, q.Prime ∧ q ≠ 2) ∧
    ((2 ^ padicValNat 2 n + 1) * 1048576 * ∏ p ∈ residue n, (p+1)
      = 2 ^ (padicValNat 2 n+1) * 562059 * ∏ p ∈ residue n, p) := by
  have hn0 : n ≠ 0 := h.2.ne'
  have hs : ∀ r ∈ n.primeFactors, r ≠ 2 → r ≠ 3 → n.factorization r = 1 := by
    intro r hr hr2 hr3
    have hrp := Nat.prime_of_mem_primeFactors hr
    have hpos := hrp.factorization_pos_of_dvd hn0 (Nat.dvd_of_mem_primeFactors hr)
    have : ¬ 2 ≤ n.factorization r := fun he' =>
      hr3 ((hS r).mp ⟨hrp, hr2, (hrp.pow_dvd_iff_le_factorization hn0).mpr he'⟩)
    omega
  have hzn : 3 ∣ n := Nat.dvd_of_factorization_pos (by rw [he]; norm_num)
  have hzpf : 3 ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨by norm_num, hzn, h.2.ne'⟩
  obtain ⟨hP, E⟩ := kernel_balance_one h hzpf (by norm_num) hs
  rw [Nat.factorization_def n Nat.prime_two, he] at E

  have hcP : C ⊆ (n.primeFactors.erase 2).filter (fun r => ¬ r ∈ ({3} : Finset ℕ)) := by
    intro r hr
    have info : ∀ r ∈ C, Nat.Prime r ∧ r ≠ 2 ∧ r ≠ 3 := by
      intro t ht
      simp only [C, Finset.mem_insert, Finset.mem_singleton] at ht
      rcases ht with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
    obtain ⟨rp,h2,h3⟩ := info r hr
    exact Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨h2,Nat.mem_primeFactors.mpr
      ⟨rp,hc r hr,hn0⟩⟩, by simpa using h3⟩
  exact ⟨fun p hp => hP p (Finset.mem_sdiff.mp hp).1, strip_thirteen hcP E⟩

private theorem residual_mem {n q : ℕ} (h : Erdos1052.IsUnitaryPerfect n) (qp : q.Prime)
    (h2 : q ≠ 2) (h3 : q ≠ 3) (hd : q ∣ n) (hc : q ∉ C) : q ∈ residue n :=
  Finset.mem_sdiff.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr
    ⟨h2,Nat.mem_primeFactors.mpr ⟨qp,hd,h.2.ne'⟩⟩,by simpa using h3⟩,hc⟩



/-- The fixed simple support F beyond C, and its strict gap denominator. -/
def rows : Finset (Finset ℕ × ℕ) := {({23,47},168), ({23,47,191},1369), ({23,53},120), ({23,53,127},2124), ({23,71},77), ({23,71,107},269), ({23,127},52), ({23,127,107},101), ({31,47},60), ({31,47,61},1988), ({31,53},52), ({31,53,61},349), ({31,61},46), ({31,61,71},132), ({31,71},42), ({31,71,127},63)}

private abbrev A (F : Finset ℕ) := 1048576 * ∏ p ∈ F, (p+1)
private abbrev B (F : Finset ℕ) := 2 * 562059 * ∏ p ∈ F, p

/-- Every table entry gives an original-number restriction on the full complement. -/
theorem least_remaining {n d : ℕ} {F : Finset ℕ} (row : (F,d) ∈ rows)
    (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (hc : ∀ r ∈ C, r ∣ n)
    (hF : ∀ r ∈ F, r ∣ n) (ha : 25 ≤ padicValNat 2 n) :
    ∃ q ∈ residue n \ F, q ≤ (d+1)*(residue n \ F).card-2 := by
  classical
  let t := 2 ^ padicValNat 2 n
  have numerical : 0<d ∧ 0<A F ∧ A F*(d+1)*(2^25+1)<d*2^25*B F ∧
      ∀ r ∈ F, r.Prime ∧ r≠2 ∧ r≠3 ∧ r∉C := by
    simp only [rows,Finset.mem_insert,Finset.mem_singleton,Prod.mk.injEq] at row
    rcases row with z|z|z|z|z|z|z|z|z|z|z|z|z|z|z|z <;> obtain ⟨rfl,rfl⟩ := z <;> decide +kernel
  have sub : F ⊆ residue n := by
    intro r hr
    obtain ⟨rp,r2,r3,rc⟩ := numerical.2.2.2 r hr
    exact residual_mem h rp r2 r3 (hF r hr) rc
  obtain ⟨hq,E⟩ := balance h hS he hc
  have eq : (t+1)*A F*∏p∈residue n \ F,(p+1) =
      t*B F*∏p∈residue n \ F,p := by
    rw [← Finset.prod_sdiff (f := fun p : ℕ => p+1) sub,
        ← Finset.prod_sdiff (f := fun p : ℕ => p) sub, pow_succ] at E
    dsimp [A,B,t]; convert E using 1 <;> ring
  have big : 2^25 ≤ t := Nat.pow_le_pow_right (by decide) ha
  exact OMA.TailGap.small_of_balance (by exact numerical.1) numerical.2.1
    (fun p hp => (hq p (Finset.mem_sdiff.mp hp).1).1.two_le)
    eq (OMA.TailGap.transfer_margin big numerical.2.2.1)

end OMA.LowEvenTransfer
#print axioms OMA.LowEvenTransfer.least_remaining
