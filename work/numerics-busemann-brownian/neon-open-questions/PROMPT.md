# Task: can KPZ universality fail for an i.i.d. planar LPP law with more than five moments and no atom at the top of its support?

Repository: `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/LPP`. Your folder (current directory): `work/numerics-busemann-brownian/neon-open-questions/`.

## Rules (binding)

1. First read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root. Then read `../README.md`, `../kpz_threshold_numerics.md`, `../busemann_light_tails.md` and `../codex-universality/REPORT.md` in full, and the two referee reports `checks/2026-12-05-numerics-pc-construction-referee.md` and `checks/2026-12-05-numerics-pc-construction-delta-check.md`.
2. Write only inside this folder. Do not edit anything else, including the registry files and every file in the parent folder. If you need existing code, copy it here first. No git commits and no other git operations that change state.
3. Label every statement as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
   - A claimed failure of universality must state its exact hypotheses and scope.
   - A refutation needs a proof or an explicit counterexample.
4. Never reprove a standard fact.
   - Cite it with a locator (theorem, section or equation, and the arXiv version) that you checked by opening the source. Save the sources you open under `sources/` in this folder and list each with its arXiv version in `sources.md`.
   - If you have not checked a reference, write "not checked" instead of citing it.
   - Before writing any proof, ask whether it is a known theorem in disguise. If it is, cite it and keep only what is new.
   - Never invent names for arguments or objects that the literature does not name.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute only on this Mac, using at most 8 cores in total.
   - Do not ssh to `suna` or `work-comp`.
   - Never kill, renice or signal a process you did not start. Two long-running Python 3.8 jobs of the user (`sweep.py`) are on this machine.
   - Keep each run under 6 hours of wall clock, and time a short run before any long one.
   - Keep the total disk use of this folder under 10 GB.
7. Python: `python3` is Anaconda with numpy 1.18, scipy and matplotlib; `/usr/bin/python3` has numpy 2.0. The C code compiles with `cc -O3 -march=native`.
8. Keep a dated running log in `log.md`. Before each run, write the prediction you are testing and what outcome would refute it. The final deliverable is `REPORT.md`. Update it as you go, so that a partial answer exists at every stage; your usage quota may run out at any time.

## Setting

Planar directed LPP on $\mathbb Z^2$ with i.i.d. weights $w$, law $F$, tail $\bar F(s)=\mathbb P(w>s)$. The statements under test, in the diagonal direction or another fixed direction:

- **(U1)** $(T_n-gn)/(cn^{1/3})$ converges in law to Tracy-Widom GUE for some $c>0$, where $T_n$ is the point-to-point passage time.
- **(U2)** The horizontal Busemann increments have a Brownian limit with diffusivity $0<\sigma_B<\infty$, so $\operatorname{Var}B((0,0),(n,0))\sim\sigma_B^2n$.
- **(U3)** The transversal fluctuation exponent is $2/3$.

## What is known here

Read the files in rule 1 for details. In short:

- **Refereed (Section B of `../codex-universality/REPORT.md`).** If the top of the support carries an atom of mass $p\ge p_c$, with $p_c\approx0.7055$ the oriented site percolation threshold, then (U1) fails on the diagonal with shape centering, with all moments finite. For $p>p_c$ the diagonal lies in a flat edge, the Busemann variance stays bounded, and geodesics can wander a linear distance. At $p=p_c$ an explicit law has bounded Busemann variance, so $\sigma_B=0$, in a direction that lies on no flat edge. That part is conditional on Theorem 2.10(b) of arXiv:1404.7786v4, a revision of 27 Nov 2026 that has not been refereed.
- **Numerical, light tails.** $\sigma_B^2/\operatorname{Var}I_0$ ranges from about $0.5$ to $2.3$ over 17 laws. Log-concave densities give correlations $C(k)\approx-ck^{-2}$, and log-convex densities give positive correlations. Bernoulli($0.7$), just below $p_c$, gives $\sigma_B^2/\operatorname{Var}I_0\approx0.011$.
- **Numerical, heavy tails.** The dividing line for heavy tails is $s^5\bar F(s)\to0$. For laws with more than five moments no failure of (U1) to (U3) has been seen out to $n=32768$ point to point and $L=65536$ on the ring.
- **Proved (elementary).** $\Pi_n=n^{4/3}\mathbb E(w-c_n)_+\to0$ if and only if $s^5\bar F(s)\to0$, for $c_n=m+\kappa n^{1/3}$.

## Questions

**Q1 (main).** Is there an i.i.d. law with no atom at the top of its support, for instance a law with a density, and a moment of order above five, for which (U1), (U2) or (U3) fails in some direction? Find one with its exact scope, or prove as much as you can toward ruling it out.

- Can $\sigma_B=0$ for such a law? In Section B, $\sigma_B=0$ came from writing the Busemann function as a coboundary $B(0,x)=x\cdot(1,1)+\psi_x-\psi_0$ with $\psi\in L^2$. Decide whether a coboundary representation of this kind, or any other route to $\sigma_B=0$, can occur without an atom at the top. Look for known theorems that give a linear lower bound on $\operatorname{Var}B((0,0),(n,0))$, or positivity of the Busemann diffusivity, for general laws. State exactly what they need.
- Laws close to the critical atom. Spread the atom of the Section B law into a density on $[1-\varepsilon,1]$, or take other laws whose mass near the top of the support is at least $p_c$. What happens to $\sigma_B$, to the limit shape near the diagonal, and to the one-point law as $\varepsilon\to0$? Is there a mechanism that keeps $\sigma_B$ at zero, or makes it vanish in the limit only?
- Other mechanisms with all moments finite: multimodal laws, laws that are neither log-concave nor log-convex, and lattice laws without an atom at the top of the support. Say which are known exceptions, with references, and which are open.

**Q2 (secondary).** The conditional statement in Section 5 of `../kpz_threshold_numerics.md` needs a two-leg lower bound. For $N\asymp n^{5/3}$ middle-third sites $v$ with $|i-j|\le n^{2/3}$, a path to $v-e_1$ and a path from $v+e_1$ to $(n,n)$ should together reach their shape centering minus $Kn^{1/3}$ with probability at least a fixed $p_0>0$. Prove this for the exact $s^{-5}$ tail, or reduce it to a clearly stated open problem with references. Say which known results on lower deviations of passage times at scale $n^{1/3}$ it would need for laws outside the integrable class.

## Deliverable: `REPORT.md`

- **Verdict first, in one paragraph.** For laws with more than five moments and no atom at the top of the support, is there a real failure of (U1), (U2) or (U3)?
  - If yes: the exact law class, the statement that fails, the evidence label and the scope.
  - If no: the strongest evidence, and exactly what remains open.
- **One section for each of Q1 and Q2**, with heuristic derivations, proofs where you have them, falsification tests whose predictions were recorded in `log.md` before the run, results with error bars, and literature with checked locators.
- PNG figures, and the scripts that regenerate every figure and table.

Work until you have a decisive answer or have exhausted what proof and this machine allow in reasonable time.
