# Final check of Track 3, unrestricted coalescence rates, R14

## What I checked

- **Document.** `work/track-3-coalescence/unrestricted-coalescence-lpp.md` at commit `9489e99`, 226 lines. Every line number below refers to that version unless it says "old". I read the whole document and compared it with the version at `7474e51`, 220 lines, line by line and word by word.
  - Lines 1 to 58 are identical in the two versions, so every statement is unchanged.
  - The changed lines are 59, 61, 104, 119 (new), 121 to 123, 125 to 127, 129, 133, 140, 142, 146, 150, 155, 163, 165, 167, 169, 175, 179, 190, 192, 194, 196, 205, and in the reference list 210, 215 and 224 to 226 (new).
- **Corrections file.** `work/track-3-coalescence/corrections-2026-12-07.txt` at `9489e99`, only the round "## Round 2, delta check of 2026-12-07" that names `checks/2026-12-07-track-3-unrestricted-delta-check.md`, its lines 325 to 404, with its coordinator note.
- **Referee reports.** The brief names the referee report "at `a94fafc`" and the delta check "at `7474e51`". Neither file is in the commit named. `git log` shows that the referee report was added in `dacc9a6` and the delta check in `9489e99`, and that neither changed afterwards. I read the referee report at `dacc9a6` and the delta check at `9489e99`.
- **Baseline and registry.** `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` and `notes/2026-11-18-scoping-lpp-vs-fpp.md` at `9489e99`.
- **Sources from `work/numerics-busemann-brownian/neon-open-questions/sources/`.** I identified each version from the PDF's own arXiv stamp.
  - L. Zhang, `zhang_2020_coalescence.pdf`, arXiv:1912.07733v2. I read pp. 1 to 8: Theorem 1.1 and the remark on p. 2 and 3, Lemmas 2.1, 2.2 and 2.4, Propositions 2.5 to 2.7, and the proofs of Theorem 1.1 and Proposition 2.6. Its MD5 sum equals that of the copy in `~/.cache/lpp-referee-sources/delta-r14/`.
  - R. Basu, S. Sarkar, A. Sly, `bss_2019_coalescence.pdf`, arXiv:1704.05219v3. I read pp. 1 to 5, with Theorems 1 and 2.
  - K. S. Alexander, `alexander_2023_geodesics.pdf`, arXiv:2001.08736v2. I read the abstract and pp. 6 to 11: A1, A2, A2', A3, (1.14), and Theorems 1.5 and 1.6. Its MD5 sum equals that of the cached copy.
  - R. Basu, C. Hoffman, A. Sly, `bhs_bigeodesics.pdf`, arXiv:1811.04908v2. I read the definition of passage times on p. 1, Lemma 3.3 on p. 10, and the event $G_\ell$ with Proposition 3.4 on p. 11.
  - C. Janjigian, F. Rassoul-Agha, T. Seppäläinen, `jrs_geometry_2023.txt`, arXiv:1908.09040v3: Theorem A.1, pp. 49 to 50, parts (a) to (l), in particular the definition of $I^<$ in (b).
  - N. Gozlan, C. Léonard, `gozlan_leonard_transport.pdf`, arXiv:1003.3852v1: Theorem 13.1, p. 73.
  - A. Auffinger, M. Damron, J. Hanson, `adh_50years.pdf`, arXiv:1511.03262v2: Remark 4.12, p. 81.
- **Source from `~/.cache/lpp-referee-sources/2611.33433/`.** Janjigian–Rassoul-Agha–Seppäläinen 2026, `v1.pdf` and its text, arXiv:2611.33433v1: assumptions (A1) to (A3) and Theorem 2.1, p. 6.
- **Web.** I confirmed the journal data of three references: Zhang, Electron. Commun. Probab. 25 (2020), paper 74; Alexander, Electron. J. Probab. 28 (2023), DOI 10.1214/23-EJP1011; Basu–Sarkar–Sly, J. Math. Phys. 60 (2019), no. 9, 093301, which Zhang's own reference [7] also gives.
- **Files not opened, as the brief requires.** No `checkpoint.md`, `log.md` or `PROMPT.md`; no note other than the scoping note; no report in `checks/` other than the two named; not `PROGRESS.md`; no other file of `work/track-3-coalescence/`, and no file of `work/numerics-busemann-brownian/` outside `sources/`, which excludes `sources.md`. The changed lines cite no numbered statement of another file. No numerics were run.

