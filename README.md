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

## Active Parallel Tracks

1. **Track 1A (`work/track-1a-curvature/`):** Quantitative curvature (`(Curv)` / interval quadratic contact / $C^{1,1}$ upper bound $\sup_k \mathbb E[Z_{N,k}] \le C/N$) and unconditional $\operatorname{Var} L(0,nx) \le C n^{1-\varepsilon}$ in Perturbed Exponential and near-axis Gaussian LPP.
2. **Track 1B (`work/track-1b-gaussian-ou/`):** Direct OU / Nash square-root interpolation ($\operatorname{Var} F_{n,m} \le C\sqrt{\mathcal E_{n,m}\mathcal H_{n,m}}$) and variance power saving in discrete Gaussian LPP.
3. **Track 2 (`work/track-2-shape-moduli/`):** Finite-power shape moduli ($|h|^p$ lower concavity and $C^{1,\alpha}$ upper differentiability), sublinear power wandering $O(n^\xi)$ ($\xi<1$), and power-law diagonal variance lower bounds $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$.
4. **Track 3 (`work/track-3-coalescence/`):** Coalescence exponent $> 1/2$ and profile-increment variance power saving $\operatorname{Var}(L(0,(n,k))-L(0,(n,0))) \le C k^{2-\theta}$.
