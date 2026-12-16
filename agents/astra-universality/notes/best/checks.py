"""Finite tests in exponential coordinates. These do not prove any limit."""
from fractions import Fraction as Q
from itertools import product
from random import Random

rng = Random(99517)


def p(k):
    return Q(2)**k


def shell_test(agg):
    # b = 300 log 2. Restricted best move costs and gains are at most b/100.
    threshold = p(-150)
    pairs = [(p(i),p(j)) for i,j in product((-800,-151,-40,-37,-3,0,3),repeat=2)
             if max(i,j)>=-3]
    count = [0,0,0]
    for gap in [0, 90, 101, 148, 151, 160, 220, 450]:
        for rise in [False,True]:
            u,v = (p(-gap),1) if rise else (1,p(-gap))
            off = [p(-k) for k in [0, 37, 115, 149, 152, 190, 221, gap] if k<=gap]
            for (a,b),(c,d) in product(pairs,repeat=2):
                def test(x,y,tri):
                    count[0] += 1
                    if min(x,y) >= threshold:
                        return
                    assert gap >= 100
                    if min(b,d) <= p(-38) if rise else min(a,c) <= p(-38):
                        # Neighboring unmarked move preserving the best
                        # continuation can defeat the worse mark.
                        assert p(-3)*p(-3) >= min(x,y)*p(75)
                        count[1] += 1
                        return
                    assert tri
                    r = y/d if rise else x/a
                    assert 1 <= r <= 1+p(-60)/2
                    assert agg is sum or r == 1
                    count[2] += 1
                endpoints = [agg([a*u,b*v]),agg([c*u,d*v])]
                for x,y in product(endpoints,repeat=2):
                    test(x,y,False)
                for r,s in product(off,repeat=2):
                    if (u<=s<=r<=v) or (v<=r<=s<=u):
                        test(agg([a*u,b*r]),agg([c*s,d*v]),True)
    assert min(count)>0
    print(agg.__name__,count,"offer, favored loss, thin coordinate tests")


def transfer(agg):
    # x=0,1 are marks. For x<0 the alternatives use C[x],C[x+1].
    # For x>1 the alternatives use C[x-1],C[x]. Ghost values are zero.
    n = 5000
    levels = [p(-1000),p(-20),p(-3),p(0),p(1),p(5)]
    for _ in range(n):
        sites = list(range(-6,8))
        pre = {x:rng.choice(levels) for x in sites}
        suf = {x:rng.choice(levels) for x in sites}
        P = {x:(rng.choice(levels),rng.choice(levels)) for x in sites}
        marks = [rng.choice(levels[2:]) for _ in (0,1)]
        costs = {}
        for x in sites:
            if x in (0,1):
                costs[x] = pre[x]*max(suf[0],suf[1])*marks[x]
            else:
                y = x if x<0 else x-1
                costs[x] = pre[x]*agg([suf.get(y+j,0)*P[x][j] for j in (0,1)])
        good = []
        for x in sites:
            ok = x in (0,1)
            if not ok:
                k,j = (-1,0) if x<0 else (1,1)
                cheap_pre = 8*pre.get(x+k,0)>=pre[x]
                cheap_suf = 8*suf.get(x-k,0)>=suf[x]
                incoming = max(P[x][j],P.get(x+k,(0,0))[1-j])
                ok = (cheap_pre and 8*incoming>=1 or cheap_suf and 8*max(P[x])>=1)
            if ok:
                val = pre[x]*suf[x]
                assert val <= 64*max(costs.get(x+k,0) for k in (-1,0,1))
                good.append(val)
        if good:
            assert agg(good) <= 3*64*agg(costs.values())
    print(agg.__name__,n,"transfer tests")


def scales():
    # For the cost calculation test every admissible short string of
    # successes/failures on this mesh. All quantities use a common unit.
    rho = Q(1,10**6)
    delta = rho/20
    vs = (Q(201,100),Q(3),Q(335,100))
    def test(i,a,g):
        k=len(a)-1
        def cost(j):
            return 5*(k-j)+Q(5,2)*g[j]+g[k]/2+(10-5*delta)*a[j]-a[k]
        def mix(j):
            return (64*cost(j)+36*cost(k))/100
        for v in range(k+1):
            bill = (k-v+(g[k]-g[v])/2+a[k]-a[v])*Q(26,10)
            bill += Q(85,10)*a[v]+Q(28,10)*g[v]+Q(k,100)
            assert (98*mix(v)+2*cost(0))/100 >= bill
        assert g[k]>=0 and a[k]>=0
    n=0
    for string in product(product(vs,(0,1)),repeat=4):
        di = [0]
        g = [Q(0)]
        h = Q(0)
        vol = Q(0)
        for u,fail in string:
            di.append(di[-1]+(2 if fail else 2-u+rho))
            g.append(g[-1]+2*(u-3))
            h += 4-u
            vol += 2+u
        assert 5*h==vol+3*g[0]-3*g[-1]
        for extra in [0,100]:
            test(0,[Q(x-min(di)+extra) for x in di],[x-min(g) for x in g])
            n+=1
    assert Q(332,1000)*Q(302,100) > 1
    assert Q(1,3)-Q(1,8000)>Q(3332,10000)
    assert Q(1,3)*2-Q(2,3)==0
    assert Q(13,6)>Q(21,10)
    assert Q(1,10**6)*10<2
    print(n,"amplitude and volume tests")


if __name__ == "__main__":
    for fn in (max,sum):
        shell_test(fn)
        transfer(fn)
    scales()
