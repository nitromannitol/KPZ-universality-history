# Comparing the proposed reductions

**Status.** Author's check, no independent review. The identification argument below is conditional on the reference estimates in [growth, Sections 8, 9.1, 9.2 and 12](../../manuscript/common/growth.tex). I checked the use of these estimates here. Their underlying landscape proofs remain unchecked. I use the [coordinator's notation](../coord/response.md). Steps marked proved are deductions under the displayed hypotheses.

**Recommendation.** Put the coordinator's one-obstacle argument first as a theorem on limiting transition laws. It uses only one invariant law. Section 8 removes the two-time split by an approximation of a conditional mean. Section 9 deduces all centered moments from separation. Sections 1–5 give the remaining details, Section 6 links the theorem to calibrated positive kernels, and Section 7 checks A and C and gives a counterexample for initial data. For ordered kernels with calibrated profiles, give a second sufficient condition along the lines of C, keeping the existing displacement route A plus C for microscopic verification. My finite width calculation in [proposal](proposal.md) concerns one of the inputs to the latter route. None of these proves existence, decorrelation or positivity for all models. In particular I see no derivation of Brownian invariance or of a positive time coefficient from the spatial order alone.

## 1. The finite approximation and its actual signs

**Proved.** Let $E$ be the continuous sublinear space of the coordinator. Assume the mean $F$ at one terminal site is finite, norm-continuous, increasing, commutes with vertical shifts and satisfies
$$
 F(f\vee k)+F(f\wedge k)\le F(f)+F(k).
$$
There is a direct approximation avoiding continuous majorants of step functions. Let $x_i=i/n^2$ for $|i|\le n^3$, and let $\pi_n$ denote truncation to $[-n,n]$. Use
$$
 S_n(v)(x)=\max_i\{v_i-n|\pi_n x-x_i|\},\qquad H_n=F\circ S_n .
$$
This extension preserves maxima and satisfies $S_n(v\wedge w)\le S_n(v)\wedge S_n(w)$. These directions give submodularity of $H_n$. It is increasing and commutes with constant shifts, hence is 1-Lipschitz in the finite sup norm. Smooth by convolution with a smooth probability density supported in the sup ball of radius $1/n$. Denote the result by $H$ and its derivatives by $w_i$. All the inequalities survive. In particular
$$
 w_i\ge0,\qquad\sum_iw_i=1,\qquad
 w_i(v+c\mathbf1)=w_i(v),\qquad H_{ij}\le0\quad(i\ne j).
$$
For the last inequality use a rectangle with opposite corners $v+ae_i,v+be_j$ and send $a,b\downarrow0$. Zero row sums show the Hessian form on $u$ is $\sum_{i<j}(-H_{ij})(u_i-u_j)^2$.

For $v_i=f(x_i)$ one has $S_n(v)\to f$ in $E$. On compact sets a nearest site costs at most $1/n$. For the upper bound all sites farther than any fixed $\delta>0$ lose to it eventually by sublinear growth, then use uniform continuity. For the tails, $|f(t)|\le C_\epsilon+\epsilon|t|$ implies $|S_n(v)(x)|\le C_\epsilon+\epsilon |x|+(1+\epsilon)/n$ for $n>\epsilon$. Thus the smoothed functions on sampled inputs converge pointwise to $F$ and $F$ is convex. This avoids using $f\pm\delta(1+|x|)$, which need not belong to $E$. A sublinear envelope as suggested by the coordinator would also work.

Suppose $0\le Y-\widehat Y\le 10\eta\mathbf1_D$ and both inputs are in $E$. Applying the tangent inequality to $H$ at the *actual* sampled input $v_i=Y(x_i)$ gives
$$
 0\le F(Y)-F(\widehat Y)
 \le 10\eta\liminf_{n\to\infty}\sum_i w_i(v)\mathbf1_{\{x_i\in D\}}. \tag{B1}
$$
The sign would be wrong for upper bounds using the gradient at the lowered input. The liminf is measurable in the applications, is bounded by 1, and is the same for all fillings with the same $Y,D$. Fatou gives the needed upper bound on its expectation. There is no mesh choice depending on a random contact.

**Proved, a weaker sufficient hypothesis.** One can directly assume convergence of smooth convex increasing finite approximations on values at ordered spatial sites with constant equivariance, with the weaker Hessian inequalities
$$
 \sum_{j\ge k}H_{ij}\le0\quad(k>i),\qquad
 \sum_{j\le k}H_{ij}\le0\quad(k<i).
 \tag{B2}
$$
These are exactly the signs tested by outward increments below. This variant allows a strict enlargement at the level of scalar observables. For example start with $16\log\sum_{i=1}^4 e^{v_i}$, whose Hessian at constants has diagonal 3 and off-diagonal entries $-1$. Add
$$
 \tfrac32\epsilon^2\chi(v-\bar v\mathbf1)
 \log\cosh((v_2+v_3-2v_4)/\epsilon),
$$
where $\bar v$ is the average, and $0\le\chi\le1$ is a smooth cutoff equal to one near zero and supported in a sufficiently small ball. Divide the sum by 16. Before division the added gradient is uniformly $O(\epsilon)$ and the added Hessian is $tuu^\top+O(\epsilon)$ with $u=(0,1,1,-2)$, $0\le t\le3/2$, by differentiating on the fixed support. On that support the original gradient is positive and the original Hessian has a fixed positive lower bound on the mean-zero hyperplane. The only increased off-diagonal pair in the leading term is $23$. Its row-2 right sum includes $24$, and the row-3 left sum includes $31$, so all sums in (B2) are still strictly negative for small support and then small $\epsilon$. At zero the entry $23$ becomes $1/32>0$. Such a function on values at four ordered sites is a scalar example only. It does not construct a semigroup.

## 2. Correlation and the obstacle

**Proved conditional on the local comparison in growth.** Let $A$ be independent of the pair of short-time profiles, and let $Y$ have the law of variance-two Brownian motion after repinning. Write
$$
 D=\{x:A(x)-Y(x)\ge\sup(A-Y)-40\eta\},\qquad
 E_i=\{A(x)-A(x_i)\le Y(x)-Y(x_i)+40\eta
       \text{ for } |x-x_i|\le1\}.
$$
For the gradient weight at $x_i$,
$$
 \mathbb E[w_i\mathbf1_{\{x_i\in D\}}]
 \le\mathbb E[w_i\mathbf1_{E_i}]
 \le\mathbb E w_i\,\mathbb P(E_i). \tag{B3}
$$
Indeed condition only on $A$. Shift the whole $Y$ by $-Y(x_i)$ using gradient invariance. Sample finitely many sites including the grid and additional test points on the two sides. Starting at $x_i$, use independent increments *oriented away* on each side, reversing the left-hand sign. Increasing any increment adds a positive constant to a tail of the grid on its side. Thus $w_i$ is decreasing by (B2), whereas each finite event approximating $E_i$ is increasing. Product association follows by the one-variable covariance identity with an independent copy and induction. Use opposite monotonicity and then nested dense finite test sets and continuity. The conditional mean of the weight is independent of $A$. Conditioning also on the value of $Y$ at a point, a margin, or success of the procedure would invalidate this proof.

