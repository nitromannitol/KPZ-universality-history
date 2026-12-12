from collections import defaultdict
from statistics import mean, stdev
import sys
def estimates(values):
    return '%.5f(%.5f)'%(mean(values), stdev(values)/len(values)**.5)
data=defaultdict(list)
for path in sys.argv[1:]:
    rep=defaultdict(list)
    for row in open(path):
        t,m,p,b,v,h=row.split()
        rep[int(p),int(b),int(m)].append([float(v),float(h)])
    for k,x in rep.items():data[k].append([mean(c) for c in zip(*x)])
for p,b in sorted({(p,b) for p,b,m in data}):
    print(p,b,*[' '.join(estimates(c) for c in zip(*data[p,b,m])) for m in (1,2,3)])
