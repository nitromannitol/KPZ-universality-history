"""Controles finitos de cajas_forma. Ejecutar con python3 -B en modo normal."""
from itertools import product
from fractions import Fraction as Q
import cajas_forma as c


def comprobar_palabras(m, d):
    filas = range(1, m+1)
    cubiertas = [set(i for i in filas if mascara & 2**(i-1)) for mascara in range(2**m)]
    sumas = [[0]*(d+1) for _ in cubiertas]
    z = [Q(0) for _ in range(d+1)]
    b = Q(5, 4)
    for k in range(d+1):
        for w in product(filas, repeat=k):
            mejor = [-1]*len(cubiertas)
            for a in range(2**k):
                cadena = [v for i, v in enumerate(w) if a & 2**i]
                if sorted(cadena) == cadena:
                    filas_cadena = set(cadena)
                    for l, A in enumerate(cubiertas):
                        if A <= filas_cadena:
                            mejor[l] = max(mejor[l], len(cadena))
            for l, n in enumerate(mejor):
                sumas[l][k] += max(0, n)
            # Regla física con semilla. Comparación aparte con la definición cruda.
            alturas = [0]+[-1]*(m-1)
            for i in w:
                v = max(alturas[max(0, i-2):i])
                if v >= 0:
                    alturas[i-1] = v+1
            assert alturas[-1] == mejor[-2]
            if alturas[-1] >= 0:
                z[k] += b**alturas[-1]
    for l, A in enumerate(cubiertas):
        assert sumas[l] == c.recuentos(m, A, d)[0]
    assert z == c.recuentos(m, range(2, m+1), d, b)[0]
    return sum(m**k for k in range(d+1))


def contiene(x, y):
    assert x.inf <= y <= x.sup, (x, y)


def principal():
    inversa = c.Caja(3, 3).inverso()
    assert inversa == c.punto(Q(1, 3))
    assert type(inversa.inf) is Q and type(inversa.sup) is Q
    for a, b in ((0.1, 1), (1, 0), (1, 1.0)):
        try:
            c.Caja(a, b)
        except (TypeError, ValueError):
            continue
        raise AssertionError("Caja debe rechazar los extremos inválidos")
    n = sum(comprobar_palabras(m, d) for m, d in [(1, 8), (2, 8), (3, 6), (4, 5)])
    for t in map(Q, ("1/100", "1/4", "4/7", "1", "2", "15/4", "100")):
        r = c.raiz(t)
        contiene(r*r, t)
        x = c.logaritmo(t)
        assert c.exponencial(x.inf).inf <= t <= c.exponencial(x.sup).sup
        for y in (t, -t):
            contiene(c.logaritmo(c.exponencial(y)), y)
        contiene(c.exponencial(-t)*c.exponencial(t), 1)
        assert (x.sup-x.inf) <= Q(1, 2**126)
    g, b = c.forma_apoyo(5, 1, 2, malla=True, filas=1, orden=24)
    assert g.inf > Q(6269, 1000) and g.sup < Q(9473, 1000) and b.inf >= 1
    assert c.superior(4, 1, 0, 12, 48) > 4
    assert c.semilla(4, 0, Q(3, 2), 60).inf <= c.exponencial(2).sup
    assert c.semilla(4, 0, Q(3, 2), 60).sup >= c.exponencial(2).inf
    c.medias(3, Q(7, 5), 15, grupos=True)
    x, y = c.dos_duraciones(4, 1)
    contiene(x, 8)
    contiene(y, Q(3, 2))
    for t in (2, Q(11, 2), 16):
        for q in (Q(1, 4), Q(3, 2), Q(2), Q(5, 2)):
            m = c.tamano(t, q)
            assert (m//8)**(2*q.denominator) < t**(3*q.numerator) <= m**(2*q.denominator)
    print(n, "palabras, todos los subconjuntos y los controles de intervalos aprobados")


if __name__ == "__main__":
    principal()
