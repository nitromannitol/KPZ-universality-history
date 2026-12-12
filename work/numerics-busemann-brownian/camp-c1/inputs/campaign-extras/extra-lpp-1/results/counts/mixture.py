"""Cyclic clock test with Bernoulli-geometric service times."""
import sympy as sy
from functools import lru_cache
import sys
from itertools import accumulate

def states(n,k):
    if n==1:
        yield k,
    else:
        for a in range(k+1):
            for b in states(n-1,k-a):
                yield (a,)+b

def rep(x):
    return min(x[i:]+x[:i] for i in range(len(x)))

def getw(n,k,p,u):
    m=1-p
    q=sorted(set(rep(x) for x in states(n,k)))
    ind={v:i for i,v in enumerate(q)}
    D=sy.zeros(len(q))
    counts=[0]*len(q)
    for y in states(n,k):
        j=ind[rep(y)]
        counts[j]+=1
        oy=sum(1 for u in y if u)
        for i,x in enumerate(q):
            if i==j:continue
            a=tuple(accumulate(t-u for t,u in zip(x,y)))
            xnz=[u for u,t in zip(a,x) if t]
            w=min(a)
            b=sum(1 for v in xnz if v==w)
            ox=len(xnz)
            prob=m**(oy-b)*p**(sum(a)-w*n-ox+b)*u**(ox-b)*(1-u)**b
            prob+= m**oy*p**(sum(a)-w*n-ox+n)*u**ox/(1-p**n)
            D[i,j]+=prob
            D[i,i]-=prob
    Q=D.T
    v=Q.nullspace()[0]
    vals={x:sy.factor(v[i]*counts[0]/(counts[i]*v[0])) for i,x in enumerate(q)}
    return vals

if __name__=="__main__":
    n,k=map(int,sys.argv[1:3])
    p=sy.Rational(sys.argv[3]) if len(sys.argv)>3 else sy.symbols("p")
    u=sy.Rational(sys.argv[4]) if len(sys.argv)>4 else sy.symbols("u")
    values=getw(n,k,p,u)
    for r,v in values.items():
        if k==3 and n==6 and r==(0,0,1,0,1,1):print("gap",sy.factor(v/values[(0,0,1,1,0,1)]-1))
        elif k<3 or n<=3:print("".join(map(str,r)),v)
