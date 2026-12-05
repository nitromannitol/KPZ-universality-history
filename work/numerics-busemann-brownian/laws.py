"""Tails and means of the weight laws used in the point-to-point runs (exact, no fitting).

Names as in p2p_jobs.py and ptail_jobs.py: exp, unif, gauss, pareto<a> (P(w > s) = s^-a for s > 1),
lognorm<sigma> (exp of N(0, sigma^2)), plog<gamma> and ptail<a> (Exp(1) bulk below u = ln 50, tail
0.02 (s/u)^-5 (1 + ln(s/u))^-gamma, respectively 0.02 (s/u)^-a, above u).
"""
import math

from scipy.integrate import quad
from scipy.stats import norm

U = math.log(50.0)


def tail(law, s):
    """P(w > s)."""
    s = float(s)
    if law == "exp":
        return math.exp(-s) if s > 0 else 1.0
    if law == "unif":
        return max(0.0, min(1.0, 1 - s))
    if law == "gauss":
        return norm.sf(s)
    if law.startswith("pareto"):
        return s ** -float(law[6:]) if s > 1 else 1.0
    if law.startswith("lognorm"):
        return norm.sf(math.log(s) / float(law[7:])) if s > 0 else 1.0
    if law.startswith("plog"):
        g = float(law[4:])
        return math.exp(-s) if s < U else 0.02 * (s / U) ** -5 * (1 + math.log(s / U)) ** -g
    if law.startswith("ptail"):
        return math.exp(-s) if s < U else 0.02 * (s / U) ** -float(law[5:])
    raise ValueError(law)


def mean(law):
    """E w."""
    if law == "exp":
        return 1.0
    if law == "unif":
        return 0.5
    if law == "gauss":
        return 0.0
    if law.startswith("pareto"):
        a = float(law[6:])
        return a / (a - 1)
    if law.startswith("lognorm"):
        return math.exp(float(law[7:]) ** 2 / 2)
    if law.startswith(("plog", "ptail")):
        return excess(law, 0.0)
    raise ValueError(law)


def excess(law, c):
    """E (w - c)_+ = integral of P(w > s) over s > c.

    For c >= 1 it is computed as c P(w > c) times the integral over x > 0 of e^x P(w > c e^x) / P(w > c),
    an integrand equal to 1 at x = 0, so that the quadrature has relative accuracy even when P(w > c) is tiny;
    the range x > 600 is dropped (it contributes less than e^(-600 (alpha - 1)) relative to the rest).
    """
    c = float(c)
    if c < 1.0:
        lo = max(c, -40.0)
        return quad(lambda s: tail(law, s), lo, 1.0, limit=400, epsabs=0, epsrel=1e-11)[0] + excess(law, 1.0)
    f0 = tail(law, c)
    if f0 == 0.0:
        return 0.0
    g = lambda x: math.exp(x) * tail(law, c * math.exp(x)) / f0
    cuts = [0.0] + ([math.log(U / c)] if U > c else [])
    tot = sum(quad(g, a, b, limit=400, epsabs=0, epsrel=1e-11)[0] for a, b in zip(cuts, cuts[1:]))
    for a, b in ((cuts[-1], cuts[-1] + 40.0), (cuts[-1] + 40.0, 600.0)):  # e^600 is near the float limit
        tot += quad(g, a, b, limit=400, epsabs=0, epsrel=1e-11)[0]
    return c * f0 * tot
