# Delta check of result 16: the report on coalescence tails, exit points and obstructions

Independent referee, fresh context, delta check. Version checked: commit `a4065f7`. Earlier version, checked by referees I1 and I2: commit `f1fe998`. Below, `N` stands for `work/numerics-busemann-brownian/neon-open-questions`. Line numbers refer to `N/coalescence-exit/REPORT.md` at `a4065f7` unless a line is marked as an `f1fe998` line.

## What I checked

Files read at `a4065f7` with `git show`:
- `N/coalescence-exit/REPORT.md`, lines 1 to 294, in full.
- The diff from `f1fe998` to `a4065f7` of that file. The changed lines are 3, 13, 21, 37, 42, 46, 50, 58, 60, 64, 66, 70, 74, 78, 80, 82, 86, 88, 93, 97, 102, 106, 108, 110, 112, 114, 118, 120, 122, 124, 126, 128, 130, 132, 136, 138, 140, 145, 147, 149, 155, 159, 161, 164, 166, 168, 172, 174, 178, 183, 185, 187, 193, 195, 199, 201, 203 to 205, 207, 209, 210, 214, 216, 218, 220, 222 to 224, 228 to 242, 280, 286, 288 and 294. Every other line is unchanged apart from its number.
- `N/coalescence-exit/corrections-2026-12-06.txt`, 178 lines, Rounds 1 and 2, and the diff of `N/sources.md`.
- The referee reports `checks/2026-12-06-coalescence-exit-part-1-referee.md` (I1, issues 1 to 23) and `checks/2026-12-06-coalescence-exit-part-2-referee.md` (I2, issues 1 to 21).
- `AGENTS.md`, `writing-style.md`, and `RULED-OUT.md`, RO-1 to RO-16.
- Background: `N/power-variance/REPORT.md`, Theorem 1(2) and (PV4) at its line 33; `N/busemann-upper/REPORT.md`, verdict and Theorem 3; `checks/README.md`, lines 40 to 123, for the referee status of the reports that result 16 cites.

As the brief requires, I did not open `N/brownian-limit/`, `N/all-n-variance/`, `work/track-3-coalescence/`, `RESULTS.md`, `PROGRESS.md`, any `log.md` or `PROMPT.md`, `code/`, `data/`, `figures/`, `.build/` or `N/fixes/`. I did not open `N/nonrandom-fluct/REPORT.md` or `N/perturbed-exp/REPORT.md`, which result 16 does not cite. I ran no numerics and downloaded nothing.

Sources opened. These are the PDFs in `N/sources/`, which git does not track, so I read them from the working tree. I extracted each with `pdftotext -layout`, and in every source below the PDF page number equals the printed page number.
- `arXiv:2507.08757v2`, `jrs_tilt_busemann.pdf`: Lemma 2.6, p. 8; Definition 2.12, p. 10; Theorem 3.4, p. 12; Theorem 3.10 and Corollary 3.13, p. 13; Theorem 3.14, p. 14.
- `arXiv:1908.09040v3`, `jrs_geometry_2023.pdf`: table of contents, p. 2; (2.6) to (2.10), pp. 7 to 8; Sections 4.2 and 4.3, pp. 17 to 22; Theorem A.1 and Remark A.2, pp. 49 to 50.
- `arXiv:1510.00859v2`, `cocycles.pdf`: Theorem 5.2, pp. 19 to 20; Lemma 6.3, p. 25, and its proof, p. 26.
- `arXiv:1404.7786v4`, `flat.pdf`: Remark 4.4, p. 21.
- `arXiv:1510.00860v3`, `geodesics.pdf`: (4.2), p. 18.
- `arXiv:1911.03792v4`, `seppalainen_shen.pdf`: Theorem 3.7, p. 11; (5.3), p. 28.
- `arXiv:1307.7769v2`, `pimentel_duality.pdf`: Lemma 1 and (2.3), p. 7; Lemma 2 and (2.7) to (2.9), pp. 8 to 9; (2.11) and Section 2.6, p. 10.
- `arXiv:2102.06337v2`, `alevy_krishnan.pdf`: Lemma 3.1 and (17), p. 8; (18) to (20) and the attribution to Seppäläinen, p. 9.
- `arXiv:1003.3852v1`, `gozlan_leonard_transport.pdf`: Theorem 1.5, p. 6; Corollary 3.4, p. 20; Corollary 4.4, p. 23; Theorem 13.1, p. 73.
- `arXiv:1511.03262v2`, `adh_50years.pdf`: Theorem 3.30, p. 61; Lemma 3.31, pp. 62 to 63; (3.29), p. 63; (3.30), Theorem 3.33 and (3.31), p. 64; Theorem 4.10, p. 80; Theorem 4.11 and (4.9), p. 81; the sketch of the proof of (4.9), pp. 81 to 83.
- `arXiv:1609.02447v2`, `ahlberg_hoffman.pdf`: Section 9.3, Proposition 9.10, Lemma 9.11, and Cases 1 and 2 of the proof, pp. 45 to 48.
- `arXiv:math/0511078v1`, `bradley_2005_mixing.pdf`: Theorem 4.1, p. 123; Theorem 7.1, p. 134.
- `arXiv:2611.33433v1`, `shape.pdf`: abstract, p. 1; Theorem 2.1, p. 6.

