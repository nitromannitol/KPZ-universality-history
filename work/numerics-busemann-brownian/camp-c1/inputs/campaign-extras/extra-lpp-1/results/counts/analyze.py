"""Analyze two independent runs of threshold.cpp at density 1, B=20."""
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog
import sys
def data(path):
    z=np.fromfile(path).reshape(20,-1)
    i=0
    for shape in ((6,33),(4,33,33),(10,)*4):
        k=2*np.prod(shape)
        yield z[:,i:i+k].reshape((20,)+shape+(2,))
        i+=k
    assert z.shape[1]==i

def maximum(a):
    weights=a[...,1]-a[...,0]
    indices=np.arange(weights.size).reshape(weights.shape)
    edges=[]
    for d in range(weights.ndim):
        x=indices.swapaxes(0,d)
        edges.append(np.stack((x[:-1].ravel(),x[1:].ravel()),axis=1))
    edges=np.concatenate(edges)
    mat=coo_matrix((np.tile([1.,-1.],len(edges)),(np.repeat(np.arange(len(edges)),2),edges.ravel())),shape=(len(edges),weights.size))
    sol=linprog(-weights.ravel(),A_ub=mat,b_ub=np.zeros(len(edges)),bounds=[(0,1)]*weights.size,method='highs')
    assert sol.success
    return (sol.x>.5).reshape(weights.shape)
def report(a,b):
    n=np.sum(a[...,0])
    assert np.sum(a[...,1])==np.sum(b[...,1])==np.sum(b[...,0])==n
    f=maximum(a.sum(0))
    out=[]
    for z in (a,b):
        vals=z[:,f,:].sum(1)
        y=vals[:,1]-vals[:,0]
        out.append(('%d, %.0f +-%.0f'%(vals[:,0].sum(),y.sum(),y.std(ddof=1)*np.sqrt(len(y)))))
    print(f.shape,*out)
    if f.ndim==2 and 0<f.sum()<f.size:
        print('minimum',np.where(f.any(axis=1),f.argmax(axis=1),-1))
def main():
    for a,b in zip(data(sys.argv[1]),data(sys.argv[2])):
        if a.ndim==4:
            c=a+b
            cum=c[:, :,::-1].cumsum(axis=2)[:,:,::-1].sum(axis=0)
            print('threshold | n | E(other-1) at positions -3,-2,-1,1,2,3')
            for i in range(1,33):
                if cum[0,i,0]<1000:break
                print(i,int(cum[0,i,0]),np.round(cum[:,i,1]/cum[:,i,0]-1,5))
        if a.ndim==5:
            for x,y in zip(a.transpose(1,0,2,3,4),b.transpose(1,0,2,3,4)):
                report(x,y)
        if a.ndim==6: report(a,b)
if __name__=='__main__': main()
