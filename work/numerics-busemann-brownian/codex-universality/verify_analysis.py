"""Check the seven-environment marginal gain by summing cosines in lag space."""
import json
import os
from pathlib import Path

for key in ("VECLIB_MAXIMUM_THREADS", "OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[key] = "1"
import numpy as np

ROOT = Path(__file__).resolve().parent
LENGTH = 32768


def covariance(prefix):
    metadata = json.loads(Path(str(prefix) + "_meta.json").read_text())
    blocks = np.fromfile(str(prefix) + "_R.bin").reshape(metadata["NB"], LENGTH // 2 + 1)
    count = np.fromfile(str(prefix) + "_J.bin").reshape(metadata["NB"], 4)[:, 0].sum()
    return blocks.sum(axis=0) / count


def band_weights(lower):
    modes = [m for m in range(1, LENGTH // 2) if lower <= LENGTH / m < 2 * lower]
    lags = np.arange(LENGTH // 2 + 1)
    weights = sum(np.cos(2 * np.pi * m * lags / LENGTH) for m in modes) / len(modes)
    weights[1:-1] *= 2
    return weights


def main():
    units = [covariance(ROOT / f"data/rings/ptail5_L32768_r{r}") for r in range(4)]
    for pair in range(3):
        starts = [covariance(ROOT / f"data/paired/ptail5_L32768_pair{pair}_{init}")
                  for init in ("flat", "iid")]
        units.append((starts[0] + starts[1]) / 2)
    contrast = (band_weights(4096) - band_weights(512)) / 3
    def gain(group):
        pooled = np.mean(group, axis=0)
        return np.dot(contrast, pooled) / pooled[0]
    estimate = gain(units)
    deleted = np.array([gain(units[:i] + units[i+1:]) for i in range(len(units))])
    error = np.sqrt((len(units)-1) * np.mean((deleted-deleted.mean())**2))
    expected = json.loads((ROOT / "data/estimates.json").read_text())
    reference = expected["paired"]["seven_environments"]["Dlarge"]
    difference = max(abs(estimate-reference[0]), abs(error-reference[1]))
    print(f"Direct covariance sum gives {estimate:.8f} ± {error:.8f}. Largest FFT difference {difference:.3g}")
    if difference > 1.e-9:
        raise ValueError("marginal gain or independent-environment error disagrees with the FFT analysis")


if __name__ == "__main__":
    main()