## Verdicts

### Claim 1. I1's issues 1 to 23

Accepted after the minor repairs in issues 3, 4, 7, 8, 9, 10 and 11 below. Every one of I1's issues is repaired, and no repair is wrong. Entry by entry:

1. I1 issue 1, major, the gap in Step 2 of Theorem 2, line 124. Repaired as asked, by I1's Repair 1. I checked the new text in full.
   - $B^{\xi(t)+}(0,(k,m))=B^{\xi(t)+}(0,(k,m-1))+B^{\xi(t)+}((k,m-1),(k,m))\ge G'_{(0,0),(k,m-1)}+\omega_{(k,m-1)}=G_{(0,0),(k,m-1)}$. This follows from the cocycle property and recovery, `arXiv:1908.09040v3`, Theorem A.1(e), p. 50, and (2.7) to (2.8), pp. 7 to 8.
   - $G_{(0,0),(k,m-1)}$ is a function of $\{\omega_z:z\cdot e_2\le m-1\}=I^<$ for $I=\{y\ge m\}$. $K^*$ is a function of row-$m$ increments of $B^{\xi(t)+}$. So Theorem A.1(b), p. 49, gives the independence.
   - The mean step holds. By concavity of $y\mapsto g(k,y)$ and homogeneity, $g(k,m)-g(k,m-1)\le(g(k,m-1)-km_0)/(m-1)=g(\frac{k}{m-1},1)-\frac{k}{m-1}m_0$. This is bounded because $k_i/(m-1)$ is bounded. Also $\mathbb E G=\mathbb E G'+m_0$, and (CE12) applies because $|V|_1\ge 2$ follows from $k_i\ge 1$ and the newly stated $m\ge 2$.
   - The choice of $\delta$ and the exponent $\frac{1+\gamma_M}{1+2\gamma_M}$ are correct.
   - Theorem 2(2) uses this step through $C_4$ at line 130, so Theorem 3 uses it through (CE14). Both now rest on the repaired text.
   - One wording slip, unchanged since `f1fe998`, remains at line 124: issue 10.
