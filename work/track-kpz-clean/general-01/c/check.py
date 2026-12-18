"""Numerical sanity check of the two scalar inequalities, in rational arithmetic."""
from fractions import Fraction as F
from itertools import product


def propagate(masses, matrix):
    return tuple(sum(m * a for m, a in zip(masses, col)) for col in zip(*matrix))


def assign(masses, set_b, matrix):
    total = propagate(masses, matrix)
    b = propagate(tuple(m if j in set_b else 0 for j, m in enumerate(masses)), matrix)
    ratios = tuple(F(w, c) if c else F(0) for c, w in zip(total, b))
    endpoints = sorted(set((0, 1, *ratios)))
    for low, high in zip(endpoints, endpoints[1:]):
        yield F(high - low), total, tuple(j for j, r in enumerate(ratios) if low < r)


def scalar(masses, f):
    return sum(m * v for m, v in zip(masses, f))


def independent_and_colored(start, f, k):
    # Each row is either (4,1) or (1,4). No order or row association is used.
    matrices = list(product(((4, 1), (1, 4)), repeat=2))
    mass = F(1, len(matrices)**2)
    ind_a, ind_b, colored = [], [], []
    for one, two in product(matrices, repeat=2):
        a = propagate(propagate((start[0], 0), one), two)
        b = propagate(propagate((0, start[1]), one), two)
        ind_a.append(scalar(a, f))
        ind_b.append(scalar(b, k))
        mean_b = [F(0)] * 2
        for p, m, j in assign(start, (1,), one):
            for q, w, l in assign(m, j, two):
                colored_a = tuple(0 if i in l else v for i, v in enumerate(w))
                colored_b = tuple(v if i in l else 0 for i, v in enumerate(w))
                for i in range(2):
                    mean_b[i] += p * q * colored_b[i]
                colored.append((mass*p*q, scalar(colored_a, f), scalar(colored_b, k)))
        assert tuple(mean_b) == b
    return [(mass*mass, a, b) for a in ind_a for b in ind_b], colored


def clipped_means(law, t):
    union = intersection = F(0)
    for p, a, b in law:
        union += p * min(1, F(a+b, t))
        intersection += p * min(1, F(a, t)) * min(1, F(b, t))
    return union, intersection


cases = 0
for start, f, k in product(((1, 1), (1, 2), (3, 1)), ((2, 0), (0, 1), (1, 2)), ((2, 1), (0, 3))):
    ind, colored = independent_and_colored(start, f, k)
    for threshold in range(5, 155, 5):
        us, is_ = clipped_means(ind, threshold)
        uc, ic = clipped_means(colored, threshold)
        assert us >= uc and is_ >= ic
        cases += 1
print(f"{cases} parameter choices passed both inequalities and the exit marginal check.")
