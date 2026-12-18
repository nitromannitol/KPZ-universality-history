"""Exact local checks of (EI2), (EI6), (EI7) and conditional (EI3)."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, product

words = ('0011', '0101', '0110', '1001', '1010', '1100')
weights = (32, 19, 5, 5, 7, 2)
base = (32, 16, 8, 8, 4, 2)
power = Q(101, 100)


def prefix(w, i):
    return w[:i].count('1')


def local():
    checks = 0
    residuals = []
    for i in range(5):
        for j in range(3):
            assert sum(x-y for w, x, y in zip(words, weights, base) if prefix(w, i) == j) == 0
    for a, u, b in combinations(range(5), 3):
        s = (power**u-power**a)/(power**b-power**a)
        line, exponential = defaultdict(int), defaultdict(Q)
        for w, p in zip(words, weights):
            f, g, h = (prefix(w, j) for j in (a, u, b))
            if h-f not in (0, b-a):
                line[f, h] += p*((u-a)*(h-f)-(b-a)*(g-f))
            exponential[f, h] += p*((1-s)*power**f+s*power**h-power**g)
        for k, v in exponential.items():
            assert v > 0 if k in line else v == 0
            checks += 1
        residuals.append(tuple(line[k] for k in sorted(line)))
    assert residuals == [(12,), (41, 1), (84,), (40, 8), (120,), (84,), (13, 5),
                         (40, 8), (41, 1), (12,)]
    return checks


def zero_range():
    checks = 0
    for M in range(2, 21):
        # g(j) = j/(1+j), a_{j+1}/a_j = j/(j+2).
        theta = Q(M, M+2)
        for a, v, b in combinations(range(M+1), 3):
            u, n = v-a, b-a
            p = Q(u*(b+1), n*(v+1))
            s = (theta**(-u)-1)/(theta**(-n)-1)
            assert p >= (1-theta**u)/(1-theta**n)
            gap = 1-s+s*theta**(1-n)-theta**(-u)*(1-p+p*theta)
            assert gap == theta**(-u)*(1-theta)*(p-(1-theta**u)/(1-theta**n))
            assert gap >= 0
            checks += 1
    return checks


def evolve(row, marks):
    return tuple(x+prefix(w, y-x) for x, y, w in zip(row, row[1:], marks))


def conditional():
    pairs = (((0, 0, 0, 0), (-6, -2, 2, 6)),
             ((0, 1, 3, 4), (-3, 0, 4, 7)),
             ((0, 0, 1, 2), (-4, -2, 2, 5)))
    checks = 0
    for a, b in pairs:
        h = tuple(map(max, a, b))
        law = {((), a, b, h): 1}
        for length in (3, 2, 1):
            new = defaultdict(int)
            for (history, f, g, h), mass in law.items():
                for ids in product(range(6), repeat=length):
                    marks = tuple(words[i] for i in ids)
                    p = mass
                    for i in ids:
                        p *= weights[i]
                    x, y, z = (evolve(row, marks) for row in (f, g, h))
                    new[history+((x, y),), x, y, z] += p
            grouped = defaultdict(Q)
            for (history, f, g, h), mass in new.items():
                for i, (x, y, z) in enumerate(zip(f, g, h)):
                    assert z >= max(x, y)
                    grouped[history, i] += mass*(power**x+power**y-power**z)
            assert min(grouped.values()) >= 0
            checks += len(grouped)
            law = new
            assert sum(law.values()) == 70**sum(range(length, 4))
    return checks


if __name__ == '__main__':
    print('Checked', local(), 'local events,', zero_range(), 'rate comparisons and',
          conditional(), 'conditional expectations.')
