# Referee report S2: Theorems 2 and 3 of `coalescence-alpha/REPORT.md`, result 21

Referee S2, fresh context, 7 December 2026. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. Nothing in this report marks anything refereed.

## What was checked

- Version: commit `bcd5d6e`, file `N/coalescence-alpha/REPORT.md`, 224 lines, read with `git show`. Line numbers below are lines of that file. Every paragraph of the file is one line, so one line number can cover a long paragraph.
- Read in full: line 3, the verdict paragraph; lines 98 to 163, Section 3 with Theorem 2 and its proof; lines 165 to 203, Section 4 with Theorem 3 and its proof; lines 205 to 224, Sections 5 and 6. From Section 1 I read only the definitions these sections use: $p_c$, Testbeds 1A, 1B and 2, $K_N$, $T_{\mathrm{vert}}$, $T_{\mathrm{horiz}}$, $\mu_1$, $m_0$, $\mathcal D$, $\mathcal D_2$ and $\mathcal E_{\mathrm{curv}}$. Section 2, Theorem 1, was not checked; it belongs to the other referee.
- Background at `bcd5d6e`:
  - `N/coalescence-exit/REPORT.md` (`R31`): Theorem 1 with (CE3) and (CE6); Theorem 2 with (CE13) and (CE14); Theorem 3 with (CE16); Proposition 5.1 and Remark 5.2.
  - `N/busemann-upper/REPORT.md` (`R29`): Theorem 1(3) and 1(4), (BU5) to (BU7), and Step 3.
  - `N/h1-testbed/REPORT.md` (`R34`): Theorem 1(4) and Step 4.
  - `work/track-3-coalescence/unrestricted-coalescence-lpp.md` (`R14`): Theorem 2, (UC13) to (UC17), (UC20), Proposition 5 with its scope paragraph.
  - Control C of `checks/2026-12-07-track-3-unrestricted-referee.md`, lines 65, 91 and 128 to 145.
  - Lines 45 to 52 and 199 to 205 of `checks/README.md`, for which parts of `R14` and `R31` are refereed.
- Sources opened. `N/sources/` is untracked at `bcd5d6e`, so the working-tree copies were used. `N/sources.md` was read at `bcd5d6e`.
  - Alexander, `arXiv:2001.08736v2`, 3 May 2022: pp. 6 to 7 (A2 and the definitions of $\chi_\pm$), pp. 9 to 10 ($\Delta(r)=(r\sigma(r))^{1/2}$), pp. 13 to 15 ((3.1) to (3.6)), p. 28 (A4, (5.6) to (5.9)), p. 30 (Lemma 5.7), pp. 31 to 41 (Proposition 6.1 and its whole proof, with pp. 40 to 41 also read from the PDF), pp. 68 to 69 ((B.8)) and pp. 80 to 81 ((B.61) and (B.62)).
  - Ahlberg and Hoffman, `arXiv:1609.02447v2`, 18 July 2019: p. 3, and Section 9.3, pp. 45 to 48.
  - Dembin, Elboim and Peled, `arXiv:2204.02332v5`, 30 January 2024: the main theorem and its assumptions.
  - Bates and Chatterjee, `arXiv:1810.03656v5`, 26 August 2021: Lemma 4.5, p. 17.
- A web search for quantitative coalescence bounds in non-integrable planar first- and last-passage percolation.
- No numerics were run.

## Verdicts

1. **Theorem 2(1): accepted.**
   - Every step at line 147 holds.
   - (CA14) follows from (CE6) by summing over at most $2W+1$ integers. The deterministic count $|\Gamma_0^{\mathrm{left},\xi_*}\triangle\Gamma_{e_1}^{\mathrm{left},\xi_*}|\ge 2N$ uses disjointness on rows $0,\dots,N-1$.
   - The choice $W=\frac{1}{4A}(2N-1)^\alpha-\frac12$ gives $(2W+1)A(2N-1)^{-\alpha}=\frac12$.
   - (CA15) follows from monotonicity of $K_N$, (CE3) and $T_{e_1}$-stationarity, and $|\mathcal C_N(M)|\le 2+(M-2)\mathbf 1_{\mathcal E_3(M,N)}$ gives the second inequality.
   - The part is an auxiliary consequence of (CE6) and of the row-counting step of Ahlberg and Hoffman, Proposition 9.10, p. 45. It is not new beyond that.
