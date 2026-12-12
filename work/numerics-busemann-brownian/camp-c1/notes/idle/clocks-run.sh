#!/bin/bash
set -eu -o pipefail
cc -O3 -march=native -ffast-math clocks.c -lm -o clocks
for mu in .75 .70 .80 .90; do
 for seed in 1 2 3 4 5 6; do
    ./clocks $mu $((seed*62003+857)) 10 > p2-$mu-$seed.tsv
 done
 python3 clocks-read.py p2-*.tsv > p2.out
done
