# Delta check of result 19, `N/h1-testbed/REPORT.md`, at commit `3beeb5f`

Here `N` is `work/numerics-busemann-brownian/neon-open-questions`.

## What was checked

I read every file at commit `3beeb5f` with `git show 3beeb5f:<path>`.

- `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, entries `RO-1` to `RO-16`, with `RO-10`, `RO-15` and `RO-16` read closely because `REPORT` cites them.
- `N/h1-testbed/REPORT.md`, lines 1 to 315, in full.
- The diff `git diff f2aae22 3beeb5f -- N/h1-testbed/REPORT.md`: 58 insertions and 56 deletions. The changed lines, in the numbering at `3beeb5f`, are 3, 13, 17 to 19, 23, 29, 57, 59, 61, 65, 78, 102, 106, 126, 128, 132, 134, 136 to 137, 145, 147, 152, 157, 159, 161, 165, 175, 181, 187, 193, 196, 212, 217 to 218, 220, 222, 224, 226, 228, 230, 238, 242, 244, 254 to 255, 259, 261, 263, 270 to 271, 275, 278, 280, 284, 286, 294 and 306. Lines 147 and 263 are new.
- `N/h1-testbed/corrections-2026-12-07.txt`, 49 lines.
- The referee reports of M1, `checks/2026-12-07-h1-testbed-part-1-referee.md` (1 major and 15 minor issues), and of M2, `checks/2026-12-07-h1-testbed-part-2-referee.md` (6 major and 15 minor issues). Neither file exists at `f2aae22`. Both were added in `780aace`, so I read them at `3beeb5f`. They review the report as it stood at `f2aae22`.
- Background reports at `3beeb5f`:
  - `R19`, `N/power-variance/REPORT.md`: Theorem 4(3) and Step 3 of its proof, lines 287 and 310.
  - `R29`, `N/busemann-upper/REPORT.md`: Theorem 1(1) to (3), with (BU2) to (BU4), lines 21 to 36.
  - `R31`, `N/coalescence-exit/REPORT.md`: Theorem 1(1) to (3), lines 21 to 58; the header of Theorem 2 and (CE12), lines 88 to 91; Theorem 3, lines 140 to 142; Theorem 4, Obstructions 1 to 3, lines 203 to 212.
  - `R32`, `N/testbeds-refereed/REPORT.md`: only (TR3), line 30.

  These four files changed after the versions their referees accepted: `R19` since `3045178` at lines 256, 273 and 275; `R29` since `1aa3e82` at six lines; `R31` since `a4065f7` at fifteen lines, among them lines 205 and 207 in Obstruction 2; `R32` since `8ff66d4` at nine lines. Result 19 quotes the `3beeb5f` versions, so I checked its quotations against those. In `R31`, Obstruction 2, the edits narrow the conclusion from "Theorem 1(3) fails whenever" to "Theorem 1(3), read at width", and they require the tilts to lie in $\mathcal D$. Result 19 quotes the narrowed form. I did not check whether these post-acceptance edits were refereed.
- Sources in `N/sources/`, converted to text with `pdftotext` in a scratch folder outside the repository. Locators are given by printed page.
  - Merlevède, Peligrad and Utev, `arXiv:math/0601315v2`: Proposition 25 on p. 25; Propositions 26 and 27 with (51) to (55) on p. 26; Corollary 28 on p. 26; (38) on p. 16; Proposition 34 on p. 31.
  - Zhang, `arXiv:math/0610511v1`: (1.1) on p. 2.
  - Bradley, `arXiv:math/0511078v1`: (1.1) to (1.12) on pp. 108 to 109.
  - Seppäläinen, `arXiv:1709.05771v3`: Definition 4.1 and (4.3) on p. 24; Theorem 4.2 on p. 25; (4.10) to (4.18) on pp. 26 to 27; Theorem 5.1 and (5.11) to (5.13) on p. 43; Remark 5.5 and (5.16) on p. 44.
  - Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:1908.09040v3`: (1.1) on p. 5; (2.5) on p. 8; Theorem A.1(a) to (l), Remarks A.2 and A.3, Theorem A.4(a) to (e), Remark A.5, (A.5) and Lemma A.6, on pp. 49 to 51.
  - Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00860v3`: Definitions 3.1 and 3.2; Theorem 3.3(i) to (v) on pp. 14 to 15; Theorem 3.4 with (3.9) and (3.10), Remark 3.5 and Lemma 4.1(a) on p. 16; Lemma 4.1(b) and the definition of cocycle geodesics on p. 17; (4.2), Lemma 4.2 and Theorem 4.3 on p. 18.
  - Auffinger, Damron and Hanson, `arXiv:1511.03262v2`: Section 4.4.2, Theorem 4.19 and its proof, on pp. 92 to 94.
  - Seppäläinen and Shen, `arXiv:1911.03792v4`: (2.2), (2.3) and Theorem 2.1 on p. 5; Theorems 2.2 and 2.3, Corollary 2.4, Remark 2.5 and Corollary 2.6 with (2.6) on p. 6.
  - Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:2507.08757v2`: Theorem 3.10 and Corollary 3.13 on p. 13.
  - The two remaining sources were opened only to confirm what `REPORT` cites from them: `arXiv:1510.00859v2`, Theorem 3.1, and `arXiv:2611.33433v1`, Theorem 2.1.

