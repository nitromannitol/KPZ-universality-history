# Final check of result 12, `N/nonrandom-fluct/REPORT.md`

Independent referee in a fresh context, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-final-11-12-13.md`. Here `N` is `work/numerics-busemann-brownian/neon-open-questions`, NF is `N/nonrandom-fluct/REPORT.md` and PV is `N/power-variance/REPORT.md`. Nothing in this report marks a result as refereed.

## What I checked

- Version. Commit `3045178`. Every repository file was read with `git show 3045178:<path>`. NF has 459 lines at this commit.
- Lines of NF read in full:
  - lines 1 to 20: the verdict and the setting, with the definitions of $G$, $G'$, $D$, $f$ and $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}$;
  - lines 26 to 66: Lemma 2.1(3) and 2.1(4), and Steps 1 and 2 of its proof with (NF7);
  - line 103: the statement of Lemma 2.2, which places the Vitali set;
  - lines 128 to 160: the statement of Theorem 1, its part 4 and its attribution;
  - lines 190 to 192: Step 3 of the proof of Theorem 1;
  - lines 276 to 324: Theorem 3(2), the attribution of Theorem 3, the start and end of Step 3 of its proof, Proposition 4.1 with its proof, and the lead-in of Section 5;
  - lines 326 to 336: Theorem 4(1);
  - lines 358 to 372: the scope of Theorem 4(3), Theorem 4(4), the attribution of Theorem 4, and Step 1 of its proof;
  - line 386: Step 4 of the proof of Theorem 4.
- Changes. I compared NF with commit `9992d8f` by line diff and word diff.
  - The changed lines are 3, 156, 158, 192, 314, 318, 322, 330, 336, 362, 370, 372 and 386. The line numbering is unchanged, and every other line is identical.
  - In `N/nonrandom-fluct/corrections-2026-12-06.txt`, the diff shows only the four line numbers corrected in the scope line of Round 4 and the appended section "Round 5, fix check of 2026-12-07".
- Records. I read:
  - Round 5 of the corrections file;
  - issues 1 to 13 of `checks/2026-12-06-nonrandom-fluct-fix-check.md`, in full;
  - `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at `3045178`.
- Other text. In PV at `3045178`, I read:
  - Lemma 4.1, line 186, for its hypotheses;
  - Proposition 4.2(2) and Step 2 of its proof, lines 253 and 258.
- Sources. The PDFs in `N/sources/` are not tracked at `3045178`, so I read the working-tree copies:
  - Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, 2 September 2016: Theorem 3.19 on p. 54. I read it from a rendered page image, so that the over- and under-bars are visible.
  - Nakajima, `arXiv:1804.09533v3`, 30 December 2019: Theorem 1.8 and (1.7), p. 4.
- Numerics. One line of arithmetic under `nice -n 10`, stored outside the repository:
  - the equality of the two exponents of Theorem 3(2) at $\chi=4/15$;
  - the value $2^{-2/3}$ in issue 3.

  No verdict rests on it.
- Not opened: every file the brief bars, in particular `N/h2-only/` and `N/brownian-limit/`.

## Verdicts

### Claim 1. Each repair, one entry per issue, with the new text for issues 1 and 2 checked as new claims

Accepted after the minor repairs in issues 1 to 3.

