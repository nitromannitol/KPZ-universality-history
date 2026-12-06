# Progress Log

Chronological record of repository milestones, parallel research tracks, referee audits, and commits.

## Summary for Ahmed (kept current by the supervisor on suna; last update 2026-12-06 13:35 EST)

- **Running.** Worker `lpp-neon` (agy, Gemini 4 Neon, xhigh) since 13:05 on [power-variance/PROMPT.md](work/numerics-busemann-brownian/neon-open-questions/power-variance/PROMPT.md): an unconditional power-law lower bound $\operatorname{Var}B^\xi(0,ne_1)\ge cn^\delta$ for one non-integrable bounded law, preferably by proving (H2) or (H2$_\alpha$), $\alpha>1/5$; the fallback route is Proposition 1.3 of the open-questions report plus a wandering bound at a direction of global lower quadratic contact. Second delta check of result 7 (`lpp-referee-a-delta2`) since 13:30. First partial result of the worker, unrefereed: at every direction of global lower quadratic contact, for bounded laws with top mass below $p_c$, $\limsup_n\operatorname{Var}B^{\xi}(0,ne_1)/(n^{1/4}(\log n)^{-1/4})>0$; it is trying to get the bound for all large $n$.
- **Next, one referee at a time.** Referee C1 and C2 on result 10; second delta check of result 9 after the author applies its round-2 repairs, which are queued for it.
- **Claims and labels.** Result 7 ([neon-open-questions/REPORT.md](work/numerics-busemann-brownian/neon-open-questions/REPORT.md), Theorem 1.1 and Proposition 1.2): proved by an agent; for laws bounded below with a moment above 4, $\operatorname{Var}B(0,ne_1)\ge c\log n$ and no coboundary; for Gaussian weights conditional on existence of the Busemann limit. Result 9 ([brownian-limit/REPORT.md](work/numerics-busemann-brownian/neon-open-questions/brownian-limit/REPORT.md)): Brownian limit with $\sigma_B>0$ conditional on (H1) and (H2). Result 10 ([h2-only/REPORT.md](work/numerics-busemann-brownian/neon-open-questions/h2-only/REPORT.md), finished 12:58): from (H2) alone, $\max_{cm^{1/3}\le n\le2m}\operatorname{Var}S_n/n\ge c/(\log m)^2$; the Brownian limit under (H2) plus conditions weaker than (H1); (H2) for Exp(1); finite-scale results for $\min(\mathrm{Exp}(1),K)$ up to $m\le e^{3K/4}$. Nothing new is refereed yet.
- **Referee decisions.** Result 7: referee A accepted the seven mathematical claims, five after minor repairs, and rejected the report's opening summary for dropping the Busemann existence hypothesis; after the repairs a delta check accepted all eight claims, four after seven more minor repairs (attributions, locators, wording), now applied. Result 9: referee B found that (H1) and (H2) do give $\sigma_B>0$ and rejected no claim; 22 repairs, two major, applied; the delta check accepted all fourteen claims, several after twelve more minor repairs. Lemma 2.1 there is known (Cator and Pimentel, arXiv:0901.2450v3, Proposition 3.2). (H2) contains the open diagonal $m^{1/3}$ non-random fluctuation lower bound, so results 9 and 10 move the problem onto that estimate.
- **Note.** The Claude login on suna expires around 2026-12-08; it needs `/login` before then, or the supervisor and referees stop.

## 2026-11-18

- **10:20–11:02 EST — Project scoping & baseline audit:**
  - Created `LPP/` and audited `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman` to ensure all targets are strictly beyond qualitative $C^1$, qualitative strict convexity, A1 geodesic theorems, and conditional `(Curv) => Var <= C n^{1-eps}`.
  - Recorded initial baseline and sanity-check controls `RO-1` through `RO-5` in [RULED-OUT.md](RULED-OUT.md) and [notes/2026-11-18-scoping-lpp-vs-fpp.md](notes/2026-11-18-scoping-lpp-vs-fpp.md).
