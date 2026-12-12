import numpy as np,sys,itertools
def report(path):
    p,l=map(float,path.split('hist')[1].split('-'))
    dat=np.fromfile(path,float)
    N=round(len(dat)**(1/3))
    dat=dat.reshape(N,N,N)
    r=(1-p)/p
    c=(1-l)/(1-(1-r)*l)
    prior=c*l**np.arange(N)
    prior[1:]*=r
    delta=prior[:,None,None]*dat.sum(axis=0)-dat
    print('param',p,l,'mass',dat.sum(),'mean diff',np.arange(N)@delta.sum(axis=(1,2)))
    k=30
    lo=delta[:k].cumsum(axis=0).cumsum(axis=0)
    a,b=np.indices((N,N))
    filt=(a+b<k+22)
    a,b=a[filt],b[filt]
    low=np.concatenate((np.zeros((1,len(a))),lo[:,filt]))
    vals=[]; tt=np.arange(1,k+1)[:,None]; u=np.arange(len(a))
    for i,j in itertools.combinations_with_replacement(range(0,19),2):
        y=np.maximum(0,np.maximum(a-i,a+b-j))
        w=low[(tt-y).clip(min=0),u].sum(axis=1)
        if j: vals += [(v,i,j,h+1) for h,v in enumerate(w)]
    print('smallest',min(vals),'strongest near',min(v for v in vals if v[-1]<=8))
for path in sys.argv[1:]:report(path)
