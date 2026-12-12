# Final check of result 11, `N/power-variance/REPORT.md`

Independent referee in a fresh context, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-final-11-12-13.md`. Here `N` is `work/numerics-busemann-brownian/neon-open-questions` and PV is `N/power-variance/REPORT.md`. Nothing in this report marks a result as refereed.

## What I checked

- Version. Commit `3045178`. Every repository file was read with `git show 3045178:<path>`. PV has 378 lines at this commit.
- Lines read in full:
  - lines 236 to 264: the end of the proof of Theorem 3, the definitions of (H1), (H2) and (BL17), Proposition 4.2 and its proof;
  - lines 270 to 306: the statement of Theorem 4, its attribution, and Steps 1 and 2 of its proof;
  - line 354, Experiment 2C.

  To check the definitions that the changed lines use, I also read lines 3, 9 and 11 for $G$, $G'$ and $g$, line 63 for $k_*(m)$ in Theorem 1(3), and line 186 for the hypotheses of Lemma 4.1.
- Changes. I compared PV with commit `9992d8f` by line diff and word diff.
  - The changed lines are 249, 256, 258, 264, 304 and 354. The line numbering is unchanged, and every other line is identical.
  - In `N/power-variance/corrections-2026-12-06.txt`, the diff shows the Round 5 change on line 123 and the appended section "Round 7, second fix check of 2026-12-07", nothing else.
- Records. I read:
  - Round 7 of the corrections file;
  - issues 1 to 8 of `checks/2026-12-06-power-variance-fix-check-2.md`;
  - `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at `3045178`.
- Sources. The PDFs in `N/sources/` are not tracked at `3045178`: `git ls-tree` lists no file there. I therefore read the working-tree copies:
  - Peligrad and Utev, `arXiv:math/0406606v2`, 12 April 2005: Theorem 1.1 and condition (1), pp. 1 to 2. There $S_n=\sum_{i=1}^nX_i$ and $\mathcal F_0=\sigma(X_i:i\le 0)$.
  - Bradley, `arXiv:math/0511078v1`, 3 November 2005, Probab. Surveys 2 (2005), 107 to 144: Theorem 3.2. In the extracted text it lies between the page markers 118 and 119, so it is on p. 118.
  - Martin, `arXiv:math/0301055v4`, 6 April 2005:
    - the definition of $T(z_1,z_2)$ on pp. 3 to 4, which excludes the final point and includes the initial point;
    - Proposition 2.1(i), p. 4.
- Numerics. One line of arithmetic under `nice -n 10`, stored outside the repository. It checked the ratio $2\sqrt2$ at $m=1$. No verdict rests on it.
- Not opened: every file the brief bars, in particular `N/brownian-limit/` and `N/h2-only/`.

## Verdicts

### Claim 1. Each repair, one entry per issue

Accepted after the minor repairs in issues 1 and 2.

1. Issue 1, line 249. Repaired as asked; accepted.
   - The text is the proposed wording.
   - The index shift is correct. Write $S_n^+:=\sum_{j=1}^nX_j$, the sum used by Peligrad and Utev. Then $S_n=S_n^+-X_n+X_0$. So the two conditional norms differ by at most $\|\mathbb E[X_n\mid\mathcal H_0]\|_2+\|X_0\|_2\le 2\|X_0\|_2$, and $\sum_nn^{-3/2}\cdot2\|X_0\|_2<\infty$.
   - Their $\mathcal F_0$ is $\mathcal H_0$.
   - Unchecked: the clause "`../brownian-limit/REPORT.md`, Section 4, imposes it on the diagonal increments". That file is barred. The clause is the wording the previous referee proposed after reading that section.
2. Issue 2, line 256. Repaired as asked; accepted. I checked the following.
   - $L_1=2$. So $n>L_1$ forces $s_0\ge 2$ and $L_{s_0-1}<n$.
   - The ratio $w_{m+1}\sqrt{L_{m+1}}/(w_m\sqrt{L_m})=(\frac{m}{m+1})^2\,2^{(3m^2+3m+1)/2}$ equals $2\sqrt2$ at $m=1$ and increases in $m$. So each term is at least twice the previous one, and $\sum_{m<s_0}w_m\sqrt{L_m}\le 2w_{s_0-1}\sqrt{L_{s_0-1}}\le 2w_{s_0-1}\sqrt n$.
   - Since $w_{s_0-1}\to 0$ and $\sum_{m\ge s_0}w_m\to 0$, both terms are $o(\sqrt n)$. With $b_k\to 1$ this gives $\operatorname{Var}(S_n)/n\to 1$.
