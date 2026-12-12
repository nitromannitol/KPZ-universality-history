from collections import defaultdict
from statistics import mean,stdev
from math import sqrt
import sys
groups=defaultdict(list)
for fn in sys.argv[1:]:
    for l in open(fn):
        n,d,s,t,m,e,w,b,*r=map(float,l.split())
        key=(int(n),d,int(t),int(m),int(e),w)
        v=r[::2]
        u=r[1::2]
        C=[y/2-x for x,y in zip(v,v[1:])]
        A=[x-y/4 for x,y in zip(C,C[1:])]
        groups[key].append((s,b,C,A,v,u))
def avg(xs):
    xs=list(xs)
    if len(xs)<2: return f'{mean(xs):.6f}'
    return f'{mean(xs):.6f}({stdev(xs)/sqrt(len(xs)):.6f})'
for key,data in sorted(groups.items()):
    n,d,t,m,e,w=key
    assert len(set(row[0] for row in data))==len(data)
    print(key,'replicas',len(data),'b',avg(z[1] for z in data),'objective',avg(z[1]+d*.5-d*d*.25 for z in data))
    print('k C A A(2k)-A(k) V(k)/k third(k)/k')
    for j in range(len(data[0][3])):
        diff=avg(z[3][j+1]-z[3][j] for z in data) if j+1<len(data[0][3]) else '-'
        print(2**j,avg(z[2][j] for z in data),avg(z[3][j] for z in data),diff,avg(z[4][j]/2**j for z in data),avg(z[5][j]/2**j for z in data))
