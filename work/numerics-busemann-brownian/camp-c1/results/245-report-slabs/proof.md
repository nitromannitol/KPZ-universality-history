# Fixed score bounds at most report levels

Use **(UM1)** and the selected-radius hypothesis **(ST4)** of [240](../240-short-pieces/proof.md). Use the two experiments, parameters, regions, layer options and band (LC1) of [243](../243-local-comparisons/proof.md) and [244](../244-window-bridge/proof.md). Thus $M=\log_2 k$, $N=\log_2 M$ and $T=2^r$, $W=W_r$, $A=A_r$ at index $r$ in this band. Take the cells at the actual center, with the exact-shear grids of [197](../197-slack-band/proof.md) or the principal grids with vanishing shear error in the local units. The transverse position is $y=i-vt$ in forward time. Write
$$
             s=t-t_c,\qquad X=(y-y_c)/W,\qquad x=X-x_0
$$
with the rounded cell center and with any fixed finite list of translations $x_0$. Keep cells satisfying (WB2), with any fixed-factor changes of its time bounds. We may assume all actual cells do so outside an error $C M^{-c}$ by (RA1) with smaller positive exponents, since $b>\sigma$ and $W\le k$. The number of candidate cells is polynomial in $M$, by the grid dimensions and (G2).

Fix a fresh region per cell equal to the fresh box of [188](../188-exterior-upper/proof.md) or any deterministic subset of it. Redrawing means using independent ordinary weights on the indicated subset. A fixed finite number of such choices per cell is allowed. The weights involved in any tests of the graph include the entire ordinary background and one layer option if specified. For the latter, new marks can be chosen anywhere in $[-C H,C H]$ with $H=A_* M^{-\chi}$ for fixed $C$, and the change at any time on the slab being tested. Outside this transition the graph remains ordinary.

**Theorem.** Given $C_0\ge4$, $0<c_0\le1$, $B_1\ge2$, $\gamma_0>0$, a loss $\lambda N$ with $\lambda>0$ and a tolerance $\delta>0$, there are finite constants $C_1,B_2$ and $b_0>0$ with the following property. Except on probability and mass $C' M^{-c}$, at all band indices apart from the loss the following hold on the actual ordinary weights and also with probability at least $1-\delta$ on a redraw given its exterior. The score assertions are simultaneous in all the indicated options and translations, with the same constants. The slope label is fixed in each experiment.

* For every piece in $|s|\le C_0 T$, $|y|\le 7 R_*$ with the notation of 242,
$$
                R(\pi)/A\le C_1+\gamma_0 |x_{\rm start}|
                                    - b_0\operatorname{diam}_x(\pi).
                                                               \tag{RS1}
$$
* For every pair of vertices $p,q'$ in $|s|\le C_0 T$, $|x|\le B_1$ with time separation at least $c_0 T$ in forward order, some connection in the specified graph stays in $|x|\le B_2$ and has
$$
     \sum_{\text{strictly internal}}\omega^\star_z
                        - d\,\Delta i-b(d)\Delta t\ge -C_1 A .
                                                               \tag{RS2}
