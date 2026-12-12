# Referee report N1: Track 1A, finite-resolution curvature and variance bounds, results R5, R6 and R7

## What was checked

The version checked is `work/track-1a-curvature/finite-scale-curvature-variance.md` at commit `780aace`, read with `git show 780aace:<path>`, lines 1 to 286 in full. Line numbers below refer to that file. At the same commit I read `AGENTS.md`, `writing-style.md`, `README.md`, `RULED-OUT.md` and `notes/2026-11-18-scoping-lpp-vs-fpp.md`. The document does not cite the Track 1B reduction or `R1` to `R4`, so I did not read them. I did not open any file that the brief excludes, and I ran no numerics.

Sources opened, with versions.
- [AB26b] Armstrong and Bou-Rabee, "Curvature and variance in lattice first-passage percolation": `papers/CurvatureVariance.pdf` of the GitHub repository `nitromannitol/FPP-variance`, last changed in commit `cfe58d1` of 2026-10-31, downloaded to `~/.cache/lpp-referee-sources/fpp-variance/`. Its numbering agrees with the local source `~/Dropbox/Curr_Projects/FPP/work/scottnarmstrong/lattice-paper/` at commit `ba7c47bfb`, which I read in full: Section 1 introduction, Section 2 preliminaries, Section 3 induction, Section 4 cubes, Section 5 localization, Section 6 gain, Section 7 mean.
- [AB26a] Armstrong and Bou-Rabee, "Fluctuation bounds for rotationally invariant first-passage percolation": `papers/IsotropicVariance.pdf` of the same repository and commit. I checked the numbering of its statements and Proposition 1.3, which restates [BR08, Proposition 2.1].
- [AB26c] `~/Dropbox/Curr_Projects/FPP/work/scottnarmstrong/local-curvature-completion-astra-xhigh/proof.md`, last commit `4df385d33` of 2026-10-25, Section 1.
- [Mar04] arXiv:math/0301055v4, the published version, from `work/numerics-busemann-brownian/neon-open-questions/sources/martin_shape.pdf`: Propositions 2.1 and 2.2, Theorem 2.4 and its proof in Section 4.
- [Joh00] arXiv:math/9903134v2, from the same folder: Proposition 1.4 and Theorem 1.6.
- [BM05] arXiv:math/0410042v1, downloaded to `~/.cache/lpp-referee-sources/N1/`: Theorem 1, Proposition 2, the coupling inequality (2.6) and Section 3.1.
- [LR10] arXiv:0912.5040v1, downloaded to `~/.cache/lpp-referee-sources/N1/`: Theorems 1, 2 and 4 and Corollary 3.
- [BLM03] the 2003 Annals of Probability paper, `~/Dropbox/Curr_Projects/FPP/references/BoucheronLugosiMassart2003.pdf`, for its theorem numbering.
- K. S. Alexander, "Subgaussian rates of convergence of means in directed first passage percolation", arXiv:1101.1549v3, from `~/.cache/lpp-referee-sources/alexander2011/`. The document does not cite it; I used its Section 1 for prior nonrandom fluctuation bounds.

Not obtained, so their locators are unchecked: [GW91], whose PDF I could not download; [KMT76]; [CP97]; [Ros81]; the 2013 book of Boucheron, Lugosi and Massart; [AKM19]. I checked [BR08, Proposition 2.1] only through its restatement in [AB26a, Proposition 1.3].

## Verdicts

1. **Lemma 1.1: accepted after the minor repairs in Issues 24 to 26.** Every constant in part 1 is correct; some of the justifications are missing. The exponent $3/2$ in (FC15) is correct but needs the two-part decomposition from the proof of part 1, not (FC14) as stated. The lemma is an auxiliary estimate. The order $\sqrt s$ times a power of the logarithm is classical; see Issue 20.

