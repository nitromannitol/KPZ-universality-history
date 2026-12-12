# The centered characteristic current at a single slope

Use the independent uniform model at the selected direction $t_*$ with mean $a$ and contact ratio $\rho=t_*/(1-t_*)$. Write $b=\mathfrak b(a)$, and
$$
 X_{i,t}=B((i,t),(i+1,t))-a,\qquad
 J_{i,t}=B((i,t),(i,t+1))-b,\qquad
 Y_i=J_{i,0}+\rho X_{i,0},\qquad X_i=X_{i,0}.
$$
For a stationary sequence $Z$ write $P_n(Z)$ for the linearly interpolated partial sums on the grid $k/n$, divided by $\sqrt n$. We impose only [the single-mean hypothesis (AL1)](linear.md), namely
$$
 c_0\sqrt n\le\mathbb E\left|\sum_{i=0}^{n-1} X_i\right|
             \le C_0\sqrt n\qquad(n\ge1).
 \tag{AC1}
$$
The argument uses [19](../../results/19-tilts/STATUS.md), [20](../../results/20-profile/STATUS.md), [21](../../results/21-counts/STATUS.md), [the annulus proof](shell.md), and [the one-mean moment proof](linear.md). The characteristic averaging method also appears in [the direction helper's proof](../direction/current.md), which gives pointwise decay if the first moment bounds hold on an interval. Here we use a total absolute value in a block, retaining all fixed moments and obtaining explicit powers for summation in space at one label. The proof of the joint limit follows the direction helper's argument.

**Theorem 1. Conditional author claim pending check.** For every $\epsilon>0$ and integer $D\ge1$,
$$
 \begin{aligned}
 \sum_{|j|\ge D}|\mathbb E[Y_0 X_j]|&\le C_\epsilon D^{-1/4+\epsilon},\\
 \sum_{|j|\ge D}|\mathbb E[Y_0 Y_j]|&\le C_\epsilon D^{-1/2+\epsilon},\\
 \sum_{j\in\mathbb Z}\mathbb E[Y_0 X_j]&=0,\qquad
 0<\tau^2:=\sum_{j\in\mathbb Z}\mathbb E[Y_0Y_j]<\infty .
 \end{aligned}
 \tag{AC2}
$$
The process $P_n(Y)$ converges in distribution in $C[0,1]$ to $\tau B_0$ with $B_0$ standard Brownian motion. More precisely along any sequence with $P_n(X)\Rightarrow Z$,
$$
 (P_n(X),P_n(Y))\ \Longrightarrow\ (Z,\tau B_0)
 \tag{AC3}
$$
with independent coordinates in the limit. Such subsequences exist by (PF3), (AC1). The assertion for $Y$ gives no Gaussianity of $Z$. It applies to the particular linear combination of horizontal and vertical edges with zero first-order response to the slope. The selected $t_*$ is used through $w_T\le C T^{2/3}$. At another label with this width bound and (AC1) the proof works without change.

## Predictors over a block

Use $U_T F=\mathbb E[F\mid\mathcal F_T]$ for the weights at or above row $T$. Take $W=w_T$, where $T$ is any positive integer. Under (AC1), $A_T\asymp \sqrt W$ by (WC2). By the quadratic exposure at $t_*$, as in [the proof of (AW11)](window.md), $W^2\le C T A_T$, so
$$
 W\le C T^{2/3}.
 \tag{AC4}
$$
We shall prove for every $1\le q<\infty$, $\epsilon>0$, fixed $K\ge1$, and interval $I$ of at most $K W$ integer columns,
$$
 \left\|\sum_{i\in I}|U_T Y_i|\right\|_q
 \le C_{q,K,\epsilon} W^{1/4+\epsilon}.
 \tag{AC5}
$$
For comparison, (ASp8) gives the power $1/2$ for $X$.

**Step 1. Coupled boundary updates.** The following comparison will be used several times. Let two copies agree below row $L$ and separately have their original product law, with $T/2\le L\le T$. Write $P,P'$ for their centered upper profiles on row $L$. Suppose for every finite $r\ge1$ the oscillation of $P-P'$ on the interval of radius $l W$ about the characteristic terminal $\lfloor\rho L\rfloor$ from the leftmost tested column has $r$th norm at most
$$
 C_r B (1+l)^{C_r}\qquad(l\ge1),
$$
where $B\ge1$. Assume the same for the centers for the remaining height $L-1$ from the next row. In all uses the estimates are valid about every deterministic center. Then
$$
 \left\|\sum_{i\in I}|X_{i,0}-X'_{i,0}|\right\|_q\le C_{q,K} B.
 \tag{AC6}
$$
For large $T$ the same holds at row one. Indeed (WC2) gives $w_L\asymp W$ and the same comparison for $w_{L-1}$. The count of the two sets of distinct entrances and the maximum displacement in units of $W$ have all moments bounded by (WC7), (PF16) and order. Estimate (O7) bounds the sum by the count times the oscillation in the corresponding random interval. Split by dyadic displacement ranges and apply Hölder as in (ASp8). In (AC6) the constants may use the displayed oscillation bounds.

The analogous sum for $J$ is bounded by $C_{q,K,\epsilon} W^\epsilon B$. To see this, for $R\ge1$ truncate
$$
 J_{i,0}=\max_{k\ge0}\left\{\sum_{l=0}^k\omega_{i+l,0}
           -\sum_{l=0}^{k-1}(a+X_{i+l,1})\right\}-b
 \tag{AC7}
$$
to $k\le R$. This follows by first entrance to row one. The norm of the truncation error at each site is $O_{q,N}(R^{-N})$ for every $N>0$ by (PF16) at height one, finite moments and the deterministic lower bound $-b$ on the truncated variable. The difference of truncated maxima at the same lower weights is bounded by the sum of the absolute differences of the $R$ indicated increments. Use $R=\lceil W^{\min(\epsilon,1/2)}\rceil$, (AC6) on the enlarged interval at row one, and take $N$ sufficiently large. This proves the estimate.

**Step 2. Translations through rows.** Put $d_t=\lfloor\rho t\rfloor$ and $H_t(i)=B((i,0),(i+d_t,t))-a d_t-bt$, with $H_0=0$ and convention $w_0=1$. For $0\le t\le T/2$ and a fixed bounded integer $u$,
$$
 \begin{split}
 &\left\|\sum_{i\in I}|U_T(X_{i+d_t+u,t}-X_{i,0})|\right\|_q\\
 &\qquad+\left\|\sum_{i\in I}|U_T(J_{i+d_t+u,t}-J_{i,0})|\right\|_q
 \le C_{q,K,\epsilon} W^\epsilon\sqrt{w_t}.
 \end{split}
 \tag{AC8}
$$
For this estimate set $L=T-t$. Conditional on the field at and above $T$, generate a boundary on row $L$ using the next $t$ independent fresh rows below $T$. As a second boundary on row $L$ take the profile on row $T$ shifted horizontally by $d_t+u$. Use the same independent fresh slab of height $L$ below both. The increments computed with the first boundary and second boundary have conditional expectations equal to the first-row and shifted row-$t$ predictors, respectively. Horizontally shifting a fresh slab does not change its law. By additivity the pointwise difference of the two centered boundary heights, up to one common random additive constant, equals a translate of $H_t(i)$ with displacement altered by $u$. At every fixed site its $r$th norm after this centering is $\le C_r\sqrt{w_t}$ by (PF16), (WC2) and the bounded additional displacement. Thus on at most $2lW+1$ columns the oscillation is at most $C_r (1+lW)^{1/r}\sqrt{w_t}$ in that norm. Take moment indices arbitrarily large before bounding any specified smaller norm to obtain the oscillation bounds in Step 1 with $B=W^{\epsilon/2}\sqrt{w_t}$. Apply (AC6), its vertical version at $\epsilon/2$, and conditional Jensen. This proves (AC8).

**Step 3. The characteristic average.** For $h=\lfloor W^{3/4}\rfloor$ and $W$ large,
$$
 \left\|\sum_{i\in I}|U_T H_h(i)|\right\|_q
 \le C_{q,K,\epsilon} W^{1/2+\epsilon} w_h .
 \tag{AC9}
$$
Here $w_h\le C\sqrt W$ by (AC4). Restrict the first entrance in the maximum for $H_h(i)$ to distance at most $R=\lceil W^{\epsilon'} w_h\rceil$ from $i+d_h$, with $\epsilon'=\min(\epsilon,1/4)$. This includes the fixed column $i+d_h$. The $q$th norm error per site is $O_{q,N}(W^{-N})$ for every $N$, by (PF16), since the deterministic column gives a lower bound $-C h$ and $h\le W$. The restricted value after integrating over rows below $h$ depends on the upper centered increments at row $h$ within that radius, each with Lipschitz coefficient at most one. Its unconditioned mean is at most $O_{q,N}(W^{-N})$ in absolute value by centering of $H_h(i)$.

Take an independent copy of the rows from $T$ up and use identical rows $h,\ldots,T-1$ to evaluate the two restricted boundary observables. The second is independent of $\mathcal F_T$. Sum the Lipschitz bounds over $I$, obtaining at most $2R+1$ copies of the total absolute difference of the horizontal increments on row $h$ over an enlarged interval of length $K W+2R+2$. This total has $q$th norm at most $C_{q,K}\sqrt W$ by (O7) as in the independent coupling of (ASp8), since $R\le C W$ and $w_{T-h}\asymp W$. Conditional Jensen proves (AC9) for the indicated choice.

Use the path that makes one vertical step then the required horizontal steps on each layer to write
$$
 H_h(i)=\sum_{t=0}^{h-1}
    \left(J_{i+d_t,t}+\sum_{l=d_t}^{d_{t+1}-1} X_{i+l,t+1}\right).
$$
At large $W$ we have $h+1\le T/2$ by (AC4). Apply $U_T$, use (AC8) for each shifted quantity and divide by $h$. Use (AC9) and (ASp8) for the discrepancy $|d_h/h-\rho|\le1/h$ in the coefficient of $X_{i,0}$. This gives
$$
 \left\|\sum_{i\in I}|U_T Y_i|\right\|_q
 \le C_{q,K,\epsilon}
  \left(W^{1/2+\epsilon}\frac{w_h}h+
        W^\epsilon\max_{0\le t\le h}\sqrt{w_t}+\frac{\sqrt W}h\right)
 \le C'_{q,K,\epsilon} W^{1/4+\epsilon}
$$
by (AC4) and $h=\lfloor W^{3/4}\rfloor$. For bounded $W$ use the finitely many unit moments. This proves (AC5).


## Localization and the covariance series

For $T=0,1,2,4,\ldots$ take the conventions $V_T=U_T-U_{T'}$ and $W=w_T$ of (ASp7), with $W=1$, $T'=1$ for $T=0$ and $T'=2T$ otherwise. Write $V_{T,i}=V_T X_i$, $D_{T,i}=V_T Y_i$. The latter notation denotes a current, distinct from the height residual of 20.

**Step 4. Spatial translations and localization.** We have for all $q\ge1,\epsilon>0$ and intervals $I$ as above,
$$
 \begin{aligned}
 \left\|\sum_{i\in I}|D_{T,i}|\right\|_q&\le C W^{1/4+\epsilon},\\
 \left\|\sum_{i\in I}|D_{T,i+h}-D_{T,i}|\right\|_q
   &\le C W^\epsilon\sqrt h\quad(1\le h\le W).
 \end{aligned}
 \tag{AC10}
$$
The first follows from (AC5) and contraction. To see the second for the $U_T$ term with $T$ large, take two top profiles on row $T$, one equal to the other translated by $h$, with shared fresh lower rows. The two predictors correspond to the tested positions by translation. The oscillation of the two profiles' difference on any deterministic interval of at most $2l W+1$ columns has $r$th norm $\le C_r(1+l W)^{1/r}\sqrt h$ by (PF3) and the union bound through $r$th powers. As in (AC8), this gives (AC6) and its vertical version with any prescribed small loss in powers of $W$, followed by conditional Jensen. Contract again for $U_{T'}$. At bounded $T$ use unit moments.

For $R\ge16$ take the sigma algebra $\mathcal G_{T,I,R}$ of (ASp9), retaining intermediate sites up to transverse distance $R W$ from the characteristic lines out of $I$. Put $D_{T,i}^{I,R}=\mathbb E[D_{T,i}\mid\mathcal G_{T,I,R}]$. For every $s>0$,
$$
 \left\|\sum_{i\in I}|D_{T,i}^{I,R}-D_{T,i}|\right\|_q
 \le C_{q,K,\epsilon,s} W^{1/4+\epsilon}R^{-s}.
 \tag{AC11}
$$
Indeed use the resampling construction of (ASp9). Apart from probability $O_{s'}(R^{-s'})$ for every $s'>0$ the maximizing paths through row $T'$ from all starts $(i,0),(i+1,0),(i,1)$ stay in the retained sites in every changed row in both fields. The estimate follows as there from (PF16) at the two extreme starts on each line, with a bounded shift of the characteristic and comparable widths by (WC2). If $T'=1$ only the bottom starts matter. Hence the bottom variables $Y_i$ are the same on this event. On the exceptional event use that the two fields share the first $T$ rows. For large $T$, (AC6) and its vertical version give a bound $C_{\epsilon,q} W^{1/2+\epsilon}$ in $2q$ norm for their total absolute differences on $I$. The oscillation bound needed there follows by summing the two marginal oscillations by (PF3). Bounded $T$ use unit moments. Hölder and Jensen give
$$
 \left\|\sum_{i\in I}|D_{T,i}^{I,R}-D_{T,i}|\right\|_q
 \le C_{q,K,\epsilon,s'} W^{1/2+\epsilon}R^{-s'}
$$
for arbitrary $s'>0$. This combines with the bound $2 C W^{1/4+\epsilon/2}$ from (AC10) at $\epsilon/2$ to give (AC11), using a sufficiently small positive interpolation power on the bound carrying $R^{-s'}$ and then sufficiently large $s'$.

