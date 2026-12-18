# Identifying the limit of a lattice field

Write $[i,l]=(i,l-i)$ for station $i$ on time layer $l$. Write $L_{l,k}(i,j)$ for the maximum sum over paths with station increments zero or one, counting arrival weights on layers $l+1,\ldots,k$. Suppose the vertex weights are independent with the same law. Let $f$ be the limiting mean per step at station velocity $v$ and set
$$
 d=f'(v),\qquad b(d)=f(v)-vd,\qquad
 \lambda=-f''(v),\qquad
 \alpha=(D^2/(2\lambda))^{1/3},\quad
 \beta=(2D/\lambda^2)^{1/3}.
$$
Here $0<v<1$ and $\lambda,D>0$. Scale layer $l$ to time $l/N$ and station $i$ there to $(i-vl)/(\beta N^{2/3})$. On feasible lattice pairs of positive duration set
$$
 M_N=\frac{L_{l,k}(i,j)-d(j-i)-b(d)(k-l)}{\alpha N^{1/3}} .
$$
Use zero on the remaining grid points and multilinear interpolation in the four original indices. The domain of convergence is all $s<t$, with local uniform convergence in all four coordinates.

**Theorem, conditional on three lattice estimates.** Assume the following.

1. These fields are tight. The law of each subsequential limit is invariant under simultaneous space-time reversal with endpoints interchanged.
2. For each fixed pair of rescaled endpoints with $s<t$, take the nearest lattice endpoints and put $m=k-l$, $w=(j-i)/m$. The centered value $m^{-1/3}(L_{l,k}(i,j)-mf(w))$ has exponential tails at fixed thresholds in the limit, uniformly in the chosen endpoints. More precisely for $a\geq1$ the limiting upper probability of absolute value above $a$ is at most $Ce^{-ca}$ with fixed $c,C>0$. The function $f$ has the stated second derivative at $v$.
3. At every fixed duration there are input profiles pinned by subtracting their height at zero and independent of that slab. In rescaled coordinates these inputs and the corresponding outputs pinned in the same way both converge marginally on compact sets to a two-sided Brownian motion of variance rate two. The output is the maximum of input plus the normalized arrival kernel over feasible starts.

Then $M_N$ converges to the directed landscape in the following convention. For independent standard two-sided Brownian rows let $L_m^{\rm Br}(u,v)$ be the maximum sum of their increments on a subdivision of $[u,v]$ into $m$ consecutive intervals, allowing zero lengths. The Airy sheet $S$ is the limit in law on compact spatial sets of
$$
 S_m(x,y)=m^{-1/3}\{L_m^{\rm Br}(2m^{2/3}x,m+2m^{2/3}y)-2m-2m^{2/3}(y-x)\}.
$$
The directed landscape is a continuous random field. Over an interval of length $h$ its kernel has the law of $h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$. The kernels are independent over disjoint open time intervals and almost surely compose by maximization simultaneously at all cuts. These properties determine the law. The limits defining the sheet and the [GUE edge law](04-gue.md) both exist as part of the conclusion. The latter is the one-point law at unit duration and zero spatial displacement.

The proof below uses the [single-input comparison](04-transition.md), the [comparison for a family of inputs](04-pair.md) and the [Brownian construction](04-brownian.md). These are proved separately. All the arguments after the three lattice hypotheses are given here. For the identity of this sheet with the alternative construction by Airy lines see [Dauvergne, Ortmann and Virág, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7).

## 1. The limiting kernels

**Single pairs, proved.** Let $P$ be a subsequential limit, in time-first order. Space-time translation invariance follows by approximating translations by lattice translations. Independent kernels over consecutive intervals follow by using the same rounded boundary for adjacent intervals. Superadditivity at an intermediate site passes on a countable dense set and then everywhere by continuity. For $x,y\in\mathbb R$, $s<t$ and $a\geq1$, we have
$$
 \mathbb P\left(\left|P(s,x;t,y)+(y-x)^2/(t-s)\right|>
       a(t-s)^{1/3}\right)\leq Ce^{-ca}.
 \tag{CL1}
$$
Indeed the deterministic term $m(f(w)-f(v)-d(w-v))/(\alpha N^{1/3})$ tends to $-(y-x)^2/(t-s)$ by the quadratic expansion and $\lambda\beta^2=2\alpha$. Tightness and convergence to a continuous field justify all rounding and interpolation here and below.

**Bounds on rectangles, proved.** Normalize times by an arbitrary fixed duration $t$, space by $t^{2/3}$ and scores by $t^{1/3}$. The inequality (CL1) retains its form. In these units the supremum of the absolute parabolically corrected kernel on each product of two unit spatial intervals at times zero and one has an exponential tail with uniform constants. The two vertical scores from $(-1,z)$ to $(u,z)$ and from $(u,z)$ to $(2,z)$ have a common lower bound with exponential negative tail, uniformly in $0\leq u\leq1$ for every fixed $z$.

For the first assertion translate and shear the two intervals onto $[0,1]$. Evaluating at positions shifted by velocity $b$ and adding $2b(y-x)+b^2(t-s)$ preserves (CL1) and superadditivity. For bounded endpoint boxes with time gap at least one a simultaneous lower bound follows by dyadic approximation. At mesh $a_j=2^{-j-4}$ round starting times up and ending times down, move one more mesh inward and round positions down. Between levels the gaps in time are between $a_j/2$ and $a_j$ and the spatial moves are at most $a_j$. By (CL1), among the $O(4^j)$ possible links at each end, all scores exceed $-C[a_j+(a+j)a_j^{1/3}]$ except on a set of probability $Ce^{-ca}$ over all levels. Include the finitely many initial pairs at threshold $-Ca$. Sum and use continuity. This proves the lower and vertical assertions. For the upper bound on a unit square subtract the two exterior lower bounds from $P(-1,0;2,0)$ by superadditivity. The remaining parabolic correction is bounded.

**Exit estimate, proved.** For endpoints $(0,x),(1,0)$ with $|x|\leq r/2$ suppose a maximizing path exits the strip $[-r,r]$ in normalized coordinates. Cutting it at the first crossing and attaching exterior paths implies the limiting inequality at some $u\in[0,1]$ and $z=\pm r$
$$
 P(0,x;1,0)+P(-1,z;u,z)+P(u,z;2,z)
 \leq P(0,x;2,z)+P(-1,z;1,0).
 \tag{CL2}
$$
~~~
time         -1             0            u             1             2
z             o--------------------------o---------------------------o
                                        / \
x                            o---------/   \
0                                           -----------o
~~~
The extensions in (CL2) join the crossing to the two exterior times. All five durations are at least one.

More precisely apply the inequality at the first crossing vertex in the lattice, with $O(N^{-2/3})$ spatial rounding at the exterior sites. The event that such an inequality holds at some vertex contains the exit event. Along a locally uniform coupling any subsequence on which it holds has a further convergent subsequence of crossing positions, starting positions and times, giving (CL2). With probability at least $1-C(1+r)e^{-ca}$ the left side is at least $-r^2/4-3a$ and the right side at most $-r^2/2+2a$, by the rectangle bounds and a cover of starts by unit intervals. Take $a=r^2/40$ to get limiting upper probability $Ce^{-cr^2}$ for the exit. Increase $C$ for bounded $r$.

**All cuts, proved.** Fix rational endpoints in space and three rational times. Compact maxima at the middle time converge in law together with the full score by continuity and vanishing mesh. By the exit estimate, after translating and rescaling, their difference is zero in the limit with probability tending to one as the compact radius tends to infinity. Use monotonicity in the radius and superadditivity. For simultaneous cuts fix an integer $R\geq1$, bound all times and endpoint positions by $R$, and take $z\in[j,j+1]$. Put $a=-R-1$, $b=R+1$. For the first piece we have
$$
 P(s,x;u,z)\leq P(a,0;b,j)-P(a,0;s,x)-P(u,z;b,j).
$$
The second piece has the corresponding bound using $P(a,j;b,0)$. The lower rectangle estimates and (CL1) summed over integer $j$ bound each right side by $-j^2/(b-a)+C_R\log(2+|j|)$ with almost surely finite $C_R$. Thus the maximum over cuts is continuous on every compact subset of $s<u<t$ by uniform confinement. Equality on the countable set extends to all cuts.

## 2. The stationary input and independence across a spatial cut

**Second terminal, proved.** In the lattice let $Y_N$ be the unpinned output at the prescribed duration $t$ and $K_N$ its kernel. If an optimizer for terminal $y$ starts at $i\geq R$ in scaled coordinates, then
$$
 Y_N(y+1)-Y_N(y)\geq K_N(i,y+1)-K_N(i,y)
 \geq K_N(R,y+1)-K_N(R,y).
 \tag{CL3}
