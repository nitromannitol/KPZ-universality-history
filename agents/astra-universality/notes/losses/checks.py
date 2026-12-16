"""Numerical checks for losses.tex. No random samples or proof claims."""
from itertools import product
from math import exp, log, sqrt

def aggregate(values, logsum):
    a = list(values)
    b = max(a)
    return b + log(sum(exp(x - b) for x in a)) if logsum else b

def check_layer(law, logsum, arrival, price, starting, floor, continuation):
    # The continuation law is spatially stationary by a uniform shift.
    # The same mass can be drawn in both columns in the departure rule,
    # or on adjacent incoming edges in the arrival rule.
    n = len(starting)
    t = len(continuation)
    def tilted_value(r, i, row=None):
        return aggregate((starting[x] + continuation[(x+i+r)%t] +
             (max(row[x+arrival*i][i], -floor)+price*i if row else 0)
             for x in range(n)),logsum)
    reference = [tuple(tilted_value(r,i) for i in range(2)) for r in range(t)]
    a = sum(x for x,y in reference)/t
    d = sum(abs(y-x) for x,y in reference)/(2*t)
    drop, zeros, mean, largest = 0, 0, 0, 0
    for row in product(law,repeat=n+arrival):
        yr = sum(aggregate([tilted_value(r,i,row) for i in range(2)],logsum)
                 for r in range(t))/t
        drop += max(0,a-yr)**2
        mean += yr
        zeros += 1
        excess = yr-a-d-max(0,max(max(w) for w in row))-abs(price)-log(2)
        largest = max(largest,excess)
        assert excess < 1e-9
    D2 = sum(max(min(max(-x,0),max(-y,0)),min(max(-x,0),max(-v,0)))**2
             for x,y in law for u,v in law)/len(law)**2
    L = max(0,*(sorted(-p[i] for p in law)[2] for i in (0,1)))
    assert mean/zeros + 1e-8 >= a + d/2 - L - abs(price) - sqrt(D2)
    assert sqrt(drop/zeros) <= sqrt(D2)+abs(price)+d+1e-8
    return zeros

def crossed():
    # Exhaust reverse and forward occupations at the joining cut.
    count = 0
    for h in range(1,8):
        words=list(product((0,1),repeat=h))
        for a,b in product(words,repeat=2):
            for j in range(sum(b),sum(a)+1):
                x,y=0,j-sum(b)
                meet=x==y
                for p,q in zip(a,b):
                    x+=p
                    y+=q
                    meet |= x==y
                assert meet
                count += 1
    return count

if __name__ == '__main__':
    laws=[[(0,-400),(-300,0),(3,-1),(-1,3)],
          [(0,-700),(0,-20),(0,0),(0,-2)],
          [(1,-30),(-2,1),(-1,0),(-50,-90)]]
    count=sum(check_layer(law,logsum,arrival,price,[2,-2,0.5],floor,cont)
              for law,logsum,arrival,price,floor,cont in product(laws,(0,1),(0,1),
              (-1.1,0,0.7),(3,900),([0,20,-40,10],[70,-400,10,5,20])))
    print("inserted layers",count,"crossings",crossed())

