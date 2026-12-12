"""Cyclic weights from the signed simultaneous update, using minors."""
from itertools import product
import sympy as sy
from zeroexp import states, rep

def signed(n,k,b,a):
    orbits=sorted(set(rep(x) for x in states(n,k)))
    ind={x:i for i,x in enumerate(orbits)}
    size=[0]*len(orbits)
    for x in states(n,k):
        size[ind[rep(x)]]+=1
    matrix=sy.zeros(len(orbits))
    for i,x in enumerate(orbits):
        c=sum(1 for y in x if y)
        for t in product(*[(0,1) if y else (0,) for y in x]):
            j=ind[rep(tuple(x[d]-t[d]+t[d-1] for d in range(n)))]
            h=sum(t)
            matrix[i,j]+=a**h*(1-a)**(c-h)-b**h*(1-b)**(c-h)
    return orbits,size,matrix.applyfunc(lambda z:sy.cancel(z/(a-b)))

if __name__=="__main__":
    a=sy.symbols("a")
    xs,d,W=signed(6,3,-1,a)
    i=xs.index((0,0,1,0,1,1))
    j=xs.index((0,0,1,1,0,1))
    w=lambda i:sy.factor(W.minor_submatrix(i,i).det(method='domain-ge'))
    print(xs)
    print("weights",w(i),w(j))
    print("gap",sy.factor(w(i)/d[i]-w(j)/d[j]))