$$
Use consistent rounding. For large $N$ the two pairs from $R$ are feasible. The paths from $R$ to $y+1$ and $i$ to $y$ intersect. Swapping tails proves the second inequality and the remaining feasibility. The left side is tight by hypothesis. At fixed $R$ the right side converges to $(2(R-y)-1)/t+O_{\mathbb P}(1)$ as $R$ increases, by (CL1). Thus the iterated upper limit of the probability vanishes. Use $-R,y-1$ for the other side. On every finite set of terminals we can now restrict starts to a compact set, pass to the limit using independent inputs and let the compact set increase. The limiting maximum is attained by logarithmic growth of the corrected scores from the rectangle estimate. Repinning proves the stationary Brownian assertion for $P$.

**Separation, proved.** Use either $P$ or a rational-time Brownian limit $Q$ from (BL1). At duration one in normalized units let $B$ be the independent Brownian input and $\Delta=K_1B-B$, $K=P,Q$. At the cut zero consider the increments of $B$ internal to each closed half-line and the values of $\Delta$ at distance at least $r$ on that side. The total variation distance of the joint law from the product is at most $Ce^{-cr^2}$.

For any finite list of left terminals $y\leq-r$ restrict the starts to $x\leq-r/2$. The probability that this changes some answer is at most $Ce^{-cr^2}$, by the Brownian exit estimate in the next section summed over unit terminal intervals. Truncate also to a large compact, incurring vanishing additional error for this list. Use the reflected truncation on the right. In the approximations refresh independently the opposite side of the medium for each half-line. At the dividing line assign each lattice vertex to just one side. For Brownian rows use independent increments on disjoint horizontal intervals. The two new sets of restricted answers, after subtracting input heights at their terminals, are independent and have the original restricted marginal laws.

In each original or refreshed left experiment all maximizing paths with both endpoints left of $-r/2$ are bounded on the right by the rightmost maximizing path from $-r/2$ to $-r/2$. Indeed the coordinatewise maximum and minimum of two paths preserve the sum of scores. For Brownian paths use the two envelopes of the ordered lists of subdivision points, whose total score is unchanged by sorting at each row boundary. Thus, apart from vanishing mesh errors, a single fixed diagonal pair suffices to test for crossing zero. Its probability is bounded by $Ce^{-cr^2}$ by (CL2) or by the exterior connections proved for (BL1). Use consistent inward rounding of the truncation or a slightly smaller radius for the containing paths. Do the same on the right. Agreement of the truncated answers holds for both sides except for these four exit events. Pass to the limit in bounded continuous tests on finite lists, then let the compact truncation increase. Bounded continuous tests give the total variation bound by regularity of finite-dimensional laws. It extends to whole records by countable dense evaluations and continuity. Translation proves the assertion at every cut.

# From a stationary Brownian motion to the law of one evolution

Let $K$ stand for each of two continuous random kernels $P,Q$ on the set $s<t$. It suffices throughout to take rational time cuts, in which case continuity means continuity in the two spatial arguments. All durations and translations in time can likewise be taken rational. Write $K_t(x,y)=K(0,x;t,y)$, let $K_tf(y)=\sup_x(f(x)+K_t(x,y))$, and denote interchange of $x,y$ by $\top$. At time zero use the identity map. Let $B$ be an independent two-sided Brownian motion of variance rate two pinned at zero. A **finite input** takes prescribed real values on a nonempty finite set and equals $-\infty$ elsewhere. At repeated sites take the largest value.

**Theorem, proved under the following hypotheses.** Suppose that each kernel satisfies the following conditions.

1. Its law is invariant under time and space translations. On consecutive time intervals it has independent kernels and composes by taking the maximum over the common spatial coordinate. For each $t>0$ the transpose has the law of the spatial reflection.
2. In units $t,t^{2/3},t^{1/3}$ of time, space and height, on every product of unit spatial intervals the supremum of the absolute parabolically corrected kernel $|K_1(x,y)+(x-y)^2|$ has tail at most $Ce^{-ca}$ at $a\ge1$, with constants independent of $t>0$ and the intervals. Here and below $K_1$ in normalized units denotes the rescaled slab, with no assumption of scale invariance.
3. For every $t>0$, $K_tB-(K_tB)(0)$ has the law of $B$.
4. In the same normalized units let $\Delta=K_1B-B$. At each deterministic cut $b$ take the increments of $B$ internal to each closed half-line and the changes $\Delta$ on that side at distance at least $r\ge1$ from $b$. The joint law of the two records differs from the product of its marginals in total variation by at most $Ce^{-cr^2}$.

Then for every $T>0$,
$$
 (B,P_TB)\ \overset{\rm law}=\ (B,Q_TB),\qquad
 P_T f\ \overset{\rm law}=\ Q_T f .
 \tag{RC1}
$$
The first equality concerns the two paths including their absolute heights. The second holds for each finite input $f$ and for each continuous $f$ of at most linear growth, one at a time.

The input is a stationary Brownian motion. We compare how far it can be shifted vertically between two independent profiles, updating one of them for a short time. At a given location one only has to observe the Brownian input or its image, unless both constraints nearly bind. The relevant probability is controlled by three ordered Brownian motions.

## Compact localization

**Change and localization, proved under conditions 1 and 2.** On every prescribed normalized unit interval of terminals and for an input $B+\phi$ with $\phi$ deterministic and $b$-Lipschitz in normalized units, the absolute change has supremum tail $C_b e^{-c_b a}$ at $a\ge1$. The probability of some maximizing start at distance greater than $r\ge1$ from its terminal is at most $C_b e^{-c_b r^2}$. Indeed, in the start interval translated by the integer $j$ from the terminal interval, the penalty is at least $(|j|-1)_+^2$. Use condition 2 for that interval and the diagonal trial, and reflection for Brownian oscillation on their common span. Thresholds a small multiple of $a+j^2$ cost $C_b e^{-c_b(a+j^2)}$, since $(a+j^2)^2/(1+|j|)\ge c(a+j^2)$. Sum over $j$, using the diagonal trial at a small multiple of $r^2$ and $|j|\ge r-1$ for the exit bound. Enlarge constants for bounded thresholds. The same box bound summed over integer pairs gives a logarithmic envelope for the parabolic errors at each fixed duration, hence compact confinement for locally bounded sets of terminals with inputs bounded above by a common linear envelope and bounded below at one fixed site.

## Current and boundary increments

**Drift, proved under conditions 1 to 3.** Write $B_m(x)=B(x)+mx$ for real $m$. For every $t>0$,
$$
 K_t B_m-(K_t B_m)(0)\ \overset{\rm law}=\ B_m,\qquad
 \mathbb E (K_t B_m)(0)=tm^2/4 .
 \tag{RC3}
$$
Fix $l>0$, put $Y=K_t B$ and $D(f)=\exp(m(f(nl)-f(0))/2-m^2nl/4)$. Both $D(B),D(Y)$ have mean one. Under $D(B)$ the expectation of $|\log(D(B)/D(Y))|$ is bounded by $C_{m,t}$ by the change estimates at $0,nl$, since the tilt adds drift $m$ on $[0,nl]$. Under $D(Y)$ the $n$ output blocks of increments of length $l$ are independent Brownian blocks of drift $m$. For a bounded test, the event that the empirical mean deviates by more than $\epsilon>0$ from this expectation has probability $p_n\to0$. Under $D(B)$ its probability is at most $e^a p_n+C_{m,t}/a$ for every $a>0$. Send $n$, then $a$, to infinity. Boundedness transfers convergence of means. Extending the input drift to the line changes this average by $o(1)$ in expectation by summing the exit bounds for both inputs by distance to the ends. Spatial stationarity identifies every full-drift block with the same law. Varying $l$ proves the increment assertion.

The mean is additive in time by composition, repinning and independence of the next slab. Completing the square in the starting variable and subtracting $B(mt/2)$ gives an error of expected absolute value $O(t^{1/3})$ from $tm^2/4$. Indeed condition 2 is uniform after translating only the start box for the corrected score, so the zero-drift sum of the compact localization estimate applies. Divide the estimate at time $nt$ by $n$. No distributional shear symmetry is used.

**Observed intervals, proved under conditions 1 to 4.** Put $g=h^{3/5}$, $l=h^{19/30}$ and write $O(h^\infty)$ for $O_A(h^A)$ for every $A>0$ as $h\downarrow0$. Condition 4 separates records across a deterministic cut with clearance $l$ to this accuracy since $l/h^{2/3}=h^{-1/30}$. For $R=P,Q,Q^\top$, let $Y=R_hB$. On a deterministic interval $[p,q]$, possibly a singleton, put
$$
 U_a=Y(p)-B(p-a),\quad Z=(Y(x)-Y(p))_{p\le x\le q},\quad V_a=B(q+a)-Y(q).
