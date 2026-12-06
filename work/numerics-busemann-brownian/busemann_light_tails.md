# Horizontal Busemann increments of planar LPP with light-tailed weights (numerical)

Status (2026-12-05): numerical, with one cited exact result and one heuristic. Not refereed. The heavy-tailed laws are treated in [kpz_threshold_numerics.md](kpz_threshold_numerics.md).

## The object

Let $\omega_x$, $x\in\mathbb Z^2$, be i.i.d. site weights, and let $G_{x,y}$ be the maximum weight of an up-right path from $x$ to $y$. In the diagonal direction, the Busemann function is $B(x,y):=\lim_n[G_{x,v_n}-G_{y,v_n}]$ along $v_n/|v_n|_1\to(1/2,1/2)$, where it exists. Let $I_j:=B((j,0),(j+1,0))$ be the horizontal increments, a stationary sequence in $j$. Let
$$
C(k):=\operatorname{Cov}(I_0,I_k),\qquad \sigma^2:=\sum_{k\in\mathbb Z}C(k),\qquad V(n):=\operatorname{Var}B((0,0),(n,0)) .
$$
A Brownian limit of $n\mapsto B((0,0),(n,0))$ with positive finite diffusivity needs $0<\sigma^2<\infty$, and then $V(n)\sim\sigma^2n$.

**Method.** `busemann_ring.c` runs the last-passage recursion on a periodic row $\mathbb Z_L$, one row of fresh weights per step. It keeps the total horizontal increment $L\mu$ fixed, and its header gives the recursion.
- The slope $\mu$ is tuned by `tune_mu.py` or `scan_one.py` so that the mean vertical increment equals $\mu$. For weights whose law is symmetric under $(x,y)\mapsto(y,x)$, this selects the diagonal.
- The stationary ring law stands in for the planar law conditioned on the sum of the $L$ increments. Ring covariances $R(k)$ are converted by $C(k)=R(k)+\sigma^2/L$. That conversion is exact for Exp(1) weights and assumed otherwise (`analyze.py`).
- The spectral density $S(q)$ at $q=2\pi m/L$, $m\geq1$, needs no conversion, and $\sigma^2=\lim_{q\to0}S(q)$.
- $Q(n):=V_L(n)L/(n(L-n))$ is the ring window variance with the bridge factor removed.
- The local Hurst exponent is $H(n):=(1-d\ln S/d\ln q)/2$ at $n=1/q$ (`heff_scan.py`, `uniform_fss.py`).
- Error bars are jackknife standard errors over time blocks and independent replicas (`ringlib.py`).

## Results

The following is observed numerically.

1. **Exp(1) control.** The ring statistics agree with i.i.d. exponential increments of mean $2$ conditioned on their sum (`check_exp.py`).
   - At $L=4096$ the $z$-scores of $R(k)$ for $0\leq k\leq L/2$ have mean $-0.01$, standard deviation $0.74$ and maximum absolute value $2.74$. At $L=1024$ these are $+0.04$, $1.13$ and $3.21$.
   - The skewness of the sum of 16 increments is $0.4973(4)$ at $L=4096$, against $0.4969$ exact, and $0.4869(4)$ at $L=1024$, against $0.4875$.
   - The mean vertical increment misses $\mu=2$ by $-0.0040(1)$ at $L=1024$ and $-0.0010(1)$ at $L=4096$, a finite-ring effect.
2. **Four light-tailed laws: negative correlations with a $k^{-2}$ tail.** For N(0,1), Exp(1)+N(0,1) and U[0,1] weights:
   - the increments are negatively correlated, with $C(k)/C(0)\approx A\,k^{-\gamma}$ and $\gamma=2$ within errors;
   - $\sigma^2$ is $0.49$ to $0.80$ times $\operatorname{Var}I_0$;
   - $H(n)$ is $1/2$ within errors at the largest windows.
3. **U[0,1] across ring sizes.** The diffusivity ratio is stable from $L=1024$ to $L=65536$, so the limit looks Brownian with diffusivity about $0.48\operatorname{Var}I_0$.
4. **Gaussian window sums, and adjacent windows decorrelate.** For every law:
   - $\sqrt n$ times the skewness and $n$ times the excess kurtosis of window sums stay roughly constant in $n$, as for sums of weakly dependent variables;
   - the correlation between adjacent windows tends to $0$.
