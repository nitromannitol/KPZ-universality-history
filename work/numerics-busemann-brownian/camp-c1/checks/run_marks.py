"""Run after compiling marks.c, from checks/. Writes marks.tsv."""
import subprocess,concurrent.futures
def one(item):
    law,seed=item
    return subprocess.check_output(['./marks',str(law),'96',str(seed)])
with open('marks.tsv','wb') as f,concurrent.futures.ThreadPoolExecutor(3) as pool:
    for s in pool.map(one,[(i%2,26121181+i) for i in range(12)]):
        f.write(s)
        f.flush()

