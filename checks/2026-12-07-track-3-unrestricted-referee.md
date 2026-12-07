# Referee report P2: Track 3, unrestricted coalescence rates, result R14

Referee: fresh-context agent, Claude Opus 5.5, 2026-12-07. I am not the author and did not read any author trace, checkpoint, log, prompt, `PROGRESS.md`, other report in `checks/`, or note other than the scoping note.

## What I checked

**Commit.** Every repository file was read with `git show a94fafc:<path>`: `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md`, `notes/2026-11-18-scoping-lpp-vs-fpp.md`, and `work/track-3-coalescence/unrestricted-coalescence-lpp.md` in full, 125 lines. Line numbers below refer to that file at that commit. The document does not cite Track 1B or `R1` to `R4`, so I did not read them. From `RESULTS.md` I read only the two `R14` rows, lines 27 and 67, to answer claim 6.

**The comparison theorem of claim 3.** In `work/numerics-busemann-brownian/neon-open-questions/coalescence-exit/REPORT.md` at `a94fafc`, the theorem that proves a coalescence tail $r^{-1/4}\log r$ is numbered Theorem 3, in Section 4, lines 134 to 147. The theorem numbered 2 in that file, Section 3, is a non-random mean rate and exit-point bound with no coalescence tail. I read only the statement of Theorem 3 and the paragraph before it, not its proof. That paragraph names two gaps in `R14`. I had written down the first, the failure of Step 3, before opening the file. The second, about reachability in Step 4, I verified independently and state below in my own terms.

**First-passage sources**, read-only, local copy `~/Dropbox/Curr_Projects/FPP`: `results/31-coalescence-rate/STATUS.md`; `work/nitromannitol/astra-profile/note4.md`, lines 1 to 140, which hold Lemma 2, Proposition 3 and Section 3; `work/nitromannitol/astra-profile/note5.md`, lines 1 to 204, which hold Theorem 1, Sections 1 to 3 and (PQ6) to (PQ20); and `CurvatureVariance`, from `~/.cache/lpp-referee-sources/fpp-variance/CurvatureVariance.pdf`, Assumption (Curv) and Theorem 1.1.

**Literature opened, with versions.**
- From `work/numerics-busemann-brownian/neon-open-questions/sources/`, untracked at the commit:
  - Dembin–Elboim–Peled, arXiv:2204.02332v5;
  - Georgiou–Rassoul-Agha–Seppäläinen, arXiv:1510.00860v3, dated 27 Nov 2026;
  - Martin, *Limiting shape for directed percolation models*, arXiv:math/0301055v4, which is Ann. Probab. 32 (2004);
  - Ledoux–Rider, arXiv:0912.5040v1;
  - Janjigian–Rassoul-Agha–Seppäläinen, *Differentiability of the shape function in the planar corner growth model*, arXiv:2611.33433v1, 24 Nov 2026;
  - Auffinger–Damron–Hanson, *50 years of first-passage percolation*, arXiv:1511.03262v2. The document does not cite this survey; I used it only to locate the classical existence of directions of curvature.
- From `~/.cache/lpp-referee-sources/`:
  - arXiv:1510.00860v1;
  - the 2003 entropy-method paper of Boucheron, Lugosi and Massart saved as `blm2009/`, an excerpt only.
- Downloaded today to `~/.cache/lpp-referee-sources/p2/`:
  - Basu–Sarkar–Sly, arXiv:1704.05219v3, 17 Sep 2018;
  - Basu–Ganguly–Zhang, arXiv:1912.04891v3, 27 Jan 2021;
  - Basu–Bhatia, arXiv:2304.03269v4, 17 Apr 2025;
  - Balázs–Basu–Bhattacharjee, arXiv:2308.07312v1, 14 Aug 2023.

**Sources not obtained.** The verdicts do not depend on any of these.
- Alexander (1997): Project Euclid refused the automated download, and the cached `alexander1997/a.pdf` is an HTML error page.
- Sparre Andersen (1954): the Math. Scand. page exposed no full text.
- The book of Boucheron–Lugosi–Massart (2013), Prékopa (1973), Harris (1960), Baryshnikov (2001), O'Connell–Yor (2001) and Martin (2006).

**Numerics.** One numerical sanity check, labelled numerical: the arcsine inequality in (UC3), scratch file outside the repository, run under `nice -n 10` on one core.

## Verdicts

