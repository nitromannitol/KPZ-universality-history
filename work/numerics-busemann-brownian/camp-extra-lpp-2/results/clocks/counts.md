# Diffusive upper estimates for event counts

**Scope.** Use a stationary law on the finite system in [Theorem 1](contact.md), with a fixed cut $F=F_s$ of rate $r>0$. Let $N(t)$ count the increases of $F$ on $(0,t]$ in a stationary realization. Denote by $N^\circ(t)$ the law of the future count after a typical increase, excluding that increase. More explicitly, choose the lift just after a jump as in the left member of (C2) and use independent future clocks. A path order below means comparison against bounded coordinatewise nondecreasing tests at every finite list of nonnegative times.

**Theorem 2.** The following orders and estimates hold:
$$
 N^\circ\ \preceq\ N\ \preceq\ N^\circ+1,
 \qquad
 \mathbb E e^{\theta(N(t)-rt)}\le
       \exp\big(rt(e^\theta-1-\theta)\big)
       \quad(t\ge0,\ \theta\in\mathbb R).
 \tag{N1}
$$
Let $V(t)=\operatorname{Var}N(t)$. Then
$$
 V(t)=rt-2r\int_0^t\big(ru-\mathbb E N^\circ(u)\big)\,du,\qquad
 0\le ru-\mathbb E N^\circ(u)\le1.
 \tag{N2}
$$
In particular $0\le V(t)\le rt$ and $|V(t)-V(v)|\le r|t-v|$. If $r$ stays bounded and $L\to\infty$, the laws of $(N(Lt)-rLt)/\sqrt L$ are tight with continuous limits in $D[0,1]$, even with changing finite systems. The bounds on counts include all moments of centered counts on scales $rt\ge1$, with constants independent of the finite system.

**Proof.** For a feasible starting state normalized to $F=0$, the count at each time is the cut applied to the new state. Common clocks preserve order of starting states and commute with a common translation. The left inequality of (C2) therefore gives the first order. For the second, start from the pre-jump member of (C2) and use independent future clocks, leaving out the designated jump. Its initial state is at most the corresponding post-jump state plus $\mathbf1$, since an actual jump adds one at a site and increases $F$ by one. This proves the second order. The intermediate simulation from the pre-jump state does not force a new jump at time zero.

For a test $\phi$ of polynomial or exponential growth, summing the successive differences of $\phi$ on count **suffixes** gives
$$
 \mathbb E\phi(N(t))-\phi(0)
   =r\int_0^t \mathbb E\big[\phi(1+N^\circ(u))-\phi(N^\circ(u))\big]\,du.
 \tag{N3}
$$
Here each jump sees the count strictly following it. To check the averaging, integrate over a distinguished clock opportunity at time $t-u$ and site $i$, with intensity $a_i\,du$. The earlier and later clocks have the ordinary independent Poisson laws. This follows first for functionals of ordered clock times by inserting the distinguished time into their joint density, then by linearity and approximation. The earlier configuration modulo translations has law $\pi$ and the opportunity changes the cut exactly in the unique-minimum case of (C2). Summing over sites gives the claimed post-jump law. The number of opportunities has all exponential moments for a fixed system and time.

For $\phi(x)=e^{\theta x}$ put $m_\theta(t)=\mathbb E e^{\theta N(t)}$. From (N3), almost everywhere
$$
 m_\theta'(t)=r(e^\theta-1)\mathbb E e^{\theta N^\circ(t)}
           \le r(e^\theta-1)m_\theta(t).
$$
For negative $\theta$ the expectation comparison is reversed before multiplication by the negative factor. Integrating gives (N1). For $\phi(x)=x^2$, subtract $r^2t^2$ and use the orders and the mean $rt$ to obtain (N2).

For completeness, applying (N1) with $\theta=\pm\min(1,x/(2rt))$ and using $e^\theta-1-\theta\le\theta^2$ for $|\theta|\le1$ gives
$$
 \mathbb P\{|N(t)-rt|\ge x\}
 \le 2\exp\big(-c\min(x^2/(rt),x)\big)\quad(t,x>0)
 \tag{N4}
