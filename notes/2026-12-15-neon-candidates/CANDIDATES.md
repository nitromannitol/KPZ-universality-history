# Candidate hypotheses for a Lindeberg-type KPZ universality theorem

*Prepared for Ahmed Bou-Rabee, 15 December 2026. Every mathematical statement below is labeled as proved, conditional (stating on what), heuristic or numerical. All recent project drafts (`KPZ-universality/`, `unified/kpz-unified-proof.tex`, `work/zongrui/`, and `agents/astra-universality/results/`) were written by AI agents and have not been verified in full by a human or an independent referee. Full proofs of the new counterexamples and array reductions are in `notes/counterexamples.md`.*

---

## 1. Candidates Ahmed could send now

Each paragraph below is ready to paste to the author. They take into account the author's commit `ac82d64` (the full-diamond counterexample and `notes/microscopic/000frontier.inc`) as well as the latest drafts in `unified/kpz-unified-proof.tex` (`4487f6f`) and `work/zongrui/General LPP update Dec 15 9am.tex` (`160e32f`).

### Option A: The fixed-unit Lindeberg-Feller target (Candidate 2)

> Aim for the following fixed-unit Lindeberg-Feller theorem as the target statement. Consider a planar local growth rule in one space dimension and time, defined by max-plus or log-sum-exp aggregation over ordered planar paths or by minus the minimal cost of nearest-neighbor planar paths, with independent local input vectors $X_{n,z}$ of law $\mu_{n,z}$ at site $z=(x,t)$ in experiment $n$. Fix an interior reachable velocity $v$ and put $a = n^{1/3}$ and $u = (x-vt)/a^2$. Require three microscopic hypotheses. First, asymptotic homogeneity on every reachable box $|x|,|t|\le Cn$: there exist a fixed period $q\ge 1$, spatially $q$-periodic reference laws $\mu_n$ (with reference median subtracted), intermediate laws $\nu_{n,z}$, and optionally an additive deterministic shift $b_{n,t}(u)$ satisfying your equicontinuity, $O(a)$ spatial variation, and signed cumulative shift bounds on $|t|\le Cn$, such that after subtracting $b_{n,t}(u)$ we have $\sup_{\pi}\sum_{z\in\pi} W_\infty(\mu_{n,z},\nu_{n,z}) = o(a)$ over admissible paths in $|x|,|t|\le Cn$ and $\sum_{|x|,|t|\le Cn} d_{\mathrm{TV}}(\nu_{n,z},\mu_{n,z\bmod q})\to 0$. Second, uniform nondegeneracy and bounded favorable fifth moment of the reference laws $\mu_n$: they stay uniformly nonconstant, away from deterministic tilted one-step aggregates, and away from saturation or flat edges at $v$, with $\sup_n \mathbb{E}[(\tilde X_n^+)^5] < \infty$. Third, the two-part Lindeberg negligibility test at height $a=n^{1/3}$: on the favorable side, the truncated fifth moment $\mathbb{E}[(\tilde X_n^+)^5\mathbf{1}_{\{\tilde X_n^+ > \varepsilon a\}}]\to 0$ together with the full-cone parabolic visibility sum $\sum_{|x|,|t|\le Cn}\mathbb{P}(X_{n,x,t}^+ > \varepsilon a(1+u^2))\to 0$ (which follows automatically from the truncated fifth moment when $\mu_{n,z}=\mu_n$); on the adverse side, letting $B_{n,z}$ be the least adverse exit cost out of endpoint $z$, $\sum_{|t|\le Cn, |u|\le C}\mathbb{P}(B_{n,x,t} > \varepsilon a)\to 0$. The conclusion is locally uniform convergence of the affinely centered and $1:2:3$-rescaled field to the directed landscape, with the converse that fixed-unit convergence forces the adverse exit-tail sum, the parabolic visibility sum, and (for fixed i.i.d. directed arrivals or departures) finite positive fifth moment. Note why the parabolic tail sum in `000frontier.inc` alone cannot handle arbitrary $n$-dependent bulk laws: sub-scale favorable spikes $B_n \ll n^{1/3}$ pass that tail sum identically yet break fixed units if fifth moments diverge, or break homogeneity if placed on half the plane with $M_n^3 p_n \gg n^{-2/3}$.

### Option B: Compact fifth-moment array theorem close to provable now (Candidate 3)

> For a genuine triangular-array theorem close to provable now from the project drafts, combine your four-rule microscopic paper (`results/microscopic.tex`) with the uniform fifth-moment envelope in `unified/kpz-unified-proof.tex` (`tails:envelope`, commit `c31d8f3`) and law-openness in `General LPP update Dec 15 9am.tex` (`th:r5lawopen`, commit `160e32f`). Upgrade `000frontier.inc` so the bulk law $\mu_n$ itself varies with $n$. State the theorem for independent inputs $X_{n,z}\sim\mu_{n,z}$ on all four rule families: directed max or log-sum-exp, useful nearest-neighbor first passage, ballistic deposition, and bounded-mark Poisson Burgers. Assume three hypotheses on every reachable box $|x|,|t|\le Cn$. First, homogeneity: proximity to a spatially homogeneous reference law $\mu_n$ via an equicontinuous signed-shift drift $b_{n,t}(u)$ with cumulative shift $o(n^{1/3})$, plus path-sum $W_\infty = o(n^{1/3})$ and box total variation sum tending to $0$. Second, compactness and nondegeneracy: the upper-truncated reference laws $\mu_n$ lie in a compact uniformly nondegenerate family, with a common integrable fifth-moment right-tail envelope $H(u)=u^{-5}L(u)$ and left tail $O(u^{-p})$ ($p>4$) for directed models, a uniform useful-law margin for first passage, and compact clock and bounded-mark parameters for deposition and Burgers. Third, the parabolic-cone favorable visibility sum and moving-box adverse exit-tail sum vanish for every $C,\varepsilon>0$. Then the centered field converges locally uniformly to the directed landscape in $1:2:3$ units, and the adverse exit-tail sum is necessary for paid directed vertices and all three first-passage conventions. This covers fixed i.i.d. laws, vanishing perturbations $\mathrm{Exp}(1)+\varepsilon_n V$, varying-temperature polymers, and inhomogeneous shifts and jumps in one statement.

### Option C: Sharp fixed-law if-and-only-if theorem across all four rules (Candidate 4)

> If quota is tight and you want one clean page-one theorem with no artificial $O(u^{-6})$ moment gap, state the exact fixed-law fifth-moment and endpoint-tail equivalence across all four rules, plus the 5-line path-coupling and signed-shift corollary for inhomogeneous arrays. For fixed i.i.d. directed vertex last passage or polymers below saturation (paying arrival or departure), locally uniform convergence to the directed landscape in fixed $1:2:3$ units at a nonsaturated interior velocity $v$ holds if and only if $\mathbb{E}[(\eta^+)^5]<\infty$, $u^5\mathbb{P}(\eta<-u)\to 0$, and $0<-f''(v)<\infty$ (equivalently, tightness of stationary contrasts on scale $\sqrt{k}$). The curvature condition holds automatically on an open set of full Lebesgue measure, at every nonsaturated velocity when $\mathbb{P}(\eta>u)=O(u^{-q_*})$ for an absolute $q_*\in(5,6)$ (or $O(u^{-6})$ in your draft), and at every interior velocity for a dense $G_\delta$ of laws. Alongside it, for useful nearest-neighbor first passage, locally uniform convergence holds at every direction if and only if $u^5\mathbb{P}(B>u)\to 0$, where $B$ is the minimum of $j\in\{4,3,1\}$ independent edge costs; and for ballistic deposition ($|v|<1$) and bounded-positive-mark Poisson Burgers ($v\in\mathbb{R}$) it holds unconditionally. Finishing the log-sum-exp fifth-moment necessity proof (`notes/microscopic/446necessity.inc`) and completing your check of `microscopic.tex` puts the exact threshold on page 1 and isolates the one open question for fixed directed laws: whether $0<-f''(v)<\infty$ holds at every nonsaturated velocity under $\mathbb{E}[(\eta^+)^5]<\infty$ alone.

---

## 2. Why the classical Lindeberg analogy splits in four places for KPZ

In the classical central limit theorem of Lindeberg (1922) and Feller (1935), row sums $\sum_{k=1}^n X_{n,k}$ of independent variables converge to a normal law under a single truncated second-moment condition. Carrying those features to planar KPZ growth runs into four structural facts that every valid candidate theorem must respect.

