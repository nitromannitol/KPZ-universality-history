"""Comprobaciones exactas de fórmulas finitas y márgenes en el estudio cerca del eje.

Ejecutar en eje/ con python3 -B avances/verificar_estructura.py.
No prueba uniformidad asintótica ni sustituye la revisión de los argumentos.
"""
from bisect import bisect_right
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations_with_replacement, product, permutations
from math import factorial, comb, prod


def forma_rsk(palabra, filas):
    tabla = [[] for _ in range(filas)]
    for x in palabra:
        for fila in tabla:
            k = bisect_right(fila, x)
            if k == len(fila):
                fila.append(x)
                break
            fila[k], x = x, fila[k]
        else:
            raise AssertionError("Hacen falta más filas que símbolos")
    return tuple(tuple(fila) for fila in tabla)


def libre(palabra, n):
    longitudes = [0]*(n+1)
    for x in palabra:
        if x <= n:
            longitudes[x] = 1+max(longitudes[:x+1])
    return max(longitudes)


def delta(z):
    return prod(a-b for i, a in enumerate(z) for b in z[i+1:])


@lru_cache(maxsize=None)
def determinante(filas):
    s = 0
    for sigma in permutations(range(len(filas))):
        inv = sum(x>y for i, x in enumerate(sigma) for y in sigma[i+1:])
        s += (-1)**inv * prod(filas[i][j] for i, j in enumerate(sigma))
    return s


def rsk_y_charlier():
    # [69, (4)], [113, (3)]. Cada registro se cuenta con su palabra.
    total = clases = 0
    for n in range(1, 5):
        por_forma = defaultdict(set)
        for m in range(8):
            masa = Counter()
            for palabra in product(range(1, n+1), repeat=m):
                tab = forma_rsk(palabra, n)
                forma = tuple(map(len, tab))
                for j in range(1, n+1):
                    assert bisect_right(tab[0], j) == libre(palabra, j)
                masa[tab] += 1
                por_forma[forma].add(tab)
                total += 1
            for tab, veces in masa.items():
                z = tuple(len(fila)+n-1-i for i, fila in enumerate(tab))
                assert veces*prod(map(factorial, z)) == factorial(m)*delta(z)
        for forma, tabs in por_forma.items():
            z = tuple(x+n-1-i for i, x in enumerate(forma))
            assert len(tabs)*prod(map(factorial, range(n))) == delta(z)
            # Determinante de polinomios de Charlier en tiempo t=3/2.
            t = F(3, 2)
            mat = tuple(tuple(sum(F(comb(x, h), factorial(j-h))*(-t)**(j-h)
                                  for h in range(j+1)) for j in reversed(range(n)))
                        for x in z)
            assert determinante(mat) == len(tabs)
            clases += 1
    print(f"RSK y Charlier. {total} palabras, {clases} pares de altura y forma.")


def incremento(cuentas, ini, pasos):
    actual = list(cuentas)
    suma = 0
    for i in range(ini+1, len(cuentas)):
        if i-ini <= len(pasos):
            suma += pasos[i-ini-1]
        actual[i] += suma
    return tuple(actual)


def traslados():
    # [111, §2] y [112, §2]. Enumeración incluso sobre primeras
    # longitudes que no se han producido con una palabra concreta.
    total = 0
    n = 5
    perfiles = list(combinations_with_replacement(range(4), n))
    for l in (2, 3, 4):
        opciones = []
        for izq in product((0, 1), repeat=l):
            for der in product((0, 1), repeat=l):
                opciones.append((izq, der[:-1]+(der[-1]+l+3,)))
        for B in (0, 1):
            imagenes = Counter()
            for x, yr in product(perfiles, repeat=2):
                y = yr[::-1]
                mayor = max(a+b for a, b in zip(x, y))
                for i in range(n-l):
                    if x[i]+y[i+l] < mayor-B:
                        continue
                    for izq, der in opciones:
                        xp = incremento(x, i, izq)
                        yp = incremento(yr, n-1-i-l, der)[::-1]
                        valores = tuple(a+b for a, b in zip(xp, yp))
                        nuevo = max(valores)
                        assert nuevo >= mayor+1
                        assert i == max(j for j, v in enumerate(valores) if v>=nuevo-B)
                        assert xp[i] == x[i] and yp[i+l] == y[i+l]
                        assert x[i+l]-x[i] <= B and y[i]-y[i+l] <= B
                        imagenes[xp, yp] += 1
                        total += 1
            assert max(imagenes.values()) <= (1+B)**(2*l)
    print(f"Traslados en dos tableaux. {total} imágenes con multiplicidad, de 1 a 3 filas rápidas.")


