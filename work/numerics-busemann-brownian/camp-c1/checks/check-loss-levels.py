"""Fixed-slab checks of the crossing, deletion and pricing in result 174."""
from random import Random
from math import inf

random = Random(174)
counts = {"ages":0,"crossings":0,"restricted":0,"upper_only":0,"loss":0}

def check_slab(n,k,low):
    stations=range(-n,k+1)
    h=[None]*(n+1)
    w=[{i:random.randint(low,5) for i in stations} for _ in range(n)]
    h[n]={i:random.randint(-7,7) for i in stations}
    for j in reversed(range(n)):
        h[j]={i:w[j][i]+max(h[j+1].get(i-1,-inf),h[j+1][i])
              for i in range(-j,k+1)}
    f,g=h[0][0],h[0][k]
    z=f-g
    def backward(q,m):
        return {i:max(q.get(i,-inf)+w[m].get(i,0),q.get(i+1,-inf)+w[m].get(i+1,0))
                for i in range(-m-1,k+1)}
    l,r={0:0},{k:0}
    def upper(l,r,m,t):
        return max([0]+[min(l[i]-r.get(i,-inf)-z,t+h[m][i]+l[i]-f)
                        for i in l if l[i]>-inf])
    for m in range(n-1):
        s=m+1
        la,ra=backward(l,m),backward(r,m)
        y,old=h[s],h[s+1]
        j=max(ra,key=lambda i:(old[i]+ra[i],-i))
        d=g-old[j]-ra[j]
        c=d+max(-w[s][j],0)
        assert c>=0
        for inc in range(-8,18):
            lam=z+inc+.5
            x=max(i for i in l if l[i]>r.get(i,-inf)+lam)
            xn=max(i for i in la if la[i]>ra.get(i,-inf)+lam)
            a=l[x]+w[m][x]
            b=r.get(x+1,-inf)+lam+w[m][x+1]
            score={i:max(la[i],ra[i]+lam) for i in la}
            left=max(h[m][i]+l[i] for i in l if i<=x)
            new=max(y[i]+la[i] for i in la if i<=xn)
            assert left>=new
            if a<b:
                assert xn==x-1
                assert left==max(new,y[x]+a)
            else:
                assert left==new
            right=max(old[i]+ra[i] for i in ra if i>xn)
            gamma=g-right
            counts["ages"]+=1
            for shift in [0,3]:
                plus=0 if a>=b else max(0,y[x]+a-max(
                    max(y[i]+score[i] for i in score if i<x),
                    shift+max(old[i]+score[i] for i in score if i>=x)))
                length=0
                if left>new:
                    assert lam>z
                    counts["loss"]+=1
                    length=max(0,min(gamma-shift,g+lam-new)-(g+lam-left))
                assert plus==length
            if lam<z:
                continue
            for t in [inc+1.25,inc+3.25,inc+9.25,inc+17.25]:
                crossing=new<g+lam-t<=left
                assert crossing==(upper(la,ra,s,t)<lam-z<=upper(l,r,m,t))
                if not crossing:
                    continue
                counts["crossings"]+=1
                counts["restricted"]+=j<=xn
                counts["upper_only"]+=gamma>t>=d
                assert d<=gamma
                assert gamma<=t or c>t
                if low==0:
                    assert (d>t)==(gamma>t)
        l,r=la,ra

for _ in range(240):
    for low in (-9,0):
        check_slab(12,random.randint(1,6),low)
print(counts)