1. **Spatial inhomogeneity breaks mean-and-variance invariance (proved).**
   In an additive sum, every summand enters with weight $1$, so only means and variances govern centering and scaling. In planar max-plus or log-sum-exp growth, two bounded smooth laws with identical mean and variance can have strictly different growth rates $f(\mu;v)$, curvatures $\lambda(\mu;v)$, and diffusivities $D(\mu;v)$. Varying the law spatially builds an effective potential landscape that optimizing paths seek out or avoid. Five proved obstructions map the exact boundary of allowed inhomogeneity:
   - *Strip obstruction:* changing the law to a mean-and-variance-matched smooth bounded law on a one-lattice-spacing strip of length $\ell\sim n^{3/4}$ destroys tightness of $G(0,0;n/2,n)$ after any deterministic centering (`agents/astra-universality/results/microscopic.tex`, pp. 2-3, lines 108-150). In `notes/counterexamples.md` Section 1, the same mechanism is sharpened to $\ell = 2\lfloor n^{2/3}\omega_n/2\rfloor$ for any $\omega_n\to\infty$ (no tightness after any deterministic centering) and to $\ell = 2\lfloor n^{1/3}\omega_n/2\rfloor$ (failure of affine-centered convergence, conditional on tightness of the homogeneous ordinary model).
   - *Defect-line (slow-bond) obstruction:* adding any fixed $\varepsilon > 0$ to i.i.d. $\mathrm{Exp}(1)$ weights along the single diagonal line $\{(k,k)\}$ strictly increases the diagonal shape and breaks KPZ scaling (Basu, Sidoravicius and Sly, 2014, arXiv:1408.3464), even though the fraction of altered sites in a KPZ box is $O(n^{-2/3})\to 0$.
   - *Smooth macroscopic potential:* shifting i.i.d. weights by $c n^{-2/3}\phi((x-vt)/(A n^{2/3}), t/n)$ with smooth non-affine $\phi$ adds an order-one potential $c\int_s^t\phi(\pi(r),r)\,dr$ to the directed landscape, changing the limit at scale $n^{-2/3}$.
   - *Growing-period periodic lanes:* tiling the plane strictly periodically with mean-and-variance-matched bounded smooth laws at period $q_n = \lceil n^{1/2}\log n\rceil = o(n^{2/3})$ gives box-averaged total variation error $O(q_n^{-1})\to 0$ to a fixed homogeneous law, yet paths stay trapped in one lane and tightness at scale $n^{1/3}$ fails after any deterministic centering (`notes/counterexamples.md` Section 2).
   - *Sparse sub-scale spikes:* adding $M_n\operatorname{Bernoulli}(p_n)$ with $M_n = n^{1/4}$ and $p_n = n^{-5/4}/\log n$ to i.i.d. $\mathrm{Exp}(1)$ weights on half the plane (optionally matched in mean and variance) keeps $d_{\mathrm{TV}}$, $W_1$, and $W_2^2$ all $o(n^{-2/3})$, keeps $W_5\to 0$, and passes the parabolic-cone visibility test identically. Yet it shifts scores in the perturbed half by at least $c n^{1/2}/\log n \gg n^{1/3}$ (`notes/counterexamples.md` Section 3), matching the cubic favorable moment scaling $n\mathbb{E}[\Delta_+^3] = n M_n^3 p_n = n^{1/2}/\log n \gg n^{1/3}$.

