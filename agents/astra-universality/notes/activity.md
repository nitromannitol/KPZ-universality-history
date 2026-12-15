# Positive probability of beating the shape

**Proved under the estimates verified in the preceding notes.** We work on a compact interval of velocities with supporting slopes in one of the open sets of [the shape note](shape.md), with a small enlargement. For the two limiting rewards this assumes that the slope stays away from zero. Everything in this note also applies to other compact slope sets on which the same estimates have been verified, including the outward comparison and a lower bound as in (5) below.

Write $Q(t,v)=Q_1(t,v)$ in the notation of [the point estimate](point.md). For $t\ge s\ge t_0$,
$$
 c(t/s)^{1/10}\le Q(t,v)/Q(s,v)\le\sqrt{t/s}.
 \tag{1}
$$
For every fixed $M<\infty$ and all sufficiently large $t$, uniformly on the compact set,
$$
 P\{K_t(0,\lfloor tv\rceil)\ge t f(v)+M Q(t,v)\}\ge c_M>0 .
 \tag{2}
$$
Here and below nearest-integer rounding can be replaced by either adjacent choice. In particular the variance with the cap of the point estimate is comparable to $Q(t,v)^2$. The arguments in this note apply both to ordinary and broadcast clocks. We use the compactness, projection and covariance arguments of [Armstrong, planar.tex, from $\texttt{w:cheap}$ to $\texttt{q:compare}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). We give the checks for the clock system. Scores here increase in the environment.

## 1. Estimates to be used

Put $Q=Q(n,v)$, $W=Q^2$, $u=W/n$, $p=p_v(u)$, at large real $n$. Use reduced scores
$$
 B=\frac{S-\tau f(v)-p(z-v\tau)}Q
$$
for paths of duration $\tau$ and displacement $z$. Time has unit $n$ and the transverse location $X(s)-vs$ has unit $W$. At $v+xu$, for $|x|\le1$ the shape error per unit time in the new units is bounded in absolute value by $|x|$, by (1) in the scale note and concavity. For $|x|\ge1$ the error is at most $-|x|$. We have $n^{c_0}\le W\le n^{1-c_0}$ for some $c_0>0$ by the point note and the power bound (1) in the shape note. For the upper bound use $g_v(u)\ge c u^{1+1/\alpha}$ and $g_v(u)=\sqrt{u/n}$. Also $|p-f'(v)|\le1/Q$.

By (6) and (4) of the point note and scale comparability there, for any fixed unit entry cell, over all pieces in a time interval of length $n$ starting in that transverse cell,
$$
 B\le Z_i-c\,\operatorname{osc}(X(s)-vs)/W,\qquad
 P(Z_i>a)\le C e^{-c a},\quad a\ge1 .
 \tag{3}
$$
Here the $Z_i$ can be chosen in the slab, with constants independent of the cell index. Indeed $W_1(n,p)\asymp Q$, $w_1(n,p)\asymp W$, every contact for $p$ differs from $v$ by at most $C W/n$, and the intercept change costs $O(Q)$. Use also the reverse estimate. The estimate extends with constants depending on $H$ to durations up to $H n$ for any fixed $H\ge1$. For instance cut into unit slabs, and take in each slab over all cells the maximum of the errors $Z_j-\epsilon|j-i|$ for a small fixed $\epsilon<c/(4(H+1))$. This has exponential tails by summation. The terms involving indices are absorbed by the total oscillations of the successive pieces. The supremum is restricted to paths in the given time interval. Test only the number of slabs needed.

Use first a sequence of scales satisfying
$$
 Q(s,v)\le C_*(s/n)^\rho Q(n,v)\quad(t_0\le s\le n),\qquad \rho=1/10.
 \tag{4}
$$
At these scales the following connections are available with reduced negative part bounded by $C_{C_*}\tau^\rho$ in second norm, for any fixed $0<\tau\le1$ and all sufficiently large $n$ depending on $\tau$. From a given point to every station in a cell of width $\tau W/8$ centered on velocity $v$ at duration $\tau n$, or from every such starting station to the given end, take the worst negative part, using a cap of order $n$ for absent routes. The probability of any required absence tends to zero.

