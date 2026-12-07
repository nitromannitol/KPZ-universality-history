# Research Log: Coalescence exponent above 1/2 for adjacent cocycle geodesics at a direction of curvature

Folder: `work/numerics-busemann-brownian/neon-open-questions/coalescence-exit/`
Started: 2026-12-06

## 2026-12-06 — Setup and prerequisite repairs

1. Read `AGENTS.md`, `writing-style.md`, `README.md`, `RESULTS.md`, `RULED-OUT.md`, `../busemann-upper/REPORT.md` (in full), `../power-variance/REPORT.md` (Sections 1 to 4), `../all-n-variance/REPORT.md` (Sections 1 to 3 and 7), `work/track-3-coalescence/strip-coalescence-lpp.md`, `work/track-3-coalescence/unrestricted-coalescence-lpp.md`, and the referee reports `checks/2026-12-06-power-variance-part-1-referee.md`, `checks/2026-12-06-power-variance-part-2-referee.md`, `checks/2026-12-06-power-variance-delta-check.md`, and `checks/2026-12-06-all-n-variance-part-1-referee.md`.
2. Applied all 22 issues (Issues 1 to 22) of Referee F1 to `../all-n-variance/REPORT.md` without modifying any mathematics in Section 4, and recorded all 22 repairs in `../all-n-variance/corrections-2026-12-06.txt`.
3. Created initial `log.md` and `REPORT.md`.

## Initial research plan

Goal: For one fixed non-integrable law (such as $\mathrm{Unif}[0,1]$, or a primary testbed of `AGENTS.md`: $\mathcal N(0,1)$ or $\mathrm{Exp}(1)+\varepsilon V_v$) and one direction $\xi_*=(t_*,1-t_*)$ of curvature ($t_*\in\mathcal E_{\mathrm{curv}}(F)$), investigate unconditionally $\mathbb P(|\Gamma_0^{\mathrm{left}}\triangle\Gamma_{e_1}^{\mathrm{left}}|>r)\le A r^{-\alpha}$ for some $\alpha>1/2$ (or $\mathbb E[\sqrt{|\Gamma_0^{\mathrm{left}}\triangle\Gamma_{ne_1}^{\mathrm{left}}|}]\le C n^{1-\beta}$ for some $\beta>0$, which is the exact input needed by `../busemann-upper/REPORT.md`, Theorem 1(4) to prove (U2) and all-$n$ power-law Busemann variance lower bounds).

Ordered routes to investigate:
- **Route A (Pimentel duality and stationary exit points):**
  1. Download and check Pimentel, *Duality between coalescence times and exit points in last-passage percolation models*, Ann. Probab. 44 (2016), `arXiv:1307.7769`, and check `arXiv:1510.00860v3` (Georgiou–Rassoul-Agha–Seppäläinen, *Geodesics and the competition interface for the corner growth model*) and `arXiv:1911.03792v4` (Seppäläinen–Shen).
  2. Determine for general i.i.d. weights with stationary cocycle $B^{\xi_*}$:
     - What is the exact dual weight field $\check\omega$ / dual geodesic tree $\Gamma^{*,\xi_*}$? (Wait: in GRS `arXiv:1510.00860v3`, the dual weights are $\check\omega_{x^*} = \min(B^{\xi_*}(x,x+e_1), B^{\xi_*}(x,x+e_2))$? Wait—let's check the exact definition in `geodesics.pdf`! In GRS, the dual weights are $\check\omega_x := B(x-e_1,x) \wedge B(x-e_2,x)$! Crucially, in Exponential LPP, Burke's theorem implies that $\check\omega$ is AGAIN i.i.d. $\mathrm{Exp}(1)$! For a general non-integrable law $F$, what is the law of $\check\omega$? By Chaumont–Noack / stationary queueing characterization, $\check\omega$ is NOT i.i.d. outside the integrable class, Wait—is it even equal in distribution to $\omega$ marginally?! Let's check!)
     - Wait: even if $\check\omega$ is NOT i.i.d., what IS the competition interface / dual geodesic identity? Wait: in GRS `arXiv:1510.00860v3`, there is a direct relation between the dual geodesic tree built from $B^{\xi_*}$ (using the SAME stationary cocycle $B^{\xi_*}$ reversed!) and the coalescence time of $\Gamma_0$ and $\Gamma_{e_1}$! Let's check what happens to the stationary exit point $Z_N$ of the dual/primal stationary model!
     - Check whether planar duality + translation invariance alone relates $\mathbb P(\text{coalescence of }\Gamma_0,\Gamma_{e_1} > N)$ to $\mathbb P(Z_{\mathrm{exit}} > k)$ (or $\mathbb E[\text{something}]$) for a stationary LPP model with boundary $B^{\xi_*}$, and what happens when the dual bulk weights are $\check\omega$ instead of i.i.d. $\omega$!
     - Also check: what power bound $O(n^\xi)$ ($\xi < 1$) on the exit point of the stationary model with boundary $B^{\xi_*}$, or on the transversal fluctuation of the cocycle geodesic $\Gamma_0^{\xi_*}$, follows from curvature at $\xi_*$ through Newman–Piza and the bounds of R19 (`power-variance` and `all-n-variance`)? Wait: does curvature at $\xi_*$ unconditionally give a two-scale bound on exit points, or an all-$n$ bound?
- **Route B (Quantitative Ahlberg–Hoffman / Dembin–Elboim–Peled / R14 coalescence):**
  1. Check `work/track-3-coalescence/unrestricted-coalescence-lpp.md` (R14) carefully, especially Obstruction 2 of `../busemann-upper/REPORT.md` which refuted Step 3 (`(UC13)`) of R14 from single-direction quadratic exposure `(UC2)` alone!
  2. Can R14's Theorem 2 (exponent $1/4$) be repaired at a direction of curvature $t_* \in \mathcal E_{\mathrm{curv}}(F)$ (or for cocycle geodesics $\Gamma^{\xi_*}$)? Wait: why did Step 3 fail? Because `UC2` only gives curvature at ONE direction $u_*$, so a geodesic from $0$ to $z$ can have intermediate subsegments with slope away from $u_*$ on an affine facet without paying deficit! Does Theorem 2's proof even NEED `(UC13)` on ALL subsegments, or only that the geodesic takes $\ge \delta_* \ell$ up-steps and right-steps on windows of length $\ell$?! Wait: let's check that carefully!
  3. Can we push beyond $1/4$ or even above $1/2$ using a different coalescence mechanism (e.g., Pimentel duality + exit-point bounds, or stationary LPP variance / exit-point estimates, or Ahlberg–Hoffman)?
- **Route C (Obstructions and exact scopes if $\alpha > 1/2$ is blocked):**
  1. Prove the best unconditional coalescence exponent and exit-point / transversal fluctuation bounds available.
  2. Prove explicit obstructions showing exactly where each route stops (e.g. non-i.i.d. dual weights $\check\omega$ outside integrable laws, the exact exponent relation between exit-point fluctuation $\xi$ and coalescence $\alpha$, the gap between single-direction curvature and uniform curvature, etc.).
