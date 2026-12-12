# Last-Passage Percolation Beyond the Integrable Class

Private working repository of Ahmed Bou-Rabee and agents on quantitative theorems for planar directed last-passage percolation (LPP) on $\mathbb Z^2$ outside the integrable class. The targets go strictly beyond what can currently be proved for undirected FPP, including the results in `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman`. The rules and the baseline to beat are in [AGENTS.md](AGENTS.md).

## Latest: Brownian Busemann limits claimed (2026-12-12)

A GPT-6.3 Astra agent (C1) claims a "yes" answer to the primary goal below, for two explicit laws outside the integrable class. These are author proofs with the agent's own whole-proof checks; independent review is pending.

- **Uniform $[0,1]$ weights** ([paper](work/numerics-busemann-brownian/camp-c1/results/78-uniform/uniform.pdf); [all directions, including the diagonal](work/numerics-busemann-brownian/camp-c1/results/81-diagonal/proof.md)). The shape function is strictly concave, with locally $1/2$-Hölder derivative. At every fixed interior direction $(v,1-v)$ the Busemann limits exist almost surely. The centered Busemann increments along the two axes, rescaled by $n^{-1/2}$, converge jointly in $D[0,1]$ to independent Brownian motions with variances $(1-v)D$ and $vD$ for some finite $D>0$, with polynomial rates for the variances and covariances.
- **Sums of independent rate-1 and rate-4 exponentials** ([paper](work/numerics-busemann-brownian/camp-c1/results/60-brownian/brownian.pdf)). The same Brownian limit along each axis, at every fixed interior direction.

The agent's records, including the earlier numbered results these proofs use, are in [work/numerics-busemann-brownian/camp-c1](work/numerics-busemann-brownian/camp-c1/); [checkpoint.md](work/numerics-busemann-brownian/camp-c1/checkpoint.md) gives its current state.

## Primary goal (from 2026-12-07, [addendum](notes/2026-12-07-supervisor-addendum-primary-goal.md))