For $A=Q_{T-s-h}L$ in the coordinator's notation the estimate at growth, equation localbrownian, can use any fixed $q>1$ in place of 10. In fact after restricting starts to $[x_i-\Lambda^{2/3},x_i+\Lambda^{2/3}]$, $\Lambda=\log(1/h)$, the Gaussian density for the piecewise linear initial drift has $q$-norm at most $e^{C_q\Lambda^{2/3}}$, with a further fixed multiplier for the given bounded density. The discarded probability is $O(h^\infty)$ uniformly in the remaining duration including zero by the reference localization estimate. Under Brownian replacement the difference has variance rate four and reflection gives probability at most $C\eta$ on each independent side. Consequently
$$
 \mathbb P(E_i)\le C_qe^{C_q\Lambda^{2/3}}
 (C\eta^2)^{1-1/q}+O(h^\infty)
 \le C_\epsilon\eta^{2-\epsilon}
$$
for every fixed $\epsilon>0$, taking $q$ large enough. In particular $q=10$ by itself need not work when the assumed separation exponent is arbitrarily close to $1/2$. Summing (B3) costs no factor for the number of sites. The expected liminf in (B1) is bounded by $C_\epsilon\eta^{2-\epsilon}$.

## 3. A complete schedule for the comparison

**Proved conditional on the record and localization estimates.** Write $G_s(f)=\mathbb E\chi((P_s f)(y_j)_{j=1}^d)$, $d\ge1$, with $\chi$ smooth and supported on $[-K,K]^d$. Here and below $s$ denotes elapsed time in the terminal transition. Full stochastic order for ordered input profiles implies that for $\widehat Y\le Y$,
$$
 |G_s(Y+c)-G_s(\widehat Y+c)|
 \le L_\chi\sum_j\{F_{s,y_j}(Y)-F_{s,y_j}(\widehat Y)\}.
 \tag{B4}
$$
Indeed the functions $L_\chi\sum_j v_j\pm\chi(v)$ are increasing for $L_\chi=\max_j\|\partial_j\chi\|_\infty$. Truncate these functions and use integrability, then cancel shifts. Separate scalar order at each site would not justify (B4).

Use $g=h^a$, $\eta=\sqrt g\,\Lambda^2$, and $M=2g\lceil h^{-1}/(2g)\rceil$. In the expression
$$
 \mathbb E\int\mathbf1_{\{A\le X+c\}}G_s(Y+c)\,dc,
 \tag{B5}
$$
the plus pair $X=B,Y=P_h B$ gives $J(s+h)$ by the Markov property. The minus pair $X=-Q_h^\top(-B),Y=B$ gives $J(s)$, since for the reference
$Q_hA\le B+c$ is equivalent to $A\le -Q_h^\top(-B)+c$. The obstacle is independent with law $A=Q_{T-s-h}L$. For the identity reference the transpose is also the identity. Only the reference ever sees $L\in-|\cdot|+E$.

For each pair change variables to $z=Y(-M)+c$. Truncation to $|z|\le M/4$ costs $O(h^\infty)$. Indeed, after deleting the indicator and using absolute values, the integrated support condition at $y_1$ costs at most
$$
 2K\|\chi\|_\infty
 \mathbb P\left(\left|(P_s(Y-Y(-M)))(y_1)\right|\ge M/4-K\right)
$$
for the tail, by constant equivariance. Repin $Y$ at zero and use the bounded moments of a stationary change and Brownian increments to bound the $p$-norm inside by $C_{p,T,y_1}(1+\sqrt M)$. This argument uses no independence of the random additive level and the repinned path.

On an event of probability $1-O(h^\infty)$ require all three paths to oscillate by at most $\eta$ on each cell of length $2g$ in $[-M,M]$, and $|X-Y|\le\eta$ there. On $|x|\ge M-6g$ require $A(x)\le-5|x|/8$, $|X(x)|,|Y(x)|\le |x|/8$. For the first conditions use the local comparison, Brownian reflection at a small multiple of $\eta$, and the short-time change estimate below at a polynomial number of grid points. The exterior bounds follow by summing Brownian tails and the reference change tails on unit intervals, including the random levels at the origin by moments. The constants $5/8$ and $1/8$ leave room to spare since $|c|\le3M/8$. The event is used only in the error proof. Multiplication of its failure probability by $O(M)$ is harmless.

At fixed $z$ observe the shifted paths relative to $Y(-M)$, with $z$ then added to the record. Equivalently the observations are of $X+c,Y+c$, without knowing $c$ separately. Denote their margins above $A$ by $m_X,m_Y$. Force observations of $Y$ on both exterior half-lines. In the interior start with $Y$ and use the following instructions.

* On a $Y$ cell read it all. Continue with $Y$ unless the right margin $m_Y$ is at most $10\eta$. In that case skip one whole cell and switch to $X$.
* On an $X$ cell test $m_X\ge0$ everywhere. On failure output zero. Otherwise continue with $X$ unless the right margin $m_X$ is at least $16\eta$. In that case skip one whole cell and switch to $Y$.
* If the recorded schedule is incompatible with the prescribed exterior observations, output zero. At a successful end evaluate $G_s$ on the filled profile below. Outside the sublinear domain set the output to zero.

Here is the deterministic check on the good event in units of $\eta$. Every $Y$ cell starts above 10 and stays above 8, so its missing constraint holds. At a switch out of $Y$, the endpoint margin lies between 8 and 10. Over the skipped cell the $Y$ margin lies in $[6,12]$ and the next $X$ cell starts in $[5,13]$. Every $X$ cell starts below 16 and stays below 18. At a switch out of $X$ its margin during the skipped cell lies in $[14,20]$ and the next $Y$ starts at least at 13. Thus both kinds of skipped cells pass their missing constraints. The large boundary margins preclude a switch within the three exterior-adjacent cells or an $X$ cell at either end. Passing the observed constraint is therefore equivalent to $A\le X+c$ on the whole line.

Put $\widehat Y+c=X+c-5\eta$ on observed $X$ cells. On observed $Y$ cells lower by $5\eta$ at endpoints adjacent to a skipped cell, tapering linearly to zero loss over distance $g$ on that cell. The two tapers in a single cell fit. Interpolate linearly between the resulting endpoint values across each skipped cell. The endpoint losses relative to $Y+c$ lie in $[4\eta,6\eta]$ there. Its deviation from its own chord is at most $\eta$. Thus $0\le Y-\widehat Y\le10\eta$. On a nonzero taper the $Y$ margin is at most $23\eta$ by the switch bounds and oscillation. The same bound holds everywhere else with nonzero loss. On success $m_Y\ge-\eta$ everywhere, so
$$
 \{\widehat Y\ne Y\}\subset D,\qquad
 c-23\eta\le\sup(A-Y)\le c+\eta
