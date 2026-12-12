# Delta check of result 15: perturbed exponential and Gaussian weights

Independent referee in a fresh context, 2026-12-06, following `scripts/suna/briefs/2026-12-06-referee-delta-15.md`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. All line numbers refer to `N/perturbed-exp/REPORT.md` at commit `cd00e94` unless stated otherwise. I did not open the author's reasoning, `log.md`, `PROMPT.md`, `code/`, `data/`, `figures/`, `.build/`, `N/fixes/`, or any file the brief excludes.

## What I checked

1. The report. `N/perturbed-exp/REPORT.md` at `cd00e94` (373 lines) against `0f8e384` (373 lines). The diff changes 28 lines: 3, 5, 14, 27, 41, 54, 55, 60, 71, 76, 82, 84, 94, 158, 176, 178, 180, 188, 242, 258, 262, 271, 282, 294, 296, 361, 363 and 373. No line was added or removed. I read each changed line in full at both commits, with a word diff, and I read the unchanged lines that the changes depend on: 48, 100 to 149, 156 to 160, 180, 189 to 238, 264 to 274 and 317 to 373. I did not check Section 5, which is unchanged.
2. The corrections file. `N/perturbed-exp/corrections-2026-12-06.txt` at `cd00e94`, with its sections for referee G1, for referee G2 ("Round 2"), and "Round 3, fixes of 2026-12-06".
3. The referee reports. G1 is `checks/2026-12-06-perturbed-exp-part-1-referee.md` and G2 is `checks/2026-12-06-perturbed-exp-part-2-referee.md`. The brief says to read them at `0f8e384`, but they are not in that commit: `git show 0f8e384:<path>` fails for both. They were added in commits `a745d0e` (G1) and `f1fe998` (G2), and I read them at `cd00e94`.
4. Rules and controls. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at `cd00e94`, including the controls RO-1 and RO-2.
5. Background, at `cd00e94`.
   - `N/power-variance/REPORT.md`: condition (U3) at line 182, and Lemma 4.1 with Step 2 of its proof, including its almost-everywhere corollary.
   - `N/brownian-limit/REPORT.md`: Sections 1 and 2 and Remark 4.1 (line 277). A grep for equation tags also printed lines 132, 135 and 147 of its Section 3, which include the statement of (BL13). I read nothing else in Section 3.
   - I did not open `N/REPORT.md`.
6. Sources. The text files in `N/sources/` are extractions of the PDFs listed in `N/sources.md` at `cd00e94`. They are untracked, so I read them from disk.
   - `arXiv:1908.09040v3` (3 Sep 2021): (1.1), p. 6; (2.5), p. 8; Section 2.2 with the geodesics (2.12) and (2.13); Theorem A.1(a), (c), (e), (i), (k) and (l), pp. 49 to 50; Theorem A.4(b), p. 51.
   - `arXiv:2507.08757v2` (11 Feb 2026): (2.2) and (2.3), p. 4; Theorem 2.7 and Theorem 2.11 with their references [23] and [15]; (2.21), (2.24), (2.26) and Definition 2.12, p. 10; Theorem 3.4 and Proposition 3.5, p. 12; Theorem 3.10 and Corollary 3.13, p. 13; Corollary 4.12; Lemma A.4, p. 28.
   - `arXiv:1810.03580v2` (21 May 2019): Theorem 4.4, p. 15; Theorem 4.8, p. 17.
   - `arXiv:1510.00860v3` (27 Nov 2026): the note on the first page; Lemma 4.1(a) and (b) with proof, pp. 16 to 17; the note at the head of Appendix A; (A.1) to (A.6), pp. 30 to 31; Theorem A.1, p. 31.
   - `arXiv:1510.00859v2` (24 Jul 2016): the paragraph after Assumption (2.1), p. 6; Theorem 3.1(i), p. 10; Lemma 4.1 and (4.4), p. 15.
   - `arXiv:math/0301055v4` (6 Apr 2005): Propositions 2.1 and 2.2, Theorems 2.3 and 2.4 and (2.8), pp. 4 to 5.
   - `arXiv:0909.1352v3` (11 Sep 2010): Lemma 3.4, p. 5; Section 7.2, p. 17.
   - `arXiv:1511.03262v2` (2 Sep 2016): Theorem 3.13 and (3.18), pp. 49 to 50; Theorem 4.11 and Remark 4.12, p. 80.
   - `arXiv:1010.4914v3` (28 Feb 2012): Theorem 1.2 with (1.15), from the copy in `~/.cache/lpp-referee-sources/watbled/`.
   - Not opened: `arXiv:2611.33433v1`, beyond its version and date in `N/sources.md`; `arXiv:1510.00860v1`; Bobkov and Ledoux (1997); `arXiv:0901.2450v3`; `arXiv:1003.3852v1` and `arXiv:1810.03656v5`, whose locators did not change.