1. Issue 1, major, lines 314 and 318. Repaired as asked. Proposition 4.1(2), checked as a new claim, is accepted after the minor repair in issue 3.
   - Theorem 3(2), lines 285 and 286, gives $D(v_+(n))+D(v_-(n))\ge c_7n^{(1-2\chi)/7}$ for $\chi\in(4/15,1/2)$, and $c_7n^{1/15}(\log n)^{-2/15}$ for $\chi\in(0,4/15]$.
   - Since $\frac{1-2\chi}{7}<\frac1{15}$ exactly when $\chi>4/15$, the exponent stated on line 314 is $\min(\frac{1-2\chi}{7},\frac1{15})$, and the two cases are attributed correctly.
   - For $\chi\in(1/9,1/2)$, we have $\frac{1-2\chi}{7}<\chi$ exactly when $9\chi>1$. So the minimum is less than $\chi$, as the last sentence of Step 2 says.
   - On the image of p. 54, Theorem 3.19 reads as follows:
     - part 1: if $\chi:=\underline\chi_2=\overline\chi_{2+\delta}$, then $\underline\gamma\ge\chi$ when $\chi\ne 1/2$;
     - part 2: if $\chi:=\overline\chi_2=\overline\chi_{2+\delta}$ and $\chi<1/2$, then $\overline\gamma\ge\chi$.

     Both side conditions hold on $(1/9,1/2)$, so the two conclusions stated on line 314 are correct.
   - The clause "which bound different quantities in different models" is correct.
   - The new first-direction pair is a valid witness, apart from the bound $|Y_z|\le M_0|z|_1$ at small $|z|_1$ (issue 3):
     - $\|Y_z\|_p=|z|_1^{1/3}$ for every $p>0$;
     - along $z=n(1,1)$ this gives $\underline\chi_p=\overline\chi_p=1/3$, so the hypotheses of Theorem 3.19(1) and 3.19(2) hold for every $\delta>0$;
     - $1/2\notin\mathcal E^{\mathrm{sup}}_{\mathrm{curv}}(f_1)$, as Step 1 shows.
   - The converse pair is unchanged and was accepted in the fix check.
2. Issue 2, major, line 362. Repaired as asked. The scope of Theorem 4(4)(a), checked as a new claim, is accepted, except for the clause added for issue 4 of the fix check; see issue 1 below. I checked each sentence.
   - "This rules out every proof of $\text{(H2}_\alpha\text{)}$ at $(1/2,1/2)$ whose hypotheses hold for some nondegenerate bounded law with $\mathbb P(\omega_0=b)>p_c$." This is correct. Theorem 4(4)(a) proves that $\text{(H2}_\alpha\text{)}$ fails at the diagonal for every such law and every $\alpha$, $\kappa$, $c_0$ and $r_0$. A proof whose hypotheses hold for such a law would therefore prove a false statement.
   - "A proof that uses only boundedness, nondegeneracy, and the i.i.d. structure cannot succeed." This is correct: $\mathrm{Ber}(p)$ with $p\in(p_c,1)$ satisfies these three properties.
   - "Every proof of $\text{(H2}_\alpha\text{)}$ must establish lower quadratic curvature at $(1/2,1/2)$ and a diagonal lower bound of order $m^\alpha$ along a subsequence." This is correct as a statement about consequences, and it is no longer presented as an obstruction.
   - "Theorems 1 and 2 establish neither." This is correct.
     - Theorem 1 bounds $D$ at vertices whose directions vary, for $t_*\in\mathcal E^{\mathrm{sup}}_{\mathrm{curv}}(F)$, and $t_*=1/2$ is not known to lie in that set.
     - The vertex $z_N^{\mathrm{ray}}$ of Theorem 1(4) may be an outer vertex off the ray.
     - Theorem 2 gives a logarithmic bound on an anti-diagonal average, and divergence without a rate under a hypothesis.
     - None of these is a curvature bound at the diagonal or a diagonal lower bound of order $m^\alpha$.
   - The clause on $\mathrm{Exp}(1)$ is now restricted to an unbounded law, as asked. Its content is unchecked, because `N/h2-only/` is barred.