I downloaded nothing, ran no numerics, and opened no code, data or figures.

## Verdicts

### Claim 1. M1's issues

Accepted after repairs 1 and 2 below, both minor. All sixteen issues are repaired: fifteen as asked, and Issue 16 differently and correctly.

M1, Issue 1, major. Repaired as asked, and the new link was checked in full.

- What changed:
  - Line 128 now ends with M1's part (a) text. Two locators differ from M1's wording: "in Step 3" replaces "at line 112", and "By the first alternative proved above" replaces "By part 4 and Issue 16".
  - Line 59 carries parts (b) and (d), and line 3 carries part (c).
- The steps of the new link, each checked, proved:
  - Notation. Write $\sigma_*:=(1-t_*)/t_*$, so $t_*=1/(1+\sigma_*)$. Step 3, line 97, sets $y_b\ge\sigma_*k+W$, $y_a\le\sigma_*(k-M)-W$, and the requirement $W\ge2\sigma_*$. Line 110 sets $x_1=k-M-1$ and $x_2=k-1$.
  - The left window, from $W\le k$. The value $s_1$ is the direction of $(x_2,y_b)$. We have $s_1\le k/(k+\sigma_*k+W)$, and $t_*-k/(k+\sigma_*k+W)=t_*(W/k)/(1+\sigma_*+W/k)\ge t_*^2W/(2k)$, because $1+\sigma_*+W/k\le2(1+\sigma_*)$.
  - The right window. Put $K:=k-M-1$. The value $s_2$ is the direction of $(x_1,y_a)$, and $y_a\le\sigma_*(K+1)-W$. Since $W-\sigma_*\ge W/2$, we get $s_2\ge1/(1+\sigma_*-W/(2K))$, so $s_2-t_*\ge t_*^2W/(2K)\ge t_*^2W/(2k)$.
  - Concavity. Write $g(x,y)=(x+y)f(x/(x+y))$, so the one-sided partial derivatives are $\partial_x^\pm g(x,y)=\mu_1^\pm(x/(x+y))$. The secant slope on row $y_b$ is at least $\partial_x^-g(x_2,y_b)=\mu_1^-(s_1)$. The secant slope on row $y_a$ is at most $\partial_x^+g(x_1,y_a)=\mu_1^+(s_2)$.
  - The identity. We have $d\mu_1=-(1-u)\,d\nu$. Taking the left derivative at $s_1$ and the right derivative at $s_2$ gives the closed interval $[s_1,s_2]\supset[t_*-h,t_*+h]$.
  - The $D$ terms. In the display of line 112 they are $-D(x_2,y_b)+D(x_1,y_b)+D(x_2,y_a)-D(x_1,y_a)$. Dropping the two nonnegative terms, and bounding the other two by (CE12) and (TR3) with $|(x_2,y_b)|_1,|(x_1,y_a)|_1\le k+y_b$, gives the stated error $\frac{2C_0}{M}\sqrt{(k+y_b)\log(2+k+y_b)}$. For $W\asymp k^{3/4}(\log(2k))^{1/4}$ this error is $O(k^{-1/4}(\log(2k))^{1/4})$, and for $W=k^\theta$ it is $O(k^{1/2-\theta}(\log(2k))^{1/2})$. Both are $o(1/\log(2k))$ when $\theta\in(1/2,1)$.
  - The main term. Since $h=t_*^2W/(2k)\in[t_*^2/(2k),t_*^2/2]$, we get $\log_2(1/h)\le\log_2(2k/t_*^2)$, and $1-s_2\ge(1-t_*)/2$ for large $k$. Hence the main term is at least $c'(t_*)/\log(2k)$.
