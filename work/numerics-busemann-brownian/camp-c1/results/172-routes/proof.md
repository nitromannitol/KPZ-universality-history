# Connections with an exterior test over all intervals and two prescribed routes

Use the hypotheses of [171](../171-rewards/proof.md), including **(UM1)**. Use the same units and notation $A,W,x,e(\pi)=R_d(\pi)/A$, $d_x=\operatorname{diam}_x\pi$. A fresh region is a deterministic set of counted sites sampled with independent product weights, the remainder being the exterior. In the application the location of the region is fixed before this sampling. We allow an arbitrarily small fixed exterior error $\delta>0$.

## 1. The connection statement

In a time span of length at most $C_0 T$ take disjoint counted intervals of lengths $t\in[c_1T/N,c_2T/N]$ with $0<c_1<c_2$ fixed and $N$ a large fixed integer. Put $F=A_t,u=W_t$, $\rho=F/A$ for each interval. Use one or two tubes per interval, each of radius $g>0$ in $x$ around a center $z$ in $[-L_0,L_0]$. In a pair require center separation at least $4g$. In each tube use nonempty windows on the two cuts about $z,z'$ with $|z-z'|\le B_0 u/W$ and radii at most $\nu u/W$. All tubes are in the fresh region. Use $K$ for a full centered kernel in unscaled units.

**Lemma 1.** Fix $D_0\ge2$ and a loss $L\ge2$. For all sufficiently large $N$, off a set of exteriors of product probability at most $\delta$, the following can be imposed simultaneously on the listed intervals. The tests on the exterior do not depend on the prescriptions or the window tolerance. For each $0<\zeta\le1$ take $\nu>0$ sufficiently small and then $T$ sufficiently large.

1. Every piece in a single connection interval obeys
$$
           e(\pi)\le K_N-d_x(\pi)+N^{-3}|x_{\rm start}|.       \tag{CR1}
$$
The constant $K_N$ is fixed after $N$ and independent of $\nu,\zeta$, the exact lengths in the allowed range, the prescriptions and $T$. Between the two windows of a tube the full and restricted kernels agree. Any connection between opposite windows, or one between its own two windows but leaving the tube, has $e<-L$.
2. In each tube one may prescribe a target $|y|\le D_0 F$ and require $|K(i,j)-y|\le\zeta F$ on the entire window pair.
3. In place of that prescription in one tube of an interval, use any nonempty sublists of its windows with arbitrary fixed offsets. Let $V$ be their maximum with offsets using the restricted centered kernel and $m_*$ the sum of the two largest offsets, one on each cut. With $t^{-\lambda}\le r\le1$, require for arbitrary $|y|\le D_0 F$ that
$$
          |V-m_*-y|<rF/2,\qquad
             |K(i,j)-(V-m_*)|\le\zeta F
                        \quad\text{on the entire windows}.      \tag{CR2}
$$
The data here may be chosen using the first tube on this interval. They need be defined only on success of the prescribed **restricted** test there. Use a common deterministic lower bound on $r$ for the probability estimate in such a choice.

For each $0<\epsilon<1$ the lower probability on one interval is at least a fixed positive constant for the second assertion and at least $c_\epsilon r^{1+\epsilon}$ if the third is used. The probabilities multiply for prescriptions made in sequence using earlier intervals, with fixed lower bounds for the lengths in such uses. The exponent $\lambda>0$ can be fixed independently of the geometric data, $\delta,\zeta,\epsilon$. In the case of a **single** interval, for any $\gamma>0$ one may replace (CR1) by
$$
             e(\pi)\le 1-d_x(\pi)+\gamma|x_{\rm start}|       \tag{CR3}
$$
by taking $N$ sufficiently large. This choice of $N$ can use $\gamma$.

We distinguish the general upper constant in (CR1) from the cost of a prohibited crossing. A uniform upper constant independent of $N$ in (CR1) is unnecessary in the two-route argument below.

## 2. Tests on the tubes

Fix $a\in(1/3,1/2)$. Within a tube use a core of radius $g/3$. Use the lower bound of [170](../170-intervals/proof.md) in a full independent reference array at duration $t$, with the origin at the input center. Both windows lie in a fixed bounded region in its own units. Use target range $D_0$. We can impose the appropriate prescription in this array with the stated positive probability, by (IB1) and (SW4) of [167](../167-sideways/proof.md). For a fixed target use one pair, interval radius $\zeta/3$ and kernel tolerance $\zeta/3$ in these units. For the interval prescription use radius $r/2$ and tolerance $\zeta$. Decrease $\lambda$ to accommodate the fixed factor two. In both cases all these kernels are at least $-(D_0+2)F$ and for all pieces
$$
           e(\pi)\le C \rho^{1-2a}(1+|x_{\rm start}|)^a
                                    -c\rho^{-1}d_x(\pi).   \tag{CR4}
