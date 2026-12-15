# A rate estimate from near equality in independent slabs

**Proved in these notes.** In the notation of [the fast crossing estimate](fast.md), on every compact interval of interior velocities, for every fixed $J>0$ and all sufficiently large $s$,
$$
 I_v(1/s)<s^{-1}(\log s)^{-J}
 \tag{1}
$$
uniformly for rational $v$ in the interval. This applies to every fixed lateral reward $a\in[0,1]$, including zero and one, and to both time orientations. The extra powers in (1) remove the time-dependent cutoff in [the contact estimate](contacts.md) at **all** admissible slopes. By convexity and applying (1) at $s/2$ with exponent $J+1$, the secant bound (1) in the fast crossing estimate follows with exponent $J$.

The ingredients for this argument are the preliminary width estimates with logarithmic losses, the bounded sweep inequality with its logarithmic loss, and the contact bound with cutoff $\log N/(\log\log N)^4$. In particular this proof does not use a power lower bound on curvature, any uniform estimate on the variance per unit distance or any part of the argument in [the activity note](activity.md). We use a finite version of the question about zeros in Armstrong's [planar proof](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). If exceeding the shape is costly, a common plane almost bounds every score. We show that somewhere a whole fixed pair of endpoints has a score very close to this plane with probability very close to one. The exchange inequality for paths then contradicts even the preliminary lower bound for a rectangle of scores.

## 1. An improvement with small probability

Here we use broadcast clocks. Take $N=n$ large, time horizon $n$, initial offers supported in $[-n^4,n^4]$, a terminal offer as in [the contact note](contacts.md) with slope in a fixed compact subinterval of $\mathcal D$, and the ordering of families there. Use [the outward comparison](outward.md) with $K=2$, translating the first family to the left by an integer $m$. Write
$$
 L=\log n,\qquad r=\lceil L/(\log L)^4\rceil .
