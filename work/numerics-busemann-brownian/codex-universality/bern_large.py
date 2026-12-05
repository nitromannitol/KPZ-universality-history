"""Held-out ring-size check for the Bernoulli variance growth."""
from ring_runs import run

if __name__ == "__main__":
    for rep in range(4):
        for idx, (law, mu) in enumerate((("bern0.70548522",1.),("bern0.7045",.99999))):
            run(f"bern_large/{law}_L16384_r{rep}",law,mu,16384,131072,393216,
                761000+10*idx+rep,"integer" if rep%2 else "flat",binary="bern_ring")