- The bound $\nu_{\mathrm{st}}([t-h,t+h])\ge c(t)/(2\log_2(1/h))$ for every $h\le h_0(t)$, at line 128, checked against `R19`, lines 287 and 310, proved:
  - The scale and the mass are $h_m=2^{-r-1}4^{-2^m}$ and $2^{r/2}2^{-m}$.
  - We have $\log_2(1/h_m)=r+1+2^{m+1}\ge2^{m+1}$ and $\log_2(1/h_{m+1})\le2\log_2(1/h_m)$.
  - Interpolating on $[h_{m+1},h_m]$ by monotonicity gives the bound with $c(t)=2^{r/2+1}$ and $h_0(t)=h_1=2^{-r-5}\le1/4$.
- The scope at line 59 is correct:
  - The class excluded is $\nu([t_*-h,t_*+h])\ge c/\log(1/h)$.
  - The middle-thirds Cantor measure is outside the obstruction.
  - $f_{\mathrm{st}}$ is not known to be a profile.
  - The second alternative is stated as a property of $\nu_{\mathrm{st}}$ only.
- The wider class at line 3, local mass decaying more slowly than every power of $h$, is also justified. The inequality "telescoped mean $\ge(1-s_2)\,\nu([t_*-h,t_*+h])-\frac{2C_0}{M}\sqrt{(k+y_b)\log(2+k+y_b)}$" proved at line 128 uses no property of $\nu_{\mathrm{st}}$. It holds for every law of the four classes and every $t_*\in(0,1)$, and $h$ is a power of $k$ up to logarithms.
- Repairs 1 and 2 below concern the dependence of $k_1$ on $\theta$, and the width of Step 3, which is undefined when (AC) fails.

The other issues of M1:

- Issue 2, minor. Repaired as asked, at line 3.
- Issue 3, minor. Repaired as asked, at line 13.
- Issue 4, minor. Repaired as asked, at lines 29, 61 and 65.
- Issue 5, minor. Repaired as asked, at line 59.
- Issue 6, minor. Repaired as asked, at line 59. The locators were checked: `arXiv:1510.00860v3`, Lemma 4.1(a), p. 16, and Theorem 4.3, p. 18, which is stated for every tie-breaking rule $\mathfrak t\in\{e_1,e_2\}^{\mathbb Z^2}$.
- Issue 7, minor. Repaired as asked, at line 61.
- Issue 8, minor. Repaired as asked, at line 61. The locator `arXiv:1511.03262v2`, Theorem 4.19 and its proof, pp. 92 to 93, was checked: the statement is on p. 93, and the proof runs to p. 94.
- Issue 9, minor. Repaired as asked, at line 65.
- Issue 10, minor. Repaired as asked, at line 65. Membership $t_*\in\mathcal E_{\mathrm{curv}}(F)$ on $\mathcal D_{\mathrm{AC}}$ is now proved directly, without `R29`'s line.
- Issue 11, minor. Repaired as asked, at line 65. The locators were checked: Theorem 3.3(iii), p. 15, gives $B^{\xi}_+=B^{\xi}_-$ when the gradients agree, and Theorem 3.4 with (3.9) and (3.10), p. 16, gives the identification with the Busemann limit.
- Issue 12, minor. Repaired as asked, at line 102.
- Issue 13, minor. Repaired as asked, at line 78.
- Issue 14, minor. Repaired as asked, at line 106.
- Issue 15, minor. Repaired as asked, at line 126.
- Issue 16, minor. Repaired differently and correctly, at lines 57 and 128. M1 asked for the bound along $h_m$ with $c(t)/\log_2(1/h_m)$. `REPORT` proves the stronger bound $c(t)/(2\log_2(1/h))$ for every $h\le h_0(t)$, with explicit $c(t)$ and $h_0(t)$, and gives the second alternative at every such $h$. It also replaces "because $\nu_{\mathrm{st}}$ is atomless" by the first alternative at $\underline t_*$, as asked.