Here are details. For a prescribed pair at duration $s$ and within $\tfrac12 s W/n$ of $sv$, the error in the plane is at most $C s Q/n$. At its actual velocity $y$, the symmetric scale is at most $C(Q(s,v)+\sqrt{s|y-v|})$ by the triangular-weight comparison (6) of the scale note with the same time on both sides. Use the point estimate (2) there as proved in the point note, with any fixed moment $P>40$. For the cell use the dyadic gathering construction in part 5 of the strip note, as follows. Reserve half the time for the long central connection. In the remaining half assign to dyadic intervals of the cell a time proportional to their size, up to the bottom level where the time per edge is between $C_1\log n$ and $2C_1\log n$. Move the centers by the slope $v$ as in that construction. One explicit choice is to regard the cell as a real interval, bisect it exactly, and use at depth $j\ge1$ time $\tau n\,2^{-j-1}$ to join parent to child. At the last depth $J$ use the remaining $\tau n\,2^{-J-1}$ to reach all actual stations. The width per child is $\tau W\,2^{-j}/8$, so the ratio to the allotted time is at most $u/4$, also for the last residual step. Rounding adds at most two columns. If that error dominates, use nearest admissible velocities before rounding and the same fixed-pair estimate with an extra $C$ in the scale by the triangular-weight inequality. More precisely the shape centering then costs at most $C+C s Q/n$ by the supporting slope bound, and $\sqrt{s|y-v|}$ gains only a constant. For the last few levels one can stop earlier at $J$ with $2^J\asymp\tau W$, so each leaf contains a bounded number of stations and all durations are at least $c n/W\gg\log n$. We use this earlier stopping. The $2^j$ maxima cost at most a factor $C 2^{j/P}$ at each level. The sum of the terms $C(\tau 2^{-j})^\rho Q\,2^{j/P}$ is at most $C\tau^\rho Q$, and the $O(W^{1/P})$ rounding sum is negligible. A missing edge has exponentially small probability in $n/W$ and the polynomial number of edges and cap are harmless. This proves the connection estimate. In all uses with fixed durations and fixed cells it may be imposed in a sufficiently large fixed transverse window, losing an arbitrarily small fixed probability by (3) and the bound on the concatenated scores.

Finally, on a rectangle of two spatial endpoint intervals each of length $\ge l$, with $n^{c_1}\le l\le C n$ for fixed $c_1>0$, displacement velocities in the compact set and $|d'-f'(v)|=o(1)$, we will use
$$
 \left.
 \begin{array}{l}
 P(|K_n(i,j)-b'n-d'(j-i)|\le H)\ge0.95
 \quad\text{at every prescribed pair},\\
 H\ge1,\quad |b'|\le C
 \end{array}
 \right\}\quad\Longrightarrow\quad H^2\ge c l .
 \tag{5}
$$
For the indicated slopes this follows from the [localized sweep inequality](local-sweep.md) using two separated subintervals of the ending interval, with fixed $\lambda$ or zero. It also holds for broadcast by reflecting and reversing, exchanging the two endpoint intervals. In this note (5) is used only for $l\asymp\epsilon W$ with arbitrarily small fixed $\epsilon$ and constants uniform in $\epsilon$.

## 2. Excluding a common upper bound

We claim that on any sequence $n\to\infty$ satisfying (4), some subsequence admits fixed rational $h>0$ and $\delta>0$ on which (2) holds at $hn$ with gain $\delta Q(n,v)$ and probability at least $\delta$. It suffices to use broadcast clocks. At a fixed time and single pair reversal and reflection give the same score law as for ordinary clocks.

