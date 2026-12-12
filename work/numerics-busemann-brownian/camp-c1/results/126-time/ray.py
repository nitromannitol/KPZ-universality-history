"""Verify T12 by oriented winding numbers of the closed raw paths.
Coordinates are multiplied by three. Densities are multiplied by total mass squared.
"""
from itertools import product

def crossing(path, x, y):
    val = 0
    for (x0, y0), (x1, y1) in zip(path, path[1:]):
        if min(y0, y1) < y < max(y0, y1):
            det = (x1-x0)*(y-y0) - (x-x0)*(y1-y0)
            assert det
            if y1 > y0 and det > 0:
                val += 1
            if y1 < y0 and det < 0:
                val -= 1
    return val

def check(p, q, c, U, t, Y, law):
    n = sum(law.values())
    def S(x):
        return sum(v for w, v in law.items() if w > x)
    A = max(p, q)
    actual = 0
    for w, wp in product(law, repeat=2):
        a = A + w
        steps = sorted([z for z in (c,q) if min(a,p)<z<max(a,p)], reverse=p<a)
        path = [(c,A+wp), (c,a), (max(c,a)+U,a)]
        path += [(max(c,z)+U,max(z,q)+wp) for z in [a]+steps+[p]]
        path += [(c,A+wp)]
        actual += law[w]*law[wp]*crossing(path,t+U,Y)
    u, v = t-A,Y-A
    predicted = (t>c)*((S(u)-n*(t<=p))*S(Y-max(t,q))+
                         n*(t<=p)*S(v)-n*S(max(u,v)))
    assert predicted == actual, (p,q,c,U,t,Y,law,predicted,actual)
    if set(law) == {-3,0} and actual > 0:
        assert p > q and c <= p-3 and -3 < u < 0 and -3 < Y-t < 0 and v < -3
        assert actual == law[-3]**2
    if set(law) == {-3,0} and p > q and c <= p-3 and -3 < u < 0 and -3 < Y-t < 0 and v > -3:
        assert actual == -law[-3]*law[0]

if __name__ == '__main__':
    count = 0
    for law in [{-3:1,0:1},{-3:2,0:3},{-6:3,0:4,3:1},{3:1,6:3}]:
        for q,c,U,i,j,(a,b) in product(range(-2,3),range(-2,4),law,range(-5,6),range(-7,8),[(1,2),(2,1)]):
            check(0,3*q,3*c,U,3*i+a,3*j+b,law)
            count += 1
    print('winding checks passed', count)
