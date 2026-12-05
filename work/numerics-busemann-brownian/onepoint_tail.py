"""One-point right tail at scale n^(1/3): Y = (T - median)/n^(1/3); numerical.
Columns of a record: 0 T, 1-4 T_clip, 5 W, 6 M, 7 top1, 8 top3, 9 top10, 10-13 path_exc, 14-17 tube_exc, 18-21 square_exc."""
import glob, json, re, sys
import numpy as np

def load(dirs):
    res = {}
    for D in dirs:
        for f in glob.glob(f"{D}/*_n*_c*.json"):
            law, n = re.match(r"(.+)_n(\d+)_c\d+\.json", f.split("/")[-1]).groups()
            js = json.load(open(f))
            nd, NP = js["nd"], js["NP"]
            raw = np.fromfile(f[:-5] + ".bin", dtype=np.uint8)
            rs = nd * 8 + NP * 4
            k = raw.size // rs
            rec = np.frombuffer(raw[: k * rs].reshape(k, rs)[:, : nd * 8].tobytes(), dtype=np.float64).reshape(k, nd)
            res.setdefault(law, {}).setdefault(int(n), []).append(rec)
    return {l: {n: np.concatenate(v) for n, v in b.items()} for l, b in res.items()}

if __name__ == "__main__":
    laws = sys.argv[1].split(",")
    R = load(sys.argv[2:])
    X = [6, 8, 10, 12, 16, 24, 32]
    print("P(Y > x) x 1e4 [count], Y = (T - median)/n^(1/3)")
    print(f"{'law':>10} {'n':>6} {'N':>6} " + " ".join(f"{'x=' + str(x):>12}" for x in X)
          + "   P(tube>c3)  P(path>c3)  ratio")
    for law in laws:
        if law not in R:
            continue
        for n in sorted(R[law]):
            r = R[law][n]
            T = r[:, 0]
            Y = (T - np.median(T)) / n ** (1 / 3)
            cells = []
            for x in X:
                c = int((Y > x).sum())
                cells.append(f"{1e4 * c / len(Y):7.2f}[{c:3d}]")
            pt, pp = (r[:, 17] >= 1).mean(), (r[:, 13] >= 1).mean()
            print(f"{law:>10} {n:6d} {len(Y):6d} " + " ".join(cells)
                  + f"   {pt:9.4f}  {pp:9.4f}  {pp / pt if pt else float('nan'):6.3f}")
        print()
