# Task: a Brownian Busemann limit without the Peligrad–Utev hypothesis

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/h2-only/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root. Then read `../brownian-limit/REPORT.md` and `../brownian-limit/log.md`, your report from the previous task, and `../REPORT.md`.
2. Write only inside `h2-only/`, plus `../sources/` and `../sources.md`, which you may extend. Put compiled programs and raw output larger than 5 MB under `h2-only/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed; a fresh referee will try to break every step.
4. Never reprove a standard fact. Cite it with a locator you checked in the source, saved under `../sources/`. Write "not checked" otherwise. Before writing a proof, ask whether it is a known theorem in disguise. Never invent names for arguments or objects that the literature does not name.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute on `suna` only, with at most 8 cores, under `nice -n 10`. Do not ssh anywhere. Never kill, renice or signal a process you did not start; this machine runs many jobs of the user. Keep each run under 6 hours and time a short run first. The disk is nearly full: keep `h2-only/` under 5 GB.
7. Keep a dated log in `log.md`: every idea tried, the exact step where it fails, and every prediction before its run. Keep `REPORT.md` current at every stage; your quota may run out at any time.

## The question

Your Theorem 2 gives the Brownian limit with $\sigma_B>0$ on the diagonal, for bounded laws with top mass below $p_c$, under two estimates: (H1), the Peligrad–Utev summability condition in $\mathcal H_0=\sigma(I_j:j\le0)$, and (H2), the bound $\limsup_m m^{-1/3}\mathbb E[\mathcal M_{m,\kappa,r_0}]\le-c_0<0$. (H1) is close to assuming the limit theorem itself. Your job is to remove it, in this order of preference:

1. Prove the Brownian limit with $\sigma_B>0$ from (H2) alone, or from (H2) and an estimate strictly weaker than (H1) that you state exactly.
2. Prove that (H2) alone gives a near-linear variance lower bound. One possible route, which you must check rather than trust: your identity $0=\mathbb E\max_k(\cdots)$ needs only an upper bound on $\mathbb E\max_{|j|\le N}|S_{m+j}-S_m|$, and the dyadic chaining bound for maxima of partial sums of a stationary sequence controls that maximum by $\max_{n\le N}\|S_n\|_2$ with a logarithmic loss, with no filtration. If that works, it would give $\max_{n\le N}\operatorname{Var}S_n/n\ge c/(\log N)^{2}$ or similar. Find the exact statement, the best power of the logarithm, and the classical maximal inequality you use, with a checked locator.
3. Prove (H2), or a weaker form of it that still suffices, for one bounded law that is not integrable, for example U[0,1]. Say exactly which known estimates it would need.
4. A proved obstruction showing where each route fails, with its scope, in the form `RULED-OUT.md` uses.

Do not stop at the first fallback while the main item is still open and you have untried ideas.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, under which hypotheses, with which label. Then each theorem with its proof, each step labeled and sourced; "Where a referee should push"; numerical checks with predictions logged first; and what remains open.
