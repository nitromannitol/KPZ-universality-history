# Referee brief C, delta check: repairs to the report on removing the Peligrad–Utev hypothesis

You are an independent referee in a fresh context. Two referees, C1 and C2, checked an author agent's report and asked for repairs; the author has applied them. Your job is to check that each repair was made correctly, that the repaired text is still correct, and that the repairs introduced no new error, and then to give a final verdict on each claim. One repair adds a new proof, which you must check in full. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `cd8a45f` of the repository. Read every file below at that commit, with `git show cd8a45f:<path>`, not from the working tree, which an agent may still be changing. Both referees read commit `87517bf`. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md` and `writing-style.md` at the repository root.
2. The two referee reports, `checks/2026-12-06-h2-only-part-1-referee.md` for C1 and `checks/2026-12-06-h2-only-part-2-referee.md` for C2, in full.
3. The author's list of repairs, `N/h2-only/corrections-2026-12-06.txt`: the first section answers C1, the section "Round 2, referee C2" answers C2.
4. `N/h2-only/REPORT.md` at `cd8a45f`, all of it except Section 6, which is numerical; for Section 6 check only the lines that C2's issue 1 concerns. Also `git diff 87517bf cd8a45f -- N/h2-only/REPORT.md N/sources.md`, which shows every change.
5. Background, not under check: `N/brownian-limit/REPORT.md` at `cd8a45f`, Sections 1, 2 and 4, accepted by referees.
6. The cited sources, as PDF and extracted text in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source itself. The author added Wu, arXiv:0711.3674v1, and Durieu, arXiv:0804.1848v1.

Do not open `log.md` or `PROMPT.md` in `N` or in any of its subfolders, the files under `N/h2-only/code/`, `N/h2-only/data/` or `N/h2-only/.build/`, the subfolders `N/power-variance/`, `N/nonrandom-fluct/` and `N/all-n-variance/`, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or any report in `checks/` other than the two in item 2. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say in your report which version you used.

## The claims to check

C1 gave verdicts on eleven claims and C2 on eleven. For each of C1's issues 1 to 22 and each of C2's issues 1 to 22, say whether the repair was made as asked, made differently but correctly, or not made or made wrongly. Check the whole changed text, not only the lines an issue names.

Give particular attention to the following.

- C1's issue 1. The author answers it with a new proof that $\mathbb E[\sup_{y\in\mathbb R}(\mathcal A_2(y)-y^2)]<0$, built from the stationary exponential last-passage model of Seppäläinen, arXiv:1709.05771v3, and the convergence results it cites. Check every step of this proof as you would a new theorem: every identity from the stationary model, the independence it uses, every limit interchange and uniform integrability claim, and the constant it produces. If it fails, say exactly where, and say what label Theorem 3, part 1, and the parts that depend on it should carry.
- C1's issue 2 and C2's issues 2, 4, 6 and 10: claims that were rejected or overstated. Check that the repaired text claims no more than what is proved.
- C2's issue 1. Theorem 4, part 2, is now stated for stationary ergodic bounded sequences rather than mixing ones. Check that the construction is ergodic, which C2 did not establish, and that every property the statement lists holds.
- C2's issue 5. Check the new attributions to Durieu, to Arab and Oliveira, and to Zhang, and check that the papers marked "not checked directly" are not used beyond what the checked sources say about them.

Then give a final verdict on each claim, on the text at `cd8a45f`, using C1's numbering 1 to 11 for Lemma 1.1, Theorems 2 and 3, novelty and summaries, and C2's numbering 1 to 11 for Theorem 1, Theorem 4, novelty and summaries. Check that no statement was strengthened beyond what its proof gives.

## Rules for you

- Write only your report, `checks/2026-12-06-h2-only-delta-check.md`. Do not edit any other file in the repository, do not run git commands that change state, and do not send messages to other tmux sessions.
- You may run small computations to test a step, at most 2 cores under `nice -n 10`, with scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md` in the report: no em-dashes, no parentheses used to explain, one paragraph per line, plain words.
- Never mark anything refereed; the coordinator records the outcome.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Repairs, referee C1" with one entry per issue 1 to 22, and a section "Repairs, referee C2" with one entry per issue 1 to 22. Then a section "Verdicts" with one entry per claim, C1's 1 to 11 and C2's 1 to 11, each one of: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any new issues, each marked fatal, major or minor, with the line, what is wrong, and the exact repair. End with a short section on what remains open or unchecked, and its last line `Referee report complete.`, and stop.
