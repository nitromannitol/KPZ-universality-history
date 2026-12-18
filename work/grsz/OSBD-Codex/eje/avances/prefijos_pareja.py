"""Cotas inferiores racionales para la contribución negativa.

En eje/, ejecutar python3 -B avances/prefijos_pareja.py.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import inf
from functools import lru_cache
from verificar_pareja import H, retornos, paso


@lru_cache(maxsize=None)
def barrera(e,piso,longitud):
    if e[0]<0 or e[2]<piso:
        return 0
    if piso==0:
        return H(e,1)*4**longitud
    if longitud==0:
        return max(0,H(e,1)-H((piso-1,)*3,1))
    return sum(barrera(paso(e,l),piso,longitud-1) for l in range(4))


def prefijos(h, largo, longitud):
    # c=P-Q. u, v y z son los déficits terminales de las tres clases.
    actual={(0,inf,inf,inf,False,False):1}
    num=0
    for n in range(largo+1):
        nuevos=defaultdict(int)
        num*=4
        for (c,u,v,z,x,y),k in actual.items():
            if x and y and min(c,u,v,z)==-h:
                num+=k*barrera((0,min(c,u)+h,c+h),max(h-1,0),longitud)
            # Q
            if c>0:
                nuevos[(c-1,u,v,z,x,y)]+=k
            # P
            nuevos[(c+1,u+1,v+1,z+1,x,y)]+=k
            # N1
            r=min(c,u)-1
            nuevos[(c,r,v,z,x or r<=-h,y)]+=k
            # N2
            r=min(c,v)-1
            t=min(u,z)-1
            if r>=-h and t>-h:
                nuevos[(c,u,r,t,x,y or r==-h)]+=k
        actual=nuevos
    return F(num,4**(largo+1+longitud))


def exterior(c0, piso, longitud):
    return F(barrera((0,0,c0),piso,longitud),4**longitud)



def puro(h, largo, longitud):
    # N1 alcanza h. Las clases que terminan en N2 no lo hacen.
    actual={((0,0,0),False):1}
    num=0
    for n in range(largo+1):
        nuevos=defaultdict(int)
        num*=4
        for (e,x),k in actual.items():
            a,b,c=e
            if x and a==-h:
                num+=k*barrera((0,b+h,c+h),max(h-1,0),longitud)
            for l in range(4):
                f=paso(e,l)
                if f[2]<0 or (l==2 and f[0]<=-h):
                    continue
                nuevos[(f,x or (l==1 and f[1]<=-h))]+=k
        actual=nuevos
    return F(num,4**(largo+1+longitud))


def cota(largo=27, altura=5, longitud=35):
    gmin,gmax=retornos()
    piso=lambda x:x*10**7//1
    t=[puro(h,largo,longitud) for h in range(3)]
    total=t[1]*(t[0]+t[2])
    d=[piso(z) for z in t]
    redondeo=F(d[1]*(d[0]+d[2]),10**14)
    print("D por nivel y en unidades de 10^(-7)",d)
    print("h A B C, en unidades de 10^(-7) hacia abajo")
    for h in range(altura+1):
        v=prefijos(h,largo,longitud)
        b=exterior(h,h,longitud)
        c=F(0) if h==0 else 1/(4-gmin) if h==1 else exterior(h-1,h-2,longitud)/4
        total+=v*(b+c)
        redondeo+=F(piso(v)*(piso(b)+piso(c)),10**14)
        print(h,piso(v),piso(b),piso(c))
    extremo=1/(2+F(1732050,10**6)-gmax)
    assert extremo<F(290595,10**6)
    assert total>=redondeo>F(33412,10**5)
    assert redondeo-extremo>F(435,10**4)
    print("Suma tras redondear hacia abajo",redondeo)
    print("J_* < -0.0435 y c_fis > 0.7785.")
    barrera.cache_clear()
    return total,redondeo


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Se necesitan aserciones.")
    cota()
