"""Cyclic clock test with a rate-one first departure followed by Geom(p)."""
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

def getw(n,k,p):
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
            if sum(1 for u in xnz if u>w)!=1:continue
            prob=m**(1+oy-len(xnz))*p**(sum(a)-w*n-1)
            if len(xnz)==1:prob/=1-p**n
            D[i,j]+=prob
            D[i,i]-=prob
    Q=D.T
    v=Q.nullspace()[0]
    vals={x:sy.factor(v[i]*counts[0]/(counts[i]*v[0])) for i,x in enumerate(q)}
    return vals

if __name__=="__main__":
    n,k=map(int,sys.argv[1:3])
    p=sy.Rational(sys.argv[3]) if len(sys.argv)>3 else sy.symbols("p")
    for r,v in getw(n,k,p).items():
        print("".join(map(str,r)),v)
