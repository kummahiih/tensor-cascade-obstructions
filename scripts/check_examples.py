#!/usr/bin/env python3
"""Independent exact-arithmetic diagnostics. No external dependencies.

Run with python3 scripts/check_examples.py. The tableau count below is a
count of survivors of the specified pattern tests, not a realizability test.
"""
from argparse import ArgumentParser
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import gcd, prod


def check(condition, *details):
    if not condition:
        raise AssertionError(details)


def exchange(odds, order, state, i):
    """Apply the forced exchange to the actual registers at i,i+1."""
    j = i + 1
    a, b = odds[order[i]], odds[order[j]]
    new_state = list(state)
    new_state[i] = state[j] + Q(a, b) * (state[i] - state[j])
    new_order = list(order)
    new_order[i], new_order[j] = order[j], order[i]
    return tuple(new_order), tuple(new_state)


START, END = (0, 1, 2), (2, 1, 0)
WORDS = ((0, 1, 0), (1, 0, 1))
PRIMES = (2, 3, 5, 7, 11)


def hexagon(odds, source, target, u, v):
    """Evaluate the two words, then test all 12 directed edges, including returns."""
    x, y, z = source
    r, s, t = target
    check(z == t)
    states = {
        START: source, END: target,
        (1, 0, 2): (u, y, z), (1, 2, 0): (u, s, z),
        (0, 2, 1): (x, v, z), (2, 0, 1): (r, v, z),
    }
    for order, state in states.items():
        for i in range(2):
            after, next_state = exchange(odds, order, state, i)
            check(next_state == states[after], odds, order, i, next_state)
    supports = []
    for word in WORDS:
        order, state = START, source
        support = set(PRIMES)
        for i in word:
            order, state = exchange(odds, order, state, i)
            support = {p for p in support if all(x.denominator % p for x in state)}
        check(order == END and state == target)
        supports.append(support)
    return states, supports


def reachable(odds, states, tests):
    """Reachability with simultaneous prime tests, allowing arbitrary detours."""
    seen, todo = {START}, [START]
    while todo:
        here = todo.pop()
        for i in range(2):
            there, state = exchange(odds, here, states[here], i)
            if there not in seen and all(x.denominator % p for p in tests for x in state):
                seen.add(there)
                todo.append(there)
    return END in seen


def check_covers():
    universe = set(PRIMES)
    tests = [set(subset) for k in range(len(PRIMES) + 1) for subset in combinations(PRIMES, k)]
    count = 0
    for membership in product((1, 2, 3), repeat=len(PRIMES)):
        f, g = ({p for p, mask in zip(PRIMES, membership) if mask & side} for side in (1, 2))
        a, b = prod(universe - g), prod(universe - f)
        check(gcd(a, b) == 1)
        k = 1 + a * b
        odds = (a, b, k * a)
        u, v = 1 + a * a + Q(a, b), Q(b, a)
        check((u.denominator, v.denominator) == (b, a))
        states, supports = hexagon(odds, (2 * k - b * b, k, 0), (2, 1, 0), u, v)
        check(supports == [f, g], f, g, supports)
        for subset in tests:
            check(reachable(odds, states, subset) == (subset <= f or subset <= g), odds, subset)
        count += 1
    check(count == 243)
    print(f"Ordered covers on {PRIMES}: {count} checked, {count * len(tests)} joint tests.")


def check_obstruction():
    odds, source, target = (2, 3, 10), (9, 5, 0), (3, 1, 0)
    states, supports = hexagon(odds, source, target, Q(23, 3), Q(3, 2))
    check(supports == [set(PRIMES) - {3}, set(PRIMES) - {2}])
    check(not reachable(odds, states, {2, 3}))
    total = [0, 0, 0]
    for word, scalar in zip(WORDS, (3, -2)):
        order, state = START, tuple(scalar * x for x in source)
        for i in word:
            order, state = exchange(odds, order, state, i)
            check(all(x.denominator == 1 for x in state))
        check(order == END and state == tuple(scalar * x for x in target))
        total = [x + y for x, y in zip(total, state)]
    check(tuple(total) == target)
    print("Odds (2, 3, 10): both first guards fail, signed words (3, -2) recombine.")


TABLE = (1, 2, 5, 7, 3, 4, 6, 8, 9, 11, 13, 14, 10, 12, 15, 16)
AXIS = range(4)
SCORES = (
    ((0, 8, 10), (0, 3, 6, 7)),
    ((0, 2, 10), (0, 1, 4, 7)),
    ((0, 1, 8, 11), (0, 4, 6)),
    ((0, 3, 10, 11), (0, 2, 6)),
)
CYCLE = (((0, 1), (1, 0)), ((1, 2), (0, 3)), ((2, 3), (3, 2)), ((3, 0), (2, 1)))


