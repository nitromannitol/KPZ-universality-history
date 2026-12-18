# Convergence from one equilibrium

Work in rescaled space, time and height, with spatial mesh $\ell_n\downarrow0$ and time mesh $\Delta_n\downarrow0$.
For a weight $w$ equal to either $1+|x|$ or $\rho(x)=\sqrt{(1+|x|)\log(2+|x|)}$, put $E_w=\{f\in C(\mathbb R):f=o(w)\}$ with norm $\|f\|_w=\sup |f|/w$.
Use linear interpolation of lattice profiles.
Write $B$ for two-sided Brownian motion pinned at zero with variance rate two.
All statements below are unrefereed and conditional on the indicated hypotheses.

The [short version](insert.md) gives the single-input argument.

## A criterion for microscopic models

Let $K^n_t$ be time-homogeneous Markov transitions of real height profiles on the lattice, commuting in law with spatial lattice translations and addition of constants.
They preserve stochastic order of profiles.
An ordered pair of inputs must admit an ordered coupling of the two output rows.
Assume the following for each finite $T$.

1. For $0\le t\le T$ the mean $F^n_t(f)=\mathbb E (K^n_t f)(0)$ is finite, convex and submodular, and for some $c>0$ and $C<\infty$ independent of $n,t$,
$$
 F^n_t(cw)-F^n_t(0)\le C\,. \tag{MC1}
$$
Here the inputs include all profiles bounded in absolute value by a multiple of $w$.
For a function of finitely many input heights convexity follows from submodularity, order and constant shifts.
2. In equilibrium $X^n_0=W_n$ is pinned with stationary spatial increments and $W_n$ converges in law to $B$ in $E_w$.
At each time $X^n_t-X^n_t(0)$ has the law of $W_n$.
Write $D^n_t=X^n_t-W_n$.
Require $\sup_{n,t\le T}\mathbb E|D^n_t(0)|^2<\infty$.
3. Require the separation estimate (1.2) of [the equilibrium proof](../../manuscript/evolution/evolution.tex) for the stationary observations only in the following sense.
Take the constants $C_k$ independent of all the observation lists, tests, times and cuts.
For each rational $0<h\le1$, each sequence of durations $t_n\to h$, every cut, $r\ge h^\gamma$, and every continuous test valued in $[0,1]$ of finitely many coordinates, the limsup of the absolute difference between its expectations for the joint and product laws is at most $C_k(h^\gamma/r)^k$ for every $k>0$ and one $\gamma>1/2$.
On each side observe increments of $W_n$ internal to that side and values of $D^n_{t_n}$ at distance at least $r$.
Use lattice approximations from within those regions.
4. Require the three numbers in (6.1) of the equilibrium proof to be common to the stationary subsequential pairs at time one.
A second-moment version is given below.

**Theorem, conditional.**
For every deterministic $f_n\to f$ in $E_w$, the heights converge in all finite-dimensional distributions, including along varying observation points and durations tending to arbitrary real limits.
The limit is the Markov process with transitions
$$
 f\longmapsto m t+(S_{\kappa t} f)(\cdot+vt)\,, \tag{MC2}
$$
where $S$ is evolution by the directed landscape, $S_0$ is the identity, and $m,v,\kappa$ are the numbers from hypothesis 4 with $\kappa\ge0$.
The same holds jointly with independent initial data converging in law in $E_w$.
With ordered random maps commuting with constants and composing in independent time intervals the convergence is joint for finitely many such evolutions driven by the same noise, with one directed landscape.
The approximations of equal limiting start or observation times may differ.
With the additional order and equilibrium tightness assumptions below the convergence holds locally uniformly in space, or in space and time.

The [product equilibrium lemma](independent.md) proves (MC1) for $w=\rho$ under hypothesis 2 and independent increments $\sqrt{\ell_n} Z$ of fixed law after normalization, with a finite moment above two, provided the submodular mean uses finitely many heights at each mesh or satisfies the continuity condition in that lemma.
The same maximal estimate there and the functional central limit theorem give the required convergence of $W_n$.
Two neighboring slopes can give (MC1) for the larger weight $1+|x|$.
For an observed coordinate the [conditional prediction test](prediction.md) replaces exact stationarity and the microscopic Markov property in the marginal conclusion.
The [lattice comparison](lattice.md) applies to heights with bounded lattice increments.

