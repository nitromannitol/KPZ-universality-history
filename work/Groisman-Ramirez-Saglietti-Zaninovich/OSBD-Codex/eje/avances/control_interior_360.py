"""Control de la ruta interior A09 de la nota [360]. Sólo lee archivos."""
from pathlib import Path
import hashlib
import re
import zipfile


def revisar():
    base = Path(__file__).resolve().parents[2] / "avances" / "auditoria_kpz"
    rutas = (base / "RUTAS.md").read_text(encoding="utf-8")
    parte = rutas.split("## A09 ·", 1)[1].split("## AC2 ·", 1)[0]
    filas = {}
    for linea in (base / "DEPENDENCIAS.md").read_text(encoding="utf-8").splitlines():
        if re.match(r"^\| [A-Z][A-Za-z0-9]+ \|", linea):
            campos = [s.strip() for s in linea.split("|")[1:-1]]
            assert campos[0] not in filas
            filas[campos[0]] = campos
    orden, = [s.split(" → ") for s in parte.splitlines() if " → " in s]
    vistas = set()
    enlaces = 0
    for clave in orden:
        assert clave not in vistas
        fila = filas[clave]
        assert len(fila) == 9 and fila[7].startswith("Verificado")
        deps = [] if fila[6] == "—" else fila[6].split(", ")
        assert set(deps) <= vistas, (clave, deps)
        enlaces += len(deps)
        vistas.add(clave)
    assert orden[-1] == "A09"
    assert {"M14", "J56", "J63", "J64", "U01", "U03", "U04", "A08"} <= vistas
    print(len(vistas), "implicaciones verificadas según el inventario,", enlaces, "enlaces")
    versiones = {}
    for linea in (base / "VERSIONES.tsv").read_text(encoding="utf-8").splitlines()[1:]:
        _, archivo, _, huella = linea.split("\t")
        assert "eje" not in Path(archivo).parts
        versiones.setdefault(archivo, set()).add(huella)
    fuentes = re.findall(r"\((prueba/\w+\.md)\)", parte)
    assert len(fuentes) == len(set(fuentes))
    zip_id = '36675b400402e076ba76f078882f5239abbc5da1c5620d76b507a22e7a3c4e56'
    corte = base / "edicion" / "cortes" / (zip_id + ".zip")
    assert hashlib.sha256(corte.read_bytes()).hexdigest() == zip_id
    with zipfile.ZipFile(corte, "r") as paquete:
        for nombre in fuentes:
            assert paquete.read(Path(nombre).name) == (base / nombre).read_bytes(), nombre
    sello = hashlib.sha256()
    for nombre in fuentes:
        contenido = (base / nombre).read_bytes()
        huella = hashlib.sha256(contenido).hexdigest()
        assert huella in versiones["avances/auditoria_kpz/" + nombre], nombre
        assert b"eje/" not in contenido
        sello.update((nombre + "\t" + huella + "\n").encode("utf-8"))
    print(len(fuentes), "archivos de prueba en el orden de la ruta", sello.hexdigest())
    for nombre in ["DICTAMEN.md", "DEPENDENCIAS.md", "RUTAS.md", "VERSIONES.tsv"]:
        print(nombre, hashlib.sha256((base / nombre).read_bytes()).hexdigest()[:16])


if __name__ == "__main__":
    revisar()
