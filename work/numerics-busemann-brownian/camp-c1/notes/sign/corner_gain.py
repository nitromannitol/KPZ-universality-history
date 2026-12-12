from math import exp,sqrt
def group(t):
    v=exp(-t)
    return 2-sqrt(2*v) if v<.5 else sqrt(2*(1-v))
def gain(v,w): # v chosen, w rejected, w<=v
    return max(0,min(w,1)-max(v-1,0))**3 / (6*min(v,2-v)*min(w,2-w))
def integr(r,n):
    p=1-r
    d=p**2+r**2
    lo,hi,ev=0,0,0
    for j in range(1,n*8+1):
        x=j/n
        w=group(x)
        partial=0
        for i in range(j):
            e=(i+.5)/n
            z=x-e
            g=gain(w,group(e))
            mass=r*r*p*p/d*(1+p*r*x)*(1+p*z)*exp(-x-p*e)/(2*n*n)
            ev+=mass
            hi+=g*mass
            lo+=(partial+g*exp(-i/n))*mass
            partial+=g*(exp(-i/n)-exp(-(i+1)/n))
    t=r*r/d
    s=sqrt(t*(1-t))
    F0=.5+(.5-t/2)**2+.18227327009299996*(s+s/(1+2*s))+.21565143062046127*s*s/(1+2*s)
    print(r,t,ev,F0,lo,hi,F0+lo,F0+hi)
for r in [.22,.24,.25,.255,.26,.265,.27,.28]:
    integr(r,80)
integr(.24,300)
