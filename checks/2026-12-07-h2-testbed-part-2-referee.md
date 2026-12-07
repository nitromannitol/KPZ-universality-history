# Referee report L2: Theorems 3 and 4 of the report on (H2) for the primary testbeds, result 18

Write `N` for `work/numerics-busemann-brownian/neon-open-questions`. Line numbers below refer to `N/h2-testbed/REPORT.md` at commit `8ff66d4` unless another file is named.

## What was checked

Version. Commit `8ff66d4`. Every repository file was read with `git show 8ff66d4:<path>`, with two exceptions. L1's report `checks/2026-12-07-h2-testbed-part-1-referee.md` is absent at `8ff66d4`, so it was read at commit `1f12370`. The PDFs in `N/sources/` are untracked at `8ff66d4`, so they were read from the working tree.

Report under review, read in full on these lines:
- line 3, the verdict paragraph;
- lines 5 to 22, Section 1;
- lines 164 to 213, Section 4: Theorem 3, its scope, its attributions and its proof;
- lines 215 to 285, Section 5: Theorem 4, its scope, its attributions and its proof;
- lines 287 to 297, Sections 6 and 7.

Every step, constant and locator on lines 164 to 285 was checked by hand.

Repository background, read at `8ff66d4`:
- `AGENTS.md`, `writing-style.md`, `RULED-OUT.md`;
- `checks/README.md`, for the referee status of `R17`, `R18`, `R20` and `R30`;
- `N/brownian-limit/REPORT.md`, Section 4, lines 149 to 176: the definition of $\mathcal M_{m,\kappa,r_0}$ and (H2);
- `N/h2-only/REPORT.md`:
  - Theorem 3, lines 223 to 242;
  - the cocycle proof of Theorem 3(1), from line 282;
  - Step 3 of the proof of Theorem 3(3), lines 308 to 316;
- `N/nonrandom-fluct/REPORT.md`:
  - Lemma 2.1, Step 1, lines 17 to 57;
  - Theorem 1, including part 4 and its proof, lines 130 to 192;
  - Lemma 3.1, lines 198 to 221;
  - Theorem 4, parts 1 and 2, lines 320 to 347;
- `N/perturbed-exp/REPORT.md`:
  - Section 1, items 1 and 5;
  - Section 2;
  - Theorem 1(2) with (PE7) and (PE8);
  - Lemma 4.1, Step 1.

Result 17, `N/testbeds-refereed/REPORT.md`, was not opened. A search of lines 164 to 297 shows that Sections 4 and 5 never cite it. Section 7, line 294, cites it only for comparison.

Sources opened, with versions:
- Martin, `arXiv:math/0301055v4`, 6 April 2005: Propositions 2.1 and 2.2, p. 4; Theorems 2.3 and 2.4 and equation (2.8), p. 5. The locator "pp. 4 to 5" is correct.
- Bates and Chatterjee, `arXiv:1810.03656v5`, 26 August 2021. Every locator below is correct.
  - Lemma 2.4, p. 3, and Lemma 2.5, p. 4.
  - Section 4.1, p. 15: the conditional exponential Markov bound $\mathbb P(D\le t\mid\cdot)\le e^t\exp(-\sum\widetilde\varepsilon_i W_i)$.
  - Lemma 4.5, p. 17.
  - Section 4.3, p. 19: Part 1 of the proof of Theorem 3.8 with the branch "If $S=\infty$, take $\delta=1$".
- Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, 23 September 2016:
  - Theorem 4.11 and Remark 4.12, p. 80;
  - the sketch of the Newman–Piza argument, pp. 80 to 81;
  - Section 4.3, equation (4.19), p. 88, and the relation $\chi=\kappa\xi-(\kappa-1)$, p. 89.
- Hassler, `arXiv:2511.06166v2`, 1 June 2026: Section 1.2, equation (2), and Section 1.3, p. 2. The locator at line 251 is correct.
- Gangopadhyay, `arXiv:2011.14686v2`, 4 May 2021, present in `N/sources/`:
  - Assumptions 1.1 to 1.3 and Definitions 1.1 and 1.2, pp. 5 to 6;
  - Theorem 2.4, p. 12, and Theorem 2.6, p. 13.
- Nakajima, `arXiv:1804.09533v3`: converted, but not needed, because Theorems 3 and 4 do not cite it.

No paper was downloaded to `~/.cache/lpp-referee-sources/`. I ran three web searches, on lower bounds for non-random fluctuations, on midpoint problems in last-passage percolation, and on Newman–Piza wandering bounds near an endpoint. They found no last-passage statement that contains claims 1 to 3.

Numerical checks. I used at most two cores under `nice -n 10`, with scripts in the session scratch directory outside the repository. These are sanity checks only and decided no verdict.
- Superadditivity of $e_{\mathrm{off}}^{(t_*)}$:
  - on the full grid $u,v\in\{0,\dots,44\}^2$, for $t_*\in\{0.2,0.37,0.5,0.8\}$ and $c_{\mathrm{log}}\in\{0,0.1,1\}$;
  - on a partial grid of side 60, for five values of $t_*$;
  - at $4\cdot10^5$ random pairs with $|u|_1,|v|_1$ up to $10^7$.
  The smallest gap was $-3.1\cdot10^{-12}$. This is floating-point rounding at pairs that lie on the ray $t_*$, where $g_{\mathrm{sq}}$ is linear and $D_{\mathrm{off}}^{(t_*)}$ vanishes.
