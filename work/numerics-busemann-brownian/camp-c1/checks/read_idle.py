"""Independent seed errors and deviations from I2 for N7. No correction in raw numbers."""
from statistics import mean,stdev
from math import sqrt
from collections import defaultdict
def se(x):
    return stdev(x)/sqrt(len(x))
def col(x):
    return f"{mean(x): .6f} ({se(x):.6f})"
table=defaultdict(list)
with open("idle.tsv") as f:
    next(f)
    for line in f:
        mu,seed,m,n,I,D,N,pd,pn,c,b=map(float,line.split())
        table[(mu,int(m),int(n))].append((I,D,N,D-I-pd,N-I-pn,c,b,N+c,D+c))
print("mu m n reps   I (SE)    D (SE)    N (SE)    diffD (SE)   diffN (SE)   correction (SE)    b_n (SE)    N+c (SE)   D+c (SE)")
for key,rows in table.items():
    if len(rows)>=2:
        print(*key,len(rows),*(col(x) for x in zip(*rows)))

