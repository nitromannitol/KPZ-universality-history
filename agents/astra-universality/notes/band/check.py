"""Finite tests for band.tex. The inequalities with logarithms use floats.
Everything else uses integers or rational numbers. No simulated samples.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import exp, log

def minors(a,b):
    return all(a[x]*b[y] >= a[y]*b[x] for x,y in combinations(range(len(a)),2))

def cuts(masses):
    p=F(0)
    for j,q in enumerate(masses):
        assert p<=q<=1
        if q!=p:
            yield j-1,q-p
        p=q
    if p<1:
        yield len(masses)-1,1-p

def push(a,t):
    return [sum(v*w for v,w in zip(a,c)) for c in zip(*t)]

def check_cuts(n,d,c):
    count=0
    masks=0
    contrasts=0
    for marks in product([1,2], repeat=n+d):
        t=[[marks[x]*marks[y]*c[y-x] if x<=y<=x+d else 0
            for y in range(n+d)] for x in range(n)]
        assert all(minors(*pair) for pair in combinations(t,2))
        for probs in combinations_with_replacement([F(0),F(1,5),F(4,7),F(1)],n):
            mass=[3,5,7,2,6][:n]
            a,b=([w*(1-p) for w,p in zip(mass,probs)],
                 [w*p for w,p in zip(mass,probs)])
            u,v=push(a,t),push(b,t)
            assert minors(u,v)
            cc=push(mass,t)
            new=[F(0)]*(n+d)
            law={}
            h=[17,2,3,10,1,4,2,25][:n+d]
            ht=h[1:]+h[:1]
            for k,pk in cuts(probs):
                right=push([w if i>k else 0 for i,w in enumerate(mass)],t)
                # Right and cc are integers
                child=[F(v,u) for u,v in zip(cc,right)]
                direct=sum((w-r)*z+2*r*zt for w,r,z,zt in zip(cc,right,h,ht))
                derived=0
                for j,pj in cuts(child):
                    law[j]=law.get(j,0)+pk*pj
                    z=sum(w*(h[i] if i<=j else 2*ht[i]) for i,w in enumerate(cc))
                    derived+=pj*z
                    for i in range(j+1,len(cc)):
                        new[i]+=pk*pj
                assert direct==derived
                for (i,_),(j,_) in combinations(cuts(child),2):
                    assert k<=i<j<=k+d
                    contrasts+=1
            target=[vv/w for vv,w in zip(v,cc)]
            assert new==target and law==dict(cuts(target))
            count+=1
        if marks==(1,)*(n+d):
            I=[(x,y) for x in range(n+d) for y in range(x,n+d)]
            for (x,y),(xx,yy) in combinations_with_replacement(I,2):
                if y>yy:
                    continue
                for a,b in combinations(t,2):
                    assert minors([v*int(x<=i<=y) for i,v in enumerate(a)],
                                  [v*int(xx<=i<=yy) for i,v in enumerate(b)])
                    masks+=1
    return count,masks,contrasts

def greedy(m):
    tests=0
    for h in range(1,m+1):
        for j in range(h+1):
            for columns in combinations_with_replacement(range(j+1),h):
                x=0
                for i,c in enumerate(columns):
                    if x<c or j-x==h-i:
                        x+=1
                    else:
                        assert x==c
                assert x==j
                tests+=1
    return tests

def covariance():
    # All coordinatewise increasing strictly positive maps on a binary pair
    # with values in {1,2,5,13}. The D terms below use floats.
    samples=[x for x in product([1,2,5,13],repeat=4)
             if x[0]<=x[1]<=x[3] and x[0]<=x[2]<=x[3]]
    tests=0
    strict=0
    for x,y in product(samples,repeat=2):
        def diff(a):
            return (sum(log(u+exp(a)*v) for u in x for v in y)/16
                    -sum(log(u+exp(a)*v) for u,v in zip(x,y))/4)
        center=diff(0)
        for a in [-1,-.6,.7,1]:
            val=diff(a)
            assert -1e-12<=val<=exp(abs(a))*center+1e-12
            strict+=int(val>1e-12)
            tests+=1
    return tests,strict

if __name__=='__main__':
    print('greedy',greedy(10))
    for d,c in [(1,[2,3]),(2,[1,1,1]),(3,[1,2,3,2])]:
        print('d',d,'cuts, masks, contrasts',check_cuts(4,d,c))
    print('dependence, strict', covariance())

