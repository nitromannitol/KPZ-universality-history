# Ordinary report bounds at a free level

Use **(UM1)** and the ordinary law, band, exact-shear cells and parameters of [226](../226-free-geometry/proof.md). Write $N=\log_2 k$. Grid ancestors and descendants use the same alignment as in [197](../197-slack-band/proof.md). We work on the full dyadic band. When needed use indices from a fixed larger range to include the next fixed number of finer cells. Take the earlier pinned profile at a deterministic age at least $k^6$ and independent product layers after it. At a level $j$ use $T=2^j,W=W_T,A=\sqrt W$ and the coordinates $s=t-t_c$, $X=(i-vt-y_c)/W$. Write
$$
                  \mathcal B_j=\{-2T<s\le2T,\ |X|\le D\}
$$
for the fresh box, with a common fixed $D$ sufficiently large. The report $h_j$ for a cell is its index and location, the earlier pinned profile, and the weights outside this box. At a fixed report, $\mathcal L_{h_j}$ integrates independent product weights in the box and requires that the ordinary first backward meeting belongs to the cell. This is a subprobability, with no normalization by the probability of the cell. Write $Z$ for the raw terminal height at $F$ minus that at $G$. As in [221](../221-gap-pressure/proof.md) use
$$
     g_j=\Delta(2T,l_F)-\Delta(2T,l_G),\qquad
     y_j=\min\{aN,(\log(A/g_j))^+\},                          \tag{OR1}
$$
where the arguments use local time and the selected stations on that cut. The cap applies at zero gap. We use $a>0$ small, fixed below. The same letter with an argument $a(h_j;I)=\mathcal L_{h_j}(Z\in I)$ denotes the ordinary density of [200](../200-positive-gap/proof.md).

**Theorem.** Fix an arbitrarily small loss $\eta N$. With sufficiently large parameters for 226 and sufficiently large $D$, at all free levels apart from the loss, except on probability $O(k^{-c})$, we can require the following tests. Call a level having freedom and the tests passing. The conclusions at such a level apply apart from null sets. Use any $0<\epsilon<1$. Neither the tests nor $a$ need depend on $\epsilon$, and $a$ can be chosen sufficiently small independently of the geometric choices and the loss.

1. We have (FG1)–(FG3), taking the extra window large enough for the whole closed fresh box with a two-unit margin in $X$. In particular $g_j\le C A$ and $Z$ lies in the bracket with endpoints $\Delta(2T,l_G),\Delta(2T,l_F)$. There is an ordinary lower bound whenever $y_j<aN$,
$$
         a(h_j;[Z-A e^{-y_j},Z+A e^{-y_j}])
                      \ge c_\epsilon e^{-(1+\epsilon)y_j}.      \tag{OR2}
$$
2. There is a fixed integer $\ell$ and an event $\mathcal U_j$ visible from the report of the descendant at $j-\ell$ along the actual center, containing passage at $j$. There is a bounded list of labels $p$, each giving a value $z_{j,p}$ determined by the cell and the layers at local times at least $T$. For $0\le b\le aN$ integral put
$$
                  I_{j,p,b}=[z_{j,p}-K A e^{-b},
                                      z_{j,p}+K A e^{-b}]
$$
with a fixed $K\ge1$. On passage at $j$ some label with $b=\lfloor y_j\rfloor$ has $Z\in I_{j,p,b}$. The labels and their intervals are visible at the same descendant. For each prescribed label and integer in this range, at the fixed exterior of the **current** cell,
$$
     \mathcal L_{h_j}\{Z\in4 I_{j,p,b},\ \mathcal U_j\}
                         \le C_\epsilon e^{-(1-\epsilon)b}.     \tag{OR3}
$$
Here $4 I$ has the same midpoint and four times the radius. The interval in (OR3) may itself vary with the draw at $j$.
3. On all subsequences of the passing indices with successive differences at least a fixed $L_0$, ordered from coarse to fine, the sum in (SB3) of 197 is at most $C N$, except with probability $O(k^{-c})$. This assertion only needs the passing levels themselves, without bounds on the numbers of skipped levels.

