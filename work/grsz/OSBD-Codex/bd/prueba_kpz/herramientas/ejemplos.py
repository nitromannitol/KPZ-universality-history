#!/usr/bin/env python3
"""Intentos de refutación finita para el manuscrito de BD.

Aritmética exacta en el alfabeto finito ensayado. Las pruebas no sustituyen
al muestreo de Poisson ni a las demostraciones de uniformidad.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import inf

OFF = -inf


def advance(a, j, unit=1):
    """Regla física en un sitio. Se preserva la falta de acceso."""
    v = a.copy()
    v[j] = max(a.get(j-1, OFF), a.get(j, OFF) + unit, a.get(j+1, OFF))
    return v


def transmit(a, j, unit=1):
    """Traspuesta aplicada en sentido cronológico."""
    if a.get(j, OFF) == OFF:
        return a
    v = a.copy()
    v[j] += unit
    for i in (j-1, j+1):
        v[i] = max(a[j], a.get(i, OFF))
    return v


def propagate(a, word, step, unit=1):
    for j in word:
        a = step(a, j, unit)
    return a


def paired(a, b):
    return max((v+b.get(i, OFF) for i, v in a.items()), default=OFF)


def all_words(alphabet, maximum):
    for k in range(maximum+1):
        yield from product(alphabet, repeat=k)


def invalid_shortcuts():
    H = [propagate({x: 0}, [1], advance) for x in (0, 1)]
    M = [[max(row.get(y, OFF), 0) for y in (1, 2)] for row in H]
    assert M == [[0, 0], [1, 0]]
    assert M[0][0] + M[1][1] < M[0][1] + M[1][0]
    activity = lambda u, v: max(1, u, -v)
    a, b = (3, -3), (0, 0)
    low = tuple(map(min, a, b))
    high = tuple(map(max, a, b))
    old = activity(*a)+activity(*b)
    new = activity(*low)+activity(*high)
    assert (old, new) == (4, 6)
    # Comparar x en lugar de la altura desplazada utilizaría otra oferta.
    h = propagate({i: 0 for i in range(-3, 4)}, [0, 0]+[2]*6, advance)
    assert [h[x] for x in range(-1, 4)] == [0, 2, 0, 6, 0]
    e, f = 0, -1
    upper = max(h[-1], h[0]+1, h[1])+e
    assert h[2]+f-upper == 2 and h[0]+e > h[1]+e
    # Con silencio en el futuro, los dos déficits de §11 difieren sin cota.
    for M in (1, 2, 100, 1000000):
        hh = {6: M}
        assert max(hh.get(k, 0) for k in (0, 1, 6)) == M
        assert max(hh.get(k, 0) for k in (0, 2, 7)) == 0



def inspect_selection():
    # Los máximos de clase de §12 se miden aquí en cuartos.
    start = {i: -2*(i-2) for i in range(-2,8)}
    block = (3,4,3,2,4,3)
    tail = (4,3)
    after = propagate(start, block, advance, 4)

    def split_medians(h, word):
        p = propagate({2:-3, 3:1}, reversed(word), transmit, 4)
        q = propagate({4:3, 5:-1}, reversed(word), transmit, 4)
        left = {i:v for i, v in p.items() if v>=q.get(i,OFF)+2}
        right = {i:v for i, v in q.items() if v+2>p.get(i,OFF)}
        return paired(h, left), paired(h, right)

    assert split_medians(start, block+tail)==(15,11)
    assert split_medians(after, tail)==(15,13)
    for M in (1,2,10,10**6):
        h = {0:0,1:M,2:0}
        for w in [(),(2,)]:
            g = propagate(h,w,advance)
            assert max(h[0],h[1])-h[0] == M
            assert max(g[0],g[2])-g[0] == (M if w else 0)

    # Muestreo dependiente del éxito y falta de cancelación en aislamiento.
    outcomes = [z if not z else fresh for z,fresh in product((0,1),repeat=2)]
    assert outcomes.count(0) == 3 and outcomes.count(1) == 1
    same = [(1+a*b,1+a*b) for a,b in product((0,1),repeat=2)]
    assert all(x==y for x,y in same)
    one = [2+a for a,b in product((0,1),repeat=2)]
    two = [2+b for a,b in product((0,1),repeat=2)]
    assert sum(one)==sum(two) and sum(abs(a-b) for a,b in zip(one,two))==2


def kernels():
    counts = Counter()
    sites = range(-1, 3)
    for word in all_words(sites, 6):
        counts['words'] += 1
        # Las salidas fuera de la caja con el adjunto se permiten.
        # No hay donantes exteriores en esta palabra.
        H = {x: propagate({x: 0}, word, advance) for x in sites}
        K = {x: propagate({x: 0}, word, transmit) for x in sites}
        for j in sites:
            row = propagate({j: 0}, reversed(word), transmit)
            for i in sites:
                a, b = H[i].get(j, OFF), K[i].get(j, OFF)
                assert a == row.get(i, OFF), (word, i, j, H, row)
                assert a <= max(K[k].get(j, OFF) for k in sites if abs(k-i)<=1)
                assert b <= max(H[i].get(k, OFF) for k in sites if abs(k-j)<=1)
                counts['pairs'] += 1
        for x, y in combinations(sites, 2):
            for i, j in combinations(sites, 2):
                assert H[x].get(i, OFF)+H[y].get(j, OFF) >= H[x].get(j, OFF)+H[y].get(i, OFF)
                counts['monge'] += 1
    return counts


def classes(p, q):
    rows = set(p).union(q)
    left = {k:p[k] for k in rows if p.get(k, OFF)>q.get(k, OFF)}
    right = {k:q[k] for k in rows if p.get(k, OFF)<=q.get(k, OFF)}
    return left, right


def gapped(p, q):
    left, right = classes(p, q)
    return {**left, **{k+1:v for k, v in right.items()}}


def ordinary_jump(h, p, q, mark, side):
    before = classes(transmit(p, mark), transmit(q, mark))[side]
    after = classes(p, q)[side]
    return paired(before, h), paired(after, advance(h, mark))


def gap_table():
    """Todas las parejas de ofertas en tres filas sobre un alfabeto finito.

    Se permite un hueco, cualquier empate y perfiles de saltos grandes.
    Se prueba sólo el orden de las clases, sin imponer que vengan de un reloj.
    """
    counts = Counter()
    alphabet = (OFF, 0, 1, 3)
    sites = (-1, 0, 1)
    inputs = [dict(zip(range(-2, 4), H)) for H in product((0, 5), repeat=6)]
    inputs += [{k:(k*k+2*k*i+i*i*i)%7 for k in range(-2, 4)} for i in range(7)]

    for pair in product(alphabet, repeat=6):
        p = {i:x for i, x in zip(sites, pair[:3]) if x != OFF}
        q = {i:x for i, x in zip(sites, pair[3:]) if x != OFF}
        if not (p or q):
            continue
        left, right = classes(p, q)
        if left and right and max(left) >= min(right):
            continue
        gap = gapped(p, q)
        adj = [gapped(transmit(p, i), transmit(q, i)) for i in range(-1, 3)]
        for h in inputs:
            counts['tables'] += 1
            R = paired(gap, h)
            D = sum(paired(gap, advance(h, i))-paired(a, h) for i, a in zip(range(-1, 3), adj))
            if not left or not right or max(left)+1 != min(right):
                assert D == 0
                counts['separated'] += 1
                continue
            k, j = max(left), min(right)
            e, f = p[k], q[j]
            x, y, w = h[k], h[j], h[j+1]
            am = max(h[k-1], x+1)+e
            bm = max(w+1, h[j+2])+f
            if e > f:
                first = max(0, w+f-max(y+e, am, paired({i:v for i,v in gap.items() if i!=j+1}, h)))
                second = max(0, y+f-max(R, bm))
                shifted = {i-1:v for i,v in h.items()}
                side, m, u, start = 1, k, j, y+f
            else:
                first = max(0, x+e-max(y+f, bm, paired({i:v for i,v in gap.items() if i!=k}, h)))
                second = max(0, y+e-max(R, am))
                shifted = h
                side, m, u, start = 0, j, k, y+e
            assert D == first+second and first*second == 0, (h,p,q,D,first,second)
            if not D:
                continue
            name = ('>' if e>f else '=' if e==f else '<')+('1' if first else '2')
            counts[name] += 1
            V = max(abs(h[i]-h[i+1]) for i in range(k-1, k+3))
            assert D+abs(e-f)+abs(R-x-e)+abs(R-w-f) <= 4*V
            # §13 con la constante de precio y el umbral absorbidos en q.
            assert e+f > p.get(j, OFF)+q.get(k, OFF)
            shifted_debt = max(h[t+int(t>k)] + max(p.get(t, OFF)-e, q.get(t, OFF)-f)
                               for t in sites) - x
            assert 0 <= shifted_debt and abs(x+shifted_debt-(R-e)) <= abs(e-f)
            assert D+shifted_debt+abs(e-f) <= 5*V
            before, after = ordinary_jump(shifted, p, q, m if first else u, side)
            end = R if first else start
            assert before <= end-D and end <= after, (h,p,q,D,before,end,after)
    for key in ('>1', '>2', '=1', '=2', '<1', '<2'):
        assert counts[key]
    return counts



def meeting(word, q, b, counts):
    """En dieciseisavos de unidad. f_i=(q+b)i, g_0=3/16."""
    scale = 16
    n = len(word)
    starts = ({0: 0}, {1: 0})
    f = {i: (q+b)*i for i in range(-4, 6)}
    prefixes = [starts]
    continuation = [f]
    for j in word:
        prefixes.append(tuple(transmit(p, j, scale) for p in prefixes[-1]))
    for j in reversed(word):
        continuation.append(advance(continuation[-1], j, scale))
    continuation.reverse()
    F, G = (paired(p, f) for p in prefixes[-1])
    common = []
    for a in range(n+1):
        opt = [{i for i, v in p.items() if v+continuation[a][i]==value}
               for p, value in zip(prefixes[a], (F,G))]
        assert opt[0] and opt[1]
        common.append(opt[0].intersection(opt[1]))
    if not common[-1]:
        assert not any(common)
        return
    counts['meet'] += 1
    z = F-G-3
    u = next(i for i, sites in enumerate(common) if sites)
    assert len(common[u]) == 1
    d = next(iter(common[u]))
    donor = word[u-1]
    assert abs(donor-d) == 1
    P, Q = prefixes[u-1]
    k = min(donor, d)
    assert k in P and k+1 in Q
    assert P[k]+Q[k+1] > P.get(k+1, OFF)+Q.get(k, OFF)
    h = continuation[u]
    F0, G0 = paired(P, h), paired(Q, h)
    assert max(F0-P[k], G0-Q[k+1]) == h[d], (word, d)
    counts['strict_loss'] += (F0<F or G0<G)
    shifted = []
    for a, j in enumerate(word):
        p, w = prefixes[a]
        A, B = classes(p, {i:v+z for i, v in w.items()})
        if a == u-1:
            assert max(A) == k and min(B) == k+1
        shifted.append(j-int(bool(A) and j<=max(A)))
    p, w = prefixes[u]
    A, B = classes(p, {i:v+z for i, v in w.items()})
    assert max(A) == d
    counts['no_right'] += (not B)
    counts['right_donor' if donor>d else 'left_donor'] += 1

    winner = propagate({-1:q}, shifted, transmit, scale)
    assert paired(winner, f) >= F-abs(b)
    m = 2+int(q>0)
    moved = shifted[:u]+[d]*m+shifted[u:]
    loser = propagate({1:z}, moved, transmit, scale)
    assert paired(loser, f) >= F+8, (word, shifted, d)
    # Mover los descendientes de los tres relojes al final.
    # Es una perturbación extrema del orden de las columnas lejanas.
    marked = {d-1,d,d+1}
    stay, move = [], []
    for j in word[u:]:
        if j in marked:
            move.append(j)
            marked.update((j-1,j+1))
        else:
            stay.append(j)
    if stay+move != list(word[u:]):
        counts['reorder'] += 1
        assert propagate(f, reversed(stay+move), advance, scale) == h
        for i in range(-2,4):
            assert propagate({i:0}, stay+move, transmit) == propagate({i:0}, word[u:], transmit)


def meetings():
    counts = Counter()
    for word in all_words(range(-1,3), 6):
        for q, b in ((0,0), (2,4), (-2,-4)):
            counts['tests'] += 1
            meeting(word,q,b,counts)
    for case in ('strict_loss','right_donor','left_donor','no_right','reorder'):
        assert counts[case], (case, counts)
    # Contraejemplo a detener el traslado cuando se extinguen los derechos.
    for w1 in ((-1,1,1,1,1), (-1,0,0,0,0)):
        a = max(propagate({-1:0,1:-3}, w1, transmit, 16).values())
        assert (a>=4*16) == (w1[-1]==0)
    return counts


def orthants():
    """Ortantes de dos matrices con las mismas leyes de filas y distintas de columna."""
    # Dieciséis realizaciones por medida. La primera duplica sus átomos
    # para mantener el mismo denominador.
    M, N = [], []
    for x, y, p, q in product((0,1), repeat=4):
        M.append((2+x+p, x+q, x+p, 2+x+q))
        N.append((2+x+p, x+q, y+p, 2+y+q))
    assert all(a+d>b+c for a,b,c,d in M+N)
    assert Counter(N) == Counter((a,c,b,d) for a,b,c,d in N)
    for pos in [0,2]:
        assert Counter(s[pos:pos+2] for s in M) == Counter(s[pos:pos+2] for s in N)
    assert set(a-c for a,b,c,d in M)=={2}
    assert set(a-c for a,b,c,d in N)=={1,2,3}
    cases = strict = 0
    for f in (OFF,*range(-6,7),inf):
        def rows(a,b,c,d):
            if f == inf:
                return a,c
            return max(a+f,b), max(c+f,d)
        xx, yy = [[rows(*s) for s in measure] for measure in (M,N)]
        for r,t in product(range(-1,12),repeat=2):
            first = sum(a<=r and b<=t for a,b in xx)
            second = sum(a<=r and b<=t for a,b in yy)
            assert first>=second
            cases += 1
            strict += first>second
    assert strict
    return cases,strict


def parity():
    samples = [[], []]
    for bits in product((0,1), repeat=4):
        K = tuple(b+2*int(i in (0,3)) for i,b in enumerate(bits))
        assert K[0]+K[3] > K[1]+K[2]
        samples[sum(bits)%2].append(K)
    assert set(samples[0]).isdisjoint(samples[1])
    # Para f=(r,0) los cambios de maximizador son enteros entre -3 y 3.
    # Fuera de ese intervalo una misma fila determina ambos resultados.
    for r in range(-8,9):
        images = [Counter((max(r+2*a,2*c),max(r+2*b,2*d)) for a,b,c,d in group)
                  for group in samples]
        assert images[0] == images[1]
    return len(samples[0])+len(samples[1])


def ramps():
    """(48.9), malla de semienteros, W=2. Se ensayan picos repetidos."""
    cases = 0
    for i in range(1,6):
        for x in combinations_with_replacement(range(-2,3), i):
            def phi(j,t):
                u = min(t,x[-1]+2)
                return (j+1)*max(0,min(2,u-x[j]+2))-2*max(0,u-x[j])
            for p in combinations_with_replacement(range(-5,6), i):
                v = phi(i-1,p[0])
                for k in range(1,i):
                    v += phi(i-1-k,p[k])-phi(i-1-k,p[k-1])
                gap = max(x[-1]-p[0],p[-1]-x[-1],0)
                left = min(2,max(x[-1]-p[0],0))
                right = min(2,max(p[-1]-x[-1],0))
                assert v <= 2*i-left-2*right <= 2*i-min(2,gap), (x,p,v)
                if gap == 0:
                    assert v == 2*i
                cases += 1
    return cases


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Las aserciones deben activarse. No use -O.')
    invalid_shortcuts()
    inspect_selection()
    print('Palabras y orden', dict(kernels()))
    print('Tabla de la frontera', dict(gap_table()))
    print('Primer encuentro', dict(meetings()))

    print('Ortantes totales y con desigualdad estricta', orthants())
    print('Matrices de paridad', parity())
    print('Rampas del horizonte', ramps())
