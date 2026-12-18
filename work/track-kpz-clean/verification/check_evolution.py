"""Finite checks for the comparison at one obstacle. These tests are not proofs."""
from itertools import product
from fractions import Fraction

def shifted(x, d, factor=-1):
    return tuple(a + factor * b for a,b in zip(x,d))

def check_weights():
    # For the log integral we compare ratios of sums, using exact integer powers.
    n = 4
    hats = [tuple(max(2-abs(i-j),0) for i in range(n)) for j in range(-1,n+1)]
    assert all(sum(c)==4 for c in zip(*hats))
    count = 0
    for y in product(range(3), repeat=n):
        for kind in ['max','log']:
            def score(v):
                terms = [2**(x+10+i%2) for i,x in enumerate(v)]
                return max(terms) if kind=='max' else sum(terms)
            weights = []
            z = y
            for hat in hats:
                down = shifted(z,hat)
                w = Fraction(score(z),score(down))
                assert w>=1
                for d in product(*[[0] if t else [0,1,2] for t in hat]):
                    w1 = Fraction(score(shifted(z,d,1)),score(shifted(down,d,1)))
                    assert w1 <= w
                weights.append(w)
                z=down
            assert score(y)==16*score(z)
            for e in product([0,2,4],repeat=n):
                target = shifted(y,e)
                z=y
                bound=Fraction(1)
                for hat,w in zip(hats,weights):
                    down=shifted(z,hat)
                    upper = lambda v: tuple(max(x,t) for x,t in zip(v,target))
                    if any(x and v for x,v in zip(hat,e)):
                        bound*=w
                        assert Fraction(score(upper(z)),score(upper(down)))<=w
                    else:
                        assert upper(z)==upper(down)
                    z=down
                assert upper(z)==target
                assert Fraction(score(y),score(target))<=bound
                count+=1
    return count

def check_margins():
    # Units of eta/2. The oscillation cost of a whole two-cell interval is 4.
    count=0
    for s in range(16,21):
        for ta,tb in product(range(-4,5),repeat=2):
            if abs(ta-tb)>4: continue
            for da,db in product(range(-2,3),repeat=2):
                assert s+ta+da>0   # skipped, Y to X
                assert s+tb+db<32  # first X end
                count+=1
    for s in range(32,37):
        for ta,tb in product(range(-4,5),repeat=2):
            if abs(ta-tb)>4: continue
            for da,db in product(range(-2,3),repeat=2):
                assert s+ta>0 and s+tb>0  # skipped and next X constraint
                assert s+tb+db>20         # no switch back on first Y cell
                assert s+ta+da<=48 and s+tb+db<=48
                count+=1
    return count

def check_series():
    # Formal identity L'=k z^2 L and L(z)L(-z)=1 in the centered frame.
    for k in (Fraction(0), Fraction(1,7), Fraction(3)):
        coeff=[Fraction(1),Fraction(0),Fraction(0)]
        for j in range(3,31):
            coeff.append(k*coeff[j-3]/j)
        for j in range(31):
            assert sum((-1)**r*coeff[r]*coeff[j-r] for r in range(j+1))==(j==0)
    return 3*31

if __name__=='__main__':
    print('Overlapping lowerings',check_weights())
    print('Switch margins',check_margins())
    print('Series coefficients',check_series())
