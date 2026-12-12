# An interval representation of the variance deficit

Use the two-stage ring (C3) with unit rates, $M_N/N\to\mu_2/\mu_1$ at the direction of [Theorem 4](transfer.md). The order of coordinates is
$$
 \cdots,P_l,D_l,P_{l+1},D_{l+1},\cdots .
$$
The terms forward and backward below refer to this order, with a phase completion immediately before the corresponding departure. There is a stationary infinite graphical process obtained as a subsequential limit of the stationary rings at ordinary physical times. Write $r=1/\mu_1$, and $N(t)$ for the departures at station zero on $(0,t]$ in this process. Write $N^\circ(t)$ for the future count immediately after a typical departure there. Its successive event times have the joint law of $B^\xi(-m e_1,0)$ for $m=1,2,\ldots$.

In the infinite process, use a fresh stationary state $H$ at time zero and common clocks from then on. If the second-phase completion at station zero is allowed and would enable the first phase of the next customer, start three profiles
$$
 H,\qquad H+e_{D_0},\qquad H+e_{D_0}+e_{P_0}.
 \tag{I1}
$$
The required event is $P_0-D_0=1$, $D_{-1}-D_0\ge2$. At a station $l\ge0$ let $A_l$ be the set of times in $[0,\infty)$ when its departure height in the second process exceeds that in the first. Let $B_l$ be the corresponding set for the third and second. If the starting event fails use empty sets. Write $x_l=|A_l|,y_l=|B_l|$ for their lengths. These symbols denote intervals of physical time in a coupled process and do not denote Busemann increments.

**Theorem 6.** Each of $A_l,B_l$ is an interval, possibly empty. When both are nonempty they occur consecutively with $A_l$ first. They have finite lengths almost surely. For $t\ge0$ define
$$
 d(t)=rt-\mathbb E N^\circ(t),\qquad
 K_t(x,y)=\min(t,x,y,(x+y-t)^+).
$$
Then
$$
 \boxed{\displaystyle
 r d(t)= \sum_{l\ge0}\mathbb E K_t(x_l,y_l),\qquad
 \operatorname{Var}N(t)=rt-2r\int_0^t d(s)\,ds.}
 \tag{I2}
$$
All terms in the series are nonnegative, and its sum is at most $r$. The clock comparison has isolated the contribution of **enabling the next customer in the same queue**. The pairs from a first phase enabling a departure, and from a departure enabling a phase at the next station, do not contribute to the first formula.

## Proof

**1. The line and the events.** At ordinary times take a stationary law on each finite ring. Locally the states are described by $D_{j-1}-D_j$ and $P_j-D_j$ with expectations $M_N/N$ and $r_N$, respectively, by symmetry and the rates. These nonnegative integer states are tight on the line when extended periodically. Fix a subsequential local limit and use the same independent future clocks on any fixed window along that sequence. The dynamics have a well-defined infinite-line limit. Indeed in a bounded time interval of length $L$ any dependence reaching across $k$ coordinates requires an ordered list of at least $k$ neighboring clock opportunities. From one site there are at most $3^k$ choices of the first $k$ sites in such a backwards list, counting also repetitions. For a given list the expected number of ordered clock tuples is $L^k/k!$ by the unit Poisson laws, also when clocks repeat. Thus local dependence is truncated with error tending to zero for each fixed $L$. The same estimate works forwards from a single changed site. This proves local convergence, time stationarity and spatial translation invariance by stations, and the existence of the finite-time common-clock couplings. We pin the heights at a specified site only at the initial time.

By (T7) the rate of departures is $r>0$. The typical-departure law converges locally too, since it is obtained by conditioning on $P_0-D_0=1$ and raising $D_0$ by one, then using independent future clocks. This is the rate bias of [Theorem 2](counts.md) with a single clock of rate one. The positive-time point processes converge on compact intervals by the local construction, and their counts are dominated by the corresponding independent clock count. The assertion on successive times follows from [Theorem 4](transfer.md), including its joint convergence assertion in Section 4, and the tightness of every fixed waiting time by (N6). In particular (N1) and (N2) pass to this limit.

