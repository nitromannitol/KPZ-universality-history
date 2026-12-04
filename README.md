# Last Passage Percolation Beyond the Integrable Class

> **Current status (2026-11-19 08:02 EST): PAUSED & SAVED at Ahmed's request.** Zero agents or background tasks are running, and all work is committed and pushed to `nitromannitol/LPP`. Track 1B (`R1`–`R4`, `RO-6`–`RO-7`) is **`REFEREED`**. Tracks 1A (`R5`–`R8`), 2 (`R9`–`R12`), and 3 (`R13`–`R15`) have complete Round 1 author proofs saved on disk as **`CLAIMED` (unrefereed)**. See [notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md) for the candid mathematical triage, pre-referee audit checklist, and resume options.

Private working repository of Ahmed Bou-Rabee and agents on **quantitative** theorems for planar directed last-passage percolation (LPP) on $\mathbb Z^2$ **outside the integrable class** that go **strictly beyond** what can currently be proved for undirected FPP—including the recent results in `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman`.

## Primary Testbeds on $\mathbb Z^2$

- **Perturbed Exponential LPP:** $\omega_v^\varepsilon := \omega_v^0 + \varepsilon V_v$, with $\omega_v^0 \sim \mathrm{Exp}(1)$ i.i.d. and independent bounded or Gaussian perturbations $V_v$.
- **Gaussian LPP:** $\omega_v \sim \mathcal N(0,1)$ i.i.d. vertex weights.

## Navigation

- [RESULTS.md](RESULTS.md) — Registry of proved, conditional, and claimed results with referee status.
- [RULED-OUT.md](RULED-OUT.md) — Proved obstructions, controls, and dead ends with exact scopes.
- [PROGRESS.md](PROGRESS.md) — Chronological log of parallel tracks, audits, and commits.
- [AGENTS.md](AGENTS.md) & [writing-style.md](writing-style.md) — Operating rules, baseline to beat, and mathematical writing conventions.
- [notes/2026-11-18-scoping-lpp-vs-fpp.md](notes/2026-11-18-scoping-lpp-vs-fpp.md) — Detailed baseline comparison against `FPP-variance` and `ahlberg-hoffman`.
- [notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md) — Candid Round 1 mathematical triage, pre-referee audit notes, and Round 2 resume options.
- [work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md) — Numerical check that exponential LPP converges to Tracy–Widom GUE at the proved $n^{-2/3}$ rate, and that the shape of exponential FPP fluctuations drifts toward $-\mathrm{TW}_{\mathrm{GUE}}$.

## Active Parallel Tracks

1. **Track 1A (`work/track-1a-curvature/`):** Quantitative curvature (`(Curv)` / interval quadratic contact / $C^{1,1}$ upper bound $\sup_k \mathbb E[Z_{N,k}] \le C/N$) and unconditional $\operatorname{Var} L(0,nx) \le C n^{1-\varepsilon}$ in Perturbed Exponential and near-axis Gaussian LPP.
2. **Track 1B (`work/track-1b-gaussian-ou/`):** Direct OU / Nash square-root interpolation ($\operatorname{Var} F_{n,m} \le C\sqrt{\mathcal E_{n,m}\mathcal H_{n,m}}$) and variance power saving in discrete Gaussian LPP.
3. **Track 2 (`work/track-2-shape-moduli/`):** Finite-power shape moduli ($|h|^p$ lower concavity and $C^{1,\alpha}$ upper differentiability), sublinear power wandering $O(n^\xi)$ ($\xi<1$), and power-law diagonal variance lower bounds $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$.
4. **Track 3 (`work/track-3-coalescence/`):** Coalescence exponent $> 1/2$ and profile-increment variance power saving $\operatorname{Var}(L(0,(n,k))-L(0,(n,0))) \le C k^{2-\theta}$.

## Numerical Checks

### Tracy–Widom GUE fluctuations in exponential LPP and exponential FPP (2026-12-04)

Status: numerical. Details, tables, figures, raw samples and code are in [work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md).

- **Exponential LPP (integrable baseline).** For $\chi_n := (L(n,n) - 4n)/(2^{4/3} n^{1/3})$ with $99{,}984$ samples per $n$ and $39{,}984$ at $n = 3200$, the Kolmogorov–Smirnov distance to $F_2$ falls from $0.041$ at $n = 25$ to $0.0035$ at $n = 800$, with log-log slope $-0.663$ over $25 \le n \le 400$. This matches the proved rate $n^{-2/3}$, which follows from Johansson (Comm. Math. Phys. 209 (2000), Theorem 1.6) and El Karoui (Ann. Probab. 34 (2006), Theorem 2). For $n \ge 800$ the KS test does not reject ($p = 0.18, 0.80, 0.43$ at $n = 800, 1600, 3200$), and at $n = 1600$ and $3200$ all four moments agree with TW-GUE within two standard errors.

| $n$ | mean | variance | skewness | excess kurtosis | KS distance to $F_2$ |
|---|---|---|---|---|---|
| 25 | −1.710 | 0.709 | 0.333 | 0.212 | 0.041 |
| 100 | −1.747 | 0.769 | 0.266 | 0.131 | 0.016 |
| 400 | −1.763 | 0.796 | 0.247 | 0.135 | 0.0064 |
| 1600 | −1.771 | 0.809 | 0.237 | 0.095 | 0.0020 |
| 3200 | −1.765 | 0.812 | 0.225 | 0.098 | 0.0044 |
| TW-GUE | −1.771 | 0.813 | 0.224 | 0.093 | |

- **Exponential FPP (KPZ conjecture, not proved).** The constants are unknown, so only the standardized shape of $T(0, ne_1)$, with $\mathrm{Exp}(1)$ edge weights, is compared with standardized $-\mathrm{TW}_{\mathrm{GUE}}$, which has skewness $-0.224$. The skewness moves monotonically from $+0.011$ at $n = 32$ to $-0.204 \pm 0.018$ at $n = 1024$. At $n = 1024$ the KS distance is $0.0039$ to standardized $-\mathrm{TW}_{\mathrm{GUE}}$ and $0.0169$ to the Gaussian. The local variance exponents rise from $0.57$ to $0.66$, toward $2/3$. Convergence is slower than in LPP, and the limit of the skewness is not settled by these sizes.
