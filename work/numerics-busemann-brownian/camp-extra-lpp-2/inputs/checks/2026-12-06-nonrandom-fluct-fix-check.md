# Referee report: check of the author's fixes to result 12, non-random fluctuations

Brief: `scripts/suna/briefs/2026-12-06-referee-fix-12.md`. Written by an independent referee in a fresh context, with no access to the author's reasoning. Throughout, `N` denotes `work/numerics-busemann-brownian/neon-open-questions` and `NF` denotes `N/nonrandom-fluct/REPORT.md`.

## What I checked

Commit. I checked commit `9992d8f`. Every repository file was read with `git show 9992d8f:<path>`. NF has 459 lines at this commit, and I read all of them. I compared NF with commit `9f5fb8a`, the version accepted in the delta check, by line diff and word diff. The lines that changed are 3, 13, 47, 49, 148 to 156, 158, 190 to 192, 208, 238, 258, 290, 302 to 308, 310 to 318, 320, 322, 325 to 336, 349, 360 to 363, 370, 372, 380, 386, 440 and 446. Section 8, lines 448 to 459, did not change. One fragment near line 300 that the word diff flagged is a false positive, with no change of content. I read Round 3 and Round 4 of `N/nonrandom-fluct/corrections-2026-12-06.txt`.

Referee reports. I read the following reports:
- `checks/2026-12-06-nonrandom-fluct-part-1-referee.md`, called E1 below: all of it, with attention to issues 1, 2, 3, 20 and 21;
- `checks/2026-12-06-nonrandom-fluct-part-2-referee.md`, called E2 below: verdicts 3 and 4, issues 3, 4, 18 and 23, and the parts of Theorem 4 that E2 rejected;
- `checks/2026-12-06-nonrandom-fluct-delta-check.md`, with its seven minor repairs.

Background. I read the following files:
- `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`;
- `N/power-variance/REPORT.md`, called PV below. I read Lemma 4.1 and its proof on lines 186 to 215, Proposition 4.2 and the definitions of (H2) and $\mathcal M_{m,\kappa,r_0}$ on line 249, and Step 2 on line 258;
- `N/REPORT.md`, Section 1.

Not opened. Following the brief, I did not open `N/brownian-limit/` or `N/h2-only/`. So I know (BL9), (BL10), (BL13), (BL14), BL Theorems 1 and 2, the definition of $\text{(H2}_\alpha\text{)}$, and h2-only Theorems 2(3) and 3(1) only from the restatement on PV line 249 and from E2. Where a verdict depends on them, I say so.

