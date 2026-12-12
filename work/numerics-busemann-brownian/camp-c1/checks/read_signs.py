import json,numpy as np
for f in open("ring_signs.jsonl"):
    r=json.loads(f); a=np.array(r['estimate']);se=np.array(r['se'])
    h=r['thresholds']; w=len(h)
    print('Law',r['law'],'mean',r['mean'],'I,J,C0,corner',a[:4].round(6))
    print(' raw Adj blocks',a[4:14].round(6),'se',se[4:14].round(6))
    print(' lags',a[14:23].round(6),'se',se[14:23].round(6))
    for i,l in enumerate(['corner','row']):
        u=23+i*w*w;b=a[u:u+w*w].reshape((w,w));s=se[u:u+w*w].reshape((w,w))
        ix,jx=np.unravel_index(np.argmin(b),b.shape);iy,jy=np.unravel_index(np.argmax(b),b.shape)
        print(' ',l,'min %.6g ± %.4g at %.5g %.5g, max %.6g ± %.4g at %.5g %.5g'%(b[ix,jx],s[ix,jx],h[ix],h[jx],b[iy,jy],s[iy,jy],h[iy],h[jy]))

