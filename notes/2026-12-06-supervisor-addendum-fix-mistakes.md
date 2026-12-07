# Supervisor addendum, 2026-12-06 22:20 EST: the author fixes the mistakes the referees found

Ahmed: "The neon agent needs to FIX the mistakes that it found". This extends `notes/2026-12-06-suna-supervisor-brief.md` and `notes/2026-12-06-supervisor-addendum-referee-all.md`.

## Priority for `lpp-neon`

Fixing comes before new research. When neon finishes the step it is on now, it parks its current task and fixes, in its own reports, every mistake a referee found. Withdrawing a claim or softening its wording is not enough where a fix is possible:

- If the claim is true in a corrected form, prove the corrected statement in full.
- If the claim is false, give the counterexample, and state what remains true.
- If an obstruction was rejected because its example is not mixing, or for another flaw, build a correct example or prove why none exists.
- Record each fix in the task's `corrections-<date>.txt`, with the referee's issue number, then ask for a delta check.

Go through every report in `checks/README.md`, starting with the items rejected or downgraded there:

1. Result 9: Remark 4.1, the extension to Gaussian weights, false as written; the step on (H2) for Exp(1) that rested on numerics.
2. Result 10: Theorem 4, parts 2 and 4, whose sequences are not mixing; the claims of novelty.
3. Result 11: Lemma 4.1, part 1, repairable away from the axes; Theorem 4, part 4, not mixing; the claims that (U1) to (U3) are weaker than (H1) and (H2).
4. Result 12: the comparison claims; Theorem 4, parts 1 and 4(a), as obstructions; the stated rate in Theorem 1, which is $N^{-1/9}$ up to logarithms.
5. Result 13: the evaluative wording of the summaries.
6. Result 15: Remark 3.1, which claims more than its assumption gives, and the identification step that referee G1 wrote out.
7. Every repair still pending: the grammar repair of result 11, the six locator and wording repairs of result 12, and any new referee reports on results 13 to 16.

For each item, check first how it was handled; where a claim was only dropped, attempt the fix.

## The paused proof tracks

When the tier-3 referees of `R5` to `R15` find mistakes, Ahmed's go-ahead is given: neon fixes them, taking the place of the paused authors. For that work it may write in the track's folder, only a `corrections-<date>.txt` and the corrected files, and it follows the same rule: prove the corrected statement, or give the counterexample. Delta checks follow as usual.

## Records

Keep a list, in the `PROGRESS.md` summary, of every mistake found and its state: fixed with a proof, shown false, or open. Commit and push each round.
