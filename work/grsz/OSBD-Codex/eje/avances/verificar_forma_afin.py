"""Pruebas finitas para [331]. Ejecutar con python3 -B y sin -O."""
from argparse import ArgumentParser
from array import array
from fractions import Fraction as Q
from itertools import product
from math import ceil, factorial
from cajas_forma import exponencial
from forma_afin import (actualizar, cargar_bucle, pesos_poisson, cuantil, parametros,
                        porciones, maximo, Fuente, recorrer, invertir, ensayo)


def por_semillas(palabra, d):
    def directa(n):
        h = [-1]*(n+1)
        h[n] = 0
        for j in reversed(palabra):
            if j <= n:
                x = max(h[j], h[j+1] if j < n else -1)
                if x >= 0:
                    h[j] = x+1
        return h[0]
    return [directa(n) for n in range(d)]


def probar_letras(rapida):
    total = 0
    bucle = cargar_bucle() if rapida else None
    precios = [Q(x, 3) for x in range(-5, 6)]
    for d, largo in [(2, 9), (4, 7), (8, 4)]:
        base = [0]+[-1]*(d-1)
        for k in range(largo+1):
            for fila in product(range(d), repeat=k):
                total += 1
                control = por_semillas(fila, d)
                v = list(base)
                actualizar(v, bytes(fila), 1)
                assert v == control
                if rapida:
                    c = array('q', base)
                    bucle(c, bytes(fila), 1)
                    assert list(c) == v
                env = porciones(v)
                for s in precios + env[1]:
                    assert maximo(env, s) == max(h+i*s for i, h in enumerate(v) if h >= 0)
    print("Palabras y envolventes verificadas", total)


def probar_poisson():
    total = 0
    for mu, b in product([1, 2, 12, 65, 150, 1000], [1, 8, 16, 40]):
        tabla = pesos_poisson(mu, b)
        iz, sumas, p = tabla
        n = 1 << p
        acum = [0]+[ceil(Q(s*n, sumas[-1])) for s in sumas]
        assert acum[-1] == n
        masses = [Q(y-x, n) for x, y in zip(acum, acum[1:])]
        # Solapamiento con la ley de Poisson sin normalizar por la ventana.
        p0 = exponencial(-mu, 100).diadica(100+2*mu).inf
        v = p0*Q(mu**iz, factorial(iz))
        comun = Q(0)
        for j, w in enumerate(masses):
            if w:
                assert cuantil(tabla, acum[j]) == j+iz
                assert cuantil(tabla, acum[j+1]-1) == j+iz
            comun += min(w, v)
            v *= Q(mu, iz+j+1)
        assert 1-comun <= Q(1, 2**(b+1))
        total += 1
    print("Tablas y variaciones totales verificadas", total)


def probar_muestras(rapida):
    for d in [1, 2, 16, 256, 512, 2048, 131072]:
        a, b = Fuente("prueba"), Fuente("prueba")
        v = recorrer(554321, d, a)
        w = recorrer(554321, d, b, rapida)
        assert v == w and a.sha.digest() == b.sha.digest()
    # También la anchura de cuatro bytes para el núcleo en C y máscara.
    if rapida:
        for d in [2, 64, 1024, 1 << 17]:
            palabra = Fuente("prueba").leer(16000)
            v, w = [0]*d, array('q', [0])*d
            for j in range(0, len(palabra), 4):
                i = int.from_bytes(palabra[j:j+4], "little") & (d-1)
                v[i] += 1
                if i+1 < d:
                    v[i+1] = max(v[i+1], v[i])
            cargar_bucle()(w, palabra, 4)
            assert list(w) == v
    for A in [Q(4), Q(37, 7), Q(99, 2), Q(2009)]:
        for q in [Q(1, 2), Q(5, 2), Q(17, 7)]:
            t, d = parametros(2*A, q, 12)
            assert not (t & (t-1)) and t.bit_length() % 2 == 1
            assert 16*t <= d*A < 32*t
        v = ensayo(2*A, 1024, 128, 12, A, "prueba", rapida, True)
        x = invertir(A, v["t"], v["bits_error"], v["lista"], v["paso"])
        g, b, ok = x.forma_apoyo(2*A, A)
        assert v["forma"] == g.decimales(12) and v["apoyo"] == b.decimales(12)
        assert ok == v["intersecciones_no_vacias"]
        assert max(y-z for z, y in zip(x.precios, x.precios[1:])) <= x.paso
        assert (1 << (x.u-12-2)) >= len(x.precios)+1
    print("Reconstrucción, dimensiones y bloques verificados")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Ejecutar sin -O")
    ap = ArgumentParser()
    ap.add_argument("--rapida", action="store_true")
    args = ap.parse_args()
    probar_poisson()
    probar_letras(args.rapida)
    probar_muestras(args.rapida)