2. I1 issue 2, major, the false rate in Theorem 2(3), lines 3, 102, 106 and 132. Repaired as asked. $\frac{2+\beta'}{2+2\beta'}=\frac34$ holds only at $\beta'=1$. Both $\xi(\beta)=\frac{1+\beta}{1+2\beta}\ge\frac34$ for $\beta\le\frac12$ and $\frac{2+\beta'}{2+2\beta'}\ge\frac34$ for $\beta'\le 1$ hold, so dropping $\max(3/4,\cdot)$ is correct.
3. I1 issue 3, lines 3 and 106. Repaired as asked. The rate at $\beta=1/2$ now carries the factor $(\log N)^{1/4}$.
4. I1 issue 4, line 3. Repaired as asked.
5. I1 issue 5, line 64. Repaired as asked. The set $\{j:K_N(j)>k\}$ is nonempty because $K_N(j)\ge j$, and it is almost surely bounded below by stationarity and monotonicity. Both steps are correct.
6. I1 issue 6, line 64. Repaired as asked.
7. I1 issue 7, line 60. Repaired as asked, and I checked every new locator.
   - `arXiv:1404.7786v4`, Remark 4.4, p. 21, defines $Y_x=B(x-e_1,x)\wedge B(x-e_2,x)$, states the i.i.d. law only for exponential and geometric weights, and asks about the lattice symmetry.
   - `arXiv:1911.03792v4`, Theorem 3.7(iii), p. 11, and (5.3), p. 28, are correct.
   - Pimentel's (2.7) to (2.9), pp. 8 to 9, (2.11), p. 10, and the proof of (1.2) in Section 2.6, p. 10, are correct.
   - The locator I1 proposed for dual graphs, `arXiv:1908.09040v3`, Section 4.3, p. 22, is imprecise: issue 7.
8. I1 issue 8, line 13. Repaired differently and correctly, together with I2 issue 11. The chain is Lemma 2.6(c), Theorem 2.11, Theorem 3.4(c) and Theorem 3.14 of `arXiv:2507.08757v2`. Theorem 3.14 subsumes the Theorem 3.1 cited in Round 1. The page range and the fixed-direction quantifier need repair: issues 4 and 5.
9. I1 issue 9, lines 3, 42, 66 and 204. Repaired as asked.
10. I1 issue 10, line 66. Repaired as asked.
    - `arXiv:1510.00859v2`, p. 19, states that Theorem 5.2 is "the only place where our proofs use the assumption $P(\omega_0\ge c)=1$". Theorem 5.2(i) gives separate ergodicity under $T_{e_1}$ and $T_{e_2}$, and independence of the unit increments from $x\in I$ from $\{\omega_x:x\in I^<\}$.
    - Line 66 applies it to $B^\xi(u,v)$ with $u\in I_{K,L}$ and $v\ge u$. Each such $B^\xi(u,v)$ is a sum of unit increments from points of $I_{K,L}$, because $I_{K,L}$ is closed under $\ge$. So the citation covers the step.
11. I1 issue 11, lines 3, 42, 46, 70 and 204. Repaired as asked. Pimentel, Lemma 1, (2.3), p. 7, is the Burke property, and the lattice symmetry question is Remark 4.4 of `arXiv:1404.7786v4`.
12. I1 issue 12, lines 46 and 70. Repaired as asked, and I checked the argument.
    - $\omega_0=B^{\xi_*}(0,e_1)\wedge B^{\xi_*}(0,e_2)$ by recovery.
    - $B^{\xi_*}(0,e_1)-B^{\xi_*}(0,e_2)=B^{\xi_*}(e_2,e_1)$ is independent of $\omega_0$ by Theorem A.1(b), p. 49, with $I=\{e_1,e_2\}$.
    - If the two corner increments were independent, the Ferguson–Crawford characterization would force them to be exponential or geometric up to location and scale. Neither $\mathcal N(0,1)$ nor a nondegenerate $\mathrm{Exp}(1)+\varepsilon V$ has that form.
    - Ferguson (1964), Crawford (1966) and Ferguson (2000) are labeled "not checked directly", and I did not check them either.
13. I1 issue 13, line 58. Repaired as asked.
14. I1 issue 14, lines 108 and 112. Repaired as asked. The bounded-law upper tail now cites (BL6), with constant $\frac12M_0^2$. `brownian-limit` is `R17`, REFEREED, by `checks/README.md`, line 42.
15. I1 issue 15, lines 108, 112 and 124. Repaired as asked, and I checked the derivation and the locators.
    - The Gaussian measure satisfies $T_2(2)$ by Theorem 1.5, p. 6. The product measure satisfies it on $(\mathbb R^n,\ell^2)$ by Corollary 4.4, p. 23.
    - By Jensen, $W_1^2\le 2H$. Corollary 3.4, p. 20, with $\alpha(t)=t^2/2$, then gives $\int e^{sf}\le e^{s\int f+s^2/2}$ for 1-Lipschitz $f$.
    - $G'_{0,u}$ with $n$ collected vertices is $\sqrt n$-Lipschitz in $\ell^2$. Hence $\mathbb E e^{\lambda(Z-\mathbb EZ)}\le e^{\lambda^2n/2}$ for every real $\lambda$.
16. I1 issue 16, line 124. Repaired as asked.
    - Short segments use the deterministic bound.
    - In the bounded case, $C'\ge\sqrt{56}M_0$ makes both exponents of (BL6) and (PV4) at least $14\log(2n)$ for long segments. In the Gaussian case, $C'\ge\sqrt{28}$ gives the same bound.
    - The Newman–Piza locator that I1 proposed has the wrong page: issue 9.
17. I1 issue 17, coined names. Repaired as asked at every line I1 listed. None of I1's listed names remains. One instance that I1 did not list, "the primal sandwich (CE9)" at line 62, remains: issue 8.
18. I1 issue 18, notation clashes. Repaired as asked, by the renames $N_{\mathrm{hit}}$, $D_{\max}$, $\nu_*$, $\gamma_M$, $\kappa_\pm$ and $H_L$. One clash that I1 did not list remains, the undefined $c_0$ at line 58: issue 6.
19. I1 issue 19, lines 3 and 108. Repaired as asked. At `a4065f7`, however, `checks/README.md`, line 103, records `busemann-upper` as `R29`, REFEREED, so the label "unrefereed" is out of date: issue 3.
20. I1 issue 20, lines 102, 108 and 132. Repaired as asked. Every input from `../all-n-variance/REPORT.md` is named and flagged unrefereed at lines 86, 88, 102, 108 and 132. The shift to $[0,M_0]$ and the unused hypothesis $\mathbb P(\omega_0=b)<p_c$ are stated at line 132.
21. I1 issue 21, line 3. Repaired as asked.
22. I1 issue 22, line 3. Repaired as asked. "Self-contained" no longer appears, and the clause on `arXiv:2507.08757v2` with the published alternative `arXiv:1908.09040v3`, Theorem A.1, is in line 3.
23. I1 issue 23, line 294. Repaired as asked, merged with I2's wording. It ends "whether every use of (CE5) and (CE9) needs these is not proved".

### Claim 2. I2's issues 1 to 21

Accepted after the minor repairs in issues 1, 4, 5, 11, 12, 13, 14 and 15 below. Every one of I2's issues is repaired, and no repair is wrong. Entry by entry:

1. I2 issue 1, major, the independence step at line 124 used by Theorem 3. Repaired as asked. This is the same text as I1 issue 1, and I checked it in full there.
2. I2 issue 2, major, the scope of Obstruction 2, lines 205 and 209. Repaired as asked, with one part repaired differently and correctly. I checked the new text in full.
   - The scope at line 209 uses I2's wording. It adds the alternative "or avoid tilts of order $W_N/N$", which is correct, because (CE21) uses the tilt condition.
   - The constant $c_0$, which was undefined, is replaced by $c_{\mathrm{width}}:=\frac{1}{2c_{\mathrm{tilt}}}\min(t_*,1-t_*)$. Then $W_N\le c_{\mathrm{width}}N$ gives tilts $t_*\pm c_{\mathrm{tilt}}W_N/N$ inside $(0,1)$. The bound $\delta_\pm\ge c_{\mathrm{curv}}W_N/N$ with $c_{\mathrm{curv}}=(1-t_*)c_{\mathrm{tilt}}/(2R)$ follows from the witness inequality of $\mathcal E_{\mathrm{curv}}(F)$.
   - $c_3$ in (CE21) is renamed $c_{\mathrm{walk}}$.
   - Three wording points remain: issues 11 and 12.
3. I2 issue 3, major, Obstruction 4, rejected as heuristic. Repaired. It is removed from Theorem 4, which now lists three obstructions.
   - Its proved content is Proposition 5.1(2), lines 233 to 236. This is pure algebra, and I checked it.
     - From $\Delta^2=L/(Nw)$ and $\Delta N\ge c_aL^\chi$ we get $N\ge c_a^2wL^{2\chi-1}$. Then $c_b^2w^{2\gamma}\le\Delta^2\le c_a^{-2}w^{-2}L^{2-2\chi}$, which gives the display.
     - At $\gamma=\frac{2\chi}{1+\chi}$ the exponent is $\frac{1-\chi^2}{1+3\chi}$. Its derivative is $-\frac{3\chi^2+2\chi+3}{(1+3\chi)^2}<0$. Its value at $1/3$ is $4/9$. It exceeds $1/2$ if and only if $2\chi^2+3\chi-1<0$, that is, $\chi<\frac{\sqrt{17}-3}{4}$.
   - Its heuristic content is Remark 5.2(1). The remark is labeled heuristic, says that neither assessment "should be recorded in `RULED-OUT.md` as proved", and states what is missing.
4. I2 issue 4, major, Obstruction 5, rejected as heuristic. Repaired. It is removed from Theorem 4.
   - Proposition 5.1(1) is proved and correct: $\int_{r/2}^r\frac{1}{2\sqrt t}\mathbb P(X>t)\,dt\ge(1-2^{-1/2})\sqrt r\,\mathbb P(X>r)\ge\frac14\sqrt r\,\mathbb P(X>r)$, and the left side tends to $0$.
   - Remark 5.2(2) is heuristic. Its description of `arXiv:1609.02447v2` now matches the source.
     - Case 1, p. 46: $R_m=\{(i,j):i\in\{0,-1\},0\le j\le m\}$; the $m-1$ interior edges join $(-1,j)$ to $(0,j)$ for $0<j<m$ and are raised above $2mt$; $t$ bounds the boundary edges.
     - Case 2, pp. 46 to 48: the region is bounded by vertical segments of length less than $\varepsilon m/t_1$ and two geodesic segments, with interior weights at least $t_1-\varepsilon$.
     - The proof modifies a single positive-probability event, as the remark says.
   - Two small inaccuracies remain in the heuristic text: issue 14.
5. I2 issue 5, major, the attribution of (CE8) and (CE11). Repaired as asked at lines 60, 70, 204, 218 and 220, and I checked it against the source. `arXiv:2102.06337v2`, p. 9, displays:
   - (18): $B^u(0,e_1)=\omega_0+B^u(e_2,e_1)^+$.
   - (19): $B^u(0,e_2)=\omega_0+B^u(e_2,e_1)^-$.
   - (20): $\operatorname{Cov}(B^u(0,e_1),B^u(e_2,0))=-\sigma^2+(f(a)-m)(a-m)$.
   - It then states "Equations (18),(19) and (20) are due to T. Seppalainen [21]".
   - (CE11) at line 72 is (18) and (19) with $R=B^{\xi_*}(e_2,e_1)$. (CE8) at line 48 is $-1$ times (20), after $B(e_2,0)=-B(0,e_2)$.
   - The statement of Lemma 3.1 and (17) are on p. 8, and (18) to (20) are on p. 9, so the locator "Lemma 3.1, equations (18) to (20), p. 9" is correct.
6. I2 issue 6, major, the verdict paragraph. Repaired, and I checked the new text in full.
   - Line 3 now lists three obstructions, then Proposition 5.1, then Remark 5.2 labeled heuristic.
   - It states the clause on `arXiv:2507.08757v2` with `arXiv:1908.09040v3` for Theorems 1 and 3.
   - It says Theorem 3 "does not rely on unrefereed `R14` and repairs none of the finite-target or perturbed exponential claims of `R14`".
   - Line 294 uses the "needs these is not proved" wording.
   - Line 3 omits the reliance of Obstruction 2 on `arXiv:2611.33433v1`: issue 1.
7. I2 issue 7, lines 183 to 187. Repaired as asked.
   - Cases 1 and 2 are now proved on events measurable with respect to the conditioning, through $D_{\mathrm{good}}$ and the Harris inequality: $\{p=p_0\}$ is decreasing and $E_{p_0,d}$ is increasing.
   - Case 1 checked. For $\mathcal N(0,1)$, the shift $25\Delta/m$ has $\chi^2$-cost at most $e^{625}$. For $\mathrm{Unif}[0,1]$, the change of variables $\varphi_\varepsilon$ with $\varepsilon=8\Delta/(c_{\delta_0}m)$ gives gain $16\Delta$ and second moment $\exp(32/c_{\delta_0}^2)$. The union bound $m2^{-7m/6}\le m2^{-m}$ is correct.
   - Case 2 checked: the $R_i$ bounds hold and $(C_{\mathrm{rer}}+c_{\mathrm{up}})\ell(R_i)<d_i$.
8. I2 issue 8, line 195. Repaired as asked. $\mathbb P(\Omega_{\mathrm{conn}}(L)^c)\le 2(L+2)^4e^{-7w}$ is added, and it is at most $C'L^{-10}$ for large $L$.
9. I2 issue 9, constants. Repaired as asked.
   - $c_3$ and $c_5=\min(p_*/16,c_3/4)$ are defined.
   - $C_{\mathrm{conc}}=12$ holds because $(L+2)^4\le 6L^4$ for $L\ge 4$.
   - Every condition on $N_0$ at lines 164 to 166 holds for all large $N$ at the stated scales: $w$ of order $N/\log N$, $\Delta$ of order $N\sqrt{\log N}$, $B$ of order $N^{3/2}\sqrt{\log N}$, and $h_3$ of order $N^{1/2}(\log N)^{7/8}$.
   - The Chernoff step uses $\mu_Z\ge c_3\Delta N$ in Case 2, and the final Markov bound is $16/(p_*w)$.
10. I2 issue 10, lines 145 and 168. Repaired as asked.
    - $\mathbb P(G'\le\mathbb EG')\ge e^{-1}$ is now proved from the Prékopa–Leindler inequality, Gozlan–Léonard, Theorem 13.1, p. 73.
    - $G'$ has a continuous law, so the coordinatewise transforms $F_i(G')$ are uniform, and the log-concavity step is correct.
    - Nothing from `R14` is used.
