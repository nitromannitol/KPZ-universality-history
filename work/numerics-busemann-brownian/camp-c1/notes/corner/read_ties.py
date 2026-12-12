from statistics import mean,stdev
import math
from collections import defaultdict
a=defaultdict(list)
for row in open("ties.tsv"):
    d,seed,n,t,*stats=map(float,row.split())
    a[d,int(t)].append(stats)
for (d,t), rows in sorted(a.items()):
    print('%g %4d'%(d,t),' '.join('%.5g(%.2g)'%(mean(v),stdev(v)/math.sqrt(len(v))) for v in zip(*rows)))