- **11:15 EST — Repository initialization & Round 1 parallel launch:**
  - Initialized private GitHub repository `nitromannitol/LPP`.
  - Launching four parallel author tracks:
    - **Track 1A (`work/track-1a-curvature/`):** Quantitative curvature `(Curv)` / $C^{1,1}$ upper contact & unconditional variance power saving in Perturbed Exponential LPP ($\omega_v = \mathrm{Exp}(1) + \varepsilon V_v$) and near-axis Gaussian LPP, plus clean verification of the directed `CurvatureVariance` transfer.
    - **Track 1B (`work/track-1b-gaussian-ou/`):** Direct OU / Nash square-root interpolation ($\operatorname{Var} F_{n,m} \le C\sqrt{\mathcal E_{n,m}\mathcal H_{n,m}}$) and chaos/variance bounds in native discrete Gaussian LPP ($\omega_v \sim \mathcal N(0,1)$).
    - **Track 2 (`work/track-2-shape-moduli/`):** Quantitative polynomial shape moduli ($|h|^p$ lower concavity and $C^{1,\alpha}$ upper differentiability), sublinear power geodesic wandering $O(n^\xi)$ ($\xi<1$), and power-law diagonal variance lower bounds $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$.
    - **Track 3 (`work/track-3-coalescence/`):** Quantitative coalescence exponent $> 1/2$ and profile-increment variance power saving $\operatorname{Var}(L(0,(n,k)) - L(0,(n,0))) \le C k^{2-\theta}$ using planar directed tree monotonicity and queuing/Busemann cocycles.
- **12:05 EST — Track 1B Round 1 completed (`CLAIMED`, `R1`–`R4`, `RO-6`–`RO-7`); referee launched:**
  - Author completed [gaussian-lpp-reduction.md](work/track-1b-gaussian-ou/gaussian-lpp-reduction.md), [ou-overlap-analysis.md](work/track-1b-gaussian-ou/ou-overlap-analysis.md), and [checkpoint.md](work/track-1b-gaussian-ou/checkpoint.md).
  - Registered `R1`–`R4` in [RESULTS.md](RESULTS.md) and `RO-6`–`RO-7` in [RULED-OUT.md](RULED-OUT.md); launched fresh-context independent referee (`checks/track-1b-round1-check.md`).
- **12:28 EST — Track 1A Round 1 completed (`CLAIMED`, `R5`–`R8`, `RO-8`–`RO-10`); referee launched:**
  - Author completed [finite-scale-curvature-variance.md](work/track-1a-curvature/finite-scale-curvature-variance.md), [fixed-direction-curvature.md](work/track-1a-curvature/fixed-direction-curvature.md), and [checkpoint.md](work/track-1a-curvature/checkpoint.md).
  - Registered `R5`–`R8` in [RESULTS.md](RESULTS.md) and `RO-8`–`RO-10` in [RULED-OUT.md](RULED-OUT.md); launched fresh-context independent referee (`checks/track-1a-round1-check.md`).
- **12:37 EST — Track 1B Round 1 referee report completed (`ACCEPT WITH LOCAL REPAIRS`):**
  - Independent referee report [checks/track-1b-round1-check.md](checks/track-1b-round1-check.md) verified all core mechanisms of `R1`–`R4` and `RO-6`–`RO-7` and listed 6 local proof/quantifier repairs (`M1`–`M6`); author dispatched to apply repairs and log `corrections-2026-11-18.txt`.
- **12:44 EST — Track 2 Round 1 completed (`CLAIMED`, `R9`–`R12`, `RO-11`–`RO-13`); referee launched:**
  - Author completed [differentiability-modulus.md](work/track-2-shape-moduli/differentiability-modulus.md), [concavity-modulus.md](work/track-2-shape-moduli/concavity-modulus.md), [wandering-and-lower-bounds.md](work/track-2-shape-moduli/wandering-and-lower-bounds.md), and [checkpoint.md](work/track-2-shape-moduli/checkpoint.md).
  - Registered `R9`–`R12` in [RESULTS.md](RESULTS.md) and `RO-11`–`RO-13` in [RULED-OUT.md](RULED-OUT.md); launched fresh-context independent referee (`checks/track-2-round1-check.md`).
