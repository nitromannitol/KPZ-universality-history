"""Finite exact verification of the collective cut formulas."""
import math
import random
from check_pair_savings import costs

rng = random.Random(817256)
checked = 0
for _ in range(300):
    k = rng.randrange(2, 7)
    w = tuple(rng.randrange(1, k+1) for _ in range(rng.randrange(5, 25))) + tuple(range(1, k+1))
    c, exact, _ = costs(w, k, True)
    L = max(exact)
    lo = rng.randrange(1, k)
    hi = rng.randrange(lo+1, k+1)
    m = rng.randrange(lo, hi)
    left = sum(1 << (r-1) for r in range(lo, m+1))
    right = sum(1 << (r-1) for r in range(m+1, hi+1))
    fleft = min(c[left], sum(c[1 << (r-1)] for r in range(lo, m+1)))
    fright = min(c[right], sum(c[1 << (r-1)] for r in range(m+1, hi+1)))
    F = fleft + fright
    V = max(0, F-c[left|right])
    profiles = []
    for j in range(len(w)+1):
        wl = tuple(r for r in w[:j] if r <= m)
        wr = tuple(r for r in w[j:] if r > m)
        ca, ba, _ = costs(wl, k, True)
        cd, bd, _ = costs(wr, k, True)
        A, D = max(ba), max(bd)
        a = ca[left] if ca[left] <= A else math.inf
        b = cd[right] if cd[right] <= D else math.inf
        g = L-A-D
        assert g >= 0
        profiles.append((g,a,b))
    assert c[left] == min(g+a for g,a,b in profiles)
    assert c[right] == min(g+b for g,a,b in profiles)
    assert c[left|right] == min(g+a+b for g,a,b in profiles)
    witnesses = [(g,a,b) for g,a,b in profiles if math.isfinite(a+b)]
    qs = [(g,g+a-fleft,g+b-fright) for g,a,b in witnesses]
    assert all(qm >= 0 and qp >= 0 for g,qm,qp in qs)
    assert V == max(0, max(g-qm-qp for g,qm,qp in qs))
    for v in range(1, F+2):
        cert = [(g,a,b) for g,a,b in witnesses if g+a+b <= F-v]
        assert (V >= v) == bool(cert)
        for g,a,b in cert:
            assert v <= g <= F-v
            assert a+b <= F-2*v
    checked += 1
print(f'All cut identities and certificates verified on {checked} finite words and interval cuts.')
