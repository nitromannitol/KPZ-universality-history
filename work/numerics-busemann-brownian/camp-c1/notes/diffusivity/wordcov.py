from functools import lru_cache
from statistics import mean,stdev
from math import sqrt
import itertools

nd=10
size=1<<nd
mask=size-1
hden=1024*4096
def rawdata(law,seed):
    with open(f'd8/w{law}-{seed}') as f:
        h=list(map(int,f.read().split()))[:size]
    assert sum(h)==hden
    @lru_cache(None)
    def p(a,b):
        r=mask^(a|b)
        if not r:return h[a]/hden
        c=r&-r
        return p(a|c,b)+p(a,b|c)
    c={}
    for n in range(1,nd):
        for m in range(1,nd+1-n):
            y=[]
            for w in range(size):
                a=(w&((1<<n)-1)).bit_count()
                b=((w>>n)&((1<<m)-1)).bit_count()
                y.append((a,b,h[w]))
            for i in range(1,n+1):
                for j in range(1,m+1):
                    e=sum(q for a,b,q in y if a>=i)/hden
                    f=sum(q for a,b,q in y if b>=j)/hden
                    g=sum(q for a,b,q in y if a>=i and b>=j)/hden
                    c[n,i,m,j]=(g-e*f,e,f)
    return p,c

def bitclass(u,v):
    if (u&-u)>(v&-v): u,v=v,u
    h=u.bit_length()
    if v&((1<<h)-1): return 'interlaced'
    return 'adjacent' if (v&-v)==1<<h else 'gap'
def word(t):
    a,b,s,r=t
    return ''.join(str(s) if a>>j&1 else str(r+2) if b>>j&1 else '-' for j in range(nd))
def score(e,f):
    return sqrt(max(1e-12,e*f*(1-e)*(1-f)))
def calc(p,a,b,s,r):
    e=p(a,0) if s else p(0,a)
    f=p(b,0) if r else p(0,b)
    g=p((a if s else 0)|(b if r else 0),(0 if s else a)|(0 if r else b))
    return ((2*s-1)*(2*r-1)*(g-e*f),e,f)
def summ(v):
    return f'{mean(v):.8g} {stdev(v)/sqrt(len(v)):.3g}'
for law in [0,1,2]:
    ps,cs=zip(*(rawdata(law,s) for s in range(12)))
    top={}
    def add(label,q,v):
        train=v[:6]
        u=mean(x[0] for x in train)
        e=mean(x[1] for x in train)
        f=mean(x[2] for x in train)
        if min(e,f,1-e,1-f)<.0001:return
        for kind,s in [('cov',u),('cor',u/score(e,f))]:
            key=label,kind
            if key not in top or top[key][0]<s:
                top[key]=(s,q,[x[0] for x in v[6:]])
    for q in cs[0]:
        add('count',q,[c[q] for c in cs])
    for a in range(1,size,2):
        b=mask^a
        while b:
            lab=bitclass(a,b)
            for s,r in itertools.product([0,1],repeat=2):
                q=a,b,s,r
                add(lab,word(q),[calc(p,*q) for p in ps])
            b=(b-1)&~a&mask
    print('law',law)
    for key,(s,q,v) in top.items():
        print(*key,q,'train',f'{s:.7g}','valcov',summ(v))
