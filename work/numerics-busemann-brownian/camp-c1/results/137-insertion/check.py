"""Auxiliary integer checks of the selection rule and the N inequality.
Run python3 check.py. Prices are doubled half-integers to avoid ties
between lists. Ties within one list are permitted.
"""
from itertools import product
from random import Random

NEG=-10**7
def layer(h,w):
    z={i:max(h.get(i-1,NEG),h.get(i,NEG))+v for i,v in w.items()}
    return {i:a for i,a in z.items() if a>NEG//2}

def score(h,L):
    return max(h[i]+v for i,v in L.items())

def backward(g,w):
    a={i:z+w[i] for i,z in g.items()}
    return {i:max(a.get(i,NEG),a.get(i+1,NEG))
            for i in a.keys()|{j-1 for j in a}}

def selected(w,T,L,R,price,s,bd):
    # All data except price are even. Both L and R are reachable from seed 0.
    original={-1:{0:0}}
    for t in range(T+1):
        original[t]=layer(original[t-1],w[t])
    left,right=L.copy(),{i:a+price for i,a in R.items()}
    used=set()
    g={T:left|right}
    x={T:bd}
    new={}
    for t in range(T,0,-1):
        b=x[t]
        assert all(i<=b for i in left if left[i]>right.get(i,NEG))
        assert all(i>b for i in right if right[i]>left.get(i,NEG))
        new[t]={}
        for i in g[t]:
            key=(t if i<=b else t-1,i)
            assert key not in used
            used.add(key)
            new[t][i]=w[key[0]][i]
        left=backward(left,new[t])
        right=backward(right,new[t])
        g[t-1]=backward(g[t],new[t])
        x[t-1]=b-int(left.get(b,NEG)<right.get(b,NEG))
    def cand(t,i):
        pos=t if i<=x[t] else t-1
        if i not in original[pos] or i not in g[t]:
            return NEG
        return original[pos][i]+g[t][i]+(s if i<=x[t] else 0)
    B=[max(cand(t,i) for i in g[t]) for t in range(T+1)]
    for t in range(1,T+1):
        b=x[t]
        assert B[t]>=B[t-1]
        others=max([NEG]+[cand(t,i) for i in g[t] if i!=b and i!=b+1])
        J=g[t][b]+new[t][b] if b in g[t] else NEG
        K=g[t][b+1]+new[t][b+1] if b+1 in g[t] else NEG
        p=original[t-2].get(b,NEG)
        q=original[t-2].get(b+1,NEG)
        c=original[t-1].get(b-1,NEG)+s
        r=original[t-1].get(b,NEG)+s
        assert B[t]==max(others,c+J,r+J,p+K,q+K)
        assert B[t-1]==max(others,c+J,q+K,p+K if J<K else r+J)
    if right[0]<left[0]:
        return 0
    assert x[0]<0 and B[0]==right[0]
    # Forward maximizer to L in the selected data.
    h={0:(0,[0])}
    for t in range(1,T+1):
        h={i:(a+new[t][i],path+[i])
           for i in new[t] if i in h or i-1 in h
           for a,path in [max(h.get(i,(NEG,[])),h.get(i-1,(NEG,[])))]}
    value,path=max((h[i][0]+L[i],h[i][1]) for i in L)
    assert value==left[0]
    tr=[i>x[t] for t,i in enumerate(path)]
    assert tr[0] and not tr[-1] and tr==sorted(tr,reverse=True)
    t=tr.index(False)
    assert path[t-1]==path[t]==x[t] and (t-1,x[t]) not in used
    extra=w[t-1][x[t]]
    assert B[T]-B[0]>=max(0,extra+s-(right[0]-left[0]))
    return 1

def integral(h,i,end,j,L,R):
    # Twice integral of X dQ_j on a single edge of the terminal motion.
    changes=end-h[i]
    start=score(h,R)-score(h,L)
    h[i]=end
    finish=score(h,R)-score(h,L)
    if i!=j:
        return 0
    # For a non-singleton list, split at all integral unit changes.
    step=1 if changes>=0 else -1
    h[i]-=changes
    ans=0
    while h[i]!=end:
        before=score(h,R)-score(h,L)
        h[i]+=step
        after=score(h,R)-score(h,L)
        ans+=step*(before+after)
    return ans

def direct(T,law,L,R,j,s):
    # Product enumeration for the ordinary T layers and two independent
    # first-layer marks. Use the same list of samples separately for the
    # two endpoints, as only expectations are compared.
    a=range(min(L),max(R)+1)
    loc=[(t,i) for t in range(1,T+1) for i in range(0,min(max(a),t+1)+1)]
    delta=0
    for data in product(law,repeat=len(loc)):
        w=[{} for _ in range(T+1)]
        for (t,i),v in zip(loc,data):
            w[t][i]=v
        h,k={0:0},{1:0}
        for t in range(1,T+1):
            h,k=layer(h,w[t]),layer(k,w[t])
        # First endpoint requires the layer variables from min L to j.
        terminal=list(range(min(a),j+1))
        for u,v in product(law,repeat=2):
            # Original seed changes before its neighbor rises.
            begin=2*(u+s)*(score(h,R)-score(h,L))
            b={i:h[i]+u+s for i in a}
            for z in range(min(b[i]-k[i] for i in a)+1,v+s+1):
                c={i:max(b[i],k[i]+z) for i in a}
                begin+=(c[j]-b[j])*(score(c,R)-score(c,L)+score(b,R)-score(b,L))
                b=c
            # Rescale both endpoint sums to use exactly two extra variables.
            assert len(terminal)<=2
            e=h.copy()
            end=sum(integral(e,i,max(h[i-1],h[i])+mark+s,j,L,R)
                    for i,mark in zip(terminal,(u,v)))
            delta+=begin-end
    lb=sum(max(0,x+s)**2 for x in law)*len(law)**(len(loc)+1)
    assert delta>=lb
    return delta,lb

if __name__=="__main__":
    rng=Random(137)
    n=0
    for _ in range(16000):
        T=rng.randrange(3,14)
        w={t:{i:2*rng.choice([-5,-1,0,3,3]) for i in range(-T,T+2)}
           for t in range(T+1)}
        cut=rng.randrange(1,T)
        L={i:rng.randint(-4,4)*2 for i in range(1,cut+1) if rng.randrange(2)}
        R={i:rng.randint(-4,4)*2 for i in range(cut+1,T+1) if rng.randrange(2)}
        if not L: L[1]=0
        if not R: R[T]=0
        n+=selected(w,T,L,R,2*rng.randint(-6,6)+1,2*rng.randint(-3,3),cut)
    print("16000 selection tests,",n,"insertions",flush=True)
    for s in (-1,0,2):
        for j in (1,2):
            print("N integral",s,j,direct(3,(-2,2),{1:0},{2:0},j,s),flush=True)
    print("two left stations",direct(4,(-2,2),{1:-1,2:1},{3:0},2,0))