There is no (VS1) hypothesis. The assertions concern the ordinary law only.

## 1. Old data and resampling

Use [227](../227-exterior-crossing/proof.md) with radius $D$ and with radius $D/(4C_*)$ where $C_*$ is the expansion constant in that result. Increase $D$ for all required lower thresholds. At each passing old realization, under any redraw of weights in $\mathcal B_j$, the portion between first and last contacts of any optimizing path with the closed box stays in $|X|\le C_*D$. This includes stepping back by one step on a first contact in a counted layer. In fact the endpoints of this portion are within $D+2$ and the first assertion of 227 applies. In the old array, write $P,R_Y$ for the quantities in (FG3), with the normalization there using $s=-4T$.

For an optimizer to a terminal $Y$ let its first contact, adjusted back by a step as above if needed, be $p_1$ and the last contact $p_2$. Its new terminal score relative to the old one, in units $A$, is at most
$$
                P(p_1)+e_{\rm new}(p_1,p_2)+R_Y(p_2),          \tag{OR4}
$$
using the actual centered portion divided by $A$ in the middle. This is (PM2) of [198](../198-price-meeting/proof.md) in the ordinary case, since the portions before and after use unchanged weights. Missing the box gives at most zero. An optimizer to an intermediate station in the box has the corresponding bound without the continuation. We only need $P$ from above for these comparisons. For constructing lower candidates at the bottom cut the lower bound for $P$ is available by 226. The continuation prices are bounded on both sides, including at lateral contacts. At the top they are unchanged under any redraw and by optimality and order give the bracket and gap bounds in the theorem.

### The middle time interval in a new ordinary draw

Let $h=T/8$ and $I=[-h,h]$ in local time. Take the constants of the meeting event (PM3) of 198 §2. That construction uses (UM1) alone. We require that with conditional probability at least $1-\delta$ given the fixed exterior, the ordinary draw on $I$ have
$$
             e(\pi)\le C+\gamma_0|X_{\rm start}|
                               -b_0\operatorname{diam}_X\pi       \tag{OR5}
$$
on every subpiece in $|X|\le C_* D$, and connections between all sites within two units of zero at the two extreme cuts of $I$, of centered score at least $-C A$ confined within a fixed enlargement. The notation $e=R_d/A$ is as in 199. Use $b_0>0$ sufficiently small, $\gamma_0<b_0/100$, $\delta$ a small fraction of the meeting probability. We can take $C$ and the confinement width **before** $D$ is fixed. Indeed (PP2) of 145, summed in transverse bins with the linear allowance as in (PM5) of 198, gives (OR5) with arbitrarily high product probability on all pieces by taking $C$ large. For the lower use (CL8) of 146 and (G2). Require these assertions only on the stated sets, so the exterior test of their conditional probability uses just the weights in $D<|X|\le C_*D$ on $I$ for $D$ large. Its product failure is arbitrarily small by Markov. For each possible center vertex in (PF2) these annuli are disjoint in each of a bounded number of residue classes of the levels, independently of $D$, since $C_*$ is fixed. Thus the required small loss costs an arbitrarily high power after the union over vertices, exactly as in 227 §3.

Increase $D$ so on these events all maximum paths across $I$ between stations within two units of zero stay in $|X|\le D$. Indeed they stay within $C_*D$ by 227 and (OR5) with the lower bound excludes larger diameters than a fixed constant. We can additionally require the meeting event (PM3) in an auxiliary product array agreeing inside the box on $I$ and completed independently outside. Its probability before imposing these other events at the fixed exterior is at least $p_{\rm meet}$, since this auxiliary array has full product law. The intersection therefore has conditional probability at least $p_{\rm meet}-\delta$. In using (PM3) the optimizing paths are those of the redrawn array, which agrees with the auxiliary array on $|X|\le D$.

