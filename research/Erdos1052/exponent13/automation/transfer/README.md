# Prime-power transfer rules

The theorem successor_square in PrimePowerTransfer.lean applies to every unitary perfect n. Suppose p is a prime divisor of n, r and s are odd primes, r divides 1+p^v_p(n), and s² divides r+1. Then r² divides n or s² divides n. Indeed r must divide n. If r occurs once, its own component r+1 divides 2n, which forces s² into n. No assumption singles out 3, and the theorem permits multiple repeated odd primes. The other reusable statements give exact incoming valuations, and reject a new source when a subset already accounts for the full valuation.

The file gives a table modulo 17 for arbitrary prime-power components when 9 and 289 do not divide n, and two control cases for repeated 5. The specific 5 exclusions were already covered by @adammcarter's stronger five_exponent_residues in [the upstream reduction](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.lean). The component balance is classical. Existing project computations also use collisions. This archive preserves reusable formal statements and makes no claim of first discovery or of an exponent-13 solution. The companion [test on Wall's known 5⁴ example](../coverage/WallBudget.lean) uses distinct validated prime factors.

The archive checks the original definition of unitary perfection using the product identity already proved by @adammcarter. UnitaryBalance.lean extracts the exact definitions and required proof bodies into a small standalone fixture. Every source used in replay is included. The checked fixture uses Lean 4.33.1, formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. With this project's pinned environment and Mathlib build, run the commands below. The audit file prints the axioms of the five reported declarations. All are within the standard three. This is a local kernel verdict for a research module.

```sh
export MATHLIB_PROJECT=/absolute/path/to/formal-conjectures
bash replay.sh /tmp/oma-prime-transfer-objects
```