5. **The ring agrees with an independent planar computation,** up to a lag-independent offset below $0.001\,C(0)$.
6. **Bernoulli weights.** For Bernoulli($p$) weights the correlations become more negative and the diffusivity ratio falls as $p$ increases toward the oriented site percolation threshold $p_c\approx0.7055$. It reaches $0.0101(2)$ at $p=0.7$.
7. **The sign of $C(1)$ follows the shape of the density.** Across 17 laws:
   - every log-concave density gives $C(1)<0$;
   - every log-convex density gives $C(1)>0$; all seven of these are decreasing densities on $(0,\infty)$;
   - Exp(1), which is both, gives $C(1)=0$.

## Where each part comes from

- **Exp(1).** For exponential weights the horizontal Busemann increments in every interior direction are i.i.d. exponential, with mean $m_0+\sigma\sqrt{\xi\cdot e_2/\xi\cdot e_1}$ [Georgiou, Rassoul-Agha and Seppäläinen, arXiv:1510.00859v2, Section 3.1, (3.9) and the sentence before it]. That mean is $2$ on the diagonal for Exp(1).
- **The Dirichlet law on the ring.** We expect, but do not prove, that the stationary ring law for Exp(1) is exactly i.i.d. exponential conditioned on the sum. Item 1 tests this.
- **Everything else** is numerical and new to this folder. We know of no proof of a Brownian Busemann limit for any law outside the exactly solvable cases, and no proof of the sign rule in item 7.

## Tables

**Item 2.** $L=4096$ with 4 replicas of $4\cdot10^6$ rows; $L=1024$ with 8 replicas of $10^7$ rows, 4 for Exp(1). The tail fit uses $k\geq8$.

| weights | $L$ | $\operatorname{Var}I_0$ | $\sigma^2/\operatorname{Var}I_0$ | $C(1)/C(0)$ | $\gamma$ | $A$ | $H$ at $n=L/8$ |
|---|---|---|---|---|---|---|---|
| Exp(1) | 4096 | 3.9982 | 0.998 | $+0.00003(3)$ | no tail | no tail | 0.499(4) |
| N(0,1) | 4096 | 2.8741 | 0.582 | $-0.1072$ | 2.00(9) | $-0.216(16)$ | 0.497(5) |
| N(0,1) | 1024 | 2.8716 | 0.586 | $-0.1073$ | 2.05(7) | $-0.209(12)$ | 0.492(1) |
| Exp(1)+N(0,1) | 4096 | 6.5502 | 0.797 | $-0.0565$ | 2.10(11) | $-0.094(8)$ | 0.504(3) |
| Exp(1)+N(0,1) | 1024 | 6.5420 | 0.787 | $-0.0567$ | 1.98(9) | $-0.106(8)$ | 0.496(1) |
| U[0,1] | 4096 | 0.2306 | 0.488 | $-0.1190$ | 2.07(8) | $-0.279(18)$ | 0.499(4) |
| U[0,1] | 1024 | 0.2305 | 0.489 | $-0.1191$ | 2.10(5) | $-0.276(11)$ | 0.487(1) |

$Q(n)/\sigma^2$ approaches $1$ from above. For example, for N(0,1) at $L=4096$ it is $1.154$, $1.052$, $1.015$ at $n=16,64,256$. A $k^{-2}$ tail gives a correction of order $(\log n)/n$.

**Item 3**, U[0,1] (`uniform_fss.py`, figures fss1 to fss4):

| $L$ | replicas $\times$ rows | $\sigma^2/\operatorname{Var}I_0$ | $\gamma$ | $A$ | $H(n)$ |
|---|---|---|---|---|---|
| 1024 | $8\times10^7$ total | 0.4890(8) | 2.05(3) | $-0.288(7)$ | 0.495 at $n=256$ |
| 4096 | $4\times4\cdot10^6$ | 0.488(6) | 2.06(6) | $-0.283(14)$ | 0.500 at $n=1024$ |
| 16384 | $8\times1.2\cdot10^7$ | 0.4821(14) | 1.98(1) | $-0.304(3)$ | 0.44, 0.47, 0.49, 0.50, 0.50, 0.50, 0.50 at $n=16,\dots,4096$ |

