"""Una lista inversa para la forma física y sus apoyos. Véanse [329]–[331].

Python >=3.9. No requiere paquetes externos. Con --rapida usa opcionalmente
el bucle en lista_afin.c descrito en [331]. La cobertura teórica requiere
bits independientes uniformes. --semilla es sólo para pruebas reproducibles.
"""
from argparse import ArgumentParser
from array import array
from bisect import bisect_right
from ctypes import CDLL, POINTER, c_int64, c_uint64, c_char_p, c_size_t, c_int
from dataclasses import dataclass
from fractions import Fraction as Q
from hashlib import shake_256, sha256
from json import dumps
from math import isqrt, ceil
from os import urandom
from pathlib import Path
from cajas_forma import Caja, logaritmo, natural, racional, raiz


def techo_raiz(n):
    natural(n)
    a = isqrt(n)
    return a + (a*a < n)


def entero_positivo(x):
    return natural(x, 1)


def anchura_palabra(d):
    if entero_positivo(d) & (d-1):
        raise ValueError("La cantidad de filas debe ser potencia de dos")
    return ((d-1).bit_length()+7)//8


def pesos_poisson(mu, b):
    """Centro entero mu. Devuelve (inicio, acumulados sin normalizar, bits)."""
    entero_positivo(mu)
    k = entero_positivo(b) + 5
    radio = techo_raiz(2*mu*k) + k
    primero, ultimo = max(mu-radio, 0), mu+radio
    n = ultimo-primero+1
    p = k+2*(n-1).bit_length()
    v = [0]*n
    v[mu-primero] = 1 << p
    for j in range(mu, primero, -1):
        v[j-1-primero] = v[j-primero]*j//mu
    for j in range(mu, ultimo):
        v[j+1-primero] = v[j-primero]*mu//(j+1)
    for j in range(1, n):
        v[j] += v[j-1]
    return primero, v, p


def cuantil(tabla, z):
    primero, sumas, p = tabla
    if not (0 <= z < (1 << p)):
        raise ValueError("Fuera de la malla de cuantiles")
    return primero + bisect_right(sumas, (z*sumas[-1]) >> p)


