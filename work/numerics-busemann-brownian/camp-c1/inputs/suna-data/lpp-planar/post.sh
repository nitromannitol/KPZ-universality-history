#!/bin/bash
# wait for the planar queue, then analyze on suna (results in ~/lpp-planar/analysis.txt and figures/)
cd ~/lpp-planar
until grep -q ALLDONE p2p.log 2>/dev/null; do sleep 120; done
python3 numerics-busemann-brownian/p2p_analyze.py data figures > analysis.txt 2>&1
echo POSTDONE >> analysis.txt
