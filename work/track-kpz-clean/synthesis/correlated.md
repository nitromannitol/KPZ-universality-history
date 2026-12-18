# The spatial decay of Gaussian forcing

Let $i\in\mathbb Z$ and $t\in\mathbb Z$. Consider the update
$$
 H_i(t+1)=F_{i,t}\big((H_{i+j}(t))_{j\in J}\big)+\xi_i(t+1)\,,
 \tag{CG1}
$$
where $J$ is finite and nonempty. The maps are finite, measurable, nondecreasing in each height and commute with addition of constants. All real profiles are admissible. The maps have a translation invariant law with independent time layers and a fixed finite range of dependence in space. Independently, the $\xi$ have independent time layers of centered stationary Gaussian variables with covariance $C(i-j)$. The two fields are the only sources of randomness.

## Results

**Sufficiency under hypotheses.** In [Theorem 1.1 of the common draft](../manuscript/unified/unified.pdf), use (CG1) and replace finite spatial dependence of the whole noise by
$$
 \lim_{r\to\infty}\sqrt r\,\sup_{|j|\geq r}|C(j)|=0\,.
 \tag{CG2}
$$
Keep the stationary row and unit moment assumptions (1.3)–(1.4) there, including independence from the future. Use the version in Section 14 with $0<c_0r^2\leq G(r)\leq C_0r^2$ near zero and the error $o(N^{1/3})$ in every norm in (1.6). Then the conclusions of Theorem 1.1 hold. In particular the joint limit uses one directed landscape. The proof is conditional on the stated hypotheses and the indicated parts of the unrefereed draft.

**Proved obstruction.** Suppose instead that
$$
 \limsup_{r\to\infty}\sqrt r\,\inf_{r\leq |j|\leq4r} C(j)>0\,.
 \tag{CG3}
$$
For every mean plane and fixed velocity, the joint trajectory conclusion of Theorem 1.1 is impossible with $S\sim s_0T^{1/3}$ and $W\sim w_0T^{2/3}$ for positive constants $s_0,w_0$. It suffices to ask for finitely many continuous piecewise linear inputs with at most linear growth, in common noise. This obstruction needs no assumption on stationary rows or on evolution of a maximum at finite times. It concerns convergence to the standard landscape evolution. It does not exclude the same exponents with a different limit.

**Consequence for powers.** For positive correlations comparable at large distances to $|j|^{-\beta}$, the dividing exponent in these two tests is $1/2$. The sufficient condition applies for $\beta>1/2$ if the other assumptions hold. The obstruction applies for $0<\beta\leq1/2$. The static assumptions remain to be verified for individual dependent models.

