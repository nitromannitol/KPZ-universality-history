"""Balance de [405], sin las pérdidas auxiliares, en aritmética racional."""
from fractions import Fraction as F

G = F(25, 51)
lo, hi = -3*G/2, 3*G
x1, x2 = 1-3*G, 6*G-2
left, right = -F(4, 11), F(3, 10)
switch, middle, last = 6*G/11, F(2, 5), F(23, 17)
n = 64


def bounds(x, case, Y=None, extra=None):
    """Cada variable usa potencias de ell, con las escalas de [405, §2]."""
    u = min(x, F(0))
    p = max(x, F(0))/2
    y = 3*(x-G)/5
    assert lo <= y <= x and lo <= x <= hi
    ae = F(1, 10)
    g = F(0)
    if case in ("resta", "directa", "alta"):
        assert extra is not None and x >= right
        assert 0 < y+extra < x
        if case == "alta":
            Y = y+extra
        else:
            Y = y
            g = (x-y-extra)/2
    elif case in ("etapas", "alejada"):
        other = u-F(1, 200)
        assert left <= x <= right
        assert -F(13, 25) < y < other < u
        if x >= 0:
            assert y > -F(2, 5)
        if case == "alejada":
            Y = other
        else:
            g = p
            if Y is None:
                Y = y
            assert y <= Y <= other
    else:
        assert x <= left and case == "baja"
        Y = y
    assert -F(3, 4) < Y <= x
    if x <= 0:
        assert 3*(1+Y) >= 1+x+F(1, 2)

    sm = F(5, 6)+Y/3
    L = G+u-Y/3
    if case == "directa":
        assert x >= last and sm > p
        return {"directa": L-g}
    a = (L-g)/4
    D = sm-a
    z = p+F(5, 6)+x/3-2*D
    assert a >= 0 and D > max(F(1, 2), p) and z < 0
    J = z+F(5, 6)+G-a
    K = 2*z+F(5, 6)+G
    I = J-2*(1+x)/3+u
    w = G-F(1, 3)+(u-p)/3
    E = G-F(1, 3)+p-(x+Y)/3
    costs = {"z": z, "mala": L-4*a-g, "vecino": L+p-D-g, "alto": L+n*z-g}
    if case == "resta":
        costs["R1"] = J+a-2*(1+x)/3-g
        costs["R2"] = J+a-F(5, 6)-x/3-g
        costs["w-g"] = w-g
        return costs
    costs["K1"] = K-2*(1+x)/3+u
    costs["K2"] = K-F(5, 6)-x/3
    J2 = J-F(5, 6)-x/3
    if x <= 0:
        terms = [-F(1, 6)+x/3, x]
        if x <= -F(1, 2):
            terms.append(F(1, 4)+3*x/4)
        if x >= -F(1, 2):
            terms.extend([3*x/4, -F(1, 2)-2*x/3])
        costs["J2_Z"] = J2+max(terms)
    if x >= 0:
        costs["J2"] = J2
    if case == "etapas":
        I += -p-u+min(0, (x+2*Y)/3)
    costs["I_" + case] = I
    if x1 <= x <= x2:
        assert sm-ae > max(F(1, 2), p)
        if case != "alta":
            assert min(D, sm-ae) > max(F(1, 2), 2*p) and Y < F(1, 5)
        v = F(5, 6)+x/3-2*sm+2*ae
        costs.update({"w+z": w+z, "E-4a+u": E-4*a+u, "E-4ae+u": E-4*ae+u,
                      "E+z-a": E+z-a, "E+2z": E+2*z,
                      "E+v-ae+u": E+v-ae+u, "E+2v+u": E+2*v+u,
                      "E2": G-F(1, 6)+v,
                      "E3": G-F(1, 3)+x/3+v, "E4": G-F(2, 3)})
    if x <= x1 or x >= x2:
        costs["w"] = w
    return costs

def maxima():
    data = {}
    nodes = [lo, -F(1, 2), x1, left, F(0), switch, right, middle, x2, last, hi]
    assert nodes == sorted(nodes)
    for x in nodes:
        cases = []
        if x <= left:
            cases.append(("baja", None))
        if left <= x <= right:
            cases.extend([("etapas", None), ("alejada", None)])
        if x >= right:
            extras = ([F(3, 25)] if x <= middle else []) + ([F(1, 5)] if x >= middle else [])
            for extra in extras:
                cases.append(("alta", extra))
                if x <= last:
                    cases.append(("resta", extra))
                if x >= last:
                    cases.append(("directa", extra))
        for case, extra in cases:
            vals = bounds(x, case, extra=extra)
            if case == "etapas":
                top = bounds(x, case, Y=min(x, 0)-F(1, 200))
                assert all(top[k] <= val for k, val in vals.items())
            for key, val in vals.items():
                data[key] = max(data.get(key, (val, x, case)), (val, x, case))
    return data


if __name__ == "__main__":
    assert left > -F(37, 100)
    assert 11*switch == 6*G
    assert last == (9*G+1)/4
    gamma = eta = F(1, 1000)
    rho = F(3, 4)
    assert 1+hi <= 2+2*rho/3-eta
    assert -2+2*gamma+F(5, 6)+G < 0
    assert -2+2*gamma+2*rho+F(5, 6)+G-F(99, 100) < 0
    assert G-1-lo/3 < 0
    q = F(11, 6)+G
    nu = F(3, 2)*(q+F(1, 2))
    assert (q, nu, nu/(1+nu)) == (F(79, 34), F(72, 17), F(72, 89))
    for key, (v, x, c) in maxima().items():
        print(f"{key:14} {str(v):13} {str(x):10} {c}")
        assert v <= 0
