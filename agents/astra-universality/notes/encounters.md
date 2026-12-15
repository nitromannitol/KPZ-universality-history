# Two paths before a meeting

**Proved under the estimates of [the response](response.md), [packing](packing.md) and [independent interval](shells.md) notes.** The underlying counting and conditioning argument is from [Armstrong, sections $\texttt{e:sec}$ and $\texttt{o:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). Our comparison at one clock has summable total mass by (5) of the response note. Only the first two moments of a coarser count are used here.

Use $\mathcal O,\mathcal D_n$ and the coordinates $u,y$ of those notes. A site $o$ with $X_o+Y_o>0$ supplies one path in each of the two ordinary problems. These paths have no common used clock before the contributing clock and meet there, with slack $\le\mathcal L_n$ except on the overwhelming exceptions of that note. Fix constants $R_0\ge4$, $D_0\ge1$, $0<\eta<1/4$. At radius $r$ test, **in each class separately**, all ordinary routes with slack $\le\sigma Q_r$ which stay within $|y|\le D_0$ on $|u|\le R_0+4$. On $|u|\le R_0$ require
* at every time the diameter of all their transverse positions is at most $\eta$,
* each pair has a common used mark in every subinterval of length at least $\eta$.

Given $\delta_0>0$, one can take $\sigma>0$ such that, except with probability $C n^{-c}$, **every** positive site passes both tests on at least a fraction $1-\delta_0$ of $\mathcal D_n$. By (5) of the response note this also holds up to weighted expected error of that form. A finite list of choices with separate slack allowances works by summation.

## 1. A local count with a second moment

Here temporarily let $r$ be any sufficiently large scale, not necessarily dyadic. Write $z$ for a center with time $t_z$ at least $20r$ from the two boundaries, and use the transverse coordinate $P_z$ of the independent interval note. Put
$$
 \mathcal Q_z=\{t_z\le t\le t_z+r,\quad |P_z|\le 4W_r\}.
$$
Take a finite set of centers with at most $D_*$ per interval of time length $r$ and transverse interval of width $W_r$ jointly. We may condition on any fixed exterior of the union of $\mathcal Q_z$ leaving independent Poisson clocks inside. Use separate initial and terminal offers in each of two problems. These are fixed by the exterior, with finite attained maxima in our uses.

For fixed $C_0\ge10$ let $E_z(C_0)$ require a pair of ordinary routes, one per problem, with the following properties.
1. Their slacks are at most $C_0Q_r$ and they have no common used clock up to $t_z-4r$.
2. In the time interval $[t_z-20r,t_z+20r]$ they stay in $|P_z|\le C_0 W_r$.
3. For each path take its stations $a_J,b_J$ at times $t_z-2r,t_z+2r$. Its intervening reduced score is at most $C_0 Q_r$. There are connections from $a_J$ to every point of $\mathcal Q_z$ and from each point to $b_J$, each with reduced score at least $-C_0 Q_r$ and transverse range within $C_0 W_r$ of the line. Use both states at an arrival, by allowing it on either side or ignoring it.

For $j=1,2$ and $\epsilon>0$ there are tests $G_z$ using only the respective $\mathcal Q_z$, of probability $\ge1-\epsilon$, with
$$
 E\left(\sum_z\mathbf1_{E_z(C_0)\cap G_z}\right)^j\le C .
 \tag{1}
$$
The bound holds also given the above exterior and depends only on $C_0,D_*,\epsilon$ and the compact set and law.

### A single large gain

Choose $M=200 C_0$. We describe a change in a time band starting at $t_z$, of length at most $r/2$. It adds clocks only in $|P_z|\le W_r-2$ and has bounded density relative to product measure. There are constants $H_*$, $h\in[2M Q_r,H_*Q_r]$ (the latter deterministic, allowed to vary with $v,r$) such that, except for an input test failure of probability at most $\epsilon/2$ using $\mathcal Q_z$, its conditional probability of all the following properties is at least $1/2$. In the band, write $N_0,N_1$ for the regions of radii $W_r,3 W_r$.
* Some segment inside $N_0$ has reduced score at least $h$. All segments inside $N_1$ have reduced score at most $H_* Q_r$.
* No two segments in $N_1$ with disjoint used marks both have reduced score at least $h-M Q_r$.
* Segments inside $N_1$ with span at least $W_r/2$ have reduced score at most $-8H_* Q_r$.

To verify the construction choose large constants $B,D$ in that order, then $k$ a large integer. For large $r$ choose $s$ by $D k W_s=W_r$, possible by continuity and divergence. Then $ks\le r/D$ by the monotonicity of $u_s$, and $k Q_s=\sqrt{k/D}\,Q_r$. Use band length $ks$. For all segments of the band with one endpoint within $3W_r$ we have
$$
 A/Q_s+c\,\operatorname{span}_P/W_s\le C_1 k+x
 \tag{2}
$$
outside probability $C D k^2 e^{-c_1(k+x)}$, $x\ge0$. Indeed split into the $k$ slabs of duration $s$ using (2) of the geometry note in each from the specified starting cells. For each possible starting slab, ending slab and list of cell indices, the sum of the errors has exponential moment at a fixed positive parameter bounded by $C^k$ by independence. Keep half the span penalties to control the sum of the absolute index steps up to an additive $O(k)$, so exponential Markov and summation over signed steps prove (2), with the polynomial factor enlarged if needed. If the endpoint is at the end use the reversed estimates. One can absorb any additional power of $k$ into the exponential by reducing $c_1$.

Let $F(b)$ be the probability of a segment inside $|P_z|\le W_r-2$ of score at least $b k Q_s$. For $B\le b\le2B$,
$$
 e^{-C_B k}\le F(b)\le e^{-c_2 k}
$$
with constants independent of $D$ for large enough $k$. The upper follows from (2) with $B$ large. For the lower concatenate $k$ rounded central crossings of duration $s$ and reduced gain $\ge2B Q_s$ each. By activity and (2) of the geometry note these can be required in fixed multiples of $W_s$ with probability bounded below per crossing, so they fit. The tests of arbitrary segments are measurable: in a bounded region there are finitely many words, with permitted start and end times determined by inequalities of the arrival times and the linear side boundaries. Thresholds can equivalently be tested through strict inequalities and limits. We may use $F$ with strict exceedance throughout the construction to avoid issues of attainment, and use the disjoint bound below with a small threshold margin.

Choose $B_1>2B$ sufficiently large depending on $C_B$ by (2), then $D$ large depending on $B_1$, to ensure, outside probability $e^{-3 C_B k}$, that the first upper bound and span bound above hold with $H_*=B_1\sqrt{k/D}$. Each segment of span $<W_r/2$ in $N_1$ fits into one of boundedly many integer translates of the smaller tube of radius $W_r-2$. Thus for the same threshold, strict exceedance in $N_1$ has probability at most $C F(b)+e^{-3C_B k}$. Divide $[B,2B]$ into sufficiently many equal steps of fixed length $\theta$ so some right endpoint $b$ has
$$
 F(b-\theta)^2\le e^{-c_2 k/2} F(b).
$$
Indeed some successive increase of $-\log F$ is at most $c_2 k/2$. Take $h=b k Q_s$ and condition on the smaller-tube event with threshold $b$. Take $k$ large enough that $\theta k Q_s>M Q_r$ and $h\ge2M Q_r$. The disjoint product estimate at $b-\theta$ gives conditional probability of a disjoint pair at most
$$
 \frac{(C F(b-\theta)+e^{-3 C_B k})^2}{F(b)}\le C' e^{-c_3 k}.
$$
The disjoint estimate here is justified in the next paragraph. The two upper or span test failures after conditioning cost at most $e^{-2 C_B k}$. Use the monotone coupling of the activity note on the smaller tube and Markov's inequality on the conditional failure probability. Density is at most $e^{C_B k}$, uniformly, since all choices have been fixed.

Here is the exact disjoint argument for a bounded Poisson region of finite mean $V$. Approximate the process by $m$ independent coordinates, each empty with probability $1-V/m$, otherwise a uniform point under the normalized intensity. A pair of witnesses using disjoint coordinates can be decoupled one coordinate at a time. Given the rest, a candidate using this coordinate in the first route prescribes membership in a set $A$ of possible points, and similarly a set $B$ for the second after taking unions over candidates. If a pair ignoring this coordinate exists, no change in probability occurs. Otherwise the loss in separating the two copies is at most the product of the two membership probabilities, at most $(V/m)^2$. In this argument allow candidate pairs using disjoint indices also after some copies are separated, always forbidding both uses of one index, so the union description holds at every step. The sets are measurable by the finite words and time inequalities. Sum the loss and let $m\to\infty$, using convergence in total variation of the number of points and the same conditional positions. In independent copies drop the disjoint-index restriction. This proves the required inequality even at weak thresholds. It works for products of any fixed number of disjoint witness events by first decoupling one witness against all others together and iterating. For the upward coupling on an arbitrary increasing Poisson test of this kind use the following construction.

Partition the region into nested finite cells with mesh tending to zero, generating the Borel sets. Conditional on cell counts, sample locations independently and uniformly within cells. The conditional probability of the increasing event is increasing in the vector of counts by appending points. Thus the count vector given the event can be sampled coordinate by coordinate by quantiles above the original independent Poisson counts: given the previously sampled counts its next mass function is tilted by a nondecreasing function of that count, by integrating out the remaining independent counts. Given both count vectors sample the point locations with the appropriate marginal conditional laws, including the event for the second vector. The marginals are exact at every mesh. Couplings are tight and a subsequential weak limit almost surely has inclusion of the ordinary process in the conditioned one. Indeed the integral against each nonnegative continuous function of the first measure is bounded above by that against the second plus the modulus at the mesh times the first count. Use a countable dense set of functions, tight counts and weak convergence. Null boundaries of the fixed compact containing rectangle have no mass. A probability kernel given the original configuration exists since finite point measures are a standard Borel space. It can be sampled using fresh randomness. Conditional on all primary data keep all independent secondary marks on retained points and draw fresh ones on additional points. This gives the required bounded density also for the marked law.


### Effect on the two problems

Let $B_0=C_0 Q_r$, $M_J,M'_J$ be the old and new totals. On $E_z(C_0)$ the old witness prefix to $a_J$ and suffix from $b_J$, of values $l_J,r_J$ with their offers, satisfy $l_J+r_J\ge M_J-2B_0$. By the connections any old prefix ending in the box has value at most $M_J-r_J+B_0$ and any old suffix from it at most $M_J-l_J+B_0$. Thus such separate pieces together have total at most $M_J+4B_0$. Every old segment between any two points in the box has score at most $4B_0$ by attaching these witnesses.

On success let $H$ be the supremum of new scores of segments in $N_1$ with both endpoints in $N_0$. Then $h\le H\le H_*Q_r$. Every segment in the band with endpoints in $N_0$ leaving $N_1$ has nonpositive score. In fact decompose its visits to $N_0$ by the excursions leaving $N_1$. Each such excursion has two legs inside $N_1$ with span $\ge W_r/2$, thus each of score at most $-8H_*Q_r$. The middle between the two legs uses no changed marks and has endpoints in $\mathcal Q_z$, hence score at most $4B_0$. For $j\ge1$ excursions the remainder consists of at most $j+1$ pieces in $N_1$, each of score at most $H_*Q_r$. These cuts are possible on the last and first visits before and after a genuine exit, with a one-column tolerance at a jump. Equivalently cut the legs at crossings of $2W_r$ in the absolute transverse coordinate, putting each entire crossing jump on one side; it costs a single step of rounding and both positions stay in $N_1$. There are finitely many such excursions since the path has finitely many jumps and constant velocity between jumps in the transverse coordinate.

A new route using a changed mark has an old prefix up to its first such use and an old suffix after its last. The intervening endpoint states are inside $N_0$ because of the two-column margin. Conversely keep the old witnesses outside $[t_z-2r,t_z+2r]$ and join via a segment within $B_0/2$ of $H$ by the old connections, still available. Consequently
$$
 M_J+H-5B_0\le M'_J\le M_J+H+4B_0.
$$
The new witnesses have slack at most $9B_0$ and retain the required location and disjoint prefixes. Any new route of slack at most $9B_0$ must use a changed mark and have score at least $H-18B_0$ between first and last uses. This piece stays in $N_1$. Therefore any two such routes, one in each problem, must use a common mark in $\mathcal Q_z$.

Call these last two conclusions together $F_z$. At most a bounded number of $F_z$ can hold in one diagram. Indeed if $t_z\le t_w$ and $t_w-t_z>5r$ the $w$ witnesses contradict the compulsory meeting at $z$. Otherwise the $z$ witnesses meet in $\mathcal Q_w$ within their location bound, so the transverse coordinates of the two centers differ by at most $(C_0+5)W_r$. Use the assumed packing of centers.

For the first moment in (1), use the input success test above for $G_z$, paying the bounded density and factor two to bound the expectation of the sum by $C E\sum_z\mathbf1_{F_z}$. For the second moment use in addition the first-moment input test with $C_0'=H_*+10 C_0$ and failure probability $\epsilon/2$, intersecting at each center before changing anything. Write $Z$ for the count on the left and $Z'$ for the enlarged first-moment count. A change at $z$ succeeding as above gives $Z'_{\rm new}\ge Z_{\rm old}-C$. Indeed only boundedly many other test boxes intersect it. Elsewhere old witness paths can still be used verbatim by ignoring new clocks, and all old connections remain, with both states at new marks handled by ignoring them. The slack increases at most by $H_* Q_r+4B_0$. The counted first-moment tests use only the unchanged boxes. Charge $Z_{\rm old}$ at each old occurrence to $C+Z'_{\rm new}$ on success by the same bounded density and conditional probability. This gives $E Z^2\le C E[(C+Z')\sum_z\mathbf1_{F_z}]\le C'$, also with the exterior fixed. This proves (1).

## 2. Observing a failure on a larger scale

Set $B=R_0+2$. For each $o,r$ take $z=z_r(o)$ with time rounded to a multiple of $r$ and transverse distance at most $W_r$ from $o$, using the nearest station on a grid of spacing $\lfloor W_r\rfloor$ at the new time. For a large fixed $D$ consider
$$
 \mathcal C_z=\{|t-t_z|\le B r,\ |P_z|\le D W_r\}.
$$
The test box for (1) at center $z$ and duration $B r$ is inside this cylinder by (1) of the geometry note for $D$ large, and the centers have bounded multiplicity per packing rectangle in these new units. Write $\mathcal F_z$ for the data outside $\mathcal C_z$.

At all but a fraction $\delta_0/4$ of radii the following requirements are available simultaneously for every positive $o$ with overwhelming probability, by parts 3--5 of the independent interval note and the simultaneous estimates in part 4 of the response note. In the following paragraph positions are measured from the line through $z$ in $W_r$ units and scores in $Q_r$ units.
1. On the time interval of radius $30 B r$, the two supplied ordinary witnesses have bounded positions and all absolute scores of pieces bounded. First apply part 4 of the independent interval note at their meeting, within one time and one space step of $o$.
2. In the cylinder time interval the paths tested at the start of this note have bounded positions and absolute scores on every piece, and transverse modulus $\le C(d+L/r)^\alpha$ on durations $\le dr$, $0<d\le1$. Their position bound follows from the test window by the rounding of $z$. Their restrictions to this time interval have slack $\le Q_r$ for their own endpoints, so the connection and path controls apply to the pieces, independently of $\sigma\le1$.
3. Now choose $D$ larger than ten times these position bounds and the containment requirement. From each witness at $t_z-2B r$ one can join every cylinder point, then connect to the witness at $t_z+2B r$, with lower score and range bounded by constants depending also on $D$. Every segment between cylinder points, or between the two witness cuts at bounded witness positions, has a uniform upper score bound even if it leaves the cylinder. Both assertions hold also with conditional probability at least $9/10$ on refreshing the cylinder. Indeed they use only the compact estimates at fixed enlargements, involving the witnesses merely through their bounded positions at the two cuts. Use the last paragraph of the independent interval note to impose the conditional tests. One may choose the original level $Z$ for that frequency assertion before fixing $D$: the interval tests are independent of the chosen compact windows and have the uniform estimates stated there.

Call these radii regular and write $C_1$ for a large constant in the resulting comparisons. At a regular radius, for each successful replacement of the cylinder:
* each maximum changes by at most $C_1 Q_r$;
* $E_z(C_0)$ holds after replacement at duration $Br$ for fixed large $C_0$;
* any old route can be restored with a slack increase of at most $C_1 Q_r$, retaining its prefix up to its first cylinder visit, or instead its suffix from the last one, with a route avoiding the change kept as it was.

To verify the assertions, use the two outside values of each witness as in part 1. Their sum differs from its maximum by at most $C Q_r$. Every old prefix to the cylinder or suffix from it has value at most the respective outside value plus $C_D Q_r$, by comparison with the old connections. These bounds cover new prefixes up to their first visit and new suffixes after last visit. The new middle upper bound gives the required upper bound on each new maximum. Conversely use the new connections between the old witness cuts through any one fixed point in the test box, preserving the strict disjointness of the prefixes through $t_z-4Br$ and giving the lower bound and the event $E_z$. To retain an old prefix connect at its first visit to the witness at the later cut. Compare to the upper bound on its old suffix, and use the new optimum bound. The reverse construction retains an old suffix. For a precise convention at the walls, use the stations immediately before and after the first and last potentially changed mark, including ignored marks if necessary. One may use all the connection tests with a fixed extra two-column margin, hence with $D+1$ for large $r$. For a path with no such mark keep the path. The new paths between the witness cuts have the asserted bounds because the old outside paths there do and all new connections have bounded range and lower score. This proves the assertions with changed fixed constants.

Take $I_z=\mathbf1_{E_z(C_0)\cap G_z}$ at duration $Br$, using (1) with $j=2$, $\epsilon=1/10$. In particular at a regular radius of a positive site,
$$
 E[I_z\mid\mathcal F_z]\ge1/2 .
 \tag{3}
$$
This is a bound on the integral over independent fresh cylinder data evaluated at the old exterior. The old witnesses provide the implication for a set of fillings of probability at least $9/10$, and $G_z$ uses only coordinates being refreshed and succeeds with probability at least $9/10$. Conditional expectations below are always this product integration at the exterior, so nested integrations agree by Fubini.

Given that exterior, price crossings of the cylinder time interval by their best prefix and suffix values from the exterior at the two time faces. Forbid paths going outside the cylinder or using external clocks inside the interval. Missing prefixes may be given price $-\infty$. Consider crossings of slack at most $2\sigma Q_r$ for this restricted problem, with $A\ge-M_0 Q_r$ and staying within radius $(D-1) W_r$. Let $B_z$ denote failure in either class of the two tests on $|t-t_z|\le(R_0+1)r$ with tolerances $\eta W_r/2,\eta r/5$. For every fixed $M_0$ and $\xi>0$,
$$
 P(B_z\mid\mathcal F_z)\le\xi
 \tag{4}
$$
for small enough fixed $\sigma>0$ and then large $n$.

For clarity, this follows from parts 2--5 of the packing note with the following restrictions. Work at duration $2Br$ in its corresponding units, comparable with ours. Extend the interior field independently whenever unrestricted path controls are needed for probability bounds. Use (4) of the packing note at a sufficiently large constant $H$ so every crossing tested here meets it, including the specified lower score and both endpoint bounds. For separation its small boxes are inside the cylinder since the desired diameter can be taken less than any fixed fraction of the margin, and avoiding paths are tested in the same restricted graph. Insertion inside those boxes is allowed. In part 5 the very close pair estimate for ordinary crossings applies directly since it uses only the two paths. Use a finite collection of smaller time bands strictly inside the interval so every interval of length $\eta r/5$ in the test contains one, and choose the diameter and then slack small enough for all their tests, with total error $\xi$. For tested paths, any source clock outside the cylinder is excluded. In the broadcast convention this changes no scores on paths staying within the indicated margin. The same holds for the paths inserted in the small boxes. This proves (4) with constants independent of the exterior. If no eligible pair exists, there is no failure.

Suppose a regular radius $r$ fails the desired test at $o$ and another regular radius $r'\le r/B_*$ is given. Put $w=z_{r'}(o)$. Then $\mathcal C_w\subset\mathcal C_z$ by (1) of the geometry note, and, for sufficiently large $M_0$ chosen before $\sigma$ and $B_*$ sufficiently large after it,
$$
 E[I_w\mathbf1_{B_z}\mid\mathcal F_w]\ge1/2 .
 \tag{5}
$$
Indeed a diameter failure within or close to the smaller time interval persists at a time just outside it by the modulus in item 2 above, with displacement in time at most $(2B+5)r'$. Separation remains greater than $\eta W_r/2$. A disjoint interval contains on one side a subinterval of length $\eta r/5$ avoiding the smaller time interval. Retain those portions of the two offending paths on replacing $\mathcal C_w$, using the restoration argument on that side. Their new slack is $\le\sigma Q_r+C_1 Q_{r'}\le2\sigma Q_r$. Restricting to the larger cylinder interval keeps them within radius $(D-1)W_r$ since untouched parts of the offending paths and of the smaller witnesses have the original larger-scale bounds. The new connections have range $C_D W_{r'}=o_{B_*}(W_r)$ and reduced score bounded below by $-C_D Q_{r'}$. The retained portions have the piece bounds in items 1--2. Thus the new lower score threshold is met with a fixed $M_0$, chosen with $\sigma\le1$ before taking $B_*$ large. Optimizing exterior portions does not increase the slack. These paths witness $B_z$ and the same probability argument as for (3) proves (5). The smaller replacement occurs strictly between the larger time faces for large $B_*$.

## 3. Summing the conditional bounds

At fixed radii let $D_z$ be the indicator of (3), $D_{z,w}$ the indicator of (5). We have
$$
 \sum_z E D_z\le C_2,\qquad
 \sum_{w:\mathcal C_w\subset\mathcal C_z} E[D_{z,w}\mid\mathcal F_z]
            \le C_2\sqrt\xi .
$$
The first follows by summing $2 E I_z$. The second follows by summing $2 E[I_w\mathbf1_{B_z}\mid\mathcal F_z]$ by nested integrations, then using Cauchy--Schwarz, (4) and the second moment (1). For (1) condition first outside the union of the smaller test boxes and integrate the remaining part of the larger cylinder. The key point is that $B_z$ is one event for all children, and the constant $C_2$ is independent of their scale ratio, of $\xi$ and of $\sigma$.

A decreasing list of $k+1$ radii with successive ratios at least $B_*$ now has expected number of nested sequences satisfying the initial and successive tests at most $C_2(C_2\sqrt\xi)^k$. Each initial segment is measurable outside its final cylinder, so one can condition and sum from the last step back. Fix $\xi$ so small that $2(C_2\sqrt\xi)^{\delta_0/4}<1/2$, then $\sigma$, then $B_*$. Split dyadic indices modulo an integer $b_*$ with $2^{b_*}\ge B_*$. If more than a fraction $\delta_0$ fail at any positive site and the simultaneous geometric tests hold, some class of $j\ge c_{b_*}\log n$ indices contains at least $\delta_0 j/2$ regular failures. By (3) and (5) they give a nested sequence with $k\ge\delta_0 j/4$. Sum the first moment over the at most $2^j$ lists in this class, then over the fixed classes. The probability is at most $C n^{-c}$ as asserted.