$$
The triple at $a=g$ is within $O(h^\infty)$ in total variation of the product of its marginals. For every pair $R,R'$ the laws of $U_g^R$ and $-V_g^{R'}$ agree to that accuracy.

For a measurable test $|\phi|\le1$ write
$$
 F_\phi(u,v)=\mathbb E\left[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}\right],\quad
 L(u)=F_1(u,0),\quad N(v)=F_1(0,v).
$$
Use formal Taylor series, with $\simeq$ meaning that each fixed coefficient differs by $O(h^\infty)$ uniformly in the interval and test. We have
$$
 F_\phi(u,v)N(u)L(v)\simeq\mathbb E\phi(Z).
 \tag{RC4}
$$
Indeed add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the two outer increments. The sums are independent exterior Brownian increments of variance $4l$, independent of $Z$. By cutting at $p-l,q+l$ the additions have laws $V_l,U_l$ independently of each other and of the triple to the required accuracy. Cauchy–Schwarz on a coupling gives the coefficient errors since $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$ for every fixed $k\ge1$ by compact localization.

At $p=q$, the sum $U_l+V_l=B(p+l)-B(p-l)$ gives cancellation and $F_1(z,z)=1$, hence $LN\simeq1$. Differentiate (RC4) in $u$ and then set $u=v=z$. Gaussian centering gives
$$
 L'/L\simeq-N'/N\simeq\partial_u F_1(z,z)
 =\mathbb E\left[(Y(p)-B(p))e^{z(B(p+l)-B(p-l))-2lz^2}\right]\simeq hz^2 .
$$
For real $|z|\le1$ the exponential adds drift $2z$ on $[p-l,p+l]$. Extend to the line using compact localization for both inputs and then (RC3). Every fixed derivative of the expectation is uniformly bounded on this real interval by Gaussian moments and Cauchy–Schwarz. Order-$j$ forward differences at zero with step $h^A$ have error $O_j(h^A)$ after division by $h^{Aj}$, giving the coefficient assertion for arbitrary $A$.

Thus $L(z)\simeq N(-z)\simeq\exp(hz^3/3)$, and (RC4) gives $F_\phi(u,v)\simeq L(u)N(v)\mathbb E\phi(Z)$ at scale $l$. The same cuts at $p-l,q+l$ separate the triple at $l$ from the two exterior Brownian increments to accuracy $O(h^\infty)$ in total variation. Increasing $l$ to $g$ therefore convolves both outside coordinates with independent centered normals of variance $2(g-l)$ up to the stated error, also for the marginals. A unit bounded test after convolution has order-$k$ derivatives in those coordinates bounded by $C_k g^{-k/2}$. Its Taylor polynomial at zero through degree $k-1$ matches in expectation by the moment identities, and each expected remainder is $O_k((l/g)^{k/2})$. Arbitrarily large $k$ gives the two total variation assertions.

**Switching, proved.** Compare the pairs
$$
 (+)\quad(X,Y)=(B,S_hB),\qquad
 (-)\quad(X,Y)=(-Q_h^\top(-B),B),\qquad S=P,Q.
$$
Partition a deterministic interval into polynomially many consecutive closed cells of length $2g$. Start with $X$. Observe one path on a whole cell, then either continue on the next cell or skip one cell and switch. Decisions may use all past observations. Subtract the first observed height from both paths throughout. The two record laws agree to $O(h^\infty)$ in total variation uniformly in the rule.

For each possible run of one path $C$ from $p$ to $q$, consider its incoming, internal and outgoing increments
$$
 C(p)-B(p-g),\qquad (C(x)-C(p))_{p\le x\le q},\qquad B(q+g)-C(q).
$$
These have product law to the stated error, by the preceding result or independent increments. The interior is Brownian. A switch adds the outgoing increment and the next incoming one.

To justify this use for random runs, replace runs by independent triples in decreasing order of possible starts. At start $p$, the decision to start there and all earlier data including the previous outgoing increment use changes through $p-2g$ and Brownian increments through $p-g$. A fixed candidate triple uses changes from $p$ on and increments from $p-g$ on. Split at $p-g$. For each possible $q$ test the resulting law against the indicator of this start and end times a bounded record test, integrating the already replaced future. For the first run omit the past and the incoming increment. Summing over $q$ implements a single Brownian simulation until the rule ends the run, with an independent outgoing increment drawn then, since that increment is never used to decide the end. Only polynomially many pairs $p,q$ occur. In this simulation the visible jumps from $X$ to $Y$ have laws $U_g^S$ and $-V_g^{Q^\top}$ respectively convolved with a centered normal of variance $2g$. In the opposite direction use $V_g^S$ and $-U_g^{Q^\top}$. Each pair matches by the preceding result.

## A moving cut

**Comparison, proved under conditions 1 to 4.** Fix $T>0$. Let $L=L_0+c_1$ and $V=V_0+c_2$. Each of $L_0,V_0$ has a law of bounded density relative to $B(x)-|x|$, and the two shifts $c_1,c_2$ are deterministic. Sample these independently and use independent profiles and kernels for all distinct factors below. Constants may depend on $T$, these bounds and shifts, and the two field laws. For $S=P,Q$, write
$$
 H_{A,U}(X,Y)=\big[\inf(U-Y)-\sup(A-X)\big]_+,\quad
 J_S(s)=\mathbb E H_{Q_{T-s}L,-S_s^\top V}(B,B),\qquad 0\le s\le T.
$$
Here $H$ is the Lebesgue length of the interval of shifts $c$ satisfying $A\le X+c$ and $Y+c\le U$ everywhere. For $0<h\le T-s$ set $A=Q_{T-s-h}L=A_0+c_1$ and $U=-S_s^\top V$. Composition and $\sup(K_t f+g)=\sup(f+K_t^\top g)$ give
$$
 J_S(s+h)-J_S(s)=\mathbb E_+ H_{A,U}(X,Y)-\mathbb E_- H_{A,U}(X,Y).\tag{RC6}
$$
The two experiments are those of the switching estimate with independent barriers.

Put $\Lambda=\log(1/h)$, $\eta=\sqrt g\,\Lambda^2$, $M=2g\lceil\Lambda^2/(2g)\rceil$, and $I=[-M,M]$. The variable $W=1+|A(0)|+|U(0)|+|X(0)|+|Y(0)|$ bounds the length and every admissible $|c|$ even for tests on a set containing just zero. It has uniform exponential tails by the change estimate, so events of probability $O(h^\infty)$ contribute $O(h^\infty)$ in expected lengths. All the following estimates are uniform in $s$.

**Local comparison, proved.** For an event of increments of $A,U$ on $[x-1,x+1]$ and independent auxiliary variables, let $p$ be its probability with independent Brownian increments replacing both barriers. Uniformly in $x$ and durations in $[0,T]$ its actual probability is at most
$$
 h^{-o(1)}p^{9/10}+O(h^\infty).
 \tag{RC7}
$$
Bound the initial densities and restrict maximizing starts to $[x-D,x+D]$, $D=\Lambda^{2/3}$. By compact localization this costs $O(h^\infty)$ for both initial drifts and for zero drift, since the covering factor $C(1+t^{-2/3})$ is absorbed by $\exp(-cD^2/t^{4/3})$ for $0<t\le T$. Subtract input levels at $x$. On this interval the joint density for the piecewise linear drifts has tenth norm at most $e^{CD}$ by the Gaussian increment density, splitting at zero if necessary. Apply Hölder, undo the restriction at zero drift and use condition 3 in both orientations. At duration zero no exit estimate is needed. The same proof with one barrier gives the estimate used for $G_i$ in (QP4).

**Order of three motions, proved.** For three independent variance-two Brownian motions started in order with gaps at most $a\le1$ and with drifts bounded by $b$, the probability of keeping order over a unit interval is at most $C_b a^3$. Use $0<a\le1$, the zero case following by a limit. Subtract the middle initial position and increase both initial gaps to $2a$. In zero drift the density on ordered endpoints $z_1<z_2<z_3$ for paths with no collision is $\det[p(z_j-u_i)]$ with $u=(-2a,0,2a)$ and $p$ the variance-two normal density. Indeed in the signed sum over permutations, swapping the tails of the first colliding pair cancels all paths with a collision by the strong Markov property. Bounded drifts multiply by at most $C_b e^{C_b\sum |z_j|}$ by completing the square. Replace the third row by the sum of the outer rows minus twice the middle, then subtract the middle from the first. In the $L^1$ norm with weight $e^{C_b|z|}$ these rows cost $C_b a^2$ and $C_b a$ by the first two Gaussian derivatives, while the middle costs $C_b$. Expand and integrate. The same proof with two rows gives $C_b a$.

