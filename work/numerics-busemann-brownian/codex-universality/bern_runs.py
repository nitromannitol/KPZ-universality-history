"""Independent fixed-slope Bernoulli ring runs, one process at a time."""
import sys
from ring_runs import run

SETTINGS = [("0.7", .99978173828125), ("0.7025", .999925), ("0.7045", .99999),
            ("0.70548522", 1.), ("0.72", 1.), ("0.7", 1.), ("0.7045", 1.)]

def main(stage):
    if stage == "pilot":
        run("pilot/berntiming", "bern0.7", .99978173828125, 2048, 2048, 8192,
            731999, "integer", binary="bern_ring")
    elif stage == "main":
        for rep in range(4):
            for i, (p, slope) in enumerate(SETTINGS):
                tag = f"bern{p}" + ("_one" if i >= 5 else "")
                run(f"rings/{tag}_L8192_r{rep}", "bern" + p, slope, 8192, 65536, 262144,
                    731000 + 10*i + rep, "integer" if rep % 2 else "flat", binary="bern_ring")
    else:
        raise ValueError(stage)

if __name__ == "__main__":
    main(sys.argv[1])
