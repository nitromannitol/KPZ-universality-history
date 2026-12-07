# Log: fixes in the paused proof tracks

## 2026-12-07 04:27 EST

- Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `notes/2026-12-06-supervisor-addendum-fix-mistakes.md`, `../fixes/PROMPT.md`, and `PROMPT.md`.
- Checked `checks/`: Referee N3 (`checks/2026-12-07-track-3-strip-coalescence-referee.md`), Referee N1 (`checks/2026-12-07-track-1a-finite-scale-referee.md`), and Referee N2 (`checks/2026-12-07-track-2-differentiability-referee.md`) are present.
- Initialized `REPORT.md` and `log.md`. Starting with Item 1: Referee N3 on `work/track-3-coalescence/strip-coalescence-lpp.md` (`R13`).

## 2026-12-07 04:42 EST

- Completed all 15 repairs for Referee N3 (`checks/2026-12-07-track-3-strip-coalescence-referee.md`) on `work/track-3-coalescence/strip-coalescence-lpp.md` (`R13`):
  - Issue 1 (Fatal): Replaced the false $4(h-2)M$ strip assertion with the exact proved dichotomy: proved Referee N3's upper bound `(SC20)`, the $M$-independent bounds $Z_Q \le 8(h-1)$ (odd $h$, or even $h$ and odd $L$ via inversion $T(x,y)=(-x,-y)$) and $Z_Q \le 8h-6$ ($2h \le L \le 4h-5$), and resolved the open even-$h$/even-$L$ case by constructing an explicit configuration attaining $Z_Q = 2M$ for every even $h \ge 4$ and even $L \ge 4h-4$ (verified by exact DP in Python and proved analytically).
  - Issue 2 (Major): Fixed Theorem 3(1) hypotheses to $e_x=\{x_1,x_2\}, e_y=\{y_1,y_2\}$ with finite edge-deleted distances, and retained the referee's four-cycle counterexample to the leaf hypothesis.
  - Issues 3 and 4 (Major/Minor): Fixed $R_0 \in [-\infty, \infty)$ over nondegenerate intervals, replaced the false integral formula by the direct one-line $(A-C-x)_+$ identity with $A_{b'} = p_{b'} = -\infty$ at $k=1$, and fixed the parallel-pair tie remark.
  - Issue 5 (Major): Restricted $0 \le r \le n-2$ and supplied the full proof giving $Z(a,a';b,b') = 4(n-r)M$.
  - Issues 6 and 7 (Major): Separated proved vs heuristic bounds in Section 6 (defining $\mu_{h,m}$ and stating the exact narrowed scope of `RO-14`), and rewrote Section 3 attribution including the companion 2026-12-06 FPP working notes.
  - Issues 8 to 15 (Minor): Fixed Step 1 sign typo and reachability, `(SC11)`/`(SC12)`/`(SC15)` elementary ratio proofs, slab starting-level parity and geodesic restriction, added self-contained inductive proof of real-valued positive association, extended Theorem 1 to arbitrary $\varepsilon \ge 0$ and $\sigma_V \ge 0$ via $S_\varepsilon = \max\{1, \sqrt{(2+\varepsilon^2\sigma_V^2)/3}\}$, downloaded `seppalainen_cgm_2009.pdf` into `../sources/` and logged it in `../sources.md`, and checked writing style.
- Wrote `work/track-3-coalescence/corrections-2026-12-07.txt` and added readiness line to `REPORT.md`.
- Next: Read Referee N1 (`checks/2026-12-07-track-1a-finite-scale-referee.md`) and `work/track-1a-curvature/finite-scale-curvature-variance.md` (`R5` to `R7`).

## 2026-12-07 05:05 EST

- Completed all 30 repairs for Referee N1 (`checks/2026-12-07-track-1a-finite-scale-referee.md`) on `work/track-1a-curvature/finite-scale-curvature-variance.md` (`R5` to `R7`):
  - Downloaded and verified `[BM05]` (`bodineau_martin_2005.pdf`), `[LR10]` (`ledoux_rider_2010.pdf`), and `[Zai03]` (`zaitsev_2003_strong_approx.pdf`) in `../sources/` and logged them in `../sources.md`; verified `[AB26a]` and `[AB26b]` locators directly against `main.aux` and `[GL10]` (`gozlan_leonard_transport.pdf`), `[Joh00]`, `[Mar04]`, and `[Ale11]` in `../sources/`.
  - Fixed all 7 major issues (Issues 1, 2, 12, 16, 17, 21, 22) and all 23 minor issues (Issues 3 to 11, 13 to 15, 18 to 20, 23 to 30), including: full $X_2 + X_1$ decomposition and $\mathcal O_2$ MGF proof in Lemma 1.1(1); single-clause $\mathcal G(S)$ with $e^{-S}$ tail and $S_N$ off-event bound in Lemma 2.2 and Theorem 1 Step 2; sub-geodesic increment localization in Steps 2 and 4; polylogarithmic base scale $s_0 \asymp (\log(2+n))^{12}$ in Theorem 2 Step 3; full sub-Gaussian and subexponential two-stage coupling proofs in Theorem 2 Step 2 giving `(FC9)` with $\varepsilon_1 < \min\{1/3, 4\alpha - 1\}$; Sakhanenko strong approximation `[Zai03, Theorem 1]` giving $\tau_0/\sigma$-only constants in `(FC12)` and `(FC13)` and direct coupling proof of `(FC13)` with $\varepsilon_2 < \min\{(1-\eta)/3, 2\eta-1\}$; Lemma 4.1 via `[BM05, p. 3]` + `[LR10, Cor 3 and (1.6)]`; exact Proposition 4(2) neighborhood $[t_n/2, 3t_n/2]$ and half-width; Section 5 heuristic relabeling and display `(FC36)`; and honest baseline classification and attributions.
