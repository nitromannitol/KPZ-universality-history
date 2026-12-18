"""Cotejo de referencias y fórmulas y parámetros de las ventanas.

Desde eje/, python3 -B avances/verificar_observaciones.py [--pdf].
Las comprobaciones algebraicas presuponen los lemas probabilísticos.
"""
from fractions import Fraction as F
from hashlib import sha256
import re
import sys

import consolidar_observaciones as f
import verificar_general as anterior


def texto():
    frente, cap = f.leer()
    md, tex = f.producir(frente,cap)
    for ext,datos in [("md",md), ("tex",tex)]:
        p=f.BASE/(f.NOMBRE+"."+ext)
        assert p.read_text(encoding="utf8")==datos, "regenerar "+p.name
        print(p.name,sha256(datos.encode()).hexdigest())
    portada1,cap1=f.vol.leer()
    titulo,subtitulo=portada1.split("\n\n")[:2]
    obra=titulo[2:]+". "+subtitulo.strip("*")
    assert r"\ficha{Vol}{\emph{"+obra+"}" in tex
    assert "* **[Vol]** *"+obra+"*" in md
    todo={n:v for n,(_,v) in {**cap,**cap1}.items()}
    tags={n:re.findall(r'\\tag\{([^}]*)\}',v) for n,v in todo.items()}
    secs={n:re.findall(r'^##+ (\d+(?:\.\d+)*)\. ',v,re.M) for n,v in todo.items()}
    ref=re.compile(r'\[(\d{2,3})(?:, ([^\]\n]+))?\]')
    secciones=r'§+(\d+(?:\.\d+)*(?:(?:[–-]| y |, ?)\d+(?:\.\d+)*)*)'
    cantidad=internas=0
    for n,v in {0:frente,**{n:todo[n] for n in cap}}.items():
        if n:
            assert len(tags[n])==len(set(tags[n])), n
            assert len(secs[n])==len(set(secs[n])), n
            nums=[int(k) for k in tags[n] if k.isdigit()]
            if nums:
                assert nums==list(range(1,max(nums)+1)), (n,nums)
        prosa=re.sub(r'\$\$[\s\S]*?\$\$|\$[^$\n]*\$','',v)
        for c,h in ref.findall(prosa):
            dest=int(c)
            assert dest in todo and f'{dest:02}'==c, (n,c,h)
            cantidad+=1
            internas+=int(dest in cap)
            for x in re.findall(r'\(([\w+.-]+)\)',h):
                assert x in tags[dest], (n,c,x,h)
            for part in re.findall(secciones,h):
                for x in re.split(r'[–-]| y |, ?',part):
                    assert x in secs[dest], (n,c,x,part)
            if h:
                rest=re.sub(r'\([\w+.-]+\)|'+secciones+'|prueba de','',h)
                assert not rest.strip(" ,y–-"),(n,c,h,rest)
    bloques=re.findall(r"\$\$\n([\s\S]*?)\n\$\$",md)
    ecuaciones=re.findall(r"\\begin\{equation\*\}\n([\s\S]*?)\n\\end\{equation\*\}",tex)
    assert [x.strip() for x in bloques]==ecuaciones
    gettags=lambda s: re.findall(r"\\tag\{([^}]*)\}",s)
    assert gettags(md)==gettags(tex)
    assert tuple(map(int,re.findall(r"\\entrada\{(\d+)\}",tex)))==f.NUMEROS
    assert tuple(re.findall(r"\\ficha\{([A-Za-z]+)\}",tex))==f.BIB
    assert set(map(int,re.findall(r"\\hyperlink\{cap(\d+)\}",tex))) <= set(f.NUMEROS)
    print(f"{len(cap)} capítulos, {sum(len(secs[n]) for n in cap)} secciones y subsecciones, "
          f"{len(bloques)} fórmulas separadas y {len(gettags(md))} etiquetas.")
    print(f"{cantidad} citas numéricas en prosa, {internas} dentro del tomo y "
          f"{cantidad-internas} del primer tomo.")


