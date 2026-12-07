# Task: the refereed bounded-weight results `R16`, `R17`, `R18` and `R20` for the primary testbeds

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/testbeds-refereed/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root. Then read `../perturbed-exp/REPORT.md` in full, `../REPORT.md`, Section 1, `../brownian-limit/REPORT.md`, `../h2-only/REPORT.md` and `../nonrandom-fluct/REPORT.md`. Read every referee report in `checks/` at the repository root whose name begins with `2026-12-06-perturbed-exp`, `2026-12-06-neon-theorem-1-1`, `2026-12-06-brownian-limit`, `2026-12-06-h2-only` or `2026-12-06-nonrandom-fluct`, and treat its findings as binding.
2. Write only inside `testbeds-refereed/`, plus `../sources/` and `../sources.md`, which you may extend, and the files named in "Before you start". Do not edit any other report. Put compiled programs and raw output larger than 5 MB under `testbeds-refereed/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed; a fresh referee will try to break every step.
4. Never reprove a standard fact or a refereed result: cite it, with a locator you checked, and say exactly which step changes. Before writing a proof, ask whether it is a known theorem in disguise. Do not use evaluative or comparative words such as "sharp", "exact", "strictly stronger", "upgrades" or "self-contained" unless you prove the comparison; referees today rejected such words in four reports. Use the literature's names; never invent names.
5. Writing style: no em-dashes, no coined terms, no parentheses used to explain, one paragraph per line.
6. Compute on `suna` only, with at most 8 cores, under `nice -n 10`. Do not ssh anywhere. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and time a short run first. Keep `testbeds-refereed/` under 5 GB.
7. Keep a dated log in `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current at every stage, writing in it only what is proved and listing the rest as open; your quota may run out at any time.

## Before you start

Referee G2 on Sections 3 and 4 of `../perturbed-exp/REPORT.md` is in `checks/2026-12-06-perturbed-exp-part-2-referee.md`. It accepts every claim after repairs, one of them major: Remark 3.1 claims more than its assumption gives, and the referee writes out the replacement. Apply its issues 1 to 10 to `../perturbed-exp/REPORT.md`, exactly as written where it gives the text, editing nothing else, and append them to `../perturbed-exp/corrections-2026-12-06.txt` under a heading "Round 2, referee G2". For this only you may write those two files. Note it in `log.md`, then begin the task below.

## Where things stand

Referees G1 and G2 accepted, after repairs, that for the three primary testbeds of `AGENTS.md` the point-to-point Busemann limit exists, in $L^1$ with mean $\nabla g(\xi)$, at every direction $\xi$ with $\underline\xi=\xi=\overline\xi\in\mathcal D$, without a lower bound on the weights, and at every interior direction with `arXiv:2611.33433v1`; and that concentration, the point-to-line mean bound, the perturbation criterion, the line-exit identity and recovery coarsening hold for these weights. The refereed results `R16` (study result 7), `R17` (result 9), `R18` (result 10) and `R20` (result 12) are stated for bounded weights, or for weights bounded below in the case of `R16`. `R16` for Gaussian weights was recorded as conditional on existence of the Busemann limit, and Remark 4.1 of `../brownian-limit/REPORT.md` on Gaussian weights was found false as written.

## The question

For each of `R16`, `R17`, `R18` and `R20`, and for each testbed: perturbed exponential weights with bounded perturbation, with Gaussian perturbation, and Gaussian weights, say whether the result holds, with the same or a changed statement, and prove it by listing every step of the refereed proof that uses boundedness or a lower bound and replacing it, citing the accepted steps of `../perturbed-exp/REPORT.md`. In this order of preference:

1. `R16`: $\operatorname{Var}B^{\xi}(0,ne_1)\ge c\log n$ and no coboundary, at every direction where the Busemann limit exists, for each testbed. This is the shortest: check what Theorem 1.1 and Proposition 1.2 of `../REPORT.md` use beyond existence of the limit, and what replaces the condition on the top of the support.
2. `R20`: the bounds on non-random fluctuations, for each testbed.
3. `R17` and `R18` on the diagonal, for each testbed: the reduction to (H1) and (H2) and the variance bound from (H2) alone. State the right replacement for Remark 4.1 of `../brownian-limit/REPORT.md`. Say also whether (H2) can hold for the perturbed exponential testbed by comparison with `R18`'s proof for $\mathrm{Exp}(1)$, and if not, why not, as a proved obstruction or an exact statement of what is missing.
4. Where a step does not carry over, the exact failing step, with its scope.

A statement is worth recording only for weights the refereed result does not cover.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: for each result and each testbed, what is proved, under which hypotheses, with which label. Then each theorem with its proof, each changed step labeled and sourced, with a table "Where each step comes from" listing every step of the refereed proof and whether it changes; "Where a referee should push"; and what remains open.
