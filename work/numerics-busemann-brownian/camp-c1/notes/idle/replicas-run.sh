#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -std=c++17 -O3 -march=native replicas.cpp -o replicas
for i in {1..6}; do
 nice -n 14 ./replicas $((i*998167+671)) > "p4-$i.tsv"
done
python3 replicas-read.py >p4.out