3. Issue 3, line 370. Repaired as asked; accepted. PV, Proposition 4.2(2), line 253, with Step 2 on line 258, proves that (H2) fails for $\mathrm{Ber}(p)$, $p\in(p_c,1)$. It does so by evaluating $\mathcal M_{m,\kappa,r_0}$ at $k_m=m+\lfloor um\rfloor$, which gives linear growth and hence failure for every $\alpha>0$.
4. Issue 4, lines 3, 362 and 386. Repaired as asked. The new argument in Step 4 is correct and accepted after the minor repairs in issues 1 and 2. I checked the following.
   - $g(m,m)-g(m,m-1)=2mf(\frac12)-(2m-1)f(\frac{m}{2m-1})=f(\frac12)+(2m-1)\big(f(\frac12)-f(\frac{m}{2m-1})\big)$.
   - $\frac{m}{2m-1}-\frac12=\frac{1}{2(2m-1)}$, and $\frac{m}{2m-1}\in(\frac12,\frac23]\subset[\frac14,\frac34]$ for $m\ge 2$. So the second term is at most $\frac12L_{\mathrm{lip}}$.
   - $\mathbb E[G_{(0,0),(m,m-1)}]=\mathbb E[G'_{(0,0),(m,m-1)}]+m_0$, which gives the bound by $D(m,m-1)+f(\frac12)-m_0+\frac12L_{\mathrm{lip}}$.
   - Since $D(m,m-1)\le D(2m-1)$, the bound $142M_0\sqrt{(2m-1)\log_2(4m-2)}$ follows.
   - For $\alpha>1/2$ the limit superior of $m^{-\alpha}(g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}])$ is at most $0<c_0$. This refutes the diagonal condition, and hence $\text{(H2}_\alpha\text{)}$.
   - Line 3 now reads "$\alpha\in(1/5,1/2]$", which matches.
   - Two defects remain: the scope sentence on line 362 now contradicts itself (issue 1), and the bound is used beyond the hypotheses under which Theorem 1 states it (issue 2).
5. Issue 5, line 318. Repaired as asked; accepted after the minor repair in issue 3.
6. Issue 6, lines 3 and 314. Repaired as asked; accepted. "Exact" is gone from line 3. Both comparisons there are now qualified as being on abstract pairs.
7. Issue 7, lines 330 and 372. Repaired as asked; accepted.
   - With the index $u_1+u_2$, the noise sums over $[u_1+u_2,w_1+w_2)$ and $[w_1+w_2,v_1+v_2)$ concatenate for every $u\le w\le v$ in $\mathbb Z^2$. Together with superadditivity of $g_0$, this gives superadditivity of $\widetilde G'$ on all of $\mathbb Z^2$.
   - A translation by $z$ shifts the index set by $z_1+z_2$, and $(\eta_m)_{m\in\mathbb Z}$ is i.i.d. So $\widetilde G'$ is translation invariant in law.
   - The counterexample of the fix check now gives $\eta_{-1}+\eta_0$ on both sides.
   - Step 1 is unchanged, because $u_1+u_2=|u|_1$ on $\mathbb Z_{\ge0}^2$.
8. Issue 8, lines 322 and 336. Repaired as asked; accepted.
9. Issue 9, line 156. Repaired as asked; accepted.
10. Issue 10, line 192. Repaired as asked; accepted. I checked the four conditions on $K_2^{\mathrm{ray}}$, and that the containment inequality follows from them.
    - First condition. $t_K^{\mathrm{ray}}\in[t_*-\tau_*,t_*]$ with $\tau_*=2r_*$, so $t_K^{\mathrm{ray}}>A=r_*$. Also $t_K^{\mathrm{ray}}+\delta_K^{\mathrm{ray}}<B$ for large $K$.
    - Second condition. $S_K^{\mathrm{ray}}\le 2W_K^{\mathrm{ray}}+1$, so it holds once $\frac12K\delta_K^{\mathrm{ray}}+2\le W_K^{\mathrm{ray}}$. Here $K\delta_K^{\mathrm{ray}}=O(K^{1/8})$ and $W_K^{\mathrm{ray}}\ge 3K^{3/4}$.
    - Third condition. The left side is of order $K^{-3/2}(\log(2K))^{-1/2}$, and $\delta_K^{\mathrm{ray}}$ is of order $K^{-7/8}(\log(2K))^{-1/8}$.
    - Fourth condition. It is immediate.
    - The containment inequality. By Lemma 2.2, line 103, $\mathcal G(t_K^{\mathrm{ray}},\delta_K^{\mathrm{ray}})\subset(t_K^{\mathrm{ray}}+\frac14\delta_K^{\mathrm{ray}},t_K^{\mathrm{ray}}+\frac34\delta_K^{\mathrm{ray}})$. The definitions of $v_1,w_1,v_2,w_2$ in Theorem 1(1), line 135, with $L_K$ replaced by $K$, then give:
      - $v_{1,1}-N_0t\in(\frac12K(t-t_K^{\mathrm{ray}})-\frac32,\frac12K(t-t_K^{\mathrm{ray}})]$;
      - $w_{1,1}-N_0t\in(\frac12K(t-t_K^{\mathrm{ray}})-\frac12,\frac12K(t-t_K^{\mathrm{ray}})+1)$;
      - the shifts $\pm S_K^{\mathrm{ray}}$ for $v_2$ and $w_2$.

      Since $S_K^{\mathrm{ray}}\ge 1$, every outer vertex obeys $|u_1-N_0t|\le\frac12K\delta_K^{\mathrm{ray}}+1+S_K^{\mathrm{ray}}$.
    - Hence $u_1/N_0\in(t-\frac14\delta_K^{\mathrm{ray}},t+\frac14\delta_K^{\mathrm{ray}})\subset(t_K^{\mathrm{ray}},t_K^{\mathrm{ray}}+\delta_K^{\mathrm{ray}})$.
