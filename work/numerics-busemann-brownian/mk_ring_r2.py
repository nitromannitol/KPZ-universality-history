"""Round 2 Busemann ring jobs (work-comp): L = 65536, Tburn 5e6, Trun 1.5e7, NB 12, severy 16.
Even replicas start flat, odd replicas start i.i.d. with variance v0 = 3 Var(I) (Var(I) from earlier runs),
so equilibration is approached from both sides. Pareto(5.5) is tuned first (scan_one.py at L = 1024).
Usage: python3 mk_ring_r2.py > ring_r2_jobs.txt"""
H = "/home/bourabbe/lpp-busemann"
BIN, OUT = f"{H}/src/br_heavy", f"{H}/r2"
L, TB, TR, NB, SE = 65536, 5_000_000, 15_000_000, 12, 16
laws = [  # (model, eps, mu or None, Var I estimate, replicas)
    ("lognorm", "1.0", 4.014346008300781, 29.84, 10),
    ("lognorm", "0.8", 2.745645278930664, 8.50, 4),
    ("pareto6", "0", 1.4576078491210938, None, 4),
    ("pareto5.5", "0", None, None, 4),
    ("pareto4.5", "0", 1.6999703979492187, 0.8747, 2),
]
VARI = {"pareto6": 0.30, "pareto5.5": 0.40}   # rough-start variance scale only; not a measured value
print(f"cd {H}/src && python3 scan_one.py {BIN} {OUT} pareto5.5 0 1.25 4 95500 14")
for li, (m, e, mu, vi, nr) in enumerate(laws):
    vi = vi if vi is not None else VARI[m]
    for r in range(nr):
        seed = 65_536_000 + 1000 * li + r
        init, v0 = ("flat", 0) if r % 2 == 0 else ("iid", round(3 * vi, 4))
        pre = f"{OUT}/L{L}_{m}_e{e}_r{r}"
        if mu is None:
            tj = f"{OUT}/{m}_e{e}_tune.json"
            getmu = f"python3 -c \\\"import json; print(repr(json.load(open('{tj}'))['mu_diag']))\\\""
            print(f"bash -c \"until [ -s {tj} ]; do sleep 30; done; sleep 5; {BIN} {m} {e} {L} $({getmu}) {TB} {TR} {NB} {SE} {init} {v0} {seed} {pre}\"")
        else:
            print(f"{BIN} {m} {e} {L} {mu!r} {TB} {TR} {NB} {SE} {init} {v0} {seed} {pre}")