- The bound $D_{\mathrm{off}}^{(1/2)}(m+j,m)+\Delta_m^{\mathrm{sq}}(m+j)\ge\frac{1}{32}|j|^{2/3}$, for every $|j|\le m/2$ and $m\in\{1,2,3,5,10,50,100,10^3,10^4,10^5\}$: no violation.
- The field (HT7) at $m\in\{10^3,10^4,10^5\}$, with $\alpha=0.2$, $\chi=0.45$, $r_0=1/2$, $c_1=1$ and $\kappa_{\mathrm{curv}}=1/2$:
  - $\mathcal M_{m,0,r_0}=-c_1m^\alpha$ holds exactly;
  - the third and fourth bullets of Theorem 3(1) hold at $\kappa\in\{1/4,1/2,1\}$.
- $|V_{m,n}|$ and $|\partial_{\mathrm{in}}V_{m,n}|$ at seven parameter points: both bounds of Theorem 4(2) hold. At the one point with $m\le n^{1/2}$, $V_{m,n}=A_m$.

## Verdicts

1. **Theorem 3, each part, as an obstruction to Route B.** Accepted after the repairs in issues 1, 3, 4, 5, 6 and 7. Every proof step holds; the repairs concern scope, definitions and novelty.
   - **Part 1.** Proved; checked.
     - The choice of $m_0(\chi,r_0,\kappa_{\mathrm{curv}})$ gives $m^\chi\le L_1\le\min(r_0m,\frac{m}{2\kappa_{\mathrm{curv}}})$.
     - For $k=k_1-j$ with $0\le j\le m^\chi$, the function $j\mapsto\kappa_{\mathrm{curv}}(L_1-j)^2/m-m^\chi+j$ is nondecreasing because $2\kappa_{\mathrm{curv}}L_1\le m$. It is nonnegative at $j=0$ because $\kappa_{\mathrm{curv}}L_1^2/m\ge m^\chi$. Together with $Z_m=0$, this gives $\mathcal M_{m,0,r_0}=-c_1m^\alpha$ for both signs of $\eta$.
     - The third bullet holds with a rounding loss of at most $\frac12$, uniformly in $\kappa>0$. This loss is $\frac12(\kappa_{\mathrm{curv}}-\kappa)_+(L_1^2-\kappa_{\mathrm{curv}}^{-1}m^{1+\chi})/m\le\frac12\kappa_{\mathrm{curv}}(2\kappa_{\mathrm{curv}}^{-1/2}m^{(1+\chi)/2}+1)/m$, which is at most $\frac12$ for $m\ge m_0$.
     - The fourth bullet holds in both cases, $\kappa_1>\kappa_{\mathrm{curv}}$ and $0<\kappa_1\le\kappa_{\mathrm{curv}}$, with the constants $\frac{r_0^2}{4c_1}$ and $\frac{1}{8c_1\kappa_{\mathrm{curv}}}$.
     - The field obeys every hypothesis listed in the scope at line 189 once "$\chi$-sub-Gaussian" is defined as in issue 3.
   - **Part 2.** Proved; checked.
     - $e$ is superadditive by Theorem 4(1) at $c_{\mathrm{log}}=0$, together with $C_1(\sigma)>0$ and $e(0,0)=0$.
     - $Y_k=-C_1(\sigma)-D_{\mathrm{off}}^{(1/2)}(k,m)-(\sqrt k-\sqrt m)^2$, because the tangent plane of $g_{\mathrm{sq}}$ at $(m,m)$ is $k+m$.
     - The two-branch bound $\ge\frac{1}{32}|j|^{2/3}$ holds by $2^{-2/3}\ge\frac12$, $(1+\sqrt{3/2})^2<5$ and $3\cdot2^{1/3}>3$.
     - The dyadic blocks with $a_r=\frac{1}{32}2^{2r/3}$ and $L_r=2^{r+1}$, Lévy's reflection principle and the Gaussian tail give $v/a=64\sigma^22^{r/3}$ and $a^2/(2v)=2^{r/3}/(4096\sigma^2)$. The factor 2 for the two sides yields the constant 256 of (HT8).
     - $g_{\mathrm{sq}}(m,m)-e(m,m)=C_1(\sigma)$ and $\mathcal M_{m,0,1/2}=-C_1(\sigma)$ are exact.
   - **Part 3.** Proved; checked.
     - The maximizer $L_*$, the constant $C_*$ and (HT9) are correct.
     - The weighted arithmetic-geometric mean bound with constant $4\cdot3^{-3/4}$, weights $\frac34$ and $\frac14$, is correct.
     - The part blocks exactly the objective $B(m,L)$. It does not block other uses of the cocycle $\widetilde V_m\ge Y_k+W_k$ of `R18`, Theorem 3(1); issue 5 records this.
