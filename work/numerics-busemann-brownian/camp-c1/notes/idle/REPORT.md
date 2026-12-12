# Integer idle times for the uniform law

Let $B$ be the Busemann cocycle in [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) with uniform weights on $[0,1]$, in direction $(t_*,1-t_*)$ of (M2). Use the notation $W_i,J_i,I_i,D_i,N_i,E_i,A_i$ of [06](../../results/06-idle/proof.md). The estimate sought is (I3) of that result, which remains open. Claims here are author statements pending review.

## Preliminary check of 06

Proved at the scope of the stated input 01. The derivative in (I6) is the negative indicator of positive idle time at zero followed by $l-1$ busy positions. In (I5), the dependence on $W_l$ stops at $J_l$ with derivative one. The probability of a tie is zero by conditioning on the uniform at the immediate successor. The integral against $W_l-1/2$ gives precisely half the integral of the derivative against $W_l(1-W_l)$. This verifies the sign and coefficients of the variance correction to $v_D$. The conditioning in Step 2 gives independence of a single $q_i$ from the entire pair $(A,E)$ for every fixed $i$. This is enough for (I8) and the conditional variance of the grid counts. The shifted uniforms $W'_j=E_{j-1}$ in (I7) give $J'_{i+1}=E_i+R_{i+1}$ and identify $T$ with the old idle times in law given $A$. The difference of the terminal service sums is $E_{-1}-E_{n-1}$, with covariance against $Y$ equal to $(b_0-b_n)/2$ by (I6). The second variance correction follows. For (I4), vanishing of the endpoint error in probability in the uniform metric follows by the fourth moment from 01. The converse uses tightness of the sum via joint tightness and continuity in each limit. The characteristic function division uses the independence of $A$ and $F$ along every subsequence. These arguments also cover the zero variance coefficient $s=0$.

## Integer recursion

Proved at author level. Set $q_i=\{J_i\}$, $L_i=\lfloor J_i\rfloor$ and $M_i=\lfloor A_i+q_i-q_{i+1}\rfloor$. Conditional on the entire row $A$, the $q_i$ are independent uniforms. Indeed, given $A$ and the $W_j$ for $j>i$, the quantity $J_i-W_i$ is fixed by (I5) and (I7), and $W_i$ remains uniform. Descending through a finite interval yields the assertion. For every $i$,
$$
 M_i\geq -1,\qquad L_i=(L_{i+1}-M_i)^+,\qquad N_i=(M_i-L_{i+1})^+\,.
 \tag{IL1}
$$
Indeed $I_i=A_i+J_i-J_{i+1}$ by (I5), and $L_i N_i=0$ by recovery since $W_i<1$ almost surely. The lower bound follows from $A_i\geq0$ and $q_i-q_{i+1}>-1$.

## Conditional rounding at one level

Proved at author level. With $u_i,T_i$ of [06, (I8)](../../results/06-idle/proof.md), set
$$
 h_{ab}=\mathbb E[W_b(1-W_b)\mathbf1_{\{D_a=\dots=D_{b-1}=0\}}\mid A]\qquad (a\leq b)\,.
$$
Then for all such pairs,
$$
 \mathbb E[\phi(\{\textstyle\sum_{a\leq i<b}T_i\})\mid A]=\tfrac16-h_{ab},\qquad
 \operatorname{Cov}(u_a,u_b\mid A)=\tfrac12 h_{ab}\,.
 \tag{IL2}
$$
Indeed the conditional law of $A$ is not changed in the shifted fresh service representation in 06, Step 3. Write $Y=\sum_{i=a}^{b-1}T_i$. Repeating (I9) conditionally on $A$ gives the left side of the first identity as the difference of the conditional block variances for $N$ and $D$. Since $E$ is independent of $A$, and the $E$ sums for the two representations differ by the endpoints $E_{a-1}-E_{b-1}$, the argument of 06, Step 4 gives this difference as $2\operatorname{Cov}(E_{a-1}-E_{b-1},Y\mid A)$. The first term is zero. The second term with its minus sign and factor two is $-2\sum_{i=a}^{b-1}\operatorname{Cov}(W_b,D_i\mid A)$ by the shift. Integrating in $W_b$ as in (I6) conditional on $A$ gives
$$
 -2\operatorname{Cov}(W_b,D_i\mid A)=h_{i+1,b}-h_{i,b}\,.
$$
Hence the sum is $1/6-h_{ab}$. Finally $\mathbb E[(u_a-u_b)^2\mid A]$ equals the same conditional rounding variance, and each of $u_a,u_b$ given $A$ is uniform.

