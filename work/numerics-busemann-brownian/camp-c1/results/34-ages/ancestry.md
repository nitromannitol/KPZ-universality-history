# The critical predecessor of a changed departure

Take the law of [29](../29-clock/check-input.md) with rates $0<a<b$ and $a/b<1/2$, and any fixed horizontal label $p>m_0=1/a+1/b$. Use $\mu_1=p$, $\mu_2=q(p)$, $\rho=\rho(p)$ and the widths of [32](../32-scale/slabs.md) and [33](../33-growth/shape.md). By 33 the label gives an exposed differentiability direction. Write
$$
 r=1/\mu_1,\qquad \lambda=\mu_2/\mu_1,\qquad v=1/(\rho\mu_1+\mu_2),\qquad
 W(t)=w_{\max(1,\lfloor t\rfloor)} .
$$
Use the ordinary stationary two-clock construction on the line, with stations here indexed in the **downstream** direction, $D_j,P_j$ as in 29.

At time zero perform one additional enabled update of a coordinate $l$, then use the same clock opportunities in the altered and unaltered profiles. Write $I_l(t)$ for the set of station indices where the departure count at time $t$ differs. Use the empty set for a blocked initial update. The set counts only the departure coordinates. It is a finite interval, possibly empty, by the interval and finite dependence arguments of [29](../29-clock/check-input.md). Denote the rate of the coordinate by $a_l$, equal to $a$ for a first phase and $b$ for a departure.

**Theorem 1.** For $t\ge0$,
$$
 \sum_{l=P_0,D_0} a_l P(I_l(t)\ne\varnothing)\asymp W(t)^{-1},
 \qquad
 \sum_{l=P_0,D_0} a_l E\# I_l(t)=r .
 \tag{AG1}
$$
An initial coordinate able to change $D_j(t)$ is unique if it exists. Let $L_t(j)$ be its station, and set $L_t(j)=j-vt$ when none exists. Then for every fixed $1\le u<\infty$,
$$
 \|L_t(j)-(j-vt)\|_u\le C_u W(t).
 \tag{AG2}
$$
Here the statement about survival concerns the presence of a discrepancy at a departure coordinate at the specified time. The proof uses the critical predecessor path in the original sample. An advance in the service clock construction may change the service times indexed by customer.

## 1. Rooting the event array

Under the law rooted by a typical departure from station zero let $T(k,j)$ denote the time of label $k$ at station $j$, and $T(0,0)=0$. Recall from [transfer](../../checks/c2-0411/transfer.md) with the rate changes in [lower](../../checks/c2-0411/lower.md), checked in 29, that
$$
 (T(k,j))_{k,j\in\mathbb Z}\ \stackrel{\mathcal L}=\ (B((-k,-j),0))_{k,j\in\mathbb Z}.
 \tag{AG3}
$$
Each time is the later of its two predecessor times plus a positive service duration. Its **critical predecessor** is the later one. The two times are almost surely different by the successor-weight argument in [32, Theorem 3](../32-scale/match.md). Under reflection the critical paths are recovering paths. These are statements on the unaltered array.

For ordinary time, pin $D_0(0)=0$. The law of the array of physical times is obtained from the event array by integrating
$$
 r E_{\circ}\int_0^{T(1,0)} F\big((T(k,j)-s)_{k,j}\big)\,ds
 \tag{AG4}
$$
for bounded tests $F$. Here $E_{\circ}$ denotes the event expectation. This formula includes the length weighting before uniformly locating the origin within the gap.

For detail, one may construct the ordinary process simultaneously at all times by the two-sided stationary limit of the rings. For any fixed finite time interval use the stationary difference law at its left endpoint, and independent clocks thereon. The finite propagation bound in [intervals, Step 1](../../checks/c2-0411/intervals.md) gives convergence on that interval along the subsequence for the stationary initial law, with common-clock perturbations on fixed coordinates as well. These distributions are consistent by stationarity and the clock construction. The count at each station diverges in both time directions after lifting, by (N4) on integer time windows, stationarity and Borel–Cantelli. Thus all specified departure labels can be recovered in finite, random time windows. For any fixed finite label list, truncating to a large deterministic time window has an error tending to zero in the limit, and a vanishing limit superior over rings as that window grows. Indeed label coverage is determined by the pinned counts at both ends, whose finite-dimensional **integer** laws converge. Inside a fixed window there are no ties of clock times or atoms at its deterministic endpoints. This identifies the ordinary array with the finite-label limit from the rings.

