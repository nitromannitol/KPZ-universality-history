"""Centros del eje [332]–[335]. Python >=3.9, sólo biblioteca estándar.

La inversión de precios da intervalos de confianza bajo bits ideales.
El estimador de tres semillas tiene una garantía asintótica sin intervalo
a tamaño finito. --semilla sirve únicamente para pruebas deterministas.
"""
from argparse import ArgumentParser
from dataclasses import dataclass
from fractions import Fraction as Q
from json import dumps
from math import ceil, isqrt
from cajas_forma import Caja, natural, racional, raiz
from forma_afin import (Fuente, anchura_palabra, intersectar, maximo,
                        porciones, recorrer, techo_raiz)


def log_techo(x):
    x = racional(x)
    if x < 1:
        raise ValueError("Se requiere argumento >= 1")
    return (ceil(x)-1).bit_length()


def raiz_sup(x, bits=80):
    x = racional(x)
    n, d = isqrt(x.numerator), isqrt(x.denominator)
    if n*n == x.numerator and d*d == x.denominator:
        return Q(n, d)
    return raiz(x, bits).sup


def bandas(x):
    x = racional(x)
    alto = 2*raiz_sup(x)
    return Caja(x, x+alto), Caja(1, 1+alto/(x-1))


@dataclass(frozen=True)
class Precios:
    A: Q
    h: Q
    u: int
    malla: tuple
    inf: tuple
    sup: tuple
    pendiente_min: Q
    rectas: tuple
    q_fijo: Q
    u_fijo: int

    def _valor(self, x, fija):
        x = racional(x)
        if not self.A <= x <= 4*self.A:
            raise ValueError("Razón fuera de la banda")
        cero = bandas(x)[0]
        B = min(x*v-s for s, v in zip(self.malla, self.sup))
        F = x*self.inf[-1]-self.malla[-1]
        L = min(x*v-s for s, v in zip(self.malla, self.inf))-self.h
        extremo = 2*raiz_sup(x)/(x-1)
        exterior = F+min(0, x*self.pendiente_min-1)*(extremo-self.malla[-1])
        inf = L if B < F else min(L, exterior)
        if fija:
            valor = interpolar(self.rectas, self.q_fijo/x)
            if valor is not None:
                inf = max(inf, x*valor/self.q_fijo)
        g, ok = intersectar(cero, inf, B)
        return g, B < F, ok

    def valor(self, x):
        """Intervalo simultáneo, criterio de [332], no hubo contradicción."""
        return self._valor(x, False)

    def secante(self, x, y, *, prefijada=False):
        """Sólo usar prefijada=True para una terna fijada antes de simular."""

        x, y = racional(x), racional(y)
        if y <= 0:
            raise ValueError("Paso no positivo")
        i, a, ai = self._valor(x-y, prefijada)
        c, b, bi = self._valor(x, prefijada)
        f, d, di = self._valor(x+y, prefijada)
        g0, b0 = bandas(x)
        apoyo, ok = intersectar(b0, (f.inf-c.sup)/y, (c.sup-i.inf)/y)
        if not (ai and bi and di and ok):
            return g0, b0, (a, b, d), False
        return c, apoyo, (a, b, d), True


def interpolar(rectas, n):
    """Ordenada de la envolvente cóncava superior de los premios en n."""
    n = racional(n)
    if n < 0 or n > rectas[-1][0]:
        return None
    if not n:
        return Q(rectas[0][1])
    for (i, g), (j, h) in zip(rectas, rectas[1:]):
        if i <= n <= j:
            return ((j-n)*g+(n-i)*h)/(j-i)
    raise ValueError("No hay intervalo que contenga n")


