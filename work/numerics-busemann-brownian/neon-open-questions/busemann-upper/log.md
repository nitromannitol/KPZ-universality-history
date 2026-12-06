# Research log: Upper bounds on Busemann fluctuations at a direction of curvature

Folder: `work/numerics-busemann-brownian/neon-open-questions/busemann-upper/`

## 2026-12-06 18:00 — Setup, required reading, and Referee E1 repairs

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../power-variance/REPORT.md` (in full), `../all-n-variance/REPORT.md` (in full), `../brownian-limit/REPORT.md` (Sections 1, 2, 4), and referee reports `checks/2026-12-06-power-variance-part-1-referee.md` (D1), `checks/2026-12-06-power-variance-part-2-referee.md` (D2), and `checks/2026-12-06-nonrandom-fluct-part-1-referee.md` (E1).
2. Applied all 25 issues of Referee E1 to `../nonrandom-fluct/REPORT.md` (touching only Verdict, Sections 1 to 3, and Section 8; Sections 4 to 7 untouched), and logged every repair in `../nonrandom-fluct/corrections-2026-12-06.txt`.
3. Target of this folder: for one fixed bounded non-integrable law $F$ on $[a,b]$ with $\mathbb P(\omega_0=b)<p_c$ (such as $\mathrm{Unif}[0,1]$) and one direction of curvature $t_*\in\mathcal E_{\mathrm{curv}}(F)$ with $\xi_*=(t_*,1-t_*)$, prove unconditionally an upper bound on $S_n = B^{\xi_*}(0,ne_1) - n\mu_1$ sufficient for `../power-variance/REPORT.md`, Theorem 3, or `../all-n-variance/REPORT.md`, Theorem 2:
   - (U1) $\operatorname{Var}(S_n) \le C n^{2-\beta}$ ($\beta>0$), or $\limsup_n \operatorname{Var}(S_n)/(n\log n) < 2c_1^{\mathrm{sr}}/\delta_1^{\mathrm{sr}}$;
   - (U2) $\mathbb E|S_n| \le C n^{1-\beta}$ ($\beta>0$), or $\limsup_n \mathbb E|S_n|/\sqrt{n\log n} < c'_1\sqrt{2/\delta_1^{\mathrm{sr}}}$;
   - or any other route yielding an unconditional all-$n$ power-law Busemann variance lower bound at a direction of curvature, or proved obstructions with exact scopes.

## 2026-12-06 18:05 — Initial investigation plan

Priority 1: Audit the Efron–Stein / resampling route in full detail:
- Question 1A: Is $B^{\xi_*}(0,e_1) \in L^2(\mathbb P)$ (or even $L^p(\mathbb P)$ / exponential moments!) provable for bounded non-integrable weights? Wait — let's check this IMMEDIATELY! Can we bound the upper tail $\mathbb P(B^{\xi_*}(0,e_1) > t)$ for bounded weights on $[0,M_0]$? Wait: $B^{\xi_*}(0,e_1) \ge \omega_0 \ge 0$ by recovery! What about the UPPER tail of $B^{\xi_*}(0,e_1)$?!
- Question 1B: Influence bound when resampling a single weight $\omega_z$: does $|B^{\xi_*}(0,ne_1;\omega) - B^{\xi_*}(0,ne_1;\omega^{(z)})| \le M_0 \mathbf 1_{\{z\in\text{pre-coalescence}\}}$ hold with ties, and what is the exact role of the resampled environment?
- Question 1C: What coalescence bound gives (U1), and wait — `../all-n-variance/REPORT.md`, Theorem 3(3), (AV29) ALREADY showed that even in integrable $\mathrm{Exp}(1)$ LPP, $\mathbb E[|\Gamma_0^{\xi}\triangle\Gamma_{e_1}^\xi|] = +\infty$! Check whether Efron–Stein fails even for $\mathrm{Exp}(1)$ or $\mathrm{Geom}(p)$ or $\mathrm{Unif}[0,1]$, AND whether finite-volume / truncated / $L^1$ Pisier / Talagrand / Chatterjee / BKS / Track 3 (`R13`, `R14`, `R15`) bypasses the infinite expected coalescence time!

Priority 2: Explore ALL alternative routes to (U1), (U2), or all-$n$ bounds:
- Route 2A: **Directional Busemann sandwich!** WAIT A SECOND!
  Let's check directional monotonicity of Busemann functions (`arXiv:1510.00859v2`, Lemma 4.1 / Theorem 3.2)!
  If $t_1 < t_* < t_2$, then $B^{\xi_1}(0,ne_1) \ge B^{\xi_*}(0,ne_1) \ge B^{\xi_2}(0,ne_1)$ (check exact direction of inequality!).
  WAIT A MINUTE!! HOLD EVERYTHING!!
  For bounded weights, what do we know at ALMOST EVERY direction $t_1 < t_* < t_2$?!
  By `../power-variance/REPORT.md`, Lemma 4.1(2) (ALREADY REFEREED BY D2!), at Lebesgue-a.e. direction $\xi \in \operatorname{ri}U$, $\mathbb E|B^\xi(0,Le_1) - L\mu_1(\xi)| \le C(\xi) L^{4/5}(\log_2(2L))^{1/5}$!
  AND what is $\mu_1(\xi_1) - \mu_1(\xi_2)$?! As $t_1 \uparrow t_*$ and $t_2 \downarrow t_*$, if $t_*$ is a differentiability point, $\mu_1(\xi_1) - \mu_1(\xi_2) \to 0$!
  WAIT A SECOND!! Does sandwiching $B^{\xi_*}(0,ne_1)$ between $B^{\xi_1}(0,ne_1)$ and $B^{\xi_2}(0,ne_1)$ work? Only if $\mu_1(\xi_1) - \mu_1(\xi_2)$ shrinks polynomially in $n$ — which needs upper regularity of $\mu_1$ at $t_*$ (Wait: OR can we pick $t_1, t_2$ using Vitali weak $(1,1)$?! Let's check!).
  WAIT A SECOND!! Even better: what about $B^{\xi_*}(0,e_1) \in L^p(\mathbb P)$ via directional sandwiching between $B^{\xi_1}$ and $B^{\xi_2}$ or via line-exit representation?!
- Route 2B: **Upper tail and $L^p$ moments of $B^{\xi_*}(0,e_1)$ for bounded weights!**
- Route 2C: **Track 3 (`R13`, `R14`, `R15`)**: check `work/track-3-coalescence/` (`strip-coalescence-lpp.md`, `unrestricted-coalescence-lpp.md`, `profile-increments-lpp.md`) to see what quantitative coalescence and profile-increment bounds exist and whether they work for bounded weights (like $\mathrm{Unif}[0,1]$) and at a direction of curvature!
- Route 2D: **Passage-time concentration / horizontal increments of $G_{0,v_k} - G_{ne_1,v_k}$** vs Busemann limits!
- Route 2E: **Negative association / FKG / monotonicity / queueing / $L^1$ Pisier / Efron-Stein on truncated or smoothed functionals!**
- Route 2F: **Can we bound $\operatorname{Var}(S_n)$ or $\mathbb E|S_n|$ at ONE direction of curvature $t_* \in \mathcal E_{\mathrm{curv}}(F)$ without requiring it at ALL $t_* \in \mathcal E_{\mathrm{curv}}(F)$?!** Look at the question again:
  "For one fixed bounded law that is not integrable, for example $\mathrm{Unif}[0,1]$, and one direction $\xi_*$ of curvature, prove unconditionally an upper bound of the form that one of the theorems above needs: (U1), (U2), or the bound of `../all-n-variance/REPORT.md`, Theorem 2."
  WAIT A SECOND! Can we prove that SOME direction of curvature has better properties, OR does Track 2 (`RO-1`, `RO-2`) / `all-n-variance` Theorem 3(2) block purely deterministic shape arguments while probabilistic LPP arguments might work?
- Route 2G: **What about $L^p$ moments ($p>2$) or sub-Gaussian / sub-exponential tails of $B^{\xi_*}(0,e_1)$ for bounded weights?** Wait — if $B^{\xi_*}(0,e_1) \in L^2(\mathbb P)$ is currently listed as OPEN in `../power-variance/REPORT.md` (and Referee D1 listed it as open!), let's check immediately whether $B^{\xi_*}(0,e_1) \in L^p(\mathbb P)$ is TRUE and PROVABLE for bounded weights at $t_* \in \mathcal E_{\mathrm{curv}}(F)$ or at EVERY direction!!
