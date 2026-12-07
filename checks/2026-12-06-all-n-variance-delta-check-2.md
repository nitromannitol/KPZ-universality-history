# Second delta check of result 13, `N/all-n-variance/REPORT.md`

Independent referee in a fresh context, 2026-12-07. Here `N` is `work/numerics-busemann-brownian/neon-open-questions`. Nothing in this report marks a result as refereed.

## What I checked

- Version. Commit `9992d8f`, file `N/all-n-variance/REPORT.md`, 414 lines, read in full with `git show 9992d8f:<path>`.
- Changes. I compared it word by word with commit `cd00e94`. Line numbers are unchanged. The changed lines are:
  - 3, 84 and 115;
  - 280, 286, 303, 307, 312, 314, 316, 318, 320, 322 and 342;
  - 359, 361, 363, 374, 376, 380, 388, 393 and 397.

  Every other line is identical.
- Records.
  - The section "Round 3, delta check of 2026-12-06" of `N/all-n-variance/corrections-2026-12-06.txt`.
  - Issues 1 to 10 of `checks/2026-12-06-all-n-variance-delta-check.md`, read in full.
  - `AGENTS.md`, `writing-style.md` and `RULED-OUT.md`, all at `9992d8f`.
- Other text. To check the uses of $k_*(m)$ and of the constant $C'_1$, I also read:
  - `N/power-variance/REPORT.md` at `9992d8f`, Theorem 1(3) and its proof, lines 63 to 71;
  - line 254 of the report under review.
- Sources. The PDFs in `N/sources/` are not tracked at `9992d8f`, so I read them from the working tree. In Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, dated 2 September 2016, I checked:
  - Theorem 4.10 and (4.7), p. 80;
  - Theorem 4.11 and (4.9), p. 81.

  These are the only new or changed locators.
- Numerics. I ran one short script on one core under `nice -n 10`. It evaluated $\sup_{m\ge1}m^{-3/4}\sum_{j\ge4}v_j^2\min(2^{j+1},m)^2$, which is about $0.0297$, and the constant $0.0389$ on line 322. No verdict rests on it.
- Not opened: every file the brief bars.

## Verdicts

### Claim 5. Remark 2.1 and the clause on line 3

Accepted.

- The author no longer claims a statement about "the method". The remark is labelled "Proved for the volume lower bound and shift upper bound; heuristic for the method commentary". Its content is the repair the delta check proposed.
- I checked the proof of $|V_N|\ge\eta NW/16$ by hand.
  - On the level $\ell=a+b$, the condition $|a-\rho_*b|\le(\rho_*+1)W$ is the same as $|a-t_*\ell|\le W$, because $1+\rho_*=(1-t_*)^{-1}$.
  - The interval $[0,\ell]\cap[t_*\ell-W,t_*\ell+W]$ has length $\min(t_*\ell,W)+\min((1-t_*)\ell,W)\ge 2\min(\eta\ell,W)$.
  - Since $\ell\ge N/2\ge W/2$ and $\eta\le 1/2$, this length is at least $\eta W\ge 2$. So the interval contains at least $\eta W/2\ge\eta W/4$ integers.
  - For $N\ge 4$ there are at least $N/2-1\ge N/4$ levels in $[N/2,N-1]$.
- The shift bound $t_N\le 4c_0q_0\eta^{-1/2}(N/W)^{1/2}$ follows. At the smallest width its value is the stated $N^{1/8}(\log(4N))^{-1/8}$ expression.
- The heuristic part is labelled "Heuristic" and uses "we expect, but do not prove". Its attribution matches the source: (4.9), p. 81, is $\xi\le\frac{1+\chi}{2}$, and (4.7), p. 80, is the perturbation bound.
- Line 3 now says only that $1/8$ "equals that of the lower bound $\chi_x\ge 1/8$" of Theorem 4.11, p. 81, "and is the rate this proof gives at the smallest width allowed by Lemma 2.1". Both statements are exact. The undefined "$\chi=1/2$" is gone.
- One wording point remains; see issue 7.

### Claim 6. Issues 2 to 10 of the delta check

