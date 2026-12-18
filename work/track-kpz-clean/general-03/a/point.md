# Point sources for a polynomial Brownian drift

Take $g(x)=(-x)_+^\nu$ with fixed $\nu>1$ in [the polynomial extension](../coord/diffusions.md), in the same notation as [the Brownian height construction](diffusion.md). A source at site $j$ and time $s$ has raw height $dj+b(d)s$ there and $-\infty$ elsewhere. Sites $i<j$ remain at $-\infty$, and the drift at $j$ is zero. At the sites to its right use the decreasing limit from initial height $-M$ as $M\to\infty$. This note concerns an actual point source. The exponential change of variables and composition of positive kernels are unnecessary.

**Theorem, conditional on Theorem 1.1, the equilibrium and regular-gradient estimates above and the continuous comparison in [B's proof](../b/proposal.md), Section 2.** Jointly with the continuous initial trajectories of Theorem 1.1, the centered point-source field in the same units converges locally uniformly in law on $s<t$ to their common directed landscape. The statement holds for all real raw starting and terminal times and all sites before spatial interpolation. In particular the height from an arbitrary initial row dominates every point-source height shifted to the corresponding initial height. This supplies the lower comparison for hypographs in B's Section 4 with a common linear upper bound.

The only new comparison needed for this application is a subsolution below the difference of two regular trajectories. Write $p=\nu/(\nu-1)$.

## A scalar inequality

**Proved.** Let $Y$ solve the height equation, and let $V$ be a supersolution in the same noise, so the derivative of $V_i-B_i$ is at least $g(V_i-V_{i-1})$. Here $B_i$ denotes the site Brownian motion. In a finite interval and bounded time window suppose both spatial gradients have absolute values at most $M\geq1$. Define
$$
 F_i=Y_i-\frac{M^p}{p-1}(Y_i-V_i)^{1-p}
 \quad\text{when }Y_i>V_i,\qquad F_i=-\infty\quad\text{otherwise}.
 \tag{PS1}
$$
Then wherever $F_i$ is finite, its noise-subtracted derivative is at most $g(F_i-F_{i-1})$, using $g(+\infty)=0$.

Indeed write $d_0=Y_i-V_i>0$, $y=Y_i-Y_{i-1}$, $\delta=(V_i-V_{i-1})-y$ and $\lambda=(M/d_0)^p$. At the predecessor the gap is $d_0+\delta$. The derivative is bounded by
$$
 (1+\lambda)g(y)-\lambda g(y+\delta).
$$
If $y\geq0$ or this expression is nonpositive the claim follows immediately. Otherwise put $u=-y>0$. In the case $\delta<0$ positivity implies $\lambda|\delta|<u$ since $(1+|\delta|/u)^\nu>1+|\delta|/u$. As $d_0(1+\lambda)\geq M\geq u+|\delta|$ in that case, $d_0+\delta>0$.

It remains to prove
$$
 \int_0^\delta \lambda(1+s/d_0)^{-p}\,ds
 \geq \left((1+\lambda)u^\nu-\lambda(u-\delta)_+^\nu\right)^{1/\nu}-u.
 \tag{PS2}
$$
The left side is the correction to $-y$ in $-(F_i-F_{i-1})$. For $0<s<u$ the derivative of the right side as a function of $s$ is
$$
 \lambda\left((1+\lambda)(1-s/u)^{-\nu}-\lambda\right)^{-1/p}.
$$
This is at most the integrand because
$$
 1+s/d_0\leq1+(1+\lambda)s/u\leq (1+\lambda)(1-s/u)^{-\nu}-\lambda.
$$
Beyond $u$ the derivative vanishes. For $\delta\leq s<0$ the derivative formula remains valid and the comparison reverses since
$$
 (1+\lambda)\big(1-(1+|s|/u)^{-\nu}\big)
 \geq (1+\lambda)|s|/(u+|s|)\geq |s|/d_0 .
$$
Integrating toward the negative endpoint gives (PS2).

Suppose a comparison solution $X$ dominates $F$ initially in a finite interval and at the site just to its left at all times. Then it dominates $F$ throughout, by induction from left to right. For a finite $X_i$ use scalar comparison on each open interval where $F_i$ is finite, since $F_i$ tends to $-\infty$ at every entry from an infinite value. For a site of $X$ remaining at $-\infty$ its predecessor is always $-\infty$, so the noise-subtracted derivative of a finite $F_i$ would be nonpositive. Such an interval cannot begin at $-\infty$. This proves comparison for the point source after any positive delay.

## Application of the comparison

**Proved construction and lower bound at a short delay.** For each fixed finite right endpoint the approximations with initial values $-M$ to the right of the pin are ordered, bounded above by any fixed earlier approximation and depend on finitely many Brownian paths. To obtain a lower bound at any positive duration divide the duration into equal portions, one per edge up to that endpoint. If the predecessor is above $A$ through a portion of length $r$ and the noise oscillation there is at most $C$, then the current height at its end is at least
$$
 A-2C-((\nu-1)r)^{-1/(\nu-1)}.
$$
Subtract the local Brownian increment and compare to the solution of $z'=(A-C-z)_+^\nu$ from arbitrarily far below. After each such step use nonnegativity of the drift to continue the lower bound with one more oscillation loss. This gives a finite limit to the right at every positive duration, with bounds on each compact time interval away from the start. Passing to the integral equations on those intervals gives composition there. For each fixed pair of sites the limit is continuous jointly in starting time and positive duration. Indeed at equal durations the two collections of Brownian increments for starts $s,s'$ differ on a fixed finite box by at most $\delta(s,s')\to0$ by continuity. For a finite approximation the height difference at the pin is at most $|b(d)(s-s')|+\delta(s,s')$. At each successive site a uniform bound on the predecessor difference increases by at most $2\delta(s,s')$ by scalar comparison after subtracting the two noise paths, since the initial downstream heights are identical. This estimate passes to the decreasing limit. Continuity in the duration at fixed starting time was already proved. The resulting field is measurable by finite approximation. Order against a finite continuous-input trajectory at the original time follows by first working up to any finite terminal index and taking $M$ sufficiently large for its finitely many initial heights.

Use the notation $H_0,R(H),P$ of B's Section 2 and $S_n,W_n$ at large time $n$. The speed $v=1/D$ is positive and $R(H_0)=o(H_0)$. Thus the interval required at delay $H_0$ lies between $j$ and $j+C H_0$. Brownian oscillations over intervals of length $H_0$ are at most $C H_0^{1/2}n^\epsilon$ with probability tending to one, simultaneously over all relevant sites and times, by covering with a polynomial number of doubled intervals and reflection. The preceding construction gives a centered lower bound $-C H_0^{3/2}n^\epsilon$ there, including the plane changes. Fix $0<\epsilon<1/48$. This loss is $o(S_n)$. The upper source comparison holds at the original time.

**Proved replacement in the interval enlargement.** Use the cell, three slopes and three stationary trajectories of B's Section 2, Steps 1 and 2. Call the central one $Y$ and take the two outer ones to be actual stationary trajectories with the given mean planes $V_\pm^*$. The bounds there need only the estimates on these three trajectories, with common shifts for each particular initial time choice. In raw heights on the moving window let
$$
 V_i=\tau\log\big(e^{V_{-,i}/\tau}+e^{V_{+,i}/\tau}\big),
 \qquad \tau=1+\frac{M}{\nu-1}.
$$
Take $M=n^\epsilon$ large enough to bound their gradients and those of $Y$. This is simultaneous with probability tending to one over the polynomially many cells, slopes and scales by stationary unit moments, a union bound with arbitrarily high order, and the fact that shifts cost nothing. The gradient of $V$ lies between those of the two outer trajectories by order and shifts of the logarithmic sum. It is a supersolution since $z\mapsto g(-\tau\log z)$ is convex for $|\tau\log z|\leq M$, by the derivative ratio $(\nu-1)/|x|$ on the negative axis. Subtraction of the common Brownian motion makes this comparison pathwise.

At the first time $r_1$ we have $V\geq Y$ outside $|\xi|\leq3/4$ by the three plane estimates. On that interval $Y$ has centered height at most $2P$. Thus (PS1) lies below the source shifted up by its known deficit plus $2P$. At each prescribed target at $r_2$ we have $Y-V\geq eP/8$ since the logarithmic sum costs $\tau\log 2=o(P)$ uniformly for $H\geq H_0$. The correction in (PS1) is then at most $C M(M/P)^{p-1}=o(P)$. Comparison gives the same loss of $10P$ as in B. For a precise left boundary choose a fixed raw site to the left of all pins in the cell and all targets, with moving coordinate $\xi$ sufficiently negative throughout the interval. There $V\geq Y$ at all times by the same three plane estimates and the gap of slopes, since scaled times in the cell are bounded. This site and every site up to the rightmost target lie in a polynomial box. The spatial coordinate may use a site a fixed large multiple of $n$ to the left. No estimate on a gradient of the singular solution is needed.

The doubling and union bounds of Step 3 in B are unchanged. The construction works simultaneously for the real starts in a cell since the same trajectories are reused, and the additive shifts give exactly the specified planes. The rounding tolerances use the slack already present there.

**Conditional final comparison.** Use the upper trajectory of B's Step 4 at the earlier grid time and compare it only at the pin, at the original source time. For the lower trajectory $Y$ at the later grid time $b$, take $V$ to be the ordinary trajectory started at $b$ from $-J+|x|$ in the $n$ units. This is a single regular profile for each grid time. The lower tent $Y$ at $b$ lies below $V$ outside the active interval, and inside it lies below the source by the enlarged interval estimate. Thus (PS1) starts below the source. The gradient estimate for regular data in [the polynomial extension](../coord/diffusions.md) gives a bound $M=n^\epsilon$ throughout a polynomial box with probability tending to one for fixed $J$ and mesh. At a far left boundary, $V$ stays above $Y$ throughout. Indeed the global lower bound on $V$ follows by comparison with one stationary trajectory of scaled slope $-1/2$ lowered by a tight constant at $b$. A global upper bound on $Y$ of the form $C+|x|/4$ follows by dominating its bounded-above initial data with the maximum of two stationary rows of slopes $\pm1/8$ raised by a tight constant. To use this last comparison on a polynomial box, the maximum error there is $o(S_n)$ by the maximum estimate and polynomial covering. Both bounds use the spatial envelope with tolerance $1/16$. Taking a site a sufficiently large multiple of $n$ to the left ensures $|x|\to\infty$ throughout.

Uniformly on the positive-gap terminal compact, $Y$ exceeds $V$ by at least $J/8$ in scaled units with probability arbitrarily close to one by first taking $J$ large, then the mesh small, then $n$ large. This follows from continuous-input convergence for the finite lists and the reference parabolic estimate, as in B. The correction in (PS1) is then $o(S_n)$ uniformly. The upper and lower comparisons therefore yield the asserted limit. The continuity for fixed sites established above makes the suprema measurable on compact sets of real times. Each compact with positive scaled time gap uses only terminal sites to the right of the pin for all large $n$.

## Other drifts

**Proved extension to the softplus power.** For $g(x)=(\log(1+e^{-x}))^\nu$ with $\nu>1$, the same result follows with a larger $M$ in (PS1). Write $\phi(x)=\log(1+e^{-x})$. At any $y$ take $a=-\phi'(y)>0$ and $u=\phi(y)/a$. Then
$$
 g(y+z)\geq a^\nu (u-z)_+^\nu,\qquad g(y)=a^\nu u^\nu,
$$
by the supporting line for $\phi$. Also $u=(1+e^y)\log(1+e^{-y})\leq C(1+|y|)$. Increase $M$ by a fixed factor so that $u+|\delta|\leq M$ under the original gradient bounds. After the supporting inequalities on $g(y+\delta)$ and $g(F_i-F_{i-1})$, the proof is exactly (PS2), with this $u$. The short-delay lower bound only uses $g(x)\geq(-x)_+^\nu$. The supersolution for the two outer trajectories uses $\tau=C(1+M)$ as in the polynomial extension. Every remaining comparison is unchanged.

**Proved extension to the exponential mixtures of [Theorem BD](diffusion.md).** The drift is at least $c(-x)_+^2$ for some fixed $c>0$, so the short-delay proof applies with that constant. In this case B's maximum test at the delayed time holds directly without (PS1). Indeed take the usual fixed-temperature logarithmic sum of the regular solutions and the point solution, with the zero exponential where the latter is $-\infty$. Its noise-subtracted derivative on the left is the ordinary regular average. At the pin the point term has zero drift and contributes zero to the weighted sum of exponentials of negative gradients because its predecessor has zero exponential. The same Jensen inequality as in Theorem BD thus makes this logarithmic sum a supersolution everywhere. Compare with the evolution of the finite maximum on left cutoffs. Composition of the point solution after the delay follows from the coordinate equations. This proves the delayed comparison uniformly for all starts, so B's Section 2 applies.
