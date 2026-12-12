"""Conditional means by displacement relative to a large queue. Use with far.cpp and density 1."""
import numpy as np,sys
def main():
    z=np.concatenate([np.fromfile(path).reshape(-1,26,81) for path in sys.argv[1:]])
    z=z[:,::-1].cumsum(1)[:,::-1]
    def val(z):
        v=z.sum(0)
        x=v/v[40]-1
        se=(z-z[:,40,None]*(1+x)).std(axis=0,ddof=1)*np.sqrt(len(z))/v[40]
        return x,se
    print('K  hits  mean[d=1:8]  mean[d=9:12,13:20,21:32]  cumulative[1:32]  mean[d=-1:-6]')
    for k in range(4,21):
        if z[:,k,40].sum()<2000:break
        x,se=val(z[:,k])
        print(k,int(z[:,k,40].sum()),*['%.4f'%w for w in x[41:49]],*['%.4f'%w for w in (x[49:53].mean(),x[53:61].mean(),x[61:73].mean(),x[41:73].sum())],*['%.4f'%w for w in x[39:33:-1]])
    for k in (8,10,12,14,16):
        x,se=val(z[:,k])
        im=x[44:53].argmax()+44
        print('threshold',k,'max d in 4..12',im-40,'mean excess',round(x[im],5),'approx se',round(se[im],5))
if __name__=='__main__':main()
