# Selection of a place where two families compete

**Proved in these notes, with a cutoff depending on the time horizon.** The method follows [Armstrong's planar proof](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex), including the replacement and marking arguments there. The difficulties specific to the present model are that a directed connection may be impossible, and that the hypotheses of a replacement must control time intervals ending at the boundary of a resampled set. We give a version with a parameter in the rate estimate. In particular the conclusions below with exponent $1/40$ use [the fast crossing estimate](fast.md), without a condition on rates.

## Setting

Use either clock convention of the fast crossing note. Write the time interval as $[0,T]$, $N\ge \max(T,3)$. There are two finite sets of offers to start, on subsets of $[-N^D,N^D]\cap\mathbb Z$, with fixed $D\ge1$. An offer is a real number added to the score. Add a common lag $c\in\mathbb R$ to the second set. The two sets can be singletons, with the first to the left, or more generally the winning offers, as a function of the starting station, have all strict first choices to the left of all strict second choices at each lag. Both sets must be nonempty. A terminal offer
$$
 -d j+e(j)
$$
at every column $j$ has $d$ in a fixed compact interval of $\mathcal D$ from [the velocity estimates](barrier.md), and $\operatorname{Lip} e\le\epsilon_0$ with $\epsilon_0>0$ sufficiently small depending on the compact interval. Write $U_1,U_2$ for the best totals of each family before adding the lag, $U=\max(U_1,U_2+c)$.

Call a prefix strict of type $i$ if it maximizes the total to its current station (without terminal offer) among both families and the other type is strictly inferior. Strict prefixes are strict at every earlier location by substitution. Except at finitely many lags almost surely there are no ties of types anywhere in the finite reachable diagram. At any fixed time all stations of strict type 1 precede those of strict type 2, by planarity. We use either the state just before or just after a clock and the corresponding convention for path visits. Two paths which exchange order meet in a common state. A jump can land at a stationary path's location only by meeting it there. Opposite strict prefixes in particular cannot use a common clock, since they would share its source in the broadcast convention and its destination in the other convention.

For $p=(j,i)$, $0\le j\le T$ integral and $i$ an integer station, let $E_p(h,c)$ mean that **each** strict type has a prefix ending within distance $h$ of $p$ in maximum norm which extends to a route with total at least $U-h$. The two locations and times need not coincide. Use
$$
 J(h)=\int_{\mathbb R}\sum_p P(E_p(h,c))\,dc.
$$
Always $|c-(U_1-U_2)|\le h$ on this event. By the factorial word bound the largest number of marks used by a route has moments of order $q$ bounded by $C_q(N+\log N)^q$ for every fixed $q$. Thus $J(h)\le C (N+h)^C$, and exceptional events of probability $N^{-A}$ independent of the lag contribute at most $C(N+h)^C N^{-A/2}$. Constants may depend on $D$. They never depend on the offers.

### Claim

Set $a_0=1/40$. Given any fixed $B>0$, for
$$
 h\ge m_N=\max\{h_0,\log N/(\log\log N)^B\}
$$
with $h_0$ sufficiently large, we have
$$
 J(h)\le C\exp(C h/(\log h)^{a_0}).
 \tag{1}
$$
Here and below small logarithms can be cut off at one. The same proof works with $a_0=200$ and $m_N=h_0$ **conditional** on the following improved rate estimate. In (1) of the fast note the exponent can be taken to be $201$ on a compact interval containing all velocities arising from the local orientation estimate below, with a small fixed enlargement. The compact interval can be restricted if all the $d$ in use belong to a smaller closed set. The velocity requirement is specified below. In both statements, rounding $h$ up to an integer leaves all bounds unchanged up to constants.

## 1. Local regularity

Choose compact slope intervals with positive margins, containing the given slopes and all intermediate tests below, inside $\mathcal D$. For a small fixed $\beta>0$ take
$$
 \delta_l=\min\{(\log l)^{-\beta},(\log N/l)^{1/10}\}\quad(l\ge m_N),
 \qquad
 \beta=a_0/10.
$$
For the second assertion use the same definition with $a_0=200$. Then
$$
 \sum_{l\ge r,\ l\text{ dyadic}}\delta_l^{1/5}=o(1)
 \tag{2}
$$
as $r\to\infty$, uniformly when $r\ge m_N$. For $\beta=20$ this follows by summation of a power of $\log l$. For the first choice, between $r$ and $\log N(\log\log N)^{10}$ there are $O_B(1+\log\log\log N)$ terms, each at most $C(\log\log N)^{-\beta/5}$ for $N$ large. The tail is geometric using the second term in the minimum. This proves uniformity, also for bounded $N$ by that geometric bound.

Here and below constants in the sizes of the fixed boxes are chosen before $h_0$. The following local tests $G_q(l)$ are made about a space-time point $q$. They use clocks only inside the square of radius $A l$ about $q$, with $A$ a sufficiently large fixed constant. One can include clocks outside $[0,T]$ independently in the tests.
* Any path visiting the square of radius $4l$ and of duration at most $8l$ has at most $C_1 l$ used marks. Use a local exclusion up to the first violation in either time direction from the visit.
* Between any two points in the square of radius $(20+4 C_1)l$, of duration $s\le 8l$, any path of displacement $z$ has score at most
$$
 s b(q')+q'z+C\delta_l l
 \tag{3}
$$
for every $q'$ in a sufficiently large fixed compact slope interval. For $s\ge l/4$, $z/s$ in a fixed compact interior interval, the optimal score is at least $F(s,z)-C\delta_l l$. Choose the velocity interval to contain, with fixed room, the contact velocities of the initially specified slopes including the small enlargements used in the orientation proof.
* We include a conditional probability test specified shortly.

The first two tests have failure probability at most $C\exp(-c\delta_l^2 l)$. The word estimate in either time direction, rounding out to deterministic times and taking a union bound over the visiting columns, gives the first. To test the second locally, exclude any path escaping the enlarged square within the allowed time from the test endpoints by the same word bound. Then (3) follows from the free tail bound (5) of the hitting note with the reversal observation of the fast note. Use outward rounding of time, a slope mesh $l^{-2}$ and Lipschitz continuity of $b$. For the lower bound round inwards and use (1) of the velocity note on a slightly larger compact interval. These estimates apply since $\delta_l\ge c l^{-1/10}$ at large $l$ and we may absorb fixed polynomial counts. They hold with arbitrary clock boundary conventions by taking one-sided limits.

Choose a large dyadic integer $D_0$ after $A$. Add to $G_q(l)$ the requirement that conditionally on the clocks outside the square of radius $A l/D_0$, a new filling of that square has probability at least $3/4$ to satisfy the following two tests in the combined field.
* For paths using a mark of this smaller square, their parts in its time interval of length $2 A l/D_0$ use at most $C_2 A l/D_0$ marks.
* Any prescribed pair in the above test range of duration $l$ and velocity in the indicated compact interval is connected, simultaneously for all such pairs.

Take $C_2$ as a sufficiently large absolute constant. These tests use only the square of radius $Al$ by the same local witnessing and confined connections as above, and unconditional failure probability is at most $C e^{-c l}$, with $c$ allowed to depend on $D_0$. The conditional requirement thus has the same type of bound by Markov's inequality. Write $\mathcal G_q(r)$ for the intersection over dyadic $l\ge r$. In particular for dyadic $r$ the event $\mathcal G_q(D_0 r)$ includes the conditional test needed on refreshing the entire support of $G_q(r)$.

### Orientation on $\mathcal G_q(r)$

Here is the precise consequence we need. A route of total at least $U-h$ visiting within $2r$ of $q$, with $r\ge h\ge m_N$, has all subsegments containing that visit of lengths at least $D_1 r$ of velocity in a fixed compact interval inside $(-1,1)$. Its support slope there can be required to be in any fixed open neighborhood of the slopes $d$ in use, by choosing $\epsilon_0$ small enough, $D_1$ large enough and $h_0$ large enough. The constants are uniform. In particular this works if the specified visit has a preceding or following jump, which changes a displacement by at most one. We also use two variants.
1. On $\mathcal G_q(D_0 r)$ the same conclusion holds for lengths at least $D_0r$ if the visit is within $2 A r$ and $h\le r$. Take $D_0$ sufficiently large and then $h_0$ large.
2. Suppose after changing the clocks in the square of radius $A r$ a new route has total greater than the old $U$, uses the square and has at most $C_2 A r$ marks on the time projection of that square. On the old $\mathcal G_q(D_0 r)$ the same conclusion holds for segments of length at least $D_0 r$ containing the entire time interval of the change clipped to $[0,T]$. Here the mark bound is a hypothesis on the new route. The statement also works for an arbitrary subinterval containing all its uses of fresh marks, if the mark bound holds there.

To prove these assertions compare a nested sequence of intervals containing the indicated point or time interval, stepping down by factors between one and two from $T$ to the desired length. Use factors two except for the last step. The segments and all endpoints for upper and lower bounds are in the required windows. For an old route this follows from the first test at dyadic $l$ between the segment length and twice that length. For a new one use that test on the unchanged parts through the two ends of the short intervention, whose positions are within $(2+C_2)A r+2$ of $q$ because the route visits the changed square. Increase $D_0$ once to allow this. At a scale $l$ the aggregate error in comparing the score of the two outside portions and a child to their three supporting affine bounds is at most
$$
 C(\delta_l l+h+L),\qquad
 L=0\text{ on the old path},\qquad L=(1+C_2) A r\text{ on the new one}.
$$
Use (3) on unaffected parts and use the mark bound for the altered portion, including its displacement. For a containing interval with interior velocity the score is at least the old point score minus $h$ by substitution. For the new route the unchanged parts outside the interval are old, so even the old point score with zero error is a lower bound.

For the full interval first compare at the same starting station with a displacement nearest $T v_d$, $v_d\in-\partial b(d)$ for the terminal slope. The lower test applies. The loss in the term $e$ is at most $C\epsilon_0 T$ by the word bound. It follows that the score before prices is at least $T b(d)+d z-C(\epsilon_0 T+\delta_l l+h+L)$ for its actual displacement $z$. If a parent has velocity $v'$ in the compact set reached in this induction, use the lower bound with $p'=f'(v')$ in place of $d$, this time with no $\epsilon_0$ error.

In either comparison the child, or the full interval on the first step, has affine excess in the unfavorable direction at most $C(\delta_l+(h+L)/l)$ per time unit, adding $C\epsilon_0$ on the first step. More precisely, denoting this bound by $\omega$, comparison to (3) at $p'\pm\eta$ gives for its velocity $w$
$$
 \frac{b(p')-b(p'+\eta)-\omega}{\eta}
 \le w\le
 \frac{b(p'-\eta)-b(p')+\omega}{\eta}.
$$
First take fixed $\eta$ within the compact margins and $\omega$ small to put $w$ in a fixed compact interior interval. Now test at $f'(w)$, allowed by enlarging the slope bounds in (3), to get $b(p')+p'w-f(w)\le\omega$. The $C^{1,1/4}$ estimate from the width note yields
$$
 |p'-f'(w)|\le C\omega^{1/5}.
