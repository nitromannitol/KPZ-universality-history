# Busemann increments and point-to-point fluctuations of planar LPP, by weight law

**Status, 2026-12-07.** Numerical and heuristic, with one elementary proved lemma. Agent results 6, 7 and 9 to 20 are refereed, some partly conditional; results 21 to 23 are not, and so are the proved lemma of result 3, the conditional result 4 and the proved claims of result 5. The proved claims of result 8 are refereed too. Every agent result of the study has now been refereed, and so, from 2026-12-06, is every older agent claim. All agents stopped at the wind-down of 2026-12-07, about 10:45 EST, at Ahmed's request; see [PROGRESS.md](../../PROGRESS.md#state-at-wind-down-2026-12-07). Everything except raw simulation output and copies of papers is on GitHub.

## Agents and where they run

Since 2026-12-06 the agents of this study run on `suna`, under a supervisor ([scripts/suna/](../../scripts/suna/README.md)). Agents write only in their own folder and never commit; the supervisor commits and pushes, and a backstop script pushes every 45 minutes. Each finished task's repairs are listed in its `corrections-2026-12-06.txt`. Every referee report, with its verdict, is listed in [checks/README.md](../../checks/README.md).

| Agent | Where | Folder | Task | State |
|---|---|---|---|---|
| Supervisor: Claude Opus 5.5, effort xhigh | suna, tmux `lpp-supervisor` | brief [notes/2026-12-06-suna-supervisor-brief.md](../../notes/2026-12-06-suna-supervisor-brief.md) | Runs the worker and the referees, keeps the READMEs current, commits and pushes | stopped at the wind-down, 2026-12-07 about 10:45 EST |
| Worker: agy, Gemini 4 Carbon (`gemini-4-carbon-high`), effort high | suna, tmux `lpp-carbon` | [`homogenization/`](neon-open-questions/homogenization/PROMPT.md) | Primary goal ([addendum](../../notes/2026-12-07-supervisor-addendum-primary-goal.md)): a Brownian limit of the Busemann process for one non-integrable law by quantitative scale-by-scale homogenization, steps 1, 2 and 4: the decorrelation $|\operatorname{Cov}(S_L,S'_L)|\le CL^{1-\delta}$ and its consequences | stopped 2026-12-07 10:36 at the wind-down; handoff at the end of `homogenization/log.md`; result 23 |
| Worker: Claude Opus 5.5, effort xhigh | suna, tmux `lpp-opus` | [`homogenization-lower/`](neon-open-questions/homogenization-lower/PROMPT.md) | Primary goal, step 3 of the scheme: $\operatorname{Var}B(0,ne_1)\ge cn$, or its failure, which would be a "no" through $\sigma_B=0$ | stopped 2026-12-07 10:39 at the wind-down; handoff at the end of `homogenization-lower/log.md`; result 22 |
| Worker, stopped for the primary goal | suna, tmux `lpp-carbon` | [`coalescence-alpha/`](neon-open-questions/coalescence-alpha/log.md) | A coalescence exponent above $1/2$; Neon from 07:58 to 08:41, then Carbon; handoff at the end of the log; result 21 | 2026-12-07 07:58 to 10:05 |
| Worker, retired | suna, tmux `lpp-neon` | | agy, Gemini 4 Neon, effort xhigh: the worker of every finished task below; replaced by Carbon at Ahmed's request | until 2026-12-07 08:41 |
| Worker, finished | | [`fixes-tracks/`](neon-open-questions/fixes-tracks/REPORT.md) | Fixes of every referee issue on `R5` to `R15`; `R5` to `R9` and `R13` now refereed | 2026-12-07 04:27 to 07:55 |
| Worker, finished task | suna | [shape-ac/](neon-open-questions/shape-ac/REPORT.md) | (AC) or two-sided quadratic contact for the shape of one non-integrable law | finished 2026-12-07 04:20; result 20 |
| Worker, finished task | suna | [h1-testbed/](neon-open-questions/h1-testbed/REPORT.md) | (H1) or a weaker regularity hypothesis for one non-integrable law | finished 2026-12-07 02:45; result 19 |
| Worker, finished task | suna | [h2-testbed/](neon-open-questions/h2-testbed/REPORT.md) | (H2) for a primary testbed at fixed $\varepsilon$ | finished 2026-12-07 01:50; result 18 |
| Worker, finished task | suna | [fixes/](neon-open-questions/fixes/REPORT.md) | Fix every mistake the referees found, by proof or counterexample | 2026-12-06 22:15 to 2026-12-07 00:50 |
| Worker, finished task | suna | [testbeds-refereed/](neon-open-questions/testbeds-refereed/REPORT.md) | `R16`, `R17`, `R18` and `R20` for the primary testbeds | finished 2026-12-07 00:15; result 17 |
| Worker, finished task | suna | [coalescence-exit/](neon-open-questions/coalescence-exit/REPORT.md) | A coalescence exponent above $1/2$ for adjacent cocycle geodesics | finished 2026-12-06 21:53; result 16 |
| Referees: Claude Opus 5.5, effort xhigh, fresh context, up to three at once | suna, tmux `lpp-referee-s1`, `lpp-referee-s2`, `lpp-referee-t1` | [checks/](../../checks/README.md) | S1 and S2 on result 21; T1 on result 22, which serves the primary goal | stopped at the wind-down; S1 and S2 complete, T1 partial; reports in `checks/` |
| Worker, finished task | suna | [perturbed-exp/](neon-open-questions/perturbed-exp/REPORT.md) | `R19` for the primary testbeds of `AGENTS.md` | finished 2026-12-06 20:15; result 15 |
| Worker, finished task | suna | [busemann-upper/](neon-open-questions/busemann-upper/REPORT.md) | Upper bounds on the Busemann variance | finished 2026-12-06 19:02; result 14 |
| Worker, finished task | suna | [all-n-variance/](neon-open-questions/all-n-variance/REPORT.md) | Removing the subsequence from result 11 | finished 2026-12-06 17:25; result 13 |
| Worker, finished task | suna | [nonrandom-fluct/](neon-open-questions/nonrandom-fluct/REPORT.md) | Power-order lower bound on non-random fluctuations | finished 2026-12-06 15:55; result 12 |
| Worker, finished task | suna | [power-variance/](neon-open-questions/power-variance/REPORT.md) | Power-law lower bound on the Busemann variance | finished 2026-12-06 14:30; result 11 |
| Worker, finished task | suna | [h2-only/](neon-open-questions/h2-only/REPORT.md) | Drop (H1) from the conditional Brownian limit, or prove (H2) | finished 2026-12-06 12:58; result 10 |
| Earlier: agy, Gemini 4 Neon | Mac, closed | [neon-open-questions/](neon-open-questions/REPORT.md), [brownian-limit/](neon-open-questions/brownian-limit/REPORT.md) | Open questions above five moments; the Brownian limit | finished 2026-12-05 and 2026-12-06; results 7 to 9 |
| Earlier: Codex, GPT-6.2-Astra, effort max | Mac, closed | [codex-universality/](codex-universality/REPORT.md) | Whether dependence between increments breaks universality | finished 2026-12-05; results 5 and 6 |

The simulations of rounds 1 and 2 ran on `suna` and `work-comp`. The worker runs its own small simulations on `suna`, at most 8 cores.

## The objects

Planar directed last-passage percolation with i.i.d. nonnegative site weights $w$, law $F$, tail $\bar F(s):=\mathbb P(w>s)$, mean $m$ and standard deviation $s_w$.
- $T_n:=L((1,1),(n,n))$, both endpoint weights included, as in [../numerics-tracy-widom/](../numerics-tracy-widom/README.md).
- $I_j:=B((j,0),(j+1,0))$ are the horizontal Busemann increments in the diagonal direction. They are computed as the stationary state of the LPP recursion on a periodic row of length $L$ (`busemann_ring.c`).
- $C(k):=\operatorname{Cov}(I_0,I_k)$, and $\sigma_B^2:=\sum_k C(k)$. A Brownian limit of $n\mapsto B((0,0),(n,0))$ needs $0<\sigma_B^2<\infty$.
- $G_n:=\mathbb E[T_n-T_n^{\rm clip}]/n^{1/3}$, where $T_n^{\rm clip}$ uses the weights $\min(w,c_n)$ with $c_n:=m+2s_wn^{1/3}$.
- $\Pi_n:=n^{4/3}\,\mathbb E(w-c_n)_+$ is computed exactly from the law.

The question: for which laws does KPZ scaling hold, meaning Tracy-Widom GUE for $T_n$ at scale $n^{1/3}$, a Brownian Busemann limit, and transversal exponent $2/3$? In particular, is a finite fifth moment the threshold?

## Results

Each item gives its `R` number in [RESULTS.md](../../RESULTS.md), the claim, its label, the referee status and the main caveat; details are in the reports and in [checks/README.md](../../checks/README.md).

1. **Numerical (`R21`).** For light-tailed laws the Busemann increments appear to have a Brownian limit whose diffusivity depends on the law: $\sigma_B^2/\operatorname{Var}I_0$ is $1.00$ for Exp(1), $0.58$ for N(0,1), $0.80$ for Exp(1)+N(0,1) and $0.49$ for U[0,1] at $L=4096$, and $C(k)\approx-c\,k^{-2}$ for the laws other than Exp(1) ([busemann_light_tails.md](busemann_light_tails.md); figures 1 to 6, fss1 to fss4).
   - Not refereed. Caveat: rings of length at most $65536$.
2. **Numerical (`R22`).** The sign of $C(1)$ follows the shape of the density across 17 laws, negative for log-concave and positive for log-convex densities on $(0,\infty)$, but not on bounded supports; for Bernoulli($p$), $\sigma_B^2/\operatorname{Var}I_0$ falls to about $0.011$ at $p=0.7$, just below $p_c\approx0.7055$ ([busemann_light_tails.md](busemann_light_tails.md), items 6 and 7; figures 7 and 8).
   - Not refereed.
3. **Numerical, with one proved lemma (`R23`).** For heavy tails the dividing line is $s^5\bar F(s)\to0$, not $\mathbb E w^5<\infty$: $G_n$ grows like $n^{(5-\alpha)/3}$ for a tail $s^{-\alpha}$, and, by an elementary proof, $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$ ([kpz_threshold_numerics.md](kpz_threshold_numerics.md); figures 9 to 13).
    - Referees: the lemma is REFEREED 2026-12-07 after K3 and a delta check ([checks](../../checks/README.md#result-3)).
   - Not refereed. Caveat: lognormal laws are long crossovers; at the exact $s^{-5}$ tail $G_n$ stays near $0.30$ out to $n=32768$.
4. **Conditional (`R24`).** At $\alpha=5$, a one-point law other than Tracy-Widom follows from a two-leg lower bound that is not proved ([kpz_threshold_numerics.md](kpz_threshold_numerics.md), Section 5; [astra_plan_kpz_threshold.md](astra_plan_kpz_threshold.md), Section B).
    - Referees: REFEREED 2026-12-07, conditional on (KT1), after K3 and a delta check ([checks](../../checks/README.md#result-4)).
   - Not refereed.
5. **Numerical (`R25`).** For the exact $s^{-5}$ tail, $C(k)/C(0)\approx0.032/k$ over lags $16$ to $256$, which would give $\operatorname{Var}B((0,0),(n,0))\sim n\log n$; for the $s^{-6}$ tail $C(k)$ decays to $0$ ([codex-universality/REPORT.md](codex-universality/REPORT.md), Section A).
    - Referees: the proved claims of Sections A and C are REFEREED 2026-12-07 after K2 and a delta check ([checks](../../checks/README.md#result-5)).
   - Not refereed.
6. **Proved by an agent; REFEREED 2026-12-05 (`R26`).** Laws whose maximum carries mass $p\geq p_c$ break KPZ scaling on the diagonal with all moments finite: for $p>p_c$ the Busemann variance stays bounded, and at $p=p_c$ an explicit law has bounded Busemann variance at a diagonal on no flat edge ([codex-universality/REPORT.md](codex-universality/REPORT.md), Section B).
   - Referees: accepted at `6368072` after two rounds of repairs ([checks](../../checks/README.md#result-6)).
   - Caveat: the case $p=p_c$ rests on arXiv:1404.7786v4, Theorem 2.10(b), new in a revision of 27 Nov 2026 and checked only in part.
7. **Proved by an agent; REFEREED 2026-12-06 (`R16`).** If the top of the support carries mass below $p_c$ and the Busemann limit exists, then $B((0,0),(n,0))$ has fluctuations of order at least $\sqrt{\log n}$, $\operatorname{Var}B((0,0),(n,0))\ge c\log n$, and it is not a coboundary ([neon-open-questions/REPORT.md](neon-open-questions/REPORT.md), Theorem 1.1 and Proposition 1.2).
   - Referees: accepted after three delta checks ([checks](../../checks/README.md#result-7)).
   - Caveat: the Busemann limit exists for laws bounded below with a moment above 4 by the version 1 preprint arXiv:2611.33433v1; for Gaussian weights referee G1 of result 15 accepted it at differentiability directions, and result 15 is not yet refereed.
8. **Numerical, from the same report (`R27`).** Spreading a top atom over width $\varepsilon$ gives $\sigma_B^2\approx0.23\,\varepsilon^2$; the law of $1-U^{20}$ has a plateau $\sigma_B^2\approx8.6\times10^{-8}$, $61$ standard errors above zero; the two-leg probabilities of result 4 stay near $0.75$ and $0.93$ out to $n=4096$ ([neon-open-questions/REPORT.md](neon-open-questions/REPORT.md)).
    - Referees: the proved claims are REFEREED 2026-12-07 after K1 and a delta check, eleven minor repairs pending ([checks](../../checks/README.md#result-8)).
   - Not refereed.
9. **Conditional, proved by an agent; REFEREED 2026-12-06 (`R17`).** For bounded nondegenerate laws on the diagonal, the Peligrad–Utev condition (H1) and a lower bound of order $m^{1/3}$ on how far the point-to-line passage time falls below its linear centering (H2) give the Brownian limit with $\sigma_B\ge(c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}>0$ ([brownian-limit/REPORT.md](neon-open-questions/brownian-limit/REPORT.md), Theorem 2).
   - Referees: accepted after two delta checks ([checks](../../checks/README.md#result-9)).
   - Caveat: a reduction; (H1) and (H2) are proved for no non-integrable law, and (H2) contains the open $m^{1/3}$ lower bound on diagonal non-random fluctuations.
10. **Proved by an agent, partly conditional; REFEREED 2026-12-06 (`R18`).** On the diagonal, for bounded laws: (H2) alone gives $\max_{cm^{1/3}\le n\le2m}\operatorname{Var}S_n/n\geq c/(\log m)^2$; (H2) with one of three conditions, among them negative association, gives the Brownian limit; (H2) holds for Exp(1) weights, and for $\min(\mathrm{Exp}(1),K)$ only for $C_0K^4\le m\le c_7e^{3K/4}$ ([h2-only/REPORT.md](neon-open-questions/h2-only/REPORT.md)).
    - Referees: accepted after three delta checks; the worker's fixes of the rejected obstructions and of Theorem 3(3) accepted, minor repairs accepted by a final check ([checks](../../checks/README.md#result-10)).
    - Caveat: the Brownian limit there comes from Merlevède, Peligrad and Utev; (H2) is open for every non-integrable law.
11. **Proved by an agent; REFEREED 2026-12-06 (`R19`).** For bounded laws with top mass below $p_c$, at every direction of curvature in the sense of Newman and Piza, $\limsup_n\operatorname{Var}B(0,ne_1)/(n^{1/4}(\log n)^{-1/4})>0$, through a two-scale bound valid for every large $N$; the bound holds for every large $n$ under (U1), (U2) or (U3) ([power-variance/REPORT.md](neon-open-questions/power-variance/REPORT.md)).
    - Referees: accepted in full; the worker's fixes accepted, Proposition 4.2 included; eight minor repairs pending ([checks](../../checks/README.md#result-11)).
    - Caveat: such directions exist by the version 1 preprint arXiv:2611.33433v1, without which the theorem may be vacuous; the exponent and mechanism are Newman and Piza's.
12. **Proved by an agent, partly conditional; REFEREED 2026-12-06 (`R20`).** For the same laws, $g(z)-\mathbb EG_{0,z}\geq c\lvert z\rvert_1^{1/18}(\log\lvert z\rvert_1)^{-1/6}$ at vertices whose directions approach a direction of curvature at rate $N^{-1/9}$ up to logarithms; a $c\log N$ bound on anti-diagonal averages; and $g(n\xi)-\mathbb EG_{0,n\xi}\to\infty$ at every interior direction ([nonrandom-fluct/REPORT.md](neon-open-questions/nonrandom-fluct/REPORT.md)).
    - Referees: accepted after a delta check; the worker's fixes accepted after repairs, two of them major ([checks](../../checks/README.md#result-12)).
    - Caveat: not a fixed-direction bound; divergence at every interior direction uses the preprint; the logarithmic bound follows Nakajima and Hassler.
13. **Proved by an agent, partly conditional; REFEREED (`R28`).** Sharper two-scale forms of result 11, among them $\max(\mathbb E\lvert S_{M_N}\rvert,\mathbb E\lvert S_N\rvert)\ge cN^{1/8}(\log N)^{-1/8}$ without second moments, and the bound for every large $n$ under weaker upper hypotheses, such as $\limsup_n\operatorname{Var}S_n/(n\log n)$ below an explicit constant ([all-n-variance/REPORT.md](neon-open-questions/all-n-variance/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after F1, F2 and two delta checks; seven minor repairs pending ([checks](../../checks/README.md#result-13)).
    - Caveat: the bound for every large $n$ without hypotheses is not reached.
14. **Proved by an agent, partly conditional; REFEREED (`R29`).** If the cocycle geodesics from $0$ and $e_1$ at a direction of curvature satisfy $\mathbb P(\lvert\Gamma_0\triangle\Gamma_{e_1}\rvert>r)\le Ar^{-\alpha}$ with $\alpha>1/2$, then (U2) holds, and with `R19` the power law for every large $n$; the Efron–Stein route suggested by the supervisor fails as suggested ([busemann-upper/REPORT.md](neon-open-questions/busemann-upper/REPORT.md)).
    - Referees: REFEREED 2026-12-07; H1, H2 and a delta check accept every claim, four minor repairs pending ([checks](../../checks/README.md#result-14)).
    - Caveat: unconditional (U1) or (U2) is not reached.
15. **Proved by an agent; REFEREED (`R30`).** The conclusions of `R19` for perturbed exponential weights with bounded or Gaussian perturbation and for Gaussian weights; and, for these weights, existence of the point-to-point Busemann limit at differentiability directions without a lower bound on the weights, by arXiv:1908.09040v3, Theorem A.1(l) ([perturbed-exp/REPORT.md](neon-open-questions/perturbed-exp/REPORT.md)).
    - Referees: REFEREED 2026-12-07, after G1, G2 and two delta checks ([checks](../../checks/README.md#result-15)).
    - Caveat: directions of curvature exist by the version 1 preprint arXiv:2611.33433v1.

16. **Proved by an agent, partly conditional; REFEREED (`R31`).** Pimentel's duality between coalescence of cocycle geodesics and exit points of the stationary model holds for general weights, while the properties of Burke type fail for bounded laws; and, unconditionally, $\mathbb P(\lvert\Gamma_0\triangle\Gamma_{e_1}\rvert>r)\le Cr^{-1/4}\log(2+r)$ for $\mathrm{Unif}[0,1]$ and $\mathcal N(0,1)$ at every differentiability direction ([coalescence-exit/REPORT.md](neon-open-questions/coalescence-exit/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after I1, I2 and a delta check; the rejected obstructions are now Proposition 5.1, proved, and Remark 5.2, heuristic; sixteen minor repairs pending ([checks](../../checks/README.md#result-16)).
    - Caveat: the exponent $1/2$ that result 14 needs is not reached; `R14` of Track 3, unrefereed, claims a similar tail.

17. **Proved by an agent, partly conditional; REFEREED (`R32`).** The refereed bounded-weight results `R16`, `R17`, `R18` and `R20` carried to the primary testbeds of `AGENTS.md`: `R16` for Testbeds 1B and 2, `R20`, Theorems 1 and 2, for all three, unconditionally, and `R17` and `R18` under their hypotheses, with the steps that fail listed ([testbeds-refereed/REPORT.md](neon-open-questions/testbeds-refereed/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after J1, J2 and a delta check; four minor repairs pending ([checks](../../checks/README.md#result-17)).
    - Caveat: (H2) is not proved for any testbed; some parts at every interior direction rest on arXiv:2611.33433v1.

18. **Proved by an agent, partly conditional; REFEREED (`R33`).** (H2) is not reached for any primary testbed. Proved instead: for Testbeds 1A and 1B the shift $\phi(\varepsilon)$ of the diagonal shape is convex with two-sided quadratic bounds, every comparison with an affine exponential law from above fails beyond $m\asymp\varepsilon^{-3}$, and each of the three routes tried fails at a named step ([h2-testbed/REPORT.md](neon-open-questions/h2-testbed/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after L1, L2 and a delta check; twelve minor repairs pending ([checks](../../checks/README.md#result-18)).
    - Caveat: (H2), needed by `R17` for the Brownian limit, stays open.

19. **Proved by an agent, partly conditional; REFEREED (`R34`).** (H1) is not reached for any non-integrable law. Conditional on (AC), that the curvature measure of the shape has a nonzero absolutely continuous part, the increments have correlations $O(k^{-1/4+o(1)})$ and $\operatorname{Var}S_n=O(n^{7/4+o(1)})$ at almost every direction where its density is positive, without `arXiv:2611.33433v1`; three other routes fail at named steps ([h1-testbed/REPORT.md](neon-open-questions/h1-testbed/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after M1, M2 and a delta check; eight minor repairs pending ([checks](../../checks/README.md#result-19)).
    - Caveat: (AC) is not known for any non-integrable law; with `R19`, Theorem 3, it would give the power-law variance lower bound for every large $n$.

20. **Proved by an agent, partly conditional; REFEREED (`R35`).** (AC) and two-sided contact are not reached for any non-integrable law. Proved instead: (AC) holds exactly when the directions of curvature have positive Lebesgue measure; two-sided polynomial contact at one direction would give the power-law variance bound for every large $n$, with an explicit exponent; and each of the three routes fails at a named step, including the method of `arXiv:2611.33433v1` ([shape-ac/REPORT.md](neon-open-questions/shape-ac/REPORT.md)).
    - Referees: REFEREED 2026-12-07 after O1, O2 and a delta check ([checks](../../checks/README.md#result-20)).
    - Caveat: the shape regularity that every remaining route needs is a main target of `AGENTS.md`.
21. **Proved by an agent, partly conditional; not refereed (`R36`).** No coalescence exponent above $1/4$ is reached. Claimed: an audit of the sufficient conditions of `R31`, Theorem 1(3), one of which holds at almost every direction, and obstructions to three routes toward an exponent above $1/2$ ([report](neon-open-questions/coalescence-alpha/REPORT.md)).
    - Referees: S1 and S2 reported; Theorem 3(2)(c) rejected (fatal), one fatal and ten major issues in all; repairs not made, stopped at the wind-down ([checks](../../checks/README.md#result-21)).
    - Caveat: some steps use the preprints arXiv:2611.33433v1 and arXiv:2507.08757v2.
22. **Proved by an agent, conditional, with one proved lemma; not refereed (`R37`).** Nondegeneracy $\inf_n\operatorname{Var}S_n/n>0$ follows from a one-sided adjacent-block covariance bound (NC$_\gamma$) with $\gamma<1/4$ and one scale, which `R19` supplies at directions of curvature; the Brownian limit with $0<\sigma_B<\infty$ at the diagonal follows from Gordin's condition. Numerically the adjacent covariance is negative and of order $\log n$ at the diagonal ([report](neon-open-questions/homogenization-lower/REPORT.md)).
    - Referees: T1's report is partial, stopped at the wind-down: Theorems 1 to 3 and Proposition 4 accepted, nine minor repairs not made; Section 7 not checked ([checks](../../checks/README.md#result-22)).
    - Caveat: neither hypothesis is proved for any non-integrable law; directions of curvature exist only by arXiv:2611.33433v1.
23. **Proved by an agent, partly conditional; not refereed (`R38`).** For stationary sequences, two-sided adjacent-block covariance decay gives convergence of $\sigma^2(n)$ at an algebraic rate, and covariance decay alone gives no Gaussian limit; for bounded laws $B(0,e_1)$ and $B(0,e_2)$ are not independent; localization bounds, conditional on (AC), and obstructions to weight-box homogenization with sublinear collar ([report](neon-open-questions/homogenization/REPORT.md)).
    - Referees: none run; stopped at the wind-down ([checks](../../checks/README.md#result-23)).
    - Caveat: no decorrelation bound is proved for any non-integrable law.

So far no failure has been found for laws with $s^5\bar F(s)\to0$ and no atom of mass at least $p_c$ at the top of the support.

## Documents

| File | Contents |
|---|---|
| [kpz_threshold_numerics.md](kpz_threshold_numerics.md) | Main write-up of the heavy-tail threshold (results 3 and 4). Section 8 holds the limits, the pending runs and the predictions recorded in advance. |
| [codex-universality/REPORT.md](codex-universality/REPORT.md) | Whether positive or negative dependence of the increments breaks universality with more than five moments (results 5 and 6). Agent report; `PROMPT.md` is its brief and `log.md` its dated predictions and outcomes. |
| [neon-open-questions/REPORT.md](neon-open-questions/REPORT.md) | Agent report of 2026-12-05 on whether KPZ can fail above five moments without a top atom, and on the two-leg bound (results 7 and 8). `PROMPT.md` is its brief and `log.md` its dated predictions. Theorem 1.1 and Proposition 1.2 REFEREED (`R16`). |
| [neon-open-questions/brownian-limit/REPORT.md](neon-open-questions/brownian-limit/REPORT.md) | Agent report of 2026-12-06 on proving the Brownian limit for one law that is not integrable (result 9). REFEREED, conditional (`R17`). |
| [neon-open-questions/h2-only/REPORT.md](neon-open-questions/h2-only/REPORT.md) | Agent report of 2026-12-06 on removing (H1) (result 10). REFEREED (`R18`). |
| [neon-open-questions/power-variance/REPORT.md](neon-open-questions/power-variance/REPORT.md) | Agent report of 2026-12-06 on power-law lower bounds for the Busemann variance (result 11). REFEREED (`R19`). |
| [neon-open-questions/nonrandom-fluct/REPORT.md](neon-open-questions/nonrandom-fluct/REPORT.md) | Agent report of 2026-12-06 on lower bounds for non-random fluctuations (result 12). REFEREED (`R20`). |
| [neon-open-questions/all-n-variance/REPORT.md](neon-open-questions/all-n-variance/REPORT.md) | Agent report of 2026-12-06 on removing the subsequence from result 11 (result 13). Not refereed. |
| [neon-open-questions/busemann-upper/REPORT.md](neon-open-questions/busemann-upper/REPORT.md) | Agent report of 2026-12-06 on upper bounds on the Busemann variance (result 14). Not refereed. |
| [neon-open-questions/perturbed-exp/REPORT.md](neon-open-questions/perturbed-exp/REPORT.md) | Agent report of 2026-12-06 carrying `R19` to perturbed exponential and Gaussian weights (result 15). Under refereeing. |
| [neon-open-questions/coalescence-exit/REPORT.md](neon-open-questions/coalescence-exit/REPORT.md) | Agent report of 2026-12-06 on coalescence exponents and exit points (result 16). Under refereeing. |
| [busemann_light_tails.md](busemann_light_tails.md) | Write-up of the light-tailed ring study (results 1 and 2): the Exp(1) control, the $k^{-2}$ tail, U[0,1] across ring sizes, the planar check, the Bernoulli scan and the sign rule. |
| [astra_plan_kpz_threshold.md](astra_plan_kpz_threshold.md) | Plan and short proofs written by an agent: the two-leg bound, the Airy-profile implication, and whole-square and through-site lower bounds. Not refereed. `astra_prompt.md` is its brief. |
| [astra_plan_check.md](astra_plan_check.md) | Line-by-line check of every argument the plan labels proved, and of its eight citations. No error was found. This is not an independent referee report. |

The numbers in `busemann_light_tails.md` are printed by `analyze.py`, `check_exp.py`, `scan_analyze.py`, `uniform_fss.py` and `laws_figure.py`, and saved in `data/summary.json`, `data/scan/` and `data/fss_unif.json`.

## Figures

All figures are in `figures/`.

| Figure | Script | Shows |
|---|---|---|
| fig1_variance | `analyze.py` | Busemann variance per unit length on the ring, four light-tailed laws |
| fig2_covariance | `analyze.py` | $C(k)$ and its $k^{-2}$ tail |
| fig3_gaussianity | `analyze.py` | Skewness and kurtosis of window sums |
| fig4_adjacent | `analyze.py` | Dependence between adjacent windows |
| fig5_profiles | `analyze.py` | One stationary Busemann profile per law |
| fig6_planar_check | `analyze.py` | Planar point-to-line computation (`planar_p2l.c`) against the ring |
| fig7_scan | `scan_figure.py` | Bernoulli($p$) scan: diffusivity ratio and $C(1)/C(0)$ |
| fig8_laws | `laws_figure.py` | Sign of $C(1)$ by shape of the density, and spectra of heavy-tailed laws |
| fig9_p2p | `p2p_analyze.py` | Point-to-point KPZ diagnostics by law |
| fig10_octave_gain | `octave_figure.py` | Busemann spectrum and gain per octave: lognormal against Pareto(4.5) |
| fig11_collapse | `collapse.py` | Deviation from Tracy-Widom against the large-weight count |
| fig12_threshold | `threshold_figure.py` | Growth rate of $G_n$ against $\alpha$, Busemann Hurst exponent and point-to-point $\chi$ |
| fig13_gain_collapse | `gain_collapse.py` | $G_n$ against $\Pi_n$, the ratio $C_n=G_n/\Pi_n$, and $\Pi_n$ out to $n=10^{12}$ |
| fss1 to fss4 (`_unif`) | `uniform_fss.py` | U[0,1] across ring sizes up to $L=65536$: spectrum, variance, covariance, relaxation |

The agent report has its own figures in `codex-universality/figures/`.

## Code

| File | Purpose |
|---|---|
| `busemann_ring.c`, `rng_zig.h` | Stationary Busemann increments on a periodic row. The header lists the laws and the usage. |
| `planar_p2l.c` | Independent planar point-to-line check of the ring method |
| `planar_p2p.c` | Point-to-point LPP with paired clipped copies, geodesic geometry and endpoint profile |
| `rngtest.c` | Moment and tail checks of the samplers |
| `laws.py` | Exact tails, means and $\mathbb E(w-c)_+$ of the laws |
| `ringlib.py` | Loading, pooling and jackknife errors for ring output |
| `tune_mu.py`, `scan_one.py` | Diagonal slope $\mu$ by secant or bisection on short rings |
| `run_ring.py`, `run_jobs.py` | Parallel launch of replicas or of a job file |
| `make_jobs.py`, `mk_ring_r2.py`, `p2p_jobs.py`, `ptail_jobs.py` | Job lists, with seeds, for each production run |
| `analyze.py`, `check_exp.py`, `uniform_fss.py`, `scan_analyze.py`, `scan_figure.py`, `laws_figure.py`, `heff_scan.py`, `octave_figure.py` | Ring analysis and figures |
| `p2p_analyze.py`, `clipgain.py`, `onepoint_tail.py`, `collapse.py`, `gain_collapse.py`, `threshold_figure.py` | Point-to-point analysis and figures |

The usage line of each command is in the docstring at the top of its file.

## Data

`data/` holds about 600 MB:
- light-tailed rings: `exp_*`, `gauss_*`, `pexp_*`, `unif_*`;
- planar checks: `planar_*`;
- the Bernoulli and law scan: `scan/`;
- the Gamma and hyperexponential family: `gammafam/`;
- heavy-tailed rings: `heavy/` and `flory/`;
- point-to-point summaries and one chunk per law: `p2p/`.

The full point-to-point samples are on the remote hosts and in the session scratch space. The summaries `data/p2p/p2p_summary*.json` hold every statistic the figures use.

Git holds the JSON summaries but not the raw `*.bin` output, which stays in the Dropbox copy of this folder (`.gitignore`). The same holds for `codex-universality/data/`.

## Open

- Whether $C(k)\sim c/k$ persists for the exact $s^{-5}$ tail, which would give $n\log n$ Busemann variance.
- The two-leg lower bound behind the conditional result 4; the agent reduced it to two open estimates at scale $n^{1/3}$.
- Whether $\sigma_B$ can vanish without a coboundary, for a law with no atom of mass $p_c$ at the top. Result 7 rules out coboundaries but gives only $\log n$ variance.
- An unconditional Brownian limit with $\sigma_B>0$ for any law that is not integrable. Result 9 reduces it to (H1) and (H2), and result 10 gets near-linear variance from (H2) alone. (H2) contains the open $m^{1/3}$ lower bound on diagonal non-random fluctuations, and is not known for any non-integrable law.
- An unconditional power-law lower bound $\operatorname{Var}B^\xi(0,ne_1)\geq cn^\delta$ for all large $n$, for any non-integrable law, in any direction. Result 11 proves it along a subsequence (`R19`), and results 13 and 14 reduce the full statement to upper bounds or to a coalescence exponent above $1/2$.