**Physical prediction.** [Canet and Moore, equation (13)](https://arxiv.org/pdf/cond-mat/0604301) compare the scaling of the forcing and of the correlation function in a mode-coupling approximation. At $d=1$ and $z=3/2$ the relevance boundary is $\rho=1/4$ for a singularity $|k|^{-2\rho}$ of the spectrum. This gives the same power for a covariance $|j|^{2\rho-1}$. The approximation supplies motivation only. Our argument compares the effect of noise in separated intervals with the square of the height scale.

## Two estimates for a finite cylinder

**Proved.** Use a moving coordinate at fixed velocity $v$. In a bounded interval of this coordinate prescribe the initial row and exterior heights needed for the updates. Use a collar wider than $\max_{j\in J}|j|+|v|+2$. Only interior sites at positive times are updated. For one terminal let $Z$ be its height after $H$ steps. Its derivatives in the interior marks at each layer are nonnegative with sum at most one. Indeed increasing the marks of the whole layer by $b\geq0$ can increase the terminal by at most $b$, by order and commutation with constants. If the exterior heights at positive times all have a common extra summand $B$, then for each layer $l$,
$$
 1-\partial_B Z\ \leq\ \sum_i\partial_{\xi_i(l)} Z\ \leq\ 1,\qquad
 0\leq\partial_B Z\leq1\,.
 \tag{CG4}
$$
For the first inequality increase every interior mark in layer $l$ and the common boundary summand by the same amount. All sites from layer $l$ onwards increase by at least that amount. These inequalities hold for smooth convolutions of the output in its finite list of marks and $B$, by the corresponding finite differences. The output is Lipschitz in these variables for every choice of the maps. We can therefore smooth and let the radius tend to zero. The Gaussian vector may be singular.

Use two cylinders separated horizontally at every layer by at least $L$ beyond the range of the maps. Couple the Gaussian vectors with cross covariance multiplied by $u\in[0,1]$, leaving each marginal unchanged. Mix the joint vector and an independent vector with product law using coefficients $\sqrt u,\sqrt{1-u}$. Differentiating the expectation of a smooth function in $u$ gives the sum of its expected mixed second derivatives in a mark of the first cylinder and a mark of the second, weighted by the original cross covariances. Indeed differentiate this mixture and integrate each normal coordinate by parts. The internal terms cancel, and the two cross terms each supply one half. We condition on the maps and any further data independent of the Gaussian marks.

Let $Z_1,Z_2$ be the two outputs after deterministic centering and nondecreasing bounded clipping of Lipschitz constant one. Write $\mathbb E_u$ for expectation with this coupling. Take $A=H\sup_{|j|\geq L}|C(j)|$ and let $N$ be an independent standard normal. For every even integer $j\geq2$,
$$
 \mathbb E_0 |Z_1-Z_2|^j
 \leq \mathbb E_1 |Z_1-Z_2+\sqrt{2A}\,N|^j\,.
 \tag{CG5}
$$
For $\Phi(x)=x^j$ differentiate $\mathbb E_u\Phi(Z_1-Z_2+\sqrt{2Au}\,N)$. The integrand is $\Phi''$ times $A$ less the cross covariance paired with the two gradients. It is nonnegative by (CG4). One can first smooth the clipped outputs, which still satisfy the upper derivative bound. For two lists of terminal heights divided by $S$ with a total of $n$ entries, and a smooth bounded test on all entries with second partial derivatives bounded by $M$, the change of expectation between the two couplings is at most
$$
 n^2 M A/S^2\,.
 \tag{CG6}
$$
This follows by the same differentiation. The test can also observe the initial rows.

## Proof of sufficiency

**Conditional on the common argument.** Independence across space was used to estimate moments in Section 2 and to separate the two sides in Section 11. We replace these steps. We use $p=2$ throughout as in Section 14. All constants below may depend on $J$, the velocity, the covariance bound in (CG2), the constants of the common theorem on a fixed compact slope interval and the indicated moment orders.

**Proved.** Write $Y$ for the centered stationary height change over $H\geq1$ steps along a line moving at the chosen velocity. It has mean zero. Center a cylinder on this line and a second one at a spatial translate by the nearest integer to $4L$. In each cylinder of radius $L$ take the deterministic mean plane as initial data, with zero at its base center. Write $Z_i$ for the corresponding terminal height minus the plane. Use the same displacement after rounding in both cylinders. Write $Y_i$ for the centered changes from one common stationary field repinned at the respective centers. Under the original coupling,
$$
 \|Y_1-Y_2\|_j\leq C_j\sqrt L
 \tag{CG7}
$$
by the spatial moments at the beginning and end.

First take $L=C_*H$ large enough that neither terminal uses lateral data and the maps in different cylinders are independent. Then $\|Z_i-Y_i\|_j\leq C_j\sqrt L$ by order and the spatial supremum estimate of Section 2. Apply (CG5) and remove clipping by increasing its radius to infinity. The required moments are finite from the unit bounds and this comparison. At $u=0$ the $Z_i$ are independent with a common law. Since $A\leq C H$, Jensen's inequality gives $\|Z_1-\mathbb E Z_1\|_j\leq C_j\sqrt H$. Thus $\|Y\|_j\leq C_j\sqrt H$. This argument works first at each fixed slope. The proof of convexity of the mean in Section 2 now applies. On smaller slope intervals the speed is bounded, and the estimates are uniform.

**Proved.** Use the notation of Section 2 with $p=2$, $S\asymp H^{1/3}$, $W_0=2S^2/D$, $R_q=1+S|q-d|$. Let $M$ denote one plus the supremum of $\|Y\|_k/(S\sqrt{R_q})$ up to the finite time horizon there. Take $k>5$, $1<\tau<2$, $u\geq U$ and put
$$
 r=u^\tau R_q,\qquad L=rW_0,\qquad B_0=uS\sqrt{R_q}\,.
 \tag{CG8}
$$
If $r\geq c_* S$, the coarse estimate at a sufficiently high order gives $\mathbb P(|Y|>B_0)\leq C_k u^{-2k}$, since $\sqrt H/B_0\leq C u^{\tau/2-1}$. Otherwise set $a=\delta r/S$ with $\delta>0$ sufficiently small. Choose $c_*$ so $d\pm a$ lie in the interval used to define $M$, and $U$ so $|d-q|\leq a/10$. With $v$ minus a subgradient at $d$, the time corrections of these three planes are each at most $aL/100$ over duration $H$, by the two quadratic bounds.

In each cylinder prescribe on the exterior collar at positive times the mean plane for $q$ plus $aL/8$. Compare to the original stationary height and two independently started stationary profiles of slopes $d\pm a$ run in the original noise, the latter two lowered at the base center by $aL/2$. With failure probability at most
$$
 C_k M^k u^{-3k\tau/2}
 \tag{CG9}
$$
the lateral values dominate the original and are dominated by the appropriate slanted profile, and both slanted profiles lose to the original at the terminal. Indeed the mean margins are at least $aL/10$ for large $U$, including rounding. Each centered oscillation on this box has $k$th norm at most $C_k M S\sqrt r$ by the grid estimate in Section 2, which uses only the definition of $M$ and the row moments. The comparison follows since $aL$ is a fixed multiple of $Sr^2$.

On success, $|Z_i-Y_i|$ is at most the maximum base discrepancy plus the error for evolving the maximum of the three stationary profiles. For the lower estimate compare the original to the cylinder solution plus the base discrepancy. For the upper one dominate the cylinder solution by the evolution of the maximum plus the same discrepancy. Thus on success the error is bounded by a random variable of $j$th norm $C_j\sqrt L$ for every fixed $j$, by the spatial supremum and the assumption on maxima. This uses no random shifts in that assumption.

**Proved.** Clip at distance $B_0$ on each side of a median of $Y$, writing the clipping as $\Pi$. In (CG5) use $\Pi(Z_i)$. In the independent experiment take two independent full copies of the single-cylinder comparison of $Y_i$ with $Z_i$. The errors in that experiment and in the original coupling have clipped size at most $2B_0$ on failure. On success use the preceding moment estimate and (CG7). We have $A\leq C H L^{-1/2}\leq C S^2$ by (CG2). For two independent copies $Y,Y'$ it follows that
$$
 \mathbb E|\Pi(Y)-\Pi(Y')|^j
 \leq C_j L^{j/2}+C_{j,k} B_0^j M^k u^{-3k\tau/2}\,.
 \tag{CG10}
$$
If $Y$ is farther than $B_0$ from its median, a copy on the opposite side of the median forces a clipped difference at least $B_0$. Choose $j$ even with $j(1-\tau/2)\geq2k$. Markov's inequality gives the tail bound $C_k(u^{-2k}+M^k u^{-3k\tau/2})$ about the median. The same bound holds in the coarse case, increasing $U$ if needed, since there the median has modulus at most $C\sqrt H=o_u(B_0)$. Integrate against $ku^{k-1}$ and use centering to pass from the median to the mean at a factor at most two in norm. Taking the supremum gives
$$
 M^k\leq C_k(1+U^k)+C'_k U^{-k(3\tau/2-1)}M^k\,.
 \tag{CG11}
$$
Absorb the last term with a fixed large $U$. This proves the time bound uniformly.

**Conditional passage and separation.** Section 3 applies without any spatial independence, since time layers are independent and estimated maxima have error $o(S)$ on the scale of observation. For the cut in Section 11 take a fixed positive scaled duration $h\leq1$ with raw duration $H$, and a fixed large $r$. Use the two moving intervals $[L/4,3L]$ and $[-3L,-L/4]$ for observations at distances $L$ to $2L$ from the cut, with $L=rW_0$ at duration $H$. On each base use the actual stationary data pinned at the cut. At later times use the same lateral prescription as before. In this geometry use the slanted profiles of Section 11, with initial differences from the mean plane $a(L/2-z)$ and $a(z-5L/2)$ on the right and reflected slopes on the left. Here $z$ is the moving coordinate and $a=\delta r/S$. The side and terminal margins are at least $aL/10$. By the moment bound just proved and arbitrarily high orders in the grid estimate, the cylinder solutions differ from the true height on the indicated terminal intervals by $o_{\mathbb P}(S)$ outside failure probability $C_k r^{-k}$ for every $k$. The base discrepancy is zero. Sum the failure bounds over doubled radii. One can work with finitely many bands first.

Hold the initial row fixed. Separate the two lists of Gaussian noises by interpolation with (CG6), retaining all correlations on each side. For every fixed finite set of observations in the bands the cost tends to zero for smooth bounded tests, since
$$
 \frac H{S^2}\sup_{|j|\geq L/3}|C(j)|=o(1)
 \tag{CG12}
$$
by (CG2). The maps on opposite sides are already independent. To separate the base data, couple the original row to two independent rows agreeing in the limit on their respective halves, as in Section 11. This is possible by Brownian convergence and independence of the limiting halves. On compact scaled intervals the base error is $o_{\mathbb P}(S)$ and bounds the induced change by order. The new experiment is independent across the cut. Compare each side back to its full stationary evolution using the same cylinder estimate.

For smooth tests of modulus at most one on any finite list of base increments on their own sides and terminal changes outside the gap, passage to the limit thus costs at most $C_k r^{-k}$, uniformly in the list. Indeed the derivative bounds are needed only in a term tending to zero at each fixed test. Smooth approximation for finite measures gives the total variation estimate in finite dimensions. Exhaust countably many observations using continuity. This is the separation assumption with exponent $2/3$. The rest of Section 11 applies unchanged.

## Proof of the obstruction

**Proved.** Suppose the asserted joint convergence holds. Fix a large number $R$ and take two moving cylinders of radius $RW$, with base centers $0$ and the nearest integer to $4RW$. Write heights relative to the common plane and in height units $S$. At each cylinder start from the plane, so the initial scaled height is zero. Prescribe constant scaled exterior height $b$ for all positive times, with $b$ independent uniform on $[R/8,R/4]$, independently for the two cylinders. Write $Z(b)$ for the scaled output at the center at time $T$ in one cylinder, taking integral $T$ and rounding positions. Let $U$ be the corresponding scaled output in the full system from the plane.

For every fixed $\epsilon>0$ and every $k$,
$$
 \limsup_{T\to\infty}
 \mathbb P\left(\sup_{R/8\leq b\leq R/4}|Z(b)-U|>\epsilon\right)
 \leq C_k R^{-k}\,,
 \tag{CG13}
$$
with the same constant for all $\epsilon$. To see this, in scaled spatial coordinates $x$ relative to the cylinder center run the inputs $0,\ x-R/2,\ -x-R/2$ and their maximum. In the limiting evolution the first output stays below $R/8$ on the sides and the corresponding slanted output stays above $R/4$ there, through the whole time interval. At time one at the center both slanted outputs lie below the flat output. These claims hold with strict margins outside probability $C_k R^{-k}$. Indeed translate each of the three strips of width one to the origin. By [Dauvergne, Ortmann and Virág, Lemma 10.2 and Corollary 10.7](https://arxiv.org/pdf/1812.00309v7) the parabolic error for an endpoint in that strip is bounded simultaneously over $0<t\leq1$ and starting points $x$ by a random constant with all moments times $\log^2(3+|x|)$ in translated coordinates. This uses boundedness of $t^{1/3}(1+|\log t|^{4/3})$. For slopes of absolute value at most one, maximize against $|x-y|-(x-y)^2$ for an upper bound, absorbing the logarithm by $\log^2(3+|x|)\leq C(1+|x-y|)$. Use $x=y$ for a lower bound. Thus the height change on each strip has bounded moments of every order independently of $R$. The output from the maximum is the maximum of the three outputs in this limit. Local uniform joint convergence therefore gives the desired inequalities for the microscopic sides and a difference at most $\epsilon$ at the terminal with the stated limiting error probability. By order, the cylinder output lies between the full flat and maximum outputs for every $b$ on this event. This proves (CG13).

**Proved.** Take $\psi(x)=\tanh x$. The two full flat outputs in the limit have covariance after applying $\psi$ bounded in modulus by $C_k R^{-k}$ for every $k$. In fact Section 6 of the common draft couples the landscape on the two separated half-lines at time difference one to independent copies, using [Dauvergne, Ortmann and Virág, Theorems 1.7–1.8](https://arxiv.org/pdf/1812.00309v7). Take the cut midway between the terminal positions. The maximizing starts for the flat input are within $R$ of their respective terminals with the same probability bound by the parabolic estimate, both for the original and the independent copies. Thus (CG13), boundedness and the Lipschitz property give
$$
 \limsup_{T\to\infty}\left|
 \operatorname{Cov}(\psi(Z_1),\psi(Z_2))\right|\leq C_k R^{-k}\,.
 \tag{CG14}
$$
Here $Z_i$ are the two scaled cylinder outputs. We let $\epsilon$ decrease after taking the upper limit.

Choose a sequence $r\to\infty$ in (CG3) with all the indicated covariances at least $\delta/\sqrt r$ for fixed $\delta>0$. Take $T$ nearest $(r/(1.8 R w_0))^{3/2}$. For large $r$ all same-layer distances between the two cylinders are in $[r,4r]$. Apply the Gaussian interpolation to $\psi(Z_1)\psi(Z_2)$. At $u=0$ the outputs are independent including their boundary data. By (CG4), in scaled units the derivative in $b$ is between zero and one, and the sum of derivatives in the raw marks of each layer is at least $(1-\partial_b Z_i)/S$. The derivative of the expectation in $u$ is consequently bounded below by
$$
 \frac{\delta T}{S^2\sqrt r}\,
 \mathbb E_u\left[
 \psi'(Z_1)\psi'(Z_2)
 (1-\partial_{b_1} Z_1)(1-\partial_{b_2} Z_2)\right]\,.
 \tag{CG15}
$$
Smooth the scaled outputs as described after (CG4) before differentiating.

Each marginal law is independent of $u$. The expected derivative in $b$ for either output equals $8/R$ times its expected increase across the interval of boundary values. This increase lies between zero and $R/8$. By (CG13) the expected derivatives therefore have upper limits at most $C_k R^{-k}$, taking smoothing radii tending to zero fast enough for the uniform error to vanish. By the same comparison and convergence of the full flat heights we can fix $K<\infty$ independent of large $R$ such that each $|Z_i|\leq K$ with probability at least $9/10$ for all sufficiently large $T$ at fixed $R$. Hence both derivatives are at most $1/2$ and both outputs have modulus at most $K$ with probability at least $1/2$. Integrating (CG15) gives a covariance lower limit of at least $c R^{-1/2}$ along the chosen sequence, with $c>0$ independent of large $R$, since $\min_{[-K,K]}\psi'>0$. This contradicts (CG14).

**Scope.** The obstruction uses positive correlations across a full interval of large separations. It gives no such conclusion from a bound on the absolute value from below with oscillating signs. The sufficient condition does not require positive correlations. Whether the stationary estimates follow from the microscopic rules throughout the range in (CG2) is a separate question.
