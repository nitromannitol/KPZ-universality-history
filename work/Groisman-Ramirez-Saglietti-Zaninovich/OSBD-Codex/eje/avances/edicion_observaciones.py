"""Edición del tomo de observaciones. Las notas quedan intactas."""
import re

CAMBIOS = {
}
def editar(n, s):
    s=re.sub(r"^\*\*\d+ de diciembre de 2026\.\*\* ","",s,flags=re.M)
    for a,b in CAMBIOS.get(n, ()):
        assert a in s, (n,a)
        s=s.replace(a,b)
    return s
