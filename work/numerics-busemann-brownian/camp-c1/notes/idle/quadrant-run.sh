#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -std=c++17 -O3 -march=native quadrant.cpp -o quadrant
for f in 0 1; do
 for i in {1..8}; do
  nice -n 14 ./quadrant $((i*1076741+f*872357+973)) "$f" > "p5-$f-$i.txt"
 done
done
python3 quadrant-read.py >p5.out
