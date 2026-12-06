# Delta check of the repairs to the report on removing the Peligrad–Utev hypothesis, after referees C1 and C2

## What was checked

I read every file at commit `cd8a45f` with `git show cd8a45f:<path>`: `AGENTS.md`, `writing-style.md`, the reports of referees C1 and C2, `checks/2026-12-06-h2-only-part-1-referee.md` and `checks/2026-12-06-h2-only-part-2-referee.md`, the author's list `N/h2-only/corrections-2026-12-06.txt`, and `N/h2-only/REPORT.md`, here called the report, which has 398 lines. I read lines 1 to 348 and 392 to 398 in full. Of Section 6, lines 349 to 390, I read only lines 373 and 377 to 380, the lines that C2's issue 1 concerns. I compared every change with a word diff of the report and of `N/sources.md` between `87517bf` and `cd8a45f`. I did not reread `N/brownian-limit/REPORT.md`; where the report quotes it, I took the quotation as accepted background. I ran no simulations, and I checked every constant below by hand. Line numbers below refer to the report at `cd8a45f`.

Sources opened, all from `N/sources/`: Seppäläinen, `arXiv:1709.05771v3`, Section 4.1, pp. 24 to 27, with Definition 4.1, equations (4.1) to (4.7), Theorem 4.2(i) to (iii), and equations (4.10), (4.13) and (4.15); Dauvergne and Virág, `arXiv:2104.08210v4`, pp. 7, 9, 10, 12, 13, 15, 16, 30, 31, 49 and 52; Quastel and Remenik, `arXiv:1111.2565v3`, pp. 5 and 6, Theorem 1, equation (1.11) and Proposition 1.2; Martin, `arXiv:math/0301055v4`, p. 11, Lemma 3.5(iii) and Lemma 3.6; Wu, `arXiv:0711.3674v1`, Proposition 1, p. 5; Durieu, `arXiv:0804.1848v1`, pp. 1 to 5 and the reference list; Arab and Oliveira, `arXiv:1702.01092v1`, pp. 1, 3, 4 and 16 and the reference list; Zhang, `arXiv:math/0610511v1`, pp. 2 and 4 and the reference list; Peligrad and Utev, `arXiv:math/0406606v2`, pp. 3 to 12; Merlevède, Peligrad and Utev, `arXiv:math/0601315v2`, pp. 4, 18, 27, 29 and 31. I downloaded nothing.

## Repairs, referee C1

### The new proof that $\mathbb E[\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)]<0$, C1's issue 1

The proof is at lines 278 to 286. I checked it as a new theorem, and every step holds. The steps I checked follow.

Identities from the stationary model. In Seppäläinen, Theorem 4.2(i), p. 25, the exponential-$\alpha$ system of Definition 4.1 is the process $\{X^\alpha_x,B^\alpha_{x-e_1,x},B^\alpha_{x-e_2,x},Y_x\}$, matched in order with $\{\eta_x,I_x,J_x,\check\eta_x\}$ of (4.1). So the original i.i.d. $\mathrm{Exp}(1)$ weights $Y_x$ play the role of the variables $\check\eta_x$, and the edge variables are $I_x=B_{x-e_1,x}\sim\mathrm{Exp}(1-\alpha)$ and $J_x=B_{x-e_2,x}\sim\mathrm{Exp}(\alpha)$ by (4.2). Equation (4.6) reads $\check\eta_{x-e_1-e_2}=I_{x-e_2}\wedge J_{x-e_1}$, which is the recovery $\omega_z=B^\xi(z,z+e_1)\wedge B^\xi(z,z+e_2)$ quoted from (4.13). At $\alpha=1/2$ the direction in (4.10) is $\xi=(1/2,1/2)$, both edge laws are $\mathrm{Exp}(1/2)$ with mean $2$ and variance $4$, and $\mathbb E[B^\xi((0,0),(0,m))]=2m$, so $\mathbb E[\widetilde V_m]=0$.

Independence. Take the down-right path $y_k=(k,m)$, $k\in\mathbb Z$, which uses only steps $e_1$ and is admissible in Definition 4.1. Then $G^-=\{x:x+j(e_1+e_2)\in Y\text{ for some }j\ge 1\}=\{x:x_2\le m-1\}$. By (4.3), the edge variables $t(\{y_{k-1},y_k\})=I_{(k,m)}=B^\xi((k-1,m),(k,m))$ are mutually independent and independent of $\{\check\eta_z:z\in G^-\}=\{\omega_z:z_2\le m-1\}$, whose $\sigma$-algebra contains $\mathcal G_m$. So $(I_i^{(m)})_{i\ge 0}$ is i.i.d. $\mathrm{Exp}(1/2)$ and independent of $\mathcal G_m$, as line 278 says.

