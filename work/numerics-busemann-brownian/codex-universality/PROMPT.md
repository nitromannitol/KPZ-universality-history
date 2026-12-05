# Task: does KPZ universality hold for i.i.d. planar LPP with more than five moments, or does the dependence of the Busemann increments break it?

Repository: `/Users/ahmedbou-rabee/Dropbox/Curr_Projects/LPP`. Your folder (current directory): `work/numerics-busemann-brownian/codex-universality/`.

## Rules (binding)

1. First read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md` and `RULED-OUT.md` at the repository root.
2. Write only inside this folder. Do not edit anything else. That includes the registry files `README.md`, `RESULTS.md`, `RULED-OUT.md` and `PROGRESS.md`, and the files in the parent folder. If you need to change existing code, copy it here first. No git commits and no other git operations that change state.
3. Label every statement as proved, conditional (say on what), heuristic or numerical. Numerics never prove anything. Never mark your own work refereed.
   - A claimed failure of universality must state its exact hypotheses and scope.
   - A refutation needs a proof or an explicit counterexample.
4. Never reprove a standard fact.
   - Cite it with a locator (theorem, section or equation, and the arXiv version) that you checked by opening the source.
   - If you have not checked a reference, write "not checked" instead of citing it.
   - Never invent names for arguments or objects that the literature does not name.
5. Writing style:
   - no em-dashes;
   - no coined terms;
   - no parentheses used to explain.
6. Compute only on this Mac, using at most 8 cores in total.
   - Do not ssh to `suna` or `work-comp`; they are running other jobs.
   - Never kill, renice or signal a process you did not start. Two long-running Python 3.8 jobs of the user (`sweep.py`) are on this machine.
   - Keep each run under 6 hours of wall clock, and time a short run before any long one.
   - Keep the total disk use of this folder under 20 GB.
7. Python:
   - `python3`, which is Anaconda with numpy 1.18, scipy and matplotlib;
   - `/usr/bin/python3`, which has numpy 2.0.
   - The C code compiles with `cc -O3 -march=native`.
8. Keep a dated running log in `log.md`. Before each run, write the prediction you are testing and what outcome would refute it. The final deliverable is `REPORT.md`.

## Statements under test

Planar directed LPP with i.i.d. nonnegative weights `w`, law `F`, tail `Fbar(s) = P(w > s)`, diagonal direction:

- **(U1)** `(T_n - g n) / (c n^(1/3))` converges in law to Tracy-Widom GUE for some `c > 0`, where `T_n = L((1,1),(n,n))`.
- **(U2)** The horizontal Busemann increments in the diagonal direction have a Brownian limit with finite positive diffusivity. Centered `B((0,0),(floor(nt),0))`, scaled by `n^(-1/2)`, converges to `sigma_B W` with `0 < sigma_B < infinity`, and `Var B((0,0),(n,0)) ~ sigma_B^2 n`.
- **(U3)** The transversal fluctuation exponent is `2/3`.

**Main question.** For laws with more than five moments, and more generally for laws with `s^5 Fbar(s) -> 0`, does any of (U1) to (U3) fail? In particular, can the dependence of the Busemann increments break (U2), or (U1)?
- **Positive dependence.** Log-convex and heavy-tailed laws give positively correlated increments.
- **Negative dependence.** Log-concave laws and Bernoulli laws give negatively correlated increments.

Find a real failure with its exact scope, or rule one out as far as proof and this machine allow.

## What is already known here (numerical unless labeled; nothing is refereed)

Read `../kpz_threshold_numerics.md` in full. Other material:
- **Figures:** `../figures/fig8_laws.png` (dependence sign by law), `fig12_threshold.png`, `fig13_gain_collapse.png`.
- **Code:**
  - `../busemann_ring.c`: stationary Busemann increments by the LPP recursion on a periodic row. The header gives the usage and the laws it supports.
  - `../ringlib.py`: spectral density, covariances and jackknife errors.
  - `../heff_scan.py`: local Hurst exponent.
  - `../laws_figure.py`
  - `../planar_p2p.c`: point-to-point LPP with paired clipped copies.
  - `../clipgain.py`, `../onepoint_tail.py`
  - `../laws.py`: samplers and exact tail quantities.
- **Data:** ring outputs and point-to-point summaries in `../data/`.

**Busemann increments, rings with L = 1024 to 4096.** `C(k)` is the covariance of increments `k` apart, and `sigma_B^2 = sum_k C(k)`.
- **Exp(1).** The increments are i.i.d. This is classical; on the ring the law is Dirichlet, and the simulations match it.
- **Log-concave densities:** N(0,1), U[0,1], Exp(1)+N(0,1), Gamma(k) with k > 1.
  - `C(k) ~ -c k^(-2.0 +- 0.1)` for `k >= 8`.
  - `sigma_B^2 / Var I_0` is 0.49 to 0.80.
  - The local Hurst exponent is 1/2 out to n = 2048.
- **Log-convex densities:** Gamma(k) with k < 1, hyperexponential, Weibull(1/2), Pareto.
  - The correlations are positive.
  - `sigma_B^2 / Var I_0` is about 1.21 for Pareto(10), 1.54 for Pareto(6) and 1.67 for Weibull(1/2), and the spectra level off.
  - Lognormal(1) is about 2.1 and still rising slowly.
  - Pareto(4.5) does not level off: `S(q)` grows like `-0.3 ln q`, and `C(k) ~ 0.12 Var I_0 / k` for k = 16 to 64.
- **Sign rule.** Across 17 laws, every log-concave density gives negative correlation, every log-convex density gives positive correlation, and Exp(1) gives zero. Of the laws that are neither, lognormal is positive and Bernoulli negative. This is a numerical observation with no mechanism and no proof.
- **Bernoulli(p) just below the oriented site percolation threshold**, which is about 0.7055. At p = 0.7, `C(1)/C(0) = -0.28` and `sigma_B^2 / Var I_0` is about 0.011.
- **Heuristic for the `k^(-2)` tail.** Geodesics from two adjacent points stay apart to distance r with probability about `r^(-2/3)`. For the increments at 0 and k to share randomness, both pairs must stay apart to distance `k^(3/2)`, giving about `k^(-1)` each and `k^(-2)` together.
- **Below alpha = 5.** The Busemann local Hurst exponent matches the Flory value `3/(1+alpha)`, for example for Pareto(4.5).
  - Note: `2H - 2 = (4 - 2 alpha)/(1 + alpha)` equals `-1` exactly at alpha = 5. So at the `s^-5` tail a `1/k` covariance tail, and `Var B ~ n log n`, is a live possibility. Settle it.

**Heavy tails and the point-to-point observables** (details in the note):
- **Clip gain.** `G_n = E[T - T_clip]/n^(1/3)` at cap `m + 2 s n^(1/3)` grows like `n^((5-alpha)/3)`.
  - It is flat at about 0.30 for the exact `s^-5` tail from n = 256 to 32768.
  - Its standard deviation is also flat, at about 0.66.
  - Above alpha = 5 it decays.
- **Proved (elementary, in the note):** `Pi_n = n^(4/3) E(w - c_n)_+ -> 0` if and only if `s^5 Fbar(s) -> 0`.
- **Below alpha = 5**, Flory exponents. They are cited in the note with checked locators.
- **At alpha = 5**, a non-Tracy-Widom one-point law is only conditional, on a two-leg lower bound (Section 5 of the note).
- **Lognormal laws** are long crossovers, explained by the effective tail exponent at the cap.

Results still pending elsewhere (suna n = 16384; work-comp rings at L = 65536) are not available to you. Do not wait for them.

## Subquestions

**(a) Positive dependence.**
- Derive, as a heuristic from the large-weight mechanism, the tail of `C(k)` as a function of alpha for a tail `s^(-alpha)`. One example of the mechanism is a large weight shared by the geodesics from 0 and from k.
- Say where `C(k)` stops being summable: at alpha = 5, or somewhere else? Is there a log correction at alpha = 5?
- Test this with rings on a few laws, chosen so that the predicted differences are several standard errors:
  - the exact `s^-5` tail with an Exp bulk (the law `plog0` / `ptail5` of `../laws.py`; add it to a copy of the ring code if it is missing);
  - Pareto(5.5) and Pareto(6);
  - an Exp bulk with an `s^-5.5` or `s^-6` tail;
  - Weibull(1/2).
- Use larger L and more rows for fewer laws.
- If some law with more than five moments has non-summable `C(k)`, or `Var B` growing faster than linearly, that is a failure of (U2). State it with its scope.

**(b) Negative dependence.**
- Can negative dependence force `sigma_B = 0`, so that `Var B = o(n)`, for a law with more than five moments whose diagonal direction is not on a flat edge of the limit shape?
- What happens as Bernoulli p increases to the oriented percolation threshold? Does `sigma_B^2 / Var I_0` go to 0, and how?
- Find the known theorems on flat edges for directed LPP or oriented percolation, for laws with an atom at the top of the support. Check their locators. Then state precisely what they imply for (U1) to (U3) in directions inside the flat edge and at its boundary.
- Can negative dependence change the one-point law in (U1) rather than only `sigma_B`?

**(c) Other mechanisms** with all moments finite:
- atoms;
- bounded support;
- lattice laws;
- laws that are neither log-concave nor log-convex.

Say which are known exceptions, with references, and which are open.

## Deliverable: `REPORT.md`

- **Verdict first, in one paragraph.** For laws with more than five moments, is there a real failure of (U1), (U2) or (U3)?
  - If yes: the exact law class, the statement that fails, the evidence label and the scope.
  - If no: the strongest evidence, and exactly what remains open.
- **One section each for (a), (b) and (c)**, with:
  - heuristic derivations;
  - falsification tests whose predictions were recorded in `log.md` before the run;
  - results with error bars;
  - literature with checked locators.
- PNG figures, and the scripts that regenerate every figure and table.

Work until you have a decisive answer or have exhausted what this machine can do in reasonable time. Update `REPORT.md` as you go, so a partial answer exists at every stage.