## Integer recursion over several levels

Proved at author level. Label the rows from top to bottom, $j=0,\ldots,p$, for an integer $p\geq1$. Use prefixes starting at zero and put $H_i^j=\sum_{r=0}^{i-1} I^j_r$, $e_i^j=\sum_{r=0}^{i-1}\{I^j_r\}$ and $Z_i^j=H_i^j-e_i^j$ for $i\geq0$. On row $j\geq1$ put $\theta_j=\{J^j_0\}$ with $J^j_0$ the vertical increment to row $j-1$. Conditional on the top profile $H^0$, all horizontal fractional increments below it and all $\theta_j$ are independent uniforms. This follows by the argument of 06, Step 2 conditioning at each stage on the weights on every preceding row, since the fresh $W$ row is independent of all these weights. For $i\geq0$ set
$$
 V_i=\min_{i\leq k_p\leq \cdots\leq k_1}\left[
 Z_{k_1}^0+\sum_{j=1}^p \lfloor\theta_j+e^{j-1}_{k_j}-e^j_{k_j}\rfloor\right]\,.
 \tag{IL3}
$$
Then $Z_i^p=V_i-V_0$ almost surely. Indeed, at a single step the nondecreasing integer $Z_i^j$ satisfies
$$
 Z_i^j\leq \lfloor J^j_0+H^{j-1}_k-e^j_k\rfloor\qquad(k\geq i)
$$
by $J^j_k=J^j_0+H^{j-1}_k-H^j_k\geq0$. Equality holds at the first $k\geq i$ with $N_k^j>0$ by recovery, since then $J_k^j<1$. Such indices exist since the law of large numbers gives $Z_i^j/i\to\mu-1/2>0$, using the product shift for $I$ and the independence of its fractional parts. Thus $Z_i^j$ equals the minimum over $k\geq i$ of $Z_k^{j-1}+\lfloor\theta_j+e^{j-1}_k-e^j_k\rfloor$ up to a constant independent of $i$. Iteration proves (IL3) with attained minima.

Proved at author level. Given the top profile, all fractional increments below it and all rotations except $\theta_j$, for $0\leq a<b<c$ we have
$$
 -\tfrac14\leq \operatorname{Cov}_{\theta_j}(Z_b^p-Z_a^p,Z_c^p-Z_b^p)\leq0\,.
 \tag{IL4}
$$
Indeed each individual $V_i$ is an integer nondecreasing in $\theta_j$ with range at most one by (IL3). Therefore $V_i$ is the sum of a constant and $\mathbf1_{\{\theta_j\geq s_i\}}$ up to null sets, for $s_i\in[0,1]$. Increments of consecutive indicators are signed indicators of intervals. If their signs agree, the intervals are disjoint up to endpoints. If the signs disagree, one is contained in the other. This gives the sign in both cases. Cauchy–Schwarz gives the size bound.

The effect after integrating all rotations is not recovered by summing (IL4). In particular, conditional means still depend on the other rotations.

## Integer paths

Proved at author level in [labels.md](labels.md). The attainable optimal terminal columns in the integer recursion seen from one start have law (IP1). For every single varied interior label, the entire rounded horizontal increment vector on a finite window varies by the signed location of one unit, giving conditional negative association. The forward representation (IP3) and (IP4) couples different starts by changes in the uniform service at the switch of the preferred predecessor. Distinct adjacent service differences have zero product at each common site. The averaged estimate (I3) remains open.

## Coupling in direction

Proved at author level in [stabilization.md](stabilization.md). For deterministic directions with strict support, the integer ascent problem has an almost surely stable point-to-point difference on a random open angular interval around that direction. The lifted cocycle in (IS2) has the ordinary uniform Busemann law, and different directions can be coupled to have integer differences on every edge. The iid field of real weights can vary with direction. No rate is obtained for the size of the angular interval or its stabilization level.

## Rotation of a lower set

Proved at author level in [cuts.md](cuts.md). The projection of a Busemann height onto the part varying under uniform rotation of all labels in a lower set has variance $1/12$ for every boundary separating its endpoints. Projections for different separating cuts have nonnegative covariance (IC2), while consecutive height differences projected under one common cut have nonpositive covariance (IC3). A Fourier argument gives the antichain variance bound (IC4). Summability of the cut overlaps remains unproved.

## Two-cut response

Proved at author level in [harmonics.md](harmonics.md). Every mixed moment $\mathbb E\exp(2\pi\mathrm i(mT_{x,S}-nT_{x,D}))$ at nonzero integer $m,n$ is real and has the weak sign of $mn$. For nested horizontal boundaries, the nearer clock as a function of rotating the farther lower set is finite valued, with values encountered once each in increasing cyclic order unless constant. Formula (IH2) computes the overlap covariance from this function alone. See [the numerical log](log.md) at P3 for a periodic diagnostic. No summability bound follows yet.

