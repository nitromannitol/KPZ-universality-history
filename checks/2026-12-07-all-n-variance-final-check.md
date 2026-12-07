# Final check of result 13, `N/all-n-variance/REPORT.md`

Independent referee in a fresh context, 2026-12-07. Brief: `scripts/suna/briefs/2026-12-07-referee-final-11-12-13.md`. Here `N` is `work/numerics-busemann-brownian/neon-open-questions` and AV is `N/all-n-variance/REPORT.md`. Nothing in this report marks a result as refereed.

## What I checked

- Version. Commit `3045178`. Every repository file was read with `git show 3045178:<path>`. AV has 414 lines at this commit.
- Lines of AV read in full:
  - lines 11 to 17: the setting, (AV1), the definition of $\mathcal E_{\mathrm{curv}}(f)$, and (AV2);
  - lines 88 and 89: the statement of Theorem 1 and its part 1;
  - line 115: Remark 2.1;
  - lines 208, 225 and 264: for the symbols $\gamma_0$, $\gamma_1$ and $c_{\mathrm{exit}}$;
  - line 286: the definitions of $\mathcal J$, $P_j$ and $v_j$;
  - lines 303, 312, 322 and 342: Theorem 3(4) with its scope, and Steps 1 and 4 of the proof of Theorem 3;
  - lines 359 to 361, 374 and 384 to 391: Section 6 with Tables 1 and 2 and their captions.
- Changes. I compared AV with commit `9992d8f` by line diff and word diff.
  - The changed lines are 115, 208, 225, 303, 312, 322, 342, 359, 374 and 391. The line numbering is unchanged, and every other line is identical.
  - In `N/all-n-variance/corrections-2026-12-06.txt`, the diff shows only the appended section "Round 4, second delta check of 2026-12-07".
