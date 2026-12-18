# Comparison of the second round

Let $K$ denote a rescaled height evolution in the moving coordinates of [the scale manuscript](../../manuscript/scale/sections/01.tex), and let $\mathcal C_L$ be its continuous profiles bounded in absolute value by $L(1+|x|)$, with local uniform convergence.
Everything below is conditional on the indicated assumptions and unrefereed.
The references to sections are to the drafts of 18 December 2026 UTC.

## 1. A replacement for the construction in scale Section 3

**Proposed strengthening, conditional.**
For the shape conclusion and the stationary evolution it suffices to require the maximum error estimate of scale Section 1 only for triples of independent stationary inputs and deterministic shifts.
Take independent inputs also when slopes coincide.
Keep its other assumptions about stationary rows, local comparison, noise and the growth function.
The true height evolution must be defined also on maxima of admissible inputs.
No deterministic initial profiles need to be admissible for these two conclusions.

For the full conclusion on arbitrary admissible initial profiles add the following lower bound.
For each positive integer $L$ assume an admissible initial profile $D_{n,L}$ below $-L(1+|x|)$ in scaled coordinates, with
$$
 \left(-\inf_{0\le t\le T_*,\ |x|\le1}K D_{n,L}(x,t)\right)_+
       \quad\text{tight for every fixed }T_* \tag{CC1}
$$
along each selected sequence.
Use the analogous assumption at translated origins, allowing bounded raw rounding errors.
A downward wedge of slope $L+1$ suffices under the draft's hypotheses.
Its lower bound follows from the comparison of $U^0$ to the maximum of the upward shifted wedge and two lowered stationary slants at $R=1$.
Thus only this additional maximum test involving a deterministic profile is needed if (CC1) is checked that way.

The argument replaces the dense family of deterministic trajectories by a dense family of stationary trajectories.
In particular, there is no estimate of the error in preserving the maximum of two deterministic profiles and no need to sum microscopic errors over all spatial radii.
Here is the proof.

### Construct the map from stationary rows

At each starting time in a fixed countable set draw countably many independent stationary inputs at slope $d$, independently of all noise, and use common evolution noise.
Keep all rational vertical shifts in scaled units, rounded as necessary.
Take a subsequential joint limit of these trajectories by [Section 2](../../manuscript/scale/sections/02.tex).
Their initial rows are independent pinned Brownian paths before shifts.
Almost surely the shifted family in $\mathcal C_L$ is dense there for local uniform convergence for every positive integer $L$.
Indeed approximate a given profile on a compact by a function strictly inside the linear bounds with slack $\epsilon(1+|x|)$, extending by constants.
Use Brownian support in the sublinear norm and a rational shift, then independence and a countable base.
Deleting finitely many labels does not affect this conclusion.

Apply the comparison of [Section 3](../../manuscript/scale/sections/03.tex) only to these stationary inputs.
At each integral $L$ and each starting time keep the three independent auxiliary trajectories, also with initial pins translated to each integer $k$ in scaled coordinates.
For fixed $L$ use $L+1$ in the auxiliary construction.
On bounded time horizons all countable convergences can be coupled almost surely, including the vanishing maximum errors for every fixed triple and the vanishing interpolation errors on compacts.
In passing a global base bound on a sampled row to the microscopic experiment, include convergence in the sublinear norm after removing the constant.
This follows by the spatial moment estimate on doubled intervals.
An auxiliary bound $|U^\theta(x,t)-\theta x|\le m+|x|$ valid in the limit can similarly be used with arbitrarily small slack in the approximations, by tight vanishing of the centered weighted tails from (2.8) or the envelope estimate at the end of Section 2.
At a fixed center use local coordinates.
All the bounds here concern only countably many tests.

At center zero the comparisons of Section 3 give, simultaneously on the sampled profiles in $\mathcal C_L$,
$$
 Kf(y,t)\le Kg(y,t)+\sup_{|x|\le J}(f-g)_+,\qquad
 |Kf(y,t)|\le m+R+C_R,\qquad |y|\le R
$$
where $J=10(R+m+1)$, $C_R=4(L+2)J$ and $m$ is almost surely finite for each $L$ and horizon.
The deterministic shifts in the comparison can be taken rational from above and then decreased.
A triple uses just one sampled input or the central auxiliary input and the two tilted auxiliary inputs.
These bounds give a consistent measurable extension to each $\mathcal C_L$, ordered and continuous into trajectories on compact sets, commuting with constants and with a common random linear bound on the images of each $\mathcal C_L$.
For measurability take successively the first shifted row in the countable list meeting each specified approximation tolerance and growth bound.

