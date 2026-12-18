"""Comprobación finita de los dos núcleos de [297] por multiplicidades enteras.

Ejecución desde eje/ con python3 -B avances/comprobar_puentes_pareja.py.
No se usa para inferir la identidad para longitudes arbitrarias.
"""
from collections import Counter
from math import factorial, prod
from itertools import combinations


def dimension(*forma):
    z = [a+len(forma)-r-1 for r, a in enumerate(forma)]
    num = factorial(sum(forma))*prod(a-b for a, b in combinations(z, 2))
    valor, resto = divmod(num, prod(factorial(a) for a in z))
    assert resto == 0
    return valor


def propagar(largo, m, desde_a):
    # El último conteo es el de N. En el puente BA omitimos N'.
    capa = Counter({(0 if desde_a else m, 0, m if desde_a else 0, 0, 0): 1})
    tabla = Counter()
    for h in range(largo+1):
        siguiente = Counter()
        for (i, j, y, c, r), peso in capa.items():
            if j == 0 and (y == 0 if desde_a else i == 0):
                tabla[h, c, r, i] += peso
            siguiente[i, j+1, max(0, y-1), c+1, r] += peso
            if i:
                siguiente[i-1, j, y, c, r] += peso
            elif j:
                siguiente[0, j-1, y, c, r] += peso
            if j:
                siguiente[i+1, j-1, y, c, r+1] += peso
            if desde_a:
                siguiente[i, j, y+1, c, r] += peso
        capa = siguiente
    return tabla


def tableaux(largo, m, desde_a):
    tabla = Counter()
    for c in range(largo//2+1):
        if desde_a:
            for v in range(c+1):
                for u in range(v+1):
                    h = 4*c-u-v
                    if h > largo:
                        continue
                    peso = dimension(c, c, c-u, c-v)
                    for g in range(u, min(v, u+v-m)+1):
                        for n in range(g+1):
                            tabla[h, c, c-g+n, n] += peso
        else:
            for w in range(min(c, largo-2*c-m)+1):
                tabla[2*c+m+w, c, w, 0] = dimension(c+m, c, w)
    return tabla


def verificar(largo=16):
    for desde_a in (True, False):
        celdas = palabras = 0
        for m in range(largo+1):
            directa = propagar(largo, m, desde_a)
            formula = tableaux(largo, m, desde_a)
            assert directa == formula, (desde_a, m, directa-formula, formula-directa)
            celdas += len(directa)
            palabras += sum(directa.values())
        print("AB" if desde_a else "BA", largo, celdas, palabras)


if __name__ == "__main__":
    verificar()
