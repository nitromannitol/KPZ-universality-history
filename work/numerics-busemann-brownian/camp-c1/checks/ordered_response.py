"""N4c, exact probabilities for two boundaries of the set of starts visiting 0."""
from response import hist,np
def laws(t,r,h):
    g,w=t
    # k=-index of start. As k increases terminal decreases.
    s=len(h)
    a=np.zeros((s,r+1,2),dtype=np.int64)
    for k in range(r+1):
        y=(g[:,None,:]+h[None,:,np.arange(r+1)-k]).argmax(axis=-1)
        a[:,k,0]=(y<=k).T@w
        a[:,k,1]=(y<k).T@w
    b=np.concatenate((np.zeros((s,1,2),np.int64),a,np.full((s,1,2),sum(w),np.int64)),axis=1)
    z=np.diff(b,axis=1)
    assert z.min()>=0
    return z[:,:,0],z[:,:,1]
if __name__=='__main__':
    rng=np.random.default_rng(44189523)
    for r in [2,3,4,5,6]:
        t=hist(r)
        trials=0
        for j in range(40):
            h=rng.integers(-28,20,size=(75,2*r+1),dtype=np.int16)
            h[:,0]=0
            a,b=laws(t,r,h)
            diff=a[:,:,None]*b[:,None,:]-b[:,:,None]*a[:,None,:]
            trials+=len(h)
            if np.triu(diff).min()<0:
                i,j,k=np.unravel_index(np.triu(diff).argmin(),diff.shape)
                print('violation',r,'with',h[i].tolist(),'at',j,k)
                print('counts',a[i].tolist(),b[i].tolist())
                break
        else: print('r',r,trials,'no failure')

