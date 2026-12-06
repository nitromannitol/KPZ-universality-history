#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build data figures
gcc -O3 -fopenmp code/exp1_unif.c -lm -o .build/exp1_unif
nice -n 10 env OMP_NUM_THREADS=8 ./.build/exp1_unif > data/exp1_unif.json
nice -n 10 python3 code/exp2_exp3_obstructions.py
nice -n 10 python3 code/make_figures.py
echo "Reproduced all data and figures in $(pwd)."
