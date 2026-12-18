"""Controles finitos y de consistencia para el manuscrito general.

Ejecutar desde eje/ con python3 -B avances/verificar_general.py.
Sin opciones se verifica el texto, la aritmética y la dinámica discreta.
--pdf añade el cotejo del PDF local con los auxiliares de su compilación.
Estos controles no prueban afirmaciones asintóticas ni validez de las citas.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
from itertools import combinations_with_replacement, product
from math import inf
import re
import sys

import consolidar_general as doc


def texto():
    frente, partes = doc.leer()
    md = doc.markdown(frente, partes)
    tex = doc.documento(frente, partes)
    for ext, actual in [("md", md), ("tex", tex)]:
        p = doc.BASE / (doc.NOMBRE+"."+ext)
        assert p.read_text(encoding="utf8") == actual, f"regenerar {p.name}"
        print(p.name, sha256(actual.encode()).hexdigest())
    capitulos = {0: frente, **{n: v for n, (_, v) in partes.items()}}
    etiquetas, secciones = {}, {}
    for n, s in capitulos.items():
        tags = re.findall(r"\\tag\{(\w+)\}", s)
        assert len(tags) == len(set(tags)), (n, tags)
        etiquetas[n] = set(tags)
        if n:
            nums = [int(v) for v in tags if v.isdigit()]
            assert nums == list(range(1, max(nums)+1)), (n, nums)
            secs = re.findall(r"^##+ (\d+(?:\.\d+)*)\. ", s, re.M)
            assert len(secs) == len(set(secs)), (n, secs)
            secciones[n] = set(secs)
    refs = Counter()
    patron = re.compile(r"\[([2-9]\d|[1-9]\d\d)(?:, ([^\]\n]+))?\]")
    for n, s in capitulos.items():
        prosa = re.sub(r"\$\$[\s\S]*?\$\$|\$[^$\n]+\$", "", s)
        for c, cual in patron.findall(prosa):
            dest = int(c)
            assert dest in partes, (n, c, cual)
            refs[(dest, cual)] += 1
            for tag in re.findall(r"\((\d+[a-z]?)\)", cual):
                assert tag in etiquetas[dest], (n, dest, cual)
            for sec in re.findall(r"§+([\d.]+(?:[–-][\d.]+| y [\d.]+)?)", cual):
                for parte in re.split(r"–|-| y ", sec):
                    assert parte in secciones[dest], (n, dest, parte)
            # Cualquier calificador nuevo requiere una regla de comprobación.
            if cual:
                resto = re.sub(r"\(\d+[a-z]?\)|§+[\d.]+(?:[–-][\d.]+| y [\d.]+)?|, parte 3", "", cual)
                assert not resto.strip(" ,y–-"), (n, dest, cual, resto)
    # Se conservan todos los bloques de matemáticas, en el mismo orden.
    bloques = re.findall(r"\$\$\n([\s\S]*?)\n\$\$", md)
    ecuaciones = re.findall(r"\\begin\{equation\*\}\n([\s\S]*?)\n\\end\{equation\*\}", tex)
    assert [x.strip() for x in bloques] == ecuaciones
    assert re.findall(r"\\tag\{(\w+)\}", md) == re.findall(r"\\tag\{(\w+)\}", tex)
    assert set(map(int, re.findall(r"\\entrada\{(\d+)\}", tex))) == set(partes)
    assert re.findall(r"\\ficha\{([A-Za-z]+)\}", tex) == list(doc.BIB)
    print(f"{len(partes)} capítulos, {sum(map(len, secciones.values()))} secciones y subsecciones, "
          f"{len(bloques)} fórmulas separadas y {sum(map(len,etiquetas.values()))} etiquetas.")
    print(f"{sum(refs.values())} citas numéricas entre corchetes en prosa, "
          f"{sum(bool(cual) for _,cual in refs)} referencias calificadas distintas.")


def pdf():
    aux = doc.BASE / "compilacion"
    nombre = doc.NOMBRE
    assert (doc.BASE/(nombre+".pdf")).read_bytes() == (aux/(nombre+".pdf")).read_bytes()
    log = (aux/(nombre+".log")).read_text(errors="replace")
    fallos = re.findall(r"^.*(?:Overfull|Missing character|Warning:|undefined references|pdfTeX warning).*$", log, re.M)
    assert not fallos, fallos
    paginas = int(re.search(r"Output written on .*?\((\d+) pages?,", log, re.S).group(1))
    etiquetas = (aux/(nombre+".aux")).read_text(errors="replace")
    capitulos = re.findall(r"\\newlabel\{num(\d+)\}\{\{[^}]*\}\{(\d+)\}", etiquetas)
    assert [int(n) for n,_ in capitulos] == list(doc.NUMEROS)
    inicios = [int(p) for _,p in capitulos]+[paginas+1]
    assert all(i<j for i,j in zip(inicios,inicios[1:]))
    print(f"PDF de {paginas} páginas. Índice con páginas crecientes.")
    print(" ".join(f"[{n}]={p}" for n,p in capitulos))


def exponentes():
    """Holguras con los valores de [55, §2]. Las fracciones son exactas."""
    # En las cotas monótonas en xi, eta y rho se toma el máximo en nu=1.
    # Las comparaciones homogéneas se dividen por xi o eta. Se usan cotas
    # inferiores de h o h*eta que siguen siendo válidas sin redondear.
    p = 10_000
    nu_xi = xi_max = F(1,2000)
    eta_xi = F(1,10**4*p)
    eta_max = xi_max*eta_xi
    alpha = F(1,100*p)
    rho_max = eta_max/100
    rho0_max = rho_max/2
    h_eta_min = 10**5*(p+10)
    h_min = h_eta_min/eta_max
    assert eta_max < alpha
    assert nu_xi < F(1,1000)
    m0, mb = F(1,50), F(1,20)
    rc, rext, w, kap = F(1,10**6), F(1,10**4), F(1,20000), F(1,60000)
    perdida = F(1,500)
    margen = perdida-nu_xi
    # [44], umbral de saturación, ventanas y aproximación inicial.
    assert margen == F(3,2000) and margen > rext
    assert p*rc-perdida == F(8,1000) > rext*rho0_max
    assert 3*rext < m0/3 and rext + F(1,1000) < m0/3
    assert F(21,20)/2 < F(56,100) < 2*F(31,100)
    assert F(31,100)-F(1,2)+2*mb/3 < -F(1,8)
    assert 5*mb/3-F(1,2) == -F(5,12)
    assert perdida+F(1,100) < F(1,8)
    assert F(1,200) < min(m0/3, 2*mb/3)
    # [45] y [46], variación de la pendiente y nodos terminales.
    r0, d_est, d_fin = F(1,1000), F(1,200), F(1,100)
    assert 2*r0 < min(2*m0/3,F(1,200))
    assert rext+F(1,100000)+r0 < d_est/3
    assert d_est < 2*d_fin/3 and d_fin < m0
    # [48]–[49], [51], ventanas largas.
    assert 12*rc < kap and w+2*kap/3 < rext
    assert mb-12*rc > m0 and 9*rc < rext and kap+w*rho0_max < 2*w
    assert rho_max < F(1,10**5) and 9*rho0_max < F(1,100)
    assert h_min > max(100*(p+1),10**4*p)
    assert (1-2*p+(1-2*rho_max)*h_min)/3 > 1
    assert p-(2-rho_max)*h_min < -100
    assert 9*p-(F(1,20)-9*rho_max)*h_min < -100
    delta = F(1,200)
    assert 2*delta < F(2,25) and delta*p+F(1,5) < F(1,1000)/rc
    assert F(1,10)+F(3,5) < F(3,4) and 21+3*F(p,4) < p
    # [52]–[54], márgenes de las caras y de las dos recurrencias.
    assert alpha < F(1,48*p) and rho_max < alpha/6
    assert h_min*alpha >= 20*(p+2) and 6*p*alpha < F(1,4)
    assert h_eta_min >= 100*(p+10)
    assert 0 < 6*eta_max < 10*eta_max < 1
    assert margen+mb/3 > F(1,200)
    assert (4*p+3)*eta_xi < 1 and (2*p+1+F(20,3))*eta_xi < 1
    # [57], [60], transferencia a la forma mediante un grado mayor.
    assert F(1,10)-2*F(2,3) < -perdida
    assert F(1,10)-2*F(1,3) < -perdida
    print("Holguras aritméticas de [44]–[46], [48]–[49], [51]–[55], [57] y [60] verificadas.")
@lru_cache(maxsize=None)
def visitas(d, palabra):
    """Programación sobre subsecuencias que usa una marca de cada columna."""
    if not d:
        return 0
    estados = [0]+[-inf]*d
    for i in palabra:
        if 0 <= i < d:
            estados[i+1] = 1+max(estados[i],estados[i+1])
    return estados[d]


def altura(inicial, palabra):
    h = list(inicial)
    for i in palabra:
        h[i] = 1+max(h[i],h[i-1] if i else -inf)
    return h[-1]


@lru_cache(maxsize=None)
def extremos(d, palabra):
    # Se enumeran cortes en los huecos, de 0 a len(palabra). Al ser
    # simples las marcas, un corte en una marca puede moverse al hueco
    # de la izquierda o la derecha para conservar la marca que se usó.
    opt, menor, mayor = -inf, (), ()
    for v in combinations_with_replacement(range(len(palabra)+1),d-1):
        cortes = (0,)+v+(len(palabra),)
        cuentas = [palabra[cortes[i]:cortes[i+1]].count(i) for i in range(d)]
        if min(cuentas)==0:
            continue
        valor = sum(cuentas)
        if valor>opt:
            menor = mayor = v
            opt = valor
        elif valor==opt:
            menor = tuple(map(min, menor, v))
            mayor = tuple(map(max, mayor, v))
    assert opt == visitas(d,palabra), (d,palabra)
    if opt > -inf:
        for v in [menor, mayor]:
            cortes = (0,)+v+(len(palabra),)
            cuentas = [palabra[cortes[i]:cortes[i+1]].count(i) for i in range(d)]
            assert min(cuentas)>0 and sum(cuentas)==opt
    return opt, menor, mayor


def dinamica():
    total = comparaciones = inviable = 0
    for d in range(1,5):
        S = (0,)+(-inf,)*(d-1)
        F0 = (0,)*d
        # Basta este conjunto prefijado para detectar, entre otros,
        # errores de orientación de las columnas y de tratamiento de -inf.
        datos = {S, F0, (0,)+tuple(-i/2 for i in range(1,d)),
                 (0,)+tuple(-inf if i%2 else -i for i in range(1,d))}
        for largo in range(8):
            for palabra in product(range(d), repeat=largo):
                total += 1
                crudo, menor, mayor = extremos(d,palabra)
                sufijos = [visitas(d-h,tuple(i-h for i in palabra)) for h in range(d)]+[0]
                semilla = altura(S,palabra)
                plano = altura(F0,palabra)
                assert crudo <= semilla <= plano == max(sufijos)
                assert semilla == max(sufijos[:2])
                inviable += int(semilla==-inf)
                for G in datos:
                    inicial = (-inf,)+G
                    final = max([G[-1]]+[max(inicial[h:h+2])+sufijos[h] for h in range(d)])
                    assert semilla <= altura(G,palabra) == final <= plano
                # Cada partición en columnas, aún si no hay visita viable.
                for j in range(1,d):
                    izq = [visitas(j,palabra[:c]) for c in range(largo+1)]
                    der = [visitas(d-j,tuple(i-j for i in palabra[c:])) for c in range(largo+1)]
                    assert max(a+b for a,b in zip(izq,der)) == crudo
                # Extremos con la misma punta inicial o final. Los cortes
                # en un sufijo llevan su desplazamiento de origen.
                if crudo == -inf:
                    continue
                for c in range(largo):
                    for w, offset, derecha in [(palabra[:c],0,False),(palabra[c+1:],c+1,True)]:
                        valor, vm, vM = extremos(d,w)
                        assert valor <= crudo
                        if valor==-inf:
                            continue
                        comparaciones += 1
                        for actual, otro in [(menor,vm),(mayor,vM)]:
                            for a,b in zip(actual,otro):
                                assert a<=b+offset if derecha else b<=a
    print(f"{total} palabras de 0 a 7 marcas en 1 a 4 columnas. "
          f"{inviable} con semilla no finita y {comparaciones} pares de intervalos viables comprobados.")


if __name__ == "__main__":
    if not __debug__ or sys.argv[1:] not in ([],["--pdf"]):
        raise SystemExit("Usar python3 -B avances/verificar_general.py [--pdf], sin -O.")
    texto()
    if "--pdf" in sys.argv:
        pdf()
    exponentes()
    dinamica()