Sources. The PDFs in `N/sources/` are not tracked at `9992d8f`: `git show` reports that they exist on disk but not in the commit. I therefore read the working-tree copies, which are dated 6 December 2026. The versions are:
- Hassler, `arXiv:2511.06166v2`, 1 June 2026, 7 pages: Main Theorem with (A1) and (A2), equation (2) and Sections 1.2 and 1.3 on p. 2, and Lemma 1 on p. 3.
- Nakajima, `arXiv:1804.09533v3`, 30 December 2019: Theorem 1.2 on p. 3, Theorem 1.8 on p. 4, Lemma 2.1 on p. 5, Proposition 2.2 on p. 6, (2.12) on p. 7, Lemma 2.8 on p. 8, and (3.1) on p. 10.
- Auffinger, Damron and Hanson, `arXiv:1511.03262v2`: Definitions 3.16 and 3.17 on p. 53, read from a rendered page image so that the over- and under-bars are visible; (3.21), Theorem 3.19 and Remark 3.20 on p. 54; Theorem 3.21 on p. 55; Section 3.5.3 on pp. 59 to 62, with Theorem 3.30 on p. 61; Theorem 3.33 and (3.31) on p. 64.
- Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1404.7786v4`, 27 November 2026: the definition of $\beta_{p_1}\in(1/2,1)$ on p. 14, and Theorem 2.10 and Remark 2.11 on p. 15.
- Alexander, `arXiv:1101.1549v3`, 18 May 2011: Theorem 1.1 and (1.1) to (1.4).
- Martin, `arXiv:math/0301055v4`, 6 April 2005: Proposition 2.1(i) on p. 4 and Theorem 2.3 on p. 5.

Computations. I checked the arithmetic of the new constants with a short script, run at low priority and stored outside the repository. I ran no simulations, and no verdict below rests on numerics.

## Verdicts

1. Theorem 1, the angular rate: accepted after the minor repairs in issues 9 and 10.
   - Theorem 1(2) still states $|z_N/|z_N|_1-\xi_*|\le C_4N^{-1/9}(\log N)^{1/3}$ with $C_4=2^{3/4}(1-t_*)C_2(2C_{\mathrm{scale}})^{1/9}+1$. This is the rate E1 issue 1 asked for, it was accepted in the delta check, and I rechecked it.
   - The new part 4, lines 148 to 156, states the faster rate $C_5N^{-7/18}(\log N)^{1/6}$ for an exact-ray vertex. Proved: I checked its proof in Step 3, lines 190 to 192, step by step.
   - Uniform bound $D(n)\le142M_0\sqrt{n\log_2(2n)}$:
     - $h_j\le f$.
     - The dyadic split at level $2^j$ with at most $2^{j+1}$ terms, the independence of the two pieces, and the bound $2\widehat\phi_{2^j}(k/2)$ on the means.
     - The exponential bound at $\lambda=\sqrt{\log 2^{j+1}/(2^{j+1}M_0^2)}$, which gives $h_{j+1}-h_j\le\sqrt2M_0\sqrt{\log2}\sqrt{(j+1)2^{-j}}$.
     - The telescoping, using $\sqrt{j+r+1}\le\sqrt{j+1}(1+r/2)$ and $\sqrt2\sum_{r\ge0}(1+r/2)2^{-r/2}=5+4\sqrt2<11$.
     - The extension from dyadic points by continuity of $g$, Martin, Theorem 2.3, p. 5.
     - The $Q=2$ Carathéodory induction with $m=2^j\in(n/8,n/4]$, remainder norm $n'\in[n/2,7n/8)$, and $j+1<\log_2(2n)$.
     - The closing inequality $11\sqrt{\log2}=9.1581<142(1-\sqrt{7/8})=9.1712$, equivalently $11\sqrt{\log2}/(1-\sqrt{7/8})=141.798<142$.
     - The base cases $n\le7$.
   - Exact-ray part, constants: $C_\Delta$, $C_1^{\mathrm{ray}}=(142M_0+C_\Delta)(\log2)^{-1/2}$, $C_3^{\mathrm{ray}}=\sqrt{112}M_0$, $C_W^{\mathrm{ray}}$, the tube count with $6(K+1)^2(2K)^{-14}\le K^{-10}$, $c_2^{\mathrm{ray}}$, $\delta_K^{\mathrm{ray}}$, $C_{\mathrm{scale}}^{\mathrm{ray}}$, the ratio $2592/31104=1/12$, $c'_5$, $c_5=c_2^{\mathrm{ray}}(c'_5)^{1/8}/12$, and $C_5$.
   - Exact-ray part, final bounds: $\log(2K)\ge\frac13\log N$; and the monotonicity thresholds $e^3$ and $e^{3/7}$ that give the second inequality in (NF13a) and the passage from $N$ to $|z_N^{\mathrm{ray}}|_1$ in (NF13b).
   - Known results: the uniform bound is the bound of PV, Lemma 4.1(1), (PV16), which has constant $104M_0$; Step 3 proves it again independently with constant $142$, and line 158 cites PV for the induction. I found no prior statement of the exact-ray bound (NF13b).
2. The comparison claims of Section 4, now Proposition 4.1: accepted after the repairs in issues 1, 5 and 6.
   - The claims E2 rejected are gone. A grep finds no "strictly weaker", "independent of those on disk" or "different kind".
   - The incomparability in part 1 is proved on abstract pairs.
     - The pair of $f_1(t)=1-(t-\frac12)^4$ with i.i.d. Rademacher increments satisfies (BL9) with $\Lambda=1$, and (BL10) with $c_1=3^{-1/2}$, because $\mathbb ES_L^4=3L^2-2L$ and Hölder's inequality applies. It fails the curvature hypothesis.
     - The pair of $f_2(t)=2\sqrt{t(1-t)}$ with $1-f_2(t)=4(t-\frac12)^2/(1+f_2(t))\in[2(t-\frac12)^2,4(t-\frac12)^2]$, so $R=1/4$ and $\Lambda=4$, and the coboundary increments $\eta_{j+1}-\eta_j$, which give $|S_L|\le2$, fails (BL10).
     - The inequality $\alpha^2/(8+23\alpha+16\alpha^2)<\alpha/(1+2\alpha)$ holds.
     - Part 1 says correctly that separation on actual last-passage laws is open.
     - Unchecked: I could not check that (BL9) and (BL10) are the only hypotheses of BL Theorem 1 that remain on abstract pairs.
   - The second direction of part 2 is proved.
     - The $Y_z$ with $\mathbb P(Y_z=\pm|z|_1^{1/3})=\frac12|z|_1^{-1/4}$ satisfy $\|Y_z\|_p=|z|_1^{1/3-1/(4p)}$ and $\operatorname{Var}Y_z=|z|_1^{5/12}$.
     - They give $\underline\chi_2=\overline\chi_2=5/24<\overline\chi_{2+\delta}$, so both hypotheses of ADH Theorem 3.19 fail. I confirmed on the p. 54 image that the hypotheses are $\chi:=\underline\chi_2=\overline\chi_{2+\delta}$ in part 1 and $\chi:=\overline\chi_2=\overline\chi_{2+\delta}$ in part 2.
     - (NF23) holds at $\chi=1/3$ with $C_{\mathrm{conc}}=1$.
   - Three defects in part 2:
     - The first direction gives no explicit fluctuation family (issue 5).
     - The exponent attributed to Theorem 3(2) is the maximum where Theorem 3(2) proves the minimum (issue 1).
     - "Along the diagonal ray" conflicts with the index set and with the cone in (NF23) (issue 6).
3. Theorem 4, parts 1 and 4(a): accepted after the repairs in issues 2, 3, 4, 7 and 8. The second clause of the scope of part 4(a) is rejected as an obstruction until it is repaired as in issue 2.
   - Part 1, first bullet, proved. (NF25) and the bound $cr^{1/4}n^{-1/8}\le c^{8/7}(2\Lambda)^{-1/7}$ at $\chi=1/2$ hold. The scope on line 336 now limits the first route to the lower estimate $\tau_n$ and says that the gain itself is not shown to be bounded, as E2 issue 4 asked.
   - The new field $\widetilde G'$ is a correct control for the second route once the index fix of issue 7 is made. I checked each property:
     - Superadditivity of $g_0=2\sqrt{xy}$ by Cauchy–Schwarz, and additivity of the noise over levels.
     - The limit shape $g_0$, by the strong law of large numbers.
     - $1/2\in\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(g_0)$ with $R=1/4$, and $C^{1,1}$ upper contact with $\Lambda=4$.
     - Hoeffding's bound $2\exp(-t^2/(2|z|_1))$ and $\operatorname{Var}=|z|_1/3$.
     - $\mathbb E S^4=n/5+n(n-1)/3\le n^2/3$, and the Hölder interpolation $\mathbb ES^2\le(\mathbb E|S|^p)^{2/(4-p)}(\mathbb ES^4)^{(2-p)/(4-p)}$, which give $\underline\chi_p=\overline\chi_p=1/2$ for every $p>0$.
     - $D\equiv0$, $X_+=X_-$ identically, and exact equality in the block inequality.
   - So no argument that uses only superadditivity, translation invariance in law, $C^{1,1}$ curvature, sub-Gaussian concentration at $\chi=1/2$ and diffusive variance can give $D>0$ or a positive gain. The scope says correctly that this does not decide the question for i.i.d. planar last-passage percolation. The heuristic bullet is labeled heuristic, and I checked that (NF26) is the exact condition for the two power conditions to have a common $\mu$.
   - Part 4(a) statement, proved, for exactly what it states. If $\text{(H2}_\alpha\text{)}$ holds with $\mathcal M_{m,\kappa,r_0}$ as defined on PV line 249 and with exponent $\alpha$, then Step 4 proves both necessary conditions without differentiability and without `arXiv:2611.33433v1`. The proof works whether $\text{(H2}_\alpha\text{)}$ is read with a limit inferior or a limit superior. Then GRS, `arXiv:1404.7786v4`, Theorem 2.10(c), p. 15, with $\beta_{p_1}\in(1/2,1)$ from p. 14, after the affine rescaling $\widetilde\omega=(\omega-a)/(b-a)$, gives $\mu(2+u)=g(1+u,1)$ for $|u|\le(2\beta_{p_1}-1)/\beta_{p_1}$. I checked the endpoint computation $(1+u)/(2+u)\in[1-\beta,\beta]$, which reduces to $(2\beta-1)^2\ge0$. Hence $\text{(H2}_\alpha\text{)}$ fails for every bounded law with $\mathbb P(\omega_0=b)\in(p_c,1)$.
   - Part 4(a) scope. The first clause is a correct but weak obstruction once it is restated precisely (issue 2). The second clause, "rules out deducing $\text{(H2}_\alpha\text{)}$ … solely from … Theorems 1 and 2 without establishing both …", is not a proved obstruction (issue 2). The Bernoulli case is already in PV, Proposition 4.2(2), without attribution (issue 3).
4. The comparison with Hassler and Nakajima: accepted after the minor repair in issue 11.
   - Lines 158, 208 and 238 now say what E1 issues 2, 3, 20 and 21 asked for:
     - Theorem 1 is compared only as "neither implies nor is implied by".
     - The novelty claim on line 158 is limited to "to the authors' knowledge … along a sequence of vertices in non-integrable planar last-passage percolation".
     - Lemma 3.1 follows Hassler, Section 1.2, equation (2), with Nakajima (2.12) and (3.1), and the Bates–Chatterjee coupling replaces Hassler's Lemma 1.
     - Lemma 3.1(2) and item 3 of Section 8, line 457, cite Hassler, Section 1.3.
     - Theorem 2 transfers Nakajima's mechanism, Lemma 2.1, Proposition 2.2 and Lemma 2.8, and is called not comparable with the first-passage rates.
   - Every locator above matches the source at the stated page, and so does ADH Theorem 3.21 on p. 55 ($\overline\gamma\ge-1/2$ for each nonzero $x$). Hassler's Main Theorem is for planar first-passage percolation, absolutely continuous laws under (A1) or (A2), and every $x\ne0$. Nakajima, Theorem 1.2, is for useful laws with $\mathbb E[\tau_e^2(\log\tau_e)_+]<\infty$, $|x_n|_1=n$ drifting to a directional flat point, and the rate $(\log\log n)^{1/d}$.
   - Nakajima, Theorem 1.8, also assumes that $F$ is non-degenerate, which line 158 omits (issue 11).
   - A limited web search found no earlier power-law lower bound on $g(z)-\mathbb EG_{0,z}$ for non-integrable planar last-passage percolation, so the hedged novelty claim stands as hedged.
5. The seven minor repairs of the delta check: accepted. All seven are applied as asked:
   - lines 13, 47 and 49;
   - p. 124 on line 238;
   - the $f_{\mathrm{st}}$ phrase on line 3;
   - "for $k\ge1$" on line 349;
   - line 380. I rechecked the arithmetic: $13/25$, $12/25$, $13/12$, $6/25$, $37/12$, and $72/925>1/16\ge4h_1$;
   - the caption of Figure 2 on line 440;
   - the three cases and "Theorem 4(4)(b)" on line 446.

   The constant $C_4$ of Theorem 3(2) is renamed $C_{\mathrm{loc}}:=\sqrt{176}M_0$ consistently in Step 3, lines 302 to 308, including in $C''_W$, so it no longer collides with the $C_4$ of Theorem 1(2).
6. No change beyond the stated scope, and no summary claiming more than the proofs: accepted after the repairs in issues 1, 4, 6, 8, 12 and 13.
   - Every changed line belongs to Round 3 or Round 4 of the corrections file. However, Round 4 cites lines 204, 234, 254 and 286, which at `9992d8f` are lines 208, 238, 258 and 290 (issue 13).
   - Line 258 now names the Borel event $\Omega_0$ explicitly, with no change of content.
   - On line 290, the description of PV, Lemma 4.1(1), as proved unconditionally without the preprint and of order $M_0\sqrt{n\log_2(2n)}$ matches PV lines 186 to 189.
   - Lines 3 and 322 match the proofs except at four points:
     - "on shape-and-increment pairs" qualifies only one of the two comparisons (issue 6);
     - "exact comparisons of their conclusion exponents" inherits the maximum/minimum error (issue 1);
     - "$\text{(H2}_\alpha\text{)}$ for $\alpha>1/5$ remain open" includes values of $\alpha$ for which the report's own bound refutes $\text{(H2}_\alpha\text{)}$ (issue 4);
     - "2D spatial independence" is not a defined property (issue 8).
7. Result 12 as a whole: accepted after the listed repairs.
   - Every claim accepted in the delta check still stands at `9992d8f`. Theorem 1(1) to (3), Lemma 2.1, Lemma 2.2, Theorem 2, Lemma 3.1 and Theorem 3 changed only in attribution text, in the explicit $\Omega_0$, and in the renaming to $C_{\mathrm{loc}}$, and none of these changes alters a statement or a proof step.
   - The new claims, Theorem 1(4), Proposition 4.1, the field in Theorem 4(1) and the rewritten Theorem 4(4)(a), are proved, apart from the scope clause in issue 2. No issue is fatal. The two major issues concern a misstated exponent in a comparison and an unproved scope clause; both are repaired by rewording, and neither affects a proof of a theorem.

## Issues

1. Major, lines 314 and 318. Proposition 4.1(2) says that Theorem 3(2) gives its bound "at the smaller exponent $\max(\frac{1-2\chi}{7},\frac{1}{15})<\chi$". Theorem 3(2), lines 285 and 286, proves the exponent $\frac{1-2\chi}{7}$ for $\chi\in(4/15,1/2)$, and the exponent $\frac{1}{15}$ with the factor $(\log n)^{-2/15}$ for $\chi\in(0,4/15]$. Since $\frac{1-2\chi}{7}<\frac{1}{15}$ if and only if $\chi>4/15$, this is $\min(\frac{1-2\chi}{7},\frac1{15})$, not the maximum. For $\chi\in(1/9,4/15)$ the stated exponent $\frac{1-2\chi}{7}$ exceeds the proved $\frac1{15}$, and for $\chi\in(4/15,1/2)$ the stated $\frac1{15}$ exceeds the proved $\frac{1-2\chi}{7}$. The inequality "$<\chi$" remains true. Also, "when both apply" has no meaning for results about different models. Repair:
   - On line 314, replace "Comparing conclusions at any $\chi\in(1/9,1/2)$ when both apply," by "Comparing the exponents of the two conclusions, which bound different quantities in different models, at any $\chi\in(1/9,1/2)$,".
   - On line 314, replace "at the smaller exponent $\max(\frac{1-2\chi}{7},\frac{1}{15})<\chi$" by "at the exponent $\frac{1-2\chi}{7}$ if $\chi\in(4/15,1/2)$ and at the exponent $\frac1{15}$, with the factor $(\log n)^{-2/15}$, if $\chi\in(1/9,4/15]$, that is at $\min(\frac{1-2\chi}{7},\frac1{15})<\chi$".
   - On line 318, replace the last sentence by "Finally, for $\chi\in(1/9,1/2)$ we have $\frac{1-2\chi}{7}<\chi$ because $1<9\chi$, so $\min(\frac{1-2\chi}{7},\frac1{15})<\chi$. $\square$"
2. Major, line 362. The scope of Theorem 4(4)(a) claims more than the proof gives, in two places.
   - "In particular any proof that does not use $\mathbb P(\omega_0=b)<p_c$" is imprecise. What is proved is that $\text{(H2}_\alpha\text{)}$ fails for every nondegenerate bounded law with $\mathbb P(\omega_0=b)>p_c$. So every proof whose hypotheses hold for one such law is ruled out. A proof could exclude these laws through another hypothesis, such as absolute continuity.
   - The clause "and it rules out deducing $\text{(H2}_\alpha\text{)}$ for $\alpha>0$ solely from drifting-direction or logarithmic bounds such as Theorems 1 and 2 without establishing both …" is not a proved obstruction. Both conditions are consequences of $\text{(H2}_\alpha\text{)}$, so the clause only restates part 4(a). Nothing shows that the conclusions of Theorems 1 and 2 can hold while $\text{(H2}_\alpha\text{)}$ fails: Theorems 1 and 2 assume $\mathbb P(\omega_0=b)<p_c$, and the only proved failure is for $\mathbb P(\omega_0=b)>p_c$. This is the point of E2 issue 18, "Part 4(a) blocks no route".
   - "Both hold for $\mathrm{Exp}(1)$ at $\alpha=1/3$" concerns an unbounded law, so it says nothing about the bounded laws of part 4(a). I could not check it, because `N/h2-only/` is outside my reading list.

   Repair: replace the first two sentences of the scope on line 362 by: "This rules out every proof of $\text{(H2}_\alpha\text{)}$ at $(1/2,1/2)$ whose hypotheses hold for some nondegenerate bounded law with $\mathbb P(\omega_0=b)>p_c$; in particular, a proof that uses only boundedness, nondegeneracy and the i.i.d. structure cannot succeed. Because $\text{(H2}_\alpha\text{)}$ implies both necessary conditions, any proof of $\text{(H2}_\alpha\text{)}$ must establish lower quadratic curvature at $(1/2,1/2)$ and a diagonal lower bound of order $m^\alpha$ along a subsequence; Theorems 1 and 2 establish neither, and this is not an obstruction to any route that uses them." Replace "both hold for $\mathrm{Exp}(1)$ at $\alpha=1/3$ by `../h2-only/REPORT.md`, Theorem 3(1)" by "for the unbounded law $\mathrm{Exp}(1)$ both hold at $\alpha=1/3$ by `../h2-only/REPORT.md`, Theorem 3(1), which says nothing about bounded laws".
3. Minor, lines 361 and 370. That $\text{(H2)}$ fails at the diagonal for $\mathrm{Ber}(p)$ with $p\in(p_c,1)$ is already proved in PV, Proposition 4.2(2), with the argument on PV line 258, for the exponent $1/3$. That argument evaluates $\mathcal M_{m,\kappa,r_0}$ at $k_m=m+\lfloor um\rfloor$, and the same evaluation gives failure for every $\alpha>0$. Line 370 cites PV, Theorem 4(1), but not PV, Proposition 4.2(2). Repair: on line 370, after "Theorem 2.10(c), p. 15.", add "The failure of $\text{(H2}_\alpha\text{)}$ for $\mathrm{Ber}(p)$ with $p\in(p_c,1)$ extends `../power-variance/REPORT.md`, Proposition 4.2(2), from exponent $1/3$ to every $\alpha>0$; what is new is the statement for every nondegenerate bounded law with $\mathbb P(\omega_0=b)>p_c$, by affine rescaling."
4. Minor, lines 3 and 362. By the bound $D(n)\le142M_0\sqrt{n\log_2(2n)}$ of Theorem 1(4), $\text{(H2}_\alpha\text{)}$ fails for every nondegenerate bounded law whenever $\alpha>1/2$.
   - Evaluating $\mathcal M_{m,\kappa,r_0}$ at $k=m$ gives $\mathbb E[\mathcal M_{m,\kappa,r_0}]\ge\mathbb E[G_{(0,0),(m,m-1)}]-g(m,m)$.
   - Here $\mathbb E[G_{(0,0),(m,m-1)}]-g(m,m)\ge-D(m,m-1)-C(F)$, where $C(F)$ accounts for the endpoint convention and for $g(m,m)-g(m,m-1)\le f(1/2)+\frac12L$. The constant $L$ is a Lipschitz constant of the concave function $f$ on $[1/4,3/4]$.
   - So $m^{-\alpha}\mathbb E[\mathcal M_{m,\kappa,r_0}]\to0$ when $\alpha>1/2$, which contradicts $\le-c_0$ along a subsequence.

   As a result, "hypothesis $\text{(H2}_\alpha\text{)}$ for $\alpha>1/5$ remain open" on line 3 overstates what is open. Repair: on line 3, replace "for $\alpha>1/5$" by "for $\alpha\in(1/5,1/2]$". On line 362, add after "neither necessary condition is refuted for $\alpha\le1/3$": ", while for every nondegenerate bounded law and every $\alpha>1/2$ the diagonal condition fails by the bound $D(n)\le142M_0\sqrt{n\log_2(2n)}$ of Theorem 1(4)". Include the three-line argument above in Step 4. If `../h2-only/REPORT.md` restricts $\alpha$ to a smaller range, state that range instead.
5. Minor, line 318. The first direction of Proposition 4.1(2), "the pair $(f_1,(Y_z))$ with … i.i.d. or $\chi=1/3$ fluctuations having $\underline\chi_2=\overline\chi_{2+\delta}=1/3$", gives no fluctuation family, so this direction is asserted, not proved. Repair: replace that sentence by "Pair $f_1$ with independent $Y_z:=|z|_1^{1/3}\varepsilon_z$, $|z|_1\ge2$, where the $\varepsilon_z$ are i.i.d. Rademacher. Then $\|Y_z\|_p=|z|_1^{1/3}$ for every $p>0$, so $\underline\chi_p=\overline\chi_p=1/3$ for every $p>0$, and $|Y_z|\le M_0|z|_1$ once $|z|_1\ge M_0^{-3/2}$. Hence the hypotheses of `arXiv:1511.03262v2`, Theorem 3.19(1) and 3.19(2), hold for every $\delta>0$, which assume no curvature of $f$, while $1/2\notin\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(f_1)$, so Theorem 3(2) does not apply."
6. Minor, lines 314 and 3. Line 314 speaks of "centered fluctuations $Y_z$ along the diagonal ray", but indexes them by $z\in\mathbb Z_{>0}^2$. (NF23) is required on the cone $|z_1/|z|_1-t_*|\le\eta_1$ (line 284), while ADH's exponents are read along $z=n(1,1)$. On line 3, "on shape-and-increment pairs" qualifies only the first comparison of Proposition 4.1. Repair:
   - On line 314, replace "centered fluctuations $Y_z$ along the diagonal ray with" by "centered fluctuations $Y_z$ indexed by $z\in\mathbb Z_{>0}^2$, with ADH's exponents read along $z=n(1,1)$, and with".
   - On line 3, replace "on shape-and-increment pairs and of Theorem 3(2) and" by "and of Theorem 3(2) and", and replace "together with exact comparisons of their conclusion exponents" by "both on abstract pairs of a profile and a fluctuation family rather than on last-passage laws, together with comparisons of their conclusion exponents".
7. Minor, lines 330 and 372. The field is defined by $\widetilde G'_{u,v}:=g_0(v-u)+\sum_{m=|u|_1}^{|v|_1-1}\eta_m$ "for $u\le v$ in $\mathbb Z^2$". For vertices with a negative coordinate, $|u|_1$ is not the level, and superadditivity fails. Take $u=(-1,0)$, $w=(0,0)$ and $v=(1,0)$. Then $\widetilde G'_{u,v}=g_0(2,0)=0$, with an empty noise sum, while $\widetilde G'_{u,w}+\widetilde G'_{w,v}=\eta_0$, which is positive with probability $1/2$. Translation invariance in law fails as well. Repair: on lines 330 and 372, replace $\sum_{m=|u|_1}^{|v|_1-1}$ by $\sum_{m=u_1+u_2}^{v_1+v_2-1}$. Every property listed on line 330 then holds as stated, and every computation in Step 1 is unchanged, since it uses only vertices in $\mathbb Z_{\ge0}^2$.
8. Minor, lines 322 and 336. "Without 2D spatial independence" and "without genuinely two-dimensional spatial independence of the noise" are not defined properties (`writing-style.md`: standard terminology only). Repair: on both lines, replace the phrase by "using only these properties, and not that the field is the last-passage time of i.i.d. vertex weights". On line 336, replace "Because $\widetilde G'$ lacks two-dimensional spatial independence" by "Because $\widetilde G'$ is not a last-passage time of i.i.d. vertex weights".
9. Minor, line 156. The sentence "the angular distance in (NF13a) decays strictly faster than $|z_N^{\mathrm{ray}}|_1^{-1/4}(\log|z_N^{\mathrm{ray}}|_1)^{1/4}$ for both the scale-$K$ and scale-$N$ vertices" has two faults. What is proved is a bound on the angular distance. The statement of part 4 names only $z_N^{\mathrm{ray}}$. Repair: replace it by "the bound in (NF13a) on the angular distance decays strictly faster than $|z_N^{\mathrm{ray}}|_1^{-1/4}(\log|z_N^{\mathrm{ray}}|_1)^{1/4}$, whether $z_N^{\mathrm{ray}}$ is the scale-$K$ vertex $d_K^{\mathrm{ray}}$ or one of the scale-$N$ vertices".
10. Minor, line 192. "Repeating Step 1" with the ray parameters uses the containment inequality of Step 1, with $\delta_K$ and $W_K$ replaced by $\delta_K^{\mathrm{ray}}$ and $W_K^{\mathrm{ray}}$. That inequality is not stated for the ray parameters. It holds for all large $K$, because $K\delta_K^{\mathrm{ray}}=O(K^{1/8})$. Repair: after "repeating Step 1 with $|d_K^{\mathrm{ray}}|_1=K$", add one sentence that states this inequality with the ray parameters and the threshold on $K$ beyond which it holds.
11. Minor, line 158. Nakajima, Theorem 1.8, p. 4, assumes that $F$ is non-degenerate as well as $\mathbb E\tau_e<\infty$. Repair: replace "under $\mathbb E\tau_e<\infty$" by "for non-degenerate $F$ with $\mathbb E\tau_e<\infty$".
12. Minor, lines 3, 268 and 288. Line 3 says "with the repairs to Lemma 4.1 now applied", and lines 268 and 288 say "with the minor repairs to Lemma 4.1(1) now applied". Repair: on line 3, write "with the minor repairs to Lemma 4.1(1) now applied".
13. Minor, `N/nonrandom-fluct/corrections-2026-12-06.txt`, Round 4. The scope cites NF lines 204, 234, 254 and 286, which at `9992d8f` are lines 208, 238, 258 and 290. Repair: correct the four line numbers in the corrections file. NF itself needs no change.

## What remains open or unchecked

- Unchecked because the folders are outside my reading list: the full hypothesis lists of BL Theorems 1 and 2, the definitions of (BL9), (BL10) and (BL14), and the definition and range of $\alpha$ in $\text{(H2}_\alpha\text{)}$, together with h2-only Theorems 2(3) and 3(1).
  - Verdicts 2 and 3 use the restatement of $\mathcal M_{m,\kappa,r_0}$ and (H2) on PV line 249 and E2's description.
  - Step 4 of Theorem 4 is correct for $\text{(H2}_\alpha\text{)}$ read with either a limit inferior or a limit superior.
  - If (BL10) or (BL9) differs from E2's description, part 1 of Proposition 4.1 must be checked again.
- Unchecked against the commit: the PDFs in `N/sources/` are not in commit `9992d8f`, so I checked the locators against the working-tree copies listed above.
- Not re-derived: parts of NF that did not change. I spot-checked only the $C_{\mathrm{loc}}$ renaming and the attribution text. They were accepted by E1, E2 and the delta check.
- Literature search: I searched the web for earlier power-law lower bounds on $g(z)-\mathbb EG_{0,z}$ in non-integrable last-passage percolation. The search was limited. It surfaced Bates and Chatterjee, `arXiv:1810.03656`; Hassler, `arXiv:2511.06166`; Damron, Hanson, Houdré and Xu, `arXiv:1810.08270`; Ganguly and Hegde, `arXiv:2007.03594`; and Basu, Ganguly, Hegde and Krishnapur, `arXiv:2006.11448`. The last of these names bounding the non-random fluctuation of general last-passage models as an important problem. None of these gives such a bound unconditionally, and the conditional bounds of Ganguly and Hegde assume one-point tail estimates at scale $n^{1/3}$. I did not read these papers beyond the search results.
- Open after the fixes, as NF states:
  - a fixed-direction power-law lower bound on $g(n\xi)-\mathbb EG_{0,n\xi}$ for a bounded law with $\mathbb P(\omega_0=b)<p_c$;
  - whether the gain $\frac12\mathbb E|X_+-X_-|$ is bounded at $\chi=1/2$ for i.i.d. planar last-passage percolation;
  - subdiffusive concentration $\chi<1/2$ for a bounded non-integrable law;
  - $\text{(H2}_\alpha\text{)}$ for $\alpha\in(1/5,1/2]$, subject to issue 4;
  - separating the hypothesis sets of Proposition 4.1 on actual last-passage laws.

Referee report complete.