2. **Theorem 2(2): accepted after the minor repairs of issues 8 and 9, with the attribution repair of issue 7.**
   - I checked every step of Step 1, part 2(a), at line 149: the shift covariance of $m$; the bound $\sum_{u_0}m(0,u_0)\le1$; the identity $\mathbb E\sum_w m(w,0)=\sum_w\mathbb E\,m(0,-w)\le1$; the row-$(-1)$ step comparison; the confinement $\mathcal A(v'_*)\subset\{1\le x\le K_N(r_*)\}\times\{0\le y\le N-1\}$; the $N$ distinct vertices $w_h$ with $u_{\min}(w_h)=u_0$; and the independence of $\omega_{(M,-1)}$ from $(\mathcal F_{\ge0},\omega_{(1,-1)},\dots,\omega_{(M-1,-1)})$.
   - I checked Step 2, lines 151 to 159, with every constant:
     - $C_Q$, Kolmogorov's bound $8\sigma^2/(M-1)$, and the choice $M=\lfloor\log N/(2C_Q)\rfloor$;
     - $\lambda=(4\mu+2\eta)/(4\mu+\eta)$ and $K_0\ge(8\mu+2\eta)/\eta$, which give the excess $\eta L/8$;
     - $q_*<1$;
     - $K=\lfloor(\log N)^{1/4}\rfloor$, which gives $(\log r)^{-1/12}$ at $t_*<1/2$.
   - The Bates and Chatterjee locator is correct: Lemma 4.5 is on p. 17 of v5 and is the directed site percolation estimate used.
   - Known results. Ahlberg and Hoffman state on p. 3 that their results are qualitative. Dembin, Elboim and Peled prove a power-law coalescence bound in first-passage percolation under an absolute-continuity assumption, an exponential moment and a limit shape with more than 32 extreme points. I found no earlier quantitative bound for the laws of (CA17) and (CA18) in last-passage percolation outside log-concave or exactly solvable cases.
   - Two subcases are already covered by refereed results with a power law, and the report does not say so. This is issue 7.
3. **Theorem 2(3): accepted after the repairs of issues 4, 5, 6, 10, 11 and 12. The scope "obstructions to reaching $\alpha\ge1/4$ by local finite-energy shielding" is not proved and must be restricted.**
   - What is correct: $\liminf_M Q_M/M\ge\mu_1-m_0$; the constant lower bound for bounded laws; (CA19) as a lower bound for the right side of (CA16); the inclusion of $\mathcal S_{\mathrm{row}}(M_1)$; and (CA20).
   - Line 163 contains a sign slip, issue 10.
   - The displayed bound in 3(b) does not follow from its hypothesis, issue 5. The clause on $\Delta^*$ is undefined and heuristic, issue 6.
   - Both ceilings, $N^{-1/(q+2)}$ and $N^{-1/3}$, are artifacts of the union bound over $u_0$ in (CA16). The same shielding with a sharper count gives the ceilings $N^{-1/(q+1)}$ and $N^{-1/2}$, issue 4.
4. **Theorem 3(1): part 1(a) is accepted. Part 1(b) is accepted only as the calculus inequality (CA22); its reading as a statement about `R29` is rejected, issue 2.**
   - Part 1(a): the Tonelli computation and the chain of inclusions at line 199 hold.
   - Part 1(b): the computation of $c_1(A,\alpha)$, of $R_*=n^{3/(1+\alpha)}$ and of the exponent $(2-\alpha)/(1+\alpha)\ge1$ is correct.
   - First failing step of the interpretation: the truncation term $An^2R^{-\alpha}$ at lines 172 and 197 is posited, not derived. `R29`, Step 3, passes from $\Lambda_R$ to infinite volume by Lévy's upward theorem, with no rate. A truncation error of order $nR^{-\alpha}$ would give a sublinear bound.
5. **Theorem 3(2): part 2(a) is accepted. Part 2(b) is accepted after the repairs of issues 14 and 15. Part 2(c) is rejected, issue 1.**
   - Part 2(a): (CA23) is the classical second-difference identity for concave functions, and Step 2 at line 201 is correct, including the atom $\nu(\{t_0\})h$.
   - Part 2(b): the arithmetic from `R34`, Theorem 1(4), to (CA24) is correct.
   - Part 2(c): its last clause, the violation of (UC20), is false for every admissible $b$. The deficit computation in it uses only $u^2\le\varphi_{\mathrm{ctl}}(u)\le4u^2$, so it says nothing specific to Control C.
6. **Theorem 3(3): accepted after the repairs of issue 3, as a conditional statement about the four displayed inequalities and the definition $n:=w_{\mathrm{blk}}R^{-\alpha}$. Its attribution to Proposition 6.1 and its scope are not accepted.**
   - The algebra of Step 3 at line 203 is correct, including $C'$, the exponent $\frac{\chi_-(1-\chi_+^2)}{2\chi_+(1-\chi_-)}$, the formula (CA25), and every stated value: $(1+\chi)/2$; $(15\chi_--6)/(4(1-\chi_-))$; $-3/8$; $-33/28$; the thresholds $2/5$ and $8/17$; and $3/28$ and $3/8$.
   - The page locators are correct, except for Claim 2 (issue 13).
   - Inequalities 2, 3 and 4 are necessary-condition versions of (6.22) with (B.8), of Lemma 5.7 with (B.61), and of Claim 2, under the source's own threshold $\tau=\eta\sigma(\ell)$.
   - Inequality 1, $\tau\le C_a\ell^{\chi_-}$, is not in the source. Neither is the identification of $n$ with $w_{\mathrm{blk}}R^{-\alpha}$.
7. **Verdict paragraph and Sections 5 and 6: accepted after the repairs of issues 1 to 7, 11, 12, 15, 16 and 17.** The preprint reliance statements for Theorem 2 are accurate. Line 3 describes Theorem 3 with wording that the proofs do not support, and the Theorem 3 header misstates its reliance (issue 16).

## Issues

1. **Fatal for the stated conclusion of Theorem 3(2)(c). Line 186; Step 2, line 201, last sentence; also lines 3, 167, 193 and 224.**
   - The trajectory has slope offset $2^{-k-1}\le L^{-1/4}$ per unit level. Over a subsegment of length $b\le L$, its offset is $2^{-k-1}b\le L^{-1/4}b=b^{3/4}(b/L)^{1/4}\le b^{3/4}$.
   - With $p=2$ and $\chi=1/2$, (UC20) of `R14` (line 172 of that file) reads $|s(p(t_1+b))-s(p(t_1))-u_*b|\le C_3b^{3/4}(\log 2L)^{\kappa_*/2}$. So (UC20) holds for every $b\le L$ with $C_3=1$.
   - The report's own condition $b^{1/(2p)}\gg L^{1/4}(\log L)^{\kappa_*/p}$, that is $b\gg L(\log L)^{2\kappa_*}$, is incompatible with $b\le L/2$. The claimed violation is therefore vacuous.
   - The deficit bound $\le2\sqrt L$ uses only $u^2\le1-\psi_{\mathrm{ctl}}(u)\le4u^2$, so it holds verbatim for $\psi(u)=1-u^2$. The facets of Control C play no role.
   - Proved by the referee: the phenomenon "deficit at most order $\sqrt L$, yet (UC20) fails on a subsegment" occurs for every profile with $c u^2\le\psi(0)-\psi(u)\le Cu^2$, including $1-u^2$. Take one excursion of slope $\pm\delta$ with $\delta=L^{1/4}b^{-1/2}$ on two segments of length $b/2$, with $b\in[\sqrt L,\,L(\log 2L)^{-2\kappa_*-1}]$.
   - Repair: delete 2(c) from "yet every subsegment" onward, and the phrases "long connectors in multi-slab rerouting fail local slope control on Control C" (line 3), "on Control C" (line 167), "and accumulating flat-facet profiles such as Control C" (line 193), and "exclude Control C and" (line 224). The facet obstruction for Control C is already proved in `R14`, Proposition 5(2), and recorded with its scope by the track-3 referee; cite it there if needed.
2. **Major. Theorem 3(1)(b), lines 172 to 174, 193, 197 and 199, and line 3.**
   - The bound minimized in (CA22) is a model, not a consequence of `R29`. `R29`, Step 3, defines $F_R=\mathbb E[B\mid\mathcal F_{\Lambda_R}]$ for $R\ge n$ and lets $R\to\infty$ by Lévy's upward theorem. No rate for $\mathbb E|B-F_R|$ is proved there or in the report.
   - At $R=n$, the box-restricted Pisier term is at most $(n\int_0^{4(n+1)}Ar^{-\alpha}dr)^{1/2}\le C n^{1-\alpha/2}$. So the conclusion depends only on the posited error $An^2R^{-\alpha}$: an error of order $nR^{-\alpha}$ would give $O(n^{1-\alpha/2})$, which is sublinear.
   - Repair:
     - Label 1(b) "proved calculus inequality; its relevance to `R29` is heuristic, under the assumed truncation error $An^2R^{-\alpha}$".
     - Delete "so reaching (U2) via `R29` genuinely requires $\alpha>1/2$" at line 193 and "even after finite-box martingale truncation" at line 3. Replace them with "part 1(a) shows that (BU6) with its infinite-volume right side gives nothing when the coalescence tail is at least $c_0r^{-\alpha}$ with $\alpha\le1/2$".
     - Record as open: a bound on $\mathbb E|B^{\xi_*}(0,ne_1)-\mathbb E[B^{\xi_*}(0,ne_1)\mid\mathcal F_{\Lambda_R}]|$ with explicit dependence on $n$ and $R$.
3. **Major. Theorem 3(3), lines 187 to 191, 193, 195 and 203; line 3; Section 5, line 213; Section 6, line 224.** The hypothesis says the four inequalities are "the four scale inequalities of `arXiv:2001.08736v2`, Proposition 6.1". Two of its ingredients are not in the source.
   - (i) Inequality 1 is not in the source.
     - In the proof of Proposition 6.1, the fast-segment threshold is $\eta\sigma(\ell|y_\theta|/2)$ at the upper scale $\sigma$; see (6.18), the event $F^*_{M,i}$ and (6.21) to (6.23), pp. 39 to 41. The cost of a segment being fast is the probability bound $c_{10}/(\pi(\ell)^2\log\ell)$ of (6.23), with $\pi=\sigma/\sigma_-$.
     - Nothing restricts the threshold to $\sigma_-(\ell)$. Moreover, (3.5) on p. 14 gives only $C_7/(\pi(r)^2(1+\log\pi(r)))$ at scale $\eta\sigma_-(r)$, so thresholds at scale $\ell^{\chi_-}$ are not shown to have probability bounded below either.
     - With the source's $\tau=\eta\ell^{\chi_+}$, inequality 2 reduces to $k^{1-\chi_+}\ge c$ and holds automatically. The collapse of Step 3 therefore comes entirely from inequality 1.
   - (ii) The coalescence exponent $\alpha$ is not a parameter of Proposition 6.1. There, $n$ is the number of target-directed $2R$-geodesics with distinct entry points, and the block width is $n^{-\beta_0}\Delta(R)$ (p. 28, (5.6) to (5.9)). The identification $n=w_{\mathrm{blk}}R^{-\alpha}$ is the author's modeling.
   - (iii) In the source, A2 enters through $\pi$ being subpolynomial. This is used in (5.6), which requires $C_{44}(\pi(R)^2\log R)^{C_{45}}\le n$, and in (6.24). Under $\chi_-<\chi_+$ these constraints become polynomial, which is a different obstruction from (CA25).
   - Repair:
     - Rewrite the hypothesis as "a stylized parameter system modeled on Proposition 6.1", and state that inequalities 2, 3 and 4 are weakened necessary versions of (6.22) with (B.8), Lemma 5.7 with (B.61), and Claim 2.
     - Label inequality 1 and $n:=w_{\mathrm{blk}}R^{-\alpha}$ heuristic.
     - Replace "cannot produce a positive coalescence exponent" (line 193) and "restrict the transition-pigeonhole exponent" (line 3) by statements scoped to this system.
     - Delete "explaining why `arXiv:2001.08736v2` requires Assumption A2".
     - Record as open: whether the argument of Proposition 6.1, with threshold $\eta\sigma(\ell)$ and polynomial $\pi(r)=r^{\chi_+-\chi_-}$, closes with polynomially many geodesics in (5.6) and (6.24).
4. **Major. Theorem 2(3), lines 130 to 139; the scope paragraph at line 141; line 3; line 223.** (CA19) and the $N^{-1/3}$ pocket ceiling bound only the right side of (CA16) and of the union bound $|\Lambda^+|/N$. They are not obstructions to "local finite-energy shielding".
   - Proved by the referee. For every $M\ge3$, $N\ge1$ and every $u$ with $\mathbb P(\omega_0>u)>0$,
   $$
   p_N\le\frac{1}{M-1}+\mathbb P(Q_M\ge u)+\frac{1}{N\,\mathbb P(\omega_0>u)}. \tag{R1}
   $$
   - Proof of (R1).
     - Let $D:=(|\mathcal C_N(M)|-2)^+\le M-2$. By (CA15), $\mathbb E D\ge(M-1)p_N-1$.
     - On $\{\omega_{(M,-1)}>Q_M\}$, the argument of line 149 applies to every $r$ with $K_N(1)<K_N(r)<K_N(M)$, not only to one $r_*$.
     - For two such $r,r'$ with $K_N(r)<K_N(r')$, the vertices $v'_r=(K_N(r),N-1)$ and $v'_{r'}$ have disjoint ancestor sets. The reason: every leftmost cocycle geodesic through $v'_r$ continues to $(K_N(r),N)$, and before $v'_r$ it lies in columns at most $K_N(r)<K_N(r')$.
     - Hence the $D$ vertices $u_{\min}(v'_r)$ are distinct points of $\{2,\dots,M-1\}\times\{0\}$, each of mass at least $N$, and $\mathbb E[D\,\mathbf 1_{\{\omega_{(M,-1)}>Q_M\}}]\le(M-2)/N$.
     - The independence step of line 149 gives $\mathbb E[D\mathbf 1_{\{Q_M<u\}}]\,\mathbb P(\omega_0>u)\le(M-2)/N$. Moreover $\mathbb E[D\mathbf 1_{\{Q_M\ge u\}}]\le(M-2)\mathbb P(Q_M\ge u)$. Dividing by $M-1$ gives (R1).
   - Consequence for (CA19). For a law with $\mathbb E[(\omega_0^+)^q]<\infty$, the argument of line 161 bounds the right side of (R1) below only by $c\,\min_M(M^{-1}+M^q/N)\asymp N^{-1/(q+1)}$. For $q\in(2,3)$ this is below $N^{-1/4}$, so it does not block $\alpha\ge1/4$.
   - Consequence for the pockets. If the pocket event, like the event of 2(a), gives every middle class a finite ancestor set with $u_{\min}\in\Lambda^+$, the same count replaces $|\Lambda^+|/N$ by $|\Lambda^+|/((M_1-1)N)$. The zero-cost ceiling at $H\asymp M_1$ is then of order $N^{-1/2}$, not $N^{-1/3}$.
   - Repair:
     - Retitle part 3 "lower bounds for the specific estimates (CA16) and $|\Lambda^+|/N$".
     - At line 141 and line 223, replace "row-$(-1)$ blocking … cannot … beat $N^{-1/(q+2)}$" and "characteristic-slope pockets … cannot beat $N^{-1/3}$" by the same statements about (CA16) and the union bound.
     - Either add (R1) and its pocket analogue, with the ceilings $N^{-1/(q+1)}$ and $N^{-1/2}$, or state that those sharper counts are not addressed.
     - For `RULED-OUT.md`, the exact scope is: union-bound estimates of the form (CA16) or $|\Lambda^+|/N$. Shielding as such is not ruled out.
5. **Major. Line 139, Theorem 2(3)(b), second sentence.**
   - What follows from $\mathbb P(\mathcal S_{\Lambda^+})\le|\Lambda^+|/N$, (CA15) and the independence of $\mathcal H_{<0}$ from $\mathcal F_{\ge0}$ is $p_N\le\frac{1}{M_1-2}+\mathbb P(\mathcal B_{\ge0}^c)+\frac{|\Lambda^+|}{N\,\mathbb P(\mathcal H_{<0})}$.
   - Under the stated hypothesis $|\Lambda^+|\ge c_0M_1H$, this right side is at least the displayed one, so the displayed inequality with $c_0M_1H$ does not follow.
   - Repair: display the bound with $|\Lambda^+|$, then use $|\Lambda^+|\ge c_0M_1H$ only in the ceiling, that is, in the lower bound of the zero-cost right side.
6. **Major. Line 139 (the clause "as required at $t_*\in\mathcal E_{\mathrm{curv}}(F)$ … $\Delta^*(M_1,H)$"), line 108 (the header) and line 3.**
   - The symbol $\Delta^*(M_1,H)$ appears only here and is never defined. The necessity of $H\ge c_1M_1$ is not proved.
   - Repair: either define $\Delta^*$ and prove the necessity, or label the clause heuristic.
   - In the second case, the reliance of Theorem 2(3)(b) on `arXiv:2611.33433v1` stated at line 108 and line 3 disappears from every proved statement. Say so.
7. **Major, attribution. Line 141, scope of Theorem 2, and line 3.** Two refereed results give power-law tails in subcases of (CA17) and (CA18), and the report does not cite them.
   - `R31`, Theorem 3, (CE16), gives $C r^{-1/4}\log(2+r)$ for the same quantity at every $t_*\in\mathcal D$ when $F=\mathrm{Unif}[0,1]$. This is a bounded law with $\mathbb P(\omega_0=b)=0<p_c$, covered by (CA18).
   - `R14`, Theorem 2(3), refereed after Round 2 (`checks/README.md`, line 51), gives $C r^{-1/4}\log(2+r)$ at every $\xi_*\in\mathcal D$ for Testbeds 1A and 1B with $\varepsilon\in[0,1]$, bounded or Gaussian $V_v$ and a log-concave law with the stated sub-Gaussian bound. This is for the pair $(0,0),(-1,1)$.
     - Proved by the referee: by $T_{(1,-1)}$-stationarity and the planar ordering of leftmost cocycle geodesics, $\Gamma_{e_1}^{\mathrm{left},\xi_*}$ lies between $\Gamma_0^{\mathrm{left},\xi_*}$ and $\Gamma_{(1,-1)}^{\mathrm{left},\xi_*}$. So that bound controls coalescence of $0$ and $e_1$, up to the change from coalescence distance to the size of the symmetric difference.
   - Repair: in the scope paragraph, cite both results with these locators. State that (CA17) and (CA18) are the best bounds known here only for the laws outside these cases: bounded laws other than $\mathrm{Unif}[0,1]$, Testbed 1A with non-log-concave $V_v$ or with $\varepsilon>1$, and Testbed 1B with $\varepsilon>1$. Also state that no earlier quantitative rate was found for those laws. "Unconditional quantitative version of Ahlberg and Hoffman" may stay. Add that Ahlberg and Hoffman, p. 3, state that their results are qualitative.
8. **Minor. Line 159, part 2(c) at $t_*<1/2$.**
   - The "coordinate-exchanged" kernel is used but not defined. Repair: define $m'(w,u_0)=\mathbf 1_{\{|\mathcal A(w)|<\infty,\,u'_{\min}(w)=u_0\}}$, where $u'_{\min}(w)$ has minimal first coordinate and then minimal second coordinate. State that the proof of 2(a) applies verbatim.
   - The column versions of (CE13) and (CE14) are used without a statement. Repair: state that they follow from `R31`, Theorem 2, by the reflection $(x,y)\mapsto(y,x)$, which maps $t_*$ to $1-t_*$ and $T_{\mathrm{vert}}$ to $T_{\mathrm{horiz}}$.