### Proof of the marginal assertion, conditional

**Continuity of scalar tests.**
Fix finitely many observations, in $|y|\le J$ and times at most $T$.
For $|u|\le A+cw/2$ and $0<\delta\le c/2$, the mean at any one such point satisfies
$$
 0\le F^n_{t,y}(u+\delta w)-F^n_{t,y}(u-\delta w)
 \le C_{J,A}\delta\,. \tag{MC3}
$$
Indeed convexity bounds the slope from $-\delta$ to $\delta$ above by the slope from $-\delta$ to $c/2$.
By translation, shifts and order the range of the mean on the latter interval is at most $2A+2cJ\operatorname{Lip}(w)+2C$, using $F^n_t(0)-F^n_t(-cw)\le C$ by convexity.
One can therefore take $C_{J,A}=4(2A+2cJ\operatorname{Lip}(w)+2C)/c$.

For inputs between these two bounds the expectations of a function of the observations with Lipschitz constant one for the sum norm vary by at most $2k C_{J,A}\delta$ for $k$ observations.
Indeed the joint observations are stochastically ordered for ordered data, by iteration of the microscopic kernels for bounded increasing functions.
Add the sum of the observations to either sign of the test to get increasing functions, using integrability to remove truncations.
Compare both inputs to the lower bound.
In particular, for data approaching a fixed $f\in E_w$, one fixed $A$ suffices.

**Extract only stationary rows.**
At each rational time take the stationary process at the preceding mesh point.
The rows are jointly tight in the countable product of $E_w$ by hypothesis 2.
Take a subsequential limit.
The same limiting rows occur for every choice of times tending to those rational times.
Here are details concerning time zero.
Every stationary pair limit at positive rational $h\le1$ satisfies (1.2) on whole half-lines.
Continuous tests give the total variation bound on every finite set by regularity, and increasing finite sets dense in the observation domains suffice by continuity.
Consequently the median argument in Section 2 of the equilibrium proof gives $L^1$ deviations from the limiting mean at most $C h^{\gamma/2}$.
The microscopic means of the stationary changes are additive by repinning, hence linear with uniformly bounded slopes by hypothesis 2, and first moments pass to limits.
For $u_n\to0$, write a stationary increment of duration $u_n$ as the difference between observations at $a_n+u_n$ and $a_n$ with $a_n\to h>0$ rational.
Both expected absolute changes from zero have limsup at most $C(h+h^{\gamma/2})$.
Send $h$ to zero.
This controls increments at every site by spatial stationarity of the changes.
Joint tightness of the two rows in $E_w$ upgrades convergence of their difference to zero in probability in that space.
It also proves the claim about rounding.

**Condition the initial row.**
Fix $f_n\to f$.
For each small $\delta>0$ with null boundary probability, condition $W_n+f(0)$ to be in the $E_w$ ball of radius $\delta$ about $f$.
This event has limiting probability strictly positive.
Indeed $B$ has full support on the pinned subspace by the small-ball and piecewise linear shift proof in Section 5 of the equilibrium proof, which works unchanged with $w$.
The conditioned finite observations converge along the stationary subsequence, by convergence of the stationary rows.
They approximate the laws from $f_n$ to within $O_{J,A,k}(\delta)$ against all unit Lipschitz tests by (MC3).
The constant is independent of the probability of conditioning.
Thus the deterministic laws have a unique limit along this subsequence.
For example use tightness from the conditioned approximants, then compare two limit laws by bounded Lipschitz tests.
The argument works for moving sites, fixed rational limiting times, and any finite list.
The limiting heights have finite first moments by (MC3), the conditional second-moment bound for a fixed ball and truncation.

