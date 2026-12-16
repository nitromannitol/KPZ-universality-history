"""Exact small-table tests for the exchange paper. No asymptotic assertions."""
import itertools
from fractions import Fraction as Q
from math import factorial

for m in range(1, 8):
    rows = list(range(2**m))
    bits = [1 << i for i in range(m)]
    f = [Q((51*s+41*s*s+100) % 143, 82) for s in rows]
    d = lambda s, i: f[s|i]-f[s&~i]
    first = sum(d(0,i) for i in bits)
    second = 0
    for i, j in itertools.permutations(bits,2):
        for s in rows:
            h = s.bit_count()
            weight = Q(factorial(h)*factorial(m-h+1),factorial(m+2))
            second += weight*(d(s|j,i)-d(s&~j,i))
    assert first+second == f[-1]-f[0]

for m in range(1,5):
    rows = list(range(2**m))
    bits = [1 << i for i in range(m)]
    for interaction in (0, 1, 2):
        f = [Q(1-4*s+interaction*((s+1)**3%7),7) for s in rows]
        mean = sum(f) / len(rows)
        c = [Q(2,len(rows))*sum(f[s|i]-f[s] for s in rows if not s&i) for i in bits]
        v1 = sum(z*z for z in c)/4
        var = sum((x-mean)**2 for x in f)/len(rows)
        def flip(s,t,mask):
            return (s & ~mask) | (t & mask)
        for power in range(1,4):
            signed = change = additive = 0
            for s,t in itertools.product(rows,repeat=2):
                for order in itertools.permutations(bits):
                    mask=0
                    for i in order:
                        z=f[s]
                        y=f[flip(s,t,i)]
                        a=z-y
                        b=f[flip(s,t,mask)] - f[flip(s,t,mask|i)]
                        d=c[bits.index(i)] * (int(bool(i&s))-int(bool(i&t)))
                        if not interaction:
                            assert a == b == d
                        mask |= i
                        line = sum(z**(power-1-j)*y**j for j in range(power))
                        signed += (a*b-d*d)*line
                        change += a*b*line
                        additive += d*d*line
            norm=2*len(rows)**2*factorial(m)
            assert change == signed + additive
            assert change/norm == sum((x-mean)*x**power for x in f)/len(rows)
            if power == 1:
                assert additive/norm == v1
                assert signed/norm == var-v1
print("Ordered switch expansion for m=1..7 and three score families for m=1..4 passed exactly.")