- **12:55 EST — Track 1B promoted to `REFEREED` (`R1`–`R4`, `RO-6`–`RO-7`):**
  - Author applied all 12 repairs (`M1`–`M6`, `C1`–`C2`, `m1`–`m4`) in [corrections-2026-11-18.txt](work/track-1b-gaussian-ou/corrections-2026-11-18.txt); independent referee verified all changes in [checks/track-1b-delta-check.md](checks/track-1b-delta-check.md) (`ACCEPT`, zero residual issues). Promoted `R1`–`R4` and `RO-6`–`RO-7` to **`REFEREED`**.
- **13:09 EST — Project PAUSED at Ahmed's request (zero running agents or tasks):**
  - Terminated all active subagents cleanly. Before pause, Track 3 had completed all three Round 1 proof files on disk ([strip-coalescence-lpp.md](work/track-3-coalescence/strip-coalescence-lpp.md), [unrestricted-coalescence-lpp.md](work/track-3-coalescence/unrestricted-coalescence-lpp.md), [profile-increments-lpp.md](work/track-3-coalescence/profile-increments-lpp.md)); saved [work/track-3-coalescence/checkpoint.md](work/track-3-coalescence/checkpoint.md) and registered `R13`–`R15` and `RO-14`–`RO-16` as `CLAIMED` (unrefereed).
  - **Paused status:** Track 1B (`R1`–`R4`, `RO-6`–`RO-7`) is **`REFEREED`**. Tracks 1A (`R5`–`R8`, `RO-8`–`RO-10`), 2 (`R9`–`R12`, `RO-11`–`RO-13`), and 3 (`R13`–`R15`, `RO-14`–`RO-16`) have complete Round 1 author proofs on disk marked **`CLAIMED` (unrefereed)**.
  - **To resume:** Launch fresh-context independent referees (`checks/track-1a-round1-check.md`, `checks/track-2-round1-check.md`, `checks/track-3-round1-check.md`) before promoting `R5`–`R15` or building Round 2 on them.

## 2026-11-19

- **08:02 EST — Candid Round 1 triage & full pause handoff saved:**
  - Wrote [notes/2026-11-19-assessment-and-handoff.md](notes/2026-11-19-assessment-and-handoff.md) recording the strict assessment of `R1`–`R15` against flagship fixed-law bulk problems, pre-referee audit items (including the Step 4 `(FC2)` scale $N_{\max}^{3/2}$ and $+Ms\delta_0$ note in `finite-scale-curvature-variance.md` and `R6 -> R10, R12(i)` cross-track exponent upgrades), and concrete Round 2 options.
  - Confirmed `0` active subagents and `0` running background tasks; committed and pushed everything to `git@github.com:nitromannitol/LPP.git`.

## 2026-12-04

