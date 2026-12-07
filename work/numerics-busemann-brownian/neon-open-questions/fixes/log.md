# Log: `fixes`

## 2026-12-06 22:16 EST — Start of fixes task

1. Parked `../testbeds-refereed/REPORT.md` and `../testbeds-refereed/log.md` cleanly.
2. Read `fixes/PROMPT.md`, `notes/2026-12-06-supervisor-addendum-fix-mistakes.md`, and `checks/README.md`.
3. Created `fixes/REPORT.md` tracking all items in the exact order of `fixes/PROMPT.md` plus the pending delta-check repairs flagged in the supervisor addendum.
4. Starting Item 1: Result 9 (`../brownian-limit/REPORT.md`).

## 2026-12-06 22:22 EST — Completed Item 1 (`brownian-limit/REPORT.md`)

1. Item 1(a) (Referee B, Issue 7, Remark 4.1): proved Theorem 2 for standard Gaussian weights conditional only on (H2) for part 1 and conditional only on (H1) and (H2) for part 2, removing the extra existence hypothesis for $B^\xi$ by citing `../perturbed-exp/REPORT.md`, Section 1, Theorem 1(1)-(2), and Lemma 2.1(1) together with `arXiv:2611.33433v1`, Theorem 2.1, `arXiv:1908.09040v3`, Theorem A.1(a), (c), (e), and (l), `arXiv:1810.03580v2`, Theorems 4.4 and 4.8, and Martin, Proposition 2.1(i) and Theorem 2.3.
2. Item 1(b) (Referee B, Issue 8, Exp(1) paragraph): labelled proved and cited `../h2-only/REPORT.md`, Theorem 3(1), equation (HO16), for both $4^{-1/3}\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$ and finite-$m$ condition (H2) for i.i.d. $\mathrm{Exp}(1)$ weights.
3. Appended `Round 4, fixes of 2026-12-06` to `../brownian-limit/corrections-2026-12-06.txt` and added delta-check readiness line to `fixes/REPORT.md`.
4. Moving to Item 2: Result 10 (`../h2-only/REPORT.md`).

## 2026-12-06 22:34 EST — Completed Item 2 (`h2-only/REPORT.md`)

1. Item 2(a) (Referee C2, Issue 1, Theorem 4(2)): replaced the periodic-phase ergodic construction by a finite-state 0/1-padded exponentially $\phi$-mixing (hence strongly mixing and ergodic) bounded Men'shov–Hilbert Markov chain on $|\mathcal S_{\mathrm{MH}}|=2(2L_{\mathrm{blk}}+1)$ states; proved exponential $\phi$-mixing via Doeblin minorization at $T_{\mathrm{MH}}=L_{\mathrm{blk}}^2+2L_{\mathrm{blk}}+2$ and Frobenius decomposition, preserving (HO24) and all $N\ge 256$ lower-bound constants.
2. Item 2(b) (Referee C2, Issue 2, Theorem 4(4)): restored Theorem 4(4) as a proved two-part obstruction (removing heuristic Remark 5.1): (i) a single bounded $\beta$-mixing renewal-sign Markov chain ($|\widehat X_j|=1$, $\mathbb P(\tau_1=k)=a_0 k^{-5/2}$) satisfying $\mathbb E[Z_m]\ge c\sqrt m\gg m^{1/3}$ for all large $m$ while $\operatorname{Var}(\widehat S_n)\ge c'n^{3/2}$ and $\{n^{-1/2}\widehat S_n\}$ is not tight (conditional Paley–Zygmund); (ii) proved $\mu_\infty-\mu_K\ge e^{-K}$ via one-vertex resampling and memorylessness, showing pointwise domination $G^{(K)}\le G^{(\infty)}$ cannot establish asymptotic (H2) at any fixed $K>0$ and turns positive by $m\asymp e^{3K/2}$.
3. Item 2(c) (Referee C1, Issue 2, Theorem 3(3)): proved the unconditional necessary and sufficient characterization (HO18a) of (H2) at $r_0$, showed fixed-$m^{4/3}$ wandering follows from (H2) whenever $-\mathbb E[\mathcal M_{m,0,r_0}]=O(m^{1/3})$, and proved failure of necessity of fixed-$m^{4/3}$ wandering on general fields via the explicit deterministic field $\varphi_m(k)=-m^{1/2}-\frac{1}{2m}(k-m)^2+\frac{1}{2}m^{-1/4}|k-m|$.
4. Item 2(d) (Referee C2, Issue 5, line 91): verified that the negatively associated attributions on line 91 were accepted with zero remaining issues in `checks/2026-12-06-h2-only-delta-check-3.md`.
5. Appended `Round 5, fixes of 2026-12-06` to `../h2-only/corrections-2026-12-06.txt` and added delta-check readiness line to `fixes/REPORT.md`.
6. Moving to Item 3: Result 11 (`../power-variance/REPORT.md`).
