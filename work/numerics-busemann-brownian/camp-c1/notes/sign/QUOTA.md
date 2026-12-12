# Quota transition at 2026-12-12 03:33 UTC

The requested lower estimate (B4) and the Brownian theorem remain open. The new items indexed at the end of [REPORT.md](REPORT.md) have author proofs pending the lead's review. The [slope](slope.md) endpoint was corrected as recorded in [log.md](log.md). No uncommitted scratch commands are running.

## Two new observations just before the transition

Both are provisional arguments, unreviewed. The first is the next item to complete. Let $G_{h,k}(m,n)$ be the conditional change in the expected centered product under a flip at $(k,h)$ in the horizontal sweep of [16, (SW10)](../../results/16-corner/sweeps.md), using roots $0,m,m+n$ and (PC5). For $h\ge1$ it is affine as a function of the independent lower weight at the origin. That weight adds to the first root alone. The coefficient is the change in the expected second contrast, $K_{m+n}-K_m$, by (PR5). Averaging an affine function in absolute value over a fresh uniform gives at least one quarter of the absolute coefficient. Put $e_h(k)=\mathbb E K_0$ for that flip and zero for $k<0$. By translation
$$
 \sum_{k\ge0}\mathbb E |G_{h,k}(m,n)|\ \ge\
 \tfrac14\sum_{j\ge0}|e_h(j)-e_h(j-n)|.
$$
By (SW10), $\sum e_h=d_h\to m_0+\beta-\mu_2>0$. The tail at $k>C h$ is exponentially small in $k$ since the left score $L_0$ is at least $S_0-S_k$, of mean $\mu_1 k$ with $\mu_1>1$ by (MS1), while $C_0\le k+h$, and the kernel has exponential tails. Hence for large $h$ the last variation is at least $c\min(1,n/h)$ by summing the differences up to each index on each residue class modulo $n$. In particular the sum of expected absolute conditional changes over all flips diverges even for fixed lengths. This does not exclude summability of the absolute values of their expectations. A natural next check is to restrict $k$ to $|k-\rho h|\le C h^{3/4}\log(2h)$ by comparing $C_0$ to the characteristic alternative using (M3), the quadratic supporting plane and the independent walk. This should raise the divergence to a positive power. For (PC7), grouping flips by $h$ and using the translation across $k$ should give the same argument after establishing a lower bound on the total singleton mass over the triangle of flips from the mismatch of the product and stationary means. The affine term itself can be removed for free by replacing the independent weight in the first contrast by its mean before taking absolute values.

A second observation concerns both signs locally for (SW12). Choose $k=m+n$ and $h$ large. Take weights in columns $<k$ near one up to row $h$, in column $k$ near zero, in column $k+1$ near $0.4$. Force $j=k+1$ to dominate all later right entrances by taking $A_{k+1}$ large compared to the independent finite later supremum. Then $v_m<0$, $v_0\le v_m$, $v_k$ near $0.4h$ and $u_k=-\infty$. Indeed in the limiting deterministic configuration $C_m=h+n$, while a first right entrance at $k+1$ loses at least $1+0.6$ from its $h+n+1$ visited vertices. Choose the left walk gaps except $A_0,A_{k-1}$ below one so that $u_m$ is near $A_{k-1}$, and take $A_0$ huge for $u_0$ large. All three $K_i$ vanish. Thus (PC5) gives
$$
 -\int_{u_m}^{u_0}\operatorname{Cov}(\min(I,v_k),\mathbf1_{\{J>b\}})\,db
$$
under the product-corner output law $\nu_1$. For $u_m>1$ this is positive since on $J>b$ the first coordinate is at most one whereas $\mathbb E\min(I,v_k)>1$ for large $h$. For $u_m$ near zero and $u_0$ sufficiently large the sign is negative since the integral without the minus sign over $0<b<\infty$ equals $\int_0^\infty K(v_k,b)db>0$ by (PC1) and (PR6). These tests only concern a conditioned single flip. No assertion on the sign after integrating the other weights.

