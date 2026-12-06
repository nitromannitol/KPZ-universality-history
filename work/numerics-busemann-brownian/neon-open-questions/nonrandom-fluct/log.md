# Research log: power-law lower bounds on non-random fluctuations in non-integrable planar LPP

## 2026-12-06 14:56–15:03 EST: Setup, required reading, and authorized repair

Authorized repair completed first per `PROMPT.md` ("Before you start"):
- Applied remaining issue 1 of `checks/2026-12-06-brownian-limit-delta-check-2.md` word for word to line 316 of `../brownian-limit/REPORT.md`, editing nothing else.
- Appended the entry under heading "Round 3, second delta check" to `../brownian-limit/corrections-2026-12-06.txt`.
- Verified the exact diff via `git diff work/numerics-busemann-brownian/neon-open-questions/brownian-limit/`.

Required reading completed:
- Repository root: `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `PROGRESS.md`.
- Companion reports: `../h2-only/REPORT.md`, `../power-variance/REPORT.md`, `../brownian-limit/REPORT.md` (Sections 1, 2, 4), `../REPORT.md` (Section 1.1), `../sources.md`.
- All 2026-12-06 referee reports in `checks/`: `2026-12-06-neon-theorem-1-1-referee.md`, `2026-12-06-neon-theorem-1-1-delta-check.md`, `2026-12-06-neon-theorem-1-1-delta-check-2.md`, `2026-12-06-neon-theorem-1-1-delta-check-3.md`, `2026-12-06-brownian-limit-referee.md`, `2026-12-06-brownian-limit-delta-check.md`, `2026-12-06-brownian-limit-delta-check-2.md`, `2026-12-06-h2-only-part-1-referee.md`.
- Unrefereed track reference checked: `work/track-2-shape-moduli/wandering-and-lower-bounds.md` (R11 and R12).
- Literature checked in `../sources/`: `hassler.txt`, `nakajima.txt`, `adh_50years.txt` (Section 3.5.1, Theorems 3.19 and 3.21).

Initial triage of routes before deep mathematical attack:
1. Direct doubling route with symmetric middle-antidiagonal waypoints $v_\pm = u \pm r(e_1-e_2)$:
   - Gives exact inequality $D(v_+)+D(v_-) \ge \frac{1}{2}\mathbb E|X_+ - X_-| - (2g(u)-g(v_+)-g(v_-))$, where $X_+ - X_- = (G'_{0,v_+} - G'_{0,v_-}) + (G'_{v_+,2u} - G'_{v_-,2u})$ is a symmetrized profile increment.
   - Backward-cone disjointness: $A_r(v_+) := \{z \le v_+ : 1 \le |v_+ - z|_1 \le 2r - 1\}$ is disjoint from $\{z \le v_-\}$. Perturbing $A_r(v_+)$ by Bates-Chatterjee level weights already gives $\sqrt{\log r}$ fluctuation of $G'_{0,v_+} - G'_{0,v_-}$, which at an Alexandrov direction balances against $\Lambda r^2 / n$ at $r \asymp \sqrt{n}(\log n)^{1/4}$ to give $D(v_+)+D(v_-) \ge c\sqrt{\log n}$, matching Hassler's FPP rate in directed LPP without Mermin-Wagner or the BKS midpoint theorem.
   - To upgrade from $\sqrt{\log r}$ to a power of $r$, confining the last $2r$ steps of $\gamma_{0,v_+}$ inside $A_r(v_+)$ using lower quadratic contact at $v_+$ yields $c_* W^2 / r \le n^\chi$, so $W \asymp r^{1/2} n^{\chi/2}$ and Bates-Chatterjee gain $t \asymp r^{1/4} n^{-\chi/4}$. Comparing $t \gg r^2 / n$ with $t \gg 1$ requires $n^\chi \ll r \ll n^{(4-\chi)/7}$, which has a nonempty window if and only if $\chi < 1/2$. At unconditional $\chi = 1/2$, both conditions collide at $r = n^{1/2}$ with gain $O(1)$.
2. Subadditive i.i.d. block-concatenation route (ADH 2015, eq. (3.21)):
   - In directed LPP, $G'_{0,Mu} - \mathbb E G'_{0,Mu} \ge \sum_{i=1}^M (X_i - \mathbb E X_i) - M D(u)$ with exact i.i.d. summands $X_i \stackrel{d}{=} G'_{0,u}$.
   - However, beating upper fluctuation scale $N^{\chi_{\mathrm{up}}}$ with lower scale $\sqrt{M} K^{\chi_{\mathrm{low}}}$ forces $M \gg K^{(\chi_{\mathrm{up}}-\chi_{\mathrm{low}})/(1/2-\chi_{\mathrm{up}})}$, which yields positive exponent on $D(K)$ only when $2\chi_{\mathrm{low}}(1-\chi_{\mathrm{up}}) > \chi_{\mathrm{up}}$ (e.g. when $\chi_{\mathrm{low}} = \chi_{\mathrm{up}} < 1/2$ as in ADH Theorem 3.19, failing when $\chi_{\mathrm{up}} = 1/2$).
3. Critical oriented percolation law $\mathrm{Ber}(p_c)$ at the diagonal: $g(n,n)=2n$, but $2n - \mathbb E G'_{0,(n,n)}$ is expected to be $O(\log n)$, not a power of $n$.
4. Next ideas to investigate in depth:
   - Check whether the Hassler / Nakajima midpoint-avoidance perturbation works in directed LPP, and whether we can combine midpoint avoidance with geodesic confinement or Busemann cocycles to beat $\sqrt{\log n}$.
   - Check the exact interplay between two-scale Busemann fluctuations (Theorem 2 of `../power-variance/REPORT.md`), Alexandrov points, and non-random fluctuations: can we prove a power-law lower bound on $D(u)$ (or on a weighted/averaged set of directions, or for all large $n$ in some direction, or for a cleverly chosen bounded non-integrable law, or in the near-axis regime, or via finite-volume profile increments / anti-diagonal averaging)?
   - Check the Busemann line-exit identity directly for $D_m(k)$ without assuming $C^{1,\alpha}$ at $t_* \in \mathcal E_{\mathrm{curv}}(F)$! Wait: what happens if we sum or average the line-exit identity, or use finite-volume / tilted comparisons, or test whether an ACTUAL LPP shape function can defeat RO-1/RO-2?
   - Check whether any bounded non-integrable law (such as a perturbation of a flat/integrable/1D/block model, or a bounded law with a special structure, or near-axis directions $t_n \to 0$) admits an unconditional power-law non-random fluctuation lower bound.
   - Check whether an unconditional power-law lower bound holds on a dense or positive-measure set of directions, or for $\max_{|k - \rho m| \le r_0 m} D_m(k)$, or for a single fixed direction at all large $n$ under a strictly weaker hypothesis than any on disk.