**Use the Markov property only in equilibrium.**
Write $P_t(f)$ for the consistent limiting finite-dimensional output laws at rational duration $t$.
The preceding argument gives continuity of all cylinder expectations of bounded Lipschitz functions in the input and sites.
For ordered inputs the corresponding finite output vectors admit an ordered coupling by taking limits of couplings, using restrictions to the lattice.
Constant shifts and spatial translations pass to these laws.
For two profiles of bounded difference the submodular inequality for the scalar means passes to the limit.
Indeed at each quantile their outputs and those of their lattice maximum and minimum differ by at most the sup norm difference of the two inputs, by order and shifts.
Subtract one quantile from each of the other three, use almost everywhere convergence of the quantiles, and integrate the bounded differences.
This gives in particular convexity along bounded changes by the iteration in Section 2 of the equilibrium proof.

Given the stationary past through rational $s$, the limiting conditional law at $s+t$ is $P_t(X_s)$ on every finite list.
To see this, multiply the microscopic conditional expectation by a bounded continuous past test and pass to the limit.
The convergence of the conditional expectation holds along every converging sequence of input rows in $E_w$ by the conditioning argument.
One may couple the finitely many past rows to converge almost surely, or use uniform convergence on compact sets with converging lattice approximations.
The same assertion holds for constant shifts of the entire stationary process.

**Apply the equilibrium argument.**
Sections 2 to 5 of the equilibrium proof now apply to rational times with the following precisions, detailed in [the check of the comparison](audit.md).
All entire random profiles used there for the unknown evolution are stationary rows, their translations and bounded modifications, belonging to $E_w$.
The mean of the change is linear on rational times by additivity alone.
The only uses of composition for the unknown transition are the conditional mean of a stationary increment in (2.4) and $P_{s+h}$ on the input $B+c$ in (5.1), both supplied by the preceding paragraph.
For the latter, the obstacle is independent of the initial row and the future.
The subsequent comparison evaluates $G_s$ on modified inputs only at a finite list of sites and needs only the finite-dimensional ordered coupling and submodularity for bounded changes just proved.
The reference landscape estimates and the proof recovering the joint stationary law are unchanged.
Each rational $T$ uses the rational subdivision $h=T/j$.
This proves that the pair $(B,P_T B)$ has the reference law with the constants in (MC2).
Conditioning on balls once more identifies each deterministic finite-dimensional transition.
It also identifies the stationary process at all rational times by its conditional laws.
For several times from $f_n$, use the conditioned stationary approximation above and let the radius tend to zero in the reference coupling.
Confinement and continuity in the initial row follow from the parabolic estimate of DOV, Corollary 10.7.

For real limiting times approximate by rationals in the stationary process.
The vanishing-duration estimate above gives a vanishing error in probability as the rational approximations approach the desired times, by a diagonal sequence argument.
In the reference process continuity, including at zero, follows from the same parabolic estimate.
On compact endpoint sets the term $-(x-y)^2/t$ confines starts as $t\downarrow0$ to a vanishing neighborhood of $y$, and the correction is $O(t^{1/3}(1+|\log t|)^{4/3})$ on compact sets.
Apply conditioning and (MC3) at the desired times.
Random inputs independent of the future follow by convergence along every deterministic converging sequence.

### Several initial profiles, conditional

Suppose now that the transitions are implemented by measurable random maps on each time interval, almost surely ordered and commuting with constants as maps, composing exactly and independent on successive intervals.
The proof uses only countable sets of observation and start times.
For $\kappa=0$ convergence follows from the deterministic marginal limits.
Otherwise move into the frame of (MC2) and rescale time to reduce to the reference marginal $S_{t-s}$.
Concretely, at original times $s<t$ apply the original maps to $f(\cdot+vs)$, evaluate at $\cdot-vt$ and subtract $m(t-s)$, using one fixed lattice rounding of the frame shift at each cut.
Index the resulting maps by $\kappa s,\kappa t$.
All order and composition comparisons below survive this change of variables.
The bounds (MC3) apply at the translated sites.
Repinning a translated stationary initial row gives the same law of spatial increments, so its intermediate profiles remain tight in $E_w$ after conditioning on a fixed ball.