1. Issue 2. Repaired as asked on line 342; accepted. I checked by hand:
   - $s\ge p_r$ holds exactly when $u\ge\frac{2q_rm_r}{4-q_r}$, and this bound is at most $\frac{H_r}{4-q_r}$;
   - $u\le\frac34H_r$ gives $s<q_r$;
   - $\frac34-\frac{1}{4-q_r}\ge\frac34-\frac{8}{31}>0.49$;
   - $\frac18(0.49H_r-2)\ge\frac{H_r}{20}$ holds for $H_r\ge 23$.

   The event $\mathcal A_r$ has probability above $1/8$, and on it the whole repaired interval lies in $\mathcal S_{m_r}(\lambda_{m_r})$. (AV31a) stands.
2. Issue 3. Repaired as asked; accepted. The chain $m_r\ge H_r/(2q_r)-1\ge 4H_r-1\ge H_r\ge 2^{2^{1/q_r}}$ gives $q_r\log_2\log_2m_r\ge 1$, which is more than the step needs.
3. Issue 4. Repaired as asked on lines 307 and 342; accepted after the minor repair in issue 1.
   - $\rho_*$, $\phi_m^f$, the window $\{0,\dots,\lfloor 2\rho_*m\rfloor\}$, $\mathcal S_m^f(\lambda_m)$, $c_*^f$ and $C^f$ are now defined.
   - I checked $\Delta_m^f(k)=(k+m)\big(f(t_*)+f'(t_*)(t-t_*)-f(t)\big)$ with $t=k/(k+m)$, and $t-t_*=\frac{(1-t_*)(k-\rho_*m)}{k+m}$. With $k+m\le(2\rho_*+1)m$ on the window, these give (AV1) in the stated form with $c_*^f=c_*(t_*,R)$.
   - Birkhoff's ergodic theorem, the diameter bound $2\rho_*m$ and the conclusion are correct.
   - One intermediate inequality fails for general profiles; see issue 1.
4. Issue 5. Repaired as asked on line 303; accepted. When $C'_1\ge 1/(2\sqrt{\log 2})$, we have $4(C'_1)^2\log(2m)\ge\log(2m)/\log 2\ge 1$ for every $m\ge 1$. Line 254 chooses $C'_1$ only as "large enough".
5. Issue 6. Repaired as asked on line 312; accepted after the minor repair in issue 2.
   - Item (i) is the proposed sentence verbatim, and $|V(h)|\le 5mW_m$ is on line 264.
   - Item (ii) is added verbatim. It inherits an imprecision from the delta check's own wording.
6. Issue 7. Repaired as asked on lines 286 and 322; accepted after the minor repair in issue 3.
   - $C_{\mathrm{sep}}:=1$ and $C'_{\mathrm{sep}}:=(\delta_1^{\mathrm{sr}})^{3/4}$ are now defined and consistent.
   - $M_N^{3/4}\le(\delta_1^{\mathrm{sr}})^{3/4}N^{3/8}(\log(4N))^{3/8}$.
   - $0.04+0.03\le 1$.
   - The Rademacher bound $\frac{1}{128}\log_2m+\frac1{64}\le 0.03\,m^{3/4}$ holds for every $m\ge 1$.

   The description of where the sum is split is wrong, although the constant is right.
7. Issue 8. Repaired; accepted after the minor repair in issue 4.
   - In Section 4 there is no remaining $W$, $W_j$, $W_n$, $K_r$, $a_r$, $b_r$, $L_r$ of part 4(a), $\alpha_r$ or $U_j^{(r)}$. The $L_r$ on line 208 is the Section 3 shell length, which the delta check did not list.
   - The new names $p_r$ and $q_r$ are those the delta check suggested. They share letters with the exponents $p$ and $q$ of (S-ann), but they carry the index $r$ and occur only in part 4(a), so I do not count this as a clash.
   - The rename $\alpha_r\to\gamma_r$ creates a new clash.
8. Issue 9. Repaired as asked; accepted. "Exact" no longer occurs on lines 84 or 303. The remaining uses on lines 5, 152, 208, 308, 349 and 384 are technical: an exact maximizer, an exact coefficient, exact evaluation.
9. Issue 10. Repaired; accepted after the minor repair in issue 5.
   - The row label on line 388 is now "Exp-$3$ grid".
   - $Q_r$, $\kappa_k$ and $R'$ replace $I_r$, $m_k$ and $R$ on lines 393 and 397.
   - "Characteristic" is replaced by "ray-endpoint" together with the explicit quantity $B^{(K)}(0,(\lfloor\rho_*m\rfloor,m))$.
   - The new heading on line 359 names the wrong point.

### Claim 7. No other line changed, and no summary claims more than the proofs give

