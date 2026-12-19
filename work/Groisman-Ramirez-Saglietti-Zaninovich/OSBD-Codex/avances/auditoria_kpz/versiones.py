"""Corte de lectura explícito y verificable. Ejecutar con python3 -B."""
from pathlib import Path
import csv, hashlib, datetime, zoneinfo, sys
D = Path(__file__).resolve().parent
R = D.parents[1]
Z = zoneinfo.ZoneInfo("America/Santiago")
tabla = D / 'VERSIONES.tsv'

def fuentes():
    for f in ['GOAL_AUDITORIA_KPZ.md', 'MAPA.md', 'PRIMER_PROBLEMA.md',
              'TRASPASO_OSBD.md', 'OSBD_2_varianza.md']:
        yield R / f
    yield from (R / 'notas').glob('*/*.md')
    yield from (R / 'avances').glob('*.md')
    o2 = R / 'avances/objetivo_2'
    for f in list(o2.glob('*.md')) + list(o2.glob('*/*.md')):
        if f.relative_to(o2).parts[0] not in {'edicion','tmp','output','experimentos'}:
            yield f
    for f in ('paisaje', 'forma', 'equilibrio', 'anexos'):
        yield R / 'CONSOLIDADO_DENSIDAD_FIJA/control' / (f+'.md')

def sello(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def fecha(p):
    return datetime.datetime.fromtimestamp(p.stat().st_mtime, Z).isoformat(timespec='seconds')

def crear():
    with tabla.open('x', encoding='utf8') as out:
        out.write("clave\truta\tmodificación Chile\tSHA-256\n")
        for i, p in enumerate(sorted(fuentes()),1):
            assert p.is_file() and not p.is_symlink()
            out.write(f"V{i:03d}\t{p.relative_to(R)}\t{fecha(p)}\t{sello(p)}\n")

def cargar():
    with tabla.open(encoding='utf8') as f:
        reader = csv.reader(f,delimiter='\t')
        next(reader)
        return {r[1]: (r[0], r[2], r[3]) for r in reader}

def desviaciones():
    return {s for s,(_,_,h) in cargar().items() if not (R/s).is_file() or sello(R/s)!=h}

if __name__=='__main__':
    if not tabla.exists():
        crear()
    dif=desviaciones()
    print(len(cargar()), 'fuentes en el corte.')
    for s in sorted(dif):
        print('Reabrir',s)
    sys.exit(bool(dif))

