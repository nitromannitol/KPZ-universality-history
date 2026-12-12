"""Exact symbolic stationarity cofactors in the 6-site half-filled cylinder."""
from sweep import *
q,r=sp.symbols('q r')
P=kernel(6,3,q,r,True)
L=(1-q**6)*sp.eye(P.rows)-P
print(list(orbits(6,3).keys()))
assert all(sp.expand(sum(L.row(i)))==0 for i in range(L.rows))
print('row sums OK')
D=[sp.factor(L.minor_submatrix(i,i).det()) for i in range(L.rows)]
print('diff',sp.factor(D[1]-D[2]))
print('ratio at r=1',sp.factor(D[2].subs(r,1)/D[1].subs(r,1)))
print('ratio general',sp.factor(D[2]/D[1]))