$$
Indeed (SW3) gives a first term $C\rho(1+|x_{\rm start}-z|/\rho^2)^a$, and the centers are bounded. Both constants are independent of the requested tolerance and $\epsilon$, and $\rho\to0$ uniformly as $N\to\infty$ by (G2).

A path with the required endpoints leaving the core has diameter at least $g/4$ for large $N$, so the lower bounds force all optimizers inside it. Use as actual tube tests the prescriptions and lower bounds computed with kernels **restricted to the core**, and the upper bound (CR4) for every piece inside the tube. These events use the actual tube alone. Together they have the stated lower probability under its product law, by discarding the outside weights of the reference sample. On these events even the unrestricted-within-tube kernels equal the core kernels on the windows by the same excursion bound. In particular every outcome satisfying both tube tests satisfies the prescription computed in the whole tube.

## 3. Upper tests outside the cores

The following estimates do not use any prescription. We prove them first for all ordinary pieces, then require them only on pieces with **all arrivals outside the cores**, so the resulting tests are decreasing events of the noncore weights only. Such a piece can start at an uncharged site in a core.

Fix a bounded range $|x|\le L_1$ containing all tubes, windows and their enlargements by two. For every desired small error $\eta>0$ there exists $K$ such that, with probability at least $1-\eta$, simultaneously over every interval and its pieces,
$$
                 e(\pi)\le K(1+|x_{\rm start}|)^a-4d_x(\pi).  \tag{CR5}
$$
Indeed use a fixed coarse duration $l=\lceil T/J\rceil$ for a large fixed $J$. Cover the time span by $O_{C_0}(J)$ intervals of length $2l$, spaced by $l$, extending by independent weights as needed. Each piece belongs to one such interval for all large $N$. Apply the proof of (HR3) of 171 at duration $2l$, using (PP2) of [145](../145-power-passage/proof.md) on all subpieces. The diameter coefficient is at least four on choosing $J$ large by (G2). Now take the prefactor sufficiently large for the finite cover. This gives (CR5) independently of $N$ for sufficiently large $N$.

After fixing $K$, take any fixed $L_2>0$. With arbitrarily small additional error at all sufficiently large $N$ we also have, simultaneously,
$$
       e(\pi)\le-L_2-2d_x(\pi)\quad
                     (|x_{\rm start}|\le L_1,\ d_x(\pi)\ge g/4). \tag{CR6}
$$
By (CR5) this already holds when $d_x\ge (L_2+K(1+L_1)^a)/2$. All remaining paths in the test lie in a fixed bounded enlargement of the window. There the maximum positive weight divided by $A$ is tight on the whole time span by (PP1). For lengths at most $c_2 T/N$ apply (SL2) of [165](../165-short-links/proof.md) at the original velocity with a subdivision parameter comparable to $N$ sufficiently small in proportion that all these lengths are covered. Use a fixed number of overlapping time intervals of length $T$ to cover the span and all such pieces. The resulting upper bound is a tight positive constant minus a diameter coefficient growing at least as a positive power of $N$. The error of (SL2) tends to zero on this fixed window. This proves (CR6) from $d_x\ge g/4$. This use concerns a common bound for all intervals and subpieces. We have not summed a separate tail estimate over $N$ connection intervals.

The corresponding assertions (CR5)–(CR6) for pieces inside each tube follow deterministically from (CR4) for large $N$, enlarging $K$ to at least one. Take $L_2>L+D_0+10+2K(1+L_1)^a$.

### Combining bounds

Impose the tube tests and the two noncore upper tests. For any path portion start in an outside part unless its first vertex is in a core. In the outside state go up to the site immediately before a core arrival. Then take a tube part from that site through the core visit and up to the last site before leaving the full tube, or to the end of the path. If starting inside a core use the tube part immediately. The pre-visit site belongs to the tube for large $T$ by the single step size. At an exit continue in the outside state from the last site inside the tube. The arriving exit site belongs to no core. Remove empty parts. This gives a partition with all noninitial starts in $|x|\le L_1$. Every part except possibly the first and last has diameter at least $g/2$, by the core and tube radii, separation and single-step bound.

Write $d_j$ for these diameters. Each internal part contributes at most $-L_2-2d_j$ by (CR6), and the first and last use (CR5) or (CR6). Since $\sum d_j\ge d_x$, the total is at most
$$
          K(1+|x_{\rm start}|)^a+K(1+L_1)^a-2d_x .
