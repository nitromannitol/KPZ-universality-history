"""summarize N8 from checks/, with a formal simultaneous 99.9% band under ideal independent uniforms."""
import statistics as st, math
from collections import defaultdict
rows=defaultdict(list)
for line in open('n8_shape.tsv'):
    seed,n,*data=map(float,line.split())
    rows[int(n)].append(data)
def mean_se(l):
    return "%.7f +- %.7f"%(st.mean(l),st.stdev(l)/math.sqrt(len(l)))
for n,r in sorted(rows.items()):
    assert len(r)==96 and all(len(x)==104 for x in r)
    print(n, len(r),'left t, parabolic max, central',*[mean_se(l) for l in list(zip(*r))[:3]])
    d=[j*.01 for j in range(101)]
    means=[st.mean(l) for l in list(zip(*r))[3:]]
    q=[m+a/2-a*a/4 for a,m in zip(d,means)]
    j=max(range(len(q)),key=lambda j:q[j])
    print('dual best a=%.2f t=%.3f val=%.7f H=%.7f V=%.7f'%(d[j],.5-.5*d[j],q[j],means[j]+d[j],means[j]))
    t=math.sqrt(math.log(2*101*5*1000)/(2*n*len(r)))
    b=math.sqrt(math.log(n+1)/(2*n))
    possible=[i for i in range(100) if max(q[i],q[i+1])+b+2*t+.0001/16>=q[j]]
    print('formal ideal simultaneous band radius',round(t,6),'bias radius',round(b,6),
          'grid intervals within',min(possible)*.01,max(possible)*.01+.01)
    print('q(k/10)',*[round(q[i],6) for i in range(0,101,10)])