$$
Indeed test the affine bound on $f$ at $w\pm\omega^{4/5}$ and use the derivative modulus. These errors sum to at most $C(\epsilon_0^{1/5}+D_1^{-1/5})+o(1)$ or $C(\epsilon_0^{1/5}+((1+C_2)A/D_0)^{1/5})+o(1)$ using (2). Choose parameters in the stated order. This closes the induction, proving the orientation conclusions. In choosing the tests, take first an open slope neighborhood with closure in $\mathcal D$, then the required velocity intervals by the two fixed secants at its extremes, and then the bounded slope test range to contain their supports. No claim that all contacts of this last, possibly larger, test range must again be tested as velocities is needed.

## 2. Replacement and its use for rare events

The following estimate is with $r\ge h$ dyadic. Fix $q=p$, or $q=p+z$ with a deterministic space-time offset $z$ and time component positive. In the second case we use it when the square of radius $A r$ about $q$ begins after all possible witnesses at $p$. If $\mathcal E_q$ has probability at most $\rho$ conditionally on the ordinary field outside this square, then
$$
 \int\sum_p P(E_p(h,c),\ \mathcal G_q(D_0 r),\ \mathcal E_q)\,dc
       \le 2\rho J(C r).
 \tag{4}
$$
The event may use additional randomness and depend on $c$, with the conditional bound for almost every $c$. We allow the stronger condition $\mathcal G_q(r')$ for any $r'\le D_0r$.

**Proof.** Freeze the outside and the lag. If a filling satisfying the first two old conditions exists, use any one such filling for the comparison. With conditional probability at least $3/4$ a fresh filling satisfies the two tests in the conditional requirement. We check that every such filling gives $E_p(Cr,c)$.

The new global optimum is at most $U+Cr$. If higher than $U$, a maximizing route must use a changed mark. Take an interval of length $D_0 r$ containing the whole time projection of the change clipped to $[0,T]$, provided $T\ge D_0 r$. Variant 2 and old connectivity at that scale allow substitution of an old segment with the same endpoints. The new segment has at most $C r$ marks by the word and conditional tests. When $T<D_0 r$ use the whole path, comparing with staying at its start and paying $Cr$ also for the terminal offer.

For each old witness use the same procedure to replace, in its route, the interval covering the change if necessary. A route using the changed square satisfies variant 1. Hence the fresh connectivity test supplies the new segment, and the score loss is at most $C r$ by the old word bound. If $T<D_0r$ use the same stay comparison. When the witness precedes the change and the square is far ahead of $p$, choose an interval **after** the witness. If not enough time remains there for length $D_0r$, keep the old path up to the beginning of the change or the witness, whichever is later and unaffected, then stay. Only $O(D_0r)$ time after that cut needs replacement in this last case. The displacement and score lost are $O(r)$ by the old local word test if the route reaches the square. The strict prefix to the unchanged witness remains strict.

For $q=p$ take the strict prefix up to a time before the change, possibly zero. Specifically if $T\ge D_0 r$ take a single interval of length $D_0 r$ containing the entire time projection and the possible witness times, clipped at the two faces. Start the new segment at its left end. An old route which has its witness there or later passes within $h$ of $p$, so the same argument applies even if it did not use a changed mark. If $T<D_0r$ take the starting offers themselves. The retained strict prefixes are within $Cr$ of $p$ by the word test, and their strictness is unaffected since they precede the new clocks. If the left end is time zero the initial state suffices. In both cases all new routes are within $C r$ of the new optimum. This proves the conditional implication, and integrating proves (4). There is no measurable choice of the old filling needed, since the comparison gives the stated uniform lower bound on the conditional probability of the enlarged event whenever the first two conditions have positive conditional probability.

The following two uses will suffice.
* With $q=p$, decompose failure of $\mathcal G_p(h)$ by its largest failing dyadic $r\ge h$. By (4) the contribution to $J(h)$ is at most
$$
 C\sum_{r\ge h,\ r\ {\rm dyadic}}\exp(-c\delta_r^2 r)J(Cr).
 \tag{5}
$$
* Suppose $\mathcal G_p(h)$ holds, $R\gg h$, and a set of $O(R^2)$ integer offsets has times in $[R,2R]$ and absolute spatial size $\le C_3 R$. We will require $\mathcal G_{p+z}(h)$ there. To handle radii $r\ge R/(4A)$, include in the tests at $p$ all tests $G_{p+z}(r)$ for $|z|\le C_4 r$. For smaller radii with a failure at $p+z$ use (4) at the largest such failing radius, with the old tests at larger radii in force. The cost is bounded by (5) times $C R^2$.

There is a detail about the supports of enlarged tests in the second assertion. We make it precise here to avoid a recursive enlargement. Keep the original tests, including their conditional parts, at the offset centers $q$ with support $A l$. At $p$ include at scale $l$ the original tests at all integer offsets of size $\le C_4l$ for a fixed $C_4>10A(1+C_3)$. Their union uses radius $A' l$ with $A'=A+C_4$. Include also a conditional test at $p$ for refreshing radius $A'l/D'_0$ instead of $A l/D_0$, choosing $D'_0$ sufficiently large after $A'$. Its proof and the replacement at $p$ are exactly as above with $A',D'_0$. The conditional test needs the same interior velocity and a fixed short-interval mark bound, and its support fits in $A'l$. The probability of any failure still has the displayed exponential bound. Thus (5) at $p$ holds for the enlarged tests, with changed constants. No offset tests at $q\ne p$ are enlarged. When invoking (4) at a largest failing radius $r$ of the original tests at $q$, we use just $\mathcal G_q(D_0r)$. Choose $C_3$ from the absolute word test for travel up to $2R$ before making these enlargements. Tests at radii not in the dyadic list are always replaced by the next larger dyadic radius, changing only fixed factors in interval lengths. We continue to use the notation $\mathcal G_p$ for the enlarged tests at $p$.



## 3. Making the old contact recognizable

Let $b=(\log h)^{-a_0}$, $\ell=\lceil h^{1+\xi}\rceil$ as in the fast note. Choose $R$ dyadic between $\exp(bh)$ and $2\exp(bh)$. In the conditional case (1) of the fast note with exponent $201$ is used only to obtain its last two probability bounds with this choice of $b$. In either case $b h\gg\log\ell$. Work first with contacts such that $j+4R\le T$, and with the regularity tests at $p$ and at the indicated offsets in force. The first route for the contact has an optimal strict first prefix ending within distance $h$ of $p$, followed by a continuation, with total at least $U-h$. The second likewise has its strict prefix of the opposite type. The second prefix can continue to join the first route at time $j+D_2 h$ with a total loss bounded by $C h$ from $U$. Indeed by the orientation and word tests at $p$, when $D_2$ is sufficiently large the first route reaches this time from the first witness with absolute velocity bounded away from one. Replacing the starting point of that segment by the second witness leaves an interior velocity with a fixed margin. To compare the prefix values, connect from the first witness to the second route at $j+D_2h$ by the same interior comparison. The skipped score is at most $C h$. Since the second route was near optimal, optimality of $U$ gives that the first prefix is worth at most $C h$ more than the second. This argument covers even $j<h$ and arbitrary initial offers. Thus we have two routes, strict at their original witnesses, sharing the first route from time $j+D_2 h$, with totals at least $U-C_5 h$. All constants in this paragraph depend only on the compact sets and the terminal Lipschitz bound.

At each integer time $s\in[j+R,j+2R]$ consider the station $i'$ of the first route and its displacement $z$ in the following $\ell$ units. The full route is near optimal, and the first test at $p$ bounds its positions by $C_3 R$ from $i$ and its number of marks during these tests by $C R$. By the regularity at $q=(s,i')$ the velocity $v=z/\ell$ lies in the selected compact set. A small enlargement accounts for the fixed extra intervals in applications. In particular, in the conditional version it suffices to assume the rate estimate on a fixed compact interval, or finite union of compact intervals, containing a neighborhood of the contact velocities for the slopes in use. Only chords belonging to that neighborhood are used in the fast lower bound and in comparing the rates of one and two crossings.

