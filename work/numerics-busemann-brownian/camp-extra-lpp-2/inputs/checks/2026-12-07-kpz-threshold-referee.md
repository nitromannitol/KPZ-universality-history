# Referee report K3: the lemma and the conditional one-point statement of `kpz_threshold_numerics.md`, and the statements labeled proved in `astra_plan_kpz_threshold.md`

## What was checked

Commit `3bfbca1` (2026-12-05). Every file below was read with `git show 3bfbca1:<path>`. Write `N` for `work/numerics-busemann-brownian`.

- `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` (RO-1 to RO-16) at the repository root.
- `N/kpz_threshold_numerics.md`, 345 lines. The lemma is at lines 135 to 141, its consequences at lines 143 to 147, and its summary at line 28. Section 5 is at lines 168 to 253; the conditional statement for the diagonal marginal is at lines 242 to 253, and its limit is restated at line 302. The model conventions are at lines 9 to 10 and 44 to 62, and the Pareto(5) formula is at line 115.
- `N/astra_plan_kpz_threshold.md`, 134 lines, Sections A and B, lines 3 to 88. The statements labeled proved are at lines 7, 11 to 19, 21, 37 to 41, 51, 55 to 59, 61, 62 to 66, 68 to 72, 74, 75, 81 to 86 and 88. I also checked the conditional arithmetic of the heuristic target at line 77.
- `N/astra_plan_check.md`, read only after my verdicts were formed. It led me to one further locator, Remark 1.4 of Lee and Yin, which I then read in the source.

Sources opened, with versions. Those marked (S) are in `N/neon-open-questions/sources/` in the working tree; those marked (D) were downloaded to `~/.cache/lpp-referee-sources/`.

- Georgiou, Rassoul-Agha and Seppäläinen, arXiv:1510.00859v2 (S, `cocycles`): assumption (2.1), Theorems 3.3, 3.4 and 3.5, (3.12), (3.13), and the paragraph before Theorem 3.5.
- Martin, arXiv:math/0301055v4, Ann. Probab. 32 (2004) (S, `martin_shape`): the path convention after (2.1), definition (2.3), Lemma 3.5 (i) to (iii).
- Lee and Yin, arXiv:1206.2251v2 (D): Definition 1.1, Theorem 1.2, (1.4) to (1.6), Remarks 1.3 and 1.4, and the two key observations after Remark 1.3.
- Dumaz and Virág, arXiv:1102.4818v1 (S): Theorem 1.
- Hambly and Martin, arXiv:math/0604189v1 (D): introduction and Section 2.1.
- Berger and Torri, arXiv:1802.03355v2 (D): abstract.
- Ganguly, Ginsburg and Nam, arXiv:2411.08018v1 and v3 (D): Section 1, (1.3) and the paragraph after it.
- Janjigian, Rassoul-Agha and Seppäläinen, arXiv:2611.33433v1, dated 24 Nov 2026 (S, `shape`): Sections 1.4, 1.7, 2.1 to 2.3, assumptions (A1) to (A3), Theorems 2.1 and 2.2.
- Busani, Seppäläinen and Sorensen, arXiv:2310.09284v3 (D) and v4 (S): Theorem 2.3 and its assumption (1).
- Gueudré, Le Doussal, Bouchaud and Rosso, arXiv:1411.1242v1 (S): equations (6) and (7) located, not reread.

Two web searches for earlier rigorous versions of the obstructions in Section B returned none. No numerics were run.

Conventions. As in the plan, $L(x,y)$ is the maximal weight of an up-right path from $x$ to $y$ with both endpoint weights included, $T_n:=L(0,(n,n))$, and $g:=\lim_nT_n/n$. The note itself uses $T_n=L((1,1),(n,n))$ at line 10, which is the plan's $T_{n-1}$; the difference $g$ is of order one and does not affect any statement below.

## Verdicts

### Claim 1. The lemma $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$ (note, lines 135 to 141)

Accepted, with the minor repairs of issues 6 and 7.

Every step is correct. With $t>0$, $\mathbb E(w-t)_+=\int_t^\infty\bar F$ by Tonelli. Since $m\ge0$ and $\kappa>0$, $c_n>0$, $c_n\uparrow\infty$, $c_{n+1}/c_n\to1$ and $n^{4/3}=((c_n-m)/\kappa)^4\sim c_n^4/\kappa^4$. The upper bound $t^4\int_t^\infty\bar F\le\frac14\sup_{s\ge t}s^5\bar F(s)$ and the lower bound $t^4\int_t^\infty\bar F\ge t^4\int_t^{2t}\bar F\ge t^5\bar F(2t)$ are right. For the converse, every $s\ge2c_1$ has an index $n=n(s)$ with $c_n\le s/2<c_{n+1}$, $n(s)\to\infty$ as $s\to\infty$, and $s^5\bar F(s)\le(2c_{n+1})^5\bar F(2c_n)\le2^5(c_{n+1}/c_n)^5c_n^4\int_{c_n}^\infty\bar F$. The proof uses only that $\bar F$ is nonincreasing and that $m$ is a fixed real number, so it also covers the ptail laws, whose caps are those of plog0 (line 55).

