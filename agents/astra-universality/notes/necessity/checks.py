"""Finite checks of the pair insertion and of exponents. Not proofs."""
from fractions import Fraction as Q
from itertools import product
from random import Random

rng = Random(607291)
letters = [(1, 11), (7, 1), (1, 1), (3, 5), (1, 7)]


def all_paths(x, rows):
    paths = [((x,), 1)]
    for row in rows:
        paths = [(p + (p[-1] + a,), weight * row[p[-1]][a])
                 for p, weight in paths for a in range(2)]
    return paths


def profile(x, rows, agg):
    ret = [{x: 1}]
    for row in rows:
        nxt = {}
        for k, weight in ret[-1].items():
            for a in (0, 1):
                y = k + a
                nxt[y] = agg([nxt.get(y, 0), weight*row[k][a]])
        ret.append(nxt)
    return ret


def test(T, j, agg):
    rows = [{x: rng.choice(letters) for x in range(j+T+1)} for _ in range(T)]
    paths = [all_paths(x, rows) for x in (0, j)]
    scores = [profile(x, rows, agg) for x in (0, j)]
    f1, f2 = [agg(c[-1].values()) for c in scores]
    coeff = Q(f1, f2)*rng.choice([Q(1, 3), Q(2, 7), Q(3, 4), Q(4, 3)])
    coeff *= Q(1000000009, 1000000007)
    def side(t, x):
        return scores[0][t].get(x, 0) > coeff*scores[1][t].get(x, 0)
    edges = [max(x for x in scores[0][t] if side(t,x)) for t in range(T+1)]
    for t, z in enumerate(edges):
        for h in scores:
            for x in h[t]:
                assert side(t,x) == (x <= z)
    changed = []
    for t, row in enumerate(rows):
        new = {x - int(x <= edges[t]): pair for x, pair in row.items()}
        assert edges[t] not in new
        new[edges[t]] = rng.choice(letters)
        changed.append(new)
    v1, v2 = [agg(profile(x,changed,agg)[-1].values()) for x in (-1,j)]
    if agg == max:
        assert max(v1,coeff*v2) >= max(f1,coeff*f2)
        return 0
    assert max(v1,coeff*v2) >= abs(f1-coeff*f2)
    tested = 0
    for t in range(1,T+1):
        left = all_paths(0,rows[:t])
        right = all_paths(j,rows[:t])
        for x in scores[1][t-1]:
            for k in (x, x+1):
                if side(t-1,x) or not side(t,k):
                    continue
                rminus = scores[0][t-1].get(x,0)/(coeff*scores[1][t-1][x])
                rplus = scores[0][t][k]/(coeff*scores[1][t][k])
                pi = Q(sum(w for p,w in paths[1] if p[t-1:t+1] == (x,k)
                           and all(side(u,p[u]) for u in range(t,T+1))), f2)
                left_only = sum(w for p,w in paths[0] if p[t] == k and
                                all(side(u,z) for u,z in enumerate(p)))
                right_only = sum(w for p,w in paths[1] if p[t] == k and
                                 all(side(u,z) == (u >= t) for u,z in enumerate(p)))
                assert Q(left_only*right_only,f1*f2) >= (
                    coeff*f2/f1*(1-rminus)*(rplus-1)*pi**2)
                # Also test the bound without any suffix restrictions.
                left_product = sum(w for p,w in left if p[-1] == k and
                                   all(side(u,z) for u,z in enumerate(p)))
                right_product = sum(w for p,w in right if p[-1] == k and
                                    all(not side(u,z) for u,z in enumerate(p[:-1])))
                mass = scores[1][t-1][x]*rows[t-1][x][k-x]
                assert left_product*right_product >= coeff*(1-rminus)*(rplus-1)*mass**2
                tested += 1
    return tested


def exponents():
    delta = Q(1,10**6)
    beta = 1-Q(1,200000)
    assert Q(154,10)*beta/(2+beta) > Q(512,100)
    assert Q(154,10)/(2+beta) < Q(514,100)
    assert Q(154,100)*beta/(2+beta) > Q(1,2)
    c_left = Q(63,100)*(10-5*delta)
    c_right = Q(37,100)*(10-5*delta)-1
    assert c_left > Q(629,100) and c_right > Q(269,100)
    assert Q(98,100)*c_left > Q(594,100)
    assert Q(98,100)*c_right - Q(2,100) > Q(257,100)
    assert Q(98,100)*Q(315,100) > Q(257,100)
    assert Q(77,10)/(2+beta) < Q(257,100)
    assert Q(85,10)-Q(77,10)/(2+beta) < Q(594,100)
    assert Q(68,10) > 1 + Q(514,100)
    assert Q(44,100)-4*delta/2 > Q(43,100)
    assert 4*delta/8 < Q(1,3)*Q(1,10**4)/4
    for l in range(1,15):
        for choices in product([0,1],repeat=l):
            lam = Q(0)
            for a in choices:
                lam += 2 if a else -beta
                if lam < 0:
                    break
            else:
                assert Q(154,10)*sum(choices) > Q(512,100)*l


exponents()
cross = sum(test(t,j,agg) for t in range(2,8) for j in (1,2,3) for agg in (max,sum)
            for rep in range(16))
assert cross > 100
print(f"Passed insertion and crossing checks at {cross} crossing edges, and rational exponent checks.")
