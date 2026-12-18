"""Finite arithmetic checks of the displacement formula, separate from its proof."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from math import comb

# All scores in this part use units of 1/3. At each triangle center in
# (l,u), no price or level tie occurs. A and B start at 0 and 1.
# In the second configuration B starts at 2.
def rows(n, numerator, denominator):
    for row in product((0, 3), repeat=n):
        ones = sum(row) // 3
        yield row, numerator**ones * (denominator-numerator)**(n-ones)


def prefix(row, price, left):
    """Update all currently reachable stations through one arrival layer."""
    previous = [(0, 0), (price, 1)] if left is None else left
    return [(x + reward, j)
            for k, reward in enumerate(row[:len(previous)+1])
            for x, j in [max(previous[max(0,k-1):k+1])]]


def tests(i, entrance, layer, future, level, offset):
    E = [False, False]
    F = [False, False]
    for x, (value, label) in enumerate(entrance):
        for y in (x, x+1):
            E[label] |= value + layer[y] + future[y+offset[label]+1] > level
    for y, (value, label) in enumerate(prefix(layer, None, entrance)):
        F[label] |= value + future[y+offset[label]+1] > level
    assert all(not f or e for e, f in zip(E, F))
    return E, F


@lru_cache(None)
def conditional(i, entrance, future, level, offset, a, b):
    n = len(entrance) + 1
    den = b**n
    EN = [0, 0]
    loss = 0
    union = 0
    joint = 0
    for layer, weight in rows(n, a, b):
        E, F = tests(i, entrance, layer, future, level, offset)
        EN[0] += weight * E[0]
        EN[1] += weight * E[1]
        union += weight * any(F)
        joint += weight * all(F)
        loss += weight * (sum(E)-sum(F))
    assert joint * den <= EN[0]*EN[1]
    num = den**2 - (den-EN[0])*(den-EN[1]) - union*den
    assert 0 <= num <= loss*den
    return Q(num, loss*den) if loss else Q(), Q(num, den**2)


def integrals(a, b):
    weights = {}
    changes = {}
    comparisons = {}
    moment = Q()
    G = 240
    area = Q(1, 2)
    environments = 0
    cells = 0
    losses = [0, 0]
    for first, n1 in rows(4, a, b):
        for last, n2 in rows(6, a, b):
            environments += 1
            prob = Q(n1*n2, b**10)
            future = tuple(max(x,y) for x,y in zip(last,last[1:]))
            zero = (0,)*6
            av, bv, moved = [max(first[x]+future[x+1] for x in (j, j+1))
                             for j in range(3)]
            moment += prob*Q((av-moved)**2-(av-bv)**2, 18)
            # |l|>=2 cannot affect the result after centering. The integrand
            # g vanishes below u=0 and above u=4 in the intervening rectangle.
            # Each unit square is split along its increasing diagonal.
            for j in range(-2, 2):
                for k in range(4):
                    for f in (1, 2):
                        price = 3*j + f
                        level = 3*k + 3 - f
                        cells += 1
                        A = av
                        B = bv + price
                        M = max(A, B)
                        loser = int(B < A)
                        e = ((0, 1), (-1, 0))[loser]
                        key = j
                        for group in weights, comparisons, changes:
                            group.setdefault(key, [Q(), Q()])
                        tag = Q(price, 3)
                        diff = int(max(A, moved+price) > level) - int(M > level)
                        subtotal = Q()
                        cmp = Q()
                        drops = 0
                        data = ((0, ((0, 0), (price, 1)), first, future),
                                (1, tuple(prefix(first,price,None)), last[1:5], zero))
                        for i, ent, vals, fut in data:
                            E, F = tests(i, ent, vals, fut, level, e)
                            _, g = conditional(i, ent, fut, level, (0,1), a, b)
                            cmp += g
                            if E[loser] and not F[loser]:
                                t, _ = conditional(i, ent, fut, level, e, a, b)
                                assert abs(price-(av-bv)) < M-level < G
                                drops += 1
                                losses[i] += 1
                                subtotal += t
                        assert drops <= 1
                        for z, test in enumerate((1, tag)):
                            changes[key][z] += prob * area * test * diff
                            comparisons[key][z] += prob * area * test * cmp
                            weights[key][z] += prob * area * test * subtotal
    assert changes == comparisons == weights
    assert sum(p[0] for p in weights.values()) == moment > 0
    assert min(losses) > 0
    print(f"Bernoulli({a}/{b})   environments={environments}   triangles={cells}"
          f"   loss counts={losses}   integrated change={moment}")


def ensemble(avail, start, end):
    sums = {}
    for steps in product(range(2), repeat=len(avail)):
        if sum(steps)+start != end:
            continue
        path = [start]
        weight = 1
        for moves, rewards in zip(steps, avail):
            path.append(path[-1]+moves)
            weight *= rewards[path[-1]]
        sums[tuple(path)] = weight
    return sums


def polymer_checks():
    # Exact positive weights. Distinct, ordered starts and ends.
    count = small = nonzero = 0
    for m in range(2, 6):
        for seed in range(45):
            rows0 = [[1+(31*(i+1)+seed*(x+3)+5*x*x) % 17
                      for x in range(m+2)] for i in range(m)]
            if seed < 20:
                for i, row in enumerate(rows0):
                    row[(i+1)//2] *= 10**4
                    row[1+(i+2)//2] *= 10**4
            for y in range(m+1):
                for z in range(y+1, m+2):
                    A, B, C, D = [ensemble(rows0, u, v)
                                  for u,v in ((0,y), (1,z), (0,z), (1,y))]
                    x0, x1, x2, x3 = [sum(H.values()) for H in (A,B,C,D)]
                    assert x0*x1 > 0
                    meet = sum(wa*wb for pa,wa in A.items() for pb,wb in B.items()
                               if any(j==k for j,k in zip(pa,pb)))
                    assert meet == x2*x3 <= x0*x1
                    count += 1
                    den = 4*(m+1)
                    if meet*den**2 > x0*x1:
                        continue
                    small += 1
                    nonzero += bool(meet)
                    cutoff = []
                    for i in range(m+1):
                        z0 = min(h for h in range(m+2)
                                 if den*sum(w for p,w in A.items() if p[i] <= h)
                                 >= (den-1)*x0)
                        assert den*sum(w for p,w in B.items() if p[i] <= z0) <= x1
                        cutoff.append(z0)
                    keepA = sum(w for p,w in A.items()
                                if all(j<=k for j,k in zip(p,cutoff)))
                    keepB = sum(w for p,w in B.items()
                                if all(j>k for j,k in zip(p,cutoff)))
                    assert 4*keepA >= 3*x0 and 4*keepB >= 3*x1
    assert nonzero > 0
    print(f"Polymer pairs={count}   quantile tests={small}   "
          f"with positive meeting mass={nonzero}")


def martingale_checks():
    # Every node of an explicitly enumerated binary tree. Test the exact
    # conditional identity E_i Z_{i+1} - Z_i = (1-beta) U_i.
    nodes = 0
    for beta in (Q(1,3), Q(2,3), Q(4,5)):
        for depth in range(1, 9):
            level = [(Q((i**3+7*i+5)%33-16,16), Q()) for i in range(2**depth)]
            while len(level)>1:
                above = []
                for (x,u), (y,v) in zip(level[::2], level[1::2]):
                    d = (x+y)/2
                    q = (x-y)**2/4 + beta*(u+v)/2
                    assert (x*x+y*y+beta*(u+v))/2 == d*d+beta*q+(1-beta)*q
                    above.append((d,q))
                    nodes += 1
                level = above
    print(f"Martingale conditional identities={nodes}")


if __name__ == "__main__":
    for ab in ((1,2), (1,3), (4,5)):
        integrals(*ab)
    polymer_checks()
    martingale_checks()