9. **Minor. Line 159, wording.** "the first row-$(\sigma_2N)$ exit height of $\Gamma_{(1,K)}^{\mathrm{left},\xi_*}$ at column $1+N$ is at most $K+\sigma_2N$" is garbled. Replace it by "the largest height at which $\Gamma_{(1,K)}^{\mathrm{left},\xi_*}$ visits column $1+N$ is at most $K+\sigma_2N$".
10. **Minor. Line 163.**
    - "$\sum_{i=3}^{2+L}(\omega_{(i,-1)}-m_0)>\frac12(\mu_1-m_0)L-m_0$" should read "$>\frac12(\mu_1-m_0)L$": the sum has $L$ terms. The written form does not follow when $m_0<0$.
    - The Chernoff step after the correction is unchanged.
11. **Minor. Lines 3, 141 and 223.**
    - "for sub-exponential laws" is ambiguous. Replace it by the hypothesis of (CA20): "for every bounded law and for Testbeds 1A, 1B and 2".
    - "caps at logarithmic rates for row-$(-1)$ blocking" (line 223) and "cannot decay slower than exponentially" (line 141) are not derived from (CA20). Either derive the bound $\inf_{M_1}\big(\frac1{M_1-1}+\frac{e^{c_1M_1}}{C_1N}\big)\ge c/\log N$ for estimates of that form, or label the sentence heuristic.
