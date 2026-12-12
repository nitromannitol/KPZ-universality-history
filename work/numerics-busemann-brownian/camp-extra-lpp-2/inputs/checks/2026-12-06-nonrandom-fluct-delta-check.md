# Delta check of `N/nonrandom-fluct/REPORT.md` after the reports of E1 and E2

Here `N` is `work/numerics-busemann-brownian/neon-open-questions`, NF is `N/nonrandom-fluct/REPORT.md`, PV is `N/power-variance/REPORT.md`, BL is `N/brownian-limit/REPORT.md` and H2 is `N/h2-only/REPORT.md`. Line numbers refer to NF at commit `9f5fb8a` unless I say otherwise.

## What I checked

I read NF at commit `9f5fb8a`, 438 lines, against issues 1 to 25 of `checks/2026-12-06-nonrandom-fluct-part-1-referee.md`, by E1, and issues 1 to 27 of `checks/2026-12-06-nonrandom-fluct-part-2-referee.md`, by E2. The diff `3171ac5..9f5fb8a` of NF changes lines only within these ranges of the new numbering: line 3, lines 13 to 19, line 30, lines 47 to 69, lines 89 to 91, line 114, lines 130 to 150, lines 178 to 198, lines 209 to 213, line 228, lines 246 to 248, lines 256 to 302, lines 304 to 369 and lines 433 to 438. I read every changed line in full, and I read in full the new proofs of Theorem 3, the new statement and proof of Theorem 4, and Section 8. Lines 371 to 432, Sections 6 and 7, are unchanged; two sentences there no longer match Theorem 4, see remaining issues 5 and 6.

Background used as given: `N/REPORT.md`, Section 1.1, and BL, Sections 1, 2 and 4, in particular (BL2), (BL13) and (BL14). From PV, at the same commit, I used Theorem 3, Lemma 4.1, (PV2), (PV19) and Theorem 4(3), which part B of this brief accepts in `checks/2026-12-06-power-variance-delta-check-2.md`. From H2 I used the definition of $\text{(H2}_\alpha\text{)}$ in Theorem 2(3), H2 line 163.

