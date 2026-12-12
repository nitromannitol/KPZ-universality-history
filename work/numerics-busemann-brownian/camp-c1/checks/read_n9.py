"""N9. Errors across 8 independent simulation seeds only."""
from collections import defaultdict
from statistics import mean,stdev
from math import sqrt
def show(x):
    return "%+.6f(%.6f)"%(mean(x),stdev(x)/sqrt(len(x)))
r=defaultdict(list)
for line in open('n9.tsv'):
    a=line.split()
    j,seed,m,n=map(int,a[:4])
    h,z,v,c,f=map(float,a[4:])
    r[j,m,n].append((h,z,v/m,c,f,c-f))
assert len(r)==77 and all(len(a)==8 for a in r.values())
for j,b in enumerate(['U .8','U 1.25','U 1.445','U 1.65','Exp 2','U 1.445 long','U 1.445 long flat']):
    h,z,*_=zip(*r[j,1,1])
    print(b,'mean vertical',show(h),'forced reset',show(z) if j not in [0,4] else 'n/a')
    print("m n variance/m adjacent opposite difference")
    for (_,m,n),data in sorted(r.items()):
        if _==j: print(m,n,*[show(l) for l in list(zip(*data))[2:]])

