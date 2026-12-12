"""Exact integer lower certificate. Uses only Python standard library."""
from fractions import Fraction as F
from math import isqrt, factorial
import sys

p = F(94,125)
r = 1-p
D = p*p+r*r
M = int(sys.argv[1]) if len(sys.argv)>1 else 1024
K = 6*M
U = 10**12
assert M>=2

def floor(x):
    return (U*x.numerator)//x.denominator

def base(N=24):
    terms=[F(1,2**j*j) for j in range(1,N+1)]
    log2=sum(terms)
    def c(j):
        return F(1,2*j+1)-F(1,4*j+6)
    A=sum(a*c(j) for j,a in enumerate(terms,1))
    B=sum(a*b*c(j+k) for j,a in enumerate(terms,1)
          for k,b in enumerate(terms,1))
    A+=log2/6+F(1,9)
    B+=log2**2/6+2*log2/9+F(4,27)
    return F(1,2)+(F(1,2)-r*r/(2*D))**2 + (
            (p*r/D+p*r)*A+p*p*r*r/D*B)/2

def expseq(t,lower):
    z = -t/M
    f = sum(z**j/factorial(j) for j in range(10 if lower else 11))
    assert 0<f<1
    mult=floor(f)+(0 if lower else 1)
    v=U
    yield v
    for j in range(K):
        v=(v*mult+(0 if lower else U-1))//U
        yield v

def quantile(v,lower):
    # Quantile at survival v/U, scaled by U.
    if 2*v>=U:
        return isqrt(2*U*(U-v))+(0 if lower else 1)
    return 2*U-isqrt(2*U*v)-(1 if lower else 0)

def improve():
    Ex=list(expseq(F(1),True))
    EY=list(expseq(1+p,True))
    Ep=list(expseq(p,False))
    lo=[quantile(v,True) for v in expseq(F(1),False)]
    hi=[quantile(v,False) for v in Ex]
    left=[max(v-U,0) for v in hi]
    right=[min(v,U) for v in lo]
    width=[min(v,2*U-w) for v,w in zip(hi,lo)]
    b1=[U+floor((1+p)*i/M) for i in range(K+1)]
    b2=[b1[i]+U+(U-Ep[i])*p.denominator//p.numerator for i in range(K+1)]
    s1=s2=0
    for i in range(2,K+1):
        a1=floor(1+p*r*(i-1)/M)
        a2=floor(1+p*(i-1)/M)
        x=left[i]
        w=width[i]
        for j in range(1,i-1):
            b=right[j]-x
            if b<=0: continue
            q=U*b*b//(2*w*width[j])
            assert 2*q<=U
            mass=Ex[i]*EY[j+1]*b*q
            s1+=mass*a1*b1[i-j-2]*(10*U-3*q)
            s2+=mass*a2*b2[i-j-2]*(10*U-6*q)
    return (p*p*r*r*s1+p*r**4*s2)/(30*D*M*M*U**7)

f0=base()
gain=improve()
print("Mesh denominator",M)
print("Base times 10**12 rounded down",floor(f0))
print("Gain times 10**12 rounded down",floor(gain))
print("Total times 10**12 rounded down",floor(f0+gain))
assert f0+gain>F(29,36)

