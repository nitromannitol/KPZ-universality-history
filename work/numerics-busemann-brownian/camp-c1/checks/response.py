"""N4. Conditional optimal endpoints on short slabs. Units of terminal height are tenths.
h[0] at target z=0. Compute p[ell] from starts -ell.
Ties with a different terminal location go against the target.
"""
import itertools,collections
import numpy as np

def hist(r):
    v={(0,0):1}
    for k in range(2,r+1):
        u=collections.Counter()
        for x,b in v.items():
            for w in itertools.product((0,1),repeat=k):
                a=[p+q for p,q in zip(x,w)]
                y=[a[0]]+[max(p,q) for p,q in zip(a,a[1:])]+[a[-1]]
                mn=min(y)
                u[tuple(z-mn for z in y)]+=b
        v=u
    assert sum(v.values())==2**(r*(r+1)//2-1)
    return np.array(list(v),np.int16)*10,np.array(list(v.values()),np.int64)

def quench(t,r,hh):
    g,wt=t
    out=[]
    for l in range(r+1):
        idx=np.arange(r+1)-l
        ok=(g-g[:,l:l+1])[:,None,:] + hh[None,:,idx] < 0
        ok[:,:,l]=True
        a=ok.all(2).T@wt
        out.append(a)
    return np.array(out).T

def test(z):
    # fail log concave, fail unimodality, fail auto-overlap. use float for autocorr if needed
    a=z.astype(np.float64)
    loc=(a[:,1:-1]**2<a[:,2:]*a[:,:-2]).any(1)
    un=(np.minimum(np.maximum.accumulate(z,1),np.maximum.accumulate(z[:,::-1],1)[:,::-1])>z).any(1)
    cor=np.array([(a[:,:a.shape[1]-i]*a[:,i:]).sum(1) for i in range(a.shape[1])])
    neg=(cor[1:]>cor[:-1]).any(0)
    return loc,un,neg

if __name__=='__main__':
    rng=np.random.default_rng(981224)
    for r in [2,3,4,5,6,7]:
        t=hist(r)
        print('r',r,'states',len(t[1]))
        seen=[False]*3
        for j in range(48):
            hh=rng.integers(-24,14,size=(300,2*r+1),dtype=np.int16)
            if j%2:hh=(hh//10*10+1).astype(np.int16)
            hh[:,0]=0
            z=quench(t,r,hh)
            for i,b in enumerate(test(z)):
                if b.any() and not seen[i]:
                    ix=b.argmax()
                    print(['lc','uni','corr'][i],hh[ix].tolist(),z[ix].tolist(),'den',sum(t[1]))
                    seen[i]=True
            if all(seen):break