11. Issue 11, line 158. Repaired as asked; accepted. Nakajima, Theorem 1.8, p. 4, assumes that $F$ is non-degenerate and $\mathbb E\tau_e<\infty$, and gives (1.7) for every $x\in\mathbb Z^d\setminus\{0\}$.
12. Issue 12, line 3. Repaired as asked; accepted.
13. Issue 13, Round 4 of the corrections file. Repaired as asked; accepted.

### Claim 2. No other line changed, and no changed line claims more than its proof gives

Accepted after the minor repair in issue 1.

- The thirteen changed lines are exactly the scope that Round 5 lists.
- Each changed line claims what is proved, with one exception. Line 362 says that part 4(a) "is not an obstruction" under $\mathbb P(\omega_0=b)<p_c$, and in the same sentence records that the diagonal condition fails for $\alpha>1/2$ for every nondegenerate bounded law, so in particular under $\mathbb P(\omega_0=b)<p_c$. Line 3 repeats the first half of that statement.

### Claim 3. Earlier claims, and remaining issues

Accepted.

- Every claim accepted in `checks/2026-12-06-nonrandom-fluct-fix-check.md` still stands at `3045178`.
- Outside Proposition 4.1(2), Theorem 4(4)(a) and Step 3 of Theorem 1, the changes are in attribution, scope wording, the index of the noise sum, and the explicit containment inequality. None of them alters a statement or a proof step that was accepted.
- No fatal or major issue remains. Issues 1 to 4 below are minor. Issue 4 predates this round.

## Issues