**2. Changes from one or two increases.** Start from two feasible profiles differing by one on an interval of sites and zero elsewhere. The difference stays zero or one everywhere by monotonicity and translation. At each update a site surrounded by the same difference on itself and both neighbors keeps that value, since the update uses only these three sites. Hence the set of ones remains an interval, possibly empty. These statements hold also on the ring, permitting the entire ring. For three initial profiles from an enabling pair $j\to i$ in [Theorem 5](pairs.md), the two discrepancy sets at any time are disjoint intervals with union an interval. They start at adjacent sites because only adjacent constraints occur in (C3). On the line, while both survive, their left-to-right order is preserved. In a single update only one site can change. A nonempty interval cannot switch sides with a disjoint nonempty interval by such a move, and once a discrepancy set disappears it cannot reappear.

The time spent at a departure coordinate by any one discrepancy interval is itself an interval. To lose a difference at $D_l$ when it was one requires a zero at $P_l$, since $D_l$ uses just itself and $P_l$. At that time there are no remaining ones to its left, by the interval property. None can return because at all sites up to and including $D_l$ only that portion of the system is used. Apply this argument to both discrepancy sets and to their union. Moreover the discrepancy initially farther to the right, if both visit $D_l$, must be the earlier visitor. Indeed if the left one visits first while the right one is still present, the latter is confined strictly to the right of $D_l$ and can never reach it. Thus (I1) gives exactly the order asserted. A forward enabling pair gives the opposite temporal order. Sites to the left of the source station cannot be affected.

**3. A single discrepancy dies on the line.** This step also controls loss at arbitrarily large times when passing (P4) to the line. For each initially enabled coordinate $j$ evolve $H,H+e_j$ and write $I_j(u)$ for the discrepancy interval at time $u$, or the empty set for a blocked $j$. For any fixed terminal coordinate $k$, at most one of these intervals contains $k$. In fact the height after a finite sequence of updates is a minimum of initial heights plus deterministic constants depending on the sequence. A unit increase can affect it only at a unique minimizing index. The line version follows by the finite dependence estimate in Step 1. By translation invariance, summing first over possible targets of the two starting sites at station zero, then over sources of the two targets there, gives
$$
 \sum_{j=P_0,D_0}\mathbb E |I_j(u)|\le 2 ,
 \tag{I3}
$$
where the bars now count coordinates. Also, for any stationary designation of a terminal site as bad by its local environment, the same inequality with only bad targets counted has right side at most the sum of the two bad-site probabilities at station zero.

Suppose a fixed $I_j$ survives forever with probability $p>0$. Choose $K$ so large that $2/K<p/4$. With probability at least $3p/4$ at each time $u$ the interval is nonempty of length at most $K$. Call a terminal site bad if any queue within $K+3$ stations has more than $R$ customers in the lower process. By finite local counts and stationarity choose $R$ so large that the version of (I3) for bad targets is less than $p/4$. With probability at least $p/2$ the interval is nonempty, of length at most $K$, and has no bad sites.

From any of these states there is a uniform positive chance, depending only on $K,R$, of eliminating the discrepancy during the next unit of time. Freeze a departure immediately to the left of the consecutive stations meeting the interval. Freeze the clocks just to their right to prevent spread to the next station. Empty the stations meeting the interval in order from left to right in both systems, by sufficiently many alternating first-phase and departure opportunities at each station. With its predecessor now fixed, both heights at that station end at the common preceding departure height. A discrepancy cannot pass to a station on the left, and the number of opportunities needed is bounded in terms of $K,R$ by the bound on the total number of customers in the stations involved, allowing a unit change at the endpoints. These requests concern a bounded list of clocks, so have a common positive probability. Applying this at integer $u$ gives a fixed positive probability of extinction in each successive unit interval, unconditionally, which is impossible for disjoint extinction events. Thus each discrepancy dies almost surely.

