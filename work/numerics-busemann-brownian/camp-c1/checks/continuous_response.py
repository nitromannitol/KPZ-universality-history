"""N4b. Random terminal data for uniform slab weights.
Find large deviations from log-concavity, unimodality and decreasing overlap.
A second independent larger run checks apparent violations, with fixed profiles.
"""
import numpy as np

def samples(r,count,rng):
    n=count
    a=np.zeros((n,2))
    for t in range(2,r+1):
        w=a+rng.random((n,t))
        a=np.column_stack((w[:,0],np.maximum(w[:,:-1],w[:,1:]),w[:,-1]))
    return a

def build(r,G,grid):
    s=G.shape[0];gnum=len(grid)
    mats=np.empty((2*r+1,gnum,r+1,s//8),dtype=np.uint8)
    mats.fill(255)
    for j in range(-r,r+1):
        if j==0:continue
        a,b=max(0,-j),min(r,r-j)+1
        x=G[:,a:b].T-G[:,a+j:b+j].T
        mats[j,:,a:b,:]=np.packbits(x[None,:,:]>grid[:,None,None],axis=2)
    return mats

def scores(z):
    a=z.astype(np.float64)
    loc=(np.sqrt(a[:,2:]*a[:,:-2])-a[:,1:-1]).max(1)
    un=(np.minimum(np.maximum.accumulate(z,1),np.maximum.accumulate(z[:,::-1],1)[:,::-1])-z).max(1)
    cor=np.array([(a[:,:a.shape[1]-i]*a[:,i:]).sum(1) for i in range(a.shape[1])])
    fail=(cor[1:]-cor[:-1]).max(0)
    return np.column_stack((loc,un,fail))

def search(r,n,rng):
    G=samples(r,n,rng)
    grid=np.arange(-20,16)*.1
    tbl=build(r,G,grid)
    best=np.full(3,-1.)
    examples=[None]*3
    lut=np.array([bin(i).count("1") for i in range(256)],dtype=np.uint8)
    for ii in range(125):
        m=32
        hh=rng.integers(0,27,size=(m,2*r+1))
        if ii%2:hh[:,r+1:]=hh[:,r:0:-1]
        if ii%5==0:hh[:,1+r//2:1+(r//2+r)]=0
        if ii%4==0:
            for j in range(m):
                hh[j]=0
                ix=rng.choice(np.arange(1,r+1),2)
                hh[j,[ix[0],-ix[1]]]=rng.integers(16,36,size=2)
        hh[:,0]=20
        a=tbl[1,hh[:,1]].copy()
        for dx in range(2,2*r+1):a&=tbl[dx,hh[:,dx]]
        z=lut[a].sum(2)/n
        v=scores(z)
        for i,ix in enumerate(v.argmax(0)):
            if best[i]<v[ix,i]:
                best[i]=v[ix,i]
                examples[i]=(grid[hh[ix]],z[ix])
    return best,examples

def trial(r,hh,rng):
    g=[]
    for j in range(32):
        G=samples(r,32768,rng)
        z=np.empty((len(hh),r+1))
        for i in range(r+1):
            vals=hh[:,np.arange(r+1)-i]
            z[:,i]=(np.max(G[None,:,:]+vals[:,None,:],axis=2)==G[None,:,i]).mean(axis=1)
        g.append(z)
    a=np.array(g)
    print('recheck',scores(a.mean(0)).diagonal())
    for j in range(len(hh)):
        print(' ',a.mean(0)[j].round(5),'SE',a.std(0,ddof=1)[j].round(5)/np.sqrt(len(a)))

if __name__=='__main__':
    rng=np.random.default_rng(1472231)
    for r in [4,7,11]:
        best,ex=search(r,8192,rng)
        print('r',r,'best',best)
        for h,z in ex: print('  terminal',h.round(2).tolist(),'p',z.round(4))
        trial(r,np.array([x[0] for x in ex]),rng)