$$
where the left set denotes the spatial support of the change, and the bounds on $c$ apply when the change is nonempty. In particular the total length of charged $c$ is at most $24\eta$ **for each fixed pair and obstacle**, independent of how many switches there are.

Apply (B4), then (B1), then integrate over that length before averaging. The upper bound in (B1) does not involve $c$, any record decision or any success event. Equations (B3) and (B4) bound the error in (B5) by $C_\epsilon\eta^{4-\epsilon}+O(h^\infty)$ uniformly in $s$. Choose $0<\epsilon<4-2/a$ to get $o(h)$. This proves the signed comparison after replacing each filled-record expectation by the other and summing the $T/h$ steps.

**Measurability and exhaustion, proved.** Simulate conditional only on $A$ at each fixed $z$. The rule uses only recorded increments and $z$, and none of its tests verifies the hidden good event. First force $Y$ on $[-D_0,-M]$ and $[M,D_0]$ with deterministic $D_0>M$. Pin the first observation and recenter at the observed $Y(-M)$ before performing any decision. The proof in growth, Section 9.1, counts possible start and end locations, hence no new factor depends on $D_0$. Its Taylor argument uses bounded tests of the internal path even for arbitrarily long runs. For the forced last interval use the same final run through $D_0$, assigning zero on a malformed schedule. One can define a failed record as stopped immediately. Let $D_0\uparrow\infty$ along integers past $M$. Bounds on total variation pass to the generated sigma field by approximation of bounded tests under the sum of the two laws. This suffices for the measurable filled-record test on the entire line. The Borel sigma field of $E$ is generated by evaluations at a countable dense set by the weighted sup norm and separability. No uniform convergence in $E$ of arbitrarily clipped off-event records is needed.

## 4. Response coefficients and the record hypothesis

**Proved under the coordinator's hypotheses with the following interpretation.** The split must separate *all internal Brownian increments on each side up to the split*, and the changes $D_s,D_t$ on that side at distance at least $r$. Only the changes stay away from the split. At two times it suffices for the bounds at large $r$ to hold with constants depending on the times. For one time use the stated uniform bounds. Translation of $B$ followed by repinning, and both equivariances of the transition, imply spatial stationarity of the changes jointly with Brownian increments for any finite list of times.

Write $W_z(I)=\exp(z\Delta_I B-|I|z^2)$ and interpret all assertions as statements about fixed coefficients at zero. For adjacent intervals these factors multiply. For total length at most $CR$ a degree $j$ coefficient has every fixed norm $O_j(R^{j/2})$, with the constant also depending on the norm order. With additional factors $D_s(x)$ or $e^{\pm z D_s(x)}$ the corresponding bound is $O_j(1+R^{j/2})$ by the moment assumption. Coupling to product law and Cauchy–Schwarz therefore bound errors in each such coefficient by
$$
 C_j(1+R^{j/2})\,\mathrm{TV}^{1/2}.
$$
This works also for finitely many cuts by replacing the laws successively. In particular enlarging $[-R,R]$ to $[-R',R']$ with $R\le R'\le2R$ costs $O_{j,N}((1+R^{j/2})(t^\gamma/R)^N)$ in the one-time response for $R\ge t^\gamma$, by splitting at $\pm R$. Summing over doublings gives the limit, bounded uniformly on compact time sets. Bounded translations of the cutoff have the same limit, by extending both intervals to their union when $R$ is sufficiently large.

For additivity use $\Delta=D_{s+t}(0)-D_s(0)$. Multiplying $W_z([-R,R])$ by $e^{z(D_s(R)-D_s(-R))}$ replaces the Brownian increment by that of $X_s$. Split at $\pm R/2$. The central factor is $\Delta W_z([-R/2,R/2])$, and each exterior factor is the corresponding $W_z$ times its endpoint exponential. With $\Delta$ omitted, the expectation of the whole product is one coefficientwise by stationarity after repinning. The mean central factor without $\Delta$ is also one, so the product of the two exterior means equals one up to arbitrary inverse powers of $R$. With $\Delta$ restored the errors remain rapid by the bounds above. The same central mean is therefore obtained with or without the two new exponentials. Conditioning on $X_s$ and using shifts and the Markov property identifies the limit with $A_t$, proving $A_{s+t}=A_s+A_t$. Bounded additive coefficients are linear, without needing an a priori continuity assumption in time. No exponential moment of $D_s$ was used.

Put $1/2<a<b<\min(\gamma,2/3)$ and $l=h^b$. For $D_h(0)$ centered by its mean, Jensen bounds its $p$-moment by the $p$-moment of the difference of two independent copies, $p\ge1$. At distance $2l$ replace independence by the actual pair at cost $O(h^\infty)$ using the split at $l$ and bounded $2p$-moments. Their difference is the difference of increments of $X_h$ and $B$, so the resulting norm is $O_p(\sqrt l)$. For $R=l$ the summed doubling errors are $O(h^\infty)$ since $\gamma>b$. Thus degree $j\ge3$ costs $O_j(l^{(j+1)/2})=o(h)$ by Cauchy–Schwarz. This gives $A_t=t(c+dz+ez^2)$.

To see $e\ge0$, for fixed $R$ and real $z$ the response with cutoff is precisely
$$
 \mathbb E F_{t,0}\big(B+2z\max(-R,\min(\cdot,R))\big).
$$
This is the elementary increment tilt on the two halves with their Brownian bridges unchanged. The mean is finite by Cauchy–Schwarz on the original weighted expectation, and is convex by Section 1. Differentiating twice at zero is justified by Brownian Gaussian moments with a bounded range of exponential tilts and the moment bound on $D_t(0)$. Hence each quadratic coefficient is nonnegative.

In the translated frame $X'_t(x)=X_t(x-dt/2)-ct$ the change at zero includes the extra $B(-dt/2)-B(0)$, contributing exactly $-dtz$ for large cutoff. Stationarity of the changes and bounded cutoff translations handle the other term. The split holds for the translated frame with any exponent $\gamma'$ strictly between $b$ and $\min(\gamma,1)$ by using clearance $r/2$ for the original changes and internal increments in the displacement, enlarging constants for $r$ comparable to the shift. At two fixed times keep only large $r$. A different choice of $\gamma'$ is unnecessary if the original exponent is less than one.

**Record use, conditional on the reference estimates.** In the short observation proof of growth, Section 9.1, replace the derivative $\partial_u F_1(z,z)$ by $ehz^2$ up to $O(h^\infty)$ coefficientwise at cutoff $l$, in the translated frame. This is exactly the response just calculated. The factorization uses cuts at $p-l,q+l$ for the run $[p,q]$, so the Brownian increments in the clearance regions are essential. The boundary coordinates have all norms of order $\sqrt l$ by the difference estimate. The reference at time $eh$ has this response by the drift calculation there and parabolic localization, and the identity gives zero. Consequently the two scalar factors are $\exp(ehz^3/3)$ and its reciprocal up to the same coefficient errors. Convolution to length $g$ by exterior Brownian increments incurs a Taylor remainder $O_k((l/g)^{k/2})$, enough for every power of $h$. Backward replacement of deterministic candidate runs in Section 9.1 uses only the one-time split, and starting with $Y$ interchanges the two jump comparisons already proved there. There is no need to compare an exponentially large family of schedules.

