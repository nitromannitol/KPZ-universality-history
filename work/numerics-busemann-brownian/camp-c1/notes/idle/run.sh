#!/bin/bash
set -eu -o pipefail
cc -O3 phases.c -lm -o phases
cc -O3 ../../checks/ring.c -lm -o warm
for seed in 1 2 3 4 5 6; do
    ./warm 1 8192 .8 8000 256 24 $((509681+seed*5013)) | ./phases $((10709+seed*3394)) > p1-$seed.tsv
done
python3 read.py p1-*.tsv > p1.out
