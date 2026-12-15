# Disjoint and nearly optimal paths in a time interval

**Proved under the verified hypotheses of [the geometry note](geometry.md).** We use its notation, two Poisson conventions and uniformity. These arguments adapt [Armstrong's planar manuscript, sections $\texttt{k:many}$ and $\texttt{a:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). In particular the use of two fractional covers and a comparison to independent fields is due to that proof. No assumption on the absence of ties is needed.

A crossing of a fixed slab of duration $s$ always goes from its initial to its terminal face. Deterministic faces have no arrivals almost surely. When testing paths in a finite window we can use the finite directed graph with states before and after every relevant clock at each station. Ignoring a clock is an edge. Take the graph on the event times in the window, inserting any specified additional cuts. Two paths meeting in an open time interval then have a common vertex of the graph. Conversely a common vertex is a common state at which prefixes and suffixes can be exchanged. Disjoint paths use disjoint marks. Use larger and larger station intervals for exhaustion. For crossings from finitely many sites over finite time the graph is almost surely contained in some finite interval by the word bound.

## 1. Counting

For any interval $I$ of initial stations of length $W_s$, there are $k_0,c,\epsilon_0>0$ such that for every integer $k_0\le k\le\epsilon_0s$,
$$
 P\{\exists k\text{ vertex-disjoint crossings from }I:
                   \ \sum_i A_i\ge-c k^2 Q_{s/k}\}\le e^{-c k^2}.
 \tag{1}
$$
For any $H\ge1$, all crossings from a window of length $H W_s$ with $A\ge-H Q_s$ admit a fractional vertex cover of mass with $r$th norm at most $C_r (1+H)^3$ for every fixed $r\ge1$. The cover assigns nonnegative weights to states with sum along each such crossing at least one. Both statements hold in any deterministic subgraph, with the same moment bound for the supremum of the minimum cover mass over finite subgraphs.

To prove (1), for duration $l$ large and starts in a deterministic cell of width $\delta W_l$, there are fixed $\delta,\eta,\lambda,b>0$ with
$$
 E\sup_\pi\exp\left(\lambda(A/Q_l+\eta |P(Y)-P(X)|/W_l)\right)\le e^{-b}.
 \tag{2}
$$
Here the supremum is over crossings with any end $Y$. For $\eta=0$ the best score in units $Q_l$ has mean $\le-c$ by (4) and (3) of the geometry note after taking $\delta$ small, testing one fixed station and bounding the mean supremum of the differences. For $0\le\eta\le c_1/2$, $c_1$ the span coefficient in (2) there, a maximizing displacement divided by $W_l$ is bounded in first norm by the same upper bound and the negative bound on the fixed free value. Hence the mean stays strictly negative for small fixed $\eta$. There is a fixed exponential moment of the positive part and a bounded second moment of the negative part by the same tests. Taylor expansion with remainder bounded by $\frac12 u^2 e^{u_+}$ at argument $u$ proves (2) for small $\lambda$. Empty cells contribute zero. We can decrease $\delta$.

In products of nonnegative increasing weights on paths we use
$$
 E\sup_{\pi_j\ {\rm with\ disjoint\ marks}}\prod_j w_j(\pi_j)
          \le\prod_j E\sup_{\pi_j} w_j(\pi_j)
 \tag{3}
$$
for the deterministic path tests here. Indeed integrate simultaneous exceedances, then use the disjoint occurrence inequality of [the scale note](scales.md). The tested paths can ignore any added marks. The score and displacement of a given marked list do not change. With finitely many times the Poisson test follows also by replacing the clocks on a fine deterministic grid by their occupancy indicators, testing marks at the cell centers. Almost surely every finite diagram has one mark per occupied time cell at most for all sufficiently fine grids and the words stabilize. For straight moving windows, compare the two positions at the ends of each constant piece. A nonconstant boundary is hit at the random mark time with probability zero. Deterministic restrictions to lattice stations on constant boundaries need no approximation. This proves the required version also for fixed score equalities.

Cut into $m=\lfloor\gamma k\rfloor$ equal slabs of length $l=s/m$, taking $k_0$ large and $\epsilon_0$ small. Record the transverse positions at cuts in units $\delta W_l$ by their lower integers $h_{ij}$, from a line through the center of $I$. Rows index paths and columns cuts. Each column is ordered. The entries in the first column have absolute value $\le C_\delta m$ since $W_s/W_l\le C m$. Put $V=\sum_{i,j}|h_{ij}-h_{i,j-1}|$. For a fixed array use (2) and (3) over all the pieces, imposing only the specified starting cells in the suprema on the right of (3). With $a=\lambda\eta\delta<b/4$, the probability of realizing the array with total $A\ge-bkmQ_l/(4\lambda)$ is at most
$$
 \exp(-bkm/2-aV).
$$
For $V>Bkm$ sum over all starting indices and increments, using
$(C_\delta m)^k e^{-a Bkm/2}(\sum_{j\in\mathbb Z}e^{-a|j|/2})^{km}\le1$
for large fixed $B$ and $k_0$. Otherwise every ordered column has absolute sum at most $H_0=(C_\delta+B)km$. Its count is at most
$$
 \exp(uH_0)\prod_{j\ge1}(1-e^{-uj})^{-2}\le\exp(C\sqrt{H_0}),\qquad u=1/\sqrt{H_0},
$$
by listing multiplicities of positive and negative integers and expanding the log product. The log count for all columns is $\le bkm/4$ by fixing $\gamma$ small. Since $m\asymp k$ and $Q_l\ge Q_{s/k}$ this proves (1).

For the cover use finite linear programming duality exactly as in $\texttt{k:dual}$ there. A packing of total mass $k$ on the required paths, with mass per vertex at most one, gives after splitting each vertex into two a flow of value $k$ with total score at least $-k H Q_s$. A noninteger flow can be made integer preserving the divergence and without reducing its score by perturbing on undirected cycles of fractional edges. Such a cycle exists because every vertex of the fractional subgraph has degree at least two. Stop each perturbation at an integer value and use integral capacities. The graph is directed in time, so decompose the integral flow directly. This gives $k$ vertex-disjoint crossings. On one initial interval of length $W_s$, $k Q_{s/k}\ge c\sqrt k Q_s$ by (1) of the geometry note. Hence for $k\ge C(1+H)^2$ the probability of minimum cover mass at least $k$ somewhere in a finite subgraph is bounded by (1), up to $k\le\epsilon_0s$. Above it the initial face alone suffices for large $s$, since $W_s=o(s)$. At bounded $s$ it gives a fixed bound. Integrate and sum over at most $2+H$ initial intervals. For random data in finite diagrams a minimizing cover can be chosen measurably by enumerating the finite linear systems for its extreme points. Equivalently select the first rational optimal solution of the rational cover constraints.

If paths are selected with consistent secondary weights, take two disjoint subintervals of their times bracketing a middle band. Covers of their restrictions of masses $M_1,M_2$ imply at most $M_1M_2$ distinct path segments in the band. Indeed each segment charges mass at least one to pairs, and paths using a common pair have identical selected paths between its vertices. One consistent choice in the clock model is to use independent continuous secondary rewards for each marked transition with source and destination specified, adding zero for silent waiting. First maximize the score, then their sum. Distinct lists from any given start differ in some marked transition. Uniqueness for all such finite lists holds simultaneously by countability, with arbitrary deterministic initial and final prices for the first maximization. For ties between different starts giving the empty list, use a fixed initial order as a last tie break, without changing subpaths. Consistency is by substitution.

## 2. A displacement bound and a variation bound

Use $Q=Q_n$, $W=W_n$. In a time slab of length $n$, outside probability $C e^{-cH}$, every path satisfying
$$
 |P(X_{\rm start})|,\ |P(X_{\rm end})|\le H W,\qquad A\ge-H Q
 \tag{4}
$$
has all its visits in $|P|\le C H W$ and every subpath has $A'\ge-C H Q$. For any prescribed $2\le M\le n$ we may include
$$
 |P(X)-P(Y)|\le C H M^{-\rho}W\quad (|t_X-t_Y|\le 2n/M).
 \tag{5}
$$
In fact in (2) of the geometry note use $C H$ initial or terminal cells. The whole path has bounded span and each of the two omitted end pieces has controlled upper score. At scale $l=n/M$ cover the resulting window by at most $C H M^2$ rectangles, testing all pieces in a bounded number of adjacent time slabs from each rectangle, at parameter $C_1(H+\log M)$. The subpath lower bound then gives $|P(X)-P(Y)|\le C H Q Q_l+C(H+\log M)W_l$, which implies (5).

For any $m\ge2$ with $l=s/m$ sufficiently large, cut a crossing of duration $s$ at the $m$ equal intervals. Let $h_j$ be its transverse indices in cells of width $W_l$. Except with probability $C e^{-c m}$, every crossing with initial offset at most $m^{1/4}W_s$ and $A\ge-m^{1/4}Q_s$ satisfies
$$
 \sum_{j=1}^m\left(|h_j-h_{j-1}|+(A_j)^+/Q_l\right)\le B_0m .
 \tag{6}
$$
Indeed for each array the maxima of $(A_j/Q_l+c|\Delta P_j|/W_l)^+$ from the prescribed cells have uniformly bounded exponential moments at a fixed small exponent by (2) of the geometry note. They are independent in the successive slabs. Their sum dominates the sum of the positive scores in (6) and is at least $c\sum|\Delta h_j|-C m$ by the total lower bound and $Q_s/Q_l\le C\sqrt m$. Use exponential Markov and sum over the increments just as above, with polynomially many initial indices. This proves (6) for large fixed $B_0$. It also bounds the failure probability when only paths inside a fixed window are tested, using only the internal clocks. In particular on at least half the pieces both $|\Delta P_j|\le B W_l$ and $A_j\le B Q_l$ for large fixed $B$.


## 3. Improving one part in a time slab

For the constant $B$ just fixed there is $L_0>B+3$ such that, with probability at least $p_*>0$ uniformly at large $l$, every pair on opposite faces at duration $l$ within $(B+2)W_l$ of a prescribed reference line of velocity $v$ has a crossing within $L_0 W_l$ with $A\ge (B+1)Q_l$. Indeed at the first and last quarters use simultaneous connections to the rounded line with loss at most $C_B Q_l$ with probability at least $3/4$ each by (6) of the geometry note and the connectivity estimate there. Use (2) of the activity note on the middle half with a sufficiently large fixed gain at the rounded line. All three tests are independent, giving fixed positive probability. The rounding of both ends gives one of the nearest two displacement choices. By (2) of the geometry note a sufficiently large $L_0$ confines the required high-score paths except for a smaller probability. This proof also works for any fixed $B$.

For the next assertion, use the deterministic box of duration $s$ and transverse radius $2R W_s$ about a given line of velocity $v$. Condition on everything outside the box. Let $U$ be an attained maximum of $A$ plus endpoint prices in a path problem which can depend on the exterior, with the insertion of a better internal crossing between the same two points always permitted. In particular we allow arbitrary exterior-measurable prices on pairs, and arbitrary further portions of the path outside the slab. The path sets are fixed given the exterior in the sense that adding marks never destroys any old route. For this assertion we use only the original clock patterns inside the box. If $U=-\infty$ there is no witness. Let $Z$ be real and fixed by the exterior. Choose
$$
 0<\eta_0<\min(1/2,1-2\beta_+),\qquad \gamma=\eta_0/10 .
$$
For $m$ sufficiently large, $s\ge C_0m$, $1\le R\le m^\gamma$ and $0<d_0\le Q_s/(20\sqrt m)$, the conditional probability of the following event is at most $C m^{-\gamma}$.
* $|U-Z|\le d_0$.
* Some path of total at least $U-d_0$ crosses the slab within transverse radius $R W_s$ with $A\ge-R Q_s$ on the crossing.

To prove the assertion cut the slab into $m$ parts. On success of the internal test (6) choose an old witness before any change. In each part take an independent uniform shift over one spacing of a grid of centers of spacing $4L_0 W_l$, $l=s/m$. Keep the radius $L_0W_l$ boxes inside the original box. Their clocks are independent and the number is bounded by
$$
 N_0=C m R W_s/W_l\le C' R m^{2-\eta_0}.
$$
Each of the at least $m/2$ pieces from (6) has probability $\ge c$ over its grid of starting within $W_l$ of a retained center since $W_s/W_l\ge c m^{2\rho}$. Both endpoints then belong to the prescribed region for the improvement.

Independently in each retained box, with probability $\theta=m^{-\gamma}/\sqrt{N_0}$ replace its law by its conditioning on the improvement event. Couple upwards as in part 6 of the activity note and keep all exterior clocks. The conditioned event is increasing and can be required inside that box alone. Averaged over these choices given the grids the density in a box is $1+\theta(\mathbf1_E/P(E)-1)$. The product has second moment at most $\exp(m^{-2\gamma}/p_*)$. Thus the total variation distance from the old law is at most $C m^{-\gamma}$ also after averaging the grids. Given the old field with a witness, the chance of no suitable choice in the good pieces is at most $(1-c\theta)^{m/2}\le\exp(-c_1m^{\eta_0/2-3\gamma/2})$. Otherwise $U'>Z+d_0$ since the gain is at least $Q_l\ge Q_s/\sqrt m$ and all other pieces remain available. Always $U'\ge U$. The probability of crossing that threshold upwards is bounded by the total variation distance. Including failure of (6) gives the assertion.

For example take a duration $n$ problem on opposite faces with arbitrary deterministic pair prices (including forbidden pairs), all finite prices supported in fixed transverse windows of radius $D W$ with $D\ge1$, and at least one permitted pair. Then
$$
 \sup_{z\in\mathbb R} P\{U\in[z,z+\epsilon Q]\}\le C_D(\epsilon+n^{-1})^{c}
 \qquad(0\le\epsilon\le1).
 \tag{7}
$$
Use $m=\lfloor c_2/(\epsilon+n^{-1})\rfloor$ and $R=m^\gamma$. Test a pair of highest price by (6) of the geometry note and its connectivity assertion. With a stretched exponential exception in $m$ all optimizers satisfy (4) with $H=c_3 R$ for small fixed $c_3$, for $m$ large in terms of $D$. Apply part 2 and the preceding conditional estimate at this $m$, with $d_0=Q/(20\sqrt m)$ and $Z=z$. The bounded $m$ range uses only the bound one.

## 4. Two paths with nearly the same highest score

Here and below slack means the difference between the maximum and a path's total. First allow the endpoints of the pricing problem to be in the first and last quarters of the slab, with the data and eligible pairs fixed outside the open middle half. Fix a closed subinterval $J$ strictly inside the middle half, in units of $n$. For every $d>0$ there is $L$ such that for $H$ large, $n\ge H^L$, $\lambda\le H^{-L}$, the following holds except with conditional probability at most $H^{-d}$ given that exterior. On success of the control in part 2 at $H$ and $M=\lceil H^{40}\rceil$, every pair of paths with (4) and slack at most $\lambda Q$ has transverse separation at most $W/H$ at all times in $nJ$. The conditional failure bound refers to failure *intersected with* success of control. It holds also with any fixed inner time margins, changing constants. The definition of the problem requires attainment on the event tested and the insertion property of part 3. In our uses only finite systems of prices and endpoints are needed after conditioning, with the number possibly random.

Indeed cover $nJ$ by $O(M)$ deterministic bands of length $s\asymp n/M$ no greater than $2n/M$ in the independent part. If separation fails, in one such band all visits of each of the two paths lie within $C H M^{-\rho}W\le W/(100H)$ of their respective visits witnessing failure. Take a line with transverse center on a grid of mesh $W/(100H)$ near the first witness, among $O(H^2)$ choices. Let $R W_s=W/(10H)$, so
$$
 1\le R\le C M,\qquad R Q_s=Q^2/(10H Q_s)\ge C_4 H Q
$$
for $H$ large by (1) of the geometry note. The first path is a qualifying crossing, and the other avoids the box of radius $2R W_s$. Set $Z$ to the best total avoiding use of internal clocks there, or zero if there is no such route. It is determined by the exterior and $U-\lambda Q\le Z\le U$ on this event. In part 3 take $m=\lceil H^{D_1}\rceil$ first sufficiently large in exponent for $R\le m^\gamma$ and summation over the polynomial count of boxes, then $L$ large for $s\ge C_0 m$ and $\lambda Q\le d_0=Q_s/(20\sqrt m)$. Take conditional expectations back to the specified exterior and sum.

We need also a fact with no prices, for *all* endpoint pairs simultaneously. Let $\mathcal Y_n(D,\lambda)$ be the middle positions of paths between the fixed faces in the radius $D W$ windows, having slack at most $\lambda Q$ for their own endpoints. For any $\delta>0$ there is $K_0(D,\delta)$ such that for every $r>0$, at sufficiently large $n$ and sufficiently small $\lambda\ge0$, with probability at least $1-\delta$ this set is covered by at most $K_0$ intervals of length $rW$.

To see this, take early and late subslabs in the proportions $[1/8,1/5]$ and $[4/5,7/8]$. Outside probability $\delta/4$, all the paths for $\lambda\le1$ have offsets $\le C_*W$ and every subpath has $A'\ge-C_*Q$ by part 2 and (6) of the geometry note with the compact endpoint windows. In the two subslabs retain only crossings satisfying these restrictions, and choose fractional covers using only the respective clocks, restricting the spatial windows to finitely many columns. With exception $\delta/4$ the product mass is at most some integer $K$ by part 1 at comparable lengths. For each pair of vertices of the covers consider paths between them, timed at those vertices, allowing the indicated side of a mark. These data are determined outside the middle half. At a common success of part 2 with $H$ large, if paths through this pair in the original family have middle positions separated by more than $W/H$, the conditional assertion just proved fails for that pair. Indeed their intervening portions obey (4) for $H\ge C_*$ and have slack at most $\lambda Q$ for their respective common pair by substitution. On product mass at most $K$, the expected exceptional mass conditional on the exterior is at most $KH^{-d}$. Choose $H$ large for $2KH^{-d}<\delta/4$, for probability of control failure $<\delta/4$ and $2/H<r$. Take $n$ large and $\lambda$ small. Outside these exceptions and by Markov's inequality the mass of exceptional pairs is below $1/2$. A maximal family of middle positions separated by more than $W/H$ now has at most $2K$ elements. Choose one path per position. The pair masses it uses are at least one, and after removing exceptional pairs these supports are disjoint. This proves the claim.

Consequently, two independent copies of this set, with fixed $D$ and common center line, have probability tending to zero of two positions within $r W$ as $n\to\infty$, $r,\lambda\to0$. To check this uniformly, the chance of hitting any specified interval of length $3r W$ in one copy tends to zero. Average by simultaneously translating its center line and interval by each integer between zero and $W$. All the translated families use windows of parameter $D+1$. On the covering event for $D+1$ at most $K_0(4rW+2)$ translates hit the interval. Divide by the number of translates and then send $\delta$ to zero. Covering the first set with probability $1-\delta$, using measurable leftmost uncovered points successively, and conditioning proves the two-copy result by summation over its fixed number of covering intervals. All bounds are uniform in $v$ in the given compact interval.


## 5. Common marks

For $m$ large and $n\ge C m^2$, consider crossings with offsets at both faces at most $m^\gamma W$ and $A\ge-m^\gamma Q$. With probability at least $1-C\exp(-c m^\omega)$, no two such crossings with disjoint lists of used clocks remain within $m^{-2}W$ of each other at every time.

First decouple the two fields. For deterministic sets of pairs of marked lists with disjoint marks the probability of finding a qualifying pair in one field is at most the corresponding probability in two independent fields, dropping disjointness there. For a finite grid this follows by separating the two copies of each occupancy bit in turn. Given all other bits each candidate pair needs at most one of the two bits. The union is therefore the union of two increasing one-bit tests, with common-bit probability at most independent-bit probability. Apply the finite-grid argument on increasing finite windows to pairs disjoint in their time-station grid cells. Almost surely the order of the words stabilizes, so testing the common-field restrictions and all relative positions needs no limiting continuity of score distributions. Indeed distances of the two paths at common times depend only on order. The independent test has this same stabilization almost surely. The finite-window conclusion suffices by exhaustion.

Work now independently. Cut both crossings into $m$ equal durations $l=n/m$. Impose (6) on both fields. There are $\le e^{C_5m}$ possible arrays of the first path, by the variation bound and exponential summation over increments. For at least $9m/10$ indices the first array has step size $\le10 B_0$. In each such short slab both initial and final positions of both paths are in a common fixed window of radius $D_0W_l$ about the line at the first path's initial cell, since $m^{-2}W\le C W_l/m$. Their midpoint positions are also within $C W_l/m$ of each other.

By (2) of the geometry note the best score from either initial window of width $2m^\gamma W$ in the full slab is at most $C m^\gamma Q$ outside a stretched exponential exception in $m$. Replacing all short pieces simultaneously by best paths between their endpoints shows that the sum of the slacks of the pieces in each field is at most $C' m^\gamma Q$. Hence on at least $m/2$ of the above indices both slacks are bounded by
$$
 C_6m^{\gamma-1}Q\le C_7m^{\gamma-1/2}Q_l.
$$
For the fixed first array, the independent set comparison at the end of part 4 on each of those slabs gives a probability at most $p_m\to0$ uniformly, since $l\ge C m$. These events for the two fields in the different slabs are independent, being tested on deterministic windows once the array is fixed. Thus a union bound gives $e^{C_5m}2^m p_m^{m/2}\le e^{-m}$ for large $m$. This proves the claim.

Combining the claims, for every closed subinterval $[u,w]\subset(0,1)$ of positive length and the pricing problem of (7), with probability at least $1-C_{D,u,w}(\epsilon+n^{-1})^c$, every two paths of slack $\le\epsilon Q$ have a common used mark in the band $[un,wn]$ and at each time there have transverse separation at most $C_{D,u,w}(\epsilon+n^{-1})^c W$. Indeed part 4 with $H=(\epsilon+n^{-1})^{-1/(2L)}$, together with (4) from a highest-price competitor, gives the separation bound outside such a probability. Use the present claim on this band with $m=\lfloor(\epsilon+n^{-1})^{-\kappa}\rfloor$ for sufficiently small $\kappa>0$. The length is comparable to $n$ and the preceding diameter bound then suffices at level $m^{-2}$, with the transverse scale on this band. Use (4) and part 2 again with $H$ a sufficiently small multiple of $m^\gamma$ to bound subpath scores and endpoint offsets for that claim. For bounded parameters enlarge the probability constant.

There is also a conditional version for the data of part 4. Use a fixed smaller band strictly in the independent middle half. For any $d$ take $H$ large, $n\ge H^L$, slack $\le H^{-L}Q$ for sufficiently large $L=L(d)$, and paths satisfying (4). On success of control from part 2 at $H$ and at $H^a$ for a fixed sufficiently large $a$, with $M=\lceil H^{40}\rceil$ and $\lceil H^{40a}\rceil$ respectively, the probability of failure of a common mark for such a pair intersected with these controls, conditional on the exterior, is at most $H^{-d}$. In fact take $m=\lceil H^{2/\gamma}\rceil$, so the band conditions follow from the first control and $m^\gamma=H^2+O(1)$. The claim for the band costs an unconditional stretched exponential in $m$ also conditionally since it uses only its internal clocks. Use part 4 at $H^a$ giving distance $W/H^a$ with $a>5/\gamma$ to make this smaller than $m^{-2}$ times the band scale. Increase $L,d$ as needed in part 4 for the indicated error. In particular, constraints imposed entirely on the outer pieces can be included by optimizing over pairs at the boundaries of the independent part. These conclusions do not assert simultaneous intersection for all arbitrary choices of the prices after seeing the internal clocks.

