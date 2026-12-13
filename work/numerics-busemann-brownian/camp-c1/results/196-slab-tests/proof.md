# Local estimates on time intervals, also on a fresh draw inside a box

Assume **(UM1)** and **(VS1)** as in [194](../194-ordinary-barriers/proof.md), with all its hypotheses and parameters. In particular $M=k^{1+\eta_0}$, $U=k^{1/2-\chi}$, $S=\lceil2t_* k^{\rho\eta_0}\rceil$, $y=i-vt$ in physical forward time. Use the levels (NA1) of [192](../192-near-age-arms/proof.md), with $N=\log_2 k$, $T=2^r$, $W=W_T$, $A=\sqrt W$. Take any family of at least $c_* N$ such levels. Cells may have the small shear error of 194. Write $s,X$ for cell time and position relative to its integer center $(j_c,t_c)$ in the units of 104, that is,
$$
          s=t-t_c,\qquad X=(y-y_c)/W,\qquad y_c=j_c-vt_c .
$$
Use the fresh set $\mathcal B_c$ in [188](../188-exterior-upper/proof.md) with fixed radius $D$, or any deterministic subset of the weights in a cell's box. Here changing the fresh set at any level is fixed per cell, independently of the weights. Resampling means independently redrawing the ordinary weights in this set, including any unused ones. All statements about original realizations use background ordinary weights.

Fix a finite list of translated origins $x_0$ in these units, arbitrary fixed constants, and let $x=X-x_0$. On $|s|\le C_0 T$ for a fixed $C_0\ge 4$, consider ordinary paths and paths in any one-layer option as in [94](../94-rectangles/proof.md) at any time in the slab, with both mark magnitudes at most $U$. The passage score $R$ charges arrivals and subtracts the plane for $d$ in the graph in use. For given $\gamma_0>0$, $B_1\ge2$, $0<c_1\le1$ use the following requirements.

1. For every piece in $|y|\le8M$,
$$
        R(\pi)/A\le C_2+\gamma_0|x_{\rm start}|-
                                   b_0\operatorname{diam}_x\pi .
                                                              \tag{LT1}
$$
2. Between any two sites in $|x|\le B_1$ on cuts separated by at least $c_1 T$ there is a connection in the same graph with
$$
             R(\pi)/A\ge-C_2,\qquad |x|\le B_2               \tag{LT2}
$$
for a fixed $B_2$. The times are arbitrary integer cuts of this slab.

**Theorem.** Fix an allowed positive fraction of lost levels and $\delta>0$. The requirements can be imposed at all but that fraction of levels on the actual array, and with probability at least $1-\delta$ under resampling at each of those levels given its exterior, except on probability and mass at most $C k^{-c}$ in the ordinary meeting and successful-source experiments. The constants $b_0>0,C_2,B_2$ are independent of the fixed radius $D$, the fresh sets and the values of the translations. The constants $C_2,B_2$ may use the number of translations, the window, minimum duration, allowed loss and $\delta$. The penalty $b_0$ can be fixed using just $C_0$, the model and the chosen compact. The size threshold on $k$ may depend on all fixed parameters. Several requirements with different constants may be chosen in sequence using the union bound.

Only (BT3) and the position and age restrictions of 194 cost a possibly limited power. For the remaining frequency estimate one can prescribe any fixed power of decay by increasing the constants and the threshold for $k$.

## 1. The base duration and deterministic vertices

Take $n_0=2^{m_0}$ with $n_0\le t_* k^{-\chi}<2n_0$, and write $F_l=A_{2^l}$, $w_l=W_{2^l}$ for the dyadic quantities. By (G2),
$$
 F_{m_0}\ge c k^{1/2-\chi/2},\qquad
           F_{m_0}/A\le C k^{-\xi(\chi-g)/2},\qquad
                        W\le k .                           \tag{LT3}
$$
For some fixed small $\epsilon>0$ and $n_0\le u\le C t_*$, $U u^\epsilon\le A_u$, by $t_*\le C k^2$. Consequently [195, (CL11)](../195-cutoff-lower/proof.md) gives a stretched exponential test at the usual height scale when intersected with the cutoff on the testing strip.

