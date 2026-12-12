# Instructions for AI Agents Working in `LPP`

Read `README.md`, `RESULTS.md`, `RULED-OUT.md`, and `writing-style.md` before starting any mathematical work.

## Goal and Baseline to Beat

We study planar directed last-passage percolation (LPP) on $\mathbb Z^2$ **outside the integrable class**, focusing on two primary testbeds:
- **Perturbed Exponential LPP:** $\omega_v^\varepsilon := \omega_v^0 + \varepsilon V_v$, where $\omega_v^0 \sim \mathrm{Exp}(1)$ are i.i.d. rate-one exponentials and $V_v$ are independent bounded or standard normal perturbations with $\varepsilon > 0$ fixed.
- **Gaussian LPP:** $\omega_v \sim \mathcal N(0,1)$ i.i.d. on $\mathbb Z^2$.

Every target in this repository must go **strictly beyond** what Scott Armstrong and Ahmed Bou-Rabee have already proved for planar FPP in `nitromannitol/FPP-variance` and `nitromannitol/ahlberg-hoffman`:
- Qualitative $C^1$ differentiability, qualitative strict convexity/concavity, and the five A1 Ahlberg–Hoffman geodesic/coalescence/midpoint theorems are **already proved** for broad i.i.d. FPP laws. Do not target qualitative versions of those statements.
- Conditional `(Curv) => Var <= C n^{1-eps}` on $\mathbb Z^d$ is **already proved** (and Lean-formalized) in `CurvatureVariance`. Only **unconditional** quantitative curvature, **unconditional** variance power savings $\operatorname{Var} L(0,nx) \le C n^{1-\varepsilon}$, **polynomial** shape moduli ($|h|^p$ lower concavity or $C^{1,\alpha}$ upper differentiability), **sublinear power wandering** $O(n^\xi)$ ($\xi<1$), **power-law diagonal variance lower bounds** $\operatorname{Var} L(0,(n,n)) \ge c n^\delta$, or **coalescence exponents $> 1/2$** count as main targets. A short verification that `CurvatureVariance` transfers to directed LPP counts as an auxiliary lemma, not a main result.

## Rules

1. **Write only in your assigned folder.** Authors write in `work/<track>/`. Independent referees write only their assigned report in `checks/`. Shared registry files (`README.md`, `RESULTS.md`, `RULED-OUT.md`, `PROGRESS.md`) are updated only by the coordinator.
2. **Label every statement and step** as `proved`, `conditional` (say on what), `heuristic`, or `numerical`. Numerics are sanity checks and falsification tools, never proofs.
3. **Follow `writing-style.md`.** Track every constant and exponent, state full quantifiers, use standard terminology only, and separate simultaneous almost-sure statements from fixed-direction statements.
4. **Refutations and obstructions require proof.** If an approach fails, prove an explicit counterexample or exact inequality showing why it fails, state the exact scope of the obstruction, and state what nearby statement remains open so it can be recorded in `RULED-OUT.md`.
5. **Independent refereeing.** A result becomes `REFEREED` only after an agent in a fresh context (with no access to the author's reasoning trace) attempts to break every step and accepts it. Authors never mark their own work refereed.
6. **Check `RULED-OUT.md` and `FPP` controls.** Before proposing a functional inequality or perturbation step, test it against known controls (e.g., Cantor-staircase convex functions, fat-Cantor bounded-$f''$ convex functions, straight-line sums, corridor graphs, Gaussian block-maxima).
