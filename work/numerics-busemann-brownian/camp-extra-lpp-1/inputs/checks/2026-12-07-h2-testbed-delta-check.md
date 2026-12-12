# Delta check of the report on (H2) for the primary testbeds, result 18

Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. Line numbers refer to `N/h2-testbed/REPORT.md` at commit `3beeb5f` unless another file is named. The report has 297 lines at both `8ff66d4` and `3beeb5f`, and every line keeps its number.

## What was checked

Version. Commit `3beeb5f`. Every repository file was read with `git show 3beeb5f:<path>`. The PDFs in `N/sources/` are not tracked by git at `3beeb5f`, so they were read from the working tree; each version below is the stamp on the first page.

Report under review.
- `N/h2-testbed/REPORT.md`, lines 1 to 297, read in full.
- The changes `git diff 8ff66d4 3beeb5f`, compared line by line and word by word. The changed lines are 3, 14, 40, 44, 49, 59, 110, 116, 120, 133, 138, 140, 142, 144, 146, 154, 160, 162, 166, 169, 174, 177, 189, 191, 215, 217, 219, 235, 247, 249, 251, 271, 294, 295, 296 and 297. Every other line is identical to `8ff66d4`.
- `N/h2-testbed/corrections-2026-12-07.txt`, Rounds 1 and 2.
- The referee reports `checks/2026-12-07-h2-testbed-part-1-referee.md`, L1, and `checks/2026-12-07-h2-testbed-part-2-referee.md`, L2.
- `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root.

Background, read at `3beeb5f`.
- `checks/README.md`, the registry rows of `R17`, `R18`, `R20`, `R30`, `R32` and result 18.
- `N/brownian-limit/REPORT.md` (`R17`), Section 4, lines 149 to 175, in particular the consequence of (H2) at line 173.
- `N/h2-only/REPORT.md` (`R18`), Theorem 3(3), lines 236 to 242, and Step 3 of its proof, lines 308 to 316.
- `N/nonrandom-fluct/REPORT.md` (`R20`): the statement of Theorem 1, lines 130 to 156; Step 3 of its proof, line 192; Lemma 3.1, lines 198 to 206; Theorem 4(2), lines 338 to 348. Also the diff of `R20` from `8ff66d4` to `3beeb5f`, which touches lines 3, 310, 318, 361, 362 and 386 only.
- `N/testbeds-refereed/REPORT.md` (`R32`, result 17), Theorem 7, lines 283 to 300, and its corrections file.
- `N/sources.md` and its diff from `8ff66d4`.
- `R18`, `R17` and `R30` are unchanged between `8ff66d4` and `3beeb5f`.

Sources opened.
- Seppäläinen, `seppalainen_cgm.pdf`, `arXiv:1709.05771v3`, 28 Aug 2020: assumption (3.3), p. 13; the start of Section 3.2, p. 16; Theorem 3.4 and equation (3.28), p. 17.
- Auffinger, Damron and Hanson, `adh_50years.pdf`, `arXiv:1511.03262v2`, 23 Sep 2016: pp. 80 to 83, namely Theorem 4.10, equation (4.7), Theorem 4.11, Remark 4.12 and the sketch of the proof of (4.9); pp. 88 to 89, Section 4.3 and the relation $\chi=\kappa\xi-(\kappa-1)$. The printed page numbers coincide with the PDF page indices.
- Gangopadhyay, `gangopadhyay.pdf`, `arXiv:2011.14686v2`, 4 May 2021: Assumptions 1.1 to 1.3 and Definitions 1.1 and 1.2, pp. 5 to 6; Theorem 2.6, p. 13.

No paper was downloaded and no web search was run. The changed novelty sentences are attributions to the sources above, and each was checked against them.

Numerical check, labeled numerical; no verdict rests on it. The script `/tmp/claude-1000/s/415938561911/scratchpad/num/witness.py` ran under `nice -n 10` on one core. For $m\in\{2,3,4,5\}$ it draws configurations from the new event of Step 5 of Theorem 1, with 3000 samples for $m\le 4$ and 500 for $m=5$. It computes $\theta_{(1,1)}(0)$ by enumerating all paths. The largest value of $\theta_{(1,1)}(0)-((2m-2)-10m)$ was $-0.07$, $-1.56$, $-3.23$ and $-5.72$, and $(1,1)$ lay on the geodesic in every sample.

## Verdicts

1. **L1's issues.** All fourteen repairs were made as asked. Issues 1, 7 and 13 leave the minor residues listed below as issues 1 to 4.
   - **Issue 1, major, line 116. Repaired as asked; the new argument is proved.** I checked it in full.
     - Let $E$ be the event in the new text. It has probability $e^{-20m}(1-e^{-1})^{|R_m^\circ|-3}>0$, and $(1,2)\in R_m^\circ$ for every $m\ge2$.
     - An up-right path from $(1,0)$ to $(1,2)$ keeps first coordinate $1$, so it is $(1,0),(1,1),(1,2)$. Hence a path avoiding $(1,1)$ visits at most one of $(1,0)$ and $(1,2)$.
     - The other vertices of such a path in $R_m^\circ$ carry weights in $[0,1)$. There are $2m-2$ of them if the path visits one of the two vertices and $2m-1$ if it visits neither. Because $2m-1<10m+2m-2$, in both cases $A_{(1,1)}(0)<\omega^0_{(0,0)}+\max(\omega^0_{(1,0)},\omega^0_{(1,2)})+2m-2$.
     - The path through $(0,0),(1,0),(1,1),(1,2)$ and nonnegativity of the remaining weights give $B_{(1,1)}(0)\ge\omega^0_{(0,0)}+\omega^0_{(1,0)}+\omega^0_{(1,2)}$.
     - Hence $\theta_{(1,1)}(0)<2m-2-\min(\omega^0_{(1,0)},\omega^0_{(1,2)})<(2m-2)-10m<0$.
     - Since $\omega^0_{(1,1)}\ge0>\theta_{(1,1)}(0)$, every maximizer passes through $(1,1)$. So $(1,1)\in\Gamma_m(\omega^0)$, and $(1,1)$ is not counted.
     - The count is at most $2m-1$ always and at most $2m-2$ on $E$, so $F''_m(0)\le 2m-1-\mathbb P(E)<2m-1$.
     - The sentence "at most $2m-2$ further weights in $[0,1)$" is false for avoiding paths that visit neither large vertex. The conclusion does not depend on it; see issue 1.
   - **Issue 2, minor, lines 49 and 110. Repaired as asked.** The identity $G'_{0,(m,m)}(\omega(t))=A_v(t)+(\omega_v^0+tV_v-\theta_v(t))_+$ holds with both maxima half-open and both including $\omega_{(0,0)}(t)$.
   - **Issue 3, minor, line 14. Repaired as asked.** Theorem 3.4, equation (3.28), is on p. 17 under assumption (3.3), i.i.d. rate-one exponential weights. Section 3.2 begins on p. 16. The locator is recorded in `N/sources.md`.
   - **Issue 4, minor, line 59. Repaired as asked.** (TR14) of `R32`, Theorem 7(1), line 286, states $F_\varepsilon\le_{\mathrm{st}}E_0$ and $0\le\widetilde g_\varepsilon-g_\infty\le\Lambda_{\widetilde V}(\varepsilon)(x+y)$.
   - **Issue 5, minor, line 40. Repaired as asked.**
     - With $y=1/(3\varepsilon^2)$, the bound $e^{-y}\le 2/y^2$ gives $e^{-1/(3\varepsilon^2)}\le18\varepsilon^4$.
     - $18\varepsilon^4\le\frac12c_3(V)\varepsilon^2$ is equivalent to $\varepsilon\le\sqrt{c_3(V)}/6$.
     - $\varepsilon_2(V)\le\varepsilon_1(V)\le\frac1{10}$, so Step 4 still applies.
   - **Issue 6, minor, line 44. Repaired as asked.**
   - **Issue 7, minor, lines 3, 133 to 144, 160 to 162 and 294. Repaired as asked; minor residue in issue 2.** I rechecked the following.
     - $c_0n^{1/3}/\varepsilon_n^2=an/6$.
     - $h_n'(\varepsilon)=2an\varepsilon+2an\varepsilon_n(u^2-u^3)$ and $h_n''(\varepsilon)=2an(1-u)(1+3u)$.
     - The $C^1$ matching at $\varepsilon_n$, and $(F^{\mathrm{ctl}}_{(x,y)})''(0)=2a(x+y)$.
     - $4am\le2m-1$ for every $m\ge1$ if and only if $a\le\frac14$.
     - $\phi^{\mathrm{ctl}}(\varepsilon)=2a\varepsilon^2$, the collapse threshold $(6c_0/a)^{3/2}|\varepsilon|^{-3}$, and its diagonal form $\frac12(6c_0/a)^{3/2}|\varepsilon|^{-3}$.
     - In Testbed 1B at $a=\frac14$, the control satisfies:
       - $\frac12\varepsilon^2\le2\Lambda_{\widetilde V}(\varepsilon)=\varepsilon^2$;
       - $\frac12\varepsilon^2\ge c_1(V)\varepsilon^2$;
       - the gap $\Lambda_{\widetilde V}(\varepsilon)-\frac14\varepsilon^2=\frac14\varepsilon^2\ge c_3(V)\varepsilon^2$;
       - $(F^{\mathrm{ctl}}_{(1,1)})''(0)=1$ and $m<2m-1$ for $m\ge2$.
     - In Testbed 1A at $a=\frac12c_1(V)$:
       - Theorem 1(1) gives $2\Lambda_{\widetilde V}(\varepsilon)-\phi(\varepsilon)\ge2c_3(V)\varepsilon^2$ and $\phi(\varepsilon)\ge c_1(V)\varepsilon^2$ on $(0,\varepsilon_1(V)]$, using $\varepsilon_1(V)\le\frac1{4M_V}<\frac2{M_V}\le\frac1{\delta_V}$;
       - this gives every bound of Theorem 1(1) for the control on $(0,\varepsilon_1(V)]$.
     - The inequality $a\le\frac14$ in Testbed 1A is not established; see issue 2.
   - **Issue 8, minor, line 146. Repaired as asked.**
   - **Issue 9, minor, line 14. Repaired as asked.** A half-open path to $z$ has $|z|_1$ vertices, so both expressions for $D_\varepsilon(z)$ agree.
   - **Issue 10, minor, line 154. Repaired as asked.** (HT1) at $\varepsilon=1/\delta_V$ and the upper bound $\phi\le C_{\mathrm{ub}}(V)\varepsilon^2$ give $c_1(V)\le C_{\mathrm{ub}}(V)$.
   - **Issue 11, minor, lines 144 and 296. Repaired as asked.** In Testbed 1B, $\mathbb E[V_0]=0$ and $\widetilde g_\varepsilon(m,m)=m(4+\phi(\varepsilon))$, so $D_\varepsilon(m,m)-D_0(m,m)=m\phi(\varepsilon)-(F_m(\varepsilon)-F_m(0))$. This equals the stated integral for $\varepsilon>0$. Line 296 states both quantifier readings as alternatives, which is acceptable.
   - **Issue 12, minor, lines 3 and 120. Repaired as asked.** The routes are named by content, consistently with the section titles.
   - **Issue 13, minor, line 294. Repaired as asked; minor residue in issues 3 and 4.** L1's clause on $D(m,m)\ge cm^{1/3}$ cites more than `R17`, Section 4, states. The label "pending refereeing" is out of date at `3beeb5f`.
   - **Issue 14, minor, lines 59, 144 and 146. Repaired as asked.** The words "elementary", "natural", "Griffiths" and "PROMPT" no longer occur in the report.

2. **L2's issues.** All eighteen repairs were made as asked. In issues 10 and 11 the prescribed text itself contains an error; in issues 1, 7, 8, 12, 14 and 15 a minor residue remains. These are issues 5 to 12 below.
   - **Issue 1, major, lines 166 and 295. Repaired as asked.**
     - Line 166 now separates the three parts. It no longer claims that $\chi\le\alpha$ suffices or that Part 2 depends on a concentration exponent.
     - Line 295 states necessity only. Its $\pm\infty$ dichotomy follows from (HT9) at $\alpha_{\mathrm{sh}}=1$ and $\beta=\frac12$.
     - Line 189, Part 1, says "requires $\chi\le\alpha$", which is a necessity statement and is consistent with this repair.
     - Line 166 uses $B(m,L)$ and $\chi_*$ before Theorem 3(3) defines them, and line 295 omits the parameter values; see issue 5.
   - **Issue 2, major, lines 3, 217 and 249. Repaired as asked.**
     - The three lower bounds are those proved: (HT11), its doubling form, and the fourth bullet of Theorem 4(1).
     - "Satisfies every such inequality whose right-hand side is at most these bounds" follows.
     - The `R20` ray-vertex inequality is now restricted to $K\ge K_3$.
     - No sentence of the report still says "all" or "every combination" of these inequalities without the bounds.
   - **Issue 3, minor, line 174. Repaired as asked.** For $s\le1$, the bound $2e^{-s^2/2}\ge2e^{-1/2}>1$ holds. For $s>1$ the probability is $0$ because $|Z_k|\le m^\chi$.
   - **Issue 4, minor, lines 169 and 295. Repaired as asked.** `R18`, Theorem 3(3), line 237, characterizes (H2) by two conditions, the bound on $\mathbb E[\mathcal M_{m,0,r_0}]$ and (HO18a). (HO18a) is the second.
   - **Issue 5, minor, lines 3 and 189. Repaired as asked.**
   - **Issue 6, minor, line 177. Repaired as asked.** I checked `R18`, Step 3, lines 308 to 316. It uses only the field $f$, the maximizers and expectations, so it holds for every integrable real field with $m^{1/3}$ replaced by $m^\alpha$.
   - **Issue 7, minor, line 191. Repaired as asked; minor residue in issue 6.**
     - Auffinger, Damron and Hanson, Section 4.3, begins on p. 88, and the relation $\chi=\kappa\xi-(\kappa-1)$ is on p. 89.
     - With $\kappa=1+\alpha_{\mathrm{sh}}$ and $\xi=\alpha_{\mathrm{sh}}/(1+\alpha_{\mathrm{sh}}-\beta)$, one gets $\kappa\xi-(\kappa-1)=\alpha_{\mathrm{sh}}\beta/(1+\alpha_{\mathrm{sh}}-\beta)$.
     - The letter $\kappa$ clashes with the tilt parameter; see issue 6.
   - **Issue 8, minor, line 235. Repaired as asked; minor residue in issue 7.** I reproved the bound from `R20`, line 192. There $S_K^{\mathrm{ray}}=\lfloor2W_K^{\mathrm{ray}}\rfloor+1>2W_K^{\mathrm{ray}}$, $C_W^{\mathrm{ray}}\ge3$ and $K_2^{\mathrm{ray}}\ge2$, so the following hold.
     - $(S_K^{\mathrm{ray}}/2)^{2/3}>(W_K^{\mathrm{ray}})^{2/3}\ge K^{1/2}$.
     - For $K\ge(8c_2^{\mathrm{ray}})^{8/3}$: $\frac1{16}K^{1/2}\ge\frac{c_2^{\mathrm{ray}}}2K^{1/8}$.
     - For $K\ge8c_2^{\mathrm{ray}}(C_{\mathrm{scale}}^{\mathrm{ray}})^{-1/2}$: $\frac1{16}(C_{\mathrm{scale}}^{\mathrm{ray}})^{1/2}K^{9/8}\ge\frac{c_2^{\mathrm{ray}}}2K^{1/8}$.
     - Both inequalities become strict after the factor $(\log(2K))^{-1/8}<1$.
     - The right-hand side of the `R20` inequality, $\frac{c_2^{\mathrm{ray}}}2K^{1/8}(\log(2K))^{-1/8}$, matches line 192 of `R20`.
     - The constants other than $d_K^{\mathrm{ray}}$ are defined in the proof of `R20`, not in the statement cited; see issue 7.
   - **Issue 9, minor, line 271. Repaired as asked.** The four inequalities give the increment bound $\frac1{16}+c_{\mathrm{log}}\log2$.
   - **Issue 10, minor, line 249. Repaired as asked, but the prescribed identity is wrong when $\mu\ne0$.** The limit shape of $\sigma e^{(t_*)}_{\mathrm{off}}(z)+\mu|z|_1$ is $2\sigma\sqrt{xy}+\mu(x+y)$, so $g(1,\alpha)=\mu(1+\alpha)+2\sigma\sqrt\alpha$, not $\mu+2\sigma\sqrt\alpha$. The rest of the sentence is correct. See issue 9.
   - **Issue 11, minor, line 249. Repaired as asked, but the final inequality is off by the mean $m_0$.** $D$ is defined through $G'$, while the remark uses the inclusive $G$. See issue 10.
   - **Issue 12, minor, line 247. Repaired as asked; minor residue in issue 8.** The threshold $\max(n_1,n_2,n_3)$ omits the condition $|\partial_{\mathrm{in}}V_{m_n,n}|\le5m_n$, which the union bound at line 285 uses.
   - **Issue 13, minor, lines 3, 217 and 247. Repaired as asked.**
   - **Issue 14, minor, lines 3, 215, 217, 219, 249 and 297. Repaired as asked; minor residue in issue 11.** The phrase "superdiffusive midpoint avoidance" no longer occurs. Line 249 now reads "at scale $m_n\ge n^{1/2+\eta}$", which is false for the floor $m_n=\lfloor n^{1/2+\eta}\rfloor$.
   - **Issue 15, minor, line 251. Repaired as asked; minor residue in issue 12.**
     - Gangopadhyay, Theorem 2.6, p. 13, is stated under Assumptions 1.1 and 1.2 at directions of type I, as cited.
     - `R20`, Lemma 3.1(2), (NF15), gives $m^{(1-\gamma)/2}$. With $|V_{m_n,n}|\asymp m_n^{3/2}n^{1/4}$ up to logarithms, $\gamma=(1+\eta)/(1+2\eta)$ and $(1-\gamma)/2\cdot(\frac12+\eta)=\eta/4$.
     - Auffinger, Damron and Hanson, Theorem 4.11, is on p. 81, not p. 80; see issue 12.
   - **Issue 16, minor, line 251. Repaired as asked.** `R20`, Theorem 4(2), lines 338 to 348, is a subadditive-envelope control against single-ray inputs, as stated.
   - **Issue 17, minor, line 294. Repaired as asked.**
   - **Issue 18, minor, lines 166 and 217. Repaired as asked.**

3. **Every other changed line. Accepted, with issues 2 and 11.**
   - Every changed line lies in the scope that the corrections file states: Round 1 for lines 3 to 162, 294 and 296; Round 2 for lines 3 and 166 to 297.
   - Every change belongs to a listed issue.
   - The edits not prescribed word for word by L1 or L2 are:
     - the route names on line 3;
     - "equals $m$ when $a=1/4$" on line 138;
     - $\phi^{\mathrm{ctl}}(\varepsilon)=2a\varepsilon^2$ on line 140;
     - the diagonal threshold on line 142;
     - the recomputations on lines 160 and 162;
     - the justification of $a=\frac14$ and $a=\frac12c_1(V)$ on line 144;
     - the replacement of $m$ by $m_n$ on lines 217, 219 and 249.
   - Each is correct, except the justification on line 144, issue 2, and "$m_n\ge n^{1/2+\eta}$" on line 249, issue 11.
   - No statement, constant or proof step outside these lines changed.

4. **Result 18 as a whole. Accepted after the minor repairs listed below.**
   - Every claim that L1 accepted, verdicts 1 to 6, and every claim that L2 accepted, verdicts 1 to 5, stands at `3beeb5f` with its repairs.
   - The unchanged lines are identical to the text L1 and L2 checked.
   - Changes in the background do not reach result 18:
     - `R20` changed only in Theorem 4(4), Proposition 4.1 and a comparison sentence, none of which result 18 uses;
     - `R32` changed only in labels and remarks, while (TR14), (TR15) and Theorem 7(2), which result 18 cites for comparison, are unchanged in substance;
     - `R17`, `R18` and `R30` are unchanged.
   - No fatal or major issue remains. Twelve minor issues remain.
   - **Reliance on `arXiv:2611.33433v1`: none.**
     - The preprint is mentioned on lines 3, 28, 122, 168, 217, 219, 273, 289 and 297, each time to state zero reliance.
     - No proof uses it. Theorem 4(2) rests on `R20`, Step 1 of Lemma 2.1 and (NF16); `R30`, Step 1 of Lemma 4.1; and Bates and Chatterjee. L2 found that none of these uses the preprint, and none changed.
     - `R32`, Theorem 7(1), (TR16), rests on the preprint, but result 18 cites only (TR14), (TR15) and (TR17), which are proved without it, and only for comparison.

## Issues

1. **Minor. Line 116, Step 5 of Theorem 1.**
   - *What is wrong.* "Hence every path avoiding $(1,1)$ collects at most one of $\omega_{(1,0)}^0,\omega_{(1,2)}^0$ and at most $2m-2$ further weights in $[0,1)$ from $R_m^\circ$" is false for an avoiding path that visits neither $(1,0)$ nor $(1,2)$. Such a path collects $2m-1$ weights in $[0,1)$. The conclusion $\theta_{(1,1)}(0)<(2m-2)-10m$ still holds; see verdict 1, issue 1.
   - *Repair.* Replace that sentence up to "collects both," with: "Hence every path avoiding $(1,1)$ collects at most one of $\omega_{(1,0)}^0,\omega_{(1,2)}^0$, and its other vertices in $R_m^\circ$ carry weights in $[0,1)$, $2m-2$ of them if it collects one of the two and $2m-1$ if it collects neither; since $2m-1<10m+2m-2$, its half-open weight is less than $\omega^0_{(0,0)}+\max(\omega^0_{(1,0)},\omega^0_{(1,2)})+2m-2$, while the path through $(0,0),(1,0),(1,1),(1,2)$ collects both,".
2. **Minor. Line 144, scope of Theorem 2(2).**
   - *What is wrong.*
     - (a) In Testbed 1A, the scope lists "finite $F''_m(0)\le2m-1$" among the inputs that the control satisfies, and this needs $a=\frac12c_1(V)\le\frac14$, that is, $c_1(V)\le\frac12$. The report does not prove this. From $c_1(V)=\frac3{400}c_0^{\mathrm{res}}p_V\delta_V^2$ and $p_V\delta_V^2\le\frac12\operatorname{Var}(V_0)\le\frac18M_V^2$ one gets only $c_1(V)\le\frac3{3200}c_0^{\mathrm{res}}M_V^2$. This is at most $\frac12$ whenever $M_V\le e^{3019}$, but Testbed 1A admits every bounded $V$. For larger $M_V$ and a large choice of $p_V\delta_V^2$, one has $(F^{\mathrm{ctl}}_{(1,1)})''(0)=2c_1(V)>1$.
     - (b) "$p_V\delta_V^2\le\frac14\mathbb E[(\widetilde V_1-\widetilde V_2)^2]=1/2$ yields $c_1(V)<1/2$ and $c_3(V)<1/4$" does not justify the bound on $c_3(V)$, which does not involve $p_V$ or $\delta_V$.
     - (c) The integral identity is stated without a sign for $\varepsilon$, but $F_m$ is defined only on $[0,\infty)$.
   - *Repair.*
     - After "taking $a=\frac12c_1(V)$ in Testbed 1A", insert: ", having chosen $p_V$ so small that $c_1(V)\le\frac12$, which keeps the defining inequality $\mathbb P(\widetilde V_1-\widetilde V_2\ge2\delta_V)\ge p_V$ and gives $a\le\frac14$".
     - Replace "yields $c_1(V)<1/2$ and $c_3(V)<1/4$" with "yields $c_1(V)<1/2$, while $\delta_V^-=1$ and $c_1^{\mathrm{str}}<1$ give $c_3(V)=\frac3{800}c_1^{\mathrm{str}}p_-<1/4$".
     - Write "we have, for every $\varepsilon>0$, $D_\varepsilon(m,m)-D_0(m,m)=\dots$".
3. **Minor. Line 294, Section 7, item 1.**
   - *What is wrong.* "(H2), which implies $D(m,m)\ge cm^{1/3}$ by `../brownian-limit/REPORT.md`, Section 4" goes beyond what that section states. `R17`, line 173, proves $\liminf_{m\to\infty}m^{-1/3}(g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}])\ge c_0$. Because $G'_{0,(m,m)}\ge G_{(0,0),(m,m-1)}$, this bounds from below a quantity at least $D(m,m)$, not $D(m,m)$ itself. The implication is true with one more step.
   - *Repair.* Replace "by `../brownian-limit/REPORT.md`, Section 4," with "by `../brownian-limit/REPORT.md`, Section 4, line 173, together with $G_{(0,0),(m+1,m)}\ge G'_{0,(m,m)}+\omega_{(m,m)}+\omega_{(m+1,m)}$, which gives $D(m,m)\ge g(m+1,m+1)-\mathbb E[G_{(0,0),(m+1,m)}]-2M_{\mathrm{shape}}$,".
4. **Minor. Lines 22 and 294, status of result 17.**
   - *What is wrong.* At `3beeb5f`, `checks/README.md`, line 202, records `R32` as REFEREED after the delta check at `8ff66d4`. Line 22 still says result 17 "is pending delta check after referees J1 and J2". Line 294, new in this round, says "Theorem 7(2), pending refereeing". Result 17 remains a comparison only, so no proof is affected.
   - *Repair.* At line 22, replace "result 17 in `../testbeds-refereed/REPORT.md`, which is pending delta check after referees J1 and J2," with "the refereed report `R32` in `../testbeds-refereed/REPORT.md`". At line 294, replace "pending refereeing" with "refereed as `R32`".
5. **Minor. Lines 166 and 295, Theorem 3(3).**
   - *What is wrong.* Line 166 uses $B(m,L)$ and $\chi_*$ before Theorem 3(3) defines them. Line 295 states the $\pm\infty$ dichotomy without the parameter values at which $\chi_*=1/3$.
   - *Repair.* At line 166, write "from the two-point objective $B(m,L)$ of part 3 below when $\chi_{\mathrm{up}}>\chi_*:=\alpha_{\mathrm{sh}}\beta/(1+\alpha_{\mathrm{sh}}-\beta)$, where $\chi_*=1/3$ at $\alpha_{\mathrm{sh}}=1$ and $\beta=1/2$". At line 295, write "Theorem 3(3) shows that, at $\alpha_{\mathrm{sh}}=1$ and $\beta=1/2$, $\sup_{L>0}B(m,L)$ tends to $+\infty$ when ...".
6. **Minor. Line 191.**
   - *What is wrong.* The symbol $\kappa=1+\alpha_{\mathrm{sh}}$, the curvature exponent of Auffinger, Damron and Hanson, (2.36), clashes with the tilt parameter $\kappa$ of $\mathcal M_{m,\kappa,r_0}$, which the report uses throughout.
   - *Repair.* Write "the scaling relation $\chi=\kappa_{\mathrm{c}}\xi-(\kappa_{\mathrm{c}}-1)$ recalled in ..., with curvature exponent $\kappa_{\mathrm{c}}=1+\alpha_{\mathrm{sh}}$ and $\xi=\dots$".
7. **Minor. Line 235, fourth bullet of Theorem 4(1).**
   - *What is wrong.* The statement of `R20`, Theorem 1(4), line 148, defines only $d_K^{\mathrm{ray}}$. The symbols $S_K^{\mathrm{ray}}$, $W_K^{\mathrm{ray}}$, $C_{\mathrm{scale}}^{\mathrm{ray}}$, $c_2^{\mathrm{ray}}$ and $K_2^{\mathrm{ray}}$ are defined in Step 3 of the proof of `R20`, Theorem 1, line 192.
   - *Repair.* Replace "With $S=S_K^{\mathrm{ray}}$ and $N_0\ge C_{\mathrm{scale}}^{\mathrm{ray}}K^{9/4}(\log(2K))^{3/4}$ as in `R20`, Theorem 1(4)," with "With $S=S_K^{\mathrm{ray}}$ and $N_0\ge C_{\mathrm{scale}}^{\mathrm{ray}}K^{9/4}(\log(2K))^{3/4}$, where $S_K^{\mathrm{ray}}$, $W_K^{\mathrm{ray}}$, $C_{\mathrm{scale}}^{\mathrm{ray}}$, $c_2^{\mathrm{ray}}$ and $K_2^{\mathrm{ray}}$ are the constants of `R20`, Step 3 of the proof of Theorem 1,".
8. **Minor. Line 247, the pointwise corollary.**
   - *What is wrong.* The union bound at line 285 uses $|\partial_{\mathrm{in}}V_{m_n,n}|\le5m_n$, which line 285 proves only "for all large $n$". This condition is not among those that define $n_1$ at line 283. So the explicit threshold $\max(n_1(\eta),n_2(\eta),n_3(\eta))$ is incomplete.
   - *Repair.* Replace the definition of $n_3(\eta)$ with: "where $n_3(\eta)$ is the least integer such that $5C_{\mathrm{pt}}n^{1/2+\eta-\beta}\le1/8$ and $2C_W^{\mathrm{pfx}}n^{1/2+\eta/2}(\log(2n))^{1/4}\le m_n$ for every $n\ge n_3(\eta)$". The second condition gives $2w_{m_n}\le m_n$, hence $|\partial_{\mathrm{in}}V_{m_n,n}|<4m_n+2w_{m_n}\le5m_n$.
9. **Minor. Line 249, the scaling remark.**
   - *What is wrong.* "the function $\sigma e_{\mathrm{off}}^{(t_*)}(z)+\mu|z|_1$ has limit shape with $g(1,\alpha)=\mu+2\sigma\sqrt\alpha$" is false for $\mu\ne0$. The limit shape is $2\sigma\sqrt{xy}+\mu(x+y)$.
   - *Repair.* Replace it with "the function $\sigma e_{\mathrm{off}}^{(t_*)}(z)+\mu|z|_1$ has limit shape $2\sigma\sqrt{xy}+\mu(x+y)$, so $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+\mu\alpha$, which agrees with Martin, `arXiv:math/0301055v4`, equation (2.8), p. 5, $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$".
10. **Minor. Line 249, the half-space remark.**
    - *What is wrong.*
      - $D(K,K)$ is defined through $G'_{0,(K,K)}$, line 14, while the remark bounds $\mathbb E[G_{0,(K,K)}]=\mathbb E[G'_{0,(K,K)}]+m_0$. Read with the inclusive $G^\pm$, which the notation $G$ suggests, the final inequality is off by $m_0$ and can fail.
      - At $K=1$, $G_{0,(1,1)}=\max(G^+_{0,(1,1)},G^-_{0,(1,1)})$ exactly, so $D(1,1)=g(1,1)-\mathbb E[G^+_{0,(1,1)}]-\frac12\mathbb E|G^+_{0,(1,1)}-G^-_{0,(1,1)}|+m_0$. This exceeds the stated bound in Testbeds 1A and 1B whenever $m_0=1+\varepsilon\mathbb E[V_0]>0$.
    - *Repair.* Use half-open quantities throughout: "define $G'^\pm_{0,(K,K)}$ as the maximum of $W(\pi,\omega)$ over $\pi\in\Pi_{0,(K,K)}$ inside $T_\pm$. By reflection symmetry, $\mathbb E[G'^+_{0,(K,K)}]=\mathbb E[G'^-_{0,(K,K)}]$. Because $G'_{0,(K,K)}\ge\max(G'^+_{0,(K,K)},G'^-_{0,(K,K)})$, we get $D(K,K)\le g(K,K)-\mathbb E[G'^+_{0,(K,K)}]-\frac12\mathbb E|G'^+_{0,(K,K)}-G'^-_{0,(K,K)}|$".
11. **Minor. Line 249, last sentence.**
    - *What is wrong.* "avoidance of $V_{m_n,n}$ at scale $m_n\ge n^{1/2+\eta}$" is false, because $m_n=\lfloor n^{1/2+\eta}\rfloor\le n^{1/2+\eta}$.
    - *Repair.* Write "at scale $m_n=\lfloor n^{1/2+\eta}\rfloor$".
12. **Minor. Line 251, locator.**
    - *What is wrong.* In `arXiv:1511.03262v2`, p. 80 ends with "The result is the following." Theorem 4.11 and Remark 4.12 are on p. 81, and the sketch of the Newman–Piza argument, the proof of (4.9), runs over pp. 81 to 83.
    - *Repair.*
      - Replace "Theorem 4.11, p. 80, and pp. 80 to 81" with "Theorem 4.11, p. 81, and the sketch of the proof of (4.9), pp. 81 to 83".
      - Add the checked locators Theorem 4.11 (p. 81), the sketch of (4.9) (pp. 81 to 83) and Section 4.3 (p. 89) to the entry of `adh_50years.pdf` in `../sources.md`.
      - Add Theorem 2.6 (p. 13) to the entry of `gangopadhyay.pdf`.

## What remains open or unchecked

- **Lines not changed.** I did not recheck the unchanged lines beyond confirming that they are identical to `8ff66d4`, where L1 and L2 checked them. In particular, the derivations of $m_{\mathrm{low}}$ and $C_{\mathrm{low}}$ in `R18` and the constants $c_0^{\mathrm{res}}$, $c_1^{\mathrm{str}}$, $K_0$, $K_1$, $H_0$ and $H_1$ were used as L1 accepted them.
- **Background reports.**
  - `R30` was not reopened: it is unchanged, and no changed line cites a part of it that L1 or L2 did not check.
  - The four repairs to `R32` in its Round 3 were not refereed here; result 18 cites `R32` only for comparison.
- **Open problems.** Section 7, item 3, the sign of $m\phi'_+(t)-F'_m(t)$, and item 4, unconditional avoidance of $V_{m_n,n}$, remain open, as the report states. The avoidance hypothesis of (HT13) is heuristic and unchecked, as L2 recorded.
- **Novelty.** I ran no new novelty search. The novelty sentences changed in this round attribute parts to the sources above, and I checked those attributions against the sources.

Referee report complete.