Known: this is the standard equivalence, for a nonincreasing tail, between $t^{p-1}\int_t^\infty\bar F\to0$ and $t^p\bar F(t)\to0$ at $p=5$. The note claims no novelty, rightly. I know no specific locator and none is needed. The label "Proved (elementary)" is right.

Side checks. The consequences at lines 143 to 147 are correct as stated: each direction is conditional on a bound on $C_n$ that is only numerical, as the text says. The Pareto(5) formula at line 115 is right: $m=5/4$, standard deviation $(5/48)^{1/2}$, $m/(2s)=1.936$, $\Pi_n=\frac14(2s+mn^{-1/3})^{-4}$, with limit $1.44$ as at line 323.

### Claim 2. The conditional one-point statement of Section 5 (note, lines 242 to 253)

Accepted after the repairs of issues 1 to 5; issue 1 is major. With the hypothesis written exactly as (KT1) below, the derivation is correct, and (KT1) is the input this method lacks for the diagonal marginal. But the text does not say how strong (KT1) is: under one natural reading of "their shape centering" the conclusion does not follow, and under the intended reading (KT1) contains a quadratic shape bound at the diagonal (the observation below).

The hypothesis, made exact. The text states it in words at lines 245 to 247. Read with the centering of the plan at line 75, it is:

(KT1) There are $K<\infty$, $p_0>0$, $v_0>0$ and $n_0$ such that for every $n\ge n_0$ there is a deterministic set $D_n$ of at least $v_0n^{5/3}$ sites $v=(i,j)$ with $n/3\le i,j\le2n/3$ and $|i-j|\le n^{2/3}$, and for every $v\in D_n$,
$$\mathbb P\big(L(0,v-e_1)+L(v+e_1,(n,n))\ge(n-1)g-Kn^{1/3}\big)\ge p_0 .$$

The derivation, checked step by step. Assume that the weights are i.i.d. with $g<\infty$, that (KT1) holds, and that $\delta:=\limsup_{s\to\infty}s^5\bar F(s)>0$.

1. The concatenation $0\to v-e_1\to v\to v+e_1\to(n,n)$ is an up-right path, so $G_v\ge L(0,v-e_1)+L(v+e_1,(n,n))$, where $G_v$ is the best weight through $v$ with $\omega_v$ omitted. Hence the hypothesis of the plan's through-site bound (lines 68 to 72, verified in entry 3.9) holds with $m_n=ng$ and $b_n=Kn^{1/3}+g$.
2. Take $s_k\to\infty$ with $s_k^5\bar F(s_k)\ge\delta/2$ and, for fixed $a>0$, $n_k:=\lfloor(s_k/a)^3\rfloor$. Then $an_k^{1/3}\le s_k<a(n_k+1)^{1/3}$, and for $n_k\ge2$, $\lambda:=|D_{n_k}|\bar F(s_k)\ge v_0\delta a^{-5}/4$.
3. The through-site bound with $u=s_k$ gives $\mathbb P(T_{n_k}>n_kg+(a-K)n_k^{1/3}-g)\ge p_0^2\min(\lambda,1)/2\ge c\,a^{-5}$ for every $a\ge a_0:=(v_0\delta/4)^{1/5}$, with $c:=p_0^2v_0\delta/8$. The constant $c$ does not depend on $a$, and $-g$ is absorbed by replacing $K$ with $K+1$ once $n_k^{1/3}\ge g$.
4. If $(T_n-ng)/n^{1/3}$ converged in law to some $X$, the portmanteau theorem with the closed set $[a-K-1,\infty)$ would give $\mathbb P(X\ge a-K-1)\ge c\,a^{-5}$ for every $a\ge a_0$. For $X=\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ with $\mu\in\mathbb R$ and $\sigma>0$, [Dumaz and Virág, Theorem 1, $\beta=2$] gives $\mathbb P(X\ge y)=\exp(-\frac43((y-\mu)/\sigma)^{3/2}(1+o(1)))$ as $y\to\infty$, a contradiction for large $a$.