2. **Theorem 1 (`R5`) with Lemmas 2.1 and 2.2: accepted after the listed repairs.** Lemma 2.1 is accepted as written. Lemma 2.2 is accepted after Issues 2, 3 and 5. Read as written, the proof first fails at line 186: the sentence "Off $\mathcal G((\log(2+N_{\max}))^2)$, Cauchy–Schwarz with Lemma 1.1(1) bounds the tail by $\mathcal O_1(Q_\ell/1000)$" does not follow from its inputs (Issue 1). Issue 1 gives a repair, checked here, along the lines of [AB26b, Lemma 4.4]. The statement also claims $q_{\mathrm{nf}}\in(2,4]$, which the proof does not cover (Issue 2). Step 3, the transfer of [AB26b, Section 6], was checked only at the level of the changes it lists; I found no error there.
   - **Step 4, the question of the brief.** The premise that (FC2) is stated only for $\ell\in[s_0,N_{\max}]$ does not match line 12. There (FC2) is assumed for every integer $s\ge1$, so it covers the length $Ms\le N_{\max}^{3/2}$; the proof needs it at least on $[s_0,2dN_{\max}^2]$, the range of the event of Lemma 2.2. No term $Ms\delta_0$ is missing. Here $\widehat\mu$ is the chart image of the exact limit cost $\mu=-g$ (line 8), which is positively $1$-homogeneous, so $\widehat\mu(Ms,My_0)=M\widehat\mu(s,y_0)$ exactly. Likewise the subgradient terms along a chain sum exactly to $\zeta_t\cdot(Ms,My_0)=M\widehat\mu(s,y_0)$; the defect $\delta_0$ enters only through (FC3). On these two points the step holds as written.
   - Step 4 does need two repairs. The deduction $F=T(0,\Phi(Ms,My_0))$ must apply Lemma 2.2 to sub-geodesics (Issue 6), since applying it to the whole geodesic fails. The term "$+1$" must be replaced by a multiple of $\tau_0$ (Issue 7).
   - R5 is a transfer of `CurvatureVariance` to directed LPP with a finite-resolution defect. By `AGENTS.md`, that is an auxiliary lemma, not a main result (Issue 22).

3. **Theorem 2 (`R6`): accepted after the listed repairs.**
   - Part 1, the sandwich (FC8): accepted as written. I checked the independence argument for the lower bound, the domination (FC30) and the bound $\Lambda_{\widetilde V}(\varepsilon)\le C(\tau_V)\varepsilon^2$ for $|\varepsilon|\le\varepsilon_{\max}$.
   - Part 2: the verification of (FC5) with a base scale $s_0$ independent of $n$ is false (Issue 12); the repair $s_0\asymp(\log n)^{12}$ restores (FC9) for every $\alpha>1/4$. Part 2 also inherits the repairs of Theorem 1.
   - Part 3: accepted after the minor repairs of Issues 14 and 15, which concern the truncation of sub-Gaussian $V_v$ and a wrong locator. The ranges are correct: $\alpha>1/4$ for (FC9), $\varepsilon\in(0,1/5]$ for (FC10) with bounded $V$, and $\alpha>1/3$ for the Tracy–Widom statement.
   - (FC9) is a corollary of the coupling of Step 3, extended to subexponential $V$ by truncation, with the better exponent $\min\{1/3,4\alpha-1\}$ up to logarithms. Theorem 2 is not a main target, because the perturbation $\varepsilon_n=n^{-\alpha}$ vanishes (Issues 16 and 22).

4. **Theorem 3 (`R7`) with Lemma 4.1.**
   - (FC11), (FC12) and Lemma 4.1: accepted. The edge expansion that Step 3 uses is (FC12), with error $C\sigma t(\log(2+1/t))^2$; I checked the box tiling and the choice of $\theta$ in Step 2. Minor repairs concern the dependence of the constants in the strong approximation (Issue 28) and the unchecked locator [GW91, Theorem 3.1] (Issue 30).
   - (FC13): accepted after the repairs of Theorem 1. The statement covers every $\eta\in(1/2,1)$, not only $1/2<\eta\le4/7$.
   - **The novelty claim for (FC13) is rejected.** For every $\eta\in(1/2,1)$, (FC13) follows from the pathwise coupling [BM05, (2.6)], the strong approximation, and [LR10, Corollary 3], with explicit exponent $\varepsilon_2<\min\{(1-\eta)/3,\,2\eta-1\}$ (Issue 17). R7 does not go beyond the baseline (Issue 22).

5. **Proposition 4: both parts accepted, with the labels as given.** Part 1 is correctly labelled conditional and holds once Theorem 1 is repaired. Part 2 is correctly labelled proved, after the minor repair of Issue 23, which specifies the neighbourhood meant by "around $t_n$". Part 2 correctly shows that (FC6) cannot be verified from (FC8) or (FC11) alone when $\alpha\le1/4$ or $\eta\le1/2$. That obstruction concerns the route through Theorem 1 only.

6. **The attribution paragraph, Section 5 and the opening statements: rejected as written; the repairs are Issues 11 and 16 to 22.** The comparison with Bodineau and Martin omits that their coupling already gives (FC13). The account of Martin's proof is wrong. Several locators do not match the cited versions. Section 5 states an obstruction without proof. No claim of the document goes strictly beyond the baseline of `AGENTS.md`.

## Issues

