import numpy as np
from sys import argv
for path in argv[1:]:
    print(path)
    z=np.fromfile(path).reshape(-1,24,24,3).sum(0)
    n,l,d=z.sum(1).T
    m=l/n
    v=z[:,:,1]-m[:,None]*z[:,:,0]
    print('mean',m[:2],(d/n)[:2])
    c=(v*np.arange(24)).sum(1)/n
    print('covariance (departure clipped to 23)',np.round(c,6))
    q=v[:,::-1].cumsum(1)[:,::-1]
    r=z[:,::-1,0].cumsum(1)[:,::-1]
    for t in (1,2,4,6):
        print('departure>=',t,np.round((q/r.clip(min=1))[:10,t],5))
