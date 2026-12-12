"""Exact cells for shifts 0, 1/2, 1. Cross-check the two polygon orientations.
Scale all coordinates by 6. Grid cells have side 3 with two barycenters.
"""
from itertools import product
from pathlib import Path
import runpy
crossing = runpy.run_path(str(Path(__file__).resolve().parents[1] / "126-time/ray.py"))["crossing"]

def raw_counts(p,q,c,s,law):
    A = max(p,q)
    out = [0,0,0,0]
    for i,j,(a,b) in product(range(-6,5),range(-8,6),[(1,2),(2,1)]):
        u=3*i+a
        v=3*j+b
        t=A+u
        Y=A+v+s
        total=0
        for x,y in product(law,repeat=2):
            w=A+x+s
            wp=y+s
            cs=c+s
            steps=sorted([z for z in (cs,q) if min(w,p)<z<max(w,p)],reverse=p<w)
            path=[(cs,A+wp),(cs,w),(max(cs,w)+s,w)]
            path += [(max(cs,z)+s,max(z,q)+wp) for z in [w]+steps+[p]]
            path += [(cs,A+wp)]
            total-=law[x]*law[y]*crossing(path,t+s,Y)
        if not total:
            continue
        assert -6<u-s<0 and c<=A-6
        key=(v//6,(v-u)//6)
        which=[(-1,-1),(-1,0),(-2,-1),(0,-1)].index(key)
        out[which]+=total
    return out

if __name__ == "__main__":
    n=0
    for q,c,s,(low,high) in product(range(-3,4),range(-1,4),[0,3,6],[(1,1),(1,2),(5,1)]):
        got=raw_counts(0,6*q,6*c,s,{-6:low,0:high})
        # Each triangle has area 1/8 and the coefficients have factor 1/2.
        r=s//3
        want=[low*high*(4+4*r-2*r*r),low*high*(2-r)**2*(q>=0),-low**2*(2-r)**2*(q<0),-high**2*r*r]
        if c>=max(0,q):
            want=[0]*4
        assert got==want,(q,c,s,(low,high),got,want)
        n+=1
    print("cell area checks passed",n)