So the statement at lines 249 to 250 is proved conditional on (KT1), with the quantifiers of issue 2. Since $\mathbb ET_n\le ng+\mathbb E|\omega_0|$, see the observation below, the same conclusion holds with the centering $\mathbb ET_n$.

Is (KT1) what the text says is missing? Yes, as far as this method goes. Profile convergence supplies (KT1): this is the plan's argument at line 75, verified in entry 3.11, with $D_n$ the middle-third sites with $i+j$ odd. The statement at lines 247 to 248 that one-point convergence alone does not supply it is a statement about the method, not a theorem (issue 4). The text presents (KT1) as a lower bound on two legs. It is more than that, because it also forces quadratic contact of the shape function at the diagonal:

**Observation (proved).** Let the weights be i.i.d. with $\mathbb E|\omega_0|<\infty$ and $g<\infty$, and assume (KT1). Assume also that the legs have upper fluctuations of order $n^{1/3}$. That is, there are $M<\infty$ and $n_1$ such that for every $n\ge n_1$, every $v\in D_n$ and both legs $(x,y)\in\{(0,v-e_1),(v+e_1,(n,n))\}$, $\mathbb P(L(x,y)-\mathbb EL(x,y)\ge Mn^{1/3})\le p_0/4$. Write $g(\cdot)$ for the shape function, so that $g=g(1,1)$. Then there are $C<\infty$ and $y_0>0$ such that $g(1,1)-g(1+y,1-y)\le Cy^2$ for every $|y|\le y_0$.

*Proof.* Martin's definition (2.3) at $n=1$ gives $\mathbb ET^{\mathrm M}(z)\le g(z)$ for $z\in\mathbb Z^2_{\ge0}$, where $T^{\mathrm M}$ omits the final site. Hence $\mathbb EL(0,z)\le g(z)+\mathbb E|\omega_0|$. Fix $v\in D_n$, let $z_1:=v-e_1$ and $z_2:=(n,n)-v-e_1$, and let $m_k:=|z_k|_1/2$, so $m_1+m_2=n-1$. With probability at least $p_0/2$ the event of (KT1) holds and neither leg deviates upward by $Mn^{1/3}$. On that event, $(n-1)g-Kn^{1/3}\le g(z_1)+g(z_2)+2\mathbb E|\omega_0|+2Mn^{1/3}$, and this inequality between deterministic numbers therefore holds. Concavity, symmetry and homogeneity give $g(z_k)\le m_kg$, hence $m_1g-g(z_1)\le C_1n^{1/3}$ with $C_1:=K+2M+1$ for large $n$. At most $(2cn^{2/3}+1)(n/3+1)$ middle-third sites have $|i-j|\le cn^{2/3}$. With $c:=v_0/2$ this is less than $v_0n^{5/3}$ for large $n$, so $D_n$ contains a site with $|i-j|>cn^{2/3}$. For it write $z_1=m_1(1+x,1-x)$; then $\frac c2n^{-1/3}\le|x|\le2n^{-1/3}$ and $g(1,1)-g(1+x,1-x)\le C_1n^{1/3}/m_1\le4C_1n^{-2/3}$ for large $n$. The function $y\mapsto g(1+y,1-y)$ is concave and even on $[-1,1]$, so it is nonincreasing in $|y|$. Given small $y>0$, the choice $n=\lfloor(c/(2y))^3\rfloor$ gives $y\le|x|\le8y/c$, hence $g(1,1)-g(1+y,1-y)\le4C_1n^{-2/3}\le2^{10}C_1c^{-2}y^2$. $\square$

So, unless the legs' upper fluctuations exceed the scale $n^{1/3}$, the conditional statement rests on a quadratic shape modulus at the diagonal. That is a polynomial shape-modulus statement of the kind `AGENTS.md` lists as a main target, and it is open for every law in the note. The text should say so where it describes the gap (issue 4). This does not change the verdict on the implication.

### Claim 3. The statements labeled proved in `astra_plan_kpz_threshold.md`

#### 3.1. Supercritical Bernoulli weights (line 7). Accepted, with minor repairs (issue 10).

