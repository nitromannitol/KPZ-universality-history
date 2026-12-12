import sys
import numpy as np

def summary(path):
    data=np.fromfile(path,dtype=np.uint64).astype(float)
    prol=data.sum()
    val=(np.arange(len(data))[:,None]>>np.arange(18))&1
    print(path,prol)
    a=((data*(val[:,0]-.5))[:,None]*val[:,1:]).sum(axis=0)/prol
    print('covariances',np.round(a,7))
    for fill in (0,1):
        hits=np.cumprod(val[:,1:]==fill,axis=1)*data[:,None]
        print('left of',fill,np.round((hits*val[:,0:1]).sum(axis=0)/hits.sum(axis=0),6))
        hits=np.cumprod(val[:,16::-1]==fill,axis=1)*data[:,None]
        print('right of',fill,np.round((hits*val[:,17:]).sum(axis=0)/hits.sum(axis=0),6))
    for pat in ('10','01','1010','1001','10110','101010'):
        s=sum(int(x)<<i for i,x in enumerate(pat))
        h=data[s::1<<len(pat)]
        print('after',pat,h.sum(),np.round((h[:,None]*val[s::1<<len(pat),len(pat):]).sum(axis=0)/h.sum(),6))

for path in sys.argv[1:]:
    summary(path)
