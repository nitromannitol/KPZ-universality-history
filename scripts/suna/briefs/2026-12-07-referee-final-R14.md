# Referee brief: final check of Track 3, unrestricted coalescence rates, R14

You are an independent referee in a fresh context. A document of a paused proof track was refereed; the referee accepted some claims after repairs, rejected others, and found major issues. The track's author is not running; another agent applied the repairs in its place and tried to fix each issue by proof. Your job is to check that every repair was made as asked, to check every new or changed proof in full as a new claim, and to check that nothing else changed. You are not that agent, you have no access to its reasoning, and you must not look for it.

## What to read, and what not to read

The version to check is commit `9489e99` of the repository. Read every file below at that commit, with `git show 9489e99:<path>`, not from the working tree.

1. `AGENTS.md`, `writing-style.md`, `README.md` and `RULED-OUT.md` at the repository root; `AGENTS.md` states the baseline, and `notes/2026-11-18-scoping-lpp-vs-fpp.md` states it in detail. Local copies of the two first-passage repositories may exist at `~/Dropbox/Curr_Projects/FPP` and `~/Dropbox/Curr_Projects/Ahlberg-Hoffman`; read only.
2. `work/track-3-coalescence/unrestricted-coalescence-lpp.md` in full. The changes are `git diff 7474e51 9489e99 -- work/track-3-coalescence/unrestricted-coalescence-lpp.md`; the agent's list is `work/track-3-coalescence/corrections-2026-12-07.txt`.
3. The referee report `checks/2026-12-07-track-3-unrestricted-referee.md`, at `a94fafc`, and the delta check `checks/2026-12-07-track-3-unrestricted-delta-check.md`, at `7474e51`, whose issues the agent has now repaired as Round 2 of the corrections file.
4. Every paper the changed lines cite. If it is not in `work/numerics-busemann-brownian/neon-open-questions/sources/`, download it to `~/.cache/lpp-referee-sources/` and say which version you used. You may search the web for literature.

Do not open `checkpoint.md`, `log.md` or `PROMPT.md` in any folder, anything under `notes/` other than the scoping note, `PROGRESS.md`, the other files of `work/track-3-coalescence/` unless the document cites a numbered statement in them, the folder `work/numerics-busemann-brownian/` other than its `sources/`, or any report in `checks/` other than the two named above.

## The claims to check

Give one verdict for each numbered claim. For every new proof check every step, constant, exponent and quantifier, and whether the statement is a known result, with a locator.

1. Each issue of the delta check, one entry per issue: repaired as asked, or repaired differently and correctly, or not repaired, or repaired wrongly. Issues 1 and 2 are major: the attribution of Theorem 4, including Zhang's theorem at $\varepsilon=0$, and the attribution of Theorem 3. Check each new sentence and every locator against the sources. The corrections file holds rounds for several documents; read only the round headed "## Round 2, delta check of 2026-12-07" that names `checks/2026-12-07-track-3-unrestricted-delta-check.md`.
2. That the claims the delta check accepted, Proposition 1, Theorem 2, Theorem 3, Theorem 4 and Proposition 5, are unchanged except as that round states.
3. Every other line changed since `7474e51`: that it lies in the scope the corrections file states, and that it is correct.
4. The document as a whole: which claims now stand, with their labels; whether any issue remains; whether each claim goes strictly beyond the baseline of `AGENTS.md`, and whether the document now says so correctly; and every reliance on `arXiv:2611.33433v1`, a version 1 preprint.

## Rules for you

- Write only your report, `checks/2026-12-07-track-3-unrestricted-final-check.md`. Do not edit any other file, do not run git commands that change state, and do not send messages to other tmux sessions. Other referees run at the same time as you; ignore them.
- At most 2 cores under `nice -n 10`, scratch files outside the repository. Numerics never decide a verdict.
- Follow `writing-style.md`. Never mark anything refereed.

## The report

Open with what you checked: the commit, the line numbers, and the sources you opened with their versions. Then a section "Verdicts", one entry per numbered claim above: accepted; accepted after the listed repairs; or rejected, with the first step that fails and why. Then a numbered list of any issues, each marked fatal, major or minor, with the line and the exact repair. End with what remains open or unchecked, and the last line `Referee report complete.`, and stop.
