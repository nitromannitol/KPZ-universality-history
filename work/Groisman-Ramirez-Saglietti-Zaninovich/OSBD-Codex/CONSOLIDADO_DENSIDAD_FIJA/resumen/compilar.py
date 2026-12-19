"""Genera fuente LaTeX y PDF desde Resumen.md, valida vínculos y deja una sola copia final."""
from pathlib import Path
import argparse, os, re, subprocess, shutil
from functools import partial
from corte import completar
ROOT=Path(__file__).resolve().parent
OUT=ROOT.parent/'OSBD_Densidad_Fija_Resumen.pdf'
TMP=ROOT/'tmp/pdfs'
MD=ROOT/'Resumen.md'
EDICION=ROOT/'Resumen_edicion.md'
TEX=ROOT/'Resumen.tex'
FLAGS={}
special={'&':r'\&','%':r'\%','_':r'\_','#':r'\#','–':'--','—':'---','≤':r'$\le$','≥':r'$\ge$'}
def inline(s,ids):
    """Markdown de una línea, con fórmulas LaTeX nativas."""
    def render(m):
        z=m[0]
        if z[0]=='$':
            return z
        if z.startswith('**'):
            return r'\textbf{'+inline(z[2:-2],ids)+'}'
        if z.startswith('*'):
            return r'\emph{'+inline(z[1:-1],ids)+'}'
        if z.startswith('['):
            if '](https://' in z:
                lab,uri=z[1:-1].split('](')
                return r'\href{'+uri+r'}{\sffamily\bfseries arXiv~'+lab+'}'
            label,addr=z[1:-1].split('](#')
            assert addr in ids,(label,addr)
            return r'\refe{'+addr+'}{'+inline(label,ids)+'}'
        return special[z]
    return re.sub(r'\$[^$]+\$|\*\*.+?\*\*|\*[^*]+\*|\[[^]]+\]\((?:#[a-z0-9-]+|https://arxiv.org/abs/[0-9v.]+)\)|[&%_#–—≤≥]',render,s)

def pages():
    raw=completar(MD.read_text(encoding='utf-8'))
    parts=re.split(r'(?m)^<a id="([a-z0-9-]+)"></a>\s*\n',raw)[1:]
    result=[]
    for key,s in zip(parts[::2],parts[1::2]):
        title,s=s.strip().split('\n',1)
        assert title.startswith('# '),title
        m=re.match(r'\s*<!-- (.+?) -->\s*',s)
        color,section,kicker,style=map(str.strip,m[1].split('|'))
        assert color in ('verde','azul','cobre') and style in ('normaltexto','minitexto','ampliado')
        result.append((key,title[2:].strip(),color,section,kicker,style,s[m.end():].strip()))
    assert len(result)==len(set(r[0] for r in result))
    return result

def blocks(s):
    assert s.count('$$')%2==0
    return re.split(r'\n\s*\n',s.strip())
def table(b,im):
    rows=[line.strip('|').split('|') for line in b.splitlines()]
    head,align,*body=rows
    size=len(head)
    assert size in (2,3) and all(len(row)==size for row in rows)
    assert all(re.fullmatch(r' *:?-+:? *',c) for c in align)
    align=(['25',''] if size==2 else (['11','24',''] if 'Tomo' in head[0] else ['23','27','']))
    spec='@{}'+''.join(r'>{\raggedright\arraybackslash}p{.'+w.strip().strip('-')+r'\linewidth}' if w.strip().strip('-') else r'>{\raggedright\arraybackslash}X' for w in align)+'@{}'
    emit=lambda r:' & '.join(im(c.strip()) for c in r)
    buf=[r'\cuadro{'+spec+r'}{',r'\toprule',' & '.join(r'\coltitulo{'+im(c.strip())+'}' for c in head)+r'\\',r'\midrule']
    for i,r in enumerate(body):
        buf.extend([emit(r)+r'\\',r'\addlinespace[2.8pt]' if i<len(body)-1 else r'\bottomrule'])
    return '\n'.join(buf+['}'])
def convert():
    EDICION.write_text(completar(MD.read_text(encoding='utf-8')),encoding='utf-8')
    pp=pages()
    ids={p[0]:i for i,p in enumerate(pp,1)}
    im=partial(inline,ids=ids)
    out=['% Fuente generada con compilar.py desde Resumen.md. Recompilable con pdfLaTeX.',
          completar((ROOT/'estilo.tex').read_text()),r'\def\totalpaginas{'+str(len(pp))+'}']
    for k,num in ids.items():
        out.append(r'\expandafter\def\csname pg'+k+r'\endcsname{'+f'{num:02}'+'}')
    out.append(r'\begin{document}')
    for num,(key,title,color,section,kicker,style,s) in enumerate(pp,1):
        out.append('%%  Página '+str(num)+' · '+title)
        if key=='inicio':
            out.append(r'\inicio{'+im(title)+'}{'+im(kicker)+'}')
        else:
            out.append(r'\hoja{'+color+'}{'+im(section)+'}{'+key+'}{'+f'{num:02}'+'}{'+im(title)+'}{'+im(kicker)+'}')
        out.append('\\'+style)
        if key=='guia':out.append(r'\begingroup\setlength{\parskip}{1pt}')
        for b in blocks(s):
            if b.startswith('## '): t=r'\sub{'+im(b[3:])+'}'
            elif b.startswith('> '):t=(r'\bajadainicio{' if key=='inicio' else r'\bajada{')+im(b[2:])+'}'
            elif b.startswith('**Lectura.** '):t=r'\fuente{'+im(b[13:])+'}'
            elif b.startswith('**Clave.** '):t=r'\tesis{'+im(b[11:])+'}'
            elif b.startswith('!['):
                cap,name=re.fullmatch(r'!\[(.*)\]\(figuras/([a-z]+)\.png\)',b,re.S).groups()
                assert (ROOT/'figuras'/(name+'.pdf')).is_file(),name
                t=r'\pieza{'+name+'}{'+im(cap)+'}'
            elif b.startswith('$$'):
                assert b.endswith('$$'),b
                f=b.strip('$').strip()
                if f.startswith(r'\boxed{') and f[-1]=='}': t=r'\formula{'+f[7:-1]+'}'
                else: t='\\[\n'+f+'\n\\]'
            elif b.startswith('|'): t=table(b,im)
            elif b.startswith('- [') and key=='guia':
                t='\n'.join(r'\fila{'+addr+'}{'+im(label)+'}' for label,addr in re.findall(r'- \[(.+?)\]\(#([a-z0-9-]+)\)',b))
            else: t=im(b)
            out.append(t)
        if key=='guia':out.append(r'\endgroup')
        if key=='inicio':out.append(r'\cierreportada')
    out.append(r'\end{document}')
    TEX.write_text('\n\n'.join(out)+'\n',encoding='utf-8')
    return pp

