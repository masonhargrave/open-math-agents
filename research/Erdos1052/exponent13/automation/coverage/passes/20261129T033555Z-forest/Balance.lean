import Cut
import Mathlib.Tactic.LinearCombination

namespace OMA.TwoPathCut

def mass : ℕ → List ℕ → ℚ
  | u, [] => ((u:ℚ)+1)/u
  | u, k::ks => (((u:ℚ)+1)/u) * mass (2^k*u-1) ks

theorem Chain.append {r u z ks hs} (p : Chain r ks u) (q : Chain u hs z) :
    Chain r (ks++hs) z := by
  induction p with
  | stop _ => simpa using q
  | next pos edge _ ih => exact .next pos edge (ih q)

theorem Chain.end_pos {u z ks} (p : Chain u ks z) (hu : 0<u) : 0<z := by
  induction p with
  | stop _ => exact hu
  | @next u v z k ks kp edge _ ih =>
    have p2 : 2 ≤ 2^k := Nat.pow_le_pow_right (by decide : 0<2) kp
    have eq := Nat.mul_le_mul p2 hu
    exact ih (by omega)

theorem telescope {u z ks} (p : Chain u ks z) (hu : 0<u) :
    mass u ks = ((u:ℚ)+1)*2^ks.sum/z := by
  induction p with
  | stop _ => simp [mass]
  | @next u v z k ks kp edge rest ih =>
    have p2 : 2 ≤ 2^k := Nat.pow_le_pow_right (by decide : 0<2) kp
    have eq := Nat.mul_le_mul p2 hu
    have hv : 0<v := by omega
    have hz := rest.end_pos hv
    have diff : 2^k*u-1=v := by omega
    have eq' : (v:ℚ)+1 = 2^k*u := by exact_mod_cast edge
    simp only [mass, diff, ih hv, List.sum_cons, pow_add]
    rw [eq']
    field_simp

/-- Full two-path abundance source with fixed positive target N/B. Both prefixes,
both suffixes, and every edge exponent may vary. No primality or disjointness
is needed once the two-path mass identity has been established. -/
theorem next_edge_of_mass {r s u v z w k h a N B : ℕ} {pr ps kt ht : List ℕ}
    (hr : 0<r) (hs : 0<s) (hn : 0<N) (hb : 0<B)
    (rp : Chain r pr u) (sp : Chain s ps v)
    (pt : Chain u (k::kt) z) (qt : Chain v (h::ht) w)
    (source : ((2:ℚ)^a+1) * (mass r (pr++k::kt) * mass s (ps++h::ht)) =
      ((N:ℚ)/B)*2^a) :
    2^a ≤ 3*(B*(r+1)*(s+1)*2^(pr.sum+ps.sum)) ∨
    2^k ≤ 6*N*v ∨ 2^h ≤ 6*N*u := by
  have hu := rp.end_pos hr
  have hv := sp.end_pos hs
  have hz := pt.end_pos hu
  have hw := qt.end_pos hv
  rw [telescope (rp.append pt) hr, telescope (sp.append qt) hs] at source
  simp only [List.sum_append, pow_add] at source
  apply next_edge hu hv hn (by positivity) pt qt
  push_cast
  have A : (2:ℚ)^a ≠ 0 := by positivity
  have K : (2:ℚ)^(k::kt).sum ≠ 0 := by positivity
  have L : (2:ℚ)^(h::ht).sum ≠ 0 := by positivity
  have neB : (B:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hb)
  have neZ : (z:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hz)
  have neW : (w:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hw)
  field_simp [neZ,neW,neB] at source
  field_simp [A,K,L]
  rw [pow_add]
  linear_combination -source

#print axioms OMA.TwoPathCut.telescope
#print axioms OMA.TwoPathCut.next_edge_of_mass
end OMA.TwoPathCut
