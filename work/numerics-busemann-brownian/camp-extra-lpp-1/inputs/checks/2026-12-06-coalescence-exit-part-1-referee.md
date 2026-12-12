# Referee report I1 on `coalescence-exit/REPORT.md`: verdict paragraph, Sections 1 to 3, and Sections 7 and 8

## What was checked

Commit `f1fe998`, file `work/numerics-busemann-brownian/neon-open-questions/coalescence-exit/REPORT.md`, 280 lines, read with `git show f1fe998:<path>`. Below, N stands for `work/numerics-busemann-brownian/neon-open-questions`, and "line k" means line k of that file at that commit.

Lines checked in full: line 3, the verdict paragraph; lines 5 to 13, Section 1; lines 15 to 82, Section 2, which holds Theorem 1 and its proof; lines 84 to 132, Section 3, which holds Theorem 2 and its proof; lines 268 to 280, Sections 7 and 8, only where they concern Theorems 1 and 2. I read lines 199 to 215, Theorem 4, only to judge the wording of line 280. I did not check Theorem 3, Theorem 4 or Section 6.

Repository files read at `f1fe998`: `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`; `N/power-variance/REPORT.md`, `N/nonrandom-fluct/REPORT.md` and `N/perturbed-exp/REPORT.md`, which are accepted; `N/busemann-upper/REPORT.md`, Theorem 3(1) and its Step 1, for comparison only, since that report is unrefereed; `N/all-n-variance/REPORT.md`, Lemma 2.1 with its proof and Step 1 of the proof of Theorem 1, which is also unrefereed. I also opened `N/brownian-limit/REPORT.md` at `f1fe998`, Lemma 2.2(1), equation (BL6), and equation (BL8). The brief does not name that folder. I opened it because `N/power-variance/REPORT.md`, Step 2 of Theorem 1, takes its upper tail from there, and line 112 cites that step for an upper-tail bound. I opened no Track 3 note, because lines 1 to 132 cite none.