12. **Minor. Line 3 and line 108.** "every statement and every proof step labeled as proved" must be changed. After issues 2, 3 and 6, the following clauses are heuristic:
    - the interpretation of 3(1)(b);
    - inequality 1 and $n:=w_{\mathrm{blk}}R^{-\alpha}$ in 3(3);
    - the $\Delta^*$ clause of 2(3)(b).
13. **Minor. Lines 187 and 195, locators.**
    - Claim 2 of Alexander is stated on p. 35 and proved on p. 36. Lemma 5.7 is on p. 30 and Proposition 6.1 on p. 31; add both to the page list at line 195.
    - `N/sources.md` at `bcd5d6e`, line 78, does not list Proposition 6.1, (3.5), (6.22), (6.23), (B.8) or (B.61) among the checked locators of `arXiv:2001.08736v2`. The coordinator may add them.
14. **Minor. Lines 195 and 201.**
    - "(HT11)" does not exist in `N/h1-testbed/REPORT.md` at `bcd5d6e`. The bound used is Theorem 1(4), proved in Step 4: $\nu_{\mathrm{st}}([t-h,t+h])\ge c(t)/(2\log_2(1/h))$ for $h\in(0,h_0(t)]$, with $h_0\le1/4$.
    - Repair: cite it so, and set $c_{\mathrm{st}}(t_0):=c(t_0)/2$.