1. **Major, line 186, Theorem 1, Step 2: the tail off the good event.**
   - **What fails.** The variable to control is $(\widehat\mu-T)_+\mathbf 1_{\mathcal G^c}$, because $T\le F$ always. Lemma 1.1(1) gives only $|T-\mathbb E T|\le\mathcal O_1(\theta_\ell)$ with $\theta_\ell:=C(d)\tau_0\sqrt\ell\log(2+\ell)$. From this alone, Cauchy–Schwarz bounds $\mathbb E[\exp(X\mathbf 1_{\mathcal G^c}/\theta)]$ only when $\theta\ge2\theta_\ell$. Proved: let $X$ be exponential with mean $\theta_\ell/2$, so $X\le\mathcal O_1(\theta_\ell)$, and let $E:=\{X>x_0\}$; then $\mathbb E[\exp(X\mathbf 1_E/\theta)]=\infty$ for every $\theta\le\theta_\ell/2$, however small $\mathbb P(E)$ is.
   - **Why it matters.** The ratio $Q_\ell/(2000\theta_\ell)=(C_*/(2000C(d)))(s_0/\ell)^{\varepsilon_0}(\log(2+N_{\max}))^{q_*}/\log(2+\ell)$ tends to zero in both applications: in Theorem 2(2), where $\ell\asymp n$ and $s_0$ is at most polylogarithmic, and in Theorem 3(2), where $\ell/s_0\asymp n^{(1-\eta)/2}$. Using the sub-Gaussian part of the proof of Lemma 1.1(1) together with $\mathbb P(\mathcal G((\log(2+N_{\max}))^2)^c)\le e^{-c\log^2(2+N_{\max})}$ still gives only scale $\theta_\ell/\log(2+N_{\max})$, which is too large. [AB26b, Lemma 4.4] avoids this by using $\mathcal G_N(N^{\delta/1000})$ and Gaussian lower tails of first-passage times [AB26b, (2.5)]. The upper tail of $\widetilde L$ is not sub-Gaussian for exponential weights, so that argument does not transfer verbatim.
   - **Repair (a), state the decomposition in Lemma 1.1(1).** Its proof gives $\widetilde L(0,x)-\mathbb E\widetilde L(0,x)=X_2+X_1$ with $|X_2|\le\mathcal O_2(C(d)\tau_0\sqrt s\log(2+s))$ and $|X_1|\le\mathcal O_1(C(d)\tau_0\log(2+s))$; state this in the lemma.
   - **Repair (b), restate Lemma 2.2.** Use $\mathbb P(\mathcal G(S)^c)\le e^{-S}$ for $S\ge(\log(2+N_{\max}))^2$, see Issue 3, so that $\mathbf 1_{\mathcal G(S)^c}\le\mathcal O_2(S^{-1/2})$. State (FC20) on $\mathcal G(S)$ with $\tau_0S\log(2+N_{\max})$ in place of $\tau_0(\log(2+N_{\max}))^3$, at vertices with $\min\{m,\ell-m\}\ge s_0S^2(\log(2+N_{\max}))^{-4}$. The proof is unchanged: by (FC5) and Issue 5, the contradiction step and the summed slope drift hold at those distances.
   - **Repair (c), the good event at step $N$.** At induction step $N$, use $\mathcal G(S_N)$ with $S_N:=(N/s_0)^{2\varepsilon_0}(\log(2+N_{\max}))^2$. The chain points of $F$ lie at distance at least $\lfloor\ell/M\rfloor\ge\kappa_1N/(2M)$ from both ends. This exceeds $s_0(N/s_0)^{4\varepsilon_0}$ once $N_1$ is large, because $1-4\varepsilon_0>0$. Hence the increment argument of Issue 6 gives $F=T(0,\Phi(\ell,y))$ on $\mathcal G(S_N)$.
   - **Repair (d), the tail off $\mathcal G(S_N)$.** Off $\mathcal G(S_N)$, the inequality $ab\le(a^2+b^2)/2$ gives $(X_2)_+\mathbf 1_{\mathcal G(S_N)^c}\le\mathcal O_1(\theta_\ell S_N^{-1/2})$. Since $S_N^{-1/2}\log(2+\ell)\le2\cdot3^{\varepsilon_0}(s_0/\ell)^{\varepsilon_0}$ for $\ell\le3N$, this together with $|X_1|+\mathbb E|X_1|$ is at most $\mathcal O_1(Q_\ell/1000)$ once $C_*\ge C(d)$.
   - Proved here at the level of these displays.

