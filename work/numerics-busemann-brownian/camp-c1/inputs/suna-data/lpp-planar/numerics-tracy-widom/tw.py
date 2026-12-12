"""Tracy-Widom GUE distribution F_2(s) = det(I - K_Ai) on L^2(s, inf),
computed by Bornemann's Nystrom/Gauss-Legendre method
(F. Bornemann, Math. Comp. 79 (2010) 871-915), with the map
x = s + 10 tan(pi (t+1)/4), t in (-1,1)."""
import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.special import airy
from scipy.interpolate import CubicSpline

def F2(s, m=80):
    t, w = leggauss(m)
    x = s + 10.0 * np.tan(np.pi * (t + 1) / 4)
    w = w * 10.0 * (np.pi / 4) / np.cos(np.pi * (t + 1) / 4) ** 2
    ai, aip, _, _ = airy(x)
    X, Y = np.meshgrid(x, x, indexing="ij")
    with np.errstate(divide="ignore", invalid="ignore"):
        K = (np.outer(ai, aip) - np.outer(aip, ai)) / (X - Y)
    K[np.diag_indices(m)] = aip ** 2 - x * ai ** 2
    sw = np.sqrt(w)
    return np.linalg.det(np.eye(m) - sw[:, None] * K * sw[None, :])

class TW2:
    """Tabulated F_2 on [lo, hi]; cdf/pdf via cubic spline."""
    def __init__(self, lo=-10.0, hi=7.0, step=0.005):
        self.s = np.arange(lo, hi + step / 2, step)
        self.F = np.array([F2(v) for v in self.s])
        self.spl = CubicSpline(self.s, self.F)
        self.lo, self.hi = lo, hi
    def cdf(self, x):
        x = np.asarray(x, float)
        return np.clip(np.where(x < self.lo, 0.0, np.where(x > self.hi, 1.0, self.spl(np.clip(x, self.lo, self.hi)))), 0, 1)
    def pdf(self, x):
        x = np.asarray(x, float)
        return np.where((x < self.lo) | (x > self.hi), 0.0, self.spl(np.clip(x, self.lo, self.hi), 1))
    def moments(self):
        s = np.linspace(self.lo, self.hi, 200001); f = self.pdf(s)
        mu = np.trapz(s * f, s); c = s - mu
        v = np.trapz(c ** 2 * f, s)
        return dict(mean=mu, var=v, skew=np.trapz(c ** 3 * f, s) / v ** 1.5,
                    exkurt=np.trapz(c ** 4 * f, s) / v ** 2 - 3)

# Standard TW-GUE moments to 10 digits; `python3 tw.py` recomputes them from
# the quadrature above and agrees to ~1e-10.
REF = dict(mean=-1.7710868074, var=0.8131947928, skew=0.2240842036, exkurt=0.0934480876)

if __name__ == "__main__":
    tw = TW2()
    print("F2(-2) =", F2(-2.0), " F2(0) =", F2(0.0))
    print("convergence in m at s=-3:", [F2(-3.0, m) for m in (40, 60, 80, 120)])
    mom = tw.moments()
    for k in REF:
        print(f"{k:7s} computed {mom[k]: .10f}  reference {REF[k]: .10f}  diff {mom[k]-REF[k]: .2e}")