## 5. Recovering absolute heights and the joint statement

**Proved conditional on Sections 1–4.** The common value of $J(0)$ yields equality at $J(T)$ for $P,Q$. Condition the initial obstacle on shrinking weighted-norm balls about any target in $-|\cdot|+E$, using a deterministic constant to fix its level at zero. Each positive-radius law has bounded density as required, with constants allowed to depend on the radius. The support argument in growth, Section 9.2, applies. For each sublinear $B$, $\sup(L-B)$ is confined to a common compact under these perturbations. For either transition the absolute integral in the remaining shift is bounded by $2K\|\chi\|_\infty$ after conditioning on the output on $B$. Hence equality passes to the deterministic target.

For finitely many $(x_i,l_i)$ take
$$
 L_n(x)=\max\{-n-|x|,\ a-n|x|,\ \max_i(l_i-n|x-x_i|)\}.
$$
Then $\sup(L_n-B)$ decreases to $\max(a,H)$, $H=\max_i(l_i-B(x_i))$, by sublinear growth and continuity. Write $Z=((P_TB)(y_j))_j$. Equality therefore holds for
$$
 \mathbb E\int_{\max(a,H)}^\infty\chi(Z+c\mathbf1)\,dc .
$$
Its negative **right** derivative at zero is $\mathbb E[\mathbf1_{\{H\le0\}}\chi(Z)]$ by dominated difference quotients, including atoms of $H$ at zero. Thresholds, finite site lists and smooth tests determine the joint law of $B,P_TB$ by a countable generating class. Conditional laws then agree almost everywhere on pinned Brownian inputs. By weak continuity to the local topology for both transitions and full support in the pinned subspace they agree for all pinned inputs in $E$, hence for every input there by shifts. Transition laws and the Markov property identify all deterministic finite-time distributions. Path-space equality beyond this requires a specified measurable version.

**Coupled extension, conditional on DZ and the reference parabolic bound.** The [local text of DZ Theorem 1.3](../../verification/papers/2412.13032v3.txt), lines 211–235, explicitly requires pathwise rational vertical shift commutation. For the coupled conclusion assume jointly measurable maps on $E$, with pathwise order and vertical shift commutation, independent interval maps, and composition including their random intermediate outputs. Distributional commutation in the one-input theorem should be distinguished from this stronger assumption. For $e>0$ first conjugate the maps by $C_t f(x)=f(x-dt/2)-ct$, using $C_tP_{s,t}C_s^{-1}$, and change the time parameter to $et$. This preserves composition and independence, and gives the required laws by the two equivariances. For $e=0$ the recentered maps agree with the identity on every fixed countable list by their marginal laws and no landscape is needed.

Here are details for $e>0$. Write $K$ for the conjugated and rescaled family. On rational times and each rational finite wedge list $f$ with sites $x_i$ and heights $a_i$, take
$$
 f_n(x)=\max\{-n,\max_i(a_i-n|x-x_i|)\}\in E.
$$
Set the zero-duration map to the identity. For positive duration $K_{s,t} f_n$ decreases and its law tends locally uniformly in distribution to the reference law at $f$ by using parabolic confinement on compact output sets and decreasing continuous approximants to the finite maximum. The limit is continuous, so the convergence there is uniform on each compact by monotonicity. For the unknown coupling the decreasing sequence is Cauchy in probability locally uniformly. Indeed paired subsequences are tight, and every joint subsequential limit of ordered pairs has identical marginals and is ordered, hence equal at all rational sites and then everywhere. Take an almost surely locally uniform subsequence and squeeze the rest by monotonicity. Write $K_{s,t} f$ for this limit. Independence of disjoint intervals survives. If empty lists are included, $-n$ converges to $-\infty$ locally uniformly in the extended sense by pathwise shifts, and the order assertions involving that list are immediate.

To check the order required in DZ, let $s<r<t$ and on the past event $H_0=\{g\le K_{s,r}f\}$ consider for fixed $n$ and varying $m$
$$
 h_m=\min(g_m,K_{s,r} f_n)\in E.
$$
Then $K_{r,t}h_m\le K_{r,t}g_m$ and $K_{r,t}h_m\le K_{s,t}f_n$. Conditional on the past, on $H_0$ the first two variables have marginal laws tending to the same reference law at $g$, since $h_m\downarrow g$ and $h_m\le g_1$ allows the same parabolic confinement. The ordered-pair argument gives equality of their limits on this event. Thus $K_{r,t}g\le K_{s,t}f_n$ there for every $n$. Let $n$ increase. The case $s=r$ uses $\min(g_m,f_n)$ directly. For shifts, $f_n+c$ and $(f+c)_n$ are ordered according to the sign of $c$ because only the floors differ, and the two limiting laws coincide. This proves pathwise shift commutation on wedge lists. All the assertions are countable. No moment passage for nonsublinear limiting wedges is needed.

DZ now gives the coupled landscape on the rational wedge tests. For a fixed deterministic $v\in E$ and each rational wedge $g\le v$, use $\min(g_m,v)$ in the same argument. This proves that $K_{s,t}v$ dominates the supremum over all those wedge outputs. The supremum equals the corresponding landscape action on $v$ by continuity and density of rational sites and heights. Equality follows from the marginal laws. This yields joint assertions on any specified countable set of deterministic profiles and times, using DZ Remark 1.4 to enlarge the time set. If pathwise order holds on *all* of $E$ on one event, the lower bound applies simultaneously to all $v$, but a bare equality-in-law argument for the upper bound does not suffice for simultaneous equality on an uncountable set.

**Further strengthening, proved with standard measurable selection.** For fixed countably many times, simultaneous equality for *all* $v\in E$ follows if order holds on one event on the whole domain, the representation is on a standard Borel sample space, and both evaluations are jointly Borel there. Complete the probability for the following argument. A measurable discrepancy at any rational output site and any input is the projection of a Borel subset of the product with $E$. If it has positive probability, the measurable selection theorem for analytic sets gives a universally measurable bad input on that event. Its law is tight in $E$, so on a subset of positive probability the selected input belongs to one deterministic compact set $C\subset E$. For each $n$ cover $C$ by finitely many closed balls of radius $1/n$ centered in $C$. On each nonempty intersection with $C$ take the pointwise supremum and infimum of the profiles. Both belong to $E$ by compactness, which gives equicontinuity on compacts and uniform sublinear tails. Both are within $2/n$ in weighted norm of every member of that intersection. The countably many upper and lower profiles satisfy the landscape formula on one event by the preceding argument. The reference map is pathwise continuous from the weighted norm to local convergence by parabolic confinement. Squeezing proves equality on $C$ simultaneously, contradicting the selected discrepancy. This extension is optional and adds a measurability requirement. No extension to all real times without additional regularity is asserted.