1. Minor. Line 362, the scope of Theorem 4(4)(a), and line 3.
   - What is wrong. The sentence "Under $\mathbb P(\omega_0=b)<p_c$, part 4(a) is not an obstruction to $\text{(H2}_\alpha\text{)}$: neither necessary condition is refuted for $\alpha\le 1/3$, while for every nondegenerate bounded law and every $\alpha>1/2$ the diagonal condition fails …" contradicts itself.
     - For $\alpha>1/2$, the diagonal necessary condition of part 4(a), together with the bound of Theorem 1(4), refutes $\text{(H2}_\alpha\text{)}$ also under $\mathbb P(\omega_0=b)<p_c$.
     - The sentence also leaves $\alpha\in(1/3,1/2]$ unaddressed, although nothing in NF refutes either condition there.
     - The heading of the bullet and the clause "while explaining why part 4(a) is not an obstruction under $\mathbb P(\omega_0=b)<p_c$" on line 3 make the same unrestricted claim.
     - The refutation for $\alpha>1/2$ is proved in Step 4 but stated only in the scope.
   - Repair.
     - On line 362, replace the sentence from "Under $\mathbb P(\omega_0=b)<p_c$, part 4(a) is not an obstruction" to "rather than from a barrier proved here." by: "For every nondegenerate bounded law and every $\alpha>1/2$, the diagonal condition fails by the bound $D(n)\le 142M_0\sqrt{n\log_2(2n)}$ proved in Step 3 of Theorem 1, so $\text{(H2}_\alpha\text{)}$ fails for every $\alpha>1/2$. Under $\mathbb P(\omega_0=b)<p_c$ and for $\alpha\le 1/2$, part 4(a) is not an obstruction to $\text{(H2}_\alpha\text{)}$: no result of this report refutes either necessary condition for $\alpha\le 1/2$; for the unbounded law $\mathrm{Exp}(1)$ both hold at $\alpha=1/3$ by `../h2-only/REPORT.md`, Theorem 3(1), which says nothing about bounded laws; and the threshold $\alpha>1/5$ comes only from `../h2-only/REPORT.md`, Theorem 2(3), rather than from a barrier proved here."
     - In the heading of that bullet, replace "is not an obstruction under $\mathbb P(\omega_0=b)<p_c$" by "is not an obstruction under $\mathbb P(\omega_0=b)<p_c$ for $\alpha\le 1/2$".
     - On line 3, replace "while explaining why part 4(a) is not an obstruction under $\mathbb P(\omega_0=b)<p_c$" by "while explaining why part 4(a) is not an obstruction under $\mathbb P(\omega_0=b)<p_c$ for $\alpha\le 1/2$".
     - On line 361, after the sentence ending "and $r_0\in(0,1)$.", add: "Moreover, for every nondegenerate bounded law, hypothesis $\text{(H2}_\alpha\text{)}$ fails at $\xi=(1/2,1/2)$ for every $\alpha>1/2$."
2. Minor. Lines 362 and 386, the use of the bound $D(n)\le 142M_0\sqrt{n\log_2(2n)}$ for every nondegenerate bounded law.
   - What is wrong.
     - Theorem 1, line 130, assumes $\mathbb P(\omega_0=b)<p_c$ and $t_*\in\mathcal E^{\mathrm{sup}}_{\mathrm{curv}}(F)$, and part 4 states the bound under these hypotheses. Line 362 cites "Theorem 1(4)" for every nondegenerate bounded law, which includes $\mathbb P(\omega_0=b)=p_c$.
     - The claim is true. Step 3 uses only (NF7), superadditivity, and Martin, Proposition 2.1(i) and Theorem 2.3. The proof of (NF7) on lines 59 to 63 uses only that the weights lie in $[0,M_0]$. In addition, PV, Lemma 4.1(1), line 186, states the same order for every nondegenerate law on $[0,M_0]$. But neither fact is said where the bound is used.
     - Also, "$\to 0$" on line 386 needs the lower bound $g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}]\ge 0$, which is not written. The refutation needs only the limit superior.
   - Repair.
     - On line 386, after "proved in Step 3 of Theorem 1", insert: ", whose proof uses only (NF7), superadditivity, and Martin, `arXiv:math/0301055v4`, Proposition 2.1(i) and Theorem 2.3, where (NF7) uses only that the weights lie in $[0,M_0]$; so the bound holds for every nondegenerate bounded law, and the same order is `../power-variance/REPORT.md`, Lemma 4.1(1), (PV16)".
     - On the same line, replace "shows that $m^{-\alpha}(g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}])\to 0$ whenever $\alpha>1/2$" by "shows that $\limsup_{m\to\infty}m^{-\alpha}(g(m,m)-\mathbb E[G_{(0,0),(m,m-1)}])\le 0<c_0$ whenever $\alpha>1/2$".
     - The repair of issue 1 already replaces "of Theorem 1(4)" on line 362 by "proved in Step 3 of Theorem 1".