### Claim 2. M2's issues

Accepted after repairs 3 to 7 below, all minor. All twenty-one issues are repaired: twenty as asked, and the last clause of Issue 6 differently and correctly.

M2, Issue 1, major. Repaired as asked:

- At line 157, "every exposed differentiability direction" is replaced by "every $t_*\in\mathcal E_{\mathrm{curv}}(F)$", with the reliance on the preprint stated.
- The header at line 136 has the exception for the last assertion of part 2.
- Line 3 states the reliance.
- I checked the quotation against `R29`, Theorem 1(2), lines 31 to 34, which covers $\mathrm{Unif}[0,1]$ and the three-point law, and against the reliance stated in `R29`'s header, line 21.

M2, Issue 2, major. Repaired as asked:

- Line 193 now states that the zero-time term is strictly negative and possibly $-\infty$. It adds that membership in $\mathbb D^{1,2}$ is not proved, and that the energy in the weight coordinates is infinite by Theorem 3(1) at $n=1$.
- Line 217 now places the term in $[-\infty,0)$.
- Line 220 states that applying the Ornstein–Uhlenbeck identity is open.
- Line 3 matches.

M2, Issue 3, major. Repaired as asked:

- At line 220 the necessity clause is replaced by M2's two non-bounds, and the examples are called abstract.
- `RO-15` is cited.
- The width $r^{1-2\alpha}$ is labelled "we expect, but do not prove".

M2, Issue 4, major. Repaired as asked, by the second of M2's two routes, now written in full at lines 226 to 230. The hypotheses at lines 196 and 212 now read "$\operatorname{Var}(\omega_0)>0$ and $\mathbb E|\omega_0|^p<\infty$ for some $p>2$". These are exactly the hypotheses (1.1), p. 5, of `arXiv:1908.09040v3`. I checked the new proof of (H1T18) step by step. Every step is proved.

1. The event $\Omega_1$ with $\mathbb P(\Omega_1)=1$. Its inputs are the following parts of `arXiv:1908.09040v3`, all verified against the source:
   - (2.5), p. 8;
   - Theorem A.1(l), p. 50, which gives the Busemann limit (2.5) when the endpoints of $U_\xi$ lie in $\mathcal D$; here $U_{\xi_*}=\{\xi_*\}$;
   - Theorem A.1(k), which gives $B^{\xi\pm}=B^\xi$ for $\xi\in\mathcal D$;
   - Theorem A.1(i), which gives no ties for continuous $F$;
   - Theorem A.1(c), which gives integrability;
   - Theorem A.4(e) and Remark A.5, p. 51.

   The limits are functions of $\omega$, and the $\omega$-marginal of $\widehat{\mathbb P}$ is $\mathbb P$, so $\Omega_1$ is a Borel subset of $\Omega$ of full $\mathbb P$-measure. This is why the header at line 195 needs neither `arXiv:2507.08757v2` nor `arXiv:2611.33433v1`, and the header is correct.
2. Closure of $\Omega_1$ and of $\Omega_1^+$ under replacing $\omega_x$. Every up-right path from a point of a box leaves the box through its outer boundary. For each outer boundary vertex $w$, the vertex $x$ is not $\ge w$, so $G'_{w,v_N}$ does not involve $\omega_x$. The limit therefore exists after the modification. It follows that $\Omega_1\in\sigma(\omega_y:y\ne x)$ and $\Omega_1^+\in\sigma(\omega_y:y\in Q_0\setminus\{x\})$.
3. The representation $\max(C_u,D_u+s)$:
   - $C_{(0,0)}$ and $D_{(0,0)}$ are measurable with respect to $Q_0\setminus\{x\}$, because every path from $(0,0)$ and every reachable boundary vertex lies in $Q_0$.
   - In the case analysis, $C_{(0,0)}=-\infty$ only when $x=(0,0)$.
   - In all other cases, paths avoiding $x$ exist, because $R=\max(n,x_1,x_2)\ge1$.
