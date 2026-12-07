# Fixes of referee-identified mistakes

Status: in progress; Items 1 to 6 completed (Item 1 accepted in `checks/2026-12-06-brownian-limit-fix-check.md` with its 4 minor repairs applied; Item 3 fix-check `checks/2026-12-06-power-variance-fix-check.md` received with zero fatal issues and all 11 repairs applied in Round 6); moving to Item 7 (`busemann-upper/REPORT.md` and `coalescence-exit/REPORT.md`).

| Item | Report | Referee issue | State | Where |
|---|---|---|---|---|
| 1(a) | `brownian-limit/REPORT.md` | Referee B, Issue 7, Remark 4.1 (Gaussian weights) | fixed with a proof (accepted in fix-check; 3 minor repairs applied in Round 5) | `brownian-limit/REPORT.md` (line 277), `brownian-limit/corrections-2026-12-06.txt` (Rounds 4 and 5) |
| 1(b) | `brownian-limit/REPORT.md` | Referee B, Issue 8, paragraph on (H2) for Exp(1) | fixed with a proof (accepted in fix-check; 1 minor repair applied in Round 5) | `brownian-limit/REPORT.md` (line 175), `brownian-limit/corrections-2026-12-06.txt` (Rounds 4 and 5) |
| 2(a) | `h2-only/REPORT.md` | Referee C2, Issue 1, Theorem 4(2) (mixing example) | fixed with a proof | `h2-only/REPORT.md` (Theorem 4(2), Step 2), `h2-only/corrections-2026-12-06.txt` (Round 5) |
| 2(b) | `h2-only/REPORT.md` | Referee C2, Issue 2, Theorem 4(4) (proved obstruction) | fixed with a proof | `h2-only/REPORT.md` (Theorem 4(4), Step 4), `h2-only/corrections-2026-12-06.txt` (Round 5) |
| 2(c) | `h2-only/REPORT.md` | Referee C1, Issue 2, Theorem 3(3) (necessary and sufficient inputs) | fixed with a proof (and field counterexample for fixed $m^{4/3}$) | `h2-only/REPORT.md` (Theorem 3(3), Step 3), `h2-only/corrections-2026-12-06.txt` (Round 5) |
| 2(d) | `h2-only/REPORT.md` | Referee C2, Issue 5, novelty attributions for negatively associated case | verified accepted in delta check 3 | `h2-only/REPORT.md` (line 91), `h2-only/corrections-2026-12-06.txt` (Rounds 2 to 5) |
| 3(a) | `power-variance/REPORT.md` | Referee D2, Issue 15, Theorem 4(4) (mixing example) | fixed with a proof (accepted in fix-check; minor repairs applied in Round 6) | `power-variance/REPORT.md` (Theorem 4(4), Step 4), `power-variance/corrections-2026-12-06.txt` (Rounds 5 and 6) |
| 3(b) | `power-variance/REPORT.md` | Referee D2, Issue 6, comparison of (U1)-(U3) with (H1)-(H2) | fixed with a proof (all 5 fix-check repairs applied self-containedly in Round 6) | `power-variance/REPORT.md` (Proposition 4.2), `power-variance/corrections-2026-12-06.txt` (Rounds 5 and 6) |
| 3(c) | `power-variance/REPORT.md` | Referee D2, Issue 1, Lemma 4.1(1) near the axes | fixed with a proof (accepted in fix-check; minor repairs applied in Round 6) | `power-variance/REPORT.md` (Lemma 4.1(1)-(2), Theorem 3(3)), `power-variance/corrections-2026-12-06.txt` (Rounds 5 and 6) |
| 3(d) | `power-variance/REPORT.md` | Delta check 2, grammar repair on line 241 | verified intact (accepted in fix-check; Round 5 record updated in Round 6) | `power-variance/REPORT.md` (line 268), `power-variance/corrections-2026-12-06.txt` (Rounds 4 to 6) |
| 4(a) | `nonrandom-fluct/REPORT.md` | Referee E1, Issue 1, Theorem 1 angular rate | fixed with a proof (faster $N^{-7/18}(\log N)^{1/6}$ rate at full $1/18$ exponent in Theorem 1(4)) | `nonrandom-fluct/REPORT.md` (Theorem 1(4), Step 3), `nonrandom-fluct/corrections-2026-12-06.txt` (Round 4) |
| 4(b) | `nonrandom-fluct/REPORT.md` | Referee E2, Issue 3, Section 4 comparison claims | fixed with a proof (logical incomparability and exponent comparisons in Proposition 4.1) | `nonrandom-fluct/REPORT.md` (Proposition 4.1), `nonrandom-fluct/corrections-2026-12-06.txt` (Round 4) |
| 4(c) | `nonrandom-fluct/REPORT.md` | Referee E2, Issues 4 and 18, Theorem 4(1) and 4(4)(a) as obstructions | fixed with a proof (proved obstructions to precisely stated routes, plus scope of what is not obstructed) | `nonrandom-fluct/REPORT.md` (Theorem 4(1), 4(4)(a), Steps 1 and 4), `nonrandom-fluct/corrections-2026-12-06.txt` (Round 4) |
| 4(d) | `nonrandom-fluct/REPORT.md` | Referee E1, Issues 2, 3, 20, and 21, comparison with Hassler and Nakajima | fixed with checked locators and exact model/scope comparisons | `nonrandom-fluct/REPORT.md` (Theorem 1, Lemma 3.1, Theorem 2 attributions), `nonrandom-fluct/corrections-2026-12-06.txt` (Round 4) |
| 4(e) | `nonrandom-fluct/REPORT.md` | Delta check, pending minor locator and wording repairs | verified all 7 applied in Round 3, plus Borel phrasing tightened on line 254 | `nonrandom-fluct/REPORT.md`, `nonrandom-fluct/corrections-2026-12-06.txt` (Rounds 3 and 4) |
| 5 | `all-n-variance/REPORT.md` | Referees F1 (Issues 1 and 2) and F2 (Issues 1 to 14) | fixed with proofs (strict 1D separation $I^{\mathrm{sep}}$ in Theorem 3(1)(b), method-limit Remark 2.1 at $1/8$, 4-case anti-concentration in Theorem 3(1)(a), fixed-law $C^1([0,1])$ polynomial-diameter obstruction in Theorem 3(4)(a), and all F2 repairs) | `all-n-variance/REPORT.md` (Remark 2.1, Theorem 2(4), Section 4, Section 6, Section 7), `all-n-variance/corrections-2026-12-06.txt` (Round 2) |
| 6(a) | `perturbed-exp/REPORT.md` | Referee G2, Remark 3.1 and Lemma 4.1(2) at a.e. direction | fixed with a proof (G2 fixed-direction text + self-contained every-direction proof without preprints + Graham attribution) | `perturbed-exp/REPORT.md` (lines 82 and 262), `perturbed-exp/corrections-2026-12-06.txt` (Round 3) |
| 6(b) | `perturbed-exp/REPORT.md` | Referee G1, identification step in full | verified present in full (three-substep proof $L=B^{h_*}$ in $\mathcal K_c^+$) | `perturbed-exp/REPORT.md` (line 84, Step 1 of Theorem 1), `perturbed-exp/corrections-2026-12-06.txt` (Rounds 1 and 3) |
| 7 | `busemann-upper/REPORT.md`, `coalescence-exit/REPORT.md` | Referees H1, H2, I1, I2 as they appear | in progress (H1 and H2 on disk; I1 and I2 not yet in `checks/`) | respective `REPORT.md` and `corrections-2026-12-06.txt` |

## Delta-check readiness log

- Ready for a delta check: `brownian-limit/REPORT.md`, items 1(a) and 1(b) (accepted in `checks/2026-12-06-brownian-limit-fix-check.md`; 4 minor repairs applied in Round 5).
- Ready for a delta check: `h2-only/REPORT.md`, items 2(a), 2(b), 2(c), and 2(d).
- Ready for a delta check: `power-variance/REPORT.md`, items 3(a), 3(b), 3(c), and 3(d) (Round 6 applied all 11 repairs from `checks/2026-12-06-power-variance-fix-check.md`).
- Ready for a delta check: `nonrandom-fluct/REPORT.md`, items 4(a), 4(b), 4(c), 4(d), and 4(e).
- Ready for a delta check: `all-n-variance/REPORT.md`, item 5 (Referee F1 Issues 1 and 2 and Referee F2 Issues 1 to 14).
- Ready for a delta check: `perturbed-exp/REPORT.md`, items 6(a) and 6(b).
