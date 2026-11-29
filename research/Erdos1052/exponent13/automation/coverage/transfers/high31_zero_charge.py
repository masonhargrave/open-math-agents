"""Exact arithmetic on the high 31-present, 23-absent, 43-absent support.

The project normalization, successor exclusions and charge/membership of the large
seed are mathematical inputs. Their composition with these computations awaits
end-to-end Lean verification. Run with python3 and compare stdout to the JSON.
"""
import json
from fractions import Fraction
from math import isqrt

CUTOFF = 1000
SEED_FLOOR = 260_000_000_000_000
FORBIDDEN_SUCCESSOR_FACTORS = [5, 7, 13, 17, 19, 103, 617, 398581, 23, 43]


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def charge(prime):
    """Return the multiplicity of 3 in prime + 1."""
    n = prime + 1
    exponent = 0
    while n % 3 == 0:
        exponent += 1
        n //= 3
    return exponent


def check_case(p):
    remaining = 7 - charge(p)
    small = [
        q for q in range(p + 1, CUTOFF)
        if is_prime(q) and q % 3 == 2
        and all((q + 1) % s for s in FORBIDDEN_SUCCESSOR_FACTORS)
    ]
    # best[i] permits all subsets with total charge at most i. The decreasing
    # index ensures each simple prime is used only once.
    best = [(Fraction(1), []) for _ in range(remaining + 1)]
    for q in small:
        cost = charge(q)
        for i in range(remaining, cost - 1, -1):
            product, members = best[i - cost]
            candidate = product * Fraction(q + 1, q)
            if candidate > best[i][0]:
                best[i] = candidate, members + [q]

    # Use the actual small-prime charge as index i. At most remaining-i larger
    # charged primes can occur; their individual factors are at most 1001/1000.
    tail_factor = Fraction(CUTOFF + 1, CUTOFF)
    charged_upper, members, index = max(
        (mass * tail_factor ** (remaining - i), members, i)
        for i, (mass, members) in enumerate(best)
    )

    whole_lower = Fraction(2237301, 2097152) * Fraction(2**64, 2**64 + 1) * Fraction(p, p + 1)
    zero_lower = whole_lower / (Fraction(SEED_FLOOR + 1, SEED_FLOOR) * charged_upper)
    assert zero_lower > 1
    d = int(1 // (zero_lower - 1)) + 1
    assert zero_lower > Fraction(d + 1, d)
    return {
        "p": p, "additional_charged_budget": remaining, "small_candidates": small,
        "maximizing_small": members, "index_at_max": index, "charged_upper": str(charged_upper),
        "whole_lower": str(whole_lower), "zero_lower": str(zero_lower), "d": d,
        "zero_min_at_most": f"{d + 1}*k-2", "uniform_zero_cardinality_ceiling": None,
    }


if __name__ == "__main__":
    results = {
        "T": CUTOFF, "large_seed_floor": SEED_FLOOR,
        "prime_successor_exclusions": FORBIDDEN_SUCCESSOR_FACTORS,
        "cases": [check_case(p) for p in [47, 53, 61]],
    }
    print(json.dumps(results, indent=2))
