"""Read split.tsv. Means and empirical standard errors use the independent seeds.
c = within-copy adjacent block covariance
p = cross-copy adjacent block covariance
v = within-copy variance of either block
r = cross-copy product on the same block
k0, k1, k2 = covariance of vertical differences divided by two, at 0,N,2N
beta = unproved finite-size adjustment v(128)/128 * N^2/ring_size
"""
from collections import defaultdict
import statistics
import math
d=defaultdict(dict)
for line in open("split.tsv"):
    mu,seed,T,N,*row=line.split()
    row=tuple(map(float,row))
    c,p,v,r,k0,k1,k2,beta=row
    assert abs(c-p+k0-2*k1+k2)<1e-7 and abs(v-r-2*(k0-k1))<1e-7
    d[float(mu),int(T),int(N)][int(seed)]=row
assert len(d)==160 and all(len(r)==8 for r in d.values())
def se(y):
    return statistics.stdev(y)/math.sqrt(len(y))
def fmt(y):
    return f"{statistics.mean(y):.6f}({se(y):.6f})"
def col(mu,T,N,j):
    return [r[j] for r in d[mu,T,N].values()]
for mu in (.8,1.35):
    print("mu",mu)
    print("T k0 ratio k(16)/k0 k(64)/k0")
    for q in range(10):
        T=1<<q
        x=col(mu,T,1,4)
        print(T,fmt(x),fmt([a/b for a,b in zip(x,col(mu,T//2,1,4))]) if q else " - ",
              *(fmt([a/b for a,b in zip(col(mu,T,N,5),x)]) for N in (16,64)))
    print("N T c p v r k(N) k(2N) beta p+beta")
    for h in range(8):
        N=1<<h
        for q in range(10):
            T=1<<q
            rows=d[mu,T,N]
            print(N,T,*(fmt(col(mu,T,N,j)) for j in (0,1,2,3,5,6,7)),
                  fmt([r[1]+r[7] for r in rows.values()]))
