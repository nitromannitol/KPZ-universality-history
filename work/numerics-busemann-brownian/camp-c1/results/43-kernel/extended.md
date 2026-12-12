# Clock costs with the feasibility constraints included

Use the two-rate law of [29](../29-clock/check-input.md), $0<a/b<1/2$, and the fixed label $p>m_0$ and supporting parameters $\lambda,r,v$ of [33](../33-growth/shape.md) and [34](../34-ages/ancestry.md). All station indices in 43 are **downstream**. Fix a duration $t$ of the Poisson clocks on the line and write $w=W(t)$ as in [38](../38-cells/flat.md). Write $j(l)$ for the station of site $l$. The physical order and constraints are
$$
 \ldots,P_j,D_j,P_{j+1},D_{j+1},\ldots,\qquad
 D_j\le P_j,\quad P_j\le D_j+1,\quad P_j\le D_{j-1}.
$$
We introduce an integer kernel $C_t(l,k)$ recording the least cost from site $l$ to site $k$ through this clock word with **additional** walks along the constraints. It differs from the raw cost used for priority in [39](../39-words/rank.md). Its charged cost will be
$$
 E_t(l,k)=C_t(l,k)+\lambda(j(k)-j(l))-rt .
 \tag{KE1}
$$
Use a pair of time subscripts instead of duration to indicate a particular word interval when necessary. In particular costs add under concatenation.

## 1. Paths and composition

Write $J(l,k)$ for the least directed walk cost from $l$ to $k$ using the inequalities $H_k\le H_l+d_{kl}$ above, with edge cost $d_{kl}$. Allow the trivial walk of cost zero. Infinity denotes nonreachability. The min-plus action on heights is
$$
 (J H)_k=\inf_l(H_l+J(l,k)).
$$
These walks move weakly downstream and only by nearest-neighbor steps. $J$ is the identity on feasible profiles. With data finite on a finite nonempty set and infinite elsewhere, it gives a feasible extended profile, by the walk inequalities. More precisely, it is the largest feasible minorant with $+\infty$ allowed. It is zero cost from $D_i$ to $D_j$ for $j\ge i$. Site $P_i$ instead of $D_i$ as source gives the same values at departures. At a given station the two sites communicate both ways at costs at most one.

At each opportunity apply the upper-bound substitution of 35. In paths traced backwards, a tested site must take an edge to an entry of that upper bound at the indicated cost. All other sites stay. In addition permit arbitrary finite walks as in $J$ before and after each substitution and at intermediate times. For paths between prescribed sites we need only the finitely many opportunities at stations between the two endpoints. With time endpoints taken consistently the following properties hold.

* $C_t(l,k)$ is finite precisely for $j(k)\ge j(l)$. Within a single station a backwards substitution can always use a site at that station, and the endpoint walks can connect the rest. Changing an endpoint phase changes the cost by at most one for each such endpoint.
* The full matrix is the product of $J$ and the substitutions, with $J$ also inserted at every intermediate cut. After one initial $J$, the others are redundant for its action on heights, since a substitution preserves feasibility. Thus $C_t(l,\cdot)$ is the output from the feasible initial column $J(l,\cdot)$. One may use arbitrary finite minima of input columns plus offsets. An arbitrary feasible input propagated by the raw rules still gives the same output with these extra walks, and a minimizing raw path with that input attains the same minimum. Indeed the lower bound on each path follows by the successive inequalities, and the backwards cone for raw paths from each given terminal is finite by [35](../35-order/ancestors.md). At a cut into two successive words the kernel composes by minimizing the sum over the intermediate site.
* Inserting clock opportunities cannot decrease any of the costs with fixed endpoints and unchanged duration. This uses the increasing substitutions, each raising or preserving a feasible profile. Existence of a particular path of a given cost through given intermediate locations can also be compared on deleting opportunities. Replace a lost required step by the corresponding voluntary constraint step. For specified length intervals a path is witnessed by the indicators of the clocks at its occupied sites, including the stays between its jumps.
* The costs have the Monge property of (WO2). Two paths in opposite order at their endpoints meet, and exchanging their continuations gives the required inequality. Indeed at a single substitution there is no strict order reversal between distinct sites with distinct parents. Between substitutions the voluntary walks can be performed sequentially, with nearest-neighbor steps. Equivalently the inequality holds for each factor and is preserved by taking the minima in the product.

These facts also apply under truncation to a finite station interval containing both endpoints, retaining all internal edges. At the upstream wall an infinite predecessor represents the missing neighbor. On passing back to the line, no path with the specified endpoints could have first gone outside the interval.