11. I2 issue 11, lines 13 and 140. Repaired. The agreement statement is now labeled as using the preprint, with the chain checked under I1 issue 8 above. Issues 4 and 5 remain.
12. I2 issue 12, forward measurability. Repaired as asked at lines 13, 82 and 185.
    - `arXiv:2507.08757v2`, Theorem 3.10(b), p. 13, states $B^h\in\mathcal K_c^+$, defined in Definition 2.12, p. 10.
    - Past independence now follows from forward measurability and the product structure of $\mathbb P$, which is correct.
    - Line 74 states that $R$ is measurable with respect to $\{\omega_z:z\ge e_1\text{ or }z\ge e_2\}$, which is correct on the canonical space.
13. I2 issue 13, line 112 and $\Omega_{\mathrm{conc}}(L)$ at line 155. Repaired as asked.
    - The upper tail now comes from (BL6), `R17`, REFEREED.
    - The lower tail comes from (PV4), `R19`, REFEREED by `checks/README.md`, line 69. For $\ell\ge C_{\mathrm c}^2\log L$, the deviation $C_{\mathrm c}\sqrt{\ell\log L}$ is at most $\ell\le 2M_0\ell$ with $M_0=1$ for $\mathrm{Unif}[0,1]$. So (PV4) is in its quadratic regime, as line 155 says.