The comparison $\widetilde V_m\ge Y_k+W_k$. A path from $(0,0)$ to $(k,m-1)$ has $k+m$ sites. Each site except the last satisfies $\omega_{z_i}\le B^\xi(z_i,z_{i+1})$, and the last satisfies $\omega_{(k,m-1)}\le B^\xi((k,m-1),(k,m))$. Cocycle additivity turns the sum of the right sides into $B^\xi((0,0),(k,m))=B^\xi((0,0),(0,m))+\sum_{i<k}I_i^{(m)}$. Subtracting $2(k+m)$ gives $Y_k\le\widetilde V_m-W_k$, almost surely for all $k$ at once.

The choice of $K^*$ and $J$. Each $Y_k$ depends only on weights in rows $0$ to $m-1$, so $K^*$ and $J$ are $\mathcal G_m$-measurable. For $m\ge 16$ we have $L=\lfloor m^{2/3}\rfloor\le m/2$, so $J\in[m/2,3m/2]$, and $|J-K^*|\ge L$ in both cases. By (HO1) with $\mu=2$ and $\kappa=0$, $\mathcal M_{m,0,1/2}^{(\infty)}=\max_{|k-m|\le m/2}Y_k=Y_{K^*}$. Since $|W_{K^*}|\le\sum_{i<3m/2}|I_i^{(m)}-2|$, $W_{K^*}$ is integrable, and $\mathbb E[W_{K^*}]=\sum_k\mathbb P(K^*=k)\mathbb E[W_k]=0$ by independence. Taking expectations in $\widetilde V_m\ge Y_{K^*}+W_{K^*}+((Y_J-Y_{K^*})+(W_J-W_{K^*}))_+$ gives the display at line 280.

The event $\mathcal E_m$. $C_{\mathrm{pos}}$ is finite because line 273 proves uniform integrability of the positive part for every $\kappa\in[0,1/10]$, which includes $\kappa=0$. $C_{\mathrm{neg}}$ is finite by Dauvergne and Virág, Theorem 1.7, equation (1.4), p. 10, a tail bound that uses no sign of any mean. Markov's inequality gives $\mathbb P(Y_{K^*}>8C_{\mathrm{pos}}m^{1/3})\le 1/8$ and $\mathbb P(\min(Y_{m-L},Y_{m+L})<-8C_{\mathrm{neg}}m^{1/3})\le 1/8$, so $\mathbb P(\mathcal E_m)\ge 3/4$, and $Y_{K^*}-Y_J\le R_0m^{1/3}$ on $\mathcal E_m$.

The conditional law. If $K^*\ge m$, then $J=m-L<K^*$ and $W_J-W_{K^*}=\sum_{i=J}^{K^*-1}(I_i^{(m)}-2)$; if $K^*<m$, then $J=m+L>K^*$ and $W_J-W_{K^*}=-\sum_{i=K^*}^{J-1}(I_i^{(m)}-2)$. Because $(I_i^{(m)})$ is i.i.d. and independent of $\mathcal G_m$, the conditional law given $\mathcal G_m$ is that of $S_r$ or of $-S_r$ with $r=|J-K^*|\ge L$, as stated. Since $L\ge m^{2/3}/2$ for $m\ge 1$, $u_0\sqrt r\ge(R_0+1)\sqrt 2\cdot m^{1/3}/\sqrt 2=(R_0+1)m^{1/3}$. The central limit theorem with variance $4$ gives the limit $1-\Phi(u_0/2)$ for both signs. On $\mathcal E_m$ the positive part is at least $m^{1/3}$ with conditional probability at least $\frac12(1-\Phi(u_0/2))$, so the right side of line 280 is at least $\frac34\cdot\frac12(1-\Phi(u_0/2))m^{1/3}=c_{**}m^{1/3}$. This holds for every $m\ge m'_1$ with $\lfloor m^{2/3}\rfloor\ge L_0(u_0)$, which gives line 284 with $c_{**}=\frac38(1-\Phi(u_0/2))$.

