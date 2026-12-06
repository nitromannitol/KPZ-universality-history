#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
mkdir -p .build data figures

echo "[1/3] Compiling code/exp1_unif_busemann.c -> .build/exp1_unif_busemann"
gcc -O3 -Wall -Wextra -fopenmp code/exp1_unif_busemann.c -o .build/exp1_unif_busemann -lm

echo "[2/3] Running Experiment 1 (OMP_NUM_THREADS=8, nice -n 10)"
OMP_NUM_THREADS=8 nice -n 10 ./.build/exp1_unif_busemann --out data/exp1_unif_busemann.json

echo "[3/3] Running Experiment 2 and generating Figures 1 and 2"
nice -n 10 python3 code/exp2_obstructions.py
nice -n 10 python3 code/make_figures.py

echo "Done. Outputs in data/ and figures/."