At center $k$ one also obtains random $A_{k,L}$ with moments of all fixed orders uniformly in $k$, such that
$$
 |Kf(y,t)-c|\le A_{k,L}
 \quad\text{if } |y-k|\le1,\qquad |f(x)-c|\le L(1+|x-k|)\text{ for every }x. \tag{CC2}
$$
Use the first bound on absolute values with $R=1$, after subtracting $c$.
For the extension use dense samples with a unit of slack and approximate the constant by rationals.
One may use the least admissible integer $m$ from the auxiliary centered bound, whose tail is $O_j(m^{-j})$ for every $j$ by the envelope estimate.
Consequently $A_{k,L}=o(|k|)$ almost surely by summation.
In particular the flat output is sublinear uniformly in time on each such horizon.
The center-zero comparison against the flat input gives the same assertion simultaneously for every $f=o(|x|)$, since $\sup_{[-J,J]}|f|=o(R)$.
It also gives continuity in the sublinear norm on that space by splitting off a compact and using the common $J=O(R+m)$ for all inputs in a fixed $\mathcal C_L$.

### Identify extra inputs by a comparison on two lateral collars

Suppose scaled initial data $f_n$ converge locally to $f$ on the coupling with a tight linear bound.
One may pass to a further subsequence to include convergence of that bound.
Fix an integer $L$ large enough outside a set of arbitrarily small probability.
Use the following condition on just the true evolution being identified.
For every $\epsilon>0$ some $A\ge L+2$ satisfies
$$
 \limsup_{P\to\infty}\limsup_n
 \mathbb P\left\{\inf_{\substack{0\le t\le T_*\\ ||y|-P|\le1}}
 K^n f_n(y,t)<-AP\right\}<\epsilon \tag{CC3}
$$
on the event of the given initial bound, using only integer $P$.
This follows from (CC1) by comparison with the two translated wedges, each shifted down by $L P$ and a bounded rounding allowance.
It also follows directly if the true output has a tight global linear bound, or is bounded below by one such trajectory.

For the upper estimate on a fixed smaller box, take a shifted sampled row $g$ of global bound $L+2$ approximating $f$ from above with a strict margin on $[-J-1,J+1]$.
Use the auxiliary slants of Section 3 and the global input bound.
Then for large $n$ the input is below the maximum of $g_n$ and the two slants.
All three are stationary tests.
The slants lose in the smaller box by the lower estimate on $K g$ there.
Let the approximation tolerance decrease to zero.
The center-zero comparison bounds the resulting upper error on the entire smaller box by a quantity tending to zero.

For the lower estimate fix a large integer $P$.
Choose $h_P=f$ on $[-P/2,P/2]$, equal to $-3AP$ for $|x|\ge3P/4$, and below $f$ throughout $[-P,P]$.
For instance interpolate the two functions by a continuous cutoff.
These profiles have a common linear bound, and for $k=\pm P$ satisfy
$$
 |h_P(x)+3AP|\le C(A,L)(1+|x-k|)
$$
since the difference vanishes for $|x-k|\le P/4$.
By (CC2), $K h_P$ lies below $-2AP$ on the two unit collars for all sufficiently large $P$ almost surely.
The outputs $K h_P$ converge on the smaller box to $K f$ by continuity.

For each such fixed $P$, approximate $h_P$ by a shifted stationary sample strictly below it on $[-P,P]$ with a common linear bound, and with limiting trajectory as close to $K h_P$ as desired on the smaller box and both collars.
Such an approximation exists by density, continuity and subtraction of a small constant.
These choices may depend on the coupled limits because convergence holds on a single event for the countable sample family.
For all large $n$ the sample is below $f_n$ on the base.
Outside the exception in (CC3) its trajectory stays below the actual one on both lateral collars.
The unit collars swallow the physical collar and the rounding.
Local comparison gives the lower bound throughout the smaller box.
First take $n$ to infinity at fixed $P$, then $P$ to infinity and $\epsilon$ to zero.
More explicitly, the probability of failure on either collar has limsup at most the sum of the bound in (CC3) and the probability that the limiting $K h_P$ exceeds $-2AP$ there, plus a vanishing approximation error.
This proves convergence in probability on the coupling to $K f$ with no prior tightness of the extra trajectories.
All comparisons with the remaining microscopic variables concern countable lists of inequalities and their success events, which may be retained by including the corresponding data in the coupling.

### Apply this identification