The passage to the Airy process. For $m\ge(2A)^3$, $Am^{2/3}\le m/2$ and $Z_{m,A}\le m^{-1/3}\mathcal M_{m,0,1/2}^{(\infty)}$. I checked the scaling: $(\sqrt{m+x}+\sqrt m)^2=4m+2x-x^2/(4m)+O(|x|^3/m^2)$, and $x=2^{5/3}ym^{2/3}$ turns $x^2/(4m)$ into $2^{4/3}m^{1/3}y^2$, so the window $|k-m|\le Am^{2/3}$ becomes $|y|\le 2^{-5/3}A$ and the limit is $2^{4/3}\sup_{|y|\le 2^{-5/3}A}(\mathcal A_2(y)-y^2)$, as stated. The convergence in distribution is the one proved at line 273 after C1's issue 16. Boundedness in $L^2(\mathbb P)$ from (1.4) gives uniform integrability, so $\mathbb E[Z_{m,A}]$ converges to $2^{4/3}$ times the mean of the limit, which is therefore at most $-c_{**}$. As $A$ increases, the suprema increase to the supremum over $\mathbb R$, and the value at $A=2$ is at least $\mathcal A_2(0)$ and at most the supremum over $\mathbb R$, both integrable. Monotone convergence gives $\mathbb E[\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)]\le -2^{-4/3}c_{**}<0$. The identification with $4^{-1/3}\mathrm{TW}_{\mathrm{GOE}}$ uses Johansson and Quastel and Remenik only for the law; on p. 5 of Quastel and Remenik, the sentence before (1.11) gives $\mathbb P(\sup_{t\in\mathbb R}(\mathcal A_2(t)-t^2)\le m)=F_{\mathrm{GOE}}(4^{1/3}m)$. The sign itself uses neither source.

The step in $\kappa$. Quastel and Remenik, Theorem 1 with $\alpha=1$, has $\min\{0,\alpha\}=0$, and Proposition 1.2, p. 6, gives $1-G_1^{2\to 1}(x-1)\le c(x-1)e^{-\frac43(x-1)^{3/2}+(x-1)}$, the tail written at line 286. Summing over unit intervals gives integrability of $\sup_y(\mathcal A_2(y)-\frac35y^2)$, and the Borel–Cantelli step gives $\mathcal A_2(y)-\frac35y^2\to-\infty$. For $\kappa\in[0,1/10]$ we have $1-4\kappa\ge 3/5$; the supremum is attained on a random compact interval that does not depend on $\kappa$, it decreases to $\sup_y(\mathcal A_2(y)-y^2)$ as $\kappa\downarrow 0$, and it lies between two integrable variables, so dominated convergence applies. The term $+\frac{\kappa}{m}(k-m)^2$ in (HO1) produces the coefficient $1-4\kappa$, as stated.

Conclusion. The new proof is correct. Theorem 3, part 1, can carry the label "proved", and so can the finite-scale (H2) and (HO18) in part 2, which depend on it. The only defect I found in the new text is a page locator, new issue 1.

### Entries for issues 1 to 22

1. Made differently but correctly. Instead of citing a value of $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]$, the author proves the sign at lines 278 to 286, checked above, and states it in Theorem 3, part 1, line 223. The labels at lines 3, 220, 222 and 240 match what is proved.

2. Made as asked. Line 236 has the title "Necessary consequences of (H2) and a sufficient condition for (H2)", line 237 no longer says "unconditionally", line 238 fixes the smallest maximizer as the measurable rule, lines 3 and 220 speak of a sufficient pair of inputs, and line 398 says "it suffices". The header at line 222 still says "Proved unconditionally in parts 1, 2, and 3", which attaches "unconditionally" to the two implications of part 3; see new issue 6.

3. Made as asked for every collision C1 listed. Line 3 uses $c_{\mathrm{var}}(\kappa,c_0)$ and $c_q(q,\kappa,c_0)$; (HO19) at line 250 uses $C_{\mathrm{tail}}$ and $c_{\mathrm{tail}}$; Step 1 of Theorem 3 uses $c_{\mathrm{blk}}$ at line 267; Theorem 3, part 3, uses $c_{\mathrm{suf}}$ at line 238; and the constant from Lemma 3.5(b) is $C_\zeta$ at lines 248 to 256. One collision that C1 did not list remains at line 129; see new issue 9.

4. Made as asked, line 19, with C1's sentence.

5. Made as asked, line 49, with C1's sentence verbatim, followed by "Applying Minkowski's inequality together with $2^dL_0\le 2L$ gives (HO5)".

6. Made as asked. Line 28 reads "for every integer $m$". Line 37 attributes (HO4) to Wu, Proposition 1(ii), equation (7), applied to the block sums $Z_i$, which I checked on p. 5; Mikhailets and Murach and Móricz remain as background, with Móricz located after equation (8) on p. 6 of the survey.

7. Made as asked: "three" at line 17 and "the last, exponential term" at line 37.

8. Made as asked. Lines 32 to 34 state part 3 for every integer $N$ with $\frac12\gamma m<N\le\gamma m$, with $R=\lceil m/N\rceil<2/\gamma+1$ and $X_j:=I_j-\mu$. Line 200 uses $N=2^{j_1}$ in that range, and line 97 uses $N=\lfloor\gamma m_r\rfloor$, which is in that range once $\gamma m_r\ge 2$.

