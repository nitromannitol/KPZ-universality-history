# Moving an interval of starting stations through independent slabs

This is a method for the spatial comparison needed for all the models. The order in which one shifts a group of starting stations, integrates over the lag and exchanges weights near encounters comes from Armstrong's archived planar manuscript. The new point is an estimate using **whole independent slabs**, including kernels obtained by minimization in an undirected strip or by summing over paths. It does not require independence across stations of a transfer matrix. The shift is larger than the transverse range in one slab. Estimates for making these choices in a specific model are separate.

## 1. Scores used for the calculation

Use a finite number $p$ of independent random matrices $K_i(x,y)$ from cut $i$ to cut $i+1$, $0\le i<p$. In station coordinates a common translation of all arguments preserves the law. Use a spatial lattice and assume bounded range for finite experiments or localize to a finite set retaining all the terms considered. Entries are centered log scores with $-\infty$ allowed. Require every station to have a finite continuation. Suppose
$$
 K_i(a,c)+K_i(b,d)\ge K_i(a,d)+K_i(b,c)
 \qquad (a\le b,\ c\le d).
 \tag{I1}
$$
Compose by maximum and addition at these cuts, with zero terminal prices. A matrix may itself be a product by maximum over intermediate cuts. All finite scores used have finite first moments, and use finite second moments in lag integrals over the whole line. Denote continuations by $H_i(x)$.

Let $A<B$ be two finite ordered sets of initial offers. Absorb an additive lag $l$ in the offers for $B$. Write $M_A,M_B$ for the best two totals **before** lag, $M=\max(M_A,M_B+l)$, $\Delta=M_A-M_B$. At each site at a cut keep the best arriving total $D_i(x)$ including lag and its winning group $a(x)$, suppressing the cut index when unambiguous. For almost every lag all comparisons of the two groups at reachable sites are strict. Omit unreachable sites. The labels are ordered by (I1), preserved under composition by maximizing through a cut. Every best prefix has its own label throughout, by substitution. Set
$$
 C_i^J(l)=\max_{a(x)=J}\big(D_i(x)+H_i(x)\big).
$$
The maximum of an empty set is $-\infty$. Both $C_i^J$ are nonincreasing in $i$ and their maximum stays $M$. For fixed $i$, $C_i^A(l)$ is nonincreasing in $l$ and $C_i^B(l)-l$ nondecreasing.

Fix a positive shift $m$. Let $M_B^+$ denote the total from the $B$ offers translated by $m$ with no lag. Move the displacement through each slab, using
$$
 Z_i=\max_x \big(D_i(x)+H_i(x+m{\bf1}_{a(x)=B})\big).
$$
Then $Z_0=\max(M_A,M_B^++l)$ and $Z_p=M$.

**Proved.** Fix a slab $i$ and condition on its exterior. For offsets $e_B=e_A+m$ put
$$
 U_J=\max_{\substack{x,y\\a(x)=J}}\{D_i(x)+K_i(x,y)+H_{i+1}(y+e_J)\},\qquad
 T_J=\max_{a(y)=J}\{D_{i+1}(y)+H_{i+1}(y+e_J)\}.
 \tag{I2}
$$
Thus $a(y)$ in $T_J$ is the label at the **next** cut, $T_J\le U_J$, and $\max T_J$ for $(0,m)$ is $Z_{i+1}$. Write $U_J^\perp$ for the same quantities obtained using separate independent copies of the slab for the two groups. For $(0,m)$ the pair using instead $K_i(x+e_J,y+e_J)$ in $U_J$ gives $Z_i$ on taking the maximum. Each marginal agrees with that of $U_J$. The joint law agrees with the independent version when the maxima may be computed on disjoint sets of independent data in the translated slab. In particular in a moving frame this holds for restrictions to forward paths using noise within less than $m/2$ in space from their entering stations, since all translated $B$ entrances are more than $m$ to the right of all $A$ entrances. When the restriction is only approximate the error in the expectation of the maximum is at most the sum of the mean losses in the two comparisons.