2. **Theorem 4(1), the obstruction to Route C.** Accepted after the repairs in issues 2, 8, 9, 10, 11 and 16. The function $e_{\mathrm{off}}^{(t_*)}$ has every property claimed in the five bullets; the repairs concern the stated scope.
   - Superadditivity, Step 1, lines 253 to 269: proved; checked.
     - $c_{\mathrm{log}}\log(1+|z|_1)$ is subadditive.
     - $f_{\mathrm{sq}}''(t)=-\frac12(t(1-t))^{-3/2}\le-4$ gives $g_{\mathrm{sq}}(u+v)-g_{\mathrm{sq}}(u)-g_{\mathrm{sq}}(v)\ge\frac{2ab}{a+b}(s-r)^2$.
     - The same-branch case follows from subadditivity of $|z|_1^{1/2}$ and of $d_{t_*}^{2/3}$.
     - Subcases 1 and 2 of the mixed case hold, including $(\frac34)^{2/3}\cdot\frac32=(\frac{243}{128})^{1/3}>1$.
   - The five bullets: proved; checked.
     - The bound $0\le D_{\mathrm{off}}^{(t_*)}\le(\frac1{16}+c_{\mathrm{log}})\sqrt{|z|_1}$ follows from $\log(1+n)\le\sqrt n$.
     - The unit-increment bound holds; issue 9 gives the missing justification.
     - Diagonal symmetry holds.
     - Both inequalities (HT11) hold, by $(1+2N_0)^2(1+2K)>1+4N_0+2K$ and $(1+2n)^2>1+4n$. Both "in particular" scale comparisons are correct.
     - The ray-vertex bound holds because the signed quantity $(1-t_*)x-t_*y$ increases by exactly $S$ from $v_1$ to $v_2$. This argument does not use the directions of the outer vertices.
     - The ray bound and the diagonal identity are exact.
   - The control holds for every $c_{\mathrm{log}}\ge0$. With $c_{\mathrm{log}}>0$ it also satisfies $D\ge c_{\mathrm{log}}\log(1+|z|_1)$ everywhere, so it is consistent with logarithmic lower bounds of the kind in `R20`, Theorem 2.
