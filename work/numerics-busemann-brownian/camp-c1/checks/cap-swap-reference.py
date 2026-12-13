"""Enumerate binary versions of the conditional integral after subtracting the second output."""
import numpy as np
import itertools

def cap_lookup(s,k):
    stations=np.arange(-s-1,k+1)
    allw=np.array(list(itertools.product((0,1),repeat=len(stations))))
    W=allw[:,None,:]
    U=allw[None,:,:]
    sentinel=-999
    def test(b,l,r):
        bias=np.array(list(b))
        Y=W[:,:,1:]+np.maximum(U[:,:,1:]+bias[1:],U[:,:,:-1]+bias[:-1])
        R=(W[:,:,1:]+bias[1:]+r).max(axis=2)
        z=R+R.T
        F=2*(Y+l).max(axis=2)
        G=2*(Y+r).max(axis=2)
        P=(2*l+np.minimum(2*Y,z[:,:,None]-2*r)).max(axis=2)
        J=F-P-G+z
        return tuple(int((V-V.T)[R>R.T].sum()) for V in [J,F-P,G])
    def ordinary(ages):
        l=np.array([0]+[sentinel]*k)
        r=l[::-1]
        for w in ages:
            l=np.maximum(np.r_[l+w,sentinel],np.r_[sentinel,l+w])
            r=np.maximum(np.r_[r+w,sentinel],np.r_[sentinel,r+w])
        return l,r
    def run():
        for i in range(256):
            h=np.zeros(len(stations)+1,dtype=int) if i<32 else np.random.randint(2,size=len(stations)+1)
            b=np.maximum(h[1:],h[:-1])
            ages=[np.random.randint(2,size=t+k+1) for t in range(s)]
            l,r=ordinary(ages)
            a=test(b,l,r)
            if a[0]>0:
                print(s,k,h,b,ages,l,r,a,len(allw)**2*2)
                return
        print(s,k,"none")
    run()
np.random.seed(5)
for p in [(1,1),(1,2),(2,1),(2,2),(3,1),(3,2)]:
    cap_lookup(*p)
