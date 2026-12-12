from math import exp,sqrt
def group(t):
    v=exp(-t)
    return 2-sqrt(2*v) if v<.5 else sqrt(2*(1-v))
def gain(v,w): # v chosen, w rejected, w<=v
    return max(0,min(w,1)-max(v-1,0))**3 / (6*min(v,2-v)*min(w,2-w))
def integr(r,n):
    p=1-r
    d=p**2+r**2
    lo,hi,ev,single,dbl=0,0,0,0,0
    for j in range(1,n*8+1):
        x=j/n
        w=group(x)
        partial=partial2=0
        for i in range(j):
            e=(i+.5)/n
            z=x-e
            q=group(e)
            g=gain(w,q)
            b=min(q,1)-max(0,w-1)
            pr=3*g/b if b>0 else 0
            mass=r*r*p*p/d*(1+p*r*x)*(1+p*z)*exp(-x-p*e)/(2*n*n)
            dM=mass*r*r/p*(1+p*x)/(1+p*r*x)*(2+p*z)/(1+p*z)
            ev+=mass+dM
            single+=(partial2+g*pr*exp(-i/n))*mass
            dbl+=(partial2+g*pr*exp(-i/n))*dM
            mass+=dM
            hi+=g*mass
            lo+=(partial+g*exp(-i/n))*mass
            partial2+=g*pr*(exp(-i/n)-exp(-(i+1)/n))
            partial+=g*(exp(-i/n)-exp(-(i+1)/n))
    t=r*r/d
    s=sqrt(t*(1-t))
    F0=.5+(.5-t/2)**2+.18227327009299996*(s+s/(1+2*s))+.21565143062046127*s*s/(1+2*s)
    print(r,F0,lo,single,dbl,F0+2*lo-.6*single-1.2*dbl,F0+2*lo)
for r in [.245,.247,.249,.25,.251]:
    integr(r,80)

