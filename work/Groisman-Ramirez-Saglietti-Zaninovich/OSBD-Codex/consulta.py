"""Busca resultados OSBD en Markdown y LaTeX. Funciona sin conexión con Python 3.8+."""
import argparse
import hashlib
from pathlib import Path
import re
import sys

BASE = Path(__file__).resolve().parent
TAG = re.compile(r'\\tag\{([^}]+)\}')
TITLE = re.compile(r'^(#{2,}) (.+)$')


def archivos():
    for p in sorted((BASE / 'notas').glob('?/*.md')):
        yield p.parent.name, p, p.with_suffix('.tex')


def leer(p):
    return p.read_text(encoding='utf-8').splitlines()


def indice():
    for code, md, tex in archivos():
        sec, sub = 'Portada', ''
        tex_tags = [(x, i) for i, line in enumerate(leer(tex), 1) for x in TAG.findall(line)]
        md_tags = []
        for i, line in enumerate(leer(md), 1):
            title = TITLE.match(line)
            if title:
                if len(title[1]) == 2:
                    sec, sub = title[2], ''
                else:
                    sub = title[2]
            for name in TAG.findall(line):
                md_tags.append((name, i, sub or sec))
        if [t[0] for t in tex_tags] != [t[0] for t in md_tags]:
            raise ValueError('Los rótulos no coinciden para ' + code)
        for (name, n, section), (_, m) in zip(md_tags, tex_tags):
            yield code, name, n, m, section, md, tex


def tabla():
    rows = ['nota\trotulo\tlinea_md\tlinea_tex\tseccion\tarchivo_md\tarchivo_tex']
    for c, lab, n, m, sec, md, tex in indice():
        rows.append('\t'.join(map(str, [c, lab, n, m, sec, md.relative_to(BASE).as_posix(),
                                       tex.relative_to(BASE).as_posix()])))
    return '\n'.join(rows) + '\n'


def verificar():
    errors, count = [], 0
    for line in leer(BASE / 'SHA256SUMS'):
        digest, filename = line.split('  ', 1)
        p = BASE / filename
        if not p.is_file() or digest != hashlib.sha256(p.read_bytes()).hexdigest():
            errors.append(filename)
        count += 1
    if errors:
        sys.exit('Faltan archivos o cambiaron respecto de la entrega\n' + '\n'.join(errors))
    if tabla() != (BASE / 'INDICE.tsv').read_text(encoding='utf-8'):
        sys.exit('El índice difiere de las fuentes.')
    print(f'{count} archivos verificados. {len(list(indice()))} rótulos concordantes en Markdown y LaTeX.')


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('nota', nargs='?', help='Letra de la nota, entre A e I')
    cli.add_argument('rotulo', nargs='?', help='Ejemplo: Vacio')
    cli.add_argument('--seccion', help='Sección de Markdown, por ejemplo 10 o 10.2')
    cli.add_argument('--tex', action='store_true', help='Mostrar LaTeX en lugar de Markdown')
    cli.add_argument('--contexto', type=int, default=10, help='Líneas a cada lado del rótulo')
    cli.add_argument('--verificar', action='store_true', help='Cotejar copias e índice')
    opts = cli.parse_args()
    if opts.verificar:
        return verificar()
    if not opts.nota:
        for key, md, _ in archivos():
            print(key, md.relative_to(BASE))
        return
    code = opts.nota.upper()
    files = {c:(a,b) for c,a,b in archivos()}
    if code not in files or opts.contexto < 0:
        cli.error('Se requiere una letra A–I y un contexto no negativo.')
    md, tex = files[code]
    if opts.seccion:
        if opts.rotulo or opts.tex:
            cli.error('--seccion se usa en Markdown sin indicar rótulo.')
        lines = leer(md)
        pattern = re.compile(r'^(#{2,}) ' + re.escape(opts.seccion.rstrip('.')) + r'\. ')
        for i, line in enumerate(lines):
            match = pattern.match(line)
            if match:
                for j in range(i, len(lines)):
                    title = TITLE.match(lines[j])
                    if j > i and title and len(title[1]) <= len(match[1]):
                        break
                    print(lines[j])
                return
        cli.error('Sección no encontrada.')
    found = False
    for c, lab, n, m, sec, _, _ in indice():
        if c != code or (opts.rotulo and lab != opts.rotulo.strip('()')):
            continue
        found = True
        print(f'[{c}] ({lab}) · {sec} · md {n} · tex {m}')
        if opts.rotulo:
            p, center = (tex, m) if opts.tex else (md, n)
            lines = leer(p)
            print(p.relative_to(BASE))
            for j in range(max(1,center-opts.contexto),min(len(lines),center+opts.contexto)+1):
                print(f'{j:5d}  {lines[j-1]}')
    if not found:
        cli.error('Rótulo no encontrado. Usá la letra sola para listar los disponibles.')


if __name__ == '__main__':
    main()
