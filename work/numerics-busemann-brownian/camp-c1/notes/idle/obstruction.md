# The variance visible to separating cuts

Take the uniform label realization of [Proposition 3](stabilization.md) at $t_*$. For $x=(0,0)$, $y=(n,0)$, $n\geq1$, let $f=B(x,y)$ and $\mathcal H_z=\sigma(U_w:w\geq z)$ for $z=x,y$ in the coordinatewise order. Use $Q_S$ and $T_{x,S}$ of [Proposition 4](cuts.md) for every lower set $S$ with $x\in S$, $y\notin S$. Denote by $\mathcal L_n$ the closed linear span in $L^2(\mathcal H_x)$ of all $Q_S h$ for these sets and all $h\in L^2(\mathcal H_x)$.

**Proposition 7.** Proved at author level. The space $\mathcal L_n$ equals the orthogonal complement of $L^2(\mathcal H_y)$ in $L^2(\mathcal H_x)$. In particular, for every real $X\in\mathcal L_n$ with positive second moment,
$$
 \frac{\mathbb E[fX]^2}{\mathbb E X^2}\leq
 \sup_{0\ne Z\in\mathcal L_n}\frac{\mathbb E[f Z]^2}{\mathbb E Z^2}
 =\mathbb E\operatorname{Var}(f\mid\mathcal H_y)=k_n^{\to}(0)
 \leq C n/\log(2n)\,,
 \tag{IO1}
$$
where $k_n^{\to}(0)$ is the conditional variance averaged over the future for the vertical slab of width $n$, defined as in [the row estimate (SG1)](../sign/REPORT.md) after interchanging the coordinates. The square in the supremum uses real functions.

For every list $S_1,\ldots,S_p$ of such separating sets, put $T_i=T_{x,S_i}$. Then
$$
 \frac p{12}+2\sum_{i<j}\operatorname{Cov}(T_i,T_j)\geq
 \frac{p^2}{144 k_n^{\to}(0)}\geq c p^2\frac{\log(2n)}{n}\,.
 \tag{IO2}
$$
More generally, for any fixed nonzero positive integer $m$, the variance of the sum of the $-\sin(2\pi m T_i)$ is at least $p^2/(4\pi^2 m^2 k_n^{\to}(0))$. In (IO2) with $p=n$ the off-diagonal sum is at least $c' n\log(2n)$ for all sufficiently large $n$, even when the lower sets are chosen with arbitrary deterministic shapes.

## Proof

**Step 1. The closed span, proved.** A separating lower set contains no point northeast of $y$, since it excludes $y$. Thus every function of $\mathcal H_y$ is invariant under the rotation of each such set. The ranges of the $Q_S$ are orthogonal to these functions. Conversely, expand on the product Fourier basis of [Proposition 5](cuts.md) restricted to the quadrant at $x$. A basis mode outside $L^2(\mathcal H_y)$ has a nonzero frequency at some $v\geq x$ with $v\not\geq y$. If $v=x$, the lower set $\{w:w\leq x\}$ detects its nonzero frequency and $Q_S$ retains the mode. Otherwise take the lower set $\{w:w\leq v\}$ and the same set with $v$ removed. Both separate $x,y$, and their total frequencies differ by the nonzero frequency at $v$. At least one of their projections retains the mode. Taking closed spans proves the assertion. The use of complex exponentials can be replaced by their real and imaginary parts for real random variables. Orthogonal projection of $f$ onto this span is $f-\mathbb E[f\mid\mathcal H_y]$, giving the first equality of (IO1) by Cauchy–Schwarz. The membership $f\in L^2(\mathcal H_x)$ follows by summing the horizontal edges in (IS2).

**Step 2. The slab variance, proved.** Use the joint realization in Step 2 of [Proposition 3](stabilization.md), choosing $U_w=\{B(w,y)+\Theta\}$ with $\Theta$ a uniform phase independent of the full original weight field. This has the same law of $(B,U)$ as the label factor by Steps 2 and 3 there. In this realization
$$
 \mathcal H_y=\sigma(\omega_v:v\geq y)\vee\sigma(\Theta)
 \quad\text{up to null sets}.
$$
Indeed for $w\geq y$ the difference $B(w,y)$ is measurable in those future weights by its point-to-point limit. For the reverse inclusion, $\Theta=U_y$ and each $\omega_v$ for $v\geq y$ is the minimum of two outgoing increments in (IS2), each measurable in $\mathcal H_v\subseteq\mathcal H_y$. Also $f$ is measurable in weights at $v\geq x$. All weights in columns at least $n$ below the horizontal axis are independent of these latter weights. Conditioning $f$ on $\mathcal H_y$ therefore gives the same conditional first and second moments as conditioning on all weights in columns at least $n$. This proves the equality with $k_n^{\to}(0)$. It is positive since $f$ contains the fresh initial uniform additively.

For the upper bound use Steps 1 to 4 of [the proof of (SG1)](../sign/REPORT.md) with the coordinate roles interchanged. To justify the direction change, reflection takes $t_*$ to $1-t_*$, also an interior maximizer of the symmetric function in [01, (M2)](../../results/01-moments/proof.md). The needed hypotheses are (M1) for runs and edges in either direction and the maximum, exit tails and restriction error of [05, (B6) to (B10)](../../results/05-slab/proof.md) in the reflected slab. These latter statements follow by the same Steps 1 and 2 of 05 applied after reflection, using the positive mean gap above $1/2$ for both increments from 01 and the reflected tangent to the symmetric shape. The choice of the smallest maximizer never enters those estimates. This gives the final bound in (IO1).

**Step 3. The overlap lower bounds, proved.** By (IC1) in [cuts.md](cuts.md) the variable $T_i-1/2=Q_{S_i} f$ lies in $\mathcal L_n$ and $\mathbb E[f(T_i-1/2)]=1/12$. Apply (IO1) to $X=\sum_i(T_i-1/2)$ and expand the variance. This gives (IO2). A centered square-integrable function of $T_i$ also has zero average under the rotation of $S_i$ by (IC1), so it lies in $\mathcal L_n$. The scalar product for the negative sine function is $1/(2\pi m)$ by [the last paragraph of harmonics.md](harmonics.md), giving the last bound.

## What remains

The obstruction concerns the linear span of functions having zero mean under at least one separating rotation. Products of clocks from different cuts need not have that property. The remaining variance is
$$
 v(n)-k_n^{\to}(0)=\operatorname{Var}(\mathbb E[B(0,ne_1)\mid\mathcal H_{ne_1}])\,.
$$
A positive linear lower bound on $v(n)$ requires this predictor to have positive linear lower variance as well, since (IO1) is sublinear. This leaves the adjacent covariance bound (I3) in [06](../../results/06-idle/proof.md) open.