9. Made as asked, line 146: $2\le\lambda m^{2/3}\le r_0m$, which gives $N_m\ge\frac12\lambda m^{2/3}$ and $N_m\le r_0m$.

10. Made as asked. Line 146 adds $N_m\ge(\eta_0/\mu)^2$, line 177 uses it to get $L_0(L)\le L$, and line 302 notes that it holds in Theorem 3, part 2, for $m\ge C_0K^4$ with $C_0$ large.

11. Made as asked, lines 194, 210 and 216, with $L_s:=\min(2^{s+1}N_m,\lfloor r_0m\rfloor)$.

12. Made as asked, line 177, with C1's two-branch sentence.

13. Made as asked. (HO13) at line 160 has $2^{-17/4}$, and $B/(4\sqrt 2)=2^{-7/4-5/2}(c_0/2)^{3/4}\kappa^{1/4}=2^{-17/4}(c_0/2)^{3/4}\kappa^{1/4}$. Line 200 has $2^{-29/4}=2^{-17/4}/8$. Line 158 states that $B,\eta_0,\lambda,c_1$ are computed with $c_0/2$ and that $m_{**}$ depends on $F$ also through $\|I_0-\mu\|_2$.

14. Made as asked. The $L^2$ and $L^q$ claims are separate bullets at lines 164 and 169, each with its own range of $\alpha$ and its own $\text{(H2}_\alpha\text{)}$. Lines 206 to 214 give $\varepsilon$, then $\lambda(\varepsilon)$, then $c_4$, in that order, and line 216 sets $c'_4:=\mu^{-1}\min(\frac18c_0,\frac18\kappa\lambda_q^2)$, which keeps $\mu L_0\le\frac18c_0m^\alpha$. Lines 3, 164, 169 and 398 say "along every witnessing sequence". I rechecked the core-plus-shell computation in both bullets, including the identity $2\widetilde B_\varepsilon^2/(\kappa(1-4^{\theta_q-1})\lambda_q^{2-2\theta_q})=\widetilde B_\varepsilon\lambda_q^{\theta_q}$, which follows from the definition of $\lambda_q(\varepsilon)$. In the $L^q$ bullet a gap at the smallest scale remains; see new issue 7.

15. Made as asked, lines 248 to 256, with $C_\zeta$ in place of C1's $C_1$: the bound holds for $m\ge(2C_\zeta/\lambda)^3$, $m_1$ is chosen after $\lambda_1$, and $z-\lambda>0.28>\epsilon=1/4$ is checked.

16. Made as asked, line 273: the field is shifted to start at $p=(m,m)$, so $s=1$, and $t_m=2-1/m\in[3/2,2]$ keeps the endpoint $(k,m-1)$ inside one compact set.

17. Made as asked, line 286, with the tail written in $x-1$.

18. Made as asked, lines 265 and 267, with C1's blocks $I_{m,r}$ and the constant $\frac{1}{40}$.

19. Made as asked, line 231, with C1's formulas for $c_8$, $c_9$ and $c_{10}(q)$; line 302 checks $c_8\le c_1$ because $\mu_K\le 2$.

20. Made as asked, line 302: $C_0\ge m_2$ is required, and the bound uses $\sup_{m\ge 2}m^{-1/12}\sqrt{\log m}=\sqrt 6e^{-1/2}\approx 1.486<1.49$.

21. Made as asked, line 240. On p. 11 of Martin, Lemma 3.6, equation (3.10), with $L=K$ and $d=2$ already gives $g\le g^{(K)}+c\|x\|\int_K^\infty e^{-s/2}ds=g^{(K)}+2c\|x\|e^{-K/2}$, and Lemma 3.5(iii), equation (3.9), gives the same order through $\int_0^\infty\mathbb P(\Delta_0>s)^{1/2}ds=2e^{-K/2}$, so the attribution is correct; only the constant 7 and the block proof are claimed as new.

22. Made as asked, line 398: "would follow from either", and the target is a lower bound $\max_{c_1m^{1/3}\le n\le 2m}\operatorname{Var}(S_n)/n\ge c$ with no logarithmic loss, conditional on (H2) alone.

## Repairs, referee C2