**Step 5. Covariances.** The block averaging calculation of (ASp10) gives, for $J_k=[k W,(k+1)W)\cap\mathbb Z$ and each $\epsilon>0$, $s>0$,
$$
 \begin{aligned}
 \sum_{j\in J_k}|\mathbb E[D_{T,0} V_{T,j}]|
   &\le C_{\epsilon,s} W^{-1/4+\epsilon}(1+|k|)^{-s},\\
 \sum_{j\in J_k}|\mathbb E[D_{T,0} D_{T,j}]|
   &\le C_{\epsilon,s} W^{-1/2+\epsilon}(1+|k|)^{-s}.
 \end{aligned}
 \tag{AC12}
$$
For clarity, average each covariance over the $W$ translated pairs starting at $0\le i<W$. After absolute values and summation over $j$ bound by $1/W$ times the product of the second norms of total absolute values on $[0,W)$ and $[kW,(k+2)W)$, respectively. These are $C W^{1/4+\epsilon/2}$ for $D$ and $C\sqrt W$ for $V$. For large $|k|$, subtract the cross expectation of the two projections in disjoint intermediate regions at $R=|k|/4$, which is zero by conditional independence and centering given $\mathcal F_{T'}$. Apply (AC11) and (ASp9) to get the extra distance factor.

Each dyadic range of widths occurs boundedly many times by (WC2). Thus (AC12) summed over $|j|\ge D$ and all $T$ gives the first two claims of (AC2), by using the distance factor for $W<D$, then simply summing over $W\ge D$. Orthogonality of the differences as in (ASp7) gives the two covariance series. For fixed $T$ the sum of $V_{T,j}$ over $-m\le j\le m$ is a difference of heights at the two endpoints, each a spatial translate of the fixed second-integrable difference of height residuals in (ASp14). Its covariance with $D_{T,0}$ tends to zero as $m\to\infty$ by mixing of the product shift. Absolute summability in (AC12) allows summing the resulting zero identities over $T$.

For each $T$, $\tau_T^2=\sum_j\mathbb E[D_{T,0}D_{T,j}]$ is nonnegative since it is the limit of the variance of partial sums divided by length. We have $\tau^2=\sum_T\tau_T^2$. At $T=0$, $D_{0,i}=(J_{i,0}-U_1 J_{i,0})+\rho V_{0,i}$. In partial sums the second term contributes endpoints with bounded second norm. The first term has sum variance at least $c n$ on $n$ successive sites by the two-reset calculation in [the proof of (ASp6)](shell.md). Thus $\tau_0^2>0$, completing (AC2).

## The joint limit

**Step 6. Linear combinations and tightness.** For any finite real coefficient sequence $(a_i)$ and any fixed $q\ge2$, there is $\eta_q>0$ with
$$
 \left\|\sum_i a_i D_{T,i}\right\|_q
 \le C_q W^{-\eta_q}\left(\sum_i a_i^2\right)^{1/2}.
 \tag{AC13}
$$
We give details since the single-slope estimate (AC5) does not directly give the required pointwise high moments. Let $L$ be the largest dyadic integer at most $W$ and let $I$ be any interval of $L$ consecutive sites. Decompose the coefficients on $I$ into the constant unit vector on $I$ and the orthonormal Haar wavelets at lengths $n=2,4,\ldots,L$. The coefficient variable for the constant vector has $q$th norm $\le C W^{-1/4+\epsilon}$ by (AC10).

At a fixed wavelet size $n\le L$, let $m=L/n$ and $Z_b$ be the sum of the $D_{T,i}$ against the normalized wavelet supported on the $b$th block of size $n$, indexing all blocks on this grid. On any set of $3m$ consecutive such blocks, (AC10) gives
$$
 \left\|\sum_b |Z_b|\right\|_q
 \le C_{q,\epsilon} W^\epsilon
             \min(1,W^{-1/4}\sqrt m).
 \tag{AC14}
$$
For the first estimate use translation by $n/2$ in (AC10) and divide by $\sqrt n$. For the second use the first line of (AC10) and the same normalization. Use the spatial average of (AL5) on the $m$ blocks of $I$ and (AC14) at exponent $2$, obtaining
$$
 \left\|\sum_{b:\,\operatorname{supp}Z_b\subset I} d_b Z_b\right\|_2
 \le C_\epsilon W^\epsilon m^{-1/2}
                    \min(1,W^{-1/4}\sqrt m)\left(\sum_b d_b^2\right)^{1/2},
$$
where the indexing condition means that the underlying wavelet is supported in $I$. At exponent $2q$ the direct bound from (AC14) is the same without $m^{-1/2}$. Interpolation gives at exponent $q$ the factor $m^{-1/(2(q-1))}$ instead of $m^{-1/2}$. For $m\le W^{1/2}$ multiply by the second option in the minimum, and for larger $m$ use the first option. The resulting bound at every size is
$$
 C_{q,\epsilon} W^{-1/(4(q-1))+\epsilon}\left(\sum_b d_b^2\right)^{1/2}.
$$
Summing over the $O(\log(2W))$ sizes, using Cauchy–Schwarz and choosing $\epsilon$ small, proves (AC13) on a single interval with some exponent $\eta'_q>0$.

For the sum on one such interval, conditional projection on $\mathcal G_{T,I,R}$ gives an error bounded by twice the single-interval bound. The error is also bounded by $C_{q,\epsilon,s} W^{1/4+\epsilon} R^{-s}\|a\|_{\ell^2(I)}$ by (AC11). Interpolating with a sufficiently small positive power on the latter and then choosing $s$ large gives $C_q W^{-\eta_q} R^{-2}\|a\|_{\ell^2(I)}$ with $\eta_q>0$. The initial projection at $R=16$ has this bound with a change of constant. Partition into intervals of length $L$ and sum as in Step 3 of [the single-slope moment proof](linear.md). Specifically for dyadic $R$, group the intervals by residues modulo $\lceil8R+8\rceil$, so the projection differences within each class depend on disjoint sets of intermediate rows' sites conditionally on $\mathcal F_{T'}$. Their conditional means vanish. Apply (AL10) within each class, then Cauchy–Schwarz over the classes. The loss $C\sqrt R$ is summable against $R^{-2}$. This proves (AC13).