## Verdicts

### Claim 1: the issues of the delta check

1. **Issue 1, major, Theorem 4 attribution: repaired as asked, with a remaining minor imprecision (issue 2 below).**
   - Line 61 now attributes the case $\varepsilon=0$ to [Zhang 2020, Theorem 1.1, p. 3, and the remark on p. 2], cites [Basu–Sarkar–Sly 2019, Theorem 2, p. 4] as the semi-infinite counterpart, and limits the novelty to the extension to $0<\varepsilon\le(c_0/t(z))^{2/3}$ through (UC23), the dyadic confinement for $\omega^\varepsilon$-geodesics, and [Basu–Hoffman–Sly 2022, Lemma 3.3 and Proposition 3.4] applied to near-optimal $\omega^0$-paths. The reference "our shifted-target averaging identity (UC17)" is gone.
   - I checked every locator. Theorem 1.1 is on p. 3 of arXiv:1912.07733v2 and the remark on directions is on p. 2. Section 1.1 starts on p. 2. Proposition 2.6 is on p. 5. BSS Theorem 2 is on p. 4 of arXiv:1704.05219v3. BHS Lemma 3.3 is on p. 10 and Proposition 3.4 on p. 11.
   - (UC22) is Zhang's argument for the upper bound. Zhang's Lemma 2.4 gives $E_1\subset E_3$ through planar ordering, and the proof of Theorem 1.1 on p. 5 gives the counting identity. Step 7 uses the same inclusion, without the rotation by $\pi$ that Zhang needs only for the lower bound.
   - Two statements about Zhang go beyond what he proves:
     - The text says Zhang "proves matching upper and lower $R^{-2/3}$ coalescence bounds for finite geodesics in every fixed non-axial direction". Theorem 1.1 is proved for the target $(n,n)$ only. The remark on p. 2 says that "following our arguments, the same result also holds" in other non-axial directions, without proof and without uniformity over a cone of directions.
     - The locator "pp. 2 to 7" misses p. 8, where the proof of Proposition 2.6 ends. Proposition 2.6 is the bound on the expected count, which the rest of Step 7 replaces; it is not the identity (UC22).
   - Both are minor, because they credit Zhang with more, not less. Issue 2 below gives the repair.
2. **Issue 2, major, Theorem 3 attribution: repaired as asked.**
   - Line 61 now cites [Alexander 2023, Theorem 1.5, p. 10]. I checked each claim about it against arXiv:2001.08736v2:
     - A1 on p. 6 is continuous passage times with $\mathbb Ee^{\lambda\tau_e}<\infty$.
     - A2 on p. 7 is $\chi_-=\chi_+=\chi\in(0,1)$, where $\chi_-$ is defined on p. 6 by $\liminf\log\operatorname{var}T(0,re_1)/(2\log r)$. It therefore contains a lower bound on the variance exponent.
     - A3 on p. 7 is the two-sided bound (1.6), $C_5|y-y_\theta|^2\le d(y,B_g)\le C_6|y-y_\theta|^2$, for all $\theta$ within $\epsilon_0$ of $\theta_0$.
     - Theorem 1.5 assumes $d=2$ and $C_{13}\le|x-y|\le r^\xi\nu_\Delta(r)$, and bounds $P((U^\theta_{xy})_1\ge r)$ above by $|x-y|/(r^\xi\nu_4(r))$, with $\xi=(1+\chi)/2$ by (1.14) on p. 10.
   - The comparison sentence is correct. Theorem 3 has $\alpha(p,\beta)\le3/10$ and $\alpha(\chi)\le4/9$, both below $1/2<\xi$ for every $\chi$. Alexander's Theorem 1.5 concerns geodesic rays only, so "covers both finite targets and semi-infinite geodesics" is a true distinction. Two phrases are imprecise; see issue 5.
   - Section 6, item 1, line 205, now says that the bound $4/9$ concerns only the multi-slab scheme of Theorem 3 and is not a limit on coalescence exponents under curvature and fluctuation hypotheses. That is the delta check's wording.
   - `RULED-OUT.md` at `9489e99` has no entry for this heuristic.