## The variance visible to separating cuts

Proved at author level in [obstruction.md](obstruction.md). The closed span of the oscillatory parts of all separating rotations sees exactly the conditional slab variance, bounded above by $Cn/\log(2n)$ using [the row estimate (SG1)](../sign/REPORT.md) after reflection. For any $n$ separating cuts the sum of their pairwise clock overlaps is at least $c n\log(2n)$ for large $n$. In particular the summability route in the closing sections of [cuts.md](cuts.md) and [harmonics.md](harmonics.md) fails on the actual uniform model. Products of different clocks and rotations meeting the quadrant at the second endpoint remain outside this argument.

## Two directions with common labels

Proved at author level in [mixed.md](mixed.md). The mixed covariance estimates of [09](../../results/09-labels/proof.md) hold for distinct strictly supported directions in the common label coupling (IS2), for either the integer or real cocycles. A label change forces every maximizing path in the higher configuration through the changed vertex. Product interpolation then uses the actual real recovering paths. The integer discrepancy counts $V[-m,0),U[0,n)$ in (IM3) have covariance equal to $-C(m,n)$ up to a bounded term. An estimate of the centered covariance of these counts is missing.

## Simultaneous reset of two integer queues

Proved at author level in [reset.md](reset.md). The right integer count projected off its own fresh phase has nonpositive conditional covariance with the vertical discrepancy at every site to its left given the upper rows. The positive part of the conditional covariance in (IR2) decays in expectation at a stretched exponential rate in the left block length. The conditional correction (IR3) for the unprojected counts is nonnegative for a single vertical discrepancy and telescopes when summed. The covariance of the conditional means remains uncontrolled.

## A sharper all-length variance bound

Proved at author level in [period.md](period.md). In the setting of [12](../../results/12-period/proof.md), $v(N)\geq cN^{9/19}(\log(2N))^{-1/19}$ for every length. The new observation is (IPM3). If all starts in a long interval coalesce, one can find a start congruent to the characteristic start for the common terminal, but far from it. Curvature and the simultaneous period comparison force an atypically high period discrepancy. This improves the median comparison at its upper end. The adjacent-block estimate remains open.

## Pinned replicas

Proved at author level in [replicas.md](replicas.md). Pinning two copies at the middle endpoint has unit Jacobian if the terminal height becomes a free coordinate in each copy. A local sign constraint is a forced equality or opposition, or the factor (IRP4). This gives a nonnegative mixture over planar graphs with signed constraints. The limiting signed correlation formula (IRP2) permits connections through arbitrarily distant vertices. Its required upper bound remains open.

## Boundary spin moments

Proved at author level in [boundary.md](boundary.md). For the conditional signs on a retained planar region, the Pfaffian rule (IB3) follows by a two-subgraph expansion. It yields the nonnegative coefficients (IB1), with sum at most one, for the signed indicator that every sign on a set is the same. Applying this indicator to each threshold of the left maximum gives (IB2). The correction for a forced opposition on the children of the pin is (IB4). An upper bound on the weighted signed sum in (IB2) remains open.

## Forced signs under conditioning

Proved at author level in [forced.md](forced.md). The exact stationary support of two rows contains prescriptions making either sign of the endpoint product deterministic given the unordered pairs, with arbitrarily large magnitude. This persists on the event of forced opposition between the pin children. It rules out a deterministic conditional upper bound at this level of information. The averaged upper bound remains open.

## A shared strip and two contacts

Proved at author level [shared.md](shared.md), [contacts.md](contacts.md). Sharing all columns before column $K$ in both replicas changes the signed expectation by twice a variance $p_K$ up to a rapidly decreasing error for $K\leq c_0m$. The variance grows faster than $\log(2K)$ and is at most $C K/\log(2K)$. In each field the right boundary now touches a common random ceiling at exactly one site. Two different contacts force opposite signs. The relevant left maxima come from sites above both contacts with an error decreasing faster than every inverse power when $1\leq K<n\leq m$ and $K\leq c_0m$. At such sites the boundary spin formula is (ICT3) or (ICT4), according to whether the contacts are different or the same. Their averaged estimate remains open.

## Finite prediction in time slots

