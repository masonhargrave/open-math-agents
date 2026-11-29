# High odd joint-47 certificate

Assume a positive unitary perfect integer (n) with (v_3(n)=13), and with 3 its only repeated odd prime. Let (a=v_2(n)) be odd and let 23, 31 and 47 all divide (n).

The original-number theorem Final2591.triple_excludes_2591 (namespace OMA.Erdos1052.JointOddWindow.S2591) already excludes 2591 as the least further simple prime for every (age64). TripleOddTrimmed.least_prime_after_rows records the remaining thirteen possibilities. The existing aggregate finite-search proof still requested a separate certificate for 2591. HighRows13.lean connects that stronger original theorem to both high-odd finite-search contexts. Its conditional endpoint odd_joint47_bounded_of_remaining proves (ale400) as soon as the thirteen remaining finite-search roots for the ordinary odd context are refuted. Currently the antecedent is open.

The thirteen roots have least further primes 991, 1103, 1151, 1187, 1471, 1487, 1583, 2111, 2161, 2207, 2851, 3167 and 3967. The reserve-one context applies to every odd (age401). The reserve-two context also assumes (3mid a). The separately verified reserve-two 2591 checkpoint was left alone. The original-number minimum exclusion removes 2591 in both contexts, independently of divisibility of (a) by 3.

HighRows13.log is the full compiler log with the three standard-axiom audits. Dependencies are the pinned automation/joint-47/sources.zip with the companion canonical cache/index.json. Restore the trusted sources and objects, place them and the pinned Mathlib on LEAN_PATH, then run:

    lean -j1 -o HighRows13.olean HighRows13.lean

The local replay script and manifest below were used on this pass. No upstream verdict or completed joint-47 branch is claimed.
