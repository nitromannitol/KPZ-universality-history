# Second check of the fixes to result 10

Independent referee in a fresh context, 2026-12-07, following `scripts/suna/briefs/2026-12-06-referee-final-15-10.md`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. Result 10 is `N/h2-only/REPORT.md`. Line numbers refer to that file at commit `1aa3e82` unless a line is marked as at `9fa5f73`. I did not open `log.md`, `PROMPT.md`, `code/`, `data/`, `figures/`, `.build/`, `N/fixes/`, or any other file the brief excludes.

## What I checked

1. The report. `N/h2-only/REPORT.md` at `1aa3e82`, 441 lines, against `9fa5f73`, 439 lines. I compared the two line by line and word by word on every changed line.
   - Changed lines at `1aa3e82`: 3, 242, 316, 328, 332, 339, 341, 343, 344, 348, 354, 366, 378, 380, 384, 386, 388, 390 and 416. At `9fa5f73` these are lines 3, 242, 316, 328, 332, 339, 341, 343, 344, 348, 352, 364, 376, 378, 382, 384, 386, 388 and 414.
   - Added lines: 349, which is blank, and 350, the new paragraph "Where each part comes from". No line was removed.
   - Unchanged lines I read because the changes depend on them: 11, which is (HO1); 13, which is (H2); 71, which defines $\alpha(n)$; 223 and 227, which define $\mu_\infty$, $g_\infty$, $g_K$ and $\mu_K$; 318 to 390, which is all of Section 5; and 437 to 441.
2. The corrections file. `N/h2-only/corrections-2026-12-06.txt` at `1aa3e82`, section "Round 6, fix delta check".
3. The fix check `checks/2026-12-06-h2-only-fix-check.md` at `1aa3e82`, in full.
4. `AGENTS.md` and `writing-style.md` at `1aa3e82`.
5. Sources. The version is as printed on the first page; the hex string is the start of the SHA-256 of the PDF.
   - Bradley, *Basic properties of strong mixing conditions. A survey and some open questions*, Probab. Surveys 2 (2005) 107 to 144, `arXiv:math/0511078v1`, 3 Nov 2005, `8ac44a47`: (1.5), p. 108; (1.11), p. 109; Theorems 3.1 and 3.2, p. 118.
   - Bradley, *On a boundary of the central limit theorem for strictly stationary, reversible Markov chains*, `arXiv:2411.03528v1`, 5 Nov 2024, `88aa9014`: Remark 2.6(A), pp. 4 to 5; Remark 2.6(B), p. 5; reference [8].
   - Neither Bradley paper is in `N/sources/`. I read the copies in `~/.cache/lpp-referee-sources/bradley2005/` and `~/.cache/lpp-referee-sources/bradley2022/`, after checking the identifier and date on the first page. The hash prefixes agree with those the fix check recorded.
   - Martin, `arXiv:math/0301055v4`, `0da40b57`, from `N/sources/`: Proposition 2.1(i), p. 4.
   - Not opened: Davydov (1973), Ibragimov and Linnik (1971), and Dauvergne and Virág, `arXiv:2104.08210v4`, whose locator did not change.
6. I ran no numerics.

## Verdicts

### Claim 1. Each repair asked for

Accepted after the minor repairs of issues 1 to 3. All seven issues of the fix check are repaired, five of them exactly as asked.

