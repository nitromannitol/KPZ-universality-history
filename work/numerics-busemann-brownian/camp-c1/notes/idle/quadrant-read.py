import math, statistics
t=[-1.4,-1.1,-.9,-.7,-.5,-.3,-.15,0,.15,.3,.5,.7,.9,1.1,1.4]
def summary(values):
    vals=list(values)
    return statistics.mean(vals),statistics.stdev(vals)/math.sqrt(len(vals))
def parse(row):
    d,cov,cpm,*rest=map(float,row.split())
    h=[rest[i:i+16] for i in range(0,len(rest),16)]
    z=sum(rest)
    for i in range(16):
        for j in range(16):
            h[i][j]=h[i][j]/z+(h[i-1][j] if i else 0)+(h[i][j-1] if j else 0)-(h[i-1][j-1] if i and j else 0)
    return cov,cpm,[[h[i][j]-h[i][-1]*h[-1][j] for j in range(15)] for i in range(15)]
for f in range(2):
    a=[];data=[]
    for s in range(1,9):
        path=f'p5-{f}-{s}.txt'
        with open(path) as fp:
            a.append(list(map(float,fp.readline().split())))
            data.append([parse(row) for row in fp])
    print(f,'init')
    print('avg',*(summary(series) for series in zip(*a)))
    stats=[]
    for d,y in enumerate(zip(*data)):
        Q=[]
        for i in range(15):
          for j in range(15):
            mu,se=summary(z[2][i][j] for z in y)
            Q.append((mu/max(se,1e-11),i,j,mu,se))
        stats.append(Q)
        print('%2d %.7f %.7f %.7f %.7f'%(d,*summary(z[0] for z in y),*summary(z[1] for z in y)),
          *['[%.2f %.2f %.7f %.7f %.2f]'%(t[i],t[j],mu,se,Z) for Z,i,j,mu,se in (min(Q),max(Q))])
    for d in range(1,4):
        print('threshold lag',d,'x 1e4')
        for i in range(15):
            print(' '.join('%6.1f'%(q[3]*1e4) for q in stats[d][i*15:i*15+15]))