- **18:05 EST — Numerical check: Tracy–Widom GUE fluctuations in exponential LPP and exponential FPP (numerical, at Ahmed's request):**
  - Added [work/numerics-tracy-widom/](work/numerics-tracy-widom/README.md): C simulators for exponential LPP $L(n,n)$ ($n = 25$ to $3200$, $99{,}984$ samples per $n$ and $39{,}984$ at $n = 3200$) and exponential FPP $T(0,ne_1)$ ($n = 32$ to $1024$), $F_2$ by Bornemann's quadrature, analysis, tables, three figures, raw samples, and `reproduce.sh`.
  - LPP: KS distance to $F_2$ decays like $n^{-0.66}$ over $25 \le n \le 400$, matching the proved $n^{-2/3}$ rate (Johansson 2000, Theorem 1.6; El Karoui 2006, Theorem 2); no rejection for $n \ge 800$.
  - FPP: standardized skewness drifts from $+0.01$ to $-0.20$ toward $-0.224$; the limit is not settled at these sizes. Summary added to [README.md](README.md) under "Numerical Checks".

## 2026-12-06

- **11:30 EST: Supervisor on suna, first round.** The supervisor (Claude Opus 5.5, xhigh) took over coordination under [notes/2026-12-06-suna-supervisor-brief.md](notes/2026-12-06-suna-supervisor-brief.md). Worker `lpp-neon` is running on `h2-only/`. Wrote the referee briefs [A](scripts/suna/briefs/2026-12-06-referee-A.md) and [B](scripts/suna/briefs/2026-12-06-referee-B.md), and launched referee A in `lpp-referee-a` on Theorem 1.1 and Proposition 1.2 of `neon-open-questions/REPORT.md` (result 7, unrefereed). Referee B, on result 9, is queued.
- **11:38 EST: Referee A finished** ([checks/2026-12-06-neon-theorem-1-1-referee.md](checks/2026-12-06-neon-theorem-1-1-referee.md)). Theorem 1.1, parts 1 to 3, and Proposition 1.2, parts 1 to 3: accepted, five of the seven after minor repairs. The verdict paragraph of the report: rejected as written, issue 1, major, for dropping the Busemann existence hypothesis. Result 7 stays unrefereed until the repairs pass a delta check.
- **11:58 EST: Referee B launched** in `lpp-referee-b` on result 9. Repairs of referee A sent to `lpp-neon`, to be listed in `neon-open-questions/corrections-2026-12-06.txt`, together with a reminder to write `h2-only/REPORT.md` and `log.md`.
- **12:06 EST: Repairs to result 7 applied** by `lpp-neon`, listed in [corrections-2026-12-06.txt](work/numerics-busemann-brownian/neon-open-questions/corrections-2026-12-06.txt), committed by the backstop as `ef077ba`. No statement weakened.
- **12:17 EST: Referee B finished** ([checks/2026-12-06-brownian-limit-referee.md](checks/2026-12-06-brownian-limit-referee.md)). Result 9: (H1) and (H2) give $\sigma_B>0$; Lemma 2.1, Lemma 2.2, Theorem 2 part 1, Theorem 4 parts 1 and 4 accepted; the rest accepted after repairs; 22 issues, two major (Remark 4.1 for Gaussian weights; labels in the Exp(1) paragraph). Lemma 2.1 is known. Result 9 stays unrefereed until a delta check.
- **12:28 EST: Delta check of result 7 launched** in `lpp-referee-a-delta` on commit `ef077ba`. Referee B's repairs sent to `lpp-neon` at 12:30.
- **12:37 EST: Delta check of result 7 finished** ([checks/2026-12-06-neon-theorem-1-1-delta-check.md](checks/2026-12-06-neon-theorem-1-1-delta-check.md)). All eight claims accepted, four after seven new minor repairs. The author applied them at 12:58, listed under round 2 in `corrections-2026-12-06.txt`. Result 7 stays unrefereed until a second delta check.
- **12:58 EST: h2-only task finished** ([h2-only/REPORT.md](work/numerics-busemann-brownian/neon-open-questions/h2-only/REPORT.md)), result 10, partly conditional, unrefereed. Referee B's repairs to result 9 were applied by 12:54 (`87517bf`). Delta check of result 9 launched in `lpp-referee-b-delta`.
- **13:05 EST: `lpp-neon` restarted** in a new conversation on [power-variance/PROMPT.md](work/numerics-busemann-brownian/neon-open-questions/power-variance/PROMPT.md).
- **13:17 EST: Delta check of result 9 finished** ([checks/2026-12-06-brownian-limit-delta-check.md](checks/2026-12-06-brownian-limit-delta-check.md)). All fourteen claims accepted, several after twelve new minor repairs; one changes the constant $2K_0$ to $5K_0$ in Step 5 of Theorem 2 without changing (BL18). The repairs are queued for `lpp-neon` at its next break. Result 9 stays unrefereed.
- **13:30 EST: Second delta check of result 7 launched** in `lpp-referee-a-delta2` on commit `fb239f1`. Brief for referee C1 on result 10 written.
