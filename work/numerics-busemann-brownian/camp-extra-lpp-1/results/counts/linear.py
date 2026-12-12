"""Finite canonical test only. Requires sympy, numpy and scipy."""
import sys
from ring import configs,orbit,chip,occupied
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog


def weights(length,mass,p):
    states=list(configs(mass,length))
    reps=[x for x in states if x==max(orbit(x))]
    idx={y:k for k,x in enumerate(reps) for y in orbit(x)}
    ids=np.array([idx[x] for x in states])
    H=np.array(states,dtype=np.int32).cumsum(axis=1)
    u=(1-p)**np.count_nonzero(np.array(states),axis=1)/(1-p**length)
    mat=np.zeros((len(reps),len(reps)))
    for i,x in enumerate(reps):
        D=np.cumsum(np.array(chip(x)))-H
        A=D.sum(axis=1)-length*D.min(axis=1)
        mat[i]=np.bincount(ids,weights=u*(p**A))
    assert np.max(np.abs(mat.sum(axis=1)-1))<1e-5
    Z=np.eye(len(reps))-mat.T
    Z[0,:]=1
    v=np.zeros(len(reps));v[0]=1
    a=np.linalg.solve(Z,v)
    return states,(a/np.bincount(ids))[ids]


def check(length,mass,p):
    states,w=weights(length,mass,p)
    idx={x:i for i,x in enumerate(states)}
    edges=[]
    for i,x in enumerate(states):
        if not x[0]: continue
        for j in range(1,length):
            y=list(x);y[0]-=1;y[j]+=1
            edges.append((i,idx[tuple(y)]))
    a=coo_matrix((np.tile([1.,-1.],len(edges)),(np.repeat(np.arange(len(edges)),2),np.ravel(edges))),shape=(len(edges),len(states)))
    scale=1e6
    c=w*(np.array(states)[:,0]-mass/length)
    z=linprog(-c*scale,A_ub=a,b_ub=np.zeros(len(edges)),bounds=[(0,1)]*len(states),method='highs')
    assert z.success
    I=np.flatnonzero(z.x>.5)
    print(length,mass,p,'states',len(states),'value',round(-z.fun/scale,10),'number',len(I),[states[i] for i in I[:4]],flush=True)


if __name__=='__main__':
    for p in [.75,.55,.4]:
        for l in range(3,10):
            for k in sorted(set([l//2,l,min(2*l,11)])):
                if len(list(configs(k,l)))<20000:
                    check(l,k,p)
