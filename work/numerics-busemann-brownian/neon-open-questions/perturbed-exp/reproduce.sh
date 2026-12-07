#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .build data figures
gcc -O3 -march=native -fopenmp -Wall -Wextra code/pe_checks.c -o .build/pe_checks -lm
OMP_NUM_THREADS=8 nice -n 10 python3 code/run_experiments.py
python3 code/make_figures.py