$$
This gives (CR1) for a finite $K_N$ since $a<1$. For a forbidden connection the first start is bounded by $L_1$ and the total diameter is at least $g/2$. If there are fewer than three parts, at least one has diameter at least $g/4$. With three or more parts every internal one has this property. The total is then at most $-L_2+2K(1+L_1)^a<-L-D_0-2$. Since $\rho\le1$, this also gives equality of full and tube kernels at the prescribed windows by the lower bounds in §2.

For a single interval, (HR3) at that duration before applying any prescription gives (CR4) with sufficiently large fixed prefactor with arbitrarily high probability. Require this version on noncore pieces, combining it with the inside version. Every internal part has diameter at least $g/2$ as before. For large $N$ all parts with bounded start and this diameter pay an arbitrarily large negative constant plus $-2d_j$. The two possible end parts together cost at most
$$
             C \rho^{1-2a}((1+|x_{\rm start}|)^a+(1+L_1)^a)
                                            -2\textstyle\sum_{\rm ends} d_j
$$
with an unused term omitted when there is only one part. This gives (CR3) and retains the forbidden connection bounds.

## 4. Integrating in a fresh region

Take the combined product failure probability of the noncore tests on the listed intervals below $\delta/2$ using §3. Require the exterior to give conditional probability at least $1/2$ of the combined event. The discarded exteriors have measure at most $\delta$. This implies the probability bound $1/2$ also for each individual interval before prescriptions. The individual tests depend only on the noncore weights of their own interval. With a fixed exterior the fresh weights on disjoint intervals are independent.

Here is the integration on one interval. For a specified tube first fix all other weights and integrate its fresh variables. The tests for the prescribed values in its core use only the core, and (CR4) is decreasing in the remaining tube variables for a fixed core. The extra noncore tests are decreasing in these remaining variables and do not use the core. Positive association of decreasing events in independent weights, then integration over the core, bounds the joint probability below by the product of the probability of the tube tests and that of the noncore tests with these other weights fixed. The tube factor has the lower bound of §2. Positive association applies also to countably many path inequalities by finite intersection and passage to the limit.

In the two-tube case do this for the second tube first, after fixing the first and all other weights. On success of both tests in the first tube, the first restricted prescription holds. Thus the possibly adaptive data for the second test are valid there. Remove its tube tests using the uniform lower factor. The remaining conditional probability of the noncore tests is decreasing in the noncore weights of the first tube and uses none of its core weights. The same argument applies to integration over the first tube. Finally integrate all other fresh weights, leaving the noncore probability at least $1/2$. This proves the claimed bounds. Independence across disjoint intervals allows successive choices in the stated order. This proves Lemma 1.

## 5. Two routes

Here is the consequence in the geometry of [92 §20](../92-full/tex/routes.tex) and [106 §4](../106-connections/proof.md). Fix $0<z_{\min}\le z_1\le z_2\le L_0$, $0<g<\min(z_{\min}/8,1/32)$, $B,R\ge2$ and a time length in $[b_1 T,b_2 T]$ for $0<b_1<b_2$. At the two centers
$$
           \pm z^{(j)},\qquad z^{(j)}=(1-j/N)z_1+(j/N)z_2
                           \qquad(0\le j\le N)
$$
place successive pairs of reward tubes of radius $\alpha_0$ and duration $\tau$ as in 171. Separate the pairs by $N$ connections of lengths differing by at most one. On each side use as connection tube the strip of radius $g$ about its input center. At both cuts use windows of radius $2\alpha_0$ about the corresponding centers, so they contain all the reward tube sites at the cuts, including rounding for large $T$. Use fresh weights on any deterministic region containing all the tubes. Let $V_\iota$ be the maximum in full units $A$ along the route on side $\iota\in\{\mathrm L,\mathrm R\}$, confined in every prescribed tube and including given input and output rewards bounded by $B$ on its outer end windows of reward tube sites. The latter rewards are dimensionless.

**Theorem 2.** Take a sufficiently large fixed $N$, then a sufficiently small fixed $\alpha_0\le1/(N+1)$, a sufficiently large fixed $F_0$ and finally $M$ sufficiently large in 171. In particular $\tau/T$ may be made less than any further fixed bound. Except on a set of exteriors of probability at most $\delta$, at all sufficiently large $T$ one may impose the following.

