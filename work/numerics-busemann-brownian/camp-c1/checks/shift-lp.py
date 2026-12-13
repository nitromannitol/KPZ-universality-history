"""Exploratory time shift comparisons. Numerical LP, no proof."""
import numpy as np
from scipy.optimize import linprog
from math import floor
from functools import lru_cache

@lru_cache(None)
def bins(s,theta,m):
    def S(t):
        return 1. if t<-1 else (theta if t<0 else 0.)
    d={}
    for i in range(-2,0):
        for j in range(-int(abs(s)*2)-7,int(abs(s)*2)+5):
            for f,g in [(1,2),(2,1)]:
                a,u,v=(i+f/3)/2,(i+f/3)/2+s,(j+g/3)/2
                w=v-u
                B=S(max(a,v))-(S(a)-(u<=0))*S(v-max(u,-m))-(u<=0)*S(v)
                if abs(B)<1e-12: continue
                for U,prob in [(0,theta),(-1,1-theta)]:
                    key=(floor(w-U),floor(a+U),floor(v))
                    d[key]=d.get(key,0)+B*prob/4
    return d
def lp(theta,lo,hi,ar=False,mu=.7,weak=False):
    shifts=np.arange(2*lo,2*hi+1)/2
    n=len(shifts)
    constraints={}
    for m in range(2+max(0,-lo)):
        terms=[bins(s,theta,m) for s in shifts]
        keys=set().union(*terms)
        for r,L,_ in keys:
            for R in set(y for c,x,y in keys if c==r):
                if ar and r in (-1,0) and L<=-2 and R<=-1:
                    continue
                co=[sum(v for (b,x,y),v in d.items() if b==r and x>=L and y>=R) for d in terms]
                scale=max(map(abs,co))
                if scale>1e-10:
                    constraints[tuple(round(x/scale,10) for x in co)]=(m,r,L,R)
    mat=np.array(list(constraints))
    f=(mu-shifts)**2
    if weak:
        result=linprog(-f,-mat,np.zeros(len(mat)),bounds=[(-1,1)]*n)
        print("weak",theta,"a*",mu,"AR",ar,"span",lo,hi,"coefficient",round(-result.fun,7))
        return result
    # maximize minimum of all normalized inequalities and desired coefficient
    A=-np.vstack([mat,f,np.ones(n)])
    result=linprog([0]*n+[-1],np.c_[A,np.ones(len(A))],np.zeros(len(A)),bounds=[(-1,1)]*n+[(None,None)])
    print("p",theta,"a*",mu,"AR",ar,"span",lo,hi,"margin",round(-result.fun,7),"coeff",np.round(result.x[:-1],4))
    if -result.fun<1e-7:
        print("dual",[(key,round(y,3)) for key,y in zip(list(constraints.values())+['objective','mass'],result.ineqlin.marginals) if y<-1e-8])
    return result
if __name__=='__main__':
    for p in [.05,.1,.2,.3,.45]:
        for lo,hi in [(0,1),(-2,3)]:
            lp(p,lo,hi,True,mu=1-2*p-.04)

    for p in [.05,.25,.4]:
        for m in (1,2,4):
            lp(p,-m,m,True,1-2*p-.04,True)
