# C1 checkpoint · 2026-12-11 22:36 UTC

## Open list

1. Decide the Brownian Busemann limit for one explicit nonintegrable i.i.d. law with a finite moment above five and top atom mass below directed percolation criticality. Use an interior direction outside every flat edge. A yes requires the stated functional limit in D[0,1] with finite positive diffusivity. A no requires a rigorous failure as specified in the addendum.
2. For the recorded multiscale program, resolve a one-scale missing estimate listed in `inputs/PROGRESS.md`, “The primary goal”. The recorded estimates include one-sided adjacent-block covariance with exponent below 1/4 for nondegeneracy, two-sided adjacent-block decorrelation for diffusivity convergence, or Gordin's condition for the functional limit. Check the direction and integrability conditions for the selected law. Use `R37` and `R38` with the status and limitations in the registry.

**Current statement.** Take i.i.d. uniform weights on $[0,1]$. Let $t_*$ be the smallest maximizer of $f(t)+(t-1/2)^2$ for $f(t)=g(t,1-t)$, and $\xi=(t_*,1-t_*)$. For centered $S_n=B^\xi(0,ne_1)-n\mu_1$ the target is the Brownian functional limit with $0<\sigma_B<\infty$. Both items open.

**First unsupported step.** Prove for one $A<\infty$ and $0\leq\gamma<1/4$ that $\operatorname{Cov}(S_m,S_{m+n}-S_m)\geq -A(m+n)^\gamma$ for *every* $m,n\geq1$. See R37 §§1, 9 and handoff, and `inputs/PROGRESS.md` under The primary goal. Two-sided convergence and the functional limit still need further input.

**Next.** Bound the covariance of the conditional means in [05, (B4)](results/05-slab/proof.md) by exploiting the ordered exits in 07 and the averaged identity in 08. Check extensions in the seven parallel folders before using their conclusions. Preserve attempts in [log.md](log.md).

## Ready for audit

All results here are author claims pending independent review. The [author check of 01–04](checks/whole-proofs-01-04.md) and [hashes](checks/whole-proofs-01-04.sha256) restrict (V2) to its all-length conclusion and (P2) to subsequences. R37 has a partial T1 review only and R38 has no completed review. Neither is used as a theorem.

| Proof | Scope and main inputs |
|---|---|
| [01-moments](results/01-moments/proof.md) | Theorem 1, Corollary 2. Stretched exponential tails and the uniform-law prerequisites. Uses [R19](inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md) Lemma 4.1(1) (PV16), [item 3](inputs/checks/2026-12-06-power-variance-fix-check.md), GRS arXiv:1510.00859v2 Theorems 3.1 and 5.2, JRS preprint arXiv:2611.33433v1 Theorem 2.1. |
| [02-variance](results/02-variance/proof.md) | Theorem 1, $v(N)\geq c(N/\log(2N))^{1/3}$ every $N$. Uses 01 (M3), direction and moments. |
| [03-exits](results/03-exits/proof.md) | Theorem 1, $\limsup v(n)/n^\beta=\infty$ for $\beta<2-\sqrt2$. Uses 01 and 02 (V8)–(V11). |
| [04-spread](results/04-spread/proof.md) | Theorem 1, same limsup for every $\beta<2/3$, using 03 Steps 1, 2, 4 and (E13), 02 (V10). Corollary 2 gives a linear lower bound conditional on NC with $\gamma<2/3$. |
| [05-slab](results/05-slab/proof.md) · [check](checks/whole-proof-05.md) | (B1)–(B5) from 01 (M1), (M3), (M4). The covariance correction is bounded by $CT$ at height $T$, negative for both lengths at least $T^{1+\epsilon}$ at large $T$. |
| [06-idle](results/06-idle/proof.md) · [check](checks/whole-proof-06.md) | (I1)–(I4) using 01. Passing to integer parts or idle times increases adjacent covariance by bounded terms. Equivalent FCLT requires variance strictly above $1/12$ in either transformed process. |
| [07-variation](results/07-variation/proof.md) · [check](checks/whole-proof-07.md) | (O1)–(O3) give a rate for predicting differences, using 05 and R31 Theorem 3 (CE16) [as recorded](inputs/checks/2026-12-06-coalescence-exit-delta-check.md). (O5)–(O6) need (O4), still open. |
| [08-sign](results/08-sign/proof.md) · [check](checks/whole-proof-08.md) | (S1)–(S5) from 01, 05, 06. The one-row conditional covariance has essential bounds $-n/12$ and $+\infty$. The averaged correction is bounded. |

## Parallel work

[Frozen copies and first author checks](checks/helper-01/README.md) cover (DC2)–(DC7), (AD2)–(AD8) and (J1)–(J9). The corner coupling (DC4) would imply NC. The natural dyadic predictor bound (J1) with $a<1/3$ would give the Brownian limit with positive variance by [Peligrad–Utev, Theorem 1.1](sources/PU.pdf) and (P2). Both bounds and (AD1) are missing.

The user explicitly requested parallel help. Seven live roles after the limit increase are [corner](notes/corner/REPORT.md), [sign](notes/sign/REPORT.md), [two-sided decorrelation](notes/diffusivity/REPORT.md), [projective conditions](notes/projective/REPORT.md), [idle correction](notes/idle/), [moments](notes/moments/) and [nondegeneracy](notes/nondegeneracy/). Subsequent results require a fresh author check.

