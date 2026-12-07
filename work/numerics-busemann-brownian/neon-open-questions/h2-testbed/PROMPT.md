# Task: (H2) for a primary testbed at fixed $\varepsilon$, the input the Brownian limit still lacks

Repository: `~/Dropbox/Curr_Projects/LPP` on `suna`. Your folder for this task: `work/numerics-busemann-brownian/neon-open-questions/h2-testbed/`. Relative paths below are relative to this folder. A supervisor, Claude Opus 5.5 in tmux session `lpp-supervisor`, reads your files, commits them and may send you messages; follow its messages as you would this brief.

## Rules (binding)

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root, then `../brownian-limit/REPORT.md`, `../h2-only/REPORT.md`, `../perturbed-exp/REPORT.md`, `../testbeds-refereed/REPORT.md` and `../nonrandom-fluct/REPORT.md`, and the referee reports on each, listed in `checks/README.md`. Treat their findings as binding.
2. Write only inside `h2-testbed/`, plus `../sources/` and `../sources.md`. Put compiled programs and raw output larger than 5 MB under `h2-testbed/.build/`, which git ignores. No git operations that change state.
3. Label every statement and every proof step as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
4. Never reprove a standard fact or a refereed result: cite it with a locator you checked. Before writing a proof, ask whether it is a known theorem in disguise. No evaluative or comparative words such as "sharp", "exact", "complete", "strictly stronger" or "self-contained" unless you prove the comparison; no coined names; no em-dashes; one paragraph per line.
5. A label "proved unconditionally" on a statement about a set of directions that is not known to be nonempty without `arXiv:2611.33433v1` may describe a vacuous statement; say so where it applies, as referee J1 asked.
6. Compute on `suna` only, at most 8 cores, under `nice -n 10`. Never kill, renice or signal a process you did not start. Keep each run under 6 hours and `h2-testbed/` under 5 GB.
7. Keep a dated `log.md`. Create `REPORT.md` and `log.md` within your first half hour and keep `REPORT.md` current, writing in it only what is proved and listing the rest as open.

## Before you start

Apply, as rounds in each report's `corrections-2026-12-06.txt`, the repairs of these referee reports, exactly as written where they give text, and fix each major issue by proof as in `../fixes/PROMPT.md`. For this you may write those reports and corrections files.

1. `checks/2026-12-06-power-variance-fix-check-2.md`, issues 1 to 8, on `../power-variance/REPORT.md`.
2. `checks/2026-12-06-nonrandom-fluct-fix-check.md`, issues 1 to 13, on `../nonrandom-fluct/REPORT.md`; issues 1 and 2 are major.
3. `checks/2026-12-06-all-n-variance-delta-check-2.md`, issues 1 to 7, on `../all-n-variance/REPORT.md`.
4. `checks/2026-12-06-testbeds-refereed-part-1-referee.md`, issues 1 to 12, on `../testbeds-refereed/REPORT.md`; issue 1 is major.

Add one readiness line per report to `../fixes/REPORT.md`. Do not edit `../coalescence-exit/REPORT.md` until its delta check `checks/2026-12-06-coalescence-exit-delta-check.md` appears; when it does, and when `checks/2026-12-06-testbeds-refereed-part-2-referee.md` appears, apply those too, then return here.

## Where things stand

`R17` (result 9): for a bounded law on the diagonal, (H1) and (H2) give the Brownian limit of the Busemann process with $\sigma_B>0$; result 17 carries this to Testbeds 1A, 1B and 2, under the same hypotheses, pending referee J2. (H2) is the point-to-line lower bound $\mathbb E[\mathcal M_{m,\kappa,r_0}]\le -c\,m^{1/3}$ of `../brownian-limit/REPORT.md`, Section 4; `R18` proves it for $\mathrm{Exp}(1)$, through the KPZ fixed point and the proved sign $\mathbb E[\mathrm{TW}_{\mathrm{GOE}}]<0$, and gives its necessary and sufficient form, Theorem 3(3). For the testbeds, `../testbeds-refereed/REPORT.md`, Theorem 7, part 1, gives (H2) for Testbed 1A only for $m$ up to about $\varepsilon^{-3}$, and part 2 proves that monotone upper domination by an affine exponential law cannot reach $m\to\infty$. `R20` and result 17 give non-random fluctuation lower bounds of order $|z|^{1/18}$ only along directions that converge to a direction of curvature.

## The question

Prove, for one primary testbed of `AGENTS.md` at one fixed $\varepsilon>0$, one of the following, in this order of preference:

1. (H2) at the diagonal, as $m\to\infty$.
2. $\text{(H2}_\alpha\text{)}$ for some $\alpha>0$: $\mathbb E[\mathcal M_{m,\kappa,r_0}]\le -c\,m^{\alpha}$ along all large $m$, or along a sequence of $m$ if that is what the proof gives, said so.
3. A fixed-direction power law $g(n\xi)-\mathbb EG_{0,n\xi}\ge c\,n^{\delta}$ at the diagonal or at one fixed direction of curvature.

Theorem 7(2) of result 17 rules out monotone domination. Routes to examine, each to be checked, not trusted: a non-monotone coupling $\omega^\varepsilon=\omega^0+\varepsilon V$ that keeps the $\mathrm{Exp}(1)$ geodesic and controls $\varepsilon\sum V$ along it and the change of the shape function at once; a direct variational bound on the point-to-line maximum using the necessary and sufficient form of `R18`, Theorem 3(3); a two-scale argument in the style of `R20` made to hold along a fixed direction by a symmetry of the diagonal. If every route fails, the deliverable is the exact failing step of each, as a proved obstruction with its scope, and the nearest statement that remains open.

## Deliverable: `REPORT.md`

Verdict first, in one paragraph: what is proved, for which testbed and $\varepsilon$, with which label, and what it gives through `R17` and result 17. Then each theorem with its proof, each step labeled and sourced; a section "Where a referee should push"; and what remains open.
