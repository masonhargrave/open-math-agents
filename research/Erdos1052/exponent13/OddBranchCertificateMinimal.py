"""Exact finite support search for the odd, no-23/no-31 branch at v3(n)=13.

Inputs from the previously checked Lean results: r <= 220199 for each prime
r == 2 mod 3 in the support; the residual balance after removing CORE; and
11,43,47,53,71 are mandatory. The already published lower bound a >= 262
allows us to use the weaker a >= 128 here.

Remaining cases pass to the singleton-root split, using the project's merged
lemma excluding 49 and Lean-checked results that exponent primes are 1 mod 3 and
each such prime yields a 19 mod 24 singleton root. Every branch must close. Run with Python 3 and SymPy. No floating-point
comparison enters the proof. This is an external computational certificate.
"""
from fractions import Fraction
from functools import lru_cache
from math import prod
from sympy import factorint, isprime, nextprime, primerange

ONE = Fraction(1)
CORE = {5, 7, 13, 17, 19, 103, 617, 398581}
FORBIDDEN = CORE | {2, 3, 23, 31}
MANDATORY = {11, 43, 47, 53, 71}
CHARGED_LIMIT = 220199


@lru_cache(None)
def successor_factors(p):
    return {int(q): e for q, e in factorint(p + 1).items()}


def fixed_closure(r):
    """Compute all successors, verifying the eight available 3-adic charges."""
    fixed = MANDATORY | ({r} if r else set())
    queue = list(fixed)
    source_of = {}
    charges = 0
    while queue:
        p = queue.pop()
        if p in FORBIDDEN:
            return None
        factors = successor_factors(p)
        charges += factors.get(3, 0)
        if charges > 8:
            return None
        for q, exponent in factors.items():
            if q <= 3:
                continue
            if exponent > 1 or q in source_of:
                return None
            source_of[q] = p
            if q not in fixed:
                fixed.add(q)
                queue.append(q)
    return fixed, source_of


def enumerate_support(fixed, used, cutoff):
    """Find every eligible small prime by increasing successor closure.

    A nonfixed prime is 1 mod 3. Its shift is a power of two times a
    squarefree product of already permitted smaller odd primes. Iterate to
    a fixed point, allowing each as-yet-unused child in such a product once.
    """
    closure, sources, children, parents = {}, {}, {}, {}

    @lru_cache(None)
    def primality(p):
        return isprime(p)

    def insert(p, kids):
        if p in FORBIDDEN or p in closure:
            return False
        if p not in fixed and (p % 3 != 1 or used.intersection(kids)):
            return False
        if any(q not in closure for q in kids):
            return False
        descendants = {p}
        supplied = {}
        for q in kids:
            for c, source in [(q, p), *sources[q].items()]:
                if c in supplied and supplied[c] != source:
                    return False
                supplied[c] = source
            descendants.update(closure[q])
        closure[p], sources[p], children[p] = descendants, supplied, kids
        for q in kids:
            parents.setdefault(q, []).append(p)
        return True

    for p in sorted(fixed):
        assert insert(p, {q for q in successor_factors(p) if q > 3})

    def extend():
        eligible = sorted(closure.keys() - used)

        def visit(start, odd_part, kids):
            nadded = 0
            shifted = 2 * odd_part
            while shifted <= cutoff + 1:
                p = shifted - 1
                if p not in closure and p % 3 == 1 and primality(p):
                    nadded += insert(p, kids)
                shifted *= 2
            for i in range(start, len(eligible)):
                q = eligible[i]
                if odd_part * q * 2 > cutoff + 1:
                    break
                nadded += visit(i + 1, odd_part * q, kids | {q})
            return nadded

        return visit(0, 1, set())

    while extend():
        pass
    return closure, sources, children, parents