Accepted.

- Every changed line is inside the scope that Round 3 of the corrections file lists.
- Lines 314 to 320 change only by the renames $W\to R^{\mathrm{rad}}$ and $K_r\to\widetilde K_r$, and by dropping one pair of parentheses.
- The Section 6 changes are the renames of issue 10 and the removal of "exact".
- The summaries on lines 3, 274 and 412 do not claim more than Theorem 3 and Remark 2.1 prove. Lines 274 and 412 say "defeats any polynomial diameter saving". `writing-style.md` asks for "every", but this text is older than this round.

### Claim 8. Earlier claims, and remaining issues

Accepted.

- Every claim accepted by the delta check still stands. (AV31a) now has a correct proof, and Remark 2.1 now proves what it states.
- The converse of part 4(a) stands after issue 1. Its conclusion is true, and only one intermediate inequality needs replacing.
- No fatal or major issue remains. Issues 1 to 7 below are minor. Issue 6 predates this round.

## Issues

1. Minor. Line 342, the converse of Theorem 3(4)(a): "while concavity gives $\Delta_m^f(\lfloor\rho_*m\rfloor)\le g(\rho_*m,m)-g(\lfloor\rho_*m\rfloor,m)\le C^f<\infty$ uniformly in $m\ge 1$".
   - What is wrong. By Euler's identity, $\Delta_m^f(\lfloor\rho_*m\rfloor)=g(\rho_*m,m)-g(\lfloor\rho_*m\rfloor,m)-\partial_xg(t_*,1-t_*)(\rho_*m-\lfloor\rho_*m\rfloor)$. So the first inequality needs $\partial_xg(t_*,1-t_*)\ge 0$, which a symmetric concave $f$ need not satisfy.
   - Counterexample, proved. Take $f(t)=-10+t(1-t)$, which is symmetric and concave, and satisfies (AV1) at $t_*=1/3$ with $R=1/2$, so $\rho_*=1/2$. At $m=3$, $\Delta_3^f(1)=\frac{1}{36}$, while $g(\frac32,3)-g(1,3)=-\frac{19}{4}$.
   - Effect. The conclusion $\sup_m\Delta_m^f(\lfloor\rho_*m\rfloor)<\infty$ is still true.
   - Repair. Replace the quoted clause by: "while, writing $k_m:=\lfloor\rho_*m\rfloor$ and $t_m:=k_m/(k_m+m)$, we have $\Delta_m^f(k_m)=(k_m+m)\big(f(t_*)+f'(t_*)(t_m-t_*)-f(t_m)\big)$ and $(k_m+m)|t_m-t_*|=(1-t_*)(\rho_*m-k_m)\le 1-t_*$, so differentiability of $f$ at $t_*$ gives $\Delta_m^f(k_m)\to 0$ and $C^f:=\sup_{m\ge 1}\Delta_m^f(k_m)<\infty$".
2. Minor. Line 312, the last sentence of the scope of part (b): "by the converse in part (a), every fixed-law ergodic $h$ gives $o(m)$ at $\lambda=0$".
   - What is wrong. The converse covers profiles $f$ with $t_*\in\mathcal E_{\mathrm{curv}}(f)$ on the window $\{0,\dots,\lfloor 2\rho_*m\rfloor\}$. It does not cover the corner profiles $e_m$ of part (b). This wording came from the delta check's proposed repair.
   - Repair. Replace the clause by "by the converse in part (a), every fixed-law ergodic $h$ gives $\mathbb E[\operatorname{diam}(\mathcal S_m^f(0))]=o(m)$ for every profile $f$ as in that converse".
3. Minor. Line 322: "splitting $\sum_{j\in\mathcal J}$ at $j_*(m)$".
   - What is wrong. The constant $\frac{1}{256}\big(\frac{4\cdot 2^{-3/4}}{1-2^{-3/4}}+\frac{2^{5/4}}{1-2^{-5/4}}\big)$ comes from a different split:
     - the indices with $2^{j+1}\le m$, where $\min(2P_j,m)^2\le 4\cdot 2^{2j}$;
     - the indices with $2^{j+1}>m$, where $\min(2P_j,m)^2\le m^2$.

     Splitting at $j_*(m)$, where $2^{j_*(m)}\ge 4m$, gives a larger first constant. This wording also came from the delta check.
   - Repair. Replace "at $j_*(m)$" by "between the indices with $2^{j+1}\le m$ and those with $2^{j+1}>m$". The bound $0.04\,m^{3/4}$ and $C_{\mathrm{sep}}:=1$ stand.