**Rounding equal limiting times.**
Different lattice approximations to a common observation time for one input give heights differing by a quantity tending to zero in probability by the marginal result.
One can also replace different start times converging to the same time by the latest of them.
For one deterministic input compare its two copies first to the same stationary input conditioned on a ball of fixed radius $\delta$ as above.
At each start the terminal error has expected absolute value $O(\delta)$ by the ordered bounds in (MC3).
In the intervening vanishing duration the earlier stationary copy differs from its initial row by a quantity tending to zero in probability in $E_w$, since the conditioning event has probability bounded below.
The common future is independent.
On every fixed compact set of profiles the estimate (MC3) is uniform since its members are uniformly $o(w)$ at infinity.
Tightness of the two rows thus makes their terminal discrepancy tend to zero in probability.
Let $\delta$ decrease to zero.
If the observation itself is at vanishing duration use the deterministic time-zero limit.

**Countably many tests.**
Choose countable dense sets of times and sites containing all target times and sites, with the sites containing the rationals.
Use one mesh approximation per time and per site.
For every function $f$ finite at a nonempty finite set of rational points with rational values and $-\infty$ elsewhere, set
$$
 f_j(x)=\max\{-j,\max_{z:f(z)>-\infty}(f(z)-j|x-z|)\}\,.
$$
Take a subsequential joint limit at the chosen sites of all outputs on these data and the deterministic target sequences.
Use the same notation $K_{s,t}$ for these limiting outputs.
They have continuous extensions in space because their countable-coordinate laws are the reference laws.
For $s<t$ take the decreasing limit of $K_{s,t}f_j$ on the countable sites to define $K_{s,t}f$.
It too has the reference law by confinement in the reference formula, hence a continuous extension.
Set $K_{s,s} f=f$.
Independence on disjoint intervals passes from finite lists.
Order for a common starting time follows from the ordered approximations.
Rational shifts pass to limits by comparing the two ordered floors $-j$ and $-j+c$ for the same cones.
Their limits have equal marginal laws and hence agree by order.

**Comparison across an intermediate time.**
For $s<r<t$, first replace a deterministic initial profile $u=f_j$ by a stationary row conditioned on a ball of radius $\delta$ about $u$ as above, adding the constant at zero.
Write $H_n$ and $L_n$ for its profiles at $r,t$.
At fixed $\delta$ both are tight in $E_w$, since the conditioning probabilities are bounded below and the unconditioned rows are tight.
Pass jointly to limits $H,L$ with the preceding observations.
For a second finite rational input $g$, by order and composition,
$$
 K^n_{r,t}(g_i\wedge H_n)\le L_n,\qquad
 K^n_{r,t}(g_i\wedge H_n)\le K^n_{r,t}g_i\,.
$$
Take the finite-coordinate limits also for the left sides.
Given $H$, the conditional marginal laws of the left side and second upper bound in the limit are those of $S_{t-r}(g_i\wedge H)$ and $S_{t-r}g_i$.
Indeed the future maps are independent, and the single-input convergence holds along every converging sequence in $E_w$.
Taking $i\to\infty$ gives on $g\le H$ the same limiting marginal law by confinement, since $g_i\wedge H$ decreases there to $g$.
The decreasing limits agree on that event by their order, as seen by testing with a bounded strictly increasing function.
Consequently $K_{r,t}g\le L$ there.

At the finitely many support sites of $g$ and at each fixed terminal site, (MC3) in the common coupling bounds the mean absolute deviations of the conditioned outputs from those for $u$ by $O(\delta)$, since both lie between the same two ordered outputs.
Send $\delta$ to zero.
The forbidden event of strict domination of $g$ at its support and strict reversal at a terminal site is open in the finitely many observations, so remains null.
Use $g-\epsilon$ for rational $\epsilon\downarrow0$ and shift commutation.
Then send $j$ to infinity to obtain
$$
 g\le K_{s,r}f\quad\text{implies}\quad K_{r,t}g\le K_{s,t}f\,.
$$
No tail control of intermediate rows from the deterministic approximations was used.

