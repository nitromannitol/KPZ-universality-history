# Candid Mathematical Triage & Pause Handoff (2026-11-19)

This note records our candid assessment of Round 1 (`R1`–`R15` and `RO-6`–`RO-16`) against `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman`, together with exact pre-referee audit items and concrete options for resuming.

---

## 1. Bottom-Line Triage Against the Flagship Targets

None of `R1`–`R15` solves any of the main **fixed-law, bulk-direction** open problems on $\mathbb Z^2$:

- **Unconditional bulk variance power saving** $\operatorname{Var} L(0,(n,n)) \le C n^{1-\varepsilon}$ for $\omega_v \sim \mathcal N(0,1)$ or fixed-$\varepsilon$ $\omega_v^\varepsilon = \mathrm{Exp}(1) + \varepsilon V_v$ remains **open**.
- **Fixed-direction polynomial curvature / regularity** (`(Curv)`, $C^{1,1}$, Hölder $C^{1,\alpha}$ with $\alpha>0$, or lower concavity $|h|^p$ with $p<\infty$) at a fixed interior direction remains **open**.
- **Fixed-direction diagonal lower bounds & wandering** ($\operatorname{Var} L(0,(n,n)) \ge c n^\delta$ for $\delta>0$, sublinear diagonal wandering $O(n^\xi)$ for $\xi<1$, and bulk coalescence exponent $>1/2$) remain **open**.

Several Round 1 statements (`R6`, `R10`, `R12(i)`, `R14(iii)` part 1, `R15(iii)` part 1) achieve power-saving exponents only for **scale-dependent vanishing perturbations** $\varepsilon_n = n^{-\alpha} \to 0$, where curvature is imported from the integrable $\mathrm{Exp}(1)$ limit rather than generated in a fixed non-integrable model. Likewise, `R7`, `R11`, `R12(ii)`, `R14(iii)` part 2, and `R15(iii)` part 2 work in **near-axis / mesoscopic regimes** ($t_n = n^{-\eta} \to 0$ or small fixed $t$) where curvature comes from the $2\sigma\sqrt{t}$ Brownian-percolation boundary asymptotic.

---

## 2. What Is Genuinely New Beyond `FPP-variance` and `ahlberg-hoffman`

1. **Single-logarithm fixed-direction $C^1$ modulus (`R9`, `CLAIMED` — [differentiability-modulus.md](../work/track-2-shape-moduli/differentiability-modulus.md)):**
   - Upgrades the FPP iterated-logarithm differentiability modulus $|h|(\log\log(1/|h|))^{-c}$ (`FPP` Results 33 and 45) to a **single logarithm** $|h|(\log(1/|h|))^{-\gamma_0}$ ($\gamma_0 \ge 2^{-2100}$) at every fixed interior direction $(1,\tau)$ for both $\mathcal N(0,1)$ and fixed-$\varepsilon$ $\mathrm{Exp}(1)+\varepsilon V_0$ LPP.
   - *Mechanism:* Replacing vertical grid attachments by slope-$T$ directed connectors stopped at $w_{j_*} \ge s^{1/3}$ eliminates all $\alpha^{-C}$ blowup in the grid size ($J_0 = 240$ absolute) and attachment scale, turning the degenerate FPP gain $a^p$ ($p>1$) into a linear gain $A_b(T)-A_b(\tau) > c_0 A_b(\tau)$.
   - *Ceiling:* Still logarithmic rather than $C^{1,\alpha}$; Section 7 (`RO-11`) proves corner-exclusion cannot reach $|h|^{1+\alpha}$.

2. **Shape-free $4605\,(h+1)^3$ strip coalescence window (`R13`, `CLAIMED` — [strip-coalescence-lpp.md](../work/track-3-coalescence/strip-coalescence-lpp.md)):**
   - Lowers `FPP` Result 76's shape-free strip-crossing meeting window from $5 e^{2\cdot 10^7}(h+1)^8$ to **$4605\,(h+1)^3$** in $\mathcal N(0,1)$ LPP (and $O((h+1)^3)$ in Perturbed Exponential LPP) via directed layer causality, buffer conditioning, median comparison, Harris decoupling, and an off-path Cameron–Martin shift, matching an $\Omega(h^3)$ barrier for off-path shifts (`RO-14`).
   - *Ceiling:* Finite-strip theorem; lifting to unrestricted $\mathbb Z^2$ requires transverse confinement and hence shape curvature.