def particiones():
    # [181, §2]. H varía al usar sólo una malla de prueba:
    # para el recorte de las dos piezas extremas bastan ocho H.
    total=centrales=uniones=0
    for q,H in ((1,4),(2,8),(2,16),(4,16),(4,32)):
        positivos=[q]
        while positivos[-1]<H:
            positivos.append(positivos[-1]*2)
        positivos.extend(range(2*H,12*H+1,H))
        cortes=[-x for x in reversed(positivos)]+positivos
        for i in range(-10*H,2*H):
            for j in range(i+8*H,min(i+10*H,11*H)+1):
                aux=[]
                for l,r in zip(cortes,cortes[1:]):
                    if l<j and r>i:
                        aux.append((max(l,i),min(r,j),r-l,l<0<r))
                for lado in range(2):
                    a=0 if lado==0 else -1
                    l,r,m,centro=aux[a]
                    if r-l<m:
                        uniones+=1
                        aux.pop(a)
                        ll,rr,mm,segundo=aux[a]
                        assert rr-ll==mm
                        aux[a]=(min(l,ll),max(r,rr),min(m,mm),centro or segundo)
                assert aux[0][0]==i and aux[-1][1]==j
                assert all(x[1]==y[0] for x,y in zip(aux,aux[1:]))
                assert sum(s[3] for s in aux)<=1
                for l,r,m,centro in aux:
                    if centro:
                        centrales+=1
                        assert q<=r-l<=4*q and l<q and r>-q
                    else:
                        assert m<=r-l<=4*m
                        assert r<=-m or l>=m
                        assert max(abs(l+1),abs(r))<=12*m
                total+=1
    print(total,'ventanas con',uniones,'uniones y',centrales,'piezas centrales.')


def coordenadas():
    # Pruebas racionales de [165, (1)] y [166, (1)].
    from itertools import product
    from math import floor
    def fisica(obs,x,s):
        K,t,w,u,i,_=obs
        return u+t*s+w*x, i+floor(K*s)
    def cambio(obs1,obs2):
        K,t,w,u,i,m=obs1
        N,h,z,o,l,b=obs2
        r=F(N,K)
        d=F(l-i,K)
        e=(o-u-F(t,K)*(l-i))/w
        v=N*(F(h,N)-F(t,K))/w
        p=z/w
        assert p==F(b*b,m*m)+2*v*m/(b*m)
        return r,d,e,v,p
    def phi(trans,x,s):
        r,d,e,v,p=trans
        return e+p*x+v*s,d+r*s
    def carta(m,t,u,i):
        return m**3,t,F(2*t,m),u,i,m
    obs=[carta(m,t,u,i) for m,t,u,i in (
        (3,1123,-24,10),(5,9745,158,-7),(8,55585,-211,-3),
        (7,47589,162,0),(9,79567,545,5),(11,79567,545,5))]
    pts=[(F(a,b),F(d,h)) for a,b,d,h in
         product((-4,0,3),(1,40),(-2,-1,0,1,5),(1,8,27))]
    total=0
    for a,b,c in product(obs,repeat=3):
        ab,bc,ac=cambio(a,b),cambio(b,c),cambio(a,c)
        for pt in pts:
            assert phi(ab,*phi(bc,*pt))==phi(ac,*pt)
            assert fisica(a,*phi(ac,*pt))==fisica(c,*pt)
            total+=1
    print(total,'composiciones afines con parte entera verificadas.')


if __name__=="__main__":
    if not __debug__ or sys.argv[1:] not in ([],["--pdf"]):
        raise SystemExit("Usar python3 -B avances/verificar_observaciones.py [--pdf], sin -O.")
    texto()
    particiones()
    coordenadas()
    if "--pdf" in sys.argv[1:]:
        anterior.doc=f
        anterior.pdf()
