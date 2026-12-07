# Delta check of result 17: `work/numerics-busemann-brownian/neon-open-questions/testbeds-refereed/REPORT.md` after the repairs for referees J1 and J2

Write `N` for `work/numerics-busemann-brownian/neon-open-questions` and "the report" for `N/testbeds-refereed/REPORT.md`. Line numbers refer to the report at commit `8ff66d4` unless another commit or file is named.

## What was checked

Commit `8ff66d4`. Every repository file was read with `git show 8ff66d4:<path>`. The previous version is the report at `9992d8f`.

- Repository rules: `AGENTS.md`, `writing-style.md`, `RULED-OUT.md` (RO-1 to RO-16).
- The report, lines 1 to 367, in full. The diff `9992d8f..8ff66d4` changes lines 3, 19, 36, 44, 48, 50, 51, 121, 123, 125, 127, 132, 153, 155, 157, 159, 164, 166, 204, 231, 271, 273, 279, 281, 296, 301, 303, 329, 331, 338, 351, 355, 357, 359, 363 and 367. It adds lines 65 and 66, a paragraph and a blank line after the table of Section 2, and line 151, a table row. Every changed line was compared word by word with its old version.
- The corrections file `N/testbeds-refereed/corrections-2026-12-06.txt`, Rounds 1 and 2.
- Referee reports J1, `checks/2026-12-06-testbeds-refereed-part-1-referee.md`, and J2, `checks/2026-12-06-testbeds-refereed-part-2-referee.md`. The brief places both at `9992d8f`, but neither file exists in that commit. J1 was added in `a4065f7` and J2 in `3045178`, and neither changed afterwards, so both were read at `8ff66d4`. Their line numbers refer to the report at `9992d8f`.
- Background, at `8ff66d4`:
  - `N/REPORT.md` (`R16`): Theorem 1.1 (lines 11 to 14), the paragraph on Busemann existence (line 18), Proposition 1.2 with its proof (lines 50 to 55).
  - `N/nonrandom-fluct/REPORT.md` (`R20`): Section 1 (line 13), Step 2 of Theorem 2 (line 244), Theorem 3(2) (lines 280 to 286), Proposition 4.1 with its proof (lines 312 to 318), Theorem 4(3) and (4) (lines 349 to 372).
  - `N/perturbed-exp/REPORT.md` (`R30`): (PE5) (lines 43 to 45), Lemma 2.1 (lines 158 to 175).
  - `N/h2-only/REPORT.md` (`R18`): Theorem 2(3) (lines 163 to 170), Theorem 3(3) (lines 236 to 242), Step 4 of Theorem 4 (lines 378 to 390).
  - `R16` and `R20` changed between `9992d8f` and `8ff66d4`. The changes do not affect the passages the report cites; Proposition 4.1(2) of `R20` now gives its two separating examples explicitly (line 318), and the report's qualification of it was checked against that version.
- Sources in `N/sources/`, read from the working tree because the directory is not tracked. The version is the arXiv stamp in the file, or the entry of `N/sources.md` where the file carries no stamp.
  - Martin, `arXiv:math/0301055v4` (6 Apr 2005): Proposition 2.1, p. 4; Proposition 2.2 with (2.4) and (2.5), Theorem 2.3, Theorem 2.4 with (2.6) to (2.8), p. 5.
  - Auffinger, Damron, Hanson, `arXiv:1511.03262v2` (file stamp 23 Sep 2016): Definition 2.8, p. 12; Examples 2.9 to 2.11 and Theorem 2.12, p. 13.
  - Janjigian, Rassoul-Agha, Seppäläinen, `arXiv:1908.09040v3` (3 Sep 2021): (2.10), p. 8; Theorem A.1, its hypotheses and items (a) to (l), pp. 49 to 50; Remark A.2.
  - Georgiou, Rassoul-Agha, Seppäläinen, `arXiv:1510.00859v2` (24 Jul 2016 per `N/sources.md`): Section 4, Lemma 4.1 with (4.2) to (4.4).
  - Janjigian, Rassoul-Agha, Seppäläinen, `arXiv:2611.33433v1` (24 Nov 2026 per `N/sources.md`): Assumptions (A1) to (A3) and Theorem 2.1.
- Not opened: `arXiv:1810.03580v2`, `arXiv:1510.00860v3`, `arXiv:1404.7786v4`, `arXiv:1810.03656v5`, `arXiv:2104.08210v4`. No new or changed locator of the report points into them.
- One web search on differentiability of the shape function in planar last-passage percolation with general weights. It found only `arXiv:2611.33433` as a general differentiability result; the abstract of `arXiv:1510.00859` says that differentiability could not be checked for general weights.
- No numerics were run.

