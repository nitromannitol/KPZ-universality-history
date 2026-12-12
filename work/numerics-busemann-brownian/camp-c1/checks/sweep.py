"""Exact corner-sweep kernel. Run from checks/ as python3 sweep.py"""
import itertools,math,collections,functools
from fractions import Fraction as Q
import sympy as sp

@functools.lru_cache(None)
def orbits(n,m):
    reps={}
    for sites in itertools.combinations(range(n),m):
        s=''.join('1' if i in sites else '0' for i in range(n))
        c=min(s[i:]+s[:i] for i in range(n))
        reps.setdefault(c,[]).append(s)
    return reps

def descents(x):
    return [i for i,c in enumerate(x) if c=='1' and x[(i+1)%len(x)]=='0']
@functools.lru_cache(None)
def geometry(x,y):
    n=len(x)
    d=list(itertools.accumulate(int(u)-int(v) for u,v in zip(x,y)))
    assert d[-1]==0
    xcorn=descents(x)
    h=min(d)
    return len(xcorn),len(descents(y)),sum(d)-n*h,sum(d[i]==h for i in xcorn)
@functools.lru_cache(None)
def geoorbits(n,m):
    o=orbits(n,m)
    return [[collections.Counter(geometry(x,y) for y in ys) for ys in o.values()] for x in o]
def kernel(n,m,q,r,scaled=False):
    memo={}
    def val(geo):
        if geo not in memo:
            a,b,d,s=geo
            assert d>=a-s and b>=s
            u=(1-q)**(b-s)*r**(a-s)*q**(d-a+s)*(1-r)**s
            v=(1-q)**b*r**a*q**(d-a+n)
            memo[geo]=u*(1-q**n)+v if scaled else u+v/(1-q**n)
        return memo[geo]
    return sp.Matrix([[sum(c*val(g) for g,c in cell.items()) for cell in row] for row in geoorbits(n,m)])
def weights(n,m,q,r):
    o=orbits(n,m)
    K=kernel(n,m,q,r)
    assert all(sum(K.row(i))==1 for i in range(K.rows))
    A=K.T-sp.eye(K.rows)
    A[-1,:]=sp.ones(1,K.rows)
    # Rational elimination. Row k of the augmented matrix ends in e_last(k).
    M=[[Q(int(z.p),int(z.q)) for z in row]+[Q(i==K.rows-1)]
       for i,row in enumerate(A.tolist())]
    for i in range(len(M)):
        k=next(j for j in range(i,len(M)) if M[j][i])
        M[i],M[k]=M[k],M[i]
        M[i]=[a/M[i][i] for a in M[i]]
        for j in range(len(M)):
            if j!=i and M[j][i]:
                M[j]=[b-M[j][i]*a for a,b in zip(M[i],M[j])]
    v=sp.Matrix([row[-1] for row in M])
    assert all(z>0 for z in v) and v.T*K==v.T
    return {x:p/len(ys) for p,(x,ys) in zip(v,o.items())}

def pattern(x,h):
    return tuple(sorted((x+x)[i:i+h] for i in range(len(x))))
def findfail(v,h):
    cache={}
    for x,z in v.items():
        t=pattern(x,h)
        if t in cache:
            a=cache[t]
            if z!=v[a]:
                return (a,x,z/v[a])
        cache[t]=x

def trials():
    for n in [4,6,8,10]:
        m=n//2
        for q,r in [(Q(1,2),Q(1,2)),(Q(3,5),Q(1)),(Q(1,2),Q(1,5))]:
            v=weights(n,m,q,r)
            if q==r:assert len(set(s/(1-q)**len(descents(x)) for x,s in v.items()))==1
            print((n,str(q),str(r)),len(v), 'orbits')
            print('  start',[(x,round(float(s),7)) for x,s in list(v.items())[:5]])
            for h in [2,3,4]:
                z=findfail(v,h)
                if z: print(' fail',h,z[:2],z[2] if n<=6 else round(float(z[2]),9))

if __name__=='__main__':trials()

