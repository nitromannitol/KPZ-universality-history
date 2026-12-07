# Busemann increments and point-to-point fluctuations of planar LPP, by weight law

**Status, 2026-12-06.** Numerical and heuristic, with one elementary proved lemma. Five agent results are refereed: results 6 and 7; results 9 and 10, which are partly conditional; and the main theorems of result 11. Results 12 to 14 are not, and fresh referees are checking them one at a time. Everything except raw simulation output is on GitHub.

## Agents and where they run

Since 2026-12-06 the agents of this study run on `suna`, under a supervisor. The Mac sessions are closed. Agents write only in their own folder and never commit. The supervisor commits and pushes at each milestone and at least every hour, and a backstop script pushes the agent folders every 45 minutes ([scripts/suna/](../../scripts/suna/README.md)).

| Agent | Where | Folder | Task | State |
|---|---|---|---|---|
| Supervisor: Claude Opus 5.5, effort xhigh | suna, tmux `lpp-supervisor` | repository root; brief [notes/2026-12-06-suna-supervisor-brief.md](../../notes/2026-12-06-suna-supervisor-brief.md) | Runs the workers and referees, keeps the READMEs current, commits and pushes | running |
| Worker: agy, Gemini 4 Neon, effort xhigh | suna, tmux `lpp-neon` | [neon-open-questions/perturbed-exp/](neon-open-questions/perturbed-exp/PROMPT.md) | First referee E2's 27 repairs to result 12; then the conclusion of `R19` for perturbed exponential weights, unconditionally for bounded perturbations, and for Gaussian weights conditional on existence of Busemann limits | running since 2026-12-06 19:26 |
| Same worker, previous tasks | suna | [busemann-upper/](neon-open-questions/busemann-upper/REPORT.md); [all-n-variance/](neon-open-questions/all-n-variance/REPORT.md); repairs to results 10, 11 and 12 | Upper bounds on the Busemann variance (result 14); removing the subsequence from result 11 (result 13); repairs | result 14 finished 19:02, frozen at `f14572a`; result 13 frozen at `91b8305`; last repairs to results 10 and 11 frozen at `f14572a`; E1's repairs to result 12 applied |
| Same worker, repairs | suna | [h2-only/](neon-open-questions/h2-only/corrections-2026-12-06.txt), [power-variance/](neon-open-questions/power-variance/corrections-2026-12-06.txt) | Referee C2's 22 repairs to result 10 and referee D1's 16 repairs to result 11 | finished 2026-12-06 16:20, frozen at commit `cd8a45f` |
| Same worker, previous task | suna | [neon-open-questions/nonrandom-fluct/](neon-open-questions/nonrandom-fluct/REPORT.md) | A lower bound of power order on the non-random fluctuations $g(n\xi)-\mathbb EG_{0,n\xi}$ for one non-integrable bounded law | finished 2026-12-06 15:55 (result 12), frozen at `cc5a0b3`; not refereed |
| Same worker, task before | suna | [neon-open-questions/h2-only/](neon-open-questions/h2-only/REPORT.md) | Apply referee C1's 22 repairs to result 10 | finished 2026-12-06 14:50, frozen at commit `f0bc50e`; awaits a delta check |
| Same worker, previous task | suna | [neon-open-questions/power-variance/](neon-open-questions/power-variance/REPORT.md) | An unconditional power-law lower bound $\operatorname{Var}B^\xi(0,ne_1)\geq cn^\delta$ for one non-integrable bounded law | finished 2026-12-06 14:30 (result 11); not refereed |
| Same worker, earlier task | suna | [neon-open-questions/h2-only/](neon-open-questions/h2-only/REPORT.md) | Drop hypothesis (H1) from the conditional Brownian limit, or prove (H2) for one law | finished 2026-12-06 12:58 (result 10); not refereed |
| Referee A: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-neon-theorem-1-1-referee.md](../../checks/2026-12-06-neon-theorem-1-1-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-A.md](../../scripts/suna/briefs/2026-12-06-referee-A.md) | Referee result 7: Theorem 1.1 and Proposition 1.2 of [neon-open-questions/REPORT.md](neon-open-questions/REPORT.md) | finished 2026-12-06 11:38: claims accepted after minor repairs, verdict paragraph rejected as written; the author applied the repairs at 12:06 ([corrections](neon-open-questions/corrections-2026-12-06.txt)) |
| Referee B: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-brownian-limit-referee.md](../../checks/2026-12-06-brownian-limit-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-B.md](../../scripts/suna/briefs/2026-12-06-referee-B.md) | Referee result 9: Lemmas 2.1 and 2.2 and Theorems 1 to 4 of [brownian-limit/REPORT.md](neon-open-questions/brownian-limit/REPORT.md) | finished 2026-12-06 12:17: (H1) and (H2) give $\sigma_B>0$; no claim rejected; 22 repairs, two major; repairs sent to `lpp-neon` at 12:30 |
| Referee A, delta check: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-neon-theorem-1-1-delta-check.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check.md); brief [scripts/suna/briefs/2026-12-06-referee-A-delta.md](../../scripts/suna/briefs/2026-12-06-referee-A-delta.md) | Check the repairs to result 7 at commit `ef077ba` | finished 12:37: all eight claims accepted, four after seven new minor repairs, which the author applied at 12:58; a second delta check is queued |
| Referee B, delta check: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-brownian-limit-delta-check.md](../../checks/2026-12-06-brownian-limit-delta-check.md); brief [scripts/suna/briefs/2026-12-06-referee-B-delta.md](../../scripts/suna/briefs/2026-12-06-referee-B-delta.md) | Check the repairs to result 9 at commit `87517bf` | finished 13:17: all fourteen claims accepted, several after twelve new minor repairs; these are queued for the author |
| Referee A, second delta check: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-neon-theorem-1-1-delta-check-2.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check-2.md); brief [scripts/suna/briefs/2026-12-06-referee-A-delta2.md](../../scripts/suna/briefs/2026-12-06-referee-A-delta2.md) | Check the round-2 repairs to result 7 at commit `fb239f1` | finished 13:42: Theorem 1.1 and Proposition 1.2 parts 1 and 2 accepted; part 3 accepted after one citation repair, queued for the author |
| Referee C1: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-h2-only-part-1-referee.md](../../checks/2026-12-06-h2-only-part-1-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-C1.md](../../scripts/suna/briefs/2026-12-06-referee-C1.md) | Referee result 10, part 1: Lemma 1.1 and Theorems 2 and 3 at commit `87517bf` | finished 14:22: no proof rejected; two major issues, the unsourced sign of the mean of the GOE Tracy–Widom law and an unproved claim of necessary and sufficient inputs, and 20 minor ones |
| Delta checks of results 7 and 9: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-brownian-limit-delta-check-2.md](../../checks/2026-12-06-brownian-limit-delta-check-2.md), [checks/2026-12-06-neon-theorem-1-1-delta-check-3.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check-3.md); brief [scripts/suna/briefs/2026-12-06-referee-delta-7-9.md](../../scripts/suna/briefs/2026-12-06-referee-delta-7-9.md) | Check the last repairs to result 9 and to Proposition 1.2 part 3 of result 7, at commit `1c39fe0` | finished 14:36: every claim accepted with no further repair to any claim |
| Referee C2: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-h2-only-part-2-referee.md](../../checks/2026-12-06-h2-only-part-2-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-C2.md](../../scripts/suna/briefs/2026-12-06-referee-C2.md) | Referee result 10, part 2: Theorems 1 and 4 at commit `87517bf` | finished 15:20: Theorem 1 accepted after minor repairs; Theorem 4 parts 2 and 4 and the novelty claims of line 91 rejected; repairs queued for the author |
| Referee D1: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-power-variance-part-1-referee.md](../../checks/2026-12-06-power-variance-part-1-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-D1.md](../../scripts/suna/briefs/2026-12-06-referee-D1.md) | Referee result 11, part 1: Theorem 1, Lemma 3.1 and Theorem 2 at commit `6013e99` | finished 15:50: all ten claims accepted, nine after repairs, one of them major, an attribution to Newman and Piza; no unproved hypothesis enters Theorem 2 |
| Referee D2: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-power-variance-part-2-referee.md](../../checks/2026-12-06-power-variance-part-2-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-D2.md](../../scripts/suna/briefs/2026-12-06-referee-D2.md) | Referee result 11, part 2: Lemma 4.1 and Theorems 3 and 4 at commit `6013e99` | finished 16:50: Theorem 3 accepted, part 3 after repairs; Lemma 4.1 part 1 and Theorem 4 part 4 rejected as stated; no known proof of the hypotheses of Theorem 3 found; repairs queued for the author |
| Referee C, delta check: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-h2-only-delta-check.md](../../checks/2026-12-06-h2-only-delta-check.md); brief [scripts/suna/briefs/2026-12-06-referee-C-delta.md](../../scripts/suna/briefs/2026-12-06-referee-C-delta.md) | Check the repairs to result 10 from C1 and C2 at commit `cd8a45f` | finished 17:20: every claim accepted, including the new proof that $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$; nine minor repairs queued for the author |
| Referee E1: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-nonrandom-fluct-part-1-referee.md](../../checks/2026-12-06-nonrandom-fluct-part-1-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-E1.md](../../scripts/suna/briefs/2026-12-06-referee-E1.md) | Referee result 12, part 1: Lemmas 2.1, 2.2 and 3.1 and Theorems 1 and 2 at commit `3171ac5` | finished 17:50: every claim accepted after repairs; four major issues, all overclaims of rate, strength, novelty or independence from the preprint |
| Delta checks of results 10 and 11: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-h2-only-delta-check-2.md](../../checks/2026-12-06-h2-only-delta-check-2.md), [checks/2026-12-06-power-variance-delta-check.md](../../checks/2026-12-06-power-variance-delta-check.md); brief [scripts/suna/briefs/2026-12-06-referee-delta-10-11.md](../../scripts/suna/briefs/2026-12-06-referee-delta-10-11.md) | Check the last repairs to result 10 and D1's and D2's repairs to result 11, at commit `91b8305` | finished 18:20: every theorem of result 10 accepted, two wording repairs left; the main theorems of result 11 accepted, ten minor repairs left in Lemma 4.1(1), Theorem 3(1) and Theorem 4 |
| Referee E2: Claude Opus 5.5, effort xhigh, fresh context | suna, closed | [checks/2026-12-06-nonrandom-fluct-part-2-referee.md](../../checks/2026-12-06-nonrandom-fluct-part-2-referee.md); brief [scripts/suna/briefs/2026-12-06-referee-E2.md](../../scripts/suna/briefs/2026-12-06-referee-E2.md) | Referee result 12, part 2: Theorems 3 and 4 at commit `3171ac5` | finished 19:20: Theorem 3 accepted after repairs; comparison claims and two obstructions rejected; 27 issues, several major |
| Referee F1: Claude Opus 5.5, effort xhigh, fresh context | suna, tmux `lpp-referee-f1` | report `checks/2026-12-06-all-n-variance-part-1-referee.md`; brief [scripts/suna/briefs/2026-12-06-referee-F1.md](../../scripts/suna/briefs/2026-12-06-referee-F1.md) | Referee result 13, Lemmas 2.1 and 3.1 and Theorems 1 and 2, at commit `91b8305` | running since 2026-12-06 19:25 |
| Next referees, queued, one at a time | suna | `checks/`; brief [scripts/suna/briefs/2026-12-06-referee-delta-10-11-12.md](../../scripts/suna/briefs/2026-12-06-referee-delta-10-11-12.md) ready | | One delta check at `9f5fb8a` of the last repairs to results 10 and 11 and of E1's and E2's repairs to result 12; then result 13, Theorem 3; then result 14 |
| Earlier: agy, Gemini 4 Neon | Mac, closed | [neon-open-questions/](neon-open-questions/REPORT.md) and [brownian-limit/](neon-open-questions/brownian-limit/REPORT.md) | Open questions above five moments; the Brownian limit | finished 2026-12-05 and 2026-12-06; not refereed |
| Earlier: Codex, GPT-6.2-Astra, effort max | Mac, closed | [codex-universality/](codex-universality/REPORT.md) | Whether dependence between increments breaks universality | finished 2026-12-05; Section B refereed |

