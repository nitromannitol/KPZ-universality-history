# Delta check of result 13, the report on the power law for every large n

Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

## What was checked

- Version. Commit `cd00e94`, read with `git show cd00e94:<path>`, not from the working tree.
- The report. `N/all-n-variance/REPORT.md`, lines 1 to 414, read in full. In the new numbering, `git diff 1c6e90f cd00e94` changes lines 3, 90, 101, 115 and 116 (new), 264, 272, 274, 277 to 292, 294 to 316, 318, 320, 322, 324, 328, 330, 332, 334, 336, 342 to 344, 384, 391, 397, 412 and 414. I compared every changed line with `1c6e90f` word by word, and I checked every new or changed step by hand.
- The author's list. `N/all-n-variance/corrections-2026-12-06.txt`, section "Round 2, fixes of 2026-12-06".
- Referee reports. `checks/2026-12-06-all-n-variance-part-1-referee.md`, referee F1, and `checks/2026-12-06-all-n-variance-part-2-referee.md`, referee F2.
- Rules and controls. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, with RO-1 and RO-2, all at `cd00e94`.
- Background. `N/power-variance/REPORT.md`: Theorem 1(4) with (PV6), Theorem 2(1), and Theorem 4(3) and 4(4) with Step 4 of its proof. `N/REPORT.md`: Section 1 and Theorem 1.1.
- Sources in `N/sources/`, at the versions listed in `N/sources.md`:
  - `martin_shape.pdf`, `arXiv:math/0301055v4`: Theorem 2.4 and (2.8), p. 5.
  - `seppalainen_shen.pdf`, `arXiv:1911.03792v4`: Theorem 2.1 with (2.2) and (2.3), p. 5; Corollary 2.4(i), p. 6.
  - `geodesics.pdf`, `arXiv:1510.00860v3`: Theorem 2.2, pp. 8 and 9.
  - `adh_50years.pdf`, `arXiv:1511.03262v2`: Theorem 4.10 and (4.7), p. 80; Theorem 4.11, and (4.9) with the sketch of its proof, p. 81.
- I downloaded nothing and did not search the web.
- Numerics. Two scratch computations outside the repository, on one core under `nice -n 10`:
  - the ratio $\operatorname{Var}(S_m(I^{\mathrm{sep}}))/m^{3/4}$ for $m\le 10^{29}$, which is at most $0.03$;
  - the value of $s$ at $u=L_1/4$ in part 4(a), which is $1/66$.
  Both agree with the hand computations in issues 2 and 7. No verdict depends on them.

## Verdicts

### Claim 1. F2's issues 1 to 14

1. Issue 1, the case split of Theorem 3(1). Repaired as asked; accepted.
   - Line 278 adds $c_2^{\mathrm{sr}}$ to the list of constants. It states the conclusion for every integer $n\ge N$: anti-concentration, the $L^1$ bound and the variance bound.
   - Line 320 has F2's four cases. The cases $N_{r-1}\le N\le N_{r-1}^{3/2}$ and $N_r/4<N<N_r$ are unchanged.
   - Case $N_{r-1}^5\le N\le N_r/4$. Term $r$ gives $\operatorname{Var}(S_{M_N})\ge(\delta_1^{\mathrm{sr}})^2N^{3/5}\log(4N)/(32\pi^2)$ and $\mathbb E|S_{M_N}|\ge\sqrt2\,\delta_1^{\mathrm{sr}}N^{3/10}(\log(4N))^{1/2}/(4\pi^2)$. Both exceed the first alternative for large $N$.
   - Case $N_{r-1}^{3/2}<N<N_{r-1}^5$, range $N\le n\le N_r/4$. Here $a\ge\sqrt2\,n/(2\pi N_{r-1})$. The new cosine bound on line 318 is correct. For $0\le\theta_2\le\theta_1\le\pi$, we have $\sin\frac{\theta_1+\theta_2}{2}\ge\sin\frac{\theta_1-\theta_2}{2}$, because $\frac{\theta_1+\theta_2}{2}\in[\frac{\theta_1-\theta_2}{2},\pi-\frac{\theta_1-\theta_2}{2}]$. Also $\sin x\ge 2x/\pi$ on $[0,\pi/2]$. Hence $\mathbb P(\cos\psi\in[y,y+\varepsilon])=(\theta_1-\theta_2)/\pi\le\sqrt{\varepsilon/2}$.
   - Same case, range $n>N_r/4$. Here $\sigma_n^2\ge(2^{N_{r-1}}-2)/128\gg N^{1/4}$. Hölder with $\mathbb E S_n(W)^4\le 3\sigma_n^4$ gives $\mathbb E|S_n(W)|\ge\sigma_n/\sqrt3$. The Berry–Esseen theorem, applied to finite truncations of $S_n(W)$ and passed to the limit, gives anti-concentration tending to $0$.
