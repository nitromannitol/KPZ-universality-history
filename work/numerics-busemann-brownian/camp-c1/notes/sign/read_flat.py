from collections import defaultdict
from statistics import stdev,mean
D=defaultdict(list)
for line in open('flat.tsv'):
    kind,a,seed,h,k,*vals=line.split()
    D[(kind,float(a),int(h),int(k))].append(list(map(float,vals)))
for key, vals in sorted(D.items()):
    assert len(vals)==8
    print(*key,*['%+.7f(%.7f)'%(mean(t),stdev(t)/len(t)**0.5) for t in zip(*vals)])
