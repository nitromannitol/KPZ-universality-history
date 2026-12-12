import sys
import numpy as np
lengths=[1,2,3,4,8,16,32,64]
def read(path):
    q=np.fromfile(path,dtype=np.uint64).astype(float).reshape(-1,8,280)
    assert q[:,:,-1].max()==0
    v=np.arange(280)[None,:]
    n=q.sum(axis=-1,keepdims=True)
    a=q/n
    m=(a*v).sum(axis=-1)
    assert np.max(abs(m-m[0]))<1.e-10
    u=a@np.maximum(v-v.T,0).T
    return u
for i in range(1,len(sys.argv),2):
    u,v=map(read,sys.argv[i:i+2])
    print(sys.argv[i],sys.argv[i+1])
    for j,l in enumerate(lengths):
        print(l,'at mean',np.round(u[[0,1,2,3,5,10,-1],j,l],6))
        for a,b in [(0,1),(1,2),(2,3),(3,5),(5,10),(10,-1),(0,-1)]:
            d=u[b,j]-u[a,j]
            t=d[1:].argmax()+1
            if d[t]>.00001 and v[b,j,t]-v[a,j,t]>.00001:
                print('  inc',a,b,t,round(d[t],6),round(v[b,j,t]-v[a,j,t],6))
