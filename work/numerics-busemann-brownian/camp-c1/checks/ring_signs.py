"""N1. Run in checks/. Use gcc -O3 -std=c11 -o ring ring.c -lm then
OPENBLAS_NUM_THREADS=1 nice -n 10 python3 ring_signs.py >ring_signs.jsonl
The mapping uses a row read right-to-left. A moving lag of one points left.
Errors are empirical standard errors across independent simulation seeds.
"""
import numpy as np
import json,sys,subprocess
from concurrent.futures import ThreadPoolExecutor
N,B,E,R=4096,24000,53,192
CASES=[(0,2.),(1,.8),(2,.27),(3,.31),(4,.4),(5,.35),(2,.50),(4,.8),(6,.91),(1,1.15),(3,.57)]
THR=[[.01,.1,.2,.5,1.,2,3,4,6],[.001,.03,.10,.25,.5,.75,.9,1.,1.25,1.5],[0.,1.,2.,3.],[.005,.03,.06,.099,.3,.7,1.,1.1,1.5,2],[0.,.05,.1,.3,.5,1,2,3,4,6],[.0001,.01,.05,.2,.5,.8,1,1.3,1.6],[0.,1.,2.,3.]]
LENGTHS=[(1,1),(2,2),(4,4),(8,8),(1,4),(2,8),(8,16),(16,16),(32,32),(1,32)]
def run(case,seed):
    law,mu=case
    cmd=['./ring']+list(map(str,[law,N,mu,B,E,R,seed]))
    both=np.frombuffer(subprocess.check_output(cmd),np.float64).reshape(R,N,2)
    x,y=both.transpose(2,0,1).copy()
    h=THR[law]
    # Covariances of 1{I>threshold} with 1{J<=threshold} and 1{I'>threshold}.
    def Q(a,b):
        w=len(h)+1
        code=np.searchsorted(h,a,side="left").ravel()*w+np.searchsorted(h,b,side="left").ravel()
        hist=np.bincount(code,minlength=w*w).reshape((w,w))/code.size
        return (hist-np.outer(hist.sum(1),hist.sum(0))).cumsum(0).cumsum(1)[:-1,:-1]
    out=[x.mean(),y.mean(),x.var(),-((x-x.mean())*(y-y.mean())).mean()]
    xc=x-x.mean()
    sums=np.cumsum(np.column_stack((np.zeros(R),xc,xc[:,:64])),axis=1)
    for l,r in LENGTHS:
        d=sums[:,l:l+N];out.append(((d-sums[:,:N])*(sums[:,l+r:l+r+N]-d)).mean())
    for k in [1,2,3,4,8,16,32,64,128]:
        out.append((xc*np.roll(xc,k,axis=1)).mean())
    out.extend(-Q(x,y).ravel())
    out.extend(Q(x,np.roll(x,-1,axis=1)).ravel())
    return out
if __name__=='__main__':
    for idx,case in enumerate(CASES):
        seeds=list(range(231127+idx*100,231135+idx*100))
        with ThreadPoolExecutor(3) as pool:a=np.array(list(pool.map(lambda s:run(case,s),seeds)))
        print(json.dumps(dict(law=case[0],mean=case[1],N=N,burn=B,every=E,samples=R,seeds=seeds,lengths=LENGTHS,thresholds=THR[case[0]],estimate=a.mean(0).tolist(),se=(a.std(0,ddof=1)/np.sqrt(len(a))).tolist())),flush=True)

