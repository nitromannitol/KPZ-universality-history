"""Balance afín de [380]. Pérdidas arbitrarias no incluidas."""
from fractions import Fraction as F

G = F(4, 9)
lo, hi = -3*G/2, 3*G
x1, x2 = -F(1, 3), F(2, 3)
u1, u2 = -F(1, 5), F(1, 3)
switch = 3*G/13
n = 64
nodes = [lo, x1, -F(1, 4), u1, F(0), switch, u2, F(3, 5), x2, F(1), hi]


def bounds(x, case):
    """Costos relativos a P_H, con sus condiciones auxiliares."""
    u = min(x, 0)
    p = max(x, F(0))/2
    y = 3*(x-G)/5
    high = case in ("alta", "resta")
    if high:
        assert 1 <= x <= hi
        assert 0 < y < y+F(1, 8) < x
    else:
        assert x <= 1
    Y = y+F(1, 8) if case == "alta" else y
    if case in ("etapas", "alejada"):
        assert u1 <= x <= u2
        other = y+F(3, 25)-F(3, 5)*p
        assert -F(2, 5) < y < other < min(x, 0)
        if x >= 0:
            assert y > -F(7, 25)
        if case == "alejada":
            Y = other
    gain = (x-y-F(1, 8))/2 if case == "resta" else F(0)
    if case in ("media", "corta"):
        assert F(3, 5) <= x <= x2 and 0 < y < y+F(1, 32) < x
    if case == "media":
        Y += F(1, 32)
    sm = F(5, 6)+Y/3
    L = G+u-Y/3
    a = L/4
    if x1 <= x <= -F(1, 4) and case == "duracion":
        a += -F(1, 12)-x/3
    if case == "resta":
        a -= F(1, 32)
    if case == "etapas":
        gain = p
        a -= p/4
    if case == "corta":
        gain = (x-y-F(1, 32))/2
        a -= F(1, 80)
    D = sm-a
    z = p+F(5, 6)+x/3-2*D
    assert 0 <= a and 0 <= L
    assert D > F(1, 2) and D > p and z < 0
    assert -1 < Y < x or Y == x == lo
    if x <= x2:
        assert D > 2*p and 1+Y < F(6, 5)
    if x <= 0:
        assert 3*(1+Y) > 1+x+F(1, 2)
    J = z+F(5, 6)+G-a
    K = 2*z+F(5, 6)+G
    I = J-2*(1+x)/3+u
    w = G-F(1, 3)+(u-p)/3
    E = G-F(1, 3)+p-(x+Y)/3
    v = F(5, 6)+x/3-2*sm+F(1, 5)
    costs = {"z": z, "mala": L-4*a-gain, "vecino": L+p-D-gain,
             "alto": L+n*z-gain}
    if case == "resta":
        costs["R1"] = J+a-2*(1+x)/3-gain
        costs["R2"] = J+a-F(5, 6)-x/3-gain
    else:
        costs["K1"] = K-2*(1+x)/3+u
        costs["K2"] = K-F(5, 6)-x/3
        if x <= -F(1, 4):
            # Cada una de las cuatro potencias de Z_H(q_H).
            for i, term in enumerate([3*x/4, -F(1, 2)-2*x/3,
                                      -F(1, 6)+x/3, x]):
                costs["J2_"+str(i)] = J-F(5, 6)-x/3+term
        if x >= -F(1, 4):
            costs["J2"] = J-F(5, 6)-x/3
        if case == "etapas":
            I += -p-u+min(0, (2*x+y)/3)
        costs["I_" + case] = I
    if case in ("duracion", "etapas", "alejada", "media", "corta"):
        assert x1 <= x <= x2
        assert sm-F(1, 10) > max(F(1, 2), 2*p)
        costs.update({"w+z": w+z, "E-4a": E-4*a, "E-2/5": E-F(2, 5),
                      "E+z": E+z, "E+v": E+v, "E2": G-F(1, 6)+v,
                      "E3": G-F(1, 3)+x/3+v, "E4": G-F(2, 3)})
    else:
        costs["w"] = w
    return costs

def maxima():
    data = {}
    for x in nodes:
        cases = []
        if x <= x1 or x2 <= x <= 1:
            cases.append("comun")
        if x1 <= x <= x2 and (x <= u1 or u2 <= x <= F(3, 5)):
            cases.append("duracion")
        if F(3, 5) <= x <= x2:
            cases.extend(["media", "corta"])
        if u1 <= x <= u2:
            cases.extend(["etapas","alejada"])
        if x >= 1:
            cases.extend(["alta","resta"])
        for case in cases:
            for key, val in bounds(x, case).items():
                data[key] = max(data.get(key, (val, x, case)), (val, x, case))
    return data

if __name__ == "__main__":
    a0, gamma, rho, eta = F(49, 50), F(1, 500), F(101, 200), F(1, 500)
    assert G < F(7, 15)
    assert -2+2*gamma+F(5, 6)+G-lo < 0
    assert -2+2*gamma+F(10, 3)*rho+F(5, 6)+G-a0 < 0
    assert 1+hi < 2+2*rho/3-eta
    assert 13*switch-3*G == 0
    q = F(11, 6)+G
    nu = F(3, 2)*(q+F(1, 2))
    assert (q, nu, nu/(1+nu)) == (F(41,18), F(25,6), F(25,31))
    for key,(v,x,c) in maxima().items():
        print(f"{key:14} {str(v):13} {str(x):10} {c}")
        assert v <= 0