For $\{0,1\}$-valued weights with $\mathbb P(\omega=1)=p\in(p_c,1)$, assumption (2.1) of [GRS, arXiv:1510.00859v2] holds with $c=0$. [GRS, Theorem 3.3] gives $g_{pp}(\xi)=1$ on the segment between $(1-\beta_p,\beta_p)$ and $(\beta_p,1-\beta_p)$, with $\beta_p\in(1/2,1)$ by the paragraph before that theorem. So the diagonal is interior to the percolation cone and $g=g_{pp}(1,1)=2$. Since $T_n\le2n+1$, $(T_n-2n)/n^{1/3}\le n^{-1/3}$, and every weak limit is carried by $(-\infty,0]$. This excludes $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ for every $\mu$ and every $\sigma>0$, but only for the centering $ng$. [GRS, Theorem 3.4] gives $\mathbb EB(x,x+e_1)=1$, and [GRS, Theorem 3.5, (3.13)] gives $B(0,ke_1)-k=\psi\circ T_{ke_1}-\psi$. Here $\psi$ has an exponential moment by the paragraph before Theorem 3.5, so $\operatorname{Var}B(0,ke_1)\le4\mathbb E\psi^2$ for every $k$, and $k^{-1/2}(B(0,\lfloor kt\rfloor e_1)-\lfloor kt\rfloor)\to0$. This contradicts the conjecture's requirement $\sigma>0$. Known: yes, the Busemann formula is [GRS, Theorem 3.5], and GRS observe in their introduction that the centered Busemann function in the percolation cone is a gradient. The label "Proved" is right for a cited result plus a two-line deduction.

#### 3.2. Ordering of the three upper-tail conditions (lines 11 to 19). Accepted.

$s^5\mathbf 1\{\omega>s\}\le(\omega^+)^5\mathbf 1\{\omega>s\}$ and dominated convergence give the last implication. For $\bar F(s)\sim cs^{-5}(\log s)^{-\gamma}$, $\int^\infty5s^4\bar F(s)\,ds<\infty$ exactly when $\gamma>1$, $s^5\bar F(s)\to0$ exactly when $\gamma>0$, and $\int^\infty s^{4+\eta}\bar F(s)\,ds=\infty$ for every $\eta>0$ and every $\gamma$. A regularly varying tail of index $-\alpha$ with $\alpha>5$ has every moment of order below $\alpha$. So the implications are strict, with witnesses $\gamma>1$ and $0<\gamma\le1$. Known: textbook. The label is right.

#### 3.3. Lee and Yin (line 21). The cited statement is accepted; the label is wrong (issue 9).

[Lee and Yin, Theorem 1.2] with $k=1$ is exactly the stated equivalence for the top eigenvalue, under Definition 1.1: off-diagonal entries centered with unit variance, diagonal entries centered with finite variance, and in the Hermitian case also $\mathbb E(x_{12})^2=0$. The necessity part adds $\limsup_N\mathbb P(\lambda_N\ge3)>0$, (1.6). By [Lee and Yin, Remark 1.4] the proof is written only for the real symmetric case with $k=1$, and the general case "can be proved analogously". Duke Math. J. 163 (2014) 117 to 173 matches my recollection; I did not check it against the journal. "The Wigner analogy is accurate" is a heuristic comparison, not a proved statement.

#### 3.4. Exceedances in a deterministic tube (lines 37 to 41). Accepted.

The count is binomial, the formula for at least one exceedance is exact, and $\lambda_n(a)\sim vca^{-\alpha}n^{(5-\alpha)/3}$. The $q$-quantile $x_q$ of the tube maximum satisfies $\bar F(x_q)\sim\log(1/q)/N_n$, so $x_q\sim(cvn^{5/3}/\log(1/q))^{1/\alpha}$ and $x_q/n^{1/3}\asymp n^{(5-\alpha)/(3\alpha)}$. That is $n^{-1/18}$ at $\alpha=6$, and halving it takes a factor $2^{18}=262144$ in $n$. At $\alpha=6$ the probability of an exceedance at $an^{1/3}$ is of order $n^{-1/3}$. Known: elementary extreme-value computation. The label is right. Line 41 addresses the reader in the second person ("Your $n^{-1/18}$"); minor (issue 16).

#### 3.5. Adjacent regimes (line 51). Accepted as a literature statement, with minor corrections (issue 16).

[Hambly and Martin, Section 2.1] assume a regularly varying tail of index $\alpha\in(0,2)$, with $F$ continuous and $F(0)=0$ "merely for convenience"; their Section 6 also treats the slowly varying case $\alpha=0$. [Berger and Torri, abstract] treat weak coupling, $\beta_n\to0$, with $\alpha\in(0,2)$; the arXiv version is from 2018, and I did not check the 2019 journal year. [Ganguly, Ginsburg and Nam, v1, Section 1, after (1.3)] say that a rigorous analysis of any LPP model in the regime $\alpha>5$ "remains wide open". All three are correctly described.

#### 3.6. Whole-square rare event (lines 55 to 59). Accepted.

