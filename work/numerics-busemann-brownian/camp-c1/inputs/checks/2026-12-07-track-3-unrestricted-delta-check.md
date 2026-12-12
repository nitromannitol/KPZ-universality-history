# Delta check of Track 3, unrestricted coalescence rates, R14

## What I checked

- **Document.** `work/track-3-coalescence/unrestricted-coalescence-lpp.md` at commit `7474e51`, 220 lines. Every line number below refers to that version. I also read the version at `a94fafc`, 125 lines, and the diff `git diff a94fafc 7474e51`, which rewrites the whole document.
- **Corrections file.** `work/track-3-coalescence/corrections-2026-12-07.txt` at `7474e51`, only the R14 round, its lines 100 to 216.
- **Referee report.** `checks/2026-12-07-track-3-unrestricted-referee.md`, referee P2. The brief names it "at `a94fafc`", but the file is not in that commit: `git show` fails there. I read it at `dacc9a6`, the commit that added it. It is identical at `7474e51`.
- **R31 comparison.** `work/numerics-busemann-brownian/neon-open-questions/coalescence-exit/REPORT.md` at `7474e51`, Theorem 3 and its "Where each part comes from" paragraph only. I did not open R31's Theorem 2.
- **Registry and baseline.** `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` and `notes/2026-11-18-scoping-lpp-vs-fpp.md` at `7474e51`. I also read the R5, R14 and R31 lines of `RESULTS.md` at `7474e51`, and `results/31-coalescence-rate/STATUS.md` of the read-only `FPP` repository.
- **Sources from `work/numerics-busemann-brownian/neon-open-questions/sources/`.**
  - J. B. Martin, arXiv:math/0301055v4: Propositions 2.1 and 2.2, Theorems 2.3 and 2.4, (2.4) to (2.8).
  - Janjigian–Rassoul-Agha–Seppäläinen 2023, arXiv:1908.09040v3, Appendix A: Theorem A.1 (b), (c), (e), (f), (i), (k), (l), pp. 49 to 50; Theorem A.4 (a), (b), (c), (e) and Remark A.5, p. 51. Also (2.12), p. 9, and (2.13).
  - Georgiou–Rassoul-Agha–Seppäläinen 2017, arXiv:1510.00860v3: Lemma 4.1(a), (4.1), p. 16.
  - Gozlan–Léonard 2010, arXiv:1003.3852v1: Propositions 1.3 and 1.8, Theorems 1.4, 1.5 and 13.1, Corollaries 3.4 and 4.4.
  - Auffinger–Damron–Hanson, arXiv:1511.03262v2: (3.18), p. 50; Remark 4.12, which is on p. 81.
  - Basu–Ganguly–Zhang 2021, arXiv:1912.04891v3: Theorem 4.1 and (12), p. 18; Propositions C.8 and C.9, p. 64.
  - Balázs–Basu–Bhattacharjee 2023, arXiv:2308.07312v1: Proposition 2.1 and its proof, pp. 15 to 17.
  - Basu–Hoffman–Sly 2022, arXiv:1811.04908v2: Section 3, pp. 9 to 11, with Proposition 3.1, Lemmas 3.2 and 3.3, Proposition 3.4 and the event $G_\ell$.
  - Basu–Sarkar–Sly, arXiv:1704.05219: Theorem 2.
  - Dembin–Elboim–Peled, arXiv:2204.02332v5: Section 2.1; Lemma 2.6 and (2.19), p. 20.
  - Ledoux–Rider, arXiv:0912.5040v1: Theorem 1, p. 2.
  - Bodineau–Martin, arXiv:math/0410042v1: Section 2, p. 3.
- **Sources from `~/.cache/lpp-referee-sources/`.**
  - Janjigian–Rassoul-Agha–Seppäläinen 2026, arXiv:2611.33433v1: Theorem 2.1 and (A1) to (A3), pp. 5 to 6.
  - Newly downloaded to `~/.cache/lpp-referee-sources/delta-r14/`:
    - L. Zhang, "Optimal exponent for coalescence of finite geodesics in exponential last passage percolation", Electron. Commun. Probab. 25 (2020), paper 74, arXiv:1912.07733v2. I read the introduction, pp. 1 to 3, with Theorem 1.1 on p. 3 and the remark on directions on p. 2, and Proposition 2.7.
    - K. S. Alexander, "Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension", Electron. J. Probab. 28 (2023), arXiv:2001.08736v2. I read the abstract, A1 on p. 6, A2 and A3 on p. 7, and Theorem 1.5 on p. 10.
- **Files not opened, as the brief requires.** No `checkpoint.md`, `log.md` or `PROMPT.md`. No other note, other report in `checks/`, `PROGRESS.md`, or other file of `work/track-3-coalescence/`. The document cites `strip-coalescence-lpp.md`, Step 1, and `profile-increments-lpp.md`; I checked the planar ordering it takes from the first directly and did not open either file. No numerics were run.

## Verdicts

### Claim 1: the issues of the referee report

