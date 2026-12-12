"""Exact finite ring computation for Bernoulli queues. Python 3, sympy."""
from itertools import accumulate
from collections import Counter
import sympy as sp


def configs(mass, length):
    if length == 1:
        yield (mass,)
    else:
        for i in range(mass+1):
            for c in configs(mass-i,length-1):
                yield (i,)+c


def orbit(x):
    return {x[i:]+x[:i] for i in range(len(x))}


def chip(x):
    return tuple(x[i]-(x[i]>0)+(x[i-1]>0) for i in range(len(x)))


def area(x,y):
    d = list(accumulate(k-l for k,l in zip(x,y)))
    return sum(d)-len(x)*min(d)


def occupied(x):
    return sum(i>0 for i in x)


def transition(x,y,p):
    return (1-p)**occupied(y)*p**area(chip(x),y)/(1-p**len(x))


def exact(length,mass,p):
    reps = [x for x in configs(mass,length) if x==max(orbit(x))]
    mat = sp.Matrix([[sum(transition(x,z,p) for z in orbit(y)) for y in reps] for x in reps])
    assert all(sp.cancel(x-1)==0 for x in mat*sp.ones(len(reps),1))
    den = sp.eye(len(reps))-mat.T
    den[0,:]=sp.ones(1,len(reps))
    weights=den.inv(method='DM')[:,0]
    prob={x: sp.factor(w/len(orbit(x))) for x,w in zip(reps,weights)}
    print(length,mass,'p=',p,'number',len(reps))
    fractions=[sp.cancel(prob[x]/(1-p)**occupied(x)) for x in reps]
    first=fractions[0]
    for x,r in zip(reps,fractions):
        print(''.join(map(str,x)),sp.factor(r/first))
    return prob


if __name__=='__main__':
    p=sp.Symbol('p')
    for length,mass in [(3,2),(4,2),(6,2),(8,2),(3,3),(4,3),(5,3),(4,4)]:
        exact(length,mass,p)