2. **Major, lines 12, 22, 145 and 151: the range $q_{\mathrm{nf}}\in(2,4]$.** The first clause of $\mathcal G(S)$ requires $|T(u,v)-\widehat\mu|\le C_1\tau_0(S\sqrt\ell+S^2)$ at $S=(\log(2+N_{\max}))^2$ and lengths up to $2dN_{\max}^2$. Hypothesis (FC2) allows $\mathbb E T-\widehat\mu=B_{\mathrm{nf}}\tau_0\sqrt\ell(\log(2+\ell))^{q_{\mathrm{nf}}}$, which exceeds $2C_1\tau_0(S\sqrt\ell+S^2)$ for large $N_{\max}$ when $q_{\mathrm{nf}}>2$. For such a law the event has small probability, so the inference "Lemma 1.1(1), (FC2) and a union bound give $\mathbb P(\mathcal G(S)^c)\le e^{-cS^2/2}$" is invalid. Repair: restrict Theorem 1 to $q_{\mathrm{nf}}\in[1/2,3]$; every application uses $q_{\mathrm{nf}}\le3/2$. In Lemma 2.2, drop the first clause from $\mathcal G(S)$ and derive the needed bound $T(z_j,v)\le\widehat\mu(v-z_j)+B_{\mathrm{nf}}\tau_0\sqrt{R_j}(\log(2+R_j))^{q_{\mathrm{nf}}}+C_1\tau_0S\sqrt{R_j}\log(2+N_{\max})$ from (FC2) and the second clause. Then (FC21) holds as written for $q_{\mathrm{nf}}\le3$. To keep $q_{\mathrm{nf}}\le4$ instead, replace $(\log(2+N_{\max}))^6$ in (FC5) by $(\log(2+N_{\max}))^{2q_{\mathrm{nf}}}$ and the cube of the logarithm in (FC20) and (FC21) by the power $q_{\mathrm{nf}}$.

3. **Minor, lines 145 and 151: "$\mathbf 1_{\mathcal G(S)^c}\le\mathcal O_2(C(d)/S)$" is false for subexponential weights.** Proved: take two-sided exponential weights with $\mathbb P(|\omega_0|>a)=e^{-2a/\tau_0}$, so that $|\omega_0|\le\mathcal O_1(\tau_0)$. The clause with $\ell=1$ fails with probability at least $\exp(-2C_1S\log(2+N_{\max}))$, which exceeds $\exp(-S^2/C(d)^2)$ once $S>2C_1C(d)^2\log(2+N_{\max})$. The tail available from (FC14) is $e^{-cS}$, not $e^{-cS^2}$. Repair: replace the claim by $\mathbb P(\mathcal G(S)^c)\le e^{-S}$ for every $S\ge(\log(2+N_{\max}))^2$, with $C_1$ large. The document uses only $S=(\log(2+N_{\max}))^2$, where the corrected bound suffices; Issue 1 uses the corrected form.

4. **Minor, line 22: the definition of $q_*$ in the sub-Gaussian case.** In Step 2 (line 181), the union bound over $|I|\le(bN_{\max}+1)^{d-1}$ endpoints of an $\mathcal O_2(C\tau_0\sqrt{s_0\log(2+s_0)})$ fluctuation costs a factor $(\log(2+N_{\max}))^{1/2}$, so the exponent $1$ is needed. Repair: set $q_*:=\max\{1,q_{\mathrm{nf}}\}$ when $|\omega_0-\mathbb E\omega_0|\le\mathcal O_2(\tau_0)$, and $q_*:=\max\{1/2,q_{\mathrm{nf}}\}$ only for Gaussian weights. No application is affected.

5. **Minor, lines 151 and 156: a missing implication.** Absorbing $S_0^2=(\log(2+N_{\max}))^4$ into $\tau_0(\log(2+N_{\max}))^3\sqrt{R_j}$ in (FC21) requires $\sqrt{s_0}\ge\log(2+N_{\max})$. Add the following sentence. Since $|\widehat\mu(1,\cdot)|\le\tau_0\log(2d)$ on $\Delta_{d-1}$ and (FC3) holds at $\pm h$ with $|h|=r_1$ along a coordinate direction, we have $2(\lambda r_1^2-\delta_0)\le4\tau_0\log(2d)$; with $\delta_0\le\lambda r_1^2/2$ this gives $\lambda r_1^2\le4\log(2d)\tau_0$, and the third inequality of (FC5) then gives $\sqrt{s_0}\ge\Gamma_0(\log(2+N_{\max}))^6/(4\log(2d))$.

