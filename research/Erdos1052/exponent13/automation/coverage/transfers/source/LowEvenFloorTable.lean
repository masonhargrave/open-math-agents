import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
/- The next two arithmetic lemmas are verbatim from the accepted reduction #43224. -/
set_option maxRecDepth 20000
namespace OMA.LowEven23And47
open Finset
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one)
theorem strip_thirteen {a : ℕ} {P : Finset ℕ}
    (hF : ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ) ⊆ P)
    (hbal : (2 ^ a + 1) * (1 + 3 ^ 13) * ∏ p ∈ P, (p + 1) =
      2 ^ (a + 1) * 3 ^ 13 * ∏ p ∈ P, p) :
    (2 ^ a + 1) * 1048576 * ∏ p ∈ P \ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), (p + 1) =
      2 ^ (a + 1) * 562059 * ∏ p ∈ P \ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), p := by
  rw [← Finset.prod_sdiff (f := fun p : ℕ => p + 1) hF,
      ← Finset.prod_sdiff (f := fun p : ℕ => p) hF] at hbal
  have hL : (1 + 3 ^ 13) * ∏ p ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), (p + 1) =
      1048576 * 1283635056199929488055 := by decide
  have hR : 3 ^ 13 * ∏ p ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), p =
      562059 * 1283635056199929488055 := by decide
  have hbal' : (2 ^ a + 1) * ((1 + 3 ^ 13) * ∏ p ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), (p + 1)) *
      ∏ p ∈ P \ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), (p + 1) =
      2 ^ (a + 1) * (3 ^ 13 * ∏ p ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), p) *
      ∏ p ∈ P \ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), p := by
    nlinarith only [hbal]
  rw [hL, hR] at hbal'
  nlinarith only [hbal']

theorem stripped_lower_kill {a : ℕ} {Q : Finset ℕ} (hQ : ∀ q ∈ Q, q.Prime ∧ q ≠ 2)
    (E : (2 ^ a + 1) * 1048576 * ∏ p ∈ Q, (p + 1) = 2 ^ (a + 1) * 562059 * ∏ p ∈ Q, p)
    {S : Finset ℕ} (hS : S ⊆ Q)
    (hineq : 2 * 562059 * ∏ p ∈ S, p ≤ 1048576 * ∏ p ∈ S, (p + 1)) : False := by
  have hpos : ∀ p ∈ Q, 0 < p := fun p hp => (hQ p hp).1.pos
  rw [← Finset.prod_sdiff hS, ← Finset.prod_sdiff hS (f := fun p => p)] at E
  have hle : ∏ p ∈ Q \ S, p ≤ ∏ p ∈ Q \ S, (p + 1) :=
    Finset.prod_le_prod' fun p _ => Nat.le_succ p
  have hYD : 0 < ∏ p ∈ Q \ S, p := Finset.prod_pos fun p hp => hpos p (Finset.mem_sdiff.mp hp).1
  have hXA : 0 < ∏ p ∈ S, (p + 1) := Finset.prod_pos fun _ _ => Nat.succ_pos _
  have h1 : 2 ^ (a + 1) * 562059 * ((∏ p ∈ Q \ S, p) * ∏ p ∈ S, p) ≤
      2 ^ a * 1048576 * ((∏ p ∈ Q \ S, (p + 1)) * ∏ p ∈ S, (p + 1)) := by
    rw [pow_succ]
    calc 2 ^ a * 2 * 562059 * ((∏ p ∈ Q \ S, p) * ∏ p ∈ S, p)
        = 2 ^ a * ((∏ p ∈ Q \ S, p) * (2 * 562059 * ∏ p ∈ S, p)) := by ring
      _ ≤ 2 ^ a * ((∏ p ∈ Q \ S, (p + 1)) * (1048576 * ∏ p ∈ S, (p + 1))) :=
          Nat.mul_le_mul_left _ (Nat.mul_le_mul hle hineq)
      _ = 2 ^ a * 1048576 * ((∏ p ∈ Q \ S, (p + 1)) * ∏ p ∈ S, (p + 1)) := by ring
  have h2 : 2 ^ a * 1048576 * ((∏ p ∈ Q \ S, (p + 1)) * ∏ p ∈ S, (p + 1)) <
      (2 ^ a + 1) * 1048576 * ((∏ p ∈ Q \ S, (p + 1)) * ∏ p ∈ S, (p + 1)) :=
    Nat.mul_lt_mul_of_pos_right (Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self _) (by norm_num))
      (Nat.mul_pos (lt_of_lt_of_le hYD hle) hXA)
  omega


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


private theorem arithmetic {A B q k : ℕ} (small : (B - A) * k ≤ A) (hq : q ≤ k) :
    B * q ≤ A * (q+1) := by
  have h₁ : (B - A) * q ≤ A := (Nat.mul_le_mul_left (B-A) hq).trans small
  have h₂ := Nat.mul_le_mul_right q (show B ≤ A + (B-A) by omega)
  nlinarith only [h₁, h₂]