Summation over $T$ in (AC13) is finite by (WC2). Therefore $\|\sum_i a_iY_i\|_4\le C(\sum_i a_i^2)^{1/2}$, and the fourth norm contribution of $T\ge M$ is bounded by the same expression times a constant tending to zero as $M\to\infty$. The fourth moment of any increment on an interval of length $h$ in $P_n(Y)$ is $O(h^2)$, since the sum of squares of its interpolation coefficients is at most $h$. This proves tightness. For $X$ use (AL2) or (PF3) and (AC1).

**Step 7. Conditional Gaussian limits for a fixed row range.** The remainder follows [the direction helper's argument, Steps 7–8](../direction/current.md). For fixed $T$ and fixed $R$, let $A_i=\mathbb E[D_{T,i}\mid\mathcal G_{T,\{i\},R}]$. Given $\mathcal F_{T'}$ the $A_i$ are centered and families separated by more than $m=\lceil2 R W\rceil$ are independent. Let $f$ be any real step function with finitely many jumps on $[0,1]$. Put $S_n(f,A)=n^{-1/2}\sum_{i=0}^{n-1} f(i/n)A_i$. Then
$$
 \mathbb E[\exp(\mathrm i S_n(f,A))\mid\mathcal F_{T'}]
 \longrightarrow
 \exp\left(-\tfrac12 \sum_{|j|\le m}\mathbb E[A_0 A_j]\int_0^1 f(u)^2\,du\right)
 \quad\text{in first norm}.
 \tag{AC15}
$$
Indeed at fixed lag $j$ the conditional second products $\mathbb E[A_i A_{i+j}\mid\mathcal F_{T'}]$ are translates of a square-integrable function of a product field. Averages over growing intervals converge in second norm to the mean by mixing, proved by approximation by functions of finitely many sites. Summing over the finitely many lags and discarding boundary positions proves convergence in first norm of the conditional variance to the indicated value without the factor $-1/2$. For the characteristic function split into blocks of $\lfloor\sqrt n\rfloor$ sites with gaps of length $m$. The omitted gaps and final remainder have vanishing second norm by finite dependence, so the sum of the conditional variances of the retained blocks also has the same limit in first norm. Each retained normalized block sum $U$ has fourth norm $O(n^{-1/4})$ by (AL10) on fixed residue classes. The conditional characteristic function differs from $\exp(-\mathbb E[U^2\mid\mathcal F_{T'}]/2)$ by at most
$$
 \mathbb E[|U|^3\mid\mathcal F_{T'}]/6+
 \mathbb E[U^2\mid\mathcal F_{T'}]^2/8 .
$$
These errors summed over the $O(\sqrt n)$ blocks vanish in first norm. Conditional independence and the modulus bound one prove (AC15).

At fixed $T$ one can replace $A_i$ by $D_{T,i}$ in (AC15), replacing the variance coefficient by $\tau_T^2$. For clarity, at this fixed $W$ use (AC11) on singleton intervals and sum successive differences of the projections at dyadic radii at least $R$. Group sites at radius $R'$ by residues modulo $\lceil 2R'W+2\rceil$ and use (AL10) with Cauchy–Schwarz as above. The second norm of the normalized error for the step function is $O_{T,f}(R^{-1})$ uniformly in $n$. Taking $f=1$ and comparing variances then sending $n$ to infinity gives convergence of the variance coefficients to $\tau_T^2$. First norm errors for conditional characteristic functions are bounded by the second norm errors for the variables. This proves the replacement.

**Step 8. Independence from the limiting horizontal sums.** For fixed dyadic $M$, any fixed linear combination of grid partial sums of $X$, normalized by $\sqrt n$, differs by $O_M(n^{-1/2})$ in second norm from its projection given $\mathcal F_M$. Indeed the residual of each partial sum is the difference of two height residuals from 20 of bounded second norm at fixed $M$. Use this replacement in joint characteristic functions with the rows $T<M$ of $Y$. Apply (AC15) for $D_{T,i}$ successively in increasing order of $T$. Each remaining factor is measurable in $\mathcal F_{T'}$ and bounded by one in modulus, and the number of replacements at fixed $M$ is finite. Along the given converging subsequence for $X$ the joint characteristic functions therefore factor into those of its limit and independent Brownian motion with variance parameter $\sum_{T<M}\tau_T^2$. Interpolation at finitely many nongrid times costs $O(n^{-1/2})$ in second norm. The tail of the linear combinations of $Y$ tends to zero uniformly in $n$ by (AC13), and $\sum_T\tau_T^2=\tau^2$. Let $M$ tend to infinity. Tightness and finite-dimensional convergence prove (AC3), and give the marginal assertion for $Y$ without a subsequence.