For standard Pareto weights, $\int_0^\infty\bar F^{1/2}=1+2/(\alpha-2)<\infty$ when $\alpha>2$. [Martin, Lemma 3.5(i), (3.7)] gives $\mathbb ET^{\mathrm M}(z)\le c\|z\|\int_0^\infty\bar F^{1/2}$ for the passage time without the final site, so $\mathbb ET_n\le2cn\int\bar F^{1/2}+\mathbb E\omega\le C_\alpha n$ for $n\ge1$. [Martin, Lemma 3.5(iii), (3.9)] gives $g\le C_\alpha$. Every site of $[0,n]^2$ lies on an admissible path and the weights are nonnegative, so one weight above $2C_\alpha n$ forces $T_n-m_n>C_\alpha n$ for both centerings. With $q:=(2C_\alpha n)^{-\alpha}$ and at least $n^2$ sites, the probability is at least $1-e^{-n^2q}\ge\frac12n^2q=c_\alpha n^{2-\alpha}$ once $n^2q\le1$. Hence $\mathbb E[(T_n-m_n)_+^r]\ge C_\alpha^rc_\alpha n^{r+2-\alpha}$; the restriction $r<\alpha$ only keeps the left side finite. Known: a single-large-weight argument of folklore type; I found no locator. The label is right.

#### 3.7. $\operatorname{Var}T_n\ge c_\alpha n^{4-\alpha}$ for $2<\alpha<10/3$ (line 61). Accepted.

Take $r=2$ and $m_n=\mathbb ET_n$, and use $\operatorname{Var}T_n\ge\mathbb E[(T_n-\mathbb ET_n)_+^2]$; then $4-\alpha>2/3$ exactly when $\alpha<10/3$. The label is right. Scope: the mechanism is one site of weight of order $n$, and the law is outside the two testbeds of `AGENTS.md`, so this is not a main target there.

#### 3.8. Fifth fluctuation moment at $\alpha=21/4$ (lines 62 to 66). Accepted, with one wording repair (issue 11).

With $r=5$, $n^{5+2-21/4}/n^{5/3}=n^{1/12}$, and Pareto($21/4$) has every moment of order below $21/4$. The same holds for every $\alpha\in(5,16/3)$. "Smooth Pareto density" is inaccurate: the standard Pareto density jumps at $s=1$. Smoothness plays no role. Known: folklore type; no locator found. The label is right.

#### 3.9. Forcing a path through one site (lines 68 to 72). Accepted.

$G_v$ is a function of $(\omega_w)_{w\ne v}$, so it is independent of $\omega_v$. Let $X:=\sum_{v\in D}\mathbf 1\{G_v\ge m_n-b_n,\ \omega_v>u\}$. Then $\mathbb EX\ge p_0\lambda$. Since $X\le Y:=\sum_{v\in D}\mathbf 1\{\omega_v>u\}\sim\mathrm{Bin}(N,\bar F(u))$, $\mathbb EX^2\le\mathbb EY^2\le\lambda+\lambda^2$. On $\{X\ge1\}$, $T_n\ge G_v+\omega_v>m_n-b_n+u$. The Cauchy–Schwarz (Paley–Zygmund) inequality gives the display. No assumption on the joint law of the $G_v$, or on the sign of the weights, is used. Known: the second-moment method; this form has no locator I know. The label is right.

#### 3.10. One-point non-tightness for $r<1/(\alpha-1)$ (line 74). Accepted, with minor repairs (issue 12).