/-- A uniform exact-integer abundance check for any two mandatory simple primes
outside the published base core, optionally also including a third such prime. -/
private theorem general_floor {n u v w b d q : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (hc : ∀ r ∈ C, r ∣ n)
    (hu : u ∣ n) (hv : v ∣ n) (qp : q.Prime) (hq : q ∣ n)
    (outside : q ∉ insert 2 (insert 3 (insert u (insert v C))))
    (us : u.Prime ∧ u ≠ 2 ∧ u ≠ 3 ∧ u ∉ C)
    (vs : v.Prime ∧ v ≠ 2 ∧ v ≠ 3 ∧ v ∉ C)
    (ws : w.Prime ∧ w ≠ 2 ∧ w ≠ 3 ∧ w ∉ C)
    (uv : u ≠ v) (uw : u ≠ w) (vw : v ≠ w)
    (num : (2*562059*u*v - 1048576*(u+1)*(v+1))*(b-1) ≤ 1048576*(u+1)*(v+1))
    (num' : (2*562059*u*v*w - 1048576*(u+1)*(v+1)*(w+1))*(d-1) ≤ 1048576*(u+1)*(v+1)*(w+1)) :
    b ≤ q ∧ (w ∣ n → q ≠ w → d ≤ q) := by
  obtain ⟨hQ,E⟩ := balance h hS he hc
  simp only [Finset.mem_insert, not_or] at outside
  obtain ⟨h2,h3,hqu,hqv,hqc⟩ := outside
  have mq := residual_mem h qp h2 h3 hq (by simpa only [C, Finset.mem_insert, not_or] using hqc)
  have mu := residual_mem h us.1 us.2.1 us.2.2.1 hu us.2.2.2
  have mv := residual_mem h vs.1 vs.2.1 vs.2.2.1 hv vs.2.2.2
  constructor
  · by_contra! ht
    apply stripped_lower_kill hQ E (S := {q,u,v})
    · intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl|rfl|rfl <;> assumption
    · have bound := arithmetic num (show q ≤ b-1 by omega)
      simp [Finset.prod_insert, hqu, hqv, uv]
      nlinarith only [bound]
  · intro hw hqw
    have mw := residual_mem h ws.1 ws.2.1 ws.2.2.1 hw ws.2.2.2
    by_contra! ht
    apply stripped_lower_kill hQ E (S := {q,u,v,w})
    · intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl|rfl|rfl|rfl <;> assumption
    · have bound := arithmetic num' (show q ≤ d-1 by omega)
      simp [Finset.prod_insert, hqu, hqv, hqw, uv, uw, vw]
      nlinarith only [bound]

abbrev floorRows : Finset (ℕ × ℕ × ℕ × ℕ × ℕ) := {(23,47,168,191,1369), (23,53,120,127,2124), (23,71,77,107,269), (23,127,52,107,101), (31,47,60,61,1988), (31,53,52,61,349), (31,61,46,71,132), (31,71,42,127,63)}

/-- Each row gives the root primes u,v, the basic floor b, an optional further
prime w, and the stronger floor d in its presence, for every remaining q. -/
theorem split_floors {n u v w b d q : ℕ} (row : (u,v,b,w,d) ∈ floorRows)
    (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ p, p.Prime ∧ p ≠ 2 ∧ p ^ 2 ∣ n ↔ p = 3)
    (he : n.factorization 3 = 13) (hc : ∀ r ∈ ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ), r ∣ n)
    (hu : u ∣ n) (hv : v ∣ n) (qp : q.Prime) (hq : q ∣ n)
    (outside : q ∉ insert 2 (insert 3 (insert u (insert v ({5, 7, 11, 13, 17, 19, 43, 103, 257, 617, 398581} : Finset ℕ))))) :
    b ≤ q ∧ (w ∣ n → q ≠ w → d ≤ q) := by
  have data : (u.Prime ∧ u ≠ 2 ∧ u ≠ 3 ∧ u ∉ C) ∧
      (v.Prime ∧ v ≠ 2 ∧ v ≠ 3 ∧ v ∉ C) ∧
      (w.Prime ∧ w ≠ 2 ∧ w ≠ 3 ∧ w ∉ C) ∧ u≠v ∧ u≠w ∧ v≠w ∧
      (2*562059*u*v - 1048576*(u+1)*(v+1))*(b-1) ≤ 1048576*(u+1)*(v+1) ∧
      (2*562059*u*v*w - 1048576*(u+1)*(v+1)*(w+1))*(d-1) ≤ 1048576*(u+1)*(v+1)*(w+1) := by
    simp only [floorRows, Finset.mem_insert, Finset.mem_singleton, Prod.mk.injEq] at row
    rcases row with z|z|z|z|z|z|z|z <;> obtain ⟨rfl,rfl,rfl,rfl,rfl⟩ := z <;> decide +kernel
  obtain ⟨us,vs,ws,uv,uw,vw,k,k'⟩ := data
  exact general_floor h hS he hc hu hv qp hq outside us vs ws uv uw vw k k'

#print axioms split_floors
end OMA.LowEven23And47
