"""Busca secciones y fórmulas locales. Ejecutar con Python 3.9 o superior."""
import argparse
from pathlib import Path
import re
import hashlib

RAIZ = Path(__file__).resolve().parent
NOTAS = {
    "2": "OSBD_conteo_geodesico_3_4",
    "4": "OSBD_estimacion_4",
    "34": "OSBD_tres_cuartos",
    "E15": "OSBD_hacia_15_19",
    "D": "OSBD_despues_de_3_4",
    "K": "OSBD_compactos_5_7",
    "M": "osbd_revised",
    "RP": "OSBD_revision_Palm_y_kappa_D",
    "P": "palm_fila_omitida",
    "T": "OSBD_tres_caminos_y_rango_supercritico",
    "R": "OSBD_separacion_D3_y_rango_147_211",
    "L": "OSBD_ley_critica_demostracion_completa",
    "S": "OSBD_cotas_supercriticas",
    "C": "OSBD_cierre_Palm_sin_logaritmo",
    "U": "OSBD_umbral_critico_y_omisiones",
    "F": "OSBD_fijacion_y_seleccion"
}


def verificar():
    fallos = []
    for line in (RAIZ/'SHA256SUMS').read_text(encoding='utf8').splitlines():
        digest, nombre = line.split('  ',1)
        ruta = RAIZ/nombre
        if not ruta.is_file() or hashlib.sha256(ruta.read_bytes()).hexdigest() != digest:
            fallos.append(nombre)
    if fallos:
        raise SystemExit("Faltan archivos o cambiaron:\n"+"\n".join(fallos))
    print("Copias de referencia y herramientas verificadas.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("clave", nargs="?", help="Clave de la nota, por ejemplo E15")
    parser.add_argument("texto",nargs="?",help="Etiqueta sin paréntesis o texto literal")
    parser.add_argument("--seccion", help="Sección como 15 o 14.2")
    parser.add_argument("--contexto", "-C",type=int,default=4)
    parser.add_argument("--verificar",action="store_true")
    args = parser.parse_args()
    if args.verificar:
        verificar()
        return
    if not args.clave:
        for key, stem in NOTAS.items():
            print(f"{key:>4}  {stem}")
        return
    key = args.clave.strip('[]').upper()
    if key not in NOTAS:
        parser.error("Clave desconocida. Sin argumentos se muestran las claves.")
    stem = NOTAS[key]
    source = RAIZ/'notas'/(stem+'.md')
    if not source.exists():
        source = RAIZ/'tex'/(stem+'.tex')
    if not source.exists():
        print('Consultar en PDF:',RAIZ/'pdf'/(stem+'.pdf'))
        return
    lines = source.read_text(encoding='utf8').splitlines()
    print(source.relative_to(RAIZ))
    headers = [(i,len(m[1]),m[2]) for i,line in enumerate(lines)
               if (m:=re.match(r"^(#{2,4}) +(.+)",line))]
    lo,hi = 0,len(lines)
    if args.seccion:
        for i,n,title in headers:
            if re.match(r"^"+re.escape(args.seccion)+r"\.?(?:\s|$)",title):
                lo=i
                hi=next((j for j,m,_ in headers if j>i and m<=n),hi)
                break
        else:
            parser.error("No se encontró la sección. Consultar el índice sin --seccion.")
    if args.texto:
        tag = "\\tag{"+args.texto+"}"
        found = [i for i in range(lo,hi) if tag in lines[i]]
        if not found:
            found = [i for i in range(lo,hi) if args.texto.casefold() in lines[i].casefold()]
        if not found:
            parser.error("No hay coincidencias.")
        ctx = max(args.contexto,0)
        mostrar = sorted({j for i in found for j in range(max(lo,i-ctx),min(i+ctx+1,hi))})
    elif args.seccion:
        mostrar = range(lo,hi)
    elif headers:
        mostrar = [i for i,_,_ in headers]
    else:
        mostrar = [i for i,line in enumerate(lines) if re.match(r"^\\(?:sub)*section",line)]
    for j in mostrar:
        print(f"{j+1:>5}  {lines[j]}")


if __name__ == '__main__':
    main()
