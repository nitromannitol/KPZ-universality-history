#!/bin/sh
# Entrada común. De manera predeterminada sólo se publica el volumen integral.
set -eu
cd "$(dirname "$0")"
runtime="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies"
if [ -d /Library/TeX/texbin ]; then PATH="/Library/TeX/texbin:$PATH"; fi
if [ -d "$runtime/bin/override" ]; then PATH="$runtime/bin/override:$PATH"; fi
export PATH
if [ -z "${PYTHON:-}" ]; then
  if [ -x "$runtime/python/bin/python3" ]; then PYTHON="$runtime/python/bin/python3"; else PYTHON=python3; fi
fi
export PYTHON
op=${1:-completo}
if [ "$#" -gt 0 ]; then shift; fi
case "$op" in
  resumen) exec sh resumen/reproducir.sh "$@" ;;
  ambos)
    case "${1:-}" in --limpiar|'') ;; *) echo "Para ambos se admite --limpiar." >&2; exit 2;; esac
    sh reproducir.sh completo "$@"
    exec sh resumen/reproducir.sh "$@" ;;
  inventario) exec "$PYTHON" -B scripts/inventario.py "$@" ;;
  actualizar)
    case "$*" in --ensayo) exec sh reproducir.sh auditoria --nucleo --ensayo ;;
      --limpiar|'') ;;
      *) echo "Para actualizar se admite --ensayo o --limpiar." >&2; exit 2 ;;
    esac
    "$PYTHON" -B scripts/preparar_auditoria.py --nucleo
    FECHA_EDICION="${FECHA_EDICION:-$(date +%F)}" sh reproducir.sh completo "$@"
    exec sh resumen/reproducir.sh "$@" ;;
  auditoria)
    ensayo=false
    for arg in "$@"; do if [ "$arg" = --ensayo ]; then ensayo=true; fi; done
    "$PYTHON" -B scripts/preparar_auditoria.py "$@"
    if [ "$ensayo" = true ]; then exit 0; fi
    exec sh reproducir.sh completo ;;
  alta)
    ensayo=false
    for arg in "$@"; do if [ "$arg" = --ensayo ]; then ensayo=true; fi; done
    "$PYTHON" -B scripts/inventario.py --alta "$@"
    if [ "$ensayo" = true ]; then exit 0; fi
    exec sh reproducir.sh completo ;;
  completo) ;;
  -h|--help) echo "Uso: sh reproducir.sh [completo|resumen|ambos|inventario|alta|auditoria|actualizar] [opciones]"
    echo "Para actualizar el dictamen, el núcleo, los complementos y el resumen, usar actualizar."
    exec "$PYTHON" -B scripts/publicar.py --help ;;
  *) echo "Opción desconocida. Ver sh reproducir.sh --help" >&2; exit 2 ;;
esac
if [ "${1:-}" = "--corte-auditoria" ]; then
    shift
    for arg in "$@"; do
        case "$arg" in --verificar|--comparar) echo "La reproducción usa el corte publicado." >&2; exit 2;; esac
    done
    "$PYTHON" -B scripts/inventario.py --corte-auditoria
fi
exec "$PYTHON" -B scripts/publicar.py "$@"