15. **Minor. Lines 181 and 193, scope of 2(b).**
    - (CA24) is a proved consequence of `R31`, Proposition 5.1(2).
    - The passage from $1/w$ to a coalescence exponent is `R31`, Remark 5.2(1), which is labeled heuristic there.
    - Repair: write "within the parameter system of `R31`, Proposition 5.1(2), whose link to coalescence exponents is heuristic (`R31`, Remark 5.2(1))".
16. **Minor. Line 169.**
    - The header claims "zero reliance on `arXiv:2507.08757v2`", yet part 1 uses $\Gamma^{\mathrm{left},\xi_*}$ built from $B^{\xi_*}$.
    - Repair: state, as in the header of Theorem 2, that the canonical-space cocycle rests on `arXiv:2507.08757v2`, Theorem 3.10, and that the statement holds on $(\widehat\Omega,\widehat{\mathcal S},\widehat{\mathbb P})$ for the cocycle of `arXiv:1908.09040v3`, Theorem A.1.
17. **Minor. Lines 172 and 174.** The objective is written with $A\min(1,r^{-\alpha})$ in the text and with $\min(1,Ar^{-\alpha})$ in (CA22). Use one form; the proof at line 199 works for both, with $c_{\mathrm{box}}=\min(\sqrt{c_1},A)$.

