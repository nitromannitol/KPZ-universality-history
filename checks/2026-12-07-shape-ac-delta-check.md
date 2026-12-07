# Referee report: delta check of the repairs to result 20 (shape-ac) after referees O1 and O2

Independent referee, fresh context, 7 December 2026. This report checks the author's repairs of `N/shape-ac/REPORT.md` against the reports of O1 and O2. It marks nothing as refereed. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

## What was checked

Version. Commit `a94fafc`. Every repository file was read with `git show a94fafc:<path>`. Line numbers below refer to `N/shape-ac/REPORT.md` at `a94fafc` (365 lines).

Changed lines. `git diff 1ed6d73 a94fafc` changes exactly 56 lines of the report and no line count: 1, 3, 7, 19, 41, 48, 49, 57, 59, 61, 63, 65, 67 to 70, 72, 74, 76, 82, 84, 86, 92, 93, 100, 107, 128, 139, 150, 152, 156, 160, 200, 234, 239 to 241, 243, 245, 247, 249, 259, 273, 275, 277, 279, 283, 290, 302, 304, 308, 349, 350, 361, 362 and 364. This is exactly the scope stated in `N/shape-ac/corrections-2026-12-07.txt`. I compared every changed line word by word with its version at `1ed6d73`, and read the whole report at `a94fafc`, including the unchanged proofs that the changed lines feed into (lines 156 to 204 and 253 to 279).

Repository files read at `a94fafc`:
- `AGENTS.md`, `writing-style.md`, `RULED-OUT.md` (RO-1 to RO-16; RO-3, RO-10 and RO-13 compared with line 304).
- `N/shape-ac/REPORT.md` in full, and `N/shape-ac/corrections-2026-12-07.txt`.
- `checks/2026-12-07-shape-ac-part-1-referee.md` (O1) and `checks/2026-12-07-shape-ac-part-2-referee.md` (O2). Both reports review commit `1ed6d73` and are unchanged between their commit `091281f` and `a94fafc`.
- `R19` (`N/power-variance/REPORT.md`): Theorem 1(1) with its attribution at line 47 and proof at line 49, and Lemma 4.1 with (PV16) at lines 186 to 189.
- `R28` (`N/all-n-variance/REPORT.md`): Theorem 3(2) at line 288 and the filler step at line 326.
- `R34` (`N/h1-testbed/REPORT.md`): Step 1 of the proof of Theorem 1, lines 71 to 80, and the diff of `R34` between `1ed6d73` and `a94fafc`. The only change in that step is a justification clause at line 78, so the description of Step 1 used by Theorem 2(3) of result 20 still matches.
- `checks/README.md`, only the rows for `R33`, `R34` and `R35`.
- `N/sources.md` and its diff between the two commits.

Sources. The folder `N/sources/` is not tracked in git, so I read the working-tree PDFs, converted with `pdftotext -layout`, with page numbers taken from the form feeds and matched to the printed running heads. I checked the arXiv stamp on the first page of each file against `N/sources.md`.
- `cocycles.pdf`, `arXiv:1510.00859v2` (24 Jul 2016): pp. 5 to 7, with Sections 2.1 to 2.3, (2.6) to (2.8).
- `geodesics.pdf`, `arXiv:1510.00860v3` (stamped 27 Nov 2026): pp. 11 to 16, 26 to 27, 29 to 30; Theorem 2.6 with (2.16) and (2.17), the conjecture on p. 12, (2.18) and (2.19) on pp. 12 to 13, Theorems 3.3 and 3.4, Lemma 4.1, (5.2), Theorems 5.3 and 5.4, Section 6, reference [21].
- `jrs_geometry_2023.pdf`, `arXiv:1908.09040v3` (3 Sep 2021): pp. 11, 13, 15, 49, 50, 52; (3.1), (3.2), Lemma 3.3, Theorem 3.4, (3.5), Section 3.2, Theorem A.1, Remarks A.2 and A.3, Theorem A.8.
- `alevy_krishnan.pdf`, `arXiv:2102.06337v2` (12 Mar 2021): pp. 4 to 9; (8), Theorem 2.2, Lemma 2.3 with (13), Remark 3, Section 3.1 with (16), Lemma 3.1 with (17) to (20), Remark 4, proof of Lemma 2.3.
- `seppalainen_cgm.pdf`, `arXiv:1709.05771v3` (28 Aug 2020): pp. 24 to 26; Definition 4.1 with (4.2) to (4.7), Theorem 4.2 with (4.10) to (4.13), (4.15).
- `shape.pdf`, `arXiv:2611.33433v1` (24 Nov 2026): pp. 18 to 22, Proposition 4.4 with (4.9) and the end of its proof.
- `bates_chatterjee.pdf`, `arXiv:1810.03656v5`: pp. 2 to 4 and 17 to 19, Lemmas 2.2, 2.4, 2.5 and 4.5 and Section 4.3.
- `martin_shape.pdf`, `arXiv:math/0301055v4`: first page only, for the stamp.