3. **Fixed-law non-KMT mesoscopic variance power saving & wandering (`R7` + `R11`, `CLAIMED` — [finite-scale-curvature-variance.md](../work/track-1a-curvature/finite-scale-curvature-variance.md), [wandering-and-lower-bounds.md](../work/track-2-shape-moduli/wandering-and-lower-bounds.md)), plus $O(\varepsilon^2)$ MGF shape sandwich (`R6`):**
   - For **fixed-law** $\mathcal N(0,1)$ or $\mathrm{Exp}(1)+\varepsilon V_v$ LPP to $(n,\lfloor n^{1-\eta}\rfloor)$, Bodineau–Martin KMT coupling breaks down for $\eta \le 4/7$. Feeding $g(1,t) = \mu_1(1+t)+2\sigma\sqrt{t}+O(t\,\mathrm{polylog}(1/t))$ into a finite-scale defect-tolerant version of lattice `CurvatureVariance` (`R5`, where $\kappa = \Lambda/\lambda = O(1)$ even as $\lambda \asymp n^{3\eta/2}$) yields unconditional $\operatorname{Var} L(0,(n,\lfloor n^{1-\eta}\rfloor)) \le C n^{1-\varepsilon_2}$ across $1/2 < \eta \le 4/7$ (`R7`), while `R11` gives unconditional sub-rectangular wandering and polynomial variance lower bounds beating $n^\eta$ across all $\eta \in (0,1)$.
   - Separately, `R6` proves $0 \le g_\varepsilon - (g_0 + \varepsilon\mu_V|\cdot|_1) \le \Lambda_{\widetilde V}(\varepsilon)|\cdot|_1 = O(\varepsilon^2)|\cdot|_1$ via exponential MGF tail comparison, giving vanishing-perturbation variance power savings for $\varepsilon_n = n^{-\alpha}$ down to $\alpha > 1/4$ and Tracy–Widom fluctuations down to $\alpha > 1/3$.