## 6. A shorter bridge from C to the coordinator

**Conditional theorem, proposed proof.** Assume the hypotheses and compactness conclusion of [C, Theorem 5](../c/kernels.md), with the spatial moments in assumption 1 of every finite order, and the restriction estimate (KC3) in its proof. Use the following precise spatial independence assumption for the forward direction.

* For any two finite collections of restricted plane integrals in strips, if every doubled strip from one collection misses every doubled strip of the other, the two **vectors** are independent. A collection may include overlapping strips, multiple terminal points and durations, and evaluations for a countable dense set of plane slopes in the given neighborhood. For the full time range of interest use independence of the entire starting row at the central slope from the future kernels.

Under this reading, or strengthening, of C's assumption 3, the limiting forward evolution satisfies the coordinator's hypotheses, and its constants are the normalized ones $c=d=0,e=1$. Here $d$ is the linear response coefficient of Section 4, distinct from the central microscopic slope in C. This argument needs no reversal symmetry of the limiting kernel, no shear invariance, no sharp stretched exponential estimates, and no Brownian law at other slopes. The two-sided calibration used for C's compactness theorem has not been removed. As everywhere in this note the use of the identification theorem is conditional on the reference estimates.

**Proof of the moment improvement.** Write $\ell$ for a limiting slope index. In the characteristic coordinates let
$$
 H_\ell(x,t)=\ell x+\ell^2t/4+U_\ell(x,t)
$$
denote a limiting calibrated minus height, with $U_\ell(0,0)=0$. For a fixed $t>0$ use time unit $t$, space unit $t^{2/3}$, height unit $t^{1/3}$. In these units the tilt is $a=\ell t^{1/3}$, and the deterministic part is $az+a^2u/4$ at space $z$ and time $u$. Write $R=1+|a|$. Let
$$
 M_p=\sup\frac{\|U_\ell(0,t)\|_p}{t^{1/3}\sqrt{1+|\ell|t^{1/3}}}
$$
where the supremum ranges over fixed $\ell\in\mathbb R$ and $t>0$, and all subsequences of the approximations with the specified calibration. C's time bound gives $M_6<\infty$. Every fixed finite list of additional slopes can be adjoined by tightness, with the same bounds. Spatial increments in these units have $p$-norm $\le C_p\sqrt{|z-z'|}$ at every fixed time by the microscopic hypothesis and passage to the limit. The initial microscopic unit term disappears. For $p\ge6$ with $M_p<\infty$ one obtains
$$
 \|\operatorname{osc} U_\ell\|_p
 \le C_p(1+M_p)(\sqrt R+\sqrt b)
 \tag{B6}
$$
on any box of duration one and width $b\ge1$, with the oscillation measured in the chosen units. Indeed at level $j$ divide time into $2^{3j}$ and space into $2^{2j}$ pieces. Each parent or neighbor increment costs at most $C_p(1+M_p)2^{-j}(\sqrt R+\sqrt b)$ by stationary increments. Taking the maximum costs $O(2^{5j/p})$. Sum over levels and use continuity.

For a backward search from $(0,1)$ with tilt $a$ take a strip of radius $r\ge C R$ in these coordinates. On exiting to the right use a comparison tilt $a+c_1r$ and on the left $a-c_1r$, with $c_1>0$ small and $C$ large. On a shell $2^j r\le |z|\le 2^{j+1}r$ the deterministic gain in (KC3) in these units is at least
$$
 c_1 2^j r^2-(2|a|c_1r+c_1^2r^2)/4
 \ge c_1 2^j r^2/2.
$$
Terminals within one unit of the center are also allowed by increasing $C$. Outside probability at most
$$
 C_p(1+M_p)^p
 \sum_{j\ge0}\frac{(2^jr)^{p/2}}{(2^jr^2)^p}
 \le C'_p(1+M_p)^p r^{-3p/2} , \tag{B7}
$$
the fluctuation in the tilt comparison consumes less than half this gain everywhere, by (B6). More precisely (B7) is a bound on the *limiting upper probability* of losing half the mass under the microscopic restriction with the actual calibrated starting profile. First fix $r,a,t$. On every finite list of shells transfer by joint weak convergence and closed failure inequalities, leaving a fixed fraction of the deterministic gain for rounding and the flux remainder. The contribution of the remaining shells is at most $C_{r,a,t}\sum_{j\ge J}2^{-3j}$ uniformly for sufficiently large microscopic scales by (KC4) in order six, with $J$ the first discarded index. On success (KC3) bounds the lost mass on every dyadic grid by $2\exp(-c r^2\alpha N^{1/3}t^{1/3}/\tau)$ since it tests the first bad position. Pass to the decreasing restriction, then to the limit. No moment of order $p$ of a microscopic time increment was assumed.

Take $r=u^{3/4}R$ with $u$ large, and compare the centered duration-one increment $Y$ in these units against its restricted plane integral at the same tilt, also centered and divided by the height unit. On success the discrepancy is bounded by the oscillation of the initial centered row in the strip plus the vanishing cost of half the mass, as in C's time argument. The plane integrals for two experiments separated by $6r$ in space are independent. On a common full environment the two unrestricted increments differ only by two spatial increments over length $6r$. Thus for independent copies $Y,\widetilde Y$, any fixed large $q$ and every $p$ with $M_p<\infty$,
$$
 \mathbb P(|Y-\widetilde Y|>u\sqrt R)
 \le C_q u^{-5q/8}
       +C'_p(1+M_p)^p u^{-9p/8}. \tag{B8}
$$
For clarity, compare the independent experiments first with their two restricted plane integrals, then realize this independent pair by separated plane integrals on the same full environment, and compare back. Use Markov at a small fixed multiple of $u\sqrt R$ for each row cost, of norm $O_q(\sqrt r)$ by spatial subdivision. All these comparisons can be made before taking the limit. Apply weak convergence to the open strict tail event on the left and the preceding upper bounds on the right. Both constants are uniform in $a,t$. Since $\mathbb E Y=0$ by the sixth moment estimate, Jensen and integration of (B8) imply $M_{17p/16}<\infty$ on taking $q=2p$. Iteration proves all the required moment orders. The estimate (B7) now has arbitrarily large polynomial exponents.

**Proof of separation without half-plane resampling.** For a fixed microscopic terminal and strip the restricted integrals on initial profiles integrate against a positive measure on the compact strip base. This follows by taking the decreasing limit of the positive restricted kernel measures, which are finite there and decrease setwise by composition. Their values on exponentials of all slopes in a countable dense subset of the given interval determine this measure measurably. Indeed the linear span is dense in continuous functions on the compact interval by taking finite differences at an interior slope to obtain each monomial times that exponential, then using polynomial approximation. Thus the two vectors of **measures** for separated strip collections are independent. Individual independence for pairs of disjoint strips alone would not justify this conclusion.

