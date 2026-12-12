"""N5. Run after building ring.c, as OPENBLAS_NUM_THREADS=1 python3 hinges.py >hinges.jsonl.
The C code increases its index toward the left. Horizontal sums use current and
previous indices. Vertical sums use the current and previous recorded rows.
"""
import numpy as np
import subprocess,json,concurrent.futures
N=4096;burn=20000;rows=1536;extra=16
scales=[1,2,4,8,16]
def experiment(law,mu,seed):
    out={}
    with subprocess.Popen(['./ring',*map(str,[law,N,mu,burn,1,rows+extra,seed])],stdout=subprocess.PIPE) as p:
        buf=np.frombuffer(p.stdout.read(16*extra*N),np.float64).reshape(extra,N,2)
        for i in range(0,rows,64):
            buf=np.concatenate((buf[-extra:],np.frombuffer(p.stdout.read(16*64*N),np.float64).reshape(64,N,2)))
            x=buf[extra:,:,0]-mu
            x=x-x.mean(1,keepdims=True)
            y=buf[:,:,1]
            sx,sy=np.zeros_like(x),np.zeros_like(x)
            for j in range(extra):
                sx+=np.roll(x,j,axis=1)
                sy+=y[extra-j:extra-j+64]
                m=j+1
                if m in scales:
                    if law==4:thr=np.array([0,.01,.1,.2,.4,.6,1,1.5,2,2.5,3,4,5,6,7,8,9,10,11,13,15,20,25,30,45,60])
                    elif law==1:thr=np.array([.01,.05,.1,.3,.5,.75,.9,1.,1.3,1.6,2,3,4,5,6,8,10,12,15,18,25])
                    else:thr=np.array([.01,.05,.1,.3,.6,1.,2.,3.,4.,6.,9.,12.,15.,18.,20.,24.,28.,32.,40.,48.,64.,80.,96.])
                    z=np.searchsorted(thr,sy.ravel(),side='left')
                    for n in sorted({1,m}):
                        t=sx if n==m else x
                        def hist(w):
                            return np.bincount(z,weights=w.ravel(),minlength=len(thr)+1).cumsum()
                        a=hist(t); b=hist(t*sy)
                        u=np.stack([a[:-1],thr*a[:-1]-b[:-1],np.full(len(thr),-b[-1])])
                        fac=1
                        out[(n,m)]=out.get((n,m),0)+u*fac
        assert p.wait()==0
    return thr,{str(k):v/(N*rows) for k,v in out.items()}
def group(case):
    law,mu=case
    seeds=list(range(122601+law*100,122609+law*100))
    with concurrent.futures.ThreadPoolExecutor(2) as pool:
        vals=list(pool.map(lambda s:experiment(law,mu,s),seeds))
    first=vals[0]
    q=dict(N=N,burn=burn,rows=rows,law=law,mean=mu,seeds=seeds,thresholds=first[0].tolist(),est={},se={})
    for k in first[1]:
        v=np.array([x[1][k] for x in vals])
        q['est'][k]=v.mean(0).tolist()
        q['se'][k]=(v.std(0,ddof=1)/np.sqrt(len(v))).tolist()
    return q
for case in [(4,.4),(1,.8),(0,2)]:
    print(json.dumps(group(case)),flush=True)

