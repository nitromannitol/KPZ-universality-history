"""Pérdida individual del eje. Ver [281]. Extremos racionales, sin bibliotecas externas."""
from argparse import ArgumentParser
from fractions import Fraction as Q
from cajas_forma import Caja, logaritmo, natural, punto, raiz, racional


def _arctan_inv(n, bits):
    natural(n, 2)
    t, suma, i = Q(1, n), Q(0), 1
    while True:
        if abs(t)*(1 << bits) <= i:
            v = suma+t/i
            return Caja(min(suma, v), max(suma, v))
        suma += t/i
        t /= -(n*n)
        i += 2


def pi(bits=128):
    p = natural(bits, 1)+6
    return (16*_arctan_inv(5, p)-4*_arctan_inv(239, p)).diadica(bits)


def constantes(bits=128):
    """Parámetros de [143], [264] y [266]."""
    c = (raiz(3, bits)/(2*pi(bits))).diadica(bits)
    r = raiz(5, bits)
    s0 = 9*c/2-Q(2, 3)
    k = 1/((1+r)/2+s0)
    A = s0+Q(1, 6)+3/(2*r)
    B = -Q(5, 6)+13/(10*r)+5*c
    b = 2*k-k*k*A
    ci = 3*k-2*k*k*A+k*k*k*A*A-k*k*B
    g2 = 4-14*c
    gs = -Q(17, 3)+c*(Q(524, 27)+4*logaritmo(3, bits)/9)
    z3 = -Q(1, 2)-61/(50*r)-g2-gs
    ds = (-4*k+3*k*k*A-2*k*k*k*A*A+2*k*k*B+
          k*k*k*k*A*A*A-2*k*k*k*A*B-k*k*z3)
    return {nombre: v.diadica(bits) for nombre, v in [
        ("c", c), ("kappa", k), ("b_P", b), ("c_ind", ci),
        ("g_estrella", gs), ("L_estrella", k*k*c/9), ("d_estrella", ds),
        ("log_orden_3", k*k*c/9*(2*k*A-Q(14, 3))),
        ("log2_orden_4", k*k*k*c*c/81)]}


def _series(y, c, bits):
    """F(1-y), H(1-y) por [266, §4], y primer término no incluido."""
    if not 0 < y.inf <= y.sup < Q(1, 4):
        raise ArithmeticError("Se necesita 0<y<1/4. Aumentá los bits.")
    logy = logaritmo(y, bits).diadica(bits)
    d = (3*logaritmo(3, bits)).diadica(bits)
    K = 6-logy.inf
    C, potencia, n = Q(1), punto(1), 0
    F = H = punto(0)
    # La cota del resto usa la potencia exacta de la cota superior.
    mayor = Q(1)
    while True:
        e = d-logy
        F = (F+C*potencia*e).diadica(bits)
        H = (H+C*potencia*(1-n*e)).diadica(bits)
        r = Q((3*n+1)*(3*n+2), 9*(n+1)**2)
        d = (d+Q(2, n+1)-Q(2*n+1, (n+1)**2)/r).diadica(bits)
        potencia = (potencia*y).diadica(bits)
        mayor *= y.sup
        C *= r
        n += 1
        error = 5*(K+1)*(n+1)**2*mayor/(1-4*y.sup)
        if error*(1 << bits) <= 1:
            cola = Caja(-error, error)
            return ((c*F+cola).diadica(bits),
                    (9*c*H/2+cola).diadica(bits), n)


def individual(ell, bits=128):
    """Encierra la contribución individual y su residual con el logaritmo retirado.

    El parámetro bits es la precisión base de trabajo. La anchura comprobable
    es la de cada intervalo devuelto, antes o después del redondeo de impresión.
    """
    ell = racional(ell)
    if ell < 1:
        raise ValueError("Se requiere ell>=1")
    p = natural(bits, 1)+32+5*max(1, ell.numerator.bit_length()-ell.denominator.bit_length()+1)
    k = constantes(p)
    r = raiz(ell, p)
    x = (1/r).diadica(p)
    s = (1/(1+r)).diadica(p)
    d = 3-s
    y = (s*s*(9-s)/(d*d*d)).diadica(p)
    F, H, n = _series(y, k["c"], p)
    mitad = ((s*s-3*s+5)/3 -
             (1-s)*((1-4*s*s/(3*d*d))*H + s*s*(9-s)/(3*d*d)*F)).diadica(p)
    z = 1+(1+raiz(5+4*x, p))/(2*(1+x))
    perdida = (s*s/(z-mitad)).diadica(p)
    resto = (perdida*ell-k["kappa"])*r+k["b_P"]
    resto = (resto*r-k["c_ind"])*r
    ordinario = resto-k["L_estrella"]*logaritmo(ell, p)
    return {"individual": perdida, "G": ((1-s)*mitad).diadica(p),
            "F": F, "H": H, "renormalizado": resto.diadica(p),
            "sin_log": ordinario.diadica(p),
            "error_d": (ordinario-k["d_estrella"]).diadica(p)}, n


def directo(ell, bits=64):
    """Control alternativo de F,H por las series positivas originales."""
    ell = racional(ell)
    if ell < 1:
        raise ValueError("Se requiere ell>=1")
    p = natural(bits, 1)+32
    s = (1/(1+raiz(ell, p))).diadica(p)
    t = (27*(1-s)/((3-s)*(3-s)*(3-s))).diadica(p)
    if not 0 < t.inf <= t.sup < 1:
        raise ArithmeticError("Aumentá los bits para el control directo")
    n = 0
    F = H = punto(0)
    termino = punto(1)
    while True:
        F += termino
        H += termino/(n+1)
        termino = (termino*t*Q((3*n+1)*(3*n+2), 9*(n+1)**2)).diadica(p)
        H = H.diadica(p)
        n += 1
        error = termino.sup/(1-t.sup)
        if error*(1 << bits) <= 1:
            return F+Caja(Q(0), error), H+Caja(Q(0), error/(n+1)), n
        if n > 100000:
            raise ArithmeticError("Control directo demasiado largo o precisión insuficiente")


def principal():
    p = ArgumentParser(description=__doc__)
    p.add_argument("ell", metavar="ell", type=Q, nargs="*")
    p.add_argument("--bits", type=int, default=128)
    p.add_argument("--cifras", type=int, default=16)
    p.add_argument("--control", action="store_true", help="Comparar F,H por la serie positiva")
    a = p.parse_args()
    for nombre, v in constantes(a.bits).items():
        print(nombre, v.decimales(a.cifras))
    for ell in a.ell:
        t, n = individual(ell, a.bits)
        print("ell", ell, "términos", n)
        for nombre in ("individual", "G", "renormalizado", "sin_log", "error_d"):
            print(" ", nombre, t[nombre].decimales(a.cifras))
        if a.control:
            f, h, m = directo(ell, min(64, a.bits))
            for x, y in ((f, t["F"]), (h, t["H"])):
                if x.inf > y.sup or x.sup < y.inf:
                    raise ArithmeticError("Encierros incompatibles")
            print("  Control positivo compatible con", m, "términos")


if __name__ == "__main__":
    principal()