Proved at author level [count.md](count.md) using [the customer-gap obstruction](../queue_law/horizontal.md). For Bernoulli-geometric service and a stationary ergodic fixed point of the stable queue, finite Hankel rank of the time-slot counts implies the rule $X_{b+1}=X_bS$ for $b\geq1$. This gives finite Hankel rank in customer order and forces service to be geometric. The proof compares two consecutive departures, keeping the two-slot total fixed. Errors from near-empty queues have strictly better exponential moments at every fixed later slot than the unconditioned count law. No joint matrix representation of counts and unfinished customers is required. This excludes one route to an exact law and does not decide a Brownian limit.

## Terminal sites selected by the phase clock

Proved at author level [clock-basins.md](clock-basins.md). At an antidiagonal cut the clock of each start equals the smallest terminal weight accessible by steps of increment less than one. The terminal index map is invariant under the rotation of the lower set. Conditioning the target weight to approach one turns the preimage of the target into those sites from which every such exit is at the target. The coupling (IBS4) then makes the colored heights monotone, with derivatives along marked paths. This gives (IBS1) using the counting argument of [11](../../results/11-basins/proof.md) and yields (IBS2), a summable bound for the negative projected covariances of any fixed adjacent horizontal blocks over all antidiagonal cuts after the endpoints. The projections overlap. The full covariance estimate remains open.

## A clock identity at one start

Proved at author level [clock-laws.md](clock-laws.md). Below an antidiagonal cut the joint law of height, clock and selected index at one start coincides with the joint law of height, recovered weight at the start and index of the true maximizing terminal. This equality holds conditionally on weights strictly above the cut. At each threshold the clock indicators are associated, and (ITL3) expresses each negative projected covariance through marks at the three starts. One layer below the cut (ITL5) represents the heights with their clocks subtracted and the selected indices by independent pairs of uniforms. The same calculation shows why a product form of the single-start identity fails.

## A pair of starts and independent angular updates

Proved at author level [clock-pairs.md](clock-pairs.md). On the event that a given terminal cut lies between two real exits, subtract the first site's recovered weight from the height difference. Its subprobability law is exactly that of the lower value of the rotated height difference on the corresponding event for the clock exits. This includes one ordinary idle time on a horizontal edge. In (ITP5)–(ITP7), the successive angular differences have conditionally independent updates given the history of the reduced heights and selected indices. Their laws change by truncation and circular convolution. A local variance bounded away from zero is insufficient to estimate the full covariance.

## Competing terminal sites

[Theorem 22 and Corollary 23](competitors.md) give an author proof of the bound $\|N(u)\|_k\leq(2k)^C\log(3T+3)^{C(1+u)}$ for the number of terminals within $u$ of a maximum at level $T$ with arbitrary terminal rewards independent of the lower weights. For the integer model, $\mathcal K_T$ counts all admissible exits at this cut and obeys the same bound with $u=1$, conditionally on the field on and above the cut. The proof uses a forward and an inverse change of variables on disjoint cones. The first determines all target locations up to the cone radii. The inverse gives the original count at threshold $2u+3$. The estimate does not bound the diameter of the terminal set.

## Uniform counts and separated near choices at the selected direction

Under the derivative Hölder conclusion of [20](../../results/20-profile/proof.md), [Theorem 24](uniform.md) gives the unconditional bound $\|N_T(u)\|_k\le C(1+k+u)^C$ for the stationary number of near winners at every level and $\|\#\mathcal K_T\|_k\le C(1+k)^C$ for the admissible terminals. At a good terminal, small local Jensen deficits on dyadic scales force changes of the derivatives of the shape to be small and hence keep the incoming segment within sublinear width. Deleting the slab containing a bad event gives a count with larger tolerance which is independent of that event. The localized change of variables then gives a closed recursion. [Theorem 25](diameter.md) proves a power tail on the diameter of both sets at fixed slack by a test on narrow strips before the cut.

[Theorem 26](synchronization.md) uses the same localized strips with the ordered update of Theorem 18. Among earlier sites reached by paths of integer loss at most one, the probability of two different selected terminals at a later cut is at most $C(1+T-s)^{-\theta}$ for some $\theta>0$, uniformly in the earlier level $s$. The analogous bound holds for real near winners at $s$ followed by optimizing paths, and the covariance of two clocks at zero has this same bound. The exponent is too small to give linear variance of the sum of clocks. These are author arguments with checks pending, including inputs from 19 and 20. They leave (B4) open.


## Extrapolation and Gaussian quantiles