7. Numerical sanity check, which decides nothing. For the exponential shape $g(x,y)=(\sqrt x+\sqrt y)^2$ at $s\in\{0.05,0.2,0.3,0.5,0.7,0.93\}$ and $m\in\{1,2,5,17,100,1000,10^5\}$, I evaluated $\Delta_m(k)-\Lambda(k-\rho m)^2/m$ over all $k$ with $|k-\rho m|\le r_0m$. The constants $\Lambda$, $h_0(s)$ and $r_0$ were computed as in Remark 3.1, Round 3. The maximum was $4.5\times10^{-13}$, which is rounding. The script ran in a scratch folder outside the repository, on one core under `nice -n 10`.

## Verdicts

### Claim 1. G1's issues

Accepted after the listed repairs: every one of G1's issues 1 to 10 was repaired, as asked or differently and correctly, and the remaining defects are the minor issues 3, 6, 7 and 8 below.

- **G1 issue 1 (major): identification of the Busemann limit with $B^{h_*}$, Step 1 of Theorem 1 at line 84.** Repaired differently and correctly, subject to issues 6 and 7. The author wrote out G1's three substeps as a proof, which I checked in full.
  - **Substep (a), the point-to-point limit cocycle $L$.**
    - Borel event. $V_n(x,y)$ is countable, so $\limsup_n\sup_{V_n}$ and $\liminf_n\inf_{V_n}$ are Borel functions of $\omega$.
    - Convergence along every admissible sequence implies that the two quantities are equal and finite. Otherwise, choose $v_n\in V_n(x,y)$ that nearly attain the supremum, and others that nearly attain the infimum; both sequences are admissible, and interleaving them gives an admissible sequence without a limit.
    - Conversely, every admissible sequence lies eventually in each $V_n$, so equality and finiteness give convergence.
    - The report says "equality" but omits finiteness (issue 7). The step is correct once finiteness is added.
    - The equivalence with (2.5) of `arXiv:1908.09040v3` stated at line 27 is correct. A sequence with $v_n/n\to\xi$ has $|v_n|_1/n\to1$. Conversely, an admissible sequence has subsequences with strictly increasing $|v_k|_1$, which can be completed by $\lfloor n\xi\rfloor$.
    - Existence. Theorem A.1(a) builds $(\omega,B^{\xi\pm})$ on a Polish extension whose $\omega$-marginal is $\mathbb P$. Theorem A.1(l) gives the limit (2.5), equal to $B^\xi$, on a full-measure event whenever $\underline\xi,\xi,\overline\xi\in\mathcal D$; for $\xi_*\in\mathcal E$ we have $\underline\xi_*=\xi_*=\overline\xi_*$. The event that the limit exists is an event of $\omega$ alone, so it has $\mathbb P$-probability one, and on it $L=B^{\xi_*}$. Hence $(\omega,L)$ has the joint law of $(\omega,B^{\xi_*})$.
    - Cocycle properties. Theorem A.1(c) and (e) give the cocycle property, recovery, $L^1$ and the mean $\nabla g(\xi_*)$. These are Borel conditions on the pair, so they transfer to $L$ through the joint law. Shift covariance also follows from the definition of $L$.
    - Forward measurability holds because $G_{x,v}-G_{y,v}$ depends only on $(\omega_z)_{z\ge u}$ when $x,y\ge u$, and the $\limsup$ representative preserves this.
    - Strong mixing holds because $L$ is a shift-covariant factor of an i.i.d. field.
    - For Testbed 1A, Assumption (2.1) of `arXiv:1510.00859v2` holds with $c=\varepsilon a_V$, so Theorem 3.1(i) applies.
  - **Substep (b), $L\in\mathcal K_c$.**
    - Condition (A.4) of `arXiv:1510.00860v3`, p. 30. For $y\not\le0$, the variable $L(y,y+e_i)$ is $\mathcal F_y^+$-measurable and $0\notin y+\mathbb Z_{\ge0}^2$, so the conditioning $\sigma$-algebra lies in $\sigma(\omega_x:x\ne0)$, which is independent of $\omega_0$. The tie-breaking variables of the $e_1$ rule (2.24) of `arXiv:2507.08757v2` are deterministic. Hence (A.4) holds, including the correction to (A.4) in version 3.
    - Conditions (A.3) and (A.5) hold for i.i.d. nondegenerate weights.
    - Condition (A.6) follows from (2.26) of `arXiv:2507.08757v2`, which Lemma A.4, p. 28, gives for every cocycle in $\widehat{\mathcal K}$ under (2.2), (2.3) and $\mathbb E\omega_0^2<\infty$; all three testbeds satisfy these. Apply it at each of the countably many $u\in\mathbb Z^2$. The tail of the geodesic from $u$ after any of its points $w$ is the geodesic from $w$.
    - The cocycle geodesics of Theorem A.1 of `arXiv:1510.00860v3`, p. 31, with the $e_1$ rule are the rightmost geodesics of (2.24).
    - The alternative route through `arXiv:1908.09040v3`, Theorem A.4(b), is correct, but it is not "direct": coalescence must be carried over from $B^{\xi_*}$ to $L$ through the joint law (issue 6(b)).
    - As a cross-check, `arXiv:2507.08757v2`, Corollary 4.12, states $\mathcal K_c=\mathcal K^+$, which gives $L\in\mathcal K_c$ from forward measurability alone. The report does not use this, and it is also a preprint result.
  - **Substep (c), the identification.**
    - $h(L)=-(\mathbb EL(0,e_1),\mathbb EL(0,e_2))=h_*$ by (2.21) and ergodicity.
    - Proposition 3.5 gives $h_*\in\mathcal H$ because $\xi_*\in\mathcal D$.
    - Theorem 3.10 gives $B^{h_*}\in\mathcal K_c^+$ with $h(B^{h_*})=h_*$.
    - Theorem 3.4(c) gives $L=B^{h_*}$ almost surely, and uniqueness in $\mathcal K_c$ for the tilt $h_*$.
    - All locators are correct. This substep rests on the preprint `arXiv:2507.08757v2`, as lines 3, 5, 54, 55 and 361 now state.