## 2. The two excesses at a fixed level

Use conditional probabilities given the exterior. Assume for now that increasing events in the slab are positively associated and that all entries are nondecreasing in its data, reversing the sign of costs if necessary. For any level $u$, with $\{U_J>u\}$ abbreviated to $E_J$ and $\{T_J>u\}$ to $F_J$, write
$$
 r=\Pr(E_A\cap E_B)-\Pr(E_A)\Pr(E_B),\qquad
 B_*=\Pr(E_A\cap E_B,\ (F_A\cap F_B)^c).
$$
Set $\alpha=\min(1,r/B_*)$ if $B_*>0$ and $\alpha=0$ otherwise.

**Proved.** The conditional probability of $\max U_J^\perp>u$ minus that of $\max T_J>u$ equals the conditional mean of
$$
 {\bf1}_{E_A\cup E_B}{\bf1}_{(F_A\cup F_B)^c}
  +\alpha {\bf1}_{E_A\cap E_B}{\bf1}_{(F_A\cap F_B)^c}
 \tag{I3}
$$
plus the nonnegative error
$$
              (\Pr(F_A\cap F_B)-\Pr(E_A)\Pr(E_B))_+ .
 \tag{I4}
$$
Indeed the correction to the union probability using independent copies is $r\ge0$, and $r-B_*=\Pr(F_A\cap F_B)-\Pr(E_A)\Pr(E_B)$. In particular the error vanishes if survival of both offers above $u$ certifies disjoint occurrence of the two tests $E_A,E_B$. This holds for maxima over ordered paths with independently marked sites when common use of a mark entails a common state for the two prefixes, and any prefix to an interior state can be substituted in a continuing path. Strict competing histories cannot meet. Use the van den Berg--Kesten--Reimer inequality for the two tests. A version allowing short pieces without individual path certificates is given below.

Both summands of (I3) are supported on the loss of at least one group, $U_J>u\ge T_J$. Split them between the losing groups, choosing $A$ first if both lose. Call the resulting two random weights $b_i^J(l,u)$, each between zero and two. In assigning the weights the conditional probabilities are functions of the full exterior and both offers.


## 3. A deterministic bound after translating the future

**Proved.** In expectations of the weights for $J=A$ use the offsets $(0,m)$. In those for $J=B$ use $(-m,0)$ instead. In the latter case translate the entire field after the next cut by $m$ before using it in (I2). Independence from the prefix and slab and stationarity show that the expectation is unchanged. This applies to the conditional probabilities as well, since the continuation array used for both the actual slab and its independent copies changes together. In the resulting expressions $U_J=C_i^J(l),\ T_J=C_{i+1}^J(l)$ for the group to which the weight is assigned.

For fixed $G>0$ put
$$
 X_i=\sum_{J}\iint b_i^J(l,u)
        {\bf1}_{M-G\le u\le M}\,du\,dl ,
 \tag{I5}
$$
using these two offset conventions separately. Then **on each ordinary realization**
$$
 0\le\sum_i X_i\le 4G^2 .
 \tag{I6}
$$
Indeed for each lag the winner never drops. The loser starts at $M-|l-\Delta|$, so a contribution requires $|l-\Delta|\le G$. For this group, losses charge disjoint intervals of total length at most $G$ in the band. Each level costs at most two. Multiplying by a bounded Lipschitz test $\phi(l/Q)$ of the lag in (I5) and replacing it by $\phi(\Delta/Q)$ thus costs at most $4\operatorname{Lip}(\phi)G^3/Q$ in the sum.

At every positive weight one can pick a station $x$ on cut $i$ and a station $y$ on cut $i+1$ obtaining $U_J>u$. The other class must own $y$, since otherwise $T_J>u$. The better prefix to $y$ and this prefix both reach $y$ and have opposite labels through cut $i$. With the ordinary continuation from $y$ both have totals above $u\ge M-G$, so both are within $G$ of their own unlagged optima. To locate a contribution one can use the least such $y$ among all offers above $u$ of the indicated losing label. A label test on a candidate of value above $u$ only uses rival routes at least as good, by substituting the rival prefix.