For uniform products, [Theorem 27](extrapolation.md) gives an elementary upper-tail estimate for convex functions with bounded individual coordinate slopes. It uses entropy and a coupling of two conditional quantile maps with their extrapolation. [Theorem 28](gaussian-quantile.md) shows that every limiting joint law of convex functions whose individual coordinate Lipschitz constants tend to zero has $\Phi^{-1}$ of its CDF concave, where $\Phi$ is the standard normal CDF. The proof uses Gaussian averaging with a bounded-below modification of the negative logarithmic derivative of the density. In particular, every nonconstant limiting law of a normalized ordinary maximum has unbounded upper support. A scalar law and its reflection can both occur only for a Gaussian law or a constant. These are author arguments pending checks. A signed difference of passage maxima has no immediate convex representation.


## Short slabs and conditional predictions at one mean

[Theorem 29](tails.md) and [Theorem 30](intrinsic.md) improve the stationary tails. At a single mean the intrinsic threshold $C Q\Lambda_a(\lceil n/Q\rceil)$ costs at most $C e^{-c Q}$ in (IST6), using a group of $Q$ short slabs for the first comparison and the smaller width $w/K$ to absorb neighboring changes of label. This gives exponential moments for unit increments unconditionally. Under an upper first moment bound $C n^\alpha$ at one mean, (IST7) gives Gaussian tails up to linear deviations for $\alpha=1/2$ and exponent $1/(1-\alpha)$ in general.

[Theorem 32](copies.md) obtains (DO2)–(DO3) at one mean under just (WC1), with stretched exponential tails. Use $k$ independent upper fields on a common slab. A chain and antichain argument bounds the total number of distinct midpoint entrances over all starts in a width and all copies by powers of $\log(2k)$ in each fixed moment. For each pair of entrance columns, the drop of their ordinary score difference clipped at twice the middle profile bound pays for the range of the unit increments when the pair attains the range. The drops telescope. The resulting range estimate implies the conditional observation bound by testing maxima over independent upper profiles. All are author arguments pending checks. The conditional estimate uses the upper half-plane of weights and does not give (J1).


## Near winners at late levels

[Theorem 33](along.md) gives estimates at every prescribed time $s$, uniform in $s$, over all vertices reached by paths of real deficit $\le u$. The cost and width bounds for subsequent near segments have the ordinary scales $A_m$ and $w_m$ times logarithms and require no stationary moment hypothesis. The higher end of a violating pair is propagated by its recovering path, so remains a near winner. Deleting the local tests then costs a polynomial in their own lengths by Theorem 24.

[Theorem 34](late.md) under the single selected-mean hypothesis (WC1) bounds by $C_N\{u(\log(2d))^C/A_d+d^{-N}\}$ the probability that some path of real deficit $\le u$ avoids the true maximizing path throughout the last $d$ levels. The same bound holds for the diameter exceeding $w_d$ for near winners on any cut. One can condition on the reference ray and leave unexposed a middle slab at the last separation scale. Cutting off competitors by exterior contribution permits the disjoint comparison of [Lemma 39](../moments/disjoint.md) at this random location. These are author arguments pending checks. The diameter bound extends to integer near winners. A general transfer of the disjoint-path estimate to integer near winners is open.


## Coupled marked and unmarked paths

[Theorem 35](transport.md) proves (INS1)–(INS2) with the bound $C_L(\log(2d))^C/A_d$ at time gap $d$, under (WC1) at $t_*$, pending checks. Subtract the mark indicator from the heights in (IBS4) to obtain a second genuine maximizing field with the tested terminal weight at zero. Every marked site reaches that terminal by admissible steps also in this second field. Its unmarked paths collect weights $V=1-U$. As $V$ decreases the unmarked graph shrinks. [Lemma 36](transport.md) moves uniforms $V$ toward a decreasing event of probability $p$ by coordinatewise decreasing triangular transport. Interpolation by $\theta$ costs a density factor at most $p^{-\theta}$. Thus a middle slab can be transported toward the (WC3) low-score event and the cost of gaining the marked event is relative to its original probability. The comparison includes arbitrary unmarked paths surviving the move. The bound is not summable.


## Disjoint paths in the independent phase field

[Theorem 37](admissible.md) proves $p_T^\circ\asymp1/w_T$ with (WC1) at the one selected mean, pending checks. The number of different accessible terminal sets across a width of starts has a stretched exponential tail at a horizontal or antidiagonal cut. For phase scores the event of a high path is nonmonotone, so I used [Reimer's disjoint occurrence theorem](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/proof-of-the-van-den-bergkesten-conjecture/8732DD27B55177AA737CC41A423186F2) after finite digit approximation. Aligning the prescribed terminal residues with their independent phases compares free ordinary and phase maxima within one simultaneously for all starts. These conclusions concern fixed starts and may not be applied at a site selected by an earlier near path.