On a finite list of terminal sites on both sides of a split, including either or both durations $s\le t$, take the strip centered at the site's unit interval in the corresponding duration units. For an interval at distance $j$ from the split in those units take radius $j/3$ for sufficiently large $j$. Its doubled strip lies on its own side. At central tilt $a=0$, (B7) holds for all terminals in that unit interval at once since the failure test bounds oscillations on the entire box. Its cost is $C_p j^{-3p/2}$. For clearance $r\ge C t^{2/3}$ summing over intervals and the two times costs at most $C_k(t^{2/3}/r)^k$ for every $k$. A duration zero needs no test. This sum is independent of the sizes of the finite lists.

Couple the centered initial microscopic row to its limiting Brownian motion, independently of all future kernels, with locally uniform convergence almost surely on any fixed compact in macroscopic units. For each restricted terminal replace the initial centered row by that Brownian motion sampled on the microscopic grid in the scaled coordinates. Use the same deterministic plane, flux and volume conventions. The scaled log integral changes by at most the sup difference on its base, since its measure is positive. The corresponding height change also subtracts the value of the initial centered profile at the terminal coordinate, costing one more vanishing error. If the measure is zero set the restricted change to zero and count the failure in (B7). With Brownian input the restricted changes on either side use only Brownian increments on that side, since the initial level cancels. They are therefore independent across the split, jointly with the internal Brownian increments. Rounding a microscopic terminal requires subtracting the value at its exact coordinate, which costs $o(1)$ on each fixed finite list.

The unrestricted changes and input increments converge jointly along the given subsequence. On the good event the restricted and unrestricted changes differ by terms tending to zero in probability. To avoid any tightness assumption on failed restrictions take a further joint subsequence in the compactified real line for the finitely many restricted values. The independent law across sides is closed there. The event that any discrepancy exceeds a fixed positive tolerance in the compactified metric is open. Hence the limit coupling charges any discrepancy by at most the preceding sum, after the tolerance decreases to zero. By the coupling bound, followed by comparison of the two marginals, total variation from the product costs at most three times that sum. Densely sampled finite lists generate the two half-line observations by continuity. This verifies the coordinator's split, including two times, with $\gamma=2/3$. The proof did not replace the independent input by conditioning on microscopic values near the split.

**Proof of the transition assumptions.** Let $K(x,0;y,t)$ be the limiting score, and $P_tf(y)=\sup_x\{f(x)+K(x,0;y,t)\}$. Calibration at slopes $0,\pm L$ gives
$$
 K(x,0;y,t)\le H_\ell(y,t)-H_\ell(x,0),\qquad \ell=0,\pm L ,
$$
with equality at some $x=x_0(y)$ for $\ell=0$. For fixed $t,L,\epsilon>0$ the variable
$$
 C_\epsilon=\max_{\ell=0,\pm L,\ u=0,t}\sup_x(|U_\ell(x,u)|-\epsilon |x|)_+
$$
has every moment. Use the moments at zero and spatial subdivision on dyadic shells of size $b\ge1$, where the oscillation has $q$-norm at most $C_q\sqrt b$. The $p$-th moment of the positive excess on such a shell is bounded by $C_{p,q,\epsilon}b^{p-q/2}$ by choosing $q>2p$. Consequently
$$
 K(x,0;y,t)\le -L|x-y|+L^2t/4+2C_\epsilon+\epsilon(|x|+|y|).
$$
Comparing with the lower bound at $x_0(y)$ from equality at tilt zero shows $|x_0(y)-y|=o(1+|y|)$ as $|y|\to\infty$, and gives an integrable bound on $|x_0(y)|$ for each fixed $y$. To see the first assertion use $\epsilon<L/4$, absorb $2\epsilon |x_0-y|$ and then decrease $\epsilon$ along a countable sequence. Testing at $x_0$ and using the upper bound on all $x$ proves $P_t f\in E$ for each $f\in E$. Indeed $f(x)$ and each centered row are bounded in absolute value by an arbitrarily small multiple of $|x|$ plus a finite constant.

On every bounded weighted-norm ball of inputs choose $L$ larger than its radius plus two. The same estimates confine maximizing starts to a common random compact for $y$ in a fixed compact, and bound the absolute outputs there by an integrable random variable using the trial $x_0(y)$. Thus $P_t$ is continuous from $E$ to local convergence pathwise and in law, with continuous finite mean. The same confinement holds for inputs with a fixed linear growth bound. Order, shifts and submodularity follow from the supremum formula. Composition and independent intervals in C give the Markov property on $E$. Brownian invariance follows from C's conclusion, and Section 4's change moments follow from (B8) at $a=0$ because the initial central row is independent of future kernels. This verifies all the hypotheses.

**Proof of the constants.** Write $\theta$ for half of the linear response coefficient. The identified one-input transition reads
$$
 P_t f(y)\ \overset{\mathrm{law}}{=}\ (Q_{et}^{\rm std} f)(y+\theta t)+ct,
$$
with $Q^{\rm std}$ the unit-rate reference and $Q_0^{\rm std}$ the identity. The equality extends to each continuous input bounded in absolute value by $C(1+|x|)$ by truncating the argument to $[-n,n]$, using the preceding confinement and the reference parabolic bound. Hence it holds on independent random inputs of this growth by integrating the laws. At index zero $\mathbb E P_tB(0)=0$ by calibration and centering, so $c=0$.

For fixed $\ell$ take $f(x)=\ell x+U_\ell(x,0)$ with initial value zero, independent of future kernels. This independence passes from the microscopic assumption for each index. The left expectation is $\ell^2t/4$. On the right for $e>0$, complete the square with deterministic optimizing site $z_*=\theta t+et\ell/2$. The expected value is
$$
 \ell\theta t+et\ell^2/4+O_\ell(t^{1/3}).
$$
Indeed subtract $U_\ell(z_*,0)$, of mean zero. On intervals of length $(et)^{2/3}$ at normalized distance $j$ from $z_*$ the centered spatial oscillation from $z_*$ has $q$-norm at most $C_q(et)^{1/3}\sqrt{1+j}$. The reference score corrected by its parabola has $q$-norm for the supremum in absolute value at most $C_q(et)^{1/3}$ there by the reference rectangle estimate. The penalty in those units is at least $(j-1)^2$ for $j\ge1$. Summing positive excesses gives a finite constant, for instance with $q=6$, and testing at $z_*$ gives the lower bound. If $e=0$ the right expectation is exactly $\ell\theta t$. Divide by $t$ and send $t\to\infty$, testing $\ell=1,-1$. This forces $e=1$ and $\theta=0$. The coupled maps already have pathwise shifts, so Section 5 identifies them by DZ. For the continuous four-variable score use the decreasing wedge approximations and confinement to recover $K$ at rational endpoints and times, then continuity. This finishes the conditional bridge.

