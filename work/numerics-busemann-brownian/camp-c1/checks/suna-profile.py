"""Read-only Suna endpoint-profile diagnostic. Standard library, raw data in RAM only.

Run from the C1 root. stdin to ssh is closed and the remote command uses only
cd and cat for the specified files under ~/lpp-planar. Results are aggregate
estimates for whole simulated samples, with approximate standard errors.
"""
from pathlib import Path
import csv
import hashlib
import json
import math
import re
import struct
import subprocess

root = Path('inputs/suna-data/lpp-planar/data')
out = Path('checks/suna-profile')
out.mkdir(exist_ok=True)
summary = json.loads((root/'p2p_summary.json').read_text())
ssh = ['ssh', '-T', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=15',
       '-o', 'StrictHostKeyChecking=yes', '-o', 'UpdateHostKeys=no',
       '-o', 'ControlMaster=no', '-o', 'ControlPath=none', '-o', 'ForwardAgent=no',
       '-o', 'ClearAllForwardings=yes', 'suna']

def sample_mean(x):
    return math.fsum(x) / len(x)

def variance(x):
    a = sample_mean(x)
    return math.fsum((t-a)**2 for t in x)/len(x)

def interval_estimate(x):
    return sample_mean(x), math.sqrt(variance(x)/(len(x)-1))

def read_exact(stream, size):
    chunk = stream.read(size)
    if len(chunk) != size:
        raise ValueError(("partial byte count", len(chunk), size))
    return chunk

def diagnostics(law, n, files, stream, manifest):
    previous = None
    profiles = []
    times = []
    seeds = set()
    for p in files:
        text = p.read_bytes()
        if read_exact(stream, len(text)) != text:
            raise ValueError(("metadata mismatch", p))
        js = json.loads(text)
        assert (law, n) == (js["model"], js["n"])
        assert js["seed"] not in seeds
        seeds.add(js["seed"])
        assert js["max_trace_relerr"] < 1e-9
        nd, cols, stride, half_width = (js[f] for f in ("nd", "NP", "stride", "J"))
        assert nd == 6+4*js["K"] and cols == 2*(half_width//stride)+1
        info = (nd, cols, stride, half_width)
        if previous is not None:
            assert previous == info
        previous = info
        record = struct.Struct('<%dd%df' % (nd, cols))
        buf = read_exact(stream, record.size*js["nsamp"])
        digest = hashlib.sha256(buf).hexdigest()
        manifest.write("%s  %s\n" % (digest, 'data/'+p.with_suffix('.bin').name))
        for row in record.iter_unpack(buf):
            times.append(row[0])
            assert row[nd+cols//2] == 0.
            profiles.append(row[nd:])
        del buf
    N = len(times)
    S = summary[law][str(n)]
    assert N == S['N']
    assert math.isclose(sample_mean(times), S['mean'], rel_tol=1e-10)
    assert math.isclose(math.sqrt(variance(times)), S['sd'], rel_tol=1e-10)
    offset = round(n**(2/3))
    m = cols//2
    i = min(range(cols), key=lambda i:abs((i-m)*stride-offset))
    j = min(range(cols), key=lambda i:abs((i-m)*stride+offset))
    prof = (variance([r[i] for r in profiles])+variance([r[j] for r in profiles]))/(2*n**(2/3))
    # The supplied analyzer computes this particular statistic in float32.
    assert math.isclose(prof, S['prof_var'], rel_tol=5e-5), (prof, S['prof_var'])
    centers = [i for i in range(cols) if abs((i-m)*stride) <= n**(2/3)/4]
    for half in [1,2,4,8,16]:
        k = stride*half
        assert all(half<=c<cols-half for c in centers)
        # Compute one influence per whole independent profile, averaging over
        # correlated locations within it. Remove means separately at each site.
        v, c = [0.]*N, [0.]*N
        for a in centers:
            l = [r[a]-r[a-half] for r in profiles]
            rgt = [r[a+half]-r[a] for r in profiles]
            b1, b2 = sample_mean(l), sample_mean(rgt)
            for h, (x,y) in enumerate(zip(l,rgt)):
                x -= b1
                y -= b2
                v[h] += (x*x+y*y)/2
                c[h] += x*y
        coeff = N/(N-1)/(k*len(centers))
        v = [coeff*x for x in v]
        c = [coeff*x for x in c]
        v0, vse = interval_estimate(v)
        c0, cse = interval_estimate(c)
        rho = c0/v0
        _, rse = interval_estimate([(b-rho*a)/v0 for a,b in zip(v,c)])
        yield [law,n,N,cols,stride,len(centers),half,k,k/n**(2/3),v0,vse,c0,cse,rho,rse,prof]
    print(law, n, N, 'verified', flush=True)

groups = []
paths = []
for law in ['unif','exp']:
    for n in sorted(map(int,summary[law])):
        files = sorted(root.glob('%s_n%d_c*.json' % (law,n)))
        assert files
        groups.append((law,n,files))
        for p in files:
            assert re.fullmatch(r'(?:exp|unif)_n[0-9]+_c[0-9]+\.json',p.name)
            paths.extend(('data/'+p.name,'data/'+p.with_suffix('.bin').name))
remote = 'cd ~/lpp-planar && cat '+' '.join(paths)
lines = []
with subprocess.Popen(ssh+[remote], stdin=subprocess.DEVNULL, stdout=subprocess.PIPE) as proc:
    with (out/'raw.sha256.partial').open('w') as manifest:
        for law,n,files in groups:
            lines.extend(diagnostics(law,n,files,proc.stdout,manifest))
        assert proc.stdout.read(1) == b''
        assert proc.wait()==0
(out/'raw.sha256.partial').replace(out/'raw.sha256')
with (out/'profiles.csv').open('w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow('law n samp columns stride centers units k k_scaled V_per_k se_V C_per_k se_C C_over_V se_ratio prof_var'.split())
    writer.writerows(lines)
