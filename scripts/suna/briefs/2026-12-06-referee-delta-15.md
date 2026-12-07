# Referee brief: delta check of the report on perturbed exponential and Gaussian weights, result 15

You are an independent referee in a fresh context. A report by an author agent was refereed; the referees accepted its claims after repairs and rejected some wording. The author has applied the repairs and tried to fix the rejected points by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not the author, you have no access to the author's reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `cd00e94` of the repository. Read every file below at that commit, with `git show cd00e94:<path>`, not from the working tree. Write `N` for `work/numerics-busemann-brownian/neon-open-questions`.

1. `AGENTS.md`, `writing-style.md` and `RULED-OUT.md` at the repository root; `RULED-OUT.md` holds controls, among them RO-1 and RO-2.
2. `N/perturbed-exp/REPORT.md` in full. The changes are `git diff 0f8e384 cd00e94 -- N/perturbed-exp/REPORT.md`; the author's list is `N/perturbed-exp/corrections-2026-12-06.txt`, with one section for each referee and a section "Round 3, fixes of 2026-12-06".
3. The referee reports: `checks/2026-12-06-perturbed-exp-part-1-referee.md`, referee G1, and `checks/2026-12-06-perturbed-exp-part-2-referee.md`, referee G2, both at `0f8e384`.
4. Background, accepted by referees, which you may read with their reports listed in `checks/README.md`: `N/power-variance/REPORT.md`, `N/REPORT.md`, Section 1, and `N/brownian-limit/REPORT.md`, Sections 1 and 2 and Remark 4.1.
5. The cited sources in `N/sources/`, listed in `N/sources.md`, among them arXiv:1908.09040v3, arXiv:2507.08757v2 and arXiv:1810.03580v2. Check every new or changed locator against the source.

Do not open `log.md` or `PROMPT.md` in any folder, `code/`, `data/`, `figures/` or `.build/`, `N/fixes/`, the subfolders of `N` not named above, the other agent folders under `work/`, `PROGRESS.md`, `RESULTS.md`, the study README, or reports in `checks/` other than those named above. If you need a paper that is not in `N/sources/`, download it to `~/.cache/lpp-referee-sources/`, outside the repository, and say which version you used. You may search the web for literature.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant and locator, and whether the statement is a known result, with a locator. For every new construction check every property it is said to have.

1. Each of G1's issues, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. G1's major issue, the identification of the Busemann limit with the cocycle of arXiv:2507.08757v2, Step 1 of Theorem 1: check the three substeps in full.
2. Each of G2's issues 1 to 10, the same way. Issue 1, Remark 3.1, is major.
3. The author's new proof in Remark 3.1, Round 3: the statement, under the assumption that the point-to-point Busemann limit exists at every direction, of Lemma 4.1(2) at Lebesgue-almost every direction, or whatever the text now states. Check every step and every input, and whether it is known.
4. Every other line changed since `0f8e384`: that it lies in the scope the corrections files state, and that it is correct.
5. Result 15 as a whole: whether every claim accepted by G1 and G2 stands at `cd00e94` with its repairs, and whether any issue remains; state each reliance on arXiv:2611.33433v1 and on arXiv:2507.08757v2.

## Rules for you

- Write only your report, `checks/2026-12-06-perturbed-exp-delta-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