## What remains open or unchecked

- Not checked: Section 2 and Theorem 1, assigned to the other referee.
- Not opened:
  - the locators in `arXiv:2507.08757v2` (Theorem 3.10(b), p. 13) and `arXiv:1908.09040v3` (Theorem A.1(b), p. 49), and Pimentel, `arXiv:1307.7769v2`, Section 2.6;
  - `arXiv:2611.33433v1`, Theorem 2.1;
  - `N/power-variance/REPORT.md` and `N/shape-ac/REPORT.md`. The facts about $f_{\mathrm{st}}$ used in Theorem 3(2)(b) were checked only against `R34`, Theorem 1(4).
- Alexander's own proof of Proposition 6.1 was not checked. I checked only the correspondence of the report's four inequalities to the cited equations.
- (R1) of issue 4 is proved here for the event of Theorem 2(2)(a). Its pocket analogue is conditional on the pocket construction giving every middle class a $u_{\min}$ in $\Lambda^+$. Whether (R1) is attained for heavy-tailed $L^q$ laws needs an upper bound on $\mathbb P(Q_M\ge u)$ at $u\asymp M$, which is not proved.
- The literature search for earlier quantitative coalescence bounds was not exhaustive.
- Open statements to record:
  - a quantitative truncation rate for $\mathbb E|B^{\xi_*}(0,ne_1)-\mathbb E[B^{\xi_*}(0,ne_1)\mid\mathcal F_{\Lambda_R}]|$ (issue 2);
  - whether Alexander's argument closes with polynomial $\pi$ (issue 3);
  - whether (R1), or shielding with a sharper count, yields $p_N\le CN^{-\alpha}$ with $\alpha\ge1/4$ for some law in the scope of Theorem 2 (issue 4).

## Wind-down

The wind-down request came after the report was written. Every one of the seven claims had already received a verdict; none is marked not checked. Where I stopped: the items listed as not opened in the section above, which were never part of the verdicts.

Referee report stopped at wind-down.
