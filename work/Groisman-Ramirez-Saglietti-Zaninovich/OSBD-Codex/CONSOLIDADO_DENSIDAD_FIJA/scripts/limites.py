"""Ámbito de la edición integral. Las referencias históricas son sólo texto."""
import os
from pathlib import Path
import sys

RAIZ=Path(__file__).resolve().parents[2]
EXCLUIDAS=tuple(str(RAIZ/k) for k in ('eje','bd','KPZ_3_Misiones'))

def comprobar_ruta(ruta):
    """Comprobación léxica anterior a cualquier acceso al sistema de ficheros."""
    f=os.path.abspath(os.fsdecode(ruta))
    if any(f==r or f.startswith(r+os.sep) for r in EXCLUIDAS):
        raise ValueError('Ruta ajena a la línea de densidad fija')
    return Path(f)

def restringir(evento,args):
    if evento in {'open','os.listdir','os.scandir'} and args and isinstance(args[0],(bytes,str)):
        comprobar_ruta(args[0])

sys.addaudithook(restringir)
