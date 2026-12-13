"""Finite integer checks for (FD4), the interchanges, and the clipping error."""
from random import Random

rng = Random(20261213)
def continuation(endpoint, layers):
    result = {endpoint: 0}
    for layer in reversed(layers):
        prev = {}
        for j, height in result.items():
            for k in [j, j-1]:
                prev[k] = max(prev.get(k, -10**8), height + layer[j])
        result = prev
    return result

def out(h, c):
    return max(h[k] + score for k, score in c.items())

# Integrate -2 Q_i dQ_l.  On a unit integer step both maxima are affine.
def path(h, end, order, a, b):
    h = h.copy()
    left, right = out(h, a), out(h, b)
    total = 0
    for i in order:
        step = 1 if h[i] <= end[i] else -1
        while h[i] != end[i]:
            h[i] += step
            newleft, newright = out(h, a), out(h, b)
            total -= (newleft + left)*(newright-right)
            left, right = newleft, newright
    return total

def loop(h, W, s, e, a, b):
    def y(j):
        return max(h[j-1], h[j]) + W[j] + s
    p = {j:y(j+1) for j in e}
    n = {j:y(j) for j in e}
    integral = (path(h, p, e, a, b) - path(h, n, reversed(e), a, b)
                - path(n, p, e, a, b))
    u = sum(max(0, out(x, c)-out(h, c)) for x in (n, p) for c in (a, b))
    if len(a) == 1:
        i, j = min(a), min(b)
        assert integral == -2*(p[i]-h[i])*(n[j]-h[j])
    return integral, u

count = 0
mixed = 0
for t in range(7):
    for k in range(1, 9):
        sites = range(-t-1,k+2)
        for _ in range(50):
            s = rng.randint(1,4)
            def array():
                return {j:rng.randint(-7,7) for j in sites}
            h, W = array(), array()
            layers = [array() for _ in range(t)]
            a, b = [continuation(j,layers) for j in [0,k]]
            e = sorted(a.keys() | b.keys())
            raw, u = loop(h,W,s,e,a,b)
            clip = {j:max(-s,W[j]) for j in sites}
            l = max(clip[j]-W[j] for i in e for j in [i,i+1])
            clipped, _ = loop(h,clip,s,e,a,b)
            assert clipped <= 0 and abs(raw-clipped) <= 24*l*(u+2*l)
            count += 1
            mixed += int(raw > 0)
print(count, "loops checked,", mixed, "positive before clipping")