4. The identity for $\widetilde S_n(\omega^{(x,s)})-\widetilde S_n(\omega^{(x,s_0)})$, for all real $s_0,s$ on $\Omega_1$. It follows from $\frac{d}{ds}\max(C,D+s)=\mathbf 1_{\{s>C-D\}}$ for almost every $s$, with absolute continuity. M2's objection to "Lebesgue-almost every $t$" no longer applies, because the identity is now deterministic on $\Omega_1$.
5. The version of $Z_n$:
   - Tonelli's theorem on the product $\mathbb P=\mathbb P_{Q_0^c}\otimes\mathbb P_{Q_0}$ gives $\mathbb P(\Omega_0')=1$.
   - $\Omega_0'$ is closed under changing $\omega_x$, because $\Omega_1$ is closed and $|\widetilde S_n(\omega^{(x,s)})-\widetilde S_n(\omega)|\le|s-\omega_x|$.
   - Fubini's theorem applies to a bounded integrand on a bounded interval.
   - $s^*_{(0,0)}$ does not depend on $\omega_{Q_0^c}$ on $\Omega_1\subset\Omega_1^+$.
6. Differentiability. The function $t\mapsto\mathbb P_{\omega_{Q_0^c}}(s^*_{(-n,0)}<t)$ is left-continuous, with a jump of size $\mathbb P_{\omega_{Q_0^c}}(s^*_{(-n,0)}=t)$ at $t$. The fundamental theorem of calculus applies at each continuity point of the integrand.
7. The almost sure statements. $s^*_{(-n,0)}$ is $\sigma(\omega_y:y\ne x)$-measurable, including off $\Omega_1$, since $\Omega_1$ lies in that $\sigma$-algebra. Since $\omega_x$ is independent of the other coordinates and $F$ has no atoms, $\mathbb P(s^*_{(-n,0)}=\omega_x)=\mathbb E[F(\{s^*_{(-n,0)}\})]=0$, and likewise for $s^*_{(0,0)}$.
8. Identification with geodesic indicators:
   - Recovery follows from $G'_{z,v_N}=\omega_z+\max(G'_{z+e_1,v_N},G'_{z+e_2,v_N})$.
   - Summing cocycle increments along a cocycle geodesic up to its first exit shows that its prefix attains $\max(C_u,D_u+\omega_x)$.
   - Hence a strict inequality between $\omega_x$ and $s_u^*$ forces the geodesic to visit $x$ or to avoid it.

The only constant is the Lipschitz constant $1$. `REPORT`, line 222, credits the method to `R29`, Theorem 1(1), (BU2) and (BU3). I know of no published statement of (H1T18) for the quadrant conditional expectation of a Busemann increment.

M2, Issue 5, major. Repaired as asked:

- Line 280 adds the `RO-10` sentence verbatim.
- Line 3 cites `RO-10`.
- Line 254 says that the $\mathrm{Exp}(1)$ statement uses only published sources.

M2, Issue 6, major. Repaired as asked at lines 270 and 254. At line 278 it is repaired differently and correctly.

- Line 270 quotes `R31`, Theorem 4, Obstruction 2, with its hypothesis $t_*\in\mathcal E_{\mathrm{curv}}(F)$, its reliance on the preprint, its i.i.d. walk and tilt hypotheses, and its conclusion. I checked this against `R31`, lines 205 to 208.
- Line 254 records the reliance.
- At line 278, M2 asked for the full scope. `REPORT` writes the condensed form "the i.i.d. comparison-walk route of `R31`, Theorem 1(3), at width $W_N\ge N^{3/4}$ with tilts of order $W_N/N$". This is accurate, and line 254 carries the reliance on the preprint.

The minor issues of M2:

- Issue 7. Repaired as asked, at lines 17 to 19. The trapezoid sentence asked for is new line 147, and its proof is added at line 181. I checked that proof:
  - $\widetilde S_n=-V_n+R_n$, where $R_n$ is the difference of the two centered diagonal increments, of displacements $(2n,2n)$ and $(n,n)$.
  - Hence $\|R_n\|_2\le\sqrt{C_{\mathrm{exp}}}((2n)^{1/3}+n^{1/3})=C_Rn^{1/3}$.
  - $V_n$ is $\mathcal G_n^+$-measurable.

  The locators match the source, except one page, repair 3 below.
- Issue 8. Repaired as asked, at lines 134 and 175. Bradley's (1.9) is on p. 109.
- Issue 9. Repaired as asked, at lines 137 and 165. M2's own text names the constant "$C(1/2,0)$", which Theorem 5.1 does not define; repair 4 below.
- Issue 10. Repaired as asked, at lines 152 and 187.
- Issue 11. Repaired as asked, at lines 3 and 159.
- Issue 12. Repaired as asked, at lines 132 and 159. The restriction to $\mathrm{Unif}[0,1]$ and $\mathcal N(0,1)$ matches `R31`, Theorem 3, line 140.
- Issue 13. Repaired as asked, at lines 193 and 238.
- Issue 14. Repaired as asked, at line 238, with the following steps checked:
  - The identification $\Gamma_u=b^{1/2,u}$ comes from Theorem A.4(e), p. 51, and `arXiv:1911.03792v4`, Theorem 2.1, p. 5.
  - At $\rho=1/2$, (2.2) and (2.3) give $v_N=(\lfloor N/4\rfloor,\lfloor N/4\rfloor)$.
  - The choices $N=8r+8$ and $\delta_N=nN^{-2/3}$ satisfy $N\ge N_{\mathrm{SS}}$, $N^{-2/3}\le\delta_N\le\delta_{\mathrm{SS}}$ and $\lfloor\delta_NN^{2/3}\rfloor=n$.
  - We have $\lfloor N/4\rfloor-n=2r+2-n>r$ for $r\ge n$.
  - Corollary 2.4(i), p. 6, then gives $C_{\mathrm{SS}}n(8r+8)^{-2/3}$, whose sum over $r$ diverges.
- Issue 15. Repaired as asked, at line 242. M2's page number is wrong; repair 5 below.
- Issue 16. Repaired as asked, at lines 218 and 244. One equality in the new text omits finitely many terms; repair 6 below.
- Issue 17. Repaired as asked, at lines 255, 263, 278, 284 and 286. The invariance sentence at line 278 comes from M2's remark, and one locator is missing; repair 7 below.
- Issue 18. Repaired as asked, at lines 3, 271, 275, 278 and 294. I checked the Testbed 1B integration by parts at line 294: $\int_0^\infty e^{-x}\Phi(-x/\varepsilon)\,dx=\frac12-e^{\varepsilon^2/2}\Phi(-\varepsilon)$.
- Issue 19. Repaired as asked, at line 270. The wording matches `R31`, Theorem 1(2), line 26.
- Issue 20. Repaired as asked, at lines 3 and 23.
- Issue 21. Repaired as asked, at lines 161, 222 and 280.

### Claim 3. Every other changed line

Accepted. Every changed line lies in the scope stated by `corrections-2026-12-07.txt`, except lines 145 and 261. Each of these changes only the closing "\,." of a display, (H1T14) and (H1T24), to "\,,", because the sentence now continues on the new lines 147 and 263. Both changes are correct. Every changed line in scope corresponds to a repair listed in the corrections file. I checked each change as part of the entries above.

### Claim 4. Result 19 as a whole

Accepted after the minor repairs 1 to 8 below. With the repairs at `3beeb5f`, every claim the referees accepted still stands:

- Theorem 1(1) to (3), conditional on (AC), and Theorem 1(4), proved.
- Theorem 2, proved.
- Theorem 3, proved for every continuous law with $\operatorname{Var}(\omega_0)>0$ and $\mathbb E|\omega_0|^p<\infty$ for some $p>2$.
- Theorem 4, proved.

No major issue remains.