6. **Minor, lines 186 and 200: localization of the chain increments.** Applying (FC20) to the whole geodesic at both ends of an increment bounds its transverse deviation only by about $m\cdot4\log_2(2+N_{\max})(\delta_0/\lambda)^{1/2}$, where $m$ is up to $Ms$. By (FC6), this exceeds the window $\frac1{16}s\,r_{\mathrm{dom}}(s)$ once $M\gg\Gamma_0$, as in Step 4. Repair: write "Let $x_{i-1}$ be the vertex of the geodesic on the anti-diagonal $(i-1)s$, and let $t_{i-1}'$ be the slope of $v-x_{i-1}$. Lemma 2.2 at $x_{i-1}$ bounds $|t_{i-1}'-t|$, and Lemma 2.2 applied to the sub-geodesic from $x_{i-1}$ to $v$, at its vertex $x_i$, bounds the slope of $x_i-x_{i-1}$ relative to $t_{i-1}'$. Both bounds are at most $C_2(\tau_0(\log(2+N_{\max}))^3/(\lambda\sqrt s))^{1/2}+4\log_2(2+N_{\max})(\delta_0/\lambda)^{1/2}\le\frac1{128}r_{\mathrm{dom}}(s)$ by (FC5) and (FC6)." The same sentence serves Step 2 with $s_i$ in place of $s$. With it, the factor $(\log(2+N_{\max}))^{2q_{\mathrm{nf}}}$ in (FC28) is no longer needed; $M=\lceil C_4(s/s_0)^{2\varepsilon_0}\rceil$ suffices, because $q_*\ge q_{\mathrm{nf}}$.

7. **Minor, line 200: the term "$+1$" is not of the right scale.** The contribution of $\mathcal G^c$ to $\mathbb E[F]-\mathbb E[T]$ is at most $\|F-T\|_2\,\mathbb P(\mathcal G^c)^{1/2}\le C\tau_0N_{\max}^{3/2}e^{-c\log^2(2+N_{\max})/2}\le\tau_0$. Repair: replace "$+1$" by "$+\tau_0$", which is at most $\frac18c_1MQ_s$.

8. **Minor, line 158: a numerical slip.** "$(s_0/s)^{\alpha_0}\le\sqrt2$" is false at $s=s_0/64$ with $\alpha_0=1/8$, where $64^{1/8}=2^{3/4}$. Repair: write $(s_0/s)^{\alpha_0}\le2^{3/4}<2$.

9. **Minor, line 186: an undefined constant.** The constant $\kappa_1$ is never defined. Repair: set $\kappa_1:=1/256$, which covers the separations at least $\ell/32\ge N/256$ that Step 3 uses, as in [AB26b, proof of Lemma 5.1] with $\kappa/32$.

10. **Minor, line 202: a constant.** The rounding term is at most $64(d-1)\Lambda/N$, not $4d\Lambda/N$; it is absorbed by (FC24) all the same.

11. **Minor, lines 3, 84, 176, 181, 186, 188 and 200: locators that do not match [AB26b] and [AB26a] of 2026-10-31.**
   - [AB26b]: "Section 1.3" becomes [AB26b, Section 1.2] or [AB26a, Section 1.3]; "Sections 2–6" becomes Sections 2–7; "Lemma 3.1" becomes Lemma 4.1; "Proposition 3.2" becomes Proposition 4.2; "Section 3" becomes Section 4; "Lemma 4.1" becomes Lemma 5.1; "Lemma 4.2" becomes Lemma 5.2; "Sections 4–5" becomes Sections 5–6; "Lemmas 5.2, 5.3 and 5.4" become Lemmas 6.2, 6.3 and 6.4; "Lemma 6.1" becomes Lemma 7.1.
   - [AB26a]: "Lemma 3.3" becomes Lemma 4.3; "Sections 2–6" becomes Sections 2–7.
   - The reference list should give these versions: `papers/CurvatureVariance.pdf` and `papers/IsotropicVariance.pdf` of `nitromannitol/FPP-variance`, commit `cfe58d1`.

12. **Major, line 218, Theorem 2, Step 2: a base scale independent of $n$ fails (FC5).** We have $W_{s_0}/(s_0r_1)=(C_*\tau_0(\log(2+N_{\max}))^{q_*}/(\lambda\sqrt{s_0}))^{1/2}/r_1$ and $\tau_0(\log(2+N_{\max}))^6/(\lambda r_1^2\sqrt{s_0})$. Both tend to infinity as $n\to\infty$ when $s_0$ is fixed, so the claim "every inequality of (FC5) holds for large $n$" is false. Repair: take $s_0:=\lceil C(I,\alpha,\tau_V,|\mu_V|)(\log(2+n))^{12}\rceil$. Then (FC5) holds for large $n$. The first inequality of (FC6) holds because $(s_0/N_{\max})^{\alpha_0}\ge n^{-\alpha_0}$ and $\alpha_0<\alpha$. The second holds as computed in the document. Theorem 1 then gives $\operatorname{Var}\le C s_0^{2\varepsilon_0}(\log n)^4n^{1-2\varepsilon_0}\le Cn^{1-\varepsilon_0}$, so (FC9) holds with $\varepsilon_1:=\varepsilon_0$.