Suppose instead that every such rational central path has probability tending to zero for every positive fixed gain. Use compactness of the hypographs of the reduced crossing scores on the two faces at time difference $h n$, with points $(x,y,b)$, where $x,y$ are transverse coordinates and $b$ may be decreased from the achieved score. Use integer stations and omit missing paths. Adjoin the point at infinity in the one-point compactification and pass to distributional limits of these random compact sets for all rational $h>0$ at once by diagonal selection. We use independent copies for consecutive slabs. Equivalently, in a Skorokhod coupling for any finite number, every finite limit of points belongs to the respective limit and every limit-set point is approximable. The limiting scores $B_h(x,y)$, possibly $-\infty$, are upper semicontinuous and locally bounded above by (3). Indeed the positive maximum over each compact set is tight, and vertical downward closure passes to the limit. We also have (3) for limiting scores between the two faces, in terms of $|x-y|$ with changed constants, by slightly enlarging the entrance cells before passing to the limit. In this argument all upper face locations use the common frame $X(s)-vs$.

The limiting law is invariant by simultaneous spatial translation of both arguments, by rounding a fixed shift in units of $W$. It is invariant under $(x,y)\mapsto(-y,-x)$: reversal and reflection exchange the two clock conventions, and under a common Poisson diagram they give hypographs at vanishing distance on bounded windows. Indeed the same sequence of marked columns can be used, starting with a stay rather than the first hop and ending with a stay rather than the last hop as necessary. More explicitly, in the ordinary convention a nonempty mark list $i_1,\ldots,i_m$ has hops or stays from the initial station to $i_1$ and successively to $i_m$. Under broadcast use start $i_1$, move from $i_j$ to $i_{j+1}$ at the $j$th mark, and stay at the last. This changes the initial station by at most one and reward by at most one. Conversely for a broadcast list start at $i_1$ and use the same positions in the ordinary convention, changing the final station by at most one. Waiting paths are identical. The centering difference is $O(1/Q)$. This proves the claimed invariance. Positive association of hits of compact sets, and also of misses, follows by approximating the hit indicator by decreasing continuous functions of distance to the hypograph. Distances are nonincreasing under adding marks. Pass through weak convergence, including the point at infinity. The same assertions apply after subtraction of a continuous linear form.

As in Armstrong's proof of $\texttt{n:support}$ there is a single $q\in[-1,1]$ with
$$
 B_h(x,y)\le q(y-x)\quad\text{for all }x,y
 \quad\text{almost surely, for all rational }h>0.
 \tag{6}
$$
Here is the argument in score notation. Collect pairs $(y-x,b)$ from finite points of all closed sets in the support of the respective limit laws, with rational $h$. Every neighborhood of such a point is hit with probability bounded below along the sequence, and the same holds after simultaneous translation. No finite positive combination can have zero displacement and strictly positive score. Otherwise round down a large fixed integer multiple of its coefficients to integers and concatenate copies. For each copy use short connecting slabs of fixed rational duration $\tau n$ on both sides to impose exact endpoints, with displacement error at most $\tau W/32$ by choosing the hit neighborhoods small after fixing $\tau$. The two losses, bounded by $C\tau^\rho Q$ per copy with positive probability by part 1, can be made less than any fixed fraction of the positive total gain. The residual displacement from the integer rounding of coefficients is bounded independently of the multiple. Correct it with a fixed positive integer duration in scaled units, large enough for velocity error at most $u/4$. Its normalized cost is bounded with positive probability by the point estimate and the comparisons in part 1. All slabs are independent. Round intermediate columns and the last one only by bounded amounts. The resulting positive gain at a rational duration is impossible. Thus separation gives a common $q$. To obtain the specified range, at duration $H$ a large integer, the two displacements $\pm H$ have shape value $-H$ and errors in first norm at most $C\sqrt H$ in reduced units by the point estimate, the triangular-weight comparison and growth at most $\sqrt H$. So a supported score at each is at least $-H-C\sqrt H$. Sending $H$ to infinity gives $q\in[-1,1]$.

## 3. A meeting estimate in the absence of positive scores

Write $A_h=B_h-q(y-x)\le0$ for the putative limit in (6) and $A^n_h$ for the corresponding reduced discrete scores. Use the slab of length $n$. For compact intervals $I<J$ with positive distance, and a compact terminal interval $Y$, put
$$
 S^n_I=\max_{x,y}\{A^n_1(x,y)-M\,\mathrm{dist}(x,I)-M\,\mathrm{dist}(y,Y)\}