The simulations of rounds 1 and 2 ran on `suna` and `work-comp`. The agy worker runs its own small simulations on `suna`, at most 8 cores.

## The objects

Planar directed last-passage percolation with i.i.d. nonnegative site weights $w$, law $F$, tail $\bar F(s):=\mathbb P(w>s)$, mean $m$ and standard deviation $s_w$.
- $T_n:=L((1,1),(n,n))$, both endpoint weights included, as in [../numerics-tracy-widom/](../numerics-tracy-widom/README.md).
- $I_j:=B((j,0),(j+1,0))$ are the horizontal Busemann increments in the diagonal direction. They are computed as the stationary state of the LPP recursion on a periodic row of length $L$ (`busemann_ring.c`).
- $C(k):=\operatorname{Cov}(I_0,I_k)$, and $\sigma_B^2:=\sum_k C(k)$. A Brownian limit of $n\mapsto B((0,0),(n,0))$ needs $0<\sigma_B^2<\infty$.
- $G_n:=\mathbb E[T_n-T_n^{\rm clip}]/n^{1/3}$, where $T_n^{\rm clip}$ uses the weights $\min(w,c_n)$ with $c_n:=m+2s_wn^{1/3}$.
- $\Pi_n:=n^{4/3}\,\mathbb E(w-c_n)_+$ is computed exactly from the law.