13. **Minor, line 218: curvature constants.** Lemma 2.1(2) gives $\lambda=\lambda_0(I)/2$ and $\Lambda=2\Lambda_0(I)$, not $\lambda=\lambda_0(I)$. Repair: write $\lambda=\lambda_0(I)/2$, $\Lambda=4\Lambda_0(I)$ and $\kappa=8\Lambda_0(I)/\lambda_0(I)$, as in Theorem 3.

14. **Minor, lines 84 and 230: a wrong locator for Ledoux and Rider.** [LR10, Theorem 1] concerns the $\beta$-Hermite ensembles. Exponential last-passage percolation needs the $\beta$-Laguerre bound [LR10, Theorem 2] with $\beta=2$, applied through the identification [Joh00, Proposition 1.4] and in the regime $c_1n\le\kappa\le c_2n$ discussed after [LR10, Theorem 2]. Deviations beyond order one need [Joh00, Theorem 1.6, (1.20)–(1.21)] or a crude bound. Repair the locator accordingly.

15. **Minor, line 230: the truncation of sub-Gaussian $V_v$.** Three points are missing.
   - The truncated perturbation $\widehat V_v:=\widetilde V_v\mathbf 1_{\{|\widetilde V_v|\le M_n\}}$ is not centred. Replace $\Lambda_{\widetilde V}(\varepsilon)$ by $\log\mathbb E[e^{\varepsilon\widehat V_0}]$ and note that $|\mathbb E\widehat V_0|\le(2+n)^{-10}$.
   - The coupling of (FC31) with $\varepsilon M_n$ in place of $\varepsilon$ needs $\varepsilon M_n\le1/5$. For $\varepsilon>1/(5M_n)$ the stated bound follows instead from $\operatorname{Var}L_\varepsilon\le C(\tau_V)n(\log(2+n))^2$ by (FC14), since then $n^2\varepsilon^4(\log(2+n))^2\ge cn^2\tau_V^{-4}$.
   - The contribution of the failure event to the $L^2$ norm is at most $\|\cdot\|_4^2\,\mathbb P^{1/2}\le Cn^{-3}$.
   
   With these three sentences, the second sentence of (FC10) is proved.

16. **Major, lines 51 and 84: (FC9) is a corollary of the coupling of Step 3, not of Theorem 1.** The two-stage coupling (FC30)–(FC32) extends to every $V$ with $|V_0-\mu_V|\le\mathcal O_1(\tau_V)$ by truncating at $M_n:=C\tau_V\log(2+n)$, with the three points of Issue 15. It gives the following, proved here by the steps of lines 220–230 with $\varepsilon M_n$ in place of $\varepsilon$:
   $$\operatorname{Var}L_\varepsilon(0,(n,x_2))\le C(I,\tau_V)\bigl(n^{2/3}+n^2\varepsilon^4(\log(2+n))^4\bigr)$$
   $$|L_\varepsilon-\mathbb E L_\varepsilon|\le\mathcal O_1\bigl(C(I,\tau_V)(n^{1/3}+n\varepsilon^2(\log(2+n))^2)\bigr)$$
   For $\varepsilon=n^{-\alpha}$ with $\alpha>1/4$, this is (FC9) with any $\varepsilon_1<\min\{1/3,4\alpha-1\}$. Repair: state this in the attribution, describe (FC9) as a near-integrable perturbative bound, and drop the claim that (FC9) "across $1/4<\alpha\le1/2$" needs Theorem 1.

17. **Major, lines 72–75, 84 and 256: (FC13) follows from known results for every $\eta\in(1/2,1)$.**
   - **The derivation, proved here.** By the pathwise inequality [BM05, (2.6)], $|L(0,(n,k))-\mu_1(n+k+1)-\sigma L^{\mathrm{BM}}_{k+1}(n)|\le2\sigma\sum_{r}(V_n^{(r)}+W_n^{(r)})$, after rowwise coupling with [KMT76, Theorem 1]. This gives $\|V_n^{(r)}\|_2\le C\log(2+n)$, while $\|W_n^{(r)}\|_2\le C(\log(2+n))^{1/2}$, so the right side has $L^2$ norm at most $C\sigma k\log(2+n)$. By [BM05, p. 3], $L^{\mathrm{BM}}_{k}(1)$ has the law of the largest eigenvalue of a $k\times k$ GUE matrix, and [LR10, Corollary 3] gives $\operatorname{Var}L^{\mathrm{BM}}_{k+1}(n)\le Cnk^{-1/3}$. Hence
   $$\operatorname{Var}L(0,(n,k))\le C\sigma^2\bigl(nk^{-1/3}+k^2(\log(2+n))^2\bigr)\le C\sigma^2n^{1-\varepsilon_2}$$
   for $k=\lfloor n^{1-\eta}\rfloor$ and every $\varepsilon_2<\min\{(1-\eta)/3,\,2\eta-1\}$. The $\mathcal O_1$ bound follows in the same way from [LR10, Theorem 1].
   - The constant depends on the law through the strong approximation; see Issue 28.
   - The exponent is explicit and much larger than $\varepsilon_2=\frac{1-\eta}2\varepsilon_0$.
   - Section 5 of the document itself notes that the rowwise coupling error is of order $k_n$, which is below $n^{1/2}$ exactly when $\eta>1/2$.
   - Repair: replace "the unconditional variance saving (FC13) for $1/2<\eta\le4/7$ via Theorem 1 are new" by a sentence stating that (FC13) follows from the coupling of Bodineau and Martin together with the bound of Ledoux and Rider on the variance of the largest GUE eigenvalue, and that Theorem 1 gives a second proof with a smaller exponent.