Sources opened from `N/sources/`, PDF and extracted text, with the versions listed in `N/sources.md`: Pimentel, `arXiv:1307.7769v2`; Seppäläinen and Shen, `arXiv:1911.03792v4`; Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1404.7786v4`, `arXiv:1510.00859v2` and `arXiv:1510.00860v3`; Janjigian, Rassoul-Agha and Seppäläinen, `arXiv:1908.09040v3` and `arXiv:2507.08757v2`; `arXiv:2611.33433v1`, hypotheses (A1) to (A3) and Theorem 2.1 only; Auffinger, Damron and Hanson, `arXiv:1511.03262v2`; Gozlan and Léonard, `arXiv:1003.3852v1`; Alevy and Krishnan, `arXiv:2102.06337v2`, Definition 2.1; Chaumont and Noack, `arXiv:1708.07187v1`, abstract and the statements of Theorems 1.2 and 1.4.

Downloaded to `~/.cache/lpp-referee-sources/`: T. S. Ferguson, "On a Rao-Shanbhag characterization of the exponential/geometric distribution", the UCLA preprint at `math.ucla.edu/~tom/papers/chardist.pdf`, 9 pages, whose PDF metadata is dated 11 December 2000. Its p. 1 restates the theorem of Ferguson, Ann. Math. Statist. 35 (1964) 1199 to 1207, Ferguson, Amer. Math. Monthly 71 (1964) 256 to 260 as listed there, and Crawford, Ann. Math. Statist. 37 (1966) 1790 to 1795. I did not obtain those three originals and rely on Ferguson's restatement. I also downloaded T. Seppäläinen, "Existence, uniqueness and coalescence of directed planar geodesics: proof via the increment-stationary growth process", Ann. Inst. Henri Poincaré Probab. Stat. 56 (2020) 1775 to 1791, as the published PDF served by NSF PAR record 10216668, and the NSF PAR record 10216665, which is Seppäläinen and Shen, Electron. J. Probab. 25 (2020) no. 85; I read only the latter's abstract.

## Verdicts

1. Claim 1, Theorem 1(1), lines 22 to 40, with Step 1 at line 64: accepted after the minor repairs in issues 5, 6, 7 and 8.
   - What I checked:
     - (CE2), case by case from cocycle closure and recovery.
     - Primal leftmost-geodesic edges and dual southwest edges never cross.
     - $K_N(u)<\infty$ almost surely.
     - (CE3).
     - The identity $Z_N^*(k)=\min\{j:K_N(j)>k\}$, which gives (CE4), and exactly $m$ units of incoming mass in the transport.
     - (CE5) and (CE6).
   - All of these hold for every law with $\operatorname{Var}(\omega_0)>0$ and $\mathbb E|\omega_0|^{2+\epsilon}<\infty$, given the cocycle of line 13.
   - What the report reuses from Pimentel:
     - The deterministic dual-tree construction, `arXiv:1307.7769v2`, equations (2.7) to (2.9), pp. 8 to 9, transcribed at line 19 to Busemann increments of general weights.
     - The non-crossing argument behind (2.11), p. 10, which becomes (CE3). The roles are exchanged: Pimentel uses coalescence in the dual tree and crossing points of primal paths, while the report uses coalescence in the primal tree and crossing points $Z_N^*$ of dual paths.
     - (CE6), which is the step in the proof of (1.2), Section 2.6, p. 10, that bounds a coalescence probability from below by a crossing-point probability.
   - What it replaces:
     - The Burke property, Lemma 1, equation (2.3), p. 7.
     - The distributional self-duality, Lemma 2, p. 8, and its consequence (2.12), p. 10.
     - The Cator–Pimentel identity (2.10), p. 9.
   - Pimentel needs these three to turn (2.11) into the exact formula (1.1), p. 4. The report puts mass-transport identities on $\mathbb Z$ in their place. As a result it gets no analog of (1.1) with an explicit law, only (CE4), (CE5) and (CE6), and line 3 correctly claims no more.
2. Claim 2, Theorem 1(2), lines 42 to 48, with Step 2 at lines 66 to 74: accepted after the minor repairs in issues 9, 10 and 11.
   - What I checked:
     - $I_{K,L}$ is an up-set whose complement is $I_{K,L}^<$.
     - The sets $Q_1$, $Q_2$, $R_H$ and $R_V$ lie in $I_{K,L}^<$.
     - The arithmetic $(K+1)\frac34-\frac14\ge\frac K2$.
     - The conclusion $\operatorname{ess\,sup}\check\omega_0=+\infty$, and from it the failure of $\check\omega_0\stackrel d=\omega_0$, of the reflection identity, and of independence of the corner increments.
     - The recursion (CE11) and the identity (CE8): $B(0,e_1)=\omega_0+V^+$ and $B(0,e_2)=\omega_0+V^-$ with $V$ independent of $\omega_0$ and $V^+V^-=0$, so $\operatorname{Cov}=\operatorname{Var}(\omega_0)-\mathbb E V^+\,\mathbb E V^-$. As a consistency check, this gives covariance $0$ for $\mathrm{Exp}(1)$.
   - Dependence of the corner increments holds far beyond bounded laws, by a classical characterization; see issue 12.
3. Claim 3, Theorem 1(3), lines 50 to 58, with Steps 3 and 4 at lines 76 to 82: accepted after the minor repairs in issues 13 and 23.
   - The three conditions for $\alpha>1/2$ are stated as hypotheses at line 58, and line 21 labels that consequence conditional, as required. The deduction $\alpha=\min(\alpha_1,2\theta\beta(1-\xi))$ from (CE9) is valid.
   - For (CE9) I checked:
     - Monotonicity of $u\mapsto G_{(u,0),(k_2,N-1)}-G_{(u,0),(k_1,N-1)}$ from the quadrangle inequality.
     - Recovery for the southwest cocycles.
     - The crossing argument on $A_{\lambda,\eta}$.
   - For the unconditional bound $\mathbb P(E_R\cap E_L)\le(2^{1/3}+1+2^{1/3}\sqrt{2C_f})(\Delta\mu)^{1/4}$ I checked:
     - The shift inclusion and $|S_{j_2}-S_{j_1}|\le\Sigma$.
     - Joint independence of $\omega_{(0,N)}$ from the other three terms, by `arXiv:2507.08757v2`, Theorem 3.10(b), with the set $I$ of line 82.
     - The bound $2C_f\Lambda$, the second-moment inequality, and the constant at $\Lambda=(L_0\Delta\mu)^{2/3}$. The bound is trivial when $\Delta\mu>1$.
4. Claim 4, Theorem 2(1) and 2(2), lines 89 to 100, with Steps 1 to 3 at lines 112 to 130: accepted after the repairs in issues 1, 14, 15, 16, 17, 18 and 19. Issue 1 is major; the rest are minor.
   - (CE12):
     - What I checked:
       - The union bound over at most $(n+1)^k$ slab sequences, with independence across disjoint anti-diagonal slabs.
       - Reduction of the empirical slab measure to two points of $\Delta_n$, and the integer remainder $r$ with $|r|_1<2n\le N/2$.
       - $\frac Nn t\le8\sqrt{c_1N\log N}$ and the dyadic sum $\sum_j2^{-j/2}<3.5$.
     - It is Alexander's method in its directed form, which line 108 already says. The locators are `arXiv:1511.03262v2`, Section 3.5.3, Theorem 3.30, pp. 61 to 63, Lemma 3.31, and the skeleton union bound (3.29) to (3.30). The same source, Theorem 3.33, equation (3.31), states the undirected rate $\sqrt{|x|\log|x|}$ uniformly in direction, and p. 80 notes that Alexander's argument needs only a concentration input.
   - The transversal bound $O(n^{3/4}(\log n)^{1/4})$:
     - What I checked: the decomposition $G'_{0,z_n}=G'_{0,v}+G'_{v,z_n}$, (CE12), the deficit bound from the definition of $\mathcal E_{\mathrm{curv}}(F)$, and the resulting exponent.
     - It is the Newman–Piza argument, `arXiv:1511.03262v2`, Theorem 4.11, p. 80, and the sketch of (4.9), pp. 80 to 81. The report gives no locator for this; see issue 16.
   - The $L^1$ bound (CE13):
     - It is neither Alexander's method nor Newman–Piza. It combines the comparison $B^{\xi(t)+}(0,(k,m))\ge G'_{(0,0),(k,m)}$, a two-point choice of $K^*$, (CE12), and Fubini over $t$.
     - The independence asserted for $K^*$ at line 124 is false. The conclusion survives with either repair in issue 1.
     - What I checked: $\Delta_m^+(t;k_i)\le\frac2{\tau_0'}(L+1)\nu((t,t+v])$, the Fubini step, the choice $m=\lceil L^{4/3}(\log 2L)^{-1/3}\rceil$, the pointwise bound at differentiability points of $f'_+$, the averaging bound $\mathbb E|S_n(t_*)|\le nM(2\delta)+\delta^{-1}\int\widehat{\mathbb E}|S_n^+|$ by directional monotonicity, and the choice of $\delta$.
   - The cone-escape tail (CE14):
     - What I checked: the integer choices $L_1$ and $L_2$, and the exchange of $B^{\xi(t_1)+}$ for $B^{\xi(1-t_1)-}$ at a point of $\mathcal D$.
     - It uses directional ordering, `arXiv:1510.00860v3`, equation (4.2), p. 18, and `arXiv:1908.09040v3`, Theorem A.1(f), p. 50, together with Markov's inequality applied to (CE13). This is neither Alexander's method nor Newman–Piza.
5. Claim 5, Theorem 2(3), lines 102 to 106, with Step 4 at line 132: accepted after the repairs in issues 2, 3, 20 and 21. Issue 2 is a false statement and must be corrected.
   - The cover at line 132 is correct. Since $K_N\ge0$, $\{|K_N-\rho_*N|>W\}\subset\mathcal O_N\cup\mathcal I_N$, and Steps 3 and 4 of the proof of `N/all-n-variance/REPORT.md`, Lemma 2.1, bound $\mathcal O_N$ and $\mathcal I_N$ through $\mathcal B_{N,1}$, $\mathcal B_{N,2}$, $\mathcal B_{N,3}$, $\mathcal E_1$, $\mathcal E_2$ and $\mathcal H_\pm$ without intersecting with $\{\{x_1,\dots,x_{N-1}\}\not\subset V_N\}$. The union in (CE15) therefore has the bound of (AV5). That follows from the proof of Lemma 2.1, not from its statement.
   - The choice $L_0=\lfloor c_0W^2/N\rfloor$ satisfies all three parts of (AV3) when $W\le N$. It also satisfies $L_0\ge\frac12c_0W^2/N\ge1$ once $c_0(C_W^{\mathrm{sr}})^2\sqrt{N\log(4N)}\ge2$.
   - Substituting (U2) gives the first term with $C_7=C_4^{\mathrm{sr}}C_U(2/c_0)^\beta$.
   - The concentration probabilities in Step 3 of Lemma 2.1 sum to $O(N^{-7})+O(e^{-c\sqrt{N\log N}})$, and only decrease as $W$ grows, so $C_7N^{-6}$ is valid.
   - The $\alpha$-substitution exponents $\frac{1+3\alpha}{1+4\alpha}$ and $\frac{\alpha}{1+4\alpha}$ are correct.
   - The unconditional dichotomy follows from Step 1 of the proof of `N/all-n-variance/REPORT.md`, Theorem 1, which gives $3/16<1/4$, together with the cover above. The bound $\mathbb P(T_{\mathrm{vert}}(0,e_1)\ge N)\ge\frac3{4(2W_N+1)}$ follows from (CE6) at $m=1$ once the count in issue 6 is fixed.
6. Claim 6, novelty: accepted after the repairs in issues 7, 11, 12, 18 and 19, which credit known results. My assessment, with the locators I checked:
   - Theorem 1(1):
     - I found no earlier statement of (CE3) to (CE6) for non-integrable weights. Pimentel's Theorem 1 and Lemma 2 are for exponential weights.
     - Seppäläinen, Ann. Inst. Henri Poincaré Probab. Stat. 56 (2020), Section 1.2, p. 1777, and Theorem 2.3, reproves the self-duality for exponential weights only. Section 1.2 states the motivation of later extension to models not connected to particle systems.
     - `arXiv:1911.03792v4`, Theorem 3.7(iii), p. 11, and equation (5.3), p. 28, are exponential.
     - `arXiv:1908.09040v3`, Section 4.3, Theorem 4.7 and the paragraph after it, p. 22, defines dual graphs on $\mathbb Z^{2*}$ for general weights and states the edge-crossing duality, but not (CE3) to (CE6).
     - The identities are elementary once the cocycle exists. The novelty is real but modest.
   - Theorem 1(2):
     - (CE7) answers, for bounded laws, the question left open in `arXiv:1404.7786v4`, Remark 4.4, p. 21. That remark asks whether $Y_x=B(x-e_1,x)\wedge B(x-e_2,x)$ has the law of $\omega$ for general weights, and whether $\{B(x,y)\}\stackrel d=\{B(-y,-x)\}$. It is the most substantive new item in this part. I found no earlier answer.
     - Dependence of the corner increments follows for every law that is not a shifted exponential or lattice geometric law, from Ferguson (1964) and Crawford (1966); see issue 12. The bounded-law statement is therefore not new in substance.
     - (CE11) is the standard recursion; the same recursion for finite-volume increments appears in `arXiv:1510.00859v2`, proof of Lemma 6.3, p. 26. (CE8) is a two-line consequence of it.
   - Theorem 1(3): (CE9) adapts `arXiv:1911.03792v4`, Lemma 4.6 and (4.35) to (4.37), pp. 24 to 26, as line 60 says. The sojourn bound is new as far as I found, but weak.
   - Theorem 2(1):
     - (CE12) is the directed form of `arXiv:1511.03262v2`, Theorem 3.33. Within the repository it extends `N/power-variance/REPORT.md`, (PV5), which is a tilted point-to-line bound at a curvature direction, to all $V$ without curvature.
     - The transversal bound is Newman–Piza given (CE12).
     - (CE13) improves the exponent of the unrefereed `N/busemann-upper/REPORT.md`, Theorem 3(1), from $4/5$ to $2/3$ and covers $\mathcal N(0,1)$.
   - Theorem 2(2): new as stated, short.
   - Theorem 2(3): a substitution into the unrefereed `N/all-n-variance/REPORT.md`, Lemma 2.1.
7. Claim 7, the verdict paragraph and Sections 7 and 8 insofar as they summarize claims 1 to 5: accepted after the minor repairs in issues 2, 3, 4, 19, 20, 21, 22 and 23.
   - Line 13 labels the reliance on `arXiv:2507.08757v2` correctly, and so do lines 21, 50 and 82.
   - The reliance on `arXiv:2611.33433v1` for nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ is labelled at lines 3, 11 and 88. Its hypotheses (A1) to (A3) hold for nondegenerate bounded laws and for $\mathcal N(0,1)$.
   - The pointers to referees at lines 270 and 272 match what I checked.
   - Nothing from Track 3 or from `R13` or `R14` is used in lines 5 to 132.
   - The only overlap in scope is consistent. In the second alternative, Theorem 2(3) gives $\mathbb P(T_{\mathrm{vert}}(0,e_1)\ge N)\ge c N^{-3/4}(\log N)^{-1/4}$, a lower bound. The coalescence tail $r^{-1/4}\log r$ claimed by `R14`, and restated as Theorem 3 outside this check, is an upper bound with a smaller exponent, so the two do not conflict.

## Issues

1. Major, line 124, Step 2 of the proof of Theorem 2.
   - The sentence "`arXiv:1908.09040v3`, Theorem A.1(b), p. 49, applied to $I:=\{y\ge m\}$ makes $K^*$ independent of $(G'_{(0,0),(k,m)})_{k\ge0}$" is false.
   - Theorem A.1(b) makes $\{\omega_x,B(x,y):x\in I,\ y\ge x\}$ independent of $\{\omega_x:x\in I^<\}$, and here $I^<=\{y\le m-1\}$. But $G'_{(0,0),(k,m)}$ uses the weights $\omega_{(j,m)}$ for $j<k$, because a path to $(k,m)$ may run along row $m$, and those weights lie in $I$. Meanwhile $K^*$ is a function of $B^{\xi(t)+}$ on row $m$, which is correlated with $\omega$ on row $m$ by recovery.
   - Repair 1, as in Step 1 of `N/busemann-upper/REPORT.md`, Theorem 3(1): use $B^{\xi(t)+}(0,(k,m))=B^{\xi(t)+}(0,(k,m-1))+B^{\xi(t)+}((k,m-1),(k,m))\ge G'_{(0,0),(k,m-1)}+\omega_{(k,m-1)}=G_{(0,0),(k,m-1)}$.
     - $G_{(0,0),(k,m-1)}$ is measurable with respect to $\{y\le m-1\}=I^<$, so it is independent of $K^*$.
     - Replace $g(k_i,m)-\mathbb EG'_{(0,0),(k_i,m)}$ by $g(k_i,m)-\mathbb EG_{(0,0),(k_i,m-1)}\le C+C'\sqrt{m\log(2m)}$. This uses (CE12) and $g(k,m)-g(k,m-1)\le C(a_0,b_0)$, which holds for $k/m$ in a compact subset of $(0,\infty)$.
   - Repair 2, without independence: $\mathbb E[X_{K^*}]\le\max_i\mathbb EX_i+\sum_{i=1,2}\mathbb E|X_i-\mathbb EX_i|$ with $X_i:=k_i\mu_1^++m\mu_2^+-G'_{(0,0),(k_i,m)}$.
     - The extra term is $O(\sqrt m)$ by (PV4) or Gaussian concentration, and is absorbed into $C'\sqrt{m\log(2m)}$.
   - Either repair keeps (CE13), the pointwise bound and the $M(2\delta)$ bound, with changed constants.
2. Major, but repaired in one line: line 106 states "reaching $3/4$ for $\beta'\ge2/3$", and this is false.
   - $\frac{2+\beta'}{2+2\beta'}\le\frac34$ holds if and only if $\beta'\ge1$; at $\beta'=2/3$ the exponent is $4/5$.
   - Repair: "reaching $3/4$ only at $\beta'=1$".
   - Also drop the $\max(\frac34,\cdot)$ in $\xi(\beta)$ at lines 3 and 106 and in the $(U1)$ exponent at lines 106 and 132. For $\beta\in(0,1/2]$, $\frac{1+\beta}{1+2\beta}\ge\frac34$, and for $\beta'\in(0,1]$, $\frac{2+\beta'}{2+2\beta'}\ge\frac34$, so the max does nothing.
3. Minor, lines 3 and 106: at $\beta=1/2$ the stated conclusion $O_{\mathbb P}(N^{\xi(\beta)})=O_{\mathbb P}(N^{3/4})$ does not follow.
   - (CE15) is proved only for $W\ge W_N=C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4}$, so at $\beta=1/2$ it gives $O_{\mathbb P}(N^{3/4}(\log N)^{1/4})$. For $\beta<1/2$ the claim $O_{\mathbb P}(N^{\xi(\beta)})$ is correct.
   - Repair: state the case $\beta=1/2$ with the factor $(\log N)^{1/4}$.
4. Minor, line 3: "We then determine the exit-point, upper-contact, and two-sided stationary ballot conditions under which the primal tilted-Busemann sandwich reaches $\alpha>1/2$."
   - Theorem 1(3) proves that these conditions suffice. It does not characterize them.
   - Repair: "We then give sufficient conditions, stated as hypotheses, under which (CE9) yields $\alpha>1/2$".
5. Minor, line 64: the proof needs $Z_N^*(k)=\min\{j:K_N(j)>k\}$ to be a finite minimum, which requires $\{j:K_N(j)>k\}$ to be nonempty and bounded below. The report does not say why.
   - Repair, proved:
     - Nonempty: $K_N(j)\ge j$, so the set contains every $j>k$.
     - Bounded below: by $T_{e_1}$-stationarity, $\mathbb P(K_N(j)>k)=\mathbb P(K_N(0)>k-j)\to0$ as $j\to-\infty$. Since $j\mapsto K_N(j)$ is nondecreasing, almost surely $K_N(j)\le k$ for all $j$ small enough.
6. Minor, line 64: "summing over $k\in[\lfloor\rho_*N-W_N\rfloor,\lceil\rho_*N+W_N\rceil]$ yields $p_0/(2W_N+1)$". That interval can contain up to $2W_N+3$ integers.
   - Repair: sum over the integers $k$ with $|k-\rho_*N|\le W_N$, of which there are at most $2W_N+1$, and on which $\{|K_N(0)-\rho_*N|\le W_N\}$ is supported.
7. Minor, line 60: missing and misplaced locators.
   - The dual weights are attributed to `arXiv:1510.00860v3` with no locator, and I did not find them there.
   - Repair:
     - Cite `arXiv:1404.7786v4`, Remark 4.4, p. 21, for $Y_x=B(x-e_1,x)\wedge B(x-e_2,x)$ under general weights.
     - Cite `arXiv:1911.03792v4`, Theorem 3.7(iii), p. 11, for exponential weights.
     - Cite `arXiv:1908.09040v3`, Section 4.3, p. 22, for dual graphs on $\mathbb Z^{2*}$ under general weights.
     - Cite Pimentel, `arXiv:1307.7769v2`, (2.7) to (2.9), pp. 8 to 9, and (2.11), p. 10, as the source of the topological step behind (CE3).
     - Cite the proof of (1.2), Section 2.6, p. 10, as the source of the step behind (CE6).
8. Minor, line 13: the sentence saying the extended-space process "agrees almost surely with $B^{\xi_*}$ at every $t_*\in\mathcal D$" has no locator.
   - Repair: cite `arXiv:2507.08757v2`, Theorem 3.1, with Theorem 2.11, Lemma 2.6(c) and the uniqueness in Theorem 3.4(c), p. 12.
9. Minor, line 42: "supported on $[a,b]$" does not by itself give $b=\operatorname{ess\,sup}\omega_0$, which the strict inequality in (CE7) uses.
   - Repair: define $a:=\operatorname{ess\,inf}\omega_0$ and $b:=\operatorname{ess\,sup}\omega_0$.
10. Minor, Step 2, lines 66 to 74: the step that invokes ergodicity from `arXiv:1510.00859v2`, Theorem 5.2(i), uses a theorem that assumes the weights are bounded below.
    - Repair: say at the point of use that bounded laws satisfy this. Alternatively, replace the step by the strong law of large numbers for the i.i.d. weights, which needs no extra hypothesis.
11. Minor, lines 3, 42 and 204: "Pimentel's reflection identity" is not what Pimentel states.
    - Pimentel's (2.3), p. 7, is the Burke property of the southwest Busemann function $B^\downarrow$ of exponential LPP.
    - The identity $\{B^\xi(0,z)\}\stackrel d=\{-B^\xi(0,-z)\}$ for the northeast cocycle is the lattice symmetry $\{B(x,y)\}\stackrel d=\{B(-y,-x)\}$ asked about in `arXiv:1404.7786v4`, Remark 4.4, p. 21.
    - Repair: cite it that way, and credit (CE7) as answering that question for bounded laws.
12. Minor, credit and optional strengthening, Theorem 1(2) at lines 3 and 42. The bounded-law argument for dependence of $(B^\xi(0,e_1),B^\xi(0,e_2))$ is correct. The following argument, which I label proved, gives dependence for every law with $\operatorname{Var}(\omega_0)>0$ and $\mathbb E|\omega_0|^{2+\epsilon}<\infty$ that is neither of the form $\alpha+\theta\,\mathrm{Exp}(1)$ nor geometric on a lattice $\alpha+\lambda\mathbb Z_{\ge0}$, at every $\xi\in\operatorname{ri}U$ and for both one-sided versions.
    - Setup. Put $I:=B^\xi(0,e_1)$ and $J:=B^\xi(0,e_2)$. By recovery, $\min(I,J)=\omega_0$. By cocycle closure, $I-J=B^\xi(e_2,e_1+e_2)-B^\xi(e_1,e_1+e_2)$.
    - $\omega_0$ is independent of $I-J$. Apply `arXiv:1908.09040v3`, Theorem A.1(b), p. 49, with the set $\{e_1,e_2\}$. Since $0\in\{e_1,e_2\}^<$, the weight $\omega_0$ is independent of $I-J$.
    - Neither increment is degenerate. Suppose $I$ and $J$ are independent and $I$ is almost surely a constant $c$. Then $\omega_0=\min(c,J)$ is independent of $c-J$, so $\min(c,J)$ is a function of $J$ that is independent of $J$. It is therefore almost surely constant, which contradicts $\operatorname{Var}(\omega_0)>0$. The same holds with $I$ and $J$ exchanged.
    - Conclusion. The theorem of Ferguson (1964) and Crawford (1966), as stated on p. 1 of Ferguson's note cited above, says: for independent nondegenerate $X,Y$, the variables $\min(X,Y)$ and $X-Y$ are independent if and only if $X$ and $Y$ are both exponential or both geometric with the same support. Hence $\omega_0=\min(I,J)$ would be a shifted exponential or a lattice geometric law, a contradiction.
    - Scope. This covers $\mathcal N(0,1)$, whose support is $\mathbb R$. It also covers $\mathrm{Exp}(1)+\varepsilon V$ with $V$ bounded and nondegenerate or standard normal. In that case, matching characteristic functions with $\alpha+\theta\,\mathrm{Exp}(1)$ would force $\varphi_V(\varepsilon s)=e^{i\alpha s}(1-is)/(1-i\theta s)$, which is not the characteristic function of a bounded or Gaussian variable.
    - Repair: credit Ferguson and Crawford for the dependence statement, and either state it in this generality or note that the bounded-law proof is a special case. (CE7) itself is not affected.
13. Minor, line 58: the hypotheses fix $t_\lambda-t_*=t_*-t_\eta=C_0N^{-(1-\xi)}$ exactly, but line 50 requires $t_\lambda,t_\eta\in\mathcal D$.
    - Repair: choose $t_\lambda,t_\eta\in\mathcal D$ with $t_\lambda-t_*$ and $t_*-t_\eta$ in $[C_0N^{-(1-\xi)},2C_0N^{-(1-\xi)}]$. This is possible because $(0,1)\setminus\mathcal D$ is countable. State the three hypotheses for that choice.
14. Minor, lines 108 and 112: the bounded-law moment generating function bound is cited to the wrong place.
    - Line 112 cites `N/power-variance/REPORT.md`, Step 2 of Theorem 1, for $\mathbb E\exp(\lambda(Z-\mathbb EZ))\le\exp(M_0^2\lambda^2n)$, $\lambda>0$. That step proves only the lower-tail bound, for $\mathbb E\exp(-t(Z-\mathbb EZ))$ with $t\in[0,1/M_0]$. Its upper tail is taken from `N/brownian-limit/REPORT.md`, Lemma 2.2(1), equation (BL6), which gives $\mathbb E\exp(\lambda(Z-\mathbb EZ))\le\exp(\frac12\lambda^2M_0^2n)$ for $\lambda\ge0$.
    - The union bound in Step 1 needs a moment generating function, not a tail bound, so line 108's reference to (PV4) is also not the input used.
    - Repair: cite (BL6), and either keep $c_1=M_0^2$ as a weaker valid constant or use $c_1=\frac12M_0^2$.
15. Minor, lines 108, 112 and 124: the Gaussian concentration citation needs a precise source.
    - `arXiv:1003.3852v1`, Section 8.4, p. 43, is the Herbst argument from a logarithmic Sobolev inequality. The report should say where the Gaussian logarithmic Sobolev inequality with the needed constant is stated.
    - Repair: alternatively, cite the route through Theorem 1.5, p. 6, Talagrand's transport inequality for the standard Gaussian; Corollary 4.4, its tensorization; and Corollary 3.4, p. 20, the Bobkov–Götze dual form. For a $\sqrt n$-Lipschitz $Z$ this gives $\mathbb E\exp(\lambda(Z-\mathbb EZ))\le\exp(\frac12\lambda^2n)$ for all real $\lambda$.
16. Minor, line 124: the transversal bound has two problems.
    - The concentration event uses the two-sided bound (PV4) for all pairs $u\le v$ in the box. For a short segment, $|v-u|_1=\ell\le(C')^2\log(2n)/M_0^2$, the lower tail of (PV4) is in its linear regime $\exp(-s/(2M_0))$. That does not give the per-pair probability $n^{-14}$ needed for the union over at most $(n+1)^4$ pairs.
    - Repair, proved: for such $\ell$ use the deterministic bound $|G'_{u,v}-\mathbb EG'_{u,v}|\le M_0\ell\le C'\sqrt{\ell\log(2n)}$. For larger $\ell$, both exponents in (PV4) are at least $(C')^2\log(2n)/(4M_0^2)$; take $(C')^2\ge56M_0^2$.
    - The argument has no locator. Repair: cite the Newman–Piza argument, `arXiv:1511.03262v2`, Theorem 4.11, p. 80, and the sketch of (4.9), pp. 80 to 81, as its source.
17. Minor, lines 3, 50, 58, 93, 108, 110 and 280: several known objects carry coined names.
    - "Pre-Busemann", lines 93 and 110. In `arXiv:2102.06337v2`, Definition 2.1, this term means a different object. Repair: "the one-sided Busemann functions $B^{\xi(t)+}$ of `arXiv:1908.09040v3`, Theorem A.1". Also use one notation: line 13 writes $B^{\xi(t)\pm}$, lines 93 and 124 write $B^{\xi(t)}_+$.
    - "Alexandrov-like directions", line 110. Repair: "points $t_1<t_*<t_2$ at which $f'_+$ is differentiable".
    - "Slab-chopping", lines 3 and 108. Repair: "Alexander's skeleton argument with anti-diagonal slabs".
    - "Primal tilted-Busemann sandwich", lines 3, 50 and 280. Repair: "the comparison (CE9), adapted from `arXiv:1911.03792v4`, Lemma 4.6".
    - "Two-sided stationary ballot" and "stationary sojourn bound", lines 3, 58 and 280. Repair: "the bound on $\mathbb P(E_R\cap E_L)$".
    - "Upper-contact modulus", line 58. Repair: "an upper bound on $\Delta\mu$".
    - "Coalescence-hit identity" and "Pimentel-type lower bound", line 3. Repair: "(CE5)" and "(CE6)".
18. Minor, notation clashes.
    - $M$ is used for $M(N)$ at line 114, $M(2\delta)$ at line 97, $M_N$ at line 102, and $M=\lfloor\tau_1L\rfloor$ in Step 3.
    - $\alpha$ denotes the coalescence exponent at lines 3 and 58, the exponent of $M(2\delta)$ at lines 97 and 106, and the weights $\alpha_\pm$ at line 272.
    - Repair: give each a distinct symbol.
19. Minor, lines 3 and 108: "upgrades" and "improves the exponent $4/5$ of `../busemann-upper/REPORT.md`, Theorem 3(1)" compare with an unrefereed result, stated only for bounded laws with $\log_2$.
    - Repair: "for comparison, the unrefereed `../busemann-upper/REPORT.md`, Theorem 3(1), states the exponent $4/5$ for bounded laws".
20. Minor, lines 102, 108 and 132: the inputs from the unrefereed `../all-n-variance/REPORT.md` are not all flagged or named.
    - Line 108 names only (AV4) and (AV5). The proof also uses (AV3), the cover in Step 2 of the proof of Lemma 2.1, the concentration bounds in Step 3 of that proof, and Step 1 of the proof of Theorem 1.
    - Repair: list these inputs at lines 102 and 108 and say they are unrefereed. Add the one-line reason for the cover given in Verdict 5. Say that the weights are shifted to $[0,M_0]$, which leaves $\Gamma^{\xi_*}$, $K_N$ and $S_n$ unchanged. Say that the hypothesis $\mathbb P(\omega_0=b)<p_c$ of `../all-n-variance/REPORT.md`, Theorem 1, is not used by the parts invoked, which end at $\mathbb P(\{x_1,\dots,x_{N-1}\}\subset V_N)\ge3/4$.
21. Minor, line 3: the summary of Theorem 2(3), "curvature via Newman–Piza and `../all-n-variance/REPORT.md`, Lemma 2.1, yields unconditionally", omits that Lemma 2.1 is unrefereed. It also inherits issues 2 and 3.
    - Repair: flag the dependence, and state $\xi(\beta)=\frac{1+\beta}{1+2\beta}$ with the logarithmic factor at $\beta=1/2$.
22. Minor, line 3: two wording problems.
    - "Self-contained" appears twice. It is evaluative and inaccurate, since Theorem 2(1) uses (BL6) or (PV4), Gaussian concentration, and `arXiv:1908.09040v3`, Theorem A.1. Repair: delete it.
    - The summary of Theorem 1 omits that $B^{\xi_*}$ on the canonical space comes from the preprint `arXiv:2507.08757v2`, with the extended space of `arXiv:1908.09040v3`, Theorem A.1, as the published alternative. Line 21 states this correctly. Repair: copy that clause into line 3.
23. Minor, line 280: "reaching $\alpha>1/2$ through ... (CE5) and ... (CE9) requires breaking the Newman–Piza barrier $\xi<3/4$ ..., establishing upper-contact regularity at $t_*$, and proving a two-sided stationary ballot decoupling bound stronger than the $(\Delta\mu)^{1/4}$ sojourn estimate".
    - Theorem 1(3) proves only that these three bounds together suffice. Within that sufficient condition, $\alpha=\min(\alpha_1,2\theta\beta(1-\xi))$ with $\beta\le1$, and $\theta\le1$ by (CE21) of Theorem 4(2), which I did not check. So $\xi<3/4$ and $\theta>1/8$ are needed within the hypotheses of Theorem 1(3).
    - No result shows that every argument through (CE5) and (CE9) needs them.
    - Repair: "within the sufficient condition of Theorem 1(3), reaching $\alpha>1/2$ needs $\xi<3/4$, an upper bound on $\Delta\mu$, and a bound on $\mathbb P(E_R\cap E_L)$ with exponent $\theta$ satisfying $2\theta\beta(1-\xi)>1/2$; whether every use of (CE5) and (CE9) needs these is not proved."

## Open or unchecked

- Not checked:
  - Theorem 3, Theorem 4 and Section 6.
  - The audit of `R14` in Section 4.
  - The Track 3 notes, which lines 1 to 132 do not use.
  - The originals of Ferguson (1964) and Crawford (1966); I relied on Ferguson's restatement.
  - Whether $\mathcal E_{\mathrm{curv}}(F)$ is nonempty. It rests on `arXiv:2611.33433v1`, Theorem 2.1. I checked only that its hypotheses (A1) to (A3) cover the laws in scope, not its proof.
  - The inputs from the unrefereed `N/all-n-variance/REPORT.md`, Lemma 2.1, beyond the steps named in Verdict 5. Theorem 2(3) stands or falls with that report's referee outcome.
- No conflict found: I compared the claims in scope with `RULED-OUT.md`, RO-1 to RO-16, and found none that they contradict or rely on. The curvature hypothesis $t_*\in\mathcal E_{\mathrm{curv}}(F)$ is stated as a hypothesis wherever it is used, consistent with RO-1 and RO-2.
- Open:
  - Whether the dual-weight law $\check\omega_0$ differs from $\omega_0$ for $\mathcal N(0,1)$ or for $\mathrm{Exp}(1)+\varepsilon V$. Theorem 1(2) covers only bounded laws, and the argument of issue 12 does not decide it.
  - Whether Pimentel's formula (1.1) has an analog with an explicit law outside the integrable class.

Referee report complete.
