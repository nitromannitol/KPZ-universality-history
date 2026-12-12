# Task: (H1), or a weaker regularity hypothesis of `R17`, for one non-integrable law

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/h1-testbed/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, then `../brownian-limit/REPORT.md`, `../h2-only/REPORT.md`, `../power-variance/REPORT.md`, `../coalescence-exit/REPORT.md`, `../testbeds-refereed/REPORT.md` and `../h2-testbed/REPORT.md`, and the referee reports on each, listed in `checks/README.md`. Treat their findings as binding.
2. Write only inside `h1-testbed/`, plus `../sources/` and `../sources.md`, and the files named in "Before you start". Put compiled programs and raw output larger than 5 MB under `h1-testbed/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "settle", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line. A label "proved unconditionally" on a statement about a set of directions not known to be nonempty without `arXiv:2611.33433v1` must say so.
5. Compute on `suna` only, at most 8 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and `h1-testbed/` under 5 GB.
6. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Before you start

Apply the repairs of these referee reports, exactly as written where they give text, record each as a new round in the named corrections file, and add one readiness line per report to `../fixes/REPORT.md`. For this you may write the named reports and corrections files.

1. `checks/2026-12-07-power-variance-final-check.md`, issues 1 and 2, on `../power-variance/REPORT.md`.
2. `checks/2026-12-07-nonrandom-fluct-final-check.md`, issues 1 to 4, on `../nonrandom-fluct/REPORT.md`.
3. `checks/2026-12-07-all-n-variance-final-check.md`, issues 1 to 3, on `../all-n-variance/REPORT.md`.
4. `checks/2026-12-06-coalescence-exit-delta-check.md`, issues 1 to 16, on `../coalescence-exit/REPORT.md`, if not yet applied.
5. `checks/2026-12-07-codex-universality-AC-referee.md`, issues 1 to 11, on `../../codex-universality/REPORT.md`, recorded in a new `../../codex-universality/corrections-2026-12-07.txt`. Its author is not running; you repair it in its place, as `notes/2026-12-06-supervisor-addendum-fix-mistakes.md` provides.
6. `checks/2026-12-07-kpz-threshold-referee.md`, issues 1 to 16, on `../../kpz_threshold_numerics.md` and `../../astra_plan_kpz_threshold.md`, recorded in a new `../../corrections-2026-12-07-kpz-threshold.txt`. Issue 1 is major: state the hypothesis of the conditional one-point statement exactly, as (KT1) in the report, and say how strong it is. In the plan file change only labels and the sentences the referee names; it is a plan, and its first line says so.

Do not edit `../testbeds-refereed/REPORT.md`, `../REPORT.md` or `../h2-testbed/REPORT.md` while their checks run; when `checks/2026-12-07-testbeds-refereed-delta-check.md`, `checks/2026-12-07-open-questions-delta-check.md` or `checks/2026-12-07-h2-testbed-part-1-referee.md` appears, apply it, then return here.

## Where things stand

`R17`: for a bounded law on the diagonal, (H1) and (H2) give the Brownian limit of the Busemann process with $\sigma_B>0$; result 17 carries the reduction to the primary testbeds. Result 18 proves that the three routes tried for (H2) on the testbeds fail at named steps. (H1) is the condition of Peligrad and Utev, $\sum_{n\ge1}n^{-3/2}\|\mathbb E[S_n\mid\mathcal F_0]\|_2<\infty$, for the horizontal Busemann increments $I_j=B^\xi(je_1,(j+1)e_1)$ and their natural past; result 17, Theorem 6(1), lists the weaker alternatives (H1'), (M-mix) and (NA). For $\mathrm{Exp}(1)$ the increments along a row are independent by the Burke property, so (H1) holds; result 16 proves that the properties of Burke type fail for bounded laws. Each $I_j$ is a function of the weights in the quadrant $je_1+\mathbb Z_{\ge0}^2$. `R31` gives a coalescence tail $Cr^{-1/4}\log(2+r)$ for adjacent cocycle geodesics, and `R29` turns a tail exponent above $1/2$ into (U2). Mixing of the increment process in the ergodic-theoretic sense is in `arXiv:2507.08757v2`, Corollary 3.13, without a rate.

## The question

Prove, for one bounded non-integrable law, or for one primary testbed of `AGENTS.md`, at one direction, one of the following, in this order of preference:

1. (H1) for the horizontal Busemann increments, or for the reversed sequence, which has the same law of partial sums.
2. One of (H1'), (M-mix) or (NA) of result 17, Theorem 6(1).
3. A quantitative decay of correlations $|\operatorname{Cov}(I_0,I_k)|\le Ck^{-\gamma}$ with $\gamma>0$, or of $\|\mathbb E[I_k\mid\mathcal F_0]\|_2$, and what it gives with the refereed results.

Routes to examine, each to be checked, not trusted: the quadrant structure of the increments together with coalescence, so that $I_0$ and $I_k$ depend on the environment only through geodesics that meet with probability given by `R31`; an Efron–Stein or martingale-difference bound on the conditional expectation using the derivative identity $\partial_{\omega_x}B(0,ne_1)=\mathbf 1\{x\in\Gamma_0\}-\mathbf 1\{x\in\Gamma_{ne_1}\}$ of `R29`, Theorem 1, which result 14 found does not by itself bound the variance; and a comparison with the exactly solvable stationary model of `R31`, Theorem 1. If every route fails, the deliverable is the exact failing step of each, as a proved obstruction with its scope, and the nearest statement that remains open.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which law and direction, with which label, and what it gives through `R17` and result 17. Then each theorem with its proof, each step labeled and sourced; a section "Where a referee should push"; and what remains open.
