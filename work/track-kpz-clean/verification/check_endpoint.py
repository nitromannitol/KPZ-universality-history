"""Finite arithmetic checks of (E4). No model assumptions are tested here.

A periodic increment sequence is sampled from a uniform random origin.
The source is defined to be the discrepancy from translation. Exact
quadrature by polynomial coefficients keeps the two evaluations independent.
"""
from fractions import Fraction as F
from itertools import accumulate
from random import Random

generator = Random(99613)


def average(values):
    values = list(values)
    return sum(values, F(0)) / len(values)


def derivative_integrals(x, h, p):
    # Integrals f'(x+th) and t f''(x+th) for f(x)=x^p.
    from math import comb
    d1 = sum(F(p*comb(p-1, k), k+1) * x**(p-1-k) * h**k
             for k in range(p))
    d2 = sum(F(p*(p-1)*comb(p-2, k), k+2) * x**(p-2-k) * h**k
             for k in range(p-1))
    return d1, d2


def check(pattern, observations, j, weights, p):
    root = 6
    mean = average(pattern)
    h = mean / root
    assert sum(weights) == 0 and observations[-1] <= j
    differences = []
    for origin in range(len(pattern)):
        def step(i):
            return F(pattern[(i+origin) % len(pattern)])

        row = dict(zip(range(-36, 37), accumulate(
            (step(i) for i in range(-36, 36)), initial=F(0))))

        def dot(values):
            return sum(c*v for c, v in zip(weights, values)) / root

        def centered(t):
            return row[t] - mean*t

        # f(z)=(weights dot z)^p. Use the active edge of the shifted profile.
        begin = dot([centered(i) for i in observations]+[centered(j)])
        end = dot([centered(i) for i in observations]+[centered(j+1)])
        before = dot([row[i-1]-mean*i for i in observations]+[centered(j)])
        w = weights[-1]
        lhs = end**p - begin**p
        moved = derivative_integrals(begin, w*step(j)/root, p)[0]
        source = w * (step(j)*moved - mean*p*before**(p-1))/root
        correction = (h*w)**2 * derivative_integrals(end, w*h, p)[1]
        differences.append(lhs-source-correction)
    assert average(differences) == 0, (pattern, observations, j, weights, p)


def main():
    count = 0
    for pattern in ([-4,-1,2,-3], [-1,1], [1,0,2,0], [3], [-6], [0],
                    [generator.randrange(-9,8) for _ in range(17)]):
        for j in (-30,-1,0,1,35):
            for repeated in (True, False):
                for p in range(2, 8):
                    obs = sorted(generator.sample(range(-35,j), 3))
                    if repeated:
                        obs.append(j)
                    coeff = [generator.choice((-3,-1,1,2)) for _ in obs]
                    if sum(coeff) == 0:
                        coeff[0] += 1
                    check(pattern, obs, j, coeff+[-sum(coeff)], p)
                    count += 1
    print(f"{count} exact finite checks passed")


if __name__ == "__main__":
    main()