Fix a possible actual meeting or source vertex $O=(i',t')$ with
$$
 t_* k^{-\rho\eta_0/4}\le -t'\le t_* k^{\rho\eta_0/4},\qquad
                         |i'-v t'|\le M.
$$
The omitted outcomes cost a power by (CS1). The cells of $O$ are deterministic. All enlarged time intervals below fit inside the age range $[0,S]$ at large $k$ by the gap between $\rho\eta_0/4$ and $b$. Use the common weight cutoff
$$
                    |\omega|\le U\quad
                 (|y|\le10M,\ 0\le -t\le S) .              \tag{LT4}
$$
This holds except on probability and mass $C k^{-c}$ by (BT3). Whenever the original weights meet (LT4), the conditional probability it fails on any one fresh draw is $o(1)$ uniformly, by the direct product union bound in 190. All failure probabilities below for tests using a cutoff will concern the intersection of the failure with its local cutoff, evaluated before any conditioning.

## 2. Bounds with fixed cuts

On a time block of length $u\in[n_0,C t_*]$ and a given unit bin in coordinates $(y-y_*)/W_u$, use [164, (GT4)](../164-grid-travel/proof.md) with cutoff parameter one. On the cutoff (LT4) every piece in $|y|\le 8M$ in that block starting in that bin satisfies
$$
           R(\pi)\le A_u\big(Z-c_0\operatorname{diam}_y\pi/W_u\big)
                                                               \tag{LT5}
$$
except with probability at most $C e^{-c Z}$ for $Z\ge1$, provided the block is in the time range. More precisely test this inequality on those pieces only, declaring success if the cutoff on the charged layers of that block within $|y|\le10M$ fails. These are ordinary paths. For ordinary full connections between all pairs of stations in a common window of radius $W_u$, require
$$
     R(\pi)\ge-Z A_u,\qquad
       \text{confinement to radius }B_* W_u                  \tag{LT6}
$$
around that window's center. Test only centers with $|y_*|\le9M$ and durations $u\le C T$ for the level considered, or $u\le 4n_0$. Then (CL11) at width $B_*$ bounds failures by $C\exp(-c Z^\theta)$ with the same cutoff convention. Indeed $W_u\le C k=o(M)$ so the strip of that test is within the cutoff. These statements refer to the joint availability of the indicated paths, with no assumption that a particular optimizing path realizes the bounds.

We separately impose (LT5) and (LT6) at all pairs of cuts with
$$
                       n_0\le u\le 4n_0
$$
in the time range. For upper tests take unit bins covering $|y|\le8M$. For lower tests use centers on a grid of spacing $W_u/4$ covering $|y|\le 8M$ with a one-step margin. Thus any pair there at moving distance at most $W_u/2$ is included in a common test. There are polynomially many choices of bins and cut pairs. For $Z=(\log k)^P$ with sufficiently large fixed $P$ the probability of any failed test with its local cutoff is smaller than every inverse power of $k$. These tests can be imposed simultaneously on actual and resampled weights in the following sense. For each deterministic cell require the probability of such a failure on a resampling at it given the other weights to be at most $\delta/4$. Markov applied in the full product law, then a polynomial union over the possible cells, still costs less than every inverse power. For actual displaced outcomes the ordinary background failures and the exterior failures at any deterministic cell can both be multiplied by the polynomial number of source positions and the finite integral of (AR1). These tests place no requirement on the remaining independent resampling randomness at other levels.

## 3. Frequency on time annuli

Partition time around $t'$ by the intervals
$$
        [t'+2^m,t'+2^{m+1}],\quad
        [t'-2^{m+1},t'-2^m]\quad (m\ge m_0),
$$
plus the two central blocks of length $n_0$, assigning them to $m=m_0$. These use disjoint charged layers. For each $r$ use the groups $m_0\le m\le r+C_3$ where $C_3$ is fixed sufficiently large for $C_0$. Thus we include the entire slab of that cell, with room for extending both ends by $4n_0$. All these groups are inside $[0,S]$ in age, by §1. For each of the annulus intervals of the group take all dyadic subblocks down to length $n_0$, using the relative grid about $t'$. At length $2^l$ this requires at most $4\cdot 2^{m-l}$ blocks in the group.