**Claim 1. Proposition 1, lines 13 to 16; Step 1, line 58.**
- Verdict: **accepted after the listed repairs**, issues 13 and 14.
- The reduction is correct. The geodesic from $x_1$ to $(n,1)$ is forced along row $1$. The geodesic from $x_0$ jumps at the argmax $J_n$ of a symmetric continuous random walk, and $D=J_n+1$.
- The law $\mathbb P(J_n=k)=u_{2k}u_{2(n-k)}$, with $u_{2k}:=\binom{2k}{k}4^{-k}$, is the classical Sparre Andersen arcsine law for the index of the maximum. It follows from the independence of the pre- and post-$k$ increments together with $\mathbb P(S_1>0,\dots,S_k>0)=u_{2k}$ for symmetric continuous steps.
- The path-weight formula in Step 1 is wrong. The final inequality $\sum_{k<r}u_{2k}u_{2(n-k)}\le\sqrt{r/n}$ is asserted without proof. It is true, and issue 14 supplies a proof. Numerically, the maximum ratio over $n\le4000$ is $0.991$.
- The locator "[Sparre Andersen 1954, Theorem 2]" is unverified, because I could not open the paper.
- Baseline: this is an auxiliary observation about a boundary target and a classical identity. It is not a main target of `AGENTS.md`.

**Claim 2. Step 2, Theorem 2 part 1, lines 20 and 60 to 65.**
- Verdict: **accepted after the listed repairs**, issues 10 to 12.
- The argument is correct:
  - the $\sqrt K$ lower bound (UC11);
  - the tilt by $\alpha_0(1+u)$;
  - the parabola-touching maximization of $H$;
  - the algebra leading to (UC12);
  - the perturbed-exponential secant argument, where $(1/2)(16\sqrt\varepsilon)^2-8\varepsilon=120\varepsilon$ is a valid, conservative bound and the true midpoint gap of $2\sqrt{1-u^2}$ is at least $256\varepsilon-8\varepsilon$.
