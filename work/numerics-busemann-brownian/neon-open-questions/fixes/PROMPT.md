# Task: fix the mistakes the referees found in your reports

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for the log of this task: `work/numerics-busemann-brownian/neon-open-questions/fixes/`. Relative paths below are relative to `work/numerics-busemann-brownian/neon-open-questions/`. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Why

Ahmed: "The neon agent needs to FIX the mistakes that it found." The binding text is `notes/2026-12-06-supervisor-addendum-fix-mistakes.md` at the repository root; read it first. Fixing comes before new research. Park `testbeds-refereed/` now: write its current state into its `REPORT.md` and `log.md`, with what is proved, labeled, and where you stopped, then start this task.

## The rule

Withdrawing a claim or softening its wording is not a fix where a fix is possible.

- If the claim is true in a corrected form, prove the corrected statement in full, in the report where the claim was made.
- If the claim is false, give the counterexample, and state what remains true.
- If an obstruction was rejected because its example is not mixing, or for another flaw, build a correct example, or prove that none exists.
- If a claim of novelty, strength or comparison was rejected, either prove the comparison, or give the example that shows the two statements are not comparable, or state the correct attribution with a locator you checked.

Record each fix in that report's `corrections-2026-12-06.txt`, under a heading "Round N, fixes of 2026-12-06", with the referee report and issue number, what was wrong, and what you did: proved the corrected statement, gave a counterexample, or could not fix it, with the exact step where you stopped. Then write one line in `fixes/REPORT.md`: "Ready for a delta check: <report>, items ...". Every fix will be checked by a fresh referee.

## Rules (binding)

1. The rules of `AGENTS.md` and `writing-style.md` apply: label every statement as proved, conditional, heuristic or numerical; never reprove a standard fact; cite with checked locators; no evaluative words without proof; no coined names; no em-dashes; one paragraph per line.
2. For this task you may write the `REPORT.md` and `corrections-2026-12-06.txt` of the reports named below, `sources/` and `sources.md`, and `fixes/`. Nothing else. No git operations that change state.
3. Compute on `suna` only, at most 8 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start.
4. Keep `fixes/log.md` current, and `fixes/REPORT.md` as a table: item, report, referee issue, state (fixed with a proof, shown false, could not fix), where.

## The list

Take the items in this order. For each, first read the referee report and your `corrections-2026-12-06.txt` to see how it was handled; where the claim was only dropped or relabeled, attempt the fix. The referee reports are listed, one line each, in `checks/README.md` at the repository root.

1. Result 9, `brownian-limit/REPORT.md`. (a) Remark 4.1, the extension to Gaussian weights, found false as written by referee B: referees G1 and G2 of `perturbed-exp/` have since accepted existence of Busemann limits for Gaussian weights, and the inputs of the bounded proof for these weights; state and prove the correct Gaussian version, or the exact step that fails. (b) The paragraph on (H2) for Exp(1), which rested on numerics: `h2-only/REPORT.md`, Theorem 3, now proves (H2) for Exp(1); make the paragraph cite that proof and label it.
2. Result 10, `h2-only/REPORT.md`. (a) Theorem 4, part 2: the sequence shared one phase and was not mixing; it is now stated for stationary ergodic sequences, with mixing left open. Build a mixing example with the same properties, or prove that no mixing sequence has them. (b) Theorem 4, part 4, now a heuristic remark: prove it, or give the counterexample. (c) The claim, in Theorem 3, part 3, to isolate necessary and sufficient inputs, found unproved by referee C1: prove necessity, or show it fails. (d) The novelty claims for the negatively associated case: check that the attributions are now correct.
3. Result 11, `power-variance/REPORT.md`. (a) Theorem 4, part 4: the process is not mixing; build a mixing example or prove none exists. (b) The removed claims that (U1), (U2) and (U3) are weaker than (H1) and (H2): prove each comparison, or give an example showing the hypotheses are not comparable. (c) Lemma 4.1, part 1, now restricted to a cone: check whether the statement near the axes is true, and prove it or give the counterexample.
4. Result 12, `nonrandom-fluct/REPORT.md`. (a) Theorem 1: the faster angular rate first stated was not proved; prove it, or show that the method cannot give it. (b) The comparison claims of Section 4, removed: prove them or show incomparability. (c) Theorem 4, parts 1 and 4(a), rejected as obstructions and now remarks: prove each as an obstruction to a precisely stated route, or show why it is not one. (d) The comparison with Hassler and Nakajima: state precisely what is new, if anything, with locators.
5. Result 13, `all-n-variance/REPORT.md`. The words "sharp", "exact" and "strictly strengthen" rejected by referee F1: for each, prove the sharpness or the comparison, for example that the exponent $1/8$ cannot be improved by the method, or state precisely what holds. Add the findings of referee F2 when its report `checks/2026-12-06-all-n-variance-part-2-referee.md` appears.
6. Result 15, `perturbed-exp/REPORT.md`. (a) Remark 3.1: apply G2's replacement, and then prove Lemma 4.1, part 2, at Lebesgue-almost every direction under the assumption at every direction, or show what fails. (b) The identification step that G1 wrote out: check that it is in the report in full.
7. Results 14 and 16, `busemann-upper/REPORT.md` and `coalescence-exit/REPORT.md`: the reports of referees H1, H2, I1 and I2 as they appear in `checks/`; fix each issue they raise in the same way.
8. Later, when the referees of the paused proof tracks report, `RESULTS.md` `R5` to `R15`: the supervisor will send you their issues; you will then fix them in place of the paused authors, writing only a `corrections-<date>.txt` and the corrected files in the track's folder.

When every item is done or stuck, say so in `fixes/REPORT.md` and return to `testbeds-refereed/`.