14. I2 issue 14, mixing terminology. Repaired as asked.
    - "Mixing in the ergodic-theoretic sense" replaces "strongly mixing" everywhere, Figure 2 at line 280 included.
    - Maruyama (1949) is labeled not checked directly.
    - `arXiv:math/0511078v1`, Theorem 7.1(1), p. 134, states that strong mixing of a nondegenerate stationary Gaussian sequence is equivalent to $f=|p|^2\exp(u+\tilde v)$ with $p$ a polynomial and $u,v$ continuous. That matches line 224.
    - The step "forces $\exp(\lambda|\tilde v|)\in L^1$" has no locator: issue 13.
15. I2 issue 15, line 216. Repaired as asked. The sentence is moved out of the theorem and labeled "Numerical".
16. I2 issue 16, the scope of Obstruction 1 at lines 60 and 204. Repaired as asked.
17. I2 issue 17, line 205. Repaired as asked. The reliance on `arXiv:2611.33433v1`, Theorem 2.1, p. 6, is stated at lines 203 and 205. I checked that p. 6 states differentiability of $g$ on $\operatorname{ri}U$ under (A1) to (A3).
18. I2 issue 18, line 145. Repaired as asked. The coined names are replaced by descriptions of the change of variables and the iterated slope bound.
19. I2 issue 19, line 138. Repaired by removal. The comparison now lists two gaps in `R14`, and Theorem 3 does not use `R14`.
20. I2 issue 20, line 210. Repaired as asked. $K_N$ is the leftmost maximizer over $[0,2\rho_*N]$, with $0\le k_0+W_N\le 2\rho_*N$.
21. I2 issue 21, line 294. Repaired as asked, and I checked the new statement.
    - At $t_*\in\mathcal E_{\mathrm{curv}}(F)$ where $f'_+$ is differentiable, $\nu((t_*-2\delta,t_*+2\delta))\le f'_+(t_*-2\delta)-f'_+(t_*+2\delta)=O(\delta)$. So $\gamma_M=1$ and $\mathbb E|S_n|\le Cn^{2/3}(\log(2n))^{1/3}$.
    - This is (U2) with $\beta=1/3$, and $\xi(1/3)=4/5$.
    - The sentence does not say that Theorem 2(3) rests on an unrefereed report: issue 15.

