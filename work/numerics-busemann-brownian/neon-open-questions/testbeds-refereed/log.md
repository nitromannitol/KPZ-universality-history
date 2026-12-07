# Log: `testbeds-refereed`

## 2026-12-06 22:00 EST — Initialization and pre-task G2 repairs

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, and `RULED-OUT.md` at repository root.
2. Read `../perturbed-exp/REPORT.md` in full, `../REPORT.md` Section 1, `../brownian-limit/REPORT.md`, `../h2-only/REPORT.md`, and `../nonrandom-fluct/REPORT.md`.
3. Read all 17 required referee reports in `checks/`:
   - `2026-12-06-perturbed-exp-part-1-referee.md` (G1) and `2026-12-06-perturbed-exp-part-2-referee.md` (G2)
   - `2026-12-06-neon-theorem-1-1-referee.md`, `-delta-check.md`, `-delta-check-2.md`, `-delta-check-3.md`
   - `2026-12-06-brownian-limit-referee.md`, `-delta-check.md`, `-delta-check-2.md`
   - `2026-12-06-h2-only-part-1-referee.md` (C1), `-part-2-referee.md` (C2), `-delta-check.md`, `-delta-check-2.md`, `-delta-check-3.md`
   - `2026-12-06-nonrandom-fluct-part-1-referee.md` (E1), `-part-2-referee.md` (E2), `-delta-check.md`
4. Applied Referee G2's issues 1 to 10 verbatim (where exact text was given) to `../perturbed-exp/REPORT.md` and appended them to `../perturbed-exp/corrections-2026-12-06.txt` under heading `Round 2, referee G2`, editing nothing else. Verified diff stats via `git diff --stat`.
5. Plan for `testbeds-refereed/REPORT.md` across Testbed 1A ($\mathrm{Exp}(1)+\varepsilon V_v$, $V_v\in[a_V,b_V]$, $\operatorname{Var}(V_0)>0$), Testbed 1B ($\mathrm{Exp}(1)+\varepsilon V_v$, $V_v\sim\mathcal N(0,1)$), and Testbed 2 ($\omega_v\sim\mathcal N(0,1)$):
   - Target 1: `R16` (`../REPORT.md`, Theorem 1.1 and Proposition 1.2) — verify what is already covered vs. what is genuinely new (Testbeds 1B and 2 for existence without lower bound; Proposition 1.2(3) automatic vacuousness for unbounded-above laws).
   - Target 2: `R20` (`../nonrandom-fluct/REPORT.md`, Lemmas 2.1, 2.2, 3.1 and Theorems 1, 2, 3, 4) — check every boundedness/nonnegativity step across all four theorems, especially Theorem 1 (tubes, concentration, truncation loss $0\le G'_{0,d_K}-Y_K^{\mathrm{tube}}$ without bounded weights!), Theorem 2 (corridors of weights near $b$ fails since $b=+\infty$! Must check whether corridors of weights above $f(1/2)+\delta_0$ work with unbounded weights!), Theorem 2(3) (geodesics/ancestors without lower bound in `arXiv:1908.09040v3`!), Theorem 3 (using `../perturbed-exp/REPORT.md` Theorem 3 and Lemma 4.1, and backward-cone concentration), Theorem 4.
   - Target 3: `R17` (`../brownian-limit/REPORT.md`, Lemmas 2.1, 2.2, Theorems 1, 2, 3, 4, Remark 4.1 replacement) and `R18` (`../h2-only/REPORT.md`, Lemma 1.1, Theorems 1, 2, 3, 4) — check every boundedness/lower-bound step, especially (BL6)-(BL8) replaced by `../perturbed-exp/REPORT.md` (PE7)-(PE9) and diagonal mean-rate bound, recovery coarsening replaced by `../perturbed-exp/REPORT.md` Lemma 2.1(2) with remainder $R_{m,a}$ in Lemma 1.1(3) and Theorem 2 (both (H2) and (H2$_\alpha$)!), and whether (H2) can hold for Testbed 1A or Testbed 1B by comparison with `R18` Theorem 3(1) for $\mathrm{Exp}(1)$!
   - Target 4: Explicitly record every failing step with its exact scope.

## 2026-12-06 22:15 EST — Parked pending `../fixes/PROMPT.md`

1. Derived and arithmetic-checked (via Python under `nice -n 10`) the full proof blueprints for:
   - Shared Preliminary Lemma 1.1: point-to-point variance bound $\operatorname{Var}(G_{0,x})\le 2\min(C_+,C_-)(a+b+1)$ from (PE7); Bernstein maximal $L^2$ bound; dyadic diagonal non-random fluctuation bound $0\le g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}]\le 2M_{\mathrm{shape}}+(56\sqrt{2C_+\log 2}+16/\lambda_+)\sqrt{m\log_2(2m)}$ without `arXiv:2611.33433v1`; lower bound $\liminf m^{-1}\mathbb E[G_{(0,0),(k_m,m-1)}]\ge g(1+u,1)$ without weight nonnegativity or `arXiv:2611.33433v1`; canonical point-to-point limit cocycle $B^\xi$ via `arXiv:1908.09040v3` Theorem A.1 and `arXiv:1810.03580v2` Theorems 4.4 and 4.8.
   - `R16` for Testbeds 1B and 2 (noting Testbed 1A is already covered by `R16`).
   - `R20` Theorems 1, 2, 3, and 4(4)(a) for Testbeds 1A, 1B, and 2 (Cauchy–Schwarz truncation loss $O(K^{-4})$ for (NF5); arbitrary threshold $f(1/2)+\delta_0$ and Cauchy–Schwarz lower bound on $\mathcal E_k^c$ for Theorem 2(1)–(2); `arXiv:1908.09040v3` Theorems A.1 and A.4 and Remark A.5 for Theorem 2(3) without lower bound; `../perturbed-exp/REPORT.md` Lemma 4.1 and Theorem 3 for Theorem 3).
   - `R17` Theorem 2 for Testbeds 1A, 1B, and 2, Theorems 1 and 3 for Testbeds 1B and 2, and full replacement of Remark 4.1.
   - `R18` Lemma 1.1, Theorems 1, 2, and 3(3) for Testbeds 1A, 1B, and 2 (keeping recovery-coarsening remainder $Z_L$ in $L^2(\mathbb P)$ for all $q\ge 2$); plus finite-scale `(H2)` and near-linear diagonal Busemann variance up to $m\asymp\Lambda_{\widetilde V}(\varepsilon)^{-3/2}$ for Testbeds 1A and 1B and a 7-vertex resampling strict-comparison obstruction ruling out asymptotic `(H2)` at fixed $\varepsilon>0$ via monotone upper domination from any affine exponential law $s\,\mathrm{Exp}(1)+c$.
2. Stopped before writing the full `REPORT.md` upon receiving supervisor instruction to execute `../fixes/PROMPT.md` and `notes/2026-12-06-supervisor-addendum-fix-mistakes.md` ahead of `testbeds-refereed/`. Parked `REPORT.md` with current status; will resume once `../fixes/` is finished or stuck.