The question: for which laws does KPZ scaling hold, meaning Tracy-Widom GUE for $T_n$ at scale $n^{1/3}$, a Brownian Busemann limit, and transversal exponent $2/3$? In particular, is a finite fifth moment the threshold?

## Results

1. **Numerical.** For light-tailed laws the Busemann increments have a Brownian limit whose diffusivity depends on the law.
   - $\sigma_B^2/\operatorname{Var}I_0$ is $1.00$ for Exp(1), $0.58$ for N(0,1), $0.80$ for Exp(1)+N(0,1) and $0.49$ for U[0,1], at $L=4096$.
   - For U[0,1] at $L=65536$ the spectrum has a plateau at about $0.48$.
   - For Exp(1) the ring statistics match the exact Dirichlet law (`check_exp.py`).
   - For the other laws $C(k)\approx-c\,k^{-2}$ for $k\geq8$.
   - Figures 1 to 6 and fss1 to fss4; [busemann_light_tails.md](busemann_light_tails.md).
2. **Numerical.** The sign of $C(1)$ follows the shape of the density across 17 laws.
   - Every log-concave density gives negative correlation, every log-convex density on $(0,\infty)$ gives positive correlation, and Exp(1) gives zero.
   - The rule does not extend to bounded supports. The law of $1-U^k$, $U\sim$ U[0,1], has a log-convex density that increases to the top of $[0,1]$, and gives $C(1)/C(0)=-0.197$ for $k=2$ and $-0.426$ for $k=10$ ([neon-open-questions/REPORT.md](neon-open-questions/REPORT.md), Section 1.3; reproduced with `busemann_ring.c`, model `powtop<k>`).
   - In the Gamma($k$) family the sign changes exactly at $k=1$.
   - For Bernoulli($p$) weights, $\sigma_B^2/\operatorname{Var}I_0$ falls to about $0.011$ at $p=0.7$, below the oriented site percolation threshold $p_c\approx0.7055$.
   - Figures 7 and 8; [busemann_light_tails.md](busemann_light_tails.md), items 6 and 7.
