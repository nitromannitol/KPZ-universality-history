"""Finite checks of equilibrium and of the binary example. These do not prove limits."""
from fractions import Fraction as F
from itertools import product

def rate(k,a,b):
    return 1+(k-1)*(1+a-b)/2

def ring_balance():
    checked=0
    for length in range(5,10):
        words=list(product((0,1),repeat=length))
        for k,u in product((F(1,4), F(1), F(3), F(9)),(F(0),F(5,8))):
            flux={w:0 for w in words}
            for w in words:
                mass=k**(-sum(a*b for a,b in zip(w, w[1:]+w[:1])))
                for i in range(length):
                    j=(i+1)%length
                    if w[i]==w[j]:
                        continue
                    a,b=w[i-1],w[(i+2)%length]
                    v=list(w)
                    v[i],v[j]=v[j],v[i]
                    r=rate(k,a,b) if w[i] else u*rate(k,b,a)
                    flux[w]+=mass*r
                    flux[tuple(v)]-=mass*r
            assert all(c==0 for c in flux.values())
            checked+=len(flux)
    return checked

def contact():
    def profile(w):
        a,b,c,d=w
        return (-a-b,-b,0,c,c+d)
    def rates(w,k):
        a,b,c,d=w
        return b*(1-c)*rate(k,a,d), (1-b)*c*rate(k,d,a)
    checked=0
    for k in (F(1,9),F(1,4),F(3,4),F(1),F(3),F(9)):
        valid=True
        for x,y in product(product((0,1),repeat=4),repeat=2):
            if not all(a<=b for a,b in zip(profile(x),profile(y))):
                continue
            dx,ux=rates(x,k)
            dy,uy=rates(y,k)
            if dx<dy or ux>uy:
                valid=False
            checked+=1
        assert valid==(k>=1)
    assert rate(F(1,4),0,1)==1 and rate(F(1,4),1,1)==F(5,8)
    return checked

def rudin_shapiro():
    p=q=[1]
    checked=0
    for level in range(11):
        assert len(p)==len(q)==2**level
        for lag in range(len(p)):
            corr=sum(x*y for w in (p,q) for x,y in zip(w[lag:],w))
            assert corr==(2*len(p) if lag==0 else 0)
            checked+=1
        p,q=p+q,p+[-x for x in q]
    return checked

if __name__=="__main__":
    print("Ring balances",ring_balance())
    print("Ordered contacts",contact())
    print("Complementary correlation sums",rudin_shapiro())
