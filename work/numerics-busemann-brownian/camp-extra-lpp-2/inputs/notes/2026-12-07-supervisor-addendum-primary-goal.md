# Supervisor addendum, 2026-12-07 09:00 EST: the primary goal, and quantitative scale-by-scale homogenization

Ahmed: "The primary goal is to show that there is or is not a Brownian limit for some distribution other than integrable with moment > 5", and "Try to use quantitative scale by scale homogenization ideas". This addendum takes precedence over the work queues of the earlier briefs; their standing rules still apply.

## The primary goal

Decide, by a refereed proof, whether the Busemann process has a Brownian limit for at least one i.i.d. law that is not integrable and has a finite moment of order above five. Bounded laws qualify. Either answer counts:

- **Yes:** for one explicit such law and one interior direction outside every flat edge, $n^{-1/2}\big(B^\xi(0,\lfloor nt\rfloor e_1)-\lfloor nt\rfloor\mu_1\big)\Rightarrow\sigma_BW$ in $D[0,1]$ with $0<\sigma_B<\infty$.
- **No:** for one explicit such law and direction this fails: $\sigma_B=0$, or $\operatorname{Var}B(0,ne_1)/n$ tends to $0$ or to $\infty$ along a subsequence, or the limit is not Gaussian.

`R26` already gives the degenerate "no" for laws with a top atom of mass at least $p_c$: bounded Busemann variance, in a flat edge for $p>p_c$, and outside one at $p=p_c$ conditional on arXiv:1404.7786v4, Theorem 2.10(b). The open case, and the target now, is a law whose top mass is below $p_c$, where `R16` rules out coboundaries. Everything else, including the refereeing queue of the paused tracks and side results, comes after this goal. Every new task brief states how it serves this goal.

## The method Ahmed asks to try: quantitative scale-by-scale homogenization

Heuristic, to be checked: the Busemann function is the corrector of the homogenization problem for the last-passage recursion, a discrete Hamilton–Jacobi equation, and the Brownian limit is a statement about the large-scale fluctuations of that corrector. Quantitative homogenization controls a quantity at scale $2L$ or $3L$ by the same quantity at scale $L$ plus an error that decays, and iterates to get an algebraic rate. A scheme to examine, step by step, not to trust:

1. **Scale-$L$ quantities.** A coarse-grained diffusivity, such as $\sigma^2(L):=\operatorname{Var}B(0,Le_1)/L$ or a version built from weights in a box of size $L\times L^{3/2}$, and a decorrelation quantity at scale $L$, such as the covariance of the Busemann increments over two adjacent blocks of length $L$, or the probability that the geodesics started from the two blocks interact before they coalesce.
2. **One-step inequality.** $\operatorname{Var}S_{2L}=2\operatorname{Var}S_L+2\operatorname{Cov}(S_L,S_L')$ gives $\sigma^2(2L)-\sigma^2(L)=\operatorname{Cov}(S_L,S'_L)/L$. A bound $|\operatorname{Cov}(S_L,S'_L)|\le CL^{1-\delta}$ from localization at scale $L$ would make $\sigma^2(L)$ converge at an algebraic rate, make distant blocks nearly independent, and give the central limit theorem by Bernstein blocking, with tightness for the functional form.
3. **Nondegeneracy.** A lower bound $\sigma^2(L)\ge c$, from the mechanisms of `R17` to `R19` or from a direct multiscale argument.
4. **Inputs.** Which scale-$L$ inputs are proved for non-integrable laws: `R19`, the coalescence tail $r^{-1/4}$ of `R31` and `R14`, the directed `CurvatureVariance` machine `R5`, and the reductions `R17`, `R18`, `R29`. If the iteration closes with proved inputs only, that is the theorem. If not, find the exact missing estimate at one scale, prove what part of it you can, and test it numerically with the prediction logged first. If the scheme fails, prove where, as an obstruction with its scope.

Sources to read, checking every locator before citing it: Armstrong and Smart on quantitative stochastic homogenization of convex integral functionals; the monograph of Armstrong, Kuusi and Mourrat on quantitative stochastic homogenization and large-scale regularity; Armstrong, Cardaliaguet and Souganidis on error estimates for the stochastic homogenization of Hamilton–Jacobi equations; work identifying Busemann functions or cocycles with correctors, such as Georgiou, Rassoul-Agha and Seppäläinen on variational formulas and cocycle solutions; and the multiscale variance induction of Armstrong and Bou-Rabee in `nitromannitol/FPP-variance`, which `R5` transfers to directed last-passage percolation. Ahmed's related projects on suna may be read but never written: `~/Dropbox/Curr_Projects/FPP/` and `~/Dropbox/Curr_Projects/H22-Quantitative-Homogenization/`; a read-only clone of `nitromannitol/FPP-variance` may go in a task's `.build/` folder.

## Workers

1. Ask `lpp-carbon` for a dated handoff at the end of `coalescence-alpha/log.md`, then give it a new task in `neon-open-questions/homogenization/PROMPT.md` built from this addendum: the primary goal, the scheme above, the inputs, and the order of preference: the theorem; the theorem conditional on one estimate at a single scale, with that estimate tested numerically; a proved obstruction to the scheme. Relaunch it with `scripts/suna/run-carbon.sh`.
2. You may run one more worker on the same goal by an independent route, for example the "no" direction for a law with top mass below $p_c$, or a second attempt at the scheme. Use Claude Opus 5.5 at effort xhigh in its own tmux session and folder, with a launch script in `scripts/suna/`.
3. Refereeing continues, but referees of results serving the goal go first.

## Records

Put a short section "Primary goal" at the top of the root `README.md` and of the `PROGRESS.md` summary: the question, what is proved in each direction with its label, the current route, and the missing estimate. Commit and push each round.
