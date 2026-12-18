"""Finite checks of the particle and scale calculations. These cannot prove convergence."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from math import prod


def inversions(word):
    return sum(x * (1-y) for i, x in enumerate(word) for y in word[i+1:])


def prefixes(word):
    return [sum(word[:i]) for i in range(len(word)+1)]


def step(word, i, right):
    a, b = sorted(word[i:i+2], reverse=not right)
    return word[:i] + (a, b) + word[i+2:]


def count_words():
    n_words = n_prefixes = n_exchanges = 0
    for n in range(1, 9):
        words = list(product((0, 1), repeat=n))
        for theta in (F(1, 3), F(7, 8)):
            z, e = Counter(), Counter()
            for w in words:
                k = sum(w)
                mass = theta**inversions(w)
                z[k] += mass
                e[k] += mass*w[-1]
                for j in range(n+1):
                    l = min(sum(w[:j]), len(w[j:])-sum(w[j:]))
                    assert inversions(w) >= l*l
                for j in range(n-1):
                    if w[j:j+2] == (1, 0):
                        assert mass == theta * theta**inversions(step(w, j, True))
                        n_exchanges += 1
                n_words += 1
            for u in range(n+1):
                assert z[u] == prod((1-theta**(n-u+j))/(1-theta**j)
                                    for j in range(1, u+1))
                assert e[u]/z[u] == (1-theta**u)/(1-theta**n)
        if n > 6:
            continue
        for w, v in product(words, repeat=2):
            if sum(w) != sum(v) or not all(a <= b for a, b in zip(prefixes(w), prefixes(v))):
                continue
            for j in range(n-1):
                for right in (False, True):
                    f, g = step(w, j, right), step(v, j, right)
                    assert all(a <= b for a, b in zip(prefixes(f), prefixes(g)))
                    n_prefixes += 1
    return n_words, n_exchanges, n_prefixes


def zero_range():
    g = lambda i: F(i, i+1)
    n = 0
    # a_{j+1}/a_j = j/(j+2) <= 1 - 1/(2j)
    for M in range(1, 16):
        theta = 1-F(1, 2*M)
        for b in range(M):
            for d in range(1, M-b+1):
                for u in range(d+1):
                    p = (g(b+u)-g(b))/(g(b+d)-g(b))
                    for v in range(u+1):
                        # At a tied right prefix, u >= v.
                        assert p >= (1-theta**v)/(1-theta**d)
                        n += 1
    return n


def tree():
    def heights(increments):
        return tuple(prefixes(increments))

    def gradients(h):
        return tuple(b-a for a, b in zip(h, h[1:]))

    n = 0
    for size in range(1, 5):
        for cap in product(range(3), repeat=size):
            top = heights(cap)
            for x in product(*(range(c+1) for c in cap)):
                h = heights(x)
                leaves = [[h[j]-max(top[j]-top[i], 0) for i in range(size+1)]
                          for j in range(size+1)]
                assert tuple(map(max, zip(*leaves))) == h
                for a in range(size):
                    for b in range(a+1, size+1):
                        for c in range(b+1, size+2):
                            f = gradients(list(map(max, zip(*leaves[a:b]))))
                            g = gradients(list(map(max, zip(*leaves[b:c]))))
                            assert all(0 <= i <= j <= w for i, j, w in zip(f, g, cap))
                            n += 1
    return n


def exponents():
    count = 0
    for p in (F(201, 100), F(5, 2), F(3), F(4), F(12), F(10**6)):
        nu = F(1, 2)+1/(p-1)
        tau = (1/nu+2)/2
        assert tau*nu > 1 and tau/2 < 1
        for D, lam in product((F(1, 10), F(2)), repeat=2):
            S, a = 24, F(7, 16)
            # Check the explicit quadratic normalization at several slopes.
            T = S**3/(D**2*lam)
            W = 2*S**2/D
            assert T*lam*(a*S/W)**2/S == a*a/4
            count += 1
    return count


if __name__ == '__main__':
    print('words, exchanges, prefix comparisons', count_words())
    print('packet comparisons', zero_range())
    print('ordered groups', tree())
    print('power and normalization checks', exponents())