For each $(m,r)$, on every such block take upper bins indexed by integers $h$ with $h\le(y-y_*)/w_l<h+1$, where $y_*=y_c+x_0 W$. Take lower windows centered at $y_*+h w_l/4$ with the same convention on testing ranges as in §2, retaining the one-step margin. Use all specified translated origins. Choose a positive $\alpha<\xi/4$. Take thresholds
$$
         Z=Z_0\,2^{\alpha |r-m|}
                       (1+m-l+\log(2+|h|))^P .             \tag{LT7}
$$
The exponent $P$ is fixed large enough that the stretched exponential bound for each test has $P\theta>2$, decreasing $\theta$ to work for both tests. By summing these bounds over $h,l$, blocks and the finite list, the probability of any failed test for $(m,r)$, with the local cutoff as in §2, is at most
$$
                 C\exp(-c (Z_0\,2^{\alpha |r-m|})^{\theta'})
                                                              \tag{LT8}
$$
for $Z_0$ large and some $\theta'>0$. Neither the number of tested lower windows relative to the origin nor the translation itself enters the constants, since the sum can extend over all integers $h$.

In addition to the actual tests for $(m,r)$ require that the probability of any of these failures after resampling in the box at $r$, given its exterior, be at most $\delta_0/(1+|m-r|)^2$. Choose $\delta_0>0$ so the sum over $m$ is below $\delta/4$. Markov costs at most a factor $1+(1+|m-r|)^2/\delta_0$ in (LT8) for the combined requirement. At this deterministic vertex it is measurable solely in the counted layers of group $m$, since the event being resampled uses only those layers, with an independent product redraw on the deterministic fresh subset. In particular other reported information is not used in this definition.

Let $B_m$ equal zero if none of these combined requirements for $m$ fail, and equal one plus the largest $|r-m|$ of a failure otherwise. There are at most $2B_m$ levels lost to this group. By (LT8) for every fixed $a>0$ we have $\sup_m\mathbb E e^{a B_m}\to1$ as $Z_0\to\infty$, bounding the excess by a sum over $|r-m|$ with at most two levels per distance. Across $m$ these variables are independent. There are $O(N)$ groups since $n_0\ge1$ and $t_*\le C k^2$. Exponential Markov with $a$ large and then $Z_0$ sufficiently large bounds a loss above the prescribed fraction by $C_D k^{-D}$ for any desired power $D$ (here an exponent, unrelated to the box radius). We may pay for all polynomially many choices of $O$ and for all possible sources on the retained age range. The existence of the chosen center and (LT4) are never conditioned on in this argument.

On the remaining levels use (LT4) and the tests in §§2–3. Given the exterior, on each fresh draw the same requirements on the **new weights** hold with probability at least $1-\delta$, by the resampling bounds on the failed tests and the estimate for the cutoff in §1. We need only prove the deterministic conclusions on such arrays.

## 4. Assembling the upper estimates

For an ordinary piece split its time interval by the annuli. All complete annulus intervals are already dyadic blocks of their respective lengths. At the two ends, round the inner range to the relative $n_0$ grid, keeping terminal remainders of length less than $n_0$ covered by grid blocks of length $n_0$. If the entire interval is this short, at most two such blocks suffice. Decompose the grid-aligned parts of the two partial annulus intervals into maximal dyadic subblocks. Within each such partial interval there are at most two maximal blocks of any fixed length, since otherwise a sibling pair could be amalgamated. Thus only a bounded number per length in the entire decomposition occurs. Bound each piece by (LT5) on its block, valid also on a shorter subpiece. If the path contains a changed step, perform this decomposition on the two ordinary portions. The step itself has centered cost at most $U+C$, and diameter at most $2/W$ in $x$.

Put $D_\pi=\operatorname{diam}_x\pi$. In a block of exponent $l$, the starting bin for (LT5) has
$$
       |h|\le 1+(W/w_l)(|x_{\rm start}|+D_\pi).
$$
For $l\le r+C_3$, $m\in[l,r+C_3]$, the log of $2+W/w_l$ is bounded by $C(1+|r-l|)$ by (G2). Also
$$
       F_l/A\le C 2^{-\xi(r-l)/2},\qquad
       F_l W/(A w_l)=A/F_l\ge c
$$
with constants depending on $C_0$ and the scale estimates. Sum (LT5) with (LT7). The positive part of the bound in units $A$ is at most
$$
           C Z_0(1+\log(2+|x_{\rm start}|+D_\pi))^P
$$
after increasing the constant. In fact the series with factors $2^{-(\xi/2-\alpha)(r-l)}(1+|r-l|)^P$ is summable. The negative terms together give $-c' D_\pi+O(1/W)$ since the sum of the diameters plus that of the omitted step bounds the full diameter. Absorb $U/A=o(1)$ and the logarithmic power using $\gamma_0 |x_{\rm start}|+c' D_\pi/2+C$. This proves (LT1) with $b_0=c'/2$ uniform as asserted.

## 5. Joining endpoints

First work in ordinary weights and in any fixed enlargement $|x|\le B_1+3$. A connection of duration $h\ge n_0$ will be needed either at $h\ge c_1 T/4$ with arbitrary endpoints in that window or with the moving endpoint position chosen nearest the line from the other end. Use the straight interpolation between the two endpoints in moving coordinates. If $n_0\le h\le 4n_0$ use (LT6) from §2 directly, since only the second type is needed at these durations. For $h>4n_0$ take a first and a last piece of lengths in $[n_0,2n_0]$ to reach the relative $n_0$ grid at both ends. Decompose the remaining interval into dyadic subblocks inside the annuli as in §4. Subdivide blocks further if necessary so every length is at most $\lambda T$ for a sufficiently small fixed $\lambda>0$. This still leaves only a bounded number per length, with a bound depending on $\lambda,C_0$. Round the stations nearest the interpolated positions at the cuts, retaining the two original endpoints.

On every such block or end interval of length $u$ the moving distance between the chosen stations is at most $W_u/2$. Indeed for long $h$ it is at most $C_{B_1,c_1}(u/T) W+2$ and $(u/T)W/W_u\le C(u/T)^\xi$, while for the nearest-line endpoints it is at most three. We can take $\lambda$ small and then $k$ large. Both stations therefore fit in a lower test of §2 or §3. The normalized cost of each end piece is at most $C(\log k)^P F_{m_0}/A=o(1)$ by (LT3). For the other blocks the selected grid indices obey
$$
                |h_{\rm grid}|\le C_{B_1}(1+W/w_l).
$$
Summing (LT7) times $F_l/A$ as in §4 costs at most a constant. The confined links stay in a fixed enlargement since $W_u\le C W$. All their windows lie inside $|y|\le8M$ at large $k$. This proves the ordinary lower bound at these durations.

We also need short connections of less than $n_0$ steps in ordinary weights with just one endpoint prescribed, either the starting or ending station. A zero-duration portion uses the site itself. For a positive duration extend from that prescribed site in the required direction to duration $n_0$, with the other end nearest its moving line. This fits the available times with the enlargement in §3, and can use ordinary background weights irrespective of any change beyond the desired short portion. Use (LT6) of §2 and remove the unneeded part, bounding its score by (LT5) in the same block. The retained piece has cost $o(A)$ and moving diameter $O(w_{m_0})=o(W)$ by confinement. This works from both ends because the scores charge arrivals on each subinterval, and (LT5) is simultaneous over all starting bins.

Finally on an interval as in (LT2) containing an altered step, work over the shorter of the two ordinary parts adjacent to that step from the required outer endpoint. For duration at least $n_0$ choose the other endpoint nearest its moving line and use the ordinary construction. For a shorter duration use the short connection. Take a stay at the altered step, always permitted at every station, at cost at most $U+C$. The new site for the remaining portion is in $|x|\le B_1+3$, since the only shift at the join is bounded by $O(1/W)+o(1)$ in scaled units. The longer portion has duration at least $c_1 T/4$ and can use the full endpoint comparison. This proves (LT2), with $B_2$ determined by the stated parameters. No short extension is charged across a changed step in the path actually used. $\square$
