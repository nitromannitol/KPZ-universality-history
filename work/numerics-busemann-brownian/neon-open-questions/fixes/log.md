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

## 2026-12-06 22:50 EST — Completed Item 3 (`power-variance/REPORT.md`)

1. Item 3(a) (Referee D2, Issue 15, Theorem 4(4)): replaced fixed-phase $Z^{(k)}$ with 0/1-padded finite-state Markov chains $W^{(k)}$ on $4(2L_k+1)$ states with 4-point phase $\frac{\pi}{2}\Theta^{(k)}\in\{0,\pi/2,\pi,3\pi/2\}$; proved exponential $\phi$-mixing of each component via Doeblin minorization and ergodic-theory strong mixing (hence ergodicity) of the infinite independent product and its factor $I^{\mathrm{res}}$ via $L^2$-density, preserving $\operatorname{Var}(S_n)/n^2\to 0$, (PV24), and (PV13)–(PV15).
2. Item 3(b) (Referee D2, Issue 6): added and proved Proposition 4.2 settling all pairwise comparisons among (H1), (H2), (U1), (U2), and (U3), including the actual bounded i.i.d. LPP law $\mathrm{Ber}(p)$ ($p\in(p_c,1)$) where all four of (H1), (U1), (U2), and (U3) hold while (H2) fails, plus the bounded $\beta$-mixing logarithmic-tail renewal-sign control and i.i.d. Pareto $3/2$ control.
3. Item 3(c) (Referee D2, Issue 1, Lemma 4.1(1) near the axes): proved the unconed bound $0\le g(a,b)-\mathbb E[G'_{0,(a,b)}]\le 104 M_0\sqrt{n\log_2(2n)}\le 104 M_0 n^{2/3}(\log_2(2n))^{1/3}$ for EVERY $(a,b)\in\mathbb Z_{\ge 0}^2$ with $n=a+b\ge 1$ via $Q=2$ Carathéodory strong induction and superadditivity of $g$ (no supergradient needed, no cone restriction!), sharpening Lemma 4.1(2) to $L^{\frac{1+\alpha}{1+2\alpha}}(\log_2(2L))^{\frac{\alpha}{1+2\alpha}}$ ($L^{2/3}(\log_2(2L))^{1/3}$ at $\alpha=1$) and Theorem 3(3) to $\delta\in(0,\frac{\alpha}{2+6\alpha})$ ($(0,1/8)$ at $\alpha=1$).
4. Item 3(d): verified delta check 2 grammar repair on line 241 was already applied in Round 4.
5. Appended `Round 5, fixes of 2026-12-06` to `../power-variance/corrections-2026-12-06.txt` and added delta-check readiness line to `fixes/REPORT.md`.
6. Moving to Item 4: Result 12 (`../nonrandom-fluct/REPORT.md`).
