# Referee brief: delta check of the repairs to results 3, 4 and 5

You are an independent referee in a fresh context. Three documents of the Busemann study were refereed, and their proved claims accepted after repairs; one issue was major. Their authors are not running; another agent applied the repairs in their place. Your job is to check that every repair was made as asked, to check every changed statement in full, and to check that nothing else changed. You are not that agent, you have no access to its reasoning, and you must not look for it. You write one report covering the three documents, with a separate verdict for each result.

## What to read, and what not to read

The version to check is commit `1f12370` of the repository. Read every file below at that commit, with `git show 1f12370:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian`.

1. `AGENTS.md` and `writing-style.md` at the repository root.
2. Result 3 and result 4: `N/kpz_threshold_numerics.md` and `N/astra_plan_kpz_threshold.md`, with `git diff 3bfbca1 1f12370 -- N/kpz_threshold_numerics.md N/astra_plan_kpz_threshold.md`, the agent's list `N/corrections-2026-12-07-kpz-threshold.txt`, and the referee report `checks/2026-12-07-kpz-threshold-referee.md`, issues 1 to 16; issue 1 is major.
3. Result 5: `N/codex-universality/REPORT.md`, Sections A and C and the opening summary, with `git diff 3bfbca1 1f12370 -- N/codex-universality/REPORT.md`, the agent's list `N/codex-universality/corrections-2026-12-07.txt`, and the referee report `checks/2026-12-07-codex-universality-AC-referee.md`, issues 1 to 11.
4. The sources the changed lines cite. If they are not in `N/neon-open-questions/sources/`, download them to `~/.cache/lpp-referee-sources/`.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/` or `figures/`, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. You may search the web for literature.

## The claims to check

For each document, one verdict per numbered claim.

1. Each repair asked for, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. For issue 1 of the threshold report, check that the hypothesis of the conditional one-point statement is now stated exactly, that the derivation holds under it, and that the text says how strong it is.
2. That no other line changed, and that no changed line claims more than its proof gives. In the plan file only labels and the sentences the referee named should change.
3. Whether every claim accepted in the earlier report still stands at `1f12370`, and whether any issue remains.

## Rules for you

- Write only your report, `checks/2026-12-07-results-3-4-5-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
