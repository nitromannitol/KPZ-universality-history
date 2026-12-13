"""Integer tests of (R5), (R9) and (R10). Run with Python 3."""
from itertools import product

def move(h, v):
    return {i:max(h[i-1], h[i])+v[i] for i in v}

def twice_integral(h, z, layers):
    # N motion increasing. Compute F=Q_2-Q_0, j=0, by subdividing into
    # unit input moves. Every switch has an integer breakpoint.
    h = h.copy()
    def get():
        a=h
        for layer in layers:
            a=move(a,layer)
        return a[0], a[2]-a[0]
    total=0
    x,f=get()
    for i in sorted(h):
        while h[i]!=z[i]:
            h[i]+=1 if h[i]<z[i] else -1
            u,g=get()
            total+=(g+f)*(u-x)
            x,f=u,g
    return total

def twice_area(r, p, c, q, left, right):
    # x=0 is the sole contributing pair after one further layer.
    # Direct slice integration in (R4) using the two exterior comparisons.
    a=max(c,left)
    b=max(q,right)
    if r>p:
        lo=max(a,b,p)
        return 0 if r<=lo else (r-lo)*(r+lo-2*max(b,p))
    lo=max(r,a,b)
    return 0 if p<=lo else (p-lo)*(p+lo-2*max(a,r))

def twice_square(t):
    # unit of the lattice is 2 in this check
    return max(t,0)**2 if t<=2 else 8-max(4-t,0)**2

def bins(s,S,p,c,q,left,right):
    # thresholds left and right are unshifted
    C,D=max(c,left),max(p,q,right)
    inc=sum(twice_square(S-D-i-j+s)
            for i in range(0,S-C,2) for j in range(0,S-D-i+s,2))
    C,D=max(S,c,left),max(q,right)
    dec=sum(twice_square(p-C-i-j-s)
            for i in range(0,p-D,2) for j in range(0,p-C-i-s,2))
    return inc+dec

def test(h,law):
    a=[]
    for s in (0,1,2):
        total, predicted = 0,0
        for ww in product(law, repeat=5):
            w=dict(zip(range(-2,3),ww))
            y=move({-3:h[-2],**h},w)
            z={i:y[i]+s for i in h}
            for uu in product(law, repeat=4):
                u=dict(zip(range(-1,3),uu))
                # final weights at 0 and 2 add just a common-law
                # independent zero-mean difference to the integrand.
                v={0:0,2:0}
                yz={i:t+s for i,t in move(y,u).items()}
                t=twice_integral({i:y[i] for i in u},yz,[v])
                t-=twice_integral(h,z,[u,v])
                left=max(y[-2],y[-1])+u[-1]-u[0]
                right=y[2]-w[1]
                ar=twice_area(y[0]+s,h[0],y[-1]+s,h[1],left+s,right)
                assert ar==bins(s,y[0],h[0],y[-1],h[1],left,right)
                total+=t
                predicted-=ar
        assert total==predicted, (s,total,predicted)
        a.append(-total)
    # epsilon=1/8
    assert 6*a[1]>=a[0]+a[2]
    return tuple(a)

if __name__=="__main__":
    count=0
    for raw in [(0,0,0,0,0),(-1,-1,0,-1,-1),(0,2,1,0,0),
                (2,-2,1,1,0),(-3,3,1,-2,0),(2,1,3,0,2)]:
        for values in [(-1,0),(-3,1),(-2,2,3)]:
            h=dict(zip(range(-2,3),(2*i for i in raw)))
            law=tuple(2*i for i in values)
            print(raw,values,test(h,law),flush=True)
            count+=3*len(law)**9
    print("area cases",count)