For an initial pair apply the same proof to the union interval. Its expected size, summed over any fixed type of source pair at station zero, is bounded uniformly by a constant, because to affect a terminal site **all** initial minimizing indices for it must belong to the given two-element set. Each possible single index belongs to at most two adjacent pairs of the fixed type. The same bound with bad targets holds by the translation argument, with factor two on the right. The elimination word works for initial union differences as well, since they form a single interval of ones. Hence the union dies almost surely, proving finiteness of the time intervals without any use of infinite-volume absolute continuity.

**4. Passing the identity.** On a finite ring use $F=D_0$ and let $G$ be the same height evaluated after a further independent interval of length $t$. In (P3), $e_u(F,G)$ averaged over $G$ is the expected number of initial unit changes that affect the departure height at station zero at both $u$ and $u+t$. This is a local limit observable at fixed $u,t$. Indeed at most one initial change affects the first observation and all possible influences are confined to the finite backwards dependence region, except for the uniform tail of Step 1. The analogous statement holds for the expected sum of $A_F B_G$ in (P4). At most one initial $j$ can affect the first observation and it has at most two neighboring $i$. Thus the integrands are bounded uniformly, and the convergence passes through integration over $[0,U]$ for fixed $U$.

By (P3), the contribution of $u>U$ is at most $r_N-e_U(F,G)$ averaged over $G$. Its limit equals the expected number of initially enabled single changes affecting $D_0$ at time $U$ and no longer affecting it at $U+t$. Indeed the expected number at $U$ alone is $r_N$ on the ring by the cut speed identity, and convergence applies to both counts. By spatial translation this expected number on the line is at most
$$
 \sum_{j=P_0,D_0}\mathbb E |I_j(U)\setminus I_j(U+t)|
 \ \le\ 2t\sum_{j=P_0,D_0}\mathbb P(I_j(U)\ne\varnothing).
$$
Only two boundary clocks can remove sites from an interval and each has rate one. The last expression vanishes as $U\to\infty$ by Step 3. This justifies passage of the full integral to the line.

In the line integral the root at the earlier observation must be in the first discrepancy interval and at the later observation in the second. Step 2 excludes every forward pair. A backward pair is precisely a departure enabling the first phase of the next customer at the same station, as in (I1). Shift the source to station zero and sum over target stations $l\ge0$. Tonelli's theorem gives for each $l$ the contribution
$$
 \mathbb E\int_0^\infty
   \mathbf1_{\{u\in A_l,\ u+t\in B_l\}}\,du
    =\mathbb E K_t(x_l,y_l),
$$
by the consecutive order of the two intervals. This is the first formula of (I2). The second and the upper bound are (N1) and (N2). $\square$

## Consequences and check

Taking $b>0$, Tonelli's theorem gives a bounded transform of the interval lengths,
$$
 r b\int_0^\infty e^{-bt} d(t)\,dt
   =\frac1b\sum_{l\ge0}
         \mathbb E[(1-e^{-b x_l})(1-e^{-b y_l})].
 \tag{I4}
$$
Indeed $K_t(x,y)$ is the convolution of the indicators of $[0,x]$ and $[0,y]$ evaluated at $t$. The identity (I2) implies $r(1-2\overline d)$ for the variance per unit time if $\overline d=\lim_{T\to\infty}T^{-1}\int_0^T d(t)\,dt$ exists. The cap $1/2$ on the limsup of these averages follows from nonnegative variance. Strict inequality and convergence of the averages are open here.

I checked the three types of enabling pairs from (C3). For $P_l$ a departure at $l$ can remove the capacity obstruction and a departure at $l-1$ can remove the supply obstruction. A departure coordinate has only its own first phase as a predecessor. The order in time is the reverse of the order in space at a departure site. It is essential that the site is a departure, as the first phase also uses its right neighbor. The proof uses the absence of returns only on the line. The finite-ring tail bound by (P3) precedes the line argument, avoiding any assumption that a uniform time for coalescence on rings exists. The extinction estimate uses the rate bound for removing endpoints rather than estimating a tail first moment of the interval length. The jumps at individual time endpoints do not change the integration of the overlap. These arguments do not imply that $d(t)$ is monotone. Each summand in (I2) eventually decreases for a given finite pair of lengths.
