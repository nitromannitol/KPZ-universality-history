"""Añade versiones de fuentes nuevas de la propia auditoría al corte inicial."""
from versiones import D, R, tabla, fecha, sello, cargar
from pathlib import Path
import sys
def anadir(nombres):
    indice=cargar()
    k=max((int(v[0][1:]) for v in indice.values() if v[0].startswith('N')),default=0)
    for nombre in nombres:
        p=(D/nombre).resolve()
        assert p.is_file() and D in p.parents and p.suffix=='.md'
        ruta=str(p.relative_to(R))
        if ruta in indice and indice[ruta][2]==sello(p):
            print('Sin cambios',indice[ruta][0],nombre)
            continue
        k+=1
        clave=f'N{k:03d}'
        with tabla.open('a') as out:
            out.write(f'{clave}\t{ruta}\t{fecha(p)}\t{sello(p)}\n')
        print(clave,nombre,'sustituye a',indice.get(ruta,['—'])[0])
        indice=cargar()
if __name__=='__main__':anadir(sys.argv[1:])