3. **Theorem 4(2), the conditional fixed-direction power law.** Accepted after the minor repairs in issues 12, 13, 14 and 15.
   - **Hypotheses.** The law is Testbed 1A, 1B or 2. The direction is $t_*\in\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(F)$ with witness $(R,a_*)$ and $\eta\in(0,1/2)$. For each single $n\ge n_1$, the hypothesis is $\mathbb P(\Gamma_{-u_n,u_n}^{\mathrm{left}}\cap V_{m_n,n}\ne\emptyset)\le\frac18$ at that $n$, and the conclusion (HT13) holds at the same $n$.
   - **Nonemptiness of $\mathcal E_{\mathrm{curv}}^{\mathrm{sup}}(F)$.** Proved; checked.
     - The touching-ball argument of `R20`, Lemma 2.1, Step 1, uses only concavity, continuity and symmetry of $f$, together with Martin's equation (2.8).
     - `R30`, Section 1, item 1, verifies Martin's conditions (2.4) to (2.7) for all three testbeds.
     - No step uses `arXiv:2611.33433v1`.
   - **Uniform bound with $C_{\mathrm{unif}}$.** Proved; checked from `R30`, Lemma 4.1, Step 1, which is unconditional.
     - Base case $k\le7$.
     - Induction step, using $j+1<\log_2(2k)$, $\sqrt{(j+1)m}\le\frac12\sqrt{k\log_2(2k)}$, $\log_2(2k)\le k$ and $(1-\sqrt{7/8})^{-1}<16$.
   - **(HT12).** Proved; checked.
     - The constant $C_\Delta$ and the centered inequality on line 277 hold.
     - (PE8) of `R30` at $s=C_3^{\mathrm{pfx}}\sqrt{n\log(2n)}$ gives at most $(2n)^{-14}$ on both tails, and the union bound gives $3(n+1)^2(2n)^{-14}\le n^{-10}$.
     - The width constant $\sqrt{2RC_4^{\mathrm{pfx}}}$ is correct.
     - $|V_{m,n}|\le3C_W^{\mathrm{pfx}}m^{3/2}n^{1/4}(\log(2n))^{1/4}$ follows from $\sum_{k\le m}\sqrt k\le m^{3/2}$ and $n\ge16$.
   - **(HT13).** Proved conditionally; checked.
     - (NF16) of `R20`, Lemma 3.1, Step 1, needs only integrability, monotonicity and superadditivity, so it holds for the unbounded testbeds.
     - Bates–Chatterjee, Lemmas 2.4 and 2.5, need no boundedness. The branch $S=\infty$ with $\delta_F=1$ in Section 4.3, p. 19, is as cited, and gives $d_{\mathrm{TV}}\le2C_{\mathrm{BC}}\widetilde\alpha_F\le\frac18$ with $\varepsilon_v\le\frac12$.
     - $\mathbb P(\mathcal G'_n)\ge\frac34$ follows from Lemma 4.5 together with (HT12).
     - The exponential Markov bound of Section 4.1, p. 15, gives $\mathbb P(Q>\tau_n)\ge\frac38$, and the lower bound on $\tau_n$ uses $2^{-1/4}/\sqrt{3C_W^{\mathrm{pfx}}}$.
     - These give $2D(u_n)\ge\tau_n/8$ and the stated $c_{\mathrm{mid}}$.
   - **Entry boundary.** The bound $|\partial_{\mathrm{in}}V_{m,n}|<4m+2w_m$ is proved and checked. So is the union bound to $5C_{\mathrm{pt}}n^{1/2+\eta-\beta}$, which uses the fact that the first vertex of $\Gamma^{\mathrm{left}}_{-u_n,u_n}$ in $V_{m_n,n}$ lies in $\partial_{\mathrm{in}}V_{m_n,n}$.
   - **Reliance on `arXiv:2611.33433v1`.** None, in Steps 2 and 3 or in the results they cite.
   - **The case $m\le n^{1/2}$.** The facts $V_{m,n}=A_m$ and $|A_m|=\frac12m(m+3)$ are proved and checked.
4. **Novelty of claims 1 to 3.** Accepted after the repairs in issues 7, 15 and 16. My search found no prior statement of Theorem 3, parts 1 and 2, of Theorem 4(1), or of Theorem 4(2) as a whole. Three components are known or adapted:
   - Theorem 3(3) is the optimization behind the scaling relation $\chi=\kappa\xi-(\kappa-1)$, ADH p. 89.
   - (HT12) adapts the Newman–Piza confinement of ADH Theorem 4.11, p. 80, and pp. 80 to 81.
   - The exponent $\eta/4$ is the exponent of `R20`, Lemma 3.1(2), (NF15), evaluated at $m=m_n$.
5. **Verdict paragraph and Sections 6 and 7, as summaries of claims 1 to 3.** Accepted after the repairs in issues 1, 2, 3, 4, 5, 13, 14, 17 and 18. Section 6, sixth item, is accurate.

## Issues

1. **Major. Line 166, with line 295.**
   - *What is wrong.*
     - Line 166 states that "Theorem 3 shows why three distinct steps of Route B fail unless one first proves subdiffusive one-point concentration $\chi\le\alpha$, in particular $\chi\le1/3$ for (H2)". Part 2 involves no concentration exponent. Its $Y$ is deterministic and the obstruction holds at every exponent, so proving $\chi\le\alpha$ would not repair the step it blocks.
     - Parts 1 and 3 prove only that $\chi\le\alpha$, respectively $\chi_{\mathrm{up}}\le\chi_*$, is necessary for the inputs listed in each part. Part 1 does not prove that $\chi\le\alpha$ suffices.
     - Line 295 calls $\chi\le1/3$ "the missing input isolated by Theorem 3(1) and (3)", which reads as sufficiency.
     - As written, these sentences would enter `RULED-OUT.md` with the wrong scope.
   - *Repair.*
     - At line 166, replace the last sentence with: "Theorem 3 shows that three steps of Route B do not follow from the inputs listed in each part. Part 1 concerns the passage from $\kappa=0$ to $\kappa>0$ using one-point concentration at an exponent $\chi>\alpha$, $1$-Lipschitz regularity in $k$ and quadratic curvature. Part 2 concerns the deduction of $D(m,m)\to\infty$ or $-\mathbb E[\mathcal M_{m,0,1/2}]\to\infty$ from superadditivity, a strictly concave limit shape and the cocycle variational inequality against a diffusive random walk, at every concentration exponent. Part 3 concerns a growing lower bound from the two-point objective $B(m,L)$ when $\chi_{\mathrm{up}}>\chi_*$, where $\chi_*=1/3$ at $\alpha_{\mathrm{sh}}=1$ and $\beta=1/2$."
     - At line 295, replace "which is the missing input isolated by Theorem 3(1) and (3) for both Condition 2 of (HO18a) and the two-point cocycle mechanism" with: "Theorem 3(1) shows that one-point concentration at an exponent $\chi>\alpha$, with $1$-Lipschitz regularity and quadratic curvature, does not give (HO18a); it does not show that $\chi\le\alpha$ suffices. Theorem 3(3) shows that $\sup_{L>0}B(m,L)$ tends to $+\infty$ when $\chi_{\mathrm{up}}<1/3$ and to $-\infty$ when $\chi_{\mathrm{up}}>1/3$."
2. **Major. Lines 3, 217 and 249.**
   - *What is wrong.*
     - Line 3 states that $e_{\mathrm{off}}^{(t_*)}$ "satisfies all symmetric diagonal three-layer inequalities, all two-waypoint doubling inequalities, and all ray-vertex inequalities of `R20`, Theorem 1(4)". Line 217 says "every"; line 249 says "every combination of ... inequalities with off-diagonal deficit $O(S^{2/3})$".
     - Each such inequality bounds a fixed left-hand side from below by a gain that depends on the argument producing it. Lines 229, 232 and 235 prove only lower bounds on the left-hand sides:
       - $\frac18\min(S^{2/3},\sqrt{2N_0})$ for the three-layer form;
       - $\frac18\min(r^{2/3},\sqrt{2n})$ for the doubling form;
       - $\frac1{16}\min((S/2)^{2/3},\sqrt{N_0})$ for the ray-vertex form.
     - $e_{\mathrm{off}}^{(t_*)}$ violates every inequality of these forms whose gain exceeds these bounds. One example is a three-layer gain $S^{3/4}$ at $S\le N_0$ with $S$ large, because $S^{3/4}>\frac18S^{2/3}$.
     - The ray-vertex inequality of `R20`, Theorem 1(4), has right-hand side $\frac{c_2^{\mathrm{ray}}}{2}K^{1/8}(\log(2K))^{-1/8}$. The proved bound exceeds it only for $K\ge K_3$, with $K_3$ given in issue 8.
   - *Repair.*
     - At line 3 and at line 217, replace the quoted phrase with: "bounds the left-hand side of every symmetric diagonal three-layer inequality below by $\frac18\min(S^{2/3},\sqrt{2N_0})$, of every symmetric two-waypoint doubling inequality by $\frac18\min(r^{2/3},\sqrt{2n})$, and of every ray-vertex inequality of the form in `R20`, Theorem 1(4), by $\frac1{16}\min((S/2)^{2/3},\sqrt{N_0})$. Hence it satisfies every such inequality whose right-hand side is at most these bounds, including the ray-vertex inequality of `R20`, Theorem 1(4), for every $K\ge K_3$."
     - At line 249, replace "symmetric three-layer or two-waypoint doubling inequalities with off-diagonal deficit $O(S^{2/3})$, and `R20`, Theorem 1(4), ray-vertex inequalities" with: "symmetric three-layer or two-waypoint doubling inequalities whose right-hand sides are at most $\frac18\min(S^{2/3},\sqrt{2N_0})$ and $\frac18\min(r^{2/3},\sqrt{2n})$, and the ray-vertex inequality of `R20`, Theorem 1(4), for $K\ge K_3$".
     - Line 294 is repaired in issue 17.
3. **Minor. Line 174; the same term at lines 3, 189 and 294.**
   - *What is wrong.* "$\chi$-sub-Gaussian" is not defined.
   - *Repair.* At line 174, after "$\chi$-sub-Gaussian", insert: ", meaning $\mathbb P(|Z_k|\ge s\,m^\chi)\le2e^{-s^2/2}$ for every $s\ge0$ and every $k$, which holds because $|Z_k|\le m^\chi$ and $2e^{-1/2}>1$".
4. **Minor. Lines 169 and 295.**
   - *What is wrong.* (HO18a) is a single condition, so "Condition 2 of (HO18a)" does not parse.
   - *Repair.* Replace it with: "condition (HO18a), the second of the two conditions in the characterization of `R18`, Theorem 3(3)".
5. **Minor. Line 3, the summary of Theorem 3, and line 189, Part 3 of the scope.**
   - *What is wrong.*
     - The verdict says the field violates "$\mathbb E[\mathcal M_{m,\kappa,r_0}]\le0$ for every $\kappa>0$" without a quantifier on $m$. The third bullet gives positivity only for $m$ large depending on $\kappa$.
     - The verdict and line 189 attribute the threshold to "the two-point cocycle mechanism of `R18`, Theorem 3(1)". Theorem 3(3) treats only the objective $B(m,L)$, which bounds $Y_{K^*}-Y_J$ by $C_{\mathrm{up}}m^{\chi_{\mathrm{up}}}$ plus a shape cost.
   - *Repair.*
     - At line 3, write "for every $\kappa>0$ and every $m$ large depending on $\kappa$".
     - At line 3, replace "the two-point cocycle mechanism of `R18`, Theorem 3(1), requires upper fluctuation exponent $\chi_{\mathrm{up}}\le\alpha_{\mathrm{sh}}\beta/(1+\alpha_{\mathrm{sh}}-\beta)$" with: "the two-point lower-bound objective $B(m,L)=c_WL^\beta-C_{\mathrm{up}}m^{\chi_{\mathrm{up}}}-C_{\mathrm{sh}}L^{1+\alpha_{\mathrm{sh}}}/m^{\alpha_{\mathrm{sh}}}$, which models the test of `R18`, Theorem 3(1), has $\sup_{L>0}B(m,L)\to-\infty$ whenever $\chi_{\mathrm{up}}>\alpha_{\mathrm{sh}}\beta/(1+\alpha_{\mathrm{sh}}-\beta)$".
     - At line 189, write "Part 3 rules out deriving $-\mathbb E[\mathcal M_{m,0,r_0}]\to\infty$ from the objective $B(m,L)$ with $\alpha_{\mathrm{sh}}=1$ and $\beta=1/2$ when $\chi_{\mathrm{up}}>1/3$".
6. **Minor. Lines 177 and 189.**
   - *What is wrong.* `R18`, Theorem 3(3), is stated for bounded laws on $[0,M]$ with $\mathbb P(\omega_0=M)<p_c$ and at the scale $m^{1/3}$. Theorem 3(1) applies (HO18a) to an abstract field and to $\text{(H2}_\alpha\text{)}$.
   - *Check.* The transfer is valid: Step 3 of `R18`, lines 308 to 316, is algebra on the field alone and holds with $m^{1/3}$ replaced by $m^\alpha$.
   - *Repair.* After the fourth bullet, add: "The equivalence of `R18`, Theorem 3(3), is proved in Step 3 there by algebra on the field $k\mapsto Y_k$ alone. It holds for every real field on $|k-m|\le r_0m$, with $m^{1/3}$ replaced by $m^\alpha$. The third bullet already shows directly that (H2) and $\text{(H2}_\alpha\text{)}$ fail for this field."
7. **Minor. Line 191.**
   - *What is wrong.* "All three parts are new" is not supported for Part 3.
     - Maximizing $c_WL^\beta-C_{\mathrm{sh}}L^{1+\alpha_{\mathrm{sh}}}/m^{\alpha_{\mathrm{sh}}}$ gives $L_*\asymp m^\xi$ with $\xi:=\alpha_{\mathrm{sh}}/(1+\alpha_{\mathrm{sh}}-\beta)$.
     - With $\kappa:=1+\alpha_{\mathrm{sh}}$, one has $\chi_*=\kappa\xi-(\kappa-1)$. I checked this: $\kappa\xi-(\kappa-1)=\alpha_{\mathrm{sh}}\beta/(1+\alpha_{\mathrm{sh}}-\beta)$.
     - This is the balance behind the scaling relation recalled in Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, Section 4.3, p. 89.
   - *Repair.* Replace the first sentence with: "Parts 1 and 2 are new to our knowledge. Part 3 is the balance behind the scaling relation $\chi=\kappa\xi-(\kappa-1)$ recalled in Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, Section 4.3, p. 89, with $\kappa=1+\alpha_{\mathrm{sh}}$ and $\xi=\alpha_{\mathrm{sh}}/(1+\alpha_{\mathrm{sh}}-\beta)$. What is new is its use as a threshold for the test of `R18`, Theorem 3(1)."
8. **Minor. Line 235.**
   - *What is wrong.*
     - $d_K^{\mathrm{ray}}$ is not defined in this report, and $K$ is not quantified.
     - The comparison with the right-hand side of `R20`, Theorem 1(4), which the verdict relies on, is not stated.
   - *Repair.*
     - Write "for every integer $K\ge1$, with $d_K^{\mathrm{ray}}:=(\lfloor Kt_*\rfloor,K-\lfloor Kt_*\rfloor)$ as in `R20`, Theorem 1(4)".
     - Append: "With $S=S_K^{\mathrm{ray}}$ and $N_0\ge C_{\mathrm{scale}}^{\mathrm{ray}}K^{9/4}(\log(2K))^{3/4}$ as in `R20`, Theorem 1(4), the right-hand side exceeds $\frac{c_2^{\mathrm{ray}}}{2}K^{1/8}(\log(2K))^{-1/8}$ for every $K\ge K_3:=\max(K_2^{\mathrm{ray}},\lceil(8c_2^{\mathrm{ray}})^{8/3}\rceil,\lceil8c_2^{\mathrm{ray}}(C_{\mathrm{scale}}^{\mathrm{ray}})^{-1/2}\rceil)$. This holds because $(S_K^{\mathrm{ray}}/2)^{2/3}>(W_K^{\mathrm{ray}})^{2/3}\ge K^{1/2}$ and $\sqrt{N_0}\ge(C_{\mathrm{scale}}^{\mathrm{ray}})^{1/2}K^{9/8}$ for $K\ge2$."
   - *Check.* I proved this bound. It uses $C_W^{\mathrm{ray}}\ge3$, $K_2^{\mathrm{ray}}\ge2$ and $\log(2K)\ge1$.
9. **Minor. Line 271.**
   - *What is wrong.* The unit-increment bound is stated without its justification.
   - *Repair.* After "$|d_{t_*}(z+e_i)-d_{t_*}(z)|\le1$", insert: "together with $|\min(A',B')-\min(A,B)|\le\max(|A'-A|,|B'-B|)$, $|x^{2/3}-y^{2/3}|\le|x-y|^{2/3}$ for $x,y\ge0$, $\sqrt{s+1}-\sqrt s\le1$, and $\log(2+s)-\log(1+s)\le\log2$ for $s\ge0$".
10. **Minor. Line 249.**
    - *What is wrong.* The control has $g_{\mathrm{sq}}(1,\alpha)=2\sqrt\alpha$, the case $\mu=0$, $\sigma=1$ of Martin's equation (2.8). Testbeds 1A and 1B have $\mu\ne0$.
    - *Repair.* Add: "For a law with mean $\mu$ and variance $\sigma^2$, the function $\sigma e_{\mathrm{off}}^{(t_*)}(z)+\mu|z|_1$ has limit shape with $g(1,\alpha)=\mu+2\sigma\sqrt\alpha$. Every property of part 1 holds for it, with $D_{\mathrm{off}}^{(t_*)}$ and every lower bound multiplied by $\sigma$."
    - *Check.* Proved: superadditivity and symmetry are preserved under multiplication by $\sigma>0$ and under adding a linear function.
11. **Minor. Line 249, the remark on half-space splitting.**
    - *What is wrong.*
      - The remark is unlabeled.
      - "Catalan half-spaces" is not standard terminology.
      - The open half-planes $\{y>x\}$ and $\{x>y\}$ contain no path from $0$, since both endpoints lie on the diagonal.
      - The clause "unless $g(K,K)-\mathbb E[G^+_{0,(K,K)}]$ is already bounded below, which again does not bound $D(K,K)$" is confused. No lower bound on $g(K,K)-\mathbb E[G^+_{0,(K,K)}]$ turns the upper bound into a lower bound.
    - *Repair.*
      - Label the remark "Proved."
      - Replace "the two Catalan half-spaces $T_+:=\{y>x\}$ and $T_-:=\{x>y\}$" with "the closed half-planes $T_+:=\{y\ge x\}$ and $T_-:=\{x\ge y\}$".
      - Define $G^\pm_{0,(K,K)}$ as the maximum weight of directed paths from $0$ to $(K,K)$ inside $T_\pm$. Note that $\mathbb E[G^+_{0,(K,K)}]=\mathbb E[G^-_{0,(K,K)}]$ by reflection symmetry of the i.i.d. law.
      - Replace the clause from "which bounds" to the end of the sentence with: "so $D(K,K)\le g(K,K)-\mathbb E[G^+_{0,(K,K)}]-\frac12\mathbb E|G^+_{0,(K,K)}-G^-_{0,(K,K)}|$, which bounds $D(K,K)$ from above only".
12. **Minor. Line 247, the pointwise corollary.**
    - *What is wrong.* The quantifier order "for all large $n$ and every $\eta$" is ambiguous, because $m_n$ and $\partial_{\mathrm{in}}V_{m_n,n}$ depend on $\eta$.
    - *Repair.* Write: "if there exist $\beta>1/2$ and $C_{\mathrm{pt}}<\infty$ such that for every $\eta\in(0,\min(\beta-1/2,1/2))$ there is $n_2(\eta)$ with $\max_{z\in\partial_{\mathrm{in}}V_{m_n,n}}\mathbb P(z\in\Gamma_{-u_n,u_n}^{\mathrm{left}})\le C_{\mathrm{pt}}n^{-\beta}$ for every $n\ge n_2(\eta)$, then (HT13) holds for every such $\eta$ and every $n\ge\max(n_1(\eta),n_2(\eta),n_3(\eta))$, where $n_3(\eta)$ is the least integer with $5C_{\mathrm{pt}}n^{1/2+\eta-\beta}\le1/8$ for every $n\ge n_3(\eta)$".
13. **Minor. Line 247, the sentence beginning "Conversely", and lines 3 and 217.**
    - *What is wrong.*
      - The sentence is not a converse.
      - "yields no power-law lower bound" holds only for the argument of Step 3.
      - Lines 3 and 217 extend it to "the prefix tube gives no power law" and "why no power law emerges".
    - *Repair.*
      - At line 247, replace the sentence with: "By contrast, for every integer $m\le n^{1/2}$ and every $n\ge n_0$, one has $V_{m,n}=A_m$ and $|V_{m,n}|=\frac12m(m+3)>\frac12m^2$. So the ratio $m/\sqrt{|V_{m,n}|}$ that sets $\tau_n$ in Step 3 is less than $\sqrt2$, and the argument of Step 3 with such $m$ gives a lower bound on $D(u_n)$ that does not grow with $n$."
      - At line 3 and at line 217, write "and showing that the argument of Step 3 gives no growing bound for $m\le n^{1/2}$".
14. **Minor. Lines 3, 215, 217, 219, 249 and 297.**
    - *What is wrong.* "Superdiffusive midpoint avoidance" is a coined term. Line 3 uses it before its content is stated.
    - *Repair.*
      - At line 3, replace "conditional on superdiffusive midpoint avoidance at scale $m=\lfloor n^{1/2+\eta}\rfloor$" with: "conditional on $\mathbb P(\Gamma_{-u_n,u_n}^{\mathrm{left}}\cap V_{m_n,n}\ne\emptyset)\le1/8$ with $m_n=\lfloor n^{1/2+\eta}\rfloor$, that is, avoidance by the leftmost geodesic from $-u_n$ to $u_n$ of the prefix tube $V_{m_n,n}$ of (HT12)".
      - In the other lines, write "avoidance of $V_{m_n,n}$".
15. **Minor. Line 251, the last sentence.**
    - *What is wrong.* The novelty claim for (HT12) and for the exponent $\eta/4$ omits three prior sources.
      - (HT12) is the Newman–Piza confinement argument, Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, Theorem 4.11, p. 80, and the sketch on pp. 80 to 81. It is applied at a single touching-ball direction, keeping the factor $|z|_1$ in $\Delta^*(z)\ge(z_1-t_*|z|_1)^2/(2R|z|_1)$.
      - `R20`, line 192, already has the straight tube of width $C_W^{\mathrm{ray}}K^{3/4}(\log(2K))^{1/4}$ at the same kind of direction.
      - The closest published local bound I found is Gangopadhyay, `arXiv:2011.14686v2`, Theorem 2.6, p. 13. It gives width $\Delta(k)=(k\sigma(k))^{1/2}$ up to logarithms at distance $k$ from an endpoint, in first-passage percolation, under Assumptions 1.1 and 1.2 there and at directions of type I, Definition 1.1, p. 5.
      - The exponent $\eta/4$ is the exponent $m^{(1-\gamma)/2}$ of `R20`, Lemma 3.1(2), equation (NF15), with $m=m_n$ and $\gamma=(1+\eta)/(1+2\eta)$, up to the factor $(\log(2n))^{-1/8}$.
    - *Repair.* Replace the last sentence with: "(HT12) adapts the Newman–Piza confinement argument, Auffinger, Damron and Hanson, `arXiv:1511.03262v2`, Theorem 4.11, p. 80, and pp. 80 to 81, keeping the factor $|z|_1$ in the curvature cost. We found no statement of this parabolic form at a single touching-ball direction in last-passage percolation. The closest published local bound, Gangopadhyay, `arXiv:2011.14686v2`, Theorem 2.6, p. 13, concerns first-passage percolation at directions of type I under Assumptions 1.1 and 1.2 there. The exponent $\eta/4$ is the exponent of `R20`, Lemma 3.1(2), equation (NF15), evaluated with $\gamma=(1+\eta)/(1+2\eta)$ and $m=m_n$. What is new is this combination for unbounded laws through the branch $S=\infty$, without uniform curvature."
16. **Minor. Line 251, "Part 1 is new".**
    - *What is wrong.* The novelty claim does not compare part 1 with the nearest control in this repository.
    - *Repair.* Write: "Part 1 is new to our knowledge. It complements `R20`, Theorem 4(2), which rules out removing the two-scale quantifier from single-ray inputs, by a superadditive function on $\mathbb Z_{\ge0}^2$ that satisfies the two-dimensional inequalities themselves."
17. **Minor. Line 294, Section 7, item 1.**
    - *What is wrong.* The phrase "cocycle variational bounds without subdiffusive concentration $\chi\le1/3$" merges Theorem 3(2), which involves no concentration exponent, with Theorem 3(3). The phrase "symmetric two-scale `R20` arguments" carries the overclaim of issue 2.
    - *Repair.* Replace "$\kappa=0\to\kappa>0$ transfer from $\chi$-sub-Gaussian one-point concentration with $\chi>\alpha$, cocycle variational bounds without subdiffusive concentration $\chi\le1/3$, and symmetric two-scale `R20` arguments" with: "the passage from $\kappa=0$ to $\kappa>0$ using one-point concentration at $\chi>\alpha$ with $1$-Lipschitz regularity and quadratic curvature, by Theorem 3(1); the deduction of $D(m,m)\to\infty$ from the cocycle variational inequality with superadditivity and strict concavity alone, by Theorem 3(2); the two-point objective $B(m,L)$ when $\chi_{\mathrm{up}}>1/3$, by Theorem 3(3); and symmetric two-scale `R20` arguments whose gains are at most the bounds of Theorem 4(1)".
18. **Minor. Lines 166 and 217.**
    - *What is wrong.* "Route B from `PROMPT.md`" and "Route C from `PROMPT.md`" cite a file that a reader of the report is not meant to read. Each sentence already states the route.
    - *Repair.* Delete "from `PROMPT.md`" in both places. Line 3 is covered by L1's issue 12.

## What remains open or unchecked

- **Status of `R20`.** The fix check of `R20` was accepted after repairs. At `8ff66d4` the final check of those repairs was still running, according to `checks/README.md`, line 116. Theorems 3 and 4 use four parts of `R20`:
  - Lemma 2.1, Step 1;
  - Lemma 3.1, Step 1, (NF16);
  - Theorem 1, Step 3;
  - the form of Theorem 1(4).

  None of these is among the two major issues of that fix check. I used the `R20` text at `8ff66d4` as it stands and did not referee it again.
- **Theorems 1 and 2.** Sections 2 and 3 were not checked here; they are L1's. Result 17 was not checked because Theorems 3 and 4 do not use it.
- **The avoidance hypothesis of (HT13).** This item is heuristic and unchecked. The hypothesis is consistent with the scaling $\xi=2/3$ for small $\eta$, since under it the geodesic from $-u_n$ to $u_n$ crosses level $0$ at transversal distance of order $n^{2/3}$. Proving it unconditionally for Testbeds 1A, 1B or 2 remains open, as line 297 states.
- **Novelty.** The novelty findings rest on the sources listed above and three web searches. I did not open Dembin and Elboim, or Alberts, Basu, Groathouse and Shen, `arXiv:2502.00942`, which surfaced only as a search result.
- **Constants.** The thresholds $m_0$, $m_0'$, $n_0$ and $n_1$ were checked to exist with the stated dependencies. They were not computed numerically.

Referee report complete.
