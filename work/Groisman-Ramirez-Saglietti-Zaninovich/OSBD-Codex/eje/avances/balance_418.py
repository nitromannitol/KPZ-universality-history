"""Verificación racional del balance de [418]. No usa librerías externas."""
from fractions import Fraction as F
from itertools import combinations

G = F(5, 9)
lo, hi = -3*G/2, 3*G
x1, x2 = 1-3*G, 6*G-2
cut, sl, stop = F(19, 50), F(12, 25), F(9, 50)
n = 64
lowe = -F(1, 4)
shift = 2*G-F(2, 3)

# Variables afines A + B*x + C*Y. El cero de cada expresión es una recta.
def line(expr):
    a = expr(F(0), F(0))
    return a, expr(F(1), F(0))-a, expr(F(0), F(1))-a


def top(x, low):
    return min(x, stop if low else 4*x/3-shift)


def y(x):
    return 3*(x-G)/5


def lines():
    # Alturas base, extremos de los soportes y cambios de régimen.
    for a in (lo, x1, -F(1, 2), lowe, F(0), stop, cut, sl, G, x2,
              F(7, 5), hi):
        yield -a, F(1), F(0)
    for a in (0, stop):
        yield -F(a), F(0), F(1)
    for fn in (lambda x, Y: Y-y(x), lambda x, Y: Y-x,
               lambda x, Y: Y-4*x/3+shift,
               lambda x, Y: x+2*Y, lambda x, Y: 2*x+Y,
               # Delta-g=0 en la resta alta.
               lambda x, Y: G-x/2+Y/6, lambda x, Y: G-x/2-Y/3,
               # Empates entre las dos opciones de 4a, en las etapas
               # cortas y medias. Los alejados tienen g=0.
               lambda x, Y: F(1, 3)-2*x/3+Y,
               lambda x, Y: F(1, 3)-2*x/3,
               lambda x, Y: F(1, 3)-2*x/3+Y/2):
        yield line(fn)


def vertices():
    v = set()
    for (a,b,c), (p,q,r) in combinations(lines(), 2):
        det = b*r-c*q
        if not det:
            continue
        x, Y = (c*p-a*r)/det, (a*q-b*p)/det
        if lo <= x <= hi and y(x) <= Y <= x:
            v.add((x,Y))
    return sorted(v)


def modes(x, Y):
    if x <= cut and Y <= 0:
        yield "corta"
    if (0 <= x <= sl and 0 <= Y <= stop) or (
            cut <= x <= sl and Y <= stop):
        yield "media"
    if sl <= x and Y <= top(x, False):
        margin = G-Y/3-(x-max(Y,F(0)))/2
        if margin <= 0:
            yield "directa"
        if margin >= 0:
            yield "alta"
    if ((x <= sl and Y == top(x, True)) or
            (x >= sl and Y == top(x, False))):
        yield "alejada"


