from collections import defaultdict
from statistics import mean,stdev
import sys
def est(data):return '%.6f(%.6f)'%(mean(data),stdev(data)/len(data)**.5)
res=defaultdict(list)
for path in sys.argv[1:]:
    for line in open(path):
        mu,a,b,x,y,z,f=line.split()
        res[mu,int(a),int(b)].append(tuple(map(float,(x,y,z,f))))
for mu in sorted({m for m,_,_ in res}):
    print('mu=',mu)
    print('d E[T_d-1/2] E[(T_d-1/2)^2] overlap(1,d) overlap(d,d+1) overlap(d,2d)')
    for d in [1,2,4,8,16,32,64,128,256,512]:
        print(d,*[est([x[i] for x in res[mu,a,b]]) if res[mu,a,b] else '-' for a,b,i in [(d,d,0),(d,d,2),(1,d,2),(d,d+1,2),(d,2*d,2)]])