## Verdicts

### Claim 1: J1's issues 1 to 12

1. Issue 1, major. Repaired as asked, on lines 3, 19, 36, 50, 338 and 367. I checked the new labels in full.
   - Lemma 1.1, line 19: parts 1 to 4 unconditional; the first clause of part 5 proved for every fixed $\xi$ with $\underline\xi,\xi,\overline\xi\in\mathcal D$, using only published sources, with the warning that it may be vacuous; the full-simplex clause rests on the preprint. Line 36 repeats this for part 5.
   - Theorem 1, line 50: the same structure, with part 3 unconditional for all three testbeds. Part 3 concerns no direction, so its label is right.
   - Line 3: the same wording for Theorem 1 and for Theorem 3(3).
   - Line 338: the published-only scope carries the warning, and "complete replacement" is now attached only to the clause that rests on the preprint.
   - Line 367: J1's fourth open problem, verbatim.

   The warning itself is correct. Proved, J1's example: a concave symmetric $f_1$ that satisfies (2.8) and has no $\xi$ with $\underline\xi,\xi,\overline\xi\in\mathcal D$ shows that the deterministic inputs do not exclude the empty set. My search found no published differentiability result for these laws.
2. Issue 2. Repaired as asked, on lines 3 and 48. `R16`, line 18, records the same two scopes.
3. Issue 3. Repaired as asked, on line 51. The constant $\frac{1}{64}c_1^2=\frac14c_1^2c_2$ with $c_2=1/16$ matches `R16`, Theorem 1.1(2).
4. Issue 4. Repaired as asked, on lines 65 and 355. I compared the text with `R16`, lines 53 and 55. The first half of that proof derives $M=\min(h_1,h_2)<\infty$ from recovery, a potential bounded below, forward measurability and independence. It uses neither $B(0,e_i)\in L^2(\mathbb P)$ nor $h\cdot\xi=g(\xi)$; $L^2$ is used only for $\mathbb E\omega_0^-<\infty$ in the second half. The table cell on line 63 still says "proved in 5 lines below" (issue 3 below).
5. Issue 5. Repaired as asked, on lines 36, 44 and 127. The cited locator is correct: `arXiv:math/0301055v4`, Theorem 2.4, (2.8), p. 5, reads $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$ under (2.6) and (2.7), and these hold for all three testbeds. The deduction is correct. Symmetry and homogeneity give $f(t)=(1-t)g(1,t/(1-t))=m_0+2\sigma_0\sqrt t+o(\sqrt t)$, so $f'_+(0)=+\infty$, and concavity then excludes a nondegenerate linear segment containing $0$. The statement is known: Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2`, Section 4, Lemma 4.1 and (4.4), derive it from the same theorem of Martin, under their standing lower bound.
6. Issue 6. Repaired as asked, on lines 121 to 125 and 351. I re-derived the final display. Using $2mT\,\mathbb P(\mathcal E_k)\ge 2mT-2m|T|e^{-2\sqrt{R_{\mathrm c}}}$, $|T|\le|f(1/2)|+\delta_0$, $e^{-2\sqrt{R_{\mathrm c}}}\le e^{-\sqrt{R_{\mathrm c}}}$ and $\sigma_0\sqrt{2m}\le 2m\sigma_0$ for $m\ge 1$, then subtracting $2mf(1/2)+5L_0$, gives the bound on line 125. The bound $\mathbb P(\mathcal E_k^c)\le e^{-2\sqrt R}$ and the meaning of $R$ as the corridor count agree with `R20`, line 244. No unrenamed corridor $R$ remains.
7. Issue 7. Repaired as asked, on line 157. `R20`, lines 285 and 286, set $r_n=\lfloor c_rn^{(4-\chi)/7}\rfloor$ for $\chi\in(4/15,1/2)$ and $r_n=\lfloor c''_rn^{8/15}(\log n)^{-1/15}\rfloor$ for $\chi\in(0,4/15]$. Both exponents exceed $1/2$, so $r_n\ge cn^{1/2}(\log n)^{-1/15}$ for large $n$, and then $\sqrt{r_n\log n}\ge c'n^{1/4}(\log n)^{7/15}$, which exceeds a multiple of $\log n$.
8. Issue 8. Repaired as asked, on lines 3, 132, 153, 159 and 357. `R20`, line 363, quantifies over laws $F$ supported on $[a,b]$; its first conclusion is "$E\le_{\mathrm{st}}F$ is impossible". The counterexample is correct. Proved: for every testbed law $F$, the law $E$ of $\omega_0-1$ has finite mean and $E\le_{\mathrm{st}}F$ pointwise. It satisfies (2.5) of `arXiv:math/0301055v4`, p. 5, with $d=2$, because $\int_0^\infty\mathbb P(\omega_0>s+1)^{1/2}ds\le\int_0^\infty\mathbb P(\omega_0>s)^{1/2}ds<\infty$. It also has $\mathbb E[(E-b)_+]>0$ for every finite $b$.
9. Issue 9. Repaired as asked, on lines 132, 151 and 159.
   - Removing a constraint enlarges the comparison class, so both separating examples of `R20`, line 318, stay in it.
   - I re-derived the transfer. If $B^{t_1}(x,x+e_1)-B^{t_*}(x,x+e_1)$ has constant sign for every $x$, then $\mathbb E|S_L(t_1)-S_L(t_*)|\le 2L|\mu_1(t_1)-\mu_1(t_*)|$, which gives the stated inequality.
   - The monotonicity of Lemma 1.1(5) is stated only for pairs of directions with $\underline\xi,\xi,\overline\xi\in\mathcal D$, and the repaired text does not say that $t_1$ must be such a direction (issue 2 below).