* For maxima of two sampled initial rows, the true output dominates the first sampled output by order, so (CC3) holds without (CC1).
The two-input maximum error tends to zero by assumption.
If only triples are tested, lower an independent third stationary row by a deterministic scaled constant $N$.
Its output goes below both tested outputs on a compact with probability tending to one as $N\to\infty$ after $n\to\infty$, by tightness.
Order gives the requisite upper bound.
Thus $K$ preserves maxima on the sampled family and then everywhere by continuity.
* For the intermediate row of a sampled evolution the true continuation is exactly the rest of that evolution.
Both have tight linear bounds by the stationary estimates.
This gives composition on the sampled family and then simultaneously on all $\mathcal C_L$ by continuity and the common bound on images.
For nearby slopes the same envelope gives (CC3), so the long-time determination of the scale in [the scale calculation](../../manuscript/scale/sections/11.tex) applies without (CC1).
* Each limiting map restricted to an interval is determined by its own countable samples and their outputs on that interval, without the auxiliary rows.
These collections are independent on successive disjoint intervals, since they are already independent microscopically using fresh samples per start.
Deleting any finite number of initial samples leaves the same map.
The map is therefore independent of each finite list of its own sampled initial rows by independence of the remaining experiments from these inputs before passing to the limit.
This proves the Brownian equilibrium assertion.
* Time translation invariance of single-interval laws follows from the stationary sample experiments, whose joint laws after resetting the initial time depend only on duration.
Differences of up to two raw time steps from rounding vanish by their tightness.
For spatial translations use a second countable list of stationary samples pinned at the translated origin.
The shifted experiment has the translated law by microscopic equivariance and repinning.
In the original coordinates its inputs and outputs again have tight linear bounds, so the comparison above identifies it with the same map.
The translated initial samples have full support after constant shifts.
Thus the map laws commute with each fixed spatial translation.
The real-duration semigroup argument of Section 3 now applies.
* For all additional admissible data use (CC1) only at this last step.
The original proof for [the particle systems](../b/proposal.md) can use the same construction with origins fixed, omitting translation invariance and using its own inhomogeneous comparison.

This construction saves assumptions, with a longer proof than the dense deterministic construction if the maximum estimate is already available for every regular input.

## 2. Two times suffice in the variance criterion

**Proposed simplification, conditional.**
In hypothesis 4 of [the variance draft](../../manuscript/variance/variance.tex), replace the joint assumption on $B,X_s,X_t$ by the same assumption on $B,X_t$ for each $0<t\le1$.
Move the argument for the exterior in Section 5 to before additivity in Section 2.
Use it also for the scalar mean.
Only additivity invokes three times.

**Proof for the exterior.**
Let $F(B)=\mathbb E[(P_t B)(0)\mid B]$ with the height drift removed.
For $\chi$ as in Section 5 use also $H(B)=\mathbb E[\chi(P_t(B+d))\mid B]$.
On changing a single exterior Brownian increment, with bridges and all other increments fixed, each scalar mean varies monotonically by at most the increment change.
The absolute variation of $H$ is bounded by the Lipschitz constant times the sum of the corresponding scalar mean variations, uniformly in $d$.
For one increment $u$ and a copy $v$, this gives the bound on mean squared variations by
$$
 C \sum_j\mathbb E[(v-u)(F_j(v)-F_j(u))]=
 2 C\sum_j \operatorname{Cov}(u,(P_t B)(y_j))
$$
after averaging.
The same argument with one $F_j$ applies to $F$, since it belongs to $L^2$ by conditional Jensen.
One can condition first on the interior and finitely many exterior increments and average the rest.
This preserves the monotonicity bounds because the remaining bridges and increments are independent.
Revealing those exterior increments and applying Jensen to each martingale difference bounds the expected conditional variance by the sum of these costs.

For any $N>M>2|y|+2$,
$$
 2\operatorname{Cov}(B(N)-B(M),(P_t B)(y))
 =2(N-M)-q_t(y-N)+q_t(y-M)\,.
$$
The variance-of-a-difference identity used here holds for all positions, including two sites on the same side of zero, immediately by spatial repinning.
State it that way in (2.2).
The right side is $O(M^{-\infty})$ uniformly in $N$, as is its counterpart on the left.
Refine the partitions as $N\to\infty$ and use conditional $L^2$ convergence.
This gives both the original fresh-exterior estimate and
$$
 \|F(B)-\mathbb E[F(B)\mid B|_{[-M,M]}]\|_2=O(M^{-\infty})\,. \tag{CC4}
$$
The replacement inside the shifted integral in Section 5 is sound.
Use the variable $d=Y(0)+c$ before dropping the indicator and integrating over a fixed interval.
A random vertical offset need not be independent of the repinned path.
In the loss estimate after (5.4), retain the original $Y$ in the comparison to $\sup(A-Y)$.
Only the rises on the two local unit intervals are used, and these are unchanged by exterior resampling.
The global supremum need not be the same for the two versions.