### Claim 3. Every other changed line

Accepted after the minor repairs in issues 11 to 16 below.

Scope: every changed line falls within the scope the corrections file states.
- Round 1 covers lines 3, 13, Sections 2 and 3, line 204, and Sections 7 and 8.
- Round 2 covers lines 3 and 13, Theorem 1's attribution and Steps 1, 2 and 4, Section 4, Section 5 with the new Proposition 5.1 and Remark 5.2, Sections 7 and 8, and `../sources.md`.
- The one change inside Section 6, line 280, replaces "strongly" by "ergodic-theoretic" in the caption of Figure 2. The corrections file lists it under I2 issue 14.

Correctness: the changed lines that no referee issue asked for are renames, locator additions and the new Section 5 heading text. Each is correct apart from issues 11 to 15 below. In `N/sources.md`:
- The added locators "Theorem 3.14" for `arXiv:2507.08757v2` and "Theorem 13.1 (p. 73)" for `arXiv:1003.3852v1` are correct.
- The row for `arXiv:math/0511078v1` is correct for Theorem 7.1(1), p. 134. I did not check its other locators, which result 16 does not use.
- The row for `arXiv:2411.03528v1` is not cited by result 16, and I did not check it.
- A blank line breaks the table: issue 16.

### Claim 4. Result 16 as a whole

Accepted after the sixteen minor repairs below. No fatal or major issue remains.

Every claim that I1 and I2 accepted stands at `a4065f7` with its repairs:
- Theorem 1, parts 1 to 3, with (CE2) to (CE11).
- Theorem 2, parts 1 to 3, with (CE12) to (CE15).
- Theorem 3, with (CE16) to (CE20).
- Obstructions 1, 2 and 3 of Theorem 4, with (CE21).

Proposition 5.1 is new and proved. Remark 5.2 is correctly labeled heuristic and is not used anywhere.

Inputs and their status:
- Nothing from Track 3, `R13` or `R14` is used as proved. `R13` is not cited. `R14` appears at lines 3, 136 and 138 as a comparison, and at line 241 inside heuristic Remark 5.2(1).
- The unrefereed input is `../all-n-variance/REPORT.md`, whose second delta check is running by `checks/README.md`, line 93. It is used by Theorem 2(3) and flagged at lines 3, 86, 88, 102, 108 and 132, but not at line 294 (issue 15).
- The refereed inputs are `brownian-limit` (`R17`), `power-variance` (`R19`) and `busemann-upper` (`R29`). The last is still called unrefereed at lines 3 and 108 (issue 3).
- The preprint `arXiv:2507.08757v2` gives the canonical-space cocycle in Theorems 1 and 3. The published alternative, `arXiv:1908.09040v3`, Theorem A.1, is stated at lines 3, 13, 21 and 140.

Every reliance on `arXiv:2611.33433v1`, version 1, posted 24 November 2026, Theorem 2.1, p. 6. Its moment hypotheses, as summarized in its abstract on p. 1, hold for nondegenerate bounded laws and for $\mathcal N(0,1)$; I1 checked (A1) to (A3).
- Theorem 2(3): nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$. This is stated at lines 3 and 88.
- Obstruction 2 of Theorem 4: nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$. This is stated at lines 203 and 205, but not at line 3 (issue 1).
- Theorem 2(1), the Newman–Piza transversal bound at $t_*\in\mathcal E_{\mathrm{curv}}(F)$ at line 93. It is proved without the preprint, but it has content only because the preprint makes $\mathcal E_{\mathrm{curv}}(F)$ nonempty. Lines 3 and 88 call Theorem 2(1) free of curvature and of the preprint without this exception (issue 2).
- Section 8, line 294: the $O_{\mathbb P}(N^{4/5}(\log(2N))^{1/5})$ statement is at points of $\mathcal E_{\mathrm{curv}}(F)$. The line correctly says that a direction in $\mathcal E_{\mathrm{curv}}(F)$ at which $f'_+$ is differentiable is not known to exist.
- Not used by: Theorem 1, (CE12), (CE13), Theorem 2(2), Theorem 3, Obstructions 1 and 3, and Proposition 5.1. Line 11 obtains full measure of $\mathcal D$ from concavity alone.

