# Referee report O1: Theorems 1 and 2 of the shape-ac report (result 20), part 1

Referee O1, fresh context, 7 December 2026. This report judges only Theorems 1 and 2, the verdict paragraph, and Sections 7 and 8 insofar as they summarize those theorems. It marks nothing as refereed.

## What was checked

Version. Commit `1ed6d73`, every repository file read with `git show 1ed6d73:<path>`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

Report under review. `N/shape-ac/REPORT.md` at `1ed6d73` (365 lines). Line numbers below refer to that file.
- Verdict paragraph: line 3.
- Section 1 and the definitions (SA1) to (SA4): lines 5 to 33.
- Section 2, Theorem 1, with statement, scope, attribution, idea and proof: lines 35 to 80.
- Section 3, Theorem 2: table at lines 86 to 93, statement at lines 95 to 148, scope at line 150, attribution at line 152, idea at line 154, and proof Steps 1 to 4 at lines 156 to 204.
- Section 7, lines 338 to 345, and Section 8, lines 347 to 365.
- Sections 4 and 5 belong to another referee and were not checked. The Section 6 numerics were not used.

Repository files read at `1ed6d73`:
- `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`.
- `R19` (`N/power-variance/REPORT.md`): Theorem 1(1) and 1(4) with (PV6); Lemma 4.1 with (PV16) and (PV17); the definition of (U3) at line 182; Theorem 3; Theorem 4(2) at line 278.
- `R28` (`N/all-n-variance/REPORT.md`): Lemma 2.1, Theorem 2(1), and Theorem 3(2) at line 288.
- `R30` (`N/perturbed-exp/REPORT.md`): (PE8), (PE14), Lemma 4.1 and Theorem 3(3).
- `R34` (`N/h1-testbed/REPORT.md`): Theorem 1, and Step 1 of its proof at lines 71 to 80.
- Result 18 (`N/h2-testbed/REPORT.md`): the statement of Theorem 1 at line 28 only. This was enough to confirm that the report never uses it; it is mentioned only at line 33, as not used.

The referee reports listed in `checks/README.md` were not opened.

Sources. `N/sources/` is not tracked at commit `1ed6d73`: `git show` fails for it. I therefore read the text extractions in the working tree. Page numbers were taken from the page breaks and matched against the printed running heads.
- `shape.txt`, `arXiv:2611.33433v1` (24 November 2026). Read: Sections 1.4 to 1.6; Section 2 (Theorems 2.1 and 2.2, (2.10), Lemma 2.3 with (2.13), (2.14) to (2.16)); Proposition 4.4 with Remarks 4.5 to 4.7 and Steps 4 to 6 of its proof; Section 5 (Lemmas 5.1 and 5.2, Proposition 5.3, Lemma 5.4); Remark 7.3; Section 7.5 with Lemma 7.7; Sections 8.1 to 8.4.
- `martin_shape.txt`, `arXiv:math/0301055v4`: Propositions 2.1 and 2.2, Theorems 2.3 and 2.4, and conditions (2.4) to (2.8).
- `cocycles.txt`, `arXiv:1510.00859v2`: Theorem 3.1.
- `geodesics.txt`, `arXiv:1510.00860v3`: Theorems 3.3 and 3.4 with (3.9) and (3.10), Lemma 4.1, and Theorem 4.3.
- `jrs_geometry_2023.txt`, `arXiv:1908.09040v3`: Assumption (1.1) and Theorem A.1(k) and (l).
- `bates_chatterjee.txt`, `arXiv:1810.03656v5`: Lemmas 2.2, 2.4, 2.5 and 4.5, and Section 4.3.

I downloaded nothing. The textbook locators below (Folland; Evans and Gariepy) are from the referee's knowledge and were not reopened.

Not opened, as the brief forbids: `R17` (brownian-limit), `R18` (h2-only), `R20` (nonrandom-fluct), `R29` (busemann-upper) and `R32` (testbeds-refereed). The steps that rest on them are listed as unchecked at the end. No numerics were run.

## Verdicts

