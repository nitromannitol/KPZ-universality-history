# Prescribing connections and testing two separated passages

Use the compact sets of nonzero slopes and bounded i.i.d. laws of [96](../96-geometry/proof.md). Use the same moving frame $x$, $T,W,A$ and the score $e=R(\pi)/A$, and let $d_x$ denote the diameter in this frame. We use two consequences of [105](../105-probabilities/proof.md), both with the following convention. For any fixed $0<\epsilon<1$ interval powers are $1-\epsilon$ above and $1+\epsilon$ below. The powers of the duration determining minimum normalized interval widths can be fixed independently of $\epsilon$, as can all geometric parameters below. Multiplying a duration, width or interval size by a positive constant is allowed by decreasing the exponent for the minimum width. All test multiplicities below are bounded constants after the geometric parameters are fixed.

## 1. Two disjoint tubes

**Lemma 1.** On a slab of duration comparable to $T$ and a fixed window take a deterministic pair of tubes with disjoint counted sites over the same time interval. Their time lengths are a fixed positive fraction of $T$ up to integer rounding. Specify nonempty station windows on their starting and ending cuts. On each tube impose the following test on its own weights. Upon completing the counted interval by independent product weights off this tube, the probability that every kernel between the two specified windows equals the kernel confined to the tube must be at least $1/2$. Call this test $C_{\rm tube}$.

Conditioning on the exterior of a tested tube, take arbitrary nonempty sublists in its two windows with arbitrary fixed offsets. Write $V$ for their optimal total value restricted to paths inside the tube. Then, for some $\lambda>0$, for $T^{-\lambda}\le r\le1$,
$$
        \mathbb P\{C_{\rm tube},\ |V-a|\le r A\mid
                              \text{exterior of the tube}\}
                    \le C_\epsilon r^{1-\epsilon} . \tag{T1}
$$
Here $a$ may be any fixed value in this conditioning. Either raw or centered passage scores are allowed. Further, for each prescribed error probability and fixed original window, one can put a bounded deterministic list of such tube pairs on a given time strip of length comparable to $T$, with the tubes in an enlargement of the window by two units, so that except on this error **any two disjoint geodesics** in the original window across the strip use the two members of some pair throughout their common subinterval, including the specified windows at the cuts, and the two tests pass. The windows on the same cut are separated by a fixed positive distance in $x$.

**Proof.** In (T1) upper bound the probability by twice the probability of the interval test using a full independently completed kernel. Indeed on $C_{\rm tube}$, given the tube weights there is agreement with the restricted value with probability at least $1/2$. The completed kernel uses a full product slab even conditionally on the original exterior. Apply (L1), changing offsets if needed for the plane.

For the list use [103, §2](../103-starts/proof.md). By (Q1) and (G4) choose a small fixed separation $\rho>0$ attained somewhere by each pair, and by (G3) control oscillations over lengths $2hT$ up to $\rho/1000$ for sufficiently small fixed $h$. On short intervals of length between $hT/2$ and $2hT$ use windows of radius $\rho/50$ about a mesh and tubes of radius $3\rho/50$. It suffices to consider pairs at center separation at least $\rho/2$. For each tube the unrestricted completed kernels agree with the restricted ones except with probability at most $C\exp\{-c(\rho h^{-\xi_1})^{\theta_1}\}$ by the two enclosing rays and exchange as in (B1) there. The probability of a failed conditional test is at most twice that by Markov. This pays for the $O_\rho(1/h)$ tests on sufficiently decreasing $h$. These tests depend only on the given strip. This proves the lemma.

In particular an **approximately** optimal path can be tested by using its tube and cut windows as restrictions on the whole maximization. If the witness has loss at most $rA$, the restricted value has at most the same loss. The paths attaining the restricted value need not stay in any narrower interior. In a comparison of two such constrained maxima, one using the other tube on this interval, the latter maximum is fixed when conditioning away the first tube, provided the remaining restrictions do not use the removed variables.

## 2. A prescription with simultaneous upper estimates

