"""Verificación racional del balance de [369], antes de pérdidas pequeñas."""
from fractions import Fraction as F

G = F(5, 12)
lo, hi = -3*G/2, 3*G
x1, x2 = -F(1, 4), F(1, 2)
u1, u2 = -F(1, 10), F(3, 20)
switch = F(15, 208)
nodes = [lo, x1, u1, F(0), switch, u2, x2, hi]


def bounds(x, case):
    """Potencias relativas a P_H y cotas auxiliares."""
    u = min(x, 0)
    p = max(x, F(0))/2
    y = 3*(x-G)/5
    r = y+F(1, 16)
    if case != "comun":
        assert u1 <= x <= u2
        assert F(18, 25) < 1+r < 1+min(x, 0)
        assert 1+y > F(3, 5)
    if case == "lejos":
        y = r
    sm = F(5, 6)+y/3
    L = G+u-y/3
    a = L/4
    D = sm-a
    z = p+F(5, 6)+x/3-2*D
    assert 0 <= L <= F(1, 2)
    assert y <= x and 1+y > 0
    assert D > F(1, 2) and D > p
    assert z <= (x-hi)/3
    if x <= x2:
        assert D > 2*p and 1+y < F(6, 5)
    if x <= 0:
        assert 3*(1+y) > 1+x
    J = z+F(5, 6)+G-a
    K = 2*z+F(5, 6)+G
    gain = F(0)
    if case == "cambio":
        gain = p+u-min(0, x+(r-x)/3)
        assert gain >= 0
    w = G-F(1, 3)+(u-p)/3
    E = G-F(1, 3)+p-(x+y)/3
    v = F(5, 6)+x/3-2*sm+F(1, 5)
    costs = {"L+p-D": L+p-D, "J2": J-F(5, 6)-x/3,
             "K1": K-2*(1+x)/3+u, "K2": K-F(5, 6)-x/3}
    if case != "comun" or x <= u1 or x >= u2:
        costs["J1_" + case] = J-2*(1+x)/3+u-gain
    if x <= x1 or x >= x2:
        costs["w"] = w
    if x1 <= x <= x2:
        assert sm-F(1, 10) > max(F(1, 2), 2*p)
        costs.update({"w+z": w+z, "E-4a": E-4*a, "E-2/5": E-F(2, 5),
                      "E+z": E+z, "E+v": E+v, "E2": G-F(1, 6)+v,
                      "E3": G-F(1, 3)+x/3+v, "E4": G-F(2, 3)})
    return costs


def maxima():
    data = {}
    for x in nodes:
        cases = ["comun"]
        if u1 <= x <= u2:
            cases.extend(["cambio", "lejos"])
        for case in cases:
            for key, val in bounds(x, case).items():
                data[key] = max(data.get(key, (val, x, case)), (val, x, case))
    return data


if __name__ == "__main__":
    assert F(11, 6)+G == F(9, 4)
    assert -2+F(3, 4)+F(5, 6)+G == 0
    assert -2+F(10, 3)*F(3, 8)-F(1, 2)+F(5, 6)+G == 0
    assert 1+hi == 2+F(2, 3)*F(3, 8)
    assert F(13, 15)*switch == F(1, 16)
    assert F(3, 2)*(F(9, 4)+F(1, 2)) == F(33, 8)
    assert F(33, 8)/(1+F(33, 8)) == F(33, 41)
    for key, (val, x, case) in maxima().items():
        print(f"{key:11} {str(val):12} {str(x):10} {case}")
        assert val <= 0
