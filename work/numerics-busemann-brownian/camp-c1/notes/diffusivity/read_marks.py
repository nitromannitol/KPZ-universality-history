"""D1 processing. Run in the same directory with Python 3."""
import csv
from collections import defaultdict
from pathlib import Path
from statistics import mean, stdev
groups=defaultdict(list)
for file in sorted(Path("d1").glob("run-*.csv")):
    for row in csv.DictReader(file.open()):
        key=tuple(int(row[x]) for x in ('law','n','r','mult'))
        ac,zc,vc=(tuple(float(row[p+str(j)]) for j in [1,2]) for p in 'AZV')
        groups[key].append((ac[1]-ac[0],zc[0]-zc[1],mean(vc)/key[1]))
def summary(key):
    a,z,v=map(list,zip(*groups[key]))
    k=len(a)
    def err(xs):
        return stdev(xs)/k**.5 if k>=2 else float('nan')
    b=mean(z)/mean(a) if mean(a) else float('nan')
    d=err([u-b*w for u,w in zip(z,a)])/abs(mean(a)) if mean(a) else float('nan')
    return k,mean(a),err(a),mean(z),err(z),b,d,mean(v),err(v)
print("law n r L/r k A_gain se Z_loss se ratio se V/n se")
for key in sorted(groups):
    print(*key, *[f'{x:.6g}' for x in summary(key)])