4. Minor. Lines 303 and 342, a clash created by the rename $\alpha_r\to\gamma_r$.
   - What is wrong. The symbol $\gamma_1$ now has three meanings:
     - the constant $\min(1/2,c'_*/(8\mu_1))$ on lines 208 and 225;
     - the leftmost geodesic on line 264;
     - the slope at $r=1$ in part 4(a).

     Part 3 of the same theorem also uses $\gamma_{0,v_k}$ for geodesics.
   - Repair. Rename $\gamma_r$ and $\gamma_s$ on lines 303 and 342 to $\vartheta_r$ and $\vartheta_s$; $\vartheta$ does not occur elsewhere in the report. The double use of $\gamma_1$ on lines 208, 225 and 264 is older than this round. Renaming the constant there, for example to $c_{\mathrm{exit}}$, would remove it.
5. Minor. Line 359, the new heading of Experiment 1, and line 374, the caption of Table 1.
   - What is wrong. The heading says the experiment checks "the $L^1$ Busemann bound at $(k_*(m),m)$". However, $k_*(m)$ is a deterministic maximizer of $\Phi(m)$ in `../power-variance/REPORT.md`, Theorem 1(3), and (AV12) is proved at that point. Experiment 1A evaluates at $(\lfloor\rho_*m\rfloor,m)$, line 361, which is a different point in general.
   - Repair. Write the heading as "Experiment 1: $\mathrm{Unif}[0,1]$ checks of the $L^1$ fluctuation of $B^{(K)}(0,(\lfloor\rho_*m\rfloor,m))$ and single-row confinement".
   - Repair. In the Table 1 caption, replace "relative to the proved $O(\sqrt{m\log(2m)})$ bound of Lemma 3.1(1)" by "relative to the order $\sqrt{m\log(2m)}$ of (AV12), which Lemma 3.1(1) proves at $(k_*(m),m)$ rather than at $(\lfloor\rho_*m\rfloor,m)$".
6. Minor. This issue predates this round. Line 391, the caption of Table 2, against line 388.
   - What is wrong. The caption says the exponent-$3$ grid falls "below our Theorem 1(1) envelope down to $1.01\times 10^{-4}$ at $N_3$". The column "New Thm 1(1) min $L^2$ ratio" of that row reads $2.19\times 10^{-3}$, and a minimum over the tested $N$ cannot exceed the value at $N_3$.
   - Repair. State which ratio $1.01\times 10^{-4}$ is, or make the caption and the table agree. I could not check either number, because `data/` is barred.
7. Minor. Line 115, Remark 2.1: "At the smallest width allowed by Lemma 2.1, this is".
   - What is wrong. What is evaluated is an upper bound, not $t_N$. Also, the smallest allowed width is $C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4}$ only when this exceeds $2/\eta$.
   - Repair. Replace the phrase by "For $N$ so large that $C_W^{\mathrm{sr}}N^{3/4}(\log(4N))^{1/4}\ge 2/\eta$, at the smallest width allowed by Lemma 2.1 this upper bound equals".

There are no fatal or major issues.

## What remains open or unchecked

- I did not open the paper of Bates and Chatterjee. The bound $t_N=c_0q_0N/\sqrt{|V_N|}$ is taken from `../power-variance/REPORT.md`, Theorem 1(4), (PV6), as before.
- I did not recheck the steps of Sections 1 to 3 and 5, or Theorem 3(1) to 3(3), beyond the renamed lines. They are unchanged since `cd00e94`, and for them I relied on the earlier referee reports.
- I did not check the data behind Section 6, because the brief bars it. Issue 6 is therefore about internal consistency only.
- Mathematically open, as the report states:
  - whether some fixed-law mixing potential against a $C^1$ profile with $t_*\in\mathcal E_{\mathrm{curv}}(f)$ obstructs at bounded tolerance;
  - the gap between $o(m)$ and $m_r/(20\log_2\log_2m_r)$ in Theorem 3(4)(a);
  - whether $I^{\mathrm{mix}}$, $I^{\mathrm{sep}}$ or the increments of part 4(a) are factors of i.i.d. processes;
  - whether the exponent $1/8$ is optimal for $B^{\xi_*}$, which the report does not claim.

Referee report complete.