**Proved.** A weight with total mass one is also available without selecting any maximizing path. Take
$$
 Y_i=G^{-2}\int_{\Delta-2G}^{\Delta-G}
       \int_{M-4G}^{M-3G}
       {\bf1}_{C_i^B(l)>u\ge C_{i+1}^B(l)}\,du\,dl .
 \tag{I7}
$$
The same location assertion holds with allowance $4G$ and $\sum_iY_i\le1$. Equality holds if $C_p^B(l)\le M-4G$ for almost every such lag, by the initial value and monotonicity. This event follows, for instance, if all pairs of routes with slack $4G$ in the lagged problem have a common cut state strictly before the terminal cut. The next section gives a useful way of weakening the required common state.

## 4. Disjoint certificates from close paths

Suppose that between the two cuts the matrix is itself calculated by maximizing over a finite subdivision. Call its steps the short slabs. Each short slab matrix satisfies (I1) and is measurable in the independent data for that short slab. Fix a length $\eta>0$ in score units. The following deterministic reasoning includes testing just some of the intermediate states.

**Proved.** If $F_A(l+\eta)$ and $F_B(l-\eta)$ hold at the same level $u$, then the two witnessing prefixes, one from each experiment, have the following properties at lag $l$.
1. The two offers at the entrances are eligible for their respective groups at $l$, and their continued values exceed $u$.
2. At every subdivision cut along the witnesses the rival prefix, when available, loses by at least $\eta$.
3. If at two states $x,x'$ visited at a common subdivision cut either prefix can also reach the other's state with loss strictly less than $\eta$, the two histories are impossible. Here it suffices that **one** of the two prefixes can do this.

For (1), a winning label at the exit has the same label all along its prefix for the whole problem up to this exit, since the maximization is unrestricted at the intervening cuts. For the first history decreasing the lag does not change its score, and for the second increasing it only improves the score. Along either history the change gives the margin in (2). Substitution proves (3). These arguments ignore a finite set of lags.

For example assume that on a test event every short slab of each witnessing history has its value certified within a loss $\epsilon$ by data in a spatial tube of radius $R$ from its entrance in moving coordinates. Suppose whenever two such entrances at a common time are within $2R$, one prefix can reach the other's entrance with loss less than $\eta$. This last property is needed only at entrances, including the first one. Then disjoint tubes of independent data certify $E_A,E_B$ with the level decreased by $b\epsilon$ where $b$ bounds the number of short slabs. These certificates use the old eligibility at lag $l$, which is fixed given the past. A sufficient test for the reach comparison is a bound less than $\eta$ for the cost of changing the endpoint of the preceding short slab by $2R$ at all the relevant starts, allowing a preceding slab outside the one being resampled. For the first time of the whole experiment it suffices that the starting groups are farther apart than $2R$. This argument also applies if the tube score is a logarithm of a sum and there is no single high path.


**Proved.** On any rectangle of lags and levels of side lengths $L,V$, measurable in the exterior, the integral of (I4) is at most
$$
           2\eta V+2b\epsilon L+\int\!\!\int
                         \Pr(\text{test failure})\,du\,dl .
 \tag{I8}
$$
Indeed $T_A(l)$ is nonincreasing and $T_B(l)$ nondecreasing by the post labels, since their restricted scores are computed with their own respective continuations. Hence replacing the indicators by the two in the preceding paragraph costs at most $2\eta$ per level in lag integral, on every slab. Apply the disjoint occurrence bound at the lower level and then the one-dimensional level integral for the two factors separately. An empty set of offers causes no difficulty.

