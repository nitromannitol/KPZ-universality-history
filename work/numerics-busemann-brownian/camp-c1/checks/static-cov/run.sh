#!/bin/bash
# Run only in a new copy of this directory to preserve the supplied tables.
set -euo pipefail
export TMPDIR="$PWD"
clang -O3 -ffast-math -mcpu=native periodic.c -o periodic
./periodic .8 9100 4 16384 32768 8 > pilot.txt
clang -O3 -ffast-math -mcpu=native -DN=2048 periodic.c -o periodic2048
./periodic2048 0 12000 64 32768 131072 8 > d0.txt
./periodic2048 .4 13000 64 32768 131072 8 > d4.txt
./periodic2048 .8 14000 64 32768 131072 8 > d8.txt
./periodic2048 .9 15000 64 32768 131072 8 > d9.txt
for j in $(seq 0 20); do
    d=$(python3 -c 'import sys;print(int(sys.argv[1])/20)' "$j")
    ./periodic2048 "$d" 20000 8 4096 16384 16
done > grid.txt
./periodic2048 .875 21000 160 32768 131072 8 1.23 > warm.txt
clang -O3 -ffast-math -mcpu=native -DN=32 -DLEVELS=5 periodic.c -o small
python3 verify.py
python3 read.py grid.txt | grep replicas > scan.out
python3 read.py d0.txt d4.txt d8.txt d9.txt warm.txt > results.out
