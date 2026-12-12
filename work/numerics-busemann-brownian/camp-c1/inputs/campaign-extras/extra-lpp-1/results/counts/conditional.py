import numpy as np,sys
def table(path,L):
    data=np.fromfile(path,dtype=np.uint64)
    p=data.reshape(-1,1<<L,2).sum(axis=0)
    return p[:,1]/p.sum(axis=1),p.sum(axis=1)
for L in range(2,12):
    u,n=table(sys.argv[1],L)
    v,m=table(sys.argv[2],L)
    pairs=[(i,i-(1<<r)) for i in range(1<<L) for r in range(L-1) if (i>>r)&3==2]
    a,b=max(pairs,key=lambda ij:(u[ij[1]]-u[ij[0]])*np.sqrt(min(n[ij[1]],n[ij[0]])))
    show=lambda k:bin(k)[2:].zfill(L)[::-1]
    print(L,show(a),show(b),round(u[b]-u[a],5),round(v[b]-v[a],5),m[a],m[b])
