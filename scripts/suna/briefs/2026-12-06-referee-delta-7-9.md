# Referee brief: delta checks of the last repairs to two agent reports

You are an independent referee in a fresh context. Two reports by an author agent have been checked by earlier referees, whose last reports asked for exact repairs. The author has applied them. Your job is to check, for each report separately, that each repair was made as asked, that the repaired text is still correct, and that the repairs introduced no new error, and then to give a final verdict on each claim. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `1c39fe0` of the repository. Read every file below at that commit, with `git show 1c39fe0:<path>`, not from the working tree, which an agent may still be changing. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md` and `writing-style.md` at the repository root.
2. Part A, the conditional Brownian limit report. The last report on it is `checks/2026-12-06-brownian-limit-delta-check.md`, read in full; it refers to the first report, `checks/2026-12-06-brownian-limit-referee.md`, which you may read. The author's list of repairs is `N/brownian-limit/corrections-2026-12-06.txt`, section "Round 2, delta check". The report is `N/brownian-limit/REPORT.md`. The changes are `git diff 87517bf 1c39fe0 -- N/brownian-limit/REPORT.md N/sources.md`.
3. Part B, Proposition 1.2, part 3, of the open-questions report. The last report on it is `checks/2026-12-06-neon-theorem-1-1-delta-check-2.md`, read in full. The author's list of repairs is `N/corrections-2026-12-06.txt`, section "Round 3, second delta check". The report is `N/REPORT.md`, of which only Proposition 1.2 and its proof, on lines 50 to 59, are under check. The changes are `git diff fb239f1 1c39fe0 -- N/REPORT.md N/sources.md`.
4. The cited sources, as PDF and extracted text in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source itself. The author added `N/sources/chatterjee_lower_bounds.pdf`, which `sources/` does not track in git; check that it is `arXiv:1706.04290v3`.

Do not open `log.md` or `PROMPT.md` in `N` or in any of its subfolders, the subfolders `N/h2-only/` and `N/power-variance/`, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or any report in `checks/` other than the four named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say in your report which version you used.

## The claims to check

Part A. The last report gave verdicts on fourteen claims: 1, Lemma 2.1; 2, Lemma 2.2; 3, Theorem 1; 4, Theorem 2 part 1; 5, Theorem 2 part 2; 6, Remark 4.1; 7, the paragraph on (H2) for Exp(1) weights; 8, Theorem 3; 9 to 12, Theorem 4 parts 1 to 4; 13, novelty; 14, the opening paragraphs and Sections 7 and 8 as a summary. For each of its new issues 1 to 12, say whether the repair was made as asked, made differently but correctly, or not made or made wrongly. Check the whole changed text, not only the lines an issue names. Pay particular attention to new issue 1, which changes a constant in Step 5 of Theorem 2, and new issue 2, which adds hypotheses and citations to Remark 4.1: check that each added citation says what the text uses. Then give a final verdict on each of the fourteen claims, on the text at `1c39fe0`.

Part B. One claim: Proposition 1.2, part 3. Say whether remaining issues 1 and 2 of the second delta check were made as asked, and give a final verdict on the claim.

Check that no statement was strengthened beyond what its proof gives, and that no line outside the named repairs changed; the diffs show every change.

## Rules for you

- Write only your two reports: `checks/2026-12-06-brownian-limit-delta-check-2.md` for part A and `checks/2026-12-06-neon-theorem-1-1-delta-check-3.md` for part B. Do not edit any other file in the repository, do not run git commands that change state, and do not send messages to other tmux sessions.
- You may run small computations to test a step, at most 2 cores under `nice -n 10`, with scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md` in the reports: no em-dashes, no parentheses used to explain, one paragraph per line, plain words.
- Never mark anything refereed; the coordinator records the outcome.

## The reports

Each report opens with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Repairs", one entry per issue. Then a section "Verdicts", one entry per claim, each one of: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any remaining issues, each marked fatal, major or minor, with the line, what is wrong, and the exact repair. End each report with a short section on what remains open or unchecked, and its last line `Referee report complete.` Write part B first, since it is short. When both reports are complete, stop.
