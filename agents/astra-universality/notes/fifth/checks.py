"""Exact finite checks of signs and areas. Sanity checks, never proofs.

Test one translated row followed by a two-output update, with a fixed arbitrary
pair on each of the two initial sites. For maxima use the form (x-y) dy.
For sums work in exponential coordinates and test X dY. This latter form
has area dX dY, so the sign and the half coverage factor can be tested over
the rationals without quadrature. Multiplicities in lists of pair values
implement nonuniform atom probabilities.
"""
from fractions import Fraction as F
from itertools import product
from random import Random

rng = Random(142857)


def clip(poly, f):
    """Clip a convex polygon by f(x,y)>=0 for affine f."""
    ans = []
    for a, b in zip(poly, poly[1:] + poly[:1]):
        u, v = f(*a), f(*b)
        if u >= 0:
            ans.append(a)
        if (u >= 0) != (v >= 0):
            t = F(u, u-v)
            ans.append(tuple(x+t*(y-x) for x, y in zip(a, b)))
    return ans


def area(poly):
    return F(abs(sum(x*v-y*u for (x, y), (u, v) in
                     zip(poly, poly[1:]+poly[:1]))), 2)


def integral(mx, prefix, rewards, y, top):
    # For the form in the maximum test use the actual piecewise affine
    # outputs. Each output has at most one breakpoint per step of a move.
    join = max if mx else lambda x, y: x+y
    mul = (lambda x, y: x+y) if mx else (lambda x, y: x*y)

    def upd(pair, left, right):
        return join(mul(pair[0], left), mul(pair[1], right))

    def step(z, pairs):
        return [upd(p, z[i], z[i+1]) for i, p in enumerate(pairs)]

    values = y if top else step(y, rewards)
    pairs = rewards[:3]
    total = F(0)
    for i in range(len(values)-1):
        def lines(moving):
            z = values[1:i+1] + [0] + values[i+1:]
            if not top:
                return [[prefix[j][a]+z[j+a] for a in (0,1)
                         if (j+a == i) == moving] for j in (0,1)]
            return [[prefix[j][a]+pairs[j+a][b]+z[j+a+b]
                     for a,b in product(range(2), repeat=2)
                     if (j+a+b == i) == moving] for j in (0,1)]
        p, q = values[i:i+2]
        cuts = [p, q]
        if mx:
            mov, fixed = lines(True), lines(False)
            for m, f in zip(mov, fixed):
                if m and f:
                    c = max(f)-max(m)
                    if min(p,q) < c < max(p,q):
                        cuts.append(c)
        cuts.sort(reverse=(p>q))
        outs = []
        for r in cuts:
            z = values[1:i+1] + [r] + values[i+1:]
            if top:
                z = step(z, pairs)
            outs.append(step(z, prefix))
        for (x,z), (u,v) in zip(outs,outs[1:]):
            total += F((v-z)*(x+u-((z+v) if mx else 0)), 2)
    return total


def two_areas(mx, pre, pairs, y, k):
    (a,b),(c,d) = pre
    (p,q),(r,s) = pairs[k-1:k+1]
    u,v = y[k:k+2]
    j = 2 if k==1 else 0
    m,n = pairs[j]
    w = y[2:4] if k==1 else y[1:3]
    if not mx:
        l1, l2 = p*u+q*v, r*u+s*v
        det = a*c if k==1 else b*d
        return F(det*(l2-l1)**2, 2), F(det*q*r*(v-u)**2, 2)
    alt = max(m+w[0], n+w[1])
    def clean(poly):
        if k == 1:
            poly = clip(poly, lambda x,y: a+x-b-y)
            poly = clip(poly, lambda x,y: c+y-d-alt)
        else:
            poly = clip(poly, lambda x,y: b+x-a-alt)
            poly = clip(poly, lambda x,y: d+y-c-x)
        return area(poly)
    val1, val2 = max(p+u,q+v), max(r+u,s+v)
    square = [(val1,val1),(val2,val1),(val2,val2),(val1,val2)]
    triangle = [(q+u,r+u),(q+v,r+u),(q+v,r+v)]
    triangle = clip(triangle, lambda x,y: x-p-u)
    triangle = clip(triangle, lambda x,y: y-s-v)
    return clean(square)/2, clean(triangle)


def run(mx):
    nonempty = [0,0]
    n = 0
    for _ in range(100):
        def get():
            return rng.randrange(-3,5) if mx else rng.randrange(1,9)
        pre = [(get(),get()),(get(),get())]
        y = [get() for _ in range(5)]
        support = [(get(), get()) for _ in range(rng.randrange(2,5))]
        total, sq, tri = 0, 0, 0
        for ps in product(support, repeat=4):
            n += 1
            total += integral(mx, pre, ps, y, True) - integral(mx, pre, ps, y, False)
            for k in (1,2):
                u,v = two_areas(mx, pre, ps, y, k)
                sq += u
                tri += v
        assert total == sq-tri, (mx,pre,y,support,total,sq,tri)
        nonempty[0] += (sq>0)
        nonempty[1] += (tri>0)
    print("max" if mx else "sum", n, "row realizations,", nonempty, "positive totals in 100 tests")
    assert min(nonempty)>10


if __name__ == '__main__':
    run(True)
    run(False)
    assert F(13,2)/3 > F(21,10) > 2
    assert -7+F(5,10000) < -F(13,2)