def precios(A, t, b, lista, paso=None):
    """[332, §§1–3] con la mejora de [335]. Todos los datos y resultados son exactos o por exceso."""
    A = racional(A)
    d = len(lista)
    anchura_palabra(d)
    natural(t, 1)
    natural(b, 1)
    h = A/techo_raiz(t) if paso is None else racional(paso)
    if A < 4 or h <= 0:
        raise ValueError("Se requieren A >= 4 y paso positivo")
    if any(type(v) is not int or v < -1 for v in lista) or lista[0] < 0:
        raise ValueError("Lista de premios inválida")
    v = isqrt(A//1)
    a = Q(v, 3)
    iz, z = -4*(v+(v*v < A)), -2*a
    S = tuple(iz+j*h for j in range(ceil((z-iz)/h))) + (z,)
    u = b+2+log_techo(len(S)+1)
    bits = 48+2*(t+u).bit_length()
    Q0 = t+raiz_sup(2*t*u, bits)+Q(u, 3)
    env = porciones(lista)
    inferior, superior = [], []
    for s in S:
        p = -s
        C, U = Q(5, 2)*(1+2/p), 1+1/p
        D = log_techo(16*(1+t/(p*p)))
        E = 2*raiz_sup(C*t*D, bits)+Q(5*D, 2)+raiz_sup(10*U*t*u, bits)
        W = maximo(env, s)
        V = max(W, (1+1/a)*Q0-(-a-s)*d)
        inferior.append(W/Q0)
        superior.append((V+E)/t)
    vmin = max([Q(0)] + [(inferior[-1]-u0)/(z-s)
                         for s, u0 in zip(S[:-1], superior[:-1])])
    u0 = 1
    while 12*3**u0*(1 << b) > 8**u0:
        u0 += 1
    q = t+raiz_sup(2*t*u0, bits)+Q(u0, 3)
    return Precios(A, h, u, S, tuple(inferior), tuple(superior),
                   vmin, tuple(env[0]), q, u0)


def plan_precios(ell, K):
    A, K = racional(ell)/2, racional(K)
    if A < 4 or K < 2:
        raise ValueError("Se requieren ell >= 8 y K >= 2")
    j = log_techo(K)
    J = 1 << ((j+2)//3)
    m = J**4*j**4
    t = ceil(A*m)
    return t, 1 << log_techo(16*t/A), j*j, A/(J*techo_raiz(j))


def confianza(ell, K, fuente, rapida=False):
    t, d, b, y = plan_precios(ell, K)
    n = fuente.total_poisson(t*d, b)
    lista = recorrer(n, d, fuente, rapida)
    p = precios(racional(ell)/2, t, b, lista)
    g, apoyo, criterio, ok = p.secante(ell, y, prefijada=True)
    return dict(t=t, d=d, marcas=n, b=b, y=str(y), criterio=criterio,
                sin_contradiccion=ok, g=g.decimales(12),
                apoyo=apoyo.decimales(12), precios=len(p.malla), u=p.u,
                u_fijo=p.u_fijo, g_racional=tuple(map(str, g)),
                apoyo_racional=tuple(map(str, apoyo)),
                punto_g=str((g.inf+g.sup)/2),
                punto_apoyo=str((apoyo.inf+apoyo.sup)/2))


def piso_cubico(x):
    natural(x)
    i, j = 0, 1 << ((x.bit_length()+2)//3)
    while j-i > 1:
        k = (i+j)//2
        if k**3 <= x:
            i = k
        else:
            j = k
    return i


def anchos(m):
    natural(m, 64)
    h = piso_cubico(8*m*m)
    w = 1
    while w**3 < 512*m*m:
        w *= 2
    k = 0
    while w << k < m+h+2:
        k += 1
    return h, w, k


def nivel(tope, fuente):
    natural(tope)
    l = 0
    while l < tope and fuente.leer(1)[0] & 3 == 0:
        l += 1
    return l

class Barrido:
    """Lista por cada banda anidada. Se empieza en el bloque [m-1,m]."""
    def __init__(self, w, l):
        natural(w, 2)
        natural(l)
        self.radio = w << l
        self.anchos = [w << k for k in range(l+1)]
        self.listas = []
        for a in self.anchos:
            v = [-1]*(2*a)
            v[a-2] = 0
            self.listas.append(v)

    def leer(self, indices):
        # El índice i en el bloque j representa la fila j+radio-1-i.
        radio = self.radio
        recortes = [(radio-a, 2*a, v) for a, v in zip(self.anchos, self.listas)]
        for i in indices:
            for iz, d, v in recortes:
                x = i-iz
                if 0 <= x < d and v[x] >= 0:
                    u = v[x]+1
                    v[x] = u
                    if x+1 < d and v[x+1] < u:
                        v[x+1] = u

    def corte(self):
        # Al retroceder de j a j-1 el índice de una misma fila baja en uno.
        for v in self.listas:
            del v[0]
            v.append(-1)

    def semillas(self, h):
        natural(h)
        if h >= self.anchos[0]:
            raise ValueError("Semillas fuera de la banda inicial")
        return [tuple(max(0, v[a-1+e*h]) for e in [-1, 0, 1])
                for a, v in zip(self.anchos, self.listas)]


def telescopio(trios):
    resultado = list(trios[0])
    for k in range(1, len(trios)):
        for j in range(3):
            resultado[j] += (4**k)*(trios[k][j]-trios[k-1][j])
    return tuple(resultado)


def letras(n, d, fuente):
    b = anchura_palabra(d)
    if b == 0:
        raise ValueError("Alfabeto trivial")
    while n:
        k = min(n, 1 << 16)
        bloque = fuente.leer(b*k)
        for i in range(0, len(bloque), b):
            yield int.from_bytes(bloque[i:i+b], "little") & (d-1)
        n -= k


def tres_semillas(ell, m, fuente):
    ell = racional(ell)
    if ell < 4:
        raise ValueError("Se requiere ell >= 4")
    h, w, tope = anchos(m)
    t = ceil(m*ell)
    b = log_techo(2+t)**2
    l = nivel(tope, fuente)
    barrido = Barrido(w, l)
    d = 2*barrido.radio
    marcas = 0
    for j in reversed(range(m)):
        dur = (j+1)*t//m-j*t//m
        n = fuente.total_poisson(d*dur, b)
        marcas += n
        barrido.leer(letras(n, d, fuente))
        if j:
            barrido.corte()
    trios = barrido.semillas(h)
    xm, x0, xp = telescopio(trios)
    g = Q(x0, m)
    pendiente = (g-Q(xp-xm, 2*h))*Q(m, t)
    return g, pendiente, dict(t=t, m=m, b=b, h=h, w=w, tope=tope,
                               nivel=l, trios=trios, marcas=marcas)


def centros(ell, m, fuente):
    g, b, base = tres_semillas(ell, m, fuente)
    g8, _, grande = tres_semillas(ell, 8*m, fuente)
    return (4*g8-g)/3, b, (base, grande)


def plan_semillas(ell, m):
    ell = racional(ell)
    if ell < 4:
        raise ValueError("Se requiere ell >= 4")
    h, w, tope = anchos(m)
    t = ceil(m*ell)
    # E[2^L] = 1 + sum_{k=1}^tope 2^(k-1) 4^(-k)
    media = Q(3, 2) - Q(1, 2 << tope)
    return dict(t=t, m=m, h=h, w=w, tope=tope,
                media_marcas_ideal=str(media*2*w*t),
                media_mayor_banda_ideal=(2*w << tope)*t)


def principal():
    p = ArgumentParser(description=__doc__)
    p.add_argument("ell", type=Q)
    modos = p.add_mutually_exclusive_group(required=True)
    modos.add_argument("--K", type=Q, help="Tamaño del campo. Confianza de [332]")
    modos.add_argument("--m", type=int, help="Escala de tres semillas de [334]")
    p.add_argument("--muestrear", action="store_true", help="Por defecto sólo planifica")
    p.add_argument("--semilla", help="Ensayo determinista sin nivel asignado")
    p.add_argument("--rapida", action="store_true", help="Bucle opcional en C para --K")
    a = p.parse_args()
    if a.rapida and a.K is None:
        p.error("--rapida sólo se aplica a --K")
    f = Fuente(a.semilla)
    if not a.muestrear:
        if a.K is None:
            r = {"planes": [plan_semillas(a.ell, n) for n in (a.m, 8*a.m)]}
        else:
            t, d, b, y = plan_precios(a.ell, a.K)
            r = dict(t=t, d=d, media_marcas_ideal=t*d, b=b, y=str(y))
        r["modo"] = "Tamaños sin muestreo"
    else:
        if a.K is not None:
            r = confianza(a.ell, a.K, f, a.rapida)
            r["modo"] = "Intervalos, fallo <= 2^-b bajo bits independientes uniformes"
        else:
            g, b, detalle = centros(a.ell, a.m, f)
            r = dict(g=str(g), apoyo=str(b), detalle=detalle,
                     modo="Estimación asintótica sin intervalo finito")
        if a.semilla is not None:
            r["modo"] = "Ensayo determinista sin nivel de confianza"
        r.update(semilla_prueba=a.semilla, bytes=f.total, sha256_cinta=f.sha.hexdigest())
    print(dumps(dict(ell=str(a.ell), **r), ensure_ascii=False, indent=2))


if __name__ == "__main__":
    principal()
