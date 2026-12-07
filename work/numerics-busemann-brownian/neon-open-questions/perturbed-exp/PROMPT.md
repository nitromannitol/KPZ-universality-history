# Task: the power-law lower bound on the Busemann variance for perturbed exponential and Gaussian weights

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/perturbed-exp/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root. Then read `../power-variance/REPORT.md` in full, `../REPORT.md`, Section 1.1, and `../brownian-limit/REPORT.md`, Sections 1, 2 and 4, Remark 4.1 included. Read the referee reports in `checks/` at the repository root whose names begin with `2026-12-06-power-variance`, `2026-12-06-neon-theorem-1-1` and `2026-12-06-brownian-limit`, and treat their findings as binding.
2. Write only inside `perturbed-exp/`, plus `../sources/` and `../sources.md`, which you may extend, and the files named in "Before you start". Do not edit any other report. Put compiled programs and raw output larger than 5 MB under `perturbed-exp/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed; a fresh referee will try to break every step.
4. Never reprove a standard fact. Cite it with a locator you checked in the source, saved under `../sources/`. Write "not checked" otherwise. Before writing a proof, ask whether it is a known theorem in disguise; referees today found several known results presented as new, and several false claims of novelty, strength or scope. Do not compare your results with others in evaluative words. Use the literature's names: the directions of `../power-variance/REPORT.md`, Theorem 1, are the last-passage analogue of the directions of curvature of Newman and Piza. Never invent names.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute on `suna` only, with at most 8 cores, under `nice -n 10`. Do not ssh anywhere. Never kill, renice or signal a process you did not start; this machine runs many jobs of the user. Keep each run under 6 hours and time a short run first. The disk is nearly full: keep `perturbed-exp/` under 5 GB.
7. Keep a dated log in `log.md`: every idea tried, the exact step where it fails, and every prediction before its run. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current at every stage; your quota may run out at any time.

## Before you start

Referee E2 on Sections 4 and 5 of `../nonrandom-fluct/REPORT.md` is in `checks/2026-12-06-nonrandom-fluct-part-2-referee.md`. It accepts Theorem 3 after repairs, rejects the comparison claims of Section 4, rejects Theorem 4, part 1, and Theorem 4, part 4(a), as obstructions, and lists 27 issues, several major. Apply its issues 1 to 27 to `../nonrandom-fluct/REPORT.md`, exactly as written where it gives the text, editing nothing else. For issue 1, note that since that report was written a delta check accepted Theorem 3, parts 2 and 3, and Lemma 4.1, part 2, of `../power-variance/REPORT.md`, in `checks/2026-12-06-power-variance-delta-check.md`, and Lemma 4.1, part 1, after minor repairs that are now applied; cite that check rather than calling those results unrefereed. For each rejected obstruction, either prove a corrected statement with every step or relabel it as the referee says. Append the issues to `../nonrandom-fluct/corrections-2026-12-06.txt` under a heading "Round 2, referee E2". For this only you may write those two files. Note it in `log.md`, then begin the task below.

## Where things stand

`RESULTS.md`, R19, refereed: for i.i.d. weights with a nondegenerate law on $[a,b]$ and $\mathbb P(\omega_0=b)<p_c$, at every direction of curvature $\xi_*$, $\max(\operatorname{Var}B^{\xi_*}(0,M_Ne_1),\operatorname{Var}B^{\xi_*}(0,Ne_1))\ge cN^{1/4}(\log N)^{-1/4}$ for every large $N$, with $M_N$ of order $\sqrt{N\log N}$; and such directions exist, by the version 1 preprint `arXiv:2611.33433v1`. Every step of that proof uses bounded weights somewhere: concentration, the line-exit identity and its hypotheses, recovery, the cocycle geodesics, the logarithmic bound of `../REPORT.md`, Theorem 1.1, and the behaviour of the shape function near the axes. `AGENTS.md` names two primary testbeds, neither bounded: perturbed exponential weights $\omega_v=\omega_v^0+\varepsilon V_v$ with $\omega^0_v\sim\mathrm{Exp}(1)$ and $V_v$ bounded or standard normal, $\varepsilon>0$ fixed, and Gaussian weights.

## The question

Prove the conclusion of R19 for the primary testbeds of `AGENTS.md`. In this order of preference:

1. Perturbed exponential weights with $V_v$ bounded, unconditionally, apart from the preprint for the existence of directions of curvature if it is still needed. These weights are bounded below and have exponential moments, so the existence of Busemann limits at every interior direction should follow as in `../REPORT.md`, Section 1.1. Go through every step of `../power-variance/REPORT.md`, Theorems 1 and 2 and Lemma 3.1, and of the results it uses, and for each step that uses bounded weights either cite the version for weights with exponential tails, with a locator you checked, or prove it. Name every hypothesis of every cited result and check it for these weights: for example the assumptions of `arXiv:1510.00859v2`, of `arXiv:1510.00860v3`, of `arXiv:2611.33433v1`, and of Martin's results on the shape function near the axes. The condition $\mathbb P(\omega_0=b)<p_c$ is about the top of the support; say what replaces it.
2. Perturbed exponential weights with $V_v$ standard normal, and Gaussian weights. Here the existence of Busemann limits is not known, as `../REPORT.md` and Remark 4.1 of `../brownian-limit/REPORT.md` say. Prove the conclusion conditional on that existence, stating exactly what is assumed, and say whether any further step fails.
3. If a step cannot be carried over, a proved obstruction or an exact statement of what is missing, with its scope.

Keep the statement for bounded laws as it is; this task adds to it. A result is worth recording only if it covers weights that R19 does not.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which weights, under which hypotheses, with which label. Then each theorem with its proof, each step labeled and sourced, with a paragraph "Where each part comes from" that lists every step of R19 that changes and every step that carries over unchanged; "Where a referee should push"; numerical checks, with predictions logged first in `log.md`; and what remains open.