def check(x, Y, mode, ae):
    u = min(x,F(0))
    p = max(x,F(0))/2
    sm = F(5, 6)+Y/3
    L = G+u-Y/3
    E = G-F(1, 3)+p-(x+Y)/3
    w = G-F(1, 3)+(u-p)/3
    if mode == "corta":
        g = p+u-Y
    elif mode == "alejada":
        g = F(0)
    else:
        g = (x-max(Y,F(0)))/2
    assert y(x) >= lo and g >= 0 and sm > p and 1+Y >= F(1, 6)
    if x <= 0:
        assert 2+3*Y-x >= F(1, 3)
    if mode == "corta" and x >= 0:
        assert 1+Y > F(3, 5)
    if mode == "media":
        assert 1+Y > F(18, 25) and Y < F(1, 5) and x < F(7, 10)
    if mode in ("alta","directa"):
        assert 1+Y > F(9,10) and 1+Y+F(1,2)-p > F(1,4)
    if mode == "directa":
        return {"directa": L-g}
    a = (L-g)/4 if mode == "alta" else max(L-g,E+u)/4
    D = sm-a
    z = p+F(5, 6)+x/3-2*D
    assert a >= 0 and D > max(F(1, 2),p) and z < 0
    A = z+F(5, 6)+G-a
    K = 2*z+F(5, 6)+G
    raw_gain = p if mode == "corta" else g
    costs = {"z": z, "malo": L-4*a-g, "vecino": L+p-D-g,
             "resto": L+n*z-raw_gain}
    if mode == "alta":
        costs.update({"R1": A+a-2*(1+x)/3-g,
                      "R2": A+a-F(5, 6)-x/3-g, "w-g": w-g})
        return costs
    psi = Y if mode == "corta" else u
    costs["I-"+mode] = G-F(2,3)+p-raw_gain-Y+psi
    J = A-F(5,6)-x/3
    ellz = (Y-x)/3 if mode=="corta" else F(0)
    if x <= 0:
        pieces = [x, -F(1,6)+x/3]
        if x <= -F(1,2):
            pieces.append(F(1,4)+3*(x+ellz)/4)
        if x >= -F(1,2):
            pieces.extend([3*(x+ellz)/4,-F(1,2)-2*x/3])
        costs["J2+Z"] = J+ellz+max(pieces)
    if x >= 0:
        amp = min(F(0),ellz+max(F(0),x+ellz))
        costs["J2"] = J-raw_gain+amp
    costs["K1"] = K-2*(1+x)/3+u
    costs["K2"] = K-F(5,6)-x/3
    if x <= x1 or x >= x2:
        costs["w"] = w
    if x1 <= x <= x2:
        assert sm-ae > max(F(1,2),p)
        if mode != "alejada":
            assert min(D, sm-ae) > max(F(1,2),2*p) and Y < F(1,5)
        v = F(5,6)+x/3-2*sm+2*ae
        costs.update({"w+z": w+z, "E-4a+u": E-4*a+u, "E-4ae+u": E-4*ae+u,
                      "E+z-a+u": E+z-a+u, "E+2z+u": E+2*z+u,
                      "E+v-ae+u": E+v-ae+u, "E+2v+u": E+2*v+u,
                      "E2": G-F(1,6)+v, "E3": G-F(1,3)+x/3+v,
                      "E4": G-F(2,3)})
    return costs


def maxima():
    data = {}
    total = 0
    for x, Y in vertices():
        for mode in modes(x,Y):
            exps = []
            if x <= lowe:
                exps.append(F(3,50))
            if x >= lowe:
                exps.append(F(9,100))
            for ae in exps:
                for k, v in check(x,Y,mode,ae).items():
                    data[k] = max((v,x,Y,mode),data.get(k,(v,x,Y,mode)))
                    total += 1
    return data,total


if __name__ == "__main__":
    for x, _ in vertices():
        if x <= sl:
            assert y(x) <= top(x, True)
        if x >= sl:
            assert y(x) <= top(x, False)
    eta = F(1, 1000)
    # Cerca de hi se toma rho=1-t, eta=t/4, extremo hi-t.
    # Su margen derecho es t/12. Para el costo probamos el peor rho=1.
    for first,last,rho in [(F(99,100),F(7,5),F(3,4)),(F(7,5),hi,F(1))]:
        if last < hi:
            assert 1+last <= 2+2*rho/3-eta
        else:
            assert 1+hi == 2+2*rho/3 and 1 > F(2,3)+F(1,4)
        assert -2+2*eta+2*rho+F(5,6)+G-first < 0
    assert G-1-lo/3 < 0 and -2+2*eta+F(5,6)+G < 0
    q = F(11,6)+G
    nu = F(3,2)*(q+F(1,2))
    assert (q,nu,nu/(1+nu)) == (F(43,18),F(13,3),F(13,16))
    data,total = maxima()
    print(len(vertices()), "vértices", total, "evaluaciones")
    for k, (v,x,Y,mode) in data.items():
        print(f"{k:14} {str(v):13} {str(x):10} {str(Y):10} {mode}")
        assert v <= 0