1. **Issue 1, fatal: repaired differently and correctly.**
   - The turning estimate is gone. The tag (UC13) now names the conditional moment generating function decomposition of Step 3, line 103.
   - Theorem 2, parts 2 and 3, are proved by a new route that uses no curvature and no hypothesis at $u_*$.
     - Martin's boundary asymptotics [Martin 2004, Theorem 2.4] and concavity give $\mu_2^+(t)-\mu_1\ge-\frac12f'_+(t)\to+\infty$ as $t\uparrow1$ (line 120).
     - The Busemann increment bound (UC16), line 117, holds at every $t$ where $f'_+$ is differentiable.
     - Flanking cocycle geodesics at $t_1\in(b_*,1)$ and $t_2\in(0,a_*)$ then trap $\Gamma(x_0,z)(L)$ in a fixed cone outside probability $C L^{-1/3}(\log 2L)^{2\kappa_0/3}$, which is (UC17).
     - The three-step propagation, line 132, gives step fractions in $[\tau_3,1-\tau_3]$ on every subsegment of length at least $h_3\le C L^{1/8}(\log L)^{7\kappa_0/4}$.
   - I checked the following steps:
     - In the proof of (UC16): independence of $K^*$ by [JRS23, Theorem A.1(b)] with $I=\{y\ge m\}$ and $I^<=\{y\le m-1\}$; $\widehat{\mathbb E}|Z|=2\widehat{\mathbb E}Z_+$ because $\widehat{\mathbb E}Z=0$ by (2.9); $\Delta^+_m\le C(M+1)^2/m$; and the choice $m=\lceil M^{4/3}(\log 2M)^{-2\kappa_0/3}\rceil$.
     - The flanking comparison with margin $4M_{\mathrm{shape}}T$ against $2M_{\mathrm{shape}}T$.
     - The planar sandwich on $\Omega_{\mathrm{uniq}}$ and the semi-infinite ordering [JRS23, (2.13), Theorem A.1(f)].
     - $\eta(\tau)=\min(c_1'/8,(c_1')^2\tau/(16M_{\mathrm{shape}}))$.
     - The propagation bound $(2C_0+8C_{\mathrm c})\sqrt n(\log L)^{\kappa_0}$ and the recursion for $h_3$.
     - The minor slips are issues 8 to 16 below.
   - **Against control C.** The new proof never uses the shape near $u_*$. It concludes only that steps stay in the interior cone $[\tau_3,1-\tau_3]$, not that slopes stay near $u_*$, so facets accumulating at $u_*$ do not enter. Proposition 5 is correct, and I rechecked it: $u^2\le\varphi_{\mathrm{ctl}}(u)\le4u^2$, and $\psi_{\mathrm{ctl}}$ is affine on every $I_k$. Its scope paragraph, line 55, states exactly which deduction it refutes and which statements it leaves open.
   - The corrected Theorem 3 assumes (UC6a) uniformly on $[u_*-r_0,u_*+r_0]$. That hypothesis fails for $\psi_{\mathrm{ctl}}$ at every $u_0$ interior to a facet $I_k\subset[u_*-r_0,u_*+r_0]$, because the only supergradient there is the facet slope. Control C is therefore excluded by hypothesis, as P2's repair suggested.
2. **Issue 2, fatal: repaired.**
   - **Theorem 2.** The repair is interior step-fraction control, line 132. That is all Step 5 uses: $q$ takes at least $\tau_3\ell(R)\ge R$ right steps (line 141).
   - **Theorem 3.** The repair is the two-pass backward dyadic induction, lines 164 to 172. I checked it in full; it is correct after minor issues 3 to 6.
   - Both of P2's reasons are addressed:
     - Chord slopes are controlled by induction downward from the target or from $p(L)$.
     - Every pair of origins in the box is covered by $\mathcal E_{\mathrm{pass2}}$.
     - Targets with $t(z)<2L$ are handled in the top range, line 166.