2. Issue 2, the scope of Theorem 3(4). Repaired differently, and correct after the minor repairs in issues 2 to 6 below. Accepted after those repairs.
   - The author split part 4 into two parts.
   - Part (b), lines 308 to 312 and 344, is the old part 4. It is restricted as F2 asked: an $m$-dependent potential, a corner profile, a bound uniform over $h$, and tolerance $\lambda=0$. The proof is unchanged apart from the names $h_m$ and $\mathcal S_m^{(0)}$. The scope omits one clause F2 asked for; see issue 6.
   - Part (a), lines 303 to 307 and 342, is new. It has a fixed-law potential, a $C^1([0,1])$ profile and tolerance $\lambda_m\ge\sqrt m$. It answers in part the question F2 left open.
   - I checked every property of part (a):
     - $\psi'$ is continuous and nondecreasing with $\psi'(s)\ge 2s$, so $\psi(s)\ge s^2$. Hence $f_{\mathrm{fb}}\in C^1([0,1])$ is concave and $1/2\in\mathcal E_{\mathrm{curv}}(f_{\mathrm{fb}})$ with $R=1/2$.
     - $a_r>b_{r+1}$.
     - $\alpha_r\in[\frac{31}{32}b_r,\frac{33}{32}b_r]$ and $\sum_r\alpha_r<1/4$.
     - $\widetilde\phi_m(m-u)\le\widetilde\phi_m(m+u)$, because $\psi(s)/s$ is nondecreasing.
     - $\widetilde\phi'_m(k)=-\psi(s)-(\frac12-s)\psi'(s)$, because $m/(k+m)=\frac12-s$. This equals $-\alpha_r$ for $s\in[a_r,b_r]$.
     - Every partial sum of $U^{(s)}$ is at most $L_s$ in absolute value.
     - The error bounds $\frac{1}{16b_r}+\frac{9}{256b_r}=\frac{25}{256b_r}<\frac{1}{10b_r}$.
     - $\mathbb P(\mathcal A_r)>\frac18$, since $\lfloor L/4\rfloor+1\ge(L+1)/4$.
     - $\frac{1}{5b_r}\le\sqrt{m_r}$.
     - The Birkhoff converse, once its objects are defined; see issue 4.
   - Two steps fail as written and are repaired in issues 2 and 3. The bound (AV31a) holds after the repairs.
   - The summaries on lines 3, 274 and 414 match parts (a) and (b).