On each ring sum a test rooted at ordinary time over the intervals between successive station-zero departures. Equivalently match a location in $(0,1]$ to its last station-zero departure and the elapsed time $s$. Stationarity and the definition of the event law give (AG4) with the ring rate, by integrating in $s$ over the part of each interval preceding the next departure. More explicitly, at fixed $s$ the expected sum over roots in $(-s,1-s]$ has the rate times the event expectation with the indicator $s<T(1,0)$. Integrate in $s$. For bounded continuous tests of finite arrays this passes to the limit by (AG3) and uniform integrability of $T(1,0)$ from the gamma comparison. This proves (AG4) in the same ordinary process. In particular a bound on the $2u$ moment of a function of the event array controls its $u$ moment under the length weighting, by Cauchy–Schwarz. The random $s$ also has every finite moment.

## 2. A deterministic implication

For a terminal $D_j(t)$ in the ordinary process, let $k=D_j(t)+1$. In the unaltered array the event $(k,j)$ occurs strictly after $t$. Starting there, move backwards to its critical predecessor while that predecessor's physical time is positive. Stop at the first vertex whose own time is positive and both predecessors have times at most zero. This procedure terminates almost surely. For example (AG3) and the uniform sublinearity of the cocycle along levels used in [32](../32-scale/match.md) imply that all sufficiently remote predecessors in the backward cone have negative time, for each of the countably many starts. The finite shift in (AG4) does not change this fact.

If an initial update changes $D_j(t)$, it advances that event $(k,j)$. Every label time after zero that is so advanced must also have its critical predecessor advanced if the latter originally occurs after zero. Indeed the later predecessor determines when the first phase is enabled. If its positive time has stayed unchanged and the other predecessor is no later than before, the two phases use exactly the same next opportunities as in the unaltered process. A label cannot have been completed before that unchanged predecessor. Monotonicity of counts under the common clocks ensures that no positive predecessor time increases, including when a completion has moved to time zero. Thus the implication follows inductively.

The stopping vertex corresponds to a service already enabled across time zero. It is either in its first phase, or in its second with the first completed. Its departure can be advanced only by changing its own active coordinate at zero. Indeed other updates leave the two relevant counts there unchanged or cannot be enabled simultaneously at that station. Once the service starts it cannot be interrupted. Thus there is at most one possible influencing coordinate for each terminal, and its station is that of the stopping vertex. This is a necessary condition, with no assertion that an advance there must reach the terminal.

## 3. Position of the stopping vertex

Take $t$ large, $w=W(t)$. For some $\zeta>0$,
$$
 c\sqrt t\le w\le C t^{1-\zeta}
 \tag{AG5}
$$
by (SW1), (SW17) and (SG7). Widths at row distances between fixed positive multiples of $t$ are comparable by (SG1). Work with representation (AG4), writing $s$ for the root shift. For $0\le j\le w$ the reflected starts are $(-D_j(t)-1,-j)$. Their first coordinates are within $O(w)$ of $-rt$ in every fixed norm, simultaneously. In fact $D_j(t)$ decreases in $j$, and $D_0(t)$ has centered moments of order $\sqrt t$ by (N4). The difference $D_0(t)-D_w(t)$ is $\lambda w$ plus an error with moments of order $\sqrt w$ by stationarity and the first bound in (ST1). The latter uses only the axis moments and the inversion at a fixed station of [30](../30-stations/transport.md), before the use of the characteristic estimate, and so holds at the present label.

Continue all critical paths backwards in the array, even past time zero, and use reflected coordinates $(x,h)$. For a fixed sufficiently large $C_0$ and $h\in[0,C_0 t]$ the maximum over all visits of these paths in that range satisfies
$$
 \left\|\max |x+rt-\rho h|\right\|_u\le C_u w,\qquad
 \left\|\max |T(-x,-h)-s-(t-h/v)|\right\|_u\le C_u w .
 \tag{AG6}
$$
Here $T$ denotes the array before the shift by $s$. To verify the first bound, for $R\ge1$ bracket the starting points by deterministic starts $(\lfloor-rt-R w\rfloor,0)$ and $(\lceil-rt+R w\rceil,-w)$. Except for probability $O_q(R^{-q})$ for any fixed $q$, the bracket holds by the preceding paragraph. On each common higher row, all visited columns are between the leftmost visit of the left path and the rightmost visit of the right path. Indeed at row zero the left path starts no farther right than any arrival from below, and the right path at each other starting row has reached at least its own initial column. Overlap at any vertex gives identical continuation. By (SW18), (SG1), and (AG4), either bounding path deviates transversely from its own slope line by more than $R w$ up to this range with probability $O_q(R^{-q})$. Use one further row to include all visits on the last tested row. These bounds are uniform in the deterministic start, by stationarity of cocycle differences under the event law and the length weighting with Cauchy–Schwarz. This proves the first estimate.

