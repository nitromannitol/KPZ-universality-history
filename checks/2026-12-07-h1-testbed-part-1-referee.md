# Referee report M1: Theorem 1 of the report on (H1) for non-integrable laws, result 19

What I checked. I checked commit `f2aae22` and read every repository file with `git show f2aae22:<path>`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. In `N/h1-testbed/REPORT.md` I read line 3, the verdict paragraph; lines 5 to 23, Section 1; lines 25 to 128, Section 2, with the statement of Theorem 1 at lines 29 to 57, its scope, attribution and idea at lines 59 to 63, and its proof at lines 65 to 128; and lines 302 to 312, Sections 7 and 8, as far as they concern Theorem 1. I did not check Sections 3 to 6. I read `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, and tested the theorem against RO-1 and RO-2.

Background, compared with the version the referees accepted according to `checks/README.md`:
- `N/brownian-limit/REPORT.md`, `R17`: Section 1 and the definition of (H1) through `arXiv:math/0406606v2`.
- `N/power-variance/REPORT.md`, `R19`, accepted at `3045178`: Theorem 1(2) with (PV4), the conditions (U1) to (U3) at lines 180 to 182, Theorem 3 at line 228, and Theorem 4 with Step 3 of its proof.
- `N/busemann-upper/REPORT.md`, `R29`, accepted at `1aa3e82`: Theorem 2 at line 111, (BU12) at line 147, and Step 3 ending at line 169, which I compared with `1aa3e82`.
- `N/perturbed-exp/REPORT.md`, `R30`, accepted at `1aa3e82`: (PE2), Theorem 1(2) with (PE7) and (PE8), and Theorem 3 at line 296.
- `N/coalescence-exit/REPORT.md`, `R31`, accepted at `a4065f7`: Theorem 2(1) with (CE12) and (CE13) at lines 93 to 97 and its proof at line 124, the attribution at line 108, and Theorem 2(3) at lines 102 to 106.
- `N/testbeds-refereed/REPORT.md`, `R32`, accepted at `8ff66d4`, with wording repairs at `f2aae22`: Lemma 1.1(3) and (5), the definition of $\mathcal E_{\mathrm{curv}}^{\sup}(F)$, Theorem 4(1) and Theorem 6.

In each of these, the statements that Theorem 1 uses are the same at `f2aae22` as at the accepted version, except `R29`, line 169, which Issue 10 discusses. Of the referee reports, I opened only `checks/2026-12-06-busemann-upper-delta-check.md`.

Sources, from `N/sources/` as listed in `N/sources.md`:
- `geodesics.txt`, `arXiv:1510.00860v3`, the version dated 27 Nov 2026: Lemma 4.1(a) and (b) with equation (4.1), Theorems 3.3 and 3.4 with equations (3.9) and (3.10), Theorem 4.3 with equation (4.4), pp. 14 to 18, and the bibliography.
- `cocycles.txt`, `arXiv:1510.00859v2`: Assumption (2.1) and Theorem 3.1.
- `jrs_geometry_2023.txt`, `arXiv:1908.09040v3`: assumption (1.1), Theorems A.1 and A.4 and Remark A.5, pp. 49 to 51.
- `adh_50years.txt`, `arXiv:1511.03262v2`: Theorems 4.10, 4.11 and 4.19 with their proofs, pp. 80 to 93.
- `martin_shape.txt`, `arXiv:math/0301055v4`: Propositions 2.1 and 2.2 and Theorems 2.3 and 2.4 with (2.8), pp. 4 to 5.
- `seppalainen_cgm.txt`, `arXiv:1709.05771v3`: Theorem 5.3.
- `seppalainen_shen.txt`, `arXiv:1911.03792v4`: Theorem 2.2 and Corollary 2.4.
- `ganguly_hegde.txt`, `arXiv:2007.03594v2`: Assumptions 1 to 4 and Proposition 1.10.

I downloaded no paper, made no web search, ran no numerics, and opened none of the files that the brief excludes.

## Verdicts

1. Condition (AC), the set $\mathcal D_{\mathrm{AC}}$, and the properties used at its points. Accepted after the minor repairs in Issues 3, 4, 9 and 10.
   - The definitions at lines 13 and 29 are correct. $A$ is Borel, because the set where the monotone right-continuous function $f'_+$ is differentiable, and its derivative there, are Borel. The set of Lebesgue density points of $A$ is Borel, and Lebesgue's density theorem gives $\operatorname{Leb}(\mathcal D_{\mathrm{AC}})=\operatorname{Leb}(A)>0$.
   - At a point $t_*\in\mathcal D_{\mathrm{AC}}$, the proof uses five properties, and I verified each.
     - $t_*\in\mathcal D$. Differentiability of $f'_+$ at $t_*$ makes $f'_+$ continuous there, and $f'_-(t_*)=\lim_{s\uparrow t_*}f'_+(s)$.
     - $\nu([t_*-\delta,t_*+\delta])\le f'_+(t_*-2\delta)-f'_+(t_*+\delta)\le C_M\delta$ for $\delta\le\delta_1$, again by differentiability of $f'_+$ at $t_*$.
     - The one-sided densities of $A$ at $t_*$ are at least $7/8$ at every scale $\delta\le\delta_2$, by Lebesgue's density theorem, because a density point has one-sided density $1$ on both sides.
     - $\nu(B)\ge\varepsilon_0\operatorname{Leb}(B\cap A)$ for every Borel set $B\subset(0,1)$. Steps 1 and 2 use this in (BU12) and (H1T9). It rests on the differentiation theorem for Radon measures on $\mathbb R$: Lebesgue-almost everywhere, $f'_+$ is differentiable with derivative $-d\nu_{\mathrm{ac}}/dt$. The report does not name this theorem; see Issue 3.
     - $t_*\in\mathcal E_{\mathrm{curv}}(F)$ and $U_{\xi_*}=\{\xi_*\}$. This holds, by the argument that Issue 10 writes out.
   - Would a single point with second-order contact suffice? No, not for this proof. Take a concave $f$ whose curvature measure on $(t_*-1/16,t_*+1/16)$ equals $\sum_{j\ge 2}16^{-j}(\delta_{t_*-16^{-j}}+\delta_{t_*+16^{-j}})$. Then $s/16<\nu((t_*,t_*+s])\le 16s/15$ for $s\le 1/256$. Hence $\frac{1}{32}h^2\le f(t_*)+f'(t_*)h-f(t_*+h)\le\frac{8}{15}h^2$ for $|h|\le 1/256$. So $t_*\in\mathcal D$, and $t_*\in\mathcal E_{\mathrm{curv}}(F)$ by the convexity argument of Issue 10, and (U3) of `R19` holds with $\alpha=1$. Yet for every $j\ge 2$ the window $(t_*-\delta_0,t_*-\frac14\delta_0]$ of Step 1 with $\delta_0:=16^{-j}/2$ has $\nu$-mass zero. The input of Step 1 is therefore absent at every such scale, because curvature in the form of atoms can be crossed at a single dyadic step at small cost.
   - Whether (H1T1) holds at such a point is open. `R19`, Theorem 4(2), records the closest open question: whether two-sided quadratic contact at a single direction, without nearby curvature, forces uniform-in-$k$ dyadic confinement.
   - Which statements need positive measure:
     - Part 1 at a fixed $t_*$ needs $\nu\ge\varepsilon_0\operatorname{Leb}$ on a set whose one-sided lower densities at $t_*$ are at least $7/8$. This is a positive-measure condition in every neighbourhood of $t_*$, not a pointwise contact condition.
     - Part 2 needs $\operatorname{Leb}(A\cap(0,t_*))>0$.
     - Part 3 uses at $t_*$ only the pointwise bound $\nu([t_*-\delta,t_*+\delta])\le C_M\delta$, together with parts 1 and 2.
     - The assertions $\mathcal D_{\mathrm{AC}}\ne\emptyset$ and $\operatorname{Leb}(\mathcal D_{\mathrm{AC}})>0$ need $\operatorname{Leb}(A)>0$, that is, (AC).
   - Controls. Under RO-1 (AC) fails, and Theorem 1 does not apply. Under RO-2 (AC) holds, and Theorem 1 applies at the density points of the fat Cantor set. This is consistent, because the proof uses the densities only at the fixed fraction $7/8$, with no rate. There is no conflict with `RULED-OUT.md`.

2. Theorem 1(1). Accepted after the minor repairs in Issues 8 and 13.
   - I checked every step and constant of Step 1, lines 71 to 84.
     - Geometry at line 76. $W\le k$ gives $y_0\le(\sigma_*+1)k+1$. With $x_0\le k-1$ this gives $x_0+y_0\le\frac{1+t_*}{t_*}k$, and $y_0-\sigma_*x_0\ge W$ gives $t_*-t(w_0)\ge\delta_0$.
     - Stopping and covering. For $1\le r\le R_*$ the vertex $u_r$ lies on row $y_r$, so $u_r=w_r$. The intervals $J_0,\dots,J_{R_*}$ are consecutive and cover $(t_*-\delta_0,t_*-\frac14\delta_0]$. $R_*<\infty$ almost surely by directedness.
     - Pigeonhole and deficit. $\operatorname{Leb}(A')\ge\frac58\delta_0$. $\sum_{r\ge0}2^{-r/8}=(1-2^{-1/8})^{-1}\approx 12.05<13$, so some $m_r\ge\frac{\delta_0}{26}2^{-r/8}$. The rearrangement $\int_S(x-a)\,dx\ge\frac12\operatorname{Leb}(S)^2$ holds for every Borel $S\subset(a,\infty)$. Together these give $c_{\mathrm{def}}=\varepsilon_0/(2\cdot 676)=\varepsilon_0/1352$.
     - Lengths and logarithms. $|u_{r+1}|_1\le X_r+y_{r+1}\le K_\rho y_r$. $C'_0$ follows from $\log(2+K_\rho 2^ry_0)\le(1+\log_2(2K_\rho))\log(2^{r+1}y_0)$. Also $\sup_{r\ge 0}(\sqrt{r\log 2}+1)2^{-r/4}\approx 1.33\le 3$.
     - Forcing. $\mathbb E G'_{0,w}+\mathbb E G'_{w,u}\le g(u)-D(w,u)$, so the three centred terms sum to at least $\frac12D(w_r,u_{r+1})$, and one of them is at least $s_r$.
     - Union bound. Both branches of (H1T8) with $L\le K_\rho2^ry_0$ give $c_2^{\mathrm{ex}}$. The pair count is at most $(\rho_*y_r+1)(X_r+y_r+2)\le C_{\mathrm{pair}}4^ry_0^2$. Using $2^{r/2}\ge\frac12+\frac r3$, the sum is $\sum_r4^r2^{-8r}<2$.
     - Lower tail, line 84. I rederived (H1T9) by the integration by parts that line 72 describes, and checked $t(w_0)-t_*>\delta'_0$.
     - "In particular" bound. $C_1k^2(2k)^{-c_1(C'_{\mathrm{exit}})^4}\le C_1k^{-10}$ once $C'_{\mathrm{exit}}k^{3/4}(\log(2k))^{1/4}\le c_{\max}k$.
     - Dependences. The constants depend on $F$ only through $C_{\mathrm c}$, $\lambda_{\mathrm c}$ and $C_0$, and on $t_*$ through $\rho_*$, $\varepsilon_0$, $\delta_1$ and $\delta_2$, as stated.
   - Inputs at line 65. Both (PV4) and (PE8) state the half-open version for $G'_{0,x}$ with $L=a+b$, so (H1T8) for $G'_{u,v}$ follows by stationarity with the stated $C_{\mathrm c}$ and $\lambda_{\mathrm c}$. (CE12) holds for every bounded law and for $\mathcal N(0,1)$, with no condition on $\mathbb P(\omega_0=b)$; (TR3) covers Testbeds 1A, 1B and 2.
   - Is it a known result? Not in this form for these laws, as far as the sources in `N/sources/` go.
     - The mechanism is Newman's. In planar first-passage percolation under uniform curvature, semi-infinite geodesics stay in cones of aperture $|x|^{-1/4+\varepsilon}$ with probability at least $1-c^{-1}e^{-c|x|^c}$: `arXiv:1511.03262v2`, Theorem 4.19 and its proof, pp. 92 to 93. The point-to-point wandering exponent $3/4$ of Newman and Piza is Theorems 4.10 and 4.11, pp. 80 to 81.
     - The point-to-point version for directed LPP at points of $\mathcal E_{\mathrm{curv}}(F)$, for bounded laws and $\mathcal N(0,1)$, is `R31`, Theorem 2(1).
     - For $\mathrm{Exp}(1)$ weights, sharper exit bounds at scale $k^{2/3}$ were proved with the stationary model: `arXiv:1709.05771v3`, Theorem 5.3, and `arXiv:1911.03792v4`, Theorem 2.2.
     - `arXiv:2007.03594v2`, Proposition 1.10, gives transversal fluctuations of order $n^{2/3}$ under its Assumptions 1 to 4, which are not known for these laws.
     - What is new in part 1 is the semi-infinite cocycle geodesic in directed LPP, curvature required only on a set of density $7/8$ at $t_*$, the scale $k^{3/4}(\log(2k))^{1/4}$, and the tail $\exp(-c_1W^4/k^3)$. Issue 8 asks that the mechanism be credited.

3. Theorem 1(2). Accepted. Issue 7 corrects how the report relates it to `R29`.
   - I checked Step 2, lines 86 to 94.
     - Covering. The intervals cover $[t_a,t_b]$ because $t(w_0)=0<t_a$ and $t(u_{R_*+1})>t_b$. From $\operatorname{Leb}(A_0\cap J_r)\ge\frac{\ell_0}{13}2^{-r/8}$ and $|w_r|_1\ge 2^rK$ follows $c'_{\mathrm{def}}=\varepsilon_0\ell_0^2/338$, and the sum over $r$ is as stated.
     - Lower tail. $I_0\ge\omega_0$ is recovery: `arXiv:1510.00860v3`, Theorem 3.3(ii), equation (3.3), for bounded laws, and `arXiv:1908.09040v3`, Theorem A.1, for the testbeds.
     - (H1T10) follows from `arXiv:1510.00860v3`, Lemma 4.1(a), along $(0,0)\to(0,\tau_1)\to(1,\tau_1)$ and recovery along column $1$. It uses only the cocycle identity and recovery, so it holds for weights of either sign.
     - Chernoff step. $\mathbb E\exp(\lambda_0\sum)\le M(\lambda_0)^{2j+1}$. $M(\lambda_0)<\infty$ for the stated $\lambda_0$, because $|\omega_v^\varepsilon|\le\omega_v^0+\varepsilon|V_v|$ and $\mathbb E e^{\omega_v^0/2}=2$. $M(\lambda_0)>1$ by nondegeneracy. Finally $2K\log M(\lambda_0)\le\frac12\lambda_0u$ for $K=\lfloor\kappa_0u\rfloor$.
   - Relation to `R29`. For bounded laws with $\mathbb P(\omega_0=b)<p_c$, part 2 at $t_*\in\mathcal D_{\mathrm{AC}}$ is a special case of `R29`, Theorem 2(3). That theorem needs only $t_*\in\mathcal E_{\mathrm{curv}}(F)$ and $\nu_{\mathrm{ac}}((0,t_*))>0$, and both hold on $\mathcal D_{\mathrm{AC}}$. For other bounded laws, part 2 removes the hypothesis $\mathbb P(\omega_0=b)<p_c$. For Testbeds 1A, 1B and 2, part 2 is new.

4. Theorem 1(3). Accepted, with the minor Issues 14 and 15.
   - Sandwich.
     - Monotonicity of $f_{k'}$. A maximizing path from $(0,0)$ to $(k'-1,y)$ and one from $(1,0)$ to $(k'-1,y+1)$ start in the order left, right and end in the order low, high, so they share a vertex. Exchanging tails there gives the stated inequality.
     - (H1T11). It follows from $B^{\xi_*}(u,(k',y))\ge G'_{u,(k',y)}\ge G_{u,(k'-1,y)}$ by recovery, with equality at $y=Y_{k'}(u)$ by Lemma 4.1(a), because the geodesic enters column $k'$ from the left.
     - The ordering $Y_{k'}(e_1)\le Y_{k'}(0)$ at line 100 is true but is not used.
   - Measurability.
     - $f_{k'}(y_a)$ with $k'\le k$ depends only on $\omega_v$ with $0\le v_1\le k-1$ and $0\le v_2\le y_a$, and $y_a$, $M$ and $T$ are deterministic. So $\overline X_k$ is $\mathcal G_{[0,k-1]}$-measurable and independent of $\mathcal G_k^+$.
     - For bounded laws, $I_j$ is almost surely the limit of $G'_{(j,0),v_n}-G'_{(j+1,0),v_n}$ by `arXiv:1510.00859v2`, Theorem 3.1. For the testbeds the same holds by `R32`, Lemma 1.1(5). Hence $\mathcal H_k^+\subset\mathcal G_k^+$ up to null sets, which is enough for every conditional expectation used.
   - Bounds.
     - $\mathbb P(E_{k'}^c)\le 2^{11}C_1k^{-10}$. The proof in fact gives $\sigma_*(k'-1)-y_a\ge W$.
     - $\Delta_1(k)$. The telescoping at line 112 uses $T_{e_1}$-invariance. The concavity bounds at line 114 hold with $t_{\mathrm{lo}}<t_*<t_{\mathrm{hi}}$. I rederived the identity (H1T12) and checked the window bound $C_MC'_{\mathrm{ang}}W/k$ and the mean-rate terms $\frac{2C_0}{M}\sqrt{(k+y_b)\log(2+k+y_b)}$.
     - $L^q$ bound at line 122. Minkowski's and Jensen's inequalities give $(2T)^{1-1/q}\Delta_1^{1/q}$, that is, the exponent $1-\frac{3}{4q}$ of $\log(2k)$.
     - The tail term is $\|(|I_0|-T)_+\|_q\le C''_q(2k)^{-10/q}$ with $e^{-c_2T}=(2k)^{-10}$.
   - $\sigma$-algebras at line 126.
     - (H1T4) and (H1T5) are first proved in $\mathcal G_k^+$, using $\mathbb E[\overline X_k\mid\mathcal G_k^+]=\mathbb E\overline X_k$ and $\mathbb E I_0=\mu_1$, and then pass to $\mathcal H_k^+$ by the tower property and contraction.
     - The second inequality of (H1T6) uses that $g$ is $\mathcal G_k^+$-measurable. The first uses $I_k\in\mathcal G_k^+$ and the split at $T$.
     - The variance sum in (H1T7) is correct, with the term $k=1$ bounded by $\operatorname{Var}(I_0)$.
     - For the reversed past, $\widetilde{\mathcal H}_0=\mathcal H_0^+$, and $T_{ke_1}$-invariance gives $\mathbb E[X_{-k}\mid\mathcal H_0^+]\stackrel{d}{=}\mathbb E[X_0\mid\mathcal H_k^+]$.
   - I verified every exponent in (H1T3) to (H1T7).

5. Theorem 1(4). Accepted as a deterministic statement about $\nu_{\mathrm{st}}$, after the minor repair in Issue 16. The obstruction that lines 3 and 59 draw from it is accepted only after the major repair in Issue 1.
   - $f_{\mathrm{st}}$ has the properties claimed at line 57: it is concave, symmetric, in $C^1((0,1))$, and its curvature measure $\nu_{\mathrm{st}}$ is the measure of `R19`, Theorem 4(3).
   - The bound at line 128 is correct. The level-$m$ interval containing $t$ has length $2^{-r-1}4^{-2^m}$ and mass $2^{r/2}2^{-m}$, and $\log_2(1/h_m)=r+1+2^{m+1}$ gives $2^{-m}\ge 2/\log_2(1/h_m)$.
   - For the obstruction, the first failing step is the link from part 4 to the route, which is not proved. Step 3 bounds $\Delta_1(k)$ from above by the telescoped mean, and line 118 bounds that mean from above by $\nu((t_{\mathrm{lo}},t_{\mathrm{hi}}])$ plus mean-rate terms. A lower bound on the $\nu_{\mathrm{st}}$-mass of a window blocks the route only together with a lower bound on the telescoped mean in terms of curvature mass, and the report does not prove one.
   - The scope "purely singular" is also wrong. The middle-thirds Cantor measure is purely singular, yet it gives a window term polynomially small in $k$.
   - Issue 1 gives the missing lower bound, which is short, and the corrected scope.

6. Consequences drawn with refereed results. Accepted after the minor repairs in Issues 5, 6 and 11.
   - (U1). (H1T7) gives (U1) of `R19` for every $\beta\in(0,1/4)$, with $n_0$ depending on $\beta$, because of the factor $(\log(2n))^{5/4}$. It does not give $\beta=1/4$. Part 2 supplies $I_0\in L^2(\mathbb P)$.
   - What `R19`, Theorem 3, then gives. Theorem 3(1), third case, gives $\operatorname{Var}B^{\xi_*}(0,Ne_1)\ge c_\delta N^\delta$ for every $\delta<\beta/(3+\beta)$, hence for every $\delta<1/13$. This holds for bounded laws with $\mathbb P(\omega_0=b)<p_c$, a hypothesis that Theorem 1 does not assume. `R30`, Theorem 3(1), gives the same range $\delta<1/13$ for Testbeds 1A, 1B and 2.
   - This consequence is weaker than what is already available at the same points from refereed results.
     - At $t_*\in\mathcal D_{\mathrm{AC}}$, condition (U3) holds with $\alpha=1$. Indeed $\Delta_m(k)=(k+m)\varphi(t-t_*)$ with $t=k/(k+m)$ and $\varphi(h)=\int_0^h\nu((t_*,t_*+s])\,ds\le\frac{C_M}{2}h^2$ for $|h|\le\delta_1$, so $\Delta_m(k)\le\frac{C_M}{2}m^{-1}(k-\rho_*m)^2$ when $|k-\rho_*m|\le r_0m$ with $r_0:=\min(\delta_1,\rho_*/2)$.
     - So `R19`, Theorem 3(3), gives every $\delta<1/8$ for bounded laws with $\mathbb P(\omega_0=b)<p_c$, and `R30`, Theorem 3(3), gives every $\delta<1/12$ for Testbeds 1A, 1B and 2.
     - Moreover `R31`, Theorem 2(1), line 97, gives $\widehat{\mathbb E}|S_L^+(t_1)|\le C_4L^{2/3}(\log(2L))^{1/3}$ at every $t_1$ where $f'_+$ is differentiable, for bounded laws and $\mathcal N(0,1)$. On $\mathcal D_{\mathrm{AC}}$, $B^{\xi_*+}=B^{\xi_*}$ almost surely. So (U2) holds there for every $\beta<1/3$, and Theorem 3(2) of `R19` or `R30` gives every $\delta<1/8$.
     - Hence (H1T7) adds no variance lower bound. Its new content is the $L^2$ upper bound itself. In $L^1$ it is weaker than `R31`, Theorem 2(1), because $\|S_n\|_1\le\sigma_n=O(n^{7/8}(\log(2n))^{5/8})$.
   - No reliance on `arXiv:2611.33433v1` or `arXiv:2507.08757v2`. The claim is true at every step.
     - Bounded laws. `arXiv:1510.00859v2`, Theorem 3.1, under its Assumption (2.1), gives the Busemann limit at $t_*$, because $U_{\xi_*}=\{\xi_*\}$ and $t_*\in\mathcal D$. `arXiv:1510.00860v3`, Lemma 4.1 and Theorem 4.3, give the geodesic identity and directedness. The transfer from the extended space is the subject of Issue 11. These are published papers; the 27 Nov 2026 version of `arXiv:1510.00860v3` cites neither preprint, and its reference [16] is Damron and Hanson.
     - Testbeds. `R32`, Lemma 1.1(5), rests on `arXiv:1908.09040v3` and `arXiv:1810.03580v2`. Theorem A.4 of `arXiv:1908.09040v3` is stated under its assumption (1.1): a continuous law, positive variance and a moment of order $p>2$. All three testbeds satisfy (1.1), and Remark A.5 removes the lower bound on the weights.
     - The remaining inputs use no cocycle and no preprint. (CE12) is Alexander's skeleton argument in LPP, (TR3) is from `R32`, (PV4) and (PE8) are concentration inequalities, and (BU12) is a deterministic identity. `R30`, Theorem 1, uses `arXiv:2507.08757v2` only for its identification and uniqueness clauses, not for (PE8). Membership in $\mathcal E_{\mathrm{curv}}(F)$ is proved directly, as in Issue 10.

7. The verdict paragraph and Sections 7 and 8. Accepted after the repairs in Issues 1, 2, 5, 6 and 7.
   - Line 3 states the hypotheses, quantifiers, constants and exponents of parts 1 to 3 as in the theorem, and labels them conditional on (AC).
   - "At the Newman–Piza scale" is standard terminology for $k^{3/4}$.
   - "(AC), which is weaker than local $C^2$ strict concavity" at line 59 is correct as an implication. Every $f$ that is $C^2$ with $f''<0$ on some open interval satisfies (AC), and the fat Cantor case shows that the converse fails.
   - Wording that needs repair:
     - "upgrade `R31`, Theorem 2(3)" compares different objects and is valid only at $\mathcal D_{\mathrm{AC}}$; see Issue 6.
     - "(U1) at exponent $7/4$" overstates the exponent; see Issue 5.
     - "(H1)'s $o(n^{1/2})$ threshold" misstates (H1); see Issue 2.
     - "purely singular" misstates the scope; see Issue 1.
   - Section 7, items 1 to 3, describe Steps 1 to 3 accurately. Section 8, item 2, is correct: proving (AC) would give polynomial correlation decay, sub-quadratic variance and $I_0\in L^2(\mathbb P)$ on a set of positive measure, without the preprint.
   - The labels are correct: parts 1 to 3 are conditional on (AC), part 4 is proved, and every step carries its label.

## Issues

1. Major, lines 3, 57, 59 and 128. The obstruction drawn from Theorem 1(4) is not proved, and its scope is wrong. Lines 3 and 59 conclude that the monotone sandwich cannot give a polynomial rate unconditionally "without ruling out purely singular" curvature measures. There are three defects.
   - No step connects part 4 to the route, as verdict 5 explains.
   - Part 4 exhibits $\nu([t-h,t+h])\ge c/\log(1/h)$, not singularity. The middle-thirds Cantor measure is purely singular and satisfies $\nu([t-h,t+h])\le Ch^{\log 2/\log 3}$ for every $t$ and $h$, so its window term at line 118 is $O((W/k)^{\log2/\log3})$.
   - `R19`, Theorem 4(3), says that $f_{\mathrm{st}}$ is not shown to be a shape function. The obstruction therefore concerns arguments whose only shape input is curvature mass near $t_*$.

   Repair, part (a). Append to Step 4 at line 128:

   "We now show that part 4 blocks the route of Step 3 at every $t_*\in\operatorname{supp}(\nu_{\mathrm{st}})$. Suppose that $f_{\mathrm{st}}$ were the profile $f$ of a law in one of the four classes, and let $k$, $W$, $M$, $y_a$, $y_b$, $x_1$ and $x_2$ be as in Step 3. Put $s_1:=\frac{k-1}{k-1+y_b}$ and $s_2:=\frac{k-M-1}{k-M-1+y_a}$. Then $W\le k$ gives $t_*-s_1\ge\frac{t_*^2W}{2k}$, and $W\ge 2\sigma_*$ gives $s_2-t_*\ge\frac{t_*^2W}{2k}$. Concavity of $x\mapsto g(x,y)$ gives $\frac1M(g(x_2,y_b)-g(x_1,y_b))\ge\mu_1^-(s_1)$ and $\frac1M(g(x_2,y_a)-g(x_1,y_a))\le\mu_1^+(s_2)$, where $\mu_1^-(t):=f(t)+(1-t)f'_-(t)$. The computation leading to (H1T12), with $f'_-(s_1)-f'_+(s)=\nu([s_1,s])$, gives $\mu_1^-(s_1)-\mu_1^+(s_2)=\int_{[s_1,s_2]}(1-u)\,d\nu(u)\ge(1-s_2)\,\nu([t_*-h,t_*+h])$ with $h:=\frac{t_*^2W}{2k}$. (CE12) and (TR3) hold for every law of the four classes, whatever its shape. Dropping $D(x_1,y_b)+D(x_2,y_a)\ge0$ and applying them to $D(x_2,y_b)+D(x_1,y_a)$ shows that the telescoped mean at line 112 is at least $(1-s_2)\,\nu([t_*-h,t_*+h])-\frac{2C_0}{M}\sqrt{(k+y_b)\log(2+k+y_b)}$. By part 4 and Issue 16, $\nu_{\mathrm{st}}([t_*-h,t_*+h])\ge c(t_*)/(2\log_2(1/h))$. Hence the telescoped mean is at least $c'(t_*)/\log(2k)$ for every $k\ge k_1(t_*)$, both for the choice of $W$ in Step 3 and for $W=k^\theta$ with every $\theta\in(1/2,1)$, and the bound on $\Delta_1(k)$ that Step 3 derives from it is not smaller than $c'(t_*)/\log(2k)$."

   Repair, part (b). At line 59, replace "Part 4 shows that the monotone sandwich cannot give a polynomial rate unconditionally without ruling out purely singular shape measures." by:

   "Part 4 and the end of Step 4 show the following. At every $t_*\in\operatorname{supp}(\nu_{\mathrm{st}})$, if $f_{\mathrm{st}}$ were the profile of a law in one of the four classes, then the telescoped mean by which Step 3 bounds $\Delta_1(k)$ would be at least $c'(t_*)/\log(2k)$. So an unconditional polynomial rate by this route must exclude curvature measures with $\nu([t_*-h,t_*+h])\ge c/\log(1/h)$, such as $\nu_{\mathrm{st}}$. The obstruction says nothing about purely singular curvature measures with $\nu([t-h,t+h])\le Ch^\gamma$ for some $\gamma>0$, such as the middle-thirds Cantor measure, and $f_{\mathrm{st}}$ is not known to be the profile of any law."

   Repair, part (c). At line 3, replace "why the monotone sandwich cannot give a polynomial rate unconditionally without ruling out purely singular curvature measures" by "that the monotone sandwich cannot give a polynomial rate unconditionally without excluding curvature measures whose local mass $\nu([t-h,t+h])$ decays more slowly than every power of $h$".

   Repair, part (d). The second alternative of part 4, $t_*\notin\operatorname{supp}(\nu_{\mathrm{st}})$, is a correct statement about $\nu_{\mathrm{st}}$. It blocks the route only if the windows of Step 3 must contain $[\underline t_*,\overline t_*]$, which is not proved. Either state that this alternative is a property of $\nu_{\mathrm{st}}$ only, or prove that statement.

2. Minor, line 3. "falling short of (H1)'s $o(n^{1/2})$ threshold" misstates (H1). Line 17 defines (H1) as $\sum_{n\ge1}n^{-3/2}\|\mathbb E[\widetilde S_n\mid\widetilde{\mathcal H}_0]\|_2<\infty$, and a bound $o(n^{1/2})$ does not imply it. Repair: replace the phrase by "for which $\sum_{n\ge1}n^{-3/2}n^{7/8}(\log(2n))^{5/8}=\infty$, so the bound does not give (H1)".

3. Minor, line 13. The identification $\rho=-f''$, and the bound $\nu\ge\varepsilon_0\operatorname{Leb}$ on $A$ used in Steps 1 and 2, rest on a theorem that the report does not name. Repair: after "Lebesgue-almost everywhere" insert ", by the differentiation theorem for Radon measures on $\mathbb R$: for Lebesgue-almost every $t$, $f'_+$ is differentiable at $t$ with derivative $-\frac{d\nu_{\mathrm{ac}}}{dt}(t)$, so that $\nu(B)\ge\nu_{\mathrm{ac}}(B)\ge\varepsilon_0\operatorname{Leb}(B\cap A)$ for every Borel set $B\subset(0,1)$", followed by a locator. The locator Folland, *Real Analysis*, second edition, Theorem 3.22, is from my memory; I did not check it against a copy.

4. Minor, lines 29, 61 and 65. "$\underline\xi_*=\xi_*=\overline\xi_*\in\mathcal D$" puts a direction in $\mathcal D\subset(0,1)$. `R29` received the same repair in Issue 2 of its delta check. Repair: replace each occurrence by "$U_{\xi_*}=\{\xi_*\}$ and $t_*\in\mathcal D$".

5. Minor, line 59. "establish sub-quadratic variance `(U1)` at exponent $7/4$" overstates the exponent, and the comparison with refereed variance lower bounds is missing. Repair:
   - Replace the phrase by "establish `(U1)` of `R19` for every $\beta\in(0,1/4)$".
   - After the sentence ending "with zero use of `arXiv:2611.33433v1`", add: "Through `R19`, Theorem 3(1), and `R30`, Theorem 3(1), this `(U1)` gives $\operatorname{Var}B^{\xi_*}(0,Ne_1)\ge c_\delta N^\delta$ only for $\delta<1/13$. At the same points `(U3)` holds with $\alpha=1$, which gives every $\delta<1/8$ by `R19`, Theorem 3(3), for bounded laws with $\mathbb P(\omega_0=b)<p_c$, and every $\delta<1/12$ by `R30`, Theorem 3(3), for Testbeds 1A, 1B and 2. `R31`, Theorem 2(1), already gives $\mathbb E|S_L|\le C_4L^{2/3}(\log(2L))^{1/3}$ at these points for bounded laws and $\mathcal N(0,1)$. The new content of (H1T7) is the $L^2$ bound."

6. Minor, line 59. "they upgrade `R31`, Theorem 2(3)'s polynomial exit-point bound" compares the column-exit height $Y_k(0)$ with the row-exit column $K_N(0)$, and $\mathcal D_{\mathrm{AC}}$ with the larger set where `R31`, Theorem 2(3), applies. Repair: replace the clause up to "$k^{3/4}(\log(2k))^{1/4}$" by:

   "for bounded laws at $t_*\in\mathcal D_{\mathrm{AC}}$, they improve the bound $O_{\mathbb P}(N^{4/5}(\log(2N))^{1/5})$ that `R31`, Theorem 2(3), gives for $K_N(0)$ when $\gamma_M=1$, to $\mathbb P(|K_N(0)-\rho_*N|>W)\le C_1N^2\exp(-c_1W^4/N^3)$ for $W\in[C_{\mathrm{exit}}N^{3/4}(\log(2N))^{1/4},c_{\max}N]$, with the constants of part 1 at $1-t_*$. This follows from part 1 applied to the reflected configuration $\omega_{(x,y)}\mapsto\omega_{(y,x)}$, which leaves $f$ and $\mathcal D_{\mathrm{AC}}$ invariant because $f$ is symmetric, and to the cocycle geodesic with ties broken by $e_1$. Step 1 holds verbatim for that geodesic, because it uses only `arXiv:1510.00860v3`, Lemma 4.1(a), and Theorem 4.3, which covers every tie-breaking rule."

7. Minor, line 61. "part 2 extends `R29`, Theorem 2(3), to unbounded-below testbeds" misdescribes both the new range and the overlap: Testbed 1A is bounded below. Repair: replace the clause by "part 2 extends `R29`, Theorem 2(3), to Testbeds 1A, 1B and 2, whose weights are unbounded above, and for 1B and 2 also below, via the signed column inequality. For bounded laws with $\mathbb P(\omega_0=b)<p_c$, part 2 is the case $t_*\in\mathcal D_{\mathrm{AC}}$ of `R29`, Theorem 2(3), which applies at every $t_*\in\mathcal E_{\mathrm{curv}}(F)$ with $\nu_{\mathrm{ac}}((0,t_*))>0$; for other bounded laws, part 2 removes the hypothesis $\mathbb P(\omega_0=b)<p_c$."

8. Minor, line 61. The mechanism of part 1 is not credited. Repair: add "The mechanism of part 1, comparing curvature deficits with concentration and the mean rate along dyadic scales, is Newman's argument for semi-infinite geodesics in planar first-passage percolation under uniform curvature, `arXiv:1511.03262v2`, Theorem 4.19 and its proof, pp. 92 to 93. The point-to-point version at points of $\mathcal E_{\mathrm{curv}}(F)$ is `R31`, Theorem 2(1). New in part 1 are the use of curvature only on a set of positive density at $t_*$, the scale $k^{3/4}(\log(2k))^{1/4}$, and the tail $\exp(-c_1W^4/k^3)$."

9. Minor, line 65. "removing the two endpoints of the essential support of $A$" is unnecessary. Repair: replace "almost every $t_*\in A$ is a two-sided density point of $A$, and removing the two endpoints of the essential support of $A$ leaves a Borel set $\mathcal D_{\mathrm{AC}}\subset A$ with" by "almost every $t_*\in A$ is a density point of $A$, and every density point $t$ of $A$ satisfies $\operatorname{Leb}(A\cap(t-h,t))>0$ and $\operatorname{Leb}(A\cap(t,t+h))>0$ for every $h>0$; hence $\mathcal D_{\mathrm{AC}}$ is the Borel set of density points of $A$ that lie in $A$, and".

10. Minor, line 65. "$t_*\in\mathcal E_{\mathrm{curv}}(F)$ by `R29`, Step 3 of Theorem 2, line 169" cites a line that, at `1aa3e82`, the version accepted, asserts the claim without the passage from local to global quadratic contact. That passage was the repair asked for in Issue 3 of `checks/2026-12-06-busemann-upper-delta-check.md`, and a line number is not a stable locator. Repair: replace the citation by the argument:

   "Indeed, put $\varphi(h):=f(t_*)+f'(t_*)h-f(t_*+h)$ for $h\in[-t_*,1-t_*]$. Differentiability of $f'_+$ at $t_*$ with $-f''(t_*)\ge\varepsilon_0$ gives $h_0\in(0,\delta_1]$ with $\varphi(h)=\int_0^h(f'(t_*)-f'_+(t_*+s))\,ds\ge\frac{\varepsilon_0}{4}h^2$ for $|h|\le h_0$. Since $\varphi$ is convex with $\varphi(0)=0$, $\varphi(h)/|h|$ is nondecreasing in $|h|$ on each side of $0$, so $\varphi(h)\ge\frac{\varepsilon_0h_0}{4}|h|\ge\frac{\varepsilon_0h_0}{4}h^2$ for $|h|\ge h_0$. Hence $t_*\in\mathcal E_{\mathrm{curv}}(F)$ with $R:=2/(\varepsilon_0h_0)$. Moreover $f$ is affine on no interval containing $t_*$, so $U_{\xi_*}=\{\xi_*\}$."

11. Minor, line 65. For bounded laws, `arXiv:1510.00860v3`, Theorem 4.3, is stated on the extended space $(\widehat\Omega,\widehat{\mathbb P})$ for the cocycles $B^{\xi_*}_\pm$, while the report uses the Busemann limit $B^{\xi_*}$ on $(\Omega,\mathcal F,\mathbb P)$. The transfer is not stated. Repair: after "for all $u\in\mathbb Z^2$" insert "; Theorem 4.3 is stated on the extended space for $B^{\xi_*}_\pm$, and it transfers because Theorem 3.3(iii), with $\nabla g(\xi_*+)=\nabla g(\xi_*-)$, gives $B^{\xi_*}_+=B^{\xi_*}_-$ almost surely. Theorem 3.4, equations (3.9) and (3.10), p. 16, then identifies both with the Busemann limit of `arXiv:1510.00859v2`, Theorem 3.1, so the cocycle geodesics coincide almost surely".

12. Minor, line 102. The paragraph opens with "For every real $u>0$", and $u$ is not used. Repair: replace "For every real $u>0$, let $\mathrm{clip}_T(x):=\max(-T,\min(x,T))$ for $T>0$" by "For every real $T>0$, let $\mathrm{clip}_T(x):=\max(-T,\min(x,T))$".

13. Minor, line 78. The inequality $\sqrt{\log(2^{r+1}y_0)}\le(\sqrt{r\log2}+1)\sqrt{\log(2y_0)}$ needs $\log(2y_0)\ge1$, that is $y_0\ge2$, which is not stated. Repair: add "since $y_0\ge W\ge2$ once $C_{\mathrm{exit},1}\ge2$".

14. Minor, line 106. "$\sigma_*(k'-1)-y_a\ge W-\sigma_*\ge\frac12W$" is true but loose: $k'-1\ge k-M$ gives $\sigma_*(k'-1)-y_a\ge W$. Repair: replace it by "$\sigma_*(k'-1)-y_a\ge\sigma_*(k-M)-y_a\ge W$". The rest of the line is unchanged.

15. Minor, line 126. The second bound of (H1T7) also follows from the first, since $\|\mathbb E[\widetilde S_n\mid\widetilde{\mathcal H}_0]\|_2\le\|\widetilde S_n\|_2=\sigma_n$, so the summation over $k$ gains nothing. This bears on the comparison with (H1) in Issue 2. Repair: add "; this bound also follows from the first bound in (H1T7), since $\|\mathbb E[\widetilde S_n\mid\widetilde{\mathcal H}_0]\|_2\le\sigma_n$".

16. Minor, lines 57 and 128. Part 4 states the lower bound only along $h_m$, but Issue 1 needs it at every small $h$. Also, the reason given for the second alternative, "because $\nu_{\mathrm{st}}$ is atomless", is not the reason. Repair:
   - After the first alternative at line 128, add "Since $\log_2(1/h_{m+1})\le2\log_2(1/h_m)$ and $h\mapsto\nu_{\mathrm{st}}([t-h,t+h])$ is nondecreasing, $\nu_{\mathrm{st}}([t-h,t+h])\ge c(t)/(2\log_2(1/h))$ for every $h\in(0,h_0(t)]$", and state this form at line 57.
   - Replace "satisfy the same logarithmic lower bound because $\nu_{\mathrm{st}}$ is atomless and puts mass $2^{r/2}2^{-m}$ on the level-$m$ Cantor interval adjacent to $\underline t_*$" by "satisfy $\nu_{\mathrm{st}}([\underline t_*-h_m,\overline t_*+h_m])\ge\nu_{\mathrm{st}}([\underline t_*-h_m,\underline t_*+h_m])\ge c(\underline t_*)/\log_2(1/h_m)$ by the first alternative at $\underline t_*\in\operatorname{supp}(\nu_{\mathrm{st}})$".

## What remains open or unchecked

- I did not check `R28`, Theorem 2(1), or the proof of `R32`, Theorem 4(1), which rests on `R20`, because both lie outside the brief. The scope paragraph at line 59 cites them. I checked only that every $t_*\in\mathcal D_{\mathrm{AC}}$ satisfies the hypotheses of `R32`, Theorem 4(1), as `R32` states them: $\mathcal D_{\mathrm{AC}}\subset\mathcal E_{\mathrm{curv}}(F)$, with $C^{1,1}$ upper contact.
- `R31`, Theorem 2(3), which line 59 uses as the term of comparison, takes constants from the unrefereed `N/all-n-variance/REPORT.md`, Lemma 2.1 and Theorem 1. Theorem 1 uses it only for comparison, never as a proof input.
- Open problems:
  - Whether (H1T1) holds at a point of $\mathcal E_{\mathrm{curv}}(F)$ with two-sided quadratic contact but no curvature of positive density nearby, as in the atomic example of verdict 1.
  - Whether $f_{\mathrm{st}}$, or any curvature measure with $\nu([t-h,t+h])\ge c/\log(1/h)$, is the profile of a law in one of the four classes.
  - Whether the second alternative of part 4 blocks the route at points outside $\operatorname{supp}(\nu_{\mathrm{st}})$.
  - Whether (AC) holds for a single non-integrable law. Theorem 1 does not address this.
- The answer to "known result" in verdict 2 is relative to the sources in `N/sources/`. I made no web search.
- The locator for the differentiation theorem in Issue 3 is from memory.
- Sections 3 to 6 and Section 6 numerics were not checked, as the brief assigns them to another referee.

Referee report complete.
