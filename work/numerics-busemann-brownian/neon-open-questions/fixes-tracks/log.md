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
