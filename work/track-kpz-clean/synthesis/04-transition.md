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

## 1. Compact localization

**Change and localization, proved under conditions 1 and 2.** On every prescribed normalized unit interval of terminals and for an input $B+\phi$ with $\phi$ deterministic and $b$-Lipschitz in normalized units, the absolute change has supremum tail $C_b e^{-c_b a}$ at $a\ge1$. The probability of some maximizing start at distance greater than $r\ge1$ from its terminal is at most $C_b e^{-c_b r^2}$. Indeed, in the start interval translated by the integer $j$ from the terminal interval, the penalty is at least $(|j|-1)_+^2$. Use condition 2 for that interval and the diagonal trial, and reflection for Brownian oscillation on their common span. Thresholds a small multiple of $a+j^2$ cost $C_b e^{-c_b(a+j^2)}$, since $(a+j^2)^2/(1+|j|)\ge c(a+j^2)$. Sum over $j$, using the diagonal trial at a small multiple of $r^2$ and $|j|\ge r-1$ for the exit bound. Enlarge constants for bounded thresholds. The same box bound summed over integer pairs gives a logarithmic envelope for the parabolic errors at each fixed duration, hence compact confinement for locally bounded sets of terminals with inputs bounded above by a common linear envelope and bounded below at one fixed site.

## 2. Current and boundary increments

**Drift, proved under conditions 1 to 3.** Write $B_m(x)=B(x)+mx$ for real $m$. For every $t>0$,
$$
 K_t B_m-(K_t B_m)(0)\ \overset{\rm law}=\ B_m,\qquad
 \mathbb E (K_t B_m)(0)=tm^2/4 .
 \tag{RC3}
$$
Fix $l>0$, put $Y=K_t B$ and $D(f)=\exp(m(f(nl)-f(0))/2-m^2nl/4)$. Both $D(B),D(Y)$ have mean one. Under $D(B)$ the expectation of $|\log(D(B)/D(Y))|$ is bounded by $C_{m,t}$ by the change estimates at $0,nl$, since the tilt adds drift $m$ on $[0,nl]$. Under $D(Y)$ the $n$ output blocks of increments of length $l$ are independent Brownian blocks of drift $m$. For a bounded test, the event that the empirical mean deviates by more than $\epsilon>0$ from this expectation has probability $p_n\to0$. Under $D(B)$ its probability is at most $e^a p_n+C_{m,t}/a$ for every $a>0$. Send $n$, then $a$, to infinity. Boundedness transfers convergence of means. Extending the input drift to the line changes this average by $o(1)$ in expectation by summing the exit bounds for both inputs by distance to the ends. Spatial stationarity identifies every full-drift block with the same law. Varying $l$ proves the increment assertion.

The mean is additive in time by composition, repinning and independence of the next slab. Completing the square in the starting variable and subtracting $B(mt/2)$ gives an error of expected absolute value $O(t^{1/3})$ from $tm^2/4$. Indeed condition 2 is uniform after translating only the start box for the corrected score, so the zero-drift sum of §1 applies. Divide the estimate at time $nt$ by $n$. No distributional shear symmetry is used.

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
Indeed add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the two outer increments. The sums are independent exterior Brownian increments of variance $4l$, independent of $Z$. By cutting at $p-l,q+l$ the additions have laws $V_l,U_l$ independently of each other and of the triple to the required accuracy. Cauchy–Schwarz on a coupling gives the coefficient errors since $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$ for every fixed $k\ge1$ by §1.

At $p=q$, the sum $U_l+V_l=B(p+l)-B(p-l)$ gives cancellation and $F_1(z,z)=1$, hence $LN\simeq1$. Differentiate (RC4) in $u$ and then set $u=v=z$. Gaussian centering gives
$$
 L'/L\simeq-N'/N\simeq\partial_u F_1(z,z)
 =\mathbb E\left[(Y(p)-B(p))e^{z(B(p+l)-B(p-l))-2lz^2}\right]\simeq hz^2 .
$$
For real $|z|\le1$ the exponential adds drift $2z$ on $[p-l,p+l]$. Extend to the line using §1 for both inputs and then (RC3). Every fixed derivative of the expectation is uniformly bounded on this real interval by Gaussian moments and Cauchy–Schwarz. Order-$j$ forward differences at zero with step $h^A$ have error $O_j(h^A)$ after division by $h^{Aj}$, giving the coefficient assertion for arbitrary $A$.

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