$$
and analogously for $J$, with fixed $M\ge10$. Initially restrict starting columns to $[-n^2,n^2]$. On the unbounded part the penalty and (3) make contributions negligible in probability, and in the integrated expectation comparison below. Indeed on cells indexed by $i,j$ the objective is at most $C_{I,J,Y,M}-(M-1)(|i|+|j|)+Z_i$. A central pair has moments of every fixed order after scaling and capping. The absence of that pair is exponentially unlikely and one can instead stay, with polynomial loss. In particular adding $m$ starting columns at a boundary of the finite allowed range, with $m$ fixed, changes the expectation by less than any fixed inverse power, uniformly for bounded scaled lags. The two maxima converge jointly to the corresponding limit suprema: restrict to compact windows using these tests and then use the two hypograph approximation properties. In the limit they vanish exactly on hits by a pair with $x\in I$ or $J$, respectively, $y\in Y$ and $A_1(x,y)=0$.

On the event that both discrete maxima lie in $[-\delta,\delta]$, the maximizing starts lie within distance $\mathrm{dist}(I,J)/8$ of the respective intervals, except with probability tending to zero in the successive limits $n\to\infty$, $\delta\downarrow0$. This is by (6), tightness of the maximizing locations and the penalties. We show the probability of an intersection of chosen maximizing paths on this event tends to zero in these limits. The offers at the initial face in original units have common linear part of slope $p'=p+q/Q$ and respective penalties in $x$. The difference of the offers is nonincreasing as a function of starting position. The common terminal offer has slope $-p'$ and perturbation with Lipschitz constant $M/Q$, as required. All terms independent of the endpoints can be put into both offers. Use the lag interval
$$
 Q(S^n_I-S^n_J)-2<c<Q(S^n_I-S^n_J)-1 .
$$
The first family wins, the second starts strictly in its own type and any maximizing path of the second family meeting the first winner changes type. Its prefixes maximize for the second family alone. Every strict first prefix starts a positive scaled distance to the left of this second start, by the penalties and the small lag, provided $\delta$ is sufficiently small. The [outward coupling](outward.md) applies with $K=2$ and this separation for every fixed $m$ sufficiently large. The strictness assertion at a meeting follows because a path maximizing the first total must be strict along its entirety, including the common state.

If the intersection probability were at least $\epsilon$ along such a subsequence, the integrated expected gain over $|c|\le3\delta Q$ would be at least $c_\epsilon>0$, for fixed $m$, by the outward comparison using exceptional integral $\epsilon/4$. In the coupled new diagram the first family starts are shifted left by $m$. The translated affine terms cancel and, apart from enlarging the starting set, the first offer and terminal term together change by at most $2M m/Q$ in original units. The global expectation at each lag therefore increases by at most $2M m/Q$ plus the negligible boundary contribution. Integrating yields $12 M m\delta+o(1)$, impossible upon taking $\delta$ small. This proves the intersection assertion.

## 4. Zeros in successive slabs

We include the compact-set argument to specify the independence being used. For a compact interval $Y$ let
$$
 Z_Y=\{x:A_1(x,y)=0\text{ for some }y\in Y\}.
$$
Hits by $Z_Y$ in disjoint compact intervals are pairwise independent events. In fact apply the preceding meeting estimate with the two discrete maxima above $-\delta$, taking $\delta$ through continuity values. Maxima above $\delta$ have vanishing upper limiting probability as $\delta\downarrow0$ by (6). Apart from vanishing probability the two witnesses use disjoint clock lists, so the disjoint product bound gives the upper product inequality. The events are increasing in the clocks and the deterministic restrictions and penalties cause no issue for grid approximation. The reverse bound is positive association.

Suppose no deterministic pair is a zero almost surely. Then each fixed $x$ has positive probability of not belonging to $Z_Y$. For every $y\in Y$ the probability that $A_1(x,y)<0$ is positive, hence some closed neighborhood is missed with positive probability by upper semicontinuity. Use a finite cover and positive association of misses. If some fixed $x$ were hit with positive probability, translations would give a sequence of distinct points tending to $x$ hit with uniformly positive probability using $Y+[-1,1]$ instead. Pairwise independence and the second moment bound force hits arbitrarily close almost surely, hence a hit at $x$ by closedness, a contradiction. Thus fixed points have zero hitting probability.

