# Second fix check of result 11, `N/power-variance/REPORT.md`

Independent referee in a fresh context, 2026-12-07. Here `N` is `work/numerics-busemann-brownian/neon-open-questions`. Nothing in this report marks a result as refereed.

## What I checked

- Version. Commit `9992d8f`, file `N/power-variance/REPORT.md`, 378 lines, read in full with `git show 9992d8f:<path>`.
- Changes. I compared it word by word with commit `9fa5f73`. There are twelve hunks. In new line numbers they are lines 3, 197, 226, 236, 249, 251 to 254, 256, 258 to 260, 264, 300, 316 and 354.
  - Line 249 replaces old lines 249 to 252, and lines 251 to 254 replace old line 254.
  - From new line 261 on, the numbering is shifted by two.
  - Every other line is identical.
- Records.
  - The section "Round 6, fix delta check" and the Round 5 entries of `N/power-variance/corrections-2026-12-06.txt`.
  - Issues 1 to 11 of `checks/2026-12-06-power-variance-fix-check.md`, read in full.
  - `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, all at `9992d8f`.
- Background allowed by the brief.
  - `N/h2-only/REPORT.md`, Theorem 1(1).
  - `N/brownian-limit/REPORT.md`, Section 4: the hypotheses (H1) and (H2), Theorem 2 and (BL17).
- Sources. The PDFs in `N/sources/` are not tracked at `9992d8f`, so I read them from the working tree.
  - Georgiou, Rassoul-Agha and Seppäläinen, `arXiv:1510.00859v2`, dated 24 July 2016:
    - p. 12, on $\beta_{p_1}\in(1/2,1)$ and the percolation cone;
    - Theorems 3.3 and 3.4, p. 13;
    - Theorem 3.5 with (3.13), and the paragraph on the exponential moment of $\psi$, p. 13.
  - Martin, `arXiv:math/0301055v4`, dated 6 April 2005: Proposition 2.1(i), p. 4.
  - Peligrad and Utev, `arXiv:math/0406606v2`, dated 12 April 2005: Theorem 1.1 and its condition (1).
  - Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, dated 2 September 2016:
    - the start of Section 3.5.3, p. 59;
    - Theorem 3.30, p. 61;
    - Step 1 of its proof and (3.28), pp. 61 to 62;
    - Theorem 3.33 with (3.31), p. 64;
    - reference [61], which is Damron and Kubota.
  - Bradley, `arXiv:math/0511078v1`: Theorem 3.2, p. 118.
- Numerics. I ran one short script on one core under `nice -n 10`. It evaluated the ratio $w_{m+1}\sqrt{L_{m+1}}/(w_m\sqrt{L_m})$ and the block sums of Step 1. No verdict rests on it.
- Not opened: every file the brief bars.

## Verdicts

### Claim 1. Proposition 4.2, one entry per comparison

Accepted after the minor repairs in issues 1 to 5. The three major issues of the fix check are resolved.

- Definitions, line 249.
  - (H1), (H2), (BL17) and $\mathcal H_0$ are now defined before the statement.
  - (H2) and $\mathcal M_{m,\kappa,r_0}$ agree with the display (H2) and with (BL14) of `../brownian-limit/REPORT.md`, Section 4.
  - The clause "which assumes only a nondegenerate bounded law without $\mathbb P(\omega_0=b)<p_c$ or $\xi\in\mathcal E$" is correct. `../brownian-limit/REPORT.md`, Theorem 2(1), is stated "conditional on (H2) alone" for every nondegenerate law on a bounded interval at the diagonal.
  - The attribution of (H1) is imprecise; see issue 1.
- (H1) implies (U1) with $\beta=1$. Proved.
  - Peligrad and Utev, Theorem 1.1, applies with the natural past $\mathcal H_0=\sigma(X_j:j\le 0)$.
  - The index shift between $\sum_{j=0}^{n-1}$ and $\sum_{i=1}^n$ changes $\|\mathbb E[S_n\mid\mathcal H_0]\|_2$ by at most $2\|X_0\|_2$.
  - So $\operatorname{Var}(S_n)/n$ converges, and $\operatorname{Var}(S_n)\le K_0n$.
- (U1) with $\beta\in(0,2]$ implies (U2) with $\beta/2$. Proved by the Cauchy–Schwarz inequality.
- Causal Gaussian linear process. Proved, after the compression in issue 2 is filled in. It satisfies (U1) with $\beta=1$ and (U2) with $\beta=1/2$, and it fails (H1). I checked:
  - the representation of the projected sum;
  - the Minkowski bound;
  - the ratio $w_{m+1}\sqrt{L_{m+1}}/(w_m\sqrt{L_m})\ge 2\sqrt 2$, with equality at $m=1$;
  - the limit $\operatorname{Var}(S_n)/n\to 1$;
  - the lower bound $\|\mathbb E[S_n\mid\mathcal H_0]\|_2\ge w_m\sqrt n$ on the block of $n$ between consecutive lags.

  Each block then contributes at least $6\log 2/\pi^2$ to the series in (H1), so the series diverges. The process is a factor of an i.i.d. shift, hence mixing.
- Renewal-sign chain. Proved. It satisfies (U1) with $\beta=1/2$ and (U2) with $\beta=1/4$, and it fails (H1). I checked:
  - the invariant law $\pi(r,e)=\mathbb P(\tau_1\ge r+1)/(2\mu_\tau)$;
  - the tail identity for $\widetilde R_0$;
  - the covariance bounds;
  - the bound $\operatorname{Var}(\widehat S_n)\ge\frac{4a_0}{3\mu_\tau}n^{3/2}$, which forces $\operatorname{Var}(\widehat S_n)/n\to\infty$ and so rules out (H1).

  The $\beta$-mixing step needs a citation; see issue 3.
- Pareto example. Proved and unchanged since `9fa5f73`. It satisfies (U2) with $\beta=1/3$ and fails (U1) and (H1).
- Supercritical $\mathrm{Ber}(p)$ at the diagonal. Proved.
  - Through GRS Theorems 3.4 and 3.5 with (3.13), the increments differ from $1$ by a coboundary with an exponential moment. So (H1), (U1) for every $\beta\in(0,2]$ and (U2) for every $\beta\in(0,1]$ hold.
  - Since $\beta_{p_1}\in(1/2,1)$, GRS p. 12, the shape function is affine near the diagonal, so (U3) holds for every $\alpha\in(0,1]$.
  - The direct proof that (H2) fails is correct once the limit step is stated precisely; see issue 4.
  - The alternative proof through `../brownian-limit/REPORT.md`, Theorem 2(1), is also valid, because that theorem needs only (H2) and a nondegenerate bounded law. A flat edge contradicts (BL17).
- Part 3.
  - "(U3) implies (U2) for every $\beta<\frac{\alpha}{1+2\alpha}$" is Lemma 4.1(2), unchanged and accepted before.
  - The other sentences state only non-implications for (BL17), for the one-dimensional variational bound and for product pairs.
  - The closing disclaimer states exactly what these do not show.
  - The heading "Remaining comparisons" no longer claims incomparability.

### Claim 2. Issues 4 to 11 of the fix check

1. Issue 4. Repaired as asked on line 253, with the scope sentence and the citation of GRS Theorem 3.4, p. 13; accepted. The p. 12 locator for $\beta_{p_1}\in(1/2,1)$ is correct, and Step 2 cites it.
2. Issue 5. Repaired as asked on lines 252 and 264; accepted.
3. Issue 6. Repaired as asked on line 226; accepted. I checked by hand that $\frac{2(1+\alpha)}{2+3\alpha}-\frac{1+\alpha}{1+2\alpha}=\frac{\alpha(1+\alpha)}{(1+2\alpha)(2+3\alpha)}=\frac{\alpha}{1+2\alpha}-\frac{\alpha}{2+3\alpha}$.
4. Issue 7. Repaired as asked on line 197; accepted. Every locator matches `arXiv:1511.03262v2`:
   - Section 3.5.3 begins on p. 59;
   - Theorem 3.30 is on p. 61;
   - Step 1 and (3.28) are on pp. 61 to 62;
   - Theorem 3.33 and (3.31) are on p. 64, for undirected first-passage percolation.

   The corrections file names Damron and Kubota for Theorem 3.33. That matches reference [61] of the survey.
5. Issue 8. Repaired as asked on line 3; accepted.
6. Issue 9. Repaired as asked on line 316; accepted.
7. Issue 10. Repaired as asked on line 300; accepted. The optional citation was not added, which is allowed.
8. Issue 11. Repaired on line 354 and in Round 5 of the corrections file; accepted after the minor repairs in issues 6 and 7.

### Claim 3. No other line changed, and no summary claims more than the proofs give

Accepted.

- The twelve hunks are exactly the edits that Round 6 lists.
- Line 3 now matches Proposition 4.2. The sentence on line 236 now reads "Proposition 4.2 below compares (U1), (U2), and (U3) with (H1) and (H2) and states which comparisons remain open", which is correct.
- The summary of part 2 on line 3 says the diagonal of supercritical Bernoulli weights "is not a direction of curvature". This is correct, because $g$ is affine there.
- Round 5 of the corrections file still overstates part 3; see issue 6.

### Claim 4. Earlier claims, and remaining issues

Accepted.

- Every claim accepted by the fix check still stands. The edits outside Proposition 4.2 are:
  - an attribution, line 197;
  - an algebra correction that leaves the inequality's direction unchanged, line 226;
  - wording and scope, lines 3, 300, 316 and 354.
- No fatal or major issue remains. Issues 1 to 8 below are minor. Issue 8 predates this round.

## Issues

1. Minor. Line 249, the attribution of (H1).
   - What is wrong. `../brownian-limit/REPORT.md`, Section 4, imposes the summability condition only on the diagonal Busemann increments, with $\mathcal H_0=\sigma(I_j:j\le 0)$. Line 249 attributes to it the condition for every strictly stationary mean-zero sequence.
   - Repair. Replace "**condition (H1)** of `../brownian-limit/REPORT.md`, Section 4, states that" by "we say that **condition (H1)** holds if". After the definition, add: "This is condition (1) of `arXiv:math/0406606v2`, Theorem 1.1, after the index shift that changes $\|\mathbb E[S_n\mid\mathcal H_0]\|_2$ by at most $2\|X_0\|_2$; `../brownian-limit/REPORT.md`, Section 4, imposes it on the diagonal increments $X_j=I_j-\mu$."
2. Minor. Line 256, Step 1, the step "$=o(\sqrt n)$ because consecutive ratios satisfy $\ldots\ge 2\sqrt 2>2$".
   - What is wrong. The ratio bound alone does not give $o(\sqrt n)$; two facts are left out.
   - Repair. After "$>2$", insert: ", so $\sum_{m=1}^{s_0-1}w_m\sqrt{L_m}\le 2w_{s_0-1}\sqrt{L_{s_0-1}}\le 2w_{s_0-1}\sqrt n$; since $s_0\to\infty$ as $n\to\infty$, $w_m\to 0$ and $\sum_{m\ge s_0}w_m\to 0$, both terms are $o(\sqrt n)$".
3. Minor. Line 256, Step 1, the $\beta$-mixing of the renewal-sign chain.
   - What is wrong. The formula $\beta(n)=\sum_{(r,e)}\pi(r,e)\|P^n((r,e),\cdot)-\pi\|_{\mathrm{TV}}$ for a stationary Markov chain is used without a source.
   - Repair. After "$\to 0$", add: "; equivalently, by `arXiv:math/0511078v1`, Theorem 3.2, p. 118, a strictly stationary countable-state Markov chain that is irreducible and aperiodic on the support of its invariant law is absolutely regular".
4. Minor. Line 258, Step 2, the limit of $m^{-1}\mathbb E[G_{(0,0),(k_m,m-1)}]$.
   - What is wrong. Martin, Proposition 2.1(i), concerns the passage time with the endpoint excluded. The comparison with $G_{(0,0),(k_m,m-1)}$ uses that the weights are nonnegative, not that they are bounded.
   - Repair. Replace "and boundedness of weights" by "applied to both sides of $G'_{0,(\lfloor(1+u)(m-1)\rfloor,m-1)}\le G_{(0,0),(k_m,m-1)}\le G'_{0,(k_m,m)}$ with $k_m=\lfloor(1+u)m\rfloor$, which holds because the weights are nonnegative". In the next sentence, replace "Equivalently" by "Alternatively", since a second proof follows, not an equivalent statement.
5. Minor. Lines 256 and 264, notation clashes in the proof of Proposition 4.2.
   - The Gaussian innovations $\xi_k$ clash with the direction $\xi$ of part 2 and of the rest of the report.
   - $L_m:=2^{m^3}$ in Step 1 clashes with $L_m:=\lfloor c_1m\rfloor$ in Step 3.
   - Repair. Rename the innovations to $\vartheta_k$ and the Step 3 length to $J_m$. Neither symbol occurs elsewhere in the report.
6. Minor. `N/power-variance/corrections-2026-12-06.txt`, Round 5, line 123.
   - What is wrong. "Proves incomparability at the level of one-dimensional controls and concave $C^1$ shape functions" survives. Part 3 proves non-implications in one direction only.
   - Repair. Replace "proves incomparability at the level of" by "proves non-implications at the level of".
7. Minor. Line 354, Experiment 2C.
   - What is wrong. The first sentence now says that Experiment 2C checks the earlier construction. The later sentences still report $\operatorname{Var}(S_{N_2}(I^{\mathrm{res}}))$ and related values under the name $I^{\mathrm{res}}$, which now denotes the process of Theorem 4(4).
   - Repair. Replace "In Experiment 2C, the exact closed-form variance" by "In Experiment 2C, which concerns the earlier construction throughout, the closed-form variance". Replace "produces sharp resonance drops" by "produces resonance drops", since "sharp" is evaluative.
8. Minor. This issue predates this round. Line 304, Step 1 of the proof of Theorem 4.
   - What is wrong. "$k=k_*(m)=\lfloor\rho m\rfloor$" and "$k_*:=\lfloor\rho m\rfloor$" redefine $k_*(m)$. Theorem 1(3), line 63, defines it as a deterministic maximizer of $\Phi(m)$, which need not equal $\lfloor\rho m\rfloor$.
   - Repair. In Step 1 on line 304, write $k_\rho:=\lfloor\rho m\rfloor$ and replace every $k_*(m)$ and $k_*$ in that step by $k_\rho$.

There are no fatal or major issues.

## What remains open or unchecked

- `../h2-only/REPORT.md` is cited for the renewal-sign chain as "Theorem 4(4)". The brief allows only Theorem 1(1) of that file, so I did not check this attribution. Step 1 defines the chain and proves its properties directly, and my verdict rests on that proof.
- I did not recheck Sections 1 to 3 or Theorem 4(1) to 4(3), which are unchanged since the fix check. For them I relied on the earlier referee reports.
- I did not open Alexander and Zygouras, `arXiv:1204.1819`, or Alexander (1997). A statement of (PV16) for directed last-passage percolation may exist there.
- Mathematically open, as Proposition 4.2 states:
  - whether some bounded i.i.d. last-passage law has Busemann increments with (U1) or (U2) but without (H1);
  - whether (H2) implies (H1), (U1), (U2) or (U3);
  - whether (H1) and (U3) are comparable for a last-passage law.

  At directions of $\mathcal E_{\mathrm{curv}}(F)$ under the hypotheses of Theorem 3, part 2 gives no information.

Referee report complete.