3. **Numerical, with one proved lemma.** For heavy tails the dividing line is $s^5\bar F(s)\to0$, not $\mathbb E w^5<\infty$ ([kpz_threshold_numerics.md](kpz_threshold_numerics.md)).
   - $G_n$ grows like $n^{(5-\alpha)/3}$ for a tail $s^{-\alpha}$. In a family where only $\alpha$ changes, the fitted rates match for $\alpha=4.5$ to $6$.
   - $G_n$ is close to a slowly varying multiple of $\Pi_n$ across 16 laws.
   - Proved (elementary): $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$.
   - Below $\alpha=5$ the exponents are those of the Flory argument.
   - For the exact $s^{-5}$ tail, $G_n$ stays near $0.30$ from $n=256$ to $32768$, and its standard deviation stays near $0.66$.
   - Predictions written down before the runs held for Pareto(5) at all six sizes and for five laws at both $n=16384$ and $n=32768$.
   - Lognormal laws are long crossovers, explained by the effective tail exponent at the cap.
   - Figures 9 to 13.
4. **Conditional.** At $\alpha=5$, a one-point law other than Tracy-Widom follows from a two-leg lower bound that is not proved (Section 5 of the main note, and Section B of [astra_plan_kpz_threshold.md](astra_plan_kpz_threshold.md)).
5. **Numerical.** For the exact $s^{-5}$ tail, $C(k)/C(0)\approx0.032/k$ over lags $16$ to $256$ on rings up to $L=32768$. Such a tail would give $\operatorname{Var}B((0,0),(n,0))\sim n\log n$. For the $s^{-6}$ tail, $C(k)$ decays to $0$ ([codex-universality/REPORT.md](codex-universality/REPORT.md), Section A).
6. **Proved by an agent; REFEREED 2026-12-05.** Laws whose maximum carries mass $p\geq p_c$ break KPZ scaling on the diagonal, with all moments finite.
   - For $p>p_c$ this is the flat edge: the Busemann variance stays bounded and the geodesic can wander a linear distance.
   - At $p=p_c$ the agent constructs a law with bounded Busemann variance at a diagonal that lies on no flat edge.
   - [codex-universality/REPORT.md](codex-universality/REPORT.md), Section B.
   - The referee accepted the Tracy-Widom failure and the $p>p_c$ variance bound. It accepted the $p=p_c$ construction, its single-atom variant and the transversal claims after minor repairs (citations, scope, a factor of 2) ([checks/2026-12-05-numerics-pc-construction-referee.md](../../checks/2026-12-05-numerics-pc-construction-referee.md)). The repairs were applied in two rounds ([codex-universality/corrections-2026-12-05.txt](codex-universality/corrections-2026-12-05.txt)). The referee's second delta check accepted Section B at commit `6368072` ([checks/2026-12-05-numerics-pc-construction-delta-check.md](../../checks/2026-12-05-numerics-pc-construction-delta-check.md), section 5).
   - The $p=p_c$ statements depend on [Georgiou, Rassoul-Agha and Seppäläinen, arXiv:1404.7786v4, Theorem 2.10(b)]. That result is new in a revision of 27 Nov 2026, it has not appeared in a refereed version, and the referee checked its Appendix D only in part. The referee's acceptance covers the argument given that theorem.
   - The numerical tables in Section B and Sections A and C of the agent report were not refereed.

