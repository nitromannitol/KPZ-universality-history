# What suffices at the corner

Use $t_*$ and [the notation of Theorem 3](full.md). Put $v(n)=\operatorname{Var}(H_n)$ and take $\eta>0$ in [17, (PA2)](../17-variance-power/proof.md), decreased so $2/3+\eta<1$. Write $\bar V_j=V_j-bj$. For dyadic $N$ and fixed dyadic $r\le N$ put
$$
 Z_N=(H_N-aN)/\sqrt N,\qquad
 T_{N,j}=(\bar V_{l_{jN/r}}-\bar V_{l_{(j-1)N/r}})/\sqrt N
 \quad(1\le j\le r),\qquad l_0=0 .
$$

**Corollary 4. Author claim.** The following comparisons hold.

1. The two-sided estimate [(AD1)](../24-spectrum/proof.md), $|C(m,n)|\le M(m+n)^{1-\delta}$ for some $M,\delta>0$, is equivalent to the existence of $M,\delta>0$ with
$$
 |K(m,n)|\le M(m+n)^{1-\delta}\qquad(m,n\ge1).
 \tag{WE14}
$$
The powers may change.
2. Suppose
$$
 \liminf_{k\to\infty}v(2^k)/2^k<\infty,\qquad
 K(N,N)\le M N^\gamma
 \quad(N=2^k,\ k\ge0),\qquad \gamma<2/3+\eta .
 \tag{WE15}
$$
Then $v(N)/N$ tends on the dyadics to a finite strictly positive limit $d$.
3. Given this scalar limit, the desired Brownian functional convergence with variance $d$ holds if and only if for every fixed dyadic $r$ and every bounded coordinatewise nondecreasing Lipschitz function $F$ on $\mathbb R^r$,
$$
 \limsup_{k\to\infty}E[Z_{2^k} F(T_{2^k})]\le0 .
 \tag{WE16}
$$

The scalar sufficiency in part 2 uses the absolute error in (WE11) at a running maximum of the dyadic variance ratios. A bounded subsequence alone does not assume the square-root hypothesis used for (WE12). Part 3 is the vertical version of [23, (FT2)](../23-tests/proof.md).

## Proof

Put $d_k=v(2^k)/2^k$ and $R_k=\max(1,d_0,\ldots,d_k)$. At $N=2^k$, for $j\le 4N$ one has $v(j)\le C R_k j$. Indeed a binary decomposition into lengths no larger than $N$ uses at most four blocks of that largest length and at most one of each smaller dyadic length. Sum the standard deviations by the triangle inequality. By [(PF14)](../20-profile/proof.md) with exponent $1/2$, $\Lambda(D)^2/D\le C R_k$ for $D\le2N$. Thus (WE11) at $D=N$, together with $w(l_N)\le C(N^3\log(2N))^{1/4}$, gives
$$
 |d_{k+1}-d_k+K(N,N)/N|\le C 2^{-k/8} R_k .
 \tag{WE17}
$$
Here the exact variance identity is $d_{k+1}-d_k=C(N,N)/N$.

**Part 1.** Under (WE14) it follows that $R_{k+1}\le (1+C2^{-k/8})R_k+C'2^{-k\delta}$. The product of these factors is bounded and the errors are summable, so $R_k$ is bounded. Under (AD1) boundedness follows immediately by summing $|d_{k+1}-d_k|$. In either case we now have the square-root upper bound on first moments at all lengths and (WE12) gives
$$
 |C(m,n)+K(m,n)|\le C_\epsilon (m+n)^{2/3+\epsilon}
 \qquad(\epsilon>0).
 \tag{WE18}
$$
Choosing $\epsilon<1/3$ proves both implications.

**Part 2.** Under (WE15), (WE17) gives $d_{k+1}\ge d_k-e_kR_k$ where $e_k=C 2^{-k/8}+M2^{-k(1-\gamma)}$ is summable. If $R_k$ were unbounded, take arbitrarily late records with $d_k=R_k$ arbitrarily large. For every $j\ge k$ then
$$
 d_j/R_j\ge1-\sum_{s=k}^{j-1}e_s .
$$
Indeed a new record gives ratio one, and otherwise the denominator stays fixed. The lower bound eventually exceeds $1/2$ for every $j\ge k$, contradicting finite liminf as the starting record grows. Thus $R_k$ is bounded. Use (WE18) with $0<\epsilon<\eta$, so $C(N,N)\ge-C N^{\max(\gamma,2/3+\epsilon)}$ on the dyadics. This is (FT4) in [23](../23-tests/proof.md), proving the conclusion.

**Part 3.** The scalar limit gives the same upper moment control, hence $A_h\le C\sqrt{w_h}\le C h^{1/3}$ as in Theorem 3. For each integer $u\ge1$,
$$
 \|H_u^--au+\bar V_{l_u}\|_2\le C(1+u)^{1/3}
$$
by [(PF16)](../20-profile/exits.md) at height $l_u$, adding a bounded number of horizontal increments to correct for rounding. For $l_u=0$ there are only boundedly many such $u$. Consequently the preceding horizontal subblock vector of (FT2) in the forward orientation is the negative of $T_N$ in reversed coordinate order, up to an error tending to zero in second norm at fixed $r$. Pairing with $Z_N$ against a fixed Lipschitz test preserves this vanishing error by Cauchy–Schwarz. The map $F(x)\mapsto-F(-x_r,\ldots,-x_1)$ preserves the stated class and is its own inverse. Hence (WE16) is equivalent to (FT2). Apply [23, Theorem 1](../23-tests/proof.md). $\square$

## What remains

The all-length (B4) still asks for a constant $A$ and $0\le\gamma<1/4$ such that
$$
 C(m,n)\ge-A(m+n)^\gamma \qquad(m,n\ge1).
$$
Even assuming the square-root upper bound, the error in (WE18) is too large for that exponent. The mixed covariance in (WE15) and the mixed nonlinear tests (WE16) remain open. The sign of the first capped vertical edge from [25](../25-caps/cap.md) does not determine those tests.