- **Question.** Does the Busemann process have a Brownian limit, $n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\mu_1\big)\Rightarrow\sigma_BW$ with $0<\sigma_B<\infty$, for at least one i.i.d. law that is not integrable and has a finite moment of order above five? A refereed proof of either answer counts.
- **"No", proved:** for a top atom of mass $p\ge p_c$ the Busemann variance stays bounded (`R26`, REFEREED; at $p=p_c$ conditional on arXiv:1404.7786v4, Theorem 2.10(b)). Open for top mass below $p_c$, where `R16` rules out coboundaries.
- **"Yes", proved only conditionally:** (H1) and (H2) give the limit with $\sigma_B>0$ for bounded laws (`R17`, `R32`, REFEREED, conditional). Unconditionally only lower bounds: $c\log n$ (`R16`) and $n^{1/4}(\log n)^{-1/4}$ along a subsequence (`R19`, using arXiv:2611.33433v1). (H2), (H1) and the shape regularity that would replace them are blocked at proved steps (`R33` to `R35`).
- **Current route and missing estimates.** Quantitative scale-by-scale homogenization, with $\sigma^2(L)=\operatorname{Var}B(0,Le_1)/L$. The second worker reduced nondegeneracy to a one-sided bound $\operatorname{Cov}(S_m,S_{m+n}-S_m)\ge-A(m+n)^\gamma$ with $\gamma<1/4$, and the full Brownian limit to Gordin's condition (`R37`, conditional, under refereeing); numerically that covariance is negative and of order $\log n$ at the diagonal. Missing: a proof of that one-sided bound (Claude Opus 5.5) and of the two-sided decorrelation or Gordin's condition (Gemini 4 Carbon), for one bounded law.
- **All agents stopped (wind-down at Ahmed's request, 2026-12-07 about 10:45 EST).** Results 21 to 23 (`R36` to `R38`) are not refereed. Handoffs, open referee checks and how to restart: [PROGRESS.md, State at wind-down](PROGRESS.md#state-at-wind-down-2026-12-07).

## Status (2026-12-07)

- **Proof tracks 1A, 1B, 2 and 3: paused since 2026-11-19.** Track 1B is REFEREED; the claims of Tracks 1A, 2 and 3 are being refereed, without restarting their authors ([notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md)).
- **Busemann study: stopped on 2026-12-07 at about 10:45 EST, at Ahmed's request.** A supervisor, Claude Opus 5.5, ran workers (Gemini 4 Neon until 08:41, then Gemini 4 Carbon, and Claude Opus 5.5 from 09:18) and fresh-context referees on `suna`. Everything is on GitHub except raw output and copies of papers. Agents and tasks: [the study README](work/numerics-busemann-brownian/README.md#agents-and-where-they-run); sessions and restart: [scripts/suna/README.md](scripts/suna/README.md) and [PROGRESS.md](PROGRESS.md#state-at-wind-down-2026-12-07).
- **Ahmed's instruction of 2026-12-06:** referee every agent result ([notes/2026-12-06-supervisor-addendum-referee-all.md](notes/2026-12-06-supervisor-addendum-referee-all.md)).

## Results at a glance

One row per result in [RESULTS.md](RESULTS.md), which gives sources and full statements; every referee report is listed in [checks/README.md](checks/README.md). "author:" marks a label that no referee has checked yet.

| ID | Statement | Label | Referee status |
|---|---|---|---|
| R1 | Exact layer-harmonic Gaussian splitting of $L(0,\mathbf n)$ in Gaussian LPP, and $C^\infty$ densities | proved | REFEREED 2026-11-18 |
| R2 | Near-axis exit tail and $L^2$ endpoint-shift reduction in Gaussian LPP, without `(Curv)` | proved | REFEREED 2026-11-18 |
| R3 | Single-time Ornstein–Uhlenbeck variance-overlap equivalence and layer-1 hypercontractivity | proved | REFEREED 2026-11-18 |
| R4 | Zero-temperature Gaussian LPP Hessian formula, and OU against Bernoulli stretch scaling | proved | REFEREED 2026-11-18 |
| R5 | Finite-resolution directed `CurvatureVariance` machine | proved | REFEREED |
| R6 | $O(\varepsilon^2)$ shape sandwich and variance power saving for $\mathrm{Exp}(1)+\varepsilon V$ | proved | REFEREED |
| R7 | Near-axis variance power saving for $1/2<\eta\le4/7$ | proved | REFEREED |
| R8 | Min-plus switching formula and conditional Hölder-$C^1$ conversion | partly conditional | REFEREED |
| R9 | $C^1$ shape function with modulus $\lvert h\rvert(\log(1/\lvert h\rvert))^{-\gamma_0}$ | proved | REFEREED |
| R10 | Busemann uniqueness, a concavity lower bound and a road modulus | partly conditional | REFEREED |
| R11 | Mesoscopic Gaussian wandering and polynomial variance lower bounds for every $\eta\in(0,1)$ | proved | REFEREED |
| R12 | Diagonal lower bounds under vanishing perturbation, and $n^{1/4-o(1)}$ variance directions | proved | REFEREED |
| R13 | Strip-crossing coalescence window $O((h+1)^3)$ | proved | REFEREED |
| R14 | Coalescence tail $r^{-1/4}\log r$ at exposed directions; conditional exponents above $1/4$ | partly conditional | REFEREED |
| R15 | Profile-increment bounds and conditional sub-quadratic variance | partly conditional | REFEREED |
| R16 | $\operatorname{Var}B(0,ne_1)\ge c\log n$ and no coboundary, when the top mass is below $p_c$ and the Busemann limit exists | proved | REFEREED 2026-12-06 |
| R17 | (H1) and (H2) give the diagonal Brownian Busemann limit with $\sigma_B>0$, bounded laws | conditional | REFEREED 2026-12-06 |
| R18 | (H2) alone gives near-linear Busemann variance; (H2) holds for Exp(1) | partly conditional | REFEREED 2026-12-06 |
| R19 | Power-law Busemann variance $n^{1/4}(\log n)^{-1/4}$ along a subsequence at directions of curvature, bounded laws | proved, uses arXiv:2611.33433v1 | REFEREED 2026-12-06 |
| R20 | Non-random fluctuations: power law near directions of curvature, divergence at every interior direction | partly conditional, uses arXiv:2611.33433v1 | REFEREED 2026-12-06 |
| R21 | Light-tailed laws: Brownian Busemann limit with law-dependent diffusivity, correlations $-ck^{-2}$ | numerical | not refereed; numerics are not refereed as proofs |
| R22 | Sign of $C(1)$ follows log-concavity of the density; Bernoulli diffusivity collapses near $p_c$ | numerical | not refereed |
| R23 | Heavy tails: KPZ dividing line $s^5\bar F(s)\to0$; lemma $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$ | numerical, with one proved lemma | lemma REFEREED 2026-12-07 |
| R24 | At $\alpha=5$, a non-Tracy–Widom one-point law from an unproved two-leg bound | conditional | REFEREED 2026-12-07 |
| R25 | At the $s^{-5}$ tail, $C(k)/C(0)\approx0.032/k$; dependence and universality | numerical; proved claims of Sections A and C | proved claims REFEREED 2026-12-07 |
| R26 | A top atom of mass $p\ge p_c$ breaks KPZ scaling on the diagonal with all moments finite | proved | REFEREED 2026-12-05 |
| R27 | Spread top atoms, positive plateau for $1-U^{20}$, two-leg probabilities; Proposition 1.3 and Section 2 | numerical; proved claims | proved claims REFEREED |
| R28 | Sharper two-scale bounds; power law for every large $n$ under weaker upper hypotheses | partly conditional | REFEREED |
| R29 | Power law for every large $n$ from a coalescence exponent above $1/2$ | partly conditional | REFEREED |
| R30 | `R19` for perturbed exponential and Gaussian weights; Busemann limits for Gaussian weights | proved, uses arXiv:2611.33433v1 | REFEREED |
| R31 | Pimentel's duality for general weights; coalescence tail $r^{-1/4}\log r$ for adjacent cocycle geodesics | partly conditional | REFEREED |
| R32 | `R16`, `R17`, `R18` and `R20` for perturbed exponential and Gaussian weights | partly conditional | REFEREED |
| R33 | (H2) on the primary testbeds: shape expansion in $\varepsilon$ and obstructions to three routes | partly conditional | REFEREED |
| R34 | (H1) for non-integrable laws: correlation decay and sub-quadratic variance conditional on (AC); obstructions to three routes | partly conditional | REFEREED |
| R35 | Second-order regularity of the shape: the pointwise hypotheses of the variance chain and obstructions toward (AC) | partly conditional | REFEREED |
| R36 | Coalescence exponents above $1/2$, not reached: an audit of the sufficient conditions of `R31`, and obstructions | author: partly conditional | not refereed: one part rejected, repairs not made |
| R37 | Nondegeneracy from a one-sided adjacent-block covariance bound; Brownian limit from Gordin's condition | author: conditional | not refereed: partial referee report |
| R38 | Two-sided decorrelation gives convergence of $\sigma^2(n)$ at a rate; obstructions to weight-box localization | author: proved, partly conditional | not refereed |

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

- **Tracy–Widom GUE in exponential LPP and exponential FPP, 2026-12-04, finished.** In exponential LPP the Kolmogorov–Smirnov distance to $F_2$ falls at the proved rate $n^{-2/3}$; in exponential FPP the standardized skewness moves toward that of $-\mathrm{TW}_{\mathrm{GUE}}$ out to $n=1024$, without settling the limit ([work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md)).
- **Busemann increments and the heavy-tail threshold for KPZ scaling, 2026-12, active.** Numerical results `R21` to `R25` and `R27`, and agent proofs `R16` to `R20`, `R26` and `R28` to `R35` ([work/numerics-busemann-brownian/](work/numerics-busemann-brownian/README.md)).
