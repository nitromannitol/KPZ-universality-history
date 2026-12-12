from pathlib import Path
from statistics import mean,stdev

def values(law,row):
    (n,J,C,A,v,b,R,d,e,u,a,m)=row
    rho=(.5,.5,720/1024)[law]
    r0=rho*(1-rho)
    K=r0-C+2*C*A
    return (J,C,A,v/n,b/v**2,R,d-2*C*A,e,K,-R+r0-C+d-e,u/n,a,m)

def fmt(Y): return ' '.join('%.8g %.3g'%(mean(y),stdev(y)/len(y)**.5) for y in zip(*Y))
print('# each estimate followed by SE across 8 seeds')
print('law n J C A v/n kurt R age asym K check u/n adj centeredage')
for law in range(3):
    X=[[list(map(float,row.split())) for row in Path('d6/run-%d-%d.dat'%(law,i)).read_text().strip().splitlines()] for i in range(8)]
    for rows in zip(*X):
        print(law,int(rows[0][0]),fmt([values(law,r) for r in rows]))