class Fuente:
    """Una cinta uniforme ideal en el teorema y dos implementaciones para ensayos."""
    def __init__(self, semilla=None):
        self.semilla = semilla
        self.indice = 0
        self.total = 0
        self.sha = sha256()

    def leer(self, n):
        if self.semilla is None:
            v = urandom(n)
        else:
            s = str(self.indice).encode()+b":"+self.semilla.encode()
            v = shake_256(s).digest(n)
        self.sha.update(v)
        self.indice += 1
        self.total += n
        return v

    def total_poisson(self, mu, b):
        tabla = pesos_poisson(mu, b)
        p = tabla[2]
        return cuantil(tabla, int.from_bytes(self.leer((p+7)//8), "little") % (1 << p))


def actualizar(lista, palabra, ancho):
    d = len(lista)
    if ancho == 0 or ancho != anchura_palabra(d) or len(palabra) % ancho:
        raise ValueError("Bloque de letras inválido")
    if ancho == 1:
        indices = palabra
    else:
        indices = (int.from_bytes(palabra[i:i+ancho], "little")
                   for i in range(0, len(palabra), ancho))
    for u in indices:
        i = u & (d-1)
        if lista[i] >= 0:
            v = lista[i]+1
            lista[i] = v
            if i+1 < d and v > lista[i+1]:
                lista[i+1] = v


def cargar_bucle():
    ruta = Path(__file__).resolve().parent/"compilacion"/"lista_afin.so"
    if not ruta.is_file():
        raise RuntimeError("Compilá lista_afin.c según [331] o quitá --rapida")
    rutina = CDLL(str(ruta)).avanzar_lista
    rutina.argtypes = [POINTER(c_int64), c_uint64, c_char_p, c_size_t, c_int]
    rutina.restype = c_int

    def bloque(lista, palabra, ancho):
        if lista.itemsize != 8:
            raise RuntimeError("Se requieren enteros de 64 bits")
        ptr = (c_int64*len(lista)).from_buffer(lista)
        if rutina(ptr, len(lista), palabra, len(palabra), ancho):
            raise ValueError("El bucle rechazó el bloque de letras")

    return bloque


def recorrer(n, d, fuente, rapida=False):
    """Lee n marcas desde el final de la losa. -1 representa falta de acceso."""
    natural(n)
    ancho = anchura_palabra(d)
    if ancho == 0:
        return (n,)
    if rapida:
        if ancho > 4 or n >= 1 << 63:
            raise ValueError("Usá la versión sin --rapida para este tamaño")
        lista = array('q', [-1])*d
        avanzar = cargar_bucle()
    else:
        lista = [-1]*d
        avanzar = actualizar
    lista[0] = 0
    while n:
        l = min(n, 1 << 19)
        avanzar(lista, fuente.leer(l*ancho), ancho)
        n -= l
    return tuple(lista)


def porciones(lista):
    """Rectas de la envolvente superior y precios de transición."""
    lineas, cortes = [], []
    for i, h in enumerate(lista):
        if h < 0:
            continue
        while lineas:
            j, z = lineas[-1]
            precio = Q(z-h, i-j)
            if not cortes or precio > cortes[-1]:
                break
            cortes.pop()
            lineas.pop()
        if lineas:
            cortes.append(precio)
        lineas.append((i, h))
    if not lineas:
        raise ValueError("Falta la vertical")
    return lineas, cortes


def maximo(envolvente, s):
    lineas, cortes = envolvente
    i, altura = lineas[bisect_right(cortes, s)]
    return altura+i*s


def banda_inicial(ell, bits=80):
    ell = racional(ell)
    if ell < 4:
        raise ValueError("La razón debe ser al menos cuatro")
    u = 2*raiz(ell, bits).sup
    return Caja(ell, ell+u), Caja(1, 1+u/(ell-1))


def intersectar(banda, inf, sup):
    a = max(inf, banda.inf)
    b = min(sup, banda.sup)
    return (Caja(a, b), True) if a <= b else (banda, False)


@dataclass(frozen=True)
class ListaAfin:
    A: Q
    t: int
    b: int
    paso: Q
    precios: tuple
    u: int
    d: int
    inferior: tuple
    superior: tuple

    def valor(self, ell):
        ell = racional(ell)
        if not self.A <= ell <= 4*self.A:
            raise ValueError("Fuera del intervalo simultáneo")
        li = min(ell*x-s for x, s in zip(self.inferior, self.precios))-self.paso
        ls = min(ell*x-s for x, s in zip(self.superior, self.precios))
        return intersectar(banda_inicial(ell)[0], li, ls)

    def forma_apoyo(self, ell, y):
        ell, y = racional(ell), racional(y)
        if y <= 0:
            raise ValueError("Se requiere un paso positivo")
        c, ok = self.valor(ell)
        i, oki = self.valor(ell-y)
        f, okf = self.valor(ell+y)
        a, oka = intersectar(banda_inicial(ell)[1],
                       (f.inf-c.sup)/y, (c.sup-i.inf)/y)
        if not (ok and oki and okf and oka):
            return (*banda_inicial(ell), False)
        return c, a, True


def malla(A, paso):
    if A < 4 or paso <= 0:
        raise ValueError("Se requieren A >= 4 y paso positivo")
    R = isqrt(A//1)
    a = Q(R, 3)
    iz = -4*(R + (R*R < A))
    precios = {iz+j*paso for j in range(ceil((2-iz)/paso))}
    precios.update((-2*a, -a, Q(2)))
    return tuple(sorted(precios)), a


def invertir(A, t, b, lista, paso=None):
    """Cálculo por exceso de Q, E y de la banda libre. Ver [330, (1)–(4)]."""
    entero_positivo(t)
    entero_positivo(b)
    d = len(lista)
    anchura_palabra(d)
    if type(lista[0]) is not int or lista[0] < 0 or any(
            type(v) is not int or v < -1 for v in lista):
        raise ValueError("Lista de semilla inválida")
    A = racional(A)
    paso = racional(paso) if paso is not None else A/techo_raiz(t)
    precios, a = malla(A, paso)
    u = b+2+len(precios).bit_length()  # ceil(log2(|S|+1))
    bits = 48+2*(t+u).bit_length()
    Q0 = t+raiz(2*t*u, bits).sup+Q(u, 3)
    l = logaritmo(t+2, bits).sup
    envolvente = porciones(lista)
    inf, sup = [], []
    for s in precios:
        L = 5+max(s, 0)
        U = min(Q(3), 1-1/s) if s < 0 else 3+s
        e = 2*raiz(L*U*t*l, bits).sup + L*l + raiz(2*L*U*t*u, bits).sup
        cota = 6*Q0-(3-s)*d
        if s < -a:
            cota = min(cota, min(3, 1+1/a)*Q0-(-a-s)*d)
        observado = maximo(envolvente, s)
        inf.append(observado/Q0)
        sup.append((max(observado, cota)+e)/t)
    return ListaAfin(A, t, b, paso, precios, u, d, tuple(inf), tuple(sup))


def parametros(ell, q, b):
    """Variante racional de [330, §4], con t potencia de cuatro."""
    A, q = racional(ell)/2, racional(q)
    if A < 4 or q <= 0:
        raise ValueError("Se requieren ell >= 8 y q > 0")
    s = entero_positivo(b) + (ceil(A)-1).bit_length()
    # t^den >= A^(2*num + 2*den)*s^den
    t = 1
    limite = A**(2*q.numerator+2*q.denominator)*s**q.denominator
    while t**q.denominator < limite:
        t *= 4
    d = 1 << (ceil(16*t/A)-1).bit_length()
    return t, d


def ensayo(ell, t, d, b, y, semilla=None, rapida=False, con_lista=False, paso=None):
    ell, y = racional(ell), racional(y)
    A = ell/2
    if A < 4 or not 0 < y <= A:
        raise ValueError("Se requieren ell >= 8 y 0 < y <= ell/2")
    ancho = anchura_palabra(d)
    fuente = Fuente(semilla)
    n = fuente.total_poisson(entero_positivo(t)*d, b)
    lista = recorrer(n, d, fuente, rapida)
    f = invertir(A, t, b, lista, paso)
    g, apoyo, valido = f.forma_apoyo(ell, y)
    salida = {
        "fuente": "os.urandom" if semilla is None else "SHAKE256 de prueba",
        "bits_error": b, "semilla_prueba": semilla,
        "alcance": ("Fallo <= 2^-b bajo el modelo de bits independientes y uniformes"
                    if semilla is None else "Prueba determinista sin nivel de confianza"),
        "ell": str(ell), "y": str(y), "t": t, "d": d, "marcas": n,
        "bytes": fuente.total, "bytes_por_letra": ancho,
        "sha256_cinta": fuente.sha.hexdigest(),
        "precios": len(f.precios), "paso": str(f.paso), "u": f.u,
        "intersecciones_no_vacias": valido,
        "forma": g.decimales(12), "apoyo": apoyo.decimales(12),
    }
    if con_lista:
        salida["lista"] = lista
    return salida


def principal():
    p = ArgumentParser(description=__doc__)
    p.add_argument("ell", type=Q)
    p.add_argument("--tiempo", type=int)
    p.add_argument("--filas", type=int, help="Potencia de dos")
    p.add_argument("--orden", type=Q, help="Imprime tamaños sin muestrear")
    p.add_argument("--bits-error", type=int, default=10)
    p.add_argument("--secante", type=Q, help="Paso de apoyo, por defecto ell/4")
    p.add_argument("--paso", type=Q, help="Paso de la malla de precios")
    p.add_argument("--semilla", help="Usa una prueba determinista sin confianza asignada")
    p.add_argument("--lista", action="store_true", help="Incluye la lista inversa")
    p.add_argument("--rapida", action="store_true", help="Bucle opcional de C")
    a = p.parse_args()
    if a.orden is not None:
        t, d = parametros(a.ell, a.orden, a.bits_error)
        print(dumps({"t": t, "d": d, "media_marcas": t*d}))
        return
    if a.tiempo is None or a.filas is None:
        p.error("Indicá --tiempo y --filas para muestrear, o --orden para planificar")
    y = a.ell/4 if a.secante is None else a.secante
    print(dumps(ensayo(a.ell, a.tiempo, a.filas, a.bits_error, y,
        a.semilla, a.rapida, a.lista, a.paso), ensure_ascii=False, indent=2))


if __name__ == "__main__":
    principal()
