import math
def C(n,m): return math.comb(n,m) if 0<=m<=n else 0
def D(n,m): return C(n,m)**2-C(n,m+1)*C(n,m-1)
def check(path):
    for line in open(path):
        if line.startswith('n='):
            n,m=[int(t.split('=')[1]) for t in line.split()[:2]]
            L=n-2;a=m-1
            d=m*(n-m)/n/(n-1)
            P=d*a*(L-a)/L/(L-1)
            Z=D(L,a)
            Q=[sum(D(t-1,h)*D(L-t-1,a-1-h) for h in range(t)) for t in range(1,L)]
            assert sum(Q)==D(L,a)-D(L-1,a)-D(L-1,a-1)
            dif=0
            lo=1
        else:
            k,c,res,*M=line.split()
            k,c,res,M=int(k),float(c),float(res),list(map(float,M))
            w=lambda t:1-2*t/(n-1)
            weighted=sum(w(j)*value for j,value in enumerate(M,2))
            prediction=P*w(k)-d/(2*Z)*sum(Q[k-1:len(Q)+1-k])
            dif=max(dif,abs(c-prediction),abs(weighted-prediction))
            lo=min(lo,min(M))
            if k==n//2-1: print(n,m,'max diff',dif,'min M',lo)
if __name__=='__main__': check('matrix.txt')