3. **Issue 3, major: repaired as asked.**
   - The restricted time is now defined on the inner slab $[a_i+\ell(R),a_{i+1}-\ell(R)]$, with reachability conditions and at least $m/3$ levels in $T_R^+$. $R$-closeness is defined (line 141).
   - The directed comparison is proved:
     - in Step 5 with deterministic connectors of length $\ell(R)$, whose lower tails cost $e^{-9\ell(R)}$, giving (UC18);
     - in Step 6 with geodesic connectors of tilted cost $\operatorname{Conn}(R)$, (UC21).
   - I checked the following:
     - $\mathbb P(\widetilde G'\le E_i)\ge e^{-1}$ from log-concavity of $F_i$ and Jensen's inequality.
     - The union bound $2(\ell+1)e^{-9\ell}\le e^{-4\ell}$.
     - The rerouting inequality, line 142.
     - The threshold $6\operatorname{Conn}(R)$ in Step 6, which I rederived: two connectors and four end segments.
   - The event whose probability is bounded depends only on off-path weights, so evaluating it under the full product law is legitimate.
4. **Issue 4, major: repaired differently and correctly.**
   - Gaussian case: the shift is $\delta=25\Delta/m$ on $T_w^+$, with $|T_w^+|=mw$. The decrease is at least $25\Delta/3>8\Delta$ (see minor issue 14), the second moment is $\exp(mw\delta^2)=e^{625}$, and $p_*=e^{-625}/9$.
   - Perturbed Exponential case: the scaling $\omega^0\mapsto(1-\epsilon)\omega^0$ on $T$ has second moment $(1-\epsilon^2)^{-mw}\le\exp(162e^{18})$. The Chernoff bound is $e^{-2m}$ at $\lambda=e^9-1$, and the union over at most $m2^m$ paths is at most $m2^{-m}\le1/12$.
   - All of these computations are correct.
5. **Issue 5, minor: repaired both ways the report allowed.**
   - $\kappa_0=1/2$ for Gaussian weights and for bounded or Gaussian $V$, by the entropy method, line 104. Correct after minor issue 10.
   - $\kappa_0=3/2$, giving $(\log r)^3$ in (UC5), for general log-concave sub-Gaussian $V$.
6. **Issue 6, minor: repaired.** The locator is corrected. The expectation in (UC19) is $2(N+1)+2N\le6N$, which is correct; the index slip is minor issue 13.
7. **Issue 7, major: repaired differently and correctly.**
   - GRS Theorem 2.5 is replaced by [JRS23, Appendix A]. Theorem A.1 needs only i.i.d. weights with positive variance and a $p>2$ moment, with no lower bound; Remark A.5 says stationarity suffices.
   - The deterministic optimality of cocycle geodesics is [GRS17, Lemma 4.1(a), (4.1), p. 16].
   - Every cited part and page matches arXiv:1908.09040v3 and arXiv:1510.00860v3.
   - Part 3 is now stated on the extended space. Uniqueness on the canonical space is claimed only when $\underline\xi_*=\xi_*=\overline\xi_*\in\mathcal D$, by Theorem A.1(l) and Theorem A.4(e).
8. **Issue 8, minor: repaired.** BLM is replaced by a proof given in the document (Step 3) from Gozlan–Léonard and [ADH, (3.18)], and I checked it. The mean rate (UC15) is proved by the crossing argument for discrete concavity of $H_s$ and dyadic doubling, line 111; I checked it.
9. **Issue 9, minor: resolved by removal.** Alexander (1997) is no longer used.
10. **Issue 10, minor: repaired as asked.** I checked the new $\rho$ in Step 2.
11. **Issue 11, minor: repaired as asked.** I checked the citation of Martin's Theorem 2.3, the $-\mu_1$ endpoint correction, and the uniform-integrability argument.
12. **Issue 12, minor: repaired as asked.** See line 22.
13. **Issue 13, minor: repaired as asked.** See line 74.
14. **Issue 14, minor: repaired as asked.** I checked the generating-function proof and the $\sqrt{r/n}$ bound on lines 76 to 82. The Sparre Andersen locator was dropped and the original is declared unchecked at line 59. That is acceptable, but the reference list no longer contains it; see minor issue 17.
15. **Issue 15, minor: repaired.** $\ell_*$ at line 174 is the repaired form with $\mu_1=0$ in the Gaussian case, and $\widehat g\le0$ holds.
16. **Issue 16, major: repaired as asked.** Line 61 states all three distinctions.
    - The directed transfer is cited to `finite-scale-curvature-variance.md`, Theorem 1. `RESULTS.md` at `7474e51` lists it as R5, refereed as an auxiliary transfer.
    - I did not open that file. The remark is used in no proof.
17. **Issue 17, fatal: repaired differently and correctly.**
    - The union bound is gone. Step 7 averages over $m_R=\lceil R^{2/3}\rceil$ parallel geodesics, which is (UC22). The other ingredients are:
      - the near-geodesic transversal bound (UC23), from [BGZ, Theorem 4.1(ii), (12), Proposition C.8];
      - the dyadic confinement of [BBB, pp. 15 to 17], rerun for $\omega^\varepsilon$-geodesics;
      - [BHS, Lemma 3.3 and Proposition 3.4].
    - I checked that BHS's event $G_\ell$, p. 11, is stated for arbitrary pairwise disjoint paths in $R_n$ obeying $\ell(\gamma_i)\ge S(v_i-u_i)-c_1\ell^{1/4}n^{1/3}$. An $\omega^\varepsilon$-geodesic qualifies, because its $\omega^0$-defect on $[0,2R]$ is at most $4\varepsilon R\le c_0^{2/3}R^{1/3}\le\frac12c_1\ell^{1/4}R^{1/3}$ for $\ell\ge\ell_0(\delta,c_0)$.
    - The remaining geometric bookkeeping is minor issue 18. The attribution is major issue 1.
18. **Issue 18, major: repaired.**
    - BSS and Basu–Bhatia are dropped. (UC23) is proved from BGZ Proposition C.8, which covers arbitrary paths.
    - The BBB scheme is rerun for $\omega^\varepsilon$-geodesics using only (UC23) and planar ordering. I checked it against BBB pp. 15 to 17, including the exponent $\alpha^{2/3}/2^{1/3}=2^{-1/6}<1$ and the bound $e^{-c\varphi^3\alpha^{2j}}$.
19. **Issue 19, minor: repaired.** The factor is now $c_0^{2/3}$ (lines 187 and 193), $V$ is i.i.d. (line 42), and the regime is named (lines 41, 42 and 61).
20. **Issue 20, major: repaired by retraction.** The former Theorem 4, part 2, is now the Remark on lines 45 to 48, which proves only the ratio (UC10) and states the coalescence tail as open, as does line 203. I checked the ratio and $\mathbb P(M_{\mathrm{BM}}>8\sqrt{\log n})\le6n^{-6}$ (line 197). The constant 32 in (UC10) could be 16; 32 is a valid upper bound.
21. **Issue 21, minor: repaired.** $6n^{-6}$ is proved. [Ledoux–Rider, Theorem 1, p. 2] is the Hermite case. The Brownian-to-GUE identification is now cited to [Bodineau–Martin, Section 2, p. 3], which states it.
22. **Issue 22, major: repaired in part.**
    - The Newman–Piza attribution via [ADH, Remark 4.12] is made, though the page is wrong (minor issue 16). The relation to FPP Result 31 and R31 is stated. Theorem 4 is called near-integrable.
    - Not repaired: line 61 still calls Theorem 4 new without citing Zhang (2020), whose theorem is its case $\varepsilon=0$ (major issue 1).
    - New: line 61 calls Theorem 3 new without the closest conditional result, [Alexander 2023, Theorem 1.5] (major issue 2).
23. **Issue 23, minor: repaired.** Both items on lines 204 and 205 are labelled heuristic and "not proved obstructions".
24. **Issue 24, minor: repaired.** Line 11 records [arXiv:2611.33433v1, Theorem 2.1, p. 6] with the correct hypotheses, $p_1>1$ and $p_2>4$, and says that no proof relies on it. I confirmed this; see claim 4.

### Claim 2: fresh verdicts on the coalescence theorems

- **Theorem 2, part 2: accepted after minor repairs 8 to 16.** Proved.
  - Statement: every $u_*\in(-1,1)$, every $K_0>0$, and every $z\in\mathbb Z^2_{\ge1}$ with $|s(z)-u_*t(z)|\le K_0\sqrt{t(z)}$.
  - The bound is $\mathbb P(D(x_0,x_1;z)>r)\le C_1r^{-1/4}\log(2+r)$ for Gaussian weights and for Perturbed Exponential weights with log-concave $V$ that is bounded or Gaussian, and $C_1r^{-1/4}(\log(2+r))^3$ for general log-concave sub-Gaussian $V$.
  - I know of no source that proves it as stated. R31 Theorem 3 concerns semi-infinite geodesics; Zhang's $r^{-2/3}$ concerns $\varepsilon=0$ only.
  - The exponent $1/4$ equals that of `FPP` Result 31 and R31 and is below $1/2$, so the result is auxiliary relative to `AGENTS.md`. Line 59 says so correctly.
- **Theorem 2, part 3: accepted after minor repairs 8 to 16.** Proved, on $(\widehat\Omega,\widehat{\mathcal S},\widehat{\mathbb P})$ at every $\xi_*\in\mathcal D$.
  - The Harris decoupling on $\mathcal G_L$ uses [JRS23, Theorem A.1(b)] with $I=\{t\ge L\}$. The unique-maximizer representation uses recovery, GRS Lemma 4.1(a) and Theorem A.1(i). I checked both.
  - The canonical local-limit statement, line 157, follows from Theorem A.1(i), (l) and Theorem A.4(e).
- **Comparison with R31 Theorem 3.**
  - R31 Theorem 3 proves $\mathbb P(|\Gamma_0^{\mathrm{left},\xi_*}\triangle\Gamma_{e_1}^{\mathrm{left},\xi_*}|>r)\le Cr^{-1/4}\log(2+r)$ for $\mathrm{Unif}[0,1]$ and $\mathcal N(0,1)$ at every $t_*\in\mathcal D$. Its proof holds on the same extended space of JRS23.
  - For $\mathcal N(0,1)$, Theorem 2 part 3 is therefore the same order of bound for an adjacent pair of cocycle geodesics. The pair is $x_0$, $x_1=(-1,1)$ instead of $0$, $e_1$.
  - What R14 adds is:
    - Perturbed Exponential weights, in part 3;
    - finite targets uniformly in $t(z)$, at every interior slope with no condition $\xi_*\in\mathcal D$, in part 2.
  - R14 does not cover $\mathrm{Unif}[0,1]$.
  - The inner-slab formulation and the semi-infinite conditioning follow R31, and line 59 says so.
  - R31's heading for its own Theorem 2 names an "unconditional cone escape". I did not read that theorem, so I could not compare it with (UC17).
- **Theorem 3: accepted after minor repairs 3 to 7.** Conditional on (UC6a) uniformly on $[u_*-r_0,u_*+r_0]$ and (UC6b) at $u_*$; in part 2 also on the cone tail at scale $t^\chi$.
  - I checked every step of Step 6:
    - **Mean rate on the cone.** The cone upgrade of the mean rate, line 162, uses discrete concavity of $H_s$, proved at line 111, (UC6a) at $(2y-s)/s$, and (UC15).
    - **First pass.** The top range uses the splitting $G'_{x_0,z}=G'_{x_0,p(t)}+G'_{p(t),z}$, which gives $\frac{c_{\mathrm{low}}}2t\min(|u_t-u_z|^p,r_*^p)\le3C'\sqrt{2t\log(2L)}$. The backward induction is closed by $\log(2L2^kt)\le(1+k)\log(2L^2)$.
    - **Second pass.** It covers both $t_1\le L/2$ and $t_1>L/2$. In the reversed case, the half-open asymmetry is one vertex weight, controlled on $\mathcal E_{\mathrm{pass2}}$ by its pairs at distance one.
    - **Connector cost.** $\operatorname{Conn}(R)\le C R^\gamma(\log 2L)^{\kappa_0'}$ holds with $\gamma=\frac{p-1+\chi-\beta(1-\chi)}{p-1+\chi}$. The inequality $\frac{\chi p}{p-1+\chi}\le\gamma$ is equivalent to $\beta\le p-1$.
    - **Parameter balance.** For part 1, $N\asymp w\asymp L^{1/(2+2\gamma)}$. For part 2, $w\asymp L^{(1-\chi^2)/(1+3\chi)}$ and $N\asymp L^{(5\chi^2-\chi)/(1+3\chi)}$. These give $\Delta N\asymp L^\chi$ and $\Delta\asymp w^\gamma$ up to logarithms.
    - **$b(R_{\max})\ll m$.** The exponent differences $\frac{1-\gamma}{4\gamma(1+\gamma)}>0$ (which uses $p\ge1+\beta$) and $\frac{(1-\chi)^2(5\chi-1)}{2(1+3\chi)}>0$ are correct.
    - **Case 2.** $8\operatorname{Conn}(R_i)<d_i$, and the Bernstein exponent is $\Delta N/(24B)\gtrsim N^\chi$.
    - **Final bound.** It is $C/w$, which gives $\alpha(p,\beta)=\frac{2p-1}{4(2p-1)-2\beta}$ and $\alpha(\chi)=\frac{1-\chi^2}{1+3\chi}$.
  - The semi-infinite bound follows by Fatou's lemma from the local convergence of line 157, since (UC6a) and (UC6b) give $\underline\xi_*=\xi_*=\overline\xi_*\in\mathcal D$.
  - Not known as stated, to my knowledge, but see major issue 2.
  - The hypotheses are not known for any non-integrable law, and $\alpha\le4/9<1/2$, so the theorem does not go beyond the baseline. Line 61 says so.
- **Theorem 4: accepted after minor repair 18.** Proved, in the near-integrable regime $t(z)\le c_0\varepsilon^{-3/2}$, for every $c_0>0$.
  - Its case $\varepsilon=0$ is known: [Zhang 2020, Theorem 1.1, p. 3] gives $C_1R^{-2/3}<\mathbb P[d(C^{k,-k;n})>Rk]<C_2R^{-2/3}$. The remark on p. 2 extends this to every fixed non-axial direction.
  - Zhang's magnification, $\lfloor CR^{2/3}\rfloor$ translated parallel geodesics counted with [BHS, Corollary 2.7] (pp. 2 to 3 and Proposition 2.7), is the method of (UC22).
  - What is new is the extension to $0<\varepsilon\le(c_0/t(z))^{2/3}$ through near-geodesic inputs. This does not reach fixed $\varepsilon>0$ as $t(z)\to\infty$, so it is not a main target of `AGENTS.md`. Line 61 says the regime correctly but omits Zhang; see major issue 1.

### Claim 3: other changed lines

- The diff replaces the whole document. Every change I found lies within the scope the corrections file states for items 1 to 24:
  - Proposition 5 and its scope paragraph (item 1);
  - the paragraph on JRS23 at line 11 (item 7) and the note on arXiv:2611.33433v1 (item 24);
  - the new hypotheses of Theorem 3 (items 1 and 2);
  - Theorem 4 and the Remark (items 17 to 20);
  - Sections 3, 4 and 6 (items 16, 22 and 23);
  - Steps 1 to 7.
- Two changes strengthen statements beyond what P2 asked:
  - Theorem 2, part 2, is now claimed at every interior slope with no exposure hypothesis.
  - Theorem 4 allows every $c_0>0$, with $C_5(\delta,c_0)$.
  - Both are covered by the new proofs, which I checked as new claims above.
- The title is unchanged.
- Line 61 refers to "our shifted-target averaging identity (UC17)". The averaging identity is (UC22); (UC17) is the cone-escape bound. This is part of major issue 1.
- The reference list dropped Sparre Andersen (1954) and does not list Newman and Piza (1995), though line 59 cites both. This is minor issue 17.
- Equation tags (UC1) to (UC24) are unique within the document and do not clash with the prefixes of the two other notes it links.

### Claim 4: the document as a whole

- **Claims that stand, with their labels.**
  - Proposition 1, proved, accepted.
  - Theorem 2 part 1, proved, accepted; P2's repairs 10 to 12 checked.
  - Theorem 2 parts 2 and 3, proved, accepted after minor repairs.
  - Theorem 3, conditional, accepted after minor repairs.
  - Theorem 4, proved, near-integrable, accepted after a minor repair; attribution must be corrected.
  - Proposition 5, proved: a control refuting a deterministic deduction, with its scope stated.
  - The Remark: the ratio (UC10) proved, the coalescence tail open.
  - Section 6, item (UC24) open, and the two items labelled heuristic.
- **Remaining issues.** Two major attribution issues and sixteen minor issues, listed below. No fatal issue remains.
- **Baseline.**
  - No claim goes strictly beyond the baseline of `AGENTS.md`. Theorem 2 has exponent $1/4$, the same as `FPP` Result 31 and R31. Theorem 3 is conditional with exponents at most $4/9$. Theorem 4 has a vanishing perturbation, and its case $\varepsilon=0$ is Zhang's theorem. Theorem 2 part 1 is classical existence plus an elementary localization.
  - The document says so correctly for Theorem 2 (line 59) and for the regimes of Theorems 3 and 4 (line 61). The novelty sentences for Theorems 3 and 4 need major issues 1 and 2 repaired.
- **Reliance on arXiv:2611.33433v1.**
  - None. The preprint appears only in the note on line 11, the phrase "without invoking" on line 21, and the reference list.
  - Given that preprint, the restriction $\xi_*\in\mathcal D$ in Theorem 2 part 3 would hold at every $u_*\in(-1,1)$ for both testbeds, since $\mathcal N(0,1)$ and $\mathrm{Exp}(1)+\varepsilon V$ with sub-Gaussian $V$ satisfy (A1) to (A3).
  - The document also does not use arXiv:2507.08757v2, on which R31 rests for its canonical-space version.

## Issues

1. **Major. Line 61, Theorem 4 attribution.**
   - The text calls Theorem 4 new and the averaging "our shifted-target averaging identity (UC17)". It does not cite [Zhang 2020, Theorem 1.1, p. 3, and the remark on p. 2], which is the case $\varepsilon=0$ for every fixed non-axial direction, with matching lower bound.
   - The averaging over translated parallel geodesics, combined with the bound of Basu–Hoffman–Sly on disjoint geodesics, is Zhang's method (pp. 2 to 3, Proposition 2.7). Its semi-infinite version is in [Basu–Sarkar–Sly 2019, Theorem 2].
   - Repair: cite Zhang (2020), Electron. Commun. Probab. 25, paper 74, arXiv:1912.07733v2, in line 61 and in the reference list. State that for $\varepsilon=0$ Theorem 4 is Zhang's Theorem 1.1, and that (UC22) follows his parallel-geodesic magnification. State that what is new is the extension to $0<\varepsilon\le(c_0/t(z))^{2/3}$ through (UC23) and the application of [BHS, Proposition 3.4] to disjoint near-optimal $\omega^0$-paths. Replace "(UC17)" by "(UC22)".
   - The coordinator's registry line for R14 should carry the same attribution.
2. **Major. Line 61, and line 204, Theorem 3 attribution.**
   - "Theorem 3 is new" omits [Alexander 2023, Theorem 1.5, p. 10]. For first-passage percolation on $\mathbb Z^2$, Alexander assumes A1: continuous passage times with an exponential moment, p. 6. He assumes A2: a unique fluctuation exponent $\chi_-=\chi_+=\chi\in(0,1)$, p. 7, which includes a lower bound on the variance. He assumes A3: two-sided quadratic curvature uniformly on a neighbourhood of directions, p. 7.
   - Under these, he proves that $\theta$-rays from start sites $x$ and $y$ fail to coalesce within distance $r$ with probability at most $|x-y|/(r^\xi\nu_4(r))$, with $\xi=(1+\chi)/2$ and $\nu_4$ subpolynomial. That is an exponent above $1/2$.
   - Theorem 3 is still distinct: it is for directed last-passage percolation, finite targets as well as semi-infinite geodesics, and Gaussian weights, and it assumes only an upper tail with no lower fluctuation bound. Its exponents are much weaker.
   - Repair: cite Alexander (2023), Electron. J. Probab. 28, arXiv:2001.08736v2, Theorem 1.5. State this comparison in line 61. Add to heuristic item 1 of Section 6, line 204, that the bound $4/9$ concerns only the multi-slab scheme of Theorem 3. Under hypotheses of the same kind plus A2, a different method gives exponents above $1/2$ in planar first-passage percolation. Item 1 must not be recorded in `RULED-OUT.md` as a limit on coalescence exponents under curvature and fluctuation hypotheses.
3. **Minor. Line 162, mean rate on the cone.**
   - For $|z-y|>\frac{r_0}4s$, the deviation $\delta=2(z-y)/s$ satisfies $|\delta|>r_0/2$, so (UC6a) gives $\min(|\delta|^p,r_*^p)\ge\min(r_0/2,r_*)^p$, not $(r_0/4)^p$. Since $r_*$ may be smaller than $r_0/4$, the displayed margin is not justified as written.
   - Repair: replace $\frac12c_{\mathrm{low}}s(r_0/4)^p$ by $\frac12c_{\mathrm{low}}s\min(r_0/2,r_*)^p$. Nothing else changes.
4. **Minor. Line 164, definition of $\mathcal E_{\mathrm{pass1}}$.**
   - The event includes pairs $(u,z)$ with $u\in\{x_0\}\cup\{t(\cdot)=S_k(t)\}$ at every scale $k$. When $t(z)$ is much larger than $S_k(t)$, the required bound $|G'_{u,z}-g(z-u)|\le C'\sqrt{|z-u|_1\log(2LS_k(t))}$ is not implied by (UC15) and concentration, because the mean error is of order $\sqrt{|z-u|_1}(\log(2+|z-u|_1))^{1/2}$. The per-pair probability $(2LS_k(t))^{-16}$ is then unproved.
   - Only pairs with $t(z)<4S_k(t)$ are used: $k=K$, and $k=0$ in the top range.
   - Repair: include $v=z$ only for scales with $t(z)<4S_k(t)$. Then $\mathbb P(\mathcal E_{\mathrm{pass1}}^c)\le CL^{-12}$ holds as stated.
5. **Minor. Line 164, target window in part 1.**
   - The proof fixes $|s(z)-u_*t(z)|\le K_0t(z)^{(1+\chi)/2}$ in both parts, which in part 1 is $K_0t(z)^{3/4}$. It then asserts $t(z)^{-(1-\chi)/2}\le L^{-(1-\chi)/p}$ "because $p>1$ in part 1". With $\chi=1/2$ this reads $t(z)^{-1/4}\le L^{-1/(2p)}$, which is false for $p\in(1+\beta,2)$ when $t(z)$ is close to $L$.
   - The statement of part 1 assumes the window $K_0\sqrt{t(z)}$. That gives $|u_z-u_*|\le K_0t(z)^{-1/2}\le K_0L^{-1/(2p)}$ for every $p>1$, so the statement stands.
   - Repair: use the window $K_0t(z)^{1/2}$ in part 1 and $K_0t(z)^{(1+\chi)/2}$ in part 2, with the inequality justified separately in each part.
6. **Minor. Line 166, threshold in part 2.**
   - The deduction "$|s(z-p(t))/(t(z)-t)-u_z|\le r_0/8$" comes from $t'\min(|u'-u_z|^2,r_*^2)\le\frac12(r_0/8)^2t'$. That forces $|u'-u_z|\le r_0/8$ only when $r_*>r_0/(8\sqrt2)$.
   - Repair: put $\rho_0:=\min(r_0,r_*)/8$ and replace $(r_0/8)^2$ by $\rho_0^2$ in the threshold $\frac{12C'}{c_{\mathrm{low}}(r_0/8)^2}\sqrt{2L\log(2L)}$.
7. **Minor. Line 178.** "Because $5\chi^2-\chi>0$ for $\chi\ge1/3$" justifies $N\to\infty$ only in part 2. In part 1, $N=\lfloor L^{1/(2+2\gamma)}\rfloor$ directly, and the Bernstein exponent is at least $N^{1/2}/3$. Repair: state the two parts separately.
8. **Minor. Line 124, "coordinate-swap symmetry".**
   - The bound on vertical increments of $B^{\xi(t_1)+}$ is taken from (UC16) at $1-t_1$ by a reflection of the joint law of $(\omega,B^{\xi\pm})$ on the extended space. [JRS23, Theorem A.1] as cited does not state that symmetry.
   - Repair: rerun the proof of (UC16) with $e_1$ and $e_2$ exchanged, using $I=\{x\ge m\}$ in Theorem A.1(b), at $t_1\in D_2$. The constants are the same.
9. **Minor. Line 128, "the identical comparison at level $L$".**
   - For $\gamma^+$ the margin is $\frac12L(\mu_2(t_2)-\mu_1)$, which needs $\mu_2(t_2)>\mu_1$ and, symmetrically, $\mu_1(t_1)>\mu_1$. Both follow from the bound $\mu_i(u)-\mu_1\ge\eta(\tau)>0$ proved at line 132, but that line comes later and the margin is not stated.
   - Repair: state the margin and cite the bound.
10. **Minor. Line 104.**
    - "Choosing $u=1$" in $\operatorname{Ent}(Z)=\inf_{u>0}\mathbb E[Z\log(Z/u)-Z+u]$ should be $u=e^{\lambda A_z}$, the value of $e^{\lambda X}$ when $z$ is off the maximizing path. That value makes the integrand vanish on $\{\omega_z^0\le\tau_z\}$, and memorylessness then gives the stated bound.
    - Repair: replace "$u=1$" by "$u=e^{\lambda A_z}$".
11. **Minor. Line 139.** "Strict superadditivity" should be "superadditivity".
12. **Minor. Line 149.**
    - "$\mu_Z\ge\frac23c_3\Delta N\ge wN$" does not follow from $c_3\Delta\ge w$, which gives only $\frac23wN$.
    - The use is unaffected, since $\frac12\mu_Z\ge\frac13wN\ge\frac14p_*wN$ and the Bernstein exponent uses $\frac23c_3\Delta N$.
    - Repair: replace "$\ge wN$" by "$\ge\frac23wN$".
13. **Minor. Line 154, (UC19).** The sum $\sum_{i=0}^Ng_{a_i}$ uses the undefined $a_0$. The slab boundaries are $a_1,\dots,a_{N+1}$. Repair: $\sum_{i=1}^{N+1}g_{a_i}$. The expectation $2(N+1)$ is unchanged.
14. **Minor. Lines 141 and 147, tube count.**
    - A path spending $m/3$ levels in $T$ has at least $m/3-1$ tube vertices in its half-open vertex set, because the end vertex is excluded. The Gaussian decrease is then at least $25\Delta/3-25\Delta/m>8\Delta$ for $m\ge75$. The Perturbed Exponential Chernoff bound uses $k\ge m/3-1$.
    - Repair: write $m/3-1$, or require $m/3+1$ levels.
15. **Minor. Line 145.** "Convolution of log-concave densities is log-concave" is Prékopa's theorem, a consequence of [Gozlan–Léonard 2010, Theorem 13.1], not that theorem's statement. Repair: write "a consequence of".
16. **Minor. Line 59.** [Auffinger–Damron–Hanson 2017, Remark 4.12] is on p. 81 of arXiv:1511.03262v2, not p. 80.
17. **Minor. Lines 59 and 207 to 220.** The reference list lacks Sparre Andersen (1954) and Newman and Piza (1995), both cited at line 59. It also needs Zhang (2020) and Alexander (2023) after issues 1 and 2. Repair: add all four.
18. **Minor. Lines 189 to 195, bookkeeping in Step 7.** The following points are all absorbed by enlarging $\ell_0(\delta,c_0)$ and $R_0(\delta,c_0)$, but they should be written out:
    - The confinement of $\gamma_{m_R}$ is around $J_z(t)+u_{m_R}$, shifted by $2m_R\approx2R^{2/3}$ in $s$ from $J_z(t)$.
    - The starts $u_j$ lie in $A'_R$ only when $\sqrt2\,m_R\le\ell^{1/16}R^{2/3}$.
    - The weights of Basu–Hoffman–Sly include both endpoints while $\ell^0$ is half-open. The difference is one weight, at most $C\log R$ outside probability $R^{-10}$.
    - The odd-level step at line 189 should name the parallelogram used for the predecessor.
    - Line 195 needs $R_0\ge(\ell_0+1)^{100}$, so that $\lfloor R^{0.01}\rfloor\ge\ell_0$.

## What remains open or unchecked

- **Open, as the document states.** The following remain open:
  - (UC24), a coalescence exponent above $1/2$ at fixed $\varepsilon>0$ or in Gaussian last-passage percolation;
  - the near-axis Gaussian coalescence tail of the Remark;
  - the hypotheses (UC6a) and (UC6b) and the cone fluctuation tail of Theorem 3, for every non-integrable law.
- **Not compared.** R31's Theorem 2, the "unconditional cone escape" of its section heading, was outside my permitted reading, so I did not compare it with (UC17) and Step 4.
- **Originals not checked.** Sparre Andersen (1954) and Newman and Piza (1995). The document says so.
- **Cited results taken as stated, proofs not checked.**
  - [JRS23, Theorem A.1 and Theorem A.4], for weights unbounded below;
  - [BGZ, Theorem 4.1 and Proposition C.8];
  - [BBB, Proposition 2.1];
  - [BHS, Lemma 3.3 and Proposition 3.4];
  - the Prékopa–Leindler inequality.
- **Files not opened.** `finite-scale-curvature-variance.md`, Theorem 1, cited only in a remark. `strip-coalescence-lpp.md`, Step 1, whose planar ordering I checked directly at lines 137 and 183.
- **Sources checked only partly.**
  - Ledoux–Rider and Bodineau–Martin: checked only for the Gaussian unitary ensemble scale $\sqrt t\,k^{-1/6}$ used in the Remark.
  - Zhang (2020): statement, introduction and Proposition 2.7 only.
  - Alexander (2023): abstract, A1 to A3 and Theorem 1.5 only.
  - arXiv:2611.33433v1: statement and hypotheses of Theorem 2.1 only, not its proof.
- **Literature beyond Zhang and Alexander.** I did not search further for conditional or perturbative coalescence results, for example duality arguments of Pimentel type. A further check of novelty for Theorem 2 part 2 and Theorem 3 would search those.

Referee report complete.
