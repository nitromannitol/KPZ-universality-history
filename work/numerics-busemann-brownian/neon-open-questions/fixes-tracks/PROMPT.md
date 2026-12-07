# Task: fix the mistakes the referees find in the paused proof tracks

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for the log of this task: `work/numerics-busemann-brownian/neon-open-questions/fixes-tracks/`. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Why

`notes/2026-12-06-supervisor-addendum-fix-mistakes.md`, at the repository root, is binding; read it first. Its last item: when the referees of the paused proof tracks report, you fix their mistakes in place of the paused authors. Ahmed has agreed to this. Fixing comes before new research. Tracks 1A, 2 and 3 (`R5` to `R15` in `RESULTS.md`) were written in November 2026 by other agents, who are not running.

## The rule

The rule of `../fixes/PROMPT.md` applies unchanged. Withdrawing a claim or softening its wording is not a fix where a fix is possible. If the claim is true in a corrected form, prove the corrected statement in full, in the document where it was made. If it is false, keep the referee's counterexample or give one, and state what remains true. If a claim of novelty or comparison was rejected, prove the comparison, give the example that shows the statements are not comparable, or state the correct attribution with a locator you checked.

## Where you may write

For each track document a referee has reported on: that document, and a new `corrections-2026-12-07.txt` in the same track folder, with a heading "Round 1, referee <name> of 2026-12-07" and one entry per issue: the issue number and severity, what was wrong, and what you did. Also `fixes-tracks/REPORT.md`, a table with one row per issue (track, document, referee issue, state: fixed with a proof, shown false, could not fix, and where), and `fixes-tracks/log.md`, dated; and `../sources/` and `../sources.md`. Nothing else: not `checkpoint.md`, not other track files, not the shared registry files. No git operations that change state. The rules of `AGENTS.md` and `writing-style.md` apply: label every statement, never reprove a standard fact, cite with checked locators, no evaluative words without proof, no coined names, no em-dashes, one paragraph per line. Compute on `suna` only, at most 8 cores, under `nice -n 10`; never kill, renice or signal a process you did not start.

## The list, in order

1. Now: `checks/2026-12-07-track-3-strip-coalescence-referee.md`, referee N3, on `work/track-3-coalescence/strip-coalescence-lpp.md`, `R13`. Theorem 1 and Proposition 2 are accepted after minor repairs. Theorem 3 is rejected: issue 1 is fatal, its part 3 strip assertion is false for every $h\ge3$, with the referee's proof; issues 2, 3, 5, 6 and 7 are major. State and prove the corrected Theorem 3, keeping the referee's counterexample; restate `RO-14`'s scope as the referee finds it in Claim 4; correct the attribution in Section 3, including the first-passage notes of 2026-12-06 that the referee found.
2. As they appear: `checks/2026-12-07-track-1a-finite-scale-referee.md`, referee N1, on `work/track-1a-curvature/finite-scale-curvature-variance.md`, `R5` to `R7`; and `checks/2026-12-07-track-2-differentiability-referee.md`, referee N2, on `work/track-2-shape-moduli/differentiability-modulus.md`, `R9`.
3. Later reports on `R8`, `R10` to `R12`, `R14` and `R15`, which the supervisor will announce.
4. Repairs to your own reports when their delta checks or referees report: `checks/2026-12-07-h1-testbed-delta-check.md` on `../h1-testbed/REPORT.md`, `checks/2026-12-07-h2-testbed-delta-check.md` on `../h2-testbed/REPORT.md`, and the referees of `../shape-ac/REPORT.md`, recorded as before in each report's corrections file, with a readiness line in `../fixes/REPORT.md`. Do not edit a report while its referee runs.

After each document, write one line in `fixes-tracks/REPORT.md`: "Ready for a delta check: <document>, issues ...". When every item available is done, say so in `fixes-tracks/REPORT.md` and wait for the supervisor.