Moreover $Z_Y$ is locally finite almost surely. Cover a compact window by finitely many intervals each having positive miss probability by closedness. In one of them subdivide dyadically and count hit subintervals. These indicators are pairwise independent by approximation by separated compact subintervals, since endpoints have hitting probability zero. The probability of zero hits is bounded above by the reciprocal of the mean count when nonzero, by Chebyshev. Thus the means are bounded and the increasing counts have a finite limit almost surely. This proves local finiteness. Reflection and reversal give the same result for terminal projections. By independence no zero from one slab can join a zero in the next, by conditioning on the locally finite projection and exhausting by compact intervals.

On the other hand take a large even $k$ and cut a central maximizing path at each of $k$ independent slabs of duration $n$. The whole reduced score is at least $-C\sqrt k$ with probability at least $0.95$ by the point estimate and growth at most $\sqrt k$. For fixed $k$ the positions and individual scores can be restricted to a compact set with probability loss at most $0.05$ by (3) at fixed multiples. The correction by $q$ telescopes. Pass to independent limits by compactness, obtaining with probability at least $0.9$ a sequence $x_0=x_k=0$ with
$$
 \sum_{j=1}^k A_1^{(j)}(x_{j-1},x_j)\ge-C\sqrt k .
$$
The integer cell indices of every such sequence have total variation $\le C_1 k$ except on an event with probability vanishing as $k\to\infty$. Indeed for fixed indices the sum of the error variables in (3) has an exponential moment bounded by $C^k$ at a fixed small parameter by slab independence. For any $\epsilon>0$ sum exponential Markov over the signed steps using
$\sum_{m\in\mathbb Z}\exp(-c\epsilon|m|)<\infty$. With high probability every such sum of errors is at most $C_\epsilon k+\epsilon\sum|i_j-i_{j-1}|$, which proves the assertion by (3) and cancellation of the slope correction. The number of remaining lists is at most $C_2^k$ by the same exponential counting.

At least $k/3$ of the disjoint pairs of consecutive steps have bounded cell displacements by the variation estimate. All but $O(\sqrt k/\delta)$ of those pairs have both losses at most $\delta$ for any fixed $\delta>0$. But in any three closed unit cells with these bounded step sizes, the probability of two such joined steps tends to zero with $\delta$, by compactness, upper semicontinuity and the impossibility of joining two zeros. This is uniform by translation. Choose it smaller than $(4 C_2)^{-4}$. For large $k$ take $k/4$ of the pairs, and sum over lists and subsets by independence. The bound is at most $C_2^k 2^k (4C_2)^{-k}$, a contradiction. Hence a deterministic pair is a zero almost surely. By translation and closedness there is deterministic $a_*$ with
$$
 A_1(x,x+a_*)=0\quad\text{for every }x,\quad\text{almost surely}.
$$

## 5. A deterministic zero is too small

Put $\Phi(x,y)=-A_1(x,y+a_*)\ge0$. By the planar exchange inequality for scores, the cost $\Phi$ is superadditive along ordered spatial triples: $\Phi(x,z)\ge\Phi(x,y)+\Phi(y,z)$ for $x\le y\le z$ or $x\ge y\ge z$. Indeed apply the inequality to the two crossing pairs on the right of the Monge inequality for costs, one of which is the zero at $y$. Its validity in the limit follows by approximating those pairs simultaneously by hypograph points, exchanging at a meeting, and passing to limits, using the local upper bounds for the two exchanged scores. The assertion is immediate for an infinite cost on the left or repeated coordinates.

Choose $b\in\{-1/2,1/2\}$ with $|b-a_*|\ge1/2$, and $\sigma=\operatorname{sign}(b-a_*)$. The point estimate gives $E|A_1(0,b)|\le C$: fixed rounded scores have bounded moments by the scale comparisons, and every limit of their values is bounded above by the hypograph score. Subdivide the interval of length $|b-a_*|$ into steps of length $s$ and a remainder. Superadditivity and translation give
$$
 E[-A_1(x,x+a_*+\sigma s)]\le C s,\qquad 0<s<1/4 .
