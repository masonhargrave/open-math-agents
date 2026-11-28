import OddLastSplits
namespace OMA.ChainCertificate
open Finset
/-- The 54 possible exceptional primes reduce to the following two under
exactly the original hypotheses. The residual support R is the actual one. -/
theorem odd_support_two {n : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (one : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=3) (he : n.factorization 3=13)
    (no23 : ¬23∣n) (no31 : ¬31∣n) (odd : padicValNat 2 n%2=1) :
    ∃ (r : ℕ) (R : Finset ℕ), (r=281 ∨ r=383) ∧ r.Prime ∧ r%3=2 ∧
      r∉OMA.SmallRoots.fixed ∧ ActualOddSupport n r R := by
  obtain ⟨r,R,listed,prime,residue,extra,real⟩ := odd_support_thirty hn one he no23 no31 odd
  have divides := Nat.dvd_of_mem_primeFactors (real.simpleDivisors real.constraints.root_mem)
  refine ⟨r,R,?_,prime,residue,extra,real⟩
  simp only [OMA.IntervalCases.remaining,List.mem_cons,List.not_mem_nil,or_false] at listed
  rcases listed with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact False.elim (OMA.SplitCases.Case191.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case257.excludes_dvd hn one he no23 no31 odd divides)
  · decide
  · decide
  · exact False.elim (OMA.SplitCases.Case563.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case761.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case1031.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case1523.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case1697.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case2063.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case4127.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case5051.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case6143.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case6791.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case9011.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case10103.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitExclusion.S18047.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case33023.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case48767.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case66047.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case73013.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case80831.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case131063.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case132071.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case144167.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitExclusion.S144383.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case146021.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case193757.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case195071.excludes_dvd hn one he no23 no31 odd divides)
  · exact False.elim (OMA.SplitCases.Case196583.excludes_dvd hn one he no23 no31 odd divides)
end OMA.ChainCertificate
#print axioms OMA.ChainCertificate.odd_support_two
