"""Pruebas finitas de 03. La enumeración no se usa en la prueba asintótica."""
from collections import Counter
from fractions import Fraction as R
from itertools import product
from math import factorial as fac, comb


def palabras(a,b,c):
    if a < b or b < c or c < 0:
        return 0
    num = fac(a+b+c)*(a-b+1)*(a-c+2)*(b-c+1)
    den = fac(a+2)*fac(b+1)*fac(c)
    assert num % den == 0
    return num//den


def clasificar(w, r):
    i = j = 0
    ultima = 0
    legal = True
    for k, letra in enumerate(w, 1):
        if letra == 0:
            j += 1
            if j == r:
                ultima = k
        elif letra == 1:
            if i:
                i -= 1
            else:
                j -= 1
        else:
            i += 1
            j -= 1
            if j < r:
                legal = False
        if j < 0:
            return None
    return i, j, legal, ultima


def serie_psi(r, grado):
    # x^r / (V_{r+1} - xy G V_r), por coeficientes.
    def polinomio_v(l):
        return {k:(-1)**k*comb(l-1-k, k) for k in range((l-1)//2+1)}
    den = Counter({(k,k,0):v for k,v in polinomio_v(r+1).items()})
    for m in range(grado//2+1):
        for n in range(m+1):
            for k,v in polinomio_v(r).items():
                p = m+k+1
                if 2*p+n<=grado:
                    den[p,p,n] -= v*palabras(m,m,n)
    assert den.pop((0,0,0))==1
    psi=Counter()
    for u in range((grado-r)//2+1):
        for v in range(u+1):
            if r+2*u+v <= grado:
                psi[u+r,u,v] = int(u+v==0) - sum(
                    val*psi[u+r-p,u-p,v-q] for (p,_,q),val in den.items()
                )
    return +psi


def comprobar_palabras(grado=10):
    total = 0
    for r in range(1,5):
        todos, ultimos = Counter(), Counter()
        for d in range(grado+1):
            for w in product(range(3),repeat=d):
                total += 1
                est=clasificar(w,r)
                if est is None:
                    continue
                i,j,legal,l = est
                key=(w.count(0),w.count(1),w.count(2),i)
                todos[key]+=1
                if legal and j>=r:
                    ultimos[key,l]+=1
        psi=serie_psi(r,grado)
        for key,t in todos.items():
            a,b,n,i=key
            assert n-i<=b and t==palabras(a,b+i,n-i)
            if a-b-i>=r:
                con=Counter()
                for (x,y,z),q in psi.items():
                    if 0<=n-i-z<=b-y:
                        con[x+y+z]+=q*palabras(a-x,b+i-y,n-i-z)
                for d in range(grado+1):
                    assert ultimos[key,d]==con[d],(r,key,d,ultimos[key,d],con[d])
    print("Palabras y umbrales clasificados:",total)


def comprobar_sumas():
    def masa(m,n):
        return comb(2*m+n,n)*R(2,3)**(2*m+1)*R(1,3)**n
    def coef_a(m):
        return R(comb(2*m,m),2*(m+1)*4**m)
    def coef_b(m):
        return R(fac(3*m+1),6*fac(m+2)*fac(m+1)*fac(m)*27**m)
    def rc(m):
        return (R(243*m,8)+R(27,4)+R(9,4*(m+1)))*R(fac(3*m),fac(m)**3*27**m)
    previo=None
    for m in range(60):
        f=sum(masa(m,n) for n in range(m+1))
        assert sum((m-n+1)*(m-n+2)*masa(m,n) for n in range(m+1)) == (
            R(3*(m+1),2)*f + R(3*m+1,2)*masa(m,m)
        )
        assert sum(R(palabras(m,m,n),3**(2*m+n+1)) for n in range(m+1)) == (
            (coef_a(m)-coef_a(m+1))*f+coef_b(m)
        )
        if previo is not None:
            assert coef_a(m)*(f-previo)==-coef_b(m-1)/9
        previo=f
        assert rc(m)-rc(m+1)==6*coef_b(m)
    print("Filas de la doble suma comprobadas exactamente:",60)


if __name__=="__main__":
    comprobar_palabras()
    comprobar_sumas()