$$
Take a fixed small $\epsilon>0$. For the duration $(1+2\tau)n$ use intervals of starts of radius $\epsilon W$ about 0 and ends of radius $\epsilon W$ about $v(1+2\tau)n+(a_*+4\sigma\epsilon)W$. For a fixed rational $\tau>0$ sufficiently small compared with $\epsilon$, the point hypothesis in (5) holds with $H=C\epsilon Q$ after centering by $p'=p+q/Q$ and $b'=f(v)-p'v$. Here $C$ is independent of small $\epsilon,\tau$.

Indeed, along any sequence of pairs pass to limiting transverse positions. In the middle slab of length $n$ with probability at least $0.99$ there is a connection within $\tau W/32$ of the desired transverse positions at each end and with loss at most $C\epsilon Q$ relative to the corrected plane, by hypograph approximation and the preceding first moment. The two external connections of length $\tau n$ cost $O(\tau^\rho Q)$ with probability at least $0.99$ simultaneously by part 1, including the extra linear term. Take $\tau^\rho\ll\epsilon$. The reverse bound on the score follows from (6) on the longer slab by upper semicontinuity in the hypograph coupling. This sequential argument is uniform over the prescribed pairs. But (5) gives $C^2\epsilon^2 W\ge c\epsilon W$ with $c$ independent of $\epsilon$, impossible for small $\epsilon$. This proves the positive-probability assertion after (5) on the sequences (4).



## 6. Removing the restriction on scales

If (1) fails, for a sequence of long durations $T$ and center velocities the maximum of
$$
 (T/s)^\rho Q(s,v)/Q(T,v),\qquad t_0\le s\le T
$$
diverges. A maximizing $n$ exists by continuity and satisfies $T/n\to\infty$ and $n\to\infty$ by $Q(T,v)\ge T^{1/5}$ and $\rho=1/10$. It satisfies (4) with $C_*=1$ and
$$
 Q(h n,v)\le h^\rho Q(n,v),\qquad 1\le h\le T/n .
 \tag{7}
$$
Take the subsequence from part 5 with gain $\delta Q$ of positive probability at the fixed rational duration $h n$. Such an event can require the path to stay in a fixed multiple of $W$ about the characteristic with positive probability by (3).