**Scope.** The argument requires the all-order spatial bounds at neighboring slopes, or another way of making (B7) rapid. It does not derive a Brownian row from those bounds. For a maximum rather than an integral a corresponding proof can use local restricted score functions directly. Knowledge of their values on planes alone would give only a concave envelope of the score as a function of the start, so the step recovering the restricted measure by exponential tests is specific to the positive kernel. In that setting assume independence for collections of full restricted maps. Neither argument by itself applies to arbitrary temporally correlated forcing.

## 7. Checks on A and C

**A, proved calculation under its data assumptions.** In [A, Lemma 2](../a/proposal.md) let $P_k$ be the probability of selecting the observed parent under its own ordinary filling. The selected-history law is indeed the ordinary law divided by $P_k$ on that selection, provided all earlier observations are functions of the current parent and its exterior. Write
$$
 b_k=\mathbb E_Q[\mathbf1_A I_k\chi(d_k)],\qquad
 a'_k=\mathbb E_Q[\mathbf1_A I_k\chi(d_k)T_z^{(k)}].
$$
With A's weights the independent conditional product has mass $b_1b_2$, and the signed expectation is $a'_1b_2-a'_2b_1$. Thus it is enough to control $|a'_1-a'_2|+|b_1-b_2|$, with no reciprocal small probabilities. For the application of [moves, Lemma 4.1](../../manuscript/moves/moves.tex) the score matching has to hold for a *fixed raw pair* whenever at least one of the cutoffs is active and selection in the child set can occur for some draw of the triangle. The redraw coupling must be independent of this triangle. Then the integrated triangle estimate applies. If a parent contains many spatial children, a contiguous block at each time can indeed be tested by the two cumulative exit tests. A noncontiguous block would need an extra factor for the number of components absent a different argument. The measurability assertion about the density $a_k$ uses the independence between the inside and outside of $W$ under the ordinary paired construction. That is stronger than mere independence of slabs in time.

**A, needed qualification.** For the abstract conditional theorem in A Section 5 add a power bound on $u$ in (GA3), uniformly at all usable histories. The displayed budgets there omit this term. Under A's particular Section 3 construction $u\le4\ell/S_r$, $q=10\ell$ and $G/S_r\to0$, so $u=O(q/G)$ and the budgets already imply the addition. Under the bare hypotheses of Lemma 2 the option $u=1/\log n$ would contribute $O(1/\log n)$ after taking the square root in the martingale bound and does not yield the asserted power estimate by that calculation. This concerns the stated proof, and is not a counterexample to Brownian convergence. Likewise all construction errors $\eta$ in (GA2) must be uniform in the paired histories, or charged to the exceptional set of histories. The repeated use of a small, fixed probability of conditional failure cannot be replaced by a union bound over a polynomial number of shrinking boxes.

**A, conditional gap for a model application.** Lemma 1 forces two near-optimal labeled paths, but the needed comparison is of all relevant *constrained* offers with prescribed entrance, exit and offset. In Lemma 3 the extra option bound must include the original normalizations upon redraw. For example, if a candidate prefix in an option trial can be improved by more than $2m$ after a foreign-label substitution, a contradiction needs an upper bound on the substituted group's *option* maximum. The score discrepancy between anchor-normalized ordinary optima must also have been bounded first. These additions are stated in the proof. I would move them into the hypotheses of Lemma 3, together with retention of both stations for a designated displacement in a shared piece. The first-moment scale count in A Section 4 still relies on the relative local maximum bound and conditional forcing multiplicity specified there. I have not checked those against a specific microscopic law. The safe synthesis is the abstract comparison of weighted conditional integrals, with the existence of the matching fillings and a positive density of usable scales marked conditional.

**C, proved finite checks under its hypotheses.** For [C, Lemma 2](../c/proposal.md), a clean conditioning order is to draw a fresh common factor on currently disjoint supports. Its active rows have exactly the joint law of the corresponding independent factors. Keep two independent *future* arrays fixed while assigning the arriving totals using one uniform. Conditional expectations of the two scalar sums recover the former two offers by linearity. The clipped assigned sums vary in opposite directions, so their product expectation is bounded by the product of their means after clipping, by covariance and Jensen. Jensen on the total gives the other inequality. Now condition on the disjoint assigned supports and apply induction to two fresh futures. To obtain the assignment marginals conditional on the final product, generate the common factors independently of all the uniforms from the start, averaging the assigned masses forward conditional on these common factors. It is important that this construction is in distribution. The Jensen comparison itself need not hold conditional on the final common product.

For (DC3), at a fixed common matrix the endpoint of the true $A$ price half-line gives one witness with failing assignment probability at most $\min(1,n\exp(-(l_A-l)/\tau))$ for $l<l_A$. At the $B$ endpoint the level threshold can determine the endpoint even with positive margin, which only improves its bound. Thus one pays $O(\tau(1+\log n))$ over price and $O(\tau(1+\log(nm)))$ over level. The required $G$ multiplier comes only from integrating over the *small* price-level rectangle of sides $16g,22g$. Integrating over the original truncation rectangle would give $L$ instead. I would explicitly reverse the order of presentation of the outside and inside estimates or name the small rectangle at the start of the inside proof.

The outside estimate at low $u$ survives loss of association because on success every assignment gives a sum at least $\exp((m_*-2g)/\tau)$ by testing the ordinary optimum with the chosen exit's offset. Failure of the independent union gives at most $nm\exp(u/\tau)$, at most half the preceding bound by $\tau\log(2nm)\le g$. The first clip inequality therefore bounds this failure by $2\zeta$. This step needs a common exit window containing that ordinary optimum. At zero temperature the winning-prefix assignment has no such soft error. For C's overlapping-input comparison, classifying by the *last* lost row avoids a sum over the length of the product. Once the assignment is fixed, replacing a prefix does not change that row's status or any later status, and the marked suffix classes are disjoint even for the competing group's paths. The separate low-level condition in that variant remains necessary for the proposed proof. The simple two-entry incoming-vector example in C shows why a sign for arbitrary incoming dependence cannot be inserted directly.

**How to use the three calculations, conditional.** For a calibrated positive kernel the bridge in Section 6 bypasses A's many-scale filling assumptions. For a model where the stationary row is unknown, C's sign estimates and A's conditioning address different issues and can both be used. The signed ratio should be replaced by $\min(d,r^+)/\max(d,z)$ throughout including each redraw. Its Lipschitz constant is $O(1/z)$ because the numerator is 1-Lipschitz in each coordinate, the denominator is bounded below by $z$ and dominates the numerator. In A's budgets substitute $\tau(1+\log(nm))$ for $a+b'$ in the ordinary product case. This still requires $G^2\mathbb E T_z^{\rm ref}/\rho$ bounded below in order to identify a nondegenerate row. The width comparison in my proposal supplies only a preliminary inequality between the scales. It cannot alone produce this expectation or the calibrated slopes.