**Proof of additivity under the pair hypothesis.**
Use the notation $W=X_s-X_s(0)$ and $Z=X_{s+t}(0)-X_s(0)$.
Conditional on the first step the mean of $Z$ is $F(W)$.
Replace $Z$ by that conditional mean in both expectations of (2.7).
Use (CC4) with $M=R/4$ and approximate the interior conditional mean by its conditional expectation on a uniform grid there of mesh at most $R^{-a}$, including zero.
The $L^2$ error from the grid is $O_a(R^{-a/2}\sqrt{\log R})$.
Indeed replace each interior Brownian bridge by an independent bridge, keeping all grid values and exterior increments fixed.
The sup norm change has this bound by Gaussian bridge tails and a union bound.
The output mean has sup norm Lipschitz constant one.
Equivalently, two independent bridges may be generated by subtracting the linear interpolation of Brownian endpoints from two independent Brownian paths, so reflection suffices for the tail estimate.

Given any fixed Taylor coefficient order and desired inverse power of $R$, choose $a$ large enough to absorb the polynomial norms of the Gaussian factors.
The grid conditional mean is a Lipschitz function of the finite list of heights of $X_s$ after repinning.
Its Lipschitz constant for the sup norm is at most two, by keeping all bridges and exterior increments fixed and subtracting the value at zero.
It has all moments uniformly by conditional Jensen.
In particular a version on every grid vector is given by averaging the same bridges and increments, using finite mean on a full-measure set and order for bounded changes.
At a cut repin all heights at the initial height there, as elsewhere in the draft.

Split at $\pm R/2$ as in the additivity paragraph, now with this grid function in the interior block.
Truncate at a sufficiently large power of $R$ and smooth the grid function by independent errors of standard deviation $R^{-b}$ in its arguments.
The expectation error is at most $O_a(R^{-b}\sqrt{\log R})$ before multiplication by the polynomial factors, with the same $L^2$ bound.
Choose $b$ sufficiently large.
Derivatives up to order two of the bounded smoothed function cost only powers of $R$ by Gaussian differentiation, even after repinning.
Truncate the finitely many polynomial factors smoothly as well, using their moments at arbitrarily high orders.
The covariance estimate (2.1) for $(B,X_s)$ now separates both exterior blocks from the interior at arbitrary inverse-power accuracy.
Each grid has polynomial size for the chosen $a$, absorbed by increasing the power in (1.2).
For the second split of already separated blocks one uses only the marginal law of the remaining two blocks, repinned at the second cut, since all tested combinations are invariant under common shifts.
The product of exterior expectations equals one to this accuracy by repeating the split without the grid function.
This proves (2.7).
No joint monotone realization at three times is required.

**Check of the observation errors, conditional.**
The adaptive comparison in Section 4 uses a polynomial list of candidate past data and a single candidate run at each split.
At a proposed start $p$, the event of reaching $p$ with a prescribed profile is measurable in the data through $p-2g$ and the previous outgoing increment through $p-g$.
The errors shared by possible continuations of a given run must occur once in this list.
The unit bounded record test can then be smoothed in the independent errors on that list.
The mixed derivatives with respect to the original coordinates are polynomial because the affine observation coefficients and the number of entries are polynomial.
The candidate $q$ is watched using exactly those earlier errors that would be used for a longer candidate.
The outgoing error is unused before deciding the stop.
This permits summation over $q$ without a conditioning denominator.
The count of possible start and end pairs is polynomial.
The stated mesh $h^{20}$ and per-error bound $h^{18}$ leave room for accumulated errors through fewer than $h^{-2}$ cells and a Brownian interpolation error at level $h^8$.
I found no need to require total variation convergence of entire unperturbed records in this argument.

## 3. The power in the scale assumptions

**Checked, conditional.**
I read the new [power reduction](../../manuscript/scale/sections/03b.tex) after working through the issue independently.
In the earlier version the estimate using exponent $2/(p+1)>1/2$ would have left $p\ge3$ open.
The reduction resolves this.
The moment absorption needs $1/(1/2+1/(p-1))<\tau<2$, possible for every finite $p>2$.
At the endpoint $\alpha=1/(p+1)$ the diverging ratio of $G(r_n)$ to $r_n^p$ still gives the required slack.
The symmetric normalization (average of two responses) fixes $\kappa=1$ in the later calculation.
The choice of an inner maximizer at exponent $5/2$ preserves the outer maximality at exponent $p$, by factoring the ratios.
In the drift change argument it suffices to control the log density ratio under the initial tilt alone, as in the draft.
In the bounded tilt change for the curvature lower bound use localization simultaneously for the translated clipped and full inputs, with the same radius.
The imposed event gives exactly such localization, and the Gaussian density bound holds on the translated event.

