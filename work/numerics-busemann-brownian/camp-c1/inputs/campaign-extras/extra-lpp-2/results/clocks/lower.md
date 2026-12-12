# Uniform positive variance increments for a nonintegrable Busemann process

The law here is different from the equal-rate example in [Theorem 4](transfer.md). Take independent exponentials of rates $a,b$ with $0<a<b$ and use their **sum** as an i.i.d. vertex weight. Set $\varepsilon=a/b$. An explicit choice is $a=1,b=4$. Use the point-to-point convention omitting the endpoint, the direction (T1) for this law, and $\mu_i=\partial_i g(\xi)$. More generally take any deterministic exposed interior direction of differentiability. Write
$$
 v_i(m)=\operatorname{Var} B^\xi(0,me_i),\qquad v_i(0)=0.
$$

**Theorem 11.** At every integer $m\ge0$ and for $i=1,2$,
$$
 \boxed{\quad (1-2\varepsilon)\mu_i^2
       \le v_i(m+1)-v_i(m)\le \mu_i^2 .\quad}
 \tag{L1}
$$
The gamma convex comparison (T2), tails (T3), tightness and uniform integrability of the squared scaled maxima also hold. In particular for rates $1,4$,
$$
 \tfrac12\mu_i^2 m\le v_i(m)\le\mu_i^2 m .
$$
Every subsequential limit of the centered diffusively scaled Busemann process has continuous paths, with variance of the increment on $[s,t]$ between $\tfrac12\mu_i^2(t-s)$ and $\mu_i^2(t-s)$ in this example. Neither a common limiting variance nor Gaussianity is asserted.

The key estimate is pointwise in physical time and in the count value. In the notation of [Theorem 6](intervals.md) with the new rates, let $r=1/\mu_1$, $N(t)$ the ordinary number of departures at station zero, and $N^\circ(t)$ the future count just after a typical departure. For every $t\ge0$ and integer $k\ge0$,
$$
 0\le R_k(t):=\mathbb P(N^\circ(t)\le k)-\mathbb P(N(t)\le k)
    \le\varepsilon\,\mathbb P(N^\circ(t)=k).
 \tag{L2}
$$
In particular the count variance has derivative between $(1-2\varepsilon)r$ and $r$, using (N2) and $d(t)=\sum_k R_k(t)$. This step uses both the spatial orientation of a pair of increases and the order in which the two phases are served.

## 1. Law, direction and transfer of the clock construction

The density is
$$
 w(x)=\frac{ab}{b-a}(e^{-ax}-e^{-bx})\mathbf1_{\{x>0\}} .
$$
The law has an exponential tail, no top atom and mean $a^{-1}+b^{-1}$. Its continuous density is positive on the open positive half-line and vanishes at zero, with $w(x)/x\to ab$ from the right. It is neither an affine geometric nor an affine exponential. The dependence proof at the end of [Theorem 4](transfer.md) applies: the outgoing increments are $W+A,W+B$ with $\min(A,B)=0$, independent surpluses from $W$ in the sense $(A,B)\perp W$, and each has positive probability of zero surplus and positive probability of positive surplus. Indeed the two gradient components exceed the weight mean by the near-axis argument there. In the density calculation $w(t-s)/w(t)$ for $0\le s\le t$ is uniformly bounded as $t\downarrow0$ by the linear behavior at zero. Thus the same limit $u(t)/w(t)\to\mathbb P(A=0)$ holds. Independence would imply $u(t)v(t+d)/w(t)=\mathbb P(A=0)v(d)$ for all $t,d>0$, impossible as $d\downarrow0$.

Here and below we spell out the changes to the linked proofs to fix their scopes.