For undirected first passage the proof of that preliminary inequality concerns a strictly positive bounded law and the geometric hypotheses in my Section 2. Independent oriented products are not supplied by edge independence if paths can return to a time cut. A strip approximation, offsets, and all near-optimal return errors must first be controlled. For Poisson action the convex kinetic extension in my Section 3 gives the preliminary bound and shape estimates even without an exactly quadratic kinetic cost, but it does not supply the A or C hypotheses at the characteristic. For general smooth random forcing, proving suitable restriction independence or a version with errors is a separate task. The split in Section 4 is a condition on the limiting joint stationary observations, so microscopic total variation at all scales is stronger than necessary.

**What the coordinator's theorem by itself says about initial conditions.** Its domain $E$ covers sublinear continuous inputs only. An upper linear bound together with hypograph convergence of microscopic profiles in [scope, GS2](../../synthesis/scope.md) would require a separate approximation argument. Even for a deterministic positive integral kernel a peak of height zero and width $\exp(-1/\epsilon)$ can lose an order-one amount in $\epsilon\log$ of the mass. For example let $k(x)=\exp(-x^2/\epsilon)$ and $f_\epsilon(x)=\max(-2,-2|x|e^{1/\epsilon})$. These profiles have a common upper bound and converge in hypograph to the function $0$ at zero and $-2$ elsewhere. Yet
$$
 \epsilon\log\int_{\mathbb R} k(x)e^{f_\epsilon(x)/\epsilon}\,dx\longrightarrow -1.
$$
Indeed the interval $|x|\le e^{-1/\epsilon}$ contributes at most $2e^{-1/\epsilon}$ and at least $c\epsilon e^{-1/\epsilon}$ by restricting to $|x|\le\epsilon e^{-1/\epsilon}$. The complement costs at most $\sqrt{\pi\epsilon}e^{-2/\epsilon}$. The predicted supremum is zero. A positive kernel needs a local lower bound on initial log masses near each relevant point, or an initial-measure formulation. For kernels converging locally uniformly in scaled log score, a sufficient compact lower condition at $x$ is
$$
 \lim_{\delta\downarrow0}\liminf_N
 \epsilon_N\log\int_{|z-x|<\delta}
 e^{f_N(z)/\epsilon_N}\,d\mu_N(z)\ge f(x).
$$
Together with the compact hypograph upper bound, subexponential compact volumes, a uniform upper linear bound and (KC7) giving negligible tails, this yields the supremum limit directly. Use the minimum of the score on the small ball for the lower bound, and the maximum plus $\epsilon_N$ times log volume on a large compact for the upper bound. A singleton point mass can satisfy this formulation. This obstruction concerns initial data at positive temperature, with no claim against the limiting identification theorem.

## 8. Removing the two-time split

**Proved.** The two-time separation test in Section 4 can be deleted entirely. Retain the one-time split with all internal Brownian increments up to the split. For fixed $s,t>0$ use the Markov property before the factorization in the additivity proof. In either weighted expectation the variable $\Delta=D_{s+t}(0)-D_s(0)$ can be replaced by
$$
 m(W)=\mathbb E[D_t(0)\mid B=W],\qquad W=X_s-X_s(0).
$$
Here $m$ is any Borel version of the stationary conditional mean. The shifts remove $X_s(0)$ and the two weights are measurable through time $s$. Let $\mathcal I_R$ be the internal increments of a Brownian input on $[-R/4,R/4]$, and put $m_R=\mathbb E[m(B)\mid\mathcal I_R]$. Then
$$
 \|m(B)-m_R\|_2=O_N(R^{-N})\qquad\text{for every fixed }N.
 \tag{B9}
$$
To prove this, split the joint law of $D_t(0)$ and all input increments at $\pm R/4$, retaining only the one change at the center. In total variation up to arbitrary inverse powers, this law factors into the joint law of that change and $\mathcal I_R$ times the two exterior Brownian increment laws. This follows by first cutting off the left exterior, then the right exterior in the remaining marginal. The marginal on *all* input increments is exactly the same in the factored law. Conditional on these increments the expected change in the factored law is $m_R$. Test the difference against $D_t(0)$ times any bounded function of the entire input of modulus at most one. By Cauchy–Schwarz on a coupling the error is rapid uniformly in the test. Taking the sign of the difference of the two conditional means gives the $L^1$ bound. Interpolate with their bounded fourth norms to obtain (B9).

Use (B9) at the Brownian row $W$. Costs against any coefficient in the proof of Section 4 are still rapid by Cauchy–Schwarz and polynomial coefficient norms. The central factor now uses $m_R(W)$ and the internal Brownian weight on $[-R/2,R/2]$. On $[-R/4,R/4]$ all increments of $W$ are functions of the increments of $B$ there and the changes $D_s$ there. Thus cuts at $\pm R/2$ have clearance at least $R/4$ from all retained changes including those at $\pm R$. The one-time split at time $s$ suffices for exactly the same factorization as before. The product-of-means argument with the central response omitted is unchanged. This proves additivity and hence the entire one-input conclusion with **only the one-time split**. Section 6's separation argument consequently needs only collections of strips of one duration at a time. A coupling of restrictions across different durations is unnecessary for this purpose.

## 9. The moments of stationary changes follow from separation

**Proved.** In the coordinator's theorem replace the uniform moment assumption on $D_t(0)$ by measurability in $t$ of its marginal law, or by local boundedness of its mean. Keep the finite continuous scalar mean assumption on deterministic profiles. The separation bound alone implies all centered moments uniformly on bounded time intervals, with a better short-time scale.

Indeed let $Z=D_t(0)$, let $Z'$ be an independent copy, and let $m_t$ be any median. For $u\ge1$ put $r=u t^\gamma$. For any $k>0$,
$$
 \begin{aligned}
 \mathbb P(|Z-m_t|>u t^{\gamma/2})
 &\le2\mathbb P(|Z-Z'|>u t^{\gamma/2})\\
 &\le C_{T,k}u^{-k}
  +2\mathbb P(|D_t(0)-D_t(2r)|>u t^{\gamma/2})\\
 &\le C_{T,k}u^{-k}+8e^{-u/32}.
 \end{aligned}
$$
The first inequality tests the independent copy on the opposite side of the median. The second uses the one-time split at $r$. In the third, each of the two Brownian increments in the difference has variance $4r$. No moment of $Z$ was used. Integrate first with $k>p$ and then center at the mean to get
$$
 \|D_t(0)-\mathbb E D_t(0)\|_p\le C_{p,T}t^{\gamma/2}.
$$
In particular the mean exists for every $t$. It is additive by the Markov property, shifts and repinning. Measurability or local boundedness makes it $ct$, giving the original moment assumptions. Under the weaker formulation it suffices to assume measurability of the one scalar function $t\mapsto\mathbb E D_t(0)$. Without such a regularity assumption an identity evolution plus a discontinuous additive deterministic function of time satisfies the spatial assumptions and need not have linear mean motion.

