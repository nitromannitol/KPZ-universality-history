#!/usr/bin/env bash
# Reproduce all summary tables and PNG figures in neon-open-questions/.
# Default: re-analyze saved simulation outputs in data/ and regenerate all figures (~3s).
# Pass --full to recompile binaries, validate samplers, and rerun all simulations from scratch (~20 min on 8 cores).
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "--full" ]]; then
  cc -O3 -march=native -Wall -Wextra code/test_samplers.c -lm -o code/test_samplers
  cc -O3 -march=native -Wall -Wextra -framework Accelerate code/busemann_ring_ext.c -lm -o code/busemann_ring_ext
  cc -O3 -march=native -Wall -Wextra code/p2p_ext.c -lm -o code/p2p_ext
  ./code/test_samplers
  python3 code/tune_and_run_rings.py tune
  python3 code/tune_and_run_rings.py L4096
  python3 code/analyze_all.py
  python3 code/tune_and_run_rings.py L8192
  python3 code/run_powtop20_16k.py
  python3 code/run_p2p_suite.py shape
  python3 code/run_p2p_suite.py twoleg
  python3 code/run_p2p_suite.py square
fi

python3 code/analyze_all.py
python3 code/make_figures.py
echo "Reproduced data/summary.json and figures/fig1..fig4 successfully."
