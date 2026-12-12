# Spatial regularity and the spectrum

Assume [the lower power (SL10)](predictors.md) at one horizontal mean $a$. All assertions therefore apply unconditionally at the points of [Theorem 1](selection.md). Write $c(j)=E[X_0 X_j]$, $v(n)=E S_n^2$, and $K_T(i)$ for the first entrance column on row $T$ of the recovering path from $(i,0)$. Use $U_T,W,A$ as in [Theorem 2](predictors.md), and $\beta<1$ as in its proof.

**Theorem 3. Author claim under (SL10).** For $q\ge1$ finite and $b>0$, at all $n,T\ge1$,
$$
 \begin{split}
 c\Lambda(n)\le\|S_n\|_1
   &\le \big\|\max_{|j|\le n}|S_j|\big\|_q\le C_q\Lambda(n),\\
 \big\|\#\{K_T(i):0\le i\le bW\}\big\|_q&\le C_{q,b},\\
 \mathbb P(K_T(0)\ne K_T(n))&\asymp\min(1,n/W),\\
 c A/W\le\|U_T X_0\|_2&\le C A/W .
 \end{split}
 \tag{SL22}
$$
At $D\ge1$, $1\le h\le D/2$ and every $0<\lambda<\chi$,
$$
 |c(D)|\le C\Lambda(D)^2/D^2,\qquad
 |c(D+h)-c(D)|\le C_\lambda\frac{\Lambda(D)^2}{D^2}(h/D)^\lambda .
 \tag{SL23}
$$
The spectral measure in $d\theta/(2\pi)$ has a density $s$ continuous off zero with
$$
 c\Lambda(n)^2/n\le s(\theta)\le C\Lambda(n)^2/n,
 \qquad 0<|\theta|\le\pi,\qquad n=\max(1,\lfloor1/|\theta|\rfloor).
 \tag{SL24}
$$
Constants have the same dependence as in Theorem 2.

The path count uses [21, proof of (WC7)](../21-counts/counts.md), with a relative power instead of a known exponent. We combine (SL12) with the translated upper profile of [07, (O7)](../07-variation/proof.md) and the annular method of [(ASp8)–(ASp14)](../../checks/r24/shell.md). For the lower spectral estimate we use [26, (NY17)](../26-records/smooth.md).

## Proof

**Step 1. Profiles and entrances.** Let $h_a(n)=E\max_{0\le i\le n}(-S_i)$. By [20, (PF11)](../20-profile/proof.md) we have $h_a(n)\asymp\Lambda(n)$, so (SL10) at $N=n$ and all earlier lengths supplies the hypothesis of [26, (NL1)](../26-records/tails.md). This gives the first lower bound in (SL22). For the absolute maximum extend $n$ to the next power of two. At dyadic length $r\le 2n$, the maximum over the $O(n/r)$ aligned blocks has $p$th norm at most $C_p(n/r)^{1/p}\Lambda(r)$ by (PF2). Sum over the dyadic lengths in prefix decompositions on either side of zero, taking $p\ge q$, $p>1/\chi$. Then (SL10) and bounded doubling at $n$ give the first upper bound. To see the last lower bound in (SL22), use the identity $S_n-U_T S_n=D_T(0)-D_T(n)$ from [24, Step 1](../24-spectrum/proof.md), where $D_T$ is the residual in [20, (PF16)](../20-profile/exits.md). Its second norm is at most $C A$. Taking $n=\lceil K W\rceil$ with $K$ fixed large, the first lower bound and (SL10) give $n\|U_T X_0\|_2\ge c K^\chi A-C A\ge A$. The reverse bound follows from (SL12).

To use the disjoint occurrence proof of [21, Steps 1–2](../21-counts/counts.md), we need (WC3) on every interval of at most $w_m$ starts at every sufficiently large height $m$. This follows by the proof of [26, (NY5)](../26-records/record-cost.md) with the whole interval as initial sites. Indeed (TU2) bounds the confinement error simultaneously for these sites, enlarging the tube radius by one width. The same fixed covers of the enlarged tube in (NL6) and the remainder bound force the negative threshold simultaneously, with a changed probability.