* On each reward interval the conclusions of 171 hold with constants $F_0,R$, $\gamma=N^{-3}$ and $\kappa=1/(N+1)$. For the sum $Q$ of the free maxima on the left, any sum choosing one side per interval differs from $Q$ by at most one.
* On the connections we have (CR1) with $K_N$ fixed independently of $\alpha_0,F_0,M$. Full and restricted kernels between corresponding sites agree and have absolute value at most $20B/N$ in full units. Opposite connections and same-side excursions leaving the tube have score strictly below $-200B$ in those units.
* For any interval of length $r$ inside $[-4B,4B]$, $T^{-\lambda_0}\le r\le1$, one can additionally require $V_{\rm L}-V_{\rm R}$ strictly inside the interval. For each $\epsilon\in(0,1)$ the lower probability of all the conditions is at least $c_\epsilon r^{1+\epsilon}$. Without the interval condition it is bounded below by a fixed positive constant.

Here $\lambda_0>0$ can be fixed independently of all the geometric and tolerance parameters and $\epsilon$. The geometry and exterior tests are independent of $\epsilon$, of the input and output rewards, and of the target interval. In particular one can choose
$$
                F_0>1000(B+1)(N+1)(1+K_N) .                 \tag{CR7}
$$

**Proof.** Require $(N+1)\tau\le b_1 T/4$ using (HR2) after choosing $N$ and $F_0$. Thus the connection lengths $t_j$ are between fixed multiples of $T/N$ and $u_j=W_{t_j}\ge c W N^{-1+\xi}$ by (G2). Their center displacements are at most $L_0/N\le u_j/W$ at large $N$. Apply Lemma 1 to the entire family with error $\delta/2$, $D_0=2$, $L=200B$, tolerance $\zeta=N^{-3}$. Take $N$ large for that lemma, $\alpha_0$ small enough for its windows by the lower bound on $u_j/W$ and $\alpha_0<g/8$. The prescribed upper constant $K_N$ now works uniformly over the lengths no matter how small $\tau/T$ becomes. Choose $F_0$ by (CR7). Apply 171 to each reward with exterior loss at most $\delta/(2N+2)$. All these tests have the required joint exterior probability by summation. The choices are consistent since the connection lemma is uniform over the full range of lengths and the tests are made for the eventual deterministic intervals.

At a passing exterior sample the reward intervals first and impose their tests with positive probability, by independence in time. Write $V_\iota^0$ for the route value using zero matrices on all connections. For $r\le N^{-3}$ with target midpoint $y_0$ put
$$
        b_*=y_0-(V_{\rm L}^0-V_{\rm R}^0).
$$
The zero-matrix value differs from the sum of free scores on its side by at most $2B$, and the two sums differ by at most one. Thus $|b_*|\le10B$. Prescribe $A b_*/N$ on the left and zero on the right on connections $1,\ldots,N-1$ and zero on the right on the last connection. These are valid targets, since $N A_{t_j}/A\ge c N^{(1+\xi)/2}$ at large $N$. Require the restricted tests before using a tube's data. Every such test controls the relevant matrix on its whole window with error at most $N^{-3}$ in full units.

On the last left connection use offsets obtained by optimizing the prefix and suffix of the confined route for each station at the two cuts, in unscaled units. Discard infeasible stations. The remaining lists are nonempty by the available rewards and prior connections. Now $m_*/A$ is the route value with this one matrix set to zero. On success of the last right restricted test, $V_{\rm R}$ is also known. Since each prescribed matrix is uniformly close to the indicated constant matrix,
$$
                 |y_0+V_{\rm R}-m_*/A-b_*/N|\le C N^{-2}.
$$
On the last left use (CR2) with center $A(y_0+V_{\rm R})-m_*$ and length $A r$. For $N$ large its center is in $[-2A_{t_N},2A_{t_N}]$, the relative length is at most one and it meets the lower threshold on decreasing $\lambda_0$. This is a valid use of the adaptive two-tube assertion with the right tube taken first. It gives the strict target and bounds every last left kernel in full units by
$$
               10B/N+C N^{-2}+C N^{-3}\le20B/N .
$$
All other prescribed matrices satisfy that bound directly. The free maxima comparison uses the per-reward mismatch and the assertion about switches follows from Lemma 1. The lower bound is at least $c_\epsilon r^{1+\epsilon}$ from the final prescribed interval and the fixed positive factors at every other step. If $r>N^{-3}$ take its middle subinterval of length $N^{-3}$ and reduce the constant. Fixing a single positive length also yields the lower bound without the target restriction. This proves Theorem 2. $\square$

In both uses of two routes in [109](../109-brackets/proof.md), the number of connections is fixed before requiring (CR7). The elementary exclusion of a missing reward uses $N K_N$ in the upper bound and then pays for it by $F_0$. Once every reward is used, each connection has the prescribed small upper bound or the separate large loss. Thus these deterministic score comparisons allow the dependence of $K_N$ on $N$ in (CR1). This statement concerns those comparisons only. Other inputs to 109, including the old and displaced histories, require separate verification.