Not obtained: Folland, *Real Analysis*, second edition (the locator Theorem 3.22 is from my memory, not checked); Crouzeix (1977); Ferrari and Pimentel (2005). I downloaded nothing.

Not opened, as the brief requires: `log.md`, `PROMPT.md`, `code/`, `data/`, `figures/`, `.build/`, `N/fixes/`, the other subfolders of `N` (in particular `R17`, `R18`, `R20`, `R29`, `R32`), other agent folders, `PROGRESS.md`, `RESULTS.md`, the study README, and the other reports in `checks/`. `R30` was on the permitted list but I did not need to reopen it, since no changed line alters a use of it.

Numerical, my own, under `nice -n 10`, scratch files outside the repository; no verdict rests on them. (i) (SA31) on a concave profile with six atoms plus a smooth density, $m_0=0.7$, $\sigma_0=1.3$, on six random intervals $(a,b]$: largest discrepancy between $u(b)v(b)-u(a)v(a)$ and $\int_{(a,b]}w\,d\nu$ was $2\times10^{-16}$. (ii) The density $(2\sqrt{t(1-t)}(\sqrt t+\sqrt{1-t})^2)^{-1}$ against a central difference of $\sqrt t/(\sqrt t+\sqrt{1-t})$ on 99 points: relative error $1.5\times10^{-9}$. (iii) The corrected dual identity at line 259 for $f_0$ at $t_*=0.3$ and $h\in\{0.05,-0.08\}$ agrees with $\psi_{t_*}(h)$ to $2\times10^{-8}$, while the version at `1ed6d73` is off by about a factor $2$.

## Verdicts

### Claim 1: the issues of O1

1. Issue 1 (major), (SA11) at line 107 and the partition at line 160. **Repaired as asked.** Line 107 now bounds the maximum of the two probabilities, and line 160 uses O1's wording. I checked that the proof bounds both: $\{|K_N-\rho_*N|>W\}=\mathcal O_N\cup\mathcal I_N$ once $\rho_*N>N^{1-\delta}$, which is absorbed into $N_\delta$, and the prefix event is contained in $\mathcal O_N\cup\mathcal I_N\cup\mathcal P_N$; lines 162 to 166 bound all three. The two uses downstream are consistent: line 166 uses the prefix component and line 168 the exit-column component.
2. Issue 2 (major), "weakest shape hypotheses". **Repaired as asked** at lines 1, 3, 82, 84 and 86. The word "weakest" no longer occurs.
3. Issue 3 (major), scope of the secant-stage barrier. **Repaired as asked** at lines 3, 59 and 362. The words "every quantitative variant", "simultaneously" and "improving both" are gone. The identification with the preprint is labeled heuristic in all three places. Line 59 lists the exclusions O1 named and adds $\alpha_{\max}(2,1/3)=(1-2/3)/1=1/3$, which is correct. The conditions $\beta<2$ at $\chi=1/2$ and $\chi<1/3$ at $\beta=3$ are exactly $\beta\chi<1$.
4. Issue 4 (major), the missing symmetry hypothesis in Theorem 1(3). **Repaired as asked**, by O1's first option, in both clauses of line 57. I checked the new proof in full.
   - If $\nu$ is atomless and symmetric about $t_*$ on $(t_*-h_1,t_*+h_1)$, then $\nu((t_*-h,t_*])=\nu([t_*-h,t_*))=\nu((t_*,t_*+h])$, so $u=u_+$ on $(0,h_1]$.
   - (SA8): for $h_{\mathrm{conn}}\ge2h_0$ the interval $[t_*+h_{\mathrm{conn}}/2,t_*+h_{\mathrm{conn}}]$ lies in the range of integration, the integrand is at least $u_+(h_{\mathrm{conn}}/2)-u_+(h_0)$ there, and $u_+(h_{\mathrm{conn}}/2)\ge u_+(\min(h_{\mathrm{conn}}/2,h_1))=u(\min(h_{\mathrm{conn}}/2,h_1))$.
   - (SA7), the logarithmic case with limit $\frac12(\gamma^{-\theta}-1)$, and the power case with the exponent identity $\gamma-\alpha/\chi-1=\chi^{-1}(\alpha_{\max}-\alpha)$ are correct, including the branch $\frac12h_{\mathrm{conn}}>h_1$.
   - The counterexample at line 72 corrects an arithmetic slip in O1's report: $\alpha_{\max}(3,1/2)=(1-3/2)/(3-1)=-1/4$, not $-1/2$. With $s_*=(c_0c_1h_0)^{-1/2}$ the first inequality holds with equality, and with $h_{\mathrm{conn}}=C_4c_*^{-2}h_0^{3/10}$ the second holds with equality, since $u(h_0)^{-2}h_0^{1/2}=c_*^{-2}h_0^{-1/5+1/2}$; the third holds because $e=0$ when $h_{\mathrm{conn}}\le h_1$.
   - The statement as repaired is true. Its placement at line 72 has a style problem (issue 10 below).