10. Issue 10. Repaired as asked, on line 3.
11. Issue 11. Repaired as asked, on lines 155 and 351. (PE5) of `R30`, line 45, is the curvature condition with the derivative $f'(t_*)$. $C^{1,\alpha}$ upper contact with concavity gives $f'_+(t_*)=f'_-(t_*)=a_*$, so a point of $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(F)$ with upper contact lies in $\mathcal E_{\mathrm{curv}}(F)$. `R20`, line 13, states this coincidence on $\mathcal D$.
12. Issue 12. Repaired as asked, on line 359. J1's wording, which the author copied, files Theorem 3(3) at the diagonal under "conditional on $(1/2,1/2)\in\mathcal D$". That condition is not enough for Theorem 3(3) (issue 1 below).

### Claim 2: J2's issues 1 to 12

1. Issue 1, major. Repaired as asked, on lines 3, 231, 279 and 359. The label of Theorem 6 now excepts the clause carrying over (HO11) to (HO13). The proof, line 279, says that this clause invokes part 2. `R18`, lines 236 to 242, confirm the split: the characterization (HO18a) involves only passage times and the shape and needs no Busemann function, while the second bullet lists (HO11) to (HO13). Under (H2), (BL17) makes the diagonal exposed, so "conditional on $(1/2,1/2)\in\mathcal D$" is the right published-only condition for this clause. Line 3 is now consistent with Theorem 6.
2. Issue 2, major. Repaired as asked, on lines 166 and 204, and in line 3. Theorem 5(1) carries the vacuity warning for Testbeds 1B and 2. Lemma 4.1 is labeled conditional on $(1/2,1/2)\in\mathcal D$ and $\underline\xi=\xi=\overline\xi$ using only published sources, and holds outright under the preprint. Under the preprint, $\underline\xi,\overline\xi\in\operatorname{ri}U=\mathcal D$ by Martin's (2.8), which is all Lemma 1.1(5) needs. Lemma 4.1 uses no exposedness beyond the hypotheses of part 3. The sentence "Without the preprint, $(1/2,1/2)\in\mathcal D$ is not known for any of Testbeds 1A, 1B and 2" agrees with the wedge example on line 164 and with my search.
3. Issue 3. Repaired as asked, on lines 3 and 164.
4. Issue 4. Repaired as asked, on line 166.
5. Issue 5. Repaired as asked, on line 166. I re-checked that the general clause uses only (PE2), (TR1) to (TR3) and its own hypothesis on $\Delta_m$: on the window, $G-\mu(k+m)+\frac{\kappa}{m}(k-m)^2\le G-\mathbb EG+\delta_m$.
6. Issue 6. Repaired as asked, on line 329. I re-derived the count. A path avoiding $v$ meets $N_7(v)$ in at most three vertices, one per level $|x|_1-|v|_1\in\{-1,0,1\}$. With one of them in $\{z_{\mathrm{in}}^{(r)},z_{\mathrm{out}}^{(r)}\}$ the increment is at most $(H_0+1+K_0)+2\cdot 2K_0=14K_0+3$; with none it is at most $6K_0$. Both are below $2H_0-4K_0=14K_0+4$.
7. Issue 7. Repaired as asked, on lines 301 and 331. From $m\ge C_{\mathrm{obs}}(E)(\mu_E-\mu_F)^{-3/2}$ we get $m^{2/3}\ge 2^{-1/3}sC_{\mathrm{low}}/(\mu_E-\mu_F)>sC_{\mathrm{low}}/(2(\mu_E-\mu_F))$, hence $2(\mu_E-\mu_F)m>sC_{\mathrm{low}}m^{1/3}$. Here $C_{\mathrm{obs}}(E)$ depends only on $s$ and the universal constant $C_{\mathrm{low}}$. The locator `../h2-only/REPORT.md`, Step 4 of Theorem 4, is correct: `R18`, line 390, inside Step 4, gives universal $m_{\mathrm{low}}\ge 16$ and $C_{\mathrm{low}}$.
8. Issue 8. Repaired as asked, on line 303. The locator is correct. `arXiv:1511.03262v2`, Theorem 2.12, p. 13, states for $d=2$ and $F(0)<p_c$ that if $F$ is strictly more variable than $\widetilde F$ then $\mu(e_1)<\widetilde\mu(e_1)$, attributed to van den Berg and Kesten and to Marchand. Example 2.9 on the same page covers stochastic domination.
9. Issue 9. Repaired as asked, on line 271. `R18`, line 163, defines $\text{(H2}_\alpha\text{)}$ by $\liminf_m m^{-\alpha}\mathbb E[\mathcal M_{m,\kappa,r_0}]\le -c_0$. Along a witnessing sequence $\mathbb E[\mathcal M_{m_r,\kappa,r_0}]\le -\frac12c_0m_r^\alpha\le 0$, and (TR4) holds along every subsequence, so the derivation of (BL17) on line 194 goes through. The added clause "with $\mu_*$ in place of $\mu$ in $c_4$ and $c'_4$" sits in the second bullet, where $c'_4$ was already defined with $\mu_*$ at `9992d8f`; it is redundant there but not wrong.
10. Issue 10. Repaired as asked. Lines 271, 273 and 279 contain no $\varepsilon$; line 363 uses $\vartheta$ in $\lambda_q(\vartheta)$, and its remaining $\varepsilon$ are the perturbation size.
11. Issue 11. Repaired as asked, on line 296. The statement is correct for independent $V_v$.
12. Issue 12. Repaired as asked, on lines 3, 164, 281, 357 and 363. "seven-vertex resampling" still appears on lines 319 and 363, as a description of the proof step rather than the name of a theorem. I do not count it as a coined term.