Likewise suppose in the full experiment that for a fixed lag the first and second groups have best histories to the terminal cut with their initial labels throughout and values at least $M-5G$. If every pair of such near-optimal histories in the single lagged problem comes within $2R$ at some tested cut with the reach comparison, they cannot both have margins at least $\eta$ all along. Thus for the lag interval of (I7), if $\eta<G$ and a history counted at $C_p^B(l-\eta)> M-4G$ would force this closeness to the optimal $A$ history, there is a contradiction. Use the $A$ winner at lag $l+\eta$, which still wins, then shift both to lag $l$. In fact it suffices to have the comparison for any two paths of slack $5G$ in this lag range, checked once for all lags. The total missed mass in (I7) is at most $\eta/G$ by monotonicity, or zero if the tests hold on the whole enlarged range.

## 5. Truncating to a band

Here are useful precise tail rules for (I3). They also specify what may be resampled in evaluating $\alpha$. Use the same two offset conventions in (I2) and let $M^0_J$ be deterministic functions of the exterior approximating $M_J$. In this calculation all $M_J$ are before lag. Suppose outside a conditional bad event of probability at most $\zeta$, uniformly at all lags,
$$
 |M_J-M_J^0|\le g,\qquad
 \max_{y,e=0,\pm m}|H_{i+1}(y+e)-H_{i+1}(y)|\le g
 \tag{I9}
$$
on the required finite window, with $G\ge 20g$. Put $M^0=\max(M_A^0,M_B^0+l)$ and $\Delta^0=M_A^0-M_B^0$. Let the integration domain be a finite rectangle of area $A_0$ containing $\{|l-\Delta^0|\le G+3g,\ |u-M^0|\le G+3g\}$. All claims below about errors on this rectangle allow an additive $C\zeta A_0$ per slab. If the exterior itself is bad the bound on an integral by the area of the rectangle times a fixed constant is always available. Translations of the continuation in expectations are first made on rectangles independent of that continuation.

**Proved.** For either offset convention (I3), after assigning the loss to the unshifted class, can be restricted to $M-G\le u\le M$ in conditional mean with the indicated error. On the good event ordinary exceedance by this class requires $u<M$. Moreover $\max T_J\ge M-g$, which handles the first term. For $u<M-G$ one has $u<M^0-19g$. At every such fixed level, the covariance $r$ is at most $\Pr(E_A^c\cap E_B^c)$ by taking complements in both entries. On every good filling $\max U_J\ge\max T_J\ge M^0-2g$, so that this last probability is at most $\zeta$. The conditional mean of the second term of (I3) is at most $r$. This proves the truncation. The argument also bounds (I4) below this range by $\zeta$, and above $M^0+2g$ the error is at most $\zeta$ by the upper bound on both $T_J$. If $|l-\Delta^0|>8g$, one group has all its values below $M^0-2g$ on every good filling. Hence to apply (I8) one needs only the rectangle $|l-\Delta^0|\le8g,\ |u-M_A^0|\le 11g$. No assertion about which label survives is needed for nearly tied predicted scores.


For a version with failures polynomial rather than rapid at large powers, on any finite rectangle (I9) can be replaced in the truncation of the covariance by a two-filling test. Indeed for the portion with $M>u+G$ the expectation is bounded by $\min(\Pr(M>u+G),r)$. This is at most the square root of the probability in two independent fillings of $M>u+G$ in the first and $\max U_J\le u$ in the second. Thus one needs to control the probability of a large change in the ordinary maximum, not in every restricted maximum.

## 6. Stability for transfer

**Proved.** Use relative coordinates
$$
 \lambda=l-\Delta,\qquad t=u-M_A .
$$
They give $u-M=t-\max(0,\lambda)$, so the integrations in (I5) may be made on $[-G,G]^2$ with the stated band condition. In (I7) they give a fixed rectangle of side $G$. In the two offset conventions use relative coordinates **after** changing the continuation in expectation. Partition the exit stations into ordered intervals, called cells here. Assign each loss in (I5) and (I7) to the leftmost cell containing a destination $y$ in its witnessing assertion, using zero offsets for (I7). In particular this rule selects among all witnesses above the test threshold, not among just optimal ones.

