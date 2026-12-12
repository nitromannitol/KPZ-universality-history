#!/bin/bash
# wait for round-2 planar jobs, then analyze all sizes (results in ~/lpp-planar/analysis_r2.txt, figures/fig9_p2p.png)
cd ~/lpp-planar
until grep -q ALLDONE p2p_r2.log 2>/dev/null; do sleep 120; done
python3 numerics-busemann-brownian/p2p_analyze.py data figures > analysis_r2.txt 2>&1
echo POSTDONE >> analysis_r2.txt
