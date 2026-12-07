# Referee brief: delta check of the report on the power law for every large n, result 13

You are an independent referee in a fresh context. A report by an author agent was refereed; the referees accepted its claims after repairs and rejected some wording. The author has applied the repairs and tried to fix the rejected points by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `cd00e94` of the repository. Read every file below at that commit, with `git show cd00e94:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls, among them RO-1 and RO-2.
2. `N/all-n-variance/REPORT.md` in full. The changes are `git diff 1c6e90f cd00e94 -- N/all-n-variance/REPORT.md`; the author's list is `N/all-n-variance/corrections-2026-12-06.txt`, in particular the section "Round 2, fixes of 2026-12-06".
3. The referee reports: `checks/2026-12-06-all-n-variance-part-1-referee.md`, referee F1, and `checks/2026-12-06-all-n-variance-part-2-referee.md`, referee F2, which checked F1's repairs at `1c6e90f` and Theorem 3.
4. Background, accepted by referees, which you may read with their reports listed in `checks/README.md`: `N/power-variance/REPORT.md` and `N/REPORT.md`, Section 1.
5. The cited sources in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator. For every new construction check every property it is said to have.

1. Each of F2's issues 1 to 14, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. Issue 1, the case split of Theorem 3(1), and issue 2, the scope of Theorem 3(4), are major: check the new text in full.
2. F1's issues 1 and 2, the evaluative words "sharp", "exact" and "strictly strengthen": where the author now proves a sharpness or a comparison, check the proof in full; where the author restates, check that the statement is exactly what holds.
3. Every other line changed since `1c6e90f`: that it lies in the scope the corrections file states, and that it is correct.
4. Result 13 as a whole: whether every claim accepted by F1 and F2 still stands at `cd00e94`, and whether any issue remains.

## Rules for you

- Write only your report, `checks/2026-12-06-all-n-variance-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
