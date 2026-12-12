"""N6. OPENBLAS_NUM_THREADS=1 python3 regress.py >regress.jsonl from checks/."""
import numpy as np,subprocess,json
from concurrent.futures import ThreadPoolExecutor
N=4096; burn=20000; rows=1024
edges=np.array([-6,-4,-2,-1,-.5,-.35,-.25,-.15,-.05,-.001,0,.001,.05,.15,.25,.29,.33,.35,.37,.4,.5,.6,.8,1.,1.5,2.,3.,4.,6.,8.,10.])
thr=np.array([0.,.1,.2,.35,.5,.7,1.,1.5,2.,3.,4.,6.])
def sim(l,m,seed):
    c=np.zeros((2,len(edges)+1,len(thr)+1))
    with subprocess.Popen(['./ring',*map(str,[l,N,m,burn,1,rows+1,seed])],stdout=subprocess.PIPE) as p:
        old=np.frombuffer(p.stdout.read(N*16),np.float64).reshape(N,2)
        for idx in range(rows//64):
            v=np.frombuffer(p.stdout.read(N*16*64),np.float64).reshape(64,N,2)
            d=np.searchsorted(edges,(v[:,:,0]-v[:,:,1]).ravel(),side='left')
            j=np.concatenate((old[None,:,1],v[:-1,:,1]))
            h=np.roll(v[:,:,0],1,axis=1)
            for f,y in enumerate([j,h]):
                z=np.searchsorted(thr,y.ravel(),side='left')
                code=d*(len(thr)+1)+z
                c[f]+=np.bincount(code,minlength=c[f].size).reshape(c[f].shape)
            old=v[-1]
        assert p.wait()==0
    return c
for l,m in [(4,.4),(1,.8),(0,2.)]:
    seeds=list(range(161386+l*20,161392+l*20))
    with ThreadPoolExecutor(2) as pool:
        a=np.array(list(pool.map(lambda u:sim(l,m,u),seeds)))
    print(json.dumps(dict(law=l,n=N,burn=burn,rows=rows,mean=m,edges=edges.tolist(),thr=thr.tolist(),seeds=seeds,hist=a.tolist())),flush=True)