7. **Proved by an agent; REFEREED 2026-12-06.** If the top of the support carries mass below $p_c$ and the Busemann limit exists, which holds in every interior direction for every nondegenerate law that is bounded below with $\mathbb E[(\omega_0^+)^p]<\infty$ for some $p>4$, then the Busemann function has fluctuations of order at least $\sqrt{\log n}$, so $\operatorname{Var}B((0,0),(n,0))\ge c\log n$, and it is not a coboundary. Bounded Busemann variance is equivalent to an $L^2$ coboundary ([neon-open-questions/REPORT.md](neon-open-questions/REPORT.md), Theorem 1.1 and Proposition 1.2).
   - Referee A, 2026-12-06, accepted Theorem 1.1 and Proposition 1.2 after minor repairs: setup, citations, attribution to Bates and Chatterjee's Theorem 3.8, and scope. It rejected the report's verdict paragraph as written, because that paragraph states the result for every law with a density, without the existence hypothesis; for Gaussian weights the result stays conditional on existence of the limit ([checks/2026-12-06-neon-theorem-1-1-referee.md](../../checks/2026-12-06-neon-theorem-1-1-referee.md)). The unconditional form for laws bounded below rests on the preprint arXiv:2611.33433v1, whose proof the referee did not check. The repairs were applied ([corrections](neon-open-questions/corrections-2026-12-06.txt)); the delta check of 12:37 accepted all eight claims, four after seven new minor repairs to attributions, locators and wording ([checks/2026-12-06-neon-theorem-1-1-delta-check.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check.md)). Those were applied at 12:58. The second delta check accepted Theorem 1.1, parts 1 to 3, the existence paragraph, Proposition 1.2, parts 1 and 2, and the report's verdict paragraph at commit `fb239f1`, and Proposition 1.2, part 3, after one repair of a garbled citation sentence ([checks/2026-12-06-neon-theorem-1-1-delta-check-2.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check-2.md)). The proof adapts Bates and Chatterjee, arXiv:1810.03656v5, Theorem 3.8. For laws bounded below the result rests on the version 1 preprint arXiv:2611.33433v1, Theorem 2.1, and Proposition 1.2 part 3 rests on Theorem 2.10(a) of arXiv:1404.7786v4, new in that version; the referees checked their statements, not their proofs. Applying Proposition 1.2 to Busemann functions needs $B(0,e_i)\in L^2$, which no cited source proves. A third delta check accepted Proposition 1.2, part 3, after the citation repair ([checks/2026-12-06-neon-theorem-1-1-delta-check-3.md](../../checks/2026-12-06-neon-theorem-1-1-delta-check-3.md)).
8. **Numerical, from the same report.**
   - Spreading a top atom over width $\varepsilon$ gives $\sigma_B^2\approx0.23\,\varepsilon^2$, curvature of order $\varepsilon$, and wandering exponent $2/3$ at once.
   - The law of $1-U^{20}$ has a positive plateau $\sigma_B^2\approx8.6\times10^{-8}$ at $L=16384$, $61$ standard errors above zero.
   - The two-leg probabilities behind result 4 stay near $0.75$ and $0.93$ out to $n=4096$.