18. **Minor, line 84: Martin's proof is misdescribed.** [Mar04, Theorem 2.4] states $g(1,\alpha)=\mu+2\sigma\sqrt\alpha+o(\sqrt\alpha)$ under (2.6) and (2.7) of that paper. By [Mar04, Section 1 and the end of Section 4], its proof compares with a variant model of Seppäläinen, uses a rate of convergence in the central limit theorem, and uses the exact formula for exponential weights. It does not use [GW91, Theorem 3.1] or [KMT76]; those are the tools of [BM05] and [GW91]. Repair the sentence accordingly.

19. **Minor, line 8: a locator.** "[Mar04, Theorems 2.1 and 2.2]" should read "[Mar04, Propositions 2.1 and 2.2]".

20. **Minor, line 84: the novelty claim for (FC15).** Nonrandom fluctuation bounds of order $\sqrt s$ times a power of $\log s$ are classical. By [Alexander 2011, Section 1, including (1.1)], the bound $O(n^{1/2}\log n)$ was obtained by Alexander's approximation method and extended to a wider class of models. The crossing argument for concavity along anti-diagonals is also standard. Repair: cite Alexander's method, and claim as new at most the uniformity of (FC15) in the direction up to the axes with the stated exponents.

21. **Major, line 269, Section 5: an obstruction stated without proof.** The sentence "Two simpler routes are known not to yield (FC13) for $\eta\le1/2$: rowwise coupling …" asserts an obstruction. What is proved is only that the bound $\|L-\mu_1(n+k+1)-\sigma L^{\mathrm{BM}}_{k+1}(n)\|_2\le Ck\log n$ is too weak when $k\ge n^{1/2}$. For the variance it suffices that $\operatorname{Var}(L-\sigma L^{\mathrm{BM}}_{k+1}(n))=o(n)$, and [BM05, Section 3.1] gives a heuristic that this difference fluctuates on the scale $n^{a/2}$ with $a=1-\eta$. Repair: label the sentence heuristic. State the open estimate as a display: $\operatorname{Var}(L(0,(n,k))-\sigma L^{\mathrm{BM}}_{k+1}(n))\le Cn^{1-\varepsilon}$ for $k=\lfloor n^{1-\eta}\rfloor$ and $\eta\le1/2$. Record it next to (FC35) as a second route; it is a route to the same near-axis statement, not to a main target.

22. **Major, lines 12–41, 84 and the registry rows for R5 to R7: comparison with the baseline.**
   - Theorem 1 transfers `CurvatureVariance` to directed LPP with a finite-resolution defect. By `AGENTS.md` it is an auxiliary lemma.
   - Theorem 2 concerns the vanishing perturbation $\varepsilon_n=n^{-\alpha}$, not the fixed-$\varepsilon$ testbed. Its variance statement is a corollary of the coupling to the exactly solvable model (Issue 16).
   - Theorem 3 concerns a mesoscopic near-axis direction, not a fixed direction $x$. Its variance statement is a corollary of [BM05] and [LR10] (Issue 17).
   - (FC8) and (FC12) are quantitative shape estimates, but neither is a polynomial modulus of the kind `AGENTS.md` counts.
   - Repair: state in the attribution paragraph that none of R5, R6 and R7 goes strictly beyond the baseline as a main target, and classify them as above.