### Other interval tests

Use the ordinary tests described in [199 §1](../199-fresh-bracket/proof.md) on the remaining intervals of its construction. These only involve intervals bounded away from the possible meeting times of the cell by a fixed fraction of $T$. In detail, (OR5) there may be required on the entire lattice for the ordinary connections outside $I$, by the same product bounds and exterior Markov. Confined lower links at fixed cuts use (CL8) of 146. Additivity and endpoint estimates of the short rectangles use 161. The reward and two-route intervals use [171](../171-rewards/proof.md) and [172](../172-routes/proof.md) with their own exterior tests, uniform over target values. The frequency argument in 199 §1 uses disjoint charged layers in residue classes and the prescribed arbitrarily small exterior errors. It applies here since only a bounded number of interval families is needed and the estimates of these cited results require (UM1) alone. Conditional draws on separate intervals use independent sets of weights given the exterior. Thus the tests can be required together, counting the total loss by addition. No altered transition, cutoff in the background, or barrier from 194 is needed.

## 2. Forcing the bracket

Here are details of the use of 199 §§3–4, to separate the ordinary argument from its two-history construction. Use precisely the seven intervals of the prefix there, including the ordinary draw just described on interval five. Use the ordinary option with all weights drawn in the box. We require no conclusion under another arbitrary filling of a hidden subset. In the notation of 199 take $\beta^\star=0$, since on the present event (OR5) supplies the needed middle upper and the lower connection has cost at most $C$. In particular the bound used as (FB3) is just (OR5), weakening diameter to absolute displacement. For the prefix lower through that interval the ordinary lower bound is used.

Take the fixed bound on old locations first, the middle constants and the through-interval geometry as in §1, then the sufficiently large observation radius $D$. This includes coverage of all the prescribed routes. Take the price bound $B_0$ in the notation of 199 large after this choice, as provided in (OR4) and at the bottom and top cuts by 226. As in 199 take $B_{\rm pre}=100(1+C+B_0+D)$ for the prefix comparison constant, increasing $C$ for the other lower links, and the single and paired large reward thresholds $F_0>100 B_{\rm pre}$. The short final rectangles have the upper bound with unit constant, a lower bound $-1$ on their own sides and cost worse than $-200B_{\rm pre}$ on a switch. The durations, radii and reward subdivisions are chosen as in 199 §3. The fixed coverage of the observation box only needs the nominal centers and the indicated fixed margins, since on the short rectangles the diameter bound follows from (OR5) with unit constant and the same-side lower, after decreasing their duration. The initial and first rectangle links use their own fixed-window upper and lower bounds. The fresh probability of the combined prefix event is bounded below by a constant independent of $k$ by §1 and the interval estimates of 199.

For the prefix part of any optimizing contact portion the upper bound becomes
$$
  e_{\rm pre}\le\sum_{\rm used} f+4C+10+7\gamma_0(D+1)
                                    -(b_0/2)|X_b-X_a|,          \tag{OR6}
$$
as in (FB4), with the two prefix endpoint positions $X_a,X_b$. Each reward visited in full in its required tube and using its core has free maximum $f$. An unused or partial reward uses (HR1) of 171, since contact cuts internal to the reward are at lateral positions outside the tubes. Each other interval has (OR5) on the required paths, since the entire contact portion is within $C_*D$ by 227. Summing as in 199 absorbs the starting-position contributions with less than half the diameter penalties. Denote by $P_{\rm sum}$ the sum of the first and second single free maxima and the left paired free maximum. The last pair differ by at most one.