1. Made as asked. "Mixing" and "$L_{\mathrm{blk}}$-dependent" are gone from the title at line 316, from lines 3, 320, 324, 333 and 347, and from Section 6, lines 373 and 377 to 380, which now say "ergodic". I checked ergodicity, which C2 did not establish. Let $\tau$ send $(u,\varepsilon)$ to $(u+1,\varepsilon)$ when $u<L_{\mathrm{blk}}-1$ and $(L_{\mathrm{blk}}-1,\varepsilon)$ to $(0,\varepsilon')$ with $\varepsilon'_b:=\varepsilon_{b+1}$. Then $\tau$ preserves the law of $(U,\varepsilon)$, and $Y_j$ is a fixed function of $\tau^j(U,\varepsilon)$ because $L_{\mathrm{blk}}$ is a multiple of $P$. The power $\tau^{L_{\mathrm{blk}}}$ fixes $u$ and acts on $\varepsilon$ as the Bernoulli shift, which is ergodic, so a $\tau$-invariant set meets each level $\{U=u\}$ in a null or a full part of that level; $\tau$ maps level $u$ onto level $u+1$ modulo $L_{\mathrm{blk}}$, so the invariant set is null or full. Ergodicity passes to the factor $(Y_j)$. This is what the sentence at line 333 says, and it is correct. I also checked every other listed property: stationarity; $|Y_j|\le\sqrt 2/\log N\le 1$ because $\log 16>\sqrt 2$; mean zero; $0\le H(u)\le\log N$; $|\hat h(\xi)|\le 4(\pi+2)<21$; the Parseval bound $441P\min(n,P)$, which uses $\hat h(0)=0$; the boundary term $2n/(\log N)^2$ from $\mathbb P(G_n^c)=(n-1)/L_{\mathrm{blk}}$; hence $443\le 445$ in (HO24); the case $n>L_{\mathrm{blk}}$; and the lower bounds for $N\ge 256$, where $\mathbb P(F_N)\ge\frac12(1-(\log 256)^{-2})\frac{255}{1024}\approx 0.12>\frac{1}{10}$ and $\log((N/2)/(\sqrt N+1))/\log N\approx 0.364$ at $N=256$. The scope sentence at line 324 is C2's, with "as a family indexed by the scale $N$" added and an open question about a strongly mixing version, which claims nothing.

2. Made as asked. Former part 4 is now Remark 5.1 at line 347, labelled heuristic except for one proved single-scale statement, which is C2's sentence with the constants of Theorem 4, part 2. The bound $\sup_n|S_n(Y)|\le 2\sqrt{2N}$ follows from $0\le H(u)\le\log N$ at line 333 and from the block structure at line 339. The superdiffusive example is deleted, the sentence on $e^{3K/4}$ is C2's, "analogous to RO-3 and RO-8" replaces "matching", and line 312 now announces three proved obstructions followed by a heuristic remark.

3. Made as asked, line 113, with C2's text. The two martingale approximations are compared through $\|\mathbb E[S_m^+\mid\mathcal H_0]\|_2/\sqrt m$, and the bound $4\sigma_m\|\mathbb E[S_m^+\mid\mathcal H_0]\|_2/m$ on the $L^1$ distance of $\eta^{(m)}$ and $\widetilde\eta^{(m)}$ follows from $\|D_1^{(m)}-\widetilde D_1^{(m)}\|_2\le 2\|\mathbb E[S_m^+\mid\mathcal H_0]\|_2/\sqrt m$ and $\|D_1^{(m)}+\widetilde D_1^{(m)}\|_2\le 2\sigma_m/\sqrt m$. Equation (26) is obtained from Peligrad and Utev, Proposition 2.3, applied to $Y_i$, which I checked on p. 6 together with Proposition 2.5 on p. 8 and Section 2.4 on pp. 11 and 12. Proposition 2.3 is stated with the natural filtration of the sequence; the application is right, but one sentence is missing; see new issue 8.

4. Made as asked. Line 83 has C2's three sentences, lines 3 and 63 restrict strictness to stationary ergodic sequences with linear variance growth, the header at line 74 and Step 2 at line 113 say the same, and nothing claims a law satisfying (H2) whose increments satisfy (H1') but not (H1).

5. Made, partly differently. The Durieu attribution at line 91 is correct: on pp. 3 to 5 of `arXiv:0804.1848v1`, Theorem 1 and the counterexamples of Section 2 concern a general filtration with $T^{-1}\mathcal F_0\subset\mathcal F_0$, so offering only the natural-filtration example as new is accurate, and Durieu and Volný (2008) is cited and marked not checked. Arab and Oliveira, Theorem 15, and the proof of their Theorem 16 are cited for the central limit theorem and for the decoupling, as C2 asked; I did not reopen pp. 18 to 21. The four-line reduction and the three-line decoupling are no longer claimed as new. Four statements at line 91 go beyond what the checked sources say, and the novelty list keeps one item that C2 did not accept; see new issues 2 to 5.

