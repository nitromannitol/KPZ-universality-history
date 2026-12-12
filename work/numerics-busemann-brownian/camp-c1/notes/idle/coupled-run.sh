#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -O3 -march=native -std=c++17 coupled.cpp -o coupled
for seed in {1..6}
do
    nice -n 12 ./coupled .75 $((seed*47983+125)) 16 > "p3-$seed.tsv"
done
python3 coupled-read.py >p3.out