- Wrote `work/track-1a-curvature/corrections-2026-12-07.txt` and added readiness line to `REPORT.md`.
- Next: Read Referee N2 (`checks/2026-12-07-track-2-differentiability-referee.md`) and `work/track-2-shape-moduli/differentiability-modulus.md` (`R9`).

## 2026-12-07 05:24 EST

- Completed all 17 repairs for Referee N2 (`checks/2026-12-07-track-2-differentiability-referee.md`) on `work/track-2-shape-moduli/differentiability-modulus.md` (`R9`):
  - Issue 1 (Major): Attributed Theorem 1.1 to `[JRS-diff, Theorem 2.1]` (`arXiv:2611.33433v1`), clarified the single-logarithm modulus as the new content, kept the Lemma 3 deduction as a remark.
  - Issue 2 (Major): Recomputed constants at 60-digit precision with `mpmath`: $c_0 \ge 2^{-2{,}217{,}550}$, $\Gamma_0 \le 2^{2{,}217{,}560}$, $\gamma_0 \ge 2^{-2{,}217{,}560}$ (dominated by $C_{\mathrm{RN}}' = \exp(1{,}536{,}640)$).
  - Issues 3 and 4 (Major): Implemented checkpoint subdivision for all level-$j$ attachments ($N_{\mathrm{att}, j} \le 805 B j / T$) and stopping/exit jumps ($N_{\mathrm{stop}} \le 52000 B j_* / T$), keeping extensions within $|r - r(p)| \le s$ (so extended crossings lie in $|r| \le 5 s < R_* s$); consistently re-derived `(DM16)` ($s_0 \ge C_{\mathrm{att}}\alpha^{-16} T^{-16}$), `(DM19)` ($\alpha^{-8} T^{-8}$), $S \le C_4 \alpha^{-192} T^{-192}$, and $\tau \le c_1 a^{384} T^{384}$ (updating `(DM21)` to base $384$).
  - Issue 5 (Major): Deleted connector nets and replaced with direct checkpoint concatenation over all $(S_0/2 + 2)^2$ pairs ($N_{\mathrm{con}} \le 200 C_0 / T$).
  - Issue 6 (Major): Replaced Step 1 with self-contained proofs of `(DM6)` and two-sided `(DM7)` ($C_{\mathcal L} e^{-c_{\mathcal L} t}$) via anti-diagonal slice truncation and `[Gozlan–Léonard 2010]` (checked in `../sources/gozlan_leonard_transport.pdf`); rechecked all downstream union bounds.
  - Issue 7 (Major): Removed the invalid uniform $L^p$ proof for $Z_{N, k}$, stated it as explicit hypothesis `(DM4b)`, relabeled Theorem 2.2 conditional on `(DM4)` and `(DM4b)`, and recorded `(DM4b)` as open in Section 7.
  - Issues 8 and 14 (Major/Minor): Proved Theorem 2.1 discrete concavity in Section 1 Step 2 and combined with Step 1's $X_2 + X_1$ decomposition to upgrade `(DM8)` to $O(|z|_1^{1/2}(\log(2+|z|_1))^{3/2})$, eliminating the unchecked `[Alexander 1997, Theorem 1.8]` from Theorem 2.2.
  - Issues 9 to 13 and 15 to 17 (Minor): Fixed $3q_0/4$, $k \ge 486$, $N_{J_0} = (14\cdot 2^{4J_0+2} + 1)^2$, added full References list with corrected OpenAI Part I locators (`proof of Lemma 5.2`, `Lemma 6.1`) and sup-distance dependence radius $r_{\mathrm{dep}} = 8$, replaced `[Martin 2002, Theorem 2.4]` with `[Martin 2004, Theorem 5.1 and Remark 5.1(ii)]`, started Step 3 concatenation from $o = (-1, -\lceil S_0 \rceil - 2)$, attributed $Z_{N, k} \ge 0$ to `[Seppäläinen 2020, Lemma 4.6]`, and relabeled Section 7 item 1 heuristic with exact `RO-11` scope.
- Wrote `work/track-2-shape-moduli/corrections-2026-12-07.txt` and added readiness line to `REPORT.md`.
- Next: Check `checks/` for Item 4 reports (`2026-12-07-h1-testbed-delta-check.md`, and any newly appeared delta checks or referee reports).

## 2026-12-07 05:14 EST

- Applied all 8 minor repairs of `checks/2026-12-07-h1-testbed-delta-check.md` (0 fatal, 0 major) to `../h1-testbed/REPORT.md` (lines 18, 57, 128, 152, 165, 187, 242, 244, and 278; report length preserved at 315 lines), verified PDF locators in `merlevede_peligrad_utev.pdf` (p. 16) and `seppalainen_cgm.pdf` (pp. 24 to 25 and 43), updated `../sources.md`, recorded Round 2 in `../h1-testbed/corrections-2026-12-07.txt`, and added readiness line to `../fixes/REPORT.md`.
- Applied all 12 minor repairs of `checks/2026-12-07-h2-testbed-delta-check.md` (0 fatal, 0 major) to `../h2-testbed/REPORT.md` (lines 22, 116, 144, 166, 191, 235, 247, 249, 251, 294, and 295; report length preserved at 297 lines), verified PDF locators in `adh_50years.pdf` (pp. 81 to 83 and 89) and `gangopadhyay.pdf` (p. 13), updated `../sources.md`, recorded Round 3 in `../h2-testbed/corrections-2026-12-07.txt`, and added readiness line to `../fixes/REPORT.md`.
- Cleaned em-dashes from `work/track-1a-curvature/corrections-2026-12-07.txt` and `work/track-2-shape-moduli/corrections-2026-12-07.txt`, expanded `REPORT.md` to one row per issue across all 82 issues (15 + 30 + 17 + 8 + 12), and confirmed `../shape-ac/REPORT.md` remains untouched while O1 and O2 run.
- Status: all currently available items are done; waiting for the supervisor.
- Noted arrival of `checks/2026-12-07-shape-ac-part-2-referee.md` (O2, complete at 05:14); leaving `../shape-ac/REPORT.md` untouched while Referee O1 is still running, per `PROMPT.md`.

## 2026-12-07 05:35 EST

- Received supervisor notice that both Referees O1 (`checks/2026-12-07-shape-ac-part-1-referee.md`: 0 fatal, 5 major, 16 minor) and O2 (`checks/2026-12-07-shape-ac-part-2-referee.md`: 0 fatal, 3 major, 13 minor) on `../shape-ac/REPORT.md` are complete, and that delta checks on the three track documents (`R13`, `R5` to `R7`, `R9`) are running at commit `091281f` (leaving all three track documents untouched).
- Applied all 37 repairs (21 from O1, 16 from O2) to `../shape-ac/REPORT.md` across 56 lines with report length unchanged at 365 lines:
  - O1 Major Issues 1 to 5: replaced unproved inclusion in `(SA11)` with $\max\{\mathbb P(|K_N-\rho_*N|>N^{1-\delta}),\mathbb P(\{x_1,\dots,x_{N-1}\}\not\subset V_N)\}$; removed "weakest" minimality claims in favor of "sufficient shape hypotheses"; labeled the secant-stage model heuristic, removed false "simultaneously", and stated exact exclusions; added symmetry of $\nu$ about $t_*$ on $(t_*-h_1,t_*+h_1)$ to Theorem 1(3), updated `(SA8)` to $u(\min(\frac{1}{2}h_{\mathrm{conn}},h_1))$, and kept O1's asymmetric counterexample with exact $\alpha_{\max}(3,1/2)=-1/4$; scoped Theorem 2(3) to extending the Route 2 obstruction of `R19`, Theorem 4(2), without claiming to refute its open question.
  - O2 Major Issues 1 to 3: introduced $G^\circ_{u,v}:=G_{u,v}-\omega_u$ in Section 1 and used it in `(SA29)` and Step 3; unified the subsequence in Theorem 3(3)(b); replaced overstated scopes of Theorem 3(1), 3(3)(c), and 3(3)(d) across lines 3, 247, and 364.
  - All 16 O1 minor issues and 13 O2 minor issues repaired, including self-contained general concave BV proof of `(SA31)` with $C_+$ and $\overline{f'}$ (preserving zero reliance on `arXiv:2611.33433v1`), concavity-only proof of $f'_\pm(t)=\sigma_0 t^{-1/2}+O(t^{-1/4})$ giving $C_+(0+)=C_+(1-)=0$, corrected dual identity and $\Psi\to f$ localization in Step 1 of Theorem 3, $\mathrm{Exp}(1)$ $\mu_\tau$ density derivation, and verified PDF locators added to `../sources.md`.
- Created `../shape-ac/corrections-2026-12-07.txt`, updated `../fixes/REPORT.md` and `REPORT.md` with readiness lines and one row per issue, and passed style checks.
- Status: all currently available items are done; waiting for the supervisor.