3. Minor. Line 318, Step 2 of the proof of Proposition 4.1, both pairs.
   - What is wrong. Line 314 restricts the pairs to fluctuation families with $|Y_z|\le M_0|z|_1$.
     - The first pair satisfies this only "once $|z|_1\ge M_0^{-3/2}$". So for $M_0<2^{-2/3}\approx 0.63$ it fails at $|z|_1=2$ and is not in the class.
     - The converse pair has $|Y_z|\le|z|_1^{1/3}$ with the same gap, and the step does not mention it.

     Setting $Y_z:=0$ at small $|z|_1$ changes none of the following, because each is a limit along $z=n(1,1)$ or holds trivially for $Y_z=0$:
     - the exponents $\underline\chi_p$ and $\overline\chi_p$;
     - (NF23);
     - the divergence of $\operatorname{Var}(Y_z)$.
   - Repair.
     - At the start of Step 2, insert "Put $n_M:=\max(2,M_0^{-3/2})$."
     - Replace "Pair $f_1$ with independent $Y_z:=|z|_1^{1/3}\varepsilon_z$, $|z|_1\ge 2$," by "Pair $f_1$ with independent $Y_z:=|z|_1^{1/3}\varepsilon_z\mathbf 1_{\{|z|_1\ge n_M\}}$, $|z|_1\ge 2$,".
     - Replace "Then $\|Y_z\|_p=|z|_1^{1/3}$ for every $p>0$" by "Then $\|Y_z\|_p=|z|_1^{1/3}$ for every $p>0$ and $|z|_1\ge n_M$".
     - Replace "and $|Y_z|\le M_0|z|_1$ once $|z|_1\ge M_0^{-3/2}$" by "and $|Y_z|\le M_0|z|_1$ for every $z$".
     - In the converse, replace "defined for $|z|_1\ge 2$ by" by "defined for $|z|_1\ge n_M$ by".
     - After "$\mathbb P(Y_z=0)=1-|z|_1^{-1/4}$", add "and by $Y_z:=0$ for $2\le|z|_1<n_M$".
     - Replace "Then $|Y_z|\le|z|_1^{1/3}$ almost surely" by "Then $|Y_z|\le|z|_1^{1/3}\le M_0|z|_1$ almost surely".
4. Minor. This issue predates this round. Line 310: "We next settle the exact pairwise comparisons between Theorem 3 and both …".
   - What is wrong. Proposition 4.1 compares hypotheses on abstract pairs. It states that separation on last-passage laws remains open. "Settle" and "exact" claim more. This round removed "exact" from line 3 for the same reason.
   - Repair. Replace the sentence by "We next compare the hypotheses and the conclusion exponents of Theorem 3 with those of `../brownian-limit/REPORT.md`, Theorem 1, and of Auffinger, Damron, and Hanson, `arXiv:1511.03262v2`, Theorem 3.19, p. 54."

There are no fatal or major issues.

## What remains open or unchecked

- Not opened, because the brief bars them: `N/h2-only/` and `N/brownian-limit/`. So the following are unchecked:
  - the definition of $\text{(H2}_\alpha\text{)}$ and the range of $\alpha$ it allows;
  - the claim that both necessary conditions hold for $\mathrm{Exp}(1)$ at $\alpha=1/3$ by h2-only Theorem 3(1);
  - the origin of the threshold $1/5$ in h2-only Theorem 2(3);
  - the hypotheses (BL9), (BL10) and (BL14) of Proposition 4.1(1).

  For these I relied on the restatement on PV line 249 and on the earlier referee reports.
- Not rechecked: the unchanged parts of NF beyond the lines listed above. For them I relied on the earlier referee reports.
- Checked against the working-tree PDFs, because the PDFs are not in the commit.
- Mathematically open, as NF states:
  - a fixed-direction power-law lower bound on $g(n\xi)-\mathbb EG_{0,n\xi}$ for a bounded law with $\mathbb P(\omega_0=b)<p_c$;
  - $\text{(H2}_\alpha\text{)}$ for $\alpha\in(1/5,1/2]$;
  - whether the gain $\frac12\mathbb E|X_+-X_-|$ is bounded at $\chi=1/2$ for i.i.d. planar last-passage percolation;
  - subdiffusive concentration for a bounded non-integrable law;
  - separating the hypothesis sets of Proposition 4.1 on actual last-passage laws.

Referee report complete.