3. **Issue 3, minor: repaired as asked.** Line 163 has $\frac12c_{\mathrm{low}}s\min(r_0/2,r_*)^p$. I rederived it: the deviation $\delta=2(z-y)/s$ has $|\delta|>r_0/2$, and the two-point form of (UC6a) at $(2y-s)/s$ gives $2c_{\mathrm{low}}\min(|\delta|,r_*)^p$ in $\psi$, which is $c_{\mathrm{low}}s\min(\cdot)^p$ in $g$. Half of it absorbs the (UC15) errors for $s\ge s_0$.
4. **Issue 4, minor: repaired as asked.** Line 165 includes $v=z$ only when $t(z)<4S_k(t)$. Every use is covered:
   - In the top range, $k=0$ and $t>t(z)/2$, so $t(z)<2t$; this covers the pairs $(x_0,z)$ and $(p(t),z)$.
   - In the backward induction, $k=K$ and $t(z)<4S_K(t)$.
   - Then $|z-u|_1\le4S_k(t)$, and the probability $(2LS_k(t))^{-16}$ per pair holds.
5. **Issue 5, minor: repaired as asked.**
   - In part 1 the window is now $K_0t(z)^{1/2}$, and $K_0t(z)^{-1/2}\le K_0L^{-1/2}\le K_0L^{-1/(2p)}=K_0L^{-(1-\chi)/p}$ because $p>1$ and $\chi=1/2$.
   - In part 2, $K_0t(z)^{-(1-\chi)/2}\le K_0L^{-(1-\chi)/2}=K_0L^{-(1-\chi)/p}$ because $p=2$.
   - Lines 167 and 169 use this bound consistently. The windows match the statements on lines 35 and 38.