9. **Conditional, proved by an agent; REFEREED 2026-12-06.** For bounded nondegenerate laws, on the diagonal, two estimates give the Brownian limit with $\sigma_B\ge(c_0/C_{\mathrm{BM}})^{3/4}\kappa^{1/4}>0$: the Peligrad–Utev condition (H1), and a lower bound of order $m^{1/3}$ on how far the point-to-line passage time falls below its linear centering (H2) ([neon-open-questions/brownian-limit/REPORT.md](neon-open-questions/brownian-limit/REPORT.md), Theorem 2). Numerically, (H2) holds for U[0,1], Bernoulli(1/2) and Exp(1)+U[0,1]/2 out to $m=4096$ and fails for the two laws with $\sigma_B=0$.
   - Referee B, 2026-12-06, found that (H1) and (H2) do give $\sigma_B>0$ and rejected no claim; it asked for 22 repairs, two of them major: the extension to Gaussian weights in Remark 4.1 is false as written, and the paragraph on (H2) for Exp(1) used numerics to verify a step ([checks/2026-12-06-brownian-limit-referee.md](../../checks/2026-12-06-brownian-limit-referee.md)). Lemma 2.1 is known: Cator and Pimentel, arXiv:0901.2450v3, Proposition 3.2, and the stationary last-passage representation of arXiv:1510.00859v2, (5.7). The referee found no earlier statement of Theorems 1 and 2. (H2) contains the open lower bound $g(m,m)-\mathbb E G_{(0,0),(m,m-1)}\geq c\,m^{1/3}$ on the diagonal non-random fluctuations. The repairs were applied ([corrections](neon-open-questions/brownian-limit/corrections-2026-12-06.txt)); the delta check of 13:17 accepted all fourteen claims, several after twelve new minor repairs, one of which changes a constant in Step 5 of Theorem 2 without changing (BL18) ([checks/2026-12-06-brownian-limit-delta-check.md](../../checks/2026-12-06-brownian-limit-delta-check.md)). A second delta check accepted all fourteen claims at commit `1c39fe0` with no further repair to any claim; one wording repair to a side remark in an attribution paragraph is being applied ([checks/2026-12-06-brownian-limit-delta-check-2.md](../../checks/2026-12-06-brownian-limit-delta-check-2.md)). The result is a reduction: (H1) and (H2) are proved for no non-integrable law, and Theorem 5.5 of Billingsley 1968, used in Step 5, was not checked against a copy.

10. **Proved by an agent, partly conditional; REFEREED 2026-12-06 (`R18`).** A second delta check accepted every theorem at `91b8305` ([checks/2026-12-06-h2-only-delta-check-2.md](../../checks/2026-12-06-h2-only-delta-check-2.md)); one attribution sentence and the order of one clause await repair. Bounded laws, diagonal direction ([neon-open-questions/h2-only/REPORT.md](neon-open-questions/h2-only/REPORT.md)).
   - Conditional on (H2) alone, without (H1) and without assuming $I_0\in L^2$: $\max_{cm^{1/3}\le n\le2m}\operatorname{Var}S_n/n\geq c/(\log m)^2$ for all large $m$, and a power-law lower bound under the weaker (H2$_\alpha$), $\alpha\in(1/5,1/3)$ (Theorem 2).
   - Conditional on (H2) and one of three conditions said to be weaker than (H1), one of them negative association of the increments: the Brownian limit with $\sigma_B>0$ (Theorem 1).
   - Claimed unconditional: (H2) for Exp(1) weights, and, for the bounded law $\min(\mathrm{Exp}(1),K)$, finite-scale (H2) and the near-linear variance bound for $m$ between $C_0K^4$ and $c_7e^{3K/4}$ only (Theorem 3). Referee C1 found that both rest on the sign $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$, which no checked source stated; the author has since added a proof of it from the stationary exponential model, which the delta check accepted ([checks/2026-12-06-h2-only-delta-check.md](../../checks/2026-12-06-h2-only-delta-check.md)), and that the claim in part 3 to isolate necessary and sufficient inputs is not proved; the other steps of Lemma 1.1 and Theorems 2 and 3 survive with minor repairs ([checks/2026-12-06-h2-only-part-1-referee.md](../../checks/2026-12-06-h2-only-part-1-referee.md)). It also found that the dyadic maximal bound (HO4) follows from Wu, arXiv:0711.3674v1, Proposition 1(ii).
   - Four constructions said to show that the $(\log m)^2$ loss and the threshold $\alpha=1/5$ are sharp for the method (Theorem 4).
   - Referee C2 accepted Theorem 1, parts 1 to 3, after minor repairs; parts 1 and 2 are direct consequences of Merlevède, Peligrad and Utev, arXiv:math/0601315v2, Propositions 25 to 27 and 34, and the new part is (HO8) and the bound on $\sigma_B$ as combinations with (H2). It rejected Theorem 4, part 2, whose sequence shares one phase across all coordinates and so is not mixing, Theorem 4, part 4, as a proved statement, and the claims of novelty for the negatively associated case ([checks/2026-12-06-h2-only-part-2-referee.md](../../checks/2026-12-06-h2-only-part-2-referee.md)).