def excludes(r, cutoff, reserved=None, restore=ONE, seed=None, inventory=None):
    """Test all compatible support choices below cutoff.

    An optional reserved child has a unique incoming source already removed;
    restore must then upper-bound the contribution of the removed primes.
    """
    fixed, base_sources = fixed_closure(r)
    if reserved in base_sources:
        return True, 0, 0
    known_sources = base_sources.copy()
    if reserved is not None:
        known_sources[reserved] = 0
    used = set(known_sources)
    if inventory is None:
        inventory = enumerate_support(fixed, used, cutoff)
    closure, sources, children, parents = inventory
    if seed is not None:
        if seed not in closure or seed in base_sources:
            return True, len(closure), 0
        assert seed not in sources[seed]
        fixed |= closure[seed]
        known_sources.update(sources[seed])
        known_sources[seed] = 0
    candidates = sorted(closure)
    decisions = [p for p in candidates if p not in fixed]

    # Every large leaf is Mersenne. Its exponent must be a prime greater
    # than or equal to the bit length of cutoff+1. Bound the geometric sum
    # of all remaining 2^(1-k) by including every odd exponent from K on.
    k = int(nextprime((cutoff + 1).bit_length() - 1))
    while k < 53 and not isprime(2**k - 1):
        k = int(nextprime(k))
    leaf_tail = ONE / (1 - Fraction(4, 3) * Fraction(2, 2**k))
    seed_factor = 1 + Fraction(1, 2**128)

    def compatible(p, excluded, incoming):
        return closure[p].isdisjoint(excluded) and all(
            child not in incoming or incoming[child] == source
            for child, source in sources[p].items()
        )

    def can_reach_two(included, excluded, incoming):
        mass = Fraction(2**15, 3**9) * prod(Fraction(p + 1, p) for p in included)
        if mass >= 2:
            return False
        possible = [
            p for p in candidates
            if p not in included and compatible(p, excluded, incoming)
        ]
        weight = {}

        def best_parent(c):
            # A parent p > cutoff satisfies p = 2*k*c - 1 and p = 1 mod 3.
            stride = 2 * c
            k = (cutoff + 1) // stride + 1
            while k * c % 3 != 1:
                k += 1
            large = stride * k - 1
            tail = Fraction(large + 1, large - 1)
            return max([tail] + [weight[p] for p in parents.get(c, ()) if p in weight])

        for p in reversed(possible):
            weight[p] = Fraction(p + 1, p) * best_parent(p)
        # In each finite admissible support, choose one child for each
        # nonterminal outside included. Unique supply makes disjoint chains.
        # Chains end at an included available child or a pure Mersenne leaf.
        bound = mass * prod(weight[p] for p in possible if not children[p])
        bound *= prod(best_parent(c) for c in included - incoming.keys())
        return bound * leaf_tail * seed_factor * restore >= 2

    pending = [(0, fixed, set(), known_sources)]
    visited = 0
    while pending:
        i, included, excluded, incoming = pending.pop()
        visited += 1
        if not can_reach_two(included, excluded, incoming):
            continue
        while i < len(decisions):
            p = decisions[i]
            if p not in included and compatible(p, excluded, incoming):
                break
            i += 1
        if i == len(decisions):
            return False, len(candidates), visited
        pending.append((i + 1, included, excluded | {p}, incoming))
        pending.append((i + 1, included | closure[p], excluded, incoming | sources[p]))
    return True, len(candidates), visited


def main():
    options = [0] + [
        int(r) for r in primerange(5, CHARGED_LIMIT + 1)
        if r % 3 == 2 and r not in MANDATORY and fixed_closure(int(r)) is not None
    ]
    assert len(options) == 55
    for cutoff in (10**8, 10**14):
        unresolved = []
        for r in options:
            closed, candidates, nodes = excludes(r, cutoff)
            print(f"r={r} cutoff={cutoff} possible={candidates} nodes={nodes} excluded={closed}", flush=True)
            if not closed:
                unresolved.append(r)
        print(f"Remaining at cutoff {cutoff}: {unresolved}", flush=True)
        options = unresolved
        if not options:
            break

    # The previous case split may leave supports whose masses straddle 2.
    # The merged lemma k_d49 excludes 49|a. The only prime <=7 congruent
    # to 1 mod 3 is 7. Thus a contains a prime t>7: otherwise
    # the kernel-checked prime-residue result and oddness would leave a=1
    # or a=7, contrary to a>=262. The singleton layer gives a prime seed
    # q == 19 mod 24 with q | 2^t+1. It supplies a charged s|(q+1)/4.
    # The already fixed supplies and q!=43 leave only 47,53,71,r.
    cutoff = 10**14
    for r in options:
        fixed, given = fixed_closure(r)
        inventory = enumerate_support(fixed, set(given), cutoff)
        roots = []
        for q in sorted(inventory[0]):
            if q % 24 != 19:
                continue
            # ord_q(4)=t for any permitted t, in particular t|(q-1).
            for t in sorted(factorint(q - 1)):
                if t > 7 and t % 3 == 1 and pow(2, int(t), q) == q - 1:
                    roots.append((q, int(t)))
        print(f"Candidate singleton seeds with q <= {cutoff}: {len(roots)}", flush=True)
        for q, t in roots:
            result = excludes(r, cutoff, seed=q, inventory=inventory)
            print(f"Small root q={q} t={t} excluded={result[0]} nodes={result[2]}", flush=True)
            assert result[0]
        for child in sorted(({47, 53, 71, r} - {0})):
            # If q>cutoff, remove q from the support. No remaining p+1
            # is divisible by q (it is a seed) or by child (q supplies it).
            # Restore only (q+1)/q, bounded by 1+1/cutoff. For r=0 there
            # is no optional child. Every prescribed finite node is <cutoff.
            result = excludes(r, cutoff, reserved=child, restore=1 + Fraction(1, cutoff))
            print(f"Large root supplying {child} excluded={result[0]} nodes={result[2]}", flush=True)
            assert result[0]
    print("No admissible odd exponent in the branch lacking both 23 and 31.", flush=True)


if __name__ == '__main__':
    main()
