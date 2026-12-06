# Task: remove the subsequence from the power-law lower bound on the Busemann variance

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/all-n-variance/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root. Then read `../power-variance/REPORT.md` in full, `../nonrandom-fluct/REPORT.md`, `../brownian-limit/REPORT.md`, Sections 1, 2 and 4, and `../h2-only/REPORT.md`, Section 1. Read every referee report in `checks/` at the repository root whose name begins with `2026-12-06-power-variance` and treat its findings as binding. Referee D2 is checking Sections 4 and 5 of `../power-variance/REPORT.md` now; its report will appear as `checks/2026-12-06-power-variance-part-2-referee.md`. Look for it at each stage, and when it appears read it before going further: it is asked, among other things, whether the hypotheses of Theorem 3 there are already known.
2. Write only inside `all-n-variance/`, plus `../sources/` and `../sources.md`, which you may extend. Do not edit any other report; referees are checking them, and the supervisor will send you their repairs as separate tasks. Put compiled programs and raw output larger than 5 MB under `all-n-variance/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed; a fresh referee will try to break every step.
4. Never reprove a standard fact. Cite it with a locator you checked in the source, saved under `../sources/`. Write "not checked" otherwise. Before writing a proof, ask whether it is a known theorem in disguise; two referees today found known results presented as new. Use the literature's names: the directions of `../power-variance/REPORT.md`, Theorem 1, are the last-passage analogue of the directions of curvature of Newman and Piza. Never invent names for arguments or objects.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute on `suna` only, with at most 8 cores, under `nice -n 10`. Do not ssh anywhere. Never kill, renice or signal a process you did not start; this machine runs many jobs of the user. Keep each run under 6 hours and time a short run first. The disk is nearly full: keep `all-n-variance/` under 5 GB.
7. Keep a dated log in `log.md`: every idea tried, the exact step where it fails, and every prediction before its run. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current at every stage; your quota may run out at any time.

## Where things stand

Referee D1 accepted Theorem 2 of `../power-variance/REPORT.md` after repairs, with no unproved hypothesis: for every nondegenerate bounded law with $\mathbb P(\omega_0=b)<p_c$ and every direction $\xi_*=(t_*,1-t_*)$ of curvature in the sense of its Theorem 1, $\limsup_n\operatorname{Var}B^{\xi_*}(0,ne_1)/(n^{1/4}(\log n)^{-1/4})>0$. The existence of such directions rests on the version 1 preprint `arXiv:2611.33433v1`. Theorem 3 there, under check, gives the bound for every large $n$ under one of three hypotheses at $t_*$: (U1) $\operatorname{Var}S_n\leq Cn^{2-\beta}$; (U2) $\mathbb E|S_n|\leq Cn^{1-\beta}$; (U3) $C^{1,\alpha}$ upper contact of the shape function. Its Lemma 4.1 gives (U2) at Lebesgue-almost every direction, but the directions of curvature can form a Lebesgue-null set for a general concave function, by RO-1 in `RULED-OUT.md` and Theorem 4, part 3, there, so no direction is known to have both properties. Theorem 4, part 4, there shows that one-dimensional properties of the increments alone cannot remove the subsequence. The obstructions of `../nonrandom-fluct/REPORT.md`, Theorem 4, are not refereed.

## The question

For one fixed bounded law that is not integrable, for example $\mathrm{Unif}[0,1]$, and one direction $\xi_*$, prove unconditionally that $\operatorname{Var}B^{\xi_*}(0,ne_1)\geq cn^\delta$ for some $\delta>0$ and every large $n$. In this order of preference:

1. Find a direction with both properties. Prove that for this law some direction of curvature also has $C^{1,\alpha}$ upper contact, or satisfies (U1) or (U2). A general concave function can fail this, so the proof must use structure of last-passage percolation that RO-1 and the staircase of Theorem 4, part 3, of `../power-variance/REPORT.md` do not have. Candidates to check, not to trust: the identity $\nabla g(\xi)=\mathbb E[(B^\xi(0,e_1),B^\xi(0,e_2))]$ with the monotonicity of Busemann functions in the direction, which turns upper contact at $\xi_*$ into a bound on $\mathbb E[B^{\xi}(0,e_1)-B^{\xi_*}(0,e_1)]$ for nearby $\xi$; a quantitative coupling of $B^\xi$ and $B^{\xi_*}$ through the coalescence of cocycle geodesics; and the symmetry of the law under reflection in the diagonal, which gives $f'(1/2)=0$. Whether the diagonal is a direction of curvature is open and is itself a main target of `AGENTS.md`; say exactly what you prove about it.
2. Prove (U1) or (U2) at a direction of curvature directly, from the line-exit identity, the cocycle geodesics or concentration, without upper regularity of the shape function.
3. Any other two-dimensional input that removes the subsequence. A result along a subsequence is worth recording only if it is strictly stronger than Theorem 2 of `../power-variance/REPORT.md`; say which.
4. A proved obstruction showing where each route fails, with its scope, in the form `RULED-OUT.md` uses, and the nearby statement that stays open.

If referee D2 finds that (U1) or (U2) is already known at the directions you need, stop, record the consequence with its source in `REPORT.md`, and report to the supervisor at once.

Do not stop at the first fallback while the main item is still open and you have untried ideas. A conditional result is worth recording only if its hypothesis is strictly weaker than one already on disk, or of a different kind; say which.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, under which hypotheses, with which label. Then each theorem with its proof, each step labeled and sourced, with a paragraph "Where each part comes from"; "Where a referee should push"; numerical checks, with predictions logged first in `log.md`; and what remains open.