- **G1 issue 2.** Repaired as asked at line 27.
  - `arXiv:1510.00859v2`, Lemma 4.1 and (4.4), p. 15, gives $\underline\xi,\overline\xi\in\operatorname{ri}U$.
  - $\mathcal D=\operatorname{ri}U$ is attributed to `arXiv:2611.33433v1`, Theorem 2.1. I did not open it.
  - The equivalence with (2.5) is proved as checked under issue 1.
- **G1 issue 3.** Repaired as asked.
  - Neither "Electron. J. Probab." nor "subsequent published theorems" appears at `cd00e94`.
  - `arXiv:2507.08757v2` is cited as a preprint of 11 February 2026 at lines 3, 5, 27, 54, 55, 82, 361 and 373, and the split between published and preprint inputs is stated at lines 3, 54, 55 and 361.
- **G1 issue 4.** Repaired as asked at line 82, with G1's wording ("proved directly below ... not checked, gives a weaker form for $|\lambda|<1$"). The added clause on `arXiv:0909.1352v3`, Section 7, p. 17, matches the source: Section 7.2 says "adapting the proof of Lemma 3.4" gives $\exp(-\Omega(t^2/|x|))$ for $t\le|x|$ and $\exp(-\Omega(t))$ beyond, and gives no written proof.
- **G1 issue 5.** Repaired as asked: the words are deleted at lines 3, 5, 41, 60, 76, 82 and 363, and part 2 is renamed. One "exact" of the same kind remains at the unchanged line 365 (issue 10). The word "directly" at lines 5, 82, 84 and 262 is not one G1 listed, and at line 82 it is G1's own repair text.
- **G1 issue 6.** Repaired as asked at lines 27 and 361.
  - The new locators are correct: `arXiv:1510.00859v2`, p. 6, the paragraph after (2.1); `arXiv:1810.03580v2`, p. 17, Theorem 4.8; and the import of Theorem 2.7 of `arXiv:2507.08757v2` from its [23, Theorem 4.7], which is `arXiv:1810.03580v2`, Theorem 4.8.
  - The paraphrase of p. 6 at line 27 is correct; the one at line 361 is not (issue 4).
  - The import of Theorem 2.11 is attributed to version 3 of `arXiv:1510.00860`, whereas `arXiv:2507.08757v2` cites version 1 (issue 8).
- **G1 issue 7.** Repaired as asked at lines 3, 71 and 82, and also at line 5. Neither "common-upper-bound" nor "point-to-line" appears at `cd00e94`.
- **G1 issue 8.** Repaired as asked at line 94, with G1's text. The same correction was made in the description at line 5, which the corrections file lists under G1's scope but not under issue 8; it is correct.
- **G1 issue 9.** Repaired as asked at line 373, with the label, the $S<\infty$ branch with $\delta_F<1$ and $c_0=\rho_F(1-e^{-\delta_F})/(32C_F)$, and the reliance on `arXiv:2611.33433v1` and `arXiv:2507.08757v2`. The sentence that follows, added for G2 issue 10, has lost its subject (issue 9).
- **G1 issue 10.** Repaired, but line 14 now does both things G1 offered as alternatives. It requires $\operatorname{Var}(V_0)>0$ and $M_V>0$, and then says the excluded case is "included in Theorem 1"; line 48 still has a branch for $M_V=0$ (issue 3).

### Claim 2. G2's issues 1 to 10

Accepted after the listed repairs: every one of G2's issues 1 to 10 was applied, nine of them with G2's text, and the remaining defects are the minor issues 1, 9 and 10 below.

