# Supervisor addendum, 2026-12-06 22:00 EST: referee everything, keep GitHub organized

Ahmed asked: "Referee all of them please and make sure it is well organized on github". This addendum extends `notes/2026-12-06-suna-supervisor-brief.md`; its standing rules still apply.

## Referee queue

Every proved or conditional claim made by an agent gets a fresh-context referee and, after repairs, delta checks until accepted or rejected. Numerical claims are not refereed as proofs; a referee may check that the scripts reproduce the stated tables. You may now run up to three referees at a time, each in its own `lpp-referee-<name>` session; if the Claude usage limit is hit, drop back to one and note the reset time in `PROGRESS.md`.

1. **Busemann study, open now.** Result 13, Theorem 3, and a delta check of F1's repairs; result 14 in full; result 15 after G2, with a delta check; then every new result of the worker, such as `coalescence-exit/`, as soon as it is finished.
2. **Busemann study, older claims never refereed.**
   - `neon-open-questions/REPORT.md`: Proposition 1.3 and Section 2, including Proposition 2.1, the reduction of the two-leg bound.
   - `codex-universality/REPORT.md`: every proved or conditional claim of Sections A and C. Section B is already refereed.
   - `astra_plan_kpz_threshold.md`: the short proofs behind result 4. `astra_plan_check.md` is not an independent referee report.
   - `kpz_threshold_numerics.md`: the elementary lemma that $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$.
3. **Proof tracks paused since 2026-11-19.** `R5` to `R15` in `RESULTS.md`, from Tracks 1A, 2 and 3, all `CLAIMED`. Referee them only; do not restart the authors. Where a referee asks for repairs, start the author track's repairs only after Ahmed agrees, and record the requests in `PROGRESS.md`. Group the claims so that each referee gets one coherent piece, and use `notes/2026-11-19-assessment-and-handoff.md` for the known audit items.

Order: tier 1 first, then tier 2, then tier 3. A claim is REFEREED only on acceptance by a fresh referee or delta check, as before.

## Organization on GitHub

Keep these true after every round, then commit and push:

- `RESULTS.md`: every result has an `R` number, a one-line statement, its label, its referee status and a link to its entry in `checks/README.md`. Each numbered result in the study README names its `R` number.
- `checks/README.md`: every report and delta check, one line each, with its date, scope, verdict and the commit it checked, grouped by result.
- The root `README.md`: a short table "Results at a glance" with one row per `R` number: one line of statement, label, referee status. Keep the rest of the root README short.
- The study README and the `PROGRESS.md` summary stay short, as you made them this evening.
- Every commit message says what changed and its label. Nothing large or binary enters git.