We need a version of (L1) in one full independent reference array at scale $t$ with $F=A_t$, $u=W_t$. Use its own transverse coordinates $x'$ with a real origin. Take windows $I,J$ of radius at most $\nu$ in these coordinates, in a fixed region $|x'|\le R$, and nonempty sublists with arbitrary fixed offsets. Write $V$ for the optimum with offsets and $m_*$ for the sum of the two largest offsets, one from each list. For any $D_0\ge2$ there are $C_1,b_1>0$ such that for each $0<\xi_0\le1$, choosing $\nu>0$ sufficiently small, one may impose
$$
 \begin{split}
 |V-m_*-y|&<r F,\\
 |K(i,j)-(V-m_*)|&\le\xi_0 F\qquad(i\in I,\ j\in J),\\
 R(\pi)/F&\le C_1(1+\log(2+|x'_{\rm start}|))-b_1\operatorname{diam}_{x'}\pi
                       \qquad(\text{all pieces})
 \end{split}\tag{T2}
$$
with probability at least $c_\epsilon r^{1+\epsilon}$ for $t^{-\lambda}\le r\le1$, $|y|\le D_0 F$ and sufficiently large $t$. Here $K$ is the full centered kernel. In particular the second and third requirements have constants and window choices independent of $r,\epsilon$. The same $C_1,b_1$ work for all $\xi_0$.

### Proof of (T2)

We use the proof of 105 on the entire slab, with one additional event on its two outer parts. This avoids having to bound the size of an intermediate window in terms of an upper constant that itself depends on that window. Split the slab into thirds with rounded cuts. Call the first and last thirds the sides.

With probability at least $3/4$ impose the following on the sides. In $F,u$ units use (G3) with a fixed large multiplier for all subpieces on each side, and require each outer window site connected to the corresponding site nearest $x'=0$ at the adjacent interior cut with centered score at least $-C_2 F$. These assertions follow from (G3)–(G4). Given these sides there is a probability bounded below for the whole statistic $(V-m_*)/F$ to be above $D_0+2$, using [98](../98-gains/proof.md) in the middle between the two central sites and the best offsets. Likewise there is a probability bounded below for it to be below $-D_0-2$. Indeed on the middle third impose an upper estimate (G3) with large fixed multiplier, in its own units up to scale comparison. This decreasing event has probability at least $1/2$. Together with the side estimates the three upper bounds give for any full path with the outer window constraints
$$
                        R(\pi)/F\le C_3-c_3\operatorname{diam}_{x'}\pi .
$$
Use the bounded outer start and absorb finitely many logarithms with part of the penalties. Thus a path with a middle starting site outside a sufficiently large fixed window already has the required strict loss. For middle starts inside that window use the negative event of 96 on the middle third with loss sufficient to pay for both side upper bounds (use the final-site bound on the last side). This too is decreasing, so the combined probability is at least the product by positive association. Stationary estimates are used only to prove these product probability bounds.

Now take two independent middle copies keeping the sides fixed. With conditional probability bounded below we have the indicated low and high statistics respectively. Require in each middle copy and the two sides bounds on $U'$ of [105, §2](../105-probabilities/proof.md) in the full units. On the sides these can be imposed initially by taking a large enough constant for the $3/4$ event, using the strip estimates or their restriction to a third. On the middle copies take the constant after the low and high probabilities have been fixed. The latter probabilities are uniform over the indicated sides. Splitting at the two cuts and any one interface in the middle, one gets $U\le H$ simultaneously in every such hybrid at a fixed $H$. Here, if needed, use the strip bounds with displacement coefficient $2b$ and logarithmic coefficient $K_0/8$ in the four pieces, taking $b$ smaller and $K_0$ larger in (L5) before starting. The sum of all position logarithms is bounded by four times the first and four times $\log(2+\sum|\Delta x'_i|)$, so the spare penalty suffices. In particular any hybrid has a common estimate as in (L2) even if the interface is chosen from the arrays.

Fix the constants of (L2) corresponding to $U\le H+1$. When $|V-m_*-y|< F$, an attaining path has score at least $-(D_0+1)F$, as the offsets sum to at most $m_*$. Thus (L2) confines it to a fixed larger window. A path between any two window sites with score at least $-(D_0+3)F$ is likewise confined there, on taking that window a little larger. Now impose (G4) on the two **sides** on this larger window with a fixed sufficiently large prefactor to lose at most $1/4$ in side probability. Call the combined side event $G$. The preceding conditional low and high estimates and $H$ still apply on $G$, which has probability at least $1/2$.

In the proof of (L1) replace $w_*$ by $\mathbf1_G w_*$, using the enlarged $H$. The preliminary polynomial lower bound (L7) still holds. Use a moving interface **within the middle third only** between the two middle copies, and the same sides. Each hybrid has the correct product law unconditionally. The bound on the change of $Y$ between successive arrays follows by (S7) in 99 because the changed piece has length comparable to the full length divided by the number of pieces, with one complementary interval of length at least a third. Its proof uses only simultaneous estimates on each full array and the change on that piece. Thus one of the polynomially many hybrids achieves the required interval at weight one on an event of probability bounded below. This proves the needed version of (L7). The local replacement tests in 105 use only pieces wholly inside the middle third (use the rounded middle cuts), with $G$ unchanged in every such replacement. The availability estimate loses at most two boundary pieces. The weight change estimates (L9)–(L14) and conditional covariance proof therefore hold unchanged with the new weight, including at zero weight. This proves the lower interval bound with $G$ and (L2).

For these arrays, between any endpoints in the two given windows one can use the two interior sites of the attaining path and compare the side links by (G4), paying at most $C_4(4\nu)^\theta F$. This gives a lower bound relative to $V-m_*$. For the other direction any kernel exceeding $V-m_*$ uses a path of the stated bounded loss. Keeping its interior sites and using the side comparisons to the two sites of best offsets shows the excess is at most the same bound. Taking $\nu$ small proves (T2).

## 3. Prescriptions with exterior weights fixed

Use the parameters of [92, Lemma 19.2](../92-full/tex/rewards.tex), here denoting the length by $t\asymp T/N$ for a large fixed integer $N$. Write $F=A_t,u=W_t$ as in §2. Take one or two tubes of fixed radius $g>0$ in $x$ with centers $z$ in a bounded range, separated by at least $4g$ in the case of two. The input and output windows have respective centers $z,z'$ at distance at most $B u/W$, and radii at most $\nu u/W$. Sample on **any** deterministic fresh region containing these tubes on the counted layers. The remaining weights have exterior product law. All constants can depend on the fixed bounds on locations, $B,g$, the time comparison and the range $D_0$ of prescriptions, as well as the model.

**Lemma 2.** Except on a set of exteriors of product probability at most $C N^{-10}$ the following tests can be imposed for all sufficiently large $N$, each $0<\xi_0\le1$, sufficiently small $\nu>0$ and then all large $T$. Every path piece must satisfy
$$
       e(\pi)\le C(F/A)(2+\log N)^P
          -c(F/A)(W/u)d_x(\pi)+N^{-3}|x_{\rm start}|.
 \tag{T3}
$$
Every full kernel between sites in corresponding windows must agree with the restriction to its tube. On each tube we may prescribe one of the following.
* For $|y|\le D_0 F$, all kernels between sites of the two windows must be within $\xi_0 F$ of $y$.
* In the notation of (T2), take an interval of length $rF$ centered at $y$, $|y|\le D_0 F$, $t^{-\lambda}\le r\le1$. Require $V-m_*$ to be strictly inside this interval and every window kernel to be within $\xi_0 F$ of $V-m_*$. Use the restricted optimum for $V$.

The lower probability is the product of fixed positive constants for the first type and $c_{\epsilon,\xi_0} r^{1+\epsilon}$ for the second type. With two tubes and the first type on the first tube, the second prescription may use the actual first tube, assuming a deterministic common lower bound on $r$ if that type is used. It need be defined only on the event that the first tube satisfies the first prescription for the **restricted** kernels. Constants in (T3), the threshold for $N$ and the exterior exclusions are independent of $\xi_0,\epsilon$ and all prescriptions.

### Inner and outer estimates

In each tube use a central region of radius $g/3$ called the core. In the full tube impose the upper bound in (T2) on every portion confined there, centered at the tube in $u$ units. This is a decreasing event of the weights of the tube. After conversion, it implies the bound
$$
 e(\pi)\le H_N-c_6 (F/A)(W/u)d_x(\pi)+N^{-4}|x_{\rm start}|,
       \qquad H_N=C(F/A)(2+\log N)^P . \tag{T4}
$$
Indeed $\log(2+(W/u)|x-z|)$ is bounded by a constant times $1+\log N$ plus a term small enough for the displayed position coefficient, by (G2) and $\log(2+y)\le C+4\log N+N^{-4}y$ for $y\ge0$, adjusting constants or using a larger logarithmic multiple.

For the tests of the specified values compute all kernels and maxima **in the core**. The probability of these core tests jointly with the full-tube upper bound, under product sampling on that tube, is at least the asserted one-tube probability. In fact use (T2) on a full independent reference array before discarding unused weights. For the first type use one pair, $\xi_0/3$ and a fixed interval of radius at most $\xi_0/3$ in $F$ units. For the second use radius $r/2$ and tolerance $\xi_0$, decreasing the minimum-width exponent $\lambda$ to allow this. In each case every required full-array kernel is at least $-(D_0+2)F$. By the bound in (T2) any path from these windows leaving the core has smaller score for all large $N$ independently of $\xi_0$. The starting positions are bounded in short units and $gW/u$ tends to infinity. Thus all core values are the same as those in that reference array and the one-tube lower bound follows. Furthermore whenever the upper bound in that tube and the core tests hold, the restricted tube kernels equal the core kernels by exactly the same excursion estimate.

Use a decreasing test on the actual array using **no core weights**. Require (T4) on every piece with all its counted vertices outside the cores. This includes a piece whose uncounted first vertex is in a core. This event depends only on the noncore weights. By (G3) applied to the whole interval in its own units with multiplier a sufficiently high power of $2+\log N$ and then converting as in (T4), the test has product failure at most $C N^{-20}$. Take $c_6$ the smaller of the available constants. By Markov, except on a set of exteriors of measure at most $C N^{-20}$, this exterior test on the noncore weights has conditional success probability at least $1/2$ before prescriptions. This choice uses no prescription or window tolerance.

### The overlapping regions

On the simultaneous upper tests, split any piece into portions as follows. Begin outside if its first site is not in a core. Follow it under the outside test up to the last site before its first core visit. Take the next portion through that core and up to the last site before the first exit of its full tube. The first vertex of this portion is still in the full tube by the step size. If the original starting site was in a core, begin in its full tube instead. After an exit use the outside test from the last site in the tube until just before the next core visit, continuing in this manner. The vertex reached upon an exit cannot be in any core, and the tubes are disjoint with a fixed separation. Empty pieces can be removed. Every internal portion except possibly the first and last has diameter at least $g/2$ in $x$ for large $T$, since it runs between a core and a tube boundary, or in the reverse direction, up to one step at either cut. This gives a bound $C(1+\sum d_l/g)$ on the number of pieces, where $d_l$ are their diameters.

For the position term in (T4), there is at most one initial start with arbitrary position. All later starts are in a fixed bounded range by construction. Thus their costs sum to at most
$$
 H_N+N^{-4}|x_{\rm start}|+
          C(H_N+N^{-4})(1+\textstyle\sum d_l/g).
$$
By (G2), $F/A$ is at least $c N^{-1/2}$ and $(F/A)(W/u)=A/F\ge c N^{\xi/2}$. For $N$ large the positive diameter coefficient in this last bound uses at most half the available negative one. Since $\sum d_l\ge d_x(\pi)$, this proves (T3). Excursions from window to window leaving the tube, and connections between opposite windows, have diameter at least $g/2$ at bounded starting position and hence score at most $-C' A$ for any prescribed $C'$ by first taking $N$ sufficiently large. Thus the full and restricted kernels within the prescribed windows agree.

### Conditional probabilities

Given the weights of the core, the test of its prescribed values is fixed. The upper test inside the full tube is decreasing in the remaining tube weights. The outside test is also decreasing in these weights. Positive association in the remaining weights, followed by integration in the core, therefore gives a lower bound by the product of the one-tube lower probability and the conditional probability of the outside test. The latter is independent of the core. This argument works also when the other noncore weights are held fixed.

With two tubes first do this integration on the second, fixing all the first tube including the part outside its core and also all remaining fresh data. On success of the core and upper tests in the first tube the prescription in the second is defined because the restricted kernels of the first are then its core kernels. The conditional result removes the second prescription, leaving its uniform lower factor and the outside test averaged over the second tube. This average is decreasing in the noncore variables of the first tube and uses none of its core weights. Repeat on the first tube and integrate the remaining fresh data. The outside probability at least $1/2$ can be absorbed in the constants. This proves Lemma 2.

## 4. High rewards and two routes

Here are the resulting variants of [92, §§19–20](../92-full/tex/routes.tex). We spell out the parameter choices to keep the constants in the geometry independent of the interval exponent.

### The reward lemma of §19

The statement for one or two high rewards holds as written there with
$$
          s=\lfloor T/M\rfloor,\quad F=A_s,\quad
          P_s=\lceil F_0 A/F\rceil,\quad \tau=P_s s .
$$
In particular the bounds there on avoiding the cores and on leaving a tube can be imposed with arbitrary fixed penalties, and for two passing exteriors one can share the same draw. To verify this use (G2) for the two short-scale comparisons,
$$
 P_s\le C_{F_0} M^{(1-\xi)/2},\qquad
                 (F/A)(W/W_s)=A/F\ge c M^{\xi/2}.
$$
As in that lemma the tubes of fixed small radius $\alpha$ are centered at the nearest stations on the first cut, so tubes in a pair are integer translates. On each of $P_s$ short slices take the same prescribed central start and end as there (the nearest stations along the center line). Use the event in 98 at duration $s$ giving a score at least $F$ in a core of radius $D_0 W_s/W$. It has probability at least $c_0>0$ for a fixed $D_0$ and all large $T$. For $M$ large the radius is below $\alpha/4$. Independence on the disjoint tubes and slices and concatenation give the lower free score $F_0$ in units of $A$ with probability at least $c_0^{2P_s}$.

For completeness, on every slice use (G3) as for (T4), with coefficient $M^{-K}$ in place of $N^{-4}$ for a fixed $K>10$, and multiplier a sufficiently large power of $2+\log M$. Also use (G3) at the original units over the whole reward interval on replacing the counted core weights by independent copies. Its duration satisfies $\tau/T\le C_{F_0}M^{-(1+\xi)/2}$. Each product failure probability is at most $C M^{-6K}$. For the exterior require each failure probability under resampling and auxiliary draws at most $M^{-2K}$, giving loss $C(P_s+1)M^{-4K}$. Under the conditioning on the central paths each slice error increases by at most $c_0^{-2}$, since the other slices are independent. The replacement test is independent of that conditioning. Thus the errors on one or both exteriors cost $C(P_s+1)M^{-2K}$. The avoiding paths agree with the replacement calculation, so (G3) gives the bound $\gamma(1+|x_{\rm start}|)-R d_x$ for any fixed $\gamma>0,R\ge2$ at large $M$. For paths visiting a core sum the slice upper bounds, paying for initial positions by their distance from the bounded position at a visit plus the sum of slice diameters. This gives
$$
                 e\le C(2+\log M)^P-c M^{\xi/2}d_x .
$$
It bounds the free maxima and gives $-R(1+d_x)$ on leaving the visited tube by the fixed positive minimum diameter. For two centers the free maxima under only the central-path conditioning are independent and identically distributed. Their common interval $[F_0,C(2+\log M)^P]$ has probability at least $1-C(P_s+1)M^{-2K}$. Partition into intervals of length at most the prescribed $\kappa>0$. The probability of both in the same bin is at least the square of the common mass divided by the number of bins, larger than twice the error at large $M$. This proves the assertion, including shared draws, without a continuity assumption.

### Two routes of §20

Use the geometry and notation of [92, §20](../92-full/tex/routes.tex), with a fixed large $N$ in place of the record choice. For the time interval of length between $b_1T$ and $b_2T$ this is the pair of routes along the respective interpolated centers $\pm z^{(j)}$, with $N+1$ reward intervals alternating with $N$ connections, input and output rewards bounded by $B\ge2$. All the first two requirements there hold. In the third requirement use a prescribed **interval** of length $r$ in $[-4B,4B]$, $T^{-\lambda}\le r\le1$, and a lower probability $c_\epsilon r^{1+\epsilon}$ for all the requirements including $V_{\rm L}-V_{\rm R}$ strictly inside this interval. Constants and exponents for interval sizes can depend on the fixed duration fractions, location bounds and the compact. As above the geometric requirements and exterior tests work independently of $\epsilon,r$. In particular the duration of a reward can be taken below any further fixed fraction after the other choices, by increasing $M$.

Indeed choose $N$ large, $\alpha\le1/(N+1)$ sufficiently small and $F_0$ large, then $M$ sufficiently large. The $N$ connection lengths $s_i$ lie between fixed multiples of $T/N$, since $(N+1)\tau$ can be kept below $b_1T/4$. The center shifts per connection are $O(1/N)$, bounded by $W_{s_i}/W$ by (G2) for large $N$. The prescribed connection windows of radius $2\alpha$ meet the hypotheses of Lemma 2 for $\alpha$ small enough, uniformly over these lengths. That lemma with $D_0=2$ and tolerance $N^{-3}$ gives (T3) with constant term bounded by a constant $K_1$ independent of $N,\alpha,F_0,M$, diameter coefficient at least one, and scores strictly below $-200 B$ on a switch or prohibited excursion. Take $N$ sufficiently large before choosing $\alpha$. The exterior failures are at most $C N^{-9}$ in total for the connections and arbitrarily small for the rewards after choosing $M$. Require the two reward tests with tolerance $\kappa=1/(N+1)$, giving total mismatch at most one for any choice of one side per reward. All these requirements use disjoint time interiors between successive pieces.

For the last prescription first let the target interval have length $r\le N^{-3}$ with midpoint $y_0$. After sampling the reward intervals, put $V_\iota^0$ equal to the maximum on route $\iota$ using zero matrices for all connections. Then
$$
       |V_\iota^0-\textstyle\sum_j f_{j,\iota}|\le2B,\qquad
       b_*=y_0-(V_{\rm L}^0-V_{\rm R}^0),\qquad |b_*|\le10B .
$$
Prescribe $A b_*/N$ on the left and zero on the right on all but the last connection. These are within $[-A_{s_i},A_{s_i}]$ because $N A_{s_i}/A$ grows at least as a power of $N$. Use Lemma 2 on the last right connection as well with the zero prescription. On success of that restricted prescription $V_{\rm R}$ is known, and the input and output offsets in the last left matrix have sum of best offsets $m_*$ equal to $A$ times the value with this last matrix zero. Use the nonempty sublists of feasible endpoints. Changing entries of a matrix by a bounded amount changes the maximum by at most that amount, so
$$
                  |y_0+V_{\rm R}-m_*/A-b_*/N|\le C N^{-2}.
$$
On the last left connection use the interval shifted by $V_{\rm R}-m_*/A$ and multiplied by $A$. Its center is inside $[-2A_{s_N},2A_{s_N}]$, its normalized length $r A/A_{s_N}$ is at most one and meets the lower threshold after decreasing $\lambda$. This uses the second prescription in Lemma 2 adaptively after the last right one. The resulting values on all left windows, in $A$ units, have absolute value at most $10B/N+C N^{-2}+C N^{-3}\le20B/N$, as do all other connection values. The success probability is at least $c_\epsilon r^{1+\epsilon}$ after the fixed earlier costs. For $N^{-3}<r\le1$ use a centered subinterval of length $N^{-3}$ and reduce the constant. This proves the two-route assertion.

These conclusions supply prescribed intervals at a polynomial range of widths. They do not yield domination of a measure by Lebesgue measure on arbitrary Borel sets.
