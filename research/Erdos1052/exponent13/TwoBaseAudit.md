# Mathematical audit of the two-prime calculation

The audited copy of `Erdos1052TwoLargeBases.py` has SHA-256 `0460e9a51eec8716e50b893f4231717dd96955d447c2581bcbd8f987568904d8`. I found a valid conditional mathematical argument and reproduced its finite inequalities. Its conclusion is that the odd dyadic exponent has at most one distinct prime divisor on the indicated exponent-13 branch. This finite argument has yet to be translated into Lean. I wrote the original chain recurrence and performed this implementation-level cross-check myself.

## Hypotheses and retained graph

Assume the original unitary-perfect hypotheses, that 3 is the only repeated odd prime, that its exponent is 13, that 23 and 31 are absent, and that the dyadic exponent a is odd. The checked reduction bounds the number of distinct prime bases of a by two, forces them to be 1 modulo 3, and bounds every prime dividing n that is 2 modulo 3 by 220199. The merged sieve through 400 and the absence of 3 and 5 leave only 7 among prime bases up to 400. Hence two distinct bases are either both greater than 400 or are 7 and a prime greater than 400. Both cases imply a ≥ 128.

Delete the fixed core C = {5,7,13,17,19,103,617,398581}. Each member has its unique external supplier already accounted for in the defining balance equation, so another residual successor cannot contain it. The normalized abundance is exactly

    (1+2^(-a)) (32768/19683) ∏ (p+1)/p = 2.

The product ranges over residual primes. Give p the charge v₃(p+1). At most nine charges remain before accounting for 2ᵃ+1, and the latter uses at least one. K = {11,43,47,53,71} uses seven charges. Consequently there is at most one additional residual prime r congruent to 2 modulo 3, which would use exactly one charge. The script keeps that prime whenever it exists. Its optional-prime enumeration tests all primes below 220200 with a consistent closure and exactly eight charges including K. It found 54 possibilities. In the no-r branch, every additional vertex has zero charge, which justifies the zero remaining capacity after K.

Write p → c when c > 3 is a prime factor of p+1. These edges strictly decrease. Every residual edge leads to a residual vertex, and c can have at most one incoming edge because c occurs just once on the balance equation's right-hand side. The same argument prohibits c² in any successor. For any chosen included set, recursively requiring all descendants, rejecting any hit on the core or on an excluded vertex, summing the charges on distinct vertices, and rejecting duplicate incoming edges are necessary conditions. These conditions justify the candidate filters. Small-prime inclusion/exclusion branches are exhaustive because the negative branch remains available unless closure already forces the prime.

## Deletion and restoration

The singleton and mixed-prime lemmas give three different primes q in the two-large-base case. Each is 19 modulo 24, divides 2ᵃ+1, and supplies a prime s congruent to 2 modulo 3 through q+1. The three s are distinct by unique incoming edges. They lie in {47,53,71,r}. The only supplier of 11 is 43, which cannot be a singleton or mixed witness for two bases greater than 400. In the case with 7, the singleton at 7 is 43. It already supplies 11. The other two large q supply two different members of the same four-element set.

Deleting a large q preserves closure because a seed prime has no incoming successor edge at all. Its designated s remains, and no retained successor may point to s. This is the meaning of the script's blocked incoming slots. The deleted primes have charge zero because q ≡ 1 modulo 3. Restore their factors (q+1)/q only in the upper inequality. The included product alone remains a lower bound on the original product. This also remains valid if selecting an explicit positive branch would have required a deleted prime in the original graph, because the branch is construed as a statement about the retained graph.

For a singleton at prime t, the multiplicative order of 2 is 2t, since a smaller negative index would be 1, which forces q=3. For a mixed witness it is 2tu, because its negative order index divides tu and cannot be 1, t, or u. Since q ≡ 1 modulo 3, this gives q > 6tu for t,u greater than 400, or q > 42t for the mixed witness at 7 and t. A direct modular-power scan confirms that no qualifying singleton is at most 7800. Another direct scan proves the 100000 lower cutoff for witnesses supplying 71 or 191 when 7 is present. Thus all restoration factors used in the script are upper bounds.

## Upper bound on a closed-set branch

Given the closed included set I, apply one of the following edge choices to each remaining vertex. If it has a child outside I, select one such child. Otherwise select a child in I if it has one. When it has no >3 child it terminates. Descending edges and unique incoming edges partition the remaining vertices into chains. A chain ends either immediately above a vertex c in I, or at a residual terminal with p+1 having no prime factors above 3. A vertex c in I already supplied by I or by a deleted root cannot support such an additional chain. Each of the remaining c supports at most one. Roots, branches, and ancestors here refer to these directed factor relations.

For a chain starting at p, each subsequent node y in increasing order has y ≥ 2p−1. With B(p) = (p+1)/(p−1), the identity ((p+1)/p) B(2p−1) = B(p) proves the whole-chain bound by induction. For p ≤ T, the recurrence explicitly tests all eligible parents up to T at the remaining charge budget and permits a beyond-cutoff parent. The first possible beyond-cutoff value is 2p(floor((T+1)/(2p))+1)−1. Its B value exceeds 1 and also covers the case of a chain that ends at p. The separately accounted prefixes attached to I do not multiply by the included c a second time.

The remaining large terminal chains have either positive charge or p+1 = 2ᵏ. A positive-charge terminal uses at least one remaining charge and contributes at most B(T+1) for the entire chain. For the zero-charge terminals, k ≥ bit_length(T+1). At most one such terminal exists for each k. Their product is at most

    ∏ (1−2^(1−k))⁻¹ ≤ (1−Σ 2^(1−k))⁻¹ = (1−2^(2−bit_length(T+1)))⁻¹.

The finite product inequality follows by multiplying (1−x)(1−y) ≥ 1−x−y, followed by the geometric-series bound. Dynamic programming maximizes over allocations of the available charge between chains. Allowing different chains to use incompatible hypothetical ancestors can only increase this upper bound. A branch with lower bound at least 2 is impossible because 1+2⁻ᵃ > 1. A branch whose restored upper bound is strictly below 2 is also impossible.

## Numerical cross-check and overlap

The published program replayed with 231 nodes for two large bases and 365 nodes for 7 with a large base. Both searches had zero unresolved branches.

`IndependentAudit.py` shares no implementation code with the published program. It computes smallest prime factors by sieve, builds transitive closures in increasing order, checks overlap by comparing suppliers, traverses lists of available parents, and rounds every chain-product or quotient upper bound upward to a multiple of 10⁻¹³. It also uses a different outer search which can handle an unbounded extra prime by deleting it together with its fixed supplier. The largest upper bound accepted as strictly below 2 was 1.999731507986 for the two-large case and 1.999833927394 for the 7 case. The main check has nine supplier patterns and all nine closed. `AuditRootOrders.py` separately verifies the finite order conditions by trial division and modular exponentiation.

The public desk board was checked on 2026-11-28 at 22:43 UTC. The latest page of 30 entries includes our own checkpoint 218948 for the two-large search and handoff 219517 for other source restrictions. I found no separate claim to the single-prime-base result there, in the retrieved relevant reduction diffs, or in the GitHub PR description searches. These checks do not prove novelty. Neither computational implementation gives a uniform bound on the exponent or the remaining prime base.
