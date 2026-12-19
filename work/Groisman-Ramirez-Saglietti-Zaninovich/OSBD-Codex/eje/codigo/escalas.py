"""Aritmética racional para el ensayo de PRIMER_PROBLEMA_EJE.md. No prueba lemas."""
import argparse
from fractions import Fraction as F


def techos(x):
    nu = F(9,4)+F(3,2)*x
    return nu, nu/(nu+1)


def controles():
    x = F(67,100)
    y = 1+2*x
    assert techos(x) == (F(651,200), F(651,851))
    assert techos(x)[1] - F(13,17) == F(4,14467)
    assert techos(F(2,3))[1] == F(13,17)
    assert techos(F(3,4))[1] == F(27,35)
    assert techos(F(1))[1] == F(15,19)
    assert y == F(117,50)
    assert (y-1)/2-F(2,3) == F(1,300)
    assert -F(1,4)-F(11,5)*F(5,18) == -F(31,36)
    assert -F(3,2)+F(2,3)*F(31,25) == -F(101,150)
    assert F(39,120)-1 == -F(27,40)
    assert (y-F(1,5))/2-1-F(56,75) == -F(203,300)
    assert 2*F(247,200)-F(3,2)-F(4,3)*F(31,25) == -F(41,60)
    def cells(v):
        w = 2*v/3
        return F(7,50)+max(0,w-F(3,2))+max(0,w-F(143,100))
    def margen(v):
        return (v-F(21,100)-1)/2 - cells(v)
    assert cells(y) == F(33,100)
    assert margen(y) == F(235,1000)
    assert margen(F(39,20)) == F(23,100)
    gen = ((y-1)/2-x, -F(5,8)+F(11,15)-F(1,2)+y/6, -F(2,5)+y/6)
    assert gen == (0,-F(1,600),-F(1,100))
    assert (y-1)/2-y/3 == -F(11,100)
    d = 2*y/3-F(3,2)
    assert -y/3+d == -F(72,100)
    assert d-F(1,5) == -F(14,100)
    assert y+x-F(13,4) == -F(24,100)
    assert -F(3,4)+x/2 == -F(415,1000)
    print("Ensayo 67/100. Generaciones:", ", ".join(map(str,gen)))
    print("Comprobadas sólo las identidades aritméticas.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("xi", nargs="*", type=F, help="Ganancias, por ejemplo 2/3 67/100 3/4 1")
    args = parser.parse_args()
    for xi in args.xi or map(F,("5/8","2/3","67/100","3/4","1")):
        nu,a = techos(xi)
        print(f"xi={xi}  m: exponente {1+2*xi}  nu<{nu}  a<{a} ({float(a):.9f})")
    controles()
