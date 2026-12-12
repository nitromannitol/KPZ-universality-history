import math
from itertools import product, combinations
from fractions import Fraction
from functools import cache

exec(open('local_mixed.py').read().split('out = {}')[0])
x = list(product((0,1), repeat=size))
index = {u:i for i,u in enumerate(x)}
transitions = [[index[update(u,j)] for j in range(size)] for u in x]
terms = [(i,j,k,index[update(u,j)],index[update(u,k)],index[update(update(u,j),k)])
          for i,u in enumerate(x) for j,k in combinations([l for l in range(size) if active(u,l)],2)]
den = math.lcm(*(d**3 for d in range(1,size)))
for name,idx in [('n2',0),('n3',1),('n4',2),('weighted',3)]:
    g = [int(den*energy(u)[idx]) for u in x]
    seen = False
    T = 256
    values = []
    for t in range(T+1):
        diff = [g[i] + g[f] - g[d] - g[e] for i,j,k,d,e,f in terms]
        if max(diff)>0 and not seen:
            ix=diff.index(max(diff))
            i,j,k,*_=terms[ix]
            print(name, 'first', t, ''.join(map(str,x[i])), j,k, str(Fraction(max(diff),den*size**t)))
            seen=True
        values.append([b/(den*size**t) for b in diff])
        g = [sum(g[j] for j in row) for row in transitions]
    if not seen: print(name,'no fixed-count violation')
    peak = 0.
    for s in [0.125,0.25,0.5,1.,1.5,2.,3.,4.,6.,8.,10.,12.,14.,16.]:
        p=math.exp(-size*s)
        score=[0.]*len(terms)
        p=math.exp(-size*s)
        score=[0.]*len(terms)
        for t,row in enumerate(values):
            for j,u in enumerate(row): score[j]+=p*u
            p*=size*s/(t+1)
        if max(score)>peak:
            peak=max(score)
            i,j,k,*_=terms[score.index(peak)]
            where = (s, ''.join(map(str,x[i])), j,k)
    if peak: print(name,'peak',peak,where)
    else: print(name,'no positive Poisson-grid value')