6. Made as asked, lines 324 and 343. The bound for $\max_{1\le k\le N}(-S_k(Y))$ uses $\max_{1\le k\le N}(-S_k(Y))\ge -Y_0\ge-\sqrt 2/\log N$, and the bound for $\max_{0\le k\le N}(-S_k(Y))$ uses that this maximum is nonnegative. Both are correct.

7. Made as asked, line 335, with C2's sentence.

8. Made as asked, lines 329 and 345, with C2's statement and proof. I checked that $m\ge 1024$ gives $H\ge 4$, that $T=H^3\le m^{3/5}\le r_0m$, that $\kappa j^2/m\le\kappa m^{1/5}$ for $j\le T-1$, and that $H\ge m^{1/5}-1$; when $(1-\kappa)m^{1/5}-2<0$ the bound holds trivially because $j=0$ gives $0$.

9. Made as asked, line 329: $q>(1+\alpha)/(2\alpha)$, which matches $\alpha>(2q-1)^{-1}$ at line 169.

10. Made as asked. The titles at lines 316 and 325 are C2's. Both scope sentences say that the family is indexed by the scale and that the refuted inequalities are uniform over the class. Line 3 says "cannot be removed" and "the method of Theorem 2(3) cannot reach $\alpha\le 1/5$".

11. Made as asked, line 315, with "a function $\phi(N)=o(\sqrt N)$ and a constant $C$ that do not depend on the sequence".

12. Made as asked, lines 9 and 74: $b=\operatorname{ess\,sup}\omega_0$.

13. Made as asked. Line 97 uses $C'_1$ and $C'_2$, and line 99 cites Bingham, Goldie and Teugels, Theorem 1.2.1, marked not checked.

14. Made as asked, lines 93 and 125, with C2's sentences.

15. Made as asked. Line 125 cites the proof of Corollary 28 on p. 27, which I checked invokes Peligrad (1982), Lemma 3.7, and line 119 gives C2's self-contained bound $\|\max_{1\le k\le n}|S_k|\|_4\le 3\cdot\frac43\cdot 3^{1/4}\sqrt n$.

16. Made as asked, line 115. The operator acts on $\ell^\infty(\mathbb Z;L^2(\mathbb P))$, $\|I-\frac12A\|\le\frac12$, the inverse is $A^{-1}=\frac12\sum_{r\ge 0}Q^r$ with $Q:=\frac12\sum_m w_mB^{L_m}$, which uses only the past, and "up to $\mathbb P$-null sets" replaces "identically".

17. Made as asked, line 127, with C2's truncation sentence; dominated convergence applies because the product of the truncations is bounded by $|f(I_A)||g(I_B)|\in L^1(\mathbb P)$.

18. Made as asked, line 131. Billingsley is marked not checked, and the survey, p. 18, which I checked, says that uniform integrability of $\max_{1\le i\le n}S_i^2/n$ implies tightness, so the step stays within a checked source.

19. Made as asked, line 398.

20. Made as asked, lines 3 and 63.

21. Made as asked, line 347; $(2m+1)(m+1)=2m^2+3m+1$.

22. Made as asked, line 3.

## Verdicts

C1's claims.

1. Lemma 1.1, part 1. Accepted.

2. Lemma 1.1, part 2. Accepted.

3. Lemma 1.1, part 3. Accepted.

4. Theorem 2, part 1. Accepted.

5. Theorem 2, part 2. Accepted.

6. Theorem 2, part 3. Accepted after the listed repairs. The $L^2$ bullet, (HO14), is accepted as it stands; the $L^q$ bullet needs new issue 7, which widens the window at the smallest scale and changes no constant.

7. Theorem 3, part 1. Accepted after the listed repairs. The proof, including the new proof of the sign of $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]$, is correct, and new issue 1 corrects only a page locator.

8. Theorem 3, part 2. Accepted. It no longer depends on an unproved sign.

9. Theorem 3, part 3. Accepted after the listed repairs. As retitled, part 3 claims a list of necessary consequences and a sufficient condition, both proved; new issue 6 removes "unconditionally" from the header for this part.

10. Novelty of claims 1 to 9. Accepted for what lines 37, 171 and 240 claim as new, except that I did not search the literature for the cocycle-recovery proof of the sign, which line 240 claims as new.

11. Opening paragraphs, Section 7 and Section 8. Accepted after the listed repairs: new issue 6 on line 3.

C2's claims.

1. Theorem 1, part 1. Accepted.

2. Theorem 1, part 1, comparison of hypotheses. Accepted after the listed repairs: new issue 8 adds one sentence to Step 2.

3. Theorem 1, part 2. Accepted.

