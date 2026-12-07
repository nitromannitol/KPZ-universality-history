# Referee brief: delta check of the report on second-order regularity of the shape, result 20

You are an independent referee in a fresh context. A report by an author agent was refereed; the referees accepted its claims after repairs and found major issues. The author has applied the repairs and tried to fix each issue by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `a94fafc` of the repository. Read every file below at that commit, with `git show a94fafc:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls.
2. `N/shape-ac/REPORT.md` in full. The changes are `git diff 1ed6d73 a94fafc -- N/shape-ac/REPORT.md`; the author's list is `N/shape-ac/corrections-2026-12-07.txt`.
3. The referee reports: `checks/2026-12-07-shape-ac-part-1-referee.md`, referee O1, and `checks/2026-12-07-shape-ac-part-2-referee.md`, referee O2, both at `1ed6d73`.
4. Background, accepted by referees, which you may read with their reports listed in `checks/README.md`: `N/power-variance/REPORT.md`, `R19`; `N/all-n-variance/REPORT.md`, `R28`; `N/perturbed-exp/REPORT.md`, `R30`; `N/h1-testbed/REPORT.md`, `R34`.
5. The cited sources in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator.

1. Each of O1's issues, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. O1's issues 1 to 5 are major: (SA11) at line 107; the words "weakest shape hypotheses"; the scope of the secant-stage barrier; the symmetry hypothesis missing from Theorem 1(3), without which it is false; and "refutes the open question of `R19`, Theorem 4(2)". Check the new statements and proofs in full.
2. Each of O2's issues, the same way. O2's issues 1 to 3 are major: the independence claim in Theorem 3(3)(a); the subsequence step in Theorem 3(3)(b); the scope of the obstructions. Check the new text in full, including any new proof of (SA31).
3. Every other line changed since the commit the referees checked: that it lies in the scope the corrections file states, and that it is correct.
4. Result 20 as a whole: whether every claim the referees accepted stands at `a94fafc` with its repairs, and whether any issue remains; state each reliance on `arXiv:2611.33433v1`.

## Rules for you

- Write only your report, `checks/2026-12-07-shape-ac-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
