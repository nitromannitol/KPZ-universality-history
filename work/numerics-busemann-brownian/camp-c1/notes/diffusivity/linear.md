# Moment comparisons at a single slope

This note uses the notation and conditional claims of [the spatial annulus proof](shell.md), at $\alpha=1/2$. In particular, $X_i=B_a(i e_1,(i+1)e_1)-a$ for one fixed horizontal mean $a$, and the sole extra hypothesis is
$$
 c_0\sqrt n\le\mathbb E\left|\sum_{i=0}^{n-1}X_i\right|\le C_0\sqrt n
 \quad(n\ge1).
 \tag{AL1}
$$
This is [21, (WC1)](../../results/21-counts/growth.md) at exponent $1/2$.

**Theorem 1. Conditional author proof pending review.** For all finitely supported real sequences $a_*=(a_i)$ and $1\le q<\infty$,
$$
 c\|a_*\|_{\ell^2}\le\|X(a_*)\|_q\le C_q\|a_*\|_{\ell^2},
 \qquad X(a_*)=\sum_i a_i X_i .
 \tag{AL2}
$$
If (AL1) is known on a compact interval of labels around $a$ this follows from [the direction helper's proof](../direction/linear.md). We use its dyadic decomposition. The change is a spatial averaging step to control linear combinations of all wavelets inside a single interval of the current width. The estimates (ASp8) and (ASp9) at one slope then suffice. A pointwise predictor estimate of order $1/\sqrt W$ in all high moments is unnecessary.

## Proof

**Step 1. The current row range.** Use the notation of [Theorem 1 in the annulus proof](shell.md). In particular $T=0,1,2,4,\ldots$, $W=w_T$ with convention $W=1$ at zero, and $T'=2T$ for $T>0$, $T'=1$ at zero. Let $n\ge2$ be dyadic and $\psi_{n,b}$ the sequence on $H_{n,b}=[bn,(b+1)n)\cap\mathbb Z$ equal to $1/\sqrt n$ on its first half, $-1/\sqrt n$ on its second, and zero elsewhere. Put
$$
 Y_b=V_T X(\psi_{n,b}),\qquad
 V_{T,i}=V_T X_i.
$$
For $q\ge2$ we show that some $\lambda_q>0$ gives
$$
 \left\|\sum_b d_b Y_b\right\|_q
 \le C_q\min\big((W/n)^{1/4},(n/W)^{\lambda_q}\big)
                \left(\sum_b d_b^2\right)^{1/2}
 \tag{AL3}
$$
uniformly for finitely supported sequences $d=(d_b)$.

First suppose $n\le W$ and let $m=\lfloor W/n\rfloor$. For an interval $B$ of at most $3m$ consecutive wavelet indices, use $Y_b=n^{-1/2}\sum_{i=bn}^{bn+n/2-1}(V_{T,i}-V_{T,i+n/2})$. By (ASp8), for each $\epsilon\in(0,1/2)$ and every finite $r\ge1$,
$$
 \left\|\sum_{b\in B}|Y_b|\right\|_r\le C_{r,\epsilon}m^\epsilon.
 \tag{AL4}
$$
Indeed take the translation estimate there at $\lambda=1/2-\epsilon$ with $h=n/2$, on the combined interval of starts. For any interval $B$ of exactly $m$ indices and $b\in B$, stationarity on the block grid implies
$$
 \begin{split}
 \mathbb E\left[|Y_b|\sum_{j\in B}|Y_j|\right]
 &\le \frac1m\sum_{i=0}^{m-1}
       \mathbb E\left[|Y_i|\sum_{k=-m}^{2m-1}|Y_k|\right]\\
 &\le C_\epsilon m^{-1+2\epsilon}.
 \end{split}
 \tag{AL5}
$$
The first comparison translates $b$ to each $i$ and enlarges the translated interval. The second is (AL4) at $r=2$. Thus by weighted Cauchy–Schwarz,
$$
 \mathbb E\left|\sum_{b\in B}d_bY_b\right|^2
 \le\sum_{b\in B}d_b^2 \mathbb E\left[|Y_b|\sum_{j\in B}|Y_j|\right]
 \le C_\epsilon m^{-1+2\epsilon}\sum_{b\in B}d_b^2 .
$$
On the same interval (AL4) bounds the $2q$ norm by $C_{q,\epsilon}m^\epsilon\|d\|_{\ell^2(B)}$. Interpolation gives the $q$th norm bound
$$
 \left\|\sum_{b\in B} d_b Y_b\right\|_q
 \le C_{q,\epsilon} m^{-1/(2(q-1))+\epsilon}\|d\|_{\ell^2(B)} .
 \tag{AL6}
$$

At $R\ge16$ let $Y_{B,R}$ denote the projection of $\sum_{b\in B}d_b Y_b$ onto $\mathcal G_{T,I,R}$ from (ASp9), with $I=\bigcup_{b\in B} H_{n,b}$, an interval of length $m n\le W$. By (ASp9), for every $s>0$,
$$
 \left\|\sum_{b\in B}d_bY_b-Y_{B,R}\right\|_q
 \le C_{q,s}\sqrt{W/n}\, R^{-s}\|d\|_{\ell^2(B)}.
$$
Indeed the largest absolute value of a coefficient on $I$ is at most $\|d\|_{\ell^2(B)}/\sqrt n$. By contraction the left side is also bounded by twice (AL6). Choosing $\epsilon=1/(8q)$, combining the two bounds by a sufficiently small positive power of the former and the complementary power of the latter, and taking $s$ large, gives for some $\lambda_q>0$
$$
 \left\|\sum_{b\in B}d_bY_b-Y_{B,R}\right\|_q
 \le C_q m^{-\lambda_q} R^{-2}\|d\|_{\ell^2(B)} .
 \tag{AL7}
$$
By (AL6) the $q$th norm of $Y_{B,16}$ obeys the same bound at $R=16$ after increasing the constant.

**Step 2. Large wavelets.** For $n>W$ use singletons $B=\{b\}$. The identity for the height residuals used in (ASp14) expresses $Y_b$ as the linear combination with coefficients $1,-2,1$ of the three heights $D_{T'}(i)-D_T(i)$ at the two ends and midpoint of $H_{n,b}$, divided by $\sqrt n$. By (PF16) and (WC2), for every $q\ge2$,
$$
 \|Y_b\|_q\le C_q\sqrt{W/n}.
 \tag{AL8}
$$
The estimate is also valid for $T=0$ by $D_0=0$.

For $R\ge16$ again use the projection $Y_{B,R}$ of $d_bY_b$, here onto $\mathcal G_{T,I,R}$ with $I=H_{n,b}$. It uses all intermediate weights within horizontal distance $R W$ of the characteristic lines from $I$. Enlarge $I$ by the single right endpoint for this projection. In computing $Y_b$ only the three starting columns just stated enter. As in (ASp9) replace the other intermediate weights by independent copies. All three paths through row $T'$ in both fields lie in the retained region in the intermediate rows outside an event of probability $C_s R^{-s}$ for each $s>0$ by (PF16) and $w_{T'}\le C W$. On this good event the combinations of the original bottom increments are equal, by testing the original and changed maximizers in the other field with common upper anchors. The $U_{T'}$ terms coincide identically. On the exceptional event the difference of the bottom wavelet sums is also a combination of the three differences of $X_{T'}(i)$ from [20, Theorem 2](../../results/20-profile/exits.md), divided by $\sqrt n$. Indeed the upper anchor contributions at row $T'$ are identical. Its $2q$ norm is bounded by $C_q\sqrt{W/n}$ by (PF16). Hölder and conditional Jensen now give
$$
 \|d_bY_b-Y_{B,R}\|_q\le C_q R^{-2}\sqrt{W/n}\, |d_b|.
 \tag{AL9}
$$
The initial projection at $R=16$ satisfies the corresponding estimate by (AL8).

**Step 3. Combining disjoint regions.** Partition the wavelet indices into successive intervals $B$ of size $m$ when $n\le W$, and of size one otherwise. The spatial length before enlarging by any right endpoint is at least $W/2$. At fixed dyadic $R\ge16$ split these intervals into residue classes by index modulo $\lceil 8R+8\rceil$. Within each class the projections $Y_{B,R}$ are conditionally independent given $\mathcal F_{T'}$, with conditional means zero. This uses disjoint retained sets in the intermediate rows, and the tower property applied to $V_T$. The same holds for the differences $Y_{B,R}-Y_{B,R/2}$ for $R\ge32$.

We use the elementary inequality for real martingale differences $d_1,\ldots,d_l$ and $q\ge2$,
$$
 \left\|\sum_{i=1}^l d_i\right\|_q^2\le(q-1)\sum_{i=1}^l\|d_i\|_q^2 .
 \tag{AL10}
$$
For the partial sum $Z$ and next difference $d$, the derivative at zero of $(\epsilon+\mathbb E|Z+t d|^q)^{2/q}$ vanishes and its second derivative is at most $2(q-1)\|d\|_q^2$ by Hölder and the nonpositive second derivative of the outer power. Integrate up to one, send $\epsilon\downarrow0$ and iterate. Within a residue class the centered conditional independence yields martingale differences in every fixed finite order after conditioning initially on $\mathcal F_{T'}$. Apply (AL10) on each class and sum over classes by Cauchy–Schwarz, losing only a factor $C\sqrt R$ in norm. Summing the initial projections and projection differences over dyadic $R$ using (AL7) and (AL9) gives (AL3), even with $1/2$ instead of $1/4$ on the large-wavelet side.

**Step 4. Summing in the row direction.** For a finite wavelet sum $a_*=\sum_{n,b}d_{n,b}\psi_{n,b}$ write $u_j^2=\sum_b d_{2^j,b}^2$, taking zero for missing sizes. If $2^l\le W<2^{l+1}$, (AL3) gives
$$
 \|V_T X(a_*)\|_q\le C_q\sum_j 2^{-\lambda'_q|l-j|}u_j
$$
for a fixed $\lambda'_q>0$. Each $l$ occurs for a bounded number of $T$ by (WC2). Hence $\sum_T\|V_T X(a_*)\|_q^2\le C_q\sum_j u_j^2$ by Cauchy–Schwarz with the geometric weights. Apply (AL10) to the $V_T$ in decreasing order of height on finite truncations. Approximation by functions of finitely many sites and independence of the remaining rows give $\|U_T X(a_*)\|_q\to0$. The result for such $a_*$ follows by orthonormality.

For any finitely supported $a_*$ subtract its average on each dyadic block of length $N$ to obtain a finite sum of these wavelets. Its squared coefficient norm is at most the original squared norm. The removed part contributes $q$th norm at most $C_q N^{-1/2}\sum_i |a_i|$ by (PF3) and (AL1), so taking $N\to\infty$ proves the upper estimate for $q\ge2$. Smaller moments follow by Jensen. The lower bound at $q=2$ follows by integrating the squared Fourier polynomial against (ASp6). Interpolating the second norm between the first and fourth, using the upper bound just proved at $q=4$, gives the lower estimate in first norm and hence at all $q$. This proves (AL2).

**Scope.** This bounds all fixed moments at one slope satisfying (AL1). It does not show Gaussianity or a variance limit. The first missing step for (AD1) at this exponent is the decay of the absolute covariance mass in (ASp5), or a separate argument for the signed estimate.

