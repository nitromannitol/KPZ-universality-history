# Referee report: Track 3, profile increments, `R15`

Referee Q3, fresh context, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-Q3.md`.

## What I checked

The document is `work/track-3-coalescence/profile-increments-lpp.md` at commit `dacc9a6`, read with `git show dacc9a6:<path>`, lines 1 to 108 in full. Each paragraph is one line, so a line number below names a paragraph: Theorem 1 is lines 11 to 22, Proposition 2 lines 24 to 27, Theorem 3 lines 29 to 36, Section 3 line 40, Section 4 lines 44 and 46, Steps 1 to 6 lines 50 to 90, Section 6 lines 92 to 98.

At the same commit I read `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` (`RO-15` is line 21, `RO-16` line 22), `notes/2026-11-18-scoping-lpp-vs-fpp.md`, the `R15` rows of `RESULTS.md`, and `checks/README.md`. Of other track documents I read only what the document cites: `strip-coalescence-lpp.md`, lines 1 to 79, for the definitions, Step 1 and `(SC8)`, whose Theorem 1 the delta check `2026-12-07-track-3-delta-check.md` accepted according to `checks/README.md`; and the last paragraph of Step 6 of `unrestricted-coalescence-lpp.md`, the Brownian realization, whose referee is still running according to `checks/README.md`. I did not open any other report, any `checkpoint.md`, `log.md` or `PROMPT.md`, or the Busemann study folder.

First-passage baseline, read only: `~/Dropbox/Curr_Projects/FPP/results/28-profile-increments/STATUS.md`, `results/31-coalescence-rate/STATUS.md`, and Theorem 2 of `work/nitromannitol/astra-profile/note5.md`, lines 35 to 50.

Sources opened, with versions. Copies are in `~/.cache/lpp-referee-sources/q3/`, `p2/`, `N1/` and `pisier_approach/`.

- T. Seppäläinen, arXiv:1709.05771v3, the lecture notes published as [Seppäläinen 2018]: Section 4.1, Definition 4.1, Theorem 4.2, (4.10), (4.15), Theorem 4.4.
- M. Balázs, R. Basu, S. Bhattacharjee, arXiv:2308.07312v1: Proposition 1.5, equations (1.2) and (1.3), and the convention $L_T=\{x+y=T\}$, $\psi(u,v)=u-v$ on page 3.
- M. Ledoux, B. Rider, arXiv:0912.5040v1: Theorems 1 and 2.
- E. Cator, L. Pimentel, "On the local fluctuations of last-passage percolation models", arXiv:1311.1349v1: Lemma 1, Theorems 2 and 5.
- M. Balázs, O. Busani, T. Seppäläinen, "Local stationarity of exponential last passage percolation", arXiv:2001.03961v2: Theorem 2.1, Lemmas 4.4 and 4.5.
- S. Bobkov, B. Volzone, arXiv:2311.03506v1: Theorem 1.1, which states Pisier's inequality and cites [Pisier 1986].

Not opened: [Pisier 1986] (a book chapter), [Boucheron–Lugosi–Massart 2013] (a book), [Harris 1960], and [O'Connell–Yor 2001], whose publisher page did not load and which is not on arXiv. Their locators are unchecked.

Numerics were run at `nice -n 10` on one core, with scripts outside the repository. They are sanity checks and do not decide any verdict. Every verdict below rests on a proof or on an exact computation written in this report.

## Verdicts

**Claim 1. Theorem 1, parts 1 to 3, with Steps 1 and 2.**

- Part 1: accepted, with minor issue 15. I checked `(PI9)` from `(SC8)`, the interval argument by parity crossing and uniqueness, the a.e. gradient formula, the sign $\{0,-1\}$ of each product, and `(PI2)`.
- Part 2: accepted.
  - `(PI3)`: I checked the rotation identity for a Lipschitz function of finitely many coordinates, the conditional law $\mathcal N(0,M_N(k)(\omega_\theta))$, and the constant $\frac\pi2\sqrt{2/\pi}=\sqrt{\pi/2}$.
  - The step tail: I checked $M_{N,j}=2t_*$, the count $\frac12r(r+1)$ of candidate branch vertices, the concavity `(PI11)` with its reachability range $1\le a\le t-1$, the bound $\tau_t(1)\le\sqrt{2(t+1)\log t}$, the concentration level $4\sqrt{(t_*+1)\log(4+r)}$, and the union bound $2(4+r)^{-6}$.
  - Minor issue 16 concerns the citation of Pisier.
- Part 3: rejected. The first step that fails is at line 55: "resampling a single coordinate ... leaves $U_{3,0}$ or $U_{3,2}$ constant whenever $v\in\{\dots,(1,4),\dots\}$". The justification given, that "paths visiting row $y\ge4$ on column $1$ cannot reach ... $b_1=(2,4)$", is false, since $(1,4)+(1,0)=b_1$.
  - Proved by direct computation. At $\overline\omega$, resample $y:=\omega_{(1,4)}\sim\mathcal N(0,1)$. Then $L(0,b_0)=25/2$, $L(0,b_1)=\max(23/2,\,21/2+y)$, $L(0,b_2)=\max(21/2+y,\,10)$ and $L(0,b_3)=10$. So $U_{3,0}=\max(-1,\,y-2)$ is nondecreasing, and $U_{3,2}=-(y+1/2)_+$ is nonincreasing. Both are nonconstant on sets of positive probability, so $\operatorname{Cov}_{(1,4)}(U_{3,0},U_{3,2})<0$ strictly.
  - The same computation at $v=(1,1)$ gives $U_{3,0}=\min(0,\max(-1,y-2))$ and $U_{3,2}=-(y+1/2)_+$, hence $\operatorname{Cov}_{(1,1)}<0$. The same holds at $(1,2)$ and $(1,3)$. So the claim that the interior vertices are insensitive "except in tails of probability at most $1-\Phi(8)$" is false: $U_{3,2}$ is nonconstant there with probability $\mathbb P(y>-1/2)>0.69$.
  - Numerical, with the standard resampling $\omega_v\sim\mathcal N(0,1)$ and the other coordinates at $\overline\omega$: $\sum_{v\in V_3}\operatorname{Cov}_v(U_{3,0},U_{3,2})=-0.447$. The contributions are $+0.019$ at each of $(0,1)$ and $(0,2)$, $+0.020$ at $(0,4)$, $-0.121$ at each of $(1,1),(1,2),(1,3)$, and $-0.142$ at $(1,4)$. Under the reading the text seems to use at line 55, $\omega_v\sim\overline\omega_v+\mathcal N(0,1)$, the sum is $-0.409$. Under perturbations of size $10^{-2}$ it stays in $[-0.463,-0.440]$. The claimed "$>0.4$" is false for this configuration.
  - The existential statement itself may still be true. Numerical: a random search found the configuration of issue 1, for which the sum is $0.948$ and stays above $0.947$ under perturbations of size $10^{-2}$. This is not a proof.

**Claim 2. Theorem 1, part 4, and Step 3.** `(PI5)` is accepted. `(PI4)` is not proved by Step 3 and is accepted after the repair of issue 2, which also proves the case "in particular, if $\alpha>1$". Issue 3 is also needed when $\alpha>6$.

- The exact hypothesis. $N$ and $k$ are fixed, and $\sup_{0\le j<k}\mathbb P(M_{N,j}>r)\le Ar^{-\alpha}$ for every real $r\ge1$. The constants $C_1(A,\alpha,q)$ and $C_2(A,\alpha,q_0,B_0)$ do not depend on $N$ or $k$. `(PI5)` needs the additional hypothesis $\sup_{0\le j<k}\mathbb E|U_{N,j}|^{q_0}\le B_0$ with $q_0>2$.
- Checked and correct: `(PI12)`; the bounds $\mathbb E\min(M,T)\le1+\frac{A}{1-\alpha}T^{1-\alpha}$ and $\mathbb E[\sqrt M\mathbf 1_{\{M>T\}}]\le\frac{\alpha}{\alpha-1/2}AT^{1/2-\alpha}$; and the three $L^1$ rates $k^{1/(2\alpha)}$, $\sqrt{k\log(2+k)}$ and $\sqrt k$.
- The failing step is the split at $z_*$ on line 71. With $\mathbb EX\le C_0k^{\beta_1}$ and $\mathbb P(X>z)\le C''k^{1+2\alpha}z^{-2\alpha}$, the two terms $z_*^{q-1}\mathbb EX$ and $k^{1+2\alpha}z_*^{q-2\alpha}$ balance at the stated $z_*$. They give the exponent
$$\beta_1+(q-1)\frac{1+2\alpha-\beta_1}{2\alpha-1}=q-\theta_q(\alpha)+\frac{q-1}{2\alpha-1},$$
not $q-\theta_q(\alpha)$.
  - At $q=2$ and $\alpha=3/2$ the argument gives $k^{9/4}$, against the claimed $k^{7/4}$.
  - At $q=2$ it gives a saving only for $\alpha>2$, against the claimed $\alpha>1$.
  - The loss comes from the union bound over the $k$ steps, which costs a factor $k^{1/(2\alpha)}$ in the weak-$L^{2\alpha}$ scale of $X$.
- Issue 2 gives the repair, which is proved here. Use Minkowski's inequality in $L^p$ with $p:=2\alpha-1/\log(2+k)$, and then the same Hölder interpolation the document uses for `(PI5)`. This gives `(PI4)` exactly as stated, with $\kappa_q(\alpha)\le\alpha+\frac32$.
- `(PI5)`: I checked $\|X\|_{q_0}\le2kB_0^{1/q_0}$, the Hölder exponents $\frac{q_0-2}{q_0-1}$ and $\frac1{q_0-1}$, the exponent $2-\theta^*$, and the power $\frac{q_0-2}{2(q_0-1)}$ of the logarithm at $\alpha=1$. All are correct.
- Comparison with the KPZ value $\alpha=2/3$, which is heuristic: under it, `(PI4)` gives $q<4/3$ only, and a variance bound needs the extra hypothesis of `(PI5)`.

**Claim 3. Proposition 2 and Step 4.** Accepted after the minor repairs of issue 13. Its use in Sections 3, 4 and 6 overclaims: issues 11 and 12.

- Checked and correct: the formula for $\partial_{X_m}F_k$; $R_k=\sum_m2^mI_m$; the bound $\mathbb P(I_m=1)\le\phi(a_m)/a_m\le C_22^{-\alpha m}$; the tail $\mathbb P(R_k>r)\le C_\alpha r^{-\alpha}$; and $\mathbb E|F_k-\mathbb EF_k|\le2\mathbb EF_k\le C_\alpha\sqrt k$.
- Also correct: the bound $\operatorname{Var}Y_m\ge\frac12c_m^2\,\mathbb P(Y_m=c_m)$ for a variable equal to $0$ with probability at least $1/2$, and the conclusion $\operatorname{Var}F_k\ge c_{2/3}k^{7/3}/\log k$ at $\alpha=2/3$.
- Two defects:
  - $a_1>0$ does not exist for $\alpha\le1$, since $1-\Phi(a_1)=2^{-\alpha}\ge1/2$.
  - The factor $e^{-3/2}$ holds only once $\frac1{2a^2}+\log(1+a^{-2})\le\frac12$, which fails for $a\le1.5$.

  Both are repaired by restricting to $m\ge m_0(\alpha)$.

**Claim 4. Theorem 3, with Steps 5 and 6.**

Part 1 is accepted after the repairs of issues 4, 5, 6 and 7. One displayed claim is false: $\operatorname{Var}\le2C_3k$ for $k\le\varepsilon^{-3/4}$ fails, and the correct range is $k\le\varepsilon^{-2/3}$ (issue 4).

- Checked and correct:
  - The pathwise sandwich `(PI14)`, by the cocycle property, the domination $\widehat B(x,y)\ge L(x,y)-\omega_x$, equality along the geodesic, and `(PI9)`.
  - The law of $\widehat B^\rho(b_j,b_{j+1})$. By reversal of [Seppäläinen 2018, Theorem 4.2(i) and Definition 4.1] along the down-right staircase $b_{j+1},\,b_{j+1}+e_1=b_j+e_2,\,b_j$, the increments are independent copies of $X-Y$ with $X\sim\mathrm{Exp}(\rho)$ and $Y\sim\mathrm{Exp}(1-\rho)$.
  - The mean $k(\rho^{-1}-(1-\rho)^{-1})\le6R\sqrt k$ and the variance bound $32k$.
  - The crossing distance $\frac85\frac{R}{\sqrt k}N\ge\frac32RN^{2/3}$, which uses $N\ge k^{3/2}$.
  - Reachability for $|s(x)|\le\frac74N$ when $N\ge512$.
  - The use of [Balázs–Basu–Bhattacharjee 2023, Proposition 1.5(i)] with $T=2N$.
  - The perturbation bound $\mathbb E[(P^\varepsilon-P^0)^2]\le C\varepsilon^2N^2$.
- Two errors in Step 5, both repairable: the direction $\xi(\rho)$ is inverted relative to the means used (issue 5), and the centre $\frac65N$ is wrong (issue 6).
- At $\varepsilon=0$ the statement is the local comparison method of [Cator–Pimentel 2015, Lemma 1], which they state for the lattice model as straightforward, used with the exponential Busemann functions as in [Balázs–Busani–Seppäläinen 2021]. I did not find the display $\operatorname{Var}P_N^0(k)\le C_0k$ for $N\ge k^{3/2}$ stated in the sources I opened. The method is known, so the novelty claim must go (issue 7). The case $\varepsilon>0$ adds a crude perturbation bound.

Part 2 is not accepted as proved. It is accepted as conditional on the exit-point estimate (EP) of issue 8, or as proved once a proof of (EP) is written.

- Checked and correct:
  - The comparison `(PI15)`, by crossing of semi-discrete paths, and its counterpart at $\theta_+$.
  - The identification of the vertical increments of $L^{\mathrm{stat},\theta}$ with the queue lengths of tandem Brownian queues whose arrival process is a Brownian motion with drift $\theta$. Their stationary law is a product of $\mathrm{Exp}(\theta)$, by the stationary law $\mathrm{Exp}(\theta)$ of the supremum of a Brownian motion of variance $2$ and drift $-\theta$, and by iterating the output theorem. I could not check the locator in [O'Connell–Yor 2001].
  - The mean bounds $\frac k{\theta_-}-\Delta_0\le(R+\frac12)\sqrt{k/m}$, the variance bound $\frac{4k}m$, and the scaling reduction.
- The step "Comparing row $-1$ against $i_0$ ... shows that the entry events fail with probability at most $Ce^{-cR^{3/2}}$" is asserted in one sentence. It needs control of $\sup_{0<s\le1}\bigl(W_{-1}(s)+\theta s+L^{\mathrm{BM}}((s,0),(1,m))\bigr)$ uniformly in $s$, which is not given. A crude bound through the monotonicity of $s\mapsto W_0(s)+L^{\mathrm{BM}}((s,0),(1,m))$ loses the drift $\theta\approx\sqrt m$ and does not suffice.
- The locator [Ledoux–Rider 2010, Theorem 2] is wrong (issue 9).
- Neither part is a main target of `AGENTS.md` (Claim 6).

**Claim 5. `RO-15` and `RO-16`.**

`RO-15` states the scope Proposition 2 gives, after the minor repairs of issue 14. Its left column is the abstract implication, refuted at $\alpha=2/3$ and, with $M=\lceil4\log_2k\rceil$, for every $\alpha\in(1/2,3/4)$. Its right column names as open what `(PI5)` already proves conditionally.

`RO-16` is rejected as written (issue 1). Its control, "$\sum_v\operatorname{Cov}_v(U_{3,0},U_{3,2})>0.4$" on the stated open set, is false: the sum there is negative by the computation in Claim 1. The ruled-out implication may still fail, as the numerics suggest, but `RO-16` has no proof until a new example is proved. Its scope must also say that a positive sum at fixed exterior configurations does not bear on the averaged sum $\sum_v\mathbb E[\operatorname{Cov}_v(U_{N,j_1},U_{N,j_2})]$, which is the quantity in an Efron–Stein bound.

**Claim 6. Section 6, the attribution in Section 3, and the comparison with the baseline.**

Section 6 is rejected as written (issue 12). It contains draft text and a false scaling claim, $\operatorname{Var}P_N(k)\asymp k^{2/3}$. Its item 1 rests on the rejected part 3, and its item 2 claims a scope that Proposition 2 does not give.

Section 3 is rejected as written (issues 7, 10, 11):

- It omits that FPP `note5.md`, Theorem 2, cited from `results/31-coalescence-rate/STATUS.md`, proved the first-passage analogue of `(PI3)` and of Theorem 1(4). That analogue is $\mathbb E|P_n(k)-\mathbb EP_n(k)|\le\sqrt\pi\,\mathbb E\sqrt{W_n(k)}$, together with a variance power saving for every exponent $\alpha>1/2$. Theorem 1(4) reaches a variance bound only for $\alpha>1$ or under an extra moment hypothesis.
- It omits the local comparison method behind Theorem 3.
- It calls every statement new.

Comparison with the baseline: no statement of `R15` is a main target of `AGENTS.md`.

- Theorem 1, parts 1 to 3, and Proposition 2 are structural facts and controls.
- Theorem 1(4) is a conditional implication from a coalescence exponent. Its first-passage version is already proved, under weaker hypotheses, in FPP `note5.md`, Theorem 2.
- Theorem 3(1) at fixed $\varepsilon>0$ gives nothing as $k\to\infty$, since $\varepsilon^2N^2\ge\varepsilon^2k^3$.
- Theorem 3(2) holds in a near-axis regime $m\le n^{1/3-\delta}$ and gives no fixed-direction statement `(PI16)`.

`R15` does not go beyond the baseline.

Controls of rule 6:

- `(PI3)` is an identity valid for every Lipschitz Gaussian functional, so Gaussian block-maxima do not test it.
- The interval property uses only planarity and directedness, so it also holds on the corridor DAGs of `RO-6`. This is consistent with its giving no variance bound there.
- The truncation of Step 3 is consistent with Proposition 2.
- No step uses shape regularity, so the Cantor-staircase and fat-Cantor controls do not apply.

## Issues

1. **Fatal. Line 18, line 55, `RO-16`.** The example of Theorem 1(3) fails. The sum at $\overline\omega$ is negative, and $\operatorname{Cov}_{(1,1)}<0$ and $\operatorname{Cov}_{(1,4)}<0$ are proved in Claim 1. The text also never defines $\operatorname{Cov}_v$. The computation "$y:=\omega_v-\overline\omega_v$" uses a law centred at $\overline\omega_v$, which is not resampling from $\mathcal N(0,1)$.
   - Repair, step 1: define $\operatorname{Cov}_v(f,g)(\omega):=\mathbb E_{\omega_v'}[f(\omega^{v})g(\omega^{v})]-\mathbb E_{\omega_v'}[f(\omega^v)]\,\mathbb E_{\omega_v'}[g(\omega^v)]$, where $\omega^v$ replaces $\omega_v$ by an independent $\omega_v'\sim\mathcal N(0,1)$. It depends only on $\omega_{V_3\setminus\{v\}}$.
   - Repair, step 2: either delete part 3, `RO-16` and Section 6 item 1, or replace $\overline\omega$ by a configuration with an exact proof. Each $\operatorname{Cov}_v$ is the covariance of two piecewise-linear functions of one Gaussian, so it has a closed form, or it can be bounded by interval arithmetic.
   - Numerical starting point, rounded, at which the computed sum is $0.948$. Coordinates are $(x,y)$, and the values are listed by $x$, each list ordered by increasing $y$:
     - $x=0$: $0.46,\ 7.024,\ 1.041,\ 1.003,\ 1.083,\ 4.653,\ 6.767$.
     - $x=1$: $1.042,\ 4.226,\ -1.046,\ -1.104,\ 5.015,\ -7.927$.
     - $x=2$: $4.196,\ -3.8,\ -5.702,\ 2.415,\ 2.086$.
     - $x=3$: $2.443,\ 0.427,\ 0.465,\ -10.351$.
   - The value $0.948$ is numerical and is not a proof.

2. **Major. Line 71, `(PI4)`.** The split at $z_*$ proves only the exponent $q-\theta_q+\frac{q-1}{2\alpha-1}$ (Claim 2). Replace the text from "For $z\ge40B_1k$" to "proving `(PI4)`" by the following, which is proved.
   - Setup: for $q<p<2\alpha$, Minkowski's inequality gives $\|X\|_p\le2k\sup_j\|U_{N,j}\|_p$. The tail of issue 3 gives $\sup_j\mathbb E|U_{N,j}|^p\le C(A,\alpha)(2\alpha-p)^{-(\alpha+1)}$. Hölder's inequality gives $\mathbb EX^q\le(\mathbb EX)^{\frac{p-q}{p-1}}(\mathbb EX^p)^{\frac{q-1}{p-1}}$.
   - Exponent of $k$: inserting $\mathbb EX\le C_0k^{\beta_1}(\log(2+k))^{\frac12\mathbf 1_{\{\alpha=1\}}}$ gives $q-(1-\beta_1)\frac{p-q}{p-1}$.
   - Choice of $p$: take $p:=2\alpha-1/\log(2+k)$ whenever $1/\log(2+k)\le(2\alpha-q)/2$. Then $\theta_q-(1-\beta_1)\frac{p-q}{p-1}\le\frac{(q-1)(1-\beta_1)}{(2\alpha-1)(2\alpha-1-\eta)\log(2+k)}$ with $\eta:=1/\log(2+k)$, so the loss is a factor $k^{O(1/\log k)}=O(1)$. The other factor is at most $(\log(2+k))^{\alpha+1}$, because $\frac{q-1}{p-1}\le1$.
   - Small $k$, below $e^{2/(2\alpha-q)}$, are absorbed into $C_1(A,\alpha,q)$.
   - Result: `(PI4)` holds with $\kappa_q(\alpha):=\alpha+1+\frac12\mathbf 1_{\{\alpha=1\}}$, and in particular for $q=2$ whenever $\alpha>1$.

3. **Major for $\alpha>6$, minor otherwise. Lines 17, 64, 71.**
   - The fixed floor $2(r+4)^{-6}$ of Step 2 caps the step tail at $u^{-12}$. So "$\mathbb P(|U_{N,j}|>u)\le C'u^{-2\alpha}(\log(2+u))^\alpha$" is not proved for $\alpha>6$, and neither is `(PI4)` for $12\le q<2\alpha$.
     - Repair, Step 2: use the concentration level $x=\sqrt{2(\gamma+2)\log(4+r)}$ with $\gamma:=2\alpha+1$. The failure probability becomes $2(4+r)^{-\gamma}$, and the constant $10$ becomes $\sqrt2+2\sqrt{2(\gamma+2)}$.
     - Repair, statement: in Theorem 1(2), keep the constant $10$ for the stated bound and add the $\gamma$-version.
   - Separately, at $u=20$ the choice $r+1=\lfloor u^2/(200\log(2+u))\rfloor$ gives $r+1=0$. Replace "$u\ge20$" by "$u\ge40$", and absorb smaller $u$ into $C'$.

4. **Major. Line 33.** "For $1\le k\le\varepsilon^{-3/4}$ we have $\operatorname{Var}P_{k^2}^\varepsilon(k)\le2C_3k$" is false as derived: $\varepsilon^2k^4\le k^{4/3}$ there. Replace $\varepsilon^{-3/4}$ by $\varepsilon^{-2/3}$, which is the case $\delta\in[1/3,1/2]$ of the preceding sentence. Also replace "we have the power saving" by "we have the bound". At fixed $\varepsilon>0$ the range of $k$ is bounded, so this is not an asymptotic power saving.

5. **Minor. Line 79.**
   - The problem: $\xi(\rho):=(\rho^2,(1-\rho)^2)$ is inverted. With it, the backward ray from $b_0$ meets level $0$ at $s=-2N\frac{1-2\rho}{(1-\rho)^2+\rho^2}$, and the increment mean is $k((1-\rho)^{-1}-\rho^{-1})$. Both are the opposites of what lines 79 to 81 use.
   - Repair: write $\xi(\rho):=((1-\rho)^2,\rho^2)$, which is [Seppäläinen 2018, (4.10)] with $\alpha=\rho$. Then the means, the law $X_\rho-Y_\rho$ and the crossing formula at line 81 are all consistent.

6. **Minor. Line 81.**
   - The problem: at $\rho=1/4$ the straight-line crossing is $\frac85N$, not $\frac65N$. A window of half-width $\frac N2$ around $\frac85N$ leaves the range $|s|\le\frac74N$ used for reachability.
   - Repair: replace "$|s(x_0(1/4))-\frac65N|>\frac12N$ or $|s(x_k(3/4))-(2k-\frac65N)|>\frac12N$" by "$|s(x_0(1/4))-\frac85N|>\frac18N$ or $|s(x_k(3/4))-(2k-\frac85N)|>\frac18N$". [Balázs–Basu–Bhattacharjee 2023, Proposition 1.5(i)] with $T=2N$ and $\ell=N^{1/3}/(8\cdot2^{2/3})$ still gives $C_1e^{-cN}$.

7. **Major. Lines 40 and 78 to 81, attribution of Theorem 3(1).** Replace "Theorem 3 is new and combines ..." by the following. "At $\varepsilon=0$, part 1 is an application of the local comparison method of [Cator–Groeneboom 2006] and [Cator–Pimentel 2015, Lemma 1], with the Busemann functions of [Seppäläinen 2018, Theorem 4.2] and the exit bound of [Balázs–Basu–Bhattacharjee 2023, Proposition 1.5(i)], as in [Balázs–Busani–Seppäläinen 2021, Section 5]; we did not find the displayed variance bound stated in these sources. The extension to $\varepsilon>0$ is a direct perturbation: it bounds $\|P_N^\varepsilon(k)-P_N^0(k)\|_{L^2}$ by a constant times $\varepsilon N$, so it adds $C\varepsilon^2N^2$ to the variance." Add the two references.

8. **Major. Line 90.** The exit-point step is not proved. Either write its proof, or relabel Theorem 3(2) "conditional on (EP)" and state (EP) as a display before the theorem: there are absolute constants $C,c$ such that for every $m\ge4$, every $1\le k\le m^{2/3}$ and every $2\le R\le m^{1/3}$, the following hold.
   - The maximizer of $L^{\mathrm{stat},\theta_-}(1,m)$ enters from row $-1$ with probability at most $Ce^{-cR^{3/2}}$.
   - The maximizer of $L^{\mathrm{stat},\theta_+}(1,m+k)$ enters through the left edge with probability at most $Ce^{-cR^{3/2}}$.

   Here $\theta_-=\sqrt m/(1+Rm^{-1/3})$ and $\theta_+=\sqrt m(1+Rm^{-1/3})$. The text uses $R$ up to $m^{1/3}$ for $\theta_-^*=\frac12\sqrt m$, outside its stated range $R\le\frac12m^{1/3}$. Almost sure uniqueness of the maximizers must also be stated.

9. **Minor. Lines 40 and 90.** [Ledoux–Rider 2010, Theorem 2] is the Laguerre ensemble. The Hermite bound for $\lambda_{\max}(\mathrm{GUE})$ is Theorem 1 of arXiv:0912.5040v1. Replace "Theorem 2" by "Theorem 1" in both places, after checking the numbering in the published version.

10. **Major. Line 40, missing baseline.** Add after the sentence on `note3.md` and `upper-contact.md`: "`FPP` `note5.md`, Theorem 2 (Result 31), proved for undirected exponential first-passage percolation the bound $\mathbb E|P_n(k)-\mathbb EP_n(k)|\le\sqrt\pi\,\mathbb E\sqrt{W_n(k)}$ and, without a shape hypothesis, that a uniform adjacent-branch tail with exponent $\alpha>1/2$ gives $\operatorname{Var}P_n(k)\le Ck^{2-\theta}$ for every $\theta<1-1/(2\alpha)$." Then add: "Theorem 1, parts 2 and 4, are the directed Gaussian analogues. Because adjacent anti-diagonal targets are not joined by a directed step, part 4 reaches the variance only for $\alpha>1$ or under the moment hypothesis of `(PI5)`, so it is weaker than the first-passage implication in this respect." Delete "All statements of Theorem 1, Proposition 2, and Theorem 3 are new".

11. **Major. Lines 40, 46 and 98: "sharp $L^q$ power savings up to $q=2\alpha$" and "Proposition 2 ... proves optimality of the threshold $q<2\alpha$".**
   - Proposition 2 is a function of $M$ independent Gaussians with no decomposition into steps $U_{N,j}$, so it does not satisfy the hypothesis of Theorem 1(4).
   - The per-step tails of Theorem 1(4) do not imply its hypothesis on $k^{-1}\|\nabla F\|_2^2$.
   - With $M=\lceil4\log_2k\rceil$ it gives $\mathbb E|F_k-\mathbb EF_k|^q\gg k^q$ only for $q>8\alpha/3$. The order is $k^{5q/2-4\alpha}$, up to logarithms.
   - Repair: replace both claims by "Proposition 2 shows that the tail $\mathbb P(k^{-1}\|\nabla F\|_2^2>r)\le Cr^{-\alpha}$ with $\alpha\in(1/2,3/4)$ and the bound $\mathbb E|F-\mathbb EF|\le C\sqrt k$ do not imply $\operatorname{Var}F=O(k^2)$", and delete "sharp".

12. **Major. Lines 96 to 98, Section 6.**
   - Delete the draft text from "and with $\operatorname{Var}P_N(k)\asymp k^{2/3}$" through "cleanly!", and the clause $\operatorname{Var}P_N(k)\asymp k^{2/3}$, which is false. The stationary regime gives order $k$.
   - Item 1 must be deleted until issue 1 is repaired. After the repair, its scope must say that it concerns the sum at a fixed exterior configuration, not the averaged sum in an Efron–Stein bound.
   - Item 2: replace "using only $\|\nabla_\omega P_N(k)\|_2^2=M_N(k)$ and an adjacent coalescence exponent" by "using only the tail of $k^{-1}\|\nabla F\|_2^2$ with exponent $\alpha\in(1/2,3/4)$ and the $L^1$ bound $O(\sqrt k)$".

13. **Minor. Line 74, Step 4.**
   - Delete "$\sum_{m=1}^{m_0}2^m<2^{m_0+1}$? Wait:".
   - $a_1>0$ with $1-\Phi(a_1)=2^{-\alpha}$ does not exist for $\alpha\le1$. Index the sum in `(PI6)` by $2\le m\le M+1$.
   - State that $c_1\sqrt m\le a_m\le C_1\sqrt m$, and the factor $e^{-3/2}$, hold for $m\ge m_0(\alpha)$, and restrict the lower bound `(PI13)` to $m\ge m_0(\alpha)$.
   - Write "Mills ratio" for "mill's ratio".

14. **Minor. `RO-15`.**
   - Left column: replace "($\alpha\in(1/2,1]$)" by "for some $\alpha\in(1/2,1]$, in particular every $\alpha\in(1/2,3/4)$". With $M=\lceil4\log_2k\rceil$, Proposition 2 gives $\operatorname{Var}F_k\ge c_\alpha k^{5-4\alpha}/\log k\gg k^2$ exactly when $\alpha<3/4$.
   - Right column: replace "Combining coalescence exponent ... (`Thm 1(4)`)" by "Proving the hypotheses of `(PI5)`: a uniform adjacent coalescence exponent $\alpha>1/2$ together with uniform $L^{q_0}$ bounds on $U_{N,j}$ for some $q_0>2$; and any argument that uses the step decomposition of $P_N(k)$, which Proposition 2 does not model."

15. **Minor. Line 13 and line 5.**
   - Write "the set $I_N(v)$ is empty or a discrete interval".
   - Define $\Omega_{\mathrm{uniq}}$ for $\mathbb Z^2$ as the event that distinct finite directed paths have distinct weights. `strip-coalescence-lpp.md` defines only $\Omega_{\mathrm{uniq}}(Q)$ for strips.

16. **Minor. Line 58.** [Pisier 1986] is cited for the identity `(PI10)`, but the inequality it is known for is stated for smooth functions. Bobkov–Volzone, arXiv:2311.03506v1, Theorem 1.1, states it that way and cites LNM 1206 without a theorem number. Add the following: "`(PI10)` holds for every $(\omega,\omega')$ outside a null set, because $\theta\mapsto P_N(k)(\omega_\theta)$ is Lipschitz, the set where $P_N(k)$ is not differentiable is Lebesgue-null, and $\omega_\theta\sim\mathcal N(0,I)$ for each $\theta$, so Fubini's theorem applies." The locator "Theorem 2.2" is unchecked.

17. **Minor. Line 55.**
   - [Harris 1960, Theorem 4.1] is unchecked.
   - The inequality used is the one-variable case of the association inequality proved in Step 3 of `strip-coalescence-lpp.md`; cite that instead.
   - Harris's inequality gives $\ge0$, so strict positivity needs a separate sentence.

18. **Minor. Line 86.**
   - The cited Step 6 of `unrestricted-coalescence-lpp.md` gives only the direction from discrete paths to continuous paths, $|\omega(\pi)-\ell^{\mathrm{BM}}(\widetilde\pi)|\le2(\text{rows})M_{\mathrm{BM}}$. The two-sided bound $|P^{\mathrm{vert}}-P^{\mathrm{BM}}|\le4(m+k+2)M_{\mathrm{BM}}$ also needs the converse, which rounds jump times to integers. Add that sentence here.
   - That document is still under refereeing, so the argument should be self-contained.

19. **Minor. Line 36.** The factor $\frac{n+1}n$ is dropped. Write "$\le2C_4(k^{-1}+n^{-3\delta}k^{-2}\log n)$".

20. **Minor. Line 46.** "$k^{3-\alpha}/\log k$" should be "$k^{5-4\alpha}/\log k$ for $M=\lceil4\log_2k\rceil$". The two agree only at $\alpha=2/3$. Also "probability $2^{-\alpha m}m^{-1/2}$" should be "probability at most $C2^{-\alpha m}$", which is what Step 4 proves.

21. **Minor. Line 21.** $\kappa_q(\alpha)$ is not given. Give the value from issue 2.

## What remains open or unchecked

- The statement of Theorem 1(3). It is numerically plausible, with a sum of $0.948$ at the configuration of issue 1, and it needs an exact proof.
- The exit-point estimate (EP) of issue 8.
- Whether the display $\operatorname{Var}P^0_N(k)\le Ck$ for $N\ge k^{3/2}$ appears verbatim in the literature. I searched only Cator–Pimentel, Balázs–Busani–Seppäläinen and Seppäläinen's notes.
- The locators [Pisier 1986, Theorem 2.2], [Harris 1960, Theorem 4.1], [O'Connell–Yor 2001, Theorem 2] and [Boucheron–Lugosi–Massart 2013, Theorem 5.6], which I did not open.
- The theorem numbering of the published Ledoux–Rider paper; I read arXiv v1 only.
- Step 6 of `unrestricted-coalescence-lpp.md`, which is under its own referee.

No main target of `AGENTS.md` is reached by `R15`.

Referee report complete.