- Records. I read:
  - Round 4 of the corrections file;
  - issues 1 to 7 of `checks/2026-12-06-all-n-variance-delta-check-2.md`, in full;
  - `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at `3045178`.
- Sources. No locator is new or changed in this round, so I opened no source.
- Numerics. One line of arithmetic under `nice -n 10`, stored outside the repository:
  - the constant on line 322, which is $0.03895$;
  - the second-branch ratio of Table 2 at $N_3=2^{36}$, which is $2.187\times10^{-3}$.

  No verdict rests on it.
- Not opened: every file the brief bars, in particular `code/` and `data/`.

## Verdicts

### Claim 1. Each repair, one entry per issue

Accepted.

1. Issue 1, line 342, the converse of Theorem 3(4)(a). Repaired as asked; accepted.
   - (AV1) on line 13 is written with $f'(t_*)$, so $t_*\in\mathcal E_{\mathrm{curv}}(f)$ includes differentiability of $f$ at $t_*$.
   - With $t=k/(k+m)$ and $\rho_*=t_*/(1-t_*)$, we have $(1-t_*)(k-\rho_*m)=k-t_*(k+m)$. So $(k_m+m)|t_m-t_*|=(1-t_*)(\rho_*m-k_m)\le 1-t_*$.
   - Differentiability gives $f(t_*)+f'(t_*)(t_m-t_*)-f(t_m)=o(|t_m-t_*|)$. So $\Delta_m^f(k_m)\le(1-t_*)\,o(1)\to 0$.
   - Each term is finite, including $k_m=0$ for small $m$, so $C^f<\infty$.
   - Then $\phi_m^f(k_m)-\phi_m^f(k)\ge c_*^f(k-\rho_*m)^2/m-C^f$.
   - On the counterexample of the second delta check, $f(t)=-10+t(1-t)$ with $t_*=1/3$ and $m=3$, I recomputed $k_m=1$, $t_m=1/4$ and $\Delta_3^f(1)=4\cdot\frac{1}{144}=\frac{1}{36}$. Both sides of the identity $(k_m+m)|t_m-t_*|=\frac13=(1-t_*)(\rho_*m-k_m)$ also agree.
2. Issue 2, line 312. Repaired as asked; accepted. The converse of part (a) applies to every fixed-law strictly stationary ergodic mean-zero $L^1$ potential and to $\lambda_m=0$.
3. Issue 3, line 322. Repaired as asked; accepted. With $P_j=2^j$ and $v_j^2=2^{-5j/4}/256$ from line 286, the split gives the stated constant.
   - Indices with $2^{j+1}\le m$ contribute at most $\frac{4}{256}\sum_{2^j\le m/2}2^{3j/4}\le\frac{1}{256}\frac{4\cdot2^{-3/4}}{1-2^{-3/4}}m^{3/4}$.
   - Indices with $2^{j+1}>m$ contribute at most $\frac{m^2}{256}\sum_{2^j>m/2}2^{-5j/4}\le\frac{1}{256}\frac{2^{5/4}}{1-2^{-5/4}}m^{3/4}$.
   - The sum is $0.0389\,m^{3/4}\le 0.04\,m^{3/4}$.
4. Issue 4, lines 208, 225, 303 and 342. Repaired as asked; accepted.
   - $\vartheta$ occurs only on lines 303 and 342.
   - $c_{\mathrm{exit}}$ occurs only on lines 208 and 225.
   - $\gamma_1$ now denotes only the leftmost geodesic on line 264.
   - One residual of the same kind predates this round; see issue 2.
5. Issue 5, lines 359 and 374. Repaired as asked; accepted. The heading names $B^{(K)}(0,(\lfloor\rho_*m\rfloor,m))$, the point evaluated on line 361. The caption of Table 1 says that (AV12) is proved at $(k_*(m),m)$.
6. Issue 6, line 391. Repaired as asked; accepted. The caption now states which ratio $1.01\times10^{-4}$ is: the first branch at $N_3$. The two-branch value $2.19\times10^{-3}$ at $N_3$ now agrees with the table's column "New Thm 1(1) min $L^2$ ratio".
   - The normalizations of both branches match Theorem 1(1), line 89.
   - From the table's own entry $\operatorname{Var}(S_{N_3})=0.4943$ with $N_3=2^{36}$, I recomputed the second-branch ratio: $0.4943/(2^9(38\log2)^{-1/4})=2.187\times10^{-3}$.
   - I could not check $1.01\times10^{-4}$, because the value of $\operatorname{Var}(S_{M_{N_3}})$ is in `data/`, which is barred.
7. Issue 7, line 115. Repaired as asked; accepted. Under the added threshold, the smallest allowed width is $C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4}$. Inserting it into $4c_0q_0\eta^{-1/2}(N/W)^{1/2}$ gives the stated expression in $N^{1/8}(\log(4N))^{-1/8}$.

### Claim 2. No other line changed, and no changed line claims more than its proof gives

Accepted after the minor repair in issue 1.

- The ten changed lines are exactly the scope that Round 4 lists.
- No changed line claims more than is proved.
- On line 342, besides the requested changes, "any" was replaced by "every" three times. The three phrases are "for every fixed-law strictly stationary ergodic", "every symmetric concave $f$" and "every $\lambda_m=o(m)$". The content is unchanged, but Round 4 does not record these changes.

### Claim 3. Earlier claims, and remaining issues

Accepted.

- Every claim accepted in `checks/2026-12-06-all-n-variance-delta-check-2.md` still stands at `3045178`.
- The converse of Theorem 3(4)(a) now has a correct proof.
- The other changes are renames, a corrected description of a split whose constant is unchanged, wording of a scope sentence and of a remark, and captions.
- No fatal or major issue remains. Issues 1 to 3 below are minor. Issues 2 and 3 predate this round.

## Issues

1. Minor. `N/all-n-variance/corrections-2026-12-06.txt`, Round 4.
   - What is wrong. The three replacements of "any" by "every" on line 342 are not recorded.
   - Repair. Add to Round 4: "Line 342, converse of Theorem 3(4)(a): replaced 'any' by 'every' three times, following `writing-style.md`; no change of content."
2. Minor. This issue predates this round. Line 264.
   - What is wrong. The constant $\gamma_0:=\min(\frac12,\frac{c_*\eta_I^2}{16\mu_1},\frac{c'_*}{8\mu_1},\frac{\eta_I}{4})$ in $L_0:=\lfloor\gamma_0m\rfloor$ plays the role that $c_{\mathrm{exit}}$ plays on lines 208 and 225. In the same paragraph, $\gamma_1$ denotes the leftmost geodesic. This is the clash that issue 4 removed on lines 208 and 225.
   - Repair. On line 264, rename $\gamma_0$ to $c_{\mathrm{exit},I}$ in all three occurrences.
3. Minor. This issue predates this round. Lines 3, 274 and 414: "defeats any polynomial diameter saving".
   - What is wrong. `writing-style.md`, Section 5, asks for "every" or "some", not "any".
   - Repair. On all three lines, replace "defeats any polynomial diameter saving" by "defeats every polynomial diameter saving".

There are no fatal or major issues.

## What remains open or unchecked

- Not checked, because the brief bars `code/` and `data/`: the numbers of Section 6, beyond internal consistency. In particular I did not check the value $1.01\times10^{-4}$ in the caption of Table 2.
- Not rechecked: the steps of Sections 1 to 5 beyond the changed lines and the definitions they use. For them I relied on the earlier referee reports.
- Not opened: the paper of Bates and Chatterjee. The bound $t_N=c_0q_0N/\sqrt{|V_N|}$ in Remark 2.1 is taken from `../power-variance/REPORT.md`, Theorem 1(4), (PV6), as before.
- Mathematically open, as AV states:
  - whether some fixed-law mixing potential against a $C^1$ profile with $t_*\in\mathcal E_{\mathrm{curv}}(f)$ obstructs at bounded tolerance;
  - the gap between $o(m)$ and $m_r/(20\log_2\log_2m_r)$ in Theorem 3(4)(a);
  - whether $I^{\mathrm{mix}}$, $I^{\mathrm{sep}}$ or the increments of part 4(a) are factors of i.i.d. processes;
  - whether the exponent $1/8$ is optimal for $B^{\xi_*}$, which AV does not claim.

Referee report complete.
