# Referee brief: delta check of the report on upper bounds for Busemann increments, result 14

You are an independent referee in a fresh context. A report by an author agent was refereed in two parts; the referees accepted every claim after repairs and found twelve major issues. The author has applied the repairs and tried to fix each issue by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `1aa3e82` of the repository. Read every file below at that commit, with `git show 1aa3e82:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls, among them RO-1 and RO-2.
2. `N/busemann-upper/REPORT.md` in full. The changes are `git diff f14572a 1aa3e82 -- N/busemann-upper/REPORT.md`; the author's list is `N/busemann-upper/corrections-2026-12-06.txt`.
3. The referee reports: `checks/2026-12-06-busemann-upper-part-1-referee.md`, referee H1, issues 1 to 18, and `checks/2026-12-06-busemann-upper-part-2-referee.md`, referee H2, issues 1 to 26, both at `f14572a`.
4. Background, accepted by referees, which you may read with their reports listed in `checks/README.md`: `N/power-variance/REPORT.md`, `N/h2-only/REPORT.md` and `N/perturbed-exp/REPORT.md`, Sections 1 and 2. The report also mentions the unrefereed `work/track-3-coalescence/` and `RESULTS.md` `R13` and `R14`: check that nothing from them is used as proved.
5. The cited sources in `N/sources/`, listed in `N/sources.md`. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/` except where named, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator. For every new construction check every property it is said to have.

1. Each of H1's issues 1 to 18, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. H1's major issues 1 to 4, among them the definition of $L_F$ for laws with gaps in the support and the range of $\alpha$ in Theorem 1(4), need the new text checked in full.
2. Each of H2's issues 1 to 26, the same way. H2's major issues 1 to 6 and 22, among them the induction in Obstruction 5, the scope of Obstructions 2 and 4, and the line-exit identity in Theorem 3(3), need the new text checked in full.
3. Every other line changed since `f14572a`: that it lies in the scope the corrections file states, and that it is correct.
4. Result 14 as a whole: whether every claim accepted by H1 and H2 stands at `1aa3e82` with its repairs, and whether any issue remains; state each reliance on `arXiv:2611.33433v1`.

## Rules for you

- Write only your report, `checks/2026-12-06-busemann-upper-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
