"""Exact finite tests for the conditional expectation inequalities in pairs.tex.

These enumerations check selected finite laws only. They are not proofs of
the estimates for arbitrary inputs. We exponentiate the logarithmic case.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product

LAW = ((1, 16), (16, 1), (9, 9))
LAGS = (Fraction(1, 5), Fraction(1), Fraction(7))


def profile_check(op):
    # Two steps with the payment on arrival, testing each one-site box.
    # Missing values have mass zero. Initial and terminal prices are fixed.
    start = {0: 1, 1: 3, 2: 2}
    sites = ((1, 1), (1, 2), (1, 3), (2, 2), (2, 3))
    terminal = {2: 2, 3: 5}
    gains = defaultdict(list)
    for draw in product(LAW, repeat=len(sites)):
        data = dict(zip(sites, draw))
        h = {0: start, 1: {}, 2: {}}
        backward = {2: terminal}
        for (t, x), pair in data.items():
            h[t][x] = op(h[t - 1].get(x, 0) * pair[0],
                         h[t - 1].get(x - 1, 0) * pair[1])
        for t in (1, 0):
            backward[t] = {}
            for x in h[t]:
                terms = [backward[t + 1][x + i] * data[t + 1, x + i][i]
                         for i in (0, 1) if x + i in backward[t + 1]]
                backward[t][x] = op(*terms) if len(terms) == 2 else terms[0]
        total = op(terminal[2] * h[2][2], terminal[3] * h[2][3])
        for t, x in sites:
            for i in range(2):
                if x - i not in h[t - 1]:
                    continue
                # A single entrance and exit. The conditional quantile of
                # the restricted update is one of 1, 9 and 16 times input.
                def value(pair):
                    return op(h[t - 1].get(x, 0) * pair[0],
                              h[t - 1].get(x - 1, 0) * pair[1])
                rank = [value(pair) for pair in LAW]
                j = sum(v < h[t][x] for v in rank)
                size = rank.count(h[t][x])
                # Average over any randomized tie break of the quantile.
                prob = Fraction(sum(k >= 1 for k in range(j, j + size)), size)
                density = Fraction(3, 2) * prob
                passing = h[t - 1][x - i] * data[t, x][i] * backward[t][x]
                r = h[t][x] * backward[t][x]
                improved = total
                if data[t, x][i] == 1:
                    if op == max and total == passing:
                        improved = 9 * total
                    if op != max and 3 * passing >= r:
                        improved = total + 2 * r
                gains[t, x, i].append((total, improved, density))
    count = 0
    for rows in gains.values():
        assert sum(w for _, _, w in rows) == len(rows)
        tails = defaultdict(Fraction)
        for v, u, w in rows:
            tails[v] += w
            tails[u] -= 1
        balance = Fraction(0)
        for k in sorted(tails, reverse=True):
            balance += tails[k]
            assert balance >= 0, (k, balance)
            count += 1
    return count


def comparison_check():
    # Maxima, outgoing pairs. Two layers. A lag is a multiplier for B.
    # Test arbitrary continuation offers on both labels at all exits.
    laws = (((1, 5), (5, 1)), ((2, 8), (9, 1), (4, 5)))
    checks, signs = 0, set()
    for law in laws:
        samples = []
        for p, q, r, s, t in product(law, repeat=5):
            a = (p[0] * r[0], max(p[0] * r[1], p[1] * s[0]), p[1] * s[1], 0)
            b = (0, q[0] * s[0], max(q[0] * s[1], q[1] * t[0]), q[1] * t[1])
            samples.append((a, b))
        n = len(samples)
        for lag, ha, hb in product(LAGS, ((2, 4, 1, 3), (1, 3, 6, 2)),
                                    ((4, 1, 1, 1), (3, 2, 8, 1))):
            tests = []
            for x, y in samples:
                y = tuple(lag * v for v in y)
                a = [v * d for v, d in zip(x, ha)]
                b = [v * d for v, d in zip(y, hb)]
                fa = max(v for k, v in enumerate(a) if x[k] >= y[k])
                fb = max(v for k, v in enumerate(b) if x[k] < y[k])
                tests.append((max(a), max(b), fa, fb))
            for threshold in sorted({z for row in tests for z in row}):
                a, b, both, fi, fu = 0, 0, 0, 0, 0
                for x, y, l, r in tests:
                    a += x > threshold
                    b += y > threshold
                    both += min(x, y) > threshold
                    fi += min(l, r) > threshold
                    fu += max(l, r) > threshold
                assert fi * n <= a * b
                assert fu * n <= n * n - (n - a) * (n - b)
                cov = both * n - a * b
                signs.add((cov > 0) - (cov < 0))
                raw = (a + b - both - fu) * n
                weight = raw - min(raw, max(-cov, 0)) + min((both - fi) * n, max(cov, 0))
                assert weight == n * n - (n - a) * (n - b) - fu * n
                checks += 1
    return checks, sorted(signs)


def add(x, y):
    return x + y


if __name__ == "__main__":
    print("Profile tail comparisons", profile_check(max), profile_check(add))
    print("Two groups, counts and covariance signs", comparison_check())