def armonico():
    # [96, (1), (2), (6)]. Multiplicidad y conteo de prefijos por dos vías.
    def h(i, j):
        return (1+j)*(2+2*i+j)//2 if j >= 0 else 0

    for i, j in product(range(30), repeat=2):
        a = h(i-1, j) if i else h(i, j-1)
        assert h(i, j+1)+h(i+1, j-1)+a == 3*h(i, j)
        assert h(i, j) == sum(1 for u in range(j+1) for _ in range(u, i+j+1))
    estado = Counter({(0, 0, 0, 0): 1})
    clases = 0
    for largo in range(81):
        for a in range((largo+2)//3, largo//2+1):
            c = largo-2*a
            izq = estado[0, 0, a, c]
            assert izq*factorial(a)**2*factorial(c)*(a+1)**2*(a+2) == (
                factorial(largo)*(a-c+1)*(a-c+2))
            clases += 1
        prox = Counter()
        for (i, j, a, c), num in estado.items():
            prox[i, j+1, a+1, c] += num
            if j:
                prox[i+1, j-1, a, c+1] += num
            if i:
                prox[i-1, j, a, c] += num
            elif j:
                prox[i, j-1, a, c] += num
        estado = prox
    print(f"Terna. 900 estados armónicos, {clases} pares de totales hasta 80 saltos.")


def parametros():
    # [82]. Balance de las dos cotas del campo lejano y margen en el tiempo.
    k = F(2, 5)
    assert 4*k/3-F(2, 3) == -k/3 == -F(2, 15)
    assert k-F(2, 3) == -2*k/3
    radio = F(2, 105)
    assert 2*radio-F(1, 3) < -F(4, 15) and 3*radio-F(1, 3)<-F(2, 15)
    assert 27*F(2, 405) == F(2, 15)
    # [83]–[87]. Extremos monótonos. El 10^-8 está estrictamente por encima
    # de eta, y el coeficiente de (B+100) eta se acota por 1/100 en [84].
    eta = F(1, 10**8)
    assert 6*eta < F(1, 96)
    r = (F(1, 8)-1)/3
    assert r == -F(7, 24)
    assert F(2, 3)+4*r+F(1, 100) == -F(1, 2)+F(1, 100)
    assert 1+F(1,1000)+F(3,100)-F(2,3)+8*eta-F(1,2)+F(1,100) < -F(1,10)
    assert F(1,1000)+F(1,100)-F(1,3)+4*eta < 0
    assert 1+F(3,1000)+F(4,100)-F(4,3)+16*eta < -F(1,4)
    assert F(3,1000)+eta < F(1,100)
    assert 2*eta-F(3,2000) < -F(1,1000)
    omega_max = F(1,10**17)
    eps_max = omega_max*eta/10**4
    assert (1-20*eps_max)/2000 > 2000*eta/10**4
    assert F(1,100)*(1+eps_max)<F(1,50)
    # [97]–[103]. El umbral inferior y superior del déficit son distintos.
    eta_h, tol = F(1,100), F(3,100)
    assert 2*eta_h < tol < F(1,20)
    assert F(1,4000)-eta_h/3+F(1,800) < -F(1,700)
    delta = F(1,10000)
    perdida = F(1,30000)
    assert delta < F(1,5000)<F(1,4000)
    assert perdida < min((F(1,5000)-delta)/2, F(1,1400), F(1,1000))
    assert -2*delta/3+F(1,100000) < -perdida
    # [104], [109]–[110], [114]–[116]. Niveles críticos del cociente k/ell^nu.
    def potencia_t(nu):
        return nu/(1+nu)
    assert F(9,4)*F(2,3) == F(3,2)
    assert F(3)*F(2,3) == 2 and F(7,2)*F(2,3) == F(7,3)
    assert F(9,2)/3 == F(3,2) and F(6)/6 == 1
    assert list(map(potencia_t,[F(9,4), F(3), F(7,2), F(9,2), F(6)])) == [
        F(9,13), F(3,4), F(7,9), F(9,11), F(6,7)]
    assert -F(11,6)-F(1,12) == -F(23,12) == -2+F(1,12)
    P, Y = F(8,3), F(7,2)
    assert P/2-F(4,3) == 0
    assert 1+P/3-Y/2 == F(5,36)>0
    assert 2*P/3-F(3,2)==F(5,18)>0
    print("Balances escogidos de las cotas del núcleo, el campo, el defecto y el centro verificados.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Ejecutar sin -O para que se verifiquen las aserciones.")
    parametros()
    rsk_y_charlier()
    armonico()
    traslados()