$$
with a numerical $c>0$. Integrating this bound gives centered $q$th absolute moments at most $C_q(1+(rt)^{q/2})$ for $q\ge1$. On the integer time grid, stationarity therefore gives fourth moments for increments of the centered counts bounded by $C|i-j|^2$ with a common upper bound on $r$. Linear interpolation after dividing by $\sqrt L$ gives a fourth moment bound $C|u-v|^2$ for all increments on the scaled time interval. Within a mesh interval use the fourth power of the interpolating fraction, and split at the first and last grid points for other intervals. This implies tightness in continuous paths by the usual moment criterion. On each unit interval of physical time, monotonicity of the count bounds the error of the interpolation by that interval's count divided by $\sqrt L$. A union bound using (N4) makes their maximum tend to zero in probability. This proves the final assertion. $\square$

## Author check

The rate in (N3) is that of the cut, independent of the total rate of unsuccessful opportunities. Using prefixes in that telescoping formula would require the reversed event law. The future-only argument needs just the post-event law of (C2) and the explicit relation of the two tilted initial states. The additive one in (N1) compares whole cumulative count vectors. It gives no order of the differences over two later times. Small values of $rt$ are covered by the constant in the moment bound. The argument uses a finite system for Poisson clock integration, but its resulting estimates have no factor of the number of sites. This proves neither a Gaussian limit nor strict positivity of a limiting variance rate.

## A sharper scalar comparison

**Corollary 3.** Let $T_m$ be the time to the $m$th subsequent increase from the post-event law, $m\ge1$. In convex order,
$$
 N(t)\ \le_{\rm cx}\ {\rm Poisson}(rt),\qquad
 T_m\ \le_{\rm cx}\ {\rm Gamma}(m,\text{rate }r).
 \tag{N5}
$$
Here convex order means equality of means and domination of the expectation of $(x-u)^+$ for every $u$, equivalently domination for all convex tests for which the right side is finite. Consequently
$$
 \mathbb E T_m=m/r,\qquad
 \operatorname{Var}T_m\le m/r^2,\qquad
 \mathbb P\{|rT_m-m|\ge x\}\le 2e^{-c\min(x^2/m,x)}\quad(x>0).
 \tag{N6}
$$

**Proof and check.** Fix $t$ and use an independent rate-$r$ Poisson process $Q$. For a convex test $\phi$ with bounded slope, put $\phi_s(x)=\mathbb E\phi(x+Q(t-s))$, $0\le s\le t$. It satisfies $\partial_s\phi_s=-r\Delta\phi_s$, where $\Delta\phi_s(x)=\phi_s(x+1)-\phi_s(x)$ is nondecreasing. Formula (N3) and the first order in (N1) give
$$
 \frac{d}{ds}\mathbb E\phi_s(N(s))
 =r\mathbb E[\Delta\phi_s(N^\circ(s))-\Delta\phi_s(N(s))]\le0
$$
almost everywhere. Differentiation with the test varying follows by the Poisson series and (N3), or the product rule on individual count probabilities, whose summed absolute derivatives are at most $2r$ by (N3). Bounded increments suffice to justify the rule by truncation since the counts are dominated by the combined clock count on $[0,t]$. Integrating gives the first comparison. Both means are $rt$.

Now (N3) for $\phi(x)=(m-x)^+$ gives
$$
 \mathbb E (m-N(t))^+= r\int_t^\infty\mathbb P(T_m>u)\,du
                     = r\mathbb E(T_m-t)^+ .
 \tag{N7}
$$
Indeed $N(t)\to\infty$ in probability by (N2), so the expectation at infinity vanishes. This formula at zero also gives the mean. For $Q$ the same identity holds with the gamma waiting time, by the Poisson probabilities or independent exponential spacings. The first comparison applied to (N7) proves the second for $t\ge0$, and the means suffice for $t<0$. Convex order extends by integration of positive parts against the second derivative measure of a convex function, adding an affine term. Use the gamma second moment and apply the convex tests $e^{\theta(rx-m)}$ for $|\theta|\le1/2$, whose gamma expectations are at most $e^{m\theta^2}$. Optimizing with $\theta=\pm\min(1/2,x/(2m))$ gives (N6). The calculation uses the count at ordinary time on the left of (N7) and event time on the right.