- **G2 issue 1 (major), line 262.** Repaired as asked: G2's replacement text appears verbatim in the first part of Remark 3.1.
  - The list of conclusions is correct.
  - The phrase "Theorem 1(1) without the words 'strongly unique' and '$\in\mathcal K_c^+$'" was written against line 55 at `0f8e384`. After G1's repair, line 55 has a separate sentence that begins "Moreover, resting on the preprint", which also asserts $h_*\in\mathcal H$, $L\in\mathcal K_c^+$ and $L=B^{h_*}$. The fixed-direction assumption gives none of these, and deleting the two phrases leaves the identification in place (issue 1).
  - The Round 3 addition is checked under claim 3.
- **G2 issue 2.** Repaired as asked at lines 5, 282 and 294; $M_{\mathrm{shape}}$ is now referred to by its symbol and definition. One "exact cancellation" remains at line 365 (issue 10).
- **G2 issue 3.** Repaired as asked at line 180. The new locator, "the proof of Lemma 4.1(a) and (b), pp. 16 to 17" of `arXiv:1510.00860v3`, is correct.
- **G2 issue 4.** Repaired as asked at line 178, with G2's text. I did not reopen `arXiv:0901.2450v3`.
- **G2 issue 5.** Repaired as asked at line 176, with G2's text: $\mu_1-\varepsilon a_V>1$, and no sign claim on $-\varepsilon a_V$.
- **G2 issue 6.** Repaired as asked at line 294, with G2's chain $g(k_i,m)-g(k_i,m-1)-m_0\le\widetilde p_2\le M_{\mathrm{shape}}(k_i+m-1)/(m-1)\le M_{\mathrm{shape}}(\rho+2)$.
- **G2 issue 7.** Repaired as asked: the label clauses are at lines 158, 188, 242, 271 and 296.
- **G2 issue 8.** Repaired as asked: G2's third and fourth sentences appear verbatim at line 3.
- **G2 issue 9.** Repaired as asked at line 258. The locator `arXiv:1511.03262v2`, Theorem 4.11 and Remark 4.12, p. 80, is correct.
- **G2 issue 10.** Repaired as asked at line 373, except for the grammar of the first sentence (issue 9).
  - (a) The three added bounds are correct. With $\mathbb P(R_{m,a}\ge x)\le L_0\exp(-\min(x^2/(2\sigma_-^2L_0),\lambda_-x/2))$:
    - At $x=\frac{c'_*}{12}(qL_0+m)$, each summand gains the term $L_0e^{-\lambda_-c'_*(qL_0+m)/24}$.
    - At $x=\frac{c_*}{192m}L_r^2\ge\frac{c_*C_W^2}{384}4^r\sqrt{N\log(4N)}$, using $m\le2N$, the extra term is at most $40\rho_*N\exp(-\lambda_-c_*C_W^24^r\sqrt{N\log(4N)}/768)$.
    - The bound $\mathbb E[Z_r^2]\le C(\sigma_-^2L_{0,r}\log(5L_r)+\lambda_-^{-2}(\log(5L_r))^2)$ is the bound G2 checked.
  - (b) and (c) are labeled heuristic, and (c) is G2's text.
  - The literature locators are correct: `arXiv:1511.03262v2`, Theorem 3.13, pp. 49 to 50; `arXiv:0909.1352v3`, Lemma 3.4, p. 5, and Section 7, p. 17; `arXiv:1010.4914v3`, Theorem 1.2.

### Claim 3. The Round 3 proof in Remark 3.1

Accepted after the minor repair of issue 2. The statement at line 262 is conditional on the following assumption, which I call (H). For every $\xi\in\operatorname{ri}U$, the almost sure limit $B^\xi(x,y)=\lim_k(G_{x,v_k}-G_{y,v_k})$ exists for all $x,y$ along every admissible sequence and lies in $L^1(\mathbb P)$, with mean $\nabla g(\xi)$ whenever $\xi\in\mathcal D$. Under (H), the remark states two conclusions: (PE28) holds at every $\xi\in\mathcal D$ with $C^{1,\alpha}$ upper contact, and $\mathbb E|B^\xi(0,Le_1)-L\mu_1(\xi)|\le C(\xi)L^{4/5}(\log_2(2L))^{1/5}$ holds for all large $L$ at Lebesgue-almost every $\xi$. The label "conditional ..., proved without citing `arXiv:2507.08757v2`, `arXiv:1908.09040v3`, or `arXiv:2611.33433v1`" is correct. I checked each step.