Here are the other substitutions in the count proof. Ordering and (PF16) give all finite moments of the largest excursion up to row $T$ in units of $W$, uniformly for the indicated starts. The centered score bound (WC9) uses the absolute maximum just proved on the bottom interval and on deterministic top intervals of radius $2^j W$ with bound $C_q2^{j\beta}A$ by (PF2),(PF4). Sum over the excursion ranges by Hölder. Thus the smallest centered score is at least $-k^\epsilon A$ and the paths stay within $C_b k^\epsilon W$ of the common line, outside probability decreasing faster than every power of $k$. Take $0<\epsilon<\min(1/16,(1-\beta)/8)$ and divide into $L=\lceil k^{1/4}\rceil$ slabs with heights $m$ equal to $\lfloor T/L\rfloor$ or its successor, when testing at least $k$ entrances. Necessarily $k\le1+bW$, so the heights diverge with $k$. Now $W/w_m\le C L$, $A/A_m\le C L^\beta$ by (TU15),(TU21). With failure probability at most $C_b k^\epsilon L^2 e^{-c k^{1/8}}$ every segment in the tube scores at most $k^{1/8} A_m$ in its slab by (TU2). Since $k^\epsilon L^\beta=o(L)$, at least $c L k^{-1/8}$ segments of each path must exceed $-A_m$. Among the $O_b(k^\epsilon L)$ intervals of $w_m$ starts in one slab, some interval thus has at least $k^{1/2}$ such segments from distinct paths. They are disjoint, because distinct entrances preclude an earlier meeting by uniqueness. The increasing event of one such segment has probability at most $1-p$ with $p>0$ by the simultaneous negative event. The increasing disjoint occurrence comparison of 21, Step 2, with the same finite truncation and increasing binary approximation, gives probability at most $(1-p)^{\lfloor\sqrt k\rfloor}$ for the specified interval. The union bound proves the count estimate. Stationarity and monotonicity count changes in $W$ steps, giving the probability upper bound first for one step then by a union bound. At distances at least $C W$ the probability is at least $1/2$ by (PF16). Subdivision into intervals of length $n$ gives the lower bound as in 21.

**Step 2. Translations.** Let $1\le h\le W$. In two fields with the same rows below $T$ take the second upper field to be the horizontal shift by $h$ of the first. Integration of the common lower slab makes the second prediction $U_T X_{i+h}$. By Jensen and translation invariance,
$$
 E|U_T X_h-U_T X_0|\le W^{-1} E\sum_{i=0}^{W-1}|I_i-I_i'|
 \le C_\epsilon W^{-1}\Lambda(h)(W/h)^\epsilon
 \tag{SL25}
$$
for every $\epsilon>0$, where the prime here denotes this shifted coupling. To check the second step apply the deterministic variation inequality (O7) to both sets of starts $0,\ldots,W$. The number of terms is at most the sum of their entrance counts by the ordering of the alternating extrema in that proof. The absolute difference of the upper profiles, up to an additive constant, is the absolute centered sum over $h$ steps. All selected columns lie within a random multiple of $W$ of $\lfloor\rho T\rfloor$, the multiple having all finite moments by (PF16) at the extreme starts. In a deterministic interval of radius $lW$ the maximum absolute $h$-increment has $p$th norm bounded by $C_p(lW/h)^{1/p}\Lambda(h)$ for $l\ge1$, by covering with intervals of size $h$ and using (SL22) at $2h$. Take $p>\max(4,1/\epsilon)$ and sum the expectation of the product with the count over dyadic $l$ using Hölder and the excursion tails. This proves (SL25).

Put $V_T$ as in (SL19), $c_T(j)=E[V_T X_0\,V_T X_j]$. For $0<t<1$, $0<\epsilon<\chi$, let $r$ satisfy $1<r<1/t$. Interpolation of (SL25) with (SL13) at a sufficiently large finite moment gives
$$
 \|V_T X_h-V_T X_0\|_r
 \le C_{t,r,\epsilon}\frac A W
       \bigg(\frac{\Lambda(h)}A(W/h)^\epsilon\bigg)^t .
 \tag{SL26}
$$
The term at $2T$ uses conditional Jensen from height $T$. Combine this with Hölder against $V_T X_0$ at the conjugate exponent and (SL21). For $1\le h\le W$, $j\ge0$, $0<t<1$ and every $s>0$,
$$
 |c_T(j+h)-c_T(j)|\le
 C(A/W)^2
       \bigg(\frac{\Lambda(h)}A(W/h)^\epsilon\bigg)^t
       (1+j/W)^{-s}.
 \tag{SL27}
