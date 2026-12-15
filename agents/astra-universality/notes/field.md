# The four-variable deposition field

**Proved in the notes through the hypotheses of [Armstrong, Landscape, Theorem B](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.tex#L174-L230).** The identification in this note uses that theorem, a public proposed proof pending verification. We give the details of the hypotheses, including the time and endpoint conventions for the Poisson system. The proof parallels sections 8 and 9 of that paper.

Use either convention of the deposition process and a compact set of velocities as in [the calibration note](calibration.md). At present these cover the interior velocities $-1<v<1$ with $f'(v)\ne0$ for either extreme reward $a=0,1$, and all interior velocities for $0<a<1$. Let the space and score constants be
$$
 b_0=(2b''(p)\Gamma(v)^2)^{1/3},\qquad a_0=b_0^2/\Gamma(v),
 \qquad p=f'(v).
$$
Thus $a_0^2=2 b_0 b''(p)$ and $\Gamma(v)a_0=b_0^2$. For columns $i,j$ and physical times $s',t'$ with $s'<t'$ use
$$
 x=(i-vs')/(a_0 n^{2/3}),\quad y=(j-vt')/(a_0 n^{2/3}),
 \quad s=s'/n,\quad t=t'/n,
$$
and set
$$
 K^{(n)}(x,s;y,t)
 =\frac{K(i,s';j,t')-b(p)(t'-s')-p(j-i)}{b_0 n^{1/3}} .
 \tag{1}
$$
For interpolation use the values at integer times, first linear in $x,y$ then linear in $s,t$ at fixed transverse coordinates. Put any finite continuous extension in the region of durations less than two time meshes, for example by assigning zero to all missing grid entries on or across the time diagonal before interpolating. Cap an inaccessible score on the grid at $-C(1+t'-s')$. The cap has no effect on compact sets off the diagonal except on exponentially small events.

**Conclusion conditional here on the cited continuum theorem.** The field (1) converges in law for local uniform convergence off the time diagonal to the directed landscape. The original arbitrary real times and lattice endpoints have vanishing local uniform error in probability from this interpolation. One may take any deterministic sequence of velocities in the compact set and the corresponding constants at each $n$.

## 1. Tightness

The estimates of parts 1--3 of [the independent interval note](shells.md) hold also at the single scale $r=n$ about the origin. For an explicit check, use the same $L,l_0$ and intervals, extending clocks on both sides. The probability of failure of the tests required there is at most
$$
 C e^{-c n^{1/100}}+
 \sum_I C\exp\{-c(Z\chi(h_I,n)^\lambda)^\omega\}
 \le C e^{-c n^{1/100}}+C e^{-c Z^\omega}
$$
after changing constants. The estimates for joined intervals and for compact sets use only $L/r\to0$, $h_I\le s$ in the joins with $s\ge L$, and the displayed inequalities there for $r$, all still valid. By (2) of the calibration note the new units are within fixed factors of the old ones. On $|x|,|y|\le R$, $|s|,|t|\le T$, $t-s\ge\epsilon>0$, for each fixed $Z,R,T,\epsilon$ and sufficiently large $n$ the absolute values and endpoint moduli on the passing event satisfy
$$
 |K^{(n)}|\le C(1+R+Z)^C,\qquad
 |\Delta K^{(n)}|\le C(1+R+Z)^C(d+L/n)^\alpha
 \tag{2}
$$
for changes of one coordinate by $d\le1$, initially on the actual grid, allowing arbitrary real times.

Here $C$ can depend on $T,\epsilon$ and the fixed model parameters. For the polynomial dependence in (2), the tangent cost in units $Q_n$ at the indicated lengths is at most $C(1+R)^2$ by bounded curvature, for $n$ large depending on $R$. In part 3 of the interval note the span estimate bounds intermediate positions by $C(1+R+Z)^C$ since powers of their logarithms are absorbed in a small fraction of the span. The initial displacement for the contraction there is $O_{T,\epsilon}(1+R)$ in $W_n$ units. The errors along the doubling sequence are bounded by $C(1+R+Z)^C(1+n/l)^\gamma Q_l$. Summing the geometric series and using the endpoint replacement there gives the second bound with unchanged polynomial dependence. A time and position may move together with tolerance $d$ by the same estimate.

Conclusions (2) pass to interpolation by comparing the grid vertices of the two cells, enlarging the modulus argument by $O(n^{-2/3})$. This also proves the uniform approximation for both clock conventions including either side at a mark. They imply tightness by the compactness criterion for uniform convergence on each compact set and exhaustion. In any limit (2) holds with $L/n$ omitted, with the same failure probability $C e^{-c Z^\omega}$. Indeed test on countable dense subsets first or use closed sets for a fixed larger constant. Summing these probabilities with $Z=2+|k|$ on the unit intervals of transverse coordinate $[k,k+1]$ proves the polynomially weighted Hölder bound required in Theorem B for $K_{0,t}(x,\cdot)$ at any fixed start $x$ and positive compact time interval.

## 2. A uniform upper bound, localization and composition

We use the following bound for physical path pieces of duration at most $T'=nt$, where $t>0$ is fixed, starting in a given physical time interval of length $T'$ and a transverse interval of width $a_0(T')^{2/3}$. For $1\le k\le T'/2$ integer, outside probability $C e^{-ck}$, simultaneously for every such piece with reduced physical score $A$ and transverse span $L'$,
$$
 A\le C (T')^{1/3} k^{2/3}-c\, k^{1/3} L'/(T')^{1/3}.
 \tag{3}
$$
One may instead prescribe the end. Partition the doubled time interval into slabs of duration $s=T'/k$. In each use (2) of [the geometry note](geometry.md) on all pieces starting in a cell of transverse width $W_s$ to get exponential moments of the best $A/Q_s+c\,\mathrm{span}/W_s$. Piece lists have at most $2k$ indices. Their first cells have $O(k^{2/3}+1)$ choices, and starting and ending slabs $O(k^2)$. Keeping half the span penalty controls the sum of the absolute changes of cell indices up to an additive $2k$. For each fixed list multiply the exponential moments by independence, use exponential Markov at threshold $C_1 k$, and sum over the remaining signed changes using their exponential penalty. This costs at most a constant to the power $2k$. Taking $C_1$ large proves (3) using $Q_s\asymp s^{1/3}$. The end version follows from the reversed estimates.

In a subsequential limit use (3) first on compact sets of endpoints and finite sets of $k$, then exhaust. All $k\ge\lceil z^{3/2}\rceil$ are available simultaneously outside probability $C\exp(-c z^{3/2})$. For $D=|x-y|/t^{2/3}\ge C_1\sqrt z$ use $k$ near $c_1 D^3$ with $c_1$ small, else the smallest available $k$. Thus for $z\ge1$, intervals $I,J$ of lengths $t^{2/3},t$ and all $x\in I,s\in J,y\in\mathbb R,0<l\le t$ simultaneously,
$$
 K_{s,s+l}(x,y)\le C z t^{1/3}-c|x-y|^2/t .
 \tag{4}
$$
The same holds when prescribing the end. For the lower bound at $l=t,y=x$ use (6) of the geometry note at physical scale $nt$ with a line through the center and the simultaneous connectivity estimate. This gives $\inf_{x\in I}K_{0,t}(x,x)\ge-C z t^{1/3}$ except with probability $C\exp(-c z^\omega)$. This verifies both tail requirements in Theorem B, with upper exponent $3/2$.

Stationarity in space and time follows by simultaneous lattice translations and approximation of any desired translations, using (2). Independence on disjoint time interiors holds for all evaluations on any fixed finite list by independence of the clocks, with no arrivals at the deterministic shared faces. Countably many evaluations determine the whole restrictions. Composition at an intermediate time is exact in the original lattice space. For fixed endpoints the maximizers at the cut stay in a tight transverse window by (3) and the compact lower bound, so composition passes to the limit by first restricting the maximum to compact sets, using the vanishing mesh there, then increasing their size. Thus the law satisfies the identity simultaneously at rational arguments. By (4) and its end version with a fixed large time bound on each compact set of arguments, the sum tends to $-\infty$ uniformly as the intermediate position escapes. Use finitely many intervals for the outer endpoints and countably many increasing $z$. This extends the identity everywhere by continuity.

## 3. Local dependence

Fix a positive duration $t$, a number $\rho\ge1$ and a finite list as in Theorem B, with $|x-y|\le\rho t^{2/3}$. Use the grid versions at the same physical times $0,nt$ and rounded stations. For all listed starts in any one interval of length $t^{2/3}$ the unrestricted reduced scores are $\ge-C_1\rho^2(nt)^{1/3}$ outside probability $C_p\rho^{-p}$ for each fixed $p$, uniformly over the list for large $n$ depending on $t,\rho$. Use (6) of the geometry note and the compact curvature upper bound, absorbing the logarithms there. With $k=\lceil\rho^3\rceil$, (3) shows all maximizing paths stay within transverse distance $A\rho t^{2/3}$ of the start in scaled units, for a sufficiently large fixed $A$. Increase it slightly to include each ringing station at a used mark. Restricting paths to that window thus does not change the values apart from this per-interval probability. The restriction only lowers values on the entire list when both versions use the same cap.

For fixed $n$ discretize time in the finite union of these windows into fine deterministic cells and use independent Bernoulli variables for occupancy at each column and cell. Locate one clock at a fixed common interior time of each occupied cell, breaking simultaneous ties by station order. Ignore any mark not in the prescribed tube for the pair. As the mesh tends to zero the restricted scores on the finite list converge in probability to their true restricted values. Almost surely eventually no cell contains two marks in the finite union of columns and the time order is unchanged. Tube constraints are checked at the ends of each waiting period. For nonconstant transverse boundaries a mark is exactly on a boundary with probability zero. Constant boundaries have unchanged station tests. If necessary use the path rule of retaining a lower score when a clock is ignored, including at the current column. The scores are therefore nondecreasing Borel functions of the occupancy variables. Give each variable its scaled transverse coordinate at the cell time. Each score uses only variables within $C\rho t^{2/3}$ of its start.

Couple the finite unrestricted vector on the subsequence to the limiting vector, to within $\epsilon/2$ outside probability $\epsilon/2$ for sufficiently large $n$. This follows by weak convergence, for example by matching probabilities in a finite grid of small continuity boxes of total mass close to one. Retain the original joint law of the diagram and its unrestricted vector by conditioning. Choose the fine mesh for error $\epsilon/2$ on the whole list with exceptional probability at most $\epsilon/2$. This gives the one-sided comparison for the full list and the reverse bound $C_p\rho^{-p}+\epsilon$ per starting interval, with no factor proportional to the list length. It verifies the stated local dependence hypothesis.

## 4. The two Brownian identities

First use the broadcast field. Fix $t>0$, take $r=nt$ and $N$ uniform on $[n^{1+\zeta},2n^{1+\zeta}]$, independent of the clocks. Put
$$
 q=p+\frac{b_0 d}{a_0 n^{1/3}},\qquad z_0=\lfloor vr\rceil.
$$
For $|d|$ sufficiently small independent of $t$, $|q-p|\le1/Q_n$ by (2) of the calibration note. Both $N$ and $N+r$ are in the permitted range for large $n$. With a fresh continuation let
$$
 X_n(y_z)=\frac{F_{N,q}(z)-F_{N,q}(z_0)}{b_0 n^{1/3}},\qquad
 y_z=\frac{z-vr}{a_0 n^{2/3}},\quad x_i=\frac i{a_0 n^{2/3}} .
$$
By (1) of that note this converges locally uniformly in law to a variance-two Brownian motion $\widetilde B$ independent of the first slab, since $\Gamma a_0=b_0^2$. The exact decomposition on the same clocks is
$$
 \frac{F_{N+r,q}(i)-F_{N,q}(z_0)-r[b(p)-(q-p)v]}{b_0 n^{1/3}}
 =\max_z\left\{X_n(y_z)+K^{(n)}(x_i,0;y_z,t)-d(y_z-x_i)\right\},
 \tag{5}
$$
using the actual uncapped scores on the right. Indeed $z-i=vr+a_0 n^{2/3}(y_z-x_i)$.

For any finite list of bounded starts, the values on the right converge jointly and in first moments to
$$
 V(x)=\sup_y\{\widetilde B(y)+K_{0,t}(x,y)-d(y-x)\}.
$$
On compacts this is uniform convergence and a vanishing mesh. To remove the compact cutoff use (3) at a large fixed $k=k(t,d)$ and with a variable additional error in units $(nt)^{1/3}$. Its proof by exponential Markov gives an upper bound $Z-(|d|+2)|y-x|$ on the scaled scores there with all moments of $Z$ bounded. The modulus of the free profiles gives $|X_n(y)|\le Z'(1+|y|)^{3/4}$ with all moments uniformly bounded, by dyadic summation from (3) of the geometry note. Thus the sum is at most $C(1+Z+(Z')^4)-|y|$ for bounded starts. Test the rounded central station for a lower bound by (5) of the geometry note at the actual velocity and (2) of the calibration note. On missing that station, use staying at the start instead, with polynomial moments and exponentially small probability of needing it. These estimates imply tightness of maximizing positions and uniform integrability.

At $d=0$ the differences of the left sides of (5) from the one at zero converge to variance-two Brownian increments by the calibration note at length $N+r$. Hence so do the differences $V(x)-V(0)$ in law. At $x=0$ take the mean of (5). The same integral cancellation as for (3) of the calibration note at the two ends of the interval for $N$ gives
$$
 E V(0)=\lim_{n\to\infty}\frac r{b_0 n^{1/3}}
 \{b(q)-b(p)+(q-p)v\}=t\,\frac{b''(p)b_0}{2a_0^2}d^2
 = t d^2/4.
$$
For moving velocities one may take a convergent subsequence or apply the uniform Taylor bound. Taking $-\widetilde B$ as the Brownian motion of Theorem B, the negative of $V$ at zero is the backward infimum with drift $d$, and at zero drift its pinned increments are Brownian. These are precisely the two identities there.

## 5. The two conventions

The two scaled fields have the same limit without any appeal to a transpose symmetry of the directed landscape. In either orientation a finite path using a nonempty list of clocks at stations $i_1,\ldots,i_m$ can use that same list in the other orientation. For broadcast to ordinary take initial station $i_1$ and final station $i_m$, use a stay at the first mark, and use the hops or stays between subsequent ringing stations in order. In the reverse conversion start at the first ringing station and stay at the last. Each end changes by at most one column and the score by at most one. An empty list needs no change. The neighbor endpoint estimates (2) in the common environment show that these comparisons in both directions cost $o(1)$ in probability locally uniformly. This completes the checks for applying Theorem B in either convention.

