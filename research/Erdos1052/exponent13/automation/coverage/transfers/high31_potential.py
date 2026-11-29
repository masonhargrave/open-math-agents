"""Exact dual certificate for the charged support in the high-only-31 calculation."""
import json
from fractions import Fraction
from math import isqrt, prod
from pathlib import Path

HERE = Path(__file__).resolve().parent
FORBIDDEN = [5, 7, 13, 17, 19, 103, 617, 398581, 23, 43]
PARAMETERS = [(47, 173, 6, 298), (53, 191, 4, 54), (61, 281, 7, 118)]


def v3(n):
    e = 0
    while n % 3 == 0:
        e += 1
        n //= 3
    return e


def weight(q):
    return Fraction(q + 1, q)


def check(p, boundary, budget, d, reference):
    multiplier = weight(boundary)
    # For q>=boundary with positive cost, w(q)<=multiplier^cost(q).
    # The few eligible smaller q determine every positive excess.
    excesses = {}
    for q in range(p + 1, boundary):
        if any(q % s == 0 for s in range(2, isqrt(q) + 1)):
            continue
        if q % 3 != 2 or any((q + 1) % s == 0 for s in FORBIDDEN):
            continue
        excess = weight(q) / multiplier ** v3(q + 1)
        if excess > 1:
            excesses[q] = excess
    bound = multiplier ** budget * prod(excesses.values())
    assert bound == Fraction(reference["charged_upper"])
    seed_floor = 260_000_000_000_000
    base = Fraction(2237301, 2097152) * Fraction(2**64, 2**64 + 1) / weight(p)
    zero_lower = base / (weight(seed_floor) * bound)
    assert zero_lower == Fraction(reference["zero_lower"])
    assert zero_lower > Fraction(d + 1, d)
    return {
        "least_prime": p, "charged_budget": budget,
        "multiplier": str(multiplier), "check_small_q_strictly_below": boundary,
        "positive_excess_primes": list(excesses),
        "product_of_excesses": str(prod(excesses.values())),
        "charged_upper": str(bound), "zero_lower": str(zero_lower),
        "gap_denominator": d,
    }


if __name__ == "__main__":
    original = json.loads((HERE / "high31-zero-candidate.json").read_text())
    cases = {case["p"]: case for case in original["cases"]}
    print(json.dumps([check(*args, cases[args[0]]) for args in PARAMETERS], indent=2))