To compare with a second experiment use a translated list of corresponding cells. A candidate means a prefix through the slab with an entrance $x$ and exit $y$, taking the continuation at $y+e$ with given $e=0,\pm m$. It is evaluated for its own group, with lag included, **without** any label test. Subtract $M_A$. Allow the slab to be replaced when computing a candidate, keeping $\Delta,M_A$ from the original experiment fixed. The following are sufficient for transfer of a given pair of cell weights in (I5) and (I7).

* In the original comparison and a coupling of the two independent redraw laws for that slab, identify entrances, exits, offsets and the tested cells including their relative order. The identification may concern a subset of the stations containing all the indicated candidates in both directions. For either group, require the unlagged values relative to $M_J$ to agree within $e_0\le G/100$ for every candidate between identified stations with value at least $-20G$ relative to its own $M_J$ on either side. Every such candidate has its counterpart. Only the best prefix for the specified entrance and exit and the best continuation are required. Impose this for the offsets used in the comparison. In the redraw allow an exceptional probability $\zeta$.
* It suffices to identify the cells among the possible above-threshold destinations in the original comparison. For redraws one needs just identification of the stations used in the candidate tests. The independent redraw on one side may be coupled to the one on the other by using the same data on any common region and independent data elsewhere.

For $0<z\le1$ let $\alpha_z=\min(1,r/\max(z,B_*))$ in (I3). The loss of conditional expectation is at most $z$ per level and lag. Then the cell weights obtained using $\alpha_z$ differ by at most
$$
                  C z^{-1}(G e_0+G^2\zeta)
 \tag{I10}
$$
in (I5) and by at most $Ce_0/G$ in (I7).

Indeed the event $E_J$ with $y$ in any specified set can be tested on an above-threshold candidate by comparing the rival arriving at its entrance followed by the same segment, displacement and continuation. If that rival matches or beats the candidate it too has a score in the identification range. For $F_J$ do the same at its exit, allowing any entrance for the rival. This recovers exactly the correct labels since a winning prefix to the exit is also winning at the entrance. In both tests the event for $A$ is nonincreasing with $\lambda$ and for $B$ nondecreasing, and both are nonincreasing with $t$. An event true on one side remains true on the other after favoring that group by $3e_0$ in $\lambda$ and decreasing $t$ by $2e_0$, outside null comparison lags. Indeed the score loss is at most $e_0$ before changing the lag, and the change in a comparison of two scores is at most $2e_0$. A missing rival outside the identification range cannot reverse the result. The event with that band's indicator removed is used here, allowing the indicated enlargement of the rectangle. Thus the integral of the indicator discrepancy over the relative rectangle is at most $C G e_0$, by slicing along the two coordinates. For the assigned cell apply the same statement to existence through that cell and existence through the union of all preceding cells, so no factor counting the cells is needed. For the redraw probabilities, integrate the same argument also over the coupling, adding at most $C G^2\zeta$. The functions $r,B_*$ are sums and products of a fixed number of these probabilities or of joint probabilities. Truncation, division by $\max(z,B_*)$ and capping at one cost at most $C/z$ in Lipschitz constant, as follows by writing $\min(r,\max(z,B_*))/\max(z,B_*)$. This proves (I10). The proof for $Y_i$ needs only the original comparison and division by $G^2$.

**Open in this note.** The geometry for the slab restrictions, the matching of the entrances and exits in (I10), the growth estimates for the scales and the probabilities of encountering the required favorable configurations at many radii must still be proved. In the averaged comparison one must keep the orientation of the lag fixed when changing the law of the continuation. The normalization for using (I5) to estimate a variance per unit distance is division by $m$. A useful choice, when the width is comparable to the square of the height, is $m$ a logarithmic factor larger than the width of a slab, and $G$ a logarithmic factor larger than $\sqrt m$.

