"""Verificaciones finitas para [335]. Ejecutar con python3 -B, sin -O."""
from itertools import combinations, product
from fractions import Fraction as Q
from json import loads
from pathlib import Path
from math import ceil
from centros_eje import (Barrido, Fuente, anchos, confianza, interpolar, log_techo,
                         nivel, plan_precios, plan_semillas, precios, raiz_sup,
                         telescopio, tres_semillas)
from forma_afin import porciones


def directa(palabras, w, radio, ini):
    """Flechas para una sola semilla y una sola banda, en orden directo."""
    v = {ini: 0}
    for j, palabra in enumerate(palabras):
        v = {x: z for x, z in v.items() if j-w <= x < j+w}
        for letra in palabra[::-1]:
            x = j+radio-1-letra
            if j-w <= x < j+w:
                previo = max(v.get(x, -1), v.get(x-1, -1))
                if previo >= 0:
                    v[x] = previo+1
    return v.get(len(palabras), 0)


def barrer(palabras, w, l, h):
    b = Barrido(w, l)
    for j in reversed(range(len(palabras))):
        b.leer(palabras[j])
        if j:
            b.corte()
    trios = b.semillas(h)
    for k, trio in enumerate(trios):
        assert trio == tuple(directa(palabras, w << k, w << l, -e*h)
                             for e in [-1, 0, 1])
    return trios


def exhaustiva():
    total = distintos = 0
    for n in range(5):
        for palabra in product(range(8), repeat=n):
            for a in range(n+1):
                for b in range(a, n+1):
                    p = [palabra[:a], palabra[a:b], palabra[b:]]
                    v = barrer(p, 2, 1, 1)
                    total += 1
                    distintos += v[0] != v[1]
    assert distintos
    print("Palabras cortadas", total, "con cambios al ensanchar", distintos)


def monedas():
    class Cinta:
        def __init__(self, letras):
            self.letras = iter(letras)

        def leer(self, n):
            assert n == 1
            return bytes([next(self.letras)])

    for tope in range(7):
        trios = [(i*i, i+2, 3*i+1) for i in range(tope+1)]
        control = [0]*(tope+1)
        acumulado = [0]*3
        for l in product(range(4), repeat=tope):
            j = nivel(tope, Cinta(l))
            control[j] += 1
            z = telescopio(trios[:j+1])
            for u in range(3):
                acumulado[u] += z[u]
        assert all(sum(control[k:]) == 4**(tope-k) for k in range(tope+1))
        assert tuple(acumulado) == tuple(v*4**tope for v in trios[-1])
    print("Leyes exactas y telescopado hasta seis niveles")


def envolventes():
    total = 0
    for arr in product(range(-1, 4), repeat=4):
        puntos = [(i, z) for i, z in enumerate((1,)+arr) if z >= 0]
        rectas, _ = porciones((1,)+arr)
        for n in [Q(i, 3) for i in range(14)]:
            candidatos = [Q(z) for i, z in puntos if n == i]
            for (i, a), (j, b) in combinations(puntos, 2):
                if i <= n <= j:
                    candidatos.append(((j-n)*a+(n-i)*b)/(j-i))
            assert interpolar(rectas, n) == max(candidatos, default=None)
            total += 1
    print("Valores interpolados contrastados", total)


def parametros():
    for m in [64, 65, 203, 511, 512, 513, 2000, 10001, 1 << 100]:
        h, w, tope = anchos(m)
        assert h**3 <= 8*m*m < (h+1)**3
        assert w & (w-1) == 0 and (w//2)**3 < 512*m*m <= w**3
        assert (w << tope) >= m+h+2 and (not tope or (w << (tope-1)) < m+h+2)
        p = plan_semillas(Q(16, 3), m)
        assert Q(p["media_marcas_ideal"]) == p["t"]*2*w*(
            1+sum(Q(2**(k-1), 4**k) for k in range(1, tope+1)))
    for ell in [Q(8), Q(100, 9), Q(100), Q(10**60, 3)]:
        assert raiz_sup(ell**2) == ell
        for K in [Q(2), Q(17, 5), Q(40), Q(2048), Q(2**60+1)]:
            t, d, b, y = plan_precios(ell, K)
            j = log_techo(K)
            m = (1 << ((j+2)//3))**4*j**4
            assert 2**(j-1) < K <= 2**j
            assert t == ceil(ell*m/2) and 32*t <= d*ell < 64*t
            assert d & (d-1) == 0 and b == j*j and Q(0) < y <= ell/2
    for i in range(1, 40):
        p = precios(6, 120, i, [32]+[-1]*7)
        r = Q(3, 8)
        assert (2*len(p.malla)+1)*r**p.u + 3*r**p.u_fijo <= Q(1, 2**(i+1))
    print("Escalas, presupuestos y dimensionamiento verificados")


def reconstruir():
    p = loads(Path(__file__).with_name("muestra_afin_64.json").read_text())
    v = precios(Q(p["ell"])/2, p["t"], p["bits_error"], p["lista"])
    assert (len(v.malla), v.u, v.u_fijo) == (236, 22, 12)
    for fija in [False, True]:
        g, b, criterio, ok = v.secante(64, 24, prefijada=fija)
        assert criterio == (False, False, True) and ok
        cotas = (("[78.940326936325, 80.000000000000]",
                  "[1.060691833175, 1.167351282962]") if fija else
                 ("[78.518368090847, 80.000000000000]",
                  "[1.037906969847, 1.179940795313]"))
        assert (g.decimales(12), b.decimales(12)) == cotas
    a = confianza(12, 2, Fuente("A_1"))
    assert a["marcas"] == 24651 and a["sin_contradiccion"]
    g, b, v = tres_semillas(4, 64, Fuente("prueba"))
    assert (g, b, v["marcas"]) == (Q(483, 64), Q(373, 256), 65476)
    print("Muestra de [331] y dos ensayos deterministas verificados")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Ejecutar sin -O")
    exhaustiva()
    monedas()
    envolventes()
    parametros()
    reconstruir()