The hypotheses of DZ, Theorem 1.3 and Remark 1.4, hold.
Thus all the finite rational inputs are driven by one directed landscape.
For each target $u_n\to u$, repeat the minimum comparison with deterministic $H_n=u_n$ at its own starting time.
This gives $K_{s,t}g\le K_{s,t}u$ whenever $g\le u$.
Single rational spikes below $u$ and continuity give the reference lower bound, and equality holds by the marginal law.
This identifies the joint limit.
Extra varying endpoint sequences approaching the same site at the same time for one input differ by a quantity tending to zero in probability by the marginal result.

### Spatial profiles and trajectories, conditional

**Space.**
Assume the same order coupling, and that for every nondecreasing $a$ the difference $K^n_t(u+a)-K^n_tu$ is nondecreasing almost surely.
This includes nonincreasing perturbations by interchanging the inputs.
Then finite lists of profiles converge locally uniformly in space.
Indeed write $w$ as a sum of two nonnegative functions, one nondecreasing and one nonincreasing, by cutting its two sides at zero and dividing $w(0)$ equally between them.
Compare the upper and lower data in (MC3) by adding these two perturbations in succession.
The supremum of the resulting nonnegative gap on a compact interval is bounded by the sum of the full gaps at its endpoints.
Thus conditioning on a ball as above gives uniformly small errors in probability in the sup norm on compacts.
The conditioned equilibrium profiles are tight there, giving the claim.

**Space and time.**
For this part assume tightness of the stationary trajectories in $C([0,T],E_w)$ after linear time interpolation for each finite $T$.
In the common coupling require also that whenever $\{x:f(x)\le g(x)\}$ is an interval, possibly empty or unbounded, the same holds after evolution over each mesh interval of arbitrary duration.
This last assumption can replace the nondecreasing-difference assumption in the spatial assertion, since the full gap between the upper or lower perturbation and the central profile then has interval sublevel sets.

For deterministic $f_n\to f$, condition the initial row plus $f(0)$ on a ball of radius $\delta_n\downarrow0$ about $f$, slowly enough that the resulting trajectory $Y$ converges in $C([0,T],E_w)$ to the reference evolution from $f$.
Indeed at every fixed continuity radius the conditional convergence follows from tightness and the stationary finite-dimensional laws.
The reference trajectory depends continuously on the input in this space.
To check the tails in DOV, Corollary 10.7, the logarithmic error is bounded uniformly up to $T$ by a random constant times $\log^2(3+|x|+|y|)$.
Use $w(x)\le w(y)+\operatorname{Lip}(w)|x-y|$, absorb linear displacement into the parabola, and use the single start $x=y$ for a lower bound.
This gives uniformly vanishing ratios to $w$ at spatial infinity for any converging input sequence, including frame shifts.
On compacts use confinement and the time-zero argument above.
A diagonal choice of radii now works, also with $\|f_n-f\|_w\le\delta_n$.

Run the upper and lower inputs $Y(0,\cdot)\pm2\delta_n w$ in the same noise.
They bracket $f_n$.
Fix $J,\epsilon>0$ and stop at the first mesh time through the terminal mesh time near $T$ when either gap from $Y$ exceeds $\epsilon$ somewhere in $[-J,J]$.
By the interval assumption and shifts, at such a time one gap exceeds $\epsilon$ on the entire right or left ray beyond that interval.
Fix a continuous ramp $\phi$ equal to zero up to $J$ and one from $J+1$ on, with $0\le\phi\le1$, or use its reflection.
With probability arbitrarily near one all rows of $Y$ belong to a fixed compact set $A\subset E_w$ by tightness.

