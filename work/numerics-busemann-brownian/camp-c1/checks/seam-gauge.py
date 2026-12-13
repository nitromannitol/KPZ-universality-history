"""Numerical sign diagnostic for a seam centered by the full temporal edge."""
import numpy as np
rng=np.random.default_rng(175392)
n=18000
for name in ['uniform','exp','b.2','b.6','pareto','rare100','bounded.1','negative100']:
 def step(j):
    if name=='uniform': w=rng.random(n)
    if name=='exp': w=rng.exponential(size=n)
    if name=='b.2': w=(rng.random(n)<.2)*1.
    if name=='b.6': w=(rng.random(n)<.6)*1.
    if name=='pareto': w=rng.pareto(5.1,size=n)
    if name=='rare100': w=rng.random(n)+100*(rng.random(n)<.0005)
    if name=='bounded.1': w=rng.random(n)+5*(rng.random(n)<.1)
    if name=='negative100': w=rng.random(n)-100*(rng.random(n)<.0005)
    p=np.maximum(j,0)+np.roll(w,-1)
    u=np.maximum(-np.roll(j,1),0)+w
    return p-u,p,u
 j=np.zeros(n)
 for q in range(700): j,p,u=step(j)
 ans=[]
 for q in range(400):
    old=p
    j,p,u=step(j)
    err=(p-u)**2-(old-u)**2
    a=np.stack([err,abs(p-u)-abs(old-u),np.maximum(u-p-.5,0)-np.maximum(u-old-.5,0)],axis=0)
    ans.append(a.mean(axis=1))
 print(name,'X - Y',np.round(np.mean(ans,axis=0),6),'rough spread',np.round(np.std(ans,axis=0)/20,6), flush=True)
