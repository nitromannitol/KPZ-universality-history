#!/bin/sh
# Ejecutar desde cualquier directorio. Todos los auxiliares quedan bajo edicion/.
set -eu
cd "$(dirname "$0")"
runtime="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies"
[ ! -d /Library/TeX/texbin ] || PATH="/Library/TeX/texbin:$PATH"
[ ! -d "$runtime/bin/override" ] || PATH="$runtime/bin/override:$PATH"
export PATH
if [ -z "${PYTHON:-}" ]; then
    if [ -x "$runtime/python/bin/python3" ]; then PYTHON="$runtime/python/bin/python3"; else PYTHON=python3; fi
fi
exec "$PYTHON" -B editar.py "$@"
