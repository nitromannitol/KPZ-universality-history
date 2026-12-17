"""Finite checks for equal scores, additive representations and scalar intervals.

These tests cover the finite identities used in Sections 7, 8 and 11.
They do not check a probability estimate for the infinite system.
"""
from itertools import product
from fractions import Fraction as Q


def check_ranks(m, n, a):
    """Recover cumulative sums of a nonnegative array by additive matrices."""
    rows = [a[i*n:(i+1)*n] for i in range(m)]
    levels = {}
    for i in range(m):
        for j in range(n):
            if rows[i][j]:
                levels[i, j] = 1 + max([0] + [level for (r, s), level in levels.items()
                                              if r < i and s < j])
    for x in range(m+1):
        for y in range(n+1):
            target = sum(z for r in rows[:x] for z in r[:y])
            values = [0]
            for k in range(1, 1+max(levels.values(), default=0)):
                pts = [(i, j) for (i, j), level in levels.items() if level == k]
                d = sum(rows[i][j]*((i < x)+(j < y)-1) for i, j in pts)
                values.append(values[-1]+d)
            assert max(values) == target


def check_parents(heights):
    """Two special children at 0,1 share the parents 0,1."""
    h = dict(zip(range(-2, 4), heights))
    candidates = {}
    for x in range(-2, 4):
        parents = (x, x+1) if x <= 0 else (x-1, x)
        candidates[x] = tuple(j for j in parents if h[j] == max(h[i] for i in parents))
    assert max(candidates[0]) == max(candidates[1])
    for i in range(-2, 3):
        assert all(x <= max(candidates[i+1]) for x in candidates[i])


def check_gap(mix, prices):
    """Test cross trials on a two-terminal Monge kernel with integer entries."""
    a, b, c = mix
    first, second = [a+b+c, b+c, c, 0], [0]*4
    def winner(scores):
        return max((p+x, i) for i, (p, x) in enumerate(zip(prices, scores)))
    y1, x1 = winner(first)
    y2, x2 = winner(second)
    assert x1 <= x2
    if x1 != x2:
        assert first[x2] < y1-y2 <= first[x1]


def check_thinning(h, point_masses):
    """Each of four half-open integer intervals carries mass h."""
    p = list(map(Q, point_masses))
    for i in range(0, 4*h, h):
        total = sum(p[i:i+h])
        if not total:
            return False
        p[i:i+h] = [x*h/total for x in p[i:i+h]]
    for i in range(4*h):
        for j in range(i, 4*h):
            assert abs(sum(p[i+1:j+1])-(j-i)) <= 2*h
    return True


def main():
    r = p = g = t = 0
    for data in product(range(3), repeat=9):
        check_ranks(3, 3, data)
        r += 1
    for heights in product(range(3), repeat=6):
        check_parents(heights)
        p += 1
    for mix in product(range(3), repeat=3):
        for prices in product(range(-2, 3), repeat=4):
            check_gap(mix, prices)
            g += 1
    for point_masses in product(range(3), repeat=8):
        t += check_thinning(2, point_masses)
    print(f"{r} nonnegative arrays, {p} height lists, {g} terminal tests, {t} atomic laws passed")


if __name__ == "__main__":
    main()