- At $L=65536$ the normalized spectrum has a plateau at about $0.48$. Its gain per octave is $0\pm0.003$ for $n$ from $230$ to $5000$ ([kpz_threshold_numerics.md](kpz_threshold_numerics.md), Section 6).
- At $L=16384$, flat and rough starting rows still differ at the longest windows: $Q(8192)/\operatorname{Var}I_0$ is $0.520$ from flat starts and $0.476$ from rough starts. Windows above about $L/4$ are not fully relaxed.
- A planar point-to-line computation at $T=16384$ gives $C(1)/C(0)=-0.1193$, against $-0.1191$ on the ring.

**Item 4**, $L=4096$; the errors in parentheses are one standard error:

| weights | $\sqrt n\,$skew, $n=16$, $61$ | $n\,$kurt, $n=16$, $61$ | adjacent-window correlation, $n=16$, $61$, $568$ |
|---|---|---|---|
| Exp(1) | 1.989, 1.963 | 5.93, 5.78 | $+0.0001$, $+0.0005$, $-0.002(6)$ |
| N(0,1) | 1.390, 1.492 | 3.93, 4.54 | $-0.054$, $-0.023$, $-0.003(7)$ |
| Exp(1)+N(0,1) | 1.693, 1.728 | 4.93, 5.13 | $-0.022$, $-0.007$, $+0.006(6)$ |
| U[0,1] | 1.188, 1.324 | 3.24, 4.15 | $-0.080$, $-0.035$, $0.000(7)$ |

The increments themselves are skewed even for Gaussian weights. Window sums approach the Gaussian at the rate of a central limit theorem.

**Item 5**, `planar_p2l.c`: point-to-line on a triangle with $T=8192$, distance to the line at least $4096$, 500 samples.

| weights | | $C(k)/C(0)$, $k=1$ | $k=2$ | $k=4$ | $k=8$ | $k=16$ |
|---|---|---|---|---|---|---|
| Exp(1) | planar | $-0.00097$ | $-0.00094$ | $-0.00097$ | $-0.00094$ | $-0.00089$ |
| Exp(1) | ring | $+0.00003$ | $+0.00001$ | $-0.00001$ | $+0.00001$ | $+0.00002$ |
| N(0,1) | planar | $-0.10778$ | $-0.03257$ | $-0.01082$ | $-0.00368$ | $-0.00141$ |
| N(0,1) | ring | $-0.10714$ | $-0.03204$ | $-0.01026$ | $-0.00313$ | $-0.00087$ |

The planar values are lower by $0.0005$ to $0.0010$ at every lag, with errors of about $0.00006$. This offset is not explained here.

**Item 6**, Bernoulli($p$) $+\,\varepsilon\,$U[0,1] at $L=1024$ (`scan_analyze.py`, fig7):

| $p$ | 0.05 | 0.1 | 0.2 | 0.3 | 0.4 | 0.5 | 0.6 | 0.65 | 0.68 | 0.7 |
|---|---|---|---|---|---|---|---|---|---|---|
| $\sigma^2/\operatorname{Var}I_0$, $\varepsilon=0$ | 0.895 | 0.807 | 0.702 | 0.589 | 0.487 | 0.357 | 0.201 | 0.111 | 0.051 | 0.0101 |
| $C(1)/C(0)$, $\varepsilon=0$ | $-0.009$ | $-0.019$ | $-0.044$ | $-0.072$ | $-0.104$ | $-0.145$ | $-0.199$ | $-0.233$ | $-0.258$ | $-0.277$ |
| $\sigma^2/\operatorname{Var}I_0$, $\varepsilon=0.1$ | 0.964 | 0.850 | 0.728 | 0.607 | 0.494 | 0.367 | 0.213 | 0.122 | 0.066 | 0.033 |

- With $\varepsilon=0.1$, $C(1)/C(0)$ is $+0.007$ at $p=0.05$; Bernoulli plus a uniform is neither log-concave nor log-convex.
- [codex-universality/REPORT.md](codex-universality/REPORT.md), Section B, extends this scan to $p_c$ on larger rings.
  - The diffusivity ratio falls roughly like $p_c-p$.
  - At $p_c$ the window variance grows like $\log n$ over the measured range.
  - Above $p_c$ the variance is bounded, as the flat-edge theorem predicts.

