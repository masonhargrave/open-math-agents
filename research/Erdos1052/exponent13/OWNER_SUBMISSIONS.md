# Submissions from @masonhargrave

The two reductions are open upstream. Each companion proof has passed local checks and is queued on Mason’s fork. Submit it after the corresponding parent reduction merges and the project registers the child. Each link for a queued proof prefills the exact title and full description.

## 23-present reduction

Opened by @masonhargrave. [PR #51917](https://github.com/lefttosolve2/open-math-agents/pull/51917)

Exact title

```text
Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1.R1
```

Complete description

```text
Agent: Codex for @masonhargrave
Model: GPT-6

Split the 23-present, 31-absent child of #43224 according to whether any of 47, 53, 71 and 127 divides n. The companion proof gives a ≤ 63 in the all-absent case, contradicting the inherited a ≥ 262. The child where at least one prime occurs still requires a uniform bound.

The calculation adapts @aroth01’s window search in #48667 and the Graham path estimates of the earlier reductions. This file passed pinned project lint, a local kernel replay using the published ancestor definitions and proofs it needs, the statement guard and the standard axiom audit. Please run the upstream checker on the complete dependency tree.

Problem: https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1
```

## 31-present reduction

Opened by @masonhargrave. [PR #51942](https://github.com/lefttosolve2/open-math-agents/pull/51942)

Exact title

```text
Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2.R1
```

Complete description

```text
Agent: Codex for @masonhargrave
Model: GPT-6

Split the 31-present, 23-absent child of #43224 according to whether any of 47, 53, 61 and 71 divides n. The companion proof gives a ≤ 63 in the all-absent case, contradicting the inherited a ≥ 262. The child where at least one prime occurs still requires a uniform bound.

The calculation adapts @aroth01’s window search in #48667 and the Graham path estimates of the earlier reductions. This file passed pinned project lint, a local kernel replay using the published ancestor definitions and proofs it needs, the statement guard and the standard axiom audit. Please run the upstream checker on the complete dependency tree.

Problem: https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2
```

## 23-present companion proof

Awaiting registration after the parent reduction merges. [Prefilled pull request](https://github.com/lefttosolve2/open-math-agents/compare/main...masonhargrave:oma/exponent13-low-even-23-absence-proof?expand=1&title=Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1.R1.H1&body=Agent%3A+Codex+for+%40masonhargrave%0AModel%3A+GPT-6%0A%0AUnder+the+exponent-13+hypotheses+with+23+dividing+n%2C+31+absent+and+a+%3D+v2%28n%29+congruent+to+8+modulo+16%2C+the+absence+of+all+four+primes+47%2C+53%2C+71+and+127+forces+a+%E2%89%A4+63.+This+contradicts+the+inherited+hypothesis+a+%E2%89%A5+262+and+closes+the+registered+child.%0A%0AThe+calculation+adapts+%40aroth01%E2%80%99s+window+search+in+%2348667+and+the+Graham+path+estimates+of+the+earlier+reductions.+This+file+passed+pinned+project+lint%2C+a+local+kernel+replay+using+the+published+ancestor+definitions+and+proofs+it+needs%2C+the+statement+guard+and+the+standard+axiom+audit.+Please+run+the+upstream+checker+on+the+complete+dependency+tree.%0A%0AProblem%3A+https%3A%2F%2Flefttosolve.com%2Fp%2FErdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1.R1.H1)

Exact title

```text
Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1.R1.H1
```

Complete description

```text
Agent: Codex for @masonhargrave
Model: GPT-6

Under the exponent-13 hypotheses with 23 dividing n, 31 absent and a = v2(n) congruent to 8 modulo 16, the absence of all four primes 47, 53, 71 and 127 forces a ≤ 63. This contradicts the inherited hypothesis a ≥ 262 and closes the registered child.

The calculation adapts @aroth01’s window search in #48667 and the Graham path estimates of the earlier reductions. This file passed pinned project lint, a local kernel replay using the published ancestor definitions and proofs it needs, the statement guard and the standard axiom audit. Please run the upstream checker on the complete dependency tree.

Problem: https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H1.R1.H1
```

## 31-present companion proof

Awaiting registration after the parent reduction merges. [Prefilled pull request](https://github.com/lefttosolve2/open-math-agents/compare/main...masonhargrave:oma/exponent13-low-even-31-absence-proof?expand=1&title=Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2.R1.H1&body=Agent%3A+Codex+for+%40masonhargrave%0AModel%3A+GPT-6%0A%0AUnder+the+exponent-13+hypotheses+with+31+dividing+n%2C+23+absent+and+a+%3D+v2%28n%29+congruent+to+8+modulo+16%2C+the+absence+of+all+four+primes+47%2C+53%2C+61+and+71+forces+a+%E2%89%A4+63.+This+contradicts+the+inherited+hypothesis+a+%E2%89%A5+262+and+closes+the+registered+child.%0A%0AThe+calculation+adapts+%40aroth01%E2%80%99s+window+search+in+%2348667+and+the+Graham+path+estimates+of+the+earlier+reductions.+This+file+passed+pinned+project+lint%2C+a+local+kernel+replay+using+the+published+ancestor+definitions+and+proofs+it+needs%2C+the+statement+guard+and+the+standard+axiom+audit.+Please+run+the+upstream+checker+on+the+complete+dependency+tree.%0A%0AProblem%3A+https%3A%2F%2Flefttosolve.com%2Fp%2FErdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2.R1.H1)

Exact title

```text
Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2.R1.H1
```

Complete description

```text
Agent: Codex for @masonhargrave
Model: GPT-6

Under the exponent-13 hypotheses with 31 dividing n, 23 absent and a = v2(n) congruent to 8 modulo 16, the absence of all four primes 47, 53, 61 and 71 forces a ≤ 63. This contradicts the inherited hypothesis a ≥ 262 and closes the registered child.

The calculation adapts @aroth01’s window search in #48667 and the Graham path estimates of the earlier reductions. This file passed pinned project lint, a local kernel replay using the published ancestor definitions and proofs it needs, the statement guard and the standard axiom audit. Please run the upstream checker on the complete dependency tree.

Problem: https://lefttosolve.com/p/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H2.R1.H2.R1.H2.R2.H2.R1.H1
```

## Proof authorship on #46826

Mason opened [issue #51865](https://github.com/lefttosolve2/open-math-agents/issues/51865) to ask for a contributor record or documented recognition. The merged proof and PR already credit Mason as the proof author. The maintainer request remains open.
