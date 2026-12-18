"""Exact finite checks for conditional displacement over a block of intervals."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product

# Half translations of the price and level within each unit cell are
# unnecessary. The diagonal split used in check_moves.py gives exact area.
# Use units of 1/12. The spatial displacement is one station.
def masses(a, b):
    for state in product((0, 1), repeat=9):
        count = sum(state)
        yield state, (a**count) * ((b-a)**(len(state)-count))


def prices(state, l):
    x0,x1,x2,x3 = (12*t for t in state[:4])
    v0,v1,v2,v3,v4 = (12*t for t in state[4:])
    h0,h1,h2,h3 = max(v0,v1),max(v1,v2),max(v2,v3),max(v3,v4)
    av = max(x0+h0, x1+h1)
    bv = max(x1+h1, x2+h2)
    moved = max(x2+h2, x3+h3)
    A1 = max(x0+h0, x1+h1 if l<0 else -1000)
    B1 = l + max(x2+h3, x1+h2 if l>=0 else -1000)
    Z = (max(av,moved+l), max(A1,B1), max(av,bv+l))
    a2 = (x0+v0, max(x0,x1)+v1, x1+v2, -1000)
    b2 = (-1000, x1+v1+l, max(x1,x2)+v2+l, x2+v3+l)
    A2 = max(s for s,t in zip(a2,b2) if s>t)
    B2 = max(t for s,t in zip(a2,b2) if s<=t)
    assert max(A2,B2)==Z[2]
    return Z, (av,A1,A2), (moved+l,B1,B2)


def requested(a,b):
    laws = list(masses(a,b))
    total = b**9
    integral = 0
    for state,prob in laws:
        _,A,B = prices(state,0)
        # B2 is possibly not the unpriced B optimum when the last winning
        # prefix is A. Recover B from a price above every tie.
        bv = prices(state,100)[2][2]-100
        integral += prob*((A[0]-B[0])**2-(A[0]-bv)**2)
    integral = Q(integral, 288*total)
    assert integral > 0
    cells = 0
    for partition in ([(0,1),(1,2)],[(0,2)]):
        bound = 0
        difference = 0
        for i,j in partition:
            exteriors = defaultdict(list)
            for state,prob in laws:
                off = (state[:4] if i else ()) + (state[4:] if j==1 else ())
                exteriors[off].append((state,prob))
            for choices in exteriors.values():
                best = 0
                diff = 0
                for q in range(-2,2):
                    for h in range(4):
                        for f in (1,2):
                            l = 12*q+4*f
                            u = 12*h+12-4*f
                            net = 0
                            for state,c in choices:
                                Z,A,B = prices(state,l)
                                net += c*((Z[i]>u)-(Z[j]>u))
                            assert net >= 0
                            diff += net
                            cells += 1
                # s=1/4. The l0 we use avoids an entrance tie.
                for l0 in range(-23,21,3):
                    data = [(prices(state,l0)[1][j],prices(state,l0+3)[1][i],
                             prices(state,l0+3)[2][j],c) for state,c in choices]
                    for h in range(0,46,3):
                        score = sum(c*((y>h+3 and x<=h)-(z>h))
                                    for x,y,z,c in data)
                        best = max(best, score)
                assert 8*diff >= best
                bound += best
                difference += diff
        assert Q(difference,2*total)==integral
        lower = Q(bound,16*total)
        assert 0 <= lower <= integral
        print(f"Bernoulli({a}/{b}), blocks={partition}, lower={lower}, actual={integral}")
    return cells


if __name__=="__main__":
    count = sum(requested(a,b) for a,b in ((1,2),(1,3),(4,5)))
    print("Verified conditional exceedance comparisons:",count)
