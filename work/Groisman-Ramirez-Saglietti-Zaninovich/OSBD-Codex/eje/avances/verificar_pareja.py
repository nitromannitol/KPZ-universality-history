"""Verificación entera de palabras y de la transformada de cuatro relojes.

Ejecutar en eje/ con python3 -B avances/verificar_pareja.py.
Los casos finitos no prueban las estimaciones asintóticas.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import comb, factorial, inf

Q, I, J, P = range(4)


def paso(e, l):
    a, b, c = e
    if l == P:
        return a+1, b+1, c+1
    if l == J:
        return a-1, b, c
    if l == I:
        return min(a, b-1), b-1, c
    return min(a, c-1), min(b, c-1), c-1


@lru_cache(maxsize=None)
def H(e, q):
    a, b, c = e
    if a < 0:
        return 0
    return sum(q**v * (min(a, v)+1)*(c-v+1) for v in range(b+1))


def armonia():
    n=0
    for x in combinations_with_replacement(range(13), 3):
        for q in (F(1),F(1,2),F(2,3),F(7,9),F(99,100)):
            v=H(x,q)
            z=[H(paso(x,l),q) for l in range(4)]
            assert 2*(1+q)*v==z[Q]+z[P]+q*(z[I]+z[J]), (x,q)
            if x[0]==x[2] and q==1:
                assert v==comb(x[0]+3,3)
            n+=1
    print(f"[146] {n} identidades de armonicidad exactas, incluidas muertes y empates.")


@lru_cache(maxsize=None)
def lado(w):
    x=(0,0,0)
    m=inf
    a=c=0
    # Subsecuencia no decreciente más larga por programación dinámica.
    mejores=[0]*4
    for l in w:
        mejores[l]=max(mejores[:l+1])+1
        x=paso(x,l)
        if l in (I,J):
            m=min(m,x[0])
        a=min(a,x[0])
        c=min(c,x[2])
    assert -a==max(mejores)-w.count(P)
    assert (a==0)==(m>=0 and c==0)
    return -a,c==0,m


def ganancias(w):
    # Secuencias que contienen i o j en las filas centrales.
    prefijo=0
    visitado=[-inf]*4
    cerrada=[-inf]*4
    for l in w:
        if l==Q:
            prefijo+=1
        elif l==P:
            for u in (1,2,3):
                cerrada[u]=max(cerrada[u],visitado[u])+1
        elif l==I:
            visitado[1]=max(visitado[1],prefijo)+1
        else:
            visitado[2]=max(visitado[2],prefijo)+1
            visitado[3]=max(visitado[3],visitado[1])+1
    return tuple(max(visitado[u],cerrada[u]) for u in (1,2,3))


def mitades():
    n=ns=0
    for k in range(8):
        for w in product(range(4),repeat=k):
            lado(w)
            for s in range(k+1):
                # Las palabras en tiempo físico tienen una caída extra en s.
                a,o,m=lado(tuple(3-x for x in w[:s][::-1]))
                b,p,r=lado(w[s:])
                ref=w[:s].count(Q)+w[s:].count(P)+1
                g=tuple(x-ref for x in ganancias(w[:s]+(P,)+w[s:]))
                assert max(-max(g),0)==max(min(m,r+1),0), (w,s,g,m,r)
                if o and p:
                    assert max(a,b-1)<=max(0,*g)
                    ns+=1
                for L in (1,2,3):
                    x,y,z=(max(-L,x) for x in g)
                    assert max(0,x,y,z)+z-max(x,z)-max(y,z)==max(-max(x,y,z),0)-max(min(x,y)-z,0)
                n+=1
    print(f"[147] y [149] {n} palabras con caída distinguida, {ns} con ambos órdenes.")


def tablas(n):
    total=0
    fac=[factorial(i) for i in range(n+4)]
    for m in range((n+3)//4,n//2+1):
        for r in range((n-2*m+1)//2,min(n-2*m,m)+1):
            z=n-2*m-r
            a=[m+3,m+2,r+1,z]
            num=fac[n]
            den=1
            for i,u in enumerate(a):
                den*=fac[u]
                for v in a[i+1:]:
                    num*=u-v
            assert num%den==0
            total+=(r-z+1)*(num//den)
    return total


def retornos(orden=60):
    estados={(0,0,0):1}
    muertes=0
    for k in range(orden):
        z=estados.get((0,0,0),0)
        assert z==tablas(k), (k,z,tablas(k))
        muertes=4*muertes+z
        nuevos=defaultdict(int)
        for e,n in estados.items():
            for l in range(4):
                s=paso(e,l)
                if s[0]>=0:
                    nuevos[s]+=n
                elif l==Q:
                    assert e==(0,0,0)
        estados=nuevos
    lo=F(muertes,4**orden)
    hi=lo+F(sum(estados.values()),4**orden)
    print(f"[149] {orden} coeficientes de retorno comprobados por dos métodos.")
    print(f"Intervalo finito para G4 tras {orden} letras, redondeado hacia fuera a 8 decimales")
    print(lo*10**8//1, -((-hi)*10**8//1), "en unidades de 10^(-8).")
    return lo,hi


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Ejecutar con las aserciones activas.")
    armonia()
    mitades()
    retornos()