### Claim 3: every other changed line

Accepted. Every changed or added line lies in the scope the corrections file states. Round 1 gives line numbers of `9992d8f`: its 63, 119 to 123, 125, 130, 149, 150, 152, 154, 156, 335, 348, 352, 354, 356 and 364 are lines 65, 121 to 125, 127, 132, 151, 153, 155, 157, 159, 338, 351, 355, 357, 359 and 367 at `8ff66d4`. Round 2 gives line numbers of `8ff66d4`. Neither round says which version it uses (issue 4 below).

I found no change outside the two rounds. Line 44 changes only the citation of issue 5; a word diff shows a large block there, but that is an artifact of the bracket in $[-r_0,r_0]$. The new table row on line 151 and the new paragraph on line 65 are correct, as checked under J1's issues 4 and 9. All new and changed locators were checked against the sources:
- Martin (2.5) and Theorem 2.4 with (2.8);
- `arXiv:1511.03262v2`, Theorem 2.12, p. 13;
- `arXiv:1908.09040v3` together with `arXiv:1810.03580v2` for Theorem 3(3) on line 3, which matches line 105 and Remark A.2;
- `../perturbed-exp/REPORT.md`, (PE5); `../nonrandom-fluct/REPORT.md`, Section 1 and Step 2 of Theorem 2; `../REPORT.md`, Proposition 1.2(3); `../h2-only/REPORT.md`, Step 4 of Theorem 4.

Novelty of the new arguments. Each new proof step in this round is elementary: the boundary slopes, the sign of $T$, the bound on $r_n$, the class enlargement, the constant-sign transfer, the counterexample $\omega_0-1$, the vertex count, the threshold $C_{\mathrm{obs}}$, and the witnessing-sequence step. The boundary-slope statement is known; locator under J1's issue 5. The $L^1$ transfer inequality is the one `R20`, line 357, attributes to `arXiv:1510.00860v3`, Theorem 3.3(iv)(a), (3.5). The report claims no novelty for these steps.

