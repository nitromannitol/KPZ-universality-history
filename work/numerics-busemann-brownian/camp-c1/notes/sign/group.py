from math import comb,factorial,log,sqrt
def cdf(x,k):
    return sum((-1)**j*comb(k,j)*(x-j)**k for j in range(int(x)+1))/factorial(k)
for k in range(1,6):
    A,B=0,0
    for i in range(10000*k):
        u = cdf((i+.5)/20000,k)
        for v in [u,1-u]:
            h=-log(v)
            A+=h*v
            B+=h*h*v
    A/=20000*k
    B/=20000*k
    print(k,A,B,max((.5+(.5-t/k)**2+A*(s+s/(1+2*s))+B*s*s/(1+2*s),t/k) for t in [j/100000 for j in range(50001)] for s in [sqrt(t*(1-t))]))
