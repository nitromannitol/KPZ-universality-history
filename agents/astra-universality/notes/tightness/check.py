"""Finite stress checks for the paper, not proofs. Run with python3."""
from fractions import Fraction
from itertools import product, combinations
import random

def repair_test(n, band, values):
    m = dict(values)
    d = {}
    for i, j in product(range(n-1), repeat=2):
        if abs(i-j) >= band:
            continue
        d[i, j] = max(0, m[i, j+1]+m[i+1, j]-m[i,j]-m[i+1,j+1])
    v = {ij: x-sum(deficit for (a,b),deficit in d.items()
              if a < ij[0] and b >= ij[1]) for ij,x in m.items()}
    for i,j in m:
        assert all(abs(a-i) <= 2*band+1 for a,b in d
                   if a < i and b >= j)
    count = 0
    for (i,ii),(j,jj) in product(combinations(range(n),2),repeat=2):
        if (i,jj) not in v or (ii,j) not in v:
            continue
        assert v[i,j]+v[ii,jj] >= v[i,jj]+v[ii,j]
        count += 1
    return count

def repair_tests():
    matrices, tests = 0,0
    for n in range(2,5):
        for band in range(1, n):
            indices = [(i,j) for i,j in product(range(n),repeat=2)
                       if abs(i-j) <= band]
            for bits in product((0,1),repeat=len(indices)):
                tests += repair_test(n,band,zip(indices,bits))
                matrices+=1
    random.seed(20261216)
    for n in range(5,14):
        for band in range(1,n):
            for _ in range(30):
                values = {(i,j):random.randrange(-37,51)
                        for i,j in product(range(n),repeat=2)
                        if abs(i-j) <= band}
                tests += repair_test(n,band,values.items())
                matrices+=1
    return matrices,tests

def record_bound():
    # Log base 2 exponent in the union bound.
    assert Fraction(2,3)*7 + 2 < 20
    for m in range(70):
        for k in range(90):
            for large_time in range(20):
                s=2*k+2*(m+1)-5*max(m-k-large_time,0)
                assert s <= -3*m+2+5*large_time+7*k

def hinge_test():
    # Empirical second difference of expected hinges, including ties.
    samples=tuple(product(range(-2,3),repeat=3))
    for lag in range(-7,8):
        def g(w):
            return sum(max(a,bp+w)-max(a,b+w) for a,b,bp in samples
                       if a*a+a*b+b*bp>=1)
        left=g(lag-1)+g(lag+1)-2*g(lag)
        right=sum((a-bp==lag)-(a-b==lag) for a,b,bp in samples
                  if a*a+a*b+b*bp>=1)
        assert left==right

def exponent_test():
    # Bounds in M (31.3), term by term in (21.1)
    for sigma in [Fraction(1,10**5),Fraction(1,10**8)]:
        delta1=Fraction(1,10**10)
        delta2=delta1/100
        for d,b,r in product((1-Fraction(1,48),1-Fraction(1,64)),
                             (1-2*delta1,1-delta1),
                             (1-2*delta2,1-delta2)):
            assert 2*sigma+(d-r)/3 < -Fraction(1,700)
            assert sigma+2*(d-r)/3 < -Fraction(1,400)
            terms=[(b-r)/3,2*(b-r)/3,sigma+2*(d-b)/3,
                   d-b+(r-d)/3,1-b+2*sigma+(d-r)/3]
            assert max(terms)<0
    assert 20+2*(100+1) < 250
    assert -90*Fraction(1,3)< -20

if __name__ == "__main__":
    record_bound()
    hinge_test()
    exponent_test()
    m,r = repair_tests()
    print("All checks passed.",m,"matrices,",r,"rectangles.")