At the stopping time, if the current row $u$ of $Y$ is in $A$, the terminal gap on the selected side dominates the absolute gap from inputs $u,u\pm\epsilon\phi$ in the fresh remaining evolution.
At a sufficiently distant fixed site on that side this last gap exceeds $\epsilon/2$ with probability at least $1/2$, uniformly in $u\in A$ and durations in $[0,T+1]$ for all large $n$.
To prove this, in the reference formula all maximizing starts lie on the plateau of $\phi$ there with probability tending to one as the site tends to the corresponding infinity.
This is uniform by the parabola, the common linear growth bound and comparison to the start directly below the endpoint, allowing the bounded frame translation.
The reference mean gap thus exceeds $7\epsilon/8$ at a suitably chosen site.
The microscopic gaps lie in $[0,\epsilon]$ by order and shifts.
Their means converge along every converging input and duration sequence to the reference mean gap, since the two marginal heights converge and are tight, so one can subtract their clipped values and then remove clipping.
Compactness gives the stated probability bound.

Independence of future intervals at a mesh stopping time follows by summing over its possible values.
The probability of stopping with current row in $A$ is therefore bounded by twice the sum of the four probabilities of a terminal gap exceeding $\epsilon/2$ at the two selected sites.
These tend to zero by (MC3), conditionally on the initial row, since $\delta_n\to0$.
The probability of ever leaving $A$ can be taken arbitrarily small.
Linear interpolation gives convergence locally uniformly in space and time.
The same argument on each member of a finite list gives joint convergence by the previous part.

### Constants, variants and remaining assumptions

**A scalar check at time one, conditional.**
Let $q(x)=\operatorname{Var} X_1(x)$ in an equilibrium limit.
Stationarity and $\operatorname{Var} B(x)=2|x|$ give
$$
 4v=\lim_{R\to\infty}\{q(R)-q(-R)\}\,.
$$
Indeed $2\operatorname{Cov}(D_1(0),B(R))=q(0)+2R-q(-R)$ for $R>0$.
The linear coefficient in (6.1) gives the assertion.
The other constants are the mean stationary change at time one and
$$
 \kappa=\left(\frac{q(-v)}{\operatorname{Var}((S_1 B)(0))}\right)^{3/2}\,,
$$
where the variance is for the independent Brownian input and landscape.
This follows after identification along a subsequence from Brownian scaling.
The denominator is finite by confinement and positive by testing the single start $1$, which gives unbounded upper support.
For example, convergence of the means and of the variance profile at fixed sites, with uniform integrability of those squared heights and continuity to extend from a dense set, suffices for hypothesis 4.
The same argument uses just $q(-v)$ once $v$ is known.

**Centering for product equilibrium, conditional.**
Suppose in addition to the product lemma that at time one the squared stationary change at zero is uniformly integrable, its variance tends to $V_*$, and for every mesh the covariance of two spatial translates of this change tends to zero as their separation tends to infinity.
Suppose also
$$
 \lim_{n\to\infty}\lim_{R\to\infty}
 \operatorname{Cov}\big(D^n_1(0),W_n(R)-W_n(-R)\big)=0
$$
with the time and sites rounded.
Then $v=0$ and $q(0)=V_*$ in every limit.
Indeed both covariances with the individual outward sums are nondecreasing in $R$ and their sum tends at fixed mesh to the stationary variance by (IC2).
Each is therefore bounded in the limit at every fixed $R$ by $V_*/2$.
In the limiting pair (IC2) and separation give a limiting sum $V_*$ at infinity, so both must tend to $V_*/2$.
No uniform rate in the displayed iterated limit is needed.
When the mean uses finitely many heights and the increments have exponential moments near zero, the inner covariance for sufficiently large $R$ is exactly the derivative of the mean when the increment law read from left to right is tilted by $\exp(z\,\text{increment})$ and normalized, at $z=0$.
This follows by differentiating the finite product, since $F$ grows at most linearly in the finitely many heights.

**A weaker test for general models, conditional.**
If the scalar continuity bound (MC3) is available directly with a modulus tending to zero on its right side, convexity and (MC1) can be omitted.
It suffices then to impose the submodular inequality with error tending to zero only for lattice restrictions of each fixed bounded continuous pair, at each fixed positive rational limiting duration.
Apply the quantile argument first to bounded inputs.
For two inputs of bounded difference in $E_w$, clip both at $\pm j$ and repeat the bounded quantile argument in the limiting laws, using the continuity from conditioning.
Thus no quantitative estimate of the submodular defect is needed for that version.
For the product lemma the submodularity test is microscopic and exact.