23. **Minor, lines 80 and 258, Proposition 4(2): the neighbourhood meant by "around $t_n$".** With $f_0$ affine plus $2\sigma\sqrt t$, the function $\tilde f_n$ satisfies (FC11) only for $t$ near $t_n$, because $\tilde f_n-f_0=\eta_n$ far from $t_n$. Repair: write "(FC11) for every $t\in[t_n/2,3t_n/2]$, with $f_0(t):=2\sqrt t$ and $\eta_n:=\frac{\sqrt2}2t_n(\log(e(1+2/(3t_n))))^{1/2}$". This is the range that Theorem 3 uses, namely $B(t_0,2r_1)=[t_0/2,3t_0/2]$. Also state that $(n+k_n)r_{\mathrm{flat}}(n)\ge W_{n+k_n}$ holds for $n\ge n_0$ with the base scale of Issue 12. The actual half-width is $n^{1-5\eta/4}(\log n)^{1/4}$, which is at least the stated $n^{3(1-\eta)/4}(\log n)^{1/4}$ for $\eta\le1/2$.

24. **Minor, line 106: two steps of the proof of Lemma 1.1(1).**
   - The bound $\mathbb E[\exp(M_m\mathbf 1_{\{M_m>B\}}/\theta)]\le1+s^{-2}$ does not follow from $M_m\le\mathcal O_1(C(d)\tau_0\log(2+s))$, which yields only a constant. It follows from the tail at each vertex: $\mathbb E[\exp(M_m\mathbf 1_{\{M_m>B\}}/\theta)]\le1+2(s+1)^{d-1}e^{-B/(2\tau_0)}$ for every $\theta\ge2\tau_0$. Say so.
   - "at most $e^{1/s}\le2$" is false at $s=1$. Write "$(1+s^{-2})^s\le2$ for every $s\ge1$".

25. **Minor, line 106: the sub-Gaussian case of Lemma 1.1(1).** The truncation remainder $\sum_m M_m\mathbf 1_{\{M_m>B\}}$ needs its own estimate in the $\mathcal O_2$ case; "by the same calculation" does not cover it. A moment generating function bound for each slice, using the tails at each vertex, gives a sub-Gaussian tail at scale $C(d)\tau_0\sqrt s$, which suffices. For Gaussian weights, the constant $2\sigma\sqrt s$ is correct by the moment generating function form of Gaussian concentration: a variance proxy $v=s\sigma^2$ gives $\mathbb E\exp(X^2/(4v))\le\sqrt2$. A tail bound alone would give only $\sqrt6\,\sigma\sqrt s$.

26. **Minor, line 113: the exponent $3/2$ in (FC15).** A union bound applied to (FC14) as stated gives the exponent $2$. The exponent $3/2$ needs the decomposition of Issue 1(a): the union bound over $z$ is applied to the sub-Gaussian part, and the truncation part is a single variable for all $z$. The exponents $1$ and $1/2$ follow in the same way. Repair the sentence.

27. **Minor, line 277: the reference [BLM03].** The reference conflates the 2003 paper with the 2013 book. The locators "Theorem 6.2" and "Theorem 5.6" belong to the book; the 2003 paper numbers its theorems from 1 to 19. Repair: cite the book alone. I did not check its numbering.

28. **Minor, lines 69 and 254: the constant in (FC12).** The constants of [KMT76, Theorem 1] depend on the law, not only on $\tau_0/\sigma$. Repair: either write $C(\mathrm{law})$, or cite a version of the strong approximation with constants that depend only on exponential moments, such as Sakhanenko's.

29. **Minor, lines 49, 72 and 79: theorem statements contain proof references.** The statements say "Theorem 1 gives" and "Theorem 1 applied around …". By `writing-style.md`, Section 4, these belong in the proofs.

30. **Minor, line 240: the locator [GW91, Theorem 3.1] is unchecked.** I could not obtain [GW91]. The limit $\lim_kk^{-1/2}b_k=2$ also follows from the GUE identity of [BM05, p. 3] together with [LR10, Corollary 3] and the remark after it. Citing those removes the dependence on [GW91].

## What remains open or unchecked

- Step 3 of the proof of Theorem 1, the transfer of [AB26b, Section 6] to signed weights and the anti-diagonal chart, was checked only at the level of the changes the document lists. I found no error. The proof of the variance gain was not rechecked line by line against [AB26a, Section 6].
- The following locators are unchecked because I could not obtain the sources: [GW91, Theorem 3.1], [KMT76, Theorem 1], [CP97, Theorem 1.1], [Ros81, Theorem 1], the theorem numbers of the 2013 book of Boucheron, Lugosi and Massart, and [AKM19, (0.41)–(0.42)].
- The expansion (FC35) and the constant $c_1=\zeta(1/2)/\sqrt\pi$ remain an expectation, correctly labelled as such. The Monte Carlo check was not run or opened.
- Two near-axis estimates remain open for $\eta\le1/2$. One is the variance bound for the coupling difference in Issue 21. The other is (FC35), which gives the range $\eta>1/(2(1+\beta_0))$ through Proposition 4(1).
- No numerics were run.

Referee report complete.