$$
There is a fixed $C$ such that for $m=\lceil C r\rceil$ the following holds. On the switch event in that comparison with all the stated initial separations at least $n^{1/4}$, up to an exceptional event of integrated lag mass at most $C e^{-c r^{4/5}}$, the conditional probability of increasing the optimum by at least one is at least
$$
 \exp(-C' r\log r)=n^{-o(1)}.
 \tag{2}
$$
The coupling always preserves or increases the optimum. Both orders of size in this statement matter. The exceptional mass is smaller than every inverse power of $L$ and the success probability is larger than every inverse power of $n$.

**Proof.** Use the proof of the outward comparison up to the test on the separation of clock times, with $r$ as above, then $S,D,m$ sufficiently large fixed multiples of $r$ successively. The regularity cost follows from (10) of the contact note with the unconditional exponent and cutoff. The word test at the switch ensures there is time at least $D$ before it. The two connections to and from the station in the gap use at most $C_1 r$ old marks in a square of radius $C_2 r$ about the integer switch location, with constants as in that proof. Enlarge the square by a fixed factor to include all neighboring columns and shifting time boundaries in the connections.

We replace the minimum gap test as follows. With probability at least $1-C e^{-c r}$ at a prescribed square all the following hold.

* There are at most $C_3 r^2$ marks. The product of any at most $C_1 r$ distinct consecutive time gaps, including gaps at the ends of the square, each capped at one, is at least $\exp(-C_4 r\log r)$.
* No two distinct marks have time difference within $e^{-r}$ of $D,S,(1-\delta)S$ in absolute value, with $\delta$ as in the outward comparison.

Indeed use a Poisson upper tail and the second factorial moment bound for the count and pair tests. Conditional on the count $k\le C_3 r^2$, the gaps divided by the side length are uniform on the simplex of $k+1$ parts, by the density of order statistics. For any specified $j\le k$ of these normalized gaps, their joint density is bounded by $k^j$ by integration over the remaining simplex. The negative one-half moment of their product is therefore at most $(2k)^j$. This also bounds the same moment for the actual capped gaps. For a product of all $k+1$ gaps drop a largest gap, paying at most a further factor $(k+1)^{3/2}$ in the bound by choosing that gap and using its deterministic lower bound in normalized units. Markov's inequality and the union bound over at most $(C_3 r^2+2)^{C_1r+1}$ choices give the claim with a sufficiently large $C_4$. The additional-event assertion after (10) in the contact note pays for this failure at the chosen center.

For every fresh mark required in place of an old one, take an interval before the old mark as in the outward proof, using the preceding time gap capped at one and further shortened at any intervening moving time boundary. At most three gaps are shortened by the boundaries at $t-D,t-S,t-(1-\delta)S$, where $t$ is the time of the switch mark. Each shortened gap is at least $e^{-r}$. The windows can thus be chosen with product of lengths at least $\exp(-C_5 r\log r)$ and all the old ordering and request properties. For length $l\le1$ the probability to get a mark is at least $l/2$. In the waiting interval the cost of the required $O(r)$ vertical marks in time $\delta S\asymp r$ is at worst $\exp(-C_6 r)$, by dividing into equal subintervals. This proves (2). The argument uses no rate estimate beyond the first, unconditional one in the contact note.

## 2. A common bound if (1) fails

Suppose (1) fails along a sequence $s\to\infty$. Allow $v$ to vary. Define $J_0(w,u)$ for rational $w$ and real $u$ by taking the rate as in the fast crossing estimate with displacement per time $w$ and score per time $u$. Here $w$ can be arbitrary. The rate is finite and locally bounded above, since one can require a bounded number of prescribed marks per unit time on compact sets of the two parameters, allowing sufficiently short slots. It is nonnegative and rationally convex in the pair by concatenation on common multiples. Thus it extends to a finite convex function on the plane. To see the continuity used here one may first restrict to rational pairs, using bounded secants on compact subsets, then squeeze the real second coordinate by monotonicity. For rational $w$ in $(-1,1)$ we have $J_0(w,f(w))=0$ by the rough shape bounds and continuity. The two clock conventions have the same rate, by time reversal and reflection of a path at fixed endpoints.

Take a supporting affine function of $J_0$ at $(v,f(v)+1/s)$ and write its gradient as $(-p\lambda,\lambda)$. Testing at $(v,f(v))$ gives $\lambda\ge(\log s)^{-J}$. Testing at all $(w,f(w))$ in the interior gives
$$
 f(w)\le f(v)+p(w-v)+1/s,\qquad
 f(v)-p v\le b(p)\le f(v)-p v+1/s .
$$
Here use continuity and the dual representation, or approach endpoint contacts from the interior in the supremum defining $b$. Two fixed secants first bound $p$ and then shrinking secants give $p-f'(v)=o(1)$ uniformly. The slopes $p$ therefore stay in a compact subset of $\mathcal D$. Write
$$
 A(x,y;t)=K_t(x,y)-t b(p)-p(y-x).
$$
At every integer duration $t\ge1$ the finite probability is bounded above by the limiting rate estimate, by repeating that block. In particular
$$
 P\{A(x,y;t)>t/s+h\}\le e^{-h(\log s)^{-J}}\qquad (h\ge0).
 \tag{3}
$$
This is uniform over all integer positions, including velocities outside the shape domain. A change of the starting time leaves the estimate unchanged.

Let $W_t=w_t(p)$ from [the width note](width.md), $Q_t=\sqrt{W_t}$, and choose an integer $n\in[1,\lfloor s\rfloor]$ maximizing $Q_n/n^{1/10}$. Then $s^{1/4}\le n\le s$ for all sufficiently large $s$. Indeed $Q_{\lfloor s\rfloor}\ge c s^{1/4}(\log s)^{-C}$ and $Q_t\le\sqrt{2t}$. Write $W=W_n$, $Q=Q_n$ and $L=\log n$ as above. We have
$$
 W\ge n^{2/5},\qquad
 (t/n) W\le W_t,\qquad Q_t\le(t/n)^{1/10}Q\quad (1\le t\le n,\ t\text{ integer}).
 \tag{4}
$$
For $n\le t\le2n$ we have $W\le W_t\le2W$. Every use below of high probability means with error at most $\exp(-c L^2)$ unless otherwise stated. By (3) on any fixed polynomial box, simultaneously for all pairs, integral starting times and durations in $[1,2n]$,
$$
 A(x,y;t)\le P_0:= L^{J+4}.
 \tag{5}
$$
We shall use positions of size at most $n^6$.

Choose any $v_p\in-\partial b(p)$. By (8) and (10) of the width note there is a fixed exponent $C_0\ge 10$ such that with high probability on the same box
$$
 \begin{split}
 A(x,y;n)&\ge - L^{J+10}
 \quad\Longrightarrow\quad |y-x-n v_p|\le L^{C_0} W,\\
 |A(x,y;t)|&\le L^{C_0} Q_t
 \quad\text{if } |y-x-z_t|\le W_t/4,\quad n^{1/2}\le t\le2n .
 \end{split}
 \tag{6}
$$
Here $z_t$ is the midpoint in displacement coordinates of the sublevel $t\{\psi_p\le Q_t/t\}$ of length $W_t$. For broadcast scores the simultaneous assertions for specified slabs follow by reflection and reversal, using the original width estimates and a polynomial union bound if needed. The first assertion for paths with this high a score also confines their velocities to a fixed compact subset of $(-1,1)$ by the two exterior slope tests proved in part 1 of the velocity note. Fix $P_1=L^{J+8}$.

## 3. High scores on both sides of a cut

In two successive independent slabs of duration $n$ consider the event of a path joined at some column of $[0,\lceil W\rceil)$, with both centered scores at least $-P_1$ and with both individual displacements within $L^{C_0} W$ of $nv_p$. Its probability is at least $L^{-C_7}$ for a fixed $C_7$.

**Proof.** Use $k=n^2$ consecutive slabs and a path from zero with total centered score at least $-k$. Such a path exists with probability tending to one by the rough estimate at duration $kn$ and a contact velocity. All its positions are in the polynomial box with probability tending to one by the word bound. Use (5) and (6). At most $k(P_0+1)/P_1\le 2k L^{-4}$ of the individual slab scores are below $-P_1$. At successive cuts record the cell index of the column in cells of length $\lceil W\rceil$, with origin $\lfloor j n v_p\rfloor$ at cut $j$. Good steps change the index by at most $C L^{C_0}$ and arbitrary steps have at most $C n^6$ possibilities. There are at most $\exp(C_8 k\log L)$ lists, by choosing a bad subset and then successive increments. At least $k/3$ of the disjoint consecutive pairs of steps starting at even cuts have both steps good, for large $n$. On a fixed list the tests of joining in the prescribed middle cells are independent on these pairs, with the same probability by integer translation. A union bound over lists and subsets gives the lower bound, taking $C_7>3 C_8+10$.

Fix positive exponents $B,A_0$, to be chosen later, with $A_0>B$. Partition the middle cell into $\lceil L^{A_0}\rceil$ subintervals of as nearly equal length as possible. By independence of the slabs, for at least one of these intervals a **single** slab has probability at least
$$
 c L^{-(C_7+A_0)/2}
 \tag{7}
$$
of such a high passage with the relevant endpoint in the interval. Indeed the sum of the products of the two probabilities over the subintervals dominates the joining probability. Choose the larger of the two probabilities for a subinterval whose product is at least the average lower bound. We can take the interval on the starting side for broadcast clocks, at cost at most two units of score and bounded rounding in intervals. For an ending interval reverse time and reflect space to get ordinary clocks with the interval at the start and the same centered scores. Then under the same clocks a chronological list of ringing columns can be used in the broadcast convention by starting at its first column and taking a stay at the last clock. The positions at the two ends change by at most one, the reward by at most one and the affine centering by $O(1)$, since $p$ is bounded. Accordingly use $-2P_1$ and enlarge the intervals by one. This change also handles an empty list, for which no change is needed.

By translation we may center the chosen interval $I$ to within one of zero. The opposite endpoints are in an interval about $nv_p$ of length at most $C L^{C_0} W$. Cover that interval by intervals of length $W/L^B$. We obtain one interval $Y$ centered at $y_*$ such that
$$
 P\{\exists x\in I,y\in Y:\ A(x,y;n)\ge-2P_1\}
 \ge L^{-A_0/2-C_9-B},\qquad |I|\le 3 W/L^{A_0},
 \tag{8}
$$
with $C_9$ depending only on $C_7,C_0$. Here and below an interval in such a test denotes its integer points. Its length and number of points differ by at most two. All the exponents $B,A_0$ are fixed before sending $n$ to infinity.


## 4. From one interval to a prescribed pair

For any fixed $B,E>0$ there exists a deterministic $y_*$ such that
$$
 P\{\exists |x|\le 4W/L^B,\ |y-y_*|\le4W/L^B:\ 
           A(x,y;n)\ge-2P_1\}\ge1-L^{-E}.
 \tag{9}
$$
This is asserted on the sequence under (3), for all sufficiently large indices. The choice of $y_*$ and of $A_0$ in (8) can depend on $B,E$.

**Proof.** Use (8). Translate $I$ by integers of absolute value at most $W/L^B$, choosing disjoint intervals $I_i$ with gaps at least $W/L^{A_0}$ and count $k'\ge c L^{A_0-B}$. Use a common enlarged terminal interval $\widetilde Y$ of radius $2W/L^B$ about $y_*$. With $\theta=n^{-1/10}$ define
$$
 S_i=\max_{x\in[-n^4,n^4],\,y\in\mathbb Z}
  \{A(x,y;n)-\theta\,\operatorname{dist}(x,I_i)
              -\theta\,\operatorname{dist}(y,\widetilde Y)\}.
$$
Each event $F_i=\{S_i\ge-2P_1\}$ has probability at least $p_0=L^{-A_0/2-C_9-B}$, since the enlargement includes all translated targets. Choose an optimal path measurably for each test. On (5) and the word event confining the paths from this polynomial box to $[-n^6,n^6]$, occurrence implies that its ends lie within $3P_1/\theta$ of the prescribed intervals. In particular a single such hit suffices for (9).

For $I_i$ left of $I_j$, the probability of both hits and of an intersection of the chosen paths is smaller than $L^{-D}$ for **every** fixed $D>0$, for large $n$. To verify this, integrate over the lag $c$ of the second test relative to the first, on the deterministic interval $[-5P_1,5P_1]$. For the event under consideration, imposing also (5) and the word test, every lag in
$$
 S_i-S_j-2<c<S_i-S_j-1
$$
is in this interval and gives the first test the win. The first path is strict along its whole length. The second starts at a strict second offer since the penalty from the other interval is much larger than $5P_1$ there. All starts with strictly winning first offers are at least $n^{1/4}$ from this second start, by the same distance comparison and $W/L^{A_0}\gg n^{1/4}$. The ordering condition follows from monotonicity of the difference of the two distance functions. At an intersection the second path reaches a station of strict type one. All its prefixes maximize for its own family, and it scores within two of the optimum. Thus (2) applies with integrated exceptions as there.

On the other hand the expected gain at each lag is at most $2\theta m+O(n^{-10})$. Indeed in the new problem the first family's initial and terminal offers are translated left by $m$, so their affine changes cancel and the remaining two changes are at most $\theta m$ each away from the artificial starting boundary. For the newly allowed starts at that boundary the initial penalty alone is at least $\theta n^4/2$ while a stay at a start near $I_i$ gives a deterministic lower bound $-C n$ for the objective. The word bound from the extra starts, including its moment bound on the exceptional event, gives the stated negligible error. The second family's offers are unchanged. The coupled new diagram has the original law. Integrating the upper bound and comparing with (2) proves the asserted intersection estimate since
$$
 P_1\theta m \exp(C' r\log r)=n^{-1/10+o(1)} .
$$
Only the lower bound for a single lag interval of length one was needed. The exceptional lag mass is added to the upper bound on the probability, with no division by the success probability.

Hit events are increasing. When the two chosen paths have no common state they use disjoint marks under broadcast clocks, as each used mark requires its source. The disjoint product bound therefore gives for all distinct indices
$$
 P(F_i\cap F_j)\le P(F_i)P(F_j)+L^{-D}.
$$
One may restrict the word boxes first, use the time-grid approximation of the fast crossing note for the increasing tests and then increase the boxes. Their score and distance thresholds depend only on the list and its endpoints. The variance of the hit count is at most its mean plus $(k')^2 L^{-D}$. Chebyshev bounds the probability of no hit by
$$
 (k'p_0)^{-1}+L^{-D}/p_0^2 .
$$
Taking $A_0/2>2B+C_9+E+5$, then $D>A_0+2C_9+2B+E+5$, proves (9).

## 5. Ending the contradiction

Fix $d>2C_0+10$, write $M=\lceil L^d\rceil$, and choose $e>10(d+C_0+5)$. Take $B>e+5$, $E>2d+10$ in (9), $t=\lfloor n/L^e\rfloor$, $N=n+2t$. By (4), $W_t\ge W/(2L^e)$ and $Q_t\le Q L^{-e/10}$. Attach a slab of duration $t$ on each side of the slab in (9). A connection from a prescribed start to the first station there and another from the last station there to a prescribed end may use displacements within $4W/L^B+2$ of $z_t$. Use nearest integers to $-z_t$ and $y_*+z_t$ at the two outside faces. Thus by (6) and translation there is an integer $a_*$ such that
$$
 P\{ A(0,a_*;N)\ge -Q/M\}\ge1-2 L^{-E}.
 \tag{10}
$$
In fact $2P_1+2L^{C_0}Q_t\le Q/M$ for large $n$. By the exterior slope tests used in (6), $a_*/N$ stays in a fixed compact subset of $(-1,1)$. 

Let $b_*$ equal either $z_N+W_N/8$ or $z_N-W_N/8$, choosing the one farther from $a_*$. For every integer $j$ with
$$
 |a_*+M j-b_*|\le W/32
 \tag{11}
$$
consider in a common slab of duration $N$ the $M$ pairs
$$
 (l j,a_*+(l+1)j),\qquad 0\le l<M .
$$
All positions are inside the polynomial box, and $j$ has one fixed nonzero sign. By the ordered exchange inequality,
$$
 \sum_{l=0}^{M-1} A(lj,a_*+(l+1)j;N)
 \ \ge\ A(0,a_*+M j;N)+\sum_{l=1}^{M-1} A(lj,a_*+l j;N).
 \tag{12}
$$
Indeed the pairs on the left match ordered starts to ordered ends, and one can sort the pairs on the right by exchanges at meetings. This also proves the inequality for $j<0$, when both lists are in decreasing order. If the right side is finite, every required left route exists. Affine terms agree in total. With probability tending to one uniformly in $j$ the right side is at least $-C Q L^{C_0}$ by (6), (10), (11) and a union bound. The individual terms on the left are at most $P_0$ with high probability by (5). Hence for a fixed sufficiently large $C_{10}$ at most $M/20$ of them can be below $-C_{10} Q L^{C_0}/M$, on this event. By translation and averaging, for each prescribed displacement $a_*+j$ in this interval
$$
 P\{|A(0,a_*+j;N)|\le C_{10} Q L^{C_0}/M\}\ge0.9 .
$$
The displacements form an interval of length at least $c W/M$ with velocities in a fixed compact subset of the interior, since they are between $a_*$ and the middle part of the sublevel, up to rounding. Take three windows of starts and separated ends of lengths $c' W/M$ with all displacements in it. For broadcast scores the [local sweep inequality](local-sweep.md) follows by reversal, using a single end window and two subwindows on the other side if needed. Use either $\lambda=0$ or the allowed positive $\lambda=c/\sqrt{\log N}$ in that estimate, taking the larger absolute value of $p+\lambda$. For $0<a<1$ the fixed positive choice there also suffices. We obtain
$$
 C_{10}^2 Q^2 L^{2C_0}/M^2\ge c W/(M L).
$$
Since $Q^2=W$ and $d>2C_0+10$, this is impossible. This proves (1).

**Dependence of the result.** The contact bound used in part 1 was the one with exponent $1/40$, so the implication to exponent $200$ from (1) here is not circular. The logarithmic loss in the sweep estimate occurs only in the last inequality. The slope interval in this argument can contain zero.

