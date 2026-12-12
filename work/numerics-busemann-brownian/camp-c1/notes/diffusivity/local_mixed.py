from itertools import product, combinations
from fractions import Fraction
from functools import cache

size = 8

def active(x, i):
    return x[i-1] == 0 and x[i] == 1

def update(x, i):
    if not active(x, i):
        return x
    y = list(x)
    y[i-1], y[i] = y[i], y[i-1]
    return tuple(y)

@cache
def energy(x):
    a = [sum(sum((x + x)[i:i+n])**2 for i in range(size))
         for n in range(1, size)]
    return (*a[1:4], sum(Fraction(v, n**3) for n, v in enumerate(a, 1)))

def test(x, i, j, r=None):
    def f(z):
        return energy(z if r is None else update(z, r))
    return tuple(a - b - c + d for a,b,c,d in zip(f(x),f(update(x,i)),
                   f(update(x,j)),f(update(update(x,i),j))))

def add_record(d, kind, value, key):
    for idx, a in enumerate(value):
        name = (kind, (2,3,4,9)[idx])
        if name not in d:
            d[name] = [(a,key), (a,key)]
        if a < d[name][0][0]:
            d[name][0] = a,key
        if a > d[name][1][0]:
            d[name][1] = a,key

out = {}
for x in product((0,1),repeat=size):
    k = ''.join(map(str,x))
    for i,j in combinations([i for i in range(size) if active(x,i)],2):
        key = (k, i,j)
        base = test(x,i,j)
        add_record(out, 'before', base, key)
        clocks = []
        for r in range(size):
            v = test(x,i,j,r)
            clocks.append(v)
            add_record(out, 'oneclock', v, key+(r,))
        gen = [sum(col) - size*b for col,b in zip(zip(*clocks),base)]
        add_record(out, 'generator', gen, key)
        add_record(out, 'meanclock', [b*size+g for b,g in zip(base,gen)], key)
        add_record(out, 'genat0', [g if b==0 else 0 for b,g in zip(base,gen)], key)

for (kind,n),a in sorted(out.items()):
    print(kind,n, str(a[0][0]),a[0][1],str(a[1][0]),a[1][1])
