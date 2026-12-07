# Referee brief: delta check of the report on (H1) for non-integrable laws, result 19

You are an independent referee in a fresh context. A report by an author agent was refereed; the referees accepted its claims after repairs and found major issues. The author has applied the repairs and tried to fix each issue by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `3beeb5f` of the repository. Read every file below at that commit, with `git show 3beeb5f:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls.
2. `N/h1-testbed/REPORT.md` in full. The changes are `git diff f2aae22 3beeb5f -- N/h1-testbed/REPORT.md`; the author's list is `N/h1-testbed/corrections-2026-12-07.txt`.
3. The referee reports: `checks/2026-12-07-h1-testbed-part-1-referee.md`, referee M1, and `checks/2026-12-07-h1-testbed-part-2-referee.md`, referee M2, both at `f2aae22`.
4. Background, accepted by referees, which you may read with their reports listed in `checks/README.md`: `N/power-variance/REPORT.md`, `R19`; `N/busemann-upper/REPORT.md`, `R29`; `N/coalescence-exit/REPORT.md`, `R31`; `N/testbeds-refereed/REPORT.md`, `R32`.
5. The cited sources in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator.

1. Each of M1's issues, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. M1's issue 1 is major: check the new link between Theorem 1(4) and the telescoped mean, in full, and the scope of the obstruction now drawn.
2. Each of M2's issues, the same way. M2's issues 1 to 6 are major; issue 4 now has a new proof of (H1T18) for every continuous law with $\operatorname{Var}\omega_0>0$ and $\mathbb E|\omega_0|^p<\infty$, $p>2$: check it in full, with every constant.
3. Every other line changed since the commit the referees checked: that it lies in the scope the corrections file states, and that it is correct.
4. Result 19 as a whole: whether every claim the referees accepted stands at `3beeb5f` with its repairs, and whether any issue remains; state each reliance on `arXiv:2611.33433v1`.

## Rules for you

- Write only your report, `checks/2026-12-07-h1-testbed-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