For the second estimate, over deterministic rows $0\le h\le C_0 t$ and columns $|x+rt-\rho h|\le R w$, the maximum centered deviation of $T(-x,-h)$ from $-\mu_1 x-\mu_2 h$ has $u$-norm at most $C_u\sqrt{t+R w}$ after length weighting. To see this, under (AG3) use the two-axis moment estimate of [32, Proposition 1 and preliminaries](../32-scale/slabs.md) on differences over the whole square of side $C(t+Rw)$ about zero. The same dyadic grid argument as in (KW4) of [31](../31-width/proof.md) has $O(2^{2l})$ links at level $l$ of norm at most $C_q 2^{-l/2}\sqrt{t+Rw}$ each. Use $q>\max(4,2u)$, then (AG4). Splitting into dyadic ranges of the first maximum in (AG6) and applying Hölder gives the same bound of order $\sqrt t$ for this error on all the path visits. The random displacement contributes $O(w)$ in $u$-norm by the first estimate. Since $\mu_1\rho+\mu_2=1/v$ and $s$ has bounded moments, this proves the second estimate.

For (AG2) translate to $j=0$. Choose $C_0>2v+2$ large. The reflected row $h_*$ of the stopping vertex has $h_*\ge0$. Except when it exceeds $C_0 t-2$, both it and its next vertex lie in (AG6). Their times straddle zero. Since one step changes the row by at most one, $|h_*-vt|$ is bounded by one plus $v$ times the second maximum of (AG6). If $h_*>C_0 t-2$, a visit near row $\lfloor C_0 t\rfloor-3$ still has positive time, so this event has probability $O_q((w/t)^q)$ for all $q$ at large $t$ by (AG6). To control the norm on this exceptional event it suffices to bound the **actual** influencing distance. For a source at distance $l$ or more to affect a fixed terminal there must be at least $l$ time-ordered nearest-neighbor dependency steps backwards in the common clocks. The probability is bounded by $(3bt)^l/l!$ as in [intervals](../../checks/c2-0411/intervals.md). The influencing distance therefore has $2u$-norm $O_u(1+t)$ with the convention in (AG2), by the factorial bound past a fixed large multiple of $1+t$. Apply Hölder with $q\ge2u$ to the exceptional event. This proves (AG2), also at bounded $t$ by the same factorial bound.

## 4. Number of possible sources

For the $w+1$ terminals $0\le j\le w$, by (AG6) with probability $1-O_q((w/t)^q)$ all critical paths still have positive times at every visit in rows up through $h_2=\lfloor vt/2\rfloor$. For the negative reflected rows before reaching row zero this follows from the decreasing times along a backwards path. On this event two paths that meet by row $h_2$ have the same stopping vertex. Thus the number of possible influencing coordinates seen by these terminals is at most the number of distinct first entrances on row $h_2$ by these paths. On the exceptional event use the bound $w+1$ and (AG5) to see that its contribution to the expectation is bounded.

Set $h_1=\lfloor vt/4\rfloor$. The first maximum of (AG6) puts all entrances on row $h_1$ within $R w$ of $-rt+\rho h_1$ except for probability $O_q(R^{-q})$. For a deterministic such interval the number of entrances at $h_2$ from **all** its sites has $u$-norm at most $C_u(1+R)$ for any fixed $u$. Indeed $w_{h_2-h_1}\asymp w$, so cover it by $O(1+R)$ intervals and use (SG15) of [33](../33-growth/counts.md) in the event array, then Cauchy–Schwarz in (AG4). Splitting by dyadic ranges of $R$ and using the second moment and the tail bound of (AG6) gives a constant bound on the expected number of distinct entrances of the actual path family. There is no conditioning of (SG15) on a random choice of upper entrance sites.

By translation, the mean number of nonempty $I_l(t)$ with **leftmost** departure site in $[0,w]$, with weight $a_l$ per initial coordinate, is
$$
 (w+1)\sum_{l=P_0,D_0} a_l P(I_l(t)\ne\varnothing).
$$
This uses Tonelli by shifting each source to station zero and counting its unique leftmost target. Each such source influences at least one of the $w+1$ tested departures. The preceding count and $a_l\le b$ give the upper bound in (AG1).

For the mass equality of (AG1), at any fixed target the expected rate-weighted count of initial changes affecting it is $r$. Indeed on a ring this is the fixed-word rate of the target after the common opportunities, a monotone unit-translation-equivariant cut as in [pairs, Theorem 5](../../checks/c2-0411/pairs.md). Pass to the line using the finite dependence bound and the unique minimizing coordinate for a successful change. Translation and Tonelli give the assertion. By (AG2) the part of the target's mass from stations farther than $C w$ from its predicted ancestor is at most $r/2$ for a fixed large $C$, since a possible update has weight at most $b$. Each of the remaining $O(w)$ source stations has expected weight of any influence bounded by the sum on the left of (AG1). This proves the lower bound. At bounded $t$ the upper bound uses the fixed total of the two rates and bounded $W(t)$, and the same mass argument gives the lower bound. $\square$