## 3. A moving cut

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
Bound the initial densities and restrict maximizing starts to $[x-D,x+D]$, $D=\Lambda^{2/3}$. By §1 this costs $O(h^\infty)$ for both initial drifts and for zero drift, since the covering factor $C(1+t^{-2/3})$ is absorbed by $\exp(-cD^2/t^{4/3})$ for $0<t\le T$. Subtract input levels at $x$. On this interval the joint density for the piecewise linear drifts has tenth norm at most $e^{CD}$ by the Gaussian increment density, splitting at zero if necessary. Apply Hölder, undo the restriction at zero drift and use condition 3 in both orientations. At duration zero no exit estimate is needed. The same proof with one barrier gives the estimate used for $G_i$ in (QP4).

**Order of three motions, proved.** For three independent variance-two Brownian motions started in order with gaps at most $a\le1$ and with drifts bounded by $b$, the probability of keeping order over a unit interval is at most $C_b a^3$. Use $0<a\le1$, the zero case following by a limit. Subtract the middle initial position and increase both initial gaps to $2a$. In zero drift the density on ordered endpoints $z_1<z_2<z_3$ for paths with no collision is $\det[p(z_j-u_i)]$ with $u=(-2a,0,2a)$ and $p$ the variance-two normal density. Indeed in the signed sum over permutations, swapping the tails of the first colliding pair cancels all paths with a collision by the strong Markov property. Bounded drifts multiply by at most $C_b e^{C_b\sum |z_j|}$ by completing the square. Replace the third row by the sum of the outer rows minus twice the middle, then subtract the middle from the first. In the $L^1$ norm with weight $e^{C_b|z|}$ these rows cost $C_b a^2$ and $C_b a$ by the first two Gaussian derivatives, while the middle costs $C_b$. Expand and integrate. The same proof with two rows gives $C_b a$.

**Comparison, proved.** Outside probability $O(h^\infty)$, on $[-M-2,M+2]$ the four profiles oscillate by at most $\eta$ over distances $6g$ and $|X-Y|\le\eta$. Also for $|x|\ge M-6g$ we have $A(x)\le-5|x|/8$, $U(x)\ge5|x|/8$, $|X(x)|,|Y(x)|\le |x|/8$, and all feasible shifts on $[-M,M]$ have $|c|\le M/8$. For the oscillations use reflection and (RC7), since $\eta^2/g=\Lambda^4$ absorbs the polynomial cover. For exterior bounds sum Brownian and §1 change tails on physical unit intervals at a small multiple of $|x|$. Test at zero for the bound on shifts and the uniform second moment of the length.

Discard barriers for which $\inf_{[-M,M]}(U-A)<40\eta$. If a shift is feasible then at some cell endpoint $x$ the gap is at most $42\eta$ and the length is at most $43\eta$. On $[x-1,x+1]$ we have $A\le B+c+\eta$ and $U\ge B+c-\eta$. Consequently the increments of $A,B,U$ from $x$, lifted respectively by $-46\eta,0,46\eta$, stay ordered there. Under replacement the two independent sides each cost $C\eta^3$. By (RC7) the discarded expected length is at most
$$
 C(1+M/g)\eta^{1+54/10}h^{-o(1)}+O(h^\infty)
 =h^{33/25-o(1)} .
$$

For surviving barriers and $|z|\le M/2$ put $c=z-X(-M)$. Start with $X$. Test $X+c\ge A$ on observed $X$ cells and $Y+c\le U$ on observed $Y$ cells. At the right endpoint continue unless the corresponding margin $U-X-c$ or $Y+c-A$ is at most $10\eta$. In that case skip one cell and switch. The initial margin exceeds $10\eta$. Each oscillates by at most $2\eta$ per cell, and their sum is at least $39\eta$. The observed margin thus stays above $8\eta$ and implies the omitted test. At a switch it stays between $6\eta$ and $12\eta$ on the skipped cell, so the other is at least $27\eta$ there. This gives both tests on the skip and restarts the induction. Hence passing the tests implies feasibility on $[-M,M]$, giving $|c|\le M/8$ and thus feasibility outside as well. Conversely every feasible shift passes and has $|z|\le M/4$. Apply the switching estimate at fixed $z$ conditional only on the barriers, integrate and sum (RC6) over the successive intervals of length $T/n$. The choice $z=c+X(-M)$ has Jacobian one and the integration length $M$ preserves the $O(h^\infty)$ errors. The total discarded expectation tends to zero. Since $J_S(0)$ is independent of $S$, this gives

$$
 \mathbb E H_{L,-V}(B,P_TB)=\mathbb E H_{L,-V}(B,Q_TB).\tag{RC9}
$$

## 4. Recovery of the law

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