1. **Issue 1, Step 4, line 390.** Repaired as asked, with the referee's text, and extended; the extension is checked under claim 2.
   - At $k=m$ we have $\mathcal M^{(\infty)}_{m,\kappa,r_0}\ge G^{(\infty)}_{(0,0),(m,m-1)}-4m$, since $\mu_\infty=2$.
   - $G^{(\infty)}_{(0,0),(m,m-1)}\ge G'^{(\infty)}_{(0,0),(m-1,m-1)}$: a maximizing path to $(m-1,m-1)$, followed by the step to $(m,m-1)$, adds the weights at $(m-1,m-1)$ and $(m,m-1)$, which are nonnegative.
   - Martin, Proposition 2.1(i), p. 4, gives $m^{-1}\mathbb E[G'^{(\infty)}_{(0,0),(m-1,m-1)}]\to g_\infty(1,1)=4$.
   - Hence $\liminf_m m^{-1}\mathbb E[\mathcal M^{(\infty)}_{m,\kappa,r_0}]\ge 0$, as stated.
2. **Issue 2, lines 378 and 380.** Repaired as asked, with the referee's text. The display is correct. Here $\|\cdot\|_{\mathrm{TV}}=1-\sum\min$, which is half the $\ell^1$ distance.
   - By the Markov property, $\mathbb P(A_i\cap B_k)-\mathbb P(A_i)\mathbb P(B_k)=\mathbb E[\mathbf 1_{A_i}((Q_{\mathrm{ren}}^ng_{B_k})(\widetilde W_0)-\nu_{\mathrm{ren}}(g_{B_k}))]$.
   - Since $g_{B_k}\ge0$ and $\sum_kg_{B_k}\equiv1$, we get $\sum_k|(Q^n_{\mathrm{ren}}(x,\cdot)-\nu_{\mathrm{ren}})g_{B_k}|\le2\|Q^n_{\mathrm{ren}}(x,\cdot)-\nu_{\mathrm{ren}}\|_{\mathrm{TV}}$.
   - Summing over $i$ and $k$ and halving gives $\beta(n)\le\sum_x\nu_{\mathrm{ren}}(x)\|Q^n_{\mathrm{ren}}(x,\cdot)-\nu_{\mathrm{ren}}\|_{\mathrm{TV}}$.
   - $\alpha(n)\le\beta(n)$ follows from $2\alpha\le\beta$, Bradley (2005), (1.11), p. 109.
   - However, $\beta(n)$ is not defined anywhere in the report (issue 1).
3. **Issue 3, line 350.** Repaired as asked, placed between the statement of Theorem 4 and its proof. The author added "not checked directly" after the locator of Bradley (2005) and a serial comma. I checked every attribution against the sources.
   - Bradley (2005), Theorem 3.1, p. 118: for a strictly stationary finite-state Markov chain, irreducibility and aperiodicity are equivalent to $\alpha(n)\to0$ and to $\psi(n)\to0$, and "the mixing rates are (at least) exponentially fast". Since $\beta\le\phi\le\frac12\psi$ by (1.11), $\phi$-mixing at an exponential rate follows.
   - Bradley (2005), Theorem 3.2, p. 118: for countable-state chains, irreducibility and aperiodicity are equivalent to $\beta(n)\to0$.
   - Bradley (2024), Remark 2.6(B), p. 5, describes Davydov [8, Example 2]: bounded, strictly stationary, countable-state Markov chains whose suitably normalized partial sums converge to a symmetric stable law of index in $(1,2)$, with $\alpha(n)\le\beta(n)=O(n^{-1+\varepsilon})$. Reference [8] is Davydov, *Mixing conditions for Markov chains*, Theory Probab. Appl. 18 (1973) 312 to 328.
   - The chain of part 2 is irreducible and aperiodic, since its block lengths $L_{\mathrm{blk}}$ and $L_{\mathrm{blk}}+1$ are coprime. The chain of part 4 is irreducible and aperiodic by the fix check, verdict 2(b).
   - The storage of the two Bradley papers is issue 3.
4. **Issue 4, lines 3, 332 and 343.** Repaired as asked, with the referee's text. At line 343 the author added "not checked directly" after the locator of Bradley (2024), which marks that Ibragimov's theorem is taken from Bradley's statement.
   - Bradley (2024), Remark 2.6(A), states Ibragimov's theorem as follows. For a bounded, strictly stationary, mean-zero sequence with $\sum_n\alpha(n)<\infty$, the series $\sigma^2=\mathbb EX_0^2+2\sum_n\mathbb E X_0X_n$ converges absolutely in $[0,\infty)$, and if $\sigma^2>0$, then $n^{-1/2}\sigma^{-1}S_n$ converges to $\mathcal N(0,1)$.
   - When $\sigma^2=0$, absolute convergence gives $\operatorname{Var}(S_n)/n\to0$. So "convergence of $n^{-1/2}S_n$ to a centered normal law" is correct if the degenerate law is included.
   - The conclusion drawn, that the mixing rate of the example is not summable, needs only that $\operatorname{Var}(S_n)/n$ stays bounded. That contradicts $\operatorname{Var}(\widehat S_n)\ge\frac{4a_\tau}{3\mu_\tau}n^{3/2}$.
   - The statement begins on p. 4 and ends on p. 5 (issue 3).
5. **Issue 5, line 416.** Repaired as asked, with the referee's text.
6. **Issue 6, lines 242 and 316.** Repaired as asked. At line 316 the author also moved the range "once $m\ge(2r_0)^{-4}$" from the preceding sentence into the new one, which now begins "For every $m\ge\max(16,(2r_0)^{-4})$". I rechecked the argument.
   - For $\kappa_1\ge\frac12$, $\varphi_m(k)+\frac{\kappa_1}mj^2$ increases in $j$, so $|K^*_{m,\kappa_1}-m|=\lfloor r_0m\rfloor$.
   - For $\kappa_1\in(0,\frac12)$, the function is strictly concave in $j$ with real maximizer $j_*=m^{3/4}/(4(\frac12-\kappa_1))\ge\frac12m^{3/4}$. So every discrete maximizer has $|K^*_{m,\kappa_1}-m|\ge\min(\lfloor r_0m\rfloor,\lfloor j_*\rfloor)$.
   - $\lfloor r_0m\rfloor\ge r_0m-1\ge\frac12m^{3/4}-1$ if and only if $m\ge(2r_0)^{-4}$, and $\lfloor j_*\rfloor\ge\frac12m^{3/4}-1$ always.
   - $\frac12m^{3/4}-1\ge8^{-1/2}m^{3/4}$ if and only if $m^{3/4}\ge(\frac12-8^{-1/2})^{-1}<6.83$, which holds for $m\ge16$ since $16^{3/4}=8$.
   - Squaring gives $m^{-4/3}(K^*_{m,\kappa_1}-m)^2\ge\frac18m^{1/6}$. The statement at line 242 has the same range.
7. **Issue 7.** Repaired as asked, item by item.
   - Line 328 defines $\mathcal H_0$ and $\mathcal H_n^+$.
   - Line 354 uses $\rho_0$, $\rho_1$, $\bar q$ and $\bar r$ throughout. No use of $r_0$, $r_1$, $q$ or $r$ in their old roles remains in the paragraph.
   - Line 366 has the referee's text on $E_0$ and $E'$.
   - $c_1$, $a_0$ and $M_n$ are now $c_{\mathrm{ren}}$, $a_\tau$ and $J_n$ at lines 339, 341, 343, 378, 384, 386 and 388. None of the old symbols remains in Theorem 4(4) or Step 4, and $\widehat X_j+1\in\{0,2\}$ is written as asked.
   - Line 344 extends $g_K$ and $\mu_K$ to every $K>0$, with a doubled quantifier (issue 2).
   - $m'_1$ is now $m_{\mathrm{low}}$ at lines 348 and 390.
   - "any" is replaced at the four flagged places, lines 316, 354, 388 and 390, and at two more places on line 378. Four other occurrences remain (issue 4).

### Claim 2. No other line changed, and no changed line claims more than its proof gives

Accepted after the minor repair of issue 5. Every changed line lies within the scope stated in Round 6. Two changes, at lines 348 and 390, go beyond the repairs asked for. Both are correct.

- **(a) The bound $\widetilde{\mathcal M}_m$.** It is defined as $\max_{|k-m|\le r_0m}(G^{(\infty)}_{(0,0),(k,m-1)}-\mu_K(k+m)+\frac\kappa m(k-m)^2)$. The report states $\liminf_m m^{-1}\mathbb E[\widetilde{\mathcal M}_m]\ge2e^{-K}$, and, at $r_0=\frac12$, $\mathbb E[\widetilde{\mathcal M}_m]>0$ for every $m\ge\max(m_{\mathrm{low}},C_{\mathrm{dom}}e^{3K/2})$. The constant changes from $C_{\mathrm{dom}}=(\frac25C_{\mathrm{low}})^{3/2}+1$ to $(\frac12C_{\mathrm{low}})^{3/2}+1$. This is the bound the fix check offered in its last section. I checked each step.
  - $\mathcal M^{(K)}_{m,\kappa,r_0}\le\widetilde{\mathcal M}_m$ term by term, because $G^{(K)}\le G^{(\infty)}$. So $\widetilde{\mathcal M}_m$ is the smallest upper bound that the pointwise comparison gives.
  - $\widetilde{\mathcal M}_m\le\mathcal M^{(\infty)}_{m,\kappa,r_0}+(2+r_0)(\mu_\infty-\mu_K)m$, because $k+m\le(2+r_0)m$. This gives the inequality $\mathbb E[\mathcal M^{(\infty)}_{m,\kappa,1/2}]+\frac52(\mu_\infty-\mu_K)m\ge\mathbb E[\widetilde{\mathcal M}_m]$ at line 390.
  - Evaluating at $k=m$ gives $\liminf_m m^{-1}\mathbb E[\widetilde{\mathcal M}_m]\ge g_\infty(1,1)-2\mu_K=2(\mu_\infty-\mu_K)\ge2e^{-K}$, by item 1 of claim 1 and (HO27).
  - $\mathbb E[\widetilde{\mathcal M}_m]\ge-C_{\mathrm{low}}m^{1/3}+2e^{-K}m$, which is positive if and only if $m>(\frac12C_{\mathrm{low}})^{3/2}e^{3K/2}$. The condition $m\ge C_{\mathrm{dom}}e^{3K/2}$ gives this.
  - The new $C_{\mathrm{dom}}$ is larger than the old one, so the earlier claim for $\mathcal M^{(\infty)}_{m,\kappa,1/2}+\frac52(\mu_\infty-\mu_K)m$ still holds with it.
  - The notation $\widetilde{\mathcal M}_m$ suppresses the dependence on $K$, $\kappa$ and $r_0$. The sentence fixes all three, so no ambiguity results.
- **(b) The scope of the second bullet of Theorem 4(4).** The scope now says "via the pointwise comparison $G^{(K)}\le G^{(\infty)}$ alone" in place of "of Theorem 3(2)". (a) justifies this. (H2), line 13, needs $\limsup_mm^{-1/3}\mathbb E[\mathcal M_{m,\kappa,r_0}]<0$ for some $\kappa>0$ and $r_0\in(0,1)$. Every bound obtained from the comparison alone is at least $\widetilde{\mathcal M}_m$, whose mean is positive for all large $m$ at every $\kappa\ge0$ and $r_0\in(0,1)$. Line 3 already said that pointwise domination "cannot establish asymptotic (H2)". Before this round that sentence claimed more than the scope; now the two agree. The corrections file records (a) but not (b) (issue 5).

The other changed lines claim no more than before.
- Lines 3 and 332 restrict the scope of Theorem 4(2).
- Line 343 adds a cited fact and a correct consequence.
- Line 350 attributes known results.
- Line 416 removes an unproved sentence.
- Line 350 ends "The explicit constants, the bound (HO26), and the bound (HO27) are new as stated". This is the fix check's text. I did not search the literature for it.

### Claim 3. The earlier verdicts, and remaining issues

Accepted after the minor repairs of issues 1 to 5.

- Every claim the fix check accepted in its verdicts 1 to 5 and 7 still stands at `1aa3e82`. Theorem 4(2) changed only in names, a definition and its scope sentence. In Theorem 4(4), the proofs changed only in names, in the $\beta(n)$ step and in the addition of $\widetilde{\mathcal M}_m$. Theorem 3(3) now has an explicit range of $m$.
- Result 9, the subject of the fix check's verdict 6, is not changed by commit `1aa3e82`, and the brief does not ask me to check it.
- No fatal or major issue remains.

## Issues

1. **Minor. Lines 378 and 380, the coefficient $\beta(n)$.**
   - Problem: the display bounds $\beta(n)$, and Theorem 4(4) and line 3 say "$\beta$-mixing", but the report never defines $\beta(n)$. Line 71 defines only $\alpha(n)$.
   - Repair: at line 378, replace "and $(B_k)$ of $\Omega$ in $\sigma(\widetilde W_j:j\ge n)$ with" by "and $(B_k)$ of $\Omega$ in $\sigma(\widetilde W_j:j\ge n)$, which define the absolute regularity coefficient $\beta(n):=\sup\frac{1}{2}\sum_i\sum_k|\mathbb P(A_i\cap B_k)-\mathbb P(A_i)\mathbb P(B_k)|$ of Bradley, `arXiv:math/0511078v1`, equation (1.5), p. 108, with $2\alpha(n)\le\beta(n)$ by its equation (1.11), p. 109, and with".
2. **Minor (wording). Line 344.**
   - Problem: "For every real $K>0$, with $g_K$ and $\mu_K:=\frac{1}{2}g_K(1,1)$ defined as in Theorem 3(2) for every real $K>0$," states the quantifier twice.
   - Repair: replace "defined as in Theorem 3(2) for every real $K>0$," by "defined as in Theorem 3(2), which states them only for $K\ge 1$,".
3. **Minor. Lines 343 and 350, and `N/sources.md`.**
   - Problem: the two Bradley papers are cited by arXiv identifier, but they are not stored in `N/sources/` or listed in `N/sources.md`, whose first line says that every paper cited in `REPORT.md` is stored there. The report marks both "not checked directly". I checked every locator, items 3 and 4 of claim 1, and all are correct, except that Ibragimov's theorem in Remark 2.6(A) runs from p. 4 to p. 5.
   - Repair:
     - Store `arXiv:math/0511078v1` and `arXiv:2411.03528v1` in `N/sources/`.
     - Add two rows to `N/sources.md`, with the locators "(1.5), p. 108; (1.11), p. 109; Theorems 3.1 and 3.2, p. 118" and "Remark 2.6(A), pp. 4 to 5; Remark 2.6(B), p. 5; reference [8]".
     - At line 350, delete ", not checked directly" after "p. 118", and keep it after the locator of Davydov's example.
     - At line 343, replace "Remark 2.6(A), p. 4, not checked directly," by "Remark 2.6(A), pp. 4 to 5, which quotes Ibragimov and Linnik, Theorem 18.5.4, not checked directly,".
4. **Minor (wording). Lines 3, 312, 348 and 360.**
   - Problem: four occurrences of "any" remain, which `writing-style.md`, Section 5, excludes. They are "at any fixed $K>0$" at lines 3 and 348, "fix any $\kappa\in(0,\kappa_1]$" at line 312, and "any contiguous sub-interval" at line 360.
   - Repair: "at each fixed $K>0$" at lines 3 and 348, "fix an arbitrary $\kappa\in(0,\kappa_1]$" at line 312, and "every contiguous sub-interval" at line 360.
5. **Minor. `N/h2-only/corrections-2026-12-06.txt`, Round 6.**
   - Problem: the list omits two changes. At line 348, the scope changed from "via the pointwise comparison $G^{(K)}\le G^{(\infty)}$ of Theorem 3(2)," to "via the pointwise comparison $G^{(K)}\le G^{(\infty)}$ alone,". At line 378, two further occurrences of "any" were replaced. The list also gives the Section 6 line as 414, which is 416 at `1aa3e82`. `writing-style.md`, Section 7, requires every change to be listed.
   - Repair:
     - Under Issue 1, add "At line 348 the scope now reads 'via the pointwise comparison $G^{(K)}\le G^{(\infty)}$ alone', justified by the bound $\widetilde{\mathcal M}_m$."
     - Under Issue 7, add "Two further occurrences of 'any' at line 378 were replaced by 'an arbitrary'."
     - Replace "(line 414)" by "(line 416)".

## What remains open or unchecked

- **Unopened sources.** Davydov (1973) and Ibragimov and Linnik (1971). The statements about them rest on Bradley (2024), Remark 2.6, as the report now says.
- **Literature.** I did not search for an earlier statement of (HO26) or (HO27). The sentence at line 350 calling them "new as stated" rests on the fix check, which did not search either for (HO27).
- **Unchanged lines.** Not re-refereed. Their acceptance rests on the referees C1 and C2, the three delta checks and the fix check. That includes the bound $\mathbb E[G^{(\infty)}_{(0,0),(m,m-1)}]-4m\ge-C_{\mathrm{low}}m^{1/3}$ from `arXiv:2104.08210v4`, Theorem 1.7, which the fix check accepted.
- **Mixing rate uniform over the class.** Whether an inequality of the form (HO5) without the factor $d+1$ holds for bounded strongly mixing sequences with a mixing rate uniform over the class is still not settled by Theorem 4(2), as its new scope sentence says.
- **Labels.** This report marks nothing refereed. Result 10 is accepted after the minor repairs of issues 1 to 5.

Referee report complete.