- The parameter $r_*$ stated after (UC12) is wrong when $u_-\notin[u_a,u_b]$. The fix is a change of $r_*$ only, see issue 10. Continuity of $\psi$ at $u=\pm1$, which the maximizer argument uses, needs the citation [Martin 2004, Theorem 2.3].
- Constants. The constants $c_1,c_1'$ depend on the law and are not explicit; $c_1'=\sqrt2\,c_1$ works for $\varepsilon_0\le1/4$. The constants $\alpha_0=4M_0/\delta$, $\varepsilon_0<\min(\delta/8,(c_1'/(2\alpha_0))^2)$, $\Delta_0$, $\eta_*$ and $r_*$ are not bounded below quantitatively; the statement is existential, so this is acceptable.
- Edge asymptotics. The only edge input is (UC11), which is weaker than [Martin 2004, Theorem 2.4], $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$.
- **Step 2 does not rely on arXiv:2611.33433v1.** It uses only concavity, continuity at the boundary and (UC11).
- Baseline: **not beyond.** A quadratically exposed slope is the directed form of a direction of curvature in the sense of Newman and Piza (1995). Every limit shape has one [Auffinger–Damron–Hanson, arXiv:1511.03262v2, Remark 4.12], by shrinking an enclosing ball. Since $\psi$ is not affine near $\pm1$ by (UC11), the same parabola argument gives exposed slopes near the axes; the near-axis localization is elementary. A quadratic lower modulus at a slope whose existence is soft is already available in first-passage percolation, so it is not a "polynomial shape modulus" target.

**Claim 3. Theorem 2 parts 2 and 3 (`R14`), Steps 3 and 4, lines 21 to 25 and 67 to 81.**
- Verdict: **rejected.**
- First failing step: **Step 3, line 68, the turning estimate (UC13)** "simultaneously for all ... targets $z$", deduced from (UC2) at a single slope $u_*$.
- The deduction repeats [note4, Proposition 3]. Its comparison (PR7)–(PR8) applies a cap bound at the supporting functional of the intermediate point $y$, whose direction is arbitrary. [note4, Lemma 2] supplies that bound uniformly over all supporting functionals. Note5 states that this input "applies at every supporting direction; the axis inequality alone would not supply the turning estimate."
- Quadratic exposure at one slope gives no cap at other directions. Control C below satisfies (UC2), and even (UC6) with $p=2$, $\beta=1$, at $u_*=0$, yet the shape comparison gives no angular bound at targets in the facets that accumulate at $u_*$.
- The consequence on line 70, that every subsegment of length at least $(\log L)^{32}$ in $[0,L]$ has many up-steps and right-steps, is a second, separate gap, issue 2. Step 4 needs that consequence for its connectors and for the reachability of $q$.
- Step 4 also fails independently in its starting bound $\mathbb P(\overline L_{p_0,w}(S_i)\le E_i+2\rho_1w)\ge(2e)^{-1}$, issue 3, and in its tilt constant, issue 4.
- Correct parts:
  - the three-path sandwich and $\mathbb E g_t=2$, by translation invariance;
  - Prékopa log-concavity and $\mathbb P(L_G\le\mathbb EL_G)\ge e^{-1}$;
  - the case split $\Sigma d_i\ge-\Delta N$ implying either at least $N/2$ slabs with $d_i\ge-6\Delta$ or $\sum_{d_i>\Delta}d_i\ge\Delta N$;
  - the monotonicity directions in the Harris step;
  - the Gaussian parameter choice $w=\lfloor a_0N/\log L\rfloor$ with $a_0\le1/64$.
- Part 3 inherits the failure of part 2. Its convergence citation [GRS 2017, Theorems 2.2 and 2.5] is wrong: there is no Theorem 2.5, and the standing assumption (2.1) of GRS requires $\mathbb P(\omega_0\ge c)=1$, which excludes Gaussian weights, issue 7.
- Comparison with the Busemann study:
  - The coalescence theorem of `coalescence-exit/REPORT.md`, numbered Theorem 3 in that file and refereed as `R31`, proves $\mathbb P(|\Gamma_0^{\mathrm{left},\xi_*}\triangle\Gamma_{e_1}^{\mathrm{left},\xi_*}|>r)\le C\,r^{-1/4}\log(2+r)$. It holds for $\mathcal N(0,1)$ and $\mathrm{Unif}[0,1]$, for semi-infinite leftmost cocycle geodesics, at every differentiability direction, with no curvature or exposure hypothesis.
  - The tail order coincides with (UC4) and with part 3 in the Gaussian case.
  - `R31` is stronger in the following respects:
    - it needs no exposure, and by arXiv:2611.33433v1 every interior direction is a differentiability direction;
    - it covers $\mathrm{Unif}[0,1]$;
    - it is refereed;
    - it addresses the existence of semi-infinite geodesics for real-valued weights through arXiv:2507.08757v2 or arXiv:1908.09040v3, Theorem A.1, which `R14` does not.
  - `R14` would be stronger in two respects, both unproved:
    - finite targets, uniformly over $|s(z)-u_*t(z)|\le K_0\sqrt{t(z)}$, part 2;
    - perturbed exponential weights.
  - The identification of the leftmost cocycle geodesic with the $\xi_*$-directed geodesic $\Gamma^{\xi_*}_x$ of `R14` was not checked by me.
- Baseline: even if repaired, the exponent $1/4$ equals that of `FPP` Result 31, $O(r^{-1/4}\log^6r)$. Fewer logarithms and no starting scale are not main targets, so Theorem 2 **does not go strictly beyond the baseline.**

**Claim 4. Theorem 3, Step 5, lines 27 to 35 and 83 to 86.**
- Verdict: **rejected as proved.** The conditional implication from (UC6) is not established.
- First failing step: line 84, the assertion that every subsegment of length $b\ge(\log L)^C$ satisfies $b\,c_{\mathrm{low}}|\text{slope}-u_*|^p\le Cb^\chi(\log L)^2$. It is stated without proof. It is a local turning estimate of the type that fails in Step 3, and control C shows that (UC6) at one slope, even with $p=2$, $\beta=1$, $c_{\mathrm{low}}=1$, $C_{\mathrm{up}}=4$, does not supply the chord comparisons it needs. Step 5 also says "Repeating Step 4", which inherits issues 3 and 4.
- Algebra checked and correct:
  - $p\ge1+\beta$;
  - $\gamma=1-\beta/(2p-1)\in[2/3,1)$;
  - $\alpha(p,\beta)=(2p-1)/(4(2p-1)-2\beta)\in(1/4,3/10]$;
  - the connector length $b(R)=\lceil R^{p/(p-1+\chi)}\rceil$;
  - (UC16), including $\chi p/(p-1+\chi)\le\gamma<1$;
  - the parameter balances of parts 1 and 2: $w=L^{(1-\chi^2)/(1+3\chi)}$, $N=L^{(5\chi^2-\chi)/(1+3\chi)}$, $m=L^{(1-\chi)(1+5\chi)/(1+3\chi)}$ and $b(w)\ll m$ for $\chi>1/5$;
  - $\alpha(\chi)=(1-\chi^2)/(1+3\chi)\in[3/10,4/9]$.
- The linear potential $\ell_*$ is misdefined, issue 15.
- The exact hypothesis is (UC6) at one slope $u_*$, together with strict exposure outside $r_*$. Part 2 adds a stretched-exponential longitudinal tail at scale $t^\chi$ for every $v$ in the cone $|s(v)/t(v)-u_*|\le r_*/2$.
- **Neither hypothesis is known for any non-integrable law.** The upper half of (UC6), a $C^{1,\beta}$ modulus at $u_*$, is unknown. The best LPP results are qualitative differentiability [arXiv:2611.33433v1, Theorem 2.1, unrefereed] and the logarithmic modulus claimed in `R9`. By Alexandrov's theorem, (UC6) with $p=2$, $\beta=1$ holds at some slope as soon as $-D^2\psi$ has a nonzero absolutely continuous part; that is unknown for every non-integrable law, see `RULED-OUT.md`, RO-1.
- The remark in Section 3 that `CurvatureVariance` supplies $\chi<1/2$ is inaccurate, issue 16.
- Baseline: conditional, with exponents at most $4/9<1/2$, under a hypothesis that is itself a main target. **Not beyond the baseline.**

**Claim 5. Theorem 4, Step 6, lines 37 to 43 and 88 to 99.**
- Verdict: **rejected.**
- First failing step: (UC18), line 94. The union bound $B(8M_*T)^K\delta_*^K$ requires a per-slab non-merger probability $\delta_*<(100M_*T)^{-2}$, which decays faster than $M_*^{-1}$.
  - [Basu–Sarkar–Sly, Theorem 1.4] gives only $\mathbb P(\mathrm{Coal}_{r,M})\ge1/2$ for large $M$; its proof, p. 14, gives non-coalescence at most $C'(\log M)^{-c'}$.
  - [Basu–Sarkar–Sly, Corollary 3.2], stated there without proof, gives $CR^{-c}$ with an unspecified $c$.
  - No cited result gives decay faster than $M_*^{-1}$.
  - With bins of width $(r'/M_*)^{2/3}$, the number of admissible bin transitions per slab is of order $TM_*^{2/3}$. Even the optimal rate $R^{-2/3}$ [Basu–Sarkar–Sly, Theorem 2] would give $\delta_*\asymp M_*^{-2/3}$. The product is then of order one, so the union bound cannot close at this balance.
- The cited inputs are statements about exponential-LPP geodesics, applied without proof to $\omega^\varepsilon$-geodesics, which are only $\omega^0$-near-geodesics:
  - [Basu–Sarkar–Sly, Theorem 1.4 and equation (12)];
  - [Basu–Bhatia, Proposition 35], a statement on exponential-LPP point-to-point geodesics inside a directed-landscape paper.
  - The quoted margin "$\frac14\sqrt S(r/K)^{1/3}$ in the barrier inequality (12)" does not match (12), whose margins are $S^3x^{1/3}$ and $S^4x^{1/3}$, p. 23.
- The confinement step via [Basu–Ganguly–Zhang, Proposition C.8], which covers near-geodesics, and [Balázs–Basu–Bhattacharjee, Proposition 2.1] is plausible for $\varepsilon$-geodesics at defect $2\varepsilon S\le2c_0^{2/3}S^{1/3}$ but is not written.
- Part 2 inherits (UC18), and its "repeating ... yields" substitutes Brownian LPP for exponential LPP without Brownian versions of the transversal, on-scale and merger inputs, issue 20. The arithmetic of (UC19) is correct.
- **Scale of the perturbation.** $t(z)\le c_0\varepsilon^{-3/2}$ means $\varepsilon\le(c_0/t(z))^{2/3}$. The total perturbation along every path to level $S\le t(z)$ is therefore at most $2c_0^{2/3}S^{1/3}$, a small multiple of the KPZ fluctuation of $L^0$. This is the vanishing-perturbation regime $\mathrm{Exp}(1)+n^{-\alpha}V$ with $\alpha\ge2/3$, not fixed $\varepsilon$. Part 2 is a near-axis, near-integrable regime $m\le c_0n^{3/7}$.
- Baseline: even if proved, Theorem 4 **does not reach the target of `AGENTS.md`**, which asks for fixed $\varepsilon>0$ or a fixed interior direction as $t(z)\to\infty$. The document's own Section 6 records (UC20) as open. The opening sentence of Theorem 4, line 38, overstates its scope.

**Claim 6. Attribution, Sections 3 and 6, the baseline, and `RULED-OUT.md`.**
- Verdict: **rejected as written.** The attribution needs the repairs of issues 7, 8, 16, 18, 21, 22 and 23.
- **No entry of `RULED-OUT.md` at `a94fafc` cites this document.** RO-14 cites `strip-coalescence-lpp.md`; RO-15 and RO-16 cite `profile-increments-lpp.md`. So there is no scope statement to check.
- The two "obstructions" of Section 6, lines 105 to 107, are heuristic and must not enter `RULED-OUT.md` without proof.
- The `RESULTS.md` row of `R14`, line 67, describes parts (i) and (iii) as unconditional; that is not supported, see "What the registry should say" at the end.

## Control C: facets accumulating at a quadratically exposed slope (proved)

Let $\varphi_{\mathrm{ctl}}:[-1,1]\to[0,1]$ be the piecewise-affine interpolation of $u\mapsto u^2$ at the nodes $\{0\}\cup\{\pm2^{-k}:k\ge0\}$, and let $\psi_{\mathrm{ctl}}:=1-\varphi_{\mathrm{ctl}}$. The following is true.
1. The function $\psi_{\mathrm{ctl}}$ is concave and continuous on $[-1,1]$, with $\psi_{\mathrm{ctl}}(\pm1)=0$.
2. For every $u\in[-1,1]$, $u^2\le\varphi_{\mathrm{ctl}}(u)\le4u^2$. The lower bound holds because chords of a convex function lie above it. The upper bound holds because on $[2^{-k-1},2^{-k}]$ we have $\varphi_{\mathrm{ctl}}\le4^{-k}\le4u^2$, and symmetrically for negative $u$. Hence $\psi_{\mathrm{ctl}}$ satisfies (UC2) at $u_*=0$ with $\alpha_*=0$, $\eta_*=1$ and every $r_*\in(0,1]$. It also satisfies (UC6) at $u_*=0$ with $p=2$, $\beta=1$, $c_{\mathrm{low}}=1$, $C_{\mathrm{up}}=4$ and $r_*=1$.
3. $\psi_{\mathrm{ctl}}$ is affine on each $I_k:=[2^{-k-1},2^{-k}]$. Its homogeneous extension $g_{\mathrm{ctl}}(x,y):=\frac{x+y}2\bigl(\psi_{\mathrm{ctl}}(\frac{y-x}{x+y})+2\mu\bigr)$ is therefore linear on the cone of slopes $I_k$. Fix $k\ge0$ and $S\ge4$. Take $x$ with $t(x)=S$ and slope $2^{-k-1}$, and $y$ with $t(y)=S^{3/2}$ and $y-x$ of slope $2^{-k}$, rounding to lattice points changing nothing below. Then $g_{\mathrm{ctl}}(x)+g_{\mathrm{ctl}}(y-x)-g_{\mathrm{ctl}}(y)=0$, while the slopes of $x$ and $y$ differ by $2^{-k-1}(1-S^{-1/2})\ge2^{-k-2}$. For $k=0$ this is at least $1/4$ for every $S$.

Consequently the step (PR7) to (PR8) of note4, transplanted as in Step 3, yields no angular bound at targets with slopes in $I_0$. At targets with slopes in $I_k$, within $2^{-k}$ of $u_*$, the bound is no better than $2^{-k-2}$, uniformly in $S$. The deduction of (UC13) from (UC2), and of the subsegment bound of Step 5 from (UC6), is therefore invalid.

Scope: this refutes the deterministic deduction only. It does not show that (UC4) or (UC13) fails for Gaussian or perturbed exponential LPP, since $\psi_{\mathrm{ctl}}$ is not known to be the shape of any law.

Nearby statements that remain open:
- the turning estimate for targets with slopes in $J'\Subset J$ when (UC2) holds with uniform $\eta_*,r_*$ at every slope of an open interval $J$; with that hypothesis, the proof of [note4, Proposition 3] transfers, but the hypothesis is interval quadratic curvature, itself open;
- a local slope bound for finite geodesics that needs no curvature, of the kind the Busemann study reports for cocycle geodesics.

## Issues

1. **Fatal. Line 68, Step 3.** (UC13) is claimed for all targets from (UC2) at one slope, and control C defeats the deduction.
   - Repair: none within the document.
   - Either restate Theorem 2 parts 2 and 3 as open, or strengthen the hypothesis to (UC2) uniformly on an open interval of slopes. In the second case, Theorem 2 becomes conditional on interval curvature, which is open, and is no longer unconditional.
2. **Fatal. Line 70.** The claim that every subsegment of length $\ell\ge(\log L)^{32}$ in $[0,L]$ has slope within $\delta_*$ of $u_*$ does not follow, for two reasons.
   - The comparison $p(t_1)\to p(t_1+\ell)\to p(t_1+\ell^{3/2})$ gains $c\ell$ against the line $\ell_*$, but the lower bound on $L(p(t_1),p(t_1+\ell^{3/2}))$ loses $t\,(\ell_*-\psi)(u_{\mathrm{chord}})$. This is $O(\ell^{3/4})$ only if the chord slope is within $O(\ell^{-1/2})$ of $u_*$, which nothing establishes.
   - (UC13) is stated only for $w\in\{x_0,x_1,(-2,2)\}$, so it does not control subsegments starting at $p(t_1)$, nor subsegments near $z$ when $t(z)$ is close to $L$.
   - Repair: a proof of local slope control. Step 4 needs it for its connectors and for $p_0(a_i)\le q(a_i+\ell)$.
3. **Major. Line 79, Step 4.** The bound $\mathbb P(\overline L_{p_0,w}(S_i)\le E_i+2\rho_1w)\ge(2e)^{-1}$ is not proved.
   - Log-concavity applies to $L(p_0(a_i),p_0(b_i))$, so one needs $\overline L\le L(p_0(a_i),p_0(b_i))+O(R)$.
   - A tube vertex $y_1\ne p_0(a_i)$ on level $a_i$ is not coordinatewise above $p_0(a_i)$, so no directed path joins them. Endpoints up to $m/4$ levels later are connected at cost up to order $m$, not $O(R)$.
   - In note5 this is (PQ10), which uses vertical connections inside a column; those have no directed analogue.
   - The document never defines "$R$-close".
   - Repair:
     - define $\overline L_{p_0,R}(S_i)$ on the inner slab $[a_i+\ell,b_i-\ell]$, with $p_0(a_i)\le\pi(a_i+\ell)$, $\pi(b_i-\ell)\le p_0(b_i)$ and at least $m/2$ vertices in the tube;
     - define $q$ to be $R$-close on $S_i$ when $g_{a_i},g_{b_i}\le2R$ and at least $m/2$ of its slab vertices lie in the tube;
     - prove the directed analogue of (PQ18) for that definition.
   - The reachability of $q$ then still needs issue 2.
4. **Major. Line 79, Case 1.** As defined, $\overline L$ ranges over paths not confined to the tube, so shifting tube weights does not lower it by a definite amount. With a requirement of at least $m/2$ tube vertices, the shift $-8\Delta/m$ lowers it by at least $4\Delta$. The test needs a decrease of more than $6\Delta+4\rho_1w$.
   - Repair: add the tube requirement, shift by $-16\Delta/m$, and record the squared $L^2$-norm $3mw\cdot256\Delta^2/m^2=768$.
5. **Minor. Lines 76 and 77, and (UC5).** In the perturbed case $w=\lfloor a_0N(\log L)^{-2}\rfloor$ gives $\Delta N=a_0^{-1/2}\sqrt L\log L$. That is smaller than the stated requirement $8\sqrt L(\log L)^{3/2}$ for large $L$.
   - Repair: either take $w=\lfloor a_0N(\log L)^{-3}\rfloor$, which gives $(\log r)^3$ in (UC5), or replace truncation by a two-level concentration inequality for product log-concave measures with a Poincaré inequality, such as Bobkov–Ledoux (1997), locator to be checked by the author, and use the Gaussian parameters.
6. **Minor. Lines 79 to 81.** Two corrections.
   - The locator "Lemma 2 of `note5.md`" does not exist. The restricted time is defined in note5, Section 2, before Lemma 4, following DEP pp. 14 to 20.
   - The expectation of the right side of (UC15) is $16(N+1)+16N\le32(N+1)$, not "$16(N+1)\cdot2$"; the bound used is correct.
7. **Major. Lines 9 and 81, and Theorems 2 part 3 and 3.** GRS (2017) has no Theorem 2.5, neither in arXiv v1 nor in v3. The correct locators are Theorem 2.1(iii), for existence, uniqueness and coalescence of $U_\xi$-directed geodesics when $\underline\xi,\xi,\overline\xi\in\mathcal D$, and Theorem 2.2(ii), for convergence of finite geodesics. GRS's standing assumption (2.1) requires $\mathbb P(\omega_0\ge c)=1$, which excludes Gaussian weights and Gaussian or other unbounded-below perturbations $V$.
   - Repair: restrict part 3 to weights bounded below, or cite a result for real-valued weights and check its hypotheses.
8. **Minor. Line 68.** Three problems with the inputs of Step 3.
   - [BLM 2013, Theorem 6.10] is, to my knowledge, the one-sided bound for separately convex functions; the cached 2003 paper states only the one-sided form. The two-sided bound needs Talagrand's convex-distance inequality.
   - The non-random error $|\mathbb EL^\varepsilon-g_\varepsilon|$ needed for "$\le t^{7/8}$" in the perturbed case is not cited.
   - The meaning of $t$ in "$|L^\varepsilon(u,v)-g_\varepsilon(v-u)|\le t^{7/8}$ for all $u,v$ in a ball of radius $4t^{3/2}$" is not stated.
9. **Minor. Line 68.** The locator [Alexander 1997, Theorem 1.7] is unverified, because the source could not be opened. Its applicability to directed LPP in the open cone is not argued; Alexander (2011, Section 1) describes the 1997 results as covering "a wider class of models".
10. **Minor. Line 65.** The extension of (UC12) to all of $[-1,1]$ holds with the stated $r_*$ only if $u_-\in[u_a,u_b]$, which need not hold.
    - Repair: set $\rho:=\min(u_--u_a+r_*,\,u_b+r_*-u_-)>0$. Note that $\alpha_*$ is a supergradient of $\psi$ at the interior point $u_-$. Then use convexity of $\psi(u_-)+\alpha_*(u-u_-)-\psi(u)$ to get $\ge\eta_*|u-u_-|\rho\ge\eta_*\rho^2$ outside the interval, so $u_-\in\mathcal E_{\mathrm{quad}}$ with parameters $(\eta_*,\rho)$.
11. **Minor. Line 63.** Three small gaps in Step 2.
    - Cite [Martin 2004, Theorem 2.3] for continuity of $g$ up to the boundary, which the maximizer argument uses.
    - Write the endpoint correction $g(K,1)\ge\mathbb EL((0,0),(K,1))-\mu_1$.
    - Justify $\inf_K\mathbb E|A-B|/\sqrt K>0$, by the central limit theorem with uniform integrability, or by Marcinkiewicz–Zygmund together with a lower bound on $\mathbb E(\sum X_i^2)^{1/2}$.
12. **Minor. Lines 20 and 65.** Three clarifications of the perturbed case.
    - Subintervals of $[-1/2,1/2]$ of length $32\sqrt\varepsilon$ exist only when $\varepsilon\le1/1024$, so the claim is vacuous on $(1/1024,1/64)$.
    - State the range $\eta<120/1024$.
    - State that $r_*$ is the distance from the maximizer to $\{a,b\}$.
13. **Minor. Line 58.** The displayed path weight omits $\omega_{(j,1)}$. The correct weight is $\omega_{(0,0)}+\sum_{x=0}^n\omega_{(x,1)}+\sum_{x=1}^j(\omega_{(x,0)}-\omega_{(x-1,1)})$, so $\xi_x:=\omega_{(x,0)}-\omega_{(x-1,1)}$. The conclusion is unchanged.
14. **Minor. Line 58.** "Standard Wallis bounds give $\le\sqrt{r/n}$" is not a proof. A proof:
    - Use $\sum_{k=0}^{r-1}u_{2k}=2ru_{2r}$, monotonicity of $u$, and $\frac1{2\sqrt m}\le u_{2m}\le\frac1{\sqrt{\pi m}}$.
    - If $r\le(1-4/\pi^2)n+1$, then $\mathbb P(J_n<r)\le2ru_{2r}u_{2(n-r+1)}\le\frac2\pi\sqrt{r/(n-r+1)}\le\sqrt{r/n}$.
    - Otherwise $x:=r/n>0.59$, and the symmetry $k\leftrightarrow n-k$ gives $\mathbb P(J_n\ge r)=\mathbb P(J_n\le n-r)\ge u_{2n}\cdot2(n-r+1)u_{2(n-r+1)}\ge\frac12\sqrt{1-x}\ge1-\sqrt x$.
    - Also give the exact Sparre Andersen locator that was checked.
15. **Minor. Line 84.** With the stated $\ell_*$, the tilted limit is $\psi(u)-\psi(u_*)-\alpha_*u$, not $\psi(u)-\psi(u_*)-\alpha_*(u-u_*)$.
    - Repair: take the $t$-coefficient $\mu_1+\frac12(\psi(u_*)-\alpha_*u_*)$.
16. **Major. Line 47.** "`CurvatureVariance` already supplies $\chi<1/2$ from `(Curv)`" is inaccurate in three ways.
    - `CurvatureVariance` is proved for first-passage percolation on $\mathbb Z^d$; its directed transfer is `R5`, not refereed.
    - Its Theorem 1.1 gives the tail only for $x$ within distance $|x|^{3/4}$ of the ray $\mathbb R_+\xi$, while Theorem 3 part 2 needs it on a cone of slopes.
    - (Curv) requires a second-order expansion with an $|h|^{2+\delta}$ remainder, which is stronger than (UC6) with $p=2$, $\beta=1$.
17. **Fatal. Lines 93 and 94, (UC18).** The required $\delta_*<(100M_*T)^{-2}$ is not supplied by [Basu–Sarkar–Sly, Theorem 1.4 or Corollary 3.2]; see the verdict on claim 5.
    - Repair: none within the scheme.
    - A different route would bound disjoint near-geodesics through multi-path weights, using a watermelon deficit of order $\ell^{5/3}r^{1/3}$ against a total defect of order $\ell c_0^{2/3}r^{1/3}$. That is a new argument and was not checked.
18. **Major. Lines 91 and 93.** [Basu–Bhatia, Proposition 35], [Basu–Sarkar–Sly, Theorem 1.4 and (12)] and [Balázs–Basu–Bhattacharjee, Proposition 2.1] are applied to $\omega^\varepsilon$-geodesics, which they do not cover. The quoted form of BSS (12) does not match the source.
    - Repair: state and prove near-geodesic versions, as [Basu–Ganguly–Zhang, Proposition C.8] does for transversal fluctuation.
19. **Minor. Lines 38, 39 and 91.**
    - "$2c_0S_{k+1}^{1/3}$" should be $2c_0^{2/3}S_{k+1}^{1/3}$.
    - The perturbations $V_v$ must be identically distributed, not only independent, for the translation step of (UC17).
    - The opening sentence "crosses the exponent $1/2$ barrier unconditionally" must state the regimes $t(z)\le c_0\varepsilon^{-3/2}$ and $m\le c_0n^{3/7}(\log n)^{-3/7}$.
20. **Major. Line 99, part 2.** "Repeating the shifted-endpoint averaging" in Brownian LPP needs Brownian-LPP versions of the confinement, on-scale and merger inputs, none of which is cited. The discretization error is a near-geodesic defect, as in issue 18.
21. **Minor. Line 97.**
    - Each unit-interval oscillation exceeds $8\sqrt{\log n}$ with probability at most $2n^{-8}$, so the union over at most $3n^2$ intervals gives $6n^{-6}$, not $32n^{-13}$; the use is unaffected.
    - [Ledoux–Rider 2010, Theorem 2] is the Laguerre case. The Hermite, GUE, case is Theorem 1.
    - [Baryshnikov 2001, Theorem 0.7] and [O'Connell–Yor 2001, Theorem 2] were not verified.
22. **Major. Line 47, novelty.** Three corrections.
    - "Unconditional construction of quadratically exposed near-axis directions" should say that these are directions of curvature in the sense of Newman and Piza (1995), whose existence is classical [ADH, Remark 4.12]. Only the near-axis localization is new, and it is elementary.
    - The removal of $r_0$ and the reduction of logarithms are conditional on Steps 3 and 4.
    - Theorem 4 must be described as a near-integrable statement.
23. **Minor. Lines 105 to 107.** The two "obstructed at explicit thresholds" items are a parameter count inside one scheme and a heuristic. Under `writing-style.md` and `AGENTS.md`, rule 4, they must be labelled heuristic and must not be recorded as proved obstructions.
24. **Minor. Lines 25 and 31.** By [arXiv:2611.33433v1, Theorem 2.1], $g$ is differentiable on the open quadrant under assumptions (A1) to (A3): i.i.d. non-degenerate weights with $\mathbb E(\omega_0^-)^{p_1}<\infty$ for some $p_1>1$ and $\mathbb E(\omega_0^+)^{p_2}<\infty$ for some $p_2>4$. That holds for $\mathcal N(0,1)$ and for $\mathrm{Exp}(1)+\varepsilon V$ with $V$ sub-Gaussian. The hypothesis "$\psi$ differentiable at $u_*$" in part 3 is therefore automatic, given that unrefereed preprint, which is dated after the track paused. Its proof was not checked.

## What remains open or unchecked

- **Open, as the document's (UC20) states.** A coalescence exponent above $1/2$ at a fixed interior direction for Gaussian LPP, or at fixed $\varepsilon>0$ for perturbed exponential LPP.
- **Also open after this report:**
  - an unconditional finite-target tail $O(r^{-1/4}\log r)$ at a fixed slope for Gaussian or perturbed exponential LPP, uniformly in the target;
  - a local slope bound for finite geodesics without curvature in every direction;
  - Theorem 3 under (UC6) imposed uniformly on an interval of slopes, which would need issues 3, 4 and 13 to be repaired and the dyadic chord comparison to be written;
  - the near-integrable $r^{-2/3}$ tails of Theorem 4 through a disjoint-near-geodesics bound.
- **Unchecked:**
  - the original statements of Sparre Andersen (1954), Alexander (1997), Prékopa (1973), Harris (1960), Baryshnikov (2001), O'Connell–Yor (2001), Martin (2006), and the book of Boucheron–Lugosi–Massart (2013), none of which I could open;
  - the proofs of arXiv:2611.33433v1 and of the `R31` coalescence theorem;
  - Step 1 of `strip-coalescence-lpp.md`, which I did not open; I verified the ordering $s(p(t))\le s(q_0(t))\le s(q(t))$ directly by the crossing argument for unique geodesics;
  - DEP, Section 2.1, which I used through note5's summary rather than re-deriving it;
  - whether the leftmost cocycle geodesic of `R31` coincides with $\Gamma^{\xi_*}_x$ of `R14` for Gaussian weights.
- **What the registry should say,** for the coordinator. Proposition 1 and Theorem 2 part 1 are accepted after minor repairs and are not beyond the baseline. Theorem 2 parts 2 and 3, Theorem 3 and Theorem 4 are rejected. The `RESULTS.md` row of `R14`, line 67, which calls (i) and (iii) unconditional, should be corrected. If the failure of Step 3 is recorded in `RULED-OUT.md`, the entry should cite control C with the scope stated above.

Referee report complete.
