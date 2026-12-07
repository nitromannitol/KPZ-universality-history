# Power-law lower bounds on the Busemann variance for perturbed exponential and Gaussian weights

Verdict (working draft — proofs and source checks in progress). We extend the unconditional two-scale power-law lower bound `R19` of `../power-variance/REPORT.md` to the primary unbounded testbeds of `AGENTS.md`: (1) perturbed exponential weights $\omega_v = \omega_v^0 + \varepsilon V_v$ with $\omega_v^0 \sim \mathrm{Exp}(1)$, $V_v$ bounded, and fixed $\varepsilon > 0$ (unconditionally for each fixed direction of curvature $t_* \in \mathcal E_{\mathrm{curv}}(F)$, with nonemptiness of $\mathcal E_{\mathrm{curv}}(F)$ resting on the version 1 preprint `arXiv:2611.33433v1`, Theorem 2.1); and (2) perturbed exponential weights with $V_v \sim \mathcal N(0,1)$ and standard Gaussian weights $\omega_v \sim \mathcal N(0,1)$ (conditional on the almost sure existence and $L^1$ mean-gradient property of the directional Busemann limit $B^{\xi_*}$, with no other step failing). Full statements, exact hypotheses, source checks, proofs, and numerical checks are being assembled below.

## Status

- Before-you-start E2 repairs to `../nonrandom-fluct/REPORT.md` and `../nonrandom-fluct/corrections-2026-12-06.txt`: completed.
- Source verification (`martin_shape`, `cocycles`, `geodesics`, `shape`, `bates_chatterjee`, `adh_50years`, concentration references): in progress.
- Full proofs of Theorems 1, 2, 3 (and Lemma 3.1 / Lemma 4.1) for Testbeds 1A, 1B, and 2: pending source verification.
- Pre-registered numerical checks: pending.