def main():
    a=argparse.ArgumentParser()
    a.add_argument('--verificar',action='store_true',help='Cotejar el resumen publicado sin editar documentos.')
    a.add_argument('--comparar',action='store_true',help='Exigir igualdad binaria del PDF y de las evidencias editoriales.')
    a.add_argument('--sin-figuras',action='store_true')
    a.add_argument('--borrador',action='store_true',help='No reemplaza el PDF final y admite cambios de extensión.')
    a.add_argument('--limpiar',action='store_true',help='Elimina sólo los temporales de esta compilación después del control.')
    a=a.parse_args()
    os.chdir(ROOT)
    if a.verificar:
        if a.comparar or a.borrador or a.sin_figuras:raise ValueError('El cotejo sin compilación se ejecuta por separado.')
        from verificar import verificar_publicado
        verificar_publicado(OUT,pages())
        from cotejar_localizadores import validar
        validar(OUT)
        return
    if a.comparar and (a.borrador or a.sin_figuras): raise ValueError('No mezclar el cotejo y el modo de borrador o el uso de ilustraciones anteriores.')
    if a.comparar:
        from verificar import comprobar_entrega
        comprobar_entrega(OUT)
    firma=ROOT/'controles'/'replica.sha256'
    anterior=firma.read_bytes() if a.comparar else None
    TMP.mkdir(exist_ok=True,parents=True)
    for ext in ('aux','log','out','toc','pdf'):
        previo=TMP/('Resumen.'+ext)
        if previo.is_file():previo.unlink()
    if not a.sin_figuras:
        import figuras
        figuras.principal()
    pp=convert()
    log=TMP/'Resumen.log'
    env={**os.environ,'SOURCE_DATE_EPOCH':'1797292800','TZ':'UTC','FORCE_SOURCE_DATE':'1'}
    for _ in range(2):
        p=subprocess.run(['pdflatex','-no-shell-escape','-interaction=nonstopmode','-halt-on-error','-output-directory='+str(TMP.relative_to(ROOT)),TEX.name],
            stdout=subprocess.PIPE,stderr=subprocess.STDOUT,env=env)
        if p.returncode:
            print(p.stdout.decode(errors='replace')[-1100:]);raise SystemExit(p.returncode)
    warnings=[l for l in log.read_text(errors='replace').splitlines() if re.search(r'Overfull|Underfull|Warning|^!|Missing character|not allowed',l)]
    print('\n'.join(warnings[:30]) if warnings else 'Registro TeX limpio.')
    pdf=TMP/'Resumen.pdf'
    if a.borrador:
        import pypdf
        print(len(pypdf.PdfReader(pdf).pages),'páginas')
        return
    from verificar import revisar, sha
    if a.comparar and sha(pdf)!=sha(OUT):raise ValueError('El PDF regenerado difiere del publicado.')
    revisar(pdf,pp,warnings)
    from cotejar_localizadores import validar
    validar(pdf)
    registros=[EDICION,MD,TEX,ROOT/'estilo.tex',ROOT/'README.md',ROOT/'reproducir.sh',
               *ROOT.glob('*.py'),*(ROOT/'figuras').glob('*.pdf'),*(ROOT/'figuras').glob('*.png'),
               *(ROOT/'controles').glob('vista-*.png'),
               *(ROOT/'controles'/s for s in ('lectura.md','lectura_actual.md','correspondencia.tsv','monografia.tsv','verificacion.json',
                                             'fuentes.sha256','datos_figuras.json','resumen.sha256'))]
    nueva=(sha(pdf)+'  ../'+OUT.name+'\n'+''.join(sha(p)+'  '+str(p.relative_to(ROOT))+'\n' for p in sorted(registros))).encode()
    if a.comparar:
        if nueva!=anterior:raise ValueError('Cambiaron las fuentes o los controles de la edición del resumen.')
        print('Réplica idéntica del PDF y de sus evidencias.')
    else:
        entrega=OUT.with_suffix('.pdf.parcial')
        shutil.copyfile(pdf,entrega)
        os.replace(entrega,OUT)
        firma.write_bytes(nueva)
        print('PDF publicado en',OUT)
    print('SHA-256',sha(pdf))
    if a.limpiar:
        for p in [*(TMP/'render').glob('pag-[0-9][0-9].png'),*(TMP/('Resumen.'+ext) for ext in ('aux','out','toc','pdf','log'))]:
            if p.is_file() and p.resolve().is_relative_to(TMP):p.unlink()
        for p in (TMP/'render',TMP):
            if p.is_dir() and not any(p.iterdir()):p.rmdir()

if __name__=='__main__':main()