**Shorter identification of nearby mean rates, proved under the same hypotheses.**
Move the observation on convexity ahead of that argument.
For arbitrary $f,g$ equalize their outputs at zero by subtracting the respective output heights from the inputs.
Their maximum dominates every convex combination.
Thus $H_t(f)=(K_{0,t} f)(0)$ is convex pathwise.
For $f,g$ equal to $F,B_m$ in either order, and $0<\delta<1$,
$$
 f\le(1-\delta)g+\delta V+C_\delta,\qquad V(x)=(|m|+1)|x|
$$
with $\mathbb E C_\delta<\infty$, by the two initial sublinear envelopes at slope allowance $\delta/2$.
Moreover $\mathbb E H_t(V)\le C_m(1+t)$.
Indeed bound $V$ by the maximum of $B_{\pm(|m|+2)}$ plus $\sup_x(|B(x)|-|x|)$, preserve the maximum, and sum the first absolute moments of the unit-time changes in the two tilted Brownian equilibria.
This comparison uses auxiliary Brownian paths independent of the maps.
Now
$$
 \mathbb E H_t(f)\le(1-\delta)\mathbb E H_t(g)+\delta C_m(1+t)+\mathbb E C_\delta.
$$
Divide by $t$, take integer $t\to\infty$ and then $\delta\downarrow0$ in both directions.
This avoids the extra profiles displaced by $at$ and uses only first moments for this step.

## 4. Comparison to the other proposals

**Checked, conditional.**
In [A](../a/proposal.md) the selected hats address the mean comparison, which remains a separate issue in my equilibrium transfer argument.
The essential density calculation recovers the selected set from the image by subtracting $t_i$ at *all* vertices.
Selected scores then recover their original values and all others decrease.
This disjointness is valid after repinning since selection uses gaps only.
The power interpolation at $p=2$ agrees from both sides by the second moment estimate.
I would use (GA2) when one has a tractable equilibrium response estimate and no common realization.
It still needs time composition and the equilibrium estimates.
My [short transfer](insert.md) avoids proving anything about the Markov property of subsequential limits if a single equilibrium transition including its input is already identified.
It does not by itself identify joint limits of several outputs from common microscopic noise.

In [B](../b/proposal.md) the conditional word construction is valid for a fixed pair of ordered gradients.
In exclusion the label-only clocks have no effect on the outer pair and can be disintegrated by the joint generator.
In zero range the conditional sampling is at each outer discrepancy movement, with the packet size and rate determined by the outer pair.
There is no reason for these auxiliary constructions for different pairs to agree as grand couplings.
No such agreement is needed.
Retain the original common marks in every run.
For each single pair the marginal under those marks has the proved probability estimate.
A union bound suffices for polynomial lists of deterministic or past-measurable starts, even if the gradients in different tests overlap.
The balanced tree uses only a branch sum of errors.
For unbounded particle numbers the propagation of (CP15) is genuinely needed to reapply the argument, in particular to the intermediate profiles of point sources.
The proof with the running supremum and stationary comparison supplies it.
The assumption of independence from future marks is respected when the step begins at a fixed candidate time and the desired inequality is imposed on the event of an earlier lower bound.
For varying rates keep the locations in (CP14) and the two interval endpoints as parameters.
Spatial stationarity of the transition is unavailable and the separate calculation in B avoids invoking it.
The field extension uses shared auxiliary profiles on each grid group and a polynomial union bound only for the microscopic errors.
A continuous-input marginal theorem alone would not justify that step.

**Recommendation, conditional.**
Use the dense deterministic construction already in the scale paper when its regular-input bound is available, including for B.
It is shorter.
The simultaneous local estimate and common random linear envelope give continuity on each $\mathcal C_L$ and allow composition with intermediate rows.
For any need to restrict the state space to sublinear functions, the flat comparison following (CC2) makes this explicit.
The limit of compositions is obtained before invoking a Markov theorem, using independence of successive maps on a countable generating family.
For models where direct maximum estimates on regular inputs are difficult, Section 1 above removes those estimates from the construction by retaining just independent stationary tests.
For models without common noise or maximum estimates, the scalar equilibrium transfer remains applicable if its exterior and pinning assumptions can be verified.
No claim here deduces common-noise convergence from a single stationary transition.
