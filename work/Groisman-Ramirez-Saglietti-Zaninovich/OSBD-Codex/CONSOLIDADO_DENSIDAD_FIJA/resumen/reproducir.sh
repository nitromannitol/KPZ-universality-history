#!/bin/sh
# Ejecutar "sh reproducir.sh" desde esta carpeta o por su ruta.
set -eu
cd "$(dirname "$0")"
if [ -d /Library/TeX/texbin ]; then
    PATH="/Library/TeX/texbin:$PATH"
fi
runtime="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies"
if [ -d "$runtime/bin/override" ]; then
    PATH="$runtime/bin/override:$PATH"
fi
export PATH
if [ -z "${PYTHON:-}" ]; then
    if [ -x "$runtime/python/bin/python3" ]; then
        PYTHON="$runtime/python/bin/python3"
    else
        PYTHON=python3
    fi
fi
for utilidad in kpsewhich pdflatex pdftoppm; do
    command -v "$utilidad" >/dev/null || { printf 'Falta %s\n' "$utilidad" >&2; exit 1; }
done
"$PYTHON" -B compilar.py "$@"
