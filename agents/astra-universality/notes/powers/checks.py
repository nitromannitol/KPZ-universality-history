"""Exact arithmetic checks for powers.tex. Run from agents/astra-universality."""
from fractions import Fraction as F
from itertools import product
from math import comb

# All margins here are affine in r. Positive endpoint values certify [5,6].
for r in (F(5), F(6)):
    assert 1+(1-r/2)/32 < F('.96')
    assert F('.99')*(F('1.996')*r-F('2.001')) > F('1.97')*(r-1)
    assert F('.99')*(1-F('.998')*r) <= F('1.15')-r
    assert F('.99')*(2-F('.998')*r) <= 2-F('.985')*r
    assert F('4.85')+F('.99')*F('.998')*r > F('1.97')*(r-1)
    assert F('1.97')*(r-1) > 2*(r-2+F('.02'))
    assert F('.99')*(F('.985')*r-2)>F('2.8')
    assert F('.99')*(r-F('1.15'))>F('2.8')
    assert F('1.97')*(r-1)*F('.99')>F('2.8')
    assert F('.985')*r-1 > r-2
    # Union coefficients for dyadic links with rho = .001 or smaller.
    assert 5*(1-F('.001')*(r-2))>r-2
    assert F('1.97')*(r-1)*(1-F('.001')*(r-2))>2*(r-2)
    assert (F('.985')*r-1)*(1-F('.001')*(r-2)) > r-2
assert F(2)/(1-F('.0001')/4)< F('2.001')
assert F('2.5')-F(15,8)==F('2.5')/4
assert 1-5*F('.21')<0
# Counting weakly increasing coordinates in [0,n]^2.
for n in range(1,140):
    for k in range(1,n+1):
        assert comb(n+k,k)**2<=16**k*comb(n,k)**2

# Exact checks for tiny positive-temperature graphs with both payment
# conventions, weights within a pair strongly opposed, changes at two floors.
for n in range(1,9):
    base=11
    def weight(x,t,i):
        a=(3*x+7*t+6*base)%11-5
        return F(2)**((1-2*i)*a)
    for pay in (0,1):
        def step(j,x,i):
            return max(F(1,4),weight(x+pay*i,j+pay,i))
        Z=[{0:F(1)}]
        byedge={}
        words=list(product((0,1),repeat=n))
        for t in range(n):
            row={}
            for x,f in Z[-1].items():
                for i in (0,1):
                    row[x+i]=row.get(x+i,0)+f*step(t,x,i)
            Z.append(row)
        def segment(a,b,x,y,lim):
            num=0
            for w in product((0,1),repeat=b-a):
                j=x
                cost=1
                for k,i in enumerate(w,a):
                    z=step(k,j,i)
                    if z>lim:
                        cost=0
                    cost*=z
                    j+=i
                if j==y:
                    num+=cost
            return num
        for a in range(n):
            for b in range(a+1,n+1):
                for x in range(a+1):
                    for y in range(x,x+b-a+1):
                        for lim in (2,8,128):
                            # Restricted prefix mass divided by mass at the
                            # later cut equals the conditional path probability.
                            cutoff=Z[a][x]*segment(a,b,x,y,lim)
                            assert cutoff<=Z[b][y]
                            direct=0
                            for w in product((0,1),repeat=b):
                                j=0
                                cost=1
                                for k,i in enumerate(w):
                                    if k==a and j!=x:
                                        cost=0
                                    z=step(k,j,i)
                                    if k>=a and z>lim:
                                        cost=0
                                    cost*=z
                                    j+=i
                                if j==y:
                                    direct+=cost
                            assert cutoff==direct
print('Power margins, binomial counts and both conditional mass identities passed.')