Reliance on `arXiv:2611.33433v1`, Theorem 2.1, p. 6. It enters exactly twice, each time only for the nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$:

1. In the last assertion of Theorem 2(2), at line 157, quoted from `R29`, Theorem 1(2), for $\mathrm{Unif}[0,1]$ and the three-point law. This is stated at lines 3, 23 and 136.
2. In Theorem 4(2), at line 270, quoted from `R31`, Theorem 4, Obstruction 2. This is stated at lines 3, 23 and 254.

Theorem 1 does not use the preprint. The directions $t_*$ lie in $\mathcal D_{\mathrm{AC}}$, and line 65 proves $\mathcal D_{\mathrm{AC}}\subset\mathcal E_{\mathrm{curv}}(F)$ directly. So the comparisons at line 59 with `R28`, `R30`, `R31` and `R32` at these points are nonvacuous under (AC) without the preprint. `R31`, Theorem 2(3), at line 59, is quoted only as the bound being improved, not as a proof input. Theorem 3 does not use the preprint, by step 1 above.

The other preprint, `arXiv:2507.08757v2`, enters only Theorem 4(1) for general continuous laws, as stated at lines 23 and 254. The extended-space cocycle of the published `arXiv:1908.09040v3`, Theorem A.1, is the stated alternative. I checked the locators Theorem 3.10 and Corollary 3.13, p. 13.

## Issues

1. Minor, lines 57 and 128. For $W=k^\theta$, the threshold $k_1$ depends on $\theta$ as well as on $t_*$. The requirements $W\ge2\sigma_*$, $1\le M\le k/4$, $y_a\ge1$ and $h\le h_0(t_*)$ all depend on $\theta$, and so does the requirement that the error $O(k^{1/2-\theta}(\log(2k))^{1/2})$ be at most half the main term. Repair: at both lines, write "for every $k\ge k_1(t_*,\theta)$" for $W=k^\theta$, and "$k\ge k_1(t_*,C)$" for the width in repair 2.

2. Minor, lines 57 and 128. "for the width of Step 3" at line 57, and "for the choice of $W$ in Step 3" at line 128, refer to $W=\lceil C''_{\mathrm{exit}}k^{3/4}(\log(2k))^{1/4}\rceil$ with $C''_{\mathrm{exit}}=2C'_{\mathrm{exit}}$ from part 1, line 97. That constant is defined only under (AC) at $t_*\in\mathcal D_{\mathrm{AC}}$. The measure $\nu_{\mathrm{st}}$ is purely singular, so (AC) fails for $f_{\mathrm{st}}$ and $\mathcal D_{\mathrm{AC}}=\emptyset$. Repair: in both places, replace the phrase by "for $W=\lceil Ck^{3/4}(\log(2k))^{1/4}\rceil$ with every fixed $C>0$, the form of the width in Step 3,". The proof is unchanged, because the error term is $O(k^{-1/4}(\log(2k))^{1/4})$ for every $C>0$.

3. Minor, line 18. "`arXiv:math/0601315v2`, Proposition 34, equation (38), p. 31": equation (38) is displayed on p. 16. Proposition 34 is on p. 31 and assumes (38). Repair: "Proposition 34, p. 31, under condition (38), p. 16".

4. Minor, line 165. "$C_{\mathrm{exp}}:=4^{2/3}C(1/2,0)$". `arXiv:1709.05771v3`, Theorem 5.1, p. 43, fixes $a_0>0$ and gives $C=C(\rho,a_0)$ for all $(m,n)$ with $\kappa_N\le a_0N^{2/3}$, so $a_0=0$ is not covered. Since $\kappa_N=0\le N^{2/3}$, the value $a_0=1$ works. This text comes from M2's repair 9. Repair: replace "with $\kappa_N=0$ and $N=4m$" by "with $N=4m$, so that $\kappa_N=0\le a_0N^{2/3}$ for $a_0:=1$", and "$C(1/2,0)$" by "$C(1/2,1)$".

5. Minor, line 242. "Theorem 4.2(i) and Definition 4.1(a), equation (4.3), p. 25": Definition 4.1(a) and (4.3) are on p. 24, and Theorem 4.2 is on p. 25. This page comes from M2's repair 15. Repair: "Theorem 4.2(i), p. 25, and Definition 4.1(a), equation (4.3), p. 24".