5. Issue 5 (major), "refutes the open question of `R19`, Theorem 4(2)". **Repaired as asked**: line 150 carries O1's sentence verbatim, with two further open questions appended, and line 93 says "Fails ... (chain depends on $\beta$)". No form of "refute" remains in the report.
6. Issue 6 (minor), (SA5) is standard. **Repaired as asked** at lines 3, 61, 63 and 65. I checked the new Borel measurability argument at line 65: for a fixed $s\in[0,1]$, the inequality $f(t)+f'(t)(s-t)-f(s)\ge(s-t)^2/(2R)$ passes to limits $t_n\to t$ in $\mathcal D$, because $f$ is continuous on $(0,1)$ and $f'|_{\mathcal D}$ is continuous. So each $E_R$ is relatively closed in the co-countable set $\mathcal D$. The Folland locator is labeled as not checked; from memory it is the differentiation theorem for regular Borel measures, which is the right citation.
7. Issue 7 (minor), uncountability at line 41. **Repaired as asked**, but with the symbol $\mathcal E_{\mathrm{curv}}(F)$ copied from O1's text, where $F$ is the weight law in this report (issue 5 below). I checked `R19`, line 47: it proves uncountability and accumulation from Martin's (2.8) and from `arXiv:2611.33433v1`, Theorem 2.1. This dependence is named at line 41.
8. Issue 8 (minor), locators of Proposition 4.4. **Repaired as asked.** In `shape.pdf` Proposition 4.4 and (4.9) begin on p. 18, (4.9) is the event of a path confined to $|r(x_i)|\le Rs$ that beats $f$ by $\varepsilon s$, and the proof ends on p. 22 with "This contradiction proves (4.9)".
9. Issue 9 (minor), notation in Step 2 of Theorem 1. **Repaired as asked**, items (i) to (iv). The constant $C_B=\sigma_{\mathrm{par}}/\mu_0^{\mathrm{fill}}([0,1])$ is consistent with `R28`, line 288: each block carries $\nu_{R28}$-mass $1/2$ and $f'=2\sigma_{\mathrm{par}}\nu_{R28}([t,1/2])$. Case 1 now uses a half-open half-interval inside $\overline{J_m}$, which is correct because one of $x_*\pm\frac12G_m$ stays in $\overline{J_m}$, and the bound $\nu(\varphi_B(J_m))\le\frac12C_BG_me^{-G_m^{-2}}$ follows from the filler bound.
10. Issue 10 (minor), the logarithmic case at line 3. **Repaired as asked.**
11. Issue 11 (minor), the case $\frac12h_{\mathrm{conn}}>h_1$. **Repaired differently and correctly**: the minimum is built into (SA8), and both cases at line 76 treat the branch.
12. Issue 12 (minor), (TS-$2,2$) and (U3). **Repaired as asked** at line 150. With two-sided upper contact, $\Delta_m(k)=(k+m)\psi_{t_*}(t-t_*)\le C_{\mathrm{hi}}(1-t_*)^2|k-\rho_*m|^2/(k+m)$, which is (U3) with $\alpha=1$.
13. Issue 13 (minor), $\Delta_N(k_0)$. **Repaired as asked** at line 160. Since $t(k,N)-t_*=(1-t_*)(k-\rho_*N)/(k+N)$, the claim $|t(k_0,N)-t_*|<1/(k_0+N)$ holds, and $(k_0+N)\psi_{t_*}(h)\le\psi_{t_*}(h)/|h|\to0$.
14. Issue 14 (minor), citations for the mean rate and for existence. **Repaired as asked** at lines 100, 128, 152 and 156. `R19`, line 189, states (PV16): $0\le g(a,b)-\mathbb E[G'_{0,(a,b)}]\le104M_0\sqrt{n\log_2(2n)}$ for laws on $[0,M_0]$, and line 186 says part 1 is unconditional.
15. Issue 15 (minor), locators. **Repaired as asked.** In `geodesics.pdf`, Theorem 3.3 begins on p. 14 with part (iii) on p. 15, and Theorem 3.4 with (3.9) and (3.10) is on p. 16. In `bates_chatterjee.pdf`, Lemma 2.2 is on p. 2, Lemma 2.4 on p. 3, Lemma 2.5 on p. 4, and Lemma 4.5 and Section 4.3 on p. 17, used on p. 19.
16. Issue 16 (minor), conditional labels. **Repaired as asked** at lines 3, 92 and 150.
17. Issue 17 (minor), "(LP-$p,\alpha$) replaces (AC)". **Repaired as asked** at lines 3, 84 and 150, with O1's two facts. I checked them: (LP-$2,\alpha$) gives $\nu\ge c_{\mathrm{unif}}\operatorname{Leb}$ on $I$, hence $\nu_{\mathrm{ac}}(I)\ge c_{\mathrm{unif}}\operatorname{Leb}(I)$; and $\mathbf 1_A\,d\operatorname{Leb}$ for a fat Cantor set $A$ gives zero mass to the dense gaps. The heading of Theorem 2(2) at line 127, which O1 did not name, still says "Replacing (AC)" (issue 13 below).
18. Issue 18 (minor), $f'_q$ on $[1/2,1)$. **Repaired as asked** at line 139. The two definitions agree at $1/2$, since $\nu_q$ has no atoms.
19. Issue 19 (minor), Theorem 2(3). **Repaired as asked** at lines 3 and 200. Since $16/G_m=32/(\eta_{\min}\ell_{m-1})$, the constant is $\log_2(32/\eta_{\min})$. The condition $2^{2^{m^2}}-2^{2^{(m-1)^2}}\ge\log_2(64/\eta_{\min})$ gives $\ell_m/\ell_{m-1}\le\eta_{\min}/64$ and hence $4\ell_m\le\frac{\eta_{\min}}{16}\ell_{m-1}=\frac18G_m$. The bound $\log_2\log_2y_{R_*}<2^{m^2}-10$ gives $y_{R_*}<\ell_m^{-2^{-10}}$, so $y_{R_*}\ell_m\le\ell_m^{1-2^{-10}}\le\frac1{16}$ for $m\ge3$. Such $m$ exists because $2^{m^2}-2^{(m-1)^2}$ outgrows $K2^m$.
20. Issue 20 (minor), "three equivalent or sufficient forms". **Repaired as asked** at lines 349 and 350.
21. Issue 21 (minor), scope of Theorem 1(2). **Repaired as asked** at lines 59 and 361.

### Claim 2: the issues of O2

1. Issue 1 (major), independence in Theorem 3(3)(a). **Repaired as asked.** Line 7 defines $G^\circ_{u,v}:=G_{u,v}-\omega_u$, and lines 234 and 273 use it. I checked the following. $G^\circ_{e_i,v_k}$ depends only on $\{\omega_z:z_1+z_2\ge2\}$, so it is independent of $Z$. By shift invariance and $\mathbb E\omega_{e_i}=\mathbb E\omega_{v_k}=m_0$, $\mathbb E[G^\circ_{e_1,v_k}]=\mathbb E[G'_{0,(k-1,n-k)}]=F_{n-1}(k-1)$ and $\mathbb E[G^\circ_{e_2,v_k}]=F_{n-1}(k)$, so $\mathbb E[Y_n(k+1)-Y_n(k)]=-\Delta_k^2F_{n-1}(k)$. Since $G_{e_2,v_k}-G_{e_1,v_k}=Z-Y_n(k)$, (2.16) of `arXiv:1510.00860v3`, p. 11, gives $\{K_n=k\}=\{Y_n(k)<Z<Y_n(k+1)\}$, and (SA29) follows. The statement is now true.
2. Issue 2 (major), the subsequence step in Theorem 3(3)(b). **Repaired as asked**, with O2's second option (one common sequence) and the first option recorded as a special case. I checked the new proof. $\mu_n$ are probability measures on the compact $[0,1]$, so a weakly convergent subsequence exists. The Portmanteau theorem on the closed set $[a',b']$ gives $\mu_*([a',b'])>0$. The Hölder bound gives an $L^q$ density on $(a,b)$. For nonnegative $\varphi\in C_c((a,b))$, (SA29) and the vague convergence $\nu_n\to\nu$ from the first clause give $\int\varphi\,d\mu_*\le\|f_Z\|_\infty\int\varphi\,d\nu$. Since $\mu_*\ll\operatorname{Leb}$ on $(a,b)$, this gives $\mu_*\le\|f_Z\|_\infty\nu_{\mathrm{ac}}$ there. The clause is now proved.
3. Issue 3 (major), scope of the obstructions. **Repaired as asked** at lines 3, 247 and 364, in O2's words, with one addition, which I checked. On an interval where $w$ does not vanish, $d(-C_+)=w\,d\nu$ with $w$ locally bounded (since $\overline{f'}$ is), so $(w\,d\nu)_{\mathrm{ac}}=w\,d\nu_{\mathrm{ac}}$, and this is nonzero exactly when $\nu_{\mathrm{ac}}$ is. For $f=m_0+2\sigma_0\sqrt{t(1-t)}$, $(2t-1)\cdot2\sigma_0\sqrt{t(1-t)}+2t(1-t)\sigma_0(1-2t)/\sqrt{t(1-t)}=0$.
4. Issue 4 (minor), the dual identity. **Repaired as asked** at line 259. I derived it again. The tangent line at $t_*$ is $\ell(t)=t\lambda_*+(1-t)\Psi(\lambda_*)$, so $\psi_{t_*}(h)=\sup_\lambda(\ell(t)-t\lambda-(1-t)\Psi(\lambda))$ with $t=t_*+h$. Writing $\lambda=\lambda_*+\delta$ and $\Psi(\lambda_*+\delta)-\Psi(\lambda_*)=\phi_{\lambda_*}(\delta)-\frac{t_*}{1-t_*}\delta$ gives exactly $-\frac{h\delta}{1-t_*}-(1-t_*-h)\phi_{\lambda_*}(\delta)$. The localization is correct: $\phi_{\lambda_*}(\delta)=0$ for some $\delta\neq0$ would make $t_*$ a maximizer on an interval of $\lambda$, contradicting $\mu_1^+(t_*)=\mu_1^-(t_*)$; convexity gives $\phi_{\lambda_*}(\delta)\ge c'_\eta|\delta|$ for $|\delta|\ge\eta$ with $c'_\eta=\min(\phi_{\lambda_*}(\pm\eta))/\eta$; and for $|h|<\frac12(1-t_*)^2c'_\eta$ and $|h|\le\frac12(1-t_*)$ every term with $|\delta|\ge\eta$ is negative. Both directions give $ab(1-t_*)^3=1$.
5. Issue 5 (minor), the word "exposed". **Repaired as asked** at line 19. `cocycles.pdf`, Section 2.3, (2.8), p. 7, uses exactly the strict inequality on $\operatorname{ri}U\setminus\{\xi\}$.
6. Issue 6 (minor), novelty of Theorem 3(1). **Repaired as asked** at lines 3 and 249. `alevy_krishnan.pdf`, Section 3.1, (16), p. 7, and $\nabla g(1,s)=(f(a),a)$ on p. 8, match, since $(f(t)-t\lambda)/(1-t)=g(r,1)-r\lambda$ with $r=t/(1-t)$. The reference to Crouzeix lacks bibliographic data (issue 9 below).
7. Issue 7 (minor), attribution of Theorem 3(2). **Repaired as asked.** The locators are correct: Theorem 2.6, p. 11; Theorem 5.3(iii) and (iv), pp. 26 to 27; Theorem A.8(b) and (c), p. 52; the conjecture, p. 12. Section 6, p. 30, states the identity only for geometric weights (issue 3 below).
8. Issue 8 (minor), $O(n^{-1})$ to $o(1)$. **Repaired as asked** at line 275.
9. Issue 9 (minor), definitions and the $\mathrm{Exp}(1)$ statement in Theorem 3(3)(c). **Repaired as asked** at lines 240, 249 and 277. Locators checked: (3.1) and (3.2), p. 11; Lemma 3.3 and (3.5), p. 13; Section 3.2, p. 15, which also confirms that the regularity condition (2.4) holds for $\mathrm{Exp}(1)$; Remark A.3, p. 50, which needs (2.4). In `seppalainen_cgm.pdf`, Definition 4.1(a) with (4.2) and (4.3) is on p. 24, Theorem 4.2(i) and (iii) with (4.10) on p. 25, and the means (4.15) on p. 26. The computation is correct. $\xi(\alpha)$ of (4.10) has $t=(1-\alpha)^2/((1-\alpha)^2+\alpha^2)$, so $\alpha=\sqrt{1-t}/(\sqrt t+\sqrt{1-t})$, and the means are $1/(1-\alpha)=1+\sqrt{(1-t)/t}$ and $1/\alpha=1+\sqrt{t/(1-t)}$. Independence comes from (4.3) on the down-right path $e_2\to0\to e_1$. For independent exponentials, $\mathbb P(X<Y)=(1-\alpha)/1$. The density is the derivative of $\sqrt t/(\sqrt t+\sqrt{1-t})$. The formula is known (issue 4 below).
10. Issue 10 (minor), the boundary limits. **Repaired as asked**, by O2's second option, at lines 245 and 279. I checked the proof. For $t\le1/16$ we have $\eta=t^{1/4}\le1/2$ and $t(1+\eta)\le1/2$. Moreover $|r(t(1\pm\eta))-r(t)|\le3Kt$, $(\sqrt{1+\eta}-1)/\eta=\frac12+O(\eta)$, $\mu_1^+-m_0=\sigma_0t^{-1/2}+O(t^{-1/4})$, $\mu_2^+-m_0=\sigma_0t^{1/2}+O(t^{3/4})$ and the product is $\sigma_0^2+O(t^{1/4})$. Symmetry gives $\mu_1^+(1-t)=\mu_2^-(t)$ and $\mu_2^+(1-t)=\mu_1^-(t)$, and the same bound for $f'_-$ gives $C_+(1-)=0$.
11. Issue 11 (minor), sign, attribution and the $C^1$ assumption in Theorem 3(3)(d). **Repaired as asked**, by O2's second option. This is the new proof of (SA31) at line 279, which I checked in full.
    - Recovery gives $B^{\xi(t)+}(0,e_1)=\omega_0+D_+$ and $B^{\xi(t)+}(0,e_2)=\omega_0+D_-$ with $D=B^{\xi(t)+}(e_2,e_1)$. Then $C_+=\sigma_0^2-\mathbb E D_+\mathbb E D_-$, since $D_+D_-=0$. This is (18) to (20) of `alevy_krishnan.pdf`, p. 9, with the opposite sign, and that page attributes them to Seppäläinen.
    - Let $u:=\mu_1^+-m_0$ and $v:=\mu_2^+-m_0$. Then $du=-(1-t)\,d\nu$, $dv=t\,d\nu$, $u(t-)=\mu_1^-(t)-m_0$ and $v(t-)=\mu_2^-(t)-m_0$. The identity $f(b)-f(a)=(b-a)f'_+(a)-\int_{(a,b]}(b-t)\,d\nu$ is correct and gives $u(b)-u(a)=-\int_{(a,b]}(1-t)\,d\nu$.
    - Splitting $(a,b]^2$ gives $u(b)v(b)-u(a)v(a)=\int u(s-)\,dv+\int v(s)\,du$, and the other split gives the symmetric form. With $\bar u=f+(1-s)\overline{f'}-m_0$ and $\bar v=f-s\overline{f'}-m_0$, we get $s\bar u-(1-s)\bar v=(2s-1)(f-m_0)+2s(1-s)\overline{f'}$.
    - The new statement no longer needs $f\in C^1((0,1))$, so the claim of zero reliance on `arXiv:2611.33433v1` at line 216 is now accurate.
    - The sign remark is correct: `alevy_krishnan.pdf`, Lemma 2.3 with (13), p. 6, and Remark 4, p. 9, say that a sign of $C_+$ for all directions is equivalent to ordering $g_F$ against $g_{\mathrm{Exp}}$, under the moment condition (8), p. 4, which holds for the three testbeds. The reduction to right gradients is harmless, because the infimum in (16) is attained at $a=\gamma'_+(s)$.
    - Three small defects remain (issues 6 to 8 below).
12. Issue 12 (minor), $\partial_\varepsilon\widetilde f_\varepsilon|_{\varepsilon=0}$. **Repaired as asked** at line 308.
13. Issue 13 (minor), uncentered Testbed 1A. **Repaired as asked** at lines 283 and 290. A constant shift $c$ of the weights shifts $f$ by $c$, since $G'_{0,u}$ has $|u|_1$ vertices. This leaves second differences, $\nu$ and convexity in $\varepsilon$ unchanged and moves the derivative to $\mathbb E[V_0]$. Line 283 words this loosely (issue 11 below).
14. Issue 14 (minor), evenness. **Repaired as asked** at line 302.
15. Issue 15 (minor), `RULED-OUT.md`. **Repaired as asked** at line 304. RO-3 gives curvature down to $h\gtrsim\sqrt\varepsilon$ from an $O(\varepsilon)$ sandwich; RO-13 is a flat-core control for polynomial moduli; RO-10 places the barrier at $|\Delta\rho|\asymp|\varepsilon|$. The comparison at line 304 is accurate.
16. Issue 16 (minor), the verdict paragraph. **Repaired as asked.**

### Claim 3: every other changed line

**Accepted.** Every one of the 56 changed lines is in the scope stated in the corrections file, and no line outside it changed. Each changed line belongs to one of the repairs above, and I found no change that alters a statement, constant or proof step beyond what O1 or O2 asked for, except the following, which are correct:
- the value $\alpha_{\max}(3,1/2)=-1/4$ replacing O1's $-1/2$;
- the explicit $C_B$ and $\varphi_B$ at line 67;
- the localization constants at line 259;
- the $w$-weight remark at lines 247 and 364;
- the uncentered reduction at lines 283 and 290.

The changes to `N/sources.md` for `cocycles.pdf`, `geodesics.pdf`, `shape.pdf`, `alevy_krishnan.pdf` and `jrs_geometry_2023.pdf` are the ones listed in the corrections file. Two of them carry the locator errors of issues 1 and 2 below. The other changes to `N/sources.md`, namely the rows `adh_50years.pdf`, `gangopadhyay.pdf` and `merlevede_peligrad_utev.pdf` and three new rows, belong to other results. Result 20 cites exactly nine arXiv sources (`arXiv:1510.00859v2`, `1510.00860v3`, `1709.05771v3`, `1810.03656v5`, `1908.09040v3`, `2102.06337v2`, `2507.08757v2`, `2611.33433v1` and `math/0301055v4`), and none of those rows.

### Claim 4: result 20 as a whole

**Accepted after the minor repairs listed below.** Every claim that O1 and O2 accepted stands at `a94fafc` with its repairs. Theorem 1(3) is now stated in the narrower class that O1 identified, $\nu$ symmetric about $t_*$, and is true there. The three obstruction statements of Theorem 3 now say exactly what they rule out. No fatal or major issue remains.

Reliance on `arXiv:2611.33433v1`:
- Theorem 1(1), line 41: the audit reads the preprint's statements and does not use their truth. The sentence on uncountability of $\mathcal E_{\mathrm{curv}}$ and its accumulation at $0$ and $1$ rests on the truth of Theorem 2.1 of the preprint, through `R19`, Theorem 1(1), for bounded laws. For Testbeds 1A, 1B and 2 it rests on the assertion that the same argument applies. The sentence names Theorem 2.1 as its input and is used in no proof of result 20, but it sits inside a theorem whose header claims zero reliance on the truth of the preprint (issue 5 below).
- Theorem 1(3), lines 3, 59 and 362: a model of a quantitative version of the preprint's proof, labeled heuristic. It does not rely on the truth of the preprint.
- Theorems 2, 3 and 4: no reliance. Theorem 3(3)(d) no longer assumes $f\in C^1((0,1))$, which for the testbeds only the preprint supplies.
- Section 8: the preprint appears only in the description of what is open.

## Issues

No fatal or major issue was found.

1. **Minor. Line 249, and the unchanged line 214: section number of (2.7).** In `arXiv:1510.00859v2`, (2.7) is in Section 2.2, "Last-passage percolation", on p. 7; Section 2.1 is "Assumptions", on p. 6. **Repair:** at lines 214 and 249 write "Section 2.2, equation (2.7), p. 7".
2. **Minor. Lines 249 and 279, and the matching row of `N/sources.md`: pages in Alevy and Krishnan.**
   - Lemma 2.3 with (13) is stated on p. 6, and its proof is on p. 9, in Section 3.1, which begins on p. 7.
   - Lemma 3.1 with (17) is on p. 8.
   - (18) to (20) and Remark 4 are on p. 9.

   **Repair:** at line 249 write "Lemma 2.3, equation (13), p. 6, with proof on p. 9, Lemma 3.1, equation (17), p. 8, equations (18) to (20) and Remark 4, p. 9". At line 279 write "Lemma 2.3, p. 6, and Remark 4, p. 9".
3. **Minor. Lines 249 and 277: the locator for $\mu_\tau((0,t))=\mathbb P(B^{\xi(t)}(0,e_1)<B^{\xi(t)}(0,e_2))$.**
   - In `arXiv:1510.00860v3`, Section 6, p. 30, the identity is stated for geometric weights and the right competition interface $\xi_*^{(r)}$.
   - For continuous weights it follows from the definition (5.2), p. 26: for rational $t$, $\{\tau<t\}\subset\{B^{\xi(t)}(0,e_1)<B^{\xi(t)}(0,e_2)\}\subset\{\tau\le t\}$ up to null sets.
   - In $\mathrm{Exp}(1)$ the middle probability $1-\alpha(t)$ is continuous in $t$, so equality holds for every $t$.

   **Repair:** cite (5.2), p. 26, with this one-line argument, and describe Section 6, p. 30, as the geometric case of the same identity.
4. **Minor. Lines 240, 249 and 277: attribution of the law of $\tau$ in $\mathrm{Exp}(1)$.** The formula $\mu_\tau((0,t))=\sqrt t/(\sqrt t+\sqrt{1-t})$ is known. `arXiv:1510.00860v3`, p. 12, says that the explicit distribution of $\xi_*$ in the exponential case was given in Theorem 1 of Ferrari and Pimentel, *Competition interfaces and second class particles*, Ann. Probab. 33 (2005), 1235 to 1254. On p. 13 it is recovered as the limit $p_0\to0$ of (2.19), which in the coordinate $t=\xi_*\cdot e_1$ is exactly the report's formula. The report derives the formula without saying that it is known. It claims no novelty for it. **Repair:** at line 249 add "this law is due to Ferrari and Pimentel (2005), Theorem 1, as recorded in `arXiv:1510.00860v3`, p. 12, and (2.19), p. 13; we include the short derivation".
5. **Minor. Lines 41 and 61: notation and a flag.**
   - $\mathcal E_{\mathrm{curv}}(F)$ uses $F$, which line 7 reserves for the weight law. **Repair:** write $\mathcal E_{\mathrm{curv}}(f)$.
   - At line 41, the uncountability sentence rests on the truth of `arXiv:2611.33433v1`, Theorem 2.1, while the header of Theorem 1 at line 39 claims zero reliance on the truth of the preprint. **Repair:** end the sentence with "; this recorded fact relies on `arXiv:2611.33433v1`, Theorem 2.1, and is used in no proof below".
6. **Minor. Line 245: undefined symbol.** "which simplifies to $d(-C)(t)=\dots$" uses $C$, which is no longer defined. **Repair:** write $d(-C_+)(t)$.
7. **Minor. Line 241: the hypothesis of Theorem 3(3)(d), and a remark inside a statement.**
   - (SA31) concerns the distributional derivative of $-C_+$ on all of $(0,1)$. The statement, however, defines $C_+(t)$ only at those $t$ where $B^{\xi(t)+}(0,e_i)\in L^2(\widehat{\mathbb P})$.
   - That hypothesis is not needed. With $B^{\xi(t)+}(0,e_1)=\omega_0+D_+$ and $B^{\xi(t)+}(0,e_2)=\omega_0+D_-$, where $D\in L^1$ is independent of $\omega_0\in L^2$ and $D_+D_-=0$, the product is integrable. So the covariance is defined, and equals $\sigma_0^2-(\mu_1^+-m_0)(\mu_2^+-m_0)$, at every $t\in(0,1)$.
   - The remark on the sign and on Seppäläinen inside the statement belongs to "Where each part comes from" (`writing-style.md`, Section 4: a statement contains only hypotheses and conclusions).

   **Repair:** delete the $L^2$ hypothesis, say "for every $t\in(0,1)$", and move the remark in parentheses to line 249, where it is already stated.
8. **Minor. Line 279: independence of $B^{\xi(t)+}(e_2,e_1)$ from $\omega_0$.** `arXiv:1908.09040v3`, Theorem A.1(b), p. 49, covers $B^{\xi}(x,y)$ with $x\in I$ and $y\ge x$, and $e_1\not\ge e_2$. **Repair:** add "since $B^{\xi(t)+}(e_2,e_1)=B^{\xi(t)+}(e_2,e_1+e_2)-B^{\xi(t)+}(e_1,e_1+e_2)$ by additivity (2.7)", as is done for (SA33) at line 265.
9. **Minor. Line 249: incomplete reference.** "Crouzeix (1977)" has no title or journal, and the paper is not in `N/sources.md`. **Repair:** "J.-P. Crouzeix, A relationship between the second derivatives of a convex function and of its conjugate, Math. Programming 13 (1977), 364 to 365 (statement not checked)".
10. **Minor, style. Lines 72, 150 and 160: explanations in parentheses.**
    - At line 72 a counterexample of about one hundred words sits in parentheses between "monotonicity of $u_+$ yields" and the display (SA8). This goes against `writing-style.md`, Sections 3 and 5: side remarks come after the argument, and parentheses are not used to explain. A counterexample should also say which statement it refutes.
    - The parentheses at lines 150 and 160 are shorter instances of the same problem.

    **Repair:** move the counterexample after the proof of Theorem 1, or into the scope paragraph at line 59, as its own sentence: "Without the symmetry hypothesis, the conclusion of Theorem 1(3) is false: at $(\beta,\chi)=(3,1/2)$ ...". Turn the parentheses at lines 150 and 160 into sentences.
11. **Minor. Line 283: "leaves (SA34) ... unchanged".** For the uncentered shape, the first display of (SA34) becomes $\varepsilon\mathbb E[V_0]\le f_\varepsilon-f_0\le\Lambda_{\widetilde V}(\varepsilon)+\varepsilon\mathbb E[V_0]$. Only the second-difference bounds are unchanged, as line 290 correctly says. **Repair:** at line 283 write "leaves the second-difference bounds of (SA34)".
12. **Minor. Line 33, unchanged: stale status.** The line calls `../h1-testbed/REPORT.md` and `R33` unrefereed. By `checks/README.md` at `a94fafc`, lines 215 and 225, both `R33` and `R34`, which is `../h1-testbed/REPORT.md`, are refereed. Nothing breaks, since result 20 uses neither as a proof input. **Repair:** write "`R33` and `R34`, `../h1-testbed/REPORT.md`, are not used as proof inputs in this note".
13. **Minor. Line 127, unchanged: the heading of Theorem 2(2).** "Replacing (AC) in ... by local uniform $p$-concavity" is the wording that O1's issue 17 removed at lines 3, 84 and 150. **Repair:** "(LP-$p,\alpha$) as an alternative sufficient hypothesis to (AC) for `../h1-testbed/REPORT.md`, Theorem 1(1) to 1(3), and a purely singular witness".
14. **Minor. Line 249: "Identities (SA29), (SA30)".** (SA30) is a sufficient criterion, not an identity. **Repair:** "(SA29), the criterion (SA30), and the freezing statement in part 3(c) are short consequences".

## What remains open or unchecked

Unchecked by me:
- The inputs from `R17`, `R18`, `R20`, `R29` and `R32` that O1 and O2 already listed as unchecked. They are outside my reading list, and no changed line alters how they are used.
- Folland, Theorem 3.22, from memory only.
- The statement of Crouzeix (1977).
- Ferrari and Pimentel (2005); I relied on the account of it in `arXiv:1510.00860v3`, pp. 12 to 13.
- The rest of `R28`, Theorem 3(2), beyond lines 288 and 326, and of `R34` beyond Step 1 of Theorem 1.
- The claim at lines 241 and 279 that the order between $g_F$ and $g_{\mathrm{Exp}}$ is open for Testbeds 1A, 1B and 2. I know of no result that settles it and did not search the literature.

Open mathematically:
- (AC), a second-order Taylor point, and (TS-$p,p'$) at some direction, for every non-integrable law considered.
- (SA30) for some $q>1$, and $\mu_{\tau,\mathrm{ac}}((0,1))>0$.
- Whether the conditional law of $\tau$ given the exterior of $\Lambda_R$ is atomic for Testbeds 1A, 1B and 2.
- Whether $C_+$ has a sign for these testbeds.
- Curvature persistence below scale $|\varepsilon|$.
- The question of `R19`, Theorem 4(2).
- Whether some quantitative version of the proof of `arXiv:2611.33433v1` reduces to the secant-stage system, in particular for non-symmetric $\nu$.

Referee report complete.
