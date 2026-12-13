# C1 approaches and claims that failed

This file records where an argument failed, including failures in an otherwise successful line of work. A failure of a derivation says nothing by itself about the truth of the proposed theorem. Entries at and before 23:36 UTC on 12 December 2026 were recovered from my [attempt log](log.md). Dates identify the attempt. The current proof status and outstanding goal are in [the checkpoint](checkpoint.md).

## Current entries

### 2026-12-13 16:05 UTC · Inferring bounded pair deficit from the inverse level representation and its first-order limit

The attempted last step from (PO2)–(PO3) of 211 to a uniform upper bound in (PO4) fails already for the spatial counting argument. Here is a check on that implication alone. For each $n\ge1$ independently, make a stationary sign process $\xi_i^n$ by replacing its sign with a fair independent sign at each integer site with probability $2^{-n}$ and otherwise retaining it. Use the last replacement in the infinite past, so all processes together are a factor of spatial i.i.d. data. Set $Y_i=c_0\sum_{n\ge1}2^{-n/4}\xi_i^n$, with $c_0>0$ small enough that $|Y_i|\le1/2$. Use stationary masses $1+Y_i,1-Y_i$ for the two level partitions, pinning their sums at zero. Both have mean one and their sum is identically two. Thus the spatial change of variables in 211 §3 applies, and ergodicity gives the first-order inverse limits there. But the count $P_k$ has deficit
$$
                    k-P_k=c_0^2\sum_{j=1}^k\sum_{n\ge1}
                              2^{-n/2}(1-2^{-n})^j .
$$
This follows by independence and the probability of no replacement over $j$ steps. The deficit is $o(k)$ by dominated convergence and Cesàro averaging, yet at least $c\sqrt k$ by taking $n=\lceil\log_2(2k)\rceil$, since $(1-2^{-n})^j\ge1/2$ for $j\le k$. The two partitions satisfy the spatial inverse calculation and have bounded increments. They have no asserted LPP dynamics or meeting law. In the actual problem the unresolved error comes from optimizing the crossing index using the same two random partitions.

[Attempt record](results/211-pair-occupation/proof.md)

### 2026-12-13 16:05 UTC · Replacing the square root constant by a growing normalization in the conditional theorem

I considered using $A=C_k\sqrt w$ on a band of widths with a growing constant from 287 or 294. In the strict loss proof of 139 §4 the lower bound for the expected positive part of a spatial increment over a cost $MA$ needs a fixed positive multiple of $A$ uniformly along the sequence. The lower bounds of 138 are for fixed multiples of $\sqrt w$ with constants depending on the multiple. A large second moment at a single record width would not provide those lower tails at all the other widths. I did not obtain the uniform strict loss, hence cannot invoke the conditional proof with that normalization.

[Attempt record](results/139-one-moment/proof.md)

### 2026-12-13 16:05 UTC · Propagating an arbitrary winning direction from (AR5) at the selected loss

I tried to run the successive slope comparisons in 154 along the full maximizing path for the priced right terminal. (AR5) pays for an upper score only on a segment avoiding the three paths of 291. The right winner may go through the selected station $x$ and follow the chosen right suffix, or merge into it at a later step. The segment then need not satisfy the upper test. On the lower side, preference of the endpoints does not put every route joining them in the right region. Thus the ordinary two-sided premise of (SLP4) has not been established for the successive doublings.

[Attempt record](results/295-preference-resampling/proof.md)

### 2026-12-13 15:54 UTC · Using a one-site overlap as a second ordinary loss to constrain the omitted right competitor

For the event in the 14:53 note I tested (SD3) with left input $H_{i+1}$ and right input $H_i$ without recentering. Even after duplicating the repeated layer weight independently, the positive gains in the expansion are identically zero. At $a<b$, the competitor $H_{x+1}+z_{x+1}$ beats the omitted $H_{x+1}+a$. At $a>b$, $H_x+z_{x-1}$ beats $H_x+b$. The change in the comparison with the original shared sample is the spatial area itself. Introducing a lift recovers the signed correction in 121, whose sign is uncontrolled here. Also the actual later ordinary comparison on the right includes a new incoming option from the shifted neighbor. It can exceed a bound on $y_i+g_i$ despite every $U_i\le0$. For example at $i>x+1$ one can take $y_{i+1}=0$, $y_i=-M$, $g_i=0$, $g_{i+1}=-M$ and $U_i=0$ in this algebraic comparison.

[Attempt record](results/285-spatial-deletion/proof.md)

### 2026-12-13 15:54 UTC · Cancelling the upper bounded time density at every fixed relative mark

I fixed $w=v-a-s>0$ in (LM2)–(LM3), normalized the upper endpoint to zero and tried to dominate the positive terms by negative ones at other shifts with this same $w$. When $q=A$, $a+s<0$ gives the nonnegative spatial density with its cutoff. When $a+s>0$, $v>w>0$ so both survivals in (LM10) vanish. With an unbounded negative tail, $y_x$ sufficiently low and a nontrivial upper part of the law the first case gives positive mass on a set of marks. Mixing positive shifts at this fixed relative mark and fixed $U_x$ cannot cancel that contribution. This leaves comparisons that change $U_x$ or use the continuation.

[Attempt record](results/131-large-marks/proof.md)

### 2026-12-13 15:38 UTC · Centering both clipped arrays by the original shape at all lengths

The crude error from changing the shape over length $s$ at cutoff $U$ is $O(sU^{1-r/2})$. This is not bounded by $s^{1-\epsilon}$ up to exponential lengths in $U$. I keep each clipped shape throughout the long-path direction tests, using the uniform constants of 153 and 154. The comparison between the two environments in the short detour only needs an exact score loss at a low vertex.

[Attempt record](results/293-negative-interior/proof.md)

### 2026-12-13 15:34 UTC · Using path length for the upper clipping event as well

In (AC3) the use indicator is increasing in the site's weight. This pays for a lower-tail test, but for an upper-tail test the product inequality goes in the opposite direction. For two one-site paths with weights taking $0,2$ independently, each equal to 2 with probability $p\in(0,p_c)$, clipping above at 1 changes the maximum with probability $2p-p^2>p$ even though the path length is one. The upper volume term remains in (AC4).

[Attempt record](results/292-separate-clip/proof.md)

### 2026-12-13 15:12 UTC · Telescoping two different translations in one time average

In drafting (FS6) I first averaged both the advanced and translated profiles over a time parameter $u$. Translating the chain spatially by $u$ for the translated comparison preserves each summand's law but changes the joint law of the summands, so this does not prove convergence of that average in second norm. I use the joint average over a square of starting stations and times instead. Both translation vectors then leave only a boundary of order the side length.

[Attempt record](results/290-fresh-strip/proof.md)

### 2026-12-13 15:09 UTC · Using the one-site compression in 142 over an overlap of two stations

I tried to replace the left heights in (PG3) by $H_t(i+2)$ while retaining the right heights $H_t(i)$. The lost predecessor can have no substitute. With the last two scores at $0,1$ equal to $0,1$ and all available weights zero on the layer, take preceding heights zero except $H_{t-1}(2)=10$. The mixed maximum at the last cut is 10. The older boundary is $-1$ and its maximum is 1, with station 2 unavailable to either group. This algebraic test uses overlapping compressed outputs. For ordered compressed outputs take terminals $0,3$, right price $-1$ and two remaining all-zero layers. The continuations at $-2,-1,0$ equal zero and at $1,2,3$ equal $-1$. Use the same preceding heights and zero ordinary update. Give the ordinary weights at overlap stations $1,2$ to $-1,0$ by their higher continuations, and let the two fresh samples at $1,2$ be $2,0$. The boundary moves to $-1$ and the mixed value goes from $10$ to $9$ because the height at 2 now sees continuation $-1$. The one-step argument cannot use the preferred child to cover all the overlap. I am using a gap between the inputs as in 285, which permits fresh weights at all gap stations.

[Attempt record](results/142-price-gains/proof.md)

### 2026-12-13 14:58 UTC · Pointwise nonnegative comparison by mixing positive shifts for an upper bounded law

