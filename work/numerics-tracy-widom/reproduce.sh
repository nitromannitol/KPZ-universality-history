#!/bin/bash
# Rebuild the simulators, regenerate every sample in data/ (about 45 min on
# 12 cores; seeds are fixed), and redo the analysis into output/.
# To redo only the analysis from the saved samples:  python3 analyze.py data output
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build data output
cc -O3 -march=native -o build/lpp_exp lpp_exp.c -lm
cc -O3 -march=native -o build/fpp_exp fpp_exp.c -lm
python3 run_sims.py build data
python3 analyze.py data output
