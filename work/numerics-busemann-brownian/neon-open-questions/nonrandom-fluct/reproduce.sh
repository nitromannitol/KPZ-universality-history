#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build data figures
gcc -O3 -march=native -fopenmp -Wall -Wextra code/lpp_nonrandom.c -lm -o .build/lpp_nonrandom
OMP_NUM_THREADS=8 nice -n 10 python3 code/run_exp1.py
nice -n 10 python3 code/verify_analytic.py
nice -n 10 python3 code/make_figures.py
echo "Reproduced all data and figures."
