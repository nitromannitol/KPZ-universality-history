"""Direct check of the recurrence, samples, C and A on small dyadic data."""
from fractions import Fraction as F
import subprocess, math, pathlib
def run(d,seed):
    L,B,M,E=32,12,48,6
    out=subprocess.check_output(['./small',str(float(d)),str(seed),'1',str(B),str(M),str(E)],text=True)
    _,_,_,_,_,_,_,b,*vs=map(float,out.split())
    mask=(1<<64)-1
    state=(0xba5ebeef198bcc5f*seed)&mask
    def unif():
        nonlocal state
        state=(state+0x9e3779b97f4a7c15)&mask
        z=state
        z=((z^(z>>30))*0xbf58476d1ce4e5b9)&mask
        z=((z^(z>>27))*0x94d049bb133111eb)&mask
        return F(2*((z^(z>>31))>>12)+1,1<<53)
    H=[d*i for i in range(L)]
    V=[0]*5
    U=[0]*5
    C=[0]*4
    for t in range(1,B+M+1):
        def p(i): return H[i%L]+(i//L)*L*d
        H=[max(p(i),p(i-1))+unif() for i in range(L)]
        if t==B: start=sum(H)
        if t>B and (t-B)%E==0:
            for i in range(L):
                for j in range(5):
                    k=2**j
                    a=p(i+k)-p(i)-k*d
                    V[j]+=a*a
                    U[j]+=a**3
                    if j<4: C[j]+=a*(p(i+2*k)-p(i+k)-k*d)
    assert abs(b-(sum(H)-start)/(M*L))<1e-12
    for j in range(5):
        for s,v in enumerate((V[j],U[j])):
            assert math.isclose(v/(L*(M//E)),vs[2*j+s],rel_tol=1e-10,abs_tol=2e-11)
    assert all(C[j]==V[j+1]/2-V[j] for j in range(4))
    for j in range(3):
        assert abs((C[j]-C[j+1]/4)/(L*(M//E))-(3*vs[2*j+2]/4-vs[2*j]-vs[2*j+4]/8))<1e-11
for seed,d in enumerate(map(F,['0','1/2','7/8','1','-3/8']),201):
    run(d,seed)
print('Exact raw height and direct covariance checks passed for L=32 at five slopes.')
for fn,count in [('pilot',4),('d0',64),('d4',64),('d8',64),('d9',64),('grid',168),('warm',160)]:
    rows=[list(map(float,l.split())) for l in pathlib.Path(fn+'.txt').read_text().splitlines()]
    assert len(rows)==count and all(len(x)==26 and all(map(math.isfinite,x)) for x in rows)
    assert len(set((x[1],x[2]) for x in rows))==len(rows)
print('Verified counts, distinct seed and tilt combinations per file, lengths and finiteness.')