4. Theorem 1, part 3. Accepted. The mathematics is correct; the attributions fall under claim 10.

5. Section 2 claims on (H1'), (M-mix) and (NA). Accepted.

6. Theorem 4, part 1. Accepted.

7. Theorem 4, part 2. Accepted in its new form for stationary ergodic sequences with $|Y_j|\le 1$; ergodicity and every listed property hold.

8. Theorem 4, part 3. Accepted.

9. Former Theorem 4, part 4. Accepted as relabelled: it is now Remark 5.1, heuristic except for one single-scale statement, which is proved.

10. Novelty. Accepted after the listed repairs: new issues 2 to 5 correct the attributions at line 91 and drop one novelty claim. No proof depends on them.

11. Opening paragraphs, Section 7 and Section 8. Accepted.

## New issues

1. Minor. Line 240, and `N/sources.md`, line 25. The locator "Section 1.8, p. 15" of `arXiv:2104.08210v4` is wrong. Section 1.8, "General convergence to the Airy sheet", begins on p. 16. Page 15 is in Section 1.7, "The scaling limit of melons and the Airy sheet", which contains the sentence that $\mathcal A(x)+x^2$ is stationary in $x$, used for the stationarity of $\mathcal A_2$ at line 286. Repair: replace "Section 1.8, p. 15" by "Section 1.7, p. 15" at line 240, and "Section 1.8 (p. 15)" by "Section 1.7 (p. 15)" in `N/sources.md`, line 25.

2. Minor. Line 91, the clause on the inclusion of negatively associated sequences among $L$-weakly dependent ones. On p. 4 of `arXiv:1702.01092v1`, the paragraph after Definition 1 derives the inclusion from the $\kappa$ and $\zeta$ coefficients of Dedecker et al., its reference [4], and does not mention Newman. Page 1 names "Newman's inequality for characteristic functions of associated variables" without a reference, and Newman (1984) appears as reference [13] only in Section 5, p. 16, for the central limit theorem and the characteristic-function inequality for associated variables. So "descending from Newman (1984)" and "cited for characteristic-function decoupling on p. 1" go beyond the checked source. Repair: replace the text from "descending from Newman (1984)" through "on p. 1 of `arXiv:1702.01092v1` and" by "where it is derived from the $\kappa$ and $\zeta$ coefficients of Dedecker et al.; Newman (1984), IMS Lecture Notes–Monograph Series 5, pp. 127 to 140, not checked directly, is cited in `arXiv:1702.01092v1`, Section 5, p. 16, for the characteristic-function inequality and the central limit theorem for associated variables, and is cited".

3. Minor. Line 91, "for the central limit theorem for strictly stationary negatively associated sequences with finite variance in Zhang, `arXiv:math/0610511v1`, Section 1, p. 2". On p. 2 Zhang cites "Newman (1984) for the central limit theorem" with no conditions; the words "strictly stationary" and "finite variance" belong to Theorem A on the same page, the law of the iterated logarithm of Shao and Su. Repair: replace that phrase by "for the central limit theorem for negatively associated sequences in Zhang, `arXiv:math/0610511v1`, Section 1, p. 2".

4. Minor. Line 91, the sentence on Su, Zhao and Wang. Zhang cites this paper on p. 2 and p. 4 only for a moment inequality. The attribution of the weak invariance principle rests on the title of Zhang's reference [12], "The moment inequalities and weak convergence for negatively associated sequences", and on the abstract C2 found by search; neither states the theorem. No proof in the report uses it. Repair: replace "is attributed to Su, Zhao, and Wang (1997), Science in China Ser. A 40, pp. 172 to 182, not checked directly, cited for moment inequalities in Zhang, `arXiv:math/0610511v1`, p. 2" by "appears to be due to Su, Zhao, and Wang (1997), Science in China Ser. A 40, pp. 172 to 182, whose title, as listed in the references of `arXiv:math/0610511v1`, announces weak convergence for negatively associated sequences; we did not check its statement, and Zhang cites it on pp. 2 and 4 only for a moment inequality".

5. Minor. Line 91, last sentence. The novelty list still contains "the truncation proof of uniform integrability of $\{M_n^2/n\}$ from Zhang's bounds". C2's verdict 10 found that in part 3 only the lower bound on $\sigma_B$ from (H2) is new; the truncation is a standard step, and the report gives no reason to think it new. Repair: delete "the truncation proof of uniform integrability of $\{M_n^2/n\}$ from Zhang's bounds," from the list; if wanted, add after the list "The truncation argument for uniform integrability is included for completeness."

6. Minor. Line 222, and line 3. The header "Proved unconditionally in parts 1, 2, and 3" attaches "unconditionally" to part 3, which consists of two implications; C1's issue 2 removed the word from the necessity bullet for this reason. Line 3 says "Third, proved unconditionally in Theorem 3". Repair: at line 222 write "Theorem 3. Proved. Parts 1 and 2 are unconditional; part 3 consists of two implications, each proved." At line 3 replace "proved unconditionally in Theorem 3" by "proved in Theorem 3, unconditionally in parts 1 and 2".

7. Minor, present before the repairs and not raised by C1. Lines 169 and 216. In the $L^q$ bullet of Theorem 2, part 3, the proof sets $L_0:=\lfloor c'_4m^\alpha\rfloor$ and applies (HO4), whose sum includes the scale $j=0$, that is $\|S_{L_0}\|_q$. When $c'_4m^\alpha$ is not an integer, $L_0<c'_4m^\alpha$, so this scale is outside the window $c'_4m^\alpha\le n\le 2m$ on which the contradiction hypothesis bounds $\|S_n\|_q$, and the bound $\|\widetilde Y_L\|_q\le\widetilde B_\varepsilon L^{\theta_q}$ is not justified at that scale. The $L^2$ bullet does not have this gap, because line 206 checks $c_4m^\alpha\le L_0$. Repair: at line 169 replace $\max_{c'_4m_r^\alpha\le n\le 2m_r}$ by $\max_{\frac12c'_4m_r^\alpha\le n\le 2m_r}$; at line 216 replace $\max_{c'_4m^\alpha\le n\le 2m}$ by $\max_{\frac12c'_4m^\alpha\le n\le 2m}$ and add after the definition of $L_0$ "since $c'_4m^\alpha\ge 1$ for large $m$, we have $L_0\ge\frac12c'_4m^\alpha$, so every scale $2^jL_0$ with $0\le j\le d$ lies in $[\frac12c'_4m^\alpha,2m]$". No constant changes, because $\mu L_0\le\mu c'_4m^\alpha$ still holds.

8. Minor. Line 113, the application of Peligrad and Utev, Proposition 2.3, to $Y_i:=\mathbb E[X_i^{(m)}\mid\mathcal H_{(i-1)m}]$. Proposition 2.3, p. 6, is stated with $\Delta_r$ built from $\mathcal F_0$, the $\sigma$-algebra generated by the variables of the sequence with indices at most $0$, defined on p. 3. The application with the larger filtration $(\mathcal H_{im})$ is right, but the text does not say why. Repair: after "adapted to $(\mathcal H_{im})_{i\in\mathbb Z}$" add "; since $\sigma(Y_l:l\le 0)\subset\mathcal H_0$ and conditional expectation onto a smaller $\sigma$-algebra does not increase $L^2$ norms, the quantity $\Delta_r$ of Proposition 2.3, computed with the natural filtration of $(Y_i)$, is at most the same quantity computed with $\mathcal H_0$, and".

9. Minor, present before the repairs. Line 129. There $C_2$ is the constant of Zhang's maximal inequality at $p=2$, while $C_2<54$ is the explicit constant at lines 99 and 194, and $C_4(A)$ is a third use of the letter. This is the kind of collision C1's issue 3 asked to remove. Repair: at line 129 rename $C_4(A)$ to $C_{\mathrm{NA},4}(A)$ and $C_2$ to $C_{\mathrm{NA},2}$.

## What remains open or unchecked

I did not search the literature for an earlier proof that $\mathbb E[\sup_y(\mathcal A_2(y)-y^2)]<0$ by a comparison with the stationary model, so the novelty claim for that proof at line 240 is unchecked; the proof itself is correct.

I did not reopen pages that C1 or C2 checked and that the repairs did not change: Johansson, `arXiv:math/0206208v2`; Emrah, Janjigian and Seppäläinen, `arXiv:2004.04285v1`; Arab and Oliveira, pp. 18 to 21; Zhang, pp. 5 and 6; Merlevède, Peligrad and Utev, pp. 11, 12, 25 and 26; and the background report `N/brownian-limit/REPORT.md`.

Newman (1984), Su, Zhao and Wang (1997), Durieu and Volný (2008), Billingsley (1968), Bingham, Goldie and Teugels (1987), Peligrad (1982) and Garsia (1965) are not in `N/sources/`, and I did not read them. Of these, only Billingsley, Theorem 8.4, Bingham, Goldie and Teugels, Theorem 1.2.1, and Peligrad, Lemma 3.7, enter proofs. The first and the third are restated in pages of the survey that I checked, pp. 18 and 27, and the second is the standard uniform convergence theorem for slowly varying functions.

I did not check the numbers in Section 6 beyond the wording at lines 373 and 377 to 380.

Referee report complete.
