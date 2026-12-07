# Last-Passage Percolation Beyond the Integrable Class

Private working repository of Ahmed Bou-Rabee and agents on quantitative theorems for planar directed last-passage percolation (LPP) on $\mathbb Z^2$ outside the integrable class. The targets go strictly beyond what can currently be proved for undirected FPP, including the results in `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman`. The rules and the baseline to beat are in [AGENTS.md](AGENTS.md).

## Status (2026-12-06)

- **Proof tracks: paused since 2026-11-19** at Ahmed's request.
  - Track 1B (`R1` to `R4`, `RO-6`, `RO-7`) is `REFEREED`.
  - Tracks 1A (`R5` to `R8`), 2 (`R9` to `R12`) and 3 (`R13` to `R15`) have complete Round 1 author proofs on disk, marked `CLAIMED` (unrefereed).
  - Triage, pre-referee audit checklist and resume options: [notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md).
- **Numerical studies.**
  - [work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md) is finished and committed (2026-12-04).
  - [work/numerics-busemann-brownian/](work/numerics-busemann-brownian/README.md) is committed as it goes, except for raw simulation output. Its simulations are finished.
- **Agents: running on `suna` since 2026-12-06,** under a supervisor, Claude Opus 5.5 at effort xhigh, in tmux session `lpp-supervisor`. It runs an agy worker, Gemini 4 Neon at effort xhigh, in `lpp-neon`, plus fresh-context referees, and pushes to GitHub at least hourly. Which agent works where, and on what: [the study README](work/numerics-busemann-brownian/README.md#agents-and-where-they-run). Sessions and commands: [scripts/suna/README.md](scripts/suna/README.md).

## Where things are

| Path | Contents |
|---|---|
| [RESULTS.md](RESULTS.md) | Registry of proved, conditional and claimed results, with referee status |
| [RULED-OUT.md](RULED-OUT.md) | Proved obstructions, controls and dead ends, with exact scopes |
| [PROGRESS.md](PROGRESS.md) | Chronological log of tracks, audits and commits |
| [AGENTS.md](AGENTS.md) | Operating rules and the baseline to beat |
| [writing-style.md](writing-style.md) | Conventions for mathematical notes |
| [notes/2026-11-18-scoping-lpp-vs-fpp.md](notes/2026-11-18-scoping-lpp-vs-fpp.md) | Baseline comparison against `FPP-variance` and `ahlberg-hoffman` |
| [notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md) | Round 1 triage, pre-referee audit notes and Round 2 resume options |
| [`checks/`](checks/README.md) | Referee reports, one line each with its verdict in [checks/README.md](checks/README.md): Track 1B and the Busemann study |
| `scripts/suna/` | Launch scripts for the agents on `suna`, with a README |
| `work/track-*/` | One folder per proof track (below) |
| `work/numerics-*/` | One folder per numerical study (below) |

## Primary testbeds on $\mathbb Z^2$

- **Perturbed exponential LPP:** $\omega_v^\varepsilon := \omega_v^0 + \varepsilon V_v$, with $\omega_v^0 \sim \mathrm{Exp}(1)$ i.i.d. and independent bounded or Gaussian perturbations $V_v$.
- **Gaussian LPP:** $\omega_v \sim \mathcal N(0,1)$ i.i.d. vertex weights.

## Proof tracks

1. **Track 1A** ([work/track-1a-curvature/](work/track-1a-curvature/)).
   - Quantitative curvature: `(Curv)`, interval quadratic contact, and the $C^{1,1}$ upper bound $\sup_k \mathbb E[Z_{N,k}] \le C/N$.
   - Unconditional $\operatorname{Var} L(0,nx) \le C n^{1-\varepsilon}$ in perturbed exponential LPP and near-axis Gaussian LPP.
2. **Track 1B** ([work/track-1b-gaussian-ou/](work/track-1b-gaussian-ou/)).
   - Direct OU / Nash square-root interpolation, $\operatorname{Var} F_{n,m} \le C\sqrt{\mathcal E_{n,m}\mathcal H_{n,m}}$.
   - Variance power saving in discrete Gaussian LPP.
3. **Track 2** ([work/track-2-shape-moduli/](work/track-2-shape-moduli/)).
   - Finite-power shape moduli: $|h|^p$ lower concavity and $C^{1,\alpha}$ upper differentiability.
   - Sublinear power wandering $O(n^\xi)$ with $\xi<1$.
   - Power-law diagonal variance lower bounds $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$.
4. **Track 3** ([work/track-3-coalescence/](work/track-3-coalescence/)).
   - Coalescence exponent $> 1/2$.
   - Profile-increment variance power saving $\operatorname{Var}(L(0,(n,k))-L(0,(n,0))) \le C k^{2-\theta}$.

## Numerical studies

Numerics are sanity checks and falsification tools, never proofs.

### Tracy–Widom GUE in exponential LPP and exponential FPP (2026-12-04)

Numerical. Tables, figures, raw samples and code are in [work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md).

- **Exponential LPP, the integrable baseline.**
  - Take $\chi_n := (L(n,n) - 4n)/(2^{4/3} n^{1/3})$, with $99{,}984$ samples per $n$ ($39{,}984$ at $n = 3200$).
  - The Kolmogorov–Smirnov distance to $F_2$ falls from $0.041$ at $n = 25$ to $0.0035$ at $n = 800$. The log-log slope is $-0.663$ over $25 \le n \le 400$.
  - That matches the proved rate $n^{-2/3}$, which follows from Johansson (Comm. Math. Phys. 209 (2000), Theorem 1.6) and El Karoui (Ann. Probab. 34 (2006), Theorem 2).
  - For $n \ge 800$ the KS test does not reject ($p = 0.18, 0.80, 0.43$ at $n = 800, 1600, 3200$).
  - At $n = 1600$ and $3200$ all four moments agree with TW-GUE within two standard errors.
- **Exponential FPP, where KPZ is conjectured but not proved.**
  - The constants are unknown, so only the standardized shape of $T(0, ne_1)$ with $\mathrm{Exp}(1)$ edge weights is compared with standardized $-\mathrm{TW}_{\mathrm{GUE}}$, whose skewness is $-0.224$.
  - The skewness moves monotonically from $+0.011$ at $n = 32$ to $-0.204 \pm 0.018$ at $n = 1024$.
  - At $n = 1024$ the KS distance is $0.0039$ to standardized $-\mathrm{TW}_{\mathrm{GUE}}$ and $0.0169$ to the Gaussian.
  - The local variance exponents rise from $0.57$ to $0.66$, toward $2/3$.
  - Convergence is slower than in LPP, and these sizes do not settle the limit of the skewness.

### Busemann increments and the heavy-tail threshold for KPZ scaling (2026-12, in progress)

Numerical and heuristic, with one elementary proved lemma, plus six refereed agent results, some of them conditional, and further agent reports under refereeing, described in the last items below. Details are in [work/numerics-busemann-brownian/](work/numerics-busemann-brownian/README.md).

- **Light tails.** For light-tailed i.i.d. weights the horizontal Busemann increments have a Brownian limit whose diffusivity depends on the law. In Exp(1) the increments are uncorrelated. Log-concave densities give correlations $\approx -c\,k^{-2}$, and log-convex densities on $(0,\infty)$ give positive correlations. Bounded log-convex densities that increase to the top of the support, such as that of $1-U^k$, give negative correlations.
- **Heavy tails.** The dividing line is $s^5\,\mathbb P(w>s)\to0$, not a finite fifth moment.
  - The contribution of weights above the fluctuation scale grows like $n^{(5-\alpha)/3}$ for a tail $s^{-\alpha}$.
  - At $\alpha=5$ it stays of order $n^{1/3}$ out to $n=32768$.
  - Below $\alpha=5$ the exponents are those of the Flory argument.
- **Busemann fluctuations below $p_c$.** If the top of the support carries mass below $p_c$ and the Busemann limit exists, which holds in every fixed interior direction for laws bounded below with a moment above 4, then $\operatorname{Var}B(0,ne_1)\ge c\log n$ and the Busemann function is not a coboundary. This is an agent's proof, REFEREED on 2026-12-06 (`R16` in [RESULTS.md](RESULTS.md)).
- **Toward a Brownian Busemann limit outside the integrable class.** For bounded laws on the diagonal, two estimates, (H1) and (H2), give the Brownian limit with $\sigma_B>0$; this reduction is an agent's proof, REFEREED on 2026-12-06 (`R17` in [RESULTS.md](RESULTS.md)). (H2) contains the open $m^{1/3}$ lower bound on diagonal non-random fluctuations. Further agent results, REFEREED on 2026-12-06: near-linear variance from (H2) alone, and (H2) for Exp(1) weights (`R18`); and, for bounded laws with top mass below $p_c$, at every direction of curvature, a lower bound of order $n^{1/4}$ on the Busemann variance along a subsequence (`R19`); the referees found no earlier power-law lower bound on a Busemann variance for a non-integrable law, in a search they call not exhaustive. On non-random fluctuations, a power-law lower bound at vertices whose directions approach a direction of curvature, and divergence along every interior direction using the version 1 preprint arXiv:2611.33433v1 (`R20`, REFEREED). Further agent reports are under refereeing, among them one claiming these results for perturbed exponential and Gaussian weights.
- **What could still break universality.** No failure has been found for laws with $s^5\,\mathbb P(w>s)\to0$, apart from laws with an atom of mass at least $p_c$ (the oriented percolation threshold) at the top of the support. That exception includes the flat edge. The analysis is an agent's proof, REFEREED on 2026-12-05 after two rounds of minor repairs ([checks/2026-12-05-numerics-pc-construction-referee.md](checks/2026-12-05-numerics-pc-construction-referee.md), [delta check](checks/2026-12-05-numerics-pc-construction-delta-check.md)). Its $p=p_c$ part rests on Theorem 2.10(b) of arXiv:1404.7786v4, which is new in a revision of 27 Nov 2026 and was checked only in part.