**A sufficient interval comparison, proved.**
For a synchronous spatial layer whose update at $i$ is an increasing function of the two heights at $i,i+1$, the interval condition above holds under common noise.
If two output differences are nonpositive, each has a nonpositive predecessor in its two input sites.
A positive output strictly between them would have a positive predecessor between those two nonpositive predecessors, with ties excluded by their signs.
That contradicts the input interval property.
The same proof preserves left or right rays of nonpositive differences, allowing the empty and full cases.
Testing after addition of every constant gives the assertion for nondecreasing input differences.
Both properties persist under composition.
The submodular mean test after many layers is separate, as shown by the [three-coordinate counterexample](../../synthesis/general-01.md).

**A sufficient equilibrium moment test, conditional.**
Fix $p>5$.
Suppose on the meshes the $p$-norms of spatial increments are bounded by $C|x-y|^{1/2}$ and those of stationary changes at zero by $Ct^{1/3}$, up to each fixed time horizon.
By stationarity and time repinning the same bounds hold on all spatial and time segments.
Linear interpolation preserves these bounds up to a constant, by splitting at the neighboring mesh points and using linearity on the fractional end segments.
On a unit square with grid spacings $2^{-2j}$ in space and $2^{-3j}$ in time, the largest neighboring increment has $p$-norm at most $C'2^{-j(1-5/p)}$, by summing moments over edges.
Connect each point to successively finer rounded grid points with a bounded number of edges at each level.
Summability gives equicontinuity in probability on compacts and a bounded $p$-norm of the oscillation on every unit square.
On a spatial interval $[-R,R]$ the initial supremum has $p$-norm $O(\sqrt R)$ by the same dyadic argument in space after rescaling.
The contribution from the oscillations over $O_T(R)$ unit squares is $O_T(R^{1/p})$.
Dividing by $w$ and summing tail probabilities on dyadic exteriors gives a convergent series bounded by a constant times $\sum_{j\ge1}j^{-p/2}$.
This proves the trajectory tightness used above.

For example let the spatial bound hold with exponent $p_0>5$ in place of $p$, let the mean changes be $O(t)$, and let $\ell_n\le C\Delta_n^{2/3}$.
It suffices for the temporal bound to have the two-point version of (1.2) for changes at every mesh duration $0<t\le1$ with exponent $2/3$, uniformly before taking limits.
Choose $5<p<p_0$ and $\theta>0$ with $p_0(1-\theta/2)>p$.
At level $t^{1/3}z$ above a median take a second site at distance $2t^{2/3}z^\theta$ rounded outwards for $z\ge1$.
The chance of an exceedance is at most twice the chance that the difference exceeds that level, plus $2C_k z^{-\theta k}$ by testing the second change below or at the median.
The two spatial increments bound the first probability by $C z^{-p_0(1-\theta/2)}$.
Use the other tail and choose $\theta k>p$.
Integration and the mean bound give the claimed temporal moment estimate, with larger durations handled by subdivision.

**Dependencies and scope.**
The specialized inputs in the marginal argument are exactly DOV, Theorems 1.5, 1.7 and 1.8, Lemma 10.2 and Corollary 10.7, through Sections 2 to 5 of the [equilibrium proof](../../manuscript/evolution/evolution.tex).
Joint convergence additionally uses DZ, Theorem 1.3 and Remark 1.4.
The other steps use elementary order and conditioning, weak compactness on separable complete metric spaces, and the ordinary central limit and invariance principles.
The optional infinite-coordinate argument in the product lemma uses the supporting hyperplane theorem for a continuous convex function.
The assumptions concern the scalar Markov evolution on microscopic intervals.
An observed coordinate of a larger system still needs a conditional transition description.
The criterion gives no assertion for sharp spikes or arbitrary profiles with only a common linear upper bound.
It proves no four-variable point-to-point convergence.
One must verify separation, the scalar tests and the constants in each model.
The proof of trajectory convergence needs equilibrium trajectory tightness, in addition to convergence of the individual stationary rows.