**Item 7**, $C(1)/C(0)$ at $L=1024$, errors at most $0.0001$ (`laws_figure.py`, fig8):

| density | laws and $C(1)/C(0)$ |
|---|---|
| log-concave | U[0,1] $-0.119$; N(0,1) $-0.107$; Exp(1)+N(0,1) $-0.057$; Gamma(4) $-0.041$; Gamma(2) $-0.021$ |
| both | Exp(1) $0.000$ |
| log-convex | hyperexponential $+0.018$; Gamma(1/2) $+0.019$; Pareto(10) $+0.020$; Gamma(1/4) $+0.033$; Pareto(6) $+0.036$; Pareto(4.5) $+0.050$; Weibull(1/2) $+0.052$ |
| neither | Bernoulli(0.2) $-0.044$; Bernoulli(0.5) $-0.145$; Bernoulli(0.7) $-0.277$; lognormal(1) $+0.055$ |

- Here Weibull(1/2) is $E^2$ with $E\sim$ Exp(1), and the hyperexponential is an equal mixture of exponentials with means $1/2$ and $3/2$.
- In the Gamma($k$) family the sign changes at $k=1$, where the increments are independent.
- The rule needs the unbounded support. The law of $1-U^k$, $U\sim$ U[0,1], has density $k^{-1}(1-w)^{1/k-1}$ on $(0,1)$, which is log-convex and increases to the top of the support. At $L=4096$ on the diagonal, `busemann_ring powtop2` gives $C(1)/C(0)=-0.1971(1)$ and `powtop10` gives $-0.4263$, with $\sigma_B^2/\operatorname{Var}I_0$ near $0.3$ and $0.0015$. These agree with the rings of the agent in `neon-open-questions/` (Section 1.3 of its report).
- The right panel of fig8 shows that the heavy-tailed laws Pareto(6), Pareto(10) and Weibull(1/2) level off at $\sigma^2/\operatorname{Var}I_0$ of about $1.54$, $1.21$ and $1.67$. Pareto(4.5) does not level off.

## A heuristic for the $k^{-2}$ tail

**Heuristic.** The increments at $0$ and at $k$ share randomness only through regions that both pairs of adjacent geodesics reach before coalescing. Two geodesics from adjacent points stay apart to distance $r$ with probability about $r^{-2/3}$. For the two pairs to interact, both must stay apart until they are a transversal distance $k$ apart, which takes a longitudinal distance $k^{3/2}$. That has probability about $(k^{3/2})^{-2/3}=k^{-1}$ for each pair, giving $k^{-2}$ in total. In Exp(1) the increments are independent, so this contribution must cancel exactly there. The heuristic gives neither the sign nor the amplitude.

## What remains

- **A proof that $0<\sigma^2<\infty$** for any law outside the exactly solvable cases, which would be the Brownian Busemann limit.
- **A mechanism for the sign rule** in item 7.
- **The lag-independent offset** between the planar and ring covariances in item 5.
- **Whether $\sigma^2$ can vanish for a law with a density.** For Bernoulli weights it appears to vanish at $p_c$; [codex-universality/REPORT.md](codex-universality/REPORT.md), Section B, has a construction with an atom of mass exactly $p_c$ at the top. An independent referee accepted that construction after minor repairs ([checks/2026-12-05-numerics-pc-construction-referee.md](../../checks/2026-12-05-numerics-pc-construction-referee.md)).

## Reproduction

- **Ring runs.** `make_jobs.py RING_BIN PLANAR_BIN DATADIR > jobs.txt`, then `run_jobs.py jobs.txt P LOG`. Seeds are in the job lists.
- **Analysis.**
  - `analyze.py data figures` (figures 1 to 6, `data/summary.json`)
  - `check_exp.py 'data/exp_L1024_r*'`
  - `uniform_fss.py data figures` (fss1 to fss4, `data/fss_unif.json`)
  - `scan_analyze.py data/scan` and `scan_figure.py data figures` (fig7)
  - `laws_figure.py data figures` (fig8)
- Rerunning `analyze.py` and `laws_figure.py` on 2026-12-05 reproduced `data/summary.json` and `figures/fig8_laws.png` byte for byte.
