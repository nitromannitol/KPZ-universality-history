import sys
import numpy as np
# The data are for density one
def read(path):
    p=.75 if '.75' in path else .5
    r=(1-p)/p
    la=1/(1+np.sqrt(r))
    z=np.arange(280)
    inp=(1-la)/(1-(1-r)*la)*la**z
    inp[1:]*=r
    x=np.fromfile(path,dtype=np.uint64).reshape(-1,8,280)[1:].astype(float)
    n=x[:,1].sum(axis=1)
    assert x[:,:,-1].max()==0
    x/=n[:,None,None]
    each=[]
    for j in [1,3]:
        delta=np.array([np.convolve(a,inp)[:280]-b for a,b in zip(x[:,j],x[:,j+1])])
        # Equal means in the exact law, use lower tails for low cutoffs
        d=delta@np.maximum(z-z[:,None],0)
        d2=delta@np.maximum(z[:,None]-z,0)
        mean=x[:,j]@z+1
        dd=np.where(z<mean[:,None],d,d2)
        each.append(dd)
    a,b,c,h,k=x[:,0,:5].T
    return c-a*b,h/k,each
for i in range(1,len(sys.argv),2):
    u,v=map(read,sys.argv[i:i+2])
    print(sys.argv[i])
    for j in [0,1]:
        print('cov' if j==0 else 'cond0',np.round((u[j]+v[j])/2,5))
    for y in range(2):
        a,b=u[-1][y],v[-1][y]
        opt=np.unravel_index(np.argmin(a),a.shape)
        print('min',y,(opt[0]+1,opt[1]),a[opt],b[opt])
