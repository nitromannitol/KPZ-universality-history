"""N7. From checks/ run python3 run_idle.py >idle.tsv, then python3 read_idle.py.
The executables are built here from the saved sources."""
import subprocess, concurrent.futures
for src in ("idle","ring"):
    subprocess.run(["cc","-O3","-std=c11",src+".c","-lm","-o","n7_"+src],check=True)
n,burn,every,rows=8192,32000,39,512
def run(item):
    mu,seed=item
    args=["./n7_ring",*map(str,[1,n,mu,burn,every,rows,seed])]
    with subprocess.Popen(args,stdout=subprocess.PIPE) as r:
        out=subprocess.run(["./n7_idle",str(n),str(mu),str(rows)],stdin=r.stdout,stdout=subprocess.PIPE,check=True)
        r.stdout.close()
        assert r.wait()==0
    return "\n".join(f"{mu} {seed} "+l for l in out.stdout.decode().splitlines())
print("mu seed m n I D N predD predN corr b",flush=True)
with concurrent.futures.ThreadPoolExecutor(2) as pool:
    for res in pool.map(run,[(mu,12745000+round(mu*1000)+j) for mu in (.80,.70,.62) for j in range(6)]):
        print(res,flush=True)