1. **Theorem 1(1): accepted after the minor repairs in issues 6 to 8.**
   - The audit agrees with the preprint:
     - Theorem 2.1, p. 6, asserts only differentiability of $g$ on $\operatorname{ri}U$.
     - $\varsigma=\frac12(a_--a_+)$ is defined in (2.10), p. 9. Since $\hat g(h)=g(\xi+he_{ad})=f(\xi_1+h)$, we have $\nu(\{t\})=2\varsigma$, so Theorem 2.1 says exactly that $\nu$ has no atoms.
     - The preprint asserts nothing about $\mathcal E_{\mathrm{curv}}$, $\nu_{\mathrm{ac}}$ or strict concavity. Section 1.5, p. 4, defers strict concavity to companion papers. Section 8.3, p. 46, says the proof by contradiction gives no modulus.
     - (A1) to (A3) are on p. 5, and both the bounded laws and the three testbeds satisfy them. The testbeds also satisfy Martin's (2.6) and (2.7) and Assumption (1.1) of `arXiv:1908.09040v3`, p. 5; that assumption requires a continuous law and is claimed at line 9 only for the testbeds. I checked these conditions directly.
   - The proof of (SA5) at line 65 is correct in both directions.
     - Forward: the bound $\psi_{t_*}(h)\le h\,\nu([t_*-h,t_*+h])$ plus Lebesgue differentiation gives $\rho(t_*)\ge 1/(4R)$.
     - Converse: at density points of $A$, $\psi_{t_*}(\pm h)\ge\frac14\varepsilon_0h^2$ on $(0,h_1]$; convexity of $\psi_{t_*}$ extends this globally with $R=2/(\varepsilon_0h_1)$.
     - The hypothesis on $\nu_{\mathrm s}$ in the definition of $A_1$ is not needed.
   - **Answer to the brief: (SA5) is a known fact of real analysis.** By Lebesgue's differentiation theorem for Radon measures (Folland, *Real Analysis*, 2nd ed., 1999, Theorem 3.22), for $\operatorname{Leb}$-almost every $t$ we have $\nu((t,t+s])=\rho(t)s+o(s)$ and $\nu((t-s,t])=\rho(t)s+o(s)$. Hence $\psi_t(h)=\frac12\rho(t)h^2+o(h^2)$ on both sides; this is the one-dimensional case of Aleksandrov's theorem (Evans and Gariepy, *Measure Theory and Fine Properties of Functions*, Section 6.4). It follows that $\operatorname{Leb}(\mathcal E_{\mathrm{curv}}(f)\,\triangle\,\{\rho>0\})=0$, which contains (SA5). The report should present (SA5) as standard, not as a new result (issue 6).