$$
Here $\omega^\star$ includes the two marks if the graph uses them. For the ordinary graph one may further charge $-D_{q'}$ as in 222.
* In the indicated local domains of the estimates, every ordinary weight is at most $2H$. At any fixed finite list of deterministic cuts per cell every ordinary weight in $|y|\le 7R_*$ is at least $-U$ with $U=k^{1/2-\chi_0}$ as in 240. The list may have size polynomial in $M$.

The constants are independent of the translations, except for the number of them, and of the fixed fresh radius, with the threshold for $k$ allowed to depend on all fixed parameters. The upper penalty $b_0$ may be chosen with just the scale constants and $C_0$. The constants in the lower tests can be fixed independently of $\gamma_0$. At an arbitrary arriving endpoint one may add its actual weight to (RS2). This formulation retains the cost of large negative arrivals when there is only one choice of endpoint.

## 1. Product tests on groups of layers

We adapt [196](../196-slab-tests/proof.md) with the short-time comparisons taken from 241. Write
$$
  m_0=\lfloor Q-2gN\rfloor,\qquad h_*=2^{m_0},
                    \qquad F_l=A_{2^l},\quad w_l=W_{2^l}.
$$
All ages in any fixed time enlargement used here are in (BL0) since $\sigma<b$ and (WB2) holds. The bounds of 240 and 241 apply on the enlarged region for every possible cell and redraw. At $h_*$ use (BL2) and (BL3) with some exponent $\delta_1<\xi g/4$. Then
$$
                    M^{\delta_1} F_{m_0}=o(A)
                                                               \tag{RS3}
$$
by (G2). Take the pair exclusions needed by (PL9) and all the deterministic cut requirements of the theorem. Impose the corresponding array assertions also with conditional probability at least $1-\delta/3$ for each redraw separately. This costs a power in $M$ by 240 §4, also applied to 241. These tests refer just to the ordinary array being examined and universal options, with all possible cells included in a polynomial family.

Use (HW5) of [239](../239-tiny-windows/proof.md) on (HW3) with a fixed sufficiently small exponent, for example $C_1=\sigma/8$ there, and depth $D=\lceil P_0\log_2 M\rceil$ with $P_0$ sufficiently large. For each proposed finer passing cell in (HW4) take $t'$ its rounded time center. At each band index $r$ consider all allowed observation cells containing possible centers in this finer cell. There are boundedly many, since both fine dimensions are smaller than the corresponding spacings and any shear error over the finer length is $o(W_r)$. The time projection of its fresh box is within $h_*/4$ of $t'$. Use the groups of time intervals
$$
     [t'+2^m,t'+2^{m+1}],\qquad [t'-2^{m+1},t'-2^m],
                                  \qquad m\ge m_0 .
$$
The central interval $[t'-h_*,t'+h_*]$ is treated separately by (RS3). Use $m\le r+C_4$ at the given level for $C_4$ fixed large enough for all needed times, including fixed-factor enlargements. Each charged layer belongs to only one group. The tested layers are exterior to the proposed finer fresh box.

For group $m$ take all aligned dyadic subblocks in these two intervals, at lengths $2^l$ with $m_0\le l\le m$. There are at most $2\cdot2^{m-l}$ at each length. On a subblock test the following ordinary statements, as in 196 §2. Use bins of width $w_l$ with origin $y'=y_c+x_0 W$ for the upper bound and centers at $y'+h w_l/4$ for the lower one. Write $h$ also for the integer bin index for the upper test. Keep the regions $|y|\le8R_*$ with the one-step margins needed for all joins. All lower test strips fit in (BL0) at large $k$.
* For every ordinary piece staying in the tested region starting in the indicated bin with its own weights at most $2H$, require
$$
                R/F_l\le Z-c_5\operatorname{diam}_y/w_l .
$$
This has failure probability at most $C\exp(-c Z)$ by (GT4) of 164 since $2H\le F_l$.
* For all pairs at the block endpoints in the unit window about the indicated center, require a confined link within a fixed multiple of $w_l$ with centered score at least $-Z F_l$ under the two-omitted-endpoints convention with the final penalty $-D$. Count failure only together with the local pair exclusion at $U$. The product error is at most $C\exp(-c Z^\theta)$ by (PL9) of [222](../222-paired-lower/proof.md) since $U(2^l)^\epsilon\le F_l$ at all the tested lengths for small enough fixed $\epsilon$.

Fix $0<\alpha_0<\xi/4$ and take
$$
       Z=Z_0\,2^{\alpha_0 |r-m|}
                        (1+m-l+\log(2+|h|))^{P_1}
                                                               \tag{RS4}
$$
with $P_1\min(1,\theta)>2$. For given $m,r$ sum over subblocks, bins, translations and possible cells at $r$. Allowing all integer bin indices, the failure probability is at most
$$
              C\exp(-c (Z_0 2^{\alpha_0|r-m|})^{\theta'})
                                                               \tag{RS5}
$$
with a positive exponent. This follows by summing the exponential tail over $m-l$ and $\lceil\log(2+|h|)\rceil$, each costing at most exponential growth in the corresponding integer. For each observation cell and redraw at this $r$, include failure of the requirement that conditional product probability of these failures in the group on that redraw be at most $\delta_2/(1+|r-m|)^2$. Here $\delta_2$ is fixed for the sum over $m$ to cost less than $\delta/3$. Markov in product law preserves (RS5) with adjusted constants. The conditional test is a function only of the ordinary weights of this group, since its unresampled sites elsewhere are immaterial. In particular it is exterior to the proposed finer box even when the redraw is specified by a larger fresh box.

For each $m$ put $B_m=0$ if no combined failure occurs there and otherwise take one plus the largest $|r-m|$ of a combined failure. At most $2 B_m$ indices are lost to this group. For each fixed $a>0$, (RS5) implies $\sup_m\mathbb E e^{a B_m}\to1$ as $Z_0\to\infty$. Under product law these variables are independent across $m$. There are $O(N)$ groups. Thus exponential Markov, first choosing $a$ and then $Z_0$, makes the probability of losing more than $\lambda N$ indices at most $C_J M^{-J}$ for any desired fixed $J$. At a proposed finer pass this is an exterior error bound. Apply (HW5) taking $J$ sufficiently large to find a pass with at most the prescribed loss except for probability and mass $C M^{-c}$. Take its time $t'$ for the remaining deterministic argument. No choice of that time has to be recorded on the observation reports. The actual array and, with conditional probability at least $1-\delta$, the individual redraws now have the imposed tests using the same $t'$. To clarify the last assertion, at each such realized array the numerical conditional probability at the specified exterior is bounded by summing the bounds for the separate groups for this fixed value of $t'$. The desired conclusions (RS1)–(RS2) themselves do not mention $t'$.

## 2. The upper estimate

For any ordinary piece split at the group boundaries. Use (BL2) at $h_*$ throughout the central interval. Each whole group interval on one side is a single tested dyadic block. In the partial intervals round to the $h_*$ grid, using (BL2) for the end pieces shorter than $h_*$. Partition the remainder into maximal aligned dyadic subblocks. As in 196 §4 this gives at most a bounded number per length, since only two outer ends can be partial and the maximal blocks of any given length in a single partial interval number at most two. The positive contributions from the bounded number using (BL2) are $o(A)$ by (RS3).

With $D_\pi=\operatorname{diam}_x\pi$, each starting bin index in the other blocks satisfies
$$
                  |h|\le 1+(W/w_l)(|x_{\rm start}|+D_\pi).
$$
Here $l\le m\le r+C_4$ and $F_l/A\le C2^{-\xi(r-l)/2}$, while $\log(2+W/w_l)\le C(1+|r-l|)$. Thus summing (RS4) times $F_l/A$ gives at most
$$
           C Z_0(1+\log(2+|x_{\rm start}|+D_\pi))^{P_1}
$$
by convergence of the series with factors $2^{-(\xi/2-\alpha_0)(r-l)}(1+|r-l|)^{P_1}$. The diameter terms supply $-c_6 D_\pi$ in total since $F_l W/(A w_l)=A/F_l\ge c>0$ and the sum of diameters bounds the whole one. For a switched piece perform this decomposition on the two ordinary portions and add the one step. Its upper cost is at most $C H+C=o(A)$, and the missing diameter at most $2/W$. The bin bound still uses the original starting position and full diameter. Absorb the logarithmic power into a constant plus $\gamma_0 |x_{\rm start}|+c_6 D_\pi/2$. This proves (RS1).

## 3. Ordinary lower connections

Work with the window $B_1$ enlarged by four. We need ordinary connections of duration $h\ge h_*$ either with $h\ge c_0 T/4$ between arbitrary sites of this window, or with one endpoint within three lattice spacings of the moving line through the other. Use linear interpolation in $y$, keeping both original endpoints. For $h\le4h_*$ only the latter type is needed and (BL3) at $h_*$ suffices. For $h>4h_*$ use links of lengths in $[h_*,2h_*]$ at the two ends to reach the grid based at $t'$. In the central interval and on these end links take (BL3), subdividing the aligned central portion at spacing $h_*$. Use the same maximal block decomposition as in §2 on the remaining portions, subdividing further to lengths at most $\lambda_1 T$ for a sufficiently small fixed $\lambda_1$. This still leaves a bounded number of links of each length. The shorter end links and the central blocks all have cost $o(A)$ by (RS3).

At internal joins choose the better weight of the nearest interpolated station and its right neighbor. On any link of length $u$ the transverse movement is bounded by $C(u/T)W+7$ in the first case and by seven in the second. This is at most $W_u/2$ for small fixed $\lambda_1$ by (G2), including the end links. Thus both endpoints fit a common unit test. Every join can use the actual weight in place of the lower penalty. For the tests at $l$ the window indices have $|h_{\rm grid}|\le C(1+W/w_l)$. The sum of the other costs in units $A$ is at most a fixed constant by the series in §2. All links stay in a fixed enlargement of the window since $W_u\le C W$. This proves (RS2) with final penalty for those ordinary durations.

## 4. A changed transition and arbitrary endpoints

We detail the payment at the join, since either endpoint may have an arbitrarily low weight. Consider an interval of duration at least $c_0 T$ containing the one changed transition. Use the shorter of the two ordinary sides adjacent to that transition first. The longer side has length at least $c_0 T/4$. At every parent there are two adjacent admissible children and at every child two adjacent admissible parents. This follows from the three parts of (AR2) of 94 and the common parent pair at the marks.

First suppose the shorter side is at the beginning of the interval, ending just before the changed arrival.

* If its length is at least $h_*$, choose its last station as the better of two adjacent ordinary weights nearest the moving line of the prescribed beginning. Use §3 and pay this choice by the final penalty. For a positive length below $h_*$, extend to length $h_*$ in ordinary background weights, with other endpoint nearest that moving line. Use (BL3) and trim the unneeded end, bounding the omitted portion by (BL2) **through the penultimate cut** plus a bounded plane correction and dropping its nonpositive final penalty. This gives a lower bound $-o(A)$ on the retained centered prefix including its final ordinary weight. Its transverse displacement is $O(w_{m_0})$ by the confinement in (BL3). At length zero the starting station itself is used, with no weight.
* Choose a permitted child among an adjacent pair with ordinary weight at least $-U$. Its actual weight is at least $-U-C H$. It starts the longer portion, for which §3 applies, with the fixed enlargement of four sufficient since the short-side displacement is $O(w_{m_0}+1)=o(W)$. Add the one-step correction and actual arrival. The lower bound follows with the two prescribed endpoint weights omitted.

Suppose instead the shorter side ends at the prescribed final station. Denote its duration by $h'$, so its first station is on the changed layer.

* If $h'\ge h_*$ choose that first station near the final moving line among two adjacent stations with the chosen ordinary weight at least $-U$. Use §3 and add the actual first weight, at least $-U-C H$, separately. If $0<h'<h_*$ extend backwards from the prescribed final site to duration $h_*$ in the ordinary background with the other endpoint near its moving line, again using (BL3). Remove the prefix **up to the cut just before the changed arrival**, whose ordinary upper score is $o(A)$ by (BL2). The remaining lower bound thus includes the ordinary weight at the station on the changed layer. Substituting the actual weight loses at most $(C+2)H$ since any ordinary weight is at most $2H$ here. If $h'=0$, take the prescribed endpoint as the child without paying its weight.
* Choose the preceding parent by the better weight among the two allowed parents, so the longer portion can end there using the final penalty in §3. The longer side is a link to a prescribed endpoint as in §3, and the one-step plane cost is bounded. This proves the lower assertion also for this orientation.

These short extensions use ordinary background weights even on the other side of the changed transition. They are used only to produce a feasible portion in the unchanged graph on the required side, with the separate payment just described. All extensions fit within the enlarged time and position bounds used above. A change at the initial cut or outside the connection does not affect the ordinary transitions of that connection. This concludes (RS2) in every indicated case. $\square$
