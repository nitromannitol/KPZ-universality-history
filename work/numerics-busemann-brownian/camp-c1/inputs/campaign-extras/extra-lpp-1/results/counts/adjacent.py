"""Look for positive upper tail covariances of contiguous adjacent totals."""
import sys
import numpy as np

def checks(file1,file2):
    a=np.fromfile(file1,np.uint64).astype(float)
    b=np.fromfile(file2,np.uint64).astype(float)
    n=len(a).bit_length()-1
    bits=((np.arange(1<<n)[:,None] >> np.arange(n)) &1).astype(int)
    cols=np.column_stack([np.zeros(len(bits),dtype=int),bits.cumsum(axis=1)])
    tests=[]
    for l in range(1,n):
        for r in range(1,n-l+1):
            ids=cols[:,l]*(r+1)+cols[:,l+r]-cols[:,l]
            def table(data):
                arr=np.bincount(ids,weights=data,minlength=(l+1)*(r+1)).reshape((l+1,r+1))[::-1,::-1]
                arr=arr.cumsum(axis=0).cumsum(axis=1)[::-1,::-1]/data.sum()
                return arr[1:,1:]-arr[1:,0:1]*arr[0:1,1:]
            u,v=table(a),table(b)
            i,j=np.unravel_index(u.argmax(),u.shape)
            tests.append((u[i,j],v[i,j],l,r,i+1,j+1))
    print('max training tests', sorted(tests,reverse=True)[:7])
    print('both positive',len([1 for u,v,*rest in tests if u>1.e-14 and v>1.e-14]))
checks(*sys.argv[1:])