**Comparison, proved.** Outside probability $O(h^\infty)$, on $[-M-2,M+2]$ the four profiles oscillate by at most $\eta$ over distances $6g$ and $|X-Y|\le\eta$. Also for $|x|\ge M-6g$ we have $A(x)\le-5|x|/8$, $U(x)\ge5|x|/8$, $|X(x)|,|Y(x)|\le |x|/8$, and all feasible shifts on $[-M,M]$ have $|c|\le M/8$. For the oscillations use reflection and (RC7), since $\eta^2/g=\Lambda^4$ absorbs the polynomial cover. For exterior bounds sum Brownian and the tails for changes of height on physical unit intervals at a small multiple of $|x|$. Test at zero for the bound on shifts and the uniform second moment of the length.

Discard barriers for which $\inf_{[-M,M]}(U-A)<40\eta$. If a shift is feasible then at some cell endpoint $x$ the gap is at most $42\eta$ and the length is at most $43\eta$. On $[x-1,x+1]$ we have $A\le B+c+\eta$ and $U\ge B+c-\eta$. Consequently the increments of $A,B,U$ from $x$, lifted respectively by $-46\eta,0,46\eta$, stay ordered there. Under replacement the two independent sides each cost $C\eta^3$. By (RC7) the discarded expected length is at most
$$
 C(1+M/g)\eta^{1+54/10}h^{-o(1)}+O(h^\infty)
 =h^{33/25-o(1)} .
$$

For surviving barriers and $|z|\le M/2$ put $c=z-X(-M)$. Start with $X$. Test $X+c\ge A$ on observed $X$ cells and $Y+c\le U$ on observed $Y$ cells. At the right endpoint continue unless the corresponding margin $U-X-c$ or $Y+c-A$ is at most $10\eta$. In that case skip one cell and switch. The initial margin exceeds $10\eta$. Each oscillates by at most $2\eta$ per cell, and their sum is at least $39\eta$. The observed margin thus stays above $8\eta$ and implies the omitted test. At a switch it stays between $6\eta$ and $12\eta$ on the skipped cell, so the other is at least $27\eta$ there. This gives both tests on the skip and restarts the induction. Hence passing the tests implies feasibility on $[-M,M]$, giving $|c|\le M/8$ and thus feasibility outside as well. Conversely every feasible shift passes and has $|z|\le M/4$. Apply the switching estimate at fixed $z$ conditional only on the barriers, integrate and sum (RC6) over the successive intervals of length $T/n$. The choice $z=c+X(-M)$ has Jacobian one and the integration length $M$ preserves the $O(h^\infty)$ errors. The total discarded expectation tends to zero. Since $J_S(0)$ is independent of $S$, this gives

$$
 \mathbb E H_{L,-V}(B,P_TB)=\mathbb E H_{L,-V}(B,Q_TB).\tag{RC9}
$$

## Recovery of the law

**Conclusion, proved under (RC9) and the localization above.** Let $E$ be the continuous sublinear functions with norm $\sup_x|f(x)|/(1+|x|)$. Brownian motion is in $E$ almost surely by reflection on dyadic intervals. Its support is all of the pinned subspace. Indeed this space is separable by division by $1+|x|$. Two independent Brownian paths in a common small ball of positive mass show by their difference divided by $\sqrt2$ that every ball about zero has positive mass. Translation by a pinned compactly supported piecewise linear function preserves equivalence of laws by the Gaussian increment density, and these functions are dense.

Thus (RC9) holds for deterministic $L,V\in-|\cdot|+E$. Condition the two initial profiles on shrinking balls about the pinned targets, take $c_1=L(0)$ and $c_2=V(0)$. The extrema are confined to a common random compact by sublinearity of $B,S_TB$ from (RC3) and the linear terms. Testing at zero dominates lengths by an integrable variable. Now use for $n\ge2$ and nonempty finite lists of real sites and prices
$$
 L_n=\max(-n-|\cdot|,a-n|\cdot|,\max_i(l_i-n|\cdot-x_i|)),\qquad
 V_n=\max(-n-|\cdot|,\max_j(v_j-n|\cdot-y_j|)).
$$
The suprema decrease to the corresponding maxima over the prescribed sites since on the common compact the penalties diverge off these sites. By monotone convergence, for $S=P,Q$ the same function of $a$ is obtained,
$$
 \mathbb E\left[-\max_j(v_j+S_TB(y_j))-\max(a,\max_i(l_i-B(x_i)))\right]_+ .
$$
Its negative right derivative at zero is the probability of $B(x_i)\ge l_i$ for all $i$ and $S_TB(y_j)<-v_j$ for all $j$. Difference quotients are bounded by one. These events determine the joint law of $(B,S_TB)$ by continuity. Condition $B$ on shrinking balls and use independence and continuity of the action from $E$ to local uniform convergence to obtain equal output laws for every pinned input in $E$, hence all of $E$ by height translation. Clipping a continuous input of at most linear growth between $-n,n$ gives inputs in $E$ under a common linear upper bound. Compact confinement thus gives the claim for all such continuous inputs. Finally approximate an input taking values $a_i$ at finitely many sites $x_i$ and $-\infty$ elsewhere by $\max(-n,\max_i(a_i-n|\cdot-x_i|))$. Compact confinement and continuity give locally uniform convergence of the output to the finite maximum, since a maximizing start lies within $O(1/n)$ of a site on each compact output window.

# One pair of stationary inputs determines the joint law

Let $P,Q$ be continuous random kernels in space and time, with time-stationary laws, independent increments on disjoint time intervals and composition by maximization. A kernel acts on a profile by $Kf(y)=\sup_x(f(x)+K(x,y))$. The transpose $K^\top$ interchanges the spatial variables. Write $K_t$ for duration $t$ and use the identity at zero. We use the uniform parabolic and localization estimates in [the transition argument](04-transition.md), including the Brownian increment law and the local estimate (RC7). A Brownian motion here is two-sided, pinned at zero, with variance rate two. Repinning means subtracting the value at zero.

For continuous $b,a$ with limiting slopes at both infinities $b_0<a_0$, put
$$
 T_ba(x)=b(x)+\sup_{u\leq x}(a(u)-b(u)).
$$
Let $B,A$ be independent Brownian motions with drifts zero and one. Suppose the pair $(B,T_BA)$, repinned in each component, is stationary under simultaneous $Q_t$ evolution and repinning for every $t>0$.

**Proposition, proved under these hypotheses.** If $P_t f$ and $Q_t f$ have equal laws for every fixed continuous function $f$ of at most linear growth and every $t>0$, then $P$ and $Q$ have equal field laws. If the hypotheses hold at rational time cuts only, with continuity in both spatial coordinates, the conclusion holds on those cuts.

