#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build data figures
nice -n 10 gcc -O3 -march=native -fopenmp code/unif_checks.c -lm -o .build/unif_checks
OMP_NUM_THREADS=8 nice -n 10 python3 code/run_exp1.py
nice -n 10 python3 code/verify_obstructions.py
nice -n 10 python3 code/make_figures.py
echo "Reproduced data/exp1_unif.json, data/exp2_obstructions.json, figures/fig1_unif_checks.png, figures/fig2_obstructions.png."
