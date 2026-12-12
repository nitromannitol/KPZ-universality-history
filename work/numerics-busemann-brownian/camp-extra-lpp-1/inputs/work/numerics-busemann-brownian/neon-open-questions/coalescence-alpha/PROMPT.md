# Task: a coalescence exponent above 1/2 for adjacent cocycle geodesics, or the exact failing step of each route

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/coalescence-alpha/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, then `../coalescence-exit/REPORT.md` (`R31`), `../busemann-upper/REPORT.md` (`R29`), `../power-variance/REPORT.md` (`R19`), `../shape-ac/REPORT.md` (`R35`), `../h1-testbed/REPORT.md` (`R34`), and `work/track-3-coalescence/unrestricted-coalescence-lpp.md` (`R14`) with `checks/2026-12-07-track-3-unrestricted-referee.md`, whose control C defeats one route. Read the referee reports on each, listed in `checks/README.md`, and treat their findings as binding.
2. Write only inside `coalescence-alpha/`, plus `../sources/` and `../sources.md`, and the files named in "Fixes come first". Put compiled programs and raw output larger than 5 MB under `coalescence-alpha/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "settle", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line. State every reliance on `arXiv:2611.33433v1`, a version 1 preprint no referee has checked, and every statement about a set of directions not known to be nonempty without it.
5. Compute on `suna` only, at most 8 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and this folder under 5 GB.
6. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Fixes come first

Your task `../fixes-tracks/PROMPT.md` stays in force. First apply the twelve minor repairs of `checks/2026-12-07-track-1a-fixed-direction-delta-check.md` to `work/track-1a-curvature/fixed-direction-curvature.md`, as Round 2 of its corrections file; for issue 11 the coordinator has already put the corrected `RO-9` text into `RULED-OUT.md`, so only record it. Then, whenever one of `checks/2026-12-07-track-3-unrestricted-delta-check.md`, `checks/2026-12-07-track-3-profile-delta-check.md`, `checks/2026-12-07-track-2-concavity-delta-check.md` or `checks/2026-12-07-track-2-wandering-delta-check.md` appears, stop at a natural break, apply it as `../fixes-tracks/PROMPT.md` says, fixing every fatal or major issue by proof or counterexample, write the readiness line in `../fixes-tracks/REPORT.md`, and return here. Do not edit a document while its check runs.

## Where things stand

`R29`, Theorem 1(4), refereed: if adjacent semi-infinite cocycle geodesics at a direction $\xi_*$ satisfy $\mathbb P(|\Gamma_0\triangle\Gamma_{e_1}|>r)\le Ar^{-\alpha}$ with $\alpha\in(1/2,1)$, then (U2) holds, and with `R19`, Theorem 3, the Busemann variance obeys a power-law lower bound for every large $n$, not only along a subsequence. A coalescence exponent above $1/2$ is also a main target of `AGENTS.md`. `R31` proves $\alpha=1/4$ up to a logarithm for $\mathrm{Unif}[0,1]$ and $\mathcal N(0,1)$ at every differentiability direction, and its Theorem 1(3) lists sufficient conditions for $\alpha>1/2$: an exit-point exponent $\xi<3/4$, an upper bound on $\Delta\mu$, and a bound on $\mathbb P(E_R\cap E_L)$ with exponent $\theta$ satisfying $2\theta\beta(1-\xi)>1/2$; its Section 8 says it is not proved that every use of (CE5) and (CE9) needs these. The referees of `R31` found that bounds built from transversal fluctuations at the Newman–Piza scale stop well short of $1/2$. `R14`'s turning estimate from one slope fails on control C. `R35` proves that two-sided polynomial contact at one direction would already give the all-$n$ variance bound, so a coalescence argument that assumes such contact adds nothing for that target.

## The question

For one bounded non-integrable law, or one primary testbed of `AGENTS.md`, at one direction known to exist without `arXiv:2611.33433v1` if possible, prove one of the following, in this order of preference:

1. $\mathbb P(|\Gamma_0\triangle\Gamma_{e_1}|>r)\le Ar^{-\alpha}$ for some $\alpha>1/2$.
2. One of the sufficient conditions of `R31`, Theorem 1(3), or a weaker set of conditions that you prove sufficient.
3. Any exponent $\alpha>1/4$, with what it gives through `R29`.

Routes to examine, each to be checked, not trusted. First, determine with proof which of the hypotheses of `R31`, Theorem 1(3), each step of its proof actually uses, and whether a two-dimensional property of the cocycle beyond those Obstruction 3 of `R31` names, such as planarity and the ordering of geodesics, monotonicity of the cocycle in the direction, or the competition-interface law of `R35`, supplies one of them. Second, an argument that does not pass through transversal fluctuations: for example, a bound on the number of disjoint geodesics crossing a segment, or an averaging over the starting points along a row using stationarity and the identity $\sum_j\mathbf 1\{\Gamma_{je_1}\ne\Gamma_{(j+1)e_1}\text{ at height }h\}$ = number of distinct geodesics at height $h$, in the spirit of the first-passage results of Ahlberg and Hoffman, whose qualitative versions `AGENTS.md` lists as already proved for first-passage percolation; say what a quantitative version needs. Third, test every candidate step against control C of `checks/2026-12-07-track-3-unrestricted-referee.md` and the Cantor-staircase controls of `RULED-OUT.md`. If every route fails, the deliverable is the exact failing step of each, proved, with its scope, and the nearest statement that remains open.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which law and direction, with which label, and what it gives through `R29` and `R19`. Then each theorem with its proof, each step labeled and sourced; a section "Where a referee should push"; and what remains open.
