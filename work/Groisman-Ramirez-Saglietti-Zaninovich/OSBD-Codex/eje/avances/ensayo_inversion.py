from bisect import bisect_left, bisect_right
from itertools import product
from random import Random
from collections import Counter

def insert(S,a):
    i=bisect_right(S,a)
    if i<len(S):
        r=S[i]
        S[i]=a
        return r
    S.append(a)
    return 0

def output(x):
    S=[]
    R=[insert(S,a) for a in x]
    return R,S

def inverse(R,P):
    P=P.copy()
    y=[]
    for r in R[::-1]:
        if r==0:
            if not P:
                return None
            y.append(P.pop())
        else:
            i=bisect_left(P,r)-1
            if i<0:
                return None
            y.append(P[i])
            P[i]=r
    return y[::-1]

def scores(x):
    first,second,body=[],[],[[]]
    gaps=[0]
    H=[[0]]
    for a in x:
        if not a:
            gaps.append(gaps[-1])
            H.append(H[-1])
            continue
        r=insert(first,a)
        if r:
            insert(second,r)
        if a==1:
            insert(second,1)
            body.append([])
        else:
            for p in body:
                insert(p,a)
        gaps.append(len(first)-len(second))
        H.append([len(first)-len(p)-j for j,p in enumerate(body)])
    return gaps,H

def verify(x,counts,show,nonlocal_shift=False):
    R,P=output(x)
    for i,r in enumerate(R[:-1]):
        if not r:
            continue
        choices=range(i+1,len(R)) if nonlocal_shift else range(i+1,i+2)
        for j in choices:
            if R[j]!=0:
                continue
            y=inverse(R[:i]+[0]+[r]+R[i+1:j]+R[j+1:],P)
            if y is None:
                continue
            x0=x[:i]+[0]+x[i:]
            y=y[:j+1]+[0]+y[j+1:]
            G,H=scores(x0)
            G2,H2=scores(y)
            g=min(min(G[i:j+3]),min(G2[i:j+3]))
            if g<1:
                continue
            counts["cases"]+=1
            if [k for k,a in enumerate(x0) if a==1]!=[k for k,a in enumerate(y) if a==1]:
                raise AssertionError((x,y,R,G,G2,g))
            for k in range(1,len(x)+2):
                if H[k]==H2[k]:
                    continue
                d,l=min((min(a,b),l) for l,(a,b) in enumerate(zip(H[k],H2[k])) if a!=b)
                region='prev' if k<i else 'next' if k>j+2 else 'in'
                if d>=g:
                    continue
                counts[region,d,g]+=1
                if d+1<g and not (region,g-d) in show:
                    print("DIF",region,'g',g,'d',d,'k',k,'entrada',l,x0,y,'R',R,'i,j',i,j,'G',G,G2,'H',H[k],H2[k],flush=True)
                    show.add((region,g-d))
def test(n,f,N=0):
    print(n,f,N)
    counts=Counter()
    show=set()
    rnd=Random(13)
    words=(product(range(1,f+1),repeat=n) if not N else (rnd.choices(range(1,f+1),k=n) for _ in range(N)))
    for x in words:
        verify(list(x),counts,show)
    print(counts.most_common(15))

if __name__=='__main__':
    test(9,3)
    test(9,4)
    test(30,4,20000)
    test(45,6,15000)