## 2. Reversal

Reflect stations and exchange phases by $\iota(P_j)=D_{-j}$ and $\iota(D_j)=P_{-j}$. Reverse the word in time and use the transformed opportunity at each step. This gives the swapped rates. Pathwise the two kernels satisfy
$$
 C_t(l,k)=C'_t(\iota k,\iota l).
 \tag{KE2}
$$
Indeed transpose reverses factors in a min-plus product. The transposed $J$ becomes $J$ again after the site change, by reversing the three types of constraint. For an opportunity at $i$ with substitution matrix $T_i$, consider the transposed factor of $J T_i J$, before changing the site names. Apply the transpose to dual feasible heights $y$, so $y_l\le y_i+d_{il}$ for any constraint into $i$. In $T_i^{\mathsf T}y$ the entries at $l\ne i$ are unchanged, because the extra candidates $y_i+d_{il}$ cannot lower them. The entry at $i$ becomes $+\infty$. Closing again by the transposed $J$ restores exactly the upper bound for $i$ from the reversed neighbors. The other entries are unchanged since closure is increasing and had fixed $y$. Equivalently this is one dual substitution, between two dual closures, as required. This check on finite intervals proves (KE2) on the line.

## 3. A common lower bound on cost

**Lemma 1.** There is $c>0$ such that for any deterministic input station interval $I$ of at most $w+2$ stations there is a nonnegative random variable $L_I$ measurable in the word alone, with $\|L_I\|_q\le C_q$ for every $q\ge1$ uniformly for $t\ge1$, for which
$$
 E_t(l,k)\ge
 \sqrt w\left(c\,\frac{|j(k)-j(l)-vt|}{w}-L_I\right),
 \qquad j(l)\in I,\quad\text{all }k .
 \tag{KE3}
$$
The same assertion holds with the **output** confined to $I$, by (KE2). The lemma is available in either rate order.

**Proof.** Translate $I$ near zero. For $t$ large run stationary comparisons over the given word with each of $\widetilde p=p\pm1/\sqrt w$, pinning at $D_0(0)=0$. Each comparison has parameters denoted with a tilde, and heights $\widetilde H$. By [PR4](../41-priority/minima.md),
$$
 |\widetilde\lambda-\lambda|\asymp w^{-1/2},\quad
 |(\widetilde v-v)t|\le C w,\quad
 |(\widetilde r-r-v(\widetilde\lambda-\lambda))t|\le C\sqrt w,
 \quad W(t;\widetilde p)\le C w.
$$
These deterministic comparisons do not depend on the order of phases. On each path the cost before charging bounds the height difference below in the sense $C_t(l,k)\ge \widetilde H_k(t)-\widetilde H_l(0)$. Thus
$$
 E_t(l,k)\ge
  (\lambda-\widetilde\lambda)(j(k)-j(l)-vt)
        - C\sqrt w
        +U_k(t)-U_l(0),\qquad
 U_l(u)=\widetilde H_l(u)-\widetilde r u+\widetilde\lambda j(l).
$$
For $A\ge1$ the maximum of $|U_k(t)|$ on $|j(k)-vt|\le Aw$ plus the maximum of $|U_l(0)|$ on $I$ has every fixed $q$-norm at most $C_q\sqrt{Aw}$. This is the characteristic and spatial estimate used in [38, count](../38-cells/count.md), with at most $Cw$ extra spatial displacement for the tilted center. For the swapped rates the same bounds hold by [37, Lemma 3](../37-avoidance/excursions.md), or the comparison in [37, Lemma 4](../37-avoidance/dual.md) for the characteristic path estimates. First phases cost at most one extra unit.

Choose the sign so the linear term is positive, and take $c$ less than half its uniform normalized coefficient. The positive part of the supremum of $c|j(k)-j(l)-vt|/w-E_t(l,k)/\sqrt w$ is word-measurable. Its tail at $R$ is bounded for large $R$ by
$$
 C_q\sum_{A=1,2,4,\ldots} A^{q/2}(R+A)^{-q},
$$
using the range up to $w$ and then dyadic annuli. This is $O_q(R^{-q/2})$, sufficient for every moment. For bounded $t$, use $j(k)\ge j(l)$ on finite entries and $E_t\ge \lambda(j(k)-j(l))-rt$, decreasing $c$ if necessary. $\square$

## 4. Spatial regularity

For fixed $B\ge1$ consider the input window $|j(l)|\le B w$ and output window $|j(k)-vt|\le B w$, allowing a common translation. Write $x=j(l)/w$, $y=(j(k)-vt)/w$ before any common translation. Use linear interpolation in one variable at a time for the departure-to-departure costs on their spatial lattice. Enlarge by neighboring lattice sites when needed. These costs are finite on the rectangle for all sufficiently large $t$ by (SG7).

