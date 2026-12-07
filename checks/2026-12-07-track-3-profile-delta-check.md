# Referee report: delta check of Track 3, profile increments, `R15`

Fresh-context referee, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-delta-R15.md`.

## What I checked

The version checked is commit `ed00395`, read with `git show ed00395:<path>`. Each paragraph of the document is one line, so a line number names a paragraph.

- `work/track-3-coalescence/profile-increments-lpp.md`, lines 1 to 129 in full. Theorem 1 is lines 11 to 22, Proposition 2 lines 24 to 27, Theorem 3 lines 29 to 36, Section 3 line 40, Section 4 lines 44 and 46, Step 1 lines 50 to 61, Step 2 lines 63 to 70, Step 3 lines 72 to 77, Step 4 lines 79 to 82, Step 5 lines 84 to 89, Step 6 lines 91 to 108, Section 6 lines 110 to 116, and the references lines 118 to 129.
- The changes, by `git diff dacc9a6 ed00395` on that file, compared line by line with the text at `dacc9a6`. The document is identical at `dacc9a6`, `5b7f5d1` and `7474e51`, so the referee Q3 checked the version I compare against.
- `work/track-3-coalescence/corrections-2026-12-07.txt`, only the round "## Round 1, referee Q3 of 2026-12-07", lines 221 to 318.
- The referee report `checks/2026-12-07-track-3-profile-referee.md`. The brief places it at `dacc9a6`, but it does not exist there: it was added in `5b7f5d1` and is unchanged through `ed00395`. I read it at `ed00395`.
- At the root: `AGENTS.md`, `writing-style.md`, `README.md`, and `RULED-OUT.md`, lines 1 to 22, with `RO-15` at line 21 and `RO-16` at line 22. Also `notes/2026-11-18-scoping-lpp-vs-fpp.md`.
- Of other track documents, only what the document cites by number: `strip-coalescence-lpp.md`, Step 3, line 76, for the positive association inequality.
- First-passage baseline, read only: `~/Dropbox/Curr_Projects/FPP/work/nitromannitol/astra-profile/note5.md`, Theorem 2, lines 35 to 55.

Sources opened, with versions. The first eight are in `work/numerics-busemann-brownian/neon-open-questions/sources/`; the last three I downloaded to `~/.cache/lpp-referee-sources/delta-r15/`.

- T. Seppäläinen, arXiv:1709.05771v3: title page, Definition 4.1 with (4.2), Theorem 4.2(i) and (4.10).
- M. Balázs, R. Basu, S. Bhattacharjee, arXiv:2308.07312v1: page 3 conventions, Proposition 1.5(i), (1.2) and (1.3).
- M. Ledoux, B. Rider, arXiv:0912.5040v1: (1.2) and Theorem 1.
- T. Bodineau, J. B. Martin, arXiv:math/0410042v1: Section 2, (2.1) and the GUE identification on page 3.
- N. Gozlan, C. Léonard, arXiv:1003.3852v1: (2), Theorem 1.5, Corollary 3.4, Corollary 4.4.
- S. Bobkov, B. Volzone, arXiv:2311.03506v1: title page and Theorem 1.1 with its proof.
- E. Cator, L. Pimentel, arXiv:1311.1349v1: introduction and the remarks after Theorem 2 on the lattice version of Lemma 1.
- M. Balázs, O. Busani, T. Seppäläinen, arXiv:2001.03961v2: the section headings of Sections 4 to 6.
- E. Sorensen, PhD thesis, arXiv:2306.09584v1: Section 3.4.1, Theorem 3.4.1.
- O. Busani, T. Seppäläinen, E. Sorensen, arXiv:2203.13242v8: Section 1.5, to see whether it contains an exit-point bound for Brownian last-passage percolation. It does not; it uses exponential last-passage percolation.
- M. Ledoux, B. Rider, Electron. J. Probab. 15 (2010), the published PDF from the EMIS mirror: the numbering of Theorems 1 and 2.

Bibliographic data checked by web search: Cator–Pimentel, Stochastic Process. Appl. 125 (2015), 538–551; Cator–Groeneboom, Ann. Probab. 34 (2006), 1273–1295.

Not opened: [O'Connell–Yor 2001], which the document now marks as not checked directly, and [Pisier 1986], which it cites only through Bobkov–Volzone.

Numerics, at `nice -n 10` on one core with a script outside the repository: the sum of Theorem 1(3) at the new configuration, by quadrature against the exact resampling law $\mathcal N(0,1)$. It is a sanity check and decides nothing.

## Verdicts

### Claim 1. The issues of the report of referee Q3

1. **Issue 1, fatal: repaired as asked, with a new example that I checked in full. Proved.**
   - $\operatorname{Cov}_v$ is now defined in Theorem 1(3), line 18, exactly as Q3 asked. The covariance uses resampling from $\mathcal N(0,1)$. It depends only on $\omega_{V_3\setminus\{v\}}$.
   - The new configuration has $\overline\omega=10$ at $(1,0),(0,4),(0,5),(2,3)$, $\overline\omega_{(1,4)}=20$, and $0$ at the other seventeen vertices of $V_3$. I recomputed by hand, for each of the 22 vertices, the four functions $F_j^{(v)}(y)=L((0,0),b_j)$ with $\omega_v=y$. At $\overline\omega$ we have $F_0=20$, $F_1=30$, $F_2=30$ and $F_3=20$, and $F_1$ and $F_2$ are each attained by two paths.
   - All five cases of lines 56 to 60 are correct:
     - Case 1: 13 vertices, where one of the two increments is constant.
     - Case 2: at $(1,1),(1,2),(1,3)$ we have $F_1=30+y_+$ and $F_0=20+y_+$, so $U_{3,0}\equiv10$.
     - Case 3: at $(0,4)$ the two increments are $10+(y-10)_+$ and $-10+\min(y-10,0)$, and at $(1,0)$ they are $20-\min(y_+,10)$ and $-10-(y-10)_+$. In each pair both functions are monotone in the same direction.
     - Case 4: at $(1,4)$ we have $U_{3,0}=(y-10)_+=-U_{3,2}$. The bound $\int_{10}^\infty y^2\phi=10\phi(10)+1-\Phi(10)\le10.1\phi(10)$ holds.
     - Case 5: at $(0,1),(0,2),(0,3)$ we have $U_{3,0}=10+\min(y_+,10)$ and $U_{3,2}=-10+\min(y,0)$. Their product of centred parts vanishes identically, and $\mathbb E\min(Y,0)=-(2\pi)^{-1/2}$.
   - The sum is at least $\frac3{2\pi}-(3(2\pi)^{-1/2}+10.1)\phi(10)>0.477-10^{-20}>0.47$. The continuity step at line 61 is correct. The constant 14 is generous, since $|U_{3,j}(\omega^v)|\le12\max_{u\ne v}|\omega_u|+2|\omega_v'|$.
   - Numerical: at $\overline\omega$ the sum is $0.4774648$, against $\frac3{2\pi}=0.4774648$. Only the three vertices of case 5 contribute visibly, $0.159155$ each. Under 20 random perturbations of every coordinate by at most $10^{-2}$, the sum stays in $[0.461,0.488]$.
   - What `RO-16` can now say. The control is proved. The statement "for every $N$, every $j_1\ne j_2$ and every configuration, $\sum_v\operatorname{Cov}_v(U_{N,j_1},U_{N,j_2})\le0$" is false at $N=3$, $(j_1,j_2)=(0,2)$, on an open set. The scope must keep Q3's sentence: a positive sum at fixed exterior configurations does not bear on the averaged sum $\sum_v\mathbb E[\operatorname{Cov}_v]$ of an Efron–Stein bound, which remains open. The proposed text at lines 313 to 316 of the corrections file says this. It uses $V_N$ without defining it (issue 10 below).
2. **Issue 2: repaired as asked. Proved.** I checked every step of line 77:
   - Minkowski's inequality: $\|X\|_p\le2k\sup_j\|U_{N,j}\|_p$.
   - The moment bound $\sup_j\mathbb E|U_{N,j}|^p\le C''(A,\alpha)(2\alpha-p)^{-(\alpha+1)}$, by the substitution $t=(2\alpha-p)\log u$ and $\log(2+u)\le2\log u$ for $u\ge40$.
   - The interpolation exponents $\frac{p-q}{p-1}$ and $\frac{q-1}{p-1}$.
   - The identity $\theta_q-(1-\beta_1)\frac{p-q}{p-1}=\frac{(1-\beta_1)(q-1)\eta}{(2\alpha-1)(2\alpha-1-\eta)}$, and the bound $\frac{2(1-\beta_1)(q-1)}{(2\alpha-1)^2\log(2+k)}$, which uses $\eta\le\frac{2\alpha-q}2\le\frac{2\alpha-1}2$.
   - The logarithmic power $\kappa_q(\alpha)=\alpha+1+\frac12\mathbf 1_{\{\alpha=1\}}$.
   - Small $k$, handled with $p=\frac{q+2\alpha}2>1$.
   - The case $q=2$, $\alpha>1$, which gives $\theta_2=\frac{\alpha-1}{2\alpha-1}$.
3. **Issue 3: repaired as asked. Proved.**
   - Line 70 uses $x=\sqrt{2(\gamma+2)\log(4+r)}$. The union bound over $\frac12r(r+1)\le\frac12(4+r)^2$ vertices and two targets gives $2(4+r)^{-\gamma}$, and $K_6=\sqrt2+8<10$.
   - At line 77, $u_0(\alpha)=\max(40,(4K_\gamma^2)^{2/3})$ gives $r\ge1$, $r+4\le4(r+1)\le(2+u)^2$, using $K_\gamma^2>50$, and $K_\gamma\sqrt{(r+1)\log(4+r)}\le u$. With $\gamma=2\alpha+1$ the step tail is $C'u^{-2\alpha}(\log(2+u))^\alpha$ for every $\alpha>1/2$.
4. **Issue 4: repaired as asked. Proved.** With $N=k^2$ and $k\le\varepsilon^{-(1-\delta)}$ we have $\varepsilon^2k^4\le k^{(2-4\delta)/(1-\delta)}$, and the exponent is at most $1$ exactly when $\delta\ge1/3$.
5. **Issue 5: repaired as asked.**
   - [Seppäläinen, (4.2), (4.10)] gives $B_{x-e_1,x}\sim\mathrm{Exp}(1-\alpha)$, $B_{x-e_2,x}\sim\mathrm{Exp}(\alpha)$ and $\xi(\alpha)\propto((1-\alpha)^2,\alpha^2)$.
   - After reversal, $\widehat B^\rho(b_j,b_{j+1})=\widehat B^\rho(b_j,b_j+e_2)-\widehat B^\rho(b_{j+1},b_{j+1}+e_1)\sim X_\rho-Y_\rho$.
   - The crossing is at $s=2N\frac{(1-\rho)^2-\rho^2}{(1-\rho)^2+\rho^2}$, which is $\frac85N$ at $\rho=\frac14$. All three are now consistent.
6. **Issue 6: repaired as asked, and the step was restructured.**
   - The window $[\frac{59}{40}N,\frac{69}{40}N]\subset[0,\frac74N]$ is correct, as is $2k\le\frac14N$ for $N\ge512$, $k\le N^{2/3}$. Reachability holds for $|s|\le\frac74N\le2(N-k)$. [BBB, Proposition 1.5(i)] applies with $T=2N$ and $\ell=N^{1/3}/(8\cdot2^{2/3})$; it is uniform in $\ell>0$ and $T>0$ and in directions bounded away from the axes.
   - The new cases $N<512$ and $k<64$ are correct.
   - The rewritten tail integration has a gap in its wording (minor issue 1).
7. **Issue 7: repaired as asked.** Q3's text is in line 40 verbatim, and the references are added. One page range is wrong (minor issue 6).
8. **Issue 8: repaired by a full proof of (EP), which I checked as a new claim. Proved.** Details are under Claim 2. The range is now $2\le R\le m^{1/3}$, which covers $\theta_-^*=\frac12\sqrt m$ at $R=m^{1/3}$. Attainment of $s_+\in(0,1]$ on $\mathcal E_{\mathrm{bot}}$ is proved at line 96. The statement is close to a known result that the document does not cite (minor issue 5).
9. **Issue 9: repaired as asked.** Theorem 1 of Ledoux–Rider is the Hermite case, with the stated constants at $\beta=2$, both in arXiv:0912.5040v1 and in the published version, where Theorem 2 is the Laguerre case.
10. **Issue 10: repaired as asked.** Q3's text is in line 40, and the blanket novelty sentence is deleted. One precision about the first-passage result is missing (minor issue 8).
11. **Issue 11: repaired as asked**, at lines 40, 46 and 116. "Sharp" and the optimality claim are gone.
12. **Issue 12: repaired as asked.** The draft text and the false $k^{2/3}$ clause are deleted, the scaling sentence is now marked as an expectation, and the scopes of items 1 and 2 are those Q3 gave.
13. **Issue 13: repaired as asked.** I rechecked Step 4 in full under the new indexing:
    - $a_m>0$ exists for $m\ge2$ because $\alpha m>1$.
    - Since $a_m\ge a_2(\alpha)>0$, we have $\phi(a_m)\le C_2(\alpha)a_m2^{-\alpha m}$.
    - With $m_1=\max(2,\lfloor\log_2r\rfloor)$, the tail case split gives $\sum_{m=2}^{m_1-1}2^m=2^{m_1}-4<r$.
    - For $a_m\ge2$, $1+\frac1{2a^2}+\log(1+a^{-2})\le\frac32$.
    - Var $Y\ge\frac12c^2\mathbb P(Y=c)$.
    - The absorption of $M+1<m_0$ and the top term $k^{5-4\alpha}/\log k$ are correct.
14. **Issue 14:** the corrections file carries Q3's text for `RO-15` unchanged, lines 310 to 312. It agrees with Proposition 2: with $M=\lceil4\log_2k\rceil$ the variance exceeds $k^2$ exactly when $\alpha<3/4$.
15. **Issue 15: repaired as asked.** $\Omega_{\mathrm{uniq}}$ has full measure: two distinct directed paths have distinct vertex sets, so their weight difference involves at least one independent atomless coordinate.
16. **Issue 16: repaired as asked, and further.**
    - Q3's Lipschitz and Fubini sentence is at line 66. The identity is the one in the proof of [Bobkov–Volzone, Theorem 1.1].
    - The unchecked Boucheron–Lugosi–Massart locator is replaced by Gozlan–Léonard. Its locators are correct in arXiv:1003.3852v1: (2) is $W_1\le W_2$, Theorem 1.5 is Talagrand's inequality $T_2(2)$ for $\gamma$, Corollary 4.4 tensorizes $T_2$, and Corollary 3.4 is the Laplace-transform equivalence. Together they give $\mathbb P(|f-\mathbb Ef|>x)\le2e^{-x^2/2}$ for Euclidean 1-Lipschitz $f$.
    - Two reference entries are wrong (minor issue 6).
17. **Issue 17: repaired as asked.** Step 3 of `strip-coalescence-lpp.md` records the positive association inequality for product measures. Strict positivity now comes from the closed form of case 5, not from Harris's inequality.
18. **Issue 18: repaired as asked. Proved.** Both directions of the discretization at line 92 are correct:
    - Rounding $i_j=\min(\lfloor s_j\rfloor,n)$ keeps $s_j$ and $i_j+1$ in the same unit interval, and the end terms vanish because $s_r=n+1=i_r+1$ and $s_{-1}=i_{-1}=0$.
    - $2(2m+k)\le4(m+k+2)\le12m$.
    - The union bound uses $(n+1)(2m+1)\le4n^2$.

    $L^{\mathrm{BM}}$ and $P^{\mathrm{BM}}$ are still not defined in the document (minor issue 2).
19. **Issue 19: repaired as asked.** $\frac{n+1}n\le2$.
20. **Issue 20: repaired as asked.**
21. **Issue 21: repaired as asked.**

### Claim 2. Theorem 1, Proposition 2 and Theorem 3 as now stated

**Theorem 1: accepted.**
- Parts 1 to 3 are proved.
- Part 4 is a proved implication, conditional on the uniform adjacent coalescence tail. `(PI5)` also needs the uniform $L^{q_0}$ bound.
- Part 3 is checked above, and parts 1 and 2 were accepted by Q3 and are unchanged except for the $\gamma$-version, which is checked above.

**Proposition 2: accepted, proved.**

**Theorem 3, part 1: accepted after minor issue 1. Proved.**
- At $\varepsilon=0$ the argument is the known local comparison method, now attributed.
- I rechecked the Step 5 constants: mean $\le2.04R\sqrt k\le6R\sqrt k$, variance $\le32k$, Bernstein with denominator $\le38k$, and crossing $\ge\frac{8R}{5\sqrt k}N\ge\frac32RN^{2/3}$.
- I rechecked the perturbation step: $2\cdot4^N e^{-(3+u)^2N/6}\le2e^{-u^2N/8}$. Centring is harmless because $V$ is identically distributed, which follows from $\omega^\varepsilon$ being i.i.d. with a nonvanishing characteristic function of $\omega^0$.
- The constant $C_3$ is absolute.

**Theorem 3, part 2: accepted after minor issues 2 and 3. Proved,** including (EP). I checked every inequality of lines 100 to 108. The main points follow.

- *Setting.* $L^{\mathrm{stat},\theta}$ is the tandem-queue model restricted to $[0,1]$: $S_i$ are the queue lengths at time $0$, which are i.i.d. $\mathrm{Exp}(\theta)$ and independent of the future. The bounds in `(PI15)` and its lower counterpart hold on the events as now defined.
- *Reduction.* The trivial range $R<R_0$ is handled by the constant, and $m\ge R^3\ge R_0^3$. The condition on $R_0$ makes $\mathbb P(\mathcal A(s))\ge\frac12$ and $\mathbb P(\mathcal A'(i))\ge\frac12$, since $2n^2\epsilon^3/C_{\mathrm{LR}}\ge2R^6/(C_{\mathrm{LR}}(64\sqrt6)^3)$ in both cases. This uses $K\ge m$, $s\le\frac58$ and $\Delta\ge\frac18R^2m^{-1/6}$ in the first, and $K+i+1\ge\frac r3$ and $\Delta'\ge\frac18R^2m^{-1/6}$ in the second.
- *First inequality, setup.*
  - $i_0\in\{1,\dots,m-1\}$, $N_0\in[\frac m4,m]$, and $D_-=R^2m^{-1/6}/(1+Rm^{-1/3})$.
  - $(i_0+1)/\theta_-+2\sqrt{N_0}\ge2\sqrt m+D_-$, and $i_0+1\le2Rm^{2/3}+1$.
  - The Gamma lower tail gives $R^4m^{2/3}/(1024\cdot6Rm^{2/3})=R^3/6144$.
  - The Ledoux–Rider lower tail applies with $\epsilon\le\frac18$, giving $N_0^2\epsilon^3\ge R^6/(16\cdot32^3)$.
- *First inequality, intervals.*
  - On $I_{-1}$ the margin is $\frac14D_--\frac1{64}R^2m^{-1/6}-m^{-1/2}\ge0$, using $R\ge64$.
  - On $I_q$, the identity $2\sqrt{(1+s_q)\widetilde K_q}-2\sqrt{2(m+\widetilde K_q)}=-2\sqrt{(1-s_q)m}$ holds. Monotonicity on $I_q$ follows from $(1+\frac54s_q)(1-s_q)<1+s_q$. The floor and the $+1$ cost $O(m^{-1/2})\le\frac12D_-$.
  - The probability bounds: reflection gives $R^3/128$ on $I_{-1}$ and $R^3(5/4)^q/640$ on $I_q$. The upper tail gives $n\epsilon^{3/2}\ge cR^3(5/4)^{3q/2}$ or $\ge cm$.
  - On $J_a$, monotonicity of $s\mapsto W_0(s)+L^{\mathrm{BM}}((s,0),(1,m))$ holds, and $\max_{a\in[1/2,0.95]}(a+0.05+2\sqrt{1-a})=1.9642<1.98$.
- *Second inequality, setup.*
  - $\theta_+-\sqrt r\ge(R-\frac12)m^{1/6}$.
  - $s_0\in[\frac38Rm^{-1/3},\min(\frac34,3Rm^{-1/3})]$.
  - $\theta_+s_0+2\sqrt{(1-s_0)r}=\theta_++r/\theta_+=2\sqrt r+D_+$.
  - $\mathbb P(\mathcal H_W^c)\le e^{-R^3/6144}$.
- *Second inequality, blocks.*
  - On $J_{-1}$ the margin is $\frac34D_+-\frac{1.01}{64}R^2m^{-1/6}-r^{-1/2}\ge\frac12D_+$.
  - On $J_q$, $\Delta'_q$ follows from $\theta_+-\sqrt\rho\ge\theta_+-\sqrt r$ with $\rho=r-i'_q$. Monotonicity in $u$ holds because $\rho+u<r<\theta_+^2$.
  - Doob's inequality with the stated $\lambda$ gives $\exp(-\min(a^2\theta^2/(4n),a\theta/4))$.
  - On the sixty blocks, $a\mapsto a/\theta+2\sqrt{r-a}$ is decreasing on $[0,r]$, and $2-2\sqrt{1-\alpha}-\alpha\ge0.0337$ for $\alpha\ge\frac13$. The gap is at least $0.017\sqrt r\ge0.006\sqrt m$, and $r-a_j+1\ge\frac m{60}$ gives $e^{-cm}$.
- *Assembly.*
  - $0\le k/\sqrt m-\Delta_0\le\frac12\sqrt{k/m}$, because $k^{3/2}\le m$, and $km^{-5/6}\le\sqrt{k/m}$.
  - Gamma tails hold at scale $R$.
  - The upper tail beyond $4m^{1/3}\sqrt{k/m}$ uses $\theta_-^*$. The Cauchy–Schwarz term $Cm^2\log m\,e^{-cm/2}\le C/m\le Ck/m$.
  - Brownian scaling and the discretization give `(PI8)`, and line 36 follows.

Whether (EP) is known: [Sorensen 2023, Theorem 3.4.1] proved exit-point bounds of order $e^{-CM^3}$ for stationary Brownian last-passage percolation. That statement is in the limit $N\to\infty$ at fixed $M$ and fixed characteristic offset, with a boundary Brownian motion on the time axis, and Sorensen states that such bounds had not appeared before for Brownian last-passage percolation. (EP) is a non-asymptotic version for the auxiliary-row model, uniform in $m\ge4$ and $2\le R\le m^{1/3}$. I did not find this uniform version stated. The variance bound $\operatorname{Var}P^{\mathrm{BM}}_{1,m}(k)\le Ck/m$ is the local comparison method of [Cator–Pimentel 2015] in the semi-discrete model. I did not find it stated.

### Claim 3. Every other line changed since `dacc9a6`

Every changed line lies in the scope of issues 1 to 21 as the corrections file states, except the following five changes:
- The headings of Theorem 1, Proposition 2 and Theorem 3, from "(proved)" to ": proved". These are formatting only.
- Line 30, "any" to "an". This is a prose change, but the sentence is commentary that overclaims (minor issue 7).
- Line 44, "$\theta_2(v)<\theta_1(v)$" to "$\le$". This is consistent with the new example, where $\theta_2=\theta_1=0$ at $(0,1)$, but $\theta_j(v)$ is never defined (minor issue 9).
- The rewritten Seppäläinen reference, line 129, which now carries a wrong title (minor issue 6).
- The Ledoux–Rider reference, line 127, which lost its journal data (minor issue 6).

The restructuring of Step 5 for $N<512$ and $k<64$ lies within issue 6, and the rewriting of the queueing sentence at line 96 lies within issue 16.

The corrections round is accurate in every item that I compared with the document, except where minor issues 10 and 11 below apply to its proposed registry text.

### Claim 4. The document as a whole

- The labelled statements stand as follows:
  - Theorem 1, parts 1 to 3: proved.
  - Theorem 1, part 4: a proved implication, conditional on a uniform adjacent coalescence tail $\sup_j\mathbb P(M_{N,j}>r)\le Ar^{-\alpha}$ with $\alpha>1/2$. `(PI5)` is in addition conditional on $\sup_j\mathbb E|U_{N,j}|^{q_0}\le B_0$.
  - Proposition 2: proved.
  - Theorem 3, parts 1 and 2: proved, including (EP).
  - Section 6: `(PI16)` is open, and the expectation $\theta=1$ is correctly marked heuristic.
- No fatal or major issue remains. Eleven minor issues are listed below.
- Baseline: no statement of `R15` is a main target of `AGENTS.md` or goes strictly beyond the baseline. Line 40 now says so correctly, with the two precisions of minor issues 8 and 4. Theorem 1(4) is weaker in its $\alpha$-range than FPP `note5.md`, Theorem 2. Theorem 3(1) gives nothing as $k\to\infty$ at fixed $\varepsilon>0$, and Theorem 3(2) is a near-axis statement.
- `arXiv:2611.33433v1`: the document, the corrections round, and the cited parts of `strip-coalescence-lpp.md` do not cite or use it. There is no reliance.

## Issues

1. **Minor. Line 87, Step 5.**
   - The tail integration has a gap in its wording. The range $2\le R\le\frac14\sqrt k$ controls $|P_N^0(k)|$ only up to $z=12R\sqrt k=3k$, but the text continues with "For $z>12k$ beyond $R=\frac14\sqrt k$" and leaves $3k<z<12k$ unmentioned.
   - Repair: replace "For $z > 12k$ beyond $R = \frac{1}{4}\sqrt{k}$," by "For $3k<z<12k$ we use $\mathbb P(|P_N^0(k)|>z)\le\mathbb P(|P_N^0(k)|>3k)\le4e^{-c'\sqrt k/4}+4C_1e^{-c_1k^{3/2}/64}$, whose contribution to $\mathbb E[P_N^0(k)^2]$ is at most $144k^2(4e^{-c'\sqrt k/4}+4C_1e^{-c_1k^{3/2}/64})\le C$. For $z\ge12k$,".
   - In the same line, $\ell^3=N/2048$, so write $\mathbb P(\mathcal E_*^c)\le2C_1e^{-c_1N/2048}$.
2. **Minor. Line 92.**
   - The document uses $L^{\mathrm{BM}}$ and $P^{\mathrm{BM}}_{t,m}(k)$ without defining them.
   - Repair: add after the first sentence "For $a\le b$, integers $j_1\le j_2$ and continuous functions $W=(W_j)$, let $L^{\mathrm{BM}}((a,j_1),(b,j_2);W):=\sup\{\sum_{j=j_1}^{j_2}(W_j(t_j)-W_j(t_{j-1})):a=t_{j_1-1}\le t_{j_1}\le\dots\le t_{j_2}=b\}$, and let $P^{\mathrm{BM}}_{t,m}(k):=L^{\mathrm{BM}}((0,0),(t,m+k))-L^{\mathrm{BM}}((0,0),(t,m))$."
3. **Minor. Lines 104 and 106.**
   - $\mathcal B_1(I)$ is defined only for $I\in\{I_{-1},\dots,I_Q\}$, but it is used for $J_a$. Write "for each $I\in\{I_{-1},I_0,\dots,I_Q,J_0,\dots,J_9\}$".
   - $\mathcal B_2(J)$ is never defined. Add "let $\mathcal B_2(J):=\mathcal H_W\cap\mathcal H_{\mathrm{BM}}\cap\{\max_{i\in J}(S_i^{\theta_+}+L^{\mathrm{BM}}((0,i),(1,r);W))\ge\theta_++r/\theta_+-\frac14D_+\}$, with $\mathcal F:=\sigma(W_{-1},W,S^{\theta_+})$".
   - Line 106: "whose mean lies" should be "whose centring $(b_j+1)/\theta_++2\sqrt{r-a_j+1}$ lies", since the mean of $L^{\mathrm{BM}}$ is not computed.
   - Line 104: the symbol $c_1$ is already used in Steps 4 and 5. Rename it.
4. **Minor. Line 40.**
   - "Theorem 3 part 2 holds only in the near-axis regime $m\le n^{1/3-\delta}$" misstates the statement, since `(PI8)` holds for every $4\le m\le n$.
   - Repair: "Theorem 3 part 2 gives a vanishing normalized variance only in the near-axis regime $m\le n^{1/3-\delta}$".
5. **Minor. Line 40, attribution of (EP).**
   - Add after "proved in Step 6 via ...": "Exit-point bounds of order $e^{-CM^3}$ for stationary Brownian last-passage percolation were proved in the limit $N\to\infty$ in [Sorensen 2023, Theorem 3.4.1]; (EP) is a non-asymptotic version, uniform in $m$ and $R$, for the auxiliary-row model."
   - Add the reference: E. Sorensen, *The stationary horizon as the central multi-type invariant measure in the KPZ universality class*, PhD thesis, University of Wisconsin–Madison, 2023, `arXiv:2306.09584v1`.
   - Ledoux–Rider call their bounds small deviation inequalities. Replace "GUE moderate deviations" by "small deviation inequalities for $\lambda_{\max}$ of the GUE" at lines 40 and 102, following rule 5 of `writing-style.md` on names.
6. **Minor. References, lines 122, 125 to 127 and 129.**
   - Line 122: the title of `arXiv:2311.03506v1` is *On Gilles Pisier's approach to Gaussian concentration, isoperimetry, and Poincaré-type inequalities*.
   - Line 125: Cator–Pimentel appeared in Stochastic Process. Appl. 125 (2015), 538–551, not 879–903.
   - Line 126: the Gozlan–Léonard locators were checked in `arXiv:1003.3852v1`. Cite v1, or check them in v2.
   - Line 127: add Electron. J. Probab. 15 (2010), 1319–1343. Theorem 1 has the same number in the published version.
   - Line 129: the title of `arXiv:1709.05771v3` is *Variational formulas, Busemann functions, and fluctuation exponents for the corner growth model with exponential weights*, and the published chapter is *The corner growth model with exponential weights*, Random Growth Models, Proc. Sympos. Appl. Math. 75 (2018), 133–201. Restore both titles.
7. **Minor. Line 30.**
   - "Unconditional sub-quadratic variance bounds hold in the following two regimes without an unproved shape hypothesis:" is commentary inside a statement. It overclaims for part 1: at fixed $\varepsilon>0$, the term $\varepsilon^2N^2\ge\varepsilon^2k^3$ dominates as $k\to\infty$.
   - Replace it by "The following is true."
8. **Minor. Line 40, the first-passage baseline sentence.**
   - FPP `note5.md`, Theorem 2, states the saving $\theta<1-1/(2\alpha)$ for $1/2<\alpha\le1$ and $n\ge k^2$, through (PQ4) and (PQ5). It states no such range for $\alpha>1$.
   - Replace "with exponent $\alpha>1/2$ gives $\operatorname{Var}P_n(k)\le Ck^{2-\theta}$ for every $\theta<1-1/(2\alpha)$" by "with exponent $\alpha\in(1/2,1]$ gives $\operatorname{Var}P_n(k)\le Ck^{2-\theta}$ for every $\theta<1-1/(2\alpha)$ and $n\ge k^2$".
9. **Minor. Line 44.**
   - The entry thresholds $\theta_j(v)$ are not defined, and "$\le0$ everywhere" should read "almost everywhere".
   - Repair: define $\theta_j(v):=\inf\{y:v\in\Gamma((0,0),b_j)\text{ when }\omega_v=y\}$, or delete the inequality chain and say that at $v\in\{(0,1),(0,2),(0,3)\}$ the two increments are nondecreasing in $\omega_v$ on the disjoint intervals $[0,10]$ and $(-\infty,0]$.
10. **Minor. Corrections file, line 314, proposed `RO-16`.**
    - $V_N$ is undefined.
    - Write "for every $N\ge1$, every $j_1\ne j_2$, and every configuration on $V_N:=\{v\in[0,N]\times[0,2N]:t(v)\le2N\}$".
    - The control column should name the pair $(N,j_1,j_2)=(3,0,2)$.
11. **Minor. Corrections file, line 318, proposed `R15` summary.**
    - Replace "proved unconditionally in the near-axis Gaussian regime $m\le n^{1/3-\delta}$" by "proved for every $4\le m\le n$ and informative for $m\le n^{1/3-\delta}$".
    - Add that (EP) is a non-asymptotic version of [Sorensen 2023, Theorem 3.4.1].

## What remains open or unchecked

- `(PI16)`, the averaged sign of $\sum_v\mathbb E[\operatorname{Cov}_v(U_{N,j_1},U_{N,j_2})]$, and the hypotheses of `(PI5)` remain open, as Section 6 states.
- [O'Connell–Yor 2001] is unchecked. The document uses only the standard facts I verified directly: Burke's output theorem for Brownian queues, and the $\mathrm{Exp}(\theta)$ supremum of a Brownian motion of variance $2$ and drift $-\theta$.
- I read only the section headings of Section 5 of Balázs–Busani–Seppäläinen, so the locator "Section 5" in Q3's attribution text is checked only to the extent that Section 5 contains their comparison bounds.
- My literature search for (EP) and for $\operatorname{Var}P^{\mathrm{BM}}_{1,m}(k)\le Ck/m$ covered Sorensen's thesis, Busani–Seppäläinen–Sorensen 2024, Cator–Pimentel 2015 and web searches. A uniform non-asymptotic version may exist elsewhere, for instance in work on Brownian last-passage percolation through the Brownian Gibbs property, which I did not search.
- Bibliographic data of Bodineau–Martin are as in the arXiv abstract page. I did not open the journal version.

Referee report complete.
