# Task: a Brownian limit of the Busemann process, or its failure, for one non-integrable law, by quantitative scale-by-scale homogenization

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/homogenization/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## The goal, and how this task serves it

`notes/2026-12-07-supervisor-addendum-primary-goal.md`, at the repository root, is binding; read it first. The primary goal: decide, by a refereed proof, whether the Busemann process has a Brownian limit for at least one i.i.d. law that is not integrable and has a finite moment of order above five; bounded laws qualify. "Yes" means: for one explicit such law and one interior direction $\xi$ outside every flat edge, $n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\mu_1\big)\Rightarrow\sigma_BW$ in $D[0,1]$ with $0<\sigma_B<\infty$. "No" means it fails for one explicit such law and direction. This task attacks the question by the method Ahmed asks for, quantitative scale-by-scale homogenization. A second worker, Claude Opus 5.5 in `../homogenization-lower/`, works on step 3, the lower bound $\sigma^2(L)\ge c$, which also decides whether the answer could be "no" through $\sigma_B=0$; do not write in its folder, but you may read its `REPORT.md`.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, the study README `work/numerics-busemann-brownian/README.md`, and the reports behind `R16` to `R19`, `R26`, `R29`, `R31`, `R33`, `R34` and `R35`, with the referee reports on each, listed in `checks/README.md`. Treat their findings as binding.
2. Write only inside `homogenization/`, plus `../sources/` and `../sources.md`, and the files named in "Before you start". Put compiled programs, clones and raw output larger than 5 MB under `homogenization/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "settle", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line. State every reliance on `arXiv:2611.33433v1`, a version 1 preprint no referee has checked.
5. Compute on `suna` only, at most 6 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and this folder under 5 GB. Before each numerical test, write its prediction, with the reasoning, in `log.md`.
6. Ahmed's related projects on `suna` may be read but never written: `~/Dropbox/Curr_Projects/FPP/` and `~/Dropbox/Curr_Projects/H22-Quantitative-Homogenization/`. A read-only clone of `nitromannitol/FPP-variance` may go in `.build/`.
7. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Before you start

1. Read the handoff at the end of `../coalescence-alpha/log.md`, which you wrote for the previous task. Use what it proves; do not continue that task.
2. If not yet done, apply the six minor repairs of `checks/2026-12-07-track-3-unrestricted-final-check.md` to `work/track-3-coalescence/unrestricted-coalescence-lpp.md`, and the six minor repairs of `checks/2026-12-07-track-2-wandering-final-check.md` to `work/track-2-shape-moduli/wandering-and-lower-bounds.md`, each as Round 3 of the corrections file in its track folder, with one readiness line in `../fixes-tracks/REPORT.md`. Then work only on this task, unless the supervisor writes.

## Where things stand

Proved and refereed: `R16`, $\operatorname{Var}B(0,ne_1)\ge c\log n$ and no coboundary when the top mass is below $p_c$ and the Busemann limit exists; `R19`, a power-law lower bound $n^{1/4}(\log n)^{-1/4}$ along a subsequence at directions of curvature, which rests on `arXiv:2611.33433v1` for their existence; `R26`, the degenerate "no" for a top atom of mass at least $p_c$; `R29`, a coalescence tail exponent above $1/2$ gives the power law for every large $n$; `R31` and `R14`, coalescence tails $r^{-1/4}$ up to logarithms; `R5`, the multiscale variance induction of Armstrong and Bou-Rabee transferred to directed last-passage percolation. Conditional: `R17`, (H1) and (H2) give the Brownian limit with $\sigma_B>0$ for bounded laws, and `R32` carries it to the testbeds. Blocked at proved steps: (H2) on the testbeds (`R33`), (H1) unless condition (AC) holds (`R34`), and (AC) and two-sided contact (`R35`). Mixing of the increments in the ergodic-theoretic sense is in `arXiv:2507.08757v2`, Corollary 3.13, without a rate. Numerically (`R21`, `R25`, not proofs), light-tailed laws show a Brownian Busemann limit with a law-dependent diffusivity and increment correlations of order $-ck^{-2}$.

## The question

Follow the scheme of the addendum, each step to be checked, not trusted. Heuristic: the Busemann function is the corrector of the homogenization problem for the last-passage recursion, and the Brownian limit is a statement about the large-scale fluctuations of that corrector.

1. Scale-$L$ quantities: a coarse-grained diffusivity, such as $\sigma^2(L):=\operatorname{Var}B(0,Le_1)/L$ or a version built from the weights in a box of size $L\times L^{3/2}$, and a decorrelation quantity at scale $L$, such as the covariance of the Busemann increments over two adjacent blocks of length $L$, or the probability that the geodesics started from the two blocks interact before they coalesce. Choose them so that each is a local function of the weights up to an error you can bound.
2. One-step inequality: $\operatorname{Var}S_{2L}=2\operatorname{Var}S_L+2\operatorname{Cov}(S_L,S'_L)$, so $\sigma^2(2L)-\sigma^2(L)=\operatorname{Cov}(S_L,S'_L)/L$. A bound $|\operatorname{Cov}(S_L,S'_L)|\le CL^{1-\delta}$ from localization at scale $L$ would give an algebraic rate for $\sigma^2(L)$, near independence of distant blocks, the central limit theorem by Bernstein blocking, and tightness for the functional form. Find what localization at scale $L$ the proved inputs give, and whether it reaches $\delta>0$.
3. Nondegeneracy: $\sigma^2(L)\ge c$, from the mechanisms of `R17` to `R19` or from a direct multiscale argument. The second worker works on this step; use what its `REPORT.md` proves, and concentrate on steps 1, 2 and 4.
4. If the iteration closes with proved inputs only, that is the theorem. If not, find the exact missing estimate at one scale, prove what part of it you can, and test it numerically, prediction first. If the scheme fails, prove where, as an obstruction with its scope, tested against the controls of `RULED-OUT.md`.

Order of preference: the theorem; the theorem conditional on one estimate at a single scale, with that estimate tested numerically; a proved obstruction to the scheme. Choose one explicit law, for example $\mathrm{Unif}[0,1]$ or $\mathrm{Exp}(1)+\varepsilon V$ with bounded $V$, and one explicit direction, and say why.

Sources to read, checking every locator before citing it: Armstrong and Smart on quantitative stochastic homogenization of convex integral functionals; the monograph of Armstrong, Kuusi and Mourrat; Armstrong, Cardaliaguet and Souganidis on error estimates for the stochastic homogenization of Hamilton–Jacobi equations; Georgiou, Rassoul-Agha and Seppäläinen on variational formulas and cocycle solutions; and the multiscale variance induction of Armstrong and Bou-Rabee in `nitromannitol/FPP-variance`.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which law and direction, with which label, and how far it goes toward the primary goal. Then each theorem with its proof, each step labeled and sourced; the numerical tests with their predictions; a section "Where a referee should push"; and what remains open, with the exact missing estimate.