The lower candidates into the two final prefix windows use the bottom input price at least $-B_0$, the same-side rewards, the three ordinary bounded connections including $I$, and the final rectangle. Their centered heights in units of $A$ relative to the old input pin are at least $P_{\rm sum}-3C-B_0-2$. By (OR4) without the terminal part and (OR6), missing a reward or using the wrong final side is strictly worse. Thus every winner uses the appropriate side and the prescribed windows on $I$. In particular the normalized heights lie within $B_{\rm pre}$ of $P_{\rm sum}$, and winners across $I$ meet the hypotheses of (PM3) by the radius choices of 199. The additive final matrices imply that every site on one side has the same set of maximizing input stations of its final rectangle. Under the lower-index choice the ancestor at that cut is therefore the same on the entire side. Indeed of all maximizing inputs the smallest must be attained on the leftmost optimizing path by exchanging at a meeting if needed. Opposite sides have distinct ancestors there. The selected paths for the two sides have their first backward meeting in the cell by (PM3). Their relative lists at the final prefix cut, with a reference site subtracted on each side, are bounded by $2B_{\rm pre}$, and the reference difference $m^\star$ in full units has the same bound.

Use now 199 §4 from these windows through the top, with $B'=4B_{\rm pre}$ and the same two final routes ending just outside the two extremes allowed for the old selected stations. Its upper comparison uses only (OR4), (OR6), (HR1), the all-piece connection bound (CR1) in 172 and the two prefix lists. In particular the total bounded part of the upper estimate on missing a suffix reward is
$$
     B_{\rm pre}+2B_0+4(N_1+1)+N_1 K_{N_1}+2
$$
above $P_{\rm sum}$ and the used suffix free scores, with $N_1$ and $K_{N_1}$ as in 199. This is dominated by the chosen suffix reward threshold, with room for the $25 B'$ lower cost of the full route. With every reward used a switch or forbidden excursion loses more than $200B'$ against at most $20B'$ in the other connections. Thus the strict comparisons giving (FB6) apply, also excluding paths missing the box since those have nonpositive relative gain. The full new terminal optimization reduces to the two alternatives in (FB6).

Write $D_-,D_+$ for the old lower and upper bracket endpoints. At the final route stations the two differences of continuation prices lie respectively above $(D_+-Z)/A$ on the left and below $(D_--Z)/A$ on the right by station order, allowing equality. Thus with $H=V_{{\rm L},F}-V_{{\rm R},G}$ as in 199, the event
$$
                (D_--Z)/A < m^\star+H < (D_+-Z)/A
$$
forces distinct sides with new raw difference $Z+A(m^\star+H)$. For $y_j<aN$ put $s'=e^{-y_j}=\min(1,g_j/A)$. One side of zero in the bracket has length at least $s'/2$. Prescribe $m^\star+H$ on that side at absolute distance strictly between $s'/8$ and $3s'/8$ from zero. For sufficiently small $a$ the interval of length $s'/4$ satisfies (FB8) of 199, since $T\ge k^{1/2}$ for large $k$. That estimate is the suffix-only assertion of 172, with endpoint rewards bounded as above and a test of the exterior independent of the prescription. Its conditional lower bound is $c_\epsilon(s')^{1+\epsilon}$ and the selected meeting on the prefix event is in the cell. This proves (OR2).

## 3. Visibility and an upper estimate at the same scale

Take pair selections of [170 §4](../170-intervals/proof.md) on the two strips
$$
                 [T,3T/2],\qquad [T/4,T/2]                      \tag{OR7}
$$
of the cell. For the first use the fixed confinement bound in (FG1). For the second take radius $D/4$ and its enlargement by two inside $\mathcal B_j$. As in 197 §1 both tests can be imposed at the prescribed loss, since at a fixed proposed vertex these intervals stay a fixed fraction of $T$ after it. The second test concerns all disjoint geodesic pairs in the indicated window, with the acceptance requirements of 170.