Controls: nothing in result 16 contradicts RO-1 to RO-16.
- Theorem 2(3) and Obstruction 2 assume $t_*\in\mathcal E_{\mathrm{curv}}(F)$ and do not derive (Curv) from qualitative or $C^{1,1}$ inputs (RO-1, RO-2).
- Theorem 3 does not claim a strip-coalescence window $m\ll h^3$ from off-path shifts (RO-14). Remark 5.2(1) repeats the cost computation of RO-14 and is labeled heuristic.
- No claim relates the four-point rate to differentiability (RO-11).

## Issues

All sixteen issues are minor. None is fatal or major.

1. Minor, line 3. The summary of Obstruction 2 does not say that nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on the preprint, although lines 203 and 205 do. Repair: after "i.i.d. comparison walks in the primal comparison route in Obstruction 2" insert ", where nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on `arXiv:2611.33433v1`, Theorem 2.1, p. 6,".
2. Minor, lines 3 and 88, unchanged since `f1fe998`. Theorem 2(1) is described as proved "without `arXiv:2611.33433v1` and without curvature", but line 93 states its transversal bound at $t_*\in\mathcal E_{\mathrm{curv}}(F)$.
   - Repair at line 3: after "at $t_*\in\mathcal E_{\mathrm{curv}}(F)$" insert ", where nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on `arXiv:2611.33433v1`, Theorem 2.1, p. 6,".
   - Repair at line 88: after "without curvature hypotheses on $g$" insert ", except the transversal bound in part 1, which is stated at $t_*\in\mathcal E_{\mathrm{curv}}(F)$, where nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ rests on `arXiv:2611.33433v1`, Theorem 2.1, p. 6".
3. Minor, lines 3 and 108. "The unrefereed `../busemann-upper/REPORT.md`" is out of date: `checks/README.md` at `a4065f7`, line 103, records `R29` REFEREED. Repair: delete "unrefereed" in both places.
4. Minor, line 13. `arXiv:2507.08757v2`, Lemma 2.6, is on p. 8. Repair: "pp. 9 to 14" becomes "pp. 8 to 14".
5. Minor, line 13. "This extended-space process agrees almost surely with $B^{\xi_*}(\omega(\widehat\omega))$ at every $t_*\in\mathcal D$" reads as a simultaneous statement, but the cited results, for example Theorem 3.10(a) of `arXiv:2507.08757v2`, are for each fixed tilt. Repair: "for each fixed $t_*\in\mathcal D$, this extended-space process agrees almost surely with $B^{\xi_*}(\omega(\widehat\omega))$".
6. Minor, line 58, unchanged since `f1fe998`. The third hypothesis of Theorem 1(3) is imposed "at $L=\lfloor c_0W_N\rfloor$", but $c_0$ is not defined there, and line 132 defines a different $c_0$. Repair: write "at $L=\lfloor c_LW_N\rfloor$ for a fixed $c_L\in(0,1]$, with $N$ large enough that $W_N+L\le\lfloor\rho_*N\rfloor$ as required at line 50".
7. Minor, line 60. The dual graph $\mathcal G^{\xi*}$ on $\mathbb Z^{2*}$ is defined in `arXiv:1908.09040v3`, Section 4.2, p. 17. Section 4.3, "Flow of Busemann measure", begins on p. 21, and p. 22 only refers back to a dual graph "introduced in Section 4.2". This locator was I1's suggestion. Repair: "Section 4.3, p. 22" becomes "Section 4.2, p. 17".
8. Minor, line 62, unchanged since `f1fe998`. "The primal sandwich (CE9)" is one of the coined names that I1 issue 17 removed elsewhere. Repair: "the comparison (CE9)".
9. Minor, lines 108 and 124. The page numbers for `arXiv:1511.03262v2` are wrong. Theorem 4.11 and (4.9) are on p. 81; p. 80 holds Theorem 4.10; the sketch of the proof of (4.9) runs from p. 81 to p. 83; and (3.30) is on p. 64. These locators were I1's suggestions.
   - Repair at lines 108 and 124: "Theorem 4.11, p. 80, and the sketch of (4.9), pp. 80 to 81" becomes "Theorem 4.11, p. 81, and the sketch of the proof of (4.9), pp. 81 to 83".
   - Repair at line 108: "(3.29) to (3.30), pp. 61 to 63" becomes "(3.29) to (3.30), pp. 61 to 64".