### A local test at $q$

Consider every such possible $z$ separately. The tube from $q$ of duration $\ell$ and radius $h$ is the set of clock positions
$$
 0\le t-s\le\ell,\qquad |x-i'-v(t-s)|\le h .
$$
Redraw just these clocks. The following are the local tests **before** the redraw.
1. The old crossing of the given chord has score at most $F(\ell,z)+C h$. All pairs in the tube of duration $l\ge C_* h$, allowing radius $h+2$, have old score at least $F(l,d')-C h$ for their displacement $d'$. Choose $C_*$ so these velocities have fixed interior margin. Both tests can use a box of radius $C\ell$, requiring the lower connections in this box and excluding a path escaping from it and returning for the upper bound. Failures have probability $\le C e^{-c h^2/\ell}$ by (1) of the velocity note and rounding as in (3). A polynomial union is absorbed. The tests use either choice of including or skipping boundary marks.
2. Conditioned on clocks outside the tube, the probability on refreshing its interior of the union of the following exceptional events is $\le e^{-1.3 b h}$.
   * Two paths with disjoint marks as in the second assertion of part 3 of the fast note, using radius $h+2$, and staying in the indicated enlarged box.
   * A path from a point in the tube that leaves that box in either time direction within time $\ell$ (this single-path exit is sufficient as an exception).
   * A path meeting the tube using more than $C_{11}\ell$ marks in a time interval of length $\ell$ containing that visit.
   * A path meeting the tube and using more than $C_6 h$ marks in a time interval of length at most $C_* h$ containing that visit.

In the first test of item 2 take a fixed $M>C_5+C+10$, with $C$ the error constant in item 1, increasing it to cover the later marking allowance. Neither the short-connection constants nor the slope neighborhood depends on $M$. The proof of the fast note's upper bound uses only $|d'-v l|\le 2h+O(1)$, so the change of tube radius for that test is harmless. The exit and two word failures are tested up to exit or the prescribed number of marks and have probabilities $C e^{-c\ell}$ for the first two and $C e^{-ch}$ for the last, for large fixed box and $C_6$. Therefore the last conditional probability requirement fails with probability at most $C e^{-c b h}$ by Markov's inequality. All conditioning in this local requirement can be done inside a deterministic box of radius $C_7\ell$. Indeed exit before leaving the local box has a witness in that box. All other tests are confined there.

Say $q$ passes if both items hold simultaneously for every required $z$. Its failure probability is at most $C e^{-c h^2/\ell}$ by another polynomial union. Some $q$ along the route in the indicated time band passes, apart from an exceptional test at $p$ of probability
$$
 \le C\exp(-c R h^2/\ell^2).
 \tag{6}
$$
In fact sample deterministic times spaced $\lceil 3(C_7+1)\ell\rceil$ apart in the band. For $k\asymp R/\ell$ samples, all spatial lists starting within $C_3 R$ of $i$ with total motion at most $C R$ number at most $\exp(C' k\log(2\ell))$ by counting signed compositions, absorbing the first position since $\log R=o(k)$. For each such list the local tests are independent in disjoint time slabs. The failure of every test costs the right side of (6), also after the union bound. These samples use clocks inside a fixed box about $p$ of radius $C_8 R$. Thus (4) at $p$ with a dyadic $r$ between $C_8 R$ and $2 C_8 R$ bounds this contribution to $J(h)$ by
$$
 C\exp(-c R h^2/\ell^2)\,J(C R).
 \tag{7}
$$

### What the redraw gives

At a passing $q$ use $S$ from the fast note for its actual chord. Conditionally on the old field the probability that a path on the chord using only clocks in the tube has score at least $F(\ell,z)+S-h$ is at least $e^{-1.1 b h}$. A path staying within the tube in that note uses clocks of its own stations, including the station at a jump on the side specified by the convention. Thus it only uses the indicated clocks. Excluding item 2 leaves conditional probability at least $e^{-1.2 b h}$. Write primes for the new diagram. Both old witnesses are still strict, by time order, and the new routes from them have total at least
$$
 U+S-C_9 h
 \tag{8}
$$
for a fixed $C_9$ from item 1 and the joining loss. Choose $M>C_9+C+10$. Also $U'\le U+C_{10}\ell$. To check this last bound use any new path above $U$. It visits the tube and has at most $C\ell$ marks between first and last use by the added word test, with $C_{11}$ fixed large. On $\mathcal G_q(h)$ apply variant 2 of the orientation argument with a dyadic scale between $\ell$ and $2\ell$, treating the short alteration as the time from its first to last use, with the word bound just added. A segment of length $D_0$ times that dyadic scale covering the change has an old substitute and the new segment costs at most $C\ell$ marks by the same reasoning as in (4). It fits in $[0,T]$ since $R\gg\ell$ and this part of the path is in the indicated band. This gives the upper bound on $U'$.

Any route above $U+S-(C_9+3)h$ must use a changed mark. Between its first and last uses of such marks the duration must be at least $C_* h$. Indeed if it were shorter, the word bound in item 2 and the same substitution at scale $C_{12} h$ about the first use would give a total at most $U+C_{13}h$. Since $S/h\to\infty$ this is impossible. For this substitution we need the regularity at the integer point within one in the time coordinate of that first use. We include all integer times up to $j+2R+\ell+2$ in the offset list in part 2, and increase its spatial size by a fixed factor. This only changes $C_3,C_4$ and the number of offsets by a constant factor. Use the old regularity there for variant 2, with all altered uses in the short interval and the new path unchanged outside it. Integer clocks at the first and last points have spatial positions differing by at most one from the states of the path immediately before and after them. The old comparison therefore uses the $h+2$ allowance in item 1. For duration at least $C_* h$, replacing between those extreme uses gives the inequality
$$
 S_{\mathrm{middle}}\ge F(l,d')+S-Mh
$$
on the new middle by item 1, since the old route is worth at most $U$. Thus two routes above the threshold cannot have opposite strict prefixes that both last beyond $s+\ell$. Such prefixes would use disjoint marks on those two middles, contrary to item 2.

### Counting

For each integer $m\ge1$ in any diagram, consider contact centers $p'$ with two strict witnesses within $h$ of $p'$ extending to totals at least $U-m$. Mark such a center if its time is within $4R$ of the latest center time for this test and the local word bound for visits in the square of radius $10R$ about the center over lengths up to $10R$ is at most $C_{14} R$. This latter bound can be required in the changed diagram at $p$. Indeed the old test at $p$ gives the word bound on unchanged portions of such a path, and between extreme uses of the tube the whole new portion has at most $C_{11}\ell$ marks. For unchanged portions use the old tests at a sufficiently large fixed multiple of $R$, also when a portion starts or ends in the tube. Choose $C_{14}$ accordingly.

On success take $m=\lceil U'-U-S+C_9 h\rceil+1$, a positive integer by (8), at most $C_{15}\ell$. Then $p$ qualifies in the new field by (8). Any qualifying center of time more than $4R$ later would contradict the disjointness conclusion, since both of its witnesses would be strict beyond $s+\ell$ and their total threshold would exceed $U+S-(C_9+3)h$. Thus $p$ is marked.

For a fixed $m$, lag and diagram, all marked centers are within $4R$ of each other in time. At a common earlier cut, taken $h+1$ before the earliest of them or at time zero if this is negative, each center has its two strict prefixes represented within distance $C R$ of its station by the imposed word bound. The common cut can be taken before the jumps if necessary. The order of strict labels on that cut forces the stations of all these centers to differ by at most $C R$. Thus there are $O(R^2)$ marked centers. The range of lags has length at most $2m$ because $|c-(U_1-U_2)|\le m$ for the test with allowance $m$. Summing the integrated count over $1\le m\le C_{15}\ell$ costs $O(R^4)$.

For any given old center there are only $O(R^3)$ possible choices of the location and chord for the redraw. A fixed one preserves the unconditional law. Sum over those choices, dropping old conditions on success, and divide by the lower bound on the success probability. This bounds the good contact contribution by $C R^7 e^{1.2 b h}$. The old centers with $T-4R<j\le T$ and regularity at $p$ have integrated count at most $C h R^2$ by the same order argument using the earlier cut at $\max(0,T-5R)$. This includes small $T$.

## 4. Closing the bound

Combining the preceding estimates gives
$$
 J(h)\le e^{C_{16} b h}
       +C e^{-c R h^2/\ell^2}J(CR)
       +C R^2\sum_{r\ge h,\ r\ {\rm dyadic}} e^{-c\delta_r^2 r}J(C r).
 \tag{9}
$$
The argument works for any $N\ge T$ and the indicated offers. At fixed $N$ and fixed data, put $H=\max(1,\sup_{h\ge m_N} J(h)\exp(-K h/(\log h)^{a_0}))$, finite by the crude bound, with $K>2C_{16}+2$ fixed. In the middle term substitute the bound by $H$. It becomes $o(1)H$ since $(\log R)^{a_0}\asymp (b h)^{a_0}$ and we take $2\xi<a_0/2$. In the last term, for indices where $\delta_r=(\log r)^{-\beta}$ substitute the same bound since $2\beta<a_0$. For the other indices use $C(N+r)^C$ from the crude bound. Indeed there $r\ge\log N(\log r)^{10\beta}$, and $\delta_r^2 r=r^{4/5}(\log N)^{1/5}$ absorbs $\log(N+r)$ and $\log R$ uniformly for $r\ge h\ge m_N$ in the first case whenever $h$ is comparable to or smaller than $\log N$. If $h$ is much larger than $\log N$, one need not use (9) on such terms. We make this point explicit in the next paragraph.

For (9) it suffices to work at $h$ satisfying
$$
 C(N+h)^C>\exp(Kh/(\log h)^{a_0}).
$$
For the others the weighted bound is already one. In this range $h/(\log h)^{a_0}\le C'\log N$ for large $h$ and hence $\log R\le C''\log N$. Thus the crude bound at all indices using the second branch of $\delta_r$ is absorbed with a fixed fraction of the exponential left for summation. The remaining indices have a geometric tail after increasing $h_0$ since $\log R=o(h/(\log h)^{2\beta})$. Taking $h_0$ large gives $H\le 1+H/2$, proving (1).

**Proved consequence.** For any fixed $C_0$, contacts with allowance $C_0 h$ and a failure of $\mathcal G_p(h)$ have integrated count at most
$$
 C \exp(-c h/(\log h)^{2\beta})+ C\exp(-c h^{4/5})
 \quad(h\ge m_N).
 \tag{10}
$$
Use (5) starting at $C_0 h$ (increasing $C_0$ if needed), and for smaller failing radii apply (4) at the next dyadic above $C_0 h$ with their union as the event, on regularity at higher radii. For the first branch of $\delta_r$ use (1), for the second the crude bound as above, this time without any factor of $R$. The same bound applies for an additional locally tested event of conditional probability $C e^{-c h}$ in a square of radius $C_0 h$, by (4) and (1), first excluding failure of the required regularity. In (10) we sum expectations, which is sufficient for a union bound.