11. **Proved by an agent, partly conditional; REFEREED 2026-12-06 for Theorems 1 and 2, Lemma 3.1, Theorem 3, parts 2 and 3, and Lemma 4.1, part 2 (`R19`).** The delta check accepted these at `91b8305` ([checks/2026-12-06-power-variance-delta-check.md](../../checks/2026-12-06-power-variance-delta-check.md)); Lemma 4.1, part 1, Theorem 3, part 1, and Theorem 4 await ten minor repairs. Bounded laws, directions of global lower quadratic contact ([neon-open-questions/power-variance/REPORT.md](neon-open-questions/power-variance/REPORT.md)).
   - Claimed unconditional, resting on the version 1 preprint arXiv:2611.33433v1 for differentiability of the shape function and existence of the Busemann limit: for every nondegenerate bounded law, the set of directions where the limit shape has global lower quadratic contact is uncountable and accumulates at both axes (Theorem 1).
   - Claimed unconditional, same reliance: if also the top of the support has mass below $p_c$, then at each such direction $\max(\operatorname{Var}B(0,M_Ne_1),\operatorname{Var}B(0,Ne_1))\geq cN^{1/4}(\log N)^{-1/4}$ for all large $N$, with $M_N$ of order $\sqrt{N\log N}$, so $\limsup_n\operatorname{Var}B(0,ne_1)/(n^{1/4}(\log n)^{-1/4})>0$ (Theorem 2). This is a power law along a subsequence, not for all large $n$.
   - Conditional: the bound for all large $n$ under one of three upper-regularity hypotheses, among them $\operatorname{Var}S_n\leq Cn^{2-\beta}$ and $C^{1,\alpha}$ upper contact of the shape at that direction (Theorem 3).
   - Four constructions said to show where each route stops, among them a bounded mixing stationary sequence with all the one-dimensional properties used and variance $O(\log N)$ along a subsequence (Theorem 4).
   - Referee D1 accepted Theorem 1, Lemma 3.1 and Theorem 2 after repairs and found that no unproved hypothesis enters Theorem 2. The directions are the last-passage analogue of the directions of curvature of Newman and Piza; Theorem 1, part 2, follows from Boucheron, Lugosi and Massart; the exponent $1/4$ and the mechanism of Theorem 2 are those of Newman and Piza's variance bound for passage times, transferred to Busemann functions, which the referee found to be new. Theorem 2 is non-vacuous only if the version 1 preprint arXiv:2611.33433v1, Theorem 2.1, holds, since it supplies the nonemptiness of the set of directions ([checks/2026-12-06-power-variance-part-1-referee.md](../../checks/2026-12-06-power-variance-part-1-referee.md)).
   - Referee D2 accepted Theorem 3, the bound for every large $n$ under (U1), (U2) or (U3), the last after repairs, and found no published proof of (U1) or (U2) for bounded non-integrable weights in any direction. It rejected Lemma 4.1, part 1, as stated, repairable by keeping away from the axes; Theorem 4, part 4, because its process is not mixing, for the same reason as in result 10; and the claims that (U1) to (U3) are strictly weaker than (H1) and (H2) ([checks/2026-12-06-power-variance-part-2-referee.md](../../checks/2026-12-06-power-variance-part-2-referee.md)).
12. **Proved by an agent, partly conditional; not refereed; both referees reported and both sets of repairs are applied, frozen at `9f5fb8a` for a delta check.** Non-random fluctuations, bounded laws with top mass below $p_c$ ([neon-open-questions/nonrandom-fluct/REPORT.md](neon-open-questions/nonrandom-fluct/REPORT.md)).
   - Claimed unconditional, without the preprint: near every direction of global lower quadratic contact, in a variant of the set of result 11, $g(z)-\mathbb EG_{0,z}\geq c\lvert z\rvert_1^{1/18}(\log\lvert z\rvert_1)^{-1/6}$ at one of two scales, so the $\limsup$ over $z$ whose direction tends to that direction is positive (Theorem 1). This is not a bound along a fixed direction.
   - Claimed unconditional: a $c\log N$ lower bound on the non-random fluctuations averaged along an anti-diagonal interval, and $g(n\xi)-\mathbb EG_{0,n\xi}\to\infty$ at every interior direction, the diagonal included, using the preprint (Theorem 2).
   - Conditional: bounds for all large $n$ along a fixed direction under $C^{1,\alpha}$ upper contact of the shape, or under concentration below the diffusive scale (Theorem 3); four obstructions (Theorem 4).
   - Referee E1 accepted Lemmas 2.1, 2.2 and 3.1 and Theorems 1 and 2 after repairs. The direction of $z_N$ in Theorem 1 tends to $\xi_*$ at rate $N^{-1/9}$ up to logarithms, not at the stated rate. Theorem 1 does not follow from Newman and Piza, but its ingredients are known in other settings; Theorem 2, parts 1 and 2, follows the method of Nakajima and of Hassler, who proved $\mathbb ET(0,x)-\mu(x)\geq c\sqrt{\log\lvert x\rvert}$ for planar first-passage percolation, so it is not an improvement on them; Theorem 2, part 3, at every interior direction relies on the preprint ([checks/2026-12-06-nonrandom-fluct-part-1-referee.md](../../checks/2026-12-06-nonrandom-fluct-part-1-referee.md)).