Suppose $\alpha>2$, which is needed for $g<\infty$. For $v=(i,j)$ with $n/3\le i,j\le2n/3$ and $|i-j|\le n^r$, let $k:=\min(i,j)$ and $k':=\max(i,j)$. The path from $0$ to $(k-1,k-1)$, then to $v$, then to $(k'+1,k'+1)$, then to $(n,n)$ is up-right, and the connectors have nonnegative weight. So $G_v\ge T_{k-1}+T'_{n-k'-1}$, where the two squares use disjoint sites and are independent. Tightness gives $K_0$ with $\mathbb P(T_m\ge mg-K_0m^r)\ge3/4$ for every $m$. So $\mathbb P(G_v\ge ng-Cn^r)\ge9/16$, with $C:=3g+2K_0$, using $(n-2-|i-j|)g\ge ng-(2+n^r)g$ and $2\le2n^r$. With $N\asymp n^{1+r}$ and $u=(A+C)n^r$, $\lambda\asymp(A+C)^{-\alpha}n^{1+r-\alpha r}\to\infty$ exactly when $r<1/(\alpha-1)$. Then $\liminf_n\mathbb P(T_n-ng>An^r)\ge(9/16)^2$ for every $A$, contradicting tightness. At $r=1/3$ the condition reads $\alpha<4$. Known: no locator found. The label is right.

#### 3.11. Airy profile convergence forces $s^5\bar F(s)\to0$ (line 75). Accepted, with minor repairs (issue 13).

The profile hypothesis is the second row of the table at line 28: $(L(0,(n+j,n-j))-ng)/(an^{1/3})$ converges to $\mathcal A_2(u)-u^2$ in law, locally uniformly in $u$, with $j=\lfloor bn^{2/3}u\rfloor$. For $v=(i,j)$ in the middle third with $|i-j|\le n^{2/3}$ and $i+j$ odd, the leg to $v-e_1=(m_1+h_1,m_1-h_1)$ has integer $m_1=(i+j-1)/2\in[n/3-1,2n/3]$ and $|h_1|\le n^{2/3}/2+1$. So its rescaled offset stays in a fixed compact set for large $n$, and the second leg is the same by translation. The two tangent centerings sum to $(n-1)g$. The legs use the columns $[0,i-1]$ and $[i+1,n]$, so they are independent. By the continuous mapping theorem the infimum of the limit profile over a compact set is an almost surely finite random variable. So for every $\varepsilon>0$ there are $K_\varepsilon$ and $M_\varepsilon$ such that for every $m\ge M_\varepsilon$ the infimum over the compact set of the prelimit profile at size $m$ is at least $-K_\varepsilon$ with probability at least $1-\varepsilon$. This is (KT1) with $p_0=(1-\varepsilon)^2$ and $N\asymp n^{5/3}$. Claim 2 then gives a lower bound $c\,a^{-5}$ along $n_k(a)$, while the $u=0$ marginal of the putative limit is a scaled $\mathrm{TW}_{\mathrm{GUE}}$, whose right tail [Dumaz and Virág, Theorem 1] is faster than every power. Known: no locator found; it parallels the necessity half of [Lee and Yin, Theorem 1.2]. The label is right. The plan correctly says that the diagonal marginal alone is not covered.

#### 3.12. Clipping under localization (lines 81 to 86). Accepted, with minor repairs (issue 14).

Clipping only lowers weights, so $T_n^{\le t}\le T_n$. If $\Gamma_n\subset D_{n,A}$ and no site of $D_{n,A}$ exceeds $t$, then $\Gamma_n$ keeps its weight, so $T_n^{\le t}\ge T_n$. The union bound gives the display. For a tail regularly varying with index $-\alpha$, $\alpha>5$, and $5/(3\alpha)<\beta<1/3$, Potter's bound gives $|D_{n,A}|\bar F(n^\beta)\le4An^{5/3-\beta(\alpha-\eta)}\to0$ for small $\eta>0$. Under $s^5\bar F(s)\to0$, let $\varphi(s):=\sup_{s'\ge s}s'^5\bar F(s')$ and $\varepsilon_n:=\max(\varphi(n^{1/6})^{1/10},n^{-1/6})$. Then $\varepsilon_n\downarrow0$, $\varepsilon_nn^{1/3}\ge n^{1/6}$, and $|D_{n,A}|\bar F(\varepsilon_nn^{1/3})\le4A\varphi(n^{1/6})\varepsilon_n^{-5}\le4A\varphi(n^{1/6})^{1/2}\to0$. The hypothesis used is $\lim_{A\to\infty}\sup_n\mathbb P(W_n>An^{2/3})=0$ for a measurably chosen geodesic. The whole-square version needs $(n+1)^2\bar F(t_n)\to0$ with $t_n=o(n^{1/3})$, which forces the index six. Known: elementary; it is the LPP analogue of the cutoff observation in the introduction of [Lee and Yin, observation 1 after Remark 1.3]. The label "Proved conditional on localization" is right.

#### 3.13. "Proved and repository status" (line 88). Citations accepted; the label is mixed (issue 15).

[JRS, arXiv:2611.33433v1, Theorem 2.1] states differentiability of $g$ on the open quadrant under (A1) $\mu$ not a point mass, (A2) $\mathbb E[(\omega_0^-)^{p_1}]<\infty$ for some $p_1>1$, and (A3) $\mathbb E[(\omega_0^+)^{p_2}]<\infty$ for some $p_2>4$. That matches the plan, except that (A1) is omitted. It is a preprint of 24 Nov 2026 whose Lean formalization (its Section 1.7) I did not check. The Hoeffding statement is correct: for independent coordinates the variables $U_v:=\mathbb E[Y\mid\omega_v]-\mathbb EY$ are pairwise orthogonal with $\mathbb E[(Y-\mathbb EY)U_v]=\mathbb EU_v^2$, so $\operatorname{Var}Y\ge\sum_v\operatorname{Var}\mathbb E[Y\mid\omega_v]$. [BSS, v3 and v4, Theorem 2.3] lists marginal convergence to Brownian motion as its assumption (1), as the plan says. Three sentences in the paragraph are unlabeled heuristics, not proved statements: that a coalescence volume alone does not give the signed estimate, that the Cantor controls explain the gap, and that the corridor and cylinder controls rule out replacing localization. RO-6 and RO-7 refute one specific abstract inequality, $\operatorname{Var}F\le CE^{1-\theta}H^\theta$ under stated structural hypotheses, not every replacement of localization. The registry sentence is a dated status statement, which I did not check because I may not open `RESULTS.md`.