I tested the compressed maximum using $P_i=y_{i+1}$ on the left plus a shift $s$, and $h_i$ on the right in the notation of 156. For an example set $h_i=0$, $k=1$, zero later layers, terminal price $-1$, and take an upper bounded law with top atom at zero of subcritical positive mass and unbounded negative tail. Write $c=W_0$, $W=W_1$ in the update of $h$ and condition on $c$ and the next left weight $U_0=0$. With one step left to expand, the new mixed maximum equals $\max(c+s,W+s,W-1)$, while the older one in expectation equals $\max(c+s,W'+s,W-1)$ with an independent $W'$. The older boundary stays since $U_0>W-1$. For $s\ge0$ the expectation difference is $-\mathbb E(W-1-\max(c+s,W'+s))^+$, strictly negative for $c<-s-1$, and otherwise nonpositive. Any probability mixture of these shifts with finite first moment retains a strict loss at some such $c$, even after averaging the two fresh weights $W,W'$. The argument cannot discard these terms at each conditional update. The example does not rule out a bound by summation, or averaging also over continuation and exterior data.

[Attempt record](results/156-young/proof.md)

### 2026-12-13 14:36 UTC · Updating the record-adjusted height as a stationary arriving profile

The field $H_i^d-R_i=-G_i^e-Q_i$ of 262 has the means for label $e$ and its differences are ordered above those of $H^d$. In an update at $i+1$, the record amount transferred to the right is $D_i=(n_i-Q_{i+1}-\bar n'_{i+1})^+$. To recover the same weights one needs $D_i=\min(n_i,K_i)$. For example $H_i-H_{i+1}=3$, $C'_i-C'_{i+1}=2$, $G_{i+1}=C'_{i+1}$ and $Q_{i+1}=1$ give $D_i=2$ and $K_i=4$. The recursions alone only give an inequality, and matching the two plane means does not prove an independent-past property. The numbers illustrate the algebra, without asserting those values occur for a specified law.

[Attempt record](results/262-record-levels/proof.md)

### 2026-12-13 14:29 UTC · The volume inequality alone need not give a small comparison slope

In drafting 283 I used $k^\gamma l^{\beta-1}=o(1)$ uniformly for $l\ge n$ from the condition $(2+2\beta)(1+4\tau)+\tau<r\beta(1-\tau)$ alone. For $\beta$ very close to one, $\tau(\beta-1/2)/10$ can exceed $(1-\tau)(1-\beta)$ while meeting that condition. I also impose $\tau<1-\beta$. This leaves all the desired starting powers available.

[Attempt record](results/283-affine-power-step/proof.md)

### 2026-12-13 14:22 UTC · Assigning the shorter comparison variance to the earlier time

In the first draft of the block deletion lemma I assigned the subtracted variance in (BD1) to time $T$. The call expansion subtracts $M_0(h)$ and $M_0(y)$ together. The term from time $T$ cancels with the mixed square cross terms, leaving the variance for the shorter spatial length at time $T+n$. I corrected the statement and the iteration to keep the final time fixed. The time-changing bound has not been proved.

[Attempt record](results/281-block-deletion/proof.md)

### 2026-12-13 14:15 UTC · Integrating the row multiplicity on upper rays before testing its sign

At fixed relative mark $v$ I tried to use only the sign of upper integrals in the other mark $u$, since increasing the two marked heights together preserves success. With $S$ the survival of a nonnegative weight and $L(x)=\int_x^\infty S(t)\,dt$, the resulting requirement after a fixed shift is $L(u+v+s)\le S(v)L(u)$ for $u,v\ge0$. This still implies the shifted survival inequality. Choose $v_0$ with $S(v_0)<1$. Then $(1-S(v_0)) L(u)\le L(u)-L(u+v_0+s)\le(v_0+s) S(u)$, taking $s\ge0$. With $C=(v_0+s)/(1-S(v_0))$ we obtain $S(u+v+s+C)\le L(u+v+s)/C\le S(u)S(v)$. Thus this relaxation cannot go beyond the shifted class already covered in 141.

[Attempt record](results/141-one-moment-theorem/proof.md)

### 2026-12-13 14:02 UTC · Using the centered spacetime determinant alone to bound the mean workload

Write $a=dH$, $b=-dG$, $A=\mathbb E a$, $B=\mathbb E b$ in the notation of 262. I tried to bound $(A\wedge B)\mathbb E Q$ by estimating the mixed centered term $\mathbb E[Q(a-A)\wedge(b-B)]$ under dyadic coarsening. Even granting bounded errors in $\mathbb E[Q a\wedge b]$ and $\mathbb E[Q(a-b)]$ from the record relation, the centered expression is then $-(\mathbb E[Q a]-A\mathbb E Q)\wedge(B-A)$ up to those errors. The term with $\mathbb E Q$ cancels exactly against the linear terms. A norm estimate on this determinant would control a component of the covariance multiplied by the small tilt, leaving (RL5) open.

[Attempt record](results/262-record-levels/proof.md)

### 2026-12-13 13:36 UTC · Two near contacts at different depths and a disjoint occurrence bound

I tried to use the disjoint arms from the older price interface and a common near-winning path at the younger interface to gain a power of the score tolerance in (OC4). Even for two disjoint witnesses to one objective, the direct BK bound gives $p(u)^2$ at a fixed threshold $u$. If the full maximum lies in a short bin about $u$, this is not small relative to the bin probability, even when the maximum has a bounded density. Using a threshold selected by the observed maximum is not a BK estimate. In the price test there is additionally a moving station at each depth. I did not obtain a bound on the time spent near the two optima this way.

[Attempt record](results/143-ordinary-contacts/proof.md)

### 2026-12-13 13:36 UTC · Applying the extra-layer identity after advancing along the characteristic

For $n$ extra layers, translating the advanced profile forward by $l\approx nv(d)$ would give a better candidate than a vertical path. The independence in (EL7) of 150 uses the first layer strictly right of the price boundary $x$ for the old side. The new left profile through station $x+l$ already uses some of those same weights on the first layer. For $n=l=1$ the new terminal at $x$ even uses $W_{x+1}$ itself. The two mixed profiles cannot be updated by the claimed fresh independent layer.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 13:28 UTC · Using the negative insertion bound to cancel the full linear price cost

In (EL3) at shift $-B$ one would need the bound on the negative mass to have the linear coefficient $-n\mu_2 B$ after subtracting $B^2/2$. The independent vertical candidate in (EL4) gives only $-n m_0 B$, leaving $n(\mu_2-m_0)B$ which is positive at interior directions. Using the optimizer of an inserted layer instead produces an insertion at the cut selected by a price loss. Its mean is not given by the unconditioned plane mean, so this does not yield a uniform bound as $B$ grows.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 13:28 UTC · Subtracting the two queue square identities to remove the workload covariance

In the column convention let $h_j$ and $c_j$ be the independent arriving and reverse profiles on the two sides of one fresh column, and set $y_j=W_j+\max(h_j,y_{j-1})$, $z_j=W_j+\max(c_j,z_{j+1})$. For the excess of a past supremum over the current value, let $Q^+$ use $y+c$ and $Q^-$ use $h+z$. Expanding paths in that column gives $Q^-=I+(Q^+-J)^+$ with $I=(y_{j-1}-h_j)^+$ and $J=(z_{j+1}-c_j)^+$. The two excesses have the same law and $I,J$ are independent of each other. The difference of the squares still contains $2\mathbb E[(I-J)Q^+]$. The selected workload uses the history of $y$ and the history of $c$, which see the same data as $I$ and $J$ respectively. Independence between the two services does not eliminate this term or bound it uniformly at small slope separation.

[Attempt record](results/262-record-levels/proof.md)

### 2026-12-13 13:17 UTC · Using only the base tilt when the height scale grows faster than the square root

For a height scale increasing at power $\beta$, the volume comparison in 266 gives a single-step exponent $2/\beta$. Summing over excursions with diameter comparable to the score threshold loses one power in the box count. With $\beta$ near $5/6$ the resulting $2/\beta-1$ is below two, too small to integrate in the input absorption in 272. The repair uses the additional tilt permitted at each threshold by the actual slab duration. It charges large diameters at that larger rate.

[Attempt record](results/272-one-quantile/proof.md)

### 2026-12-13 13:07 UTC · Localizing the one-sided Stein inequality with a compactly supported vector test

I tried to avoid uniform integrability of $Z_k/\sqrt k$ in 138 by choosing tests $F_i$ of a finite list of heights in (U2) with compact support in all height gaps. The sufficient pointwise sign for arbitrary positive displaced measures is $\partial_j F_i-\partial_i F_j\ge0$ for $i<j$. Summing across each cut gives the derivative of $\sum_i F_i$ in that gap, by invariance under common shifts. Compact support forces every such derivative to vanish, hence every signed coefficient to vanish. In the scalar version a nonconstant nondecreasing compactly supported test is already impossible. This cannot by itself eliminate the large-increment contribution.

[Attempt record](results/138-bounded-theorem/proof.md)

### 2026-12-13 12:42 UTC · Adding median displacement errors indefinitely at the original slope

The direct time doubling argument from 263 gives a term $\sum_{l\ge0}m(d,h 2^{-l/4})$ after division by duration. Continuity and the current inverse-logarithmic upper bound do not make that series finite. A finite nonatomic measure with mass $1/\log(1/h)$ on the small symmetric intervals at a chosen point has a divergent series there. The repair in 264 will average on each side of $d$ before using the order in the label.

### 2026-12-13 12:29 UTC · Delimiter failure in the box-count simplification of 262

A JavaScript replacement string converted both display delimiters around the selected gradient tail to single dollar signs. The manifest check stopped before writing the stage. I restored the display with a replacement callback, which leaves the dollar signs literal.

[Attempt record](results/262-record-levels/proof.md)

### 2026-12-13 12:27 UTC · Putting the next arrival outside the record recursion's positive part

In the proof of 262, $R'_{i+1}$ tests $H_i+C'_{i+1}$, whereas $R_{i+1}$ already tests $H_{i+1}+\max(C'_{i+1},C'_{i+2})$. Their difference therefore includes the deduction $(C'_{i+2}-C'_{i+1})^+$. The draft formula $D_i=(n_i-Q_{i+1})^+$ dropped that deduction. The exact recursion puts the arrival inside the positive part. I corrected both formulas at the source.

[Attempt record](results/262-record-levels/proof.md)

### 2026-12-13 12:22 UTC · Discarding rare negative conditional height errors in the first-moment strict-loss argument

A bound on the first absolute moment in (MX2) does not imply that the negative part has vanishing expectation on failure of a near-zero path test of probability tending to one. For example a value $-n$ with probability $1/n$ keeps unit cost. In the proof of 260 I will repeat the height test at deterministic centers and sum only bounded gains on the event of simultaneous success for a fixed number of slabs, before increasing that number.

### 2026-12-13 12:06 UTC · Using only finite-window signed integrals and interval masses for the moment upgrade

The mixture in 258 meets the positive integral formula at zero slope and the interval-count representation for the masses, with all constants uniform up to the window size, $V(k)\asymp k$, and single-step moments of every order. A pulse whose height is of order $\sqrt{n\log n}$ has sufficient probability to violate both tightness of the maximum and any uniform terminal moment above two at scale $\sqrt n$. This rules out that local inference. The altered-layer dynamics and the joint slope coupling remain available for LPP.

[Attempt record](results/258-spatial-tests/proof.md)

### 2026-12-13 12:04 UTC · Deducing the decrease of the mass divided by distance for a clipped triangular pulse

Clipping at a height gives the correct sign in the ordered integral, but consecutive masses of a pulse of half-width $L$ have ratio $(3L-3)/L$ by the overlap of its discrete gradients. This exceeds two for $L>3$. The mass divided by distance increases from one to two. A product Laplace component below will supply the missing mass at short distances.

### 2026-12-13 11:57 UTC · Centering the two-slab origin estimate at the deterministic velocity

The independent continuations in (FP2) share their initial profiles. For an origin $I$ and its independent continuation copy $I'$, bounds on $I-I'$ can measure concentration given the initial field while leaving the random conditional center uncontrolled. Even for a known mean this deduction fails for the simple variables $I=I'=\pm n$ measurable on the shared data with fair sign. In the proof of 256 the corresponding unknown is the absolute location of the input cell reached by a level near the final station. The good-cell test controls a length next to it only. The marking argument of 257 avoids any deterministic centering.

[Attempt record](results/256-fresh-profiles/proof.md)

### 2026-12-13 11:40 UTC · Carrying the deficit rectangle just on the two heights in the row update

In the proof in [92](results/92-full/tex/rows.tex), a jump to $y_{r+1}=b+w$ supplies area in the triangle $b<x<z<b+w$. I tried to pay for this area by lowering the right height at that one station while changing the left mark. In the row calculation $z$ is an input to the recursion for every subsequent station. If $h_{r+2}<z$, the output at $r+2$ is $z+W_{r+2}$, with derivative one in $z$. A correction changing only $y_{r+1}$ leaves this coordinate constant. With the identity continuation and the pair $r,r+2$ it gives zero for an area test that counts the whole triangle when $h_{r+2}\le b$. Allowing the entire affected interval to vary restores the one-layer term, but its next image can use two different columns strictly to the right of $r$, so I have no closed recursion on one pair.

### 2026-12-13 11:33 UTC · Subtracting the entire cap of the second output before the interchange

In (CP9) of [175](results/175-caps/proof.md) the term obtained by replacing $K_s(z)$ by $(G-z)^+$ sums to an endpoint difference of half-squares of deletion costs. This eliminates the example of §3 there. But the corrected conditional sign is still false. With fair binary weights, $s=k=1$, take the input on stations $-3,\ldots,1$ equal to $(1,1,1,0,0)$ and continuation weights $(1,0)$ at the two terminals. The parent maxima are $(1,1,1,0)$. Enumerating all $2^8$ assignments of the two intervening layers gives $32/512$ for the expected oriented integral of $K_s-(G-z)^+$, with the subtracted term contributing zero. The two deletion endpoints when unequal differ by one, so midpoint quadrature is exact for these integer data. Such an input is possible after a fresh binary layer from flat input, also using the finite plateau construction in 175. See [enumeration](checks/cap-swap-reference.py) and [output](checks/cap-swap-reference.txt).

### 2026-12-13 11:27 UTC · Using monotonicity of two profiles for the entire two-window comparison

At a distant winning origin, monotonicity of the height difference of two ordered labels does replace the random station by one fixed station in the tilt inequality. In the disjoint-occurrence step the initial height correction is instead the centered profile at just one label. It is not monotone in the station. The fixed-station estimate alone leaves the spatial maximum there uncontrolled. I will retain the logarithmic maximal estimate for this step and check exactly what it gives.

[Attempt record](results/139-one-moment/proof.md)

### 2026-12-13 11:05 UTC · Paying for individual sources on a band of order log log k

The union in 197 for (SB3) fixed an actual meeting vertex or a displaced child. The price can grow like a power of $k$, while the depth-count bound now gives only arbitrary inverse powers of $M=\log_2 k$. Even a union restricted to a polynomial number of cells in $M$ leaves this price inside one cell. I will start both constrained candidates at a rounded station on a later deterministic cut and use a short path through it with a cost below every retained tolerance.

[Attempt record](results/197-slack-band/proof.md)

### 2026-12-13 10:59 UTC · Charging a lateral entry from the avoiding link

The middle maximum in 199 uses an uncharged initial station. Its old lower comparison attaches a path including that arrival. Under (ST4) the new connection (RS2) omits the arrival at an arbitrary time, and an isolated negative can be much larger than the unit $A$. Thus this attachment gives no fixed lower bound. Include the entering weight in the middle maximum and cut the upper comparison one step earlier.

[Attempt record](results/199-fresh-bracket/proof.md)

### 2026-12-13 10:47 UTC · An arbitrary displaced pair can spoil strict order of two comparing steps

For the universal side comparison in 242 I initially used meeting at every order exchange. At the changed layer the two marked children share the same two predecessors. The two crossing assignments can therefore reverse order without sharing a vertex. I now choose the trial farther from the marks out of two separated trial lines on each side, so every possible crossing near it has the ordinary or translated step rule.

[Attempt record](results/242-global-locality/proof.md)

### 2026-12-13 10:32 UTC · The width factor in a direct use of (LT1) for old sources

For an age $T$ with $W_T\gg k$, applying 231 on a window of width $L W_T$ to a threshold $L^a A_T$ gives a second-moment term of order $(W_T/k)L^{1-a(2+\alpha)}$ using (PP1). It need not be small at the small power $L=(W_T/k)^\delta$ allowed by (OA1). The loss comes from treating the responses at all replacement positions as large. The ordered response estimate in 236 removes this factor.

[Attempt record](results/231-one-layer-tilt/proof.md)

### 2026-12-13 10:26 UTC · The all-site lower cutoff does not follow from the positive intensity

Trying to repeat (BT3) of 190 using the small intensities of 230 fails on the negative side. The product union bound there has size $t_* k^{1-r/2}$ before any widening. The spatial estimate and the available lower spread give no negative power for all $5<r<6$, and the bound of 230 tests only the positive tail. No counterexample to the theorem follows. In 232 I retained very low single background weights, paid for pairs using the one-age bound and treated a low winning mark by a separate comparison with a neighbor.

[Attempt record](results/232-separate-tails/proof.md)

### 2026-12-13 10:11 UTC · Using absence of full freedom between consecutive reports

A path can have a witness after the stopping cut of 224 §3. A level where the full arm has such a witness can still be free for the stopped segment. Thus absence of full freedom cannot by itself force the local annulus event (NG5). The needed geometric and density tests use freedom only to obtain confinement up to a fixed local time. I select by these consequences and allow any sufficiently long qualifying stopped segment for the path comparison.

[Attempt record](results/229-nearby-gaps/proof.md)

### 2026-12-13 09:47 UTC · Using the stationary path part of (CM1) to localize the disjoint pair test

In checking the restricted-path test of 224 I found the tentative citation of (CM1) too broad. Its diameter supremum is over recovering paths of a stationary profile. The paths selected between prescribed endpoints in (AC2) can be ordinary geodesics outside this family. I used (PP2) for the diameter penalty and the separate third-moment bound for the values of all the endpoint pairs.

[Attempt record](results/224-two-arm-count/proof.md)

### 2026-12-13 09:24 UTC · Requiring two later high weights for a simultaneous score error

The proposed counting bound still loses on overlapping far and central ranges even with two witnesses in the central range. For example measure scales by $\log_2 W$ in large units $L$. Take $m$ proportional to $h$ in the exponent calculation. The log volume has slope $5/2$. In the single-site upper bound a peak at spatial log radius $r$, height scale $r+f$ and time up to $2^{fL}T_{r-f}$ costs $3f$ in these units, with $5f/2$ for height and $f/2$ for time. The far range is $[r-f,r)$ and the central range $[r,r+f)$. Sites $(r,f)=(2,2),(3,1)$ cover $[0,3)$ by far ranges and $[3,4)$ doubly by central ranges. The summed cost 9 is below the volume demand 10. The strict loss persists with a small improvement to the height exponent. This refutes the summation of those bounds, without asserting that such peaks actually force failures.

[Attempt record](results/217-volume-count/proof.md)

### 2026-12-13 09:12 UTC · Charging the two directions of lost scales separately to the same weight

In log width, take a site at radius $R$ with height of order $\sqrt{R D}$. It can obstruct a small-tilt comparison below this radius at width $R/D$, since the required height there has order $D\sqrt{R/D}$. The same site is above the nominal height all the way up to width $RD$. The cost from the tail and the smaller time window in (VC6) is not the product of costs for the two intervals. Treating both effects as independent would count the large value twice. This blocks a direct extension of (VC2) to center-crossing upper-score tests.

[Attempt record](results/217-volume-count/proof.md)

### 2026-12-13 09:00 UTC · Using a rare pair of disjoint paths to discard large integrating marks

For a prescribed ordinary weight the cost of two disjoint continuations from a small cell can multiply its tail probability, since the event can use only later layers. For the integrating marks the per-age bound (LM4) already sums all source locations. Splitting into small cells to test the two paths loses the number of possible cells. In the price representation, the length of the allowed price interval at a source is a neighboring difference of continuations, so the sum across source positions can stay of order the full oscillation even if only a small fraction of positions allow two disjoint paths. The fork probability alone gives no gain on (LM4).

[Attempt record](results/131-large-marks/proof.md)

### 2026-12-13 08:56 UTC · Arbitrary small loss by a single union over the fine cells

The product of weight bounds in (VC8) decays as $2^{-(1+\gamma)u}$ for a lost log volume $u$, with a small error in the exponent. At the finest cells the union costs $2^{\mathcal H(m,n)}$. If only a small proportion of the levels failed, $u$ may be below $\mathcal H(m,n)/(1+\gamma)$ and this union gives no saving. The proved replacement is a positive proportion of passing levels.

[Attempt record](results/217-volume-count/proof.md)

### 2026-12-13 08:43 UTC · Variance contraction by alternating new rows and columns

Even granting an order $n$ conditional variance bound after exposing a strip, the conditional mean over $n$ new columns still sees a vertical input over a length about $n(1-v)/v$. Reflecting to treat this input multiplies the required length by $v/(1-v)$ again. The lengths do not contract. No strict contraction of the fluctuations of the conditional mean was proved either.

### 2026-12-13 08:39 UTC · Extending the row sweep below the lower support

The zero-area strip of the shifted row proof fails for weights unbounded below. Write $c=y_r,\ H=h_{r+1},\ b=\max(c,H)$ and $w,U$ for fresh weights. At $c<x<b=H$ the oriented sweep includes
$E[1_{w\ge x-b}(1_{z\le b+U}-1_{z\le b+w})]$.
For $z\ge x$ this is $-P(w<x-b)P(U\ge z-b)$, strictly negative with both tails present. Shifting by a fixed constant cannot remove that term. This precludes the proposed direct reuse of the bounded row proof for two unbounded tails.

### 2026-12-13 08:30 UTC · Forcing a near contact to win by a steeper stationary left profile

The best left-restricted score at the cut of age $m$ in the price experiment is nonincreasing with age if evaluated from any stationary profile at label $e>d$, pinned at the left terminal. Forcing a win near the right end of the left interval by this tilt has a cost. At a station $i=-v(d)m+O(1)$, the expectation of the difference of the two profiles pinned at the terminal is $-m[b(e)-b(d)+(e-d)v(d)]+O(1)$, strictly decreasing to $-\infty$ for each fixed $e>d$. A fixed bonus does not uniformly restore the contact. Repinning at the moving boundary does not keep the comparison monotone. The relative height $H^e-H^d$ there changes from one step to the next by minus the moving mass or by the staying mass of (SC5) in the forward orientation, with the choice depending on boundary motion.

[Attempt record](results/208-slope-collisions/proof.md)

### 2026-12-13 08:30 UTC · Dropping doubling in (VD5) while keeping the four fixed tilts

The lower time check $T\ge T_0$ uses only inclusion of the middle interval. The upper width check needs $m(\ell,h)/m_1=O(1)$ when the natural radius at width $k$ is near $h$. A lower power for every interval does not give that. For instance a decreasing continuous velocity with speed density $|x|^2$ on the negative side of zero and $1$ on the positive side has a cubic lower mass bound on a small compact but the ratio diverges at $d=-2h,\ell=d+3h$. This is a test of the implications for measures, not an asserted LPP velocity. Increasing the comparison time alone makes the affine height bound larger.

[Attempt record](results/215-variance-doubling/proof.md)

### 2026-12-13 08:16 UTC · Bounding a running maximum by summing the shift formula

In (U2) test the increment at $i$ against the maximum of the centered profile before $i$, relative to the initial pin. The derivative selects a maximizing station $l<i$ under the displaced measure. On a left winner interval of length $a$ and a right one of length $b$, the count of pairs at any fixed lag is at most $\min(a,b)$. A running maximum may select the same $l$ throughout the right interval, charging $b$ positions even for $a=1$. Thus a bound on each fixed-lag $q_k$ does not directly control the sum at selected lags by this counting argument.

[Attempt record](results/94-rectangles/proof.md)

### 2026-12-13 08:15 UTC · Using just the second moment in the two-window proof

At exponent two the dyadic maximum estimate (UM3) costs $O(\sqrt k)$ at each depth, hence this proof loses a logarithm. Even if the maximal estimate held, the location error of (UM6) at $R\asymp u/h$ yields only the bound $C/(hu)$, whose integral diverges at infinity. The centering and first moment step for (UM4) does not follow.

[Attempt record](results/139-one-moment/proof.md)

### 2026-12-13 08:05 UTC · Identifying a transported level with the boundary of terminal preferences

For $I=(a,b]$ use the level measure of 209. At time zero let $G=H_1^b-u-H_0^a$. On a stay at station zero we have $G>0$ up to null sets. At the next cut give terminal 1 price $\lambda=H_0^a(1)-(H_1^b(1)-u)$. The predecessor at zero then compares the two fresh scores $W_0(1)$ and $W_1(1)+\lambda$. Their difference is $G-n_{-1}^a(0)$, which can be negative. Indeed the stay has positive probability $1-v_I$. With input profiles pinned one layer earlier the stay levels and their $G$ values are independent of $W_{-1}(0)$. For an unbounded upper tail this weight can make $n_{-1}^a(0)>G$ with positive conditional probability. Thus the terminal preference boundary moves to $-1$ going back a step although the level was at zero. A direct use of the level stationarity to sample the price boundary in 150 or 174 is invalid.

[Attempt record](results/209-selected-level/proof.md)

### 2026-12-13 07:46 UTC · Independence of the right profile after selecting a lower slope

Even in a product example one cannot discard the effect of the move selection. For $I\le e$ in the sense $\sup I\le e$, (SC4) gives $\mathbb E[D_0(I)p_1^e]/\mathbb E D_0(I)=P(e)+(1-v_I)N(e)/v_I>P(e)$. Thus the profile just to the right of a moving lower level is biased. The two fresh weights in (SL1) are independent of that selection, but the profile entering the step need not be. I also checked right block sums on finite rings by [this diagnostic](checks/level-cov.cpp), with [outputs](checks/level-cov.txt) for arguments 8192 7200 0 5. Columns after JZ are the products of the centered right sum with $S_0(I)/|I|$, then with $M_0(I)/|I|$ (the original heading 'conditional' is a shorthand, the $S$ columns are unnormalized by the probability of a stay). Bias grows at short separations near the tested slope, with both signs seen for wider slope separations. This is finite-time evidence only. The first combined invocation was blocked because it included forced binary cleanup. Recompiling and running without that clause succeeded.

[Attempt record](results/209-selected-level/proof.md)

### 2026-12-13 07:23 UTC · Centering the seam by the full preceding vertical increment and imposing a one-step convex order

Subtracting $N_x=H_x(1)-H_x(0)$ in the advanced half when expanding one more layer cancels the central branch discrepancy in (EL7). For the comparison at the next seam this exposes a comparison between $X=P_i(t)-N_i(t)$ and $Y=P_i(t-1)-N_i(t)$ at a single neighbor, where $P_i(t)=H_{i+1}(t+1)-H_i(t)$ and $N_i(t)=H_i(t+1)-H_i(t)$. They need not be ordered by the local algebra. In fact $P_i(t)=P_i(t-1)-\min(P_i(t-1),N_i(t-1))+W_{i+1}(t+1)$, so even the difference of stationary second moments is twice a covariance with the removed minimum. Fresh noise alone does not determine this covariance. The finite-ring [diagnostic](checks/seam-gauge.py) at slope zero gives negative differences for uniform weights and positive ones for a Pareto exponent of 5.1, also for the call at 0.5 in [the output](checks/seam-gauge.txt). These numerical results do not disprove the infinite-volume order. I have no valid uniform sign to justify the proposed step.

### 2026-12-13 07:09 UTC · Direct choice of drift cutoff in 116 with finite moments

In (F8) the stationary profile tail now bounds the loss of restricting starting sites to $R W$ by $C R^{1-p/2}$ with $p$ only slightly above four. Using (F9) as stated with the bound of order $R^2$ for the third derivative, an increment $u=Ah$ requires $R^2 u\ll1$ and $R^{1-p/2}/u^2\ll1$ simultaneously. This does not follow in the available range of $p$. The old step of choosing an arbitrarily large tail exponent after $R=A^\beta$ is unjustified. I will use localization of changes of the maximizing location in computing derivative differences instead.

[Attempt record](results/116-drift/proof.md)

### 2026-12-13 06:46 UTC · Multiline formula in 196 passed a delimiter count after replacement

The notation cleanup at (LT3) used a JavaScript replacement string, which converted both double-dollar delimiters to single dollars. The check for an even display count missed a pair. I preserved the original text and checksum file in checks/versions/196-display, corrected just those two delimiters, and rechecked the updated stage 196 checksum file before generating 197. The inequality and proof are unchanged.

[Attempt record](results/196-slab-tests/proof.md)

### 2026-12-13 06:36 UTC · Using the fine-band density bound without changing its numerator

The crude bound $b(h)\le C T^2$ of 113 gives a large power of $k$ on every level of (NA1), where $T$ is still close in power to $t_*$. With this power in (C9) the gain in (C14) need not dominate even as $p$ decreases to one, since both exponents contain $p-1$. Instead use only the mass on realizations passing (EU2) at a suitable finer level. This bounds the numerator by a constant. A sum over the finer levels costs just a logarithm.

[Attempt record](results/113-comparison/proof.md)

### 2026-12-13 06:36 UTC · Deleting paths outside the large strip in the area comparison

(CS1) confines the terminal ancestries with polynomial loss under the successful-source measure. This does not justify defining all experiments by deleting paths outside the same strip. A pair that was unsuccessful can become successful when competing paths are deleted. No bound on the added mass follows from a high-probability statement under the original measure. For the fixed-exterior resampling comparison I need a pathwise reason that the removed excursions cannot compete, even with a different filling. I will use maximizers to remote auxiliary terminals.

[Attempt record](results/191-through-source/proof.md)

### 2026-12-13 06:22 UTC · Manifest link before generation

I linked the new stage 190 checksum file from the checkpoint before running checks/check-general.py. The script checks all links before creating a new manifest, so the first run refused the missing file. I temporarily omitted just that new link for the creation pass, restored the checkpoint, and verified all links and checksums. Create new manifests before linking them.

### 2026-12-13 06:15 UTC · Using the simultaneous spatial modulus at one fixed station pair

For the shifted location of a high weight, (CM14) alone loses $(W/l)^{1/p}$ on an increment of length $l$. In the bracket proof with a prescribed pair the stationary part loses no such factor. But using just the third norm of the maximum kernel at the last failure still costs $A T^{-p/12}$ at second norm, which need not be bounded under (G2) for small $\xi$ and $p$ near four. Use an absolute cost bound of order $T$ plus the separate large-deviation tail on the last event.

### 2026-12-13 06:15 UTC · Independent row lifts in the multiplicity test for heavy tails

For nonnegative weights the row comparison conditioned on a fixed nonnegative lift $S$ gives $B(u-S)B(v)-B(u+v)$ at positive $u,v$, with $B$ the survival probability. At $u=v\to\infty$ for a Pareto tail the ratio $B(2u)/B(u)$ stays away from zero. Averaging $B(u-S)$ over any independent finite lift gives a limit of zero by dominated convergence. Even if the test factor were unchanged by this lift, the averaged multiplicity would have the wrong sign. Earlier competitors in fact also change.

### 2026-12-13 06:15 UTC · Charging a large mark at the source by small-window coalescence

For an ordinary designated site the additivity test (OA1) can make a branch from two neighboring inputs unlikely. The displaced marks are paid by the width of a price interval at each interface change. Summing the adjacent differences can give the whole oscillation, of order $A$, even if only a small fraction of adjacent pairs have nonzero difference. In (LM8) this allows total area of order $A^2$ at one depth. In a natural band the positive tail estimate (PP1) only gives $T A^2\mathbb P(W>cA)=O(1)$, with no power saving. Ignoring this weighting or multiplying (LM8) by a fixed-site coalescence probability is unjustified.

### 2026-12-13 05:58 UTC · Suppressing all extreme endpoints by a volume bound before curvature is known

The estimate $m(d,h)\ge c h^2$ in (UM2) allows $TW$ of order $A^6$. The moment assumption alone then gives no vanishing union bound for negative costs above order $A$ at all possible end sites of the lower test in (E6) of 104 when $5<r<6$. If trying to bootstrap $m(d,h)\ge c_1 h^{1+\epsilon}$ by the same method, the old estimate reaches only $A\lesssim c_1^{-1/(1-\epsilon)}$. To make $c_1^{-1}A^{5+\epsilon-r}$ small requires $A\gg c_1^{-1/(r-5-\epsilon)}$ for $0<\epsilon<r-5$. The required start can lie well beyond the range already controlled. This argument does not establish failure of (UM1) or rule out other estimates of the actual volume.

### 2026-12-13 05:58 UTC · Counting middle stations does not by itself count altered sources

Distinct middle stations of ordinary leftmost geodesics can be counted by two ordinary disjoint counts. If the source is changed, a path before it and a path after it are ordinary on their own intervals, but two changes can involve different times, parents and rewards. Meeting on both sides does not then force equality between the meetings. Even a bounded list of possible incoming stations from a buffer would depend on part of the very slab tested in (TL1) of 162. One cannot insert such a station as an independent deterministic seed in that estimate. I will use many alternative starts on disjoint earlier intervals instead.

### 2026-12-13 05:33 UTC · Incremental preservation cannot use the preceding delta as the base

I passed 0435 to checks/save-increment.py as the original archive. It has only a delta relative to 0259, so the full manifest path was absent. The script stopped before writing. Use the complete 0259 archive as the base for the new increment.

### 2026-12-13 05:28 UTC · A union of short-rectangle nonadditivity tests over the initial window

For a deterministic pair of output sites at distance at most $\delta W$, (CM4) of 161 bounds the probability of kernel nonadditivity from a specified input bin of length $\delta W$ by $C\delta$. The starting station for the two-path comparison is selected. A union over order $\delta^{-1}$ such bins gives only order one. Subdividing time without another condition leaves the same power cancellation from the additional unknown intermediate positions. I will instead bracket by two tilted stationary paths and test their separation on many annuli.

[Attempt record](results/161-conditional-motion/proof.md)

### 2026-12-13 05:21 UTC · Using only the input side of a shifted stationary path at large errors

A loss at a cut may be tested by shifting the ordinary maximizing path on its older side. At error $u$ and comparison length $h$, a single extreme weight in the test box costs $C h^2 u^{-r+\eta}$. Counting along an adapted path by the chain estimate costs the square root of this probability. At $h\simeq u^{4/3}$ this gives an exponent only slightly above $7/6$ when $r$ is close to five. It does not give a moment above two. The second detour must inspect the opposite side of the cut, or one needs a different argument. The same problem occurs when one simply tests the stationary gradient at the winning station.

### 2026-12-13 05:10 UTC · A conditional sign for swapping adjacent layers at the clipped terminal

In the proposed cap formula of 175 take $s=2$, $k=1$, flat earlier input. Put a single weight 10 at station zero one layer before the outputs and zeros elsewhere in the continuation. For the two fresh binary layers $W,U$ let $W$ be later. If $U_{-1}=U_0=0$ and $\max(W_{-1},W_0)=1$, the deletion thresholds are 10 and 11. On this interval the clipped first output is the level itself in either ordering. The actual first output is $11+W_{-1}U_{-2}$ with $W$ later, and 11 after interchange. Averaging the oriented integral gives a strictly positive term $p^2(1-p)^2$ for Bernoulli parameter $p$. The sign persists with a sufficiently small positive third probability at 10, making that continuation admissible. Hence the hoped-for pointwise upper sign after averaging the two fresh layers fails, even with an ordinary two-terminal continuation.

### 2026-12-13 05:03 UTC · Replacing the selected deletion layer by an average over depths

In (PL8) the selection weights are random even after the terminal separation and level are fixed. Bounding them by one up to depth $N$ and applying (DL1) gives $C N t^{-a}$, which is not uniform in $N$. Also, for signed weights the simpler equality using only $D_s$ can fail in a finite slab. The calculation in the whole-proof check has seven cases with $\Gamma_s>t\ge D_s$. I use the upper bound $C_s$ in (PL4) instead.

[Attempt record](results/174-loss-levels/proof.md)

### 2026-12-13 04:59 UTC · Centering the mixed left profile by its boundary weight at each cut

In (EL7) a random subtraction depending increasingly on the extra $W_x$ can cap the winning value at $x$ in the positive gain. When the boundary decreases to $x-1$ the subtraction using $W_x$ is independent of the remaining left values. The next cut instead subtracts a function of the weight of its last left candidate. This decreases the expected maximum, so replacing it by an independent subtraction misses a positive term in the loss. Already $\mathbb E\max(W-W',0)>0=\mathbb E\max(W-W,0)$ for independent copies of a nonconstant nonnegative weight. The reduction does not control that term over the ages.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 04:52 UTC · The minimum of the two continuations at one common station

The payoff $\max_i\{h_t(i)+\min(l_t(i),r_t(i)+\lambda)\}$ does increase towards the past. Each candidate at the later cut can use its maximizing predecessor for both paths. However as soon as the ordinary optimizers meet it attains the minimum of the two full scores and can never increase again. Low deficits in (OC1) are still possible at older cuts, for instance throughout any fixed finite all-zero cone with flat input, adjacent terminals and a small positive price. A strict increase cannot be charged for each such opportunity by this potential.

[Attempt record](results/143-ordinary-contacts/proof.md)

### 2026-12-13 04:47 UTC · Counting a straight run just once for the deletion of a layer

I first tried to charge the excess for each deleted horizontal step to a following vertical run up to the next horizontal step. For sites $z+e_1,z+e_2$ the comparison instead bounds the vertical edge out of $z+e_1$ by following the horizontal steps until the next vertical one. Many deleted layers can therefore use the same large weight. The bound from summing one untruncated run cost at every step with a bad-box probability $L^{2-r}$ would require $p+1<r/2$ after a chain count. I will also use a comparison before the deleted step. These two detours use disjoint portions of the run.

### 2026-12-13 04:38 UTC · Using the original annular union in 104 with only a polynomial tail

In (E5) and the construction of (E6) a failure in annulus $p$ may spoil $O(U_p)$ successive levels. With the stretched exponential comparison in 104, $U_p$ has exponential moments at every order. (CM1) and (PP2) alone only give a fixed power for a large multiplier, hence at best a fixed exponential rate for its logarithm. Increasing the cutoff cannot manufacture the required exponential moments at arbitrary order. An extreme site close to the candidate center can affect many nested boxes. The union over all polynomially many centers, including the displaced sum, does not follow. The $O(\log n)$ simultaneous one-edge estimates used for (N4) also lack that justification.

[Attempt record](results/104-reports/proof.md)

### 2026-12-13 04:31 UTC · Summing separate logarithmic upper tests over every short connection

I tried to retain (T3) of 106 directly by applying the short-scale simultaneous score estimate with a power of $\log N$ and summing the product errors over $N$ connections. At a single arrival (PP1) only gives polynomial tails. The order-three estimate of (PP2) applied that way does not give an error of order $N^{-20}$, and converting (SW3) to the position coefficient $N^{-3}$ can cost a growing constant. I will use one joint exterior test over the intervals, separate the switching loss, and fix a finite upper constant after $N$ but before the large reward.

[Attempt record](results/106-connections/proof.md)

### 2026-12-13 04:17 UTC · An unrestricted interval upper bound by counting only the nearby tests of 105

For tests in $|x|\le M^\eta$, the number bound in (L11) uses $\eta<\xi$. Replacing exponential confinement by (PP2) leaves an additive $O(M^{-3\eta})$ probability of missing the selected optimizer. This need not be small compared with $F/A$ at (L15). Likewise (GT2) in its original form does not give an arbitrary exceptional power for a weighted lower iteration from (SW2). For the needed upper application I will strengthen the conditional tube test to include a fixed bound on the global cutoff and a fixed kernel lower bound. For either comparison the cutoff bounds all individual arrivals on the relevant paths, allowing a truncated version of the connected-set estimate.

[Attempt record](results/164-grid-travel/proof.md)

### 2026-12-13 04:12 UTC · Moving a time interface one short piece at a time in the interval test

To transfer (L7) of 105 I tried to use (S7) of 99 for two independent full arrays. Its short upper bound vanishing in full score units is unavailable. At height $A$, (PP1) of 145 bounds the expected number of marked sites over the $TW$ window only by a constant. (SL2) retains their maximum on every short piece. Replacing a piece containing such a point need not have a negligible estimated cost. This breaks the small-step crossing argument even at the polynomial seed stage. I am using spatial translations of the middle slab with fixed sides.

[Attempt record](results/105-probabilities/proof.md)

### 2026-12-13 03:56 UTC · Charging every large extra-layer gain to a bounded shift with no extra layer

At fixed data with $a<b$ in (EL1) write $P=y_x+a$, $L_y=\max_{i<x}(y_i+z_i)$, $R_f=\max_{i\ge x}(f_i+z_i)$. The one-step gain at $-B$ equals $(P-\max(L_y,R_h+B))^+$. With zero steps and input $y$ it is $(P-\max(L_y,R_y-s))^+$ at shift $s$. Equality asks for the random shift $R_y-R_h-B$, which can be arbitrarily large through $W_x$ itself. For adjacent endpoints and continuation length zero, $P$ can beat $R_h+B$ with the gap $b-a$ arbitrarily large while $R_y\ge y_x+b$. A fixed $s$ has no charge there. The exact integrated identity (EL10) for fixed $s$ supplies no tail of the shift at those selected opportunities.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 03:49 UTC · A union over every intermediate cut in the longer accumulation

Taking $n=R$ steps makes $A_{nT}=o(\sqrt R A)$ and hence controls the expected exterior gain. But applying (CM1) separately at all $n$ translated cuts to preserve an initial boundary gap costs $C R^{1-\xi q/2}$, which is not small for the available exponents. Instead compare every path visiting a side of the moving interval directly to the corresponding initial boundary, and only transfer the gap between the one tested cut and time zero.

[Attempt record](results/127-accumulation/proof.md)

### 2026-12-13 03:45 UTC · Replacing the gap mean before the list velocity

Directly applying power convergence of $\overline V$ from prediction to the product in (B15) of 138 leaves a factor $W^{1/p}$ for the velocity selected by the list weights. The available convergence power need not exceed $1/p$. Also shifting by $k$ near $W^{1-\lambda}$ and returning at the two boundaries of the whole seed interval costs up to $W^{1/p-\lambda}$. The method in 162 partitions the seed interval exactly and keeps the gap mean inside the multiplier until after the list sum has been evaluated.

[Attempt record](results/162-translated-lists/proof.md)

### 2026-12-13 03:42 UTC · One-scale return of all translated list tests in (A6)

Using the finite moment in (FM2) in place of the logarithmic maxima of 102 §3 costs a factor up to $W^{1/p}$ at each of two changes. In the final error $B_T^2/\sqrt a$ with $a\le W^{1/2}$ this bound cannot give decay for $p$ near four. The separate expansion with the cube of the largest velocity in 138 §3 also costs too much. Pursue a dyadic summation of products of block changes and keep the gap average separate from the maximum.

[Attempt record](results/102-seeds/proof.md)

### 2026-12-13 03:39 UTC · Selecting only one favorable shortened interval in the power-tail count

At the parameters in (CM5) there are order $z^2$ shorter intervals and order $z^2$ spatial bins at each. The argument of 96 §5 picking one favorable interval pays $z^4$ choices. With only a third norm for the simultaneous bound and a $z^{-p}$ exceptional estimate for $p$ arbitrarily close to four, this estimate fails to give a summable first moment. Summing the positive parts of the scores with their time scales and dividing by the sum of those scales in (CM12) removes the temporal factor.

[Attempt record](results/161-conditional-motion/proof.md)

### 2026-12-13 03:19 UTC · Sign of the proposed two-tilt score penalty

I first tried to make the term $t(b(a)-b(e))+(e-a)u_e$ negative by choosing a different tilt $a$ in the upper bound on the score at the second station. For $u_e\simeq-t v(e)$ this term is nonnegative by convexity of $b$. The useful extra separation is instead obtained by requiring the stationary optimizer to the right of the far-tilt optimizer, then testing both output values with the same nearer tilt, whose optimizing origin is farther left.

### 2026-12-13 03:15 UTC · Using the continuation gradient at the extreme input station

I initially stated (Y11) for all $u$. The simultaneous continuation-gradient test works at the interior input stations only. At the extreme station there is no alternative predecessor in the cone, leaving the term $C_\eta u^{1-r+\eta}$, absorbable into the displayed single power only up to $T$. I restricted (Y11) and retained this integrable term in (Y12) for the whole range.

[Attempt record](results/156-young/proof.md)

### 2026-12-13 03:04 UTC · Refreshing only the moving boundary column in (EL7)

I tried to use a copy of the stationary profile recomputed with the entire current boundary column refreshed. When $a<b$ the boundary decreases from $x$ to $x-1$. The retained left inputs at $x-1$ still use the original column, while the proposed next cut refreshes that column. The new maximum can be strictly larger. For example, after two arriving layers from a zero affine line with Bernoulli weights of parameter $0<p<p_c$, take two adjacent outputs $0,1$ and refresh just column zero on the left. Before refreshing, the probability that both heights are zero is $(1-p)^5$. Afterwards it is $(1-p)^6$. Conditional on the common weight at station zero of the first layer, the two original outputs are independent and both increase with that weight. Thus the other threshold probabilities for a common upper bound on the two heights also cannot increase on refresh. The expected maximum increases strictly, also at a small nonzero relative price by continuity. Retaining the old column does not give the desired marginal at the next cut and the missing term has the costly sign.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 02:56 UTC · Attempt to gain a fourth inverse power in the price tail of (FV10)

Keeping the multiplier $R$ and directly using $L^{-4}$ on the remaining tail needs $\mathbb E[R(E+2R)^5]$, beyond the moments in this problem. Even a uniform fifth moment for $R$ at $m=0$ is unavailable from (AE1). Use $L^{-2}$ there. At $m=T$ use $L^{-3}$ and improve the maximum norm by $T^{1/r}$ with $r>5$, which absorbs the two logarithms.

[Attempt record](results/152-affine-variance/proof.md)

### 2026-12-13 02:44 UTC · Using only the two separate maximizers in the distant-cut limit

Even if both unmixed maximizers prefer zero, a mixed profile can reduce the left values by the fixed shift or use a lower input on that side. A right candidate losing narrowly before the change could then win. In (EL8) I localized the maximizers of the mixed problem as well, by the same uniform plane estimate over the whole cone. The simultaneous point-to-point limit gives the same preference at every such candidate.

[Attempt record](results/150-extra-layers/proof.md)

### 2026-12-13 02:07 UTC · The original independent link recursion for a power tail

In (AM6) with threshold ratio $L\asymp A_T/A_{T/n}$ the single-link coefficient can cost at least $n$ before comparing tail bounds. The available powers allow $L$ as small as order $n^{\xi/2}$, and $n L^{-r}$ need not contract. For a bounded number of small times a stretched exponential bound as in (AM7) also fails, since one large negative arriving weight at a prescribed endpoint can force an algebraic tail. I will use several spatially disjoint routes over the interior links.

[Attempt record](results/140-amplification/proof.md)

### 2026-12-13 02:07 UTC · Using the fixed-confinement lower tail from mere tightness

In extending (AM6) to algebraic tails an unconfined lower estimate in probability plus the diameter estimate only supplies an unspecified $o_B(1)$ escape error at fixed strip radius $B$. At cost threshold $z\to\infty$ the bound on escape of a path with score below $-zA$ has no force. At threshold $-cBA$ the lower error remains. I need a power strictly above one in $B$. I will use two tilted crossing paths and a sharper two-window inequality.

[Attempt record](results/140-amplification/proof.md)

### 2026-12-13 02:00 UTC · Averaging the moving bonus before comparing

At adjacent terminals and at the last cut $(B-D^0_0)^+=(B-|\lambda|)^+$. One step earlier put $a=W_0,b=W_1+\lambda$. The continued values at $-1,0,1$ are $a,\max(a,b),b$, and the earlier deficit is at least $|a-b|$, with equality if the input at 0 dominates its two neighbors. For a Pareto law of exponent above $r$, that event has positive probability at every stationary slope by raising just the fresh weight of the central input, independently of the terminal weights. For each $B>0$ the earlier expected bonus is strictly smaller for prices close to zero by the bound using $|a-b|$. It is strictly larger for prices in $(B,2B)$ by the equality event. This rules out a sign for the fresh average at fixed price even with a stationary input.

[Attempt record](results/143-ordinary-contacts/proof.md)

### 2026-12-13 01:53 UTC · Telescoping a moving height bonus at the two boundary sites

The idea was to charge a near contact in 143 to the monotone loss of a bonus carried by the two neighboring sites of the price boundary. The candidate $(B-D_t^0)^+$ can change in either direction. At adjacent terminals $0,1$, price $\lambda=1$, the final deficit is 1. From a flat previous layer and terminal weights $w_0,w_1$ the earlier deficit is $|w_0-w_1-1|$ by evaluating both continuations. A law on $0,1,2$ with small mass at two permits earlier deficit zero (a tie, removable by taking $\lambda$ just below one) or three. For the unmodified minimum of the actual two competing heights there is also no deterministic sign, as recorded in the log.

[Attempt record](results/143-ordinary-contacts/proof.md)

### 2026-12-13 01:44 UTC · One radius for the fixed-cut price length

The proposed $R$ bound is missing a factor two. For terminals $0,1$ at cut zero the two central candidates share the higher input and $D^0_0=|\lambda|$, so the set of prices has length $2R$. Comparing the two opposite competitors gives the corrected sharp $2R$ in 143.

[Attempt record](results/143-ordinary-contacts/proof.md)

### 2026-12-13 01:34 UTC · Deterministic control of the number of low insertion thresholds

Even under the common decreasing sequence (PG1), the event $D_t<1$ can hold at every layer across a price interval of length one. With flat input, endpoints $0,1$, zero offsets and all finite-cone weights and additional weights zero, at age $m$ and price $0<\lambda<1$ the left boundary is $-m$, with competing scores $0,\lambda$ at the adjacent sites. Then $D_t=\lambda$ and all gains vanish. This occurs with positive probability at every fixed depth for an admissible two-point law. The shared coupling makes the gains telescope but cannot by itself bound the occupation independently of depth.

[Attempt record](results/142-price-gains/proof.md)

### 2026-12-13 01:16 UTC · Summing a crossing estimate using just its low moment

In the one-moment reduction at (UM7) we get $1<q<p/2$, possibly arbitrarily close to one. The sixth-moment proof of (D9) in 95 cannot sum the expectations over crossing counts. Even using dyadic counts and (UM7) on the entire enlarged interval would give $n\,n^{-q(\gamma-1/2)}$ for losing the truncation at $n^\gamma$, which need not decay for any $\gamma<1$. Separate the single central height and the spatial maximum before the union, then use truncated disjoint tests.

[Attempt record](results/139-one-moment/proof.md)

### 2026-12-13 01:04 UTC · Pointwise mixing of shifts for the upper time comparison

For a Pareto upper tail in (LM10) of 131, fix the relative mark $w=v-a-s$ and take $a=w=R$ large. For any finite set of fixed shifts with coefficient sum one the average of $S(2R+s)-S(R)^2$ is asymptotic to $S(2R)>0$. The cutoff $A+a>y_x$ holds for fixed $y_x-A$. Thus mixing time shifts cannot force the desired nonpositive sign pointwise in these two variables. The probability of the exterior and continuation comparisons, or cancellation across layers, still matters.

[Attempt record](results/131-large-marks/proof.md)

### 2026-12-13 00:27 UTC · Sending the handoff update as a single shell argument

The handoff passed the execution wrapper's size limit for the command carrying an entire update. The first attempt and a retry with the threshold still too high stopped before writing the handoff. I switched the local writing helper to short chunks and an atomic replacement, completed the 00:26 handoff, checked the updated headers and reran the link check. The mathematical record was unaffected.

### 2026-12-13 00:25 UTC · Absorbing the finite-depth error down to the fifth moment threshold

In [133](results/133-affine/proof.md) the terminal test gives $c(th)^{1/3}\le t^\alpha/h+t h m(d,h)$. With $a=2/r$ from (FD2) one needs $\alpha>a$. For $5<r\le6$ the ratio of the first error to $(th)^{1/3}$ is $t^{\alpha-1/3}h^{-4/3}$, which cannot be made small for $t\ge1$ as $h\downarrow0$. The calculation gives the stated spread bound for $r>6$ only.

### 2026-12-13 00:19 UTC · Expanding the numerical time shifts while allowing arbitrary integer thresholds

I allowed arbitrary integer thresholds on the two exterior comparisons and any unit interval for the relative mark, averaging $U_x$. [The numerical test](checks/shift-lp.py) found no positive margin for the hypothetical $a_*=1-2\theta-.04$ at $\theta=.05,.10,.20,.30,.45$ for the half steps in $[-2,3]$, even exempting cases $L\le-2,R\le-1$ and relative bin $-1$ or zero. At $\theta=.05,.25,.4$ the weak sign test maximizing just the coefficient on half steps in $[-4,4]$ also returned zero to numerical precision. No impossibility theorem follows. The tests lose information about the joint distribution of the thresholds.

### 2026-12-13 00:16 UTC · Combining positive spatial lifts against arbitrary threshold tests

For the two-point law on $-1,0$, consider in 121 the numerical threshold tests $U>-1$, $V>j$, $-1<V-U-B<0$ where $j=0,1,\ldots$ and $q-p=1$. In this region $K=0$ and only the two top samples can contribute to $T_B$. With $t=B-\alpha$ and $\delta=\alpha-\gamma$, the region has $0<t,\delta<1$ and $t+\delta<B-j$. Its area is $[b(B-j)-2b(B-j-1)+b(B-j-2)]/2$ for $b(z)=(z^+)^2$. The sum of these areas with weights $j+1$ is $B^2/2$. Thus a finite linear combination of nonnegative lifts with a nonnegative signed density integral on every one of these threshold tests would give $\sum_B c_B B^2\le0$. This prevents a positive zero-label coefficient by the proposed pointwise test. The test was stronger than the original statement, which averages random exterior data.

[Attempt record](results/121-lift/proof.md)

### 2026-12-13 00:12 UTC · A fixed sign for the unmodified time and space loop

The commutation rectangle in (FD3) can have either orientation if a weight is below $-s$. At depth zero take flat input and $l=i+2$, with $W_{i+1}<-s<W_l$. Then $B_0=-P_iN_l>0$. The finite checks also include positive unmodified loops. In 132 I clipped the negative initial moves for the sign and bounded the cost separately in (FD7).

[Attempt record](results/132-finite-depth/proof.md)

### 2026-12-13 00:08 UTC · Summing disjoint ranges of gaps over different ages

In (LM7) the disjointness is across stations at the same cut. Take a zero input and all ordinary weights zero, with singleton terminals $0,1$ and spatial marks $1<a<v<2$ at $0,1$. For every age, only station zero of the two can reach terminal zero and the higher mark wins at terminal one. The same gap $a-v$ is available each time. On a finite cone this environment is possible for a two-point law $0,2$ with positive mass at zero, and the mark kernel is positive. Thus (LM8) cannot be summed over arbitrarily many ages by the same deterministic argument. This leaves the old-age expectation open.

[Attempt record](results/131-large-marks/proof.md)

### 2026-12-12 23:55 UTC · Charging both low time triangles to the spatial rectangle at the same site

For cell $L$ of 130 with $U_x=-1$ and shift zero, one can raise both marks by one. Each earlier competitor in the spatial experiment gains at most one relative to the time experiment, since $y_{l+1}\ge A_{l+1}-1$. This change is unavailable at $U_x=0$. There $X\in(A-1,A)$ already, and a winning comparison with value $A-1$ on the earlier side may need to survive a new exterior value $A$. The new mark cannot reach it. A move to the next layer does not force adjacent descendants, since the two paths can use children $x$ and $x+2$.

[Attempt record](results/130-three-shifts/proof.md)

### 2026-12-12 23:48 UTC · Applying the three-shift sufficient condition to every two-point law

With weights $0,1$, (T21) of 130 requires $\max f_{0,1}<2\theta$. A path in the ten-step block to $(5,5)$ can collect any one of 35 sites. Concatenation gives $f_{0,1}(1/2)\ge(35\theta-595\theta^2)/10>2\theta$ for $0<\theta\le1/50$. Hence the margin produced by the cell test in (T26)–(T28) does not give the full class. This does not contradict the Brownian claim.

[Attempt record](results/130-three-shifts/proof.md)

### 2026-12-12 23:36 UTC · The single-slab peak argument with the full interval

[127, (P17)](results/127-accumulation/proof.md) allows an error proportional to $\epsilon\sqrt R$. To make that probability small requires tolerance of order $1/\sqrt R$ or smaller. In [98, (H1)–(H3)](results/98-gains/proof.md) enlarging the input window already costs order $S/\sqrt R$ for a large $S$. Thus the expected drop need not exceed the cost. In 127 I used losses on several slabs and enlarged the window once at the long time.

### 2026-12-12 23:31 UTC · Nonlinear test at equal probabilities

In [126, (T18)](results/126-time/proof.md) at $\theta=1/2$ the two triangles have equal area and equal absolute density. The old marked wins persist. If only one tested endpoint was marked the argument of $g'$ can nevertheless change. This prevents the comparison for general nonlinear tests. The affine variance bound survives.

### 2026-12-12 23:31 UTC · Reversing the probability imbalance

For $\theta<1/2$ the adverse triangle in (T18) has density $(1-\theta)^2$ exceeding the favorable $\theta(1-\theta)$. Preservation of the indicators alone fails to prove even the affine sign cell by cell.

### 2026-12-12 23:31 UTC · Localizing the time sign

In [124, (P15)](results/124-increase/proof.md), with $s\in J$ and $t>J$, expansion of $J$ to the right can take in $t$. The last row can go from positive to zero since both competitors are now in the same marked class. This precludes transferring the individual truncated coefficients by the win-preserving comparison of 126. The full interval avoids this issue at a cost in the span.

## Earlier attempts

### Restoring a competitor by a random overshoot

One random increase need not restore both boundaries of the two marked classes. The excess can extend the right class. In 124 I separated the coefficients according to which boundary matters. [Attempt of 2026-12-12 23:13 UTC](log.md#L1252)

### Imposing (P7) on all clipped laws

A strictly positive translation of a weight near the clipped top exits its support. The translated measure has no bounded density relative to the clipped law. In 125 I established the needed inequalities before restricting the finite boxes. [Attempt of 2026-12-12 23:07 UTC](log.md#L1248)

### Substituting a seed chosen after the experiment

The supremum of conditional tests over the seed is uncontrolled by their average. In (A11) the interval is deterministic given the other data and the counted slab is still fresh. [Attempt of 2026-12-12 23:07 UTC](log.md#L1248)

### Simple removal of the lift in a peak test

Lowering the earlier competitors preserves two prescribed marked wins. It can also extend the left interval, erasing a coefficient of the test in 97. The bounded-cost restoration in 122 needs an extra hypothesis. [Attempt of 2026-12-12 23:01 UTC](log.md#L1244)

### Using the translated survival bound at the top

At a finite upper endpoint $b$, $S(b)=0$ and $S(b-B)>0$ for each $B>0$. The cancellation in (L7) leaves terms in this region, including ties at a top atom. [Attempt of 2026-12-12 23:01 UTC](log.md#L1244)

### Obtaining a power by reweighting the fresh cone only by age

At age $s$ the cone of one terminal has $s+1$ sites. Cauchy–Schwarz bounds the squared signal divided by the cost by $\sum_{s<k}1/(s+1)$. The logarithm in 120 falls short of a linear variance bound. [Attempt of 2026-12-12 22:46 UTC](log.md#L1238)

### Fresh delays in a monotone clock coupling

A delay independent in law after the previous departure has occurred also has the same law on the complementary event by stationarity. Monotonicity then forces $S(u+v)\le S(u)S(v)$, false for Pareto tails. [Attempt of 2026-12-12 22:36 UTC](log.md#L1234)

### Taking the cutoff limit of the Brownian theorem

The convergence rate in 114 depends on the support. The array $\mathbf1_{k\le e^M}$ illustrates the failure of interchanging the length and cutoff limits. The box argument used in 119 has additional moment hypotheses. [Attempt of 2026-12-12 22:36 UTC](log.md#L1232)

### Requiring the gamma-type moment bounds at every order

Already at one edge (H1) or (P6) forces exponential tails. Recovery transfers the obstruction to the weight, so this assumption excludes polynomial tails even when a moment above five exists. [Attempt of 2026-12-12 22:36 UTC](log.md#L1232)

### Obtaining both increment tails from calls alone

In (Q4) the conversion of an expected excess into a probability costs $k/V(k)$. The needed upper bound on $V(k)/k$ is missing for general unbounded laws. [Attempt of 2026-12-12 22:36 UTC](log.md#L1230)

### Passing the rectangle identity at fixed ages only

Nonnegative terms give only a lower bound after taking limits. Mass could escape to infinite age. The long- and short-interval estimates of 117 were needed to get (U10). [Attempt of 2026-12-12 22:20 UTC](log.md#L1226)

### Interpolating a profile by the maximum of two translates

The max interpolation commutes with updating the layer. Reparametrizing by the common scalar absorbs $B$, and the centered end correction has mean zero. This loses the desired quadratic lower term. [Attempt of 2026-12-12 22:15 UTC](log.md#L1222)

### Repairing the two lifted marks by the same change

Lowering both marks can admit an exterior competitor. Raising the common parent can also raise the competitor at $x+2$, which uses the same parent. Before cancellation even the relative interval may exclude all interior marks, as in the two-point example in the log. [Attempt of 2026-12-12 22:15 UTC](log.md#L1220)

### Reading uniformity in the cutoff from the box volume

The volume $O(A^5)$ in 116 is obtained at fixed curvature and diffusivity constants. Their dependence on the support is uncontrolled, so a moment above five alone does not justify uniform comparison through this estimate. [Attempt of 2026-12-12 22:09 UTC](log.md#L1212)

### Bounding the edge tail by a union over all observed weights

In 115 the naive union with the long-run bound loses more than one moment. For $r$ near five this misses the required exponent above four. The joint resampling estimate (T10) saves the additional power. [Attempt of 2026-12-12 22:02 UTC](log.md#L1206)

### Shifting the row sign for long upper tails

For Pareto tails $S(u+v)/S(u)\to1$ at fixed $v$ for any fixed shift. If $S(v)<1$ the kernel $S(u)S(v)-S(u+v)$ becomes negative. The bounded-law comparison in 93 therefore has no such extension. [Attempt of 2026-12-12 21:56 UTC](log.md#L1202)

### Inserting the two marks at an ordinary split

Deleting the parent layer removes a possibly larger weight from the duplicated parent than from its competitors. The marked weights can lack any remaining room to recover the deficit. [Attempt of 2026-12-12 21:56 UTC](log.md#L1200)

### Replacing the scale by an observed fluctuation norm

There is no lower growth bound on that norm at zero label in this argument. The outgoing power estimate uses a quadratic support inequality still unavailable there. [Attempt of 2026-12-12 21:56 UTC](log.md#L1198)

### Direct ordering of a move to the next profile

In the two varying child maxima, the triangular area from ordering the changes left first has the wrong sign for the desired lower estimate. Keeping the endpoint corrections in 126 led to a different signed formula. [Attempt of 2026-12-12 21:47 UTC](log.md#L1194)

### Applying the uniform local contraction to atomic weights

At ordinary sites even a tiny continuous contraction can change the law to a singular one. The two Lebesgue integrations at the marks in (AR1) give no freedom to move those ordinary weights. [Attempt of 2026-12-12 21:47 UTC](log.md#L1192)

### Letting the nonzero label tend to zero in 114

The constants in 95, 97, 104 and 111 are only uniform on compacts avoiding zero. Also $D(d)\ge d^2$ degenerates. This limiting step proves neither positive diffusivity nor exclusion of a horizontal segment. [Attempt of 2026-12-12 21:40 UTC](log.md#L1188)

### Using the square martingale directly for unbinned comparison

The fine exceptional probability is multiplied by the density cutoff, whose exponent need not be smaller. In 113 I used the first absolute moment and a power close to one. [Attempt of 2026-12-12 21:35 UTC](log.md#L1184)

### Multiplying upper tests evaluated at the realized filling

Resampling can destroy the tests in a previously exposed box. In 110–111 I used only tests visible from the retained data and the latest required interval. [Attempt of 2026-12-12 21:30 UTC](log.md#L1180)

### Selecting a single earlier optimizer with ties

One optimizer can suffice to specify an ordinary path. For displaced success another earlier maximizer could miss the required mark. In 109 all earlier winners on the two sides are retained. [Attempt of 2026-12-12 21:23 UTC](log.md#L1176)

### Charging a small slack at every cut

The same nearly tied alternative may survive unchanged across many cuts. Only a strict change supplies a distinct competing path avoiding the original one on the required strip, as used in 108. [Attempt of 2026-12-12 21:18 UTC](log.md#L1172)

### Dividing upper and lower interval powers

The exponents in 105 differ, so division need not give the uniform conditional half-slab bound of 92. The constrained middle-third argument of 106 uses a fresh comparison. [Attempt of 2026-12-12 21:12 UTC](log.md#L1168)

### Bounding the wider probability by one in (L16)

This loses the desired nearly linear lower exponent. In 105 the estimate is first iterated over successively wider radii at the same short scale. [Attempt of 2026-12-12 21:03 UTC](log.md#L1164)

### Using the whole fresh slab estimate with its exterior already fixed

The conditioned exterior can include counted weights of the slab. In (E7) I conditioned instead on the chosen interior, resampled the outside and retained the later offsets. [Attempt of 2026-12-12 20:49 UTC](log.md#L1160)

### Bounding each initial line integral by absolute variation

This discards the cancellation with the output edge in (A3). In 102 the average over seeds and the monotonicity of the difference of maxima give a summation by parts. [Attempt of 2026-12-12 20:41 UTC](log.md#L1154)

### Discarding exceptional coalescence levels one at a time

A typical long-slab failure estimate need not pay for the ratio of time scales or for all possible centers. In 103 I tested several departures in one annulus. [Attempt of 2026-12-12 20:41 UTC](log.md#L1154)

### Selecting a time cut using earlier weights

The independence used in (C2) holds for a fixed cut with independent later data. A union over all possible selected cuts can overwhelm the bound. [Attempt of 2026-12-12 20:25 UTC](log.md#L1150)

### Keeping terminal bins for lattice laws

The ordinary difference for integer weights is integer valued. On displaced success the difference contains the continuous integration variables $u-v$. The support comparison in the bin argument of 92 cannot be transferred literally. [Attempt of 2026-12-12 20:13 UTC](log.md#L1142)

### Reconnecting the two original sites of a short interval

The full-scale diameter bound does not control their displacement in units of the shorter scale. In 99 I used a replacement at the same speed and adjusted a longer link. [Attempt of 2026-12-12 20:13 UTC](log.md#L1140)

### Reading the localized soft-maximum sign at one station

A term at one $j$ may have either sign. The proof in 97 sums over the two consecutive marked intervals before using positivity. [Attempt of 2026-12-12 20:04 UTC](log.md#L1136)

### Deducing positive scores from a loss and a count of disjoint paths

An optimizer can choose its starting position outside the prescribed loss event. Paths passing through many different sites at one cut can meet on both sides, so a disjoint-path count does not bound those sites. [Attempt of 2026-12-12 19:55 UTC](log.md#L1128)

### Centering at a randomly selected launch site

Centering at every fixed site does not imply centering after selection. In 95 I controlled the conditional means on a full interval in (D13). [Attempt of 2026-12-12 19:47 UTC](log.md#L1124)

### Tilting just past a high-mass interval

The resulting use of (BL2) needs a bound on contact variation on a still wider interval, precisely what is missing before doubling. The two searches in 95 avoid this. [Attempt of 2026-12-12 19:47 UTC](log.md#L1124)

### Universal support of scaled affine maxima

For fair bits the centered maximum over all half-sized subsets, divided by $\sqrt n$, tends to $\min(N(0,1/4),0)$. Its upper endpoint is an atom despite the vanishing size of every input coefficient. [Attempt of 2026-12-12 19:41 UTC](log.md#L1120)

### Integrating against a weight density in the signed area proof

An arbitrary bounded law can have atoms or singular continuous parts. In 94 averaging the two orders of two independent copies supplies Lebesgue area without assuming a density. [Attempt of 2026-12-12 19:34 UTC](log.md#L1116)

### Restarting the directed site test at a minus vertex

The next successor would cost a factor two after a crossing. The condition $\phi<1$ does not absorb that factor. In 93 I restarted at a plus vertex in the split graph. [Attempt of 2026-12-12 19:30 UTC](log.md#L1112)

### Log concavity of the score distribution for bounded laws

For a single Bernoulli score with upper probability $r$ the cdf at $1/2$ is $1-r<\sqrt{1-r}$ on the unit interval. This violates the log concavity used for the uniform law in 92. [Attempt of 2026-12-12 19:30 UTC](log.md#L1112)

### Uniform loss for every threshold at fixed height

The vertical path bounds the free score below by $-q(p)H$. At that fixed height the loss event of §10 in 92 is impossible for larger thresholds. The proof takes height large after choosing the threshold. [Attempt of 2026-12-12 19:02 UTC](log.md#L1092)

### Half-interval estimate at every duration

One revealed layer can determine the entire score. For an interval of length $e$ the restricted event in (15.3) of 92 can then have probability of order $e$ against a purported bound of order $e^{3/2}$. The paper states the large-duration restriction. [Attempt of 2026-12-12 18:36 UTC](log.md#L1078)

### Restricting the hidden law when testing overlap

Success of the controlled routes conditional on a further restriction need not compare the full density ratios. In 92 the hidden integrals use every filling before applying the separate retention estimate. [Attempt of 2026-12-12 18:29 UTC](log.md#L1074)

### Treating thinned record ratios as uniformly bounded

Positive density still allows long gaps and large width ratios. In §§24–25 of 92 I truncated the radii and charged exceptional levels by the sum of the logarithms of the ratios. [Attempt of 2026-12-12 18:21 UTC](log.md#L1070)

### Iterating the Bessel gain at a record to all heights

The probability of the high-score event depends on the record exponent. Choosing a smaller exponent after using this probability gives no uniform iteration. [Attempt of 2026-12-12 17:48 UTC](log.md#L1046)

### Disjoint translated tubes at an arbitrary nonrecord height

The normalized cost includes a mean shortfall. A quantile bound alone allows a constant negative limit, so the required nonconstant limit of a block maximum has no justification. [Attempt of 2026-12-12 17:48 UTC](log.md#L1046)

### Selecting rapid growth only at the current label

Covering the slow intervals gives information on one envelope. (E18) also requires lower bounds on small interval masses at neighboring slope labels to change the comparison direction. [Attempt of 2026-12-12 17:48 UTC](log.md#L1044)

### Additivity against a long output interval for branch uniqueness

The bound in (12.3) depends on the larger side. An arbitrarily short input interval gives no small failure probability when the output side is long. [Attempt of 2026-12-12 17:34 UTC](log.md#L1034)

### Forcing only a bounded output set for branch uniqueness

Making the output set wide enough to catch an extra branch changes the probability of the forcing event itself. The two choices of constants could not be made in that order. [Attempt of 2026-12-12 17:34 UTC](log.md#L1034)

### Picking simultaneous forward and backward height records

The count of such records does not control relative growth from each record or width at times between them. It misses the guards in (E15) and the small factor in (E4) of 65. [Attempt of 2026-12-12 17:24 UTC](log.md#L1028)

### Absorbing an illegal boost later on the chosen path

Moving gain to a later slack vertex lowers a segment of the path. A third competitor can join this segment with arbitrarily little prior deficit and win. Changing the common parent also helps paths avoiding both marks. [Attempt of 2026-12-12 17:24 UTC](log.md#L1026)

### Choosing records from height alone

Height records imply width records but do not supply (E8) at all larger times. A long gap no longer pays the small fraction required in (G5) of 66. [Attempt of 2026-12-12 17:05 UTC](log.md#L1010)

### Deducing the covariance exponent from positive interval representations

The scalar Gaussian variogram in 89 satisfies both abstract formulas and has a Brownian limit while violating the desired covariance power. The two terms in (SP3) can both be of order $1/k$. [Attempt of 2026-12-12 17:05 UTC](log.md#L1008)

### Improving the strip exponent alone to prove (B4)

Even the linear variation estimate in 88 leaves the unspecified power saving in the stationary input coupling. That loss still prevents the requested sign estimate. [Attempt of 2026-12-12 16:46 UTC](log.md#L1004)

### Applying (TS9) directly to the two exterior regions

The term $M^3/L$ prevents the needed rate in (EX4). The two-cut partition argument of 88 instead controls upward density variation. [Attempt of 2026-12-12 16:40 UTC](log.md#L1000)

### Strong independence at comparable gap with linked exterior data

A difference between the two outside endpoints retains a normalized correlation with the middle sum bounded away from zero, by the strict variance first differences in 87. [Attempt of 2026-12-12 16:40 UTC](log.md#L998)

### Peeling the outermost observed block

The missing comparison is conditional dependence of opposite blocks given the middle observations. Differences of independent bits can transmit their parity once the intervening differences are observed. [Attempt of 2026-12-12 16:31 UTC](log.md#L992)

### Averaging the lift with an exponential weight

A right cutoff at least one leaves triangle mass and no repeated mass. In the reverse regime the repeated term can have just one small kernel factor against two small integrations in the triangle. The proposed uniform bound by the variance increment does not follow. [Attempt of 2026-12-12 16:31 UTC](log.md#L990)

### Selecting all required records from the logarithmic cost envelope

Alternating slopes zero and one in log cost on dyadic stretches of length comparable to $\log j$ can stay in both envelopes. Few times then have both required backward power bounds with fixed constants. [Attempt of 2026-12-12 16:17 UTC](log.md#L986)

### Contracting on a ball of fixed radius

The cost of a long active cluster is additive per possible source. The age and location sum is uncontrolled before a uniform insertion mass bound, and a common boost cannot repair the relative separation constraint. [Attempt of 2026-12-12 16:17 UTC](log.md#L984)

### Translating a two-layer state on the oblique cut

The retained coordinate can move together with its child. Replacing the joint motion by consecutive edges gives an area with the opposite sign to the repeated-endpoint term of 63. [Attempt of 2026-12-12 16:17 UTC](log.md#L982)

### Identifying the half-plane sign from periodic covariance

Subtracting the quadratic conservation term in a finite ring does not remove transient and other finite-cylinder effects. The observations in static-cov are numerical evidence only. [Attempt of 2026-12-12 16:17 UTC](log.md#L980)

### Deriving (B4) from second-moment decay of the current

A transverse Brownian field plus an independent fractional Brownian field of Hurst index $1/4$ satisfies the tested current estimates. Its equal-length covariance is a negative constant times $\sqrt m$. This tests the inference only and is not an LPP counterexample. [Attempt of 2026-12-12 16:05 UTC](log.md#L964)

### Bounding the corner correction by the mixed decay

The mixed transverse term can still decay as slowly as $|j|^{-3/2-\eta}$. At comparable lengths this allows an error of order $m^{1/2-\eta}$ in (CV10) with unspecified sign. [Attempt of 2026-12-12 15:59 UTC](log.md#L960)

### Splitting the predictors along a common geodesic

The existing tube bounds permit each predictor in (DC25) to be of full fluctuation size. The direct use of (R20) with (Z6) saves too small a power. [Attempt of 2026-12-12 15:51 UTC](log.md#L948)

### Coupling one interval against two infinite rays by iteration

Independence from each ray separately can miss a joint parity constraint. Conditional coupling against both exteriors cannot be deduced by the two marginal estimates in (PR1). [Attempt of 2026-12-12 15:45 UTC](log.md#L944)

### Replacing the finite block in (PR1) by a ray

The entropy error $(n+g)\log^P(r)/r$ becomes large for block length beyond every available gap power. Pairwise bounds on dyadic intervals also leave dependence created by adjacent observations. [Attempt of 2026-12-12 15:40 UTC](log.md#L940)

### Using the moving score bound to smooth exact outputs

The moving upper constraint gives a bound on the supremum of a density without controlling its translated variation. The fixed-bin and disjoint-path argument in 83 supplied the missing control. [Attempt of 2026-12-12 15:33 UTC](log.md#L932)

### Inferring prediction of exact increments from a strong path coupling

Uniform height closeness permits changes in every exact observed increment. The comparison in 82 therefore did not justify the required conditional expectations. [Attempt of 2026-12-12 15:26 UTC](log.md#L928)

### Using a linear projection to bound (J1)

Arbitrary observations can exploit nonlinear tests. Linear projection in 75 does not control them, while the synchronous coupling gives a small error only on much shorter output intervals. [Attempt of 2026-12-12 15:20 UTC](log.md#L922)

### Summing over every possible active cluster

A union bound destroys the uniform comparison in 80. The cluster must be recovered from the changed configuration. [Attempt of 2026-12-12 15:01 UTC](log.md#L910)

### Deducing the needed sign from the odd part of the covariance

The stationarity equation (AD2) controls the odd part only. Contributions with the same sign remain, and the nonnegative row kernel does not sign its difference in (R20). [Attempt of 2026-12-12 14:55 UTC](log.md#L904)

### Comparing terminal fields directly at five slopes

The pinned field can vary by order $\sqrt T$ in this comparison, too large for the range down to order $T^{1/3}$. The replacement of 79 uses the intermediate cost and fluctuations from a deterministic pin. [Attempt of 2026-12-12 14:40 UTC](log.md#L896)

### Using Suna point-to-point covariances as stationary data

The endpoint profiles have both endpoints counted, a near-diagonal direction and a deterministic curvature contribution. They do not directly test the all-length stationary Busemann sign at the chosen direction. [Attempt of 2026-12-12 14:15 UTC](log.md#L886)

### Conditioning on the observed cell before using fresh weights

Cell selection uses information from those same weights. Their product law is available before the success indicator, not conditional on the cell having been selected. [Attempt of 2026-12-12 13:56 UTC](log.md#L874)

### Bounding the centered first norm by twice a mean deficit

In the initial draft of 78 §6.5 the dominating score could have nonzero positive part. The corrected bound includes that part and is $2(e_k+d_k)=2A_k$. [Attempt of 2026-12-12 13:25 UTC](log.md#L866)

### Using only the row mass bound for (B4)

The covariance requires the signed term in (R20). Bounding each of the positive masses individually leaves their difference uncontrolled. [Attempt of 2026-12-12 13:10 UTC](log.md#L858)

### Replacing the graph maximum by a constant in the row area

The claimed substitution for $\max(h,x)$ fails when $h<c$ and $x<c$. The graph must keep its actual height. [Attempt of 2026-12-12 13:05 UTC](log.md#L854)

### Counting records from the global width envelopes alone

The two extremal powers do not ensure enough records in a band ending before twice its first index. Enlarging the band can invalidate the grid approximation of (H2). [Attempt of 2026-12-12 12:56 UTC](log.md#L850)

### Repeating the same record selection through zero

The exponent deteriorates after successive selections in (E11). This loses the uniform supply of records needed for comparison across zero mean difference. [Attempt of 2026-12-12 12:43 UTC](log.md#L846)

### Comparing an ordinary split pointwise to a displaced split

The construction can push both marked weights outside their unboosted support. The kernel in 63 then cannot dominate the modified law. [Attempt of 2026-12-12 12:43 UTC](log.md#L844)

### Ignoring the partial translation in the characteristic function test

Replacing the intermediate profile by its initial one drops the deterministic correction $d^2$. The Taylor calculation in 74 retains it. [Attempt of 2026-12-12 12:35 UTC](log.md#L840)

### Using the variance projection rate for the stronger sign condition

Even before accounting for the mass rate, the error in 74 is $O(n^{5/6}\log^P n)$. That rate does not imply (B4). [Attempt of 2026-12-12 12:35 UTC](log.md#L840)

### Clipping the full likelihood ratio and treating it as a martingale

Clipping destroys the conditional expectation identity. Singular outcomes can be lost. The retained measure in 73 uses a stopping test in the fine band. [Attempt of 2026-12-12 12:30 UTC](log.md#L836)

### Treating the insertion as a change of only two weights

The altered predecessor rule extends outside the box. Paths leaving the observed area can still see that rule, so 72 uses each full-array option for entry and exit comparisons. [Attempt of 2026-12-12 12:25 UTC](log.md#L832)

### Conditioning directly on real differences at selected histories

Point conditioning gives no common choice of null sets after many changes of the hidden data. The uniform proof used short equal bins. [Attempt of 2026-12-12 12:17 UTC](log.md#L828)

### Fixing both endpoints in every short nonrecord annulus

The available path bound did not give a lower estimate at the prescribed displacement on such annuli. In (H15) one endpoint can move and a larger reserved piece absorbs the drift. [Attempt of 2026-12-12 12:17 UTC](log.md#L828)

### Putting the entire target discrepancy on the final short link

The required central density range grows as the number of links increases. This makes the choice of penalties circular. The construction in 70 divides the discrepancy among earlier links. [Attempt of 2026-12-12 12:08 UTC](log.md#L824)

### Using the square-root first moment at one prescribed width

The logarithmic loss at the record can exceed the cost of the comparison of two inputs. The successful test uses an earlier spatial record. [Attempt of 2026-12-12 11:55 UTC](log.md#L816)

### Freely summing over starting layers

A union over all layers loses a factor of the duration. The latest qualifying start in (K3) leaves an independent prefix because its first weight was omitted. [Attempt of 2026-12-12 11:52 UTC](log.md#L812)

### Transferring full-score densities to a restricted tube

Exterior weights can change all the optimizers. A small exceptional probability alone also loses the Lebesgue factor for arbitrary test sets. In (K16) one layer supplies that factor on failure. [Attempt of 2026-12-12 11:52 UTC](log.md#L812)

### Assuming all intermediate displacements are controlled

The proposed centered path test assumed the conclusion that 66 needed to prove. Instead an earlier record and tilted paths propagate an excessive slope into the last band. [Attempt of 2026-12-12 11:42 UTC](log.md#L808)

### Reading uniform power comparisons from a logarithmic envelope

At short relative scales the logarithmic loss still depends on the base height. The nearby-label secant comparison of 60 also required an unavailable uniform doubling estimate. [Attempt of 2026-12-12 11:37 UTC](log.md#L804)

### Pointwise comparison using a descending constant sweep

Nearly equal old parents can block the right child. The displaced input then fails to represent the ordinary peak. The positive spatial lift in 64 took a different route. [Attempt of 2026-12-12 11:27 UTC](log.md#L800)

### Replacing opportunity times by discrete service completions

The staircase crossing can bias a whole vertex completion by its incidence and move the height at the edge. The required Palm step law no longer follows. [Attempt of 2026-12-12 11:20 UTC](log.md#L796)

### Applying a deterministic estimate at a chosen upstream ancestor

The random ancestor is selected through the same field. Conditioning on one integer at the end would lose the obtained power. In 62 the conditioning precedes the fixed-lag comparison. [Attempt of 2026-12-12 11:05 UTC](log.md#L792)

### Comparing minimality outside the shared region

A bounding path in an auxiliary extension sees different weights outside the common box. Its raw optimality cannot compare a path that left that box. [Attempt of 2026-12-12 10:58 UTC](log.md#L784)

### Iterating the old growing lag to obtain a power

The number of separated good observations would yield only $\exp(-c\log n/\log\log n)$, and conditioning on a selected history can cost a factor $\sqrt{w_i}$. The later proof fixes the lag. [Attempt of 2026-12-12 10:53 UTC](log.md#L780)

### Extracting an immediate covariance power from 60

The current relation used only qualitative mean ergodic convergence, and (18.16) provided a logarithmic estimate. A fixed-lag comparison was needed for a rate. [Attempt of 2026-12-12 10:45 UTC](log.md#L776)

### Identifying the stationary process by assuming strict concavity first

Using that identification to prove the needed scale estimates would be circular. In 60 only the horizontal recovering field enters before strict concavity. [Attempt of 2026-12-12 10:08 UTC](log.md#L740)

### Presuming differentiability in the estimates for supporting labels

Those estimates themselves are used to prove differentiability. The dependency order in 60 derives them from horizontal moments and recovery. [Attempt of 2026-12-12 09:59 UTC](log.md#L736)

### Revealing the actual descendant before the hidden draw

The descendant and adjusted integer are determined by the hidden filling. They cannot be prescribed at the earlier observation. The overlap proof exposes a full prefix only within the integral. [Attempt of 2026-12-12 09:55 UTC](log.md#L732)

### Inserting an extra age cutoff inside an admitted cell

The resulting success test may no longer be partitioned by the next observations. Also a bound after fixing all visible clocks would lack the required uniformity. [Attempt of 2026-12-12 09:44 UTC](log.md#L728)

### Ignoring two-step rounding in inversion of the label

The correction can reach $3/2$ of a label. One unit of allowance in that inversion is insufficient. [Attempt of 2026-12-12 09:12 UTC](log.md#L716)

### Using an axis lower bound for an absolute centered moment

The bound is one-sided and supplies no matching fluctuation estimate for the opposite sign. [Attempt of 2026-12-12 08:55 UTC](log.md#L712)

### Shrinking a connecting interval while keeping a fixed displacement bound

The same allowed deviation becomes large in the shorter units. The fixed-radius estimate does not apply, and the sum of the required per-piece losses can exceed the total gain. [Attempt of 2026-12-12 08:02 UTC](log.md#L708)

### Applying a fresh-clock estimate inside a chosen tube

The locations were selected using interior clocks. The resulting conditional law is not the product law used in the estimate. [Attempt of 2026-12-12 07:49 UTC](log.md#L704)

### Union over all pairs of times inside a box

At fixed normalized tolerance the number of pairs grows with the scale. A simultaneous path estimate is needed before selecting those times. [Attempt of 2026-12-12 07:42 UTC](log.md#L696)

### Assuming consecutive lattice labels carry the same mass

A priority change of one need not preserve the atom in (AR9). The adjustment in 50 records the integer at both ends of the comparison. [Attempt of 2026-12-12 07:37 UTC](log.md#L692)

### Forcing two restricted negative-cost arms without controlling the rest

An unrestricted competitor can avoid both tubes or leave a prescribed region early. A lower bound on success requires control of all competitors. [Attempt of 2026-12-12 07:25 UTC](log.md#L688)

### Resampling both tube exteriors with a fixed error

A single fixed failure probability cannot be compared to the probability of one lattice mass. In 49 I used the first successful replacement on a decreasing list of intervals. [Attempt of 2026-12-12 07:22 UTC](log.md#L684)

### Dropping the upper cdf factor in the log secant

The remaining lower cdf bound can lose a power of the target level. In (UN5) both factors are needed. [Attempt of 2026-12-12 07:22 UTC](log.md#L684)

### Using a marginal lattice mass after conditioning on interior regularity

The constraints on the interior may select the level itself. Moving a phase at a rare event can change its probability, and the marginal estimate alone does not bound the ratio. [Attempt of 2026-12-12 07:16 UTC](log.md#L680)

### Inferring arbitrarily high reward from positive variance at one pair

A nonconstant score can have a finite upper endpoint in fluctuation units. A favorable displacement also accumulates transverse drift under repetition. In 46 the two chosen displacements compensate the drift. [Attempt of 2026-12-12 07:13 UTC](log.md#L676)

### Bounding the cost of a deleted column by its first moment

Averaging that bound at the required levels yields a harmonic sum. In 47 long runs are instead charged to deviations of larger enclosing segments. [Attempt of 2026-12-12 07:11 UTC](log.md#L672)

### Multiplying scaled near-tie probabilities on consecutive annuli

One alternative can follow the other arm for many scales. A lower bound of one lattice unit does not give a fixed fraction of the fluctuation size. [Attempt of 2026-12-12 07:11 UTC](log.md#L670)

### Ruling out a merger at a selected point by one separation in a fixed region

The separation for two deterministic paths in 45 leaves a choice of nearby times and spatial locations after observing the paths. The merger argument needs comparisons around the selected source. [Attempt of 2026-12-12 07:02 UTC](log.md#L666)

### Extending finite-word uniqueness directly to small excess paths

A minimizing vector path cannot split and rejoin. Two paths allowed small excess need not inherit this constraint in a limit. In 44–45 I used separated choices and simultaneous short-interval control instead. [Attempt of 2026-12-12 06:59 UTC](log.md#L662)

### Counting common positions on every cut in a disjoint-path estimate

A time mesh costs its inverse step and the choices across several cuts can grow exponentially. The paired comparison in 43 avoids summing over these positions. [Attempt of 2026-12-12 06:52 UTC](log.md#L658)

### Treating paired paths as independent-copy minimizers

The comparison controls their total costs. Even when both are finite, neither need be minimal. A no-common-minimizer result does not cover the case of excess in both copies. [Attempt of 2026-12-12 06:52 UTC](log.md#L658)

### Union over every pair of potentially hit tiles

The plan loses an inverse mesh factor in the plane. Conditioning on a single word also neglects selection through that word. In 42 I used the longest increasing chain of marked pairs. [Attempt of 2026-12-12 06:38 UTC](log.md#L654)

### Removing explicit priority to deduce decorrelation

The intermediate state in 41 is sampled using survival and the old priority. Its multiplier can retain a macroscopic bias, and (PR7) grows quadratically with the width ratio. [Attempt of 2026-12-12 06:35 UTC](log.md#L650)

### Independently initializing every exterior box

The number of boxes covering two rays grows faster than the per-box error in (RA7) decays. In 40 I changed only the central tube, keeping the same exterior. [Attempt of 2026-12-12 06:27 UTC](log.md#L646)

### Applying the upper exponential estimate to negative suffix weights

The dual suffix increments have no required order in that direction. In (WO11) I changed the tilt and took leftward increments. [Attempt of 2026-12-12 06:16 UTC](log.md#L642)

### Using ordinary separated-block mixing under long survival

A split selected by much longer survival can carry a large conditional bias. An unconditional error for the two blocks does not bound the conditional law of its mark. [Attempt of 2026-12-12 06:16 UTC](log.md#L642)

### Looking for a triple crossing by testing every terminal

A bound at one fixed terminal loses a factor equal to the entire width when summed. The crossing location in (CE9) is selected before revealing the middle lower strip. [Attempt of 2026-12-12 05:59 UTC](log.md#L638)

### Reading the ordered merger sign off the last ordinary step

The ordered process uses blocked attempts absent from the ordinary path. An estimate on the difference of ages does not recover their signs. [Attempt of 2026-12-12 05:45 UTC](log.md#L634)

### Inserting selected near ancestors into a deterministic small-interval bound

The locations depend on the earlier state and order. The $O(n/d)$ possible windows cancel the $O(d/n)$ gain in (OR5). [Attempt of 2026-12-12 05:37 UTC](log.md#L630)

### Keeping only the length recursion of a split

The sum of the two child test values is symmetric under exchanging them. It loses their order, which is essential for the priority calculation. [Attempt of 2026-12-12 05:30 UTC](log.md#L626)

### Identifying an altered service array with unchanged vertex weights

Opportunities in that model are fixed in physical time. Changing a service can select different opportunities later, so the inferred vertex array is not the original one. [Attempt of 2026-12-12 05:16 UTC](log.md#L622)

### Using an inverse slope map before proving strict concavity

There may be several maximizing velocities. Assuming a function at this stage would insert a missing conclusion. The interval argument retains the whole contact set. [Attempt of 2026-12-12 05:10 UTC](log.md#L618)

### Using a bounded-overshoot path split on unbounded weights

The weight crossing a prescribed threshold can have arbitrarily large overshoot. A split at that vertex need not leave an affordable remainder. [Attempt of 2026-12-12 05:04 UTC](log.md#L614)

### Bootstrapping at the original slope alone

Each possible exit calls for a different tilted comparison. Without a quadratic upper gap the reverse implication to a lower scale is unsupported. [Attempt of 2026-12-12 04:56 UTC](log.md#L610)

### Bounding individual backward contributions by a quarter of the mass

The bound alone controls the variance but does not control how the contributions change with length or how they divide between orientations. [Attempt of 2026-12-12 04:49 UTC](log.md#L606)

### Using trapezoid mass for a thin and a very long interval

The mass does not bound the contribution of this asymmetric pair. A bound by the total clock count in the instantaneous current also loses the needed square root. [Attempt of 2026-12-12 04:49 UTC](log.md#L604)

### Extending the one-bit spatial commutator sign to a block

Already at displacement two, a local pattern with two opportunities gives the opposite sign after summing over initial clocks, at arbitrary positive rates. See (SF1). [Attempt of 2026-12-12 04:34 UTC](log.md#L600)

### Reversing the stations at every threshold

Some order comparisons in (MC8) fail after reversal. Discarding the negative physical times loses the lower variance estimate. Their negative count threshold must be used explicitly. [Attempt of 2026-12-12 04:28 UTC](log.md#L596)

### Propagating the order from cumulative counts to their differences

Two ordered cumulative processes can have increments in the opposite order. Individual trapezoids in (I2) can fall after another opportunity. [Attempt of 2026-12-12 04:18 UTC](log.md#L592)

### Transferring the outgoing local limit to a diffusive stationary limit

Local stationarity controls fixed windows only. There is no estimate uniform in the growing diffusive window from that convergence. [Attempt of 2026-12-12 04:18 UTC](log.md#L590)

### Summing absolute values before projecting onto upper rows

This loses the saving from separation. The existing rate also falls short of (B4), and the local sign does not pass through conditioning on the upper rows. [Attempt of 2026-12-12 04:11 UTC](log.md#L586)

### Pushing the fixed tilt strip bound to the characteristic

The comparison needs a strictly larger intermediate vertical mean. At the characteristic the required intermediate tilt is unavailable, and convergence near the axis has no uniform rate here. [Attempt of 2026-12-12 04:11 UTC](log.md#L584)

### Inferring squared score bounds from total variation of posteriors

Small total variation does not bound the squared score. Weak limits of vectors with bounded energy may also lose norm. The infinite observed ray determines its mean, obstructing reuse of a conditional mean across labels. [Attempt of 2026-12-12 04:00 UTC](log.md#L580)

### Using dyadically tilted labels for entrance separation

The widths at the new slopes can be comparable with the proposed contact shift. The comparison gives no uniform gain. The resulting worst-case adjacent sum can still have order $n$. [Attempt of 2026-12-12 03:54 UTC](log.md#L574)

### Selecting a heavy point by repeated fixed subdivisions

Interior buffers cost a power and a heavy point need not retain uniform mass in the required inner intervals. The successful upper estimate uses a local density bound and stops at the first halving. [Attempt of 2026-12-12 03:54 UTC](log.md#L572)

### Forcing strict growth by repeating record events at all labels

Their probability depends on the record exponent. At intermediate nonrecords different translated free maxima may have different deterministic limits after scaling, so the quantile lemma does not force growth. [Attempt of 2026-12-12 03:41 UTC](log.md#L568)

### Inverting a spatial average for characteristic current

The inverse still contains correlations between different times along the characteristic. A spatial limit at one time gives no identification of those terms. [Attempt of 2026-12-12 03:35 UTC](log.md#L560)

### Revealing the middle cells last to fix the sign

The winning prefixes determining the derivative orientation can depend on those same cells. The ordinary passage bound is not uniform over adaptive exits. [Attempt of 2026-12-12 03:35 UTC](log.md#L559)

### Closing the running-minimum recursion on the positive gaps

The recursion also uses negative parts, which cannot be recovered from the positive gaps. Adding a uniform to the penalty sequence can lower an increment below one, so the simplification cannot be iterated. [Attempt of 2026-12-12 03:24 UTC](log.md#L552)

### Interchanging the finite-height and long-block limits in (CSb)

Every fixed height cutoff misses the actual optimizer at heights of the order of the block length. The finite-row convergence does not give the desired growing-cutoff estimate. [Attempt of 2026-12-12 03:24 UTC](log.md#L546)

### Amplifying rare positive scores by concatenation

This gives only a logarithmic comparison at record widths. Large maxima over many starts can be caused by sparse high values with no analogous lower bound at a prescribed start. [Attempt of 2026-12-12 03:15 UTC](log.md#L541)

### Averaging many profiles before the large tilt

Propagation errors in the individual replicas need not be small relative to the displacement from the tilt. The average does not make the needed comparison in each replica. [Attempt of 2026-12-12 03:15 UTC](log.md#L541)

### Using scalar currents in the phase algebra

After subtracting a common scalar current the equations imply $c^2FED=-\alpha c DEF$, incompatible with strictly positive word weights in the proposed parameter range. This obstruction also covers singular matrices in that ansatz. [Attempt of 2026-12-12 03:03 UTC](log.md#L532)

### Adding independent site jitter to an independent-increment walk

Two new differences two sites apart share one jitter with opposite conditional monotonicities. In the nondegenerate unbounded-step example this makes their covariance strictly negative, incompatible with the proposed stationary law. [Attempt of 2026-12-12 02:51 UTC](log.md#L528)

### Smoothing the signed identity by shifting affine input profiles

The probability cost of shifting the random profiles was unjustified. In 22 I shifted the test by a broad compact bump instead. [Attempt of 2026-12-12 02:34 UTC](log.md#L522)

### Applying a Gaussian variance bound across a short slab

The derivative involves indicators of random displacement intervals. The approach needs a spectral bound on the slopes and lower curvature of an expected maximum that were unavailable. [Attempt of 2026-12-12 02:25 UTC](log.md#L516)

### Summing unsigned threshold contributions

The upper bound by a product of two fluctuation scales can still be linear at equal lengths. The negative common-start contribution has no proved compensation in this calculation. [Attempt of 2026-12-12 02:25 UTC](log.md#L514)

### Bounding both signs of the stationary maximum from a fixed column

The two propagation directions control the same sign. For the opposite maximum the argument would require many possible anchor columns. [Attempt of 2026-12-12 02:14 UTC](log.md#L510)

### Propagating an isolated first-moment bound through a fixed slope loss

Monotonicity gives an additional $2|a-b|n$ at the next label. Repeating a fixed loss in slope cannot control a long range of labels at the desired scale. [Attempt of 2026-12-12 01:52 UTC](log.md#L496)

### Using a cyclic trace with scalar clock currents

The mixed equations and the trace of $RF=FL$ force a sum of positive cycle weights to vanish. The calculation does not eliminate general currents without the scalar factorization. [Attempt of 2026-12-12 01:40 UTC](log.md#L492)

### Splitting the shared vertex mark into private child marks

One shared innovation affects both neighboring differences. The two output excesses would need simultaneous representations with independent halves even when one loses its dependence on the neighboring input. The proposed local rule did not supply them. [Attempt of 2026-12-12 01:40 UTC](log.md#L490)

### Sending the noise correlation to one in the helper comparison

The estimate for two noisy profiles loses its entire gain at correlation one, which is the value needed for two tests in a common array. [Attempt of 2026-12-12 01:40 UTC](log.md#L488)

### Rounding exponential heights with independent phases

The induced vertex weights need not be independent. Low density alone does not remove this dependence, and a sign for one rotation does not extend to overlapping rotations. [Attempt of 2026-12-12 01:16 UTC](log.md#L480)

### Marking according to lower rows already visited

The selection of previous marks through their preimages uses future weights. A mark depending on lower rows then loses the required orthogonality. [Attempt of 2026-12-12 01:16 UTC](log.md#L478)

### Extracting a power from the terminal angle test alone

The aperture in (L1) is fixed. Shrinking it spends the gain before controlling the tangent cost without a quantitative modulus at the contact. [Attempt of 2026-12-12 01:16 UTC](log.md#L476)

### Choosing a fixed-start rank proportional to the entire width

At the limiting exponent the ratio required to keep the rank gap small need not diverge. Moving to an earlier record may lose an unbounded width factor. [Attempt of 2026-12-12 00:25 UTC](log.md#L464)

### Treating one-edge Poisson waiting times as fresh for two combined labels

The common added wait would depend on the masses above the original service in both systems. A marginal Poisson description does not give independence from the joint future. [Attempt of 2026-12-12 00:09 UTC](log.md#L446)

### Using the direct (HA15) bound at a square-root fluctuation scale

The term $hE_0/N^2$ need not vanish with the original fixed start and top score. The later comparison reduced both errors. [Attempt of 2026-12-12 00:02 UTC](log.md#L428)

### Explaining the whole covariance sign by the conditional sign

At the limiting observation in (CE3) a covariance of two conditional predictors remains. It need not have the sign established after conditioning. [Attempt of 2026-12-11 23:56 UTC](log.md#L421)

### Confining a connection across the pin to a single level

A qualifying child need not witness the complete connection. Detours via later levels remain possible, so a local exchange obstruction is insufficient. [Attempt of 2026-12-11 23:41 UTC](log.md#L412)

### Iterating the row discrepancy identity

After the next conditioning the conditional means are no longer the same discrepancies. The two predictors have an uncontrolled covariance. [Attempt of 2026-12-11 23:39 UTC](log.md#L407)

### Replacing products of conditional derivatives by their pointwise sign

Two disjoint increments can have a nonpositive product of derivatives with respect to a weight, while averaging the two histories separately gives conditional derivatives with positive product. Separate centering also loses cancellation. [Attempt of 2026-12-11 23:32 UTC](log.md#L400)

### Regenerating after every positive gap

For the Bernoulli inverse queue, inversion from the output forces independence of positive size and the previous zero run with both geometric. The resulting ratio (RN6) is impossible. [Attempt of 2026-12-12 00:16 UTC](log.md#L458)

### Full-support product law of the two inverse gaps

The positive equations fix geometric tails. In the output equation at zero, after dividing by the common factor the remaining dependence on the total $k$ forces $r=q$, eliminating the intended nonintegrable example. [Attempt of 2026-12-12 00:09 UTC](log.md#L452)

### Using an invertible clock matrix

With $D$ invertible the formal current equations force $cFE=0$. This is incompatible with positive cylinder weights. Reflection has the same issue for $E$ invertible. [Attempt of 2026-12-12 00:09 UTC](log.md#L439)

### Controlling the two predictors by a common conditional error

The errors for the two predictors enter with opposing signs. A bound at separated directions does not give the missing estimate for equal directions. [Attempt of 2026-12-11 23:20 UTC](log.md#L386)

### Extracting a covariance sign from independence across the middle path

The two exterior laws factor after conditioning, but the conditional means still covary under the random middle data. The factorization alone does not sign that covariance. [Attempt of 2026-12-11 23:05 UTC](log.md#L362)

### Bounding trapezoid counts by their absolute size

The unsigned count bound grows like $mn$. The criterion requires a centered sum of smaller order than the linear scale. [Attempt of 2026-12-11 23:01 UTC](log.md#L355)

### Using triple survival in place of the marginal derivative product

The example with hitting probabilities $(1/2,1,1/2)$ has opposite adjacent differences even without simultaneous triple survival. The cited directed-family result also does not cover the needed classical three-start estimate. [Attempt of 2026-12-11 22:54 UTC](log.md#L348)

### Comparing entrance columns by quadratic support at just one label

A spacing estimate for two nearby slopes needs control of their widths as well. A support bound at the central direction gives no such uniformity. [Attempt of 2026-12-11 22:46 UTC](log.md#L333)

### Resampling a service to force a busy index

The conditional probability in the denominator may vanish when all the relevant partial sums are nonnegative. Moreover a busy branch does not sample the tested output derivative. [Attempt of 2026-12-11 22:41 UTC](log.md#L327)

### A pointwise conditional lower bound for adjacent covariance

At the actual uniform direction, conditioning on the whole upper row gives essential infimum $-n/12$ and unbounded essential supremum for each fixed pair of lengths. This contradicts the required uniform conditional sign estimate, while leaving (B4) open. [Attempt of 2026-12-11 22:36 UTC](log.md#L313)

### Using the original exit law for an interpolated profile

Interpolating two stationary upper profiles preserves stationarity of increments but gives no stationary LPP law with the original exit estimate. The deterministic comparison of alternating extrema avoids that assumption. [Attempt of 2026-12-11 22:19 UTC](log.md#L295)

### Inferring the planar sign from a fixed-total cylinder

The conserved total forces negative covariance somewhere on a cylinder. The proposed size correction is heuristic and the ring mean need not match the chosen planar direction. [Attempt of 2026-12-11 22:14 UTC](log.md#L285)

### Controlling prediction norms by a lower spectral bound

A lower bound alone supplies no decay estimate for the projection of a long block onto the observed past. [Attempt of 2026-12-11 22:06 UTC](log.md#L261)

### Dropping the fresh slab correction as nonnegative

For separations beyond the slab scale the correction can be negative by at least a logarithmic amount. The slab argument of 05 still leaves the covariance of the two predictors. [Attempt of 2026-12-11 22:04 UTC](log.md#L255)

### Recovering all covariance terms by conservation

The boundary telescoping identity bounds the antisymmetric cross terms only. The symmetric part and horizontal autocovariance are unconstrained by it. [Attempt of 2026-12-11 21:52 UTC](log.md#L218)

### Treating integer parts as independent of the fractional marks

The one-step conditional mean and the support constraint on the carry allow dependence on both adjacent fractions. They supply no factorization. [Attempt of 2026-12-11 21:52 UTC](log.md#L211)

### A free replica swap at a matched vertex

Two equal parent heights of one with child pairs $(-0.1,0.8)$ require opposite assignments of the high labels for the uniform support condition. Flipping one subtree breaks that condition. [Attempt of 2026-12-11 21:49 UTC](log.md#L201)

### Iterating a relative log-concavity correction

The desired input density includes a term with an upward derivative jump at a tie after reweighting. Smoothing by the noise at the output does not preserve the required corrected inequality. [Attempt of 2026-12-11 21:39 UTC](log.md#L167)

### Using the batch Burke output as the vertex interdeparture gap

The recursion uses $I_n=U_n+A_{n+1}$, not the used batch service $D_n$. The telescoping adjustment makes the next input non-Bernoulli, so the cited property cannot be iterated as proposed. [Attempt of 2026-12-11 21:39 UTC](log.md#L165)

### Full monotone regression in the sparse service trial

In the recorded sample the conditional fraction at the chosen threshold fell from 0.935 to 0.843 across adjacent bins. This is adverse numerical evidence only. [Attempt of 2026-12-11 21:22 UTC](log.md#L140)

### Likelihood-ratio ordering of two terminal response laws

In the height-three Bernoulli slab the determinant $19\cdot10-9\cdot22=-8$ is negative. The stronger order fails even with ordinary cumulative order. [Attempt of 2026-12-11 21:15 UTC](log.md#L116)

### Log-concavity of every response profile

With the recorded deterministic boundary and a height-four Bernoulli slab the response numerators begin with $410,64,10$. They violate $64^2\ge410\cdot10$. [Attempt of 2026-12-11 21:15 UTC](log.md#L111)

### Stationary cylinder weights from local factors of length three

Two orbits with the same cyclic counts through length three have different stationary cofactors for $r\ne q$. This excludes that cyclic product rule. [Attempt of 2026-12-11 20:58 UTC](log.md#L91)

### A one-step dissipation estimate at every age

At age zero $H_0=2$ and both $A_0,A_1$ vanish. No finite constant in $H_r\le C(A_{r+1}-A_r)$ works uniformly at this endpoint. [Attempt of 2026-12-11 20:53 UTC](log.md#L74)

### Flooring a stationary exponential height with one common phase

The fractional parts induce strictly positive covariance of the tested service exceedances. Bounded height error and commutation with the maximum therefore do not produce i.i.d. weights. [Attempt of 2026-12-11 20:46 UTC](log.md#L59)

### A finite-rank joint corner law

The functions of the vertical threshold for bounded horizontal stopping indices have bounded supports extending arbitrarily far. They cannot all lie in a finite-dimensional span of hidden states. [Attempt of 2026-12-11 20:42 UTC](log.md#L54)

### Taking a passage comparison directly to duration of order $N^2$

At displacement $N$ the deterministic gain then has order one, below the available $\sqrt{T\log T}$ error. Even a diffusive comparison of the two terms would be insufficient. [Attempt of 2026-12-11 20:41 UTC](log.md#L47)

### Correcting geometric heights while requiring fresh weights independent of the entire coupled future

Rounding the corrected service after each possible future phase must preserve the same geometric law. The resulting carry thresholds require gaps in the fractional support, precluding the proposed unrestricted correction. [Attempt of 2026-12-11 20:41 UTC](log.md#L45)

### Inferring an all-length estimate from the subsequence variance bound

The resonance example of R19 permits the requisite subsequence control while violating the intended extrapolation. Scale comparisons using the model are needed. [Attempt of 2026-12-11 20:37 UTC](log.md#L35)

### Signed negative dependence of all down-right edge tests

For bounded weights the two upper exceedances at a corner are disjoint and have positive probability. The covariance of the horizontal exceedance and the complementary vertical indicator is strictly positive. [Attempt of 2026-12-11 20:34 UTC](log.md#L30)

### Using signs of gradients in a shared environment for a lower bound

By planar order and suffix uniqueness the gradient dot product for the two successive differences is minus the count exclusive to the middle path. This sign is unfavorable and gives no upper bound on the size of the negative contribution. [Attempt of 2026-12-11 20:25 UTC](log.md#L11)