### Claim 4: result 17 as a whole

Accepted after the minor repairs in issues 1 to 4 below. Every claim J1 and J2 accepted stands at `8ff66d4` with its repairs. No fatal or major issue remains.

Labels "proved unconditionally" checked:
- Lemma 1.1(1) to (4).
- Lemma 3.1, Theorem 2, and Theorem 3(1) and (2). These concern $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(F)$, which Lemma 3.1(1) proves nonempty from Martin's (2.8) alone, or Alexandrov directions, which have full measure.
- Theorem 1(3), Theorem 4(3), the general clause of Theorem 5(2)(a), Theorem 6(3) apart from (HO11) to (HO13), Theorem 6(4), (TR14), (TR15) and Theorem 7(2). None concerns a set of directions.

So no statement labeled "proved unconditionally" is about a set of directions not known to be nonempty without the preprint. Every published-only statement about directions with $\underline\xi,\xi,\overline\xi\in\mathcal D$ now carries the vacuity warning.

Reliance on `arXiv:2611.33433v1`, Theorem 2.1, all of it declared:
- Lemma 1.1(5), full-simplex clause; Theorem 1 at every $\xi\in\operatorname{ri}U$; `R16` coverage of Testbed 1A at every $\xi$ (lines 3, 48).
- Theorem 3(3) at every $\xi\in\operatorname{ri}U$, including the diagonal (lines 3, 105, 119, 127, 359).
- `R17` coverage of Testbed 1A at every $\xi$ (lines 3, 164); Theorem 5(1) at every $\xi$; Theorem 5(2)(b) and Theorem 5(3) at the diagonal.
- Lemma 4.1; Theorem 6(1) and (2); the consequence (HO11) to (HO13) in Theorem 6(3).
- (TR16) in Theorem 7(1).
- Section 5, items 1 and 9, and the fourth open problem in Section 7.

`arXiv:2611.33433v1` is a version 1 preprint posted on 24 November 2026. Every statement above holds without it only in the published-only scope stated next to it, which may be empty.

Remaining issue in the conditional alternatives (issue 1 below). Several statements say they "rest on `arXiv:2611.33433v1` ... or are conditional on $(1/2,1/2)\in\mathcal D$". Where no (H2)-type hypothesis forces the diagonal to be exposed, $(1/2,1/2)\in\mathcal D$ alone does not supply $B^\xi$ through Lemma 1.1(5), and it does not meet the published-only hypothesis of Lemma 4.1. This affects the published-only alternative only; every statement is correct under the preprint.

## Issues

1. Minor. Lines 3, 231, 265, 283 and 359. The published-only alternative "conditional on $(1/2,1/2)\in\mathcal D$" is too weak in four places:
   - Theorem 3(3) at the diagonal (line 359);
   - the finite-scale master bound of Theorem 6(2), whose label is on lines 231 and 265;
   - (TR16) of Theorem 7(1) (line 283);
   - the extension of `R18` Theorem 2(1) on line 3.

   Theorem 3(3) needs $\underline\xi,\xi,\overline\xi\in\mathcal D$, and Lemma 4.1, which Theorem 6(2) and (TR16) use, needs $(1/2,1/2)\in\mathcal D$ and $\underline\xi=\xi=\overline\xi$ without the preprint. The finite-scale conditions (A1) to (A3) at one $m$ do not force exposedness. Proved: (A1) bounds $\Delta_m$ only off the window, and (A2) allows $\Delta_m(k)=0$ on $|k-m|\le\sqrt{\delta_m m/\kappa}$, so a linear segment of $g$ of angular width of order $m^{-1/3}$ around the diagonal is compatible with (A1) and (A2) when $\delta_m\asymp m^{1/3}$. The statements under (H2) or $\text{(H2}_\alpha\text{)}$ are not affected, because (BL17) gives $\underline\xi=\xi=\overline\xi$. The clause for Theorem 3(3) entered with the repair of J1's issue 12; the others predate this round.

   Repair: on line 359, write "Theorem 3(3) at $\xi=(1/2,1/2)$, equation (TR8), which without the preprint is conditional on $\underline\xi,\xi,\overline\xi\in\mathcal D$ at $\xi=(1/2,1/2)$". On lines 231, 265 and 283, and in the `R18` clause of line 3, replace "conditional on $(1/2,1/2)\in\mathcal D$" by "conditional on $(1/2,1/2)\in\mathcal D$ and $\underline\xi=\xi=\overline\xi$, the published-only hypothesis of Lemma 4.1, which (H2) and $\text{(H2}_\alpha\text{)}$ supply through (BL17)".