#### Side check: the heuristic target (line 77)

Correct as a conditional statement. $\mathbb ET_n\le ng+\mathbb E\omega$ holds, see the observation in Claim 2. With $u\asymp n^{5/(3\alpha)}$, $\lambda$ is of order one, and $u\gg n^{1/3}$ exactly when $\alpha<5$. So the through-site lower bound would give $\operatorname{Var}T_n\ge cn^{10/(3\alpha)}=cn^{20/27}$ at $\alpha=4.5$. It could be labeled "conditional on the through-site lower bound" rather than "heuristic".

## Issues

1. **Major.** Note, lines 245 to 247. The hypothesis of the conditional statement is given in words, and "together reach their shape centering minus $Kn^{1/3}$" has two readings. If the centering is $g(v-e_1)+g((n,n)-v-e_1)$, the argument also needs $g(1,1)-g(1+x,1-x)\le Cx^2$ near $x=0$, which is unproved, and the conclusion does not follow. Repair: replace the sentence "For $N\asymp n^{5/3}$ middle-third sites ... with probability at least a fixed $p_0>0$." by the display (KT1) of Claim 2 above, with an unused equation tag. Add after it: "The centering is $(n-1)g$, the sum of the two diagonal centerings, not the shape function at the endpoints of the legs."
2. **Minor.** Note, lines 249 to 250. The quantifiers are incomplete, and the subsequence depends on $a$. Repair: "Let the weights be i.i.d. with $g<\infty$ and $\delta:=\limsup_{s\to\infty}s^5\bar F(s)>0$, and assume (KT1). Then for every $a\ge a_0:=(v_0\delta/4)^{1/5}$, $\limsup_{n\to\infty}\mathbb P(T_n-ng>(a-K-1)n^{1/3})\ge c\,a^{-5}$ with $c:=p_0^2v_0\delta/8$. Consequently $(T_n-ng)/n^{1/3}$ does not converge in law to $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ for any $\mu\in\mathbb R$ and $\sigma>0$ [Dumaz and Virág, Theorem 1]." Optionally add that the same holds with the centering $\mathbb ET_n$, because $\mathbb ET_n\le ng+\mathbb E|\omega_0|$.
3. **Minor.** Note, line 249. "For every law with $\limsup_s s^5\bar F(s)>0$" omits $g<\infty$; such laws include tails like $s^{-1}$, for which $g=\infty$. Repair: included in issue 2; a sufficient condition is $\int_0^\infty\bar F(s)^{1/2}ds<\infty$ [Martin, Lemma 3.5(iii)].
4. **Minor.** Note, lines 247 to 248. "One-point convergence alone does not" supply (KT1) is stated as a fact but is not proved, and the text does not say how strong (KT1) is. Repair: "We do not know how to derive (KT1) from one-point convergence on the diagonal. The legs end at transversal offsets up to $n^{2/3}$, and replacing an off-diagonal leg by a diagonal one costs order $n^{2/3}$ unless $g(1,1)-g(1+x,1-x)\le Cx^2$ near $x=0$. Conversely, if the legs' upper fluctuations are of order $n^{1/3}$, then (KT1) implies that quadratic bound." Cite this report for the proof, or include the observation of Claim 2.
5. **Minor.** Note, lines 10 and 250. The note's $T_n=L((1,1),(n,n))$ has $n-1$ steps, while Section 5 uses the plan's centering $ng$. Repair: add at line 244 "In this subsection $T_n=L(0,(n,n))$, as in the plan; for the note's $T_n$ replace $ng$ by $(n-1)g$."
6. **Minor.** Note, line 135, against lines 45 and 54. The letter $s$ denotes both the standard deviation of the law and the variable of $\bar F$. Repair: write the standard deviation as $\sigma_w$ at lines 45, 54 and 115, or the tail variable as $x$ in the lemma.
7. **Minor.** Note, line 135. The statement does not say that $\mathbb Ew<\infty$ or what $m$ is. Repair: "Let $w\ge0$ with $\mathbb Ew<\infty$, let $m\in\mathbb R$ and $\kappa>0$, and let $c_n:=m+\kappa n^{1/3}$." The proof uses only that $m$ is fixed.
8. **Minor.** Note, lines 252 to 253. "A failure at $\alpha=5$ would therefore show in the one-point law, not in the exponents" is unlabeled. Repair: prefix "Heuristic."
9. **Minor.** Plan, line 21. "Proved. The Wigner analogy is accurate." is a cited theorem plus a heuristic. Repair: "Cited [Lee and Yin, Theorem 1.2 with $k=1$; the proof is written for the real symmetric case only, Remark 1.4] ... Heuristic: the analogy with LPP ...". Add "$\mathbb E(x_{12})^2=0$ in the Hermitian case" to the list of assumptions.
10. **Minor.** Plan, line 7. "Bernoulli weights" is unspecified, and the locators are grouped. Repair: "For $\{0,1\}$-valued weights with $\mathbb P(\omega=1)=p\in(p_c,1)$, [GRS, Theorem 3.3, with $\beta_p\in(1/2,1)$ from the paragraph before it] gives $g=2$, ... and [GRS, Theorem 3.5, (3.13)] with the exponential moment of $\psi$ stated before it gives the bounded variance." Add that the Tracy–Widom conclusion holds for every scale but only for the centering $ng$.
11. **Minor.** Plan, line 66. Replace "even for a smooth Pareto density" by "even for the Pareto law"; optionally note that the bound holds for every $\alpha\in(5,16/3)$.
12. **Minor.** Plan, line 74. Add "with $\alpha>2$" after "nonnegative Pareto weights", define the middle third as $n/3\le i,j\le2n/3$, and record $p_0=9/16$, by independence of the two disjoint squares, and $C=3g+2K_0$.
13. **Minor.** Plan, line 75 against line 28. The letter $a$ is both the height scale of the profile and the level parameter. Repair: write the height scale as $a_0$ at line 28. Also add: "The constant $c$ does not depend on $a$, and by the portmanteau theorem the limit would satisfy $\mathbb P(a_0\mathrm{TW}_{\mathrm{GUE}}\ge a-K-1)\ge c\,a^{-5}$ for all large $a$."
14. **Minor.** Plan, lines 81 to 86. The localization hypothesis is not displayed, and the choice of $\varepsilon_n$ is not given. Repair: display "$\lim_{A\to\infty}\sup_n\mathbb P(W_n>An^{2/3})=0$ for a measurably chosen geodesic $\Gamma_n$", and give $\varepsilon_n:=\max(\varphi(n^{1/6})^{1/10},n^{-1/6})$ with $\varphi(s):=\sup_{s'\ge s}s'^5\bar F(s')$.
15. **Minor.** Plan, line 88. Split the paragraph. Label the JRS and BSS statements as cited, adding (A1) to the JRS hypotheses. Mark the Hoeffding inequality as standard. Label the three unproved sentences heuristic, and replace "rule out replacing localization with an abstract variance interpolation" by "refute the abstract inequality $\operatorname{Var}F\le CE^{1-\theta}H^\theta$ under the structural hypotheses of RO-6 and RO-7". Move the registry sentence out of the "Proved" label and date it. Replace the links `/Users/ahmedbou-rabee/...` at lines 88, 92, 107, 111, 115 and 117 by relative paths (`writing-style.md`, Section 6).
16. **Minor.** Plan, lines 41 and 51. Replace "Your $n^{-1/18}$" by "The ratio $n^{-1/18}$". At line 51, add that Hambly and Martin also treat the slowly varying case $\alpha=0$ (their Section 6) and assume $F$ continuous with $F(0)=0$, and that the Berger–Torri arXiv version is from 2018.

No fatal issue was found.

## What remains open or unchecked

- Open: (KT1) for any non-integrable law, including the exact $s^{-5}$ tail. By the observation in Claim 2, it contains a quadratic lower bound on $g$ at the diagonal unless the legs' upper fluctuations exceed the scale $n^{1/3}$. So the one-point law at the exact $s^{-5}$ tail stays open.
- Open: sufficiency of $s^5\bar F(s)\to0$ for any KPZ statement; the lower bound on $C_n$ needed for the second direction at line 146; the isolated diagonal marginal for $4\le\alpha\le5$.
- Unchecked: the registry sentence at plan line 88, because `RESULTS.md` was out of bounds; the Lean formalization of arXiv:2611.33433; the journal years of Berger–Torri and Lee–Yin; Hambly–Martin beyond Section 2.1 and the introduction; Sections C and D of the plan; every numerical statement of the note.
- Novelty: my two web searches found no earlier rigorous source for entries 3.6 to 3.11. Absence from the search is not proof that they are new. Each follows from a single-site or second-moment argument and is elementary.

Referee report complete.