$$
Indeed first take a strictly larger exponent than $t$ in (SL26), then interpolate the two deterministic bounds using a sufficiently large decay power in (SL21). Here and below $T=0$ uses the same estimates with $A=W=1$, directly from the unit moments and (SL21). At $j=0$ use (SL19) for the distance bound.

For $W>D$ the sum of (SL27) at $j=D$ is at most
$$
 C(\Lambda(D)/D)^2
 \bigg(\frac{\Lambda(h)}{\Lambda(D)}(D/h)^\epsilon\bigg)^t
 \sum_{b\ge0} 2^{-b(2-(2-t)\beta-t\epsilon)} ,
$$
by (PF2),(PF4) and the bounded number of heights in each dyadic width range. The exponent is positive for small $\epsilon$. For $h\le W\le D$ the same estimate without the sum follows from $A\le C\Lambda(D)$ and $s>2$. For $W<h$ use only (SL21) at the two distances and $s>3$. Summing gives (SL23) by taking $(\chi-\epsilon)t>\lambda$. This also proves the estimate for $|c(D)|$ by (SL13).


**Step 3. Spectral estimates.** For $s_T(\theta)=\sum_j c_T(j)e^{-\mathrm i j\theta}$, (SL21) and (SL27) give, by summing over $j$ and using symmetry,
$$
 |s_T(\theta)|\le C A^2/W,\qquad
 |1-e^{\mathrm i h\theta}|\,|s_T(\theta)|
 \le C\frac{A^2}W
       \bigg(\frac{\Lambda(h)}A(W/h)^\epsilon\bigg)^t
 \quad(1\le h\le W).
 \tag{SL28}
$$
For the at most $h$ terms straddling zero use (SL26) and Hölder directly on the translated pair, without the distance factor. Let $T'=2T$ or $1$ for $T=0$. The residual projection identity in [24, Step 1](../24-spectrum/proof.md) gives
$$
 s_T(\theta)=|1-e^{\mathrm i\theta}|^2
  (\widehat k_{T'}(\theta)-\widehat k_T(\theta))\ge0,
 \qquad s(\theta)=\sum_T s_T(\theta)
$$
with $k_0=0$. That proof uses only (PF16), product measurability and the cocycle relation for these identities. Thus $s_T(\theta)\le C \theta^2 A^2 W$ by (PF16). Summing this for $W\le 2n$ costs at most $C\Lambda(n)^2/n$. For $W>2n$ take $h=\lceil1/|\theta|\rceil$. Then $h\asymp n$, $1\le h|\theta|\le\pi$, and the second bound in (SL28) costs at most
$$
 C\frac{\Lambda(n)^2}n
    (W/n)^{-1+(2-t)\beta+t\epsilon}.
$$
Choose $t$ near one and $\epsilon$ small so this exponent is negative. This proves the upper bound and uniform convergence on compact subsets away from zero.

For large $T$, (SL9) at $H=T$ gives $\sum k_T(j)\ge c W A^2$ while $\sum j^2 k_T(j)\le C W^3 A^2$ by (PF16). Thus $\widehat k_T(\theta)\ge c' W A^2$ whenever $|\theta| W\le c_1$ with $c_1$ small. At small nonzero frequencies take the last dyadic $T$ with this property. By (TU6) and (TU1) this has $W\asymp n$, $A\asymp\Lambda(n)$. The sum of the projections strictly below $T$ already gives $c\Lambda(n)^2/n$. On the remaining frequencies use the first-row test of [24, Step 1](../24-spectrum/proof.md), which uses only recovery, quadrant measurability and the independent uniforms. Its positive constant can be chosen uniformly on a compact interval by the unit moments of [01, (M1)](../01-moments/proof.md) for the bounded contact ratios. This proves (SL24). $\square$

The scale of the adjacent sum is still unresolved. For example, at $\Lambda(n)\asymp\sqrt n$ the pointwise estimate permits $|c(j)|$ of order $1/j$, whose absolute contribution to two adjacent blocks of length $n$ can be of order $n$.

