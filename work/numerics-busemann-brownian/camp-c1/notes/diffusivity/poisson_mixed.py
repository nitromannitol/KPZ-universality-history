from fractions import Fraction as Q
from itertools import combinations

def active(x,i):
    return x[i-1] == 0 and x[i] == 1

def step(x,i):
    if not active(x,i): return x
    y=list(x)
    y[i-1], y[i] = 1,0
    return tuple(y)

def canon(x):
    return min(x[i:] + x[:i] for i in range(len(x)))

def solve(A,B):
    n=len(A)
    M=[a+b for a,b in zip(A,B)]
    for i in range(n):
        k=next(l for l in range(i,n) if M[l][i])
        M[i],M[k]=M[k],M[i]
        z=M[i][i]
        M[i]=[v/z for v in M[i]]
        for j in range(n):
            z=M[j][i]
            if i!=j and z:
                M[j]=[a-z*b for a,b in zip(M[j],M[i])]
    return [a[n:] for a in M]

def check(size, count):
    words=[tuple(int(i in A) for i in range(size)) for A in combinations(range(size),count)]
    orbit=[canon(u) for u in words]
    x=sorted(set(orbit))
    index={u:i for i,u in enumerate(x)}
    L=[[Q(0)]*len(x) for _ in x]
    pairs=[]
    for ix,u in enumerate(x):
        acts=[j for j in range(size) if active(u,j)]
        for j in acts:
            L[ix][index[canon(step(u,j))]]-=1
            L[ix][ix]+=1
        for i,j in combinations(acts,2):
            pairs.append((ix,index[canon(step(u,i))],index[canon(step(u,j))],index[canon(step(step(u,i),j))],i,j))
    F=[]
    for u in x:
        tests=[]
        names=[]
        for n in range(2,size//2+1):
            S=[sum((u+u)[i:i+n]) for i in range(size)]
            for power in (2,4):
                tests.append(sum((h-Q(count*n,size))**power for h in S))
                names.append((str(power),n))
            for k in range(1,min(count,n)):
                tests.append(sum(max(h-k,0) for h in S))
                names.append(('h'+str(k),n))
        F.append(tests)
    means=[Q(sum(row[index[u]] for u in orbit),len(orbit)) for row in zip(*F)]
    F=[[a-b for a,b in zip(row,means)] for row in F]
    L[0][0]+=1
    U=solve(L,F)
    L[0][0]-=1
    assert all(sum(row[k]*U[k][j] for k in range(len(x)) if row[k])==f[j] for row,f in zip(L,F) for j in range(len(names)))
    D=[[U[a][i]+U[d][i]-U[b][i]-U[c][i] for a,b,c,d,p,q in pairs] for i in range(len(names))]
    print('size',size,count,'orbits',len(x))
    def witness(w):
        v,i=max((max(D[j]),j) for j in w)
        ix,_,_,_,p,q=pairs[D[i].index(v)]
        return (names[i], round(float(v),9), ''.join(map(str,x[ix])),p,q)
    for kind in ('2','4','h'):
        print(kind,witness([i for i,(power,n) in enumerate(names) if power.startswith(kind)]))
    print('square', *[round(float(max(D[i])),6) for i,(power,n) in enumerate(names) if power=='2'])

for size in range(4,13):
    for count in range(2,size//2+1): check(size,count)
