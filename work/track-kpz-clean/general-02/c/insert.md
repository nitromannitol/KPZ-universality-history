# From equilibrium to fixed data

Let $w=1+|x|$ or $w=\sqrt{(1+|x|)\log(2+|x|)}$ and put $E_w=\{f\in C(\mathbb R):f=o(w)\}$ with norm $\|f/w\|_\infty$.
Use linear interpolation on vanishing spatial meshes.
Here is a short version of the [microscopic criterion](proposal.md) for finite-dimensional distributions.

**Proposition, conditional.**
Suppose the microscopic height transitions are Markov, homogeneous in space and time, preserve stochastic order and commute with constants.
Assume their scalar means $F_t$ at zero are finite, convex and submodular on all profiles of growth $O(w)$, and for each $T<\infty$ there are $c>0,C<\infty$ such that
$$
 F_t(cw)-F_t(0)\le C\qquad(0\le t\le T)
$$
uniformly in the mesh.
Let $W$ be the pinned initial row with stationary increments.
Assume the repinned row stays equal in law to $W$, that $W$ converges to $B$ in $E_w$ in law, and that the second moments of the stationary changes at zero are bounded uniformly up to each fixed time.
Suppose every stationary pair limit at durations approaching a rational $0<t\le1$ satisfies (1.2) with common constants, and the three numbers (6.1) are common at time one.
Then from every sequence of data converging in $E_w$, all finite-dimensional laws converge to those of (1.4), including at varying sites and times with arbitrary real limits.

**Proof, conditional.**
For $|u|\le A+cw/2$ the means at sites $|y|\le J$ satisfy
$$
 F_{t,y}(u+\delta w)-F_{t,y}(u-\delta w)\le C_{A,J}\delta
 \qquad(0<\delta\le c/2)\,.
$$
Indeed on the line $u+sw$, $|s|\le c/2$, the range is at most $2A+2cJ\operatorname{Lip}(w)+2C$ by order, translations and convexity at zero.
Bound the secant slope by that from $-\delta$ to $c/2$.
For a unit Lipschitz test in the sum norm of $k$ observations the expectations from inputs between these two bounds differ by at most $2k C_{A,J}\delta$.
Add the sum of the observations to either sign of the test and use stochastic order of the joint observations by the Markov property.

Extract only the equilibrium rows at rational times in the countable product of $E_w$.
Rounding is immaterial.
Indeed stationary mean changes are linear with bounded slope.
Section 2 bounds the limiting centered first absolute moment at each rational $h\le1$ by $C h^{\gamma/2}$.
Write an increment of vanishing duration as a difference of observations at two times tending to $h$ and send $h$ to zero.
This gives convergence to zero at every site, hence in $E_w$ by tightness of the two rows.

For data approaching $f$, condition $W+f(0)$ to lie in the ball of radius $\delta$ about $f$.
At each continuity radius this event has positive limiting probability by Brownian support.
The conditioned observations converge, and approximate the deterministic ones against bounded Lipschitz tests to within $O(\delta)$ independently of the conditioning probability.
This gives limiting cylinder laws continuous in the input, with integrable heights by truncation.
Order and shifts pass directly.
Submodularity for bounded changes passes by subtracting one of the four quantiles in every term before integrating, since quantile differences are bounded by the sup norm input difference.

Given the equilibrium past, the limiting conditional laws are precisely these cylinder laws from the current row.
Indeed test against finitely many past rows and pass to the limit in the microscopic conditional expectation by convergence along every converging input sequence.
This suffices for (2.4) and (5.1), the two composition steps of the equilibrium proof.
The modified inputs in Section 5 require only finitely many terminal sites.
Rational subdivisions thus identify each rational transition and the stationary process.
Approximate real times by rationals using the vanishing-duration estimate and reference continuity, then condition once more on shrinking initial balls.
