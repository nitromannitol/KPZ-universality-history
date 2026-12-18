"""Cotejo de referencias y fórmulas y balances de la malla.

Desde eje/, python3 -B avances/verificar_forma.py [--pdf].
Las comprobaciones algebraicas presuponen los lemas probabilísticos.
"""
from fractions import Fraction as F
from hashlib import sha256
import re
import sys

import consolidar_forma as f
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


def exponentes():
    # Las expresiones son afines a trozos. Vértices de las clausuras
    # 0<=G<=1/6, 0<=theta<=min(G,1/6-G)/10,
    # por separado -3G/2<=x<=0 y 0<=x<=3G.
    for G,theta in [(F(0),F(0)), (F(1,12),F(1,120)), (F(1,6),F(0))]:
        tau=3*G+theta
        for x in [-3*G/2,F(0),3*G]:
            p=max(x, F(0))/2
            u=min(x, F(0))
            y=3*(x-p-G)/5
            a=(G+u-y/3)/4+theta
            h=1+x
            m=1+y
            S=F(1,2)+m/3
            root=F(1,2)+(1+tau)/3
            d=S-a
            assert -3*G/2<=y<=min(x,3*G/10)
            assert theta<=a<=3*G/10+theta
            assert d-F(1,2)>=F(1,3)-4*G/5-theta
            assert 2*p<=F(1,2)<d
            assert p+5*y/3-x==-G
            assert m*2/3<=F(5,6)
            objetivo=x-F(5,6)-G
            e1=p+root-2*d+x-2*m/3-objetivo
            e2=2*p-S+2*u+4*(d-S)-objetivo
            e3=3*p-S+2*u+root-2*d-objetivo
            e4=x+u-h/3+p-S-objetivo
            assert e1<=4*G-F(2,3)+7*theta/3<=0
            assert e2==-4*theta
            assert e3<=F(73,20)*G-F(5,6)+7*theta/3<0
            assert e4<=F(7,5)*G-F(1,3)<0
    for nu,a in [(F(9,4),F(9,13)),(F(3),F(3,4)),(F(15,4),F(15,19)),
                 (F(9,2),F(9,11)),(F(6),F(6,7))]:
        assert nu/(1+nu)==a
    print("Balance afín por regiones de [137], incluidos los extremos de la clausura.")


def balances_malla():
    # Máximos exactos en la clausura de cada región afín.
    for cap,g0,g1,tmax in ((154,F(1,5),F(2,9),F(1,100)),
                            (157,F(1,4),F(4,15),F(1,1000))):
        gs={g0,g1,max(g0,g1-10*tmax)}
        for g in sorted(gs):
            for theta in {F(0),min(tmax,(g1-g)/10)}:
                assert 3*g+theta<1
                rho = F(1,4) if cap==154 else F(1,3)
                assert 3*(g-F(1,6))<rho
                vals=[]
                for x in (-3*g/2,F(0),3*g):
                    p=max(x,F(0))/2
                    u=min(x,F(0))
                    y=3*(x-p-g)/5
                    a=(g+u-y/3)/4+theta
                    sm=F(5,6)+y/3
                    sh=F(5,6)+x/3
                    d=sm-a
                    assert theta<=a and p+5*y/3-x==-g
                    assert -3*g/2<=y<=min(x,3*g/10)
                    assert F(1,2)<1+y<F(6,5)
                    assert d==F(5,6)+p/4-g/2-theta
                    assert d>F(1,2) and d>=2*p
                    if d==2*p:
                        assert cap==157 and g==g1 and theta==0 and x==3*g
                    T=p+sh-2*d
                    L=2*p-sm+2*u
                    meta=x-F(5,6)-g
                    assert T<0
                    exps=[T+x-2*(1+x)/3, T+x-(sh if cap==157 else F(5,6)),
                          L+4*(d-sm)]
                    if cap==157:
                        exps.extend([L+p-d,L+3*T,x+u-(1+x)/3+p-sh])
                    else:
                        exps.extend([L+T,x+u-(1+x)/3+p-sm])
                    vals.append(tuple(z-meta for z in exps))
                maximos=tuple(map(max,zip(*vals)))
                if cap==157:
                    cotas=(5*g/2-F(2,3)+2*theta, 11*g/4-F(5,6)+2*theta,
                           -4*theta,101*g/40-F(5,6)+theta,
                           183*g/20-F(5,2)+6*theta,g-F(1,3))
                else:
                    cotas=(5*g/2-F(2,3)+2*theta,15*g/4-F(5,6)+2*theta,
                           -4*theta,73*g/20-F(5,6)+2*theta,7*g/5-F(1,3))
                assert maximos==cotas, (cap,g,theta,maximos,cotas)
                assert max(cotas)<=0
                assert all(v<0 for v in cotas) or theta==0
        print(f"[{cap}] Se verificaron los máximos afines y sus márgenes.")
    for resto,nu,a in [(F(201,100),F(753,200),F(753,953)),
                       (F(37,18),F(23,6),F(23,29)),
                       (F(21,10),F(39,10),F(39,49))]:
        assert 2*nu/3==resto+F(1,2)
        assert nu/3<F(3,2)
        assert nu/(1+nu)==a
    print("Conversión exacta de los tres umbrales de [148], [154] y [161].")


if __name__=="__main__":
    if not __debug__ or sys.argv[1:] not in ([],["--pdf"]):
        raise SystemExit("Usar python3 -B avances/verificar_forma.py [--pdf], sin -O.")
    texto()
    balances_malla()
    exponentes()
    if "--pdf" in sys.argv[1:]:
        anterior.doc=f
        anterior.pdf()