3. Issue 3. Repaired as asked, lines 3 and 414; accepted.
4. Issue 4. Repaired as asked on line 287 and extended to $I^{\mathrm{sep}}$; accepted. I opened `N/REPORT.md`. Its Theorem 1.1 is the logarithmic lower bound $\operatorname{Var}B^{\xi_*}(0,ne_1)\ge\frac{1}{64}c_1^2\log n$, so the locator F2 left unchecked supports the scope. Part 1 proves $\operatorname{Var}(S_n)\ge\frac{1}{128}\log_2n$ for the processes.
5. Issue 5. Repaired differently and correctly on line 330; accepted. When $t_*$ is a common endpoint of two adjacent copies, the step uses the gap after the level-$k$ interval of the adjacent copy, with host length $S'$ and $h_k$ built from $S_{\max}$.
6. Issue 6. Repaired as asked on lines 330 and 334; accepted. The rescaled bound $\nu(J'_+)\le\frac{4c_{\mathrm{copy}}h_k}{s_+}e^{-s_+^2/(64h_k^2)}$ is correct, and both limits in (AV28) stand.
7. Issue 7. Repaired differently and correctly; accepted.
   - $m_{\mathrm{par}}$ and $\sigma_{\mathrm{par}}$ are free parameters, on lines 3, 274, 288 and 328 to 334.
   - The level masses are $\kappa_k$.
   - Line 292 says that $f$ is not claimed to be a shape function, and adds the bound $f\le b$ to what the scope does not cover.
   - Martin, `arXiv:math/0301055v4`, Theorem 2.4, (2.8), p. 5, is cited on lines 288 and 314. I checked this against the source: $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$.
8. Issue 8. Repaired as asked on lines 314 and 336; accepted. I checked every locator against the source:
   - `arXiv:1911.03792v4`: Theorem 2.1 and (2.2), (2.3) are on p. 5, and Corollary 2.4(i) is on p. 6.
   - `arXiv:1510.00860v3`: Theorem 2.2 begins on p. 8, and part (ii) is on p. 9.
   - Line 336 applies the result to the normalized direction $\widehat\xi[\rho]$.
9. Issue 9. Repaired as asked on line 301 (Markov's inequality) and line 3 ($\mathbb E[\sqrt{|\Gamma_0^{\xi_*}\triangle\Gamma_{ne_1}^{\xi_*}|}]=O(n^{1-\beta})$); accepted.
10. Issue 10. Repaired as asked for the six listed clashes; accepted. The renamings are $\kappa_k$, $n_k$, $Q_r$, $R'$, $\Theta$ and $c_{\mathrm{copy}}$. The new text of parts 1(b) and 4(a) adds new clashes; see issue 8.
11. Issue 11. Repaired as asked; accepted. The new text has one residue, "the exact slope" on line 303; see issue 9.
12. Issue 12. Repaired differently and correctly on line 264; accepted.
    - Line 264 defines $\gamma_0:=\min(\frac12,\frac{c_*\eta_I^2}{16\mu_1},\frac{c'_*}{8\mu_1},\frac{\eta_I}{4})$ with $\eta_I:=\min(\rho_*-r_-,r_+-\rho_*)\in(0,1]$.
    - Take $L_0=\lfloor\gamma_0m\rfloor$, $N=m$ and $W=\eta_Im$. Then $\mu_1L_0\le\mu_1\gamma_0m\le\min(\frac{c_*W^2}{16N},\frac{c'_*N}{8},\frac{\mu_1W}{4})$, which is (AV3).
    - $W\le N$ holds, and $W\ge C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4}$ holds for large $m$.
13. Issue 13. Repaired as asked on line 412; accepted.
14. Issue 14. Repaired as asked on lines 384, 391 and 397; accepted. Residues elsewhere in Section 6 are in issue 10.

### Claim 2. F1's issues 1 and 2

1. F1's issue 1, "strictly strengthen". The author now proves a comparison. Accepted after the repair in issue 7.
   - What line 101 states.
     - Theorem 1(1) implies `../power-variance/REPORT.md`, Theorem 2(1). F2 accepted this with the matched constants $C_W=\sqrt{12}\,C_W^{\mathrm{sr}}$, which are still on line 101.
     - Theorem 3(1)(b) separates the one-dimensional dichotomies on stationary mixing bounded processes.
     - Separation for two-dimensional Busemann processes is open.
   - Lines 3 and 287 say the same. This is exactly what is proved.
   - I checked Theorem 3(1)(b), lines 286 and 322, in full.
     - $\sum_{j\in\mathcal J}v_j<0.032$.
     - Mixing follows by the product-system argument of `../power-variance/REPORT.md`, Theorem 4(4).
     - Suppose $j_*(m)\in\mathcal J$. The cosine amplitude is at least $v_j\frac{2\sqrt2}{\pi}m$, so $\operatorname{Var}(S_m)\ge c_{\mathrm{sep}}m^{3/4}$ with $c_{\mathrm{sep}}=(128\pi^2 8^{5/4})^{-1}$.
     - Upper bound for all $m$: $\operatorname{Var}(S_m)\le C m^{3/4}$, by splitting at $j_*(m)$ with $|S_m(\widetilde Z^{(j)})|\le\min(2P_j,m)$.
     - At $n=\widetilde N_r$, the terms contribute as follows. Terms $j\le K_{r-1}$ contribute at most $\widetilde N_{r-1}^{3/4}$. Terms in $\mathcal J\cap(K_{r-1},K_r]$ contribute $o(1)$, since $P_j\mid\widetilde N_r$ and $\mathbb P(A_0^{(j)}>\widetilde M_j-\widetilde N_r)\le\widetilde N_r^{-9}/P_j$. Terms $j>\frac74K_r$ contribute $O(\widetilde N_r^{-3/16})$. The total is at most $\frac{1}{32}\log_2\widetilde N_r$.
     - Suppose instead $j_*(M_N)\notin\mathcal J$. Then $\widetilde N_r/8<M_N\le\widetilde N_r^{7/4}/4$, so $\widetilde N_r^{1.9}\le N\le\widetilde N_r^{3.6}$ for large $r$. For $N\le n\le\widetilde N_{r+1}/8$, the index $j_1$ lies in $(\lfloor\frac74K_r\rfloor,K_{r+1}]\subset\mathcal J$ and has $r(j_1)=r+1$. For $n>\widetilde N_{r+1}/8$, the component $W$ gives $\sigma_n^2\ge(2^{\widetilde N_r}-3)/128$.
   - I know of no earlier statement of this separation. The resonance mechanism is that of `../power-variance/REPORT.md`, Theorem 4(4), as line 314 says.
2. F1's issue 2, "sharp" and "exact".
   - The restatements are accepted. "Sharp" no longer appears; the title is on line 1. Line 3 uses F1's wording for the exponent of Newman and Piza. The word "exact" is removed wherever F2 listed it.
   - Rejected: the new text that replaces the sharpness claim. This is Remark 2.1 on line 115, labelled "Proved unconditionally", and the clause on line 3 "and cannot be improved within the confinement-and-perturbation method at $\chi=1/2$".
   - First failing step. The sentence "which requires $W^2/N\ge c'\sqrt{N\log(2N)}$" in Remark 2.1 states a sufficient condition used by the proof of Lemma 2.1 as if it were necessary. The conclusion "cannot be improved within this method" is not a mathematical statement. See issue 1.

### Claim 3. Every other line changed since `1c6e90f`

Accepted after the repairs in issues 1 to 10. Every changed line lies in the scope stated in the section "Round 2, fixes of 2026-12-06" of the corrections file:

- line 90: F2's issue 11;
- line 101: F1's issue 1;
- line 115: F1's issue 2;
- line 264: F2's issue 12;
- lines 272 to 344: F2's issues 1, 2 and 4 to 11, and F1's issue 1;
- lines 384, 391 and 397: F2's issue 14;
- line 412: F2's issue 13;
- lines 3 and 414: F2's issues 2, 3 and 9, and F1's issues 1 and 2.

Apart from issues 1 to 10, the changed lines are correct. I found no change to any statement, constant or step outside this list.

### Claim 4. Result 13 as a whole

Accepted after the listed repairs.

Every claim accepted by F1 and F2 still stands at `cd00e94`:

- Lemma 2.1, Theorem 1(1) to (3), Lemma 3.1 and Theorem 2(1) to (4) are unchanged except for the wording of line 90 and the definition of $\gamma_0$ on line 264, which is correct.
- Theorem 3, parts 1(a), 2 and 3, changed only by the repairs F2 asked for.
- Part 4(b) is F2's accepted part 4 with the restriction F2 asked for.

The new claims are as follows:

- Theorem 3(1)(b) is accepted after issue 7.
- Theorem 3(4)(a) is accepted after issues 2 to 6.
- Remark 2.1 is not accepted as labelled (issue 1).

One major issue and nine minor issues remain. None affects a theorem.

## Issues

1. Major. Remark 2.1 on line 115, and the clause on line 3 "and cannot be improved within the confinement-and-perturbation method at $\chi=1/2$".
   - What is wrong. The remark is labelled "Proved unconditionally". Its conclusion, "the exponent $1/8$ in $L^1$ and $1/4$ in $L^2$ cannot be improved within this method", is a statement about a method, not a mathematical statement. The steps that lead to it read sufficient conditions as necessary ones.
   - "Which requires $W^2/N\ge c'\sqrt{N\log(2N)}$". This is the condition under which the proof of Lemma 2.1 lets the curvature barrier of (AV2) beat the concentration bound. A concentration bound is an upper bound on fluctuations, so it does not show that a smaller $W$ fails.
   - "Caps $\varepsilon\le(4C_{\mathrm{BC}}\sqrt{|V_N|})^{-1}$". An upper bound on total variation gives a sufficient condition on $\varepsilon$, not a cap.
   - "$|V_N|=\Theta(NW)$". Lemma 2.1 proves only $|V_N|\le 3(\rho_*+1)NW$, and the remark uses the lower bound, which is not proved. The lower bound holds. Let $\eta:=\min(t_*,1-t_*)$ and let $N\ge 4$ and $2/\eta\le W\le N$. Then every level $\ell\in[N/2,N-1]$ of $A_N$ contains at least $\eta W/4$ sites $(a,\ell-a)$ with $|a-t_*\ell|\le W$, which are exactly the sites of $V_N$ on that level. Hence $|V_N|\ge\eta NW/16$.
   - The constants $C_{\mathrm{BC}}$, $c'$, $c''$ and $C$ are not defined, and the total variation bound has no locator.
   - "Whose conjectured $L^1$ order is $N^{1/2}$" is an expectation. `writing-style.md`, Section 2, requires "we expect, but do not prove, that".
   - The balance of the curvature barrier against the concentration scale is the argument behind $\xi_x\le\frac{1+\chi}{2}$, which is (4.9) in `arXiv:1511.03262v2`, p. 81, with $\chi$ the concentration exponent of (4.8). The perturbation step is the bound $\chi_x\ge\frac{1-(d-1)\xi_x}{2}$, (4.7), p. 80. Together they give $\xi_x\le 3/4$ and $\chi_x\ge 1/8$, Theorem 4.11, p. 81. The remark does not say so, and `writing-style.md`, Section 1, item 3, requires the attribution.
   - On line 3, "$\chi=1/2$" is undefined, and the same sentence uses $\chi_x$ for the exponent of Newman and Piza.
   - Repair. Replace Remark 2.1 by the following.
     - Proved: "For every integer $N\ge\max(4,N_*^{\mathrm{sr}})$ and every $W$ with $\max(C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4},2/\eta)\le W\le N$, where $\eta:=\min(t_*,1-t_*)$, the set $V_N$ of Lemma 2.1 satisfies $|V_N|\ge\eta NW/16$. Hence the shift $t_N=c_0q_0N/\sqrt{|V_N|}$ in `../power-variance/REPORT.md`, Theorem 1(4), (PV6), satisfies $t_N\le 4c_0q_0\eta^{-1/2}(N/W)^{1/2}$. At the smallest width allowed by Lemma 2.1, this is $4c_0q_0\eta^{-1/2}(C_W^{\mathrm{sr}})^{-1/2}N^{1/8}(\log(4N))^{-1/8}$."
     - Heuristic, with the attribution: "The lower bound on $W$ is where the curvature barrier $c_*W^2/N$ of (AV2) meets the concentration scale $\sqrt{N\log(4N)}$. This is the balance behind (4.9) of `arXiv:1511.03262v2`, p. 81, and the perturbation step is (4.7), p. 80. We expect, but do not prove, that improving the exponent $1/8$ requires improving the concentration input or the bound $N/\sqrt{|V_N|}$. We do not claim that $1/8$ is optimal for $B^{\xi_*}$; we expect, but do not prove, that $\mathbb E|S_N|$ is of order $N^{1/2}$."
     - On line 3, replace the clause by "and is the rate this proof gives at the smallest width allowed by Lemma 2.1, Remark 2.1".
2. Minor. Theorem 3(4)(a), proof on line 342: the interval on which the slope is $-\alpha_r$.
   - What is wrong. "Every integer $k\in[\lceil m_r+L_r/4\rceil,\lfloor m_r+3L_r/4\rfloor]$ satisfies $s\in[a_r,b_r]$" is false at the left end. At $u=L_r/4$ and $m_r=L_r/(2b_r)$, we have $s=\frac{u}{2(2m_r+u)}=\frac{b_r}{8+2b_r}<\frac{b_r}{8}=a_r$; for $r=1$, $s=\frac1{66}<\frac1{64}$.
   - Effect. On $[\frac{L_r}{4},\frac{L_r}{4-b_r}]$ we have $F'_r>0$, and the shortfall $V_r-F_r(L_r/4)$ is of order $b_r^3L_r$, which is far above $\sqrt{m_r}$. So the left part of the interval is not in $\mathcal S_{m_r}(\sqrt{m_r})$.
   - Repair. We have $s\ge a_r$ if and only if $u\ge\frac{4a_rm_r}{1-2a_r}=\frac{2b_rm_r}{4-b_r}$, and this is at most $\frac{L_r}{4-b_r}$. Replace $\lceil m_r+L_r/4\rceil$ by $\lceil m_r+L_r/(4-b_r)\rceil$ and $\lceil L_r/4\rceil$ by $\lceil L_r/(4-b_r)\rceil$ in the three places on line 342. Replace "$\ge\frac18(\frac12L_r-2)\ge\frac{L_r}{20}$" by "$\ge\frac18((\frac34-\frac{1}{4-b_r})L_r-2)\ge\frac18(0.49L_r-2)\ge\frac{L_r}{20}$", which holds because $b_r\le\frac18$ and $L_r\ge 23$. The event $\mathcal A_r$ and every other bound are unchanged, and (AV31a) stands.
3. Minor. Line 342, last inequality of (AV31a). "Because $m_r\le L_r/(2b_r)<2^{2^{1/b_r+1}}$ implies $\log_2\log_2m_r<2/b_r$" is the wrong direction. The step $\frac{b_rm_r}{10}\ge\frac{m_r}{20\log_2\log_2m_r}$ needs $\log_2\log_2m_r\ge\frac{1}{2b_r}$. Repair: "because $m_r\ge 4L_r-1\ge L_r\ge 2^{2^{1/b_r}}$ gives $\log_2\log_2m_r\ge 1/b_r$".
4. Minor. Line 307 and the last sentence of line 342, the converse for a general profile.
   - What is wrong. $\mathcal S_m(\lambda_m)$ is defined on line 303 only for $\widetilde\phi_m$ built from $f_{\mathrm{fb}}$, on the window $[\lfloor m/2\rfloor,\lceil 3m/2\rceil]$, which is centred at $\rho_*m$ only for $t_*=1/2$. The converse uses a general $f$ and $t_*$, with $\Delta_m$, $\rho_*$ and $c_*$ that are not defined there.
   - Repair. In the converse, define $\rho_*:=t_*/(1-t_*)$, the centred profile $\phi_m^f(k):=g(k,m)-\nabla g(t_*,1-t_*)\cdot(k,m)$, the window $\{0,\dots,\lfloor 2\rho_*m\rfloor\}$ and the set $\mathcal S_m^f(\lambda_m)$. Derive $\phi_m^f(\lfloor\rho_*m\rfloor)-\phi_m^f(k)\ge c_*(k-\rho_*m)^2/m-C$ on the window from (AV1) with witness $R$ and concavity, naming $c_*$ and $C$. Alternatively, restrict the converse to $f_{\mathrm{fb}}$ and $t_*=1/2$.
   - The argument is otherwise correct. Birkhoff's theorem gives $m^{-1}\max_{k\le 2\rho_*m}|h(k)|\to 0$ almost surely, and $\operatorname{diam}\le m+2$ gives the expectation.
5. Minor. Line 303, "in particular $\lambda_m=2C'_1\sqrt{m\log(2m)}$ of Theorem 2(4)". This satisfies $\lambda_m\ge\sqrt m$ only when $4(C'_1)^2\log(2m)\ge 1$. Repair: add "taking $C'_1\ge 1/(2\sqrt{\log 2})$, which line 254 allows since $C'_1$ is only required to be large enough".
6. Minor. Line 312, the scope of part 4.
   - (i) "Which is the polynomial saving required for conditional Bates–Chatterjee perturbation in Theorem 2(4) to yield a power-law variance lower bound" claims a necessity that is not proved. Repair: "which is the form of bound the proof of Theorem 2(4) uses: there $|V(h)|\le 5mW_m$ on line 264, and the shift of order $m/\sqrt{|V(h)|}$ grows like a power of $m$ only when the diameter bound $W_m$ is $O(m^{1-\varepsilon})$".
   - (ii) F2's issue 2 asked that the scope of the corner construction say that it does not block arguments that use that the law of $h$ does not depend on $m$, or differentiability of the profile at $t_*$. The scope of part (b) omits this. Part (a), with its converse, carries the information. Repair: add to the scope of part (b): "Part (b) does not block arguments that use that the law of $h$ does not depend on $m$, or differentiability of the profile at $t_*$; by the converse in part (a), every fixed-law ergodic $h$ gives $o(m)$ at $\lambda=0$."
7. Minor. Theorem 3(1)(b), line 286 and line 322: the constants $C_{\mathrm{sep}}$ and $C'_{\mathrm{sep}}$.
   - What is wrong. Line 286 uses $C_{\mathrm{sep}}$ for the constant of $\widetilde N_r^{3/8}(\log(4\widetilde N_r))^{3/8}$. Line 322 uses $C_{\mathrm{sep}}$ for the constant of $m^{3/4}$, and $C'_{\mathrm{sep}}$ for the former. Neither is defined.
   - Repair. On line 322 write "with $C_{\mathrm{sep}}:=1$". Splitting at $j_*(m)$ gives $\sum_jv_j^2\min(2P_j,m)^2\le\frac{1}{256}\big(\frac{4\cdot 2^{-3/4}}{1-2^{-3/4}}+\frac{2^{5/4}}{1-2^{-5/4}}\big)m^{3/4}\le 0.04\,m^{3/4}$, and $\operatorname{Var}(S_m(W))\le\frac{1}{128}\log_2m+\frac{1}{64}\le 0.03\,m^{3/4}$ for every $m\ge 1$. Also write "$C'_{\mathrm{sep}}:=C_{\mathrm{sep}}(\delta_1^{\mathrm{sr}})^{3/4}$". On line 286, replace $C_{\mathrm{sep}}$ by $C'_{\mathrm{sep}}$.
8. Minor. Notation clashes from the new text of Section 4, against `writing-style.md`, Section 5, and F2's issue 10.
   - $L_r$, the half-block length in part 4(a), clashes with $L_k:=N_k^{10}$ in part 1(a) and with $L_0$ in Sections 2 and 3.
   - $\psi$, the profile in part 4(a), clashes with the uniform angle $\psi$ on lines 318 to 322 and with $\psi_\pm$ in Section 3.
   - $a_r$ in part 4(a) clashes with the cosine amplitude $a$ on lines 320 and 322 and with the support endpoint $a$ of $[a,b]$.
   - $K_r$ in part 1(b) clashes with $K_N$ and $K_m$ in Sections 2 and 3.
   - $\alpha_r$ and $U_j^{(r)}$ in part 4(a) clash with $\alpha$ in (U3) and with the names (U1) to (U3).
   - The Rademacher component $W_n$ clashes with the width $W$ of Lemma 2.1. This clash was already present in part 1(a).
   - Repair: rename in Section 4 only, for example $L_r\to H_r$, $\psi\to\Psi$ in part 4(a), $a_r,b_r\to p_r,q_r$, and $K_r\to\widetilde K_r$ to match $\widetilde N_r$.
9. Minor. Evaluative "exact", against `writing-style.md`, Section 5. Line 303 has "the exact slope $\alpha_r$", in new text. Line 84 has "the exact same $L^1$ and $L^2$ bounds", which is unchanged since `1c6e90f` and was not listed by F1 or F2. Repair: "the slope $\alpha_r$" and "the same $L^1$ and $L^2$ bounds".
10. Minor. Section 6, residues of F2's issue 14 and of the renamings.
    - Line 388 labels a row "Exp-$3$ separation". This is the polynomial-grid process that F1 showed does not separate the two statements, while separation is now proved for $I^{\mathrm{sep}}$. Repair: "Exp-$3$ grid".
    - Lines 393 and 397 still write $I_r$ and $m_k$ for the objects that Section 4 now calls $Q_r$ and $\kappa_k$. Repair: rename them to match.
    - I did not check whether "characteristic $L^1$ cancellation" on lines 359, 361, 374 and 380 is defined. If it is a coined name, replace it by its definition, as F1's issue 6 did in Sections 1 to 3.

## What remains open or unchecked

- I did not check Section 6 beyond lines 384, 388, 391, 393 and 397, and I did not open any code, data or log, as the brief requires.
- Whether $I^{\mathrm{mix}}$, $I^{\mathrm{sep}}$ or the increments $X_j$ of part 4(a) are factors of i.i.d. processes is not proved in the report, and I did not check it.
- The total variation bound in Remark 2.1 has no locator, and the paper of Bates and Chatterjee is not in `N/sources/`. I did not open it, and no verdict depends on it.
- I did not open the papers of Herrndorf and Bradley that F2 mentions.
- Separation of Theorem 1(1) from `../power-variance/REPORT.md`, Theorem 2(1), for two-dimensional Busemann processes remains open, as line 101 states.
- Part 4(a), after the repair in issue 2, gives (AV31a) at every tolerance $\lambda_{m_r}\ge\frac{1}{5b_r}$, and $\frac{1}{5b_r}\le\frac15\log_2\log_2m_r$.
  - Whether some fixed-law mixing $h$ against a $C^1$ profile with $t_*\in\mathcal E_{\mathrm{curv}}(f)$ obstructs at bounded tolerance remains open.
  - The gap between the $o(m)$ bound that the converse gives and the lower bound $m_r/(20\log_2\log_2m_r)$ also remains open.
  - Whether the frozen boundary of last-passage percolation, with its joint law with the strip weights, can behave like this potential remains open, as line 312 states.
- Whether a law $F$ exists whose shape function behaves like $f_{\mathrm{fb}}$, or like the control of part 2, near a direction of curvature remains open.
- I did not recheck the steps of Sections 1 to 3 and 5 that the diff leaves unchanged; for them I relied on F1 and F2.

Referee report complete.
