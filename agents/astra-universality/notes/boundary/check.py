"""Finite arithmetic and numerical stress checks, not proofs."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import exp
import random

def dyadic_lists():
    # Rounding for the descent in Section 7
    count = 0
    for J in (4,8,16,64,256):
        for k in range(1,40):
            for y in range(1,14):
                for offset in (-1,0,1,2,5):
                    m=k*J**y + offset
                    if m<J*k:
                        continue
                    while m>J**2*k:
                        u=m//J
                        assert J*u <= m <= J**2*u
                        assert u >= J*k
                        m=u
                    assert J*k<=m<=J**2*k
                    count+=1
    return count

def rates():
    # Slack and the smallest amplitude used in Section 5
    assert Q(-90)-3*(Q(3)+Q(90,3))/2 > -300
    assert -90+Q(-1,32)>-300
    assert Q(1,15)-Q(1,3) <= -Q(1,4)
    assert Q(1,20)<Q(1,15)
    assert Q(1,24)-Q(1,3) <= -Q(1,4)
    assert Q(1,3) - Q(2,24)>0
    assert (1+Q(3,24))/3<1
    # Entropy, ignoring the polynomial in logs
    for power in (1,3,5,8,18):
        delta=Q(1,2**power)
        eta=delta/32
        terms=[delta-4*eta-delta/4,delta-2*eta-delta/8]
        assert min(terms)>=delta/2
        assert min(terms+[3*delta/16]) > eta*Q(3,8)
        beta=eta/2
        eps=beta/240
        assert 4*eps+48*eps<3*beta
    # Absorption of the area enumeration
    for D,C2 in product([1,2,4,10,100,1000],[1,53,567,10000]):
        B0=10*(D+10)
        A=2*B0+3*(C2+1)+6*D+4
        assert B0>D+5
        assert A>D+5
        assert (1+C2)/2-A/6 < -D
        assert 1-2*B0<-D-4

def records():
    # Include both partial pieces in Section 3
    for m,k,long_move in product(range(80),range(130),range(7)):
        u=2*(m+2)+2*k-5*max(m-k-long_move,0)
        assert u<=4+7*k+5*long_move-3*m
    # Number bound from counting moves at a given k
    assert Q(2)*Q(14,5)+2<20

def piecewise():
    # Convex piecewise linear costs, kinks including those at +-1.
    # Slopes determined by chords of z^2 with arbitrary small offsets
    # preserving convexity. Test clipping both sides and dropping
    # the complementary g on randomly selected 2 and 3-piece chords.
    r=random.Random(20261216)
    count=0
    for _ in range(40):
        sites=[(i,r.randint(1,6)) for i in range(-9,10)]
        def f(x):
            return sum((max(x-i,0) if i>0 else
                        max(i-x,0) if i<0 else abs(x))*w for i,w in sites)
        def p(x):
            return (f(x+Q(1,2))-f(x-Q(1,2)))
        a,b,c,d=f(1),f(-1),p(1),p(-1)
        def g(x):
            if x>1:
                return f(x)-a-c*(x-1)
            if x<-1:
                return f(x)-b-d*(x+1)
            return Q(0)
        for _ in range(300):
            y=[(Q(r.randint(-100,100),5),r.randint(1,7))
               for j in range(r.randint(2,3))]
            s=sum(k for x,k in y)
            v=sum(x*k for x,k in y)/s
            deficit=sum(f(x)*k for x,k in y)-s*f(v)
            change=sum(g(x)*k for x,k in y)-s*g(v)
            assert 0<=change<=deficit
            count+=1
    return count

def influence():
    # Enumerate all trajectories for finite clipped random kernel tests.
    # Check the squared-loss estimate and reverse energy comparison.
    r=random.Random(20261216)
    tests=0
    a=list(range(-2,3))
    for steps in range(2,7):
        paths=[(0,)+p+(1,) for p in product(a,repeat=steps-1)]
        for _ in range(40):
            def draw():
                return {(x,y):r.randint(-4*(x-y)**2-2,-(x-y)**2+2)
                        for x,y in product(a,repeat=2)}
            u=[draw() for _ in range(steps)]
            v=[draw() for _ in range(steps)]
            def value(p):
                return sum(col[x,y] for col,x,y in zip(u,p,p[1:]))
            values=[value(p) for p in paths]
            m=max(values)
            p=paths[values.index(m)]
            d=[(x-y)**2 for x,y in zip(p,p[1:])]
            for i,j in combinations(range(steps+1),2):
                # integer interpolation incurs at most one extra square per step
                assert sum(d[i:j])*(j-i)<=4*(p[j]-p[i])**2+8*(j-i)**2
            for i in range(steps):
                w=max(score-u[i][z[i],z[i+1]]+v[i][z[i],z[i+1]]
                      for score,z in zip(values,paths))
                assert max(0,m-w)<=3*d[i]+4
                tests+=1
    return tests

print("Nested lists",dyadic_lists())
rates()
records()
print("Jensen deficits",piecewise())
print("Layer replacements",influence())
print("All checks passed.")

