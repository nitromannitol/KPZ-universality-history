"""Intervalos para el eje. Ver [280] y [281]. Python >= 3.9, sin dependencias.

Sólo se aceptan entradas exactas. Los extremos se publican redondeados
hacia afuera. Las funciones de la API devuelven extremos racionales.
No se ejecuta la malla de [267] salvo petición expresa.
"""
from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from math import ceil, factorial, isqrt
from dataclasses import dataclass


def racional(q):
    if not isinstance(q, (int, str, Q)):
        raise TypeError("Usá enteros, fracciones o cadenas decimales exactas.")
    return Q(q)


def natural(n, piso=0):
    if type(n) is not int or n < piso:
        raise ValueError(f"Se requiere un entero >= {piso}")
    return n


@dataclass(frozen=True)
class Caja:
    inf: Q
    sup: Q

    def __post_init__(self):
        object.__setattr__(self, "inf", racional(self.inf))
        object.__setattr__(self, "sup", racional(self.sup))
        if self.inf > self.sup:
            raise ValueError("Extremos desordenados")

    def __iter__(self):
        return iter((self.inf, self.sup))

    def __neg__(self):
        return Caja(-self.sup, -self.inf)

    def __add__(self, x):
        x = punto(x)
        return Caja(self.inf + x.inf, self.sup + x.sup)

    __radd__ = __add__

    def __sub__(self, x):
        return self + (-punto(x))

    def __rsub__(self, x):
        return (-self) + x

    def __mul__(self, x):
        x = punto(x)
        extremos = [a*b for a in self for b in x]
        return Caja(min(extremos), max(extremos))

    __rmul__ = __mul__

    def inverso(self):
        if self.inf <= 0 <= self.sup:
            raise ArithmeticError("Intervalo divisor contiene cero. Aumentá los bits.")
        return Caja(1/self.sup, 1/self.inf)

    def __truediv__(self, x):
        return self * punto(x).inverso()

    def __rtruediv__(self, x):
        return self.inverso() * x

    def diadica(self, bits):
        u = 1 << natural(bits, 1)
        return Caja(Q((self.inf*u)//1, u), Q(ceil(self.sup*u), u))

    def decimales(self, cifras=16):
        u = 10**natural(cifras, 1)

        def numero(k):
            a, b = divmod(abs(k), u)
            return f"{'-' if k < 0 else ''}{a}.{b:0{cifras}d}"

        return f"[{numero((self.inf*u)//1)}, {numero(ceil(self.sup*u))}]"


def punto(x):
    if isinstance(x, Caja):
        if type(x.inf) is not Q or type(x.sup) is not Q or x.inf > x.sup:
            raise ValueError("Extremos racionales desordenados o inválidos")
        return x
    x = racional(x)
    return Caja(x, x)


def raiz(x, bits=128):
    x = punto(x)
    if x.inf < 0:
        raise ValueError("Raíz de extremo negativo")
    u = 1 << natural(bits, 1)
    a, b = (isqrt(q*u*u//1) for q in x)
    return Caja(Q(a, u), Q(b + int(b*b < x.sup*u*u), u))


def exponencial(x, bits=128):
    x = racional(x)
    if not x:
        return punto(1)
    if x < 0:
        return exponencial(-x, bits).inverso()
    k = max(0, x.numerator.bit_length() - x.denominator.bit_length() + 1)
    n = 1 << k
    z = x/n
    precision = natural(bits, 1) + k + 4
    suma = termino = Q(1)
    i = 0
    while True:
        i += 1
        termino *= z/i
        if (2 << precision)*termino <= 1:
            base = Caja(suma, suma+2*termino).diadica(precision)
            return Caja(base.inf**n, base.sup**n)
        suma += termino


@lru_cache(maxsize=16)
def _log_unidad(y, bits):
    # 1 <= y <= 2
    w = (y-1)/(y+1)
    suma, t, i = Q(0), w, 1
    while True:
        error = 2*t/(i*(1-w*w))
        if error*(1 << bits) <= 1:
            return Caja(suma, suma+error).diadica(bits)
        suma += 2*t/i
        t *= w*w
        i += 2


def logaritmo(x, bits=128):
    x = punto(x)
    if x.inf <= 0:
        raise ValueError("Logaritmo fuera de dominio")

    def extremo(y):
        k = y.numerator.bit_length()-y.denominator.bit_length()
        if y < Q(2)**k:
            k -= 1
        p = natural(bits, 1) + abs(k).bit_length() + 4
        z = punto(y/Q(2)**k).diadica(p)
        a = _log_unidad(z.inf, p).inf
        b = _log_unidad(z.sup, p).sup
        return Caja(a, b) + k*_log_unidad(Q(2), p)

    return Caja(extremo(x.inf).inf, extremo(x.sup).sup)


def recuentos(m, requeridas, corte, base=None):
    """Suma de las longitudes con piso cero o de base**L sin piso (inviable -> 0).

    Se devuelven una suma por longitud de palabra y el máximo de estados.
    El estado -1 representa longitud menos infinito antes del piso.
    """
    natural(m, 1)
    natural(corte)
    exigidas = frozenset(requeridas)
    if not exigidas.issubset(range(1, m+1)) or any(type(v) is not int for v in exigidas):
        raise ValueError("Fila exigida fuera del alfabeto")
    ini = [max((i for i in exigidas if i < v), default=0) for v in range(m+2)]
    if base is not None:
        base = racional(base)
        if base <= 0:
            raise ValueError("Base no positiva")
        tablas = {k: base**k for k in range(corte+1)}
        tablas[-1] = Q(0)
    estados = {(0,) + (-1,)*m: 1}
    totales = []
    mayor = 1
    for k in range(corte+1):
        total = 0
        siguientes = defaultdict(int)
        for estado, cuenta in estados.items():
            l = max(estado[ini[-1]:])
            total += cuenta * (max(l, 0) if base is None else tablas[l])
            if k == corte:
                continue
            for v in range(1, m+1):
                previo = max(estado[ini[v]:v+1])
                if previo < 0:
                    nuevo = estado
                else:
                    nuevo = estado[:v] + (previo+1,) + estado[v+1:]
                siguientes[nuevo] += cuenta
        totales.append(total)
        mayor = max(mayor, len(estados))
        estados = siguientes
    return totales, mayor


def _polinomio(sumas, T):
    # Horner para la serie exponencial finita.
    z = Q(sumas[-1])
    for k in range(len(sumas)-1, 0, -1):
        z = sumas[k-1] + z*T/k
    return z


def _resto(z, h, bits):
    # Mayorante de la suma de z**k/k! para k >= h.
    if h+1 > z:
        factor = 1/(1-z/(h+1))
    else:
        factor = exponencial(z, bits).sup
    return factor * z**h/factorial(h)


def medias(m, T, corte, bits=128, grupos=False):
    """L, K_m y pérdida media total, opcionalmente contribuciones por envolvente."""
    T = racional(T)
    natural(m, 1)
    natural(corte)
    if T <= 0:
        raise ValueError("Duración no positiva")
    mu = m*T
    p0 = exponencial(-mu, bits)
    e = mu*_resto(mu, corte, bits)
    valores = {}

    def truncada(i, j):
        clave = () if i > j else (i, j)
        if clave not in valores:
            v, _ = recuentos(m, range(i, j+1), corte)
            valores[clave] = _polinomio(v, T)
        return valores[clave]

    libre = truncada(1, 0)
    fisica = truncada(1, m)
    resp = {k: p0*Caja(v, v+e) for k, v in (
        ("libre", libre), ("visitas", fisica), ("perdida", libre-fisica))}
    if grupos:
        suma = Q(0)
        for i in range(1, m+1):
            d = libre-truncada(i, i)
            resp[i, i] = p0*Caja(d, d+e)
            suma += d
            for j in range(i+1, m+1):
                d = (-truncada(i, j) + truncada(i, j-1) +
                     truncada(i+1, j) - truncada(i+1, j-1))
                suma += d
                resp[i, j] = p0*Caja(d-2*e, d+2*e)
        if suma != libre-fisica:
            raise ArithmeticError("No cerró la suma de envolventes")
    return resp


def tamano(ell, q):
    """Menor potencia de ocho >= ell**(3*q/2)."""
    ell, q = racional(ell), racional(q)
    if ell <= 1 or q <= 0:
        raise ValueError("Se requiere ell>1 y q>0")
    t = ell**q.numerator
    b = t.numerator.bit_length() - t.denominator.bit_length()
    if Q(2)**b < t:
        b += 1
    return 8**ceil(Q(b, 2*q.denominator))


def dos_duraciones(ell, cubo, corte=None, bits=128):
    """Aproximantes de [260] en m=cubo**3 filas. Error sólo de evaluación."""
    ell = racional(ell)
    if ell <= 1:
        raise ValueError("Se requiere ell>1")
    m = natural(cubo, 1)**3
    w = 2*ell*cubo**2
    perdidas = []
    for T in (m*ell, m*ell+w):
        k = ceil(4*m*T) if corte is None else corte
        perdidas.append(medias(m, T, k, bits)["perdida"])
    d0, d1 = perdidas
    r = raiz(ell, bits)
    return ell+2*r-d0/m, 1+1/r-(d1-d0)/w


def semilla(T, n, b, corte, bits=128):
    """Encierra E b**H(T,n), con H=-infinito si no hay acceso."""
    T, b = racional(T), racional(b)
    if T <= 0 or not 1 < b <= 2:
        raise ValueError("Se requiere T>0 y 1<b<=2")
    m = natural(n)+1
    sumas, _ = recuentos(m, range(2, m+1), corte, b)
    mu = m*T
    v = _polinomio(sumas, T)
    return exponencial(-mu, bits)*Caja(v, v+_resto(mu*b, corte+1, bits))


def superior(ell, m, filas=None, orden=None, bits=128):
    """Extremo superior de [261] con la malla de [267].

    filas es la cantidad máxima de avances n. Si se omite se hace
    la evaluación completa, casi siempre inabordable en tiempo y espacio.
    El entero orden permite acortar también los conteos de cada n.
    """
    ell = racional(ell)
    if ell < 4:
        raise ValueError("Se requiere ell>=4")
    T = natural(m, 1)*ell
    L = isqrt(ceil(T)-1)+1
    b = 1+Q(1, L)
    J = ceil(L*T)
    D = ceil(64*T) if filas is None else natural(filas)
    bits = natural(bits, 1)+4*ceil(T).bit_length()
    theta = logaritmo(b, bits)
    coef = []
    for n in range(D+1):
        R = ceil(12*(n+1)*T+8*D) if orden is None else orden
        coef.append(semilla(T, n, b, R, bits).sup)
    mejor = None
    exterior = exponencial(b*T, bits).sup if D < 64*T else Q(0)
    for k in range(ceil(Q(J, 2)), 2*J+1):
        x = Q(k, J)
        suma = Q(0)
        for v in reversed(coef):
            suma = v+x*suma
        if D >= 64*T:
            cola = Q(1, 2**D)
        else:
            cola = exterior*_resto(x*b*T, D+1, bits)
        coste = (suma+cola)/x**m
        if mejor is None or coste < mejor:
            mejor = coste
    return (logaritmo(mejor, bits)/(m*theta)).sup


def forma(ell, m, corte=None, filas=None, orden=None, bits=128, malla=False):
    """Intervalo de g. Sin malla se conserva el techo libre."""
    ell = racional(ell)
    if ell < 4:
        raise ValueError("Se requiere ell>=4")
    T = natural(m, 1)*ell
    k = ceil(4*m*T) if corte is None else corte
    precision = natural(bits, 1)+4*ceil(T).bit_length()
    suma = _polinomio(recuentos(m, range(1, m+1), k)[0], T)
    bajo = (exponencial(-m*T, precision).inf*suma -
            6*2**m*exponencial(-T/2, precision).sup)/m
    alto = ell+2*raiz(ell, precision).sup
    if malla:
        alto = min(alto, superior(ell, m, filas, orden, bits))
    return punto(Caja(max(bajo, ell), alto))


def forma_apoyo(ell, h, m, **opciones):
    ell, h = racional(ell), racional(h)
    if h <= 0 or ell-h < 4:
        raise ValueError("Se requiere h>0 y ell-h>=4")
    a, b, c = [forma(y, m, **opciones) for y in (ell-h, ell, ell+h)]
    inferior = max(Q(1), (c.inf-b.sup)/h)
    techo = 1+2*raiz(ell, opciones.get("bits", 128)).sup/(ell-1)
    return b, punto(Caja(inferior, min(techo, (b.sup-a.inf)/h)))


def distancia(x, y):
    x, y = punto(x), punto(y)
    return max(abs(x.inf-y.sup), abs(x.sup-y.inf))


def principal():
    p = ArgumentParser(description=__doc__)
    p.add_argument("ell", type=Q)
    p.add_argument("m", type=int, help="cantidad de filas")
    p.add_argument("--corte", type=int, help="máximo de marcas en las visitas")
    p.add_argument("--h", type=Q, help="paso para apoyos, con ell-h>=4")
    p.add_argument("--grupos", action="store_true", help="medias de [259] en m*ell")
    p.add_argument("--fila-max", type=int, help="activar malla con n hasta este entero")
    p.add_argument("--completa", action="store_true", help="malla de [267], costo muy alto")
    p.add_argument("--orden", type=int, help="máximo de marcas para la semilla")
    p.add_argument("--bits", type=int, default=128)
    p.add_argument("--cifras", type=int, default=12)
    a = p.parse_args()
    if a.completa and (a.fila_max is not None or a.orden is not None):
        p.error("La malla completa usa los dos cortes de [261].")
    opciones = dict(corte=a.corte, bits=a.bits, filas=a.fila_max, orden=a.orden,
                    malla=a.completa or a.fila_max is not None)
    if a.grupos:
        k = ceil(4*a.m**2*a.ell) if a.corte is None else a.corte
        for clave, intervalo in medias(a.m, a.m*a.ell, k, a.bits, True).items():
            print(clave, intervalo.decimales(a.cifras))
    if a.h is None:
        print("g", forma(a.ell, a.m, **opciones).decimales(a.cifras))
    else:
        g, b = forma_apoyo(a.ell, a.h, a.m, **opciones)
        print("g", g.decimales(a.cifras))
        print("apoyos", b.decimales(a.cifras))


if __name__ == "__main__":
    principal()