6. **Issue 6, minor: repaired as asked.**
   - The splitting at $u_z$ gives $\frac{c_{\mathrm{low}}}{2}(t(z)-t)\min(|u'-u_z|^2,r_*^2)\le3C'\sqrt{2L\log(2L)}$, where $u'$ is the slope of $z-p(t)$. Above the new threshold this makes the minimum at most $\frac12\rho_0^2<r_*^2$, so $|u'-u_z|\le\rho_0/\sqrt2\le\rho_0$.
   - The same holds for $|u_t-u_z|$ because $t\ge b_0$ is polylogarithmic in $L$.
   - Then $|u_t-u_*|\le\rho_0+r_0/8\le r_0/4$, which places all three points in the cone of half-width $r_0/2$.
7. **Issue 7, minor: repaired as asked.**
   - In Case 2, $\mu_Z\ge\frac13wN$ and $R_{\max}=(B/\Delta)w$ give $\mu_Z/(8R_{\max})\ge\Delta N/(24B)$.
   - $\Delta N\ge8C'L^\chi(\log2L)^{\kappa_*}$, with $B=C'm^\chi(\log2L)^{\kappa_*}$ in part 2, and $B=C'm^{1/2}(\log2L)^{1/2}$ with $\kappa_*=1/2$ in part 1, gives $\Delta N/(24B)\ge\frac13(L/m)^\chi\ge\frac13N^\chi$.
   - The two parts are then treated separately and correctly.
8. **Issue 8, minor: repaired as asked.**
   - Line 119 states the vertical bound for $S^{+,2}_M(t)$ by exchanging $e_1$ and $e_2$. I checked the exchange against [JRS23, Theorem A.1(b), p. 49], which defines $I^<:=\{x:x\not\ge z\text{ for every }z\in I\}$. For $I=\{x\ge m\}$ this gives $I^<=\{x\le m-1\}$.
   - The variables $B^{\xi(t)+}((m,0),(m,k))$ have start $(m,0)\in I$. The recovery bound $B^{\xi(t)+}(0,(m,k))\ge L((0,0),(m-1,k))$ uses only weights in $I^<$, and $k_1=\lceil\frac{1-t}{t}m\rceil$ is the direction $\xi(t)$.
   - The second-order bound $\Delta\le C(M+1)^2/m$ uses only differentiability of $f'_+$ at $t$, which is symmetric.
   - Lines 125 and 129 now apply the vertical bound at $t_1$ and at $t_2$, and lines 127 and 129 apply (UC16) at $t_2$ and $t_1$. $D_2\cap(1-D_2)$ is no longer needed and was removed.
   - I checked the comparison point $(T-\lfloor(1-a_*)T\rfloor,0)$ on line 127. Every integer $j\ge a_*T$ satisfies $j\ge\lceil a_*T\rceil=T-\lfloor(1-a_*)T\rfloor$, and $(T-H')(\mu_1(t_2)-\mu_1)\ge a_*T\cdot4M_{\mathrm{shape}}/a_*$.
9. **Issue 9, minor: repaired as asked, with a remaining implicit step (issue 4 below).**
   - The proof of $\eta(\tau)$ is moved to line 121, before $t_1$, $t_2$ and $\tau_0$ are chosen. I rechecked the maximization: for $s=\min\{(c_1')^2\tau^2/(16M^2),1/4\}$ the value is at least $\min(c_1'/8,(c_1')^2\tau/(16M_{\mathrm{shape}}))$.
   - The level-$L$ comparison on line 129 now states both margins. I rederived them: $\mathbb E G'_{0,(j,L-j)}\le L(\mu_1+\frac14(\mu_2(t_2)-\mu_1))$ for $j\le\tau_0L$, the deterministic path has mean $H_L\mu_1$, and the concentration slack is $\frac14(\mu_2(t_2)-\mu_1)L$. Together with $L-H_L\ge\frac34L$ these leave the margin $\frac14(\mu_2(t_2)-\mu_1)L$, and symmetrically for $\gamma^-$.
10. **Issue 10, minor: repaired as asked.** With $u=e^{\lambda A_z}$, the integrand vanishes on $\{\omega^0_z\le\tau_z\}$. Memorylessness gives $\mathbb P(\omega_z^0>\tau_z)e^{\lambda A_z}\lambda^2/(1-\lambda)^2$, which equals the stated right-hand side.
11. **Issue 11, minor: repaired as asked** (line 140).
12. **Issue 12, minor: repaired as asked** (line 150). $\frac12\mu_Z\ge\frac13wN\ge\frac14p_*wN$ in Case 2 because $p_*<1$.
13. **Issue 13, minor: repaired as asked** (line 155). The expectation is $2(N+1)+2N$.
14. **Issue 14, minor: repaired as asked** (lines 142 and 175). The "$m/3+1$ levels" give $m/3$ half-open vertices in the tube. On line 142, $7m/16-m/3=5m/48\ge1$ for $m\ge64$. The Gaussian decrease $(m/3)\cdot25\Delta/m>8\Delta$ and the Chernoff count $k\ge m/3$ on line 148 are consistent with the new definition. In Step 6 the count uses $b(R_{\max})\ll m$, as before.
15. **Issue 15, minor: repaired as asked** (line 146). [Gozlan–Léonard 2010, Theorem 13.1, p. 73] is the Prékopa–Leindler inequality.
16. **Issue 16, minor: repaired as asked** (line 59). Remark 4.12 is on p. 81 of arXiv:1511.03262v2.
17. **Issue 17, minor: repaired as asked**, with one incomplete entry (issue 6 below). The five references are added. The data for Zhang and Alexander match the journals. Newman–Piza and Sparre Andersen are marked as originals not checked.
18. **Issue 18, minor: points 1, 2 and 5 repaired as asked; point 4 repaired with a slip; point 3 repaired wrongly.**
    - **Point 1.** Line 192 now states the $2m_R$ shift. I checked the arithmetic: $\gamma_0$ lies within $\frac1{16}\ell^{1/16}R^{2/3}$ at level $2R$ and $\frac18\ell^{1/16}R^{2/3}$ throughout. With $2m_R\le\frac14\ell^{1/16}R^{2/3}$, $\gamma_{m_R}$ lies within $\frac12$ at level $2R$ and $\frac34\le1$ throughout.
    - **Point 2.** Line 194 states $\sqrt2m_R\le\ell^{1/16}R^{2/3}$. The shifted starts $(k_z-j,-k_z+j)$ lie at Euclidean distance $j\sqrt2$ from the centre of $A'_R$, so they lie in $A'_R$.
    - **Point 5.** Line 196: $R\ge(\ell_0+1)^{100}$ gives $R^{0.01}\ge\ell_0+1$.
    - **Point 4.** Line 190 names $U_{0,v';\varphi/2}\subset U_{0,v;\varphi}$ and the constants $2C_a$ and $c_a/8$. Applying (UC23) with parameter $\varphi/2$ requires $\varphi\ge2\varphi_0$, not $\varphi\ge\varphi_0$ (issue 3 below).
    - **Point 3.** The premise of the delta check was false. Basu–Hoffman–Sly define $\ell(\gamma):=\sum_{v'\in\gamma\setminus\{v\}}\xi_{v'}$ and $T_{u,v}:=\max_\gamma\ell(\gamma)$ (arXiv:1811.04908v2, p. 1). These are half-open weights. Their Lemma 3.3 and the event $G_\ell$ of Proposition 3.4 use them. The text at `7474e51` was therefore consistent with that paper. The repair switches Step 7 to inclusive weights "used in [Basu–Hoffman–Sly 2022]", which is a false statement about the source, and it opens a small gap at the step that triggers $G_\ell$ (issue 1 below).

### Claim 2: the accepted claims are unchanged except as the round states

**Accepted.**
- Lines 1 to 58 are identical at `7474e51` and `9489e99`. These lines hold Section 1, the statements of Proposition 1, Theorems 2, 3 and 4, the Remark, Proposition 5 and its scope paragraph.
- Step 1, Step 2, and the proof of Proposition 5 (line 98) are unchanged.
- In Steps 3 to 7 the only changes are those listed in claim 3, each of which the round states.

### Claim 3: every other changed line

**Accepted after minor repairs 1, 3 and 4.**
- Every changed line lies in the scope that the round states:
  - lines 59 and 224 to 226: items 16 and 17;
  - line 61: items 1 and 2;
  - line 104: item 10;
  - lines 119, 121 to 123, 125 to 127 and 129: items 8 and 9;
  - line 133: removal of the paragraph moved to line 121, item 9;
  - lines 140, 142, 146, 150 and 155: items 11, 14, 15, 12 and 13;
  - line 163: item 3;
  - lines 165, 167 and 169: items 4, 5 and 6;
  - lines 175 and 179: items 14 and 7;
  - lines 190 to 196: item 18;
  - line 205: item 2;
  - lines 210 and 215: item 17.
- No other line changed. The title, every tag (UC1) to (UC24), and every statement are unchanged.
- Each changed line is correct, except for the three slips recorded as issues 1, 3 and 4.
- The round's coordinator note for `RESULTS.md` repeats the claim that Theorem 4 at $\varepsilon=0$ "is the upper bound of [Zhang 2020, Theorem 1.1]". It should carry the precision of issue 2.

### Claim 4: the document as a whole

- **Claims that stand, with their labels.**
  - Proposition 1: proved, accepted. It is the classical discrete arcsine law, with a self-contained proof.
  - Theorem 2, part 1: proved, accepted.
  - Theorem 2, parts 2 and 3: proved, accepted. Part 3 is proved on the extended space at $\xi_*\in\mathcal D$, and on the canonical space when $\underline\xi_*=\xi_*=\overline\xi_*\in\mathcal D$.
  - Theorem 3: conditional on (UC6a) uniformly on $[u_*-r_0,u_*+r_0]$ and (UC6b) at $u_*$, and in part 2 also on the cone fluctuation tail. Accepted.
  - Theorem 4: proved in the regime $t(z)\le c_0\varepsilon^{-3/2}$. Accepted after minor repairs 1 and 3, which do not affect the statement.
  - The Remark: the ratio (UC10) is proved, and the coalescence tail is open.
  - Proposition 5: a proved control. Its scope paragraph is correct.
  - Section 6: (UC24) is open, and items 1 and 2 are labelled heuristic.
- **Remaining issues.** No fatal or major issue remains. Six minor issues are listed below.
- **Baseline.** No claim goes strictly beyond the baseline of `AGENTS.md`, and the document now says so correctly for each claim.
  - Theorem 2 has exponent $1/4$, the same as `FPP` Result 31 and R31 (line 59).
  - Theorem 3 is conditional on hypotheses that are not known for any non-integrable law, and its exponents are at most $4/9<1/2$ (line 61).
  - Theorem 4 does not reach fixed $\varepsilon>0$ as $t(z)\to\infty$, and at $\varepsilon=0$ on the diagonal it follows from Zhang's theorem (line 61).
  - Theorem 2, part 1, is classical existence plus an elementary localization (line 59).
  - Proposition 1 is classical.
- **Reliance on arXiv:2611.33433v1.** None.
  - The preprint appears only in the note on line 11, the phrase "without invoking" on line 21, and the reference list.
  - Line 11 states its Theorem 2.1 correctly against v1, p. 6: (A1) non-degenerate law, (A2) $\mathbb E[(\omega_0^-)^{p_1}]<\infty$ for some $p_1>1$, (A3) $\mathbb E[(\omega_0^+)^{p_2}]<\infty$ for some $p_2>4$, and conclusion $g$ differentiable on $\operatorname{ri}U$.
  - Theorem 2, part 3, keeps the hypothesis $\xi_*\in\mathcal D$. Theorem 3 derives $\underline\xi_*=\xi_*=\overline\xi_*\in\mathcal D$ from (UC6a) and (UC6b) at $u_*$ (line 161), not from the preprint.

## Issues

1. **Minor. Line 194, Step 7: half-open and inclusive weights in the application of Basu–Hoffman–Sly.**
   - Basu–Hoffman–Sly use half-open weights, $\ell(\gamma):=\sum_{v'\in\gamma\setminus\{v\}}\xi_{v'}$ (arXiv:1811.04908v2, p. 1). Their Lemma 3.3 and the event $G_\ell$ of Proposition 3.4 are stated for these. The phrase "for the inclusive weights used in [Basu–Hoffman–Sly 2022]" is false.
   - As written, the step proves $\ell^{0,\mathrm{incl}}(\gamma_{j_a}|_{[0,2R]})\ge S(\gamma_{j_a}(2R)-u_{j_a})-c_1\ell^{1/4}R^{1/3}$, with no slack. The event $G_\ell$ needs the half-open weight, which is smaller by the endpoint weight $\omega^0_{\gamma_{j_a}(2R)}\ge0$, so $G_\ell$ is not triggered as written.
   - The clause "equivalently, ... at most $12\log R$ outside probability $R^{-10}$" is not an equivalence. Its loss is not budgeted in the choice of $\ell_0$, and its probability is missing from the display on line 195.
   - Repair: return to the half-open weights of `7474e51`, which match Basu–Hoffman–Sly. Write "each subpath $\gamma_{j_a}|_{[0,2R]}$ is a half-open $\omega^\varepsilon$-geodesic with $2R$ half-open vertices, so $\ell^0(\gamma_{j_a}|_{[0,2R]})\ge T^0_{u_{j_a},\gamma_{j_a}(2R)}-4\varepsilon R\ge T^0_{u_{j_a},\gamma_{j_a}(2R)}-c_0^{2/3}R^{1/3}$". Apply [Basu–Hoffman–Sly 2022, Lemma 3.3] to $T^0$, and choose $\ell_0(\delta,c_0)$ with $c_0^{2/3}\le\frac12c_1\ell_0^{1/4}$. Delete the phrase about inclusive weights and the "equivalently" clause. (UC9) is unaffected.
2. **Minor. Line 61, precision of the attribution to Zhang.**
   - [Zhang 2020, Theorem 1.1, p. 3] is proved for the target $(n,n)$ and starts $\pm(\lfloor k^{2/3}\rfloor,-\lfloor k^{2/3}\rfloor)$, with $R>R_0$ and $n>Rk$. The remark on p. 2 asserts the other non-axial directions "following our arguments" and does not prove them.
   - Theorem 4 at $\varepsilon=0$ has adjacent starts and every target with $\delta\le z_2/z_1\le\delta^{-1}$.
   - The locator for (UC22) points to Proposition 2.6, which is the count bound, and its page range "pp. 2 to 7" misses p. 8, where the proof of Proposition 2.6 ends.
   - Repair: replace the clause from "For $\varepsilon=0$" to "Theorem 2, p. 4]" by: "For $\varepsilon=0$ and $z=(n,n)$, `(UC9)` follows from the upper bound of [Zhang 2020, Theorem 1.1, p. 3] with $k=1$, because $\Gamma(x_0,z)$ lies between $\Gamma((1,-1),z)$ and $\Gamma((-1,1),z)$ by [Zhang 2020, Lemma 2.2, p. 4]; Zhang states on p. 2, without proof, that his argument gives the same bounds in every fixed non-axial direction. The averaging `(UC22)` is the upper-bound half of [Zhang 2020, Lemma 2.4, p. 4] combined with the counting identity in the proof of his Theorem 1.1, p. 5; the bound on the expected count, which the rest of Step 7 replaces, is [Zhang 2020, Proposition 2.6, p. 5, proved on pp. 7 to 8]. The semi-infinite counterpart is [Basu–Sarkar–Sly 2019, Theorem 2, p. 4]." The coordinator's line for R14 should use the same wording.
3. **Minor. Line 190, odd levels.**
   - Applying (UC23) to $v'$ with parameter $\varphi/2$ needs $\varphi/2\ge\varphi_0(\delta,c_0)$.
   - (UC23) also needs $\delta/4\le v'_2/v'_1\le4/\delta$. This holds at every point where it is applied, since those points have slope in $[\delta/2,2/\delta]$ and level at least $2R_0$.
   - Repair: replace "$\varphi\ge\varphi_0(\delta,c_0)$" by "$\varphi\ge2\varphi_0(\delta,c_0)$", and add "and $\delta/4\le v'_2/v'_1\le4/\delta$ because $\delta/2\le v_2/v_1\le2/\delta$ and $S\ge S_0(\delta)$". The choice of $\ell_0$ on line 192 already makes $\varphi=\frac1{16}\ell^{1/16}$ as large as needed.
4. **Minor. Line 123, range of $\eta$.**
   - $\eta(\tau)$ is proved on line 121 for $\tau\in(0,1/2]$ and points $(1-t,t)$, while $\xi(t_1)=(t_1,1-t_1)$. The bounds $\eta(1-t_1)$ and $\eta(t_2)$ therefore need $1-t_1\le1/2$ and $t_2\le1/2$, and the text does not say why these hold.
   - Both follow from the choice of $t_1$ and $t_2$. The identity $\ell_u(u)=g(u)$ gives $(1-t_1)(\mu_2(t_1)-\mu_1)\le M_{\mathrm{shape}}$ and $t_2(\mu_1(t_2)-\mu_1)\le M_{\mathrm{shape}}$.
   - Repair: add after the display on line 122: "Since $(1-t_1)(\mu_2(t_1)-\mu_1)\le M_{\mathrm{shape}}$ and $t_2(\mu_1(t_2)-\mu_1)\le M_{\mathrm{shape}}$, this choice forces $1-t_1\le(1-b_*)/4\le1/4$ and $t_2\le a_*/4\le1/4$; writing $\xi(t_1)=(1-t',t')$ with $t'=1-t_1$ and $\xi(t_2)=(1-t'',t'')$ with $t''=1-t_2$, the lower bound applies with $\tau=1-t_1$ and $\tau=t_2$."
5. **Minor. Line 61, the comparison with Alexander.**
   - "Includes Gaussian weights" suggests that Theorem 3 covers other laws, but it is stated for Gaussian weights only.
   - "Assumes only an upper fluctuation tail" is true of part 2, while part 1 assumes no fluctuation tail.
   - Repair: replace "includes Gaussian weights, and assumes only an upper fluctuation tail with no lower fluctuation bound" by "is stated for Gaussian weights, which take negative values and are not first-passage times, and assumes no fluctuation hypothesis in part 1 and only an upper fluctuation tail in part 2, with no lower fluctuation bound".
6. **Minor. Line 215, reference entry.** The entry for Basu–Sarkar–Sly lacks its journal. Repair: add "J. Math. Phys. 60 (2019), no. 9, 093301" before the arXiv number.

## What remains open or unchecked

- **Open, as the document states.**
  - (UC24): a coalescence exponent above $1/2$ at fixed $\varepsilon>0$ or in Gaussian last-passage percolation.
  - The near-axis Gaussian coalescence tail of the Remark.
  - The hypotheses (UC6a), (UC6b) and the cone fluctuation tail of Theorem 3, for every non-integrable law.
- **Not rechecked in full.** These lines are unchanged since `7474e51`, and I rely on the delta check for them:
  - Steps 1 and 2 and the proof of Proposition 5;
  - Step 3 except line 104;
  - the parts of Steps 4 to 6 that did not change;
  - the dyadic confinement scheme of Step 7 and (UC23), except the changed bookkeeping;
  - whether the set-up of [Basu–Hoffman–Sly 2022, Proposition 3.1] covers the slanted segments $A'_R$ centred at $(k_z,-k_z)$.
- **Cited results taken as stated, proofs not checked.**
  - [JRS23, Theorem A.1(b) and (e)];
  - [Basu–Hoffman–Sly 2022, Lemma 3.3 and Proposition 3.4];
  - [Basu–Ganguly–Zhang 2021, Theorem 4.1 and Proposition C.8];
  - [Balázs–Basu–Bhattacharjee 2023, Proposition 2.1];
  - Zhang's Theorem 1.1 and Alexander's Theorem 1.5.
- **Sources checked only partly.**
  - Zhang (2020): pp. 1 to 8, not the appendix.
  - Basu–Sarkar–Sly (2019): pp. 1 to 5.
  - Alexander (2023): pp. 1 to 11.
  - arXiv:2611.33433v1: the assumptions and the statement of Theorem 2.1 only.
- **Literature.** Zhang (p. 2) cites Balázs–Busani–Seppäläinen, arXiv:2001.03961, for a finite-geodesic bound of the same order when $n>(Rk)^5$. The document does not cite it; citing it would be optional. I did not search for coalescence results for perturbed exponential weights in the regime $\varepsilon\le(c_0/t(z))^{2/3}$, so the novelty of Theorem 4 for $\varepsilon>0$ is accepted only on the sources above.
- **Files not opened.** `strip-coalescence-lpp.md`, Step 1, and `finite-scale-curvature-variance.md`, Theorem 1, which none of the changed lines uses.

Referee report complete.