2. **Theorem 1(2): accepted after the minor repairs in issue 9.** Checked against `R28`, line 288, and the claims at line 46:
   - Measure and singularity:
     - $n_1\cdots n_k=2^{2^k}$, so $\operatorname{Leb}(\mathcal C_{\mathrm{de}})=0$.
     - $\nu$ is a countable sum of copies supported on null sets, so $\nu_{\mathrm{ac}}=0$.
     - $\nu$ has no atoms, so $f\in C^1((0,1))$.
     - $\nu$ has full support, because every construction gap is refilled and gap lengths go to zero; hence $f$ is strictly concave.
   - Symmetry holds by construction.
   - Martin's asymptotics:
     - On $Q_r$, $|\nu_{R28}([t,1/2])-1/(2\sqrt t)|\le1$, so $f'(t)=\sigma_{\mathrm{par}}t^{-1/2}+O(1)$ and $f=m_{\mathrm{par}}+2\sigma_{\mathrm{par}}\sqrt t+O(t)$.
     - $f'(0+)=+\infty$.
   - $\mathcal E_{\mathrm{curv}}(f)$ is uncountable and accumulates at $0$ and $1$, by the maximizer argument of `R19`, Theorem 1(1), line 49: $f$ is $C^1$ with $f'(0+)=+\infty$.
   - The single-logarithm modulus: I checked it at the level of the generation-0 copy and of the filler bound, but did not re-prove it in full. It is not used in the proof.
   - The filler bound $\mu_0^{\mathrm{fill}}(J)\le\frac12Ge^{-G^{-2}}$:
     - descendant construction gaps at depth $m$ have length at most $4^{-m}G$ and total length at most $G$;
     - $\sum_{m\ge1}e^{-4^mx}\le e^{-x}$ for $x\ge4$.
   - The cases are exhaustive; this includes block boundaries, $t_*=1/2$, and points that are eventually in the rightmost or leftmost subinterval, which reduce to Case 2 or to a block boundary.
   - Case 1 and Case 2 give $\min(\psi(h_m),\psi(-h_m))=o(h_m^p)$, respectively $\psi(h_m)=o(h_m^p)$.
   - Case 3 gives $\psi(\pm h_k)\ge\frac{M}{2}h_k(\log_2(2L/h_k))^{-2}$ along infinitely many $k$, using $\kappa_{k+1}=\kappa_k^2=(\log_2(1/\ell_k))^{-2}$. This defeats every $C h^{p'}$ with $p'>1$ on both sides.
   - $\operatorname{Leb}(\mathcal E_{\mathrm{curv}}(f))=0$ follows from (SA5).
3. **Theorem 1(3): split verdict.**
   - (a) **Accepted after the repairs in issues 4 (major), 10 and 11:**
     - the inequality (SA7) with $\gamma=(1-\chi)/(\chi(\beta-1))$;
     - the bound (SA8);
     - the logarithmic-profile and power-profile conclusions;
     - the identity $\gamma-\alpha/\chi-1=\chi^{-1}(\alpha_{\max}-\alpha)$.

     The algebra is correct. The statement omits the hypothesis, used in the proof, that $\nu$ is symmetric about $t_*$, and without it the statement is false (issue 4).
   - (b) **The exact class covered.** The theorem shows that the three displayed inequalities cannot all hold at small $h_0$, given:
     - fixed constants $c_0,c_1,c_2,C_{\mathrm{fl}}$ and $c_{\mathrm{curv}}<1/2$;
     - stage length tied to transverse scale by the worst case $n_*=c_0s_*^\beta$;
     - a single fluctuation exponent $\chi$;
     - $\nu$ symmetric about $t_*$, with profile $u(h)=c_*(\log_2(4/h))^{-\theta}$ (when $\beta\chi>1$) or $u(h)=c_*h^\alpha$ (when $\alpha>\alpha_{\max}$).

     It blocks nothing beyond this system. In particular it does not cover:
     - non-symmetric $\nu$;
     - profiles of other shapes, for instance oscillating between scales;
     - scale-dependent constants, or stage lengths below the worst case;
     - any argument that is not of secant-stage form.

     Nothing in the report proves that a quantitative version of the proof of `arXiv:2611.33433v1` must pass through these three inequalities. The preprint has no secant-jump, connector or curvature-tolerance inequality; at a corner it uses (2.14) in Lemma 7.7 only.
   - (c) **Rejected, for the evaluative claims at line 3 ("every quantitative variant of the method of `arXiv:2611.33433v1` ... satisfies $\alpha_{\max}$") and at lines 59 and 362 ("requires simultaneously breaking ... $\beta=3$ and ... $\chi=1/2$").**
     - The first step that fails is the identification of the preprint's method with the system. It is heuristic and unlabeled.
     - Inside the model, the word "simultaneously" is false: $(\beta,\chi)=(3/2,1/2)$ gives $\alpha_{\max}=1/2>0$, and $(3,3/10)$ gives $\alpha_{\max}=1/20>0$ (issue 3).
4. **Theorem 2(1): accepted after the repairs in issue 1 (major) and issues 12 to 16, conditional on (TS-$p,p'$) at $t_*$ and on the unchecked inputs from `R17`, `R18` and `R32` listed at the end.**
   - Checked: global lower contact $c_{\mathrm{glob}}=c_{\mathrm{lo}}h_0^{p-1}$, and that $\xi_*$ is an exposed point of differentiability.
   - (SA10):
     - $\Delta_m(k)\le C_{\mathrm{hi}}(1-t_*)^{p'}(L+1)^{p'}m^{1-p'}$ on the controlled side;
     - balancing at $m\asymp L^{2p'/(2p'-1)}$ gives $\beta(p')=(p'-1)/(2p'-1)$, which equals (PV17)'s $\alpha/(1+2\alpha)$ at $p'=1+\alpha$.
   - (SA9):
     - $\delta_{\max}<1/(2p)$, because $D_{p,p'}-2p(p'-1)=p'(p-2)+1>0$;
     - the special values $1/5$, $\alpha/(1+4\alpha)$ and $1/(3p-1)$ are correct.
   - The constants $c_p$, $c'_*$ and $\eta_{\mathrm{out}}=t_*(1-t_*)/(1+t_*)$.
   - The choice of $L_0$; the Hopf slope $\alpha_N$; the reductions on $\mathcal O_N$, $\mathcal I_N$ and $\mathcal P_N$; and $\theta=\beta(p')(1-p\delta)-(p-1)\delta=[(p'-1)-D\delta]/(2p'-1)$.
   - (SA12):
     - it follows from (PV6) at $q_0=3/4$, with $1-q_0/16=61/64$ and $|V_N|\le3(\rho_*+1)N^{2-\delta}$, giving $t_N\asymp N^{\delta/2}$;
     - (PV6) is applied at points that need not be in $\mathcal E_{\mathrm{curv}}$ (when $p>2$); line 166 justifies this correctly, since Step 4 of `R19`, Theorem 1, uses only existence of $B^{\xi_*}$, $\mathbb P(\omega_0=\operatorname{ess\,sup}\omega_0)<p_c$, and the lemmas of Bates and Chatterjee.
   - Step 2, part 1(c):
     - the monotonicity $f_{k'}(y)\le f_{k'}(y+1)$, by crossing of geodesics;
     - the sandwich of $I_0$;
     - $\mu_1^+(t_{\mathrm{lo}})-\mu_1^+(t_{\mathrm{hi}})=\int(1-u)\,d\nu$;
     - the clipping at $T=k^{\theta/r}$;
     - the identity defining $\delta_*$, which lies in $(0,\delta_{\max})$;
     - $\gamma_1^*(2,2,r)=(r-1)/(8r-5)$ and $\gamma_2^*(2,2,r)=(r-2)/(8r-5)$, giving $1/11$, $1/19$ and the limit $1/8$.
   - **Reliance on the preprint:** the chain does not use `arXiv:2611.33433v1`. Differentiability at $t_*$ is part of (TS-$p,p'$). $B^{\xi_*}$ comes from `arXiv:1510.00859v2`, Theorem 3.1(i), at an exposed point of differentiability. The bounded-law mean rate is (PV16), which is unconditional.
   - **The range $\delta<1/5$ at $p=p'=2$ is correct and exceeds $1/8$ and $1/7$.** The improvement over `R28`, Theorem 2(1), comes from using the uniform $\sqrt{n\log n}$ mean rate in place of a cone-restricted one.
   - The theorem does not apply `R19`, Theorem 3, as a black box. It re-runs the single-row confinement of `R28`, Lemma 2.1, at general $(p,p')$ and then applies (PV6). Both are used as stated, subject to issue 12.
5. **Theorem 2(2): accepted after the minor repairs in issues 17 and 18, conditional on (LP-$p,\alpha$) and on `R29`, (BU12), which is unchecked.**
   - I re-derived (BU12): $D(w,u)=|w|_1\psi_{t_u}(t_w-t_u)+|v|_1\psi_{t_u}(t_v-t_u)$, which is consistent with (H1T9) of `R34`.
   - Checked: the pigeonholing (SA24) with $c_{\mathrm{def},p}=c_{\mathrm{unif}}(3/(8S_p))^p$ and the $p$-independent growth $2^{3r/4}$; the covering by the intervals $(t(w_r),t(u_{r+1})]$; the exit exponent $W^{2p}/k^{2p-1}$ and the threshold $k^{1-1/(2p)}(\log 2k)^{1/(2p)}$; (SA17); and the exponents of (SA18), which agree with `R34`, Theorem 1, at $p=2$, $\alpha=1$.
   - The cascade $f_q$:
     - every interval of length $\lambda$ inside the block carries $\mu_q$-mass at least of order $\lambda^{\log_2(1/q)}$, and $\mu_q([t-h,t+h])\le 3(1-q)^{-1}h^{\log_2(1/(1-q))}$ (in block coordinates);
     - $\mu_q$ is singular, by the strong law of large numbers applied to binary digits;
     - full support and Martin's asymptotics hold as for `R28`;
     - $p=1+\log_2(1/q)>2$ and $\alpha\in(0,1)$.
   - The witness needs $p>2$, because (LP-$2,\alpha$) on $I$ forces $\nu\ge c_{\mathrm{unif}}\operatorname{Leb}$ on $I$ and hence (AC).
6. **Theorem 2(3): accepted after the minor repairs in issue 19. The scope claim at line 150, that Part 3 "refutes the open question of `R19`, Theorem 4(2)", is rejected (issue 5).**
   - Checked: $\nu_{\mathrm{tri}}([1/2-s,1/2])\in[2s_{k+1},2s_k]$ and $|f'_{\mathrm{tri}}(1/2-s)-2s|\le32s^2$, which gives (SA19) with $32/3$.
   - The Martin bound.
   - The choice of $x_0$ in the gap of length $\frac38d_{k_0-1}>24/y_0$.
   - $G_m=\frac12\eta_{\min}\ell_{m-1}$, and $1\le\rho'\le4$.
   - The halving recursion $y_{r+1}\Delta_{r+1}=y_r\Delta_r+(1-\theta_u)$.
   - The choice of $s_j$, including $s_j<y_r$ from $y_r\ge32/\beta^2\ge128$.
   - $\Delta\le G_m/2048$.
   - The jump-step bounds, and the vanishing of the second integral of (BU12).
   - The per-step deficit bound $D\le\frac12y^\beta$.
   - The growth $\log_2\log_2y_{R_*}\le K2^m\log_2(11/\beta)+\log_2\log_2y_{R_0}$.
   - The theorem correctly targets the deterministic dyadic-row step of `R34`, Step 1 of Theorem 1 (lines 71 to 80 there): rows $y_{r+1}=2y_r$, $t(w_0)\le t_*-\delta_0$, a stopping rule at $t_*-\frac14\delta_0$, and threshold $\sqrt{y_r}$.
7. **Verdict paragraph and Sections 7 and 8: accepted after the repairs in issues 2, 3 and 5 (major) and issues 10, 15 and 19 to 21 (minor).** The three open targets are stated correctly. Every theorem of the report is labeled, but several evaluative phrases overclaim: "weakest", "every quantitative variant", "simultaneously", "refutes", "unconditionally" and "equivalent". The quantifiers on $\beta$ in Theorem 2(3) need reordering.

## Issues

No fatal issue was found.

1. **Major. Line 107, (SA11), and line 160.**
   - The first inequality $\mathbb P(|K_N-\rho_*N|>N^{1-\delta})\le\mathbb P(\{x_1,\dots,x_{N-1}\}\not\subset V_N)$ is not proved. The event inclusion it suggests is false. $K_N$ is the column where $\Gamma_0^{\mathrm{left},\xi_*}$ first reaches row $N$, at level $K_N+N\ge N$, which is beyond the prefix $x_1,\dots,x_{N-1}$. A path can stay in $V_N$ through level $N-1$ and still reach row $N$ at any column to the right of $x_{N-1}$.
   - Accordingly, "Partition ... into $\mathcal O_N,\mathcal I_N,\mathcal P_N$" at line 160 is wrong: $\mathcal O_N\cup\mathcal I_N=\{|K_N-\rho_*N|>W\}$ is not contained in $\{\dots\not\subset V_N\}$.
   - The proof does bound $\mathbb P(\mathcal O_N)$, $\mathbb P(\mathcal I_N)$ and $\mathbb P(\mathcal P_N)$ separately, so both quantities are at most $C_2N^{-\theta}(\log_2(4N))^{\beta(p')}$.
   - **Repair.** Replace (SA11) by
     $$\max\big\{\mathbb P(|K_N-\rho_*N|>N^{1-\delta}),\ \mathbb P(\{x_1,\dots,x_{N-1}\}\not\subset V_N)\big\}\le C_2N^{-\theta(p,p',\delta)}(\log_2(4N))^{\beta(p')},$$
     and at line 160 replace "Partition $\{\{x_1,\dots,x_{N-1}\}\not\subset V_N\}$ into" by "The events $\{|K_N-\rho_*N|>W\}=\mathcal O_N\cup\mathcal I_N$ and $\{\{x_1,\dots,x_{N-1}\}\not\subset V_N\}\subset\mathcal O_N\cup\mathcal I_N\cup\mathcal P_N$ are controlled through".
   - Nothing downstream breaks: (SA12) uses only the prefix bound, and Step 2 uses only $\mathcal O_N\cup\mathcal I_N$.
2. **Major. Lines 1, 3, 82, 84 and 86: "weakest shape hypotheses".**
   - No minimality is proved. Theorem 2 proves that (TS-$p,p'$) and (LP-$p,\alpha$) are sufficient, and proves one insufficiency: a Taylor expansion at a point does not give the deterministic dyadic-chain deficit. Nothing shows that a weaker hypothesis fails to give (U2) or the variance bounds.
   - **Repair.**
     - Title: "... condition (AC), and sufficient shape hypotheses ...".
     - Line 3: "four theorems that give sufficient shape hypotheses for the conclusions of".
     - Line 82: "Sufficient shape hypotheses".
     - Line 86: table header "Shape input proved sufficient here".
3. **Major. Lines 3, 59 and 362: scope of the secant-stage barrier.**
   - (a) Theorem 1(3) is a statement about the system defined at line 49. The claim that it governs "every quantitative variant of the method of `arXiv:2611.33433v1`" (line 3), and the claim that "turning the stage-connector scheme ... into a quantitative Hölder modulus requires ..." (line 59), are heuristic modeling claims and must be labeled heuristic.
   - (b) Within the model, the word "simultaneously" (line 59) and "improving both" (line 362) are false, since $\alpha_{\max}>0$ if and only if $\beta\chi<1$: $(\beta,\chi)=(3/2,1/2)$ gives $\alpha_{\max}=1/2$, and $(3,3/10)$ gives $\alpha_{\max}=1/20$.
   - **Repair.**
     - Line 3: "proves that the secant-stage contradiction system of Theorem 1(3), proposed (heuristic) as a model of a quantitative version of the method of `arXiv:2611.33433v1`, cannot be triggered at small scales by a profile symmetric about $t_*$ with $u(h)=c_*h^\alpha$ when $\alpha>\alpha_{\max}(\beta,\chi)$ ...".
     - Line 59: replace "requires simultaneously breaking the cubic characteristic-length bound $\beta=3$ and the diffusive fluctuation bound $\chi=1/2$ to achieve $\beta\chi<1$" by "requires, within this model (heuristic as a model of the preprint), $\beta\chi<1$, for instance $\beta<2$ at $\chi=1/2$, or $\chi<1/3$ at $\beta=3$".
     - Line 362: "without achieving $\beta\chi<1$ cannot reach, within the secant-stage model (heuristic), a $C^{1,\alpha}$ modulus".
4. **Major. Lines 49 and 57 (the statement) against line 72 (the proof): a missing symmetry hypothesis.**
   - The statement defines $u(h)=\frac12\nu((t_*-h,t_*+h])$ and assumes only a form for $u$. The proof assumes $\nu$ symmetric about $t_*$, so that $u(h)=\nu((t_*,t_*+h])$. As stated, the theorem is false.
   - Counterexample. Take $\beta=3$, $\chi=1/2$, and $\nu$ with $\nu((t_*,t_*+h])=0$ and $\nu((t_*-h,t_*])=2c_*h^{1/10}$ for $h\le h_1$. Then:
     - $u(h)=c_*h^{1/10}$ and $\alpha=1/10>\alpha_{\max}=-1/2$;
     - $e(h_0,h_{\mathrm{conn}})=0$ whenever $h_{\mathrm{conn}}\le h_1$;
     - $s_*:=(c_0c_1h_0)^{-1/2}$ and $h_{\mathrm{conn}}:=C_4c_*^{-2}h_0^{3/10}$ satisfy all three inequalities, with $2h_0\le h_{\mathrm{conn}}\le h_1$ for every small $h_0$.
   - **Repair.** In the statement, add "and $\nu$ is symmetric about $t_*$ on $(t_*-h_1,t_*+h_1)$, so that $u(h)=\nu((t_*,t_*+h])$ for $h\le h_1$". Alternatively, assume the stated form for the right-sided profile $u_+(h):=\nu((t_*,t_*+h])$ as well as for $u$.
5. **Major. Line 150: "Part 3 refutes the open question of `R19`, Theorem 4(2)".**
   - That question (`R19`, line 278) asks "whether two-sided quadratic contact at a single direction without nearby curvature forces uniform-in-$k$ dyadic confinement". It is a question about geodesics of a law.
   - Theorem 2(3) builds a deterministic $f_{\mathrm{tri}}$, not shown to be a shape function, and shows only that the deterministic deficit along some dyadic chains can stay below $\frac12y_r^\beta$. The question is not answered.
   - What Theorem 2(3) does is extend the obstruction of `R19`, Theorem 4(2), in three ways:
     - from lower quadratic plus $C^{1,1/M}$ upper contact with $f'(0)$ finite, to a second-order Taylor expansion with Martin's asymptotics, which `R19`'s scope explicitly lacks;
     - from real waypoints to integer-lattice dyadic-row chains;
     - from threshold $\sqrt{m_j}$ to $y_r^\beta$ for every $\beta\in(0,1/2]$.
   - **Repair.** Replace the sentence by: "Part 3 extends the Route 2 obstruction of `R19`, Theorem 4(2), to $f$ with a second-order Taylor expansion at $t_*=1/2$ and Martin's boundary asymptotics, for integer-lattice dyadic-row chains; the open question there, whether single-direction two-sided quadratic contact forces uniform-in-$k$ dyadic confinement, remains open."
6. **Minor. Lines 42 to 45, 61, 63 and 65: (SA5) is standard.**
   - **Repair.**
     - Add before the proof: "(SA5) is a standard consequence of Lebesgue's differentiation theorem for Radon measures (Folland, *Real Analysis*, 2nd ed., Theorem 3.22): $\psi_t(h)=\frac12\rho(t)h^2+o(h^2)$ for $\operatorname{Leb}$-almost every $t$, hence $\operatorname{Leb}(\mathcal E_{\mathrm{curv}}(f)\triangle\{\rho>0\})=0$; we include a proof for completeness."
     - Line 63: replace "the Hardy–Littlewood maximal extraction of touching balls in `R29`" by "Lebesgue's differentiation and density theorems", which is what the proof at line 65 uses.
     - At line 65, before integrating $\rho$ over $\mathcal E_{\mathrm{curv}}(f)$, add: "$\mathcal E_{\mathrm{curv}}(f)=\bigcup_{R\in\mathbb N}E_R$ with each $E_R$ relatively closed in the co-countable set $\mathcal D$, because $f'|_{\mathcal D}$ is continuous, so $\mathcal E_{\mathrm{curv}}(f)$ is Borel."
7. **Minor. Line 41: uncountability.**
   - "Uncountability of $\mathcal E_{\mathrm{curv}}(f)$ follows only by combining Theorem 2.1 with ... `R20`, Lemma 2.1, Step 1, which proves $\mathcal E^{\mathrm{sup}}_{\mathrm{curv}}(f)$ is infinite" has two problems. First, an infinite set need not be uncountable. Second, "only" is unproved.
   - `R19`, Theorem 1(1) (line 26, proof at line 49), already proves from Theorem 2.1 and Martin's (2.8) that $\mathcal E_{\mathrm{curv}}(F)\cap(t_1,t_2)$ is uncountable whenever $f'(t_1)>f'(t_2)$.
   - **Repair.** Replace the sentence by: "Uncountability of $\mathcal E_{\mathrm{curv}}(F)$ and its accumulation at $0$ and $1$ are proved in `R19`, Theorem 1(1), for nondegenerate bounded laws from Theorem 2.1 and Martin, `arXiv:math/0301055v4`, (2.8), p. 5; the same argument applies to Testbeds 1A, 1B and 2."
8. **Minor. Line 48: preprint locators and terminology.**
   - The proof of Proposition 4.4 ends on p. 22 ("This contradiction proves (4.9)"). **Repair:** "pp. 18 to 22".
   - "cone-violation probability" is not the preprint's event. (4.9) concerns paths confined to the strip $|r(x_i)|\le Rs$ that exceed $f_\square$ by $\varepsilon s$. **Repair:** "the strip-crossing probability in (4.9)".
   - The other locators are correct:
     - (S2), p. 6; Lemmas 4.1 and 4.2, pp. 12 and 14;
     - (2.13), p. 10; Step 4 with (4.13), p. 21;
     - Lemma 5.2, pp. 24 to 25, with cost $\exp\{3264\eta^2s^3/(\alpha^2\varphi^2(c')^2n)\}$ on $|R|\le34ns$;
     - Proposition 5.3 and Lemma 5.4, p. 26;
     - Remark 7.3, p. 42; Section 7.5, starting p. 43, with Lemma 7.7 on p. 44; (2.14), p. 10; Section 8.3, pp. 45 to 46.
9. **Minor. Lines 67 to 70: notation in Step 2 of Theorem 1.**
   - (i) `R28`'s $\nu$ satisfies $f'=2\sigma_{\mathrm{par}}\nu([t,1/2])$. So the curvature measure of (SA1) is $2\sigma_{\mathrm{par}}\nu_{R28}$, and each block carries curvature mass $\sigma_{\mathrm{par}}$. **Repair:** write "$\nu|_B$ is $C_B$ times the push-forward of $\mu_0^{\mathrm{fill}}$ under the increasing affine map $\varphi_B:[0,1]\to B$, so $\nu(B)=\sigma_{\mathrm{par}}$", in place of "normalized to total mass $C_B$".
   - (ii) $\mu_0^{\mathrm{fill}}$ has full support, so it has no "open gaps". **Repair:** say "construction gaps (open intervals that receive a filler copy at some generation)".
   - (iii) Case 1: if $x_*$ is the midpoint of $J_m$, neither closed half-interval lies in $J_m$. **Repair:** use $(x_*,x_*+\frac12G_m]$ or $[x_*-\frac12G_m,x_*)$, contained in $\overline{J_m}$; this is harmless because $\nu$ has no atoms.
   - (iv) **Repair:** write $\nu(\varphi_B(J_m))$ for the undefined $\nu(L_BJ_m)$.
10. **Minor. Lines 3 and 57: the logarithmic case.**
    - The logarithmic conclusion needs $\gamma<1$, that is, $\beta\chi>1$. At $(2,1/2)$ and $(3,1/3)$ we have $\gamma=1$, and only the power-profile statement is proved there.
    - **Repair at line 3:** "... nonpositive at $(3,1/2)$, $(2,1/2)$ and $(3,1/3)$; at $(\beta,\chi)=(3,1/2)$, where $\gamma=1/2$, it also excludes $u(h)=c_*(\log_2(4/h))^{-\theta}$ with $\theta>\log_2(1+2c_{\mathrm{curv}})$ (for $\nu$ symmetric about $t_*$)".
11. **Minor. Line 76: the case $\frac12h_{\mathrm{conn}}>h_1$.** Both cases evaluate $u(\frac12h_{\mathrm{conn}})$ by a formula valid only on $(0,h_1]$. **Repair:** add "If $\frac12h_{\mathrm{conn}}>h_1$, monotonicity gives $u(\frac12h_{\mathrm{conn}})\ge u(h_1)$, and $u(h_1)/u(h_0)\to\infty$."
12. **Minor. Line 150: (TS-2,2) does not give (U3).**
    - `R19`'s (U3) (line 182) is two-sided: $\Delta_m(k)\le\Lambda m^{-\alpha}|k-\rho_*m|^{1+\alpha}$ for every $|k-\rho_*m|\le r_0m$.
    - (TS-$2,2$) at line 24 has only one-sided upper contact. That gives only `R28`'s one-sided condition and $\delta<1/7$ via `R28`, Theorem 2(1).
    - **Repair:** "at a single point of (TS-$2,2$) with two-sided upper contact, condition (U3) of `R19` holds with $\alpha=1$".
13. **Minor. Line 160: the bound $\Delta_N(k_0)+D_N(k_0)\le C''_D\sqrt{N\log_2(2N)}$.** $k_0$ may lie on the side of $t_*$ without upper contact. **Repair:** add "Since $|k_0-\rho_*N|<1$, $|t(k_0,N)-t_*|<1/(k_0+N)$, so $\Delta_N(k_0)=(k_0+N)\psi_{t_*}(t(k_0,N)-t_*)=o(1)$ by differentiability at $t_*$."
14. **Minor. Lines 100, 128, 152 and 156: citations for the mean rate and for existence.**
    - For bounded laws the uniform mean rate is exactly `R19`, Lemma 4.1(1), (PV16): $0\le g(a,b)-\mathbb E G'_{0,(a,b)}\le104M_0\sqrt{(a+b)\log_2(2(a+b))}$. It is refereed and unconditional. **Repair:** cite it, in place of "the identical Step 2 proof of `R32`, Lemma 1.1(3)" and the chain through `R30` and `R20`.
    - "$B^{\xi_*}$ exists ... from published sources alone" is inaccurate for the testbeds, which use `R32`, Lemma 1.1(5). **Repair:** "from published sources and, for Testbeds 1A, 1B and 2, `R32`, Lemma 1.1(5)".
15. **Minor. Lines 152 and 156: locators.**
    - In `arXiv:1510.00860v3`, Theorem 3.3(iii) is on p. 15; Theorem 3.4 with (3.9) and (3.10) is on p. 16. **Repair:** "Theorem 3.3(iii), p. 15, and Theorem 3.4, equations (3.9) and (3.10), p. 16".
    - In `arXiv:1810.03656v5`, Lemma 2.2 is on p. 2. **Repair:** "pp. 2 to 4 and 17 to 19".
    - Checked and correct: `arXiv:1510.00859v2`, Theorem 3.1(i), p. 10; `arXiv:1510.00860v3`, Lemma 4.1(a), p. 16, and Theorem 4.3, p. 18; `arXiv:1908.09040v3`, Theorem A.1(k) and (l), p. 50, and (1.1), p. 5; Martin, Propositions 2.1 and 2.2, p. 4, Theorems 2.3 and 2.4 with (2.8), p. 5, and (2.4) to (2.7), pp. 4 to 5.
16. **Minor. Line 3 against line 95, and line 92: conditional labels.**
    - "Theorem 2 proves unconditionally ... that ... (TS-$p,p'$) ... yields" conflicts with line 95, "Parts 1 and 2 are conditional". The table at line 92 says "unconditional (U1)" for a conclusion under (LP-$p,\alpha$).
    - **Repair:** at line 3, "Theorem 2 proves, conditionally on (TS-$p,p'$) at one direction $t_*$, with zero reliance on ..."; at line 92, "(U1) under (LP-$p,\alpha$), without assuming $I_0\in L^2(\mathbb P)$".
17. **Minor. Lines 3, 84 and 150: "(LP-$p,\alpha$) replaces (AC)" and "(AC) is not needed".**
    - These are correct only in the sense of an alternative sufficient hypothesis. As properties of concave $f$, (LP-$p,\alpha$) and (AC) are incomparable:
      - (LP-$2,\alpha$) on $I$ forces $\nu\ge c_{\mathrm{unif}}\operatorname{Leb}$ on $I$, hence (AC);
      - $\nu=\mathbf 1_A\,d\operatorname{Leb}$ with $A$ a fat Cantor set satisfies (AC), but fails the lower bound of (LP-$p,\alpha$) on every open interval, since the gaps of $A$ are dense;
      - $f_q$ is not shown to be a shape function.
    - **Repair:** at lines 3 and 84, "(LP-$p,\alpha$) is an alternative sufficient hypothesis to (AC) for the conclusions of `R34`, Theorem 1(1) to 1(3); (LP-$2,\alpha$) implies (AC), and (AC) does not imply (LP-$p,\alpha$)"; at line 150, "(AC) is not necessary for these implications".
18. **Minor. Line 139: the definition of $f'_q$.** $f'_q$ is defined only on $(0,1/2]$. **Repair:** add "$f'_q(t):=-2\sigma_{\mathrm{par}}\nu_q([1/2,t])$ on $[1/2,1)$".
19. **Minor. Lines 3 and 200: Theorem 2(3).**
    - At line 200, $16/G_m=32/(\eta_{\min}\ell_{m-1})$, so $\log_2(16/\eta_{\min})$ should be $\log_2(32/\eta_{\min})$. This is absorbed into $C'$.
    - Add the derivation of the two conditions on $m$: $\log_2\log_2y_{R_*}<2^{m^2}-10$ gives $y_{R_*}\ell_m\le\ell_m^{1-2^{-10}}\le\frac1{16}$, and $\ell_m/\ell_{m-1}\le\eta_{\min}/64$ gives $4\ell_m\le\frac18G_m$. The latter holds because $2^{2^{m^2}}-2^{2^{(m-1)^2}}\ge\log_2(64/\eta_{\min})$; include that in the condition on $m$.
    - At line 3, "admitting ... chains with $D(w_r,w_{r+1})\le\frac12y_r^\beta$ for every $\beta\in(0,1/2]$" reads as one chain for all $\beta$. **Repair:** "for every $\beta\in(0,1/2]$, admitting a chain (depending on $\beta$) with ...".
20. **Minor. Line 349: "three equivalent or sufficient forms".** No equivalence is proved. Item 1 is sufficient for the variance bounds by Theorem 2(1); item 1 is displayed with two-sided upper contact, which is more than (SA3) requires. **Repair:** "three sufficient forms".
21. **Minor. Line 361: scope of Theorem 1(2) as an obstruction.** The control is not a shape function, and it may violate $f\le b$ for bounded laws. **Repair:** "... using only these properties of $f$ cannot prove (AC) or (TS-$p,p'$) at a point of $(0,1)$, by Theorem 1(2); this does not cover the bound $f\le b$ or any probabilistic property of the law".

## What remains open or unchecked

Unchecked because the brief forbids opening the reports:
- `R17`: Lemma 2.1, (BL5), and (BL13).
- `R18`: Lemma 1.1(1), (HO3), and the Hopf step of Lemma 1.1.
- `R20`: Lemma 2.1, Step 1, and Theorem 1, Step 3.
- `R29`:
  - (BU12), which I re-derived for $t_w<t_u<t_v$ in the form used;
  - Step 3 of Theorem 2, used in the covering argument of Theorem 2(2), which I re-checked in the report's own words;
  - Theorem 2(3), Step 3, cited for the backward implication of (SA5), which Step 1 of Theorem 1 proves anyway.
- `R32`:
  - Section 1;
  - Lemma 1.1(3), (TR3), and Lemma 1.1(5);
  - Lemma 3.1(3);
  - Lemma 4.1(1), (TR10), and Step 2 of Lemma 4.1;
  - Theorem 5(1).

  Every testbed case of Theorem 2(1) and 2(2) rests on these.

Partly checked:
- The uniform single-logarithm modulus of `R28`, Theorem 3(2): checked only at the scale of the generation-0 copy and the fillers.
- `R34`, Theorem 1: only Step 1 of its proof was read.
- The referee reports in `checks/` for the background results were not opened.

Out of scope: Sections 4 to 6 of the report.

Open mathematically:
- (AC), a second-order Taylor point, and (TS-$p,p'$) at any direction, for every non-integrable law considered.
- Whether single-point (TS-$2,2$) gives exponential tails of $I_0$ by an argument that does not use dyadic chains.
- The question of `R19`, Theorem 4(2), on uniform-in-$k$ dyadic confinement.
- Whether any quantitative version of the proof of `arXiv:2611.33433v1` actually reduces to the secant-stage system of Theorem 1(3).

Referee report complete.