2. **Favorable tails need a fifth-moment (Lindeberg) test in fixed units; adverse tails need a weak fifth-power exit-tail test (proved in drafts, conditional on unrefereed proofs).**
   - *Favorable bulk inputs* (positive rewards $\eta^+$ in directed models, positive marks in Poisson Burgers) are actively sought out across all scales up to $n^{1/3}$. In directed last-passage percolation, adding independent spikes of height $B$ with probability $\gamma/B^5$ leaves the curvature $\lambda$ unchanged and increases $D^3$ by a quantity proportional to $\gamma\lambda$ (`work/zongrui/General LPP update Dec 15 9am.tex`, Theorems `th:r5impulsepressure`, `th:r5impulsefull`, `th:r5impulselower`, lines 239-251, 60287, 67893, 68895; unrefereed). Summing dyadic octaves $2^{5j}\mathbb{P}(\eta^+\sim 2^j)$ mirrors summing $2^{2j}\mathbb{P}(|X|\sim 2^j)$ in the classical central limit theorem. Consequently:
     - For **fixed $n^{1/3}$ units**, a fixed i.i.d. directed law requires $\mathbb{E}[(\eta^+)^5] < \infty$. The weak fifth-tail condition $u^5\mathbb{P}(\eta^+>u)\to 0$ fails for $\mathbb{P}(\eta>u) = u^{-5}(\log(eu))^{-\gamma}$ with $0<\gamma\le 1$ (`General LPP update Dec 15 9am.tex`, Theorems `thm:r4-logtail`, `thm:r4-sparse`, `th:r4posfifth`, lines 2507, 4958, 26207; `agents/astra-universality/notes/microscopic/446necessity.inc`, Theorem `fifthneed`, line 4; all unrefereed).
     - For **triangular arrays in fixed $n^{1/3}$ units**, the exact analogue of Lindeberg's truncated second-moment condition is a uniformly bounded favorable fifth moment $\sup_n\mathbb{E}[(\tilde X_n^+)^5]<\infty$ plus the truncated fifth-moment tail condition $\mathbb{E}[(\tilde X_n^+)^5\mathbf{1}_{\{\tilde X_n^+ > \varepsilon n^{1/3}\}}]\to 0$.
     - When $\mathbb{E}[(\eta^+)^5] = \infty$ while $u^5\mathbb{P}(\eta^+>u)\to 0$, it is an open heuristic question (analogous to Feller's general domain of attraction of the normal law) whether convergence to $\mathcal{L}$ still holds in slowly varying units $S_n = n^{1/3} L(n)$, $W_n = n^{2/3} L(n)^{1/2}$.
   - *Adverse inputs* (negative rewards $\eta^-$ in directed models, large costs $\tau$ in first-passage percolation) are bypassed in the interior and break continuity only when they block all exits from an endpoint. Letting $B$ be the least adverse exit cost from an endpoint, the sharp necessary and sufficient condition for local uniform convergence in $C(\mathcal{D})$ is $u^5\mathbb{P}(B>u)\to 0$, even when $\mathbb{E}[B^5] = \infty$.

3. **Large favorable outliers must be controlled over the full reachable cone, not only a moving box (proved).**
   The author's newest counterexample (`agents/astra-universality/FAILED.md`, commit `ac82d64`, lines 5-10) shows that even for spatially identical i.i.d. rows $\mathrm{Unif}[0,1] + 6n\operatorname{Bernoulli}(n^{-2})$ (with bounded variances), a moving box of area $O(n^{5/3})$ misses outliers in the full reachable diamond of area $\asymp n^2$. A favorable reward at transverse scaled offset $u = (x-vt)/n^{2/3}$ is visible if it beats the parabolic detour penalty $\varepsilon n^{1/3}(1+u^2)$, leading to the author's parabolic-cone visibility sum (`notes/microscopic/000frontier.inc`, line 28):
   $$\sum_{|x|,|t|\le Cn}\Big[\mathbf{1}_{\{|u|\le C\}}\mathbb{P}(B_{n,x,t} > \varepsilon a) + \mathbb{P}\!\left(X_{n,x,t}^+ > \varepsilon a(1+u^2)\right)\Big] \longrightarrow 0 \qquad (a = n^{1/3}).$$
   In `notes/counterexamples.md` Section 4 (proved), we show that for spatially homogeneous rows $X_n$, the truncated fifth-moment Lindeberg condition automatically implies the favorable parabolic-cone sum:
   $$\sum_{|x|,|t|\le Cn}\mathbb{P}\!\left(X_n^+ > \varepsilon a(1+u^2)\right) \le 21 C \varepsilon^{-5} \mathbb{E}\!\left[(X_n^+)^5 \mathbf{1}_{\{X_n^+ > \varepsilon a\}}\right].$$
   For inhomogeneous arrays, requiring the parabolic-cone sum over $|x|,|t|\le Cn$ eliminates far-away outlier loopholes.

4. **Nondegeneracy must exclude saturation, flat edges, and deterministic tilted aggregates (proved).**
   A direction $v$ breaks KPZ scaling whenever the model reaches a deterministic upper ceiling at a supporting slope $m$: oriented site percolation cones with top atom mass $p \ge p_c^{\text{site}}$ in directed last-passage percolation (`RESULTS.md` R26, refereed; Georgiou, Rassoul-Agha and Seppäläinen, 2026, arXiv:1404.7786v4, Theorem 2.10); non-useful first-passage costs with $\mathbb{P}(\tau = a) \ge 1/2$ ($a=0$) or $\ge \vec p_c^{\text{bond}}$ ($a>0$) (van den Berg and Kesten, 1993; Marchand, 2002); and correlated step pairs where a tilted one-step aggregate $\eta_0\oplus(\eta_1+m)$ is constant, such as the Beta polymer at the random-walk-in-random-environment tilt $m=0$ (Barraquand and Corwin, 2017; `agents/astra-universality/notes/applications/06gamma.inc`, Proposition `missing`, lines 153-170).
   Single-input nondegeneracy (such as $\mathbb{P}(\eta = \operatorname{ess\,sup}\eta) < p_c^{\text{site}}$ for vertex maxima, usefulness for first passage, and nonconstancy of $\eta_0\oplus(\eta_1+m)$ for every $m$ in polymers) depends strictly on the individual input law and covers all interior directions. Direction-specific nonsaturation $P(m) < \operatorname{ess\,sup}(\eta_0\oplus(\eta_1+m))$ (decidable by finite-box integrals in `notes/microscopic/431finite.inc`, Lemma `shorttest`) additionally covers curved velocities outside a supercritical percolation cone.

---

## 3. Common notation for all five candidates

- Space-time points are $(x,s)$ with space $x$ and time $s$. Let $\mathcal{D} = \{(x,s;y,t)\in\mathbb{R}^4 : s < t\}$, and equip $C(\mathcal{D})$ with the topology of uniform convergence on compact subsets.
- Let $\mathcal{L}(x,s;y,t)$ denote the directed landscape of Dauvergne, Ortmann and Virág (2022), Definition 10.1 and Theorem 10.9.
- Fix an interior reachable velocity $v$. Given deterministic spatial units $W_n > 0$ (equal to $A_n n^{2/3}$ in fixed $1:2:3$ units), deterministic height units $S_n > 0$ (equal to $H_n n^{1/3}$ in fixed units), and deterministic centering coefficients $b_n, d_n \in \mathbb{R}$, set $p_n(x,s) = (nvs + W_n x,\, ns)$ and define the rescaled score field (extended by multilinear interpolation on lattice grids after assigning $0$ to infeasible grid corners):
  $$K^n(x,s;y,t) = \frac{G_n(p_n(x,s); p_n(y,t)) - n b_n (t-s) - d_n W_n (y-x)}{S_n}.$$
- Write $u_n(x,t) = (x - vt)/W_n$ for the scaled transverse offset, $D_n(C) = \{(x,t) : |t|\le Cn,\, |u_n(x,t)|\le C\}$ for the moving box, and $R_n(C) = \{(x,t) : |t|\le Cn,\, |x|\le Cn\}$ for the macroscopic reachable box.
- For two probability laws $\mu,\nu$ on $\mathbb{R}^k$, write $d_{\mathrm{TV}}(\mu,\nu)$ for total variation distance and $W_\infty(\mu,\nu) = \inf \operatorname{ess\,sup}\|X-Y\|_\infty$ over couplings $(X,Y)$ of $(\mu,\nu)$.
- Write local inputs with positive values favorable and negative values adverse (for first-passage percolation, score equals minus cost, so $\tau = -X$). Subtract a median $m_n$ of the reference law from real rewards so that $X_{n,z}^+ = (X_{n,z} - m_n)_+$ is shift-invariant (for first passage with nonnegative costs, $X_{n,z}^+ = 0$). Let $B_{n,z} \ge 0$ be the least adverse exit cost out of endpoint $z$ under the chosen endpoint convention (taking the worse of start and end if conventions differ):
  - directed lattice paying arrival or departure: $B_{n,z} = (\eta_{n,z} - m_n)_-$;
  - directed lattice open score (neither endpoint paid): $B_{n,z} = \min((\eta_{n,z_1}-m_n)_-, (\eta_{n,z_2}-m_n)_-)$ over the two first steps at $z$;
  - undirected nearest-neighbor first-passage percolation on $\mathbb{Z}^2$: $B_{n,z} = \min_{1\le i\le j}\tau_{n,e_i}$ over the $j$ admissible incident edges ($j=4$ plane, $j=3$ closed strip, $j=1$ open strip);
  - ballistic deposition with fixed gains $(1,a)$ and positive-mark Poisson Burgers: $B_{n,z} = 0$.

---

## 4. The five candidate theorems (most flexible to most conservative)

### Candidate 1 (Most flexible): Axiomatic planar local-rule array with intrinsic units, averaged cubic-favorable coupling, and parabolic-cone negligibility

**Overall status:** Open conjecture (domain-of-attraction spirit, allowing slowly varying units when the fifth moment is infinite).

#### Full statement

**Model class.** For each $n\ge 1$, let $G_n(p;q)$ be the score field of a $1+1$-dimensional planar local growth rule driven by independent local input vectors $(X_{n,z})_z$ of laws $(\mu_{n,z})_z$ (on a planar lattice or marked space-time Poisson process), satisfying four structural axioms:
1. *Planar ordering:* for $s<t$, $x\le x'$, $y\le y'$, the quadrangle inequality $G_n(x,s;y,t) + G_n(x',s;y',t) \ge G_n(x,s;y',t) + G_n(x',s;y,t)$ (or the positive-temperature log-sum-exp total-positivity inequality) holds.
2. *Cut composition:* scores compose across intermediate time lines by maximization or log-sum-exp over cut states (after loop deletion for undirected metrics).
3. *Finite range and local bypass:* local transitions have finite range (or exponentially decaying step cost), and every interior site has at least two disjoint local routes to later layers.
4. *Spatial independence:* disjoint space-time regions have independent input fields.

**Hypotheses.** Fix an interior reachable velocity $v$. Assume:
1. *(Asymptotic homogeneity with averaged cubic-favorable coupling)* There exist a fixed period $q\ge 1$, a sequence of $q$-periodic spatially homogeneous reference laws $\mu_n$ on the same rule with intrinsic spatial and height units $(W_n, S_n)$ at duration $n$ (determined by the reference shape $f_n$ and stationary diffusivity $D_n$ at scale $n$), an optional equicontinuous deterministic shift $b_{n,t}(u)$ with signed cumulative shift $o(S_n)$ as in Candidate 2, and sitewise couplings $(X_{n,z} - b_{n,t}(u), \tilde X_{n,z})$ with $\tilde X_{n,z} \sim \mu_{n,z\bmod q}$ such that, setting $\Delta_{n,z} = X_{n,z} - b_{n,t}(u) - \tilde X_{n,z}$, for every $C>0$,
   $$\sum_{|t|\le Cn} \sup_{|x|\le Cn} \mathbb{E}\!\left[\min(\|\Delta_{n,(x,t)}\|_\infty, 1) + (\Delta_{n,(x,t)}^+)^3 \mathbf{1}_{\{\Delta_{n,(x,t)}^+ > 1\}}\right] = o(S_n).$$
2. *(Uniform nondegeneracy)* The reference laws $\mu_n$ stay uniformly genuinely random (no tilt makes the one-step aggregate deterministic) and uniformly away from saturation and flat edges at $v$, with $W_n\to\infty$, $S_n\to\infty$, $W_n = o(n)$, and $S_n/W_n \to 0$.
3. *(Parabolic-cone and endpoint negligibility at the intrinsic scale)* For every $C,\varepsilon > 0$, writing $u = (x-vt)/W_n$,
   $$\sum_{(x,t)\in R_n(C)} \left[\mathbf{1}_{\{|u|\le C\}}\mathbb{P}(B_{n,x,t} > \varepsilon S_n) + \mathbb{P}\!\left(X_{n,x,t}^+ > \varepsilon S_n (1 + u^2)\right)\right] \longrightarrow 0.$$

**Conclusion.** With deterministic centering slopes $b_n, d_n$ and the intrinsic units $W_n, S_n$ (regularly varying of indices $2/3$ and $1/3$ for a fixed law), $K^n \xrightarrow{\mathrm{law}} \mathcal{L}$ in $C(\mathcal{D})$. *Proposed converse:* for rules whose local inputs are visible (paid directed vertices and first-passage exit minima), under uniform negligibility, convergence in $C(\mathcal{D})$ in units $(W_n, S_n)$ implies Hypothesis 3.

#### Instances and non-instances

- **Instances (conjectural):** All fixed i.i.d. models in the project (last-passage percolation, directed polymers, first-passage percolation, ballistic deposition, Poisson-forced Burgers with unbounded marks having $u^5\mathbb{P}(M^+>u)\to 0$); fixed laws with $\mathbb{E}[(\eta^+)^5]=\infty$ and $u^5\mathbb{P}(\eta^+>u)\to 0$ (such as $(u^5\log u)^{-1}$) in slowly varying units $S_n \asymp n^{1/3}(\log\log n)^{2/9}$, $W_n \asymp n^{2/3}(\log\log n)^{1/9}$; fixed-period periodic environments; inhomogeneous arrays with smooth $o(n^{-2/3})$ potentials, time-oscillating $O(n^{-2/3})$ potentials, or bounded random perturbations $\operatorname{Bernoulli}(p_n)$ at density $p_n = o(n^{-2/3})$.
- **Not instances:** Dimensions $d\ge 3$ or crossing stencils; long-range dependent environments; defect lines (slow bond); strips of length $\gg n^{1/3}$ (affine centering) or $\gg n^{2/3}$ (any centering); growing-period lanes ($q_n \ge n^{1/2}\log n$); sparse spikes with $n\mathbb{E}[\Delta_+^3] \gtrsim S_n$; saturated or random-walk-in-random-environment directions; Pareto($\alpha$) with $\alpha \le 5$ (Hambly and Martin, 2007, for $\alpha<2$; numerical/conditional evidence for $\alpha\le 5$ in `RESULTS.md` R23-R25).

#### Evidence

- **Continuum invariance principle from planar ordering, composition, and spatial independence:** *Proved* in `agents/astra-universality/results/universality.tex`, Theorem 1.1 (lines 85-170); Sections 5-6 independently checked at `45d78c5` (`checks/astra-universality-invariance-5-6.md`), remainder author-checked.
- **Averaged cubic-favorable coupling:** *Heuristic* for sufficiency; *proved* sharp at the boundary by the sparse-spike counterexample (`notes/counterexamples.md` Section 3) and consistent with the pressure shift $\Delta f \asymp B^3 p$ in `work/zongrui/General LPP update Dec 15 9am.tex`, Theorem `th:r5impulsepressure` (line 60287; unrefereed).
- **Slowly varying intrinsic units when $\mathbb{E}[(\eta^+)^5]=\infty$ and $u^5\mathbb{P}(\eta^+>u)\to 0$:** *Numerical* and *heuristic* (`work/numerics-busemann-brownian/kpz_threshold_numerics.md`, Results R23-R24, lines 28-34 and 135-148; elementary lemma refereed 2026-12-07). *I could not decide* whether slowly varying units give convergence to $\mathcal{L}$ for $\mathbb{P}(\eta>u)\sim (u^5\log u)^{-1}$: neither a proof nor a counterexample is known.
- **Parabolic-cone visibility sum:** *Proved* necessary for paid directed arrivals in the proof sketch of `agents/astra-universality/notes/micro/arrays.md` (lines 12-14) and motivated by the full-diamond outlier counterexample (`FAILED.md`, commit `ac82d64`, lines 5-10).

#### Boundary counterexamples

- Strip counterexample at $\ell = 2\lfloor n^{2/3}\omega_n/2\rfloor$ and $\ell = 2\lfloor n^{1/3}\omega_n/2\rfloor$: *proved* (`microscopic.tex`, pp. 2-3; `notes/counterexamples.md` Section 1).
- Smooth macroscopic potential $c n^{-2/3}\cos((x-vt)/(A n^{2/3}))$: *proved* (shifts the limit by a macroscopic external potential $c\int_s^t\cos(\pi(r))\,dr$).
- Growing-period periodic lanes $q_n = \lceil n^{1/2}\log n\rceil = o(n^{2/3})$: *proved* (`notes/counterexamples.md` Section 2).
- Sparse spikes $M_n = n^{1/4}$, $p_n = n^{-5/4}/\log n$: *proved* (`notes/counterexamples.md` Section 3).
- Slow-bond defect line: *proved* (Basu, Sidoravicius and Sly, 2014).
- Full-diamond outlier $6n\operatorname{Bernoulli}(n^{-2})$: *proved* (`FAILED.md`, commit `ac82d64`, lines 5-10).
- Invisible parallel edge on the converse side: *proved* (`microscopic.tex`, p. 3, lines 155-156).
- Saturated percolation cones, non-useful first passage, and Beta polymer at $m=0$: *proved* (`RESULTS.md` R26, refereed; `06gamma.inc` Proposition `missing`; van den Berg and Kesten, 1993).

#### What is missing and what project work it uses

- Uses `universality.tex`, `microscopic.tex`, `unified/kpz-unified-proof.tex`, and `General LPP update Dec 15 9am.tex`.
- Missing (four open problems): (1) replacing rule-specific local lemmas by axiomatic proofs; (2) deciding and proving slowly varying intrinsic-unit convergence when $\mathbb{E}[(\eta^+)^5]=\infty$ and $u^5\mathbb{P}(\eta^+>u)\to 0$; (3) proving that averaged cubic-favorable coupling controls the supremum over all endpoint pairs; (4) verifying local estimates on $q\times q$ periodic blocks without assuming positive association across block boundaries.

---

### Candidate 2 (Target fixed-unit Lindeberg-Feller theorem): Structured planar local-rule array with signed-shift and path-coupling homogeneity, truncated fifth-moment favorable condition, and parabolic-cone / endpoint test

**Overall status:** Open target theorem (path-coupling reduction, parabolic implication, and fixed-law converses proved or drafted; all-velocity fifth-moment regularity and arbitrary-sequence uniformity open).

#### Full statement

**Model class.** Any planar $1+1$-dimensional local growth model with independent site or region inputs $X_{n,z}\sim\mu_{n,z}$ from the structured planar max-plus, log-sum-exp, or undirected nearest-neighbor metric families (concretely: directed lattice paths with finite-range positively associated step vectors, undirected nearest-neighbor first-passage percolation on $\mathbb{Z}^2$, ballistic deposition with Poisson clocks, and marked Poisson-forced Burgers, or an axiomatic class with planar ordering, cut composition, local bypass, and positive association).

**Hypotheses.** Fix an interior reachable velocity $v$ and put $a = n^{1/3}$ and $u = (x-vt)/a^2$. Assume:
1. *(Asymptotic homogeneity via signed shifts and path coupling)* There exist a fixed period $q\ge 1$, a sequence of $q$-periodic spatially homogeneous reference laws $\mu_n$ on the same rule, intermediate site laws $\nu_{n,z}$, and optionally an additive deterministic shift $b_{n,t}(u)$ satisfying on every $|t|\le Cn$ (`notes/microscopic/000frontier.inc`, lines 13-26)
   $$\sup_{|t|\le Cn,\,|u|\le C}|b_{n,t}(u)| = o(a),\qquad \sum_{|t|\le Cn}\sup_{|u|\le C}|b_{n,t}(u)-b_{n,t}(0)| = O_C(a),$$
   $$\lim_{\delta\downarrow 0}\limsup_{n\to\infty}\frac{1}{a}\sum_{|t|\le Cn}\sup_{\substack{|u|,|w|\le C\\ |u-w|\le\delta}}|b_{n,t}(u)-b_{n,t}(w)| = 0,\qquad \sup_{\substack{-Cn\le l<k\le Cn\\ |u|\le C}}\left|\sum_{l<j\le k}(b_{n,j}(u)-c_n)\right| = o(a)$$
   for some bounded real sequence $c_n$, such that after subtracting $b_{n,t}(u)$ from $X_{n,(x,t)}$ (keeping the notation $\mu_{n,z}$ for the shifted laws), for every $C>0$,
   $$\sup_{\pi\subset R_n(C)}\sum_{z\in\pi} W_\infty(\mu_{n,z}, \nu_{n,z}) = o(a) \qquad \text{and} \qquad \sum_{z\in R_n(C)} d_{\mathrm{TV}}(\nu_{n,z}, \mu_{n,z\bmod q}) \longrightarrow 0,$$
   where the supremum runs over admissible paths in $R_n(C)$ (for first passage, simple paths of length at most $C_0 C n$).
2. *(Uniform nondegeneracy and bounded favorable fifth moment)* After subtracting a median $m_n$ of $\mu_n$, the reference laws $\mu_n$ remain tight, uniformly genuinely random (no tilt makes the one-step aggregate deterministic), and uniformly away from saturation and flat edges at $v$. Moreover,
   $$\sup_n \mathbb{E}\!\left[(\tilde X_n^+)^5\right] < \infty.$$
3. *(Two-part Lindeberg-Feller negligibility at height $a = n^{1/3}$)* For every $C,\varepsilon > 0$:
   - *(Favorable truncated fifth moment and parabolic visibility)*
     $$\mathbb{E}\!\left[(\tilde X_n^+)^5 \mathbf{1}_{\{\tilde X_n^+ > \varepsilon a\}}\right] \longrightarrow 0 \qquad \text{and} \qquad \sum_{(x,t)\in R_n(C)} \mathbb{P}\!\left(X_{n,x,t}^+ > \varepsilon a(1+u^2)\right) \longrightarrow 0$$
     (by `notes/counterexamples.md` Section 4, the second condition follows automatically from the first whenever $\mu_{n,z} = \mu_n$);
   - *(Adverse endpoint negligibility)*
     $$\sum_{(x,t)\in D_n(C)} \mathbb{P}\!\left(B_{n,x,t} > \varepsilon a\right) \longrightarrow 0.$$

**Conclusion.** There exist deterministic centering slopes $b_n, d_n \in \mathbb{R}$ and deterministic positive multipliers $A_n, H_n$ bounded above and away from zero (fixed constants $A, H > 0$ when $\mu_n$ converges in fifth Wasserstein and weak topology on its regular domain) such that with $W_n = A_n n^{2/3}$ and $S_n = H_n n^{1/3}$,
$$K^n \xrightarrow{\ \mathrm{law}\ } \mathcal{L} \qquad \text{in } C(\mathcal{D}).$$
*Converse:*
- For fixed i.i.d. directed arrival or departure rewards (max or log-sum-exp), locally uniform convergence to $\mathcal{L}$ in fixed $1:2:3$ units at one interior velocity implies $\mathbb{E}[(\eta^+)^5] < \infty$ (hence the favorable truncated fifth-moment condition) and $u^5\mathbb{P}(\eta^- > u)\to 0$ (hence the adverse endpoint sum), without assuming uniform negligibility.
- For undirected first-passage percolation (plane, closed strip, open strip), tightness of $K^n$ in $C(\mathcal{D})$ implies $\sum_{D_n(C)}\mathbb{P}(B_{n,z} > \varepsilon a)\to 0$ (for fixed i.i.d. laws: $u^{5/j}\mathbb{P}(\tau > u)\to 0$).
- For paid directed arrays with bounded $A_n, H_n$, locally uniform convergence implies the adverse endpoint sum and (under the signed-shift structure of `000frontier.inc`) the parabolic-cone visibility sum.

#### Instances and non-instances

- **Instances:** All i.i.d. directed last-passage and polymer models with $\mathbb{E}[(\eta^+)^5]<\infty$ and $u^5\mathbb{P}(\eta^->u)\to 0$ (paid) or $u^{5/2}\mathbb{P}(\eta^->u)\to 0$ (open) below saturation (Gaussian, uniform, log-concave, bounded atomic below $p_c^{\text{site}}$, perturbed exponential $\mathrm{Exp}(1)+\varepsilon_n V$ with fixed or vanishing $\varepsilon_n$, lognormal, Weibull, Pareto($\alpha$) for $\alpha > 5$, and negative tails with $\mathbb{E}[(\eta^-)^5]=\infty$); sub-scale Poisson-spike arrays $X + B_n\operatorname{Bernoulli}(\gamma/B_n^5)$ with $B_n = o(n^{1/3})$; all useful first-passage laws with $u^{5/j}\mathbb{P}(\tau>u)\to 0$ (including $\mathbb{E}\tau^{5/4}=\infty$ in the plane); ballistic deposition with $a_n \to a \in [0,1]$; Poisson-forced Burgers with arbitrary unbounded marks satisfying the favorable truncated fifth-moment condition; fixed-period periodic environments; inhomogeneous arrays obtained by smooth $o(n^{-2/3})$ potentials, time-oscillating $O(n^{-2/3})$ potentials (like $(-1)^t n^{-2/3}\cos u$), $O(1)$ perturbations on $o(n^{1/3})$ layers or horizontal rows, or total-variation perturbations with $\sum_{R_n(C)} d_{\mathrm{TV}} \to 0$.
- **Not instances:** Fixed laws with $\mathbb{E}[(\eta^+)^5]=\infty$ (such as $(u^5\log u)^{-1}$); homogeneous arrays with $\mathbb{E}[(\tilde X_n^+)^5]\to\infty$ even if every input is $o(n^{1/3})$ almost surely; spatially ubiquitous bounded random perturbations at density $p_n = o(n^{-2/3})$ (such as adding $\operatorname{Bernoulli}(n^{-2/3}/\log n)$ at every site, where $W_\infty = 1$ and $\sum d_{\mathrm{TV}}\to\infty$); strip, slow-bond, smooth $n^{-2/3}$-potential, growing-period lane, sparse-spike, and full-diamond detour counterexamples.

#### Evidence

- **Path-coupling reduction to $\mu_n$:** *Proved* (`notes/counterexamples.md` Section 5).
- **Signed cumulative shift cancellation:** *Proof sketch in preparation* by the author (`agents/astra-universality/notes/micro/arrays.md`, line 15; `000frontier.inc`, lines 13-26).
- **Truncated fifth moment implies parabolic-cone visibility for homogeneous rows:** *Proved* (`notes/counterexamples.md` Section 4).
- **Necessity of $\mathbb{E}[(\eta^+)^5]<\infty$ for fixed-unit convergence:** *Claimed proved* (unrefereed) for directed maxima in `work/zongrui/General LPP update Dec 15 9am.tex`, Theorems `thm:r4-logtail` (line 2507), `thm:r4-sparse` (line 4958), and `th:r4posfifth` (line 26207); in progress for log-sum-exp polymers in `agents/astra-universality/notes/microscopic/446necessity.inc`, Theorem `fifthneed` (line 4).
- **Stability under sub-scale spikes $B_n = o(n^{1/3})$ with bounded fifth moment:** *Claimed proved* (unrefereed) in `work/zongrui/General LPP update Dec 15 9am.tex`, Theorems `th:r5impulsefull`, `th:r5impulsegamma`, `th:r5impulselower` (lines 67893-68914).
- **Fixed-law sufficiency under $\mathbb{E}[(\eta^+)^5]<\infty$ and $u^5\mathbb{P}(\eta<-u)\to 0$:** *Claimed proved* (unrefereed) on an open full-measure set of velocities and for a dense $G_\delta$ of laws at all interior velocities (`General LPP update Dec 15 9am.tex`, Theorem `th:r5Hmain` line 89, Corollary `cor:r5lawgeneric` line 63058); uniformly on compact families under an integrable fifth-moment envelope (`unified/kpz-unified-proof.tex`, Corollary `tails:envelope`, line 46424).
- **Adverse endpoint necessity and sufficiency:** *Claimed proved* (unrefereed) in `KPZ-universality/fpp/sections/sec01.tex` (Theorem 1.1), `microscopic.tex` (p. 1 and Theorem `powerresult`), `tails.tex` (Theorem `row`, lines 174-193), and `unified/kpz-unified-proof.tex` (`axis:fieldnorms`, lines 46670-46690).

#### Boundary counterexamples

1. **Diverging favorable fifth moment $\mathbb{E}[(\tilde X_n^+)^5]\to\infty$ with every input $o(n^{1/3})$ almost surely (conditional on Zongrui's `th:r5impulselower` and `th:r5impulseseries`):** Start with a fixed bounded nonconstant background $X$ with no top atom, and add $M_n\to\infty$ widely separated independent bands $B_j\operatorname{Bernoulli}(1/B_j^5)$ ($1\le j\le M_n$) with $B_{M_n} = o(n^{1/3})$. Both the truncated fifth moment above $\varepsilon n^{1/3}$ and the parabolic-cone visibility sum vanish identically, yet $D_n^3 \gtrsim M_n \to \infty$ while curvature stays fixed, breaking fixed $n^{1/3}$ units.
2. **Failure of the truncated fifth-moment tail while $\sup_n\mathbb{E}[(\tilde X_n^+)^5]<\infty$ (conditional on Zongrui's `th:r5impulsefull`):** Take $X_n = X + n^{1/3}\operatorname{Bernoulli}(\gamma n^{-5/3})$ with fixed $\gamma > 0$. Uniform negligibility holds ($\max_z\mathbb{P}(X_{n,z}^+ > \varepsilon n^{1/3}) = \gamma n^{-5/3}\to 0$) and fifth moments are uniformly bounded, yet the truncated fifth moment equals $\gamma \not\to 0$. The limit at fixed macroscopic time is the directed landscape with Poisson point rewards, which has jump discontinuities (`th:r5impulsefull`, lines 67953-67959).
3. **Failure of $\mathbb{E}[(\eta^+)^5]<\infty$ at a fixed law while $u^5\mathbb{P}(\eta^+>u)\to 0$ (conditional on Zongrui's `thm:r4-logtail`):** $\mathbb{P}(\eta>u) = u^{-5}(\log(eu))^{-\gamma}$ ($0<\gamma\le 1$) breaks fixed-unit convergence at every interior velocity.
4. **All homogeneity, nondegeneracy, and adverse-tail boundary counterexamples from Candidate 1** (strip, slow-bond, smooth $n^{-2/3}$ potential, growing-period lane, sparse-spike, full-diamond outlier, top atom $p\ge p_c^{\text{site}}$, non-useful first passage, Beta polymer at $m=0$, adverse tail $u^{-5/j}$).

#### What is missing and what project work it uses

- Uses the path-coupling reduction (`notes/counterexamples.md` Section 5), the four-rule proof in `microscopic.tex`, `tails:envelope` and `tails:opensites` in `unified/kpz-unified-proof.tex`, and `th:r5Hmain`, `th:r5lawopen`, `th:r5impulsefull` in `General LPP update Dec 15 9am.tex`.
- Missing: (1) proving $0 < -f''(v) < \infty$ at *every* nonsaturated velocity under $\mathbb{E}[(\eta^+)^5]<\infty$ alone; (2) extending uniformity from compact families under a fixed envelope (`tails:envelope`) to arbitrary uniformly nondegenerate Lindeberg sequences (including sub-scale spikes $B_n\ll n^{1/3}$); (3) closing the negative-tail gap between $p > 4$ and $u^{5/2}\mathbb{P}(\eta^->u)\to 0$ in open directed scores; (4) extending Poisson Burgers to unbounded marks with $\mathbb{E}[(M^+)^5]<\infty$ and extending local lemmas to $q$-periodic and general structured planar rules.

---

### Candidate 3 (Closest full-array theorem to provable now): Four-rule compact fifth-moment envelope array with signed-shift and path-coupling inhomogeneity

**Overall status:** Close to provable by combining existing unrefereed project drafts (`microscopic.tex`, `unified/kpz-unified-proof.tex` `tails:envelope`, and `General LPP update Dec 15 9am.tex` `th:r5lawopen`).

#### Full statement

**Model class.** The four rule families of `microscopic.tex` Section 1 (lines 222-248): (1) directed steps $(0,1),(1,1)$ with max or log-sum-exp and vertex rewards (or positively associated step pairs); (2) undirected nearest-neighbor first-passage percolation on $\mathbb{Z}^2$ (plane, closed strip, open strip); (3) ballistic deposition clocks with lateral reward $a_n\in[0,1]$; (4) Poisson-forced Burgers with intensity $\lambda_n > 0$ and bounded positive marks $M_n\in(0,b]$.

**Hypotheses.** Fix an allowed interior velocity $v$ and put $a = n^{1/3}$, $u = (x-vt)/a^2$. Assume:
1. *(Signed-shift and path-coupling homogeneity)* Hypothesis 1 of Candidate 2 with period $q=1$ (a spatially homogeneous reference law $\mu_n$ in the same rule family).
2. *(Compact uniformly nondegenerate reference family with a common tail envelope)*
   - *Directed models:* for some fixed $B_0\ge 1$, the upper-truncated reference laws $\operatorname{Law}(\tilde\eta_n\wedge B_0)$ lie in a compact family $\mathcal{K}$ of nonconstant laws on $(-\infty, B_0]$ with a common left-tail bound $\mathbb{P}(\tilde\eta_n < -u) \le C u^{-p}$ ($p > 4$) and uniform nonsaturation at $v$ (for maxima); and $\mathbb{P}(\tilde\eta_n > u) \le H_{\mathrm{env}}(u)$ ($u\ge B_0$) where either (version 3a) $H_{\mathrm{env}}(u) = C u^{-q}$ with $q > q_*$ ($q_*\in(5,6)$ from `unified/kpz-unified-proof.tex`, line 35014; or $q=6$ using `microscopic.tex`), or (version 3b) $H_{\mathrm{env}}(u) = u^{-5} L(u)$ is the integrable slowly varying fifth-moment envelope constructed for $\mathcal{K}$ in Corollary `tails:envelope` (`unified/kpz-unified-proof.tex`, line 46424).
   - *First-passage percolation:* the reference cost laws $\mu_n$ lie in a weakly compact family of nonnegative laws with a uniform margin below the van den Berg-Kesten atom cutoffs ($1/2$ at $a=0$, $\vec p_c^{\text{bond}}$ at $a>0$).
   - *Deposition and Poisson Burgers:* $\lambda_n$ stays in a compact subinterval of $(0,\infty)$, $a_n\in[0,1]$, and for Burgers the mark laws lie in a compact family on $[0, b]$ with $\inf_n \mathbb{E}[M_n] > 0$.
3. *(Parabolic-cone and adverse endpoint negligibility)* For every $C,\varepsilon > 0$,
   $$\sum_{(x,t)\in R_n(C)}\left[\mathbf{1}_{\{|u|\le C\}}\mathbb{P}(B_{n,x,t} > \varepsilon a) + \mathbb{P}\!\left(X_{n,x,t}^+ > \varepsilon a(1+u^2)\right)\right] \longrightarrow 0.$$

**Conclusion.** With the tangent centering $(f_n(v) + c_n, f_n'(v))$ and deterministic units $(A_n, H_n)$ of $\mu_n$ (uniformly bounded above and away from zero, with $f_n''$ uniformly locally Hölder and bounded away from $0$), $K^n \xrightarrow{\mathrm{law}} \mathcal{L}$ in $C(\mathcal{D})$. For paid directed vertices and all three first-passage conventions, the adverse endpoint sum in Hypothesis 3 is also necessary for tightness in $C(\mathcal{D})$.

#### Instances and non-instances

- **Instances:** All four families of `microscopic.tex`; fixed Gaussian, uniform, log-concave, bounded atomic below $p_c^{\text{site}}$, and perturbed exponential laws; vanishing perturbations $\mathrm{Exp}(1)+\varepsilon_n V$ ($\varepsilon_n\to 0$); directed polymers with varying inverse temperature $\beta_n \in [\beta_{\min},\beta_{\max}]$; discrete and continuous laws with finite fifth moment and no higher moment (version 3b, via the explicit examples in `unified/kpz-unified-proof.tex`, lines 46637-46667); all useful first-passage laws satisfying $u^{5/j}\mathbb{P}(\tau>u)\to 0$; deposition with $a_n\to a$; bounded-mark Poisson Burgers; and inhomogeneous arrays obtained via equicontinuous signed cumulative shifts, path-sum $W_\infty = o(n^{1/3})$, and box total variation tending to $0$.
- **Not instances:** Laws with $\mathbb{E}[(\eta^+)^5]<\infty$ whose positive tail does not lie beneath the specific envelope $H_{\mathrm{env}}$ of `tails:envelope` (version 3b) or $O(u^{-q_*})$ (version 3a); sub-scale Poisson spikes $B_n\operatorname{Bernoulli}(\gamma/B_n^5)$ with $B_n\to\infty$ (they escape any fixed tail envelope); unbounded-mark Poisson Burgers; periodic or general axiomatic rules.

#### Evidence

- **Version 3b for directed models:** *Claimed proved* (unrefereed) in `unified/kpz-unified-proof.tex`, Corollary `tails:envelope` (lines 46424-46635), giving uniform field limits, uniform curvature, and uniform Brownian row couplings across all tilts up to the axes. Openness and sequential uniformity for convergent sequences $\mu_n\to\mu$ are claimed in `work/zongrui/General LPP update Dec 15 9am.tex`, Theorem `th:r5lawopen` (lines 63026-63055; unrefereed).
- **Version 3a for directed models:** *Claimed proved* (unrefereed) at fixed laws in `unified/kpz-unified-proof.tex`, Theorem `tails:opensites` (lines 35972-35998, $q_*\in(5,6)$) and `microscopic.tex` ($q=6$).
- **First passage, deposition, Poisson Burgers at fixed laws:** *Claimed proved* (unrefereed) in `microscopic.tex`, `results/deposition.tex` (Sections 29-30 checked at `45d78c5` in `checks/astra-universality-deposition-29-30.md`), and `unified/kpz-unified-proof.tex` (`gf:expfield`, `cb:closed`).
- **Path-coupling reduction:** *Proved* (`notes/counterexamples.md` Section 5).

#### Boundary counterexamples

- All homogeneity, nondegeneracy, and adverse-tail counterexamples from Candidates 1 and 2 apply.
- The common envelope $H_{\mathrm{env}}$ in version 3b is *not* necessary: laws with sparse spikes above $H_{\mathrm{env}}$ still converge (`General LPP update Dec 15 9am.tex`, Corollary `cor:r5lawgeneric` line 63058 and Theorem `th:r5impulseseries` line 68449; unrefereed).

#### What is missing and what project work it uses

- Uses `microscopic.tex`, `tails:envelope`, `th:r5lawopen`, `000frontier.inc` (signed-shift proof), and `notes/counterexamples.md` Section 5.
- Missing: (1) verifying uniformity of the local constants in `microscopic.tex` over compact law families for first passage, deposition ($a_n\in[0,1]$), and bounded-mark Poisson Burgers; (2) completing the proof of the signed cumulative shift reduction in `000frontier.inc` (`arrays.md` line 15); (3) independent refereeing of `microscopic.tex`, `tails:envelope`, and `th:r5lawopen`.

---

### Candidate 4 (Sharp fixed-law equivalence): Exact fifth-moment and endpoint-tail if-and-only-if theorem across all four rules

**Overall status:** Claimed proved (unrefereed) for directed last-passage maxima (`General LPP update Dec 15 9am.tex`, `th:r5Hmain`, `thm:r4-sparse`, `th:r4posfifth`), and for first passage, deposition, and bounded-mark Poisson Burgers (`microscopic.tex`, `unified/kpz-unified-proof.tex`); fifth-moment necessity for log-sum-exp is in progress (`notes/microscopic/446necessity.inc`).

#### Full statement

Fix a homogeneous model in one of the four families of `microscopic.tex` (or an inhomogeneous array coupled to it by path-sum $W_\infty = o(n^{1/3})$, box total variation tending to $0$, and equicontinuous signed cumulative shifts as in Candidate 3), and fix an allowed interior velocity $v$. Let $B$ be the adverse endpoint exit variable of Section 3.

1. *(Directed vertex last passage and directed polymers, paid arrival or departure, below saturation for maxima)* Locally uniform convergence of $K^n$ to $\mathcal{L}$ in fixed $1:2:3$ units with affine centering holds at $v$ **if and only if**:
   - $\mathbb{E}[(\eta^+)^5] < \infty$,
   - $u^5\mathbb{P}(\eta < -u) \to 0$ as $u\to\infty$, and
   - $0 < -f''(v) < \infty$ (equivalently, tightness of the centered stationary contrast $k^{-1/2}(B_v(0,(k,-k)) - k f'(v))$).
   Whenever the first two conditions hold:
   - the third condition holds on an open set of full Lebesgue measure in the nonsaturated interior;
   - it holds at *every* nonsaturated interior velocity if $\mathbb{P}(\eta>u) = O(u^{-q_*})$ for the absolute constant $q_*\in(5,6)$ (in particular for $O(u^{-6})$);
   - for $5 < r \le 6$ with $\mathbb{P}(\eta>u) = O(u^{-r})$, the exceptional velocity set has Hausdorff dimension at most $1/(r-4)$;
   - it holds at *every* interior velocity for a dense $G_\delta$ of laws satisfying the first two conditions.
2. *(Undirected nearest-neighbor first-passage percolation with useful finite nonnegative costs)* At every direction, locally uniform convergence of $K^n$ to $\mathcal{L}$ in fixed $1:2:3$ units holds **if and only if** $u^5\mathbb{P}(B>u)\to 0$ (that is, $u^{5/j}\mathbb{P}(\tau>u)\to 0$). Without any moment assumption, convergence holds on finite lists of endpoints and locally in measure.
3. *(Ballistic deposition and bounded-positive-mark Poisson Burgers)* Locally uniform convergence holds unconditionally for every $|v|<1$ (deposition) and every $v\in\mathbb{R}$ (Poisson Burgers).

#### Instances and non-instances

- **Instances:** Every fixed i.i.d. model in the project (general-weight last-passage percolation and polymers with finite positive fifth moment at a.e. velocity and every velocity above $q_*$, Gaussian, uniform, log-concave, Bernoulli below saturation, fixed-$\varepsilon$ perturbed exponential, useful first passage with any tail, ballistic deposition, bounded-mark Poisson Burgers), plus path-coupled and signed-shift inhomogeneous perturbations of a fixed law.
- **Not instances:** Genuine $n$-dependent reference laws $\mu_n$ (such as $\mathrm{Exp}(1)+\varepsilon_n V$ with $\varepsilon_n\to 0$, or varying temperature $\beta_n\to\beta$); unbounded-mark Poisson Burgers; general axiomatic local rules.

#### Evidence

- **Part 1 (maxima):** *Claimed proved* (unrefereed) in `work/zongrui/General LPP update Dec 15 9am.tex`, Theorem `th:r5Hmain` (line 89), Theorem `th:r5main` (line 132), Theorem `thm:r4-sparse` (line 4958), Theorem `th:r4posfifth` (line 26207), and Corollary `cor:r5lawgeneric` (line 63058).
- **Part 1 (log-sum-exp polymers):** *Claimed proved* (unrefereed) for $5 < r \le 6$ in `unified/kpz-unified-proof.tex` (`tails:opensites`, lines 35972-35998) and `microscopic.tex` (Corollary `poweriff`, `445powerequiv.inc`). Necessity of $\mathbb{E}[(\eta^+)^5]<\infty$ for log-sum-exp is in progress in `agents/astra-universality/notes/microscopic/446necessity.inc`. Sufficiency under $\mathbb{E}[(\eta^+)^5]<\infty$ alone (at a.e. velocity) for log-sum-exp is not yet written.
- **Parts 2 and 3:** *Claimed proved* (unrefereed) in `microscopic.tex` (pp. 4-5, lines 161-197) and `unified/kpz-unified-proof.tex` (`gf:expfield`, `cb:closed`).

#### Boundary counterexamples

- Every condition in Parts 1 and 2 is sharp except possibly $0 < -f''(v) < \infty$:
  - $\mathbb{P}(\eta>u) = u^{-5}(\log(eu))^{-\gamma}$ ($0<\gamma\le 1$) breaks fixed-unit convergence (`General LPP update Dec 15 9am.tex`, `thm:r4-logtail`; unrefereed).
  - $\mathbb{P}(\eta<-u) = c u^{-5}$ breaks paid-endpoint tightness (`microscopic.tex`, p. 1).
  - $\mathbb{P}(\tau>u) = c u^{-5/j}$ breaks first-passage local uniform tightness (`KPZ-universality/fpp/sections/sec01.tex`, Theorem 1.1(iv); `microscopic.tex`, p. 5).
  - Top atom $p\ge p_c^{\text{site}}$ on the percolation cone breaks directed last passage (`RESULTS.md` R26, refereed).
  - Non-useful costs break first passage in flat or zero directions (van den Berg and Kesten, 1993).
  - *Status of $0<-f''(v)<\infty$:* No counterexample is known where $\mathbb{E}[(\eta^+)^5]<\infty$, $u^5\mathbb{P}(\eta<-u)\to 0$, and $v$ is nonsaturated yet $0<-f''(v)<\infty$ fails. *I could not decide* whether this third condition is redundant.

#### What is missing and what project work it uses

- Uses `microscopic.tex`, `General LPP update Dec 15 9am.tex` (`th:r5Hmain`, `th:r4posfifth`), and `unified/kpz-unified-proof.tex` (`tails:opensites`).
- Missing: (1) finishing the fifth-moment necessity proof for log-sum-exp (`446necessity.inc`) and porting Zongrui's `th:r5Hmain` from maxima to log-sum-exp; (2) deciding whether $0<-f''(v)<\infty$ holds at every nonsaturated velocity under $\mathbb{E}[(\eta^+)^5]<\infty$; (3) independent refereeing.

---

### Candidate 5 (Most conservative): The author's current $O(u^{-6})$ four-rule theorem plus the fixed-background translation-and-jump array criterion

**Overall status:** Homogeneous four-rule part drafted in full in `agents/astra-universality/results/microscopic.tex` (author's check completed through Section 50 in `results/microscopic-check.md`, no independent check yet); translation-and-jump array extension stated in `notes/microscopic/000frontier.inc` (commit `ac82d64`, proof in preparation).

#### Full statement

**Part A (Homogeneous four-rule theorem, `microscopic.tex`, p. 4, lines 161-180).** Take any of the four homogeneous local rules:
1. Directed steps $(0,1),(1,1)$, max or log-sum-exp, paying each arrival, i.i.d. nonconstant real $\eta$ with $\mathbb{P}(\eta>u) = O(u^{-6})$, $0<v<1$ (excluding the percolation cone `(badcone)` including its boundary for maxima), $B = \eta^-$;
2. Undirected nearest-neighbor first-passage percolation on $\mathbb{Z}^2$, i.i.d. finite nonnegative useful costs $\tau$, any direction, $B = \min_{1\le i\le j}\tau_i$ ($j=4,3,1$);
3. Ballistic deposition, independent rate-$1$ Poisson clocks, gain $1$ staying and $a\in[0,1]$ jumping, $|v|<1$, $B=0$;
4. Poisson-forced Burgers, homogeneous intensity $\lambda > 0$, i.i.d. bounded positive marks, any $v\in\mathbb{R}$, $B=0$.

Then $K^n \xrightarrow{\mathrm{law}} \mathcal{L}$ in $C(\mathcal{D})$ with deterministic $b=f(v)$, $d=f'(v)$, $A,H>0$ (and $f''$ locally Hölder and strictly negative) **if and only if** $u^5\mathbb{P}(B>u)\to 0$.

**Part B (Fixed-background array criterion, `notes/microscopic/000frontier.inc`, lines 6-35).** For directed arrival scores (max or log-sum-exp), take independent site inputs
$$X_{n,x,j} \stackrel{\mathrm{law}}{=} \xi + b_{n,j}(u) + J_{n,j}$$
with independent summands, where $\xi$ is a fixed nonconstant law with $\mathbb{P}(\xi>y) = O(y^{-6})$ (outside the percolation cone for maxima), $b_{n,j}(u)$ is a deterministic shift satisfying the equicontinuity and $O(a)$ spatial-variation bounds in Candidate 2 Hypothesis 1, and $J_{n,j}$ has arbitrary law supported on $\{0\}\cup\{|y|\ge a\}$ ($a = n^{1/3}$). Then $K^n \xrightarrow{\mathrm{law}} \mathcal{L}$ in $C(\mathcal{D})$ in fixed KPZ units after affine centering with bounded slopes **if and only if** both the signed cumulative shift condition and the parabolic-cone visibility sum vanish for all $C,\varepsilon > 0$.

#### Instances and non-instances

- **Instances:** Fixed i.i.d. directed last-passage and polymer models with $\mathbb{P}(\eta>u) = O(u^{-6})$ (Gaussian, uniform, log-concave, bounded atomic, fixed-$\varepsilon$ perturbed exponential, Pareto($\alpha$) for $\alpha \ge 6$, lognormal, Weibull, with any negative tail $u^5\mathbb{P}(\eta^->u)\to 0$); all useful first-passage laws; ballistic deposition; bounded-positive-mark Poisson Burgers; and (in Part B) deterministic time-space translations and macro-scale jumps $\ge n^{1/3}$ added to a fixed $O(u^{-6})$ directed law. (Note: `microscopic.tex` Section `sec:finite`, `431finite.inc`, also covers positively associated directed edge pairs with exponential tails and finite-box nonsaturation test `(finitecheck)`.)
- **Not instances:** Positive power tails with $5 < \alpha < 6$ (except conditionally via `poweriff` with an extra pressure test); laws with finite fifth moment and no higher power moment; genuinely varying bulk laws $\mu_n$ (such as $\mathrm{Exp}(1)+\varepsilon_n V$ with $\varepsilon_n\to 0$, varying temperature $\beta_n\to\beta$, or varying jump laws below height $n^{1/3}$); site-dependent non-translational law changes (even within $W_\infty = o(n^{-2/3})$); unbounded-mark Poisson Burgers; periodic or general axiomatic rules.

#### Evidence

- Part A is written in full in `agents/astra-universality/results/microscopic.tex` with author's review completed through Section 50 (`results/microscopic-check.md`; no independent verification yet).
- Part B is currently a statement with proof outline (`notes/micro/arrays.md`, commit `ac82d64`).

#### Boundary counterexamples

- The adverse test $u^5\mathbb{P}(B>u)\to 0$ (Part A) and the signed-shift plus parabolic-cone tests (Part B) are sharp within their stated model classes.
- The favorable bound $O(u^{-6})$ is *not* sharp (beaten by $q_*\in(5,6)$ in `unified/kpz-unified-proof.tex` `tails:opensites` and by $\mathbb{E}[(\eta^+)^5]<\infty$ a.e. in `General LPP update Dec 15 9am.tex` `th:r5Hmain`).
- The gap condition $\operatorname{supp}(J_{n,j})\subset\{0\}\cup\{|y|\ge a\}$ in Part B is essential for the parabolic-cone visibility sum to suffice: removing it allows sub-scale spikes $B_n\ll n^{1/3}$ to pass the tail sum while destroying fixed $n^{1/3}$ scaling (Candidate 2 counterexample 1) or spatial homogeneity (sparse-spike counterexample in `notes/counterexamples.md` Section 3).

#### What is missing and what project work it uses

- Missing: finishing the author's review of `microscopic.tex`, writing out and checking the proof of Part B (`000frontier.inc`), and independent fresh-context refereeing of the entire proof chain.

---

## 5. Summary comparison across the six Lindeberg-Feller features

| Lindeberg-Feller feature | Candidate 1 (Intrinsic array) | Candidate 2 (Fixed-unit Lindeberg-Feller) | Candidate 3 (Compact-envelope array) | Candidate 4 (Sharp fixed-law iff) | Candidate 5 (Current $O(u^{-6})$ + `000frontier`) |
|---|---|---|---|---|---|
| 1. Hypotheses only on inputs | Yes (except intrinsic scale) | Yes | Yes (compact family + envelope) | Almost (extra $f''(v)\neq 0$ in $(5,q_*]$) | Yes |
| 2. Triangular array in $(z,n)$ | Full: $\mu_n$ + averaged cubic coupling + periodic | Full: $\mu_n$ + signed shifts + path-$W_\infty$ + box-TV + periodic | Yes: compact $\mu_n$ + signed shifts + path-$W_\infty$ + box-TV | Fixed $\mu$ (+ path/shift corollary) | Fixed $\xi$ + shifts $b_{n,j}(u)$ + jumps $\ge n^{1/3}$ |
| 3. Tail / negligibility test at scale $n^{1/3}$ | Full-cone parabolic visibility sum at $S_n$ | Truncated 5th moment (favorable) + parabolic cone + exit tail (adverse) | Common envelope $H_{\mathrm{env}}$ + parabolic cone + exit tail | $\mathbb{E}[(\eta^+)^5]<\infty$ + $u^5\mathbb{P}(B>u)\to 0$ | $O(u^{-6})$ bulk + parabolic cone / exit tail |
| 4. Feller-type converse | Conjectural | Proved (drafts) for fixed paid/FPP and array adverse/far-cone | Proved (drafts) for adverse test | Exact iff (modulo $f''(v)$) | Exact iff within fixed-$O(u^{-6})$ class |
| 5. Structural model class | Axiomatic planar local rules | Structured planar rules | Four rule families | Four rule families | Four rule families (Part B: directed only) |
| 6. Directed landscape limit | Yes (intrinsic units $W_n,S_n$) | Yes (fixed $1:2:3$ units) | Yes (fixed $1:2:3$ units) | Yes (fixed $1:2:3$ units) | Yes (fixed $1:2:3$ units) |
| Current proof status | Major open problems | Sharp open target | Close to provable from drafts | Drafted for LPP max; LSE in progress | Part A drafted; Part B in progress |

---

## 6. Recommendation

**Adopt Candidate 2 as the guiding Lindeberg-Feller theorem of the project, and reach it in two concrete stages: first finish and verify Candidate 3 (incorporating Candidate 4's fifth-moment converse), then attack the remaining open gaps toward Candidate 2.**

Why this path is best:

1. **Candidate 2 is the true KPZ analogue of the Lindeberg-Feller theorem.**
   - It resolves both of the author's obstructions cleanly: the strip and spatial-inhomogeneity obstructions via equicontinuous signed cumulative shifts plus path-coupling proximity to a homogeneous (or fixed-period periodic) reference array $\mu_n$, and the full-diamond detour obstruction (`ac82d64`) automatically via the truncated fifth-moment Lindeberg condition (plus the parabolic-cone visibility sum for site-dependent laws).
   - It also resolves the sub-scale spike obstruction that `000frontier.inc` hides behind the artificial gap $\operatorname{supp}(J_{n,j})\subset\{0\}\cup\{|y|\ge a\}$. In fixed $1:2:3$ units, the favorable bulk condition must be a truncated fifth-moment condition, not merely a tail probability sum, just as the classical Lindeberg central limit theorem requires a truncated second moment rather than a tail sum.
   - It preserves the exact asymmetry between favorable bulk inputs (fifth moment) and adverse endpoint inputs ($u^5\mathbb{P}(B>u)\to 0$), so both directed last-passage/polymer models and undirected first-passage percolation are direct instances.
2. **Candidate 1 is premature as a proving target.**
   - Allowing slowly varying units when $\mathbb{E}[(\eta^+)^5]=\infty$ and $u^5\mathbb{P}(\eta^+>u)\to 0$ is genuinely undecided. Proving an axiomatic theorem without concrete local geometry is also much harder than unifying the four concrete families.
3. **Candidate 5 is too narrow for the flagship statement, while Candidate 3 paired with Candidate 4's converse is achievable soon.**
   - Candidate 5 keeps an artificial $O(u^{-6})$ favorable tail and freezes the bulk law $\xi$ in `000frontier.inc`, excluding even vanishing perturbations $\mathrm{Exp}(1)+\varepsilon_n V$.
   - Candidate 3 combines three pieces already present in the project drafts (`microscopic.tex`, `tails:envelope` / `th:r5lawopen`, and the elementary path-coupling and signed-shift reductions) into a genuine non-identically distributed array theorem across all four model families, covering i.i.d. laws, vanishing perturbations, varying temperatures, and finite-fifth-moment laws without higher moments. Pairing it with the fifth-moment converse (`446necessity.inc`, `th:r4posfifth`) gives a clean, checkable paper while isolating the four remaining open steps to Candidate 2: all-velocity curvature under $\mathbb{E}[(\eta^+)^5]<\infty$, arbitrary Lindeberg sequences without a fixed envelope, unbounded-mark Poisson Burgers, and axiomatic planar rules.