* In Sections 1–4 of [transfer.md](transfer.md), replace the weight mean $2$ by $a^{-1}+b^{-1}$, and the single-weight moment generating function by $ab/((a-\theta)(b-\theta))$ for $0<\theta<a$. The two-path argument is unchanged since the variance is finite and positive. The same [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 and (2.4)](https://arxiv.org/pdf/2611.33433v1) and [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 3.1(i)](https://arxiv.org/pdf/1510.00859v2) apply with the hypotheses checked there. The new law is nonnegative, nondegenerate, i.i.d. and has all finite moments. The maximizer (T1) is interior and the quadratic supporting gap (T4) excludes every closed flat edge.
* In the periodic model (C3) use rate $a$ at $P_j$ and $b$ at $D_j$. The rates of successful completions of either phase are the same $r_N$ by stationarity. The typical departure bias is now by $b\mathbf1_{\{P_0-D_0=1\}}$. All stations have the same clock rates as one another. The shift and label argument for (T5), (T6) works with independent fresh timers at these rates. The comparison with independent vertices in (T7), followed by (T8) and recovery, uses only the specified weight law, the shape and the exponential tail, with no equality of phase rates. [Theorem 5](pairs.md) and [Theorem 2 and Corollary 3](counts.md) already allow different rates. The event-law local limit, the estimates (T2)–(T3) and the tightness proof follow verbatim with the new $\mu_i$.
* For the ordinary-time and typical-event line limits use Step 1 of [Theorem 6](intervals.md), replacing $\mathbb E(P_j-D_j)$ by $r_N/b$ and the ordered-clock dependence bound for a time window $L$ by $(3bL)^k/k!$ for length $k$. Pinning and convergence are as there. The future count at a typical departure has successive times $T_m$ with the joint law of $B^\xi(-me_1,0)$. The count orders and (N7) hold on the line. For (N7) one may pass from the rings using boundedness of the left side and uniform integrability on the right by (N6). The local event convergence uses $r_N\to r>0$. A subsequence of rings suffices for the ordinary-time law.

## 2. Conditional phase odds on a ring

Fix a station $j$. Denote $q=D_{j-1}-D_j$ and $z=P_j-D_j$. At $q\ge1$ keep every coordinate except $z$, working modulo common translations, and write the two stationary subprobability rows on these remaining states as $\pi_0,\pi_1$, according to $z=0,1$. Then entrywise
$$
 \pi_1\le\frac{a}{b-a}\,\pi_0 .
 \tag{L3}
$$

In fact with both clocks at $j$ suppressed, all other clocks run on the remaining states with a common finite generator $K$ independent of $z$. They see $D_j$ but never $P_j$, and $q$ cannot decrease. A new busy service at station $j$ always enters $z=0$, either by an arrival to the empty station or immediately upon completing a previous service with customers remaining. Let $\nu$ be the stationary row of entrance fluxes of these two kinds. With $I$ the identity matrix, the stationary equations are exactly
$$
 \pi_0(aI-K)=\nu,\qquad \pi_1(bI-K)=a\pi_0 .
$$
The second equation has no exterior entrance from an empty state. Thus
$$
 \pi_0=\int_0^\infty e^{-at}\nu e^{tK}dt,\qquad
 \pi_1=\frac{a}{b-a}\int_0^\infty(e^{-at}-e^{-bt})\nu e^{tK}dt
$$
by multiplying the two resolvents and convolving the exponentials. The semigroup has nonnegative entries, giving (L3). This proof applies with arbitrary numbers of stations and customers as in (C3) and is uniform in them.

## 3. The comparison of two pairs

Take any fixed common list of opportunities up to an earlier observation and then through a later observation. Write $F,G$ for the two observed departure heights as functions of the initial state, with $F$ the earlier. Each has the form
$$
 H\longmapsto \min_i(H_i+c_i)
 \tag{L4}
$$
for constants that may include $+\infty$. Indeed each coordinate update is a minimum of translated coordinates, and these maps compose. Both cuts are integer-valued and increasing with unit translation covariance.

At the source station write $p=e_{P_j}, d=e_{D_j}$. For a profile $U$ with $q\ge2,z=0$ define
$$
 U^0=U,\quad U^1=U+p,\quad U^2=U+p+d,\quad U^3=U+2p+d .
$$
All are feasible. The triple $(U^1,U^2,U^3)$ comes from a backward pair, a departure enabling the next first phase at $j$. The triple $(U^0,U^1,U^2)$ comes from the forward pair, a first phase enabling a departure at $j$. Write $F_i=F(U^i),G_i=G(U^i)$. If
$$
 F_2-F_1=1,\qquad G_3-G_2=1,
 \tag{L5}
$$
then
$$
 F_0=F_1=F_2-1,\qquad G_0=G_1-1=G_2-1 .
 \tag{L6}
$$
For the first equality use $U^2\le U^0+\mathbf1$. For the last two, $U^3\le U^1+\mathbf1$ implies $G_1=G_2$. Moreover in (L4) for $G$, the coordinate $P_j$ is the unique minimizer at $U^2$, since only raising it increases $G$. Lowering it by one and simultaneously lowering $D_j$ by one to reach $U^0$ therefore lowers $G$ by exactly one. This proves (L6).

In particular, under (L5) the future count $G_2-F_2$ in the middle state of the backward pair equals $G_0-F_0$ in the bottom state of the forward pair. Both changes $U^2\to U^3$ and $U^0\to U^1$ raise the corresponding future counts by one. This exact agreement at the threshold permits a comparison for each $k$ separately.

## 4. Passage of the pair comparison to the line

Use (P1) with cut $D_0$ and test
$$
 g(h)=\mathbb E_h\mathbf1_{\{D_0(t)-D_0(0)>k\}} ,
$$
using fresh future clocks. Let $N^{\rm pre}(t)$ be the future count starting at the configuration just before a typical departure and using ordinary future clocks **without** forcing that departure. For a fixed realization of both clock segments the cuts on the initial state are $F$ at time $u$ and $G$ at $u+t$. The second line of (P1) represents $r_N R_{k,N}(t)$ as the integral of the weighted sum of indicators
$$
 A_F B_G\mathbf1_{\{G(Y^1_{\rm init})-F(Y^1_{\rm init})=k\}} ,
 \tag{L7}
$$
where $Y^1_{\rm init}$ denotes the middle **initial** profile of that pair and $R_{k,N}$ uses the finite system. The first line of (P1) similarly represents $r_N[\mathbb P(N^{\rm pre}(t)>k)-\mathbb P(N(t)>k)]$ by
$$
 B_F A_G\mathbf1_{\{G(Y^0_{\rm init})-F(Y^0_{\rm init})=k\}} .
 \tag{L8}
$$
Here $A_F,B_F$ are the two consecutive differences of $F$ on the initial triple, and likewise for $G$. They are computed using the same clocks. The weight of each pair is the product of its two clock rates. Each expression is nonnegative, since the factor marking the earlier observation fixes the normalizations of the two profiles being compared.

In the limit of the integral (L7) only backward pairs contribute. To verify this at unequal rates, Steps 2–4 of [Theorem 6](intervals.md) apply as follows. Interval order on the line is deterministic and independent of the rates. The single-site extinction proof (I3) counts possible initial sites without rate weighting and still gives the bound two. The elimination word has positive probability because both rates are positive. In the local limit of (P3), $r_N-e_U(F,G)$ for the two observations converges to the expected number of single changes lost at the root between $U$ and $U+t$, each weighted by its initial clock rate. By translating the two sources at station zero over all targets, this is bounded by
$$
 2 b^2 t\sum_{j=P_0,D_0}\mathbb P(I_j(U)\ne\varnothing).
$$
One factor $b$ bounds the source rate, the other bounds the rates at the two endpoints that can remove sites. This tends to zero. On bounded intervals of $u$ the local convergence in Step 4 applies to (L7) as well, since it only adds the count at the indicated site and two fixed observation times to the test. The bound on the number of contributing initial sites uses uniqueness of the minimizing site of $F$ and at most two neighbors. It follows that the integral of (L7) over forward pairs goes to zero. The argument does not assume that a ring has the order of the line at arbitrarily large times.

For every ring the backward part of (L7) is bounded by $a/(b-a)$ times the whole integral of (L8). Indeed compare the two triples of Section 3 at every station with the **same** clocks. A backward contribution requires (L5). By (L6) the forward triple contributes to (L8) at the same $k$. Its rate product is $ab$ in either triple, and (L3) compares the respective initial probabilities. The comparison is injective for each station and exterior state. Now pass to the line as above and use the converging pre-event and ordinary laws to get
$$
 R_k(t)\le\frac{a}{b-a}
    [\mathbb P(N^{\rm pre}(t)>k)-\mathbb P(N(t)>k)] .
$$
Couple the pre-event and post-event states by performing just the designated jump, then using the same independent future clocks. The pre-event future count is between the post-event count and that count plus one by monotonicity and unit translation covariance. Adding $a R_k(t)/(b-a)$ to the bound therefore gives
$$
 \frac b{b-a} R_k(t)\le\frac a{b-a}\mathbb P(N^\circ(t)=k) .
$$
This proves (L2), including the lower bound by (N1).

## 5. Exact integration to Busemann increments

The identity (N7) and nonnegative integration give
$$
 \frac r2\mathbb E T_m^2
   =\int_0^\infty\mathbb E(m-N(t))^+dt
   =\sum_{k=0}^{m-1}\int_0^\infty\mathbb P(N(t)\le k)dt .
$$
Replacing $N$ in the sum by $N^\circ$ gives $\sum_{k=0}^{m-1}\mathbb E T_{k+1}=m(m+1)/(2r)$. Consequently
$$
 v_1(m)=\frac{m}{r^2}-\frac2r\sum_{k=0}^{m-1}\int_0^\infty R_k(t)dt .
 \tag{L9}
$$
By (L2) each integral is between zero and
$$
 \varepsilon\int_0^\infty\mathbb P(N^\circ(t)=k)dt
 =\varepsilon\,\mathbb E(T_{k+1}-T_k)=\varepsilon/r .
$$
Here $T_0=0$. Subtracting the consecutive instances of (L9) gives (L1) on the first axis. Interchange the axes, using the reflected exposed direction for the same i.i.d. law, to get the other bound. The proof of continuity and uniform integrability in Theorem 4 and stationarity of increments pass the variance bounds to every weak limit. $\square$

## Whole-proof check

I checked the lifting convention and service indexing against (T5)–(T7). The argument needs only a local stationary ordinary-time limit, since the event-time increments on that limit have the specified unique Busemann law. The conditional phase bound concerns the whole exterior including the total at the chosen station. It is valid even under conditioning on a rare exterior event by entrywise comparison of the stationary rows. The new service law permits the slower phase to run first because both phases are independent and their sum is used as one vertex weight.

For the comparison, I checked the four states when exactly two customers are at the source. After the first phase and a departure there remains one customer, so the extra first phase is feasible. A backward pair at a queue of length one is impossible. The forward pair in (L8) is at the very same station, and no comparison of clocks in different environments is made. The unique-minimum argument uses the cut for the **later** observation. It is essential to the exact threshold comparison. Only the backward part of (L7) is compared on finite rings. The other part vanishes by the line argument and the weighted tail estimate. In (L9) both occurrences of $r$ come from the event law and its mean spacing, and the sum starts at $k=0$. These checks give a uniform linear lower bound and tightness for the indicated nonintegrable law. They leave convergence and the Gaussian law of subsequential limits unresolved.