Let $L$ be a large integer fixed later and $k$ an arbitrarily large integer, fixed before taking $n\to\infty$. On $k$ slabs of duration $L n$ write $Q'=Q(L n,v)$, $W'=(Q')^2$. Use the same centering formula with $p'=p_v(W'/(L n))$. Then $Q\le Q'\le L^\rho Q$, $W'\le L^{2\rho} W$ and $|p'-p|\le2/Q$. Take a maximizing path from zero to the nearest central station at duration $k L n$; use the cap if unreachable. With probability at least $1/2$ for large $k$ then large $n$, it exists, all its cut positions are within $C_L k^{2\rho} W'$ of their central positions and for at least $k/2$ steps both
* the absolute transverse displacement is at most $C_0 W'$,
* the score centered at $p'$ is at most $C_0 Q'$.

Here $C_0$ is independent of $L,k$. For the cut positions use (3) at the scale $k L n$ and the point lower bound there with (7). For the steps, the total centered score is at least $-C\sqrt k Q'$ with probability at least $0.95$ by the point bound. Apply (3) independently on the slabs in $L n,W',Q'$ units, and the exponential counting in part 4. Thus the sums of absolute cell steps and of positive scores on the individual steps in these units are both $O(k)$ on the required event. This proves the assertions.

In each slab and for each unit entrance cell $i$ in $W'$ units there is an increasing event of probability at least $b_L>0$ ensuring connections from every starting station of this cell to all corresponding ends at transverse distance at most $C_0 W'$, with centered score at least $(C_0+2)Q'$. Only clocks within $C_L' W'$ of the line through the cell center are used. To see this, reserve time $A L^{2\rho}n$ at each end, with fixed $A$ large depending on $C_0$. In the middle concatenate $\lfloor (L-2A L^{2\rho})/h\rfloor$ central copies of the favorable event, adding the remainder duration to the last reserve. Each contributes at least $\delta Q/2$ in the $p$ centering, allowing rounding by (8) and the point comparison in the velocity note. To connect an end interval, cover it by $O(1+L^{2\rho})$ cells of width $W/16$. Gather each to its center in time $n$ by part 1, then connect to the middle reference line in the remaining reserve. The latter connection has velocity offset at most $u/2$ for large $A$, and costs at most $C_A L^{2\rho} Q$ relative to the plane with probability at least $3/4$, by the shape comparison and the point estimate at this longer duration. Rounding errors can be absorbed by fixed enlargements. All these increasing tests may use fixed transverse windows depending on $L$ by (3), with positive probability per test. For the gathering use the entire concatenated scores as the test, with the window imposed. Positive association gives a joint lower bound $b_L$. The change from $p$ to $p'$ costs at most $C L^{2\rho}Q$ on the whole displacement. The middle gain is proportional to $LQ$, proving the assertion for sufficiently large fixed $L$.

Call the events just constructed $G_{ji}$ for slab $j$ and cell $i$. Let
$$
 X=\sum_{1\le j\le k,\ |i|\le C_L k^{2\rho}+2}
           (\mathbf1_{G_{ji}}/P(G_{ji})-1).
$$
Independence of slabs and disjointness of sufficiently separated cells give $E X^2\le C_L k^{1+2\rho}$. Let $Z$ be the full capped point score. The covariance of $Z$ with each summand is its mean increase on conditioning on $G_{ji}$. We can couple the conditioned Poisson process above the original one by positive association and stochastic domination. One explicit justification is to approximate in the finite tested region by product occupancies on dyadic time grids as in the scale note. Sample the conditioned occupancies sequentially with the same uniforms. Each conditional Bernoulli success probability given the preceding conditioned choices is at least the ordinary one by monotonicity in the coordinate. The finite tests of existence of the paths in these deterministic windows stabilize under refinement almost surely at fixed $n,L,k$: they depend on order and on comparisons of finitely many arrival times with deterministic boundaries of space-time bands. For a moving band, membership between marks is tested at both ends of each constant piece, with equality at nonconstant boundaries a null event except deterministic endpoints. Time-independent boundaries and score thresholds are unchanged. Thus the unconditional and conditional laws converge. Alternatively use station-wise finite counting measures on compact time intervals in the tested windows; domination is closed under weak convergence of such measures, so any subsequential joint limit gives an increasing coupling. Keep all exterior marks unchanged. This also proves that the actual unrounded upper member has the required conditional distribution.

If the original chosen path has the two stated properties on a step from that cell, the coupled new score increases by at least $2 Q'$ by replacing that step, without any loss elsewhere. It never decreases. Summing over steps and cells, including only paths on the event of probability $1/2$, gives
$$
 c k Q'\le\operatorname{Cov}(Z,X)
 \le C_L k^{1/2+\rho}\sqrt{\operatorname{Var} Z}
 \le C_L' k^{1/2+2\rho} Q'
$$
by (7) and (2) of the point note. This fails for sufficiently large $k$, proving (1).

All sequences now satisfy (4) with one common constant. Thus a finite list of rational durations and one $\delta>0$ suffice in the assertion proved in part 5. Otherwise enumerate the rationals and take scales tending to infinity failing for the first $j$ and $\delta=1/j$. At any prescribed time $t$ use $n=t/L$ with $L$ a large fixed integer and choose a successful duration. Use consecutive favorable copies up to a remainder between $n$ and $(1+\max h)n$. Connect the remainder with loss at most $C Q(n,v)$ with probability at least $1/2$ by the fixed-pair estimate. The number of copies is proportional to $L$ up to bounded errors. Since $Q(t,v)\le\sqrt L Q(n,v)$, taking $L$ sufficiently large in terms of $M$ proves (2) with positive probability by independence. Finally the mean of the capped score is at most the shape plus a bounded rounding error by the mean comparison in the scale note. Thus (2) gives the variance lower bound, completing the proof.