6. Minor, line 244. The sum "$\sum_{x\in Q_k}\mathbb P(x\in A_0\cap A_k)=\sum_{r=r_0}^\infty(r/r_0)^{-\alpha}$" omits the levels $k\le r<r_0$. At each of these, $\mathbb P(T>r)=1$ because $T>r_0$ almost surely. The same holds for the product sum with exponent $-2\alpha$. The conclusion $+\infty$ is unaffected. Repair: in both sums, replace "$=\sum_{r=r_0}^\infty$" by "$=(r_0-k)+\sum_{r=r_0}^\infty$".

7. Minor, line 278. "the same map $\mathcal T^{(N)}$ leaves every product law $\mathrm{Exp}(1-\rho)^{\otimes\mathbb Z}$ with $\rho\in(0,1)$ invariant by `arXiv:1709.05771v3`, Theorem 4.2(i) and (iii)". That theorem gives only two facts: the horizontal increments of $B^\rho$ along every row are i.i.d. $\mathrm{Exp}(1-\rho)$, and the increments along row $N$ are independent of the weights below row $N$, by forward measurability (4.11). The remaining step is that $\mathcal T^{(N)}$ maps the row-$N$ increments of $B^\rho$, together with the bulk weights, to the row-$0$ increments of $B^\rho$. This is (H1T22) at the direction of $\rho$. It holds by `R31`, Theorem 1(1), because the $\mathrm{Exp}(1)$ shape function is differentiable at every direction. The map is well defined on this input, because the boundary mean $1/(1-\rho)$ exceeds the row mean $m_0=1$. Repair: replace the locator by "by `arXiv:1709.05771v3`, Theorem 4.2(i) and (iii), and equation (4.11), together with (H1T22) at the direction of $\rho$ from `R31`, Theorem 1(1)".

8. Minor, pre-existing, lines 152 and 187. The symbols $C_0$ and $C'_0$ denote constants in the variance hypothesis and in the conclusion. But $C_0=C_0(F)$ is the constant of (CE12) at lines 61, 118 and 128, and $C'_0$ is defined at line 78. The collision was already present at `f2aae22`. Repair: rename the constants at lines 152 and 187 to $C_V$ and $C'_V$.

## What remains open or unchecked

- `R18`, `N/h2-only/REPORT.md`, which the brief does not allow, was not opened. Two quotations from it are therefore unchecked: the definitions of (H1'), (M-mix) and (NA), recalled from `R18`, Theorem 1, at lines 17 to 19, and the failure of one-row (NA) preservation, quoted from `R18`, Theorem 4(3), at lines 276 and 280.
- I did not open the following quoted results:
  - `R32` beyond (TR3): Lemma 1.1(5), Step 2 of Theorem 3, Theorem 4(1), Theorem 6(1) and Theorem 7(2);
  - `R16`, `R17`, `R20`, `R28` and `R30`;
  - Ferguson (1964) and Crawford (1966), which `R31` also did not check;
  - the reference for the Lebesgue differentiation theorem added at line 13 for M1's Issue 3;
  - the unrefereed source of `RO-10`, `work/track-1a-curvature/fixed-direction-curvature.md`, which the brief does not allow.
- I did not check whether the post-acceptance edits to `R19`, `R29`, `R31` and `R32` at `3beeb5f` were refereed.
- Unchanged lines of `REPORT` were read but not re-refereed; M1 and M2 accepted them.
- Numerics, code, data and figures were not opened. No verdict here rests on numerics.
- Mathematically open, as `REPORT` states:
  - (AC) is not known for any non-integrable law, so Theorem 1(1) to (3) may be vacuous;
  - it is not known whether $f_{\mathrm{st}}$ is the profile of any law;
  - (H1), (H1'), (M-mix), (NA) and polynomial correlation decay remain open unconditionally for every bounded non-integrable law and for Testbeds 1A, 1B and 2;
  - it is open whether the Ornstein–Uhlenbeck covariance identity applies to $I_0$ and $I_k$.

Referee report complete.