Dauvergne and Zhang, [§§3.2 and 4](https://arxiv.org/pdf/2412.13032v3), compare one short interval when several inputs are present. We use their comparison with a single common upper profile. Its image gives every required score when the relevant differences are locally constant. On the remaining event a Taylor expansion has zero mean linear term, since the law for each single input is already known. This permits an estimate using just three Brownian motions and one near maximum.

## The Brownian pair

**Reversibility, proved.** For independent Brownian $a,b$ with drifts $a_0>b_0$, define the unpinned functions by
$$
 c=T_ba,\qquad d=a+b-c\,.
 \tag{QP1}
$$
After subtracting their respective values at zero, these are independent Brownian motions with drifts $a_0,b_0$. Indeed $W=a-b$ and $a+b$ are independent. With $S(x)=\sup_{u\leq x}W(u)$, it suffices that $2S-W$ has the law of $W$ after repinning.

For a two-sided nearest-neighbor walk with up probability $p>1/2$, the process $S-W$ is stationary and reversible. Its transitions are up with probability $1-p$, down with probability $p$ and holding at zero in place of a down step. The geometric masses with ratio $(1-p)/p$ give detailed balance. The increments of $2S-W$ are $+1$ on up steps or holds of this process and $-1$ on down steps. Reading the transitions backwards therefore gives independent increments with the original walk law, since in reverse a down step or hold has conditional probability $p$ in every state.

Use time step $1/n$, spatial step $2/\sqrt n$ and $p=1/2+(a_0-b_0)/(4\sqrt n)$ for large $n$. The functional central limit theorem applies by the bounded vanishing steps and convergence of the means and variances. In passing the running maxima to the limit, the chance that the centered fluctuations exceed half the drift at some negative time with modulus at least $M$ is at most $C e^{-cM}$, by the exponential maximal inequality on successive intervals $[2^jM,2^{j+1}M]$ in reversed time. The same holds for the Brownian limit. Thus one can truncate the past on each compact window, since its first value is tight.

**Two identities, proved.** In (QP1),
$$
 b(x)=c(x)+\sup_{u\geq x}(d(u)-c(u)),\qquad
 T_bT_a f=T_cT_d f
 \tag{QP2}
$$
for $f$ with limiting slope greater than $a_0$. In the first identity the supremum is $-S(x)$, attained when $W$ next reaches $S(x)$. For the second expand both maxima. For fixed $u\leq x$ the equality reduces to
$$
 \max_{u\leq z\leq x} W(z)
 = S(u)+S(x)+\max_{u\leq z\leq x}\{W(z)-2S(z)\}.
$$
If $S$ is constant there this is immediate. Otherwise use the first visit to $S(u)$ in the interval.

In particular a common row of lower drift preserves the pair. For independent Brownian $a,b,e$ of strictly decreasing drifts, write $c=T_e b$, $d=b+e-c$. By (QP2) the row $T_e$ takes $(b,T_ba)$ to $(c,T_cT_da)$. By (QP1), after repinning, $c$ and $T_da$ are independent copies in law of $b$ and $a$. Repinning at intermediate stages does not affect the final repinned outputs.

## Brownian order and a family of inputs

For the following estimates we use the order bound for three Brownian motions proved in [the transition argument](04-transition.md).

Fix $k\geq1$. Let $R$ be Brownian of drift one and let $D_i,V_i+|\cdot|$, $1\leq i\leq k$, be Brownian of drift zero, all independent of each other and the kernels. Repin
$$
 R_i(x)= R(x)+\sup_{u\geq x}(D_i(u)-R(u)).
 \tag{QP3}
$$
By (QP1) and (QP2), each pair $(R_i,R)$ has the prescribed stationary law. Only the pair law is used. Subtracting a constant from a profile in what follows never changes its increments.

## Replacing one time interval

Fix $T>0$, $0<h\leq T$, $0\leq s\leq T-h$, and set
$$
 H_i=Q_s R_i,\qquad H=Q_s R,\qquad G_i=P_{T-s-h}^\top V_i,
 \qquad z_i=\max_x (H_i+G_i)(x).
$$
Here and below use independent kernels in successive intervals, common to all inputs on each one. For $K=P,Q$ use a fresh kernel of duration $h$ and write
$$
 Z_i^K=\max_y(K_hH_i(y)+G_i(y)).
$$
We test $Z^K$ by a bounded $C^2$ function $\Phi$ with bounded first and second derivatives. We may also multiply by any measurable function of $(R_i,V_i)_{i\leq k}$ bounded in modulus by one. Throughout put
$$
 \Lambda=\log(1/h),\qquad M=\Lambda^2,\qquad
 g=h^{3/5},\qquad \eta=\sqrt g\,\Lambda^2.
$$
An error $O(h^\infty)$ is bounded by $C_j h^j$ for every fixed $j>0$. All estimates are uniform in $s$.

**Localization, proved under the parabolic and Brownian bounds.** Up to probability $O(h^\infty)$ all maxima defining $z_i,Z_i^K$ lie in $[-M,M]$, and on this interval
$$
 |K_h H_i-H_i|,\ |K_h H-H|\leq\eta
$$
with every maximizing start within $g$ of its terminal. In fact $H_i$ after repinning is Brownian of drift zero, and $H$ has drift one. Their repinned laws persist under $Q$. For $K=P$ use the individual transition laws. The absolute levels at zero have exponential tails by the change bound for Brownian inputs. The profiles $G_i$ differ from $V_i$ on each unit interval by a quantity with uniformly exponential tail. Summing these bounds and Brownian reflection at a small multiple of the distance to zero gives the exterior claim, including the bound at zero. On the compact interval use the change and exit bounds on $O((1+M)h^{-2/3})$ windows. Both $\eta/h^{1/3}$ and $g/h^{2/3}$ grow as positive powers of $1/h$. 

**Probability of variation, proved.** Let
$$
 E_i=\{y\in[-M,M]:H_i(y)+G_i(y)\geq z_i-2\eta\}.
$$
Call the event that $H-H_i$ is nonconstant on $[y-g,y+g]$ for some $i$ and some $y\in E_i$ the event $F$. We claim
$$
 \mathbb P(F)\leq h^{12/25-o(1)} .
 \tag{QP4}
$$
Cover $[-M,M]$ by intervals of radius $g$ with $O(1+M/g)$ prescribed centers $x$. For a given $i$ use the pair law to represent the increments of $H_i,H$ by those of $B,T_BA$. Over $[x-2g,x+2g]$ the oscillations of $B,A,G_i$ are each at most $\eta$ except with probability $O(h^\infty)$ by reflection and (RC7). If the event occurs here, then $B+G_i$ is within $4\eta$ at $x$ of its maximum on $[x-1,x+1]$. Moreover the running maximum of $A-B$ increases somewhere within $2g$ of $x$. Consequently $A-B$ at $x$ is within $2\eta$ of its maximum on $[x-1,x]$.

Replace increments of $G_i$ by independent Brownian increments on this window as in (RC7). On the left half, reading backwards from $x$, the three motions $A,B,-G_i$ in increments stay in increasing order after adding $0,5\eta,10\eta$, respectively. This costs $C\eta^3$. On the independent right half $B+G_i$ stays below its initial value plus $4\eta$, at cost $C\eta$. Thus the original probability for this window is at most $h^{-o(1)}(C\eta^4)^{9/10}+O(h^\infty)$. The union bound gives (QP4), since $(3/10)(18/5)-3/5=12/25$.

**Cancellation, proved.** Condition on the initial profiles and the two exterior kernels. On $F^c$, up to the localization error,
$$
 Z_i^K=\sup_{y\in E_i}\{K_h H(y)+H_i(y)-H(y)+G_i(y)\}.
 \tag{QP5}
$$
Indeed every maximizer is in $E_i$, and the two inputs differ by a constant on the interval containing both optimizing starts. For empty $E_i$ assign value zero to the right side. This expression has the same conditional law as a vector for $P,Q$ by the single-input hypothesis. The localization errors cost $O(h^\infty)$ in bounded tests after averaging.

On $F$, first clip each $Z_i^K-z_i$ to $[-\eta,\eta]$. This costs $O(h^\infty)$ in the bounded test after averaging, by localization. Now expand $\Phi$ to first order at $z$. The conditional expectations of the linear terms agree exactly because each clipped coordinate has the same conditional law for the two choices of $K$. Each remainder is bounded by $C\eta^2$. Thus the total error is
$$
 C\eta^2\mathbb P(F)+O(h^\infty)\leq h^{27/25-o(1)}.
$$
Take $h=T/n$ and sum over $n$ successive replacements. Composition now gives equality in law of the two vectors
$$
 \left(\sup_{x,y} \{R_i(x)+K_T(x,y)+V_i(y)\}\right)_{i=1}^k,
 \qquad K=P,Q,
 \tag{QP6}
$$
jointly with all the initial profiles.

## Recovering the field

**Proved.** Fix real pairs $(x_i,y_i)$ and $m>1+\max_i|x_i|$. Let $p(x)=\max(-m,\min(m,x))$. For integers $n\geq2$, take targets for $R,D_i$ equal, up to pinning, to
$$
 x+n p(x),\qquad -n|p(x)-x_i|,
$$
and targets for $V_i$ equal to $\max(-n|y-y_i|,-n-|y|)$ up to pinning. Each target for $D_i$ minus the target for $R$ is decreasing, so (QP3) returns exactly the $D_i$ target after repinning.

These data belong to the joint support in the norm $\sup_x|f(x)|/(1+|x|)$ after subtracting deterministic drifts. This follows from independent Brownian support in the pinned sublinear space proved in [the support argument](04-transition.md) and continuity of (QP3). Indeed for perturbations of size $\delta<1/4$ of the displayed targets the maximizing $u\geq x$ satisfies $|u|\leq C_{n,m}(1+|x|)$ by comparison with $u=x$ and the linear drift gap. Thus the error after repinning is at most $C_{n,m}\delta(1+|x|)$. The suprema in (QP6) are continuous at these inputs in this norm by the quadratic penalty, logarithmic error and negative linear term in the last profile. Conditioning the initial profiles on shrinking balls, then restoring their known constants, gives (QP6) with these deterministic data. As $n$ tends to infinity the objectives decrease to the scores at $(x_i,y_i)$, because all maxima are confined to a common compact by the case $n=2$ and the penalties diverge off the given pairs. This determines every fixed-duration kernel law. Independence on adjacent intervals and composition give all joint laws on finitely many time cuts. Continuity determines the whole field.

# The diagonal in the GUE convention

Let $L_m(0,t)$ be Brownian last passage through $m$ standard Brownian rows as in [(BL1)](04-brownian.md). Let $H_m$ have density proportional to $\exp(-m\operatorname{Tr}(H_m^2)/2)$ on the real vector space of Hermitian $m$ by $m$ matrices. The unordered eigenvalues of $\sqrt m H_m$ have joint density
$$
 C_m \prod_{i<j}(u_i-u_j)^2 \prod_i e^{-u_i^2/2}
$$
on $\mathbb R^m$. Write $\lambda_m=\sqrt m\,\lambda_{\max}(H_m)$ for the largest coordinate. Indeed repeated eigenvalues lie in the zero set of the nonzero discriminant polynomial. At a simple diagonal matrix, unitary conjugation by a tangent skew-Hermitian matrix $A$ gives off-diagonal entries $(u_j-u_i)A_{ij}$ besides the diagonal variations $du_i$. Each complex off-diagonal coordinate contributes the square of the spacing to the real Jacobian. Unitary invariance of Euclidean volume gives the same factor at every eigenbasis. Integrating over the compact space of bases modulo coordinate phases contributes a constant, as does forgetting the ordering.

**Proposition, proved.** For $m\geq1$, $t>0$ the law of $L_m(0,t)$ is that of $\sqrt t\,\lambda_m$. Consequently, if the intrinsic comparison identifies all subsequential Brownian limits with the same unit-duration marginal, then this marginal is the weak limit of $m^{1/6}(\lambda_m-2\sqrt m)$. Equivalently this is the weak limit of $m^{2/3}(\lambda_{\max}(H_m)-2)$, the GUE Tracy–Widom law in the stated convention.

We give a one-variable distribution calculation with the heat kernels of [Warren, equations (36)–(37) and Proposition 8](https://arxiv.org/pdf/math/0509720). No asymptotics or transition-density theorem are needed for this statement.

**Reflection, proved.** For ordered initial points $x_1\leq\cdots\leq x_m$ set $X_1(t)=x_1+b_1(t)$ and for $2\leq i\leq m$ set
$$
 X_i(t)=x_i+b_i(t)+\max_{0\leq s\leq t}(X_{i-1}(s)-x_i-b_i(s))_+.
$$
The last term is continuous, nondecreasing and increases only when $X_i=X_{i-1}$. At the zero initial vector these recursions give $X_m(t)=L_m(0,t)$ by the last row decomposition.

Let $p_t$ be the centered Gaussian density of variance $t$. Put $F_0=p_t$ and obtain $F_j$ by $j$ integrations from $-\infty$ for positive $j$ or $-j$ differentiations for negative $j$. We claim
$$
 \mathbb P_x(X_m(t)\leq r)=
 D(t,x):=\det[F_{1+i-j}(r-x_i)]_{1\leq i,j\leq m}.
 \tag{GU1}
$$
Each entry solves the heat equation, so multilinearity in the rows gives $\partial_t D=\frac12\Delta_x D$. At $x_i=x_{i-1}$ one has $\partial_{x_i}D=0$ since the differentiated row is minus its predecessor.

The determinant is bounded by a constant depending only on $m$. Indeed scale to $t=1$ using $u_i=(r-x_i)/\sqrt t$, as all time factors cancel in each determinant term. For a permutation $\pi$, an entry with $i>\pi(i)$ is bounded by $C_m(1+u_i^+)^{i-\pi(i)}$. One with $i<\pi(i)$ is bounded by $C_m e^{-u_i^2/4}$. At each cut $l$ the numbers of indices with $\pi(i)\leq l<i$ and with $i\leq l<\pi(i)$ are equal. Pair them arbitrarily at that cut. Each power of $1+u_i^+$ can thus be assigned to a Gaussian factor at an earlier index, whose argument is at least $u_i$. Each Gaussian absorbs at most $m$ powers. The diagonal entries are bounded by one.

As $t$ decreases to zero and $x$ tends to an ordered vector with last component below $r$, the diagonal product tends to one and every other permutation has a Gaussian factor tending to zero exponentially in $1/t$, dominating the polynomial factors. If the last component exceeds $r$, the last row decays exponentially. The variable $X_m(t)$ has no atom at $r$, since splitting the driving motions into their common average and independent centered differences adds the independent normal average to the endpoint. Itô's formula and the boundary derivatives make $D(t-s,X(s))$ a bounded martingale for $s<t$. Bounded convergence at $t$ proves (GU1).

**The determinant at the origin, proved.** Each entry of (GU1) at zero equals
$$
 \int_{-\infty}^r \frac{(r-u)^{i-1}}{(i-1)!}\,p_t^{(j-1)}(u)\,du .
$$
Expand the determinant and symmetrize the integration variables. The result is $1/m!$ times the integral over $(-\infty,r]^m$ of the product of the two determinants formed by evaluating the two lists of functions at those variables. After factoring out the densities, both lists are polynomials of successive degrees zero through $m-1$. Their determinants are constants times the Vandermonde determinant. The product is thus a constant times $\prod_{i<j}(u_i-u_j)^2\prod_i p_t(u_i)$. Sending $r$ to infinity fixes the normalization. Now scale by $\sqrt t$. At $t=m$ the value in (BL1) at the two central endpoints is $m^{-1/3}(L_m(0,m)-2m)$, giving the claimed edge normalization.

# An intrinsic reference from Brownian last passage

On independent two-sided standard Brownian motions $b_j$, let $L_m(u,v)$ be the supremum of the sum of increments on rows $1,\ldots,m$ over subdivisions $u=x_0\leq\cdots\leq x_m=v$. Use the corresponding intervening rows for intervals with a different first row. At time $s$ take boundary $\lfloor ns\rfloor$, at which position $x$ has coordinate $\lfloor ns\rfloor+2n^{2/3}x$ on the horizontal axis. For two boundaries at times $s<t$ write $m=\lfloor nt\rfloor-\lfloor ns\rfloor$ and define
$$
 Q_n(s,x;t,y)=n^{-1/3}\{L_m(u,v)-2m-2n^{2/3}(y-x)\},
 \qquad X=v-u=m+2n^{2/3}(y-x).
 \tag{BL1}
$$
Each row belongs to just one of two adjacent intervals.

**Proposition, proved under elementary Brownian facts.** At all rational times $s<t$ these random kernels are jointly tight in uniform convergence on compact spatial rectangles, disregarding finitely many $n$ on each rectangle where some pairs are infeasible. Every simultaneous subsequential limit is stationary in space and time, invariant under reversing space and time together, and has independent increments and composition. It has the single-point estimate (CL1), separation in condition 4 of the transition comparison, and the stationary pair in [the joint-law argument](04-pair.md).

The variance calculation below is the exit-position argument for stationary last passage, in the form used for positive temperature by [Seppäläinen and Valkó, Theorem 3.6 and §4](https://alea.math.cnrs.fr/articles/v7/07-20.pdf). We give the zero-temperature argument.

## A stationary boundary

**Horizontal and vertical increments, proved.** Start with $F_0(x)=b_0(x)+a x$, $a>0$, and set $F_j=T_{b_j}F_{j-1}$, using (QP1) at variance rate one. At any fixed $X$,
$$
 Z_a=F_m(X)=\sup_{u\leq X}\{b_0(u)+a u+L_m(u,X)\}
 =b_0(X)+aX+\sum_{j=1}^m E_j,
 \qquad E_j=F_j(X)-F_{j-1}(X).
$$
The $E_j$ are independent exponentials of rate $a$. Each is the maximum over the backwards half-line of a variance-two Brownian motion with drift $-a$. The exponential law follows by stopping the exponential martingale between two levels and sending the lower level to $-\infty$. In the reversible-walk proof of (QP1) the earlier increments of $2S-W$ are independent of the present state $S-W$, since the reversed steps have the same conditional law at each state. This passes to Brownian motion. The independent sum of the two input motions therefore gives independence of the earlier increments of $F_j$ and $E_j$. Induction proves that the earlier increments are independent of the whole list through row $j$ and the $E_j$ are mutually independent. No independence from $b_0(X)$ is required.

**Variance, proved.** For $X>0$ denote the maximizing start by $U_a$. The maxima exist since the finitely many driving motions grow sublinearly. The leftmost and rightmost choices are the two derivatives in $a$ of $Z_a$, by compact localization for nearby slopes. The derivatives are bounded by difference quotients at $a/2$ and $3a/2$, which are integrable. Since $\mathbb E Z_a=aX+m/a$, the derivatives agree almost surely for each fixed slope and $\mathbb E U_a=X-m/a^2$. In particular $U_a$ is unique at fixed $m,X,a$.

Shifting the drift of $b_0$ on $[0,X]$ by $w$ multiplies its density by $\exp(w b_0(X)-w^2X/2)$. Differentiate the mean of $Z_a$ at $w=0$. The derivative of the maximizing value is $(U_a)_+$, bounded by $X$. Thus $\operatorname{Cov}(Z_a,b_0(X))=\mathbb E(U_a)_+$. Using $\operatorname{Var}(Z_a-b_0(X))=m/a^2$ gives
$$
 \operatorname{Var}Z_a=m/a^2-X+2\mathbb E(U_a)_+
 =X-m/a^2+2\mathbb E(U_a)_- .
 \tag{BL2}
$$

At $X=m/a^2$ write $A=\mathbb E(U_a)_+=\mathbb E(U_a)_-$. Uniformly on compact positive slope intervals, $A\leq C m^{2/3}$. In fact if $0<r\leq X$ and $w=cr/m$ for a sufficiently small fixed $c>0$, then $U_a\geq r$ implies $Z_{a+w}-Z_a\geq wr$. The mean of this difference is $mw^2/(a^2(a+w))\leq wr/2$. Ordered maximizers give $(U_{a+w})_-\leq(U_a)_-$, hence (BL2) bounds both variances by $C(A+r)$. Chebyshev gives
$$
 \mathbb P(U_a\geq r)\leq C m^2(A+r)r^{-4}.
$$
Integrate from $R m^{2/3}$ to $X$, bounding the earlier integral by $R m^{2/3}$. The coefficient of $A$ is at most $C/R^3$, which can be absorbed. At a general $X$, the start relative to $X-m/a^2$ has the characteristic law by translation. These statements are uniform also under reversing the row order and the horizontal coordinate.

## Compact spatial windows and fixed-pair tails

**Compactness, proved.** Fix a duration in a compact subset of $(0,\infty)$. On a bounded spatial rectangle bracket all horizontal terminal increments by the stationary output increments with $a=1\pm D n^{-1/3}$. For large fixed $D$, with probability $1-O(1/D)$ the optimizer of the larger slope at the leftmost terminal starts to the right of every starting site, and the optimizer of the smaller slope at the rightmost terminal starts to their left. This follows from the center $X-m/a^2$ and the first moment bound just proved. Switching paths gives increasing differences and monotone extreme maximizing origins. Thus, for all $y<y'$ in the window, the increments of $Q_n$ in $y$ lie between the two centered stationary increments. For example, testing at $y'$ the starting point that wins for the larger slope at $y$ gives the upper bound on the point-to-point increment. The normalized bounds are Brownian increments of variance rate two with drifts $\pm2D$. Reverse the rows and space for the start variable. Taking $D$ large and then a small mesh gives tight oscillations and equicontinuity in probability.

At $X=m$, (BL2) bounds $\|(Z_1-2m)/m^{1/3}\|_2$ uniformly. The optimizer has $|U_1|/m^{2/3}$ tight. On $|U_1|\leq Rm^{2/3}$ the difference between $Z_1$ and $L_m(0,m)$ is at most the oscillation of $b_0$ on that window plus the oscillation of $u\mapsto L_m(u,m)+u$, both tight in units $m^{1/3}$. This establishes tightness at one point, hence compact spatial tightness. Diagonal extraction gives joint convergence on all rational time intervals along a subsequence.

**Exponential tails, proved.** By [the matrix calculation](04-gue.md) the ordered values of the Gaussian unitary ensemble have a density proportional to a Gaussian times the squared product of their positive differences. This is log-concave on the ordered region. Integrating over the intersection with either half-space on the top value gives a log-concave function of its threshold. Each tail of $(L_m(0,m)-2m)/m^{1/3}$ therefore has log-concave dependence on its threshold. Tightness supplies two fixed levels at which the lower tail is at most $1/4$ and at least $3/4$ respectively, uniformly in $m$. Extending the secants for the two logarithms gives uniform exponential tails. Brownian scaling thus gives for $X>0$ and $z\geq1$
$$
 \mathbb P\left(|L_m(0,X)-2\sqrt{mX}|
       >z\,m^{1/3}\sqrt{X/m}\right)\leq Ce^{-cz}.
 \tag{BL3}
$$
Expanding $2\sqrt{mX}$ in (BL1) gives (CL1) for every fixed pair, with uniform constants after the stated parabolic correction. The centered one-point law at a displaced endpoint agrees with its centered diagonal law in the limit.

## Exit from a strip

**Uniform exterior connections, proved.** Use duration one and horizontal center $z$ in (BL1), taking the time cuts at $-1,0,1,2$. Consider positions $u_j=j+2n^{2/3}z$, $0\leq j\leq n$. From row boundary $-n$ at $u_{-n}$ to every boundary $j$ at $u_j$, the unnormalized scores after subtracting $2(n+j)$ are bounded below simultaneously by $-C a n^{1/3}$ except with probability $Ce^{-ca}$ for $a\geq1$. Indeed take the whole first interval of $n$ rows, then decompose $[0,j]$ into dyadic integer intervals, at most one per length. On each candidate interval of length $l$ use (BL3) with $C(a+\log(2n/l))$, summing over at most $2n/l$ choices at that length. The sum of losses is at most $C'a n^{1/3}$ by the geometric series. Use reversal for all connections from $j$ to $2n$. In row $j$ put the strip boundary at $u_j-1/2$. The exterior connections to a crossing there use the diagonal scores to boundary $j-1$ and from boundary $j$, filling the two halves in row $j$. The sum of the two extra increments is $b_j(u_j)-b_j(u_{j-1})$. Its minimum over all $n$ rows exceeds $-a n^{1/3}$ except with probability $Cn\exp(-c a^2 n^{2/3})\leq C'e^{-c'a}$.

**Confinement and separation, proved.** For an optimizer from spatial coordinate $x$, $|x|\leq r/2$, to zero, cut at the first crossing of a side of the moving strip of radius $r\geq1$. For an excursion to the right, the first row using horizontal increments to the right of its boundary passes exactly through the crossing $u_j-1/2$, with $z=r$. For the left side reverse row order and the horizontal coordinate, which preserves the half-unit convention with the reflected sign. The two exterior connections and splitting at the crossing imply
$$
 Q_n(0,x;1,0)-Ca\leq Q_n(0,x;2,z)+Q_n(-1,z;1,0)
$$
outside the exceptional event, since the linear centerings cancel. Thus for any fixed finite list of starts the limiting upper probability of an exit is at most the list size times $Ce^{-cr^2}$ by (CL1) and the uniform exterior estimate, using $a=c_0 r^2$ with small $c_0$. Indeed the parent costs at most $r^2/4$ in the parabolic term and the right term for the zero endpoint costs $r^2/2$. Under reversal the same two exterior costs just interchange. Bounded radii are covered by increasing $C$. For a continuum of starts take the extreme two and the leftmost and rightmost paths to the common terminal. Their order follows by sorting the two lists of subdivision points at every row boundary, which preserves the sum of scores. Compactness and closure under taking maxima and minima give the extreme paths. The same argument with extreme endpoints covers both endpoints in a fixed interval by translation and increasing the radius by an absolute constant. For other fixed rational intervals translate and use the number of rows in that interval in place of $n$, rescaling by the associated powers, which tend to the required duration factors.

Retain row increments inside a strip and refresh all exterior increments independently. Increments in disjoint intervals on each row are independent. The section to the center from the inner half agrees before and after refresh unless one of the two arrays has an exit. Marginal tightness gives joint subsequential limits preserving independence for disjoint strips and the probability of equality by closedness. This gives localized sections. The separation assertion for two entire half-lines follows by applying this same argument at a fixed dividing line to just the two extreme paths, as detailed in [the field argument](04-limits.md). The same confinement applied at a fixed intermediate boundary localizes composition. For fixed rational cuts and fixed endpoints first take compact maxima, then send the compact radius to infinity. The full score minus the compact maximum is zero with probability tending to one. In the limit superadditivity holds by continuity in space. The logarithmic upper bound on the corrected scores used to make the composed maximum continuous follows by the same exterior argument on unit boxes as below. Spatial translation, reversal and independent increments follow from the finite laws. Rounding times for translation or reversal can change the numbers of rows by a bounded amount. The next paragraph justifies this passage.

**Spatial upper bound and rounding, proved.** At rational time cuts in a subsequential limit, superadditivity and (CL1) already give exponential tails on unit products. Normalize time by the fixed duration and space by its two-thirds power, and remove the straight line of centers with its affine correction. In these units the bound (CL1) is unchanged. Approximate a start at time zero and an end at time one from inside, using times $2^{-j-3},1-2^{-j-3}$ and rounding space down on the mesh $2^{-j-3}$ for $j\geq0$. All these cuts correspond to rational times in the original units. The possible links between consecutive approximations have length in time $2^{-j-4}$ and spatial displacement at most $2^{-j-3}$. There are $O(2^j)$ such links. By (CL1), except with probability $Ce^{-ca}$ their scores all exceed $-C(a+j)2^{-j/3}$, and the finitely many initial connections exceed $-Ca$. For each fixed endpoint the extra link between it and its approximation tends to zero almost surely by (CL1) and summability. Apply this on a countable dense set of endpoints and sum the losses. Superadditivity and spatial continuity give a simultaneous lower bound $-C'a$. Extending the pair one duration at each end along the same line and subtracting the exterior lower bounds gives the upper tail. Summing over integer boxes gives the claimed logarithmic bound.

To compare $m$ rows with $m+1$ at a fixed endpoint pair use the same $m$ rows and an independent extra row. Put $f(w)=L_m(u,w)$ and let $Y$ be the output of the $m$ rows under a stationary input of slope $1/2$. By the start estimate the winning origin for $Y(v)$ lies to the left of $u$ with probability $1-O(m^{-1/3})$, since its center is $v-4m$. On this event $f(v)-f(w)\geq Y(v)-Y(w)$ for every $u\leq w\leq v$ by switching. Thus the increase in the score is between zero and
$$
 \sup_{w\leq v}\{Y(w)-Y(v)+b_{m+1}(v)-b_{m+1}(w)\},
$$
which has the unconditioned exponential law of rate $1/2$. Moving the raw endpoint by one changes the normalized score by $o_{\mathbb P}(1)$ by spatial equicontinuity. This proves that the rounding difference vanishes jointly at finitely many pairs, including bounded changes of the row count by iteration. Apply it to the laws of the independent adjacent kernels and use composition. This proves the asserted symmetries on rational time cuts.

**Stationary pair, proved.** In (BL1) the boundary functions in raw units have Brownian variance rate one and drifts $1,1+1/(2n^{1/3})$. Subtract the horizontal coordinate and scale to recover variance rate two and drifts zero and one. Transformation (QP1) commutes with this common affine change and the spatial rescaling. The pair after repinning has the required law at every boundary by (QP2) and stationarity under spatial translation. The normalized maximizing starts of either input at any fixed terminal are tight by (BL2) and the first moment estimate for $U_a$. Thus joint convergence with the independent inputs passes the repinned pair law to the limit on compact sets, first on finite lists of terminals and then by spatial continuity.

# Uniqueness and normalization

**Conclusion, proved.** For each subsequential $P$ and each rational-time Brownian limit $Q$, all four hypotheses of the transition comparison now hold on rational times. Thus the two kernels have equal single-input transition laws. The stationary pair for $Q$ from (BL1) and the joint comparison identify their laws on all rational cuts. Any two $P$ agree by comparison to the same $Q$, hence agree as continuous fields. Conversely the same $P$ identifies every $Q$. Tightness gives convergence of the entire lattice sequence.

At unit duration (BL1) is exactly $S_n$. Relative compactness and uniqueness therefore give the sheet limit along all integers. At rational duration $h$, put $h_n=m/n$ for the corresponding row count. Translation and Brownian scaling give the slab law
$$
 h_n^{1/3}S_m(h_n^{-2/3}x,h_n^{-2/3}y).
$$
This proves the asserted marginal at rational times and then at real times by continuity of $P$. We proved simultaneous composition above. Any continuous field with these marginals, independent increments and composition has this law, since adjacent slabs determine every finite collection of rational cuts. The matrix identity identifies the unit marginal with the GUE edge limit. For i.i.d. vertex weights, symmetry under interchange of axes and differentiability give $d=0$ at $v=1/2$, so the diagonal conclusion follows by taking $N=2n$.

# What is sharp for the full field

Use the time, spatial and height units $N,\beta N^{2/3},\alpha N^{1/3}$ of [the field theorem](04-limits.md). In this section all quantifiers refer to one fixed interior direction. The field includes its arrival weight. The same statements hold for departure weights by reversal.

**Necessary tail condition, proved.** For independent identically distributed real weights, tightness of the linearly centered field in the local uniform topology with continuous limits implies
$$
 \lim_{u\to\infty}u^5\mathbb P(|\omega|>u)=0.
 \tag{SH1}
$$
In fact fix a start at the origin and consider all terminals $(i,k)$ with $N\leq k\leq 2N$, $|i-vk|\leq N^{2/3}$. The endpoints and both predecessors are feasible for large $N$ and belong to a common compact window in scaled coordinates. At each terminal the weight equals the passage value minus the maximum of the two predecessor values. Centering changes the two differences by constants. The scaled distance to either predecessor tends uniformly to zero. By equicontinuity in probability the largest absolute weight in this window divided by $N^{1/3}$ tends to zero in probability. There are at least $cN^{5/3}$ independent weights, so $N^{5/3}\mathbb P(|\omega|>N^{1/3})\to0$. Take $N=\lfloor u^3\rfloor$ and use monotonicity. This argument is for the full field. It does not impose (SH1) on convergence at a single pair.

In particular every power-law upper bound of the form $O(u^{-q})$ with $q>5$ implies (SH1). At $q=5$ the bound alone is insufficient. A law with tail $u^{-5}/\log u$ for large $u$ satisfies (SH1) but has infinite fifth moment by the tail integral. Sufficiency of (SH1) for nonsaturated directions of general LPP is not proved by this test.

**Both exponents, proved under the field theorem.** Write $X=P(0,0;1,0)$. The tail bound gives finite second moment, and $\operatorname{Var}X>0$. Otherwise the one-point laws with their parabolic correction, first on a countable dense set and then by continuity, give $P(s,x;t,y)=c(t-s)^{1/3}-(y-x)^2/(t-s)$ for some constant $c$. Composition at the midpoint forces $c=0$. Yet the resulting maximum of $B(x)-x^2$ has strictly positive mean by using the two trials $0,1$. This contradicts the zero-drift mean in (RC3). Thus the passage fluctuations have order $N^{1/3}$ in distribution. Where the normalized second moments are uniformly integrable, their variances converge to this positive variance as well.

For the midpoint maximize
$$
 Z(z)=P(0,0;1/2,z)+P(1/2,z;1,0).
$$
If $Z(0)$ were almost surely maximal, then $X$ would have the law of $2^{-1/3}(X_1+X_2)$ for independent copies $X_1,X_2$. The variances would give $\operatorname{Var}X=2^{1/3}\operatorname{Var}X$, a contradiction. Hence there exist $\epsilon>0$ and $R<\infty$ such that
$$
 \mathbb P\left(\max_{|z|\leq\epsilon} Z(z)<\max_{|z|\leq R} Z(z)\right)>0 .
$$
The strict inequality persists with probability bounded away from zero for the corresponding lattice maxima, by locally uniform convergence, rounding the common cut and taking spatial meshes tending to zero. Thus with probability bounded below every maximizing path from the origin to the rounded central endpoint is farther than $cN^{2/3}$ from its characteristic at the middle layer. The exit estimate (CL2) gives tightness of the maximum deviation divided by $N^{2/3}$. This proves sharpness of the transverse scale without uniqueness of a limiting path.

**Which directions, proved.** If the weight has finite upper endpoint $b_*$ and $f(v)=b_*$, all centered scores at the rounded characteristic pair are bounded above by a deterministic constant in raw units. At a differentiability point the slope must be zero. The nondegenerate field limit in the theorem is impossible there. Indeed if $X\leq0$ almost surely, the common parabolically corrected laws would give $P(0,x;1,y)\leq-(y-x)^2$ simultaneously. The same upper bound would hold on each unit interval of time.


By nondegeneracy there is positive probability of strict negativity at the origin. Continuity gives $\delta,p>0$ such that with probability at least $p$ the one-step diagonal is strictly negative on $[-\delta,\delta]$. By translation this holds on each of a fixed number $J$ of translates covering $[0,1]$. For integer $m$ let $Y_j$ be the maximum over the product of $[0,1]$ and $[j,j+1]$ of the duration-$m$ kernel. The parabolic upper bound gives $Y_j\leq-(|j|-1)_+^2/m$. Equality to zero forces all $m$ unit steps of a maximizing path to be stationary in space and score zero, by composition. Thus $\mathbb P(Y_j=0)\leq J(1-p)^m$ by independence. Choose $m$ so that $3J(1-p)^m<1/2$. By dominated convergence for large $t$,
$$
 \sum_{j\in\mathbb Z}\mathbb E e^{tY_j}<1.
$$
Bound the total score to the origin at time $nm$ by splitting into $n$ intervals of length $m$ and summing the exponential over all sequences of integer cells. Independence in time and spatial translation give
$$
 \exp\{t(nm)^{1/3}\mathbb EX\}
 \leq \mathbb E e^{t P(0,0;nm,0)}
 \leq \left(\sum_j\mathbb E e^{tY_j}\right)^n.
$$
This fails for large $n$. Thus $\mathbb P(X>0)>0$, which excludes a saturated direction for this limit and centering.

# References

D. Dauvergne, J. Ortmann and B. Virág, The directed landscape, Acta Mathematica 229 (2022), 201–285. The numbering used here is that of arXiv 1812.00309v7.

D. Dauvergne and L. Zhang, Characterization of the directed landscape from the KPZ fixed point, arXiv 2412.13032v3 (2025).

T. Seppäläinen and B. Valkó, Bounds for scaling exponents for a 1+1 dimensional directed polymer in a Brownian environment, ALEA 7 (2010), 451–476.

J. Warren, Dyson's Brownian motions, intertwining and interlacing, Electronic Journal of Probability 12 (2007), 573–590. The numbering used here is that of arXiv math/0509720.
