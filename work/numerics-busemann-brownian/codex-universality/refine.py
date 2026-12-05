"""Retune around the main grid and extend only the marginal law to L=32768."""
from concurrent.futures import ThreadPoolExecutor
import json
import struct
import sys
import time
from ring_runs import ROOT, SLOPES, ROUGH, run

def slopes():
    corrected = {}
    original = json.loads((ROOT/"data/slopes.json").read_text())
    for law in SLOPES:
        if law == "exp": continue
        files = sorted((ROOT/"data/rings").glob(f"{law}_L8192_r*_J.bin"))
        assert len(files) == 6
        c = sj = 0.
        for path in files:
            for row in struct.iter_unpack("=4d",path.read_bytes()):
                c += row[0]; sj += row[1]
        corrected[law] = .5*(original[law]+sj/c)
    (ROOT/"data/refined_slopes.json").write_text(json.dumps(corrected,indent=2)+"\n")
    return corrected

def simulate(job):
    law, slope, length, rep = job
    large = length == 32768
    burn,rows = (786432,1572864) if large else (131072,393216)
    tag = law if large else law+"_tuned"
    run(f"rings/{tag}_L{length}_r{rep}", law,slope,length,burn,rows,
        80000000 + length*100 + list(SLOPES).index(law)*10 + rep,
        "iid" if rep % 2 else "flat", ROUGH[law]*2,32)

if __name__ == "__main__":
    corrected=slopes()
    jobs=[("ptail5",corrected["ptail5"],32768,rep) for rep in range(4)]
    jobs += [(law,mu,8192,rep) for rep in range(4) for law,mu in corrected.items()]
    # In a live run, share six workers with the earlier L=16384 grid as it drains.
    with ThreadPoolExecutor(max_workers=6) as pool:
        running=[]
        while jobs or running:
            for task in running[:]:
                if task.done():
                    task.result()
                    running.remove(task)
            other=0
            if "--share-deep" in sys.argv:
                completed=len(list((ROOT/"data/rings").glob("*_L16384_r*_meta.json")))
                other=min(6,18-completed)
            while jobs and len(running)+other<6:
                running.append(pool.submit(simulate,jobs.pop(0)))
            if jobs or running:
                time.sleep(2)