**Lemma 2.** For every $0<\alpha<1/2$ the sup norm and the joint spatial Hölder seminorm with exponent $\alpha$ of
$$
 (x,y)\longmapsto E_t(D_{j(l)},D_{j(k)})/\sqrt w
 \tag{KE4}
$$
are tight on each such rectangle as $t\to\infty$. The scaled costs for either choice of endpoint phases differ there by at most $2/\sqrt w$.

**Proof.** Run the two tilted stationary comparisons of [CE6](../38-cells/triple.md) at $p\pm K/\sqrt w$. At fixed $B$ the probability of the required bracketing tends to one as first $t$ and then $K$ go to infinity. Use any fixed input $l$ in the window, and outputs $D_i,D_j$ in the other window, $i<j$. By Monge and the bracketing of the compared stationary ancestors,
$$
 Y^-_j-Y^-_i
 \le C_t(l,D_j)-C_t(l,D_i)
 \le Y^+_j-Y^+_i,
$$
where $Y^\pm$ are the tilted departure profiles at time $t$. For example, the path for $Y^+_j$ starts to the left of $l$. Swapping with a minimizing path to $D_i$ gives a candidate for $Y^+_i$ and one for $C_t(l,D_j)$, proving the upper bound. The same comparison for the reversed system in (KE2) gives the input modulus. If the reversed tested sites are first phases, use the same comparison at departures and the phase difference bound. 

The tilt adds a deterministic Lipschitz contribution $O(K)$ to (KE4). Centered spatial increments have every $q$-norm bounded by $C_q\sqrt{|i-j|}$ by (ST1), uniformly at the tilted labels. After scaling and interpolation they have the tight Hölder seminorms by dyadic chaining with $q(1/2-\alpha)>1$. At lattice points the phase errors of at most two more units contribute at most $2 w^{\alpha-1/2}$ to each directional seminorm, up to a constant for the number of endpoints changed. Interpolation preserves these estimates up to a constant. Separate directional bounds give the joint bound. All comparisons may be made simultaneously in the other variable.

For the additive level use an original stationary process and its ancestor of the output nearest $vt$. With probability arbitrarily close to one it starts in a fixed multiple of $w$ around zero, by (OR5). The extended cost there equals the difference in heights along this path after charging, because the raw path already attains the value and extra walks cannot lower it. The spatial and characteristic bounds used in Lemma 1 show tightness after division by $\sqrt w$. Apply the seminorm estimate on the enlarged fixed window to get the desired bound on levels. $\square$

## 5. Localizing the kernel

**Lemma 3.** In a word of length $t\ge1$ consider the two endpoint windows of Lemma 2, with any $B\ge1$. For $D\ge 2B+4$, restrict all paths during the word to the moving station interval of radius $Dw$ about $vu$ at time $u$. The probability that **any** kernel value between these windows changes is at most $C_q D^{-q}$ for every $q\ge1$. The same holds after translating the center and including both phases.

**Proof.** Use stationary sweep paths from departures nearest $vt\pm 3Dw/4$. With probability at least $1-C_qD^{-q}$ they stay within $Dw/8$ of their respective characteristic lines by [39, Lemma 5](../39-words/blocks.md), adjusting constants for rounding and bounded $D$. They then strictly enclose the endpoint windows. Each path is minimizing in the extended kernel for every portion by attainment on the stationary profile. A minimizing path with endpoints inside can be confined between the two paths without increasing its cost. Whenever it goes outside, use the bounding path between the exit and return meetings. At a time of voluntary jumps, do them successively relative to the bounding paths before or after the forced substitution. The two bounding paths stay strictly apart. A forced step alone cannot reverse the order strictly without a meeting, and voluntary walks use neighboring sites. One can use finite minimizing paths since the endpoint interval is finite in space and the observation duration finite. This proves the confinement claim. The restricted minimum is measurable in just the clocks in the indicated tube. For instance in the finite station range split the time axis at the finitely many changes of the tube and use the voluntary walks inside the allowed sites. An endpoint convention including both limiting windows at a change is harmless, and the enclosing paths are strictly inside on the good event. $\square$

Thus values on finitely many spatially separated pairs of windows in a short word can be compared to independent full-word values by replacing the exterior of each tube independently. The probability cost is the sum of the bounds in Lemma 3 for the original and replaced words. This conclusion concerns the integer cost, without any agreement of special tie rules.