1. **Concavity of $f$.** $f(s)=g(s,1-s)$ is finite and concave on $[0,1]$ and continuous at the endpoints. Finiteness is Proposition 2.2 and continuity is Theorem 2.3 of `arXiv:math/0301055v4`, pp. 4 to 5. Concavity follows from Proposition 2.1(ii) and (iv), as Martin notes in Section 3. G1 verdict 2 checked the hypotheses (2.4) and (2.5) for all three testbeds.
2. **The set $\mathcal A_0$.** The right derivative $f'_+$ is nonincreasing on $(0,1)$. By Lebesgue's theorem it is differentiable almost everywhere, and its discontinuities are countable. So $\mathcal A_0$, the set of points where $f'_+$ is both continuous and differentiable, is a Borel set of full measure: the continuity points form a $G_\delta$ set, and the differentiability set of a monotone function is Borel.
3. **$\xi\in\mathcal D$.** At $s\in\mathcal A_0$, $f'_-(s)=\lim_{u\uparrow s}f'_+(u)=f'_+(s)$, so $f$ is differentiable at $s$. Since $g$ is homogeneous of degree one, $g$ is then differentiable at $\xi=(s,1-s)$, so $\xi\in\mathcal D$.
4. **Second-order bound.** Differentiability of $f'_+$ at $s$ gives $h_0(s)\in(0,\min(s,1-s)/2)$ with $|f'_+(s+u)-f'(s)|\le(|f''(s)|+1)|u|$ for $|u|\le h_0(s)$. $f$ is absolutely continuous with derivative $f'_+$ almost everywhere, and $f'_+$ is monotone, so for both signs of $h$, $0\le f(s)+f'(s)h-f(s+h)\le\Lambda h^2$ with $\Lambda=\frac12(|f''(s)|+1)$.
5. **Upper contact.** By Euler's identity and $f'(s)=\mu_1-\mu_2$, $\Delta_m(k)=\mu_1k+\mu_2m-g(k,m)=(k+m)(f(s)+f'(s)(t-s)-f(t))$ with $t=k/(k+m)$. Moreover $|t-s|=(1-s)|k-\rho m|/(k+m)\le|k-\rho m|/m\le r_0\le h_0(s)$, so $\Delta_m(k)\le\Lambda(1-s)^2(k-\rho m)^2/(k+m)\le\Lambda(k-\rho m)^2/m$ for every $m\ge1$ and every $k\ge0$ with $|k-\rho m|\le r_0m$. This is (U3) of line 269 with $\alpha=1$ and $r_0=\min(\rho/2,h_0(s))\in(0,\rho)$. The numerical check in item 7 of "What I checked" agrees.
6. **The cocycle at $\xi$.** Under (H), the $\limsup$ representative is constructed as in substep (a) of claim 1, with $\xi$ in place of $\xi_*$. It gives a Borel cocycle that is shift covariant, forward measurable and strongly mixing, hence $T_{e_1}$-ergodic. Recovery follows from $G_{x,v}=\omega_x+\max_i G_{x+e_i,v}$ in the limit.
7. **$\mu_1(\xi)>m_0$.** Concavity gives $m_0=g(1,0)=f(1)\le f(s)+f'(s)(1-s)=\mu_1(\xi)$, with equality only if $f$ is affine on $[s,1]$. That is excluded by (2.8) of `arXiv:math/0301055v4`, which gives $f(1-\alpha)-m_0\sim2\sigma_0\sqrt\alpha$. This is the argument of `arXiv:1510.00859v2`, Lemma 4.1, p. 15, whose Section 4 does not use the lower bound (p. 6, paragraph after (2.1)).
8. **Line-exit identity.** Step 1 of the proof of Lemma 2.1 (line 180) uses only the event $\Omega_1$ (cocycle property, recovery, forward measurability), `arXiv:1510.00860v3`, Lemma 4.1(a) and (b) and its proof, $T_{e_1}$-ergodicity, $\mu_1>m_0$ and shift covariance. It uses no curvature, exposedness or $\mathcal K_c$ property. So (PE14) holds at $\xi$, and with it (BL13) of `N/brownian-limit/REPORT.md`. I did not rederive (BL13) from (PE14); for that I rely on G2's verdicts 1 and 8.
9. **(PE28) and the exponents.** (PE27) of Lemma 4.1(1) is unconditional. It applies at $\tau=\min(s,1-s)/2\in(0,1/4]$, since lattice points near direction $\xi$ have $\min(a,b)\ge\tau n$. Step 2 of Lemma 4.1 then gives (PE28) with $\alpha=1$, that is with $L^{4/5}(\log_2(2L))^{1/5}$. I checked that substituting $\alpha=1$ gives these exponents; I did not recheck the sums of Step 2, which G2 accepted.
10. **No use of the three preprints and published papers excluded.** The set $\mathcal A_0$ comes from Lebesgue's theorem, membership in $\mathcal D$ from continuity of $f'_+$, and the cocycle from (H). None of `arXiv:2507.08757v2`, `arXiv:1908.09040v3` or `arXiv:2611.33433v1` is used.
11. **Controls.** The conclusion is a pointwise almost-everywhere upper bound with constants depending on $\xi$. It asserts no curvature and no uniform modulus. It is consistent with RO-1, where $-f'$ is a Cantor function: there $f''=0$ almost everywhere, so $C^{1,1}$ upper contact holds almost everywhere with $\Lambda=\frac12$. It is also consistent with RO-2.
12. **Known or new.**
    - The input that a concave function of one variable has $C^{1,1}$ upper contact at almost every point, with constants depending on the point, is the one-dimensional case of Alexandrov's theorem. It is standard.
    - The bounded-weight version in `N/power-variance/REPORT.md` uses `arXiv:2611.33433v1` to identify $B^\xi$ with the limit. Remark 3.1 replaces this by the assumption (H) at points of $\mathcal A_0$.
    - I found no statement of this conditional result in the literature I opened.

The defect is scope, not correctness (issue 2). (H) is assumed at every $\xi\in\operatorname{ri}U$, including $\xi\notin\mathcal D$, but the proof uses it only at $\xi\in\mathcal D$.

### Claim 4. Every other changed line

Accepted after the minor repairs of issues 3 to 8.

- **Scope.** Every changed line lies within the scopes of the corrections file:
  - G1: lines 3, 5, 14, 27, 41, 54, 55, 60, 71, 76, 82, 84, 94, 361, 363 and 373.
  - G2: lines 3, 5, 158, 176, 178, 180, 188, 242, 258, 262, 271, 282, 294, 296 and 373.
  - Round 3: lines 82 and 262.
  - No other line changed. The G1 section says "Sections 3, 4, and 5 were not edited"; this refers to that round. Sections 3 and 4 were edited in the G2 round at the lines listed, and Section 5 is unchanged.
- **Changes not tied to a specific issue.** All are correct.
  - Line 3 replaces "that preprint" by "`arXiv:2611.33433v1`".
  - Line 5 corrects the case $A_z=-\infty$ in line with G1 issue 8.
  - Line 41 drops "exact" from the section title.
  - Line 54 is rewritten to split the published inputs from the preprint inputs.
  - Line 27 now states the limit at every interior direction for Testbed 1B and Gaussian weights. It rests on `arXiv:2611.33433v1` for $\mathcal D=\operatorname{ri}U$ and says so.
- **Defects found.**
  - Line 14 against line 48 (issue 3).
  - The paraphrase of `arXiv:1510.00859v2`, p. 6, at line 361 (issue 4).
  - The placement of Graham's Lemma 3.4 at line 82 (issue 5).
  - The status of `arXiv:1510.00860v3`, Appendix A, and the transfer in the alternative route at lines 82 and 84 (issue 6).
  - The version of `arXiv:1510.00860` that `arXiv:2507.08757v2` cites, at line 361 (issue 8).

### Claim 5. Result 15 as a whole

Accepted after the listed repairs.

- Every claim accepted in G1's verdicts 1 to 8 and G2's verdicts 1 to 10 stands at `cd00e94` with its repairs. The mathematics of Sections 2 to 4 changed only at the lines checked above, and each change is correct.
- Issues 1 to 10 below are all minor: no fatal or major issue remains.
- The Round 3 addition to Remark 3.1 is a new conditional statement (claim 3).

Reliance on the version 1 preprint `arXiv:2611.33433v1`, Theorem 2.1, posted on 24 November 2026:

1. Nonemptiness and uncountability of $\mathcal E_{\mathrm{curv}}(F)$, and its accumulation at both axes, in Theorem 1(1). Without it, Theorem 1(2) to (4), Lemmas 2.1 and 3.1, Theorem 2 and Theorem 3 may be vacuous. These reliances are stated at lines 3, 54, 158, 242 and 296.
2. The equality $\mathcal D=\operatorname{ri}U$, used at line 27 for the point-to-point limit at every interior direction.
3. In Lemma 4.1(2) (line 271), the identification of $B^\xi$ with the point-to-point limit at Lebesgue-almost every $\xi$.

The Round 3 statement of Remark 3.1 does not use `arXiv:2611.33433v1`.

Reliance on the preprint `arXiv:2507.08757v2` of 11 February 2026:

1. In Theorem 1(1), the sentence at line 55 that begins "Moreover, resting on the preprint": $h_*\in\mathcal H$ (Proposition 3.5), $L\in\mathcal K_c^+$, $L=B^{h_*}$, and uniqueness in $\mathcal K_c$ (Theorem 3.4(c) and Theorem 3.10).
2. The first route to $L\in\mathcal K_c$ at line 84 uses (2.26) and Lemma A.4. The alternative route through `arXiv:1908.09040v3`, Theorem A.4(b), avoids `arXiv:2507.08757v2` (issue 6(b)).
3. In Lemma 4.1(2), the cocycle $B^\xi$ at directions $\xi\in\mathcal D$ not known to satisfy $\underline\xi,\overline\xi\in\mathcal D$, and for the statement at almost every $\xi$ without `arXiv:2611.33433v1`.

Neither preprint is needed for the following:

- Theorem 1(2) to (4), Lemmas 2.1 and 3.1, Theorem 2, Lemma 4.1(1) and Theorem 3, at each fixed $t_*\in\mathcal E_{\mathrm{curv}}(F)$. These may use $L$, which rests on the published `arXiv:1908.09040v3`, Theorem A.1(a), (c), (e) and (l), and `arXiv:1810.03580v2`, Theorems 4.4 and 4.8, and for Testbed 1A also on `arXiv:1510.00859v2`, Theorem 3.1(i).
- The Round 3 statement of Remark 3.1.

## Issues

1. **Minor. Line 262, first part of Remark 3.1.**
   - Problem: "Theorem 1(1) without the words 'strongly unique' and '$\in\mathcal K_c^+$'" refers to the wording of line 55 at `0f8e384`. At `cd00e94`, line 55 also asserts $h_*\in\mathcal H$, $L\in\mathcal K_c^+$ and $L=B^{h_*}$, in the sentence that begins "Moreover, resting on the preprint". The fixed-direction assumption does not give these, and deleting the two phrases leaves them in place.
   - Repair: replace "Theorem 1(1) without the words 'strongly unique' and '$\in\mathcal K_c^+$'" by "Theorem 1(1) without its sentence beginning 'Moreover, resting on the preprint', with $L$ written $B^{\xi_*}$".
2. **Minor. Line 262, Round 3 assumption.**
   - Problem: the assumption is stated "for every $\xi\in\operatorname{ri}U$", but the proof uses it only at $\xi\in\mathcal D$, and for the almost-everywhere statement only at $\xi=(s,1-s)$ with $s$ in a full-measure subset of $\mathcal A_0$. I did not check whether the assumption can hold at $\xi\notin\mathcal D$ for these laws. If it cannot, the assumption as written implies $\mathcal D=\operatorname{ri}U$, the statement that the remark avoids citing from `arXiv:2611.33433v1`.
   - Repair: replace "assume that for every $\xi\in\operatorname{ri}U$" by "assume that for every $\xi\in\mathcal D$", delete "whenever $\xi\in\mathcal D$", and add after the assumption "For the statement at Lebesgue-almost every $\xi$, the assumption at Lebesgue-almost every $\xi\in\mathcal D$ suffices."
3. **Minor. Line 14, with line 48.**
   - Problem: Testbed 1A now requires $\operatorname{Var}(V_0)>0$ and $M_V>0$, and then says the case $\operatorname{Var}(V_0)=0$ "is included in Theorem 1 only for completeness". The definition excludes that case, and line 48 keeps a branch $\lambda_-:=+\infty$ for $M_V=0$.
   - Repair: replace the sentence "the degenerate case $\operatorname{Var}(V_0)=0$ is included in Theorem 1 only for completeness because it reduces to $\mathrm{Exp}(1)$ plus a constant" by "Theorem 1 also holds, by the same proof with the constants of line 48, when $\operatorname{Var}(V_0)=0$; that case is $\mathrm{Exp}(1)$ plus a constant, lies in the integrable class, is not part of Testbed 1A, and is recorded only for completeness".
4. **Minor. Line 361, paraphrase of `arXiv:1510.00859v2`, p. 6.**
   - Problem: the source says that $\mathbb P(\omega_0\ge c)=1$ is used explicitly only in Section 7, where queueing results are quoted, and that everything in the paper holds for general real-valued weights if those queueing results are extended. Line 361 attaches "once the queueing input is extended" to the clause "used explicitly only in its Section 7", which misstates the source. Line 27 states it correctly.
   - Repair: replace "the lower bound there is used explicitly only in its Section 7 once the queueing input is extended by `arXiv:1810.03580v2`, p. 17" by "the lower bound there is used explicitly only in its Section 7, while everything else holds for general real weights once the queueing input is extended, which `arXiv:1810.03580v2`, p. 17, provides".
5. **Minor. Line 82, Graham's Lemma 3.4.**
   - Problem: `arXiv:0909.1352v3`, Lemma 3.4, p. 5, appears in the list "for Testbed 2 and the Gaussian outer factor of Testbed 1B we cite". The lemma states, for Gaussian weights, $\mathbb P(|T-\mathbb ET|>t\sqrt{|x|})=\exp(-\Omega(t^2))$ with unspecified constants. The proof of (PE7) does not use it, and it says nothing about the outer factor $h(V)$.
   - Repair: delete ", and Graham, `arXiv:0909.1352v3`, Lemma 3.4, p. 5" from that list, and add after the list "Graham, `arXiv:0909.1352v3`, Lemma 3.4, p. 5, states for Gaussian weights a sub-Gaussian tail of the passage time at scale $\sqrt{|x|}$ with unspecified constants; it agrees with (PE8) for Testbed 2 and is not used below;".
6. **Minor. Lines 82 and 84, the inputs to $L\in\mathcal K_c$.**
   - (a) Problem: Appendix A of `arXiv:1510.00860v3` is, by its own note, not part of the published version, Probab. Theory Related Fields 169 (2017), pp. 223 to 255. It is the appendix of the first arXiv version, with condition (A.4) corrected in version 3 of 27 November 2026. The report cites it without this status.
     - Repair: at line 82 after "Theorem A.1, p. 31", and at line 84 after "p. 31, gives coalescence of rightmost $L$-geodesics", insert "(Appendix A is not part of the published version, Probab. Theory Related Fields 169 (2017), pp. 223 to 255, and appears with (A.4) corrected in version 3 of 27 November 2026)".
   - (b) Problem: `arXiv:1908.09040v3`, Theorem A.4(b), concerns the geodesics (2.12) of $B^{\xi\pm}$ on the Polish extension, not the geodesics of $L$.
     - Repair: replace "Alternatively, `arXiv:1908.09040v3`, Theorem A.4(b), p. 51, applies directly because its continuity assumption (1.1) holds for all three testbeds." by "Alternatively, under the continuity assumption (1.1), which holds for all three testbeds, `arXiv:1908.09040v3`, Theorem A.4(b), p. 51, gives coalescence of the geodesics (2.12) of $B^{\xi_*}$ on the Polish extension; since ties have probability zero there by Theorem A.1(i), coalescence is an event of $(\omega,B^{\xi_*})$ and transfers to $L$ because $(\omega,L)$ has the joint law of $(\omega,B^{\xi_*})$."
7. **Minor (wording). Line 84, first substep.**
   - Problem: convergence to a real limit needs the two quantities to be equal and finite, and the text says only "equality". The event of probability one is unaffected.
   - Repair: replace "is equivalent to equality of" by "is equivalent to equality and finiteness of".
8. **Minor. Line 361, the import of Theorem 2.11.**
   - Problem: `arXiv:2507.08757v2`, Theorem 2.11, cites "[15, Theorem A.1]", and [15] is the extended version `arXiv:1510.00860v1`, not version 3. Version 3 corrects (A.4) in that appendix to include the tie-breaking variables. For the deterministic $e_1$ rule (2.24) these variables are constants, so the correction does not change the condition. I did not open version 1.
   - Repair: replace "and Theorem 2.11 from `arXiv:1510.00860v3`, Appendix A, Theorem A.1, whose setting (A.1) to (A.6) on pp. 30 to 31 has no lower bound" by "and Theorem 2.11 from its reference [15], `arXiv:1510.00860v1`, Theorem A.1, whose corrected form `arXiv:1510.00860v3`, Appendix A, Theorem A.1, pp. 30 to 31, has a setting (A.1) to (A.6) with no lower bound and with (A.4) including tie-breaking variables, which are deterministic for the rule (2.24)".
9. **Minor. Line 373, the sentence added for G2 issue 10(a).**
   - Problem: "proved by the same proof with the Bernstein form of (PE17), when ... one gets ..." has no subject. The claim it labels, that Lemma 2.1(2) and its uses transfer, was removed.
   - Repair: replace "proved by the same proof with the Bernstein form of (PE17), when $\log\mathbb E[e^{t(m_0-\omega_0)}]\le\frac{1}{2}\sigma_-^2 t^2$ holds for $t\in[0,\lambda_-]$ one gets" by "Lemma 2.1(2) and its uses in Lemma 3.1 and Theorem 3(1) transfer to laws for which $\log\mathbb E[e^{t(m_0-\omega_0)}]\le\frac{1}{2}\sigma_-^2 t^2$ holds only for $t\in[0,\lambda_-]$, proved by the same proof with the Bernstein form of (PE17): one gets".
10. **Minor (wording). Line 365.**
    - Problem: "the exact cancellation of $m_0(n-Qm)$" keeps the word G2 issue 2 removed from the same phrase at line 282.
    - Repair: delete "exact".

## What remains open or unchecked

- **`arXiv:1908.09040v3`.** I checked the statements of Theorem A.1(a), (c), (e), (i), (k) and (l) and of Theorem A.4(b), not their proofs. I did not check the construction of the cocycles in `arXiv:1810.03580v2`, Theorems 4.4 and 4.8.
- **`arXiv:2611.33433v1`.** Not opened; every use of its Theorem 2.1 is taken as stated.
- **Other sources not opened:** `arXiv:1510.00860v1`, Bobkov and Ledoux (1997), and `arXiv:0901.2450v3`.
- **(BL13).** I did not rederive (BL13) of `N/brownian-limit/REPORT.md` from (PE14). I did not recheck the sums of Step 2 of Lemma 4.1 for the exponent with $\alpha=1$, beyond the substitution itself. For both I rely on G2's verdicts 1 and 8 and on the accepted `N/power-variance/REPORT.md`.
- **Round 3 assumption off $\mathcal D$.** It is open whether, for continuous laws, the point-to-point limit along every admissible sequence can exist at a direction $\xi\notin\mathcal D$. Issue 2 removes the need to know this.
- **Section 5.** Numerics not checked; the section is unchanged since `0f8e384`.
- **Labels.** This report marks nothing refereed. Result 15 with the Round 3 addition is accepted after the minor repairs of issues 1 to 10.

Referee report complete.