On the first strip, some pair of the bounded list is occupied with the two selected paths separated at its indicated initial cut. For each label take the midpoint station of the corresponding separating gap with a fixed rounding, and $z_{j,p}$ the raw difference of the continuations there (zero default off feasibility). These are functions only of the layers at times at least $T$ after the cell center. The midpoint in the occupied pair has difference within $g_j$ of $Z$, since the slacks are nondecreasing in forward time and the difference is ordered in station. Cross continuations are feasible by (FG3) and the links to the two paths on the later cut. Therefore $Z\in I_{j,p,b}$ for the given integer part, taking $K$ at least the uniform bound on $g_j/A$ and at least one. This works at the cap as well.

Choose $\ell$ sufficiently large that every descendant at $j-\ell$ has its cell and fresh box in
$$
                |s|< T/6,\qquad |X|\le D/(4C_*) .
$$
This follows by the time grid and (G2), using $D$ sufficiently large to allow the offset of cell centers. All specified label intervals are visible there. At that descendant report take $\mathcal U_j$ to be positivity of the ordinary conditional integral of a meeting in the descendant with the level-$j$ tests passing. This contains actual passing outcomes almost surely by disintegration. It uses just that report, with earlier cell derived by alignment.

At such a report, choose one passing realization. Every other realization with a meeting in the same descendant and the same report differs only in the descendant's interior. By the **second** assertion of 227 applied to the smaller changes, the two selected paths to the terminals from that new meeting stay inside $|X|<D/4$ on the second strip of (OR7). There they are disjoint. The pair selection test is unchanged by the filling, since every counted layer of this second strip is after the descendant box. Thus on $\mathcal U_j$ with a meeting in this descendant, the pair occupies two of the listed tubes of this second strip, with both acceptance events. This reasoning uses an old witness only to get a necessary property of any such new paths.

Now integrate at $h_j$ in the ordinary product law. In the event in (OR3) the meeting is in the full cell and determines the descendant. For a specified pair on the **second** strip, require the two optima to use the respective tubes and endpoint windows. Condition on all but the counted left tube sites. With the restrictions, the right terminal value is fixed, and the left optimum has fixed prefix and suffix offsets and uses the counted left tube. The interval on the **first** strip, for the prescribed label, is fixed under this conditioning, even though it need not have been fixed at $h_j$. We may drop the meeting and all other conditions except the necessary constrained-value test and the left tube acceptance. Apply (IB9) of 170 at normalized radius $4 K e^{-b}$. Above radius one use the trivial bound and adjust the constant. Below one the radius is above $T^{-\lambda'}$ for sufficiently small $a$ independently of fixed geometric choices by 170. Summing over the bounded list of pairs proves (OR3). In this argument the further choice of descendant has been dropped after establishing the occupation implication. It contributes no multiplicity.

## 4. Changes of the raw gap

Require also the pair assertions on $[2T,3T]$ for (FG1), with the same frequency argument. Take $L_0$ sufficiently large for successive tested widths and durations to shrink at least by eight. Then part 3 follows by [197 §1](../197-slack-band/proof.md). We state explicitly the inputs to its proof here. At a strict slack change, use the selected path and the alternative crossing to the other terminal from the finer cut. They are disjoint on the test strip at the preceding change level as specified in that proof, by monotonicity and exchange, and bounded by the two selected positions there. The two score tests from their common prefix are within the previous raw gap. Alternating the changes by parity and keeping one side at a time allows integration on disjoint alternate tubes in chronological order. All the necessary offsets and sites after the start are ordinary. The resulting bound for a test is $C\exp(-b/2+C' l)$, with $b$ the previous integer depth and $l$ the separation in level indices, by (IB9). The summed separations are $O(N)$. There are at most exponentially many choices in $N$ before specifying these depths, including all candidate centers and subsequences of the full band. Summing over prescribed integer depths with the residual factor $e^{-b/4}$ gives the simultaneous bound by choosing the coefficient of $N$ sufficiently large, transferring to the endpoint depths as in 197. The cut and gap ordering for any such subsequence uses only its spacing. No frequency of good levels from 197 or its volume condition is used. This completes the theorem. $\square$