13. **Proved by an agent, partly conditional; not refereed.** Removing the subsequence from result 11 ([neon-open-questions/all-n-variance/REPORT.md](neon-open-questions/all-n-variance/REPORT.md)). The goal, a power-law bound for every large $n$ without hypotheses, is not reached.
   - Claimed unconditional: sharper two-scale forms of result 11, Theorem 2, from confinement to one row of the cocycle geodesic; for example $\max(\mathbb E|S_{M_N}|,\mathbb E|S_N|)\ge cN^{1/8}(\log N)^{-1/8}$ without assuming $I_0\in L^2$; and the bound $\mathbb E|B(0,(m,m))-2m\mu|=O(\sqrt{m\log m})$ on the diagonal, with the preprint (Theorem 1, Lemma 3.1).
   - Conditional: the bound for every large $n$ under hypotheses said to be weaker than (U1) to (U3), among them $\limsup_n\operatorname{Var}S_n/(n\log n)$ below an explicit constant (Theorem 2); four obstructions (Theorem 3).
14. **Proved by an agent, partly conditional; not refereed.** Upper bounds on the Busemann variance at a direction of curvature ([neon-open-questions/busemann-upper/REPORT.md](neon-open-questions/busemann-upper/REPORT.md)). The goal, (U1) or (U2) unconditionally, is not reached.
   - Claimed: resampling one weight changes $B^{\xi_*}(0,ne_1)$ by at most the change of that weight, but the effect is not confined to the two geodesics before they meet, by an explicit event for $\mathrm{Unif}[0,1]$; so the Efron–Stein route suggested by the supervisor fails as suggested (Theorem 1).
   - Conditional: if the cocycle geodesics from $0$ and $e_1$ satisfy $\mathbb P(\lvert\Gamma_0\triangle\Gamma_{e_1}\rvert>r)\le Ar^{-\alpha}$ with $\alpha>1/2$, then (U2) holds, and with `R19` the power-law variance bound for every large $n$, for laws such as $\mathrm{Unif}[0,1]$ (Theorem 1).
   - Claimed: an exponential lower tail for $B^\xi(0,e_1)$, and, under a condition on the shape function, an exponential upper tail and all moments (Theorem 2); averaged and sandwich bounds (Theorem 3); five obstructions (Theorem 4).

So far no failure has been found for laws with $s^5\bar F(s)\to0$ and no atom of mass at least $p_c$ at the top of the support.

## Documents

| File | Contents |
|---|---|
| [kpz_threshold_numerics.md](kpz_threshold_numerics.md) | Main write-up of the heavy-tail threshold (results 3 and 4). Section 8 holds the limits, the pending runs and the predictions recorded in advance. |
| [codex-universality/REPORT.md](codex-universality/REPORT.md) | Whether positive or negative dependence of the increments breaks universality with more than five moments (results 5 and 6). Agent report; `PROMPT.md` is its brief and `log.md` its dated predictions and outcomes. |
| [neon-open-questions/REPORT.md](neon-open-questions/REPORT.md) | Agent report of 2026-12-05 on whether KPZ can fail above five moments without a top atom, and on the two-leg bound (results 7 and 8). `PROMPT.md` is its brief and `log.md` its dated predictions. Not refereed. |
| [neon-open-questions/brownian-limit/REPORT.md](neon-open-questions/brownian-limit/REPORT.md) | Agent report of 2026-12-06 on proving the Brownian limit for one law that is not integrable (result 9). Not refereed. |
| [neon-open-questions/h2-only/REPORT.md](neon-open-questions/h2-only/REPORT.md) | Agent report of 2026-12-06 on removing (H1) (result 10). Not refereed. |
| [neon-open-questions/power-variance/REPORT.md](neon-open-questions/power-variance/REPORT.md) | Agent report of 2026-12-06 on power-law lower bounds for the Busemann variance (result 11). Not refereed. |
| [neon-open-questions/nonrandom-fluct/REPORT.md](neon-open-questions/nonrandom-fluct/REPORT.md) | Agent report of 2026-12-06 on lower bounds for non-random fluctuations (result 12). Not refereed. |
| [neon-open-questions/all-n-variance/REPORT.md](neon-open-questions/all-n-variance/REPORT.md) | Agent report of 2026-12-06 on removing the subsequence from result 11 (result 13). Not refereed. |
| [neon-open-questions/busemann-upper/REPORT.md](neon-open-questions/busemann-upper/REPORT.md) | Agent report of 2026-12-06 on upper bounds on the Busemann variance (result 14). Not refereed. |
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
- An unconditional power-law lower bound $\operatorname{Var}B^\xi(0,ne_1)\geq cn^\delta$ for all large $n$, for any non-integrable law, in any direction. Result 11 claims it along a subsequence, unrefereed.
