"""Exact finite checks for the pair counterexample and capped tree identity."""
import random
from check_pair_savings import costs

WORD = (2,2,1,2,4,1,4,3,4,4,4,6,6,1,1,2,2,3,4,6,5,6)

def tree_check(word, k):
    c, best, _ = costs(word, k, True)
    L = max(best)
    c = [min(x, L) for x in c]
    single = [c[1 << j] for j in range(k)]
    signed, positive, nodes = [], [], []
    def recur(lo, hi):
        mask = sum(1 << j for j in range(lo, hi))
        C = sum(single[lo:hi])
        f = min(c[mask], C)
        if hi - lo == 1:
            return f, C
        mid = (lo + hi)//2
        fl, cl = recur(lo, mid)
        fr, cr = recur(mid, hi)
        delta = fl + fr - f
        v = max(0, fl + fr - c[mask])
        assert max(delta, 0) == v
        assert 0 <= v <= min(fl, fr) <= min(cl, cr)
        signed.append(delta)
        positive.append(v)
        nodes.append((hi-lo, v))
        return f, C
    recur(0, k)
    gain = max(0, sum(single) - c[-1])
    assert gain == sum(signed) <= sum(positive)
    J = max(single)
    for R in range(2, k+1):
        small = sum(v for size, v in nodes if size <= R)
        close = sum(single[i]>0 and single[j]>0
                    for i in range(k) for j in range(i+1, min(k, i+R)))
        assert small <= J*close
        assert small <= (R-1).bit_length()*sum(single)
    return c, best, single, gain, sum(positive)

c, best, singles, gain, hierarchy = tree_check(WORD, 6)
assert max(best) == 12 and singles == [1,0,1,0,1,0]
for i in range(6):
    for j in range(i+1, 6):
        assert max(0, singles[i]+singles[j]-c[(1<<i)|(1<<j)]) == 0
assert gain == 1
assert [best[(1<<r)-1] for r in range(1, 7)] == [4,6,7,8,9,10]
print('Triple counterexample: L=12, C=3, Ehat=2, all 15 pair savings zero.')
print('Physical initial-segment maxima:', [best[(1<<r)-1] for r in range(1, 7)])
print('Balanced hierarchical bound:', hierarchy)
rng = random.Random(174321)
for _ in range(2000):
    k = rng.randrange(1, 9)
    word = tuple(rng.randrange(1, k+1) for _ in range(rng.randrange(0, 50)))
    tree_check(word, k)
print('Capped identities and all mesoscopic inequalities verified on 2000 additional finite words.')
