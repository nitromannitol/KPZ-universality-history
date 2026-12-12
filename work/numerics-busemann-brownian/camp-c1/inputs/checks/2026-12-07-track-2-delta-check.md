# Delta check of Track 2, the single-logarithm differentiability modulus, result R9

Referee: an independent agent in a fresh context, with no access to the reasoning of the author or of the agent that applied the repairs. Date: 2026-12-07. Nothing in this report marks a result refereed.

## What was checked

The version checked is commit `091281f`. I read `work/track-2-shape-moduli/differentiability-modulus.md` at that commit in full, lines 1 to 205, and at `780aace` in full, lines 1 to 181, both with `git show`. Line numbers without a prefix refer to `091281f`; "old line" refers to `780aace`. Between the two commits the document changed only in `091281f`. I compared the two versions paragraph by paragraph with a word-level diff. The changed lines are 3, 5, 18, 24 to 37, 42, 44, 46, 48, 50, 53 to 57, 61 to 72, 82, 111, 115, 121, 123, 126, 128, 137, 142 to 144, 149, 156 to 158, 160, 162, 166, 168, 170, 173, 175, 177, 179, 182 to 184, 193 to 195, and the new reference list, lines 197 to 205. Every other line is identical to its old counterpart.

I also read at `091281f`: `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md`, `notes/2026-11-18-scoping-lpp-vs-fpp.md` and `work/track-2-shape-moduli/corrections-2026-12-07.txt`. The referee report `checks/2026-12-07-track-2-differentiability-referee.md` does not exist at `780aace`. It was committed in `1ed6d73` and is unchanged at `091281f`, so I read it at `1ed6d73`. Its line numbers refer to the document at `780aace`, which it checked. Below, "report N2" means that report and "N2 issue k" its issue k.

Sources opened, with versions:

- **[JRS-diff]** C. Janjigian, F. Rassoul-Agha, T. Seppäläinen, *Differentiability of the shape function in the planar corner growth model*, arXiv:2611.33433v1, 24 November 2026, `work/numerics-busemann-brownian/neon-open-questions/sources/shape.pdf` with its text file. Read: the abstract, Section 2.1 with assumptions (A1) to (A3), Section 2.2 with Theorem 2.1 and (S1) to (S4), and Section 8.3.
- **[Martin 2004]** J. B. Martin, *Limiting shape for directed percolation models*, Ann. Probab. 32 (2004), arXiv:math/0301055v4, `sources/martin_shape.pdf`. Read: Proposition 2.1, Section 5.1 with Theorem 5.1 and Remark 5.1. I checked the hypothesis of Theorem 5.1(i) on the PDF page itself.
- **[GL 2010]** N. Gozlan, C. Léonard, *Transport inequalities. A survey*, arXiv:1003.3852v1, 19 March 2010, `sources/gozlan_leonard_transport.pdf` with its text file. Read: Proposition 1.3, Theorems 1.4 and 1.5, Propositions 1.8 and 1.9 with the discussion after them on page 11, Definition 3.1 and Corollary 3.4.
- **[OpenAI Part I]** OpenAI, *Strict convexity and differentiability of the planar exponential first-passage limit shape*, 24 September 2026, LaTeX source in `~/Dropbox/Curr_Projects/FPP/references/openai-result-212/source-strict-convexity/sections/differentiability/`. Read: Lemma 3.3 with its proof, the statement of Lemma 5.2 with the greedy decomposition in its proof, and the statement of Lemma 6.1. The numbering follows the section order of `main.tex`.
- **[Seppäläinen 2020]** T. Seppäläinen, lecture notes, arXiv:1709.05771v3, 28 August 2020, `sources/seppalainen_cgm.pdf`. Read: the statement of Lemma 4.6 and the start of its proof.
- **[GRS 2017]** arXiv:1510.00860v3, `sources/geodesics.pdf`: title page only, for the reference list.
- **[Alexander 2011]** K. S. Alexander, *Subgaussian rates of convergence of means in directed first passage percolation*, arXiv:1101.1549v3, `sources/alexander_1101.1549.pdf`: abstract and introduction, to judge whether the rate (DM8) is a known kind of result. I did not open Alexander 1997, which the document no longer cites.
- The rows of results 26, 28, 31, 33, 45, 76, 80 and 82 in `~/Dropbox/Curr_Projects/FPP/README.md`.
- One web search for a modulus of differentiability of last-passage shape functions. It found [JRS-diff] and arXiv:2611.24319, whose abstract, cached in `~/.cache/lpp-referee-sources/2611.24319/abs.html`, concerns the size of the diagonal shape function, not its regularity.

The only computations were exact evaluations of the document's constants with `mpmath` at 60 digits under `nice -n 10`. They are arithmetic, not numerics.

