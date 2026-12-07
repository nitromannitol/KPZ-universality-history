# Referee brief: delta check of Proposition 1.3 and Section 2 of the report on laws without a top atom, result 8

You are an independent referee in a fresh context. A report by an author agent was refereed; the referees accepted its claims after repairs and found major issues. The author has applied the repairs and tried to fix each issue by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `8ff66d4` of the repository. Read every file below at that commit, with `git show 8ff66d4:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls.
2. `N/REPORT.md`: the summary paragraph, Section 1.1 with Proposition 1.3, Sections 1.2 and 1.3, and Section 2 with Proposition 2.1. The changes are `git diff 1c39fe0 8ff66d4 -- N/REPORT.md`; the author's list is `N/corrections-2026-12-07.txt`. Theorem 1.1 and Proposition 1.2 are refereed as `R16`; check only that they did not change, or changed only as the corrections file states.
3. The referee report: `checks/2026-12-07-open-questions-part-2-referee.md`, referee K1, at `1c39fe0`.
4. The cited sources in `N/sources/`, listed in `N/sources.md`, among them Bates and Chatterjee. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator.

1. Each of K1's issues, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. K1's issues 1, 3, 8 and 9 are major: the attribution of Proposition 1.3 to Bates and Chatterjee, Theorem 3.6; the citation of the KPZ scaling relation; the quantifiers of Proposition 2.1(2), which the author was asked to fix by proof; and the audit sentence on hypothesis H1. Check the new text for each in full.
2. That Theorem 1.1 and Proposition 1.2, refereed as `R16`, are unchanged or changed only as stated.
3. Every other line changed since the commit the referees checked: that it lies in the scope the corrections file states, and that it is correct.
4. The proved claims of result 8 as a whole: whether every claim the referees accepted stands at `8ff66d4` with its repairs, and whether any issue remains; state each reliance on `arXiv:2611.33433v1`, and check that no statement labeled "proved unconditionally" is about a set of directions not known to be nonempty without that preprint unless it says so.

## Rules for you

- Write only your report, `checks/2026-12-07-open-questions-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
