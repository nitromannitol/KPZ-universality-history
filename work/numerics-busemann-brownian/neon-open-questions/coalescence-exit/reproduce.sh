#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
mkdir -p .build

echo "[1/4] Compiling sim_coalescence_exit.c into .build/"
gcc -O3 -fopenmp sim_coalescence_exit.c -lm -o .build/sim_coalescence_exit

echo "[2/4] Running Experiment 1 (600 samples, T=3000, plus burn-in check at T=2000)"
nice -n 10 ./.build/sim_coalescence_exit 600 3000 4 .build/sim_results_3000.csv > .build/sim_output_3000.txt
nice -n 10 ./.build/sim_coalescence_exit 200 2000 4 .build/sim_results_2000.csv > .build/sim_output_2000.txt

echo "[3/4] Running Experiment 2 (chi^2 check, Prekopa check, stationary Gaussian obstruction)"
OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=2 nice -n 10 python3 verify_obstructions.py > .build/verify_obstructions.txt

echo "[4/4] Generating figures"
nice -n 10 python3 make_figures.py

echo "Done. Outputs in .build/ and fig_*.png."