2. Minor. Lines 132 and 159. In the remark of `R20` Theorem 4(3), the transfer now uses "the monotonicity of Lemma 1.1(5) at $t_*$ and $t_1$". Lemma 1.1(5) states monotonicity only for pairs of directions with $\underline\xi,\xi,\overline\xi\in\mathcal D$. At $t_*$ this holds, since a point of $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}$ is exposed and lies in $\mathcal D$ in the setting of the remark. At $t_1$ it holds when the shape function equals $f_{\mathrm{st}}\in C^1((0,1))$ on an open interval containing the maximal linear segment of $f$ through $t_1$, but the remark assumes $f_{\mathrm{st}}$ only "near $t_*$". The cited (3.5) of `arXiv:1510.00860v3` had no such restriction. Neither does `arXiv:1908.09040v3`, Theorem A.1(f) with (2.10), pp. 8 and 50, which gives monotonicity of $B^{\xi\pm}$ for every $\xi\in\operatorname{ri}U$ on the extended space.

   Repair on line 159, and in shortened form on lines 132 and 151: "is replaced by the monotonicity of Lemma 1.1(5) at $t_*$ and $t_1$, valid when $t_1$ also satisfies $\underline\xi_1,\xi_1,\overline\xi_1\in\mathcal D$, for example when the shape function equals $f_{\mathrm{st}}$ on an open interval containing the maximal linear segment through $t_1$, or for every $t_1$ by `arXiv:1908.09040v3`, Theorem A.1(f), equation (2.10), for the cocycles $B^{t_1\pm}$ on the extended space".
3. Minor. Line 63. The table cell "proved in 5 lines below without `arXiv:1404.7786v4`" is not a locator, and the paragraph inserted on line 65 changed what lies below. Repair: "Hypothesis is vacuous because $M=+\infty$; Theorem 1(3), proved in Step 2 of the proof of Theorem 1 as the first half of the proof of `../REPORT.md`, Proposition 1.2(3), without `arXiv:1404.7786v4`".
4. Minor, record-keeping, `corrections-2026-12-06.txt`, lines 6 and 24. Round 1 gives line numbers of the report at `9992d8f` and Round 2 gives line numbers at `8ff66d4`, without saying so. Two examples: Round 1's "line 63" for the inserted attribution is line 65 now, and its "line 149" for the inserted table row is line 151 now. Repair: add to the scope line of each round "line numbers refer to the report before this round's edits" for Round 1 and "line numbers refer to the report after this round's edits" for Round 2.

## What remains open or unchecked

- Not re-derived: the steps of the report that did not change in this round, beyond the context needed for the changed lines. J1 and J2 checked them at `9992d8f`, and the word diff shows they are unchanged.
- Not opened: `arXiv:1810.03580v2`, `arXiv:1510.00860v3`, `arXiv:1404.7786v4`, `arXiv:1810.03656v5` and `arXiv:2104.08210v4`. No new or changed locator points into them. The constant $C_{\mathrm{low}}$ of `R18`, which issue 7 of J2 uses, comes from `arXiv:2104.08210v4` through `R18` and was taken as `R18` states it.
- Not read: the referee reports of `R16`, `R17`, `R18`, `R20` and `R30`, and the parts of the background reports not listed above.
- Observation outside the report: `N/sources.md` dates `arXiv:1511.03262v2` to 2 Sep 2016, while the stamp in `N/sources/adh_50years.txt` reads 23 Sep 2016.
- Open mathematically, as the report says:
  - a single $\xi\in\operatorname{ri}U$ with $\underline\xi,\xi,\overline\xi\in\mathcal D$, or $(1/2,1/2)\in\mathcal D$, from published sources for any of Testbeds 1A, 1B and 2;
  - asymptotic (H2), or $\text{(H2}_\alpha\text{)}$ with $\alpha>1/5$, at fixed $\varepsilon>0$ or for Gaussian weights;
  - (H1), (H1'), (M-mix) or (NA) for any testbed;
  - $B^\xi(0,e_1)\in L^2(\mathbb P)$;
  - fixed-direction power-law divergence at the diagonal.

Referee report complete.