## Verdicts

### Claim 1. The seventeen issues of report N2

**N2 issue 1, major, attribution of Theorem 1.1: repaired as asked.** Line 42 attributes Theorem 1.1 to [JRS-diff, Theorem 2.1], deletes the claim that qualitative differentiability was open, and names the modulus (DM1) and (DM2) as the new content. Line 166 keeps the deduction from Lemma 3 as a remark. I checked that (A1) to (A3) hold for both laws: neither law is a point mass, and $\omega_0^-$ and $\omega_0^+$ have moments of every order, for $\mathrm{Exp}(1)+\varepsilon V$ because $\|V_0\|_{\psi_2}<\infty$. Two small points remain, in issue 3 below: [JRS-diff, Theorem 2.1] states differentiability, and continuity of the gradient is a step from concavity that the document does not state; and the shortened remark at line 166 dropped two sentences that the old line 152 had.

**N2 issue 2, major, the numerical constants: repaired as asked.** I recomputed every constant from (DM18) and line 142 with $K=10$, $q_0=2^{-200}$, $B=2^{210}$, $J_0=240$ and $R_*=32B+6$:

- $C'_{\mathrm{RN}}=\exp(1960\cdot28^2)=\exp(1{,}536{,}640)$ and $\log_2C'_{\mathrm{RN}}=2{,}216{,}902.908$;
- $\log_2(q_0^2/(4C'_{\mathrm{RN}}))=-2{,}217{,}304.908$ and, with $N_{J_0}=(14\cdot2^{962}+1)^2$, $\log_2(q_0/(8N_{J_0}))=-2{,}134.615$, so the Radon–Nikodym term fixes $p_*$;
- $\log_2M_*=2{,}217{,}318.466$, $\log_2C_0=2{,}217{,}541.110$ and $\log_2(1/c_0)=2{,}217{,}549.695$, so $c_0\ge2^{-2{,}217{,}550}$ holds;
- $\log_2\bigl((\log384)/\log(1+c_0)\bigr)=2{,}217{,}552.268$, so $\Gamma_0\le2^{2{,}217{,}553}\le2^{2{,}217{,}560}$ and $\gamma_0\ge2^{-2{,}217{,}560}$ hold, with a slack of seven in the exponent.

Every number printed at lines 5, 82, 137, 142, 168 and 173 agrees with these values.

**N2 issue 3, major, the $\tau$ hypothesis of Lemma 3: repaired as asked.** With $s_0\le C_3\alpha^{-16}T^{-16}$ at line 156, $S=4s_0^{12}\le4C_3^{12}\alpha^{-192}T^{-192}$, so $p_S=q_S=192$ and the hypothesis $\tau\le c_1a^{384}T^{384}$ is the one report N2 asked for. The choice $c_1\le\min\{1/64,(40000C_4^2)^{-1}\}$ gives $2\tau\le T/32$ and $d_0S^2\le4\alpha c_1C_4^2(a/\alpha)^{384}\le\alpha/10000$, since $\alpha\ge a$. The recursion $t'_{j+1}=c_1u^{384}(t'_j)^{384}$ unrolls exactly to (DM21) with $384^N$ and $383$. Lemma 3 is applied with $a:=A_b(t'_{j+1})$ at line 168, and the remark at line 166 uses the same exponents. The record-scale step at line 162 still closes: there $y=\alpha s/4$ with $\alpha s\ge2\alpha s_0^3\ge2C_{\mathrm{att}}^3\alpha^{-47}T^{-48}$, so the Martin tail integral is far below $\alpha/(64S^2)\ge\alpha^{385}T^{384}/(64C_4^2)$ once $C_{\mathrm{att}}$ is large.

**N2 issue 4, major, transverse localization of the endpoint extensions: repaired as asked**, by checkpoint subdivision at lines 121, 126 and 128. I checked the following.

- Attachments. $N_{\mathrm{att},j}=\lceil4d_{\mathrm{att},j}/w_j\rceil\le805Bj/T$. Every piece $\Delta_r$ lies in $\mathbb Z_+^2$ with $|\Delta_r|_1\le w_j+2$, and $(\Delta_r)_1\ge d_{\mathrm{att},j}/N_{\mathrm{att},j}-1\ge w_j/5$ because $d_{\mathrm{att},j}\ge200Bjw_j/T$. A directed path between consecutive checkpoints stays within $(1+b_*)(w_j+2)\le4w_j$ of the first one, and each checkpoint lies within $|r(\Delta)|+3$ of $r(p)$, which gives $31Bjw_j+4w_j+3$.
- Slopes and losses. The slope of a piece is at most $T/6+20/w_j\le T/3$ once $w_j\ge120/T$, which (DM16) gives. Summing (DM14) gives $4\alpha(|r(\Delta)|+3N_{\mathrm{att},j})\le125\alpha Bjw_j$. By (DM16), $\alpha T\ge C_{\mathrm{att}}^{1/16}w_j^{-3/16}$, so $\alpha T\sqrt{w_j}\ge C_{\mathrm{att}}^{1/16}w_j^{5/16}$, which covers the mean gap of (DM8).
- Union bound. Since $j\le j_*\le2\log_2w_j$, we have $e^{-q_0Bj}=e^{-1024j}\ge w_j^{-2048/\log2}$. The union bound is a polynomial in $w_j$, using $1/T\le w_j^{3/16}$, times $\exp(-cC_{\mathrm{att}}^{1/16}w_j^{5/16}/\log(2+2w_j))$, so it is below $e^{-q_0Bj}$ for large $C_{\mathrm{att}}$.
- The total for one level-$j$ interval is $2\cdot127\alpha Bjw_j+K\alpha w_j\le310\alpha Bjw_j=C_1\alpha Bjw_j$, and its transverse range is $32Bjw_j+w_j+4$.
- Stopping jumps. The horizontal span is $\Delta x<d_*+64d_{\mathrm{att},j_*}\le13000Bj_*w_{j_*}/T$ and $N_{\mathrm{stop}}\le52000Bj_*/T$. Vertices lie within $4w_{j_*}+5\le5w_{j_*}<s$ of $r(p)$. The deterministic loss $4\alpha+12\alpha N_{\mathrm{stop}}\le\alpha s/3000$ needs $s\ge cBj_*/T$. The mean-gap and deviation bounds need $\alpha T\sqrt s\ge CB(\log s)^{5/2}$. Both hold because $\alpha T\sqrt s\ge C_{\mathrm{att}}^{1/16}s^{7/16}$ and $j_*\le\log_2s$.
- Level paths inside the extensions stay within $32Bj2^{-j}s+w_j+5$ of $r(p)$. For $j\ge240$ we have $32Bj2^{-j}\le32B\cdot240\cdot2^{-240}=7.2\cdot10^{-6}$, so $|r(v)-r(p)|\le s$ on $P_p^-$. The extended crossing at line 160 stays in $|r-r(v_{i,h})|\le5s<R_*s$, with $R_*$ independent of $T$.
- (DM17). The two extensions contribute at most $2\cdot0.00223\,\alpha s$, and the stopping and exit jumps at most $2\alpha s/1000$. The total is $0.00645\,\alpha s<\alpha s/128$.

**N2 issue 5, major, connector nets: repaired as asked.** Line 144 deletes the nets and joins every deterministic pair directly. I checked the following.

- There are at most $(S_0/2+2)^2\le C_0^2s^2$ pairs per direction, and $\sigma r(\Delta)\in[C_0s/4,5C_0s/4]$.
- The slope bounds $T/28\le|r(\Delta)|/d_c\le5T/24$ hold, from $6C_0s/T\le d_c\le7C_0s/T$.
- $N_{\mathrm{con}}=\lceil32d_c/s\rceil\le200C_0/T$, and every piece has $|\Delta_r|_1\le s/4$ and $(\Delta_r)_1\ge s/40$.
- Every piece has $\sigma r(\Delta_r)>0$ and slope in $[T/32,T/2]$ once $s\ge28000/T$, so (DM13) applies.
- The deterministic loss is $4\delta_*(5C_0s/4+3N_{\mathrm{con}})\le12C_0c_0as=as/32$ once $s\ge343/T$.
- The mean gap is at most $\alpha s/64$, and the deviation bound holds at $t_{\mathrm{con}}\ge c\alpha T\sqrt s/(C_0\log(2+s))$ with failure probability at most $\zeta/4$ under (DM19), since $\alpha T\sqrt s\ge C_{\mathrm{con}}^{1/8}s^{3/8}$.
- With $(1-p_*)^{M_*}\le\zeta/4$, this gives $\mathbb P(G_v^c)\le\zeta$, and the per-step drift is at most $-\alpha s/8+\alpha s/16<0$.

One inexact sentence about the columns queried, which predates the repair, is issue 1 below; the dependence radius $r_{\mathrm{dep}}=8$ survives it.

**N2 issue 6, major, (DM7) and the upper tail for the perturbed exponential law: repaired differently and correctly.** Report N2 proposed Talagrand's Theorem 8.1.1 with a truncation of $V$. Lines 55 to 59 instead truncate every weight at $B=12\tau_0\log(2+m)$, apply bounded differences slice by slice, and bound the remainder separately. I checked every step.

- Changing one anti-diagonal slice changes $L^{\mathrm{ex}}_{\bar\omega}(0,z)$ by at most $2B$. Bounded differences with $\sum_jc_j^2=4mB^2$ give $\mathbb E e^{\lambda X_2}\le\exp(\lambda^2\cdot4mB^2/8)=\exp(mB^2\lambda^2/2)$, as stated.
- $|L^{\mathrm{ex}}-L^{\mathrm{ex}}_{\bar\omega}|\le\sum_j(M_j-B)_+\le R$ pointwise. The tail integral is $\mathbb E[e^{|\omega|/(2\tau_0)}\mathbf1_{\{|\omega|>B\}}]\le4e^{-B/(2\tau_0)}+4e^{-B/(2\tau_0)}=8(2+m)^{-6}$.
- Each slice contributes a factor at most $1+8(m+1)(2+m)^{-6}\le1+m^{-2}$. The product $(1+m^{-2})^m$ equals $2$ at $m=1$ and is at most $e^{1/2}$ for $m\ge2$. Hence $\mathbb ER\le2\tau_0\log2$, and $\mathbb Ee^{|X_1|/(4\tau_0)}\le e^{\mathbb ER/(4\tau_0)}(\mathbb Ee^{R/(2\tau_0)})^{1/2}\le2$.
- At $u=t\sqrt m\log(2+m)$ the two tails are at most $2\exp(-t^2/(1152\tau_0^2))$ and $2\exp(-t\log3/(8\tau_0))$, which gives (DM7) for $t\ge1$, two-sided.
- In the Gaussian case, the transport inequality $T_2$ for $\gamma$, its tensorization, $W_1\le W_2$ and the dual form give $\mathbb Ee^{\lambda(L^{\mathrm{ex}}-\mathbb EL^{\mathrm{ex}})}\le e^{m\lambda^2/2}$. Chernoff's bound gives (DM6), and integrating against an independent Gaussian gives $\mathbb E e^{X^2/(4m)}\le\sqrt2$.

I rechecked every use of the weaker tail $e^{-ct}$ at lines 126, 128, 149 and 158. In each, the deviation parameter is at least a positive power of $w_j$ or $s$, divided by a logarithm, so the union bounds hold. The locators of [GL 2010] need one correction, issue 5 below.

**N2 issue 7, major, the uniform $L^p$ bound for $Z_{N,k}$: repaired as asked.** The invalid proof is gone. The bound is now hypothesis (DM4b) at lines 30 to 33. Theorem 2.2 and its constant $C_2$ are conditional on it and depend on $(M_p)$, the label at line 18 says so, and line 193 records (DM4b) as open.

**N2 issue 8, major, the hypotheses of Theorem 2.2: repaired differently and correctly.** The document no longer cites [Alexander 1997]. Line 61 states a stronger (DM8), $0\le g(z)-\mathbb EL^{\mathrm{ex}}(0,z)\le C_{\mathrm{sh}}|z|_1^{1/2}(\log(2+|z|_1))^{3/2}$, and lines 66 to 72 prove it. I checked the proof.

- Theorem 2.1 gives $-\Delta^2\tau_n\ge0$, so $\tau_n(j)+\tau_n(2k-j)\le2\tau_n(k)$.
- The decomposition of $L^{\mathrm{ex}}(0,(2k,2n-2k))$ at the anti-diagonal $\{|u|_1=n\}$ is exact in the half-open convention.
- The maximal inequality $\mathbb E\max_jY_j\le\theta\sqrt{\log(2n+2)}$ follows from Jensen's inequality for $x\mapsto e^{x^2/\theta^2}$. One may take $\theta\le4\sqrt n$ in the Gaussian case and $\theta\le48\tau_0\sqrt n\log(2+n)$ after truncation.
- $\mathbb ER_{\mathrm{box}}\le2\tau_0\log4$, since $(1+n^{-2})^{2n}\le4$.
- The dyadic sum $\sum_r2^{-r/2}(\log(2+2^rn))^{3/2}\le C(\log(2+n))^{3/2}$ converges, and $\tau_{2^rn}(2^rk)/2^r\to g(k,n-k)$ by superadditivity.

With this rate the proof at lines 177 to 182 gives (DM5) on the full range $\alpha<(2\theta_*-1)/(3-2\theta_*)$. I checked each step.

- Hölder's inequality with $p=\theta_*/(\theta_*-\theta)$.
- $0\le f-f_N\le C_{\mathrm{sh}}N^{-1/2}(\log(2+N))^{3/2}+L_\delta/N$.
- The identity $2f_N(s)-f_N(s+r)-f_N(s-r)=\sum_k(-\Delta^2\tau_N(k))(|r|-|k/N-s|)_+\le2C'|r|^2N^{1-\theta}+C'|r|N^{-\theta}$, together with $|r|N^{-\theta}\le\frac12(|r|^2N^{1-\theta}+N^{-1-\theta})$.
- The optimization at $N=\lceil|r|^{-4/(3-2\theta)}\rceil$, at which both terms equal $|r|^{2/(3-2\theta)}$.
- The telescoping identity $f(t)+f'(t)h-f(t+h)=\sum_{m\ge1}2^{m-1}[2f(t+2^{-m}h)-f(t+2^{1-m}h)-f(t)]$, with $s_m\in[3\delta/2,1-3\delta/2]$ and $|r_m|<\delta/4$.

One constant in (DM22) is misstated, issue 6 below.

**N2 issue 9, minor: repaired as asked.** Line 157 reads $\sqrt{C'_{\mathrm{RN}}p_*}+q_0/4\le3q_0/4<q_0$, and $\sqrt{C'_{\mathrm{RN}}p_*}\le q_0/2$.

**N2 issue 10, minor: repaired as asked.** Line 115 derives $s^2\ge B_*\ge2^{972}$ from $B_*s\le L\le s^3$, so $k\ge486$ and $\lfloor2k/3\rfloor\ge324>J_0$. The same line also tightens $2^{k/3+3}$ to $2^{k/3+2}$, which is correct: $m-4j-1\le3k-4(2k/3-2/3)-1=k/3+5/3$.

**N2 issue 11, minor: repaired as asked.** Line 137 sets $N_{J_0}=(14\cdot2^{4J_0+2}+1)^2$ with the count derived from $l_{J_0}\ge2^{-4J_0-2}L$. This leaves $p_*$ unchanged.

**N2 issue 12, minor: repaired as asked.** There is now a reference list. The greedy decomposition is cited to the proof of [OpenAI Part I, Lemma 5.2], which does decompose into at most 16 intervals per level, and BK to [OpenAI Part I, Lemma 6.1], whose statement I checked. Lemma 3.3 is applied with sup-distance radius $r_{\mathrm{dep}}=8$, and $4\zeta^{1/(8\cdot17^2)}=0.02165<0.022$. The claim that the contour sum is then below one uses a constant from the proof of Lemma 3.3, not from its statement, issue 7 below.

**N2 issue 13, minor: repaired as asked.** Line 3 cites [Martin 2004, Theorem 5.1 and Remark 5.1(ii)], as [JRS-diff, Section 2.2] does. Theorem 5.1(i) assumes $\mathbb E_FX>0$, which the Gaussian law does not satisfy, issue 4 below.

**N2 issue 14, minor: repaired differently and correctly.** The new proof of (DM8) under N2 issue 8 has no $q=\lfloor\sqrt n\rfloor$ step and no removal of coordinate steps, and it gives a better rate than the $\log^2$ form report N2 asked for.

**N2 issue 15, minor: repaired as asked.** Line 149 starts from $o=(-1,-\lceil S_0\rceil-2)$, which lies below and to the left of every trial start $(0,z_2)$ with $|z_2|\le S_0/4$, and names the dependence radius 8.

**N2 issue 16, minor: repaired as asked.** Lines 42 and 66 attribute $Z_{N,k}\ge0$ to [Seppäläinen 2020, Lemma 4.6], whose statement is the increment monotonicity $I_{x,v+e_2}\ge I_{x,v}\ge I_{x,v+e_1}$ and $J_{y,v+e_2}\le J_{y,v}\le J_{y,v+e_1}$.

**N2 issue 17, minor: repaired as asked in the document.** Line 194 labels item 1 heuristic and states that it is an accounting of sufficient conditions. Line 195 states the narrowed proved scope of Theorem 2.3. The change to `RO-11` is left to the coordinator, as the corrections file notes.

### Claim 2. Theorem 1.2 with the corrected constant

**Accepted.** (DM1) and (DM2) hold as stated with $\gamma_0\ge2^{-2{,}217{,}560}$, and in fact with $\gamma_0\ge2^{-2{,}217{,}553}$. Lemma 3 holds as repaired. The inversion at lines 168 to 173 is correct: Lemma 3 applies at each step because $t'_{j+1}=c_1u^{384}(t'_j)^{384}\le c_1a^{384}(t'_j)^{384}$ for $a=A_b(t'_{j+1})\ge u$. $N=\lceil\log(1/u)/\log(1+c_0)\rceil+1$ steps suffice. Since $\log(c_1^{-1}u^{-384})\le C u^{-1}$, (DM21) holds with $\Gamma_0=(\log384)/\log(1+c_0)+1$. The choice $u=(2C_5/\log(1/t))^{\gamma_0}$ gives $t'_N\ge t^{1/2}\ge t$ and hence $A_b(t)<u$.

The transfer to $f$ is as follows. Since $f'(t)=F(b)-F'(b)/t$ with $b=1/t-1$, the difference $f'(t-h)-f'(t+h)$ equals $O(h)$ plus $(t-h)^{-1}(F'(b_2)-F'(b_1))$, where $b_1=b(t-h)$ and $b_2=b(t+h)$ lie within $Ch/\delta^2$ of $b(t)$. This is at most $2A_{b(t)}(Ch/\delta^2)$, and integrating gives (DM2).

The constants $C_1(\delta,\mathcal L)$ and $h_0(\delta,\mathcal L)$ are uniform over $t\in[\delta,1-\delta]$. Slopes $b\in[1,(1-\delta)/\delta]$ follow by the symmetry $g(x_1,x_2)=g(x_2,x_1)$ of i.i.d. weights. $\gamma_0$ is one number for both laws and every $\varepsilon\ge0$ and $V$. All statements are deterministic, so no almost-sure quantifier is involved.

The universality of $\gamma_0$ uses Theorem 1.1, through the uniform continuity of $F'$ that gives $A_b(T_0)\le1$ at line 168. This is discussed under Claim 4.

### Claim 3. The other changed lines

**Accepted, with issues 2, 6 and 9 below.** Every changed line lies in the scope of an issue of report N2 except the following, none of which the corrections file lists:

- line 158, the blocks of Step 4 item 2, issue 2 below;
- line 162, the added justification $s\ge2s_0^3$, which follows from $k\ge3k_0+1$, and the parenthesization $(\alpha/10000)S^{-2}$;
- line 173, the deleted clause about Stieltjes measures, which nothing used;
- line 184, where "Taylor's theorem" becomes the exact formula $-\Delta^2\tau_N^{\mathrm{ctl}}(k)=-\int_{-2}^2(2-|s|)\psi''(u_k+s)\,ds$, which is correct and is the check report N2 made;
- lines 177 to 182, where the proof of (DM5) is restructured: the variables become $s$ and $r$, the ranges change, and (DM5) is extended to $|h|\in[\delta/2,\delta)$. This lies within N2 issue 8. It is correct, with issue 6 below.

The heading changes at lines 18, 46 and 175, the summary at line 44, and the new first sentence of line 193 are consistent with the body. All of these lines are correct, with the exceptions recorded in issues 2 and 6.

### Claim 4. The document as a whole

**The claims that now stand, with their labels.**

- **Theorem 1.1, proved, not new.** It follows from [JRS-diff, Theorem 2.1], whose hypotheses I checked, and independently from Lemma 3 by the remark at line 166, after the repair in issue 3.
- **Theorem 1.2, proved.** As far as I can tell it is new. [JRS-diff, Section 8.3] says that its proof by contradiction does not give a modulus, and my search found no modulus of differentiability for lattice last-passage shapes.
- **Lemma 3, proved.** The constants are $c_0\ge2^{-2{,}217{,}550}$ and $\tau\le c_1a^{384}T^{384}$.
- **(DM6), (DM7) and (DM8), proved, auxiliary.** (DM6) and (DM7) are standard concentration bounds. A mean rate of order $n^{1/2}\log n$ is the classical one: [Alexander 2011, page 2] records it for first-passage percolation from Alexander's 1997 paper. The short proof of (DM8) through discrete concavity is correct, and the document does not claim it as new.
- **Theorem 2.1, proved, classical.** $Z_{N,k}\ge0$ is [Seppäläinen 2020, Lemma 4.6]; the inclusion in non-coalescence and the identity $\mathbb EZ_{N,k}=-\Delta^2\tau_N(k)$ are elementary.
- **Theorem 2.2, conditional on (DM4) and (DM4b), correct.**
- **Theorem 2.3, proved.** It is a deterministic control.
- **Section 7.** Item 1 is heuristic and item 2 is proved, and both are labelled so.

**Remaining issues.** None is fatal or major. Ten minor issues are listed below.

**Baseline of `AGENTS.md`.**

- No claim is one of the main targets listed there. Theorem 1.2 is a quantitative modulus, stronger in form than the iterated-logarithm moduli of FPP results 33 and 45, which I checked in the FPP README. But it is a comparison across models, and the modulus is not polynomial.
- Theorem 2.2 is conditional on a coalescence-type exponent above $1/2$, which is itself a main target.
- The document now says this correctly: line 42 calls Theorem 1 "quantitative progress beyond qualitative differentiability though still short of a polynomial $C^{1,\alpha}$ modulus", and line 18 labels Theorem 2.2 conditional.
- Two attributions at line 42 and line 44 should be sharpened, issue 8 below.

**Reliance on arXiv:2611.33433v1.** The document relies on this version 1 preprint in four places:

1. line 42 and line 166, for Theorem 1.1;
2. line 168, where the proof of Theorem 1.2 uses Theorem 1.1, through the uniform continuity of $F'$ that keeps $c_0$ numerical;
3. lines 35 to 37 and 182, where Theorem 2.2 uses $f\in C^1$;
4. line 42, where the novelty sentence cites [JRS-diff, Section 8.3].

The first three are covered without the preprint by the remark at line 166, which deduces Theorem 1.1 from Lemma 3 alone, once the two sentences of issue 3 are restored. So no mathematical claim depends on the preprint alone. Only the attribution of Theorem 1.1 and the novelty sentence would change if the preprint changed. I checked the hypotheses (A1) to (A3), the statement of Theorem 2.1 and the text of Section 8.3 in version 1 only.

## Issues

1. **Minor. Line 142: the columns queried by the tests.** The sentence "the $M_*$ crossing trials at $v$ query only vertices with $X_i\le z_1<X_i+n$, while the two connector tests query only vertices with $X_i+n\le z_1<X_{i+1}$" is inexact. A half-open directed path that ends at a vertex of its terminal column may first visit lower vertices of that column, and their weights count. So the trials at $v$ also query column $X_i+n$, and the connectors also query column $X_{i+1}$, where the trials at sites with $w_1+w_2=i+1$ start. The conclusion survives. Such an overlap needs $|Y_v-Y_w|\le4S_0+S_0/4$, which means $w_2-v_2\in[-5,3]$ and $w_1-v_1\in[-2,6]$, so $\|v-w\|_\infty\le6\le8$. The sentence predates the repair, which restates it. Repair: write $X_i\le z_1\le X_i+n$ and $X_i+n\le z_1\le X_{i+1}$, and add the case $|(w_1+w_2)-(v_1+v_2)|=1$ to the overlap sentence, with the bound $\|v-w\|_\infty\le6$.

2. **Minor. Line 158: Step 4 item 2 was changed outside the stated scope.** The new blocks are correct for $n\ge s'$: $\lceil n/s'\rceil\le B_*+1$ blocks of span in $[s'/2,s']$, each with $|r|\le3$ and slope at most $6/s'\le T/2$. The deterministic loss $12\alpha(B_*+1)$, the mean gap and the deviation bounds are all at most $K\alpha s'/3$ under (DM19). For $n<2/T$, however, the single block has slope up to $1/n>T/2$, so (DM14) does not apply. There the deterministic loss is still at most a constant $C(b_{\min},\mathcal L)$, which (DM19) absorbs. For $4/b_{\min}\le n<2/T$, concavity of $F$ bounds it by $|r(\Delta)|(F'_+(b_{\min}/4)-\bar c)$ with $|r(\Delta)|\le1$. For $n<4/b_{\min}$, the displacement has $|\Delta|_1\le12/b_{\min}$, and $h_*$ and $g$ are bounded on that set. Repair: add this sentence, or apply (DM14) only for $n\ge2/T$. List the change in the corrections file.

3. **Minor. Lines 42 and 166: Theorem 1.1.** First, [JRS-diff, Theorem 2.1] states that $g$ is differentiable on the open quadrant; it does not state continuity of the gradient. Repair: at line 166, write "differentiability of $g$ on $(0,\infty)^2$ holds by [JRS-diff, Theorem 2.1], and continuity of the gradient follows because a concave function differentiable on an open convex set is continuously differentiable there [Rockafellar 1970, Theorem 25.5]". At line 42, write "differentiability", not "continuous differentiability". Second, the remark at line 166 dropped two sentences of the old line 152. Without them it proves only $F'_-(b)=F'_+(b)$ for $b\in(0,1]$. Repair: restore "by exchanging $e_1$ and $e_2$ if needed we could assume $b\in(0,1]$", and restore the closing step: one-sided derivatives agree everywhere, the derivative of a concave function is monotone, so $F'$ is continuous on $(0,\infty)$, and homogeneity gives $g\in C^1((0,\infty)^2)$ and $f\in C^1((0,1))$.

4. **Minor. Lines 3 and 42: the shape theorem.** [Martin 2004, Theorem 5.1(i)] assumes $\mathbb E_FX>0$. The Gaussian law has mean $0$, and for the perturbed exponential law $\mathbb E\omega_0=1+\varepsilon\mathbb EV_0$ may be nonpositive, since $V$ is not assumed centered. Repair: add one sentence. Apply the theorem to the weights $\omega_v+c$ with $c>-\mathbb E\omega_0$; this adds $c|z|_1$ to $L^{\mathrm{ex}}(0,z)$ and $c(\xi_1+\xi_2)$ to $g$, so finiteness, continuity, homogeneity, concavity and the uniform shape theorem transfer. Cite [Martin 2004, Proposition 2.1] for homogeneity and superadditivity.

5. **Minor. Lines 42, 48 and 55: the [GL 2010] locators.** [GL 2010, Proposition 1.9] tensorizes for products $\mu^n$ of one measure. The anti-diagonal slices $V_j$ have different sizes, so their laws differ. Repair: cite [GL 2010, Proposition 1.8], applied $m-1$ times. The $m$-fold inf-convolution of $t\mapsto t^2/(2B^2)$ is $t\mapsto t^2/(2mB^2)$, which with Corollary 3.4 gives exactly $\mathbb Ee^{\lambda X_2}\le e^{mB^2\lambda^2/2}$. Alternatively cite McDiarmid's bounded-differences inequality. In the Gaussian chain, state the step $W_1\le W_2$ from $T_2$ to $T_1$, which [GL 2010, page 11] records, and say that Theorem 1.4 is applied with the cost $2B\,\mathbf1_{\{x\neq y\}}$ on the slice space.

6. **Minor. Line 179: the constant in (DM22).** The preceding line bounds the interpolant by $C''|r|^2N^{1-\theta}+C''N^{-1-\theta}$, and $2(f-f_N)(s)\le2C_7N^{-1/2}(\log(2+N))^{3/2}$. The display drops $C''N^{-1-\theta}$ and writes $5C_7$, which need not dominate $2C_7+C''$. Repair: replace $5C_7(\delta,\mathcal L)$ by $2C_7(\delta,\mathcal L)+C''$, or keep the term $C''N^{-1-\theta}$. The exponent is unchanged.

7. **Minor. Line 142: the contour sum.** [OpenAI Part I, Lemma 3.3] states only that some $\zeta(k_0)>0$ works. The bound used at line 142 comes from its proof, which bounds the probability of no infinite path by $\sum_{m\ge4}C(m+1)^2(4\zeta^{1/[8(2k_0+1)^2]})^m$, with $C\le4$ from the at most $(2m+1)^2$ starting vertices. Repair: cite the proof, and state that with $x=0.02165$ the sum $4\sum_{m\ge4}(m+1)^2x^m$ is at most $2.3\cdot10^{-5}$.

8. **Minor. Lines 42 and 44: attribution.** First, [JRS-diff, Section 8.3] says that a modulus of differentiability of the truncated shape functions $g_{\mu\wedge M}$ uniform in $M$ "the present proof by contradiction does not give". The paraphrase at line 42 is slightly broader. Repair: quote it as written. Second, the abstract of [JRS-diff] states that its proof adapts the OpenAI proof to directed last-passage percolation. Line 44 presents the directed adaptation of [OpenAI Part I] without saying so. Repair: add one sentence citing [JRS-diff] as an earlier directed adaptation of the same architecture, and say which of the three modifications of line 44 give the linear increment. I did not compare Lemma 3 with [JRS-diff, Sections 4 to 7]. Third, the reduction of an upper modulus to the mean four-point difference has a first-passage analogue in FPP result 80, which reduces the quadratic upper bound to $\mathbb EQ_{n,k}\le C/n$. Repair: mention it next to the novelty claim for (DM5).

9. **Minor. `corrections-2026-12-07.txt`.** The file does not list the changes at lines 115, 158, 162, 173, 177 to 182 and 184 described under Claim 3. Repair: list them.

10. **Minor. Style, lines 42, 128, 149, 166 and 194.** These lines use parentheses to explain, which `writing-style.md`, Section 5, excludes. Examples are "(which cover both laws here)", "(as [...] notes, ...)", "(which uses our own ...)", "(which lies below and to the left ...)" and "(qualitative continuous differentiability of ...)". Line 42 also contains "our own" and "requires no external mean-rate citation", which comment on how the note was written. Repair: rewrite these as sentences and delete the commentary.

## What remains open or unchecked

- I did not compare Lemma 3 with the directed argument of [JRS-diff, Sections 4 to 7], so I cannot say how much of Lemma 3's architecture is already there. Only the quantitative increment (DM10) and its inversion are claimed as new.
- I checked the figure `slope-t-grid.svg` only by its caption. It may still show unsubdivided attachments.
- I accepted the parts of Lemma 3 that did not change and that report N2 checked. I rechecked only where they depend on the changed exponents of (DM16), (DM19) and the $\tau$ hypothesis.
- I checked [JRS-diff] only in version 1. A later version could change the numbering of Theorem 2.1, the assumptions (A1) to (A3), or the text of Section 8.3.
- Unconditional (DM4) with $\theta_*>1/2$, (DM4b), and the polynomial modulus (DM23) remain open. The single-logarithm modulus is the strongest form the recursion (DM10) can give.

Referee report complete.
