"""Summaries for D2, run in this directory."""
import csv
from collections import defaultdict
from pathlib import Path
from statistics import mean, stdev
groups = defaultdict(list)
for filename in sorted(Path("d2").glob("run*.csv")):
    for row in csv.DictReader(filename.open()):
        key = int(row['law']),int(row['t'])
        vals=[int(row[x]) for x in ['mass','survive','single','birth','death','turn','straight','biggap']]
        groups[key].append(vals)
def ratio(rows,i,j):
    x=[r[i] for r in rows]
    y=[r[j] for r in rows]
    if not mean(y): return float('nan'),float('nan')
    r=mean(x)/mean(y)
    s=stdev([v-r*w for v,w in zip(x,y)])/(len(x)**.5*mean(y)) if len(y)>=2 else float('nan')
    return r,s
print('law t seeds p_t se q_t se birth_by_death se turn_by_death se death_by_single se highgap_by_single se')
for key,rows in sorted(groups.items()):
    print(*key,len(rows),*[f'{u:.6g}' for i,j in [(1,0),(2,0),(3,4),(5,4),(4,2),(7,2)] for u in ratio(rows,i,j)])