10. Minor, line 124, unchanged since `f1fe998`. "Bounds the integral by $C'(\sqrt{(n/\delta)\log(2n/\delta)}+n\nu_*(2\delta))$": the bound is for $\delta^{-1}$ times the integral. Repair: "bounds $\delta^{-1}$ times the integral by".
11. Minor, line 205.
    - "Take tilts $t_\lambda,t_\eta\in(0,1)$": $\mu_1(t)$ is defined for $t\in\mathcal D$, and Theorem 1(3) at line 58 takes tilts in $\mathcal D$. Repair: "take tilts $t_\lambda,t_\eta\in\mathcal D$". Such tilts exist because $(0,1)\setminus\mathcal D$ is at most countable, and the bound $\delta_\pm\ge c_{\mathrm{curv}}W_N/N$ is unchanged.
    - "For every $L\ge 1$," before (CE21) refers to nothing in the display. Repair: delete it, and add after (CE21) "and hence $\mathbb P(E_R\cap E_L)\ge c_{\mathrm{walk}}\delta_+\delta_-$ for every $L\ge 1$ in the comparison model, because the events in (CE21) are contained in $E_R\cap E_L$".
12. Minor, line 209. "Then the third hypothesis of Theorem 1(3) fails whenever $W_N\ge N^{3/4}$" is not proved as stated.
    - Why the third hypothesis alone does not fail: at $\xi\ge 3/4$ and $\beta\le 1$, the condition $2\theta\beta(1-\xi)>1/2$ forces $\theta>1$. By (CE21), $c_{\mathrm{walk}}\delta_+\delta_-\le C_3(\delta_+\delta_-)^\theta+C_3N^{-\alpha_1}$ with $\delta_+\delta_-\ge c_{\mathrm{curv}}^2N^{-1/2}$. This fails for large $N$ only if $\delta_+\delta_-\to 0$. That needs the second hypothesis, $\Delta\mu\le C_2N^{-\beta(1-\xi)}$, because $\delta_\pm\le\delta_0$ alone allows $\delta_+\delta_-$ to stay bounded below.
    - Theorem 1(3) is also stated only for $\xi\in(0,3/4)$.
    - Repair: "then the second and third hypotheses of Theorem 1(3), read at width $W_N\ge N^{3/4}$, cannot both hold for all large $N$".
13. Minor, line 224. "Which forces $\exp(\lambda|\tilde v|)\in L^1$ for every $\lambda>0$" has no locator. The statement is Zygmund's theorem on conjugates of continuous functions, which I did not check. Repair: add a checked locator for that theorem, for example in Zygmund, *Trigonometric Series*, Vol. I, Chapter VII, or label it not checked directly.
14. Minor, line 242, heuristic text. "$\mathbb P(\omega_e>2mt)^{m-1}$, for instance $\exp(-2m^2t)$ for exponential tails" is inexact: for $\mathrm{Exp}(1)$ the factor is $\exp(-2m(m-1)t)$. "Of area up to $\Omega(m^2)$" mixes an upper bound with $\Omega$.
    - Repair: "for instance $\exp(-2m(m-1)t)$ for $\mathrm{Exp}(1)$ weights".
    - Repair: "of area $O(m^2)$".
15. Minor, line 294. The $O_{\mathbb P}(N^{4/5}(\log(2N))^{1/5})$ sentence uses the last sentence of Theorem 2(3) without saying that it rests on the unrefereed `../all-n-variance/REPORT.md`. Repair: after "the last sentence of Theorem 2(3)" insert ", which rests on the unrefereed `../all-n-variance/REPORT.md`, Lemma 2.1,".
16. Minor, `N/sources.md`, after the row for `ahlberg_hoffman.pdf`. A blank line ends the Markdown table, so the rows for `bradley_2005_mixing.pdf` and `bradley_2024_boundary.pdf` do not render as part of it. Repair: delete the blank line.

## What remains open or unchecked

- The inputs from `N/brownian-limit/REPORT.md`, (BL6), and from `N/all-n-variance/REPORT.md`, Lemma 2.1, (AV1) and (AV3) to (AV5), and Step 1 of Theorem 1, which I was not allowed to open. For (BL6) I relied on I1's check and on the quotation in `N/power-variance/REPORT.md`. The `all-n-variance` inputs are unrefereed, so Theorem 2(3) is proved conditionally on them.
- Ferguson (1964), Crawford (1966), Ferguson (2000), Maruyama (1949), Zygmund and Boucheron–Lugosi–Massart, which the report labels as not checked directly, as did I.
- Locators unchanged since `f1fe998` that I did not recheck:
  - `arXiv:1510.00859v2`, Lemma 4.1, p. 15.
  - `arXiv:math/0301055v4`, Theorem 2.4, p. 5.
  - `arXiv:1510.00860v3`, Lemma 4.1, p. 16.
  - `arXiv:1911.03792v4`, Lemma 4.6, (4.35) to (4.37), pp. 24 to 26.
  - `arXiv:2204.02332v5`, Lemma 2.6, (2.19).
- In Theorem 3, I checked every changed step in full. I re-read the unchanged steps, which I2 accepted, without redoing I2's check of them.
- Section 6 and its numerical claims, lines 244 to 280, which change only at line 280. Numerics decide nothing here.
- The open questions that the report states: an unconditional all-$N$ power bound on $|K_N(0)-\rho_*N|$ at a direction known to exist; a coalescence exponent $\alpha>1/2$ by the comparison (CE9); and whether $\mathcal E_{\mathrm{curv}}(F)$ contains a point at which $f'_+$ is differentiable.

Referee report complete.
