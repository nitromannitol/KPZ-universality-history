#!/bin/bash
# Regenerate the tables and PNGs. With "all", first regenerate the simulated data.
set -eu
cd "$(dirname "$0")"
mkdir -p .build/tmp .build/cache .build/mpl data/pilot data/rings data/point data/bern_large figures
export TMPDIR="$PWD/.build/tmp" CLANG_MODULE_CACHE_PATH="$PWD/.build/cache"
export MPLCONFIGDIR="$PWD/.build/mpl" XDG_CACHE_HOME="$PWD/.build/cache"
export VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
py=/usr/bin/python3
case "${1:-figures}" in
    all)
        cc -O3 -march=native busemann_ring.c -framework Accelerate -o .build/ring
        cp .build/ring .build/bern_ring
        cc -O3 -march=native point.c -o .build/point
        cc -O3 -march=native verify_sampler.c -o .build/verify_sampler
        .build/verify_sampler > data/pilot/sampler.txt
        for law in plog0 ptail5; do
            .build/ring "$law" 0 256 2 1024 2048 8 32 flat 0 902677 "data/pilot/alias_$law"
        done
        cmp data/pilot/alias_plog0_R.bin data/pilot/alias_ptail5_R.bin
        cmp data/pilot/alias_plog0_mom.bin data/pilot/alias_ptail5_mom.bin
        "$py" -B ring_runs.py pilot > data/pilot/timing.txt
        "$py" -B point_runs.py pilot > data/pilot/point_timing.txt
        "$py" -B bern_runs.py pilot > data/pilot/bern_timing.txt
        "$py" -B ring_runs.py tune > data/pilot/tuning.txt
        "$py" -B ring_runs.py main > data/ring_main_times.txt
        "$py" -B ring_runs.py deep > data/ring_deep_times.txt
        "$py" -B refine.py > data/refine_times.txt
        "$py" -B bern_runs.py main > data/bern_times.txt
        "$py" -B bern_large.py > data/bern_large_times.txt
        "$py" -B point_runs.py main > data/point_times.txt
        "$py" -B paired_runs.py pilot > data/pilot/paired_timing.txt
        "$py" -B paired_runs.py main > data/paired_times.txt
        ;;
    figures) ;;
    *) exit 2 ;;
esac
"$py" -B analyze.py --report
"$py" -B geometry.py
"$py" -B verify_analysis.py