4. **Unconditional $\mathbb Z^2$ $L^2$ endpoint-shift reduction (`R2`, `REFEREED` — [gaussian-lpp-reduction.md](../work/track-1b-gaussian-ou/gaussian-lpp-reduction.md)) and sharp obstructions (`RO-6`, `RO-7`, `RO-10`):**
   - Proves $\|L(z,z+\mathbf n) - L(0,\mathbf n)\|_2 \le C_2|z|_1(\log(n+2))^{11/2}$ unconditionally on $\mathbb Z^2$ in $\mathcal N(0,1)$ LPP without `BSS23` or `(Curv)`, via an index-shifted Brownian LPP / GUE sandwich controlling axis-sticking exponentially.
   - Combined with `RO-6` (planar degree-4 funnel-corridor DAG $G_{n,a}$ refuting abstract planar DAG OU decay), `RO-7` (wide cylinder $\mathbb C_{2^n}$), and `RO-10` (exact unit Dobrushin sensitivity and $\|\mathcal P_0^m\|_{L^2_0\to L^2_0}=1$ of Burke's queuing map), this isolates what any genuine fixed-law bulk proof must use.

---

## 3. Pre-Referee Audit Notes & Cross-Track Dependencies (Saved for Resume)

- **Track 1B (`R1`–`R4`, `RO-6`–`RO-7`):** Fully **`REFEREED`** ([track-1b-round1-check.md](../checks/track-1b-round1-check.md) and [track-1b-delta-check.md](../checks/track-1b-delta-check.md)).
- **Track 1A (`R5`–`R8`, `RO-8`–`RO-10`) — `CLAIMED` (unrefereed):**
  - *Specific pre-referee catch to include in `checks/track-1a-round1-check.md`:* In Step 4 of Theorem 1 ([finite-scale-curvature-variance.md](../work/track-1a-curvature/finite-scale-curvature-variance.md), lines 195–205), the concatenated length is $M s \le N_{\max}^{3/2}$. In the abstract statement of Theorem 1, `(FC2)` is currently assumed only for $\ell \in [s_0, N_{\max}]$ rather than $\ell \in [s_0, N_{\max}^{3/2}]$, and line 200 bounds $\mathbb E[F] - M\widehat\mu(s,y_0)$ by `(FC2)` without writing the model-mismatch term $|\mu(Ms,My_0) - M\widehat\mu(s,y_0)| \le Ms\delta_0$. Both fix cleanly: `Lemma 1.1(2)` holds for all $\ell \ge 1$ in every application, and dividing $Ms\delta_0$ by $M$ leaves $s\delta_0 \le \frac{1}{1000}c_* Q_s \ll \frac{1}{4}c_1 Q_s$ by `(FC24)`.
  - Also audit `FC10` truncation of unbounded subgaussian $V_v$ (`Step 3` of Theorem 2) and `Step 2` box-tiling MGF optimization in Theorem 3 (`FC12`).
- **Track 2 (`R9`–`R12`, `RO-11`–`RO-13`) — `CLAIMED` (unrefereed):**
  - Audit the linear-gain constants in [differentiability-modulus.md](../work/track-2-shape-moduli/differentiability-modulus.md) (`DM12`–`DM22`), hypothesis matching in [concavity-modulus.md](../work/track-2-shape-moduli/concavity-modulus.md), and KMT/variance lower-bound constants in [wandering-and-lower-bounds.md](../work/track-2-shape-moduli/wandering-and-lower-bounds.md).
  - *Cross-track upgrade once `R6` is refereed:* Plugging `R6`'s quadratic shape bound $0 \le g_\varepsilon - g_0 \le C\varepsilon^2|\cdot|_1$ into `R10` (`CM4`) and `R12(i)` (`WL5`) upgrades $\alpha/2 \to \alpha$ and $\varepsilon^{1/4} \to \varepsilon^{1/2}$ immediately.
- **Track 3 (`R13`–`R15`, `RO-14`–`RO-16`) — `CLAIMED` (unrefereed):**
  - Audit buffer-independence and Cameron–Martin constants in [strip-coalescence-lpp.md](../work/track-3-coalescence/strip-coalescence-lpp.md) (`4605\,(h+1)^3`), transversal/shift steps in [unrestricted-coalescence-lpp.md](../work/track-3-coalescence/unrestricted-coalescence-lpp.md), and variance identities in [profile-increments-lpp.md](../work/track-3-coalescence/profile-increments-lpp.md).

---

## 4. Candidate Directions When Resuming

1. **Deep Attack on One Flagship Bulk Problem (High Risk / High Reward):**
   - **Gaussian LPP bulk $\operatorname{Var} L(0,(n,n)) \le C n^{1-\varepsilon}$ via `R2` + $\mathbb Z^2$ unit-square commutation:** By `R2` (`REFEREED`), bulk polynomial variance saving in $\mathcal N(0,1)$ LPP reduces unconditionally to a short-time OU overlap bound $I_{L_n}(s) \le C n^\gamma s^{-\theta}$ with $\gamma + (1-\gamma)\theta < 1$. By `RO-6` (`REFEREED`), any proof **must** use the local commuting unit-square face `[Right, Up] = [Up, Right]` of $\mathbb Z^2$ (absent in waist-degree-4 funnel DAGs $G_{n,a}$), e.g., via local $2\times 2$ tropical/Gaussian conditional resampling or discrete harmonic corner identities along geodesic pairs.
   - **Fixed-direction curvature / polynomial Busemann or competition-interface separation on $\mathbb Z^2$:** Must bypass unit Dobrushin sensitivity of Burke's map (`RO-10`) and corner-exclusion saturation (`RO-11`).
2. **Referee & Lock In Existing Best Round 1 Theorems First:**
   - Run fresh-context independent referees (`checks/track-{1a,2,3}-round1-check.md`) on `R5`–`R15` (or selectively on `R9`, `R13`, `R5`–`R7`, `R11`) so every retained claim in `RESULTS.md` is `REFEREED`.
3. **Stepping-Stone Near-Axis Barrier (`FC35`):**
   - Prove the linear overshoot asymptotic $|g(1,t) - 2\sqrt{t} - c_1 t| \le C t^{1+\beta_0}$ ($\beta_0>0$, conjecturally $c_1 = \zeta(1/2)/\sqrt{\pi}$, $\beta_0 = 1/2$) in $\mathcal N(0,1)$ LPP to push unconditional variance power savings across the $\eta = 1/2$ barrier (`R7` / `Proposition 4(1)`).
