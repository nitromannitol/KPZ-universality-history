import sys,numpy as np
for path in sys.argv[1:]:
    z=np.fromfile(path).reshape(-1,32,72,2)
    v=z.sum(0); mean=v.sum(1)[0,1]/v.sum(1)[0,0]
    lo=v.cumsum(1); hi=v[:,::-1].cumsum(1)[:,::-1]
    print(path,'mean',mean,'log width, hits(empty), E[L0|empty]-mean, E[L0|small]-mean, min(low), max(high) at 50000+ hits')
    for r in [0,1,2,3,4,5,7,9,11,14,17,21,25,31]:
        a=lo[r,:,1]/lo[r,:,0].clip(1)-mean
        b=hi[r,:,1]/hi[r,:,0].clip(1)-mean
        print(r+1,int(v[r,0,0]),'%.4f %.4f %.5f %.5f'%(a[0] if v[r,0,0]>100 else np.nan,a[int((r+1)*mean*.4)],a[lo[r,:,0]>50000].min(),b[hi[r,:,0]>50000].max()))