Sources, all from `N/sources/`, checked at each new or changed locator: Bates and Chatterjee, `arXiv:1810.03656v5`, pp. 2 to 7, 15 to 19; Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, pp. 13, 49 to 55, 80 to 81 and 123 to 124; Hassler, `arXiv:2511.06166v2`, pp. 1 to 2; Nakajima, `arXiv:1804.09533v3`, pp. 3 to 10; Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00860v3`, version of 27 November 2026, pp. 1, 6, 8 to 9, 14 to 15, 20 to 21; the same authors, `arXiv:1510.00859v2`, pp. 10 and 15; Martin, `arXiv:math/0301055v4`, pp. 4 to 5. The diff of `N/sources.md` from `3171ac5` adds locators in the rows for the two Georgiou, Rassoul-Agha and Seppäläinen papers, for Auffinger, Damron and Hanson, and for Seppäläinen and Shen; NF cites none of these new locators, so they do not bear on this check. I ran no computations.

The locators that check out are: Bates and Chatterjee, Lemma 2.2, p. 2, Lemma 2.4, p. 3, Lemma 2.5, p. 4, Theorem 3.6, p. 7, Lemma 4.5, p. 17, and Section 4.3, Part 1, p. 19; Auffinger, Damron and Hanson, Theorem 2.12, p. 13, Section 3.4.2 with (3.18), pp. 49 to 50, Theorem 3.19, (3.21) and Remark 3.20, all p. 54, with the discussion of the $\gamma\ge\chi$ mechanism starting on p. 53, and Remark 4.12, p. 81; Hassler, Main Theorem, equation (2), Sections 1.2 and 1.3, all p. 2; Nakajima, Theorem 1.2, p. 3, Theorem 1.8, p. 4, Lemma 2.1, p. 5, Proposition 2.2, p. 6, (2.12), p. 7, Lemma 2.8, p. 8, and (3.1), p. 10; `arXiv:1510.00860v3`, Section 2.3, p. 6, Theorem 2.3, p. 9, Theorem 3.3(iv)(a) with (3.5), p. 15, conditions (4.10) and (4.11), p. 20, and Theorem 4.6, p. 21, with the version note on p. 1; `arXiv:1510.00859v2`, Theorem 3.1(i), p. 10, and Lemma 4.1 with (4.4), p. 15; Martin, Proposition 2.1(i), p. 4, Proposition 2.2 under (2.4) and (2.5), pp. 4 to 5, and Theorem 2.3, p. 5. Three locators are wrong: see remaining issues 2 and 3.

## Repairs

E1's issues.

1. Major, angular rate in Theorem 1(2), lines 3, 139 and 178. Made as asked. The statement now gives a vertex $z_N$ with $c_4N^{4/9}(\log N)^{-1/3}\le|z_N|_1\le N$ whose direction is within $C_4N^{-1/9}(\log N)^{1/3}$ of $\xi_*$, and says that the direction is not fixed. I checked the proof on line 178 in full. With $c_4=\frac12(2C_{\mathrm{scale}})^{-4/9}$ one has $K^{-1/4}(\log(2K))^{1/4}\le c_4^{-1/4}N^{-1/9}(\log N)^{1/3}$ for large $N$; the shift error is $\delta_K=o(N^{-1/9})$; converting the difference of first coordinates into the Euclidean distance of directions costs the factor $\sqrt2$; this gives $C_4=2^{3/4}(1-t_*)C_2(2C_{\mathrm{scale}})^{1/9}+1$. The final "which implies" uses that $x\mapsto x^{-1/9}(\log x)^{1/3}$ decreases for $x>e^3$, which holds. The constants $c'_3=2^{-1/8}(2C_{\mathrm{scale}})^{-1/18}$ and $c_3=c_2c'_3/6$ are now written out and correct.

2. Major, comparison on line 150. Made as asked. The claim that Theorem 1 is stronger than every first-passage bound is gone. Line 150 now names the known mechanisms and says that the result is not comparable with Auffinger, Damron and Hanson, Theorem 3.21, Nakajima, Theorems 1.2 and 1.8, and Hassler, Main Theorem. The locator "Theorem 3.19, pp. 53 to 54" is correct for "the mechanism": the statement is on p. 54 and the discussion that leads to it starts on p. 53.

3. Major, comparison on line 228. Made as asked. The rate comparison with Nakajima and Hassler is gone, and the mechanism of parts 1 and 2 is attributed to Nakajima, Lemma 2.1, Proposition 2.2 and Lemma 2.8, which I checked are the flat-point waypoint argument with an extreme-weight region at one waypoint.

4. Major, Theorem 2(3) without the preprint, lines 3, 213, 431 and 436 of the old file. Made, partly in a different but correct way. The header on line 213 and the verdict on line 3 now label part 3 conditional on $\underline\xi,\xi,\overline\xi\in\mathcal D$, a hypothesis not known at any direction under $\mathbb P(\omega_0=b)<p_c$ without the preprint. Line 438 carries E1's replacement word for word. The phrase "unconditional fixed-direction divergence" of old line 431 is gone, because the whole sentence was replaced by the text of E2's issue 25, which no longer makes the claim. Line 222 needed no change, since its hypothesis already states the condition.

5. Minor, evaluation on lines 3 and 150. Made: "narrow the gap sharply" and "strictly stronger" are gone, and nothing evaluative replaces them.

6. Minor, the coined name on line 13. Made: line 13 now uses "direction of curvature" with the attribution to Newman and Piza through Bates and Chatterjee and through Auffinger, Damron and Hanson, Remark 4.12, p. 81, and defines $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(h)$ for every finite concave $h$. The page given for Bates and Chatterjee, Definition 3.5, is wrong; see remaining issue 2.

7. Minor, touching-ball attribution on lines 47 and 49. Made as asked, but the page "p. 7" that E1's repair text gave is wrong: the touching-ball sentence is on p. 6. See remaining issue 2.

8. Minor, endpoints on line 53. Made word for word; the added sentence on the one-sided derivatives is correct.

9. Minor, lines 19 and 188. Made: both hypotheses now include $\operatorname{ess\,sup}\omega_0=M_0$.

10. Minor, line 47. Made: both tails of (NF1) are attributed to Boucheron, Lugosi and Massart, Theorem 1, marked "not checked directly", and Step 2 keeps its own proof from (3.18).

11. Minor, independence on line 69. Made: the argument now uses disjoint sets of weights and is correct.

12. Minor, lines 25 and 67. Made by E1's first option. Line 67 now proves $0\le\mu_2-m_0\le M_0+|a_*|$ from $f(t_*)\le M_0$ and $m_0\ge0$, and defines $A_0$ with $M_0+|a_*|$ in place of $\mu_2-m_0$, so the dependence list on line 25, which is unchanged, is now correct. The argument that $\Delta^*(k,K)>(\mu_2-m_0)K$ for $k\ge A_0K$ only needs an upper bound for $\mu_2-m_0$ inside $A_0$, so the larger $A_0$ still works.

13. Minor, undefined constants on lines 89, 148, 178 and 188. Made: $K'_0$, $c'_5$, $c'_3$ and $c_3$ are defined; the Bates and Chatterjee constants are now in the statement of Lemma 2.1(4) on line 30, which I checked against Lemmas 2.4 and 2.5, pp. 3 to 4, Lemma 4.5, p. 17, and Section 4.3, Part 1, p. 19; Lemma 3.1 uses its own $\widetilde\alpha_F:=\min(1/(16C_{\mathrm{BC}}),1/2)$, consistently on lines 188 to 211.

14. Minor, line 130. Made word for word: the sentence proving $C_0>0$ is added and correct.

15. Minor, attribution of Lemma 2.1(3) and 2.1(4) on lines 47 and 91. Made: Bates and Chatterjee, Theorem 3.6, p. 7, its proof in Section 4.2 and the directed-percolation input of Section 4.3 are cited. Section 4.2 runs from p. 15 to p. 17, not "pp. 15 to 16"; see remaining issue 2.

16. Minor, Lemma 2.2 on line 114. Made: attributed to the standard Vitali weak type $(1,1)$ inequality, with Rudin, Theorem 7.4, marked "not checked directly".

17. Minor, Theorem 1(4) on line 182. Made, and checked in full. The supergradient coordinates are bounded by $\Lambda_1$; $C_{\mathrm{ray}}=M_0+3\Lambda_1+8\sqrt{2\log2}\,M_0$ follows the arithmetic of PV Lemma 4.1(1) on an interior cone; $\Delta^*(d_K^{\mathrm{ray}})\le C_\Delta=f'_+(t_*-\tau_*)-a_*$; $C_D^{\mathrm{ray}}=(C_{\mathrm{ray}}+C_\Delta)(\log2)^{-1/3}$; the tube has at most $3C_W^{\mathrm{ray}}K^{11/6}(\log(2K))^{1/6}$ vertices; and $c_2^{\mathrm{ray}}=\alpha_F\rho_F(1-e^{-\delta_F})/(256\sqrt{3C_W^{\mathrm{ray}}})$ is what Step 4 of Lemma 2.1, line 95 to 99, gives for this tube, since $c_2=c'_2/64$ there and the factor $2\rho_*+1$ of $|U_K|$ is absent from the ray tube count. The tilt term $c_2^{\mathrm{ray}}/16$, the outer terms $c_2^{\mathrm{ray}}/12$ from $2592/31104=1/12$, and $c'_5$, $c_5$ and $C_5$ check.

18. Minor, line 246 and line 13. Made: Step 3 of Theorem 2 now defines $L_0$ with $A_1=t_*/2$ and $B_1=(1+t_*)/2$, the false middle inequality is gone, the comparison of exponents $1/18<1/16$ is correct, and averaging $\frac12m\delta_0$ gives (NF18) with $1/36$.

19. Minor, locator on lines 228 and 248. Made: `arXiv:1510.00859v2`, Lemma 4.1 and (4.4), now p. 15 in both places, which is correct.

20. Minor, line 228. Made together with issue 3.

21. Minor, Hassler attribution on lines 198 and 436. Made: line 198 says that Lemma 3.1 follows Hassler, Section 1.2, with Nakajima (2.12) and Hassler (2), and line 436 cites Hassler, Section 1.3, p. 2. Both locators are correct.

22. Minor, extended space in Step 4 of Theorem 2, line 248. Made as asked: the projection sentence via `arXiv:1510.00860v3`, Theorem 2.3, p. 9, is added, and Theorem 4.6, p. 21, is used "as corrected in version 3 of 27 November 2026", which matches the version note on p. 1. The constant tie-breaker satisfies the shift condition (4.10) trivially and (4.11) by the sentence after it on p. 20.

23. Minor, line 228. Made as asked, but Remark 5.24 is on p. 124, not on p. 123 as E1's repair text said; see remaining issue 3.

24. Minor, line 186. Made word for word.

25. Minor, line 3. Made: the verdict paragraph states the condition and that it is not known without the preprint.

E2's issues.

1. Major, Theorem 3(1)(a) rests on PV results, lines 3, 258, 278 and 280. Made by the second route E2 offered: the PV results are now accepted. NF uses PV Theorem 3(2), PV Theorem 3(3) and PV Lemma 4.1. Part B of this brief accepts all three after the repairs of the earlier PV delta check, which are now in place, including the repair that removed the preprint from Lemma 4.1(1). I checked that NF uses each as stated there. Step 1 on line 280 derives differentiability at $t_*$ from the upper contact hypothesis, so $t_*$ lies in the set (PV2) of PV; it derives (U3) with $r_0=\min(\eta_0,\rho_*/2)<\rho_*$ from $|t-t_*|=|k-\rho_*m|/((k+m)(1+\rho_*))$ and $k+m\ge m$; and it uses Lemma 4.1(1) with its interior-cone constant $(11+6/\tau)M_0$, which is the constant PV now states in (PV16), in place of the false $14M_0$. PV Theorem 3(3) gives (U2) for every $\beta<\frac{\alpha}{2+3\alpha}$, and PV Theorem 3(2) then gives $\mathbb E|S_N|\ge\frac3{128}c_\delta N^{\delta/2}$ for every $\delta<\frac\beta{2+2\beta}$; as $\beta\uparrow\frac\alpha{2+3\alpha}$ the bound $\frac\beta{4+4\beta}$ on $\gamma_B=\delta/2$ increases to $\frac{\alpha}{8+16\alpha}$, which is the range line 280 claims.

2. Minor, lines 260 and 270. Made: the hypothesis uses $a_*\in[f'_+(t_*),f'_-(t_*)]$, and Step 1 proves $f'_-(t_*)\le a_*\le f'_+(t_*)$ by dividing by $s-t_*$, so $f$ is differentiable at $t_*$ with $f'(t_*)=a_*$.

3. Major, comparison claims on lines 3, 256 and 278. Made as asked: line 3 uses "proved conditional on the hypotheses stated in each part", line 256 drops the comparison and reads "with zero reliance", and line 278 carries E2's replacement with the attributions of issue 23 added.

4. Major, Theorem 4(1). Made as asked, word for word in the first bullet. Part 1 is now "Remark on the proof of Theorem 3(2)", line 305; the second bullet is labelled heuristic with the block inequality proved; the display is called the last-passage analogue of (3.21), p. 54; Remark 3.20, p. 54, is the control; the scope on line 316 says what the remark does not rule out; line 304 labels Theorem 4 part by part. Nothing in NF still calls part 1 an obstruction: line 3 and the title of Section 5 call it a remark, and no line mentions "Obstruction 1". I checked the proved part. The first condition is $r\ge(2/c)^4n^\chi$, the second is $r^{7/4}\le\frac{c}{2\Lambda}n^{1-\chi/4}$, and at $\chi=\frac12$ the second gives $r\le(\frac c{2\Lambda})^{4/7}n^{1/2}$ and hence $cr^{1/4}n^{-1/8}\le c^{8/7}(2\Lambda)^{-1/7}$. The block inequality follows from superadditivity over disjoint blocks, since $G'$ omits the endpoint, and from $\mathbb EG'_{0,Mu}\le g(Mu)=Mg(u)$. The window condition (NF26) is the exact condition for $(\chi_{\mathrm{up}}-\chi_{\mathrm{low}})/(\frac12-\chi_{\mathrm{up}})<2\chi_{\mathrm{low}}$ with $\chi_{\mathrm{up}}<\frac12$.

5. Minor, line 264. Made word for word, with "would hold there ... if $f$ were the shape function".

6. Minor, line 280. Made: the passage to (U3) is written, and $c_\beta:=\frac3{16}c'_B(c_L/2)^{\gamma_B}$ is given. I checked it: $c_L=(c'_B/(16\Lambda))^{1/(1+\alpha-\gamma_B)}$ gives $2\Lambda m^{-\alpha}L_m^{1+\alpha}\le\frac18c'_BL_m^{\gamma_B}$, so the net in (BL13) is at least $\frac12c'_BL_m^{\gamma_B}-\frac18c'_BL_m^{\gamma_B}=\frac38c'_BL_m^{\gamma_B}$; with $L_m\ge\frac12c_Lm^{\alpha/(1+\alpha-\gamma_B)}$ and the adjustment by $\mu_2+1$ of BL, Step 2 of Theorem 1, this leaves $\frac3{16}c'_B(c_L/2)^{\gamma_B}m^\beta$ once that quantity is at least $\mu_2+1$.

7. Minor, part 1(b), lines 265 to 269 and 282. Made: $C'_\Lambda=3^{1+\alpha}\Lambda C_W^{1+\alpha}$, $C'_{\mathrm{scale}}=(8C'_\Lambda/c_2)^{1/\alpha}$, $c'_6$ and $c_6$ are defined, and the statement says that no directional rate is claimed. I checked the arithmetic: the four outer costs sum to at most $\frac{c_2}4K^{1/8}(\log(2K))^{-1/8}$ exactly when $N_0\ge C'_{\mathrm{scale}}K^{\frac{5+6\alpha}{8\alpha}}(\log(2K))^{\frac{3+2\alpha}{8\alpha}}$; the choice of $K$ in terms of $N$ satisfies this because $\log(2K)\le\log N$; the five weights sum to $3$, so some vertex has $D\ge\frac{c_2}6K^{1/8}(\log(2K))^{-1/8}$; and the exponents of $\log N$ add up to $-\frac{1+\alpha}{5+6\alpha}$.

8. Minor, line 296. Made: $\alpha^{(4)}_F$, $c'_0$, $C'_W$, $C''_W$, $c_0$ and $c''_0$ are defined. The value $c'_0=\alpha^{(4)}_F\rho_F(1-e^{-\delta_F})/(2\sqrt6)$ agrees with $\varepsilon=\alpha^{(4)}_F/\sqrt{|V|}$, $|V|\le6r_nW$ and $2r_n-1\ge r_n$. The constant $C_4$ that enters $C''_W$ is not defined in Theorem 3; see remaining issue 7.

9. Minor, line 284. Made: $(4r_n+1)/n\le\min(\eta_0,\eta_1,\frac12)$.

10. Minor, $c_r$ and $c_7$, lines 274 to 276 and 297 to 298. Made. I checked $c_r=(3c_0/(1280\Lambda))^{4/7}$ and $c''_r=(3c''_0/(1280\Lambda))^{8/15}$ against $5\Lambda r_n^2/n\le\frac3{256}\tau_n$ in the two cases, and $c_7=\min(C_{\mathrm{conc}},\frac3{256}c_0(c_r/2)^{1/4},\frac3{256}c''_0(c''_r/2)^{1/8})$, including the exponent $-\frac1{120}-\frac18=-\frac2{15}$ of $\log n$ in the second case.

11. Major, the envelope of Obstruction 2, lines 318 to 327 and 353 to 355. Made as asked, and checked in full. Subadditivity holds by concatenating decompositions. $D_{\mathrm{res}}(n+1)\le D_{\mathrm{res}}(n)+2$ because $c'(1)=2$. The function $c'$ is $1$-Lipschitz, as a minimum of $1$-Lipschitz functions, $2x^{1/3}$ having derivative at most $\frac23$ on $[1,\infty)$; so lowering one part $m_{i_0}\ge2$ by one costs at most $1$, and if all parts equal $1$ then dropping one lowers the cost by $2$; this gives $D_{\mathrm{res}}(n)\le D_{\mathrm{res}}(n+1)+1$. The floor $c'(m)\ge1+\log m$ holds: $2x^{1/3}-1-\log x$ has its minimum $2-\log(27/8)>0.78$ at $x=27/8$, and $\log(m/N_r)\le m-N_r$ for $m>N_r$; and $m\mapsto1+\log m$ is subadditive because $a+b\le2ab<e\,ab$ for $a,b\ge1$. The equality $D_{\mathrm{res}}(N_r)=1+\log N_r$ follows. Off the windows: a part with $c'(m)<2m^{1/3}$ has $|m-N_r|<2m^{1/3}$, hence $m>N_r-2N_r^{1/3}$, and $m<N_r+3N_r^{1/3}<2N_r$ because $t\mapsto t-2(N_r+t)^{1/3}$ increases and is positive at $3N_r^{1/3}$; for $n$ in the gap $[N_{s-1}^{3/2},N_s-2N_s^{1/3})$ every such part has witness $r\le s-1$ and size below $2n^{2/3}$, and the two cases $S_{\mathrm{non}}\ge n/2$ and $S_{\mathrm{non}}<n/2$ each give more than $\frac14n^{1/3}$; below $N_1-2N_1^{1/3}$ one has $D_{\mathrm{res}}(n)=2n^{1/3}$. For (NF28): $N\ge N_2$ excludes $W_1$; if $N\in W_s$ then $s\ge2$, $(N_s/2)^{1/5}=2^{-1/5}N_{s-1}^2>N_{s-1}^{3/2}$ and $N^{1/2}<N_s^{3/4}<N_s-2N_s^{1/3}$, so $K$ lies in a gap. I also checked E2's proof that the non-random fluctuations along a ray have bounded increments, which motivates the repair. For $x_1\ge2$, the geodesics from $0$ to $x$ and from $e_1$ to $x-e_1$ meet, because the difference of their first coordinates on each anti-diagonal is at least $0$ at level $1$, at most $0$ at level $|x|_1-1$, and changes by at most $1$ per step; exchanging tails gives $G_{0,x}+G_{e_1,x-e_1}\le G_{0,x-e_1}+G_{e_1,x}$, so the horizontal mean increments $a_k$ are nonincreasing in $k$, and $0\le a_k\le\frac1k\sum_{j\le k}a_j\le(g(k,m)+M_0)/k$. With the same bound for vertical increments, $|D((n+1)u)-D(nu)|$ is bounded by a constant depending on $u$ and $M_0$. NF itself does not claim this property; it lists bounded increments among the inputs that the envelope satisfies, which is correct.

12. Minor, line 269. Made: the comparison with $\frac1{18}$ now names the additional hypothesis $f\in C^{1,\alpha}(I)$, and $\frac\alpha{5+6\alpha}>\frac1{18}$ exactly when $\alpha>\frac5{12}$.

13. Minor, lines 321 and 326 of the old file. Made word for word in the scope on line 327.

14. Major, the staircase called a limit shape, lines 3, 13, 17 and 329 to 337. Made. Line 329 says that $f_{\mathrm{st}}$ is the concave function of PV Theorem 4(3) and that no law is known to have it as its shape function; line 17 speaks of a concave function; line 13 defines $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(h)$ for every finite concave $h$; (NF29) and (NF30) are deterministic statements about $\mu_1$, $\mu_2$ and the shape deficit of $f_{\mathrm{st}}$; and the Busemann transfer is a conditional remark on line 337. The hypothesis of (NF30) reads $L|\mu_1(t_*)-\mu_1(t_1)|+\Delta_m(t_1,L)<\frac12cL^\gamma$ rather than E2's $2L|\cdots|$; this is the condition that a positive transferred net in (BL13) gives, since the transfer lowers $\mathbb E|S_L(t_1)|$ by at most $2L|\mu_1(t_*)-\mu_1(t_1)|$ and so lowers $\frac12\mathbb E|S_L(t_1)|$ by at most $L|\mu_1(t_*)-\mu_1(t_1)|$; it is weaker than E2's condition, and the proof covers it. The remark cites `arXiv:1510.00860v3`, Theorem 3.3(iv)(a), (3.5), p. 15, which is the monotonicity of the cocycles, and the triangle inequality gives the transfer bound. One phrase on line 3 still speaks of Busemann transfer on $f_{\mathrm{st}}$ without the condition; see remaining issue 4.

15. Major, both directions of shift in the proof of (NF30), lines 357 to 363. Made, with a different case split that I checked in full: the cases are $h\ge4h_1$, $h<2\delta$, and $2\delta\le h<4h_1$ with the two subcases $t_1<t_*$ and $t_1>t_*$. The subcase $t_1<t_*$ uses $(t_1,t_1+u]\supset(t_*,t_*+h/4]$ for $u\ge\frac34h$ and the right-side mass bound at scale $h/4<h_1$. The subcase $t_1>t_*$ follows E2's argument with $j=j_0+2$, $h_j=4^{-3\cdot2^{j_0}}h_{j_0}\le4^{-6}h$, $\nu(R_j)=2^{r/2}2^{-(j_0+3)}$, and in the alternative $\delta\ge h_j/2$ the bound $\log_2(1/\delta)\le r+2+16\cdot2^{j_0-1}\le r+18+16\log_2(1/h)$, which with $\log_2(10m)\le\log_2(4m)+1.33$ and $\log_2(4m)\ge3$ gives $L^{1-\gamma}<c_1^{-1}(r+66)\log_2(4m)$. Every constant in the three cases checks, with one exception at $r=1$ in the step that sends $L>m$ to the first case; see remaining issue 1.

16. Minor, line 357 of the old file. Made, partly differently but correctly. $h:=\frac{k_*+L}{k_*+L+m}-t_1$ is defined, and $(k_*+L+m)h=(1-t_1)(L-\theta)$ checks; $c_1=2^{r/2}/(8c)$; the sentence for $|t_1-t_*|\ge h_2$ is added, with $\nu((t_*,t_*+h_2])\ge\nu(R_3)=2^{r/2}/16$ and $\nu([t_*-h_2,t_*))\ge\nu(L_2)=2^{r/2}/8$. The window is $h\in[\frac L{20m},\frac Lm]$ instead of E2's $[\frac L{8m},\frac Lm]$, because the proof allows $t_1<\frac35$ rather than $t_1\le\frac12$; with $m\le k_*+L+m\le4m$ this is correct.

17. Minor, scope on line 338. Made word for word, and the clause about Theorem 1 is gone.

18. Major, Theorem 4(4)(a), lines 341 and 365. Made as asked, with the short proof written out; I checked it in full and it uses no preprint. Evaluating (BL14) at $k=m$ gives $\mathbb E[\mathcal M_{m,\kappa,r_0}]\ge\mathbb E[G_{(0,0),(m,m-1)}]-g(m,m)$, since $\mu(k+m)=g(m,m)$ at $k=m$, so the $\liminf$ hypothesis of $\text{(H2}_\alpha\text{)}$ gives the $\limsup$ conclusion. For fixed $u$, $k_m$ satisfies $|k_m-m|\le r_0m$, and after dividing (BL14) by $m$ the lower bound $\liminf_mm^{-1}\mathbb E[G_{(0,0),(k_m,m-1)}]\ge g(1+u,1)$ follows from monotonicity of $G$ in the endpoint for weights shifted to $[0,M_0]$, from Martin, Proposition 2.1(i), p. 4, applied to $(\lfloor(m-1)q\rfloor,m-1)$, and from continuity of $g$, Martin, Theorem 2.3, p. 5; the shift does not change $\mathcal M_{m,\kappa,r_0}$ or $\mu(2+u)-g(1+u,1)$. Along the subsequence with $\mathbb E[\mathcal M_{m,\kappa,r_0}]\le0$, which exists because the $\liminf$ is negative, this gives $\mu(2+u)-g(1+u,1)\ge\kappa u^2$. The attribution on line 349 now cites (PV19) of PV Theorem 4(1), and part 4(a) is a remark, not an obstruction.

19. Major, "integrable" in part 4(b), lines 3, 300, 340, 342 and 347. Made as asked: the comparison laws are now "laws with unbounded upper tail satisfying Martin's condition (2.5)", the examples are images under $x\mapsto sx+c$ with $s>0$, and "exact gap" is now "the gap". No line of NF still calls these laws integrable. Each example has $\mathbb P(E>b)>0$, hence $\mathbb E[(E-b)_+]>0$, and satisfies (2.4) and (2.5) of Martin.

20. Minor, scope of 4(b), lines 3 and 347. Made word for word.

21. Minor, line 365. Made: Martin, Propositions 2.1(i) and 2.2, are cited for the limit and for finiteness of $g_E$ under (2.4) and (2.5). I checked the rest of the proof of 4(b): the quantile coupling gives $\eta_v-\omega_v\ge(\eta_v-b)_+$ because $\omega_v\le b$; raising $U_v$ with the other variables fixed keeps $v$ on the leftmost geodesic once it is there, so the indicator is nondecreasing in $U_v$; the one-variable association inequality, applied conditionally, and the count $|z|_1$ of vertices of the path other than $z$ give the first inequality of (NF31); and $\mathbb E[(E-b)_+]=\lambda^{-1}e^{-\lambda b}$ for $E\sim\mathrm{Exp}(\lambda)$ and $b\ge0$.

22. Minor, lines 278 and 311. Made as asked: "p. 54" on line 278, and "last-passage analogue" of (3.21) on line 311.

23. Minor, attributions on lines 278 and 349. Made as asked. The attributions to Nakajima (3.1), p. 10, Hassler (2) and Section 1.3, p. 2, Bates and Chatterjee, Lemmas 2.2 and 4.5, Auffinger, Damron and Hanson, p. 54 with Remark 3.20, and their Theorem 2.12, p. 13, all check.

24. Minor, line 3. Made differently but correctly. The verdict paragraph says that Theorem 3 gives a bound "at one of two vertices at level $n$", that it is conditional on the hypotheses in each part, that part 1(a) uses PV Theorem 3(2), 3(3) and Lemma 4.1, now accepted, and it describes Theorem 4 as one remark, two obstructions and two remarks.

25. Minor, line 433. Made word for word, and item 1 on line 434 adds "using PV Theorem 3 and Lemma 4.1".

26. Minor, line 438. Made word for word.

27. Minor, lines 13 and 258. Made with E1's issue 6: no line of NF uses the coined name any more.

Lines outside the repairs. Every changed line belongs to one of the issues above; the two new lines in Section 5 come from issues 4 and 14. No repaired statement claims more than its proof gives. The only statement that became stronger than the repair asked for is (NF30), whose hypothesis is weaker than E2's form, and its proof covers that hypothesis.

## Verdicts

E1's claims.

1. Lemma 2.1. Accepted. The three wrong Bates and Chatterjee page numbers in remaining issue 2 affect only attributions.

2. Lemma 2.2. Accepted.

3. Theorem 1(1). Accepted.

4. Theorem 1(2). Accepted. The angular rate is now stated as proved.

5. Theorem 1(3). Accepted.

6. Theorem 1(4). Accepted.

7. Lemma 3.1. Accepted.

8. Theorem 2(1). Accepted.

9. Theorem 2(2). Accepted.

10. Theorem 2(3). Accepted as a statement conditional on $\underline\xi,\xi,\overline\xi\in\mathcal D$ without the preprint, and unconditional at every interior direction with `arXiv:2611.33433v1`, as now labelled.

11. Novelty. Accepted, with the locator repairs in remaining issues 2 and 3.

12. The verdict paragraph and Sections 7 and 8. Accepted, with the minor repairs in remaining issues 4, 5 and 6.

E2's claims.

1. Theorem 3(1). Accepted. The PV results it uses are accepted in part B and are used as stated there.

2. Theorem 3(2). Accepted, with the naming repair in remaining issue 7.

3. The comparison claims of Section 4. Accepted: the unproved comparisons are gone, and what remains is attribution.

4. Theorem 4(1). Accepted as a remark: its first bullet is proved, its second bullet is correctly labelled heuristic, and nothing calls it an obstruction.

5. Theorem 4(2). Accepted. The Lipschitz envelope has every property the statement lists.

6. Theorem 4(3). Accepted after the minor repair in remaining issue 1; nothing in the statement or the proof treats $f_{\mathrm{st}}$ as the shape function of a law, and the proof of (NF30) now covers both directions of shift.

7. Theorem 4(4). Accepted. Part (a) is a remark with a complete proof that uses no preprint; part (b) is proved, and its scope claims only what is proved.

8. Novelty. Accepted, with the locator repair in remaining issue 3.

9. The verdict paragraph, Section 7 and Section 8. Accepted, with the minor repairs in remaining issues 4, 5 and 6.

## Remaining issues

1. Minor. Line 359, proof of (NF30). The sentence "Moreover, if $L>m$ then $k_*+L+m\le\frac72L$ gives $h\ge\frac2{35}>4h_1$" is false at $r=1$: there $h_1=2^{-2}\cdot4^{-2}=\frac1{64}$, so $4h_1=\frac1{16}>\frac2{35}$. For $r=1$, $L>m$ and $h\in[\frac2{35},\frac1{16})$ the proof enters the second or third case, which both assume $L\le m$. The conclusion holds with sharper constants, because $t_1<\frac12+2^{-10}$. Repair: replace "Because $L\ge 2$ and $t_1<t_*+h_2\le\frac{1}{2}+2^{-10}<\frac{3}{5}$, we have $(k_*+L+m)h\ge\frac{1}{5}L$. Moreover, if $L>m$ then $k_*+L+m\le\frac{7}{2}L$ gives $h\ge\frac{2}{35}>4h_1$, while if $L\le m$ then $m\le k_*+L+m\le 4m$" by "Because $L\ge 2$ and $t_1<t_*+h_2\le\frac{1}{2}+2^{-10}<\frac{13}{25}$, we have $1-t_1>\frac{12}{25}$, $\rho_1<\frac{13}{12}$ and $(k_*+L+m)h>\frac{6}{25}L\ge\frac{1}{5}L$. Moreover, if $L>m$ then $k_*+L+m<\frac{37}{12}L$ gives $h>\frac{72}{925}>\frac{1}{16}\ge 4h_1$, while if $L\le m$ then $m\le k_*+L+m<\frac{37}{12}m\le 4m$". Also, on line 329, write "$\ell_k=4^{-2^k}$ for $k\ge1$" in place of "$\ell_k=4^{-2^k}$", since PV Theorem 4(3) sets $\ell_0=1$; the proof uses only $k\ge1$.

2. Minor. Lines 13, 47 and 49, Bates and Chatterjee locators. Definition 3.5 and the touching-ball sentence, "take a large ball S containing B, and then translate S until it first intersects $\partial B$", are on p. 6 of `arXiv:1810.03656v5`, not p. 7; PV, in the sentence after (PV2), gives p. 6 correctly. Section 4.2 runs from p. 15 to p. 17. Repair: on line 13 replace "Definition 3.5, p. 7" by "Definition 3.5, p. 6"; on lines 47 and 49 replace "touching-ball argument recalled in Bates and Chatterjee, `arXiv:1810.03656v5`, p. 7" and "touching-ball argument, recalled in Bates and Chatterjee, `arXiv:1810.03656v5`, p. 7" by the same text with "p. 6"; on line 47 replace "Section 4.2, pp. 15 to 16" by "Section 4.2, pp. 15 to 17". Keep "Theorem 3.6, p. 7", which is correct.

3. Minor. Line 228. Remark 5.24 of `arXiv:1511.03262v2` is on p. 124; p. 123 ends with Corollary 5.21. Repair: replace "Remark 5.24, p. 123" by "Remark 5.24, p. 124".

4. Minor. Line 3. The phrase "a computation on the super-thin Cantor staircase $f_{\mathrm{st}}$ of `../power-variance/REPORT.md` showing why Busemann monotonicity transfer collapses to sub-polynomial rates at alternating-code directions" speaks of a Busemann transfer on $f_{\mathrm{st}}$ as if a law had $f_{\mathrm{st}}$ as its shape function, which the brief excludes and which Theorem 4(3) now states only as a conditional remark. Repair: replace that phrase by "a deterministic computation on the concave function $f_{\mathrm{st}}$ of `../power-variance/REPORT.md`, Theorem 4(3), which no law is known to have as its shape function, showing that if a law had shape function $f_{\mathrm{st}}$, then transferring a Busemann $L^1$ lower bound from an alternating-code direction by monotonicity and then applying (BL13) would give a positive net only at scales $L$ at most polylogarithmic in $m$".

5. Minor. Line 419, caption of Figure 2. The caption says that panel (a) shows "the exact dynamic-programming subadditive envelope $D_{\mathrm{res}}(n)$ of Obstruction 2 dropping to $1+\log n$ at $N_1=64$ and $N_2=4096$ while staying above $\frac12n^{1/3}$". The repaired (NF27) has $N_r=16^{10^r}$, so $N_1=2^{40}$, uses the Lipschitz cost $c'$, and has the bound $\frac14n^{1/3}$; the figure therefore shows a different function from the one now defined. I did not open the figure or its code. Repair: either recompute panel (a) for a small-scale version of (NF27), state its parameters in the caption, and say that it is an illustration, or change the caption to "Panel (a) displays a small-scale subadditive envelope with resonances at $64$ and $4096$, built with the cost function of the earlier version of Obstruction 2; it illustrates the mechanism and is not (NF27)."

6. Minor. Line 425, Section 7. "both cases $h<2\delta$ and $h\ge 2\delta$ in Obstruction 3" no longer matches the proof, which has three cases and treats both signs of $t_1-t_*$, and "Obstruction 4(b)" names what is now a remark. Repair: replace "both cases $h<2\delta$ and $h\ge 2\delta$ in Obstruction 3" by "the three cases $h\ge4h_1$, $h<2\delta$ and $2\delta\le h<4h_1$ of the proof of (NF30), for both signs of $t_1-t_*$", and replace "in Obstruction 4(b)" by "in Theorem 4(4)(b)".

7. Minor. Lines 292 and 294 to 298, Step 3 of the proof of Theorem 3. The constant $C_4$ is never defined in Theorem 3; its value $C_4=\sqrt{176}\,M_0$ can be read off only from the exponent $176M_0^2$ on line 296; and the name $C_4$ already denotes the constant of Theorem 1, defined on line 178. The repair of E2's issue 8 makes it enter $C''_W:=2\sqrt{2RC_4}$. This predates the repairs. Repair: on line 292, at the first use, write "with $C_{\mathrm{loc}}:=\sqrt{176}\,M_0$", and replace $C_4$ by $C_{\mathrm{loc}}$ throughout Step 3 of the proof of Theorem 3, including in $C''_W$.

There are no fatal or major issues.

## What remains open or unchecked

I did not re-referee lines that the diff from `3171ac5` leaves unchanged; their acceptance rests on E1 and E2. I did not open the figures, data or code, so the content of Figure 2 is unchecked; remaining issue 5 rests on the caption alone.

Boucheron, Lugosi and Massart (2009) and Rudin, Real and Complex Analysis, are not in `N/sources/`, and I did not read them; NF marks both as not checked directly, and no proof depends on them.

On line 248, "the probability-one event on the extended space projects to a Borel event $\Omega_0\subset\Omega$" is loose, because a projection of a Borel set need not be Borel. The proof does not need the projection: under $\underline\xi,\xi,\overline\xi\in\mathcal D$ the cocycle geodesics are measurable functions of $\omega$ through the Busemann limits of Theorem 2.3, p. 9, so $\Omega_0$ can be defined directly on $\Omega$ as the event where the two properties hold, and it has probability one because it contains the image of the extended event. I do not count this as an issue.

The remark in Theorem 4(3) and the scope on line 338 are conditional on a law having shape function $f_{\mathrm{st}}$ near $t_*$. Whether any law has such a shape function is open, as line 338 says.

Without `arXiv:2611.33433v1`, Theorem 2(3) applies only at directions with $\underline\xi,\xi,\overline\xi\in\mathcal D$, and none is known under $\mathbb P(\omega_0=b)<p_c$. With the preprint, version 1 of 24 November 2026, which has not been refereed here, it applies at every interior direction.

Referee report complete.