def check_deletions():
    for axis in (0, 1):
        for endpoint in (0, 1):
            check(sorted(edge[endpoint][axis] for edge in CYCLE) == list(AXIS))
    check(all(TABLE[4 * i + j] < TABLE[4 * k + m] for (i, j), (k, m) in CYCLE))
    sums = {}
    for axis, delete in product((0, 1), AXIS):
        group = 2 * axis + delete // 2
        scores = SCORES[group]
        axes = [[i for i in AXIS if side != axis or i != delete] for side in (0, 1)]
        for levels, vector in zip(axes, scores):
            check(len(levels) == len(vector) and min(vector) >= 0)
            check(all(x < y for x, y in zip(vector, vector[1:])))
        rows, cols = (dict(zip(levels, vector)) for levels, vector in zip(axes, scores))
        pairs = [(TABLE[4 * i + j], rows[i] + cols[j]) for i, j in product(rows, cols)]
        check(all((r <= s) == (x <= y) for r, x in pairs for s, y in pairs))
        values = [x for _, x in sorted(pairs)]
        check(values == sums.setdefault(group, values))
    print("Tensor: balanced four-arrow cycle and eight deletion witnesses checked.")
    for group, values in sums.items():
        print(f"  Score row {group + 1}: {', '.join(map(str, values))}")


# Zero-based positions from Obstructions/Patterns.lean. Both orientations of
# each strict inequality cycle and both choices of axis order are tested.
T3 = (((0, 1), (1, 0)), ((1, 2), (2, 1)), ((2, 0), (0, 2)))
T41 = (((0, 1), (1, 0)), ((1, 3), (2, 2)), ((1, 2), (0, 3)), ((2, 0), (1, 1)))
T42 = (((0, 2), (1, 0)), ((1, 3), (2, 1)), ((1, 1), (0, 3)), ((2, 0), (1, 2)))


def patterns():
    for transpose, reverse in product((False, True), repeat=2):
        for rows in combinations(AXIS, 3):
            for pattern in (T3, T41, T42):
                for cols in combinations(AXIS, 3 if pattern == T3 else 4):
                    def index(cell):
                        i, j = rows[cell[0]], cols[cell[1]]
                        return 4 * j + i if transpose else 4 * i + j
                    yield tuple(sorted((index(edge[reverse]), index(edge[not reverse]))
                                       for edge in pattern))


def tableaux():
    """Grow standard Young tableaux by extending a prefix of each row."""
    table, lengths = [0] * 16, [0] * 4

    def fill(rank):
        if rank > 16:
            yield tuple(table)
            return
        for row, col in enumerate(lengths):
            if col < 4 and (row == 0 or col < lengths[row - 1]):
                table[4 * row + col] = rank
                lengths[row] += 1
                yield from fill(rank + 1)
                lengths[row] -= 1

    yield from fill(1)


TRANSVERSALS = tuple(tuple(4 * i + j for i, j in enumerate(perm))
                     for perm in permutations(AXIS))
DISJOINT = tuple((i, j) for i, x in enumerate(TRANSVERSALS) for j, y in enumerate(TRANSVERSALS)
                 if set(x).isdisjoint(y))


def transversal_certificate(table):
    """Match two disjoint transversals in increasing rank order.

    Each uses every row and column once. Strict dominance in sorted order
    gives four balanced comparisons. Failure to find such a witness leaves
    the realizability question unresolved.
    """
    ranks = [sorted(table[cell] for cell in x) for x in TRANSVERSALS]
    for i, j in DISJOINT:
        left, right = ranks[i], ranks[j]
        if (left[0] < right[0] and left[1] < right[1] and
                left[2] < right[2] and left[3] < right[3]):
            return True
    return False


def check_patterns(certificates):
    raw = list(patterns())
    tests = sorted(set(raw), key=lambda t: (len(t), t))
    check(len(raw) == 96)
    check(all(any(TABLE[i] >= TABLE[j] for i, j in pat) for pat in tests))
    print(f"Tensor: 0 matches in {len(raw)} oriented placements ({len(tests)} distinct tests).")
    total = passing = seen_table = hits = 0
    for table in tableaux():
        total += 1
        seen_table += table == TABLE
        if not any(all(table[i] < table[j] for i, j in pat) for pat in tests):
            passing += 1
            if certificates and transversal_certificate(table):
                hits += 1
    check(total == 24024 and seen_table == 1)
    print(f"Diagnostic only: {passing} of {total} standard 4x4 tableaux avoid these patterns.")
    if certificates:
        check(transversal_certificate(TABLE))
        print(f"Diagnostic only: {hits} survivors have a disjoint-transversal certificate.")
        print("No conclusion about realizability of the remaining tableaux.")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--certificates", action="store_true",
                        help="also seek balanced four-arrow certificates among pattern survivors")
    args = parser.parse_args()
    check_covers()
    check_obstruction()
    check_deletions()
    check_patterns(args.certificates)
