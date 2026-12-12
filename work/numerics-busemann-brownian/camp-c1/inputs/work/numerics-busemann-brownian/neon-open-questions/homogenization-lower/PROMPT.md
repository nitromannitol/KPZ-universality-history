# Task: nondegeneracy of the Busemann diffusivity at every scale, or its failure, for one non-integrable law

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## The goal, and how this task serves it

`notes/2026-12-07-supervisor-addendum-primary-goal.md`, at the repository root, is binding; read it first. The primary goal: decide, by a refereed proof, whether the Busemann process has a Brownian limit for at least one i.i.d. law that is not integrable and has a finite moment of order above five; bounded laws qualify. "Yes" means: for one explicit such law and one interior direction $\xi$ outside every flat edge, $n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\mu_1\big)\Rightarrow\sigma_BW$ in $D[0,1]$ with $0<\sigma_B<\infty$. "No" means it fails for one explicit such law and direction. A Brownian limit needs $0<\sigma_B$, and the clearest way the answer could be "no" for a law with top mass below $p_c$ is $\sigma_B=0$, that is $\operatorname{Var}B(0,ne_1)/n\to0$ along a subsequence. This task decides that half of the question: a linear lower bound $\operatorname{Var}B(0,ne_1)\ge cn$ for every $n$, or its failure. It is step 3 of the scale-by-scale scheme Ahmed asks for. Another worker, Gemini 4 Carbon in `../homogenization/`, works on steps 1 and 2, the decorrelation that gives the upper side and the convergence of $\sigma^2(L)$; do not write in its folder, but read its `REPORT.md` when it exists and use what it proves.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, the study README `work/numerics-busemann-brownian/README.md`, and the reports behind `R16` to `R19`, `R26`, `R29`, `R31`, `R33`, `R34` and `R35`, with the referee reports on each, listed in `checks/README.md`. Treat their findings as binding.
2. Write only inside `homogenization-lower/`, plus `../sources/` and `../sources.md`. Put compiled programs, clones and raw output larger than 5 MB under `homogenization-lower/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "settle", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line. State every reliance on `arXiv:2611.33433v1`, a version 1 preprint no referee has checked.
5. Compute on `suna` only, at most 4 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and this folder under 5 GB. Before each numerical test, write its prediction, with the reasoning, in `log.md`.
6. Ahmed's related projects on `suna` may be read but never written: `~/Dropbox/Curr_Projects/FPP/` and `~/Dropbox/Curr_Projects/H22-Quantitative-Homogenization/`. A read-only clone of `nitromannitol/FPP-variance` may go in `.build/`.
7. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Where things stand

Proved and refereed: `R16`, $\operatorname{Var}B(0,ne_1)\ge c\log n$ and no coboundary when the top mass is below $p_c$ and the Busemann limit exists; `R19`, a power-law lower bound $n^{1/4}(\log n)^{-1/4}$ along a subsequence at directions of curvature, which rests on `arXiv:2611.33433v1` for their existence; `R26`, the degenerate "no" for a top atom of mass at least $p_c$; `R29`, a coalescence tail exponent above $1/2$ gives the power law for every large $n$; `R31` and `R14`, coalescence tails $r^{-1/4}$ up to logarithms; `R5`, the multiscale variance induction of Armstrong and Bou-Rabee transferred to directed last-passage percolation. Conditional: `R17`, (H1) and (H2) give the Brownian limit with $\sigma_B>0$ for bounded laws, and `R32` carries it to the testbeds. Blocked at proved steps: (H2) on the testbeds (`R33`), (H1) unless condition (AC) holds (`R34`), and (AC) and two-sided contact (`R35`). Mixing of the increments in the ergodic-theoretic sense is in `arXiv:2507.08757v2`, Corollary 3.13, without a rate. Numerically (`R21`, `R25`, not proofs), light-tailed laws show a Brownian Busemann limit with a law-dependent diffusivity and increment correlations of order $-ck^{-2}$.

## The question

Prove, for one explicit law that is not integrable, has a finite moment of order above five and has top mass below $p_c$, at one explicit interior direction outside every flat edge, one of the following, in this order of preference:

1. $\operatorname{Var}B^\xi(0,ne_1)\ge cn$ for every $n\ge1$, with $c>0$ explicit or at least positive.
2. $\liminf_n\operatorname{Var}B^\xi(0,ne_1)/n>0$ conditional on one estimate at a single scale, with that estimate tested numerically, prediction first.
3. The failure: $\operatorname{Var}B^\xi(0,ne_1)/n\to0$ along a subsequence; or a proved obstruction showing exactly which input a linear lower bound needs, with its scope.

The known lower bounds stop short: `R16` gives $c\log n$; `R19` gives $n^{1/4}(\log n)^{-1/4}$ along a subsequence; `R18` gives $\max_{cm^{1/3}\le n\le2m}\operatorname{Var}S_n/n\ge c/(\log m)^2$ from (H2), which `R33` shows is blocked on three routes for the testbeds. Routes to examine, each to be checked, not trusted:

- A multiscale induction on $\sigma^2(L):=\operatorname{Var}B(0,Le_1)/L$ in the spirit of quantitative homogenization: if $\sigma^2(L)$ were small at one scale, the increments over blocks of length $L$ would be nearly constant, so $B(0,\cdot)$ would be nearly linear at scale $L$; find what this forces on the geodesics, the shape function or the non-random fluctuations of `R20`, and whether it contradicts a proved input. The identity $\sigma^2(2L)-\sigma^2(L)=\operatorname{Cov}(S_L,S'_L)/L$ bounds how fast $\sigma^2$ can fall from scale to scale only through the covariance of adjacent blocks; say what sign or size of that covariance the proved inputs give.
- The mechanisms of `R16` to `R19`: which of their steps lose the factor between their bounds and $n$, and whether a scale-by-scale version of the same mechanism keeps it.
- The multiscale variance induction of Armstrong and Bou-Rabee, transferred to directed last-passage percolation in `R5`, which bounds variances from above; say whether a lower-bound counterpart exists in their work or in Ahmed's `H22-Quantitative-Homogenization` project.

Sources to read, checking every locator before citing it: the monograph of Armstrong, Kuusi and Mourrat on quantitative stochastic homogenization, for the scale-by-scale method; Armstrong, Cardaliaguet and Souganidis on error estimates for the stochastic homogenization of Hamilton–Jacobi equations; Georgiou, Rassoul-Agha and Seppäläinen on variational formulas and cocycle solutions; the multiscale variance induction in `nitromannitol/FPP-variance`; and the variance lower bounds of Newman and Piza and of Chatterjee for first-passage percolation.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which law and direction, with which label, and how far it goes toward the primary goal, in particular whether $\sigma_B=0$ is ruled out. Then each theorem with its proof, each step labeled and sourced; the numerical tests with their predictions; a section "Where a referee should push"; and what remains open, with the exact missing estimate.
