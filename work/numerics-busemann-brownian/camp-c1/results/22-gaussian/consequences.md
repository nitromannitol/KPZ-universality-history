# Consequences for adjacent blocks and the functional limit

Use [Theorem 1](proof.md), (GT1), and the same notation at the chosen horizontal mean $a$. Write $v(n)=\operatorname{Var}(S_n)$. All limits in this note concern integer scales unless specified.

**Corollary 2. Author claim.** The following gives mutually exclusive cases up to the choice of a subsequence in the first two.

1. If (GT1) fails, either $v(n)/n\to\infty$ on a subsequence or $v(n)/n\to0$ on a subsequence.
2. If (GT1) holds and some subsequential process limit is non-Gaussian, the claimed Brownian convergence fails. In this case a non-Gaussian subsequential law already occurs on $[0,1]$.
3. If (GT1) holds and all subsequential limits in $\mathcal C$ are Gaussian, then
$$
 \lim_{N\to\infty}\sup_{m,n\ge1,\ m+n=N}
       \frac{|\operatorname{Cov}(S_m,S_{m+n}-S_m)|}N=0,\qquad
 \frac{v(\lfloor tN\rfloor)}{\lfloor tN\rfloor}-\frac{v(N)}N\longrightarrow0
 \tag{GT12}
$$
for each $t>0$, locally uniformly in $t$. Moreover $P_n/\sqrt{v(n)/n}$ converges to standard two-sided Brownian motion in $\mathcal C$. The original functional limit with fixed finite positive diffusivity in $D[0,1]$ then holds if and only if $v(n)/n$ converges. Its set of limit points is a compact interval in $(0,\infty)$, possibly a singleton.

In particular the first limit in (GT12) is a necessary qualitative form of (AD1) for the target, without a power rate. It does not imply convergence of $v(n)/n$.

**Proof.** If the upper bound fails in (GT1), Jensen gives the unbounded variance ratio. Otherwise the upper bound implies all finite moment estimates at scale $\sqrt n$ by [20, (PF3),(PF14)](../20-profile/proof.md). Finite-length first absolute moments are positive since the initial uniform is an independent additive term. If the lower bound fails, take an increasing subsequence with $\mathbb E|S_n|/\sqrt n\to0$ and interpolate with the fourth moment estimate.

Under (GT1), tightness and the moment estimates apply. If a subsequential limit in $\mathcal C$ is non-Gaussian, some finite list of its values has a non-Gaussian law. Add the value at zero to the list. Translate the leftmost time to zero and subtract its value, using stationary increments. The resulting vector is still non-Gaussian since the old values can be reconstructed by subtracting the translated value indexed by the old zero. This vector fits in $[0,M]$ for some positive integer $M$. Stretch the discrete subsequence of lengths by the factor $M$, using the identity $P_{Mn}(t)=P_n(Mt)/\sqrt M$. This gives a non-Gaussian subsequential limit on $[0,1]$. Replacing the interpolation with steps changes the sup norm on each compact by a quantity tending to zero in probability, by a union bound with the finite moments of order greater than two of a unit increment. The overall minus sign is immaterial for Gaussianity.

In case 3 every subsequence has a further one converging to a multiple of Brownian motion by Theorem 1. Along it $v(N)/N$ tends to the variance at one by uniform integrability. For sequences $m/N\to u\in[0,1]$ and $t_N\to t>0$, convergence of the corresponding second moments follows also at moving points by tightness and the uniform higher moments on compact intervals. Independence of disjoint Brownian increments and linearity of their variances give both conclusions in (GT12) by compactness of the parameter sets. Scaling by the square root of the actual variance ratio now gives the claimed common limit. The step interpolation estimate gives the same limit on $[0,1]$ with the sign in the question. Convergence to a fixed Brownian law necessarily implies variance convergence by uniform integrability. Finally the ratios stay in a compact subset of $(0,\infty)$ by (GT1), (PF3), and consecutive ratios differ by $o(1)$ by (GT12), which gives the interval assertion. $\square$

**Scope.** No choice between the cases has been made at the selected mean. Variance oscillation in the third case is not put forward as a verified counterexample under the terms of the addendum.
