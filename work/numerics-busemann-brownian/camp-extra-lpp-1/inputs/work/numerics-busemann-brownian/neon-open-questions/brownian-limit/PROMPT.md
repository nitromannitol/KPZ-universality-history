# Task: prove a Brownian limit for the Busemann process in one non-integrable setting, by a new idea

Repository: `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/LPP`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/brownian-limit/`. Your earlier work in `neon-open-questions/` is finished and committed; read it, but do not edit any file outside `brownian-limit/` except `neon-open-questions/sources/` and `neon-open-questions/sources.md`, which you may extend. Below, relative paths are relative to `brownian-limit/`, so these two are `../sources/` and `../sources.md`.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root again. Then read `../REPORT.md` (your earlier report), `../../README.md`, `../../busemann_light_tails.md`, Section B of `../../codex-universality/REPORT.md`, and the comment at the top of `../../busemann_ring.c`.
2. Write only inside `brownian-limit/`, plus `../sources/` and `../sources.md`. Put compiled programs and any raw output larger than 5 MB under `brownian-limit/.build/`, which git ignores. No git commits and no other git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed. A referee in a fresh context will afterwards try to break every step, so write each step so that it can be checked line by line, with every constant and quantifier explicit.
4. Never reprove a standard fact.
   - Cite it with a locator (theorem, section or equation, and the arXiv version) that you checked by opening the source. Save new sources under `../sources/` and add them to `../sources.md`.
   - If you have not checked a reference, write "not checked" instead of citing it.
   - Before writing any proof, ask whether it is a known theorem in disguise. If it is, cite it and keep only what is new.
   - Never invent names for arguments or objects that the literature does not name.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute only on this Mac, using at most 8 cores in total.
   - Do not ssh to `suna` or `work-comp`.
   - Never kill, renice or signal a process you did not start. Two long-running Python 3.8 jobs of the user (`sweep.py`) are on this machine.
   - Keep each run under 6 hours of wall clock, and time a short run before any long one.
   - Keep the total disk use of `neon-open-questions/` under 10 GB.
7. Python: `python3` is Anaconda with numpy 1.18, scipy and matplotlib; `/usr/bin/python3` has numpy 2.0. The C code compiles with `cc -O3 -march=native`.
8. Keep a dated running log in `log.md`. Record every idea you try, and when one fails, record the exact step where it fails and why before moving on. Before each run, write the prediction you are testing and what outcome would refute it. The deliverable is `REPORT.md`; update it as you go, so that a partial answer exists at every stage. Your usage quota may run out at any time.

## Setting

Planar directed last-passage percolation on $\mathbb Z^2$ with up-right paths and i.i.d. vertex weights of law $F$. Fix an interior direction $\xi$ of the shape function $g$ at which the Busemann function $B^\xi$ exists, and write $I_j:=B^\xi((j,0),(j+1,0))$ for its horizontal increments along the row $\{z_2=0\}$.

**Target theorem.** For one law $F$ that is not integrable and one such direction $\xi$:
$$
\Big(n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\,\mathbb E I_0\big)\Big)_{t\in[0,1]}\ \Longrightarrow\ \sigma_B W\quad\text{in }D[0,1],\qquad 0<\sigma_B<\infty,
$$
with $W$ a standard Brownian motion. Convergence of finite-dimensional distributions is the minimum; functional convergence is preferred.

**What counts.**

- Both parts are required: the limit theorem and $\sigma_B>0$. A central limit theorem whose limiting variance might be zero is not the target.
- The law must not be integrable. Excluded: exponential and geometric laws; every affine image $a+bX$ of one of them, since all up-right paths between two fixed vertices visit the same number of vertices, so a shift changes passage times by a deterministic amount; and the exactly solvable variants of the model, such as Brownian and Poisson last-passage percolation, the Bernoulli models with their special path rules, and the solvable positive-temperature polymers. Weights must be i.i.d. vertex weights with ordinary up-right paths.
- The direction must be interior and must not lie in a flat edge of $g$. On a flat edge the Busemann variance stays bounded, by the refereed Section B of `../../codex-universality/REPORT.md`.
- A perturbative setting counts. For example, a statement for $\mathrm{Exp}(1)+\varepsilon V$ with $V$ bounded and independent, valid for every fixed $\varepsilon\in(0,\varepsilon_0)$ with some proved $\varepsilon_0>0$, counts even if $\varepsilon_0$ is not explicit.
- Hypotheses that are themselves open, for instance KPZ exponents, coalescence rates or curvature bounds for general laws, make the result conditional. That is acceptable only as a fallback and must be labeled as such.

**New idea.** The proof must rest on an idea that is not already in the literature for this problem.

- Before writing any proof, state the idea in one paragraph at the top of `REPORT.md`, and say why the existing approaches do not already give the target theorem.
- Check that the idea is not a known method in disguise. If it is a known method, cite it with a checked locator and say exactly what is new in this application.
- Check that the target theorem itself has not already been proved for your chosen law. If it has, choose another law or another idea.

## What is known here

Read the files in rule 1 for details. In short:

- **Refereed.** A top atom of mass at least $p_c\approx0.7055$ breaks KPZ behavior. At $p=p_c$ an explicit law has bounded Busemann variance, so $\sigma_B=0$, in a direction outside every flat edge. That part is conditional on Theorem 2.10(b) of arXiv:1404.7786v4.
- **Your earlier report, unrefereed.**
  - Theorem 1.1: if the top of the support carries mass below $p_c$, then $\operatorname{Var}B(0,ne_1)\ge c\log n$ and no coboundary representation exists.
  - Proposition 1.2: bounded Busemann variance is equivalent to an $L^2$ coboundary.
  - Section 1.2: no checked theorem gives $\operatorname{Var}B(0,ne_1)\ge cn$, or $\sigma_B>0$, for any i.i.d. law outside the exponential and geometric cases. The stationary horizon convergence theorem of arXiv:2310.09284v4 assumes the Brownian limit with positive diffusivity rather than proving it.
- **Numerical.**
  - In Exp(1) the increments $I_j$ are i.i.d.
  - For the other light-tailed laws tested, $\sigma_B^2/\operatorname{Var}I_0$ ranges from about $0.5$ to $2.3$, and the correlations decay like $C(k)\approx-ck^{-2}$ for log-concave densities.
  - Spreading a top atom over width $\varepsilon$ gives $\sigma_B^2\approx0.23\,\varepsilon^2$.

A proof of the target theorem would therefore be new. Treat it as a hard open problem: expect several ideas to fail, and log each failure precisely.

## Facts that may help

These are offered for orientation only; you need not use any of them, and you must verify each before relying on it.

- **Reformulation, heuristic until you check it.** The comment at the top of `../../busemann_ring.c` writes the row-to-row LPP recursion that the ring simulations iterate. In that recursion the horizontal increments on a row are the stationary state of a single-server queue map with i.i.d. service times. The existence of ergodic fixed points of the ·/GI/1 queue is studied in the queueing literature; Mairesse and Prabhakar is a lead I have not checked.
- **Proved, elementary.** $I_j$ is measurable with respect to $\mathcal F_j:=\sigma(\omega_z:z_1\ge j,\,z_2\ge0)$, a decreasing filtration. By the cocycle identity $B(0,ne_1)=B(0,(n,n))-B((n,0),(n,n))$, and since $B((n,0),(n,n))$ is $\mathcal F_n$-measurable, $S_n:=B(0,ne_1)-n\mathbb E I_0$ satisfies $\|S_n-\mathbb E[S_n\mid\mathcal F_n]\|_2\le\|B(0,(n,n))-\mathbb E B(0,(n,n))\|_2$. Whenever $\operatorname{Var}B(0,(n,n))=o(n)$, which is the KPZ prediction and should hold in Exp(1) by the cube-root variance results for the stationary model, a reference I have not checked, almost all of $S_n$ is therefore measurable with respect to the far columns, and a martingale approximation along this filtration must account for the vertical increments on column $n$.
- **Heuristic.** Moving the row down one step is a Markov dynamics on increment configurations driven by i.i.d. weights, and the Busemann increments along a down-right path are a stationary state of such a dynamics. The target theorem is then a spatial central limit theorem for a non-product stationary measure.

## Fallbacks, in order of preference

Do not stop at the first fallback; keep working on the full target until your ideas are exhausted. If the full target is out of reach, deliver the strongest of:

1. The target theorem, proved.
2. The limit theorem with $\sigma_B\ge0$, or with $\sigma_B>0$ conditional on one explicitly stated estimate, together with a numerical test of that estimate whose prediction was logged first.
3. A linear lower bound $\operatorname{Var}B(0,ne_1)\ge cn$ for one non-integrable law.
4. A proved obstruction showing exactly where your idea fails, with its exact scope and the nearby statement that remains open, in the form `RULED-OUT.md` uses.

## Deliverable: `REPORT.md`

- **Verdict first, in one paragraph:** exactly what is proved, for which law and direction, under which hypotheses, and with which label.
- **The idea,** in one paragraph, with the novelty check and checked locators.
- **The theorem and its proof,** each step labeled, with the source of every cited fact.
- **Where a referee should push:** the steps you are least sure of, and why.
- **Numerical checks** of any intermediate claim, with predictions recorded in `log.md` before the run, error bars, and the scripts that produce every figure and table.
- **What remains open.**
