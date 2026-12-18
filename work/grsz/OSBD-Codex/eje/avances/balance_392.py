"""Balance por tramos de [392]. Se trabaja sin las pérdidas libres."""
from fractions import Fraction as F

G = F(7, 15)
lo, hi = -3*G/2, 3*G
x1, x2 = 1-3*G, 6*G-2
u1, u2 = -F(7, 25), F(9, 20)
switch = 6*G/11
n = 64


def bounds(x, case, Y=None, ae=None):
    """Expresiones afines en cada subintervalo cerrado de la prueba."""
    u = min(x, 0)
    p = max(x, F(0))/2
    y = 3*(x-G)/5
    gain = F(0)
    if case in ("alta", "resta"):
        assert x >= x2-F(1, 100)
        assert 0 < y < y+F(3, 20) < x
    if case == "resta":
        gain = (x-y-F(3, 20))/2
    if case in ("etapas", "alejada"):
        other = u-F(1, 200)
        assert u1 <= x <= u2
        assert -F(1, 2) < y < other < u
        if x >= 0:
            assert y > -F(2, 5)
        if x >= F(2, 5):
            assert y > -F(7, 25) and x+2*y >= 0
        if case == "alejada":
            Y = other
        else:
            gain = p
            if Y is None:
                Y = y
            assert y <= Y <= other
    else:
        Y = y+F(3, 20) if case == "alta" else y
    assert -F(3, 4) < Y <= x
    if x <= 0:
        assert 3*(1+Y) >= 1+x+F(3, 5)
    sm = F(5, 6)+Y/3
    L = G+u-Y/3
    a = L/4
    if case == "resta":
        a -= F(1, 18)
    if case == "etapas":
        a -= p/4
    D = sm-a
    z = p+F(5, 6)+x/3-2*D
    assert min(L, a) >= 0 and D > max(F(1, 2), p) and z < 0
    J = z+F(5, 6)+G-a
    K = 2*z+F(5, 6)+G
    I = J-2*(1+x)/3+u
    w = G-F(1, 3)+(u-p)/3
    E = G-F(1, 3)+p-(x+Y)/3
    costs = {"z": z, "mala": L-4*a-gain, "vecino": L+p-D-gain,
             "alto": L+n*z-gain}
    if case == "resta":
        costs["R1"] = J+a-2*(1+x)/3-gain
        costs["R2"] = J+a-F(5, 6)-x/3-gain
    else:
        costs["K1"] = K-2*(1+x)/3+u
        costs["K2"] = K-F(5, 6)-x/3
        J2 = J-F(5, 6)-x/3
        if x <= -F(1, 10):
            terms = [-F(1, 6)+x/3, x]
            if x <= -F(1, 2):
                terms.append(F(1, 4)+3*x/4)
            if x >= -F(1, 2):
                terms.extend([3*x/4, -F(1, 2)-2*x/3])
            costs["J2_Z"] = J2+max(terms)
        if x >= -F(1, 10):
            costs["J2"] = J2
        if case == "etapas":
            I += -p-u+min(0, (x+2*Y)/3)
        costs["I_" + case] = I
    if case in ("duracion", "etapas", "alejada"):
        assert x1 <= x <= x2
        assert ae is not None
        if x < x2:
            assert min(D, sm-ae) > max(F(1, 2), 2*p)
            assert Y < F(1, 5)
        else:
            # Extremo formal. Se retira una franja de ancho delta.
            assert D == sm-ae == 2*p and Y == F(1, 5)
        v = F(5, 6)+x/3-2*sm+2*ae
        costs.update({"w+z": w+z, "E-4a+u": E-4*a+u, "E-4ae": E-4*ae,
                      "E+z-a": E+z-a, "E+2z": E+2*z,
                      "E+v-ae": E+v-ae, "E+2v": E+2*v,
                      "E2": G-F(1, 6)+v,
                      "E3": G-F(1, 3)+x/3+v, "E4": G-F(2, 3)})
    else:
        costs["w"] = w
    return costs

def maxima():
    data = {}
    nodes = [lo, -F(1, 2), x1, u1, -F(1, 10), F(0), switch,
             F(2, 5), u2, x2, hi]
    for x in nodes:
        cases = []
        if x <= x1:
            cases.append("comun")
        if x1 <= x <= x2 and (x <= u1 or x >= u2):
            cases.append("duracion")
        if u1 <= x <= u2:
            cases.extend(["etapas", "alejada"])
        if x >= x2:
            cases.extend(["alta", "resta"])
        for case in cases:
            for ae in ([F(9, 80)] if x <= 0 else []) + ([F(1, 10)] if x >= 0 else []):
                vals = bounds(x, case, ae=ae)
                if case == "etapas":
                    top = bounds(x, case, Y=min(x, 0)-F(1, 200), ae=ae)
                    assert all(top[key] <= v for key, v in vals.items())
                for key, val in vals.items():
                    data[key] = max(data.get(key, (val, x, case)), (val, x, case))
    for case in ["alta", "resta"]:
        vals = bounds(x2-F(1, 100), case)
        assert vals["w"] == F(1, 600)
        for key, val in vals.items():
            if key != "w":
                assert val <= 0
    return data


if __name__ == "__main__":
    assert 11*switch == 6*G
    gamma = eta = F(1, 1000)
    assert -2+F(5, 6)+G-lo == 0
    assert -2+2*gamma+F(5, 6)+G < 0
    for low, high, rho in [(F(99, 100), F(133, 100), F(101, 200)),
                           (F(133, 100), hi, F(151, 250))]:
        assert 1+high <= 2+2*rho/3-eta
        assert -2+2*gamma+10*rho/3+F(5, 6)+G-low < 0
    q = F(11, 6)+G
    nu = F(3, 2)*(q+F(1, 2))
    assert (q, nu, nu/(1+nu)) == (F(23, 10), F(21, 5), F(21, 26))
    for key, (v, x, c) in maxima().items():
        print(f"{key:14} {str(v):13} {str(x):10} {c}")
        assert v <= 0
