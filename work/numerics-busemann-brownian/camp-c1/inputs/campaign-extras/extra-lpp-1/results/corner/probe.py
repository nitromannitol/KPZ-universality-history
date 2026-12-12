from itertools import product
from pathlib import Path
X=[list(map(float,s.split())) for s in Path('bad-2-1.log').read_text().splitlines()[2:12]]
def score(W,f,right):
    a=[0]*11;x=[0]*10
    for t in range(9,-1,-1):
        for p in range(t+1):
            a[p]=W[t][p]+max(a[p],a[p+1]) if ((p>=f[t])==right) else -100000
        x[t]=a[t]
    return x[2]-x[3] if right else x[1]-x[0]
def cuts():
    for v in product([0,1],repeat=7):
        f=[1,2,2]
        for i in v:
            f.append(f[-1]+i)
        yield f
def test(W,U):
    vals=[]
    for f in cuts():
        for u in [0,U]:
            W[7][4]=u
            vals.append((f[7]<=4,u,score(W,f,True),score(W,f,False),f))
    for h in range(-2*U,0):
        best=[[(-1,[]) for j in range(2)] for _ in range(2)]
        for R,u,x,y,f in vals:
            if y>h:best[R][int(u>0)]=max(best[R][int(u>0)],(x,f))
        top=min(best[0][1][0],best[1][0][0])
        bot=max(0,best[1][1][0],best[0][0][0])
        if top>bot:
            return (2*bot+1,2*h+1,best)
for u in range(1,500):
    W=[[round(w*u) for w in row] for row in X]
    r=test(W,u)
    if r:
        print(u,r,W);break
U=u
def values(W,u):
    best=[-10000,-10000]
    W[7][4]=u
    for f in cuts():
        if score(W,f,False)>-3.5:
            best[f[7]<=4]=max(best[f[7]<=4],score(W,f,True))
    return best
def ok(W):
    a,b=values(W,0);c,d=values(W,4)
    return a<4<=b and c>=4>d
import random
random.seed(218)
from copy import deepcopy
idx=[(t,p) for t in range(10)for p in range(t+1)if (t,p)!=(7,4)]
W0=deepcopy(W); best=1e6
for trial in range(20):
    W=deepcopy(W0);random.shuffle(idx)
    for t,p in idx:
        a=W[t][p]
        for v in range(a):
            W[t][p]=v
            if ok(W):break
        else: W[t][p]=a
    W[7][4]=0
    cost=sum(map(sum,W))
    if cost<best:
        print('minimum',cost,W,[values(W,x/2) for x in range(9)],flush=True);best=cost
