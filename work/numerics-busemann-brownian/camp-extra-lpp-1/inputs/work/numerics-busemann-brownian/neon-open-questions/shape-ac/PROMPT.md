# Task: second-order regularity of the shape function, condition (AC) or one point of two-sided quadratic contact

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/shape-ac/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, then `../h1-testbed/REPORT.md`, `../power-variance/REPORT.md`, `../all-n-variance/REPORT.md`, `../perturbed-exp/REPORT.md`, `../testbeds-refereed/REPORT.md` and `../h2-testbed/REPORT.md`, and the referee reports on each, listed in `checks/README.md`. Treat their findings as binding.
2. Write only inside `shape-ac/`, plus `../sources/` and `../sources.md`, and the files named in "Before you start". Put compiled programs and raw output larger than 5 MB under `shape-ac/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "settle", "upgrade", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line. State every reliance on `arXiv:2611.33433v1`, which is a version 1 preprint that no referee has checked.
5. Compute on `suna` only, at most 8 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and `shape-ac/` under 5 GB.
6. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Before you start

Referees run on three of your reports. When each of these appears, apply its repairs as a new round in that report's corrections file, fix every major issue by proof as `../fixes/PROMPT.md` requires, add one readiness line to `../fixes/REPORT.md`, then return here. Do not edit a report while its referee runs.

1. `checks/2026-12-07-results-3-4-5-delta-check.md`: already applied as Round 2; nothing to do unless the supervisor writes.
2. `checks/2026-12-07-open-questions-delta-check.md`, on `../REPORT.md`.
3. `checks/2026-12-07-h2-testbed-part-2-referee.md`, referee L2, on `../h2-testbed/REPORT.md`.
4. `checks/2026-12-07-h1-testbed-part-1-referee.md`, referee M1, and later `checks/2026-12-07-h1-testbed-part-2-referee.md`, referee M2, on `../h1-testbed/REPORT.md`.

## Where things stand

Your result 19, `../h1-testbed/REPORT.md`, Theorem 1, unrefereed, claims that condition (AC), $\nu_{\mathrm{ac}}((0,1))>0$ for the curvature measure $\nu=-df'_+$ of the restricted shape $f$, gives at every point of a set $\mathcal D_{\mathrm{AC}}$ of positive Lebesgue measure: exit-height tails at the scale $k^{3/4}$, exponential tails of $I_0$, $|\operatorname{Cov}(I_0,I_k)|\le Ck^{-1/4+o(1)}$ and $\operatorname{Var}S_n\le Cn^{7/4+o(1)}$, without `arXiv:2611.33433v1`. The last bound is (U1) of `R19` with $\beta$ near $1/4$; with `R19`, Theorem 3, it would give a power-law lower bound on the Busemann variance for every large $n$, the target that `R19`, `R28` and `R29` reduce to an upper input. So (AC), or the weaker property each step of that chain actually uses, is now the single missing input for that target. Only nonemptiness of the directions of curvature is known, from `arXiv:2611.33433v1`, Theorem 2.1, a preprint. Qualitative strict concavity and $C^1$ are proved for broad first-passage laws by the work `AGENTS.md` names; polynomial shape moduli are main targets of `AGENTS.md`. The Cantor-staircase and fat-Cantor concave functions of `RULED-OUT.md` and `R19`, Theorem 4(3), are the controls: any argument must fail on them unless it uses structure they lack.

## The question

For one nondegenerate bounded law, or one primary testbed of `AGENTS.md`, prove one of the following, in this order of preference:

1. (AC).
2. Existence of one direction $t_*$ at which $f$ has a second-order Taylor expansion with $f''(t_*)<0$, if that is all the chain above needs; first determine, with proof, the weakest pointwise property of the shape that `../h1-testbed/REPORT.md`, Theorem 1(1) to 1(3), and `R19`, Theorem 3, use, and state it as a hypothesis.
3. A quantitative replacement: a direction $t_*$ and an exponent $p<\infty$ with two-sided contact $c|h|^p\le f(t_*)+f'(t_*)h-f(t_*+h)\le C|h|^{p'}$ for small $|h|$, with $p'$ in the range where the chain above still gives a power law, and the exponents it then gives.

Routes to examine, each to be checked, not trusted. First, read `arXiv:2611.33433v1`, Theorem 2.1 and its proof, and state with locators exactly what it proves about the set of directions of curvature; say whether its method gives positive Lebesgue measure, or second-order contact at some point, and where it stops. Second, use structure specific to last-passage percolation that the Cantor controls lack: the variational characterization of the shape through cocycles and the stationary models, the monotonicity in the direction of the Busemann functions and their means, the relation between $\nabla g$ and the law of $B(0,e_1)$, the asymptotics of Martin at the axes, and the diagonal symmetry. Third, for Testbed 1A or 1B at small $\varepsilon$, a comparison with $\mathrm{Exp}(1)$, whose shape has $f''<0$ everywhere, at every scale; result 18 proves the shift is of order $\varepsilon^2$, which controls second differences only at scales above order $\varepsilon$, so say what would be needed below that scale. If every route fails, the deliverable is the exact failing step of each, proved, with its scope, for example a concave function with every property of the shape that the route uses and with $\nu_{\mathrm{ac}}=0$, and the nearest statement that remains open.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which law and direction, with which label, and what it gives through `../h1-testbed/REPORT.md`, Theorem 1, and `R19`, Theorem 3. Then each theorem with its proof, each step labeled and sourced; a section "Where a referee should push"; and what remains open.