3. Issue 3, line 256. Repaired as asked; accepted after the minor repair in issue 2.
   - Bradley, Theorem 3.2, p. 118, states that for a strictly stationary countable-state Markov chain, being irreducible and aperiodic is equivalent to $\beta(n)\to 0$.
   - For the renewal-sign chain, $\pi(r,e)>0$ at every state, because $\mathbb P(\tau_1=k)>0$ for every $k\ge 1$. So the support is the whole state space.
   - The chain is irreducible: it moves from $(r,e)$ down to $(0,e)$, and from $(0,e)$ to every $(k-1,e')$.
   - It is aperiodic, because $(0,e)\to(0,e)$ has probability $\frac12\mathbb P(\tau_1=1)>0$.
   - The same holds for the law $a_{\log}k^{-2}(\log(k+2))^{-2}$ of Step 3.
   - The connective "equivalently" is wrong; see issue 2.
4. Issue 4, line 258. Repaired as asked; accepted.
   - Line 9 defines $G'_{u,v}:=G_{u,v}-\omega_v$. This is Martin's $T(u,v)$.
   - The lower comparison: $G'_{0,(a,m-1)}\le G_{(0,0),(a,m-1)}\le G_{(0,0),(k_m,m-1)}$ with $a=\lfloor(1+u)(m-1)\rfloor\le k_m$, because the weights are nonnegative.
   - The upper comparison: a path to $(k_m,m-1)$ extended by one step up gives $G_{(0,0),(k_m,m-1)}\le G'_{0,(k_m,m)}$.
   - Notation: $k_m=\lfloor(1+u)m\rfloor$ agrees with $k_m=m+\lfloor um\rfloor$, defined earlier in the step, because $m$ is an integer.
   - Both outer terms have the form $T(\lfloor nx\rfloor)$, with $x=(1+u,1)$ and $n=m-1$ or $n=m$. So Martin, Proposition 2.1(i), with convergence in $L^1$, gives the limit $g(1+u,1)$ after division by $m$.
   - Hence the limit is $\kappa u^2>0$ and (H2) fails.
   - "Alternatively" is correct.
5. Issue 5, lines 256 and 264. Repaired as asked; accepted.
   - No $\xi_k$ remains on line 256. $\vartheta$ occurs only on line 256, and $J_m$ only on line 264.
   - The bare $J$ in the proof of Theorem 3 and in Theorem 4(2) carries no subscript and belongs to other proofs. I do not count it as a clash.
6. Issue 6, Round 5 of the corrections file. Repaired as asked; accepted.
7. Issue 7, line 354. Repaired as asked; accepted. "Exact" and "sharp" are gone from the Experiment 2C sentences. The issue concerned only 2C.
8. Issue 8, line 304. Repaired as asked in Step 1; accepted after the minor repair in issue 1.
   - Step 1 now uses $k_\rho$ throughout, and its content is unchanged. I rechecked it:
     - $k_\rho$ lies in the window $|k-\rho m|\le r_0m$ once $r_0m\ge 1$;
     - $\Delta_m(k_\rho)\le\mu_2/\rho$;
     - $\limsup_mm^{-\alpha}(g-\mathbb EG)\ge-\liminf_mm^{-\alpha}\mathbb E[\mathcal M^{(\xi)}_{m,\kappa,r_0}]\ge c_0$.
   - The statement of Theorem 4(1) still sets $k_*(m):=\lfloor\rho m\rfloor$ on line 273 and uses $k_*(m)$ in (PV19) on line 275. So the clash with Theorem 1(3) that issue 8 described remains in the statement, and the statement and its proof now name the same point differently.

### Claim 2. No other line changed, and no changed line claims more than its proof gives

Accepted.

- The six changed lines are exactly the scope that Round 7 lists.
- Each change is of one of four kinds: an attribution, an added proof step, a rename, or deleted evaluative words. None adds a claim.
- The entries of Round 7 describe the changes accurately.

### Claim 3. Earlier claims, and remaining issues

Accepted.

- Every claim accepted in `checks/2026-12-06-power-variance-fix-check-2.md` still stands at `3045178`.
- Proposition 4.2, parts 1 to 3, has the same statement as before. Steps 1 and 2 are the same arguments, with the two compressed steps now written out.
- Theorem 4(1) is unchanged in content.
- No fatal or major issue remains. Issues 1 and 2 below are minor.

## Issues

1. Minor. Lines 273 and 275, the statement of Theorem 4(1) and (PV19).
   - What is wrong. The statement still says "setting $k_*(m):=\lfloor\rho m\rfloor$ gives (PV19)". This redefines the deterministic maximizer $k_*(m)$ of Theorem 1(3), line 63. Step 1, line 304, now calls the same point $k_\rho$.
   - Repair. On line 273, replace "then setting $k_*(m):=\lfloor\rho m\rfloor$ gives" by "then setting $k_\rho:=\lfloor\rho m\rfloor$ gives". On line 275, replace both occurrences of $k_*(m)$ in (PV19) by $k_\rho$.
2. Minor. Line 256, Step 1 of the proof of Proposition 4.2, the words "; equivalently, by `arXiv:math/0511078v1`, Theorem 3.2, p. 118,".
   - What is wrong. The citation gives a second proof that $\beta(n)\to 0$. It does not state something equivalent to the preceding sentence. This is the reason issue 4 replaced "Equivalently" by "Alternatively" on line 258.
   - Repair. Replace "; equivalently, by" by "; alternatively, by".

There are no fatal or major issues.

## What remains open or unchecked

- Not opened, because the brief bars them: `N/brownian-limit/REPORT.md` and `N/h2-only/REPORT.md`. For the following, I relied on `checks/2026-12-06-power-variance-fix-check-2.md`:
  - the attribution of (H1) to `../brownian-limit/REPORT.md`, Section 4;
  - the definitions of (H2) and (BL17);
  - the citation of `../h2-only/REPORT.md`, Theorem 4(4), for the renewal-sign chain.
- Not rechecked: the unchanged parts of PV beyond the definitions used by the changed lines. For them I relied on the earlier referee reports.
- Checked against the working-tree PDFs, because the PDFs are not in the commit.
- Mathematically open, as Proposition 4.2 states:
  - whether some bounded i.i.d. last-passage law has Busemann increments with (U1) or (U2) but without (H1);
  - whether (H2) implies (H1), (U1), (U2) or (U3);
  - whether (H1) and (U3) are comparable for a last-passage law.

Referee report complete.
