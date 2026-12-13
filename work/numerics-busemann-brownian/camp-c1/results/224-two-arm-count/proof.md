# Counting scale intervals with no free outgoing arm

Use **(UM1)**, the general laws, scales and compact uniformity of [223](../223-path-witnesses/proof.md). Use two disjoint outgoing leftmost geodesics after an ordinary meeting. The results concern product weights before any selection of the meeting, including auxiliary extensions to the time line. The term *free at a level* will mean only absence of the indicated weight witnesses. In particular no independence is assumed of an arm bearing this designation.

## 1. A cost inside a prescribed set of sites

Take $n>m$ large dyadic exponents, $H=n-m$ and
$$
       \mathcal H=\log_2(V_n/V_m)=\sum_{j=m}^{n-1}s_j,\qquad
                                   H\le\mathcal H\le2H .
$$
Take a fixed small cell with reference $(t_0,y_0)$, allowing $|t_O-t_0|\le T_m$, $|y_O-y_0|\le W_m$ for possible origins. Let $\mathcal S$ be any deterministic set of sites. Define
$$
      U_-=\sum_{z\in\mathcal S,\ t_z\le t_0+T_m} A_z',
         \qquad
      U_*=\sum_{z\in\mathcal S}
                \max\{(1-\delta)A_z',(1+\gamma)B_z/2\}
$$
with $A_z',B_z,\gamma,\delta$ of 223 for this reference on $[m,n)$. Use (PW1) with constants sufficiently generous to cover the comparisons there, including replacing the reference at any $j$ by any level-$j$ cell center differing from it by at most $2T_j,2W_j$. This replacement in the path test is made **before** using the enlarged constants in the count.

For two leftmost paths from a common $O$ extending at least through the deterministic time $t_0+2T_{n-1}$, consider the following conditions. The paths may have different final times and must be vertex-disjoint strictly after $O$ up to this deterministic cut, including the cut. Use the original paths up to any further time in a specified pair of segments starting at $O$ if needed for condition 2, requiring disjointness also through the ends of the segments when both are present.

1. Mark a level $j\in[m,n)$ as covered if some central witness in $\mathcal S$ has time at most $t_O$, or if **each** path contains a witness in $\mathcal S$ strictly after $O$ in its specified segment. These are the enlarged tests relative to $(t_0,y_0)$.
2. At all but $\zeta H$ of the levels, if neither segment has a witness in $\mathcal S$ at $j$ strictly after $O$, both paths are confined up to time $t_0+T_j$ by
$$
                     |y-y_0|\le B W_j                         \tag{AC1}
$$
from $O$ onwards. Here $B$ is fixed, large enough for (PW3) with reference shifts. It may depend on $L$. We only require this condition for $j$ in the two ranges $H/8\le j-m\le H/4$ and $3H/4\le j-m\le7H/8$. Take $H$ sufficiently large. These times are strictly after $O$.

For the following statement assume that $\mathcal S$ contains the strips
$$
 \left\{(i,t):\ t_0+T_u<t\le t_0+T_w,\
                    |y-y_0|\le W_w\,2^{\lambda_0 H}\right\}       \tag{AC2}
$$
for all integers $u,w$ in those two respective ranges. Use integer $t_0$ and a sufficiently small $\lambda_0>0$ depending only on (G2), for example $\xi/32$.

**Theorem 1.** There are $\zeta,\theta>0$ such that for $L$ sufficiently large, $H$ sufficiently large depending on the fixed parameters, the existence of such paths satisfying condition 2 with at least $(1-\zeta)H$ covered levels implies an event on $\mathcal S$ alone of probability at most
$$
                     C 2^{-\theta H}\,V_m/V_n.                \tag{AC3}
$$
The constants $\theta,\zeta$ can be chosen before $L,B$. One may use any fixed sufficiently large $C_*$ and small $c_*$ in (PW1) by taking $L$ large. The assertion needs no test on the same probability space for a conditional distribution of the paths. We give an explicit necessary event.

### Disjoint continuations

For fixed $u,w$ as above take the event on (AC2) of disjoint leftmost paths with optimization restricted to that strip between its two cuts, with both starting and ending windows as in (AC1) at $u,w$ respectively. For large $H$ the two windows lie inside the strip. The product probability of the event is at most $C_B 2^{-c_2 H}$, with $c_2>0$ independent of $B$.

Indeed put $h=T_w-T_u$, and use the interval of possible starts of width at most $2B W_u+2$. Then $W_h\asymp W_w$, and the ratio of this width scale $W_h$ to the starting interval length is at least $c_B 2^{\xi H/2}$ by (G2). By (TC1) of [219](../219-two-continuations/proof.md), except with probability $C_B 2^{-c H}$ all **unrestricted** leftmost paths between the two windows have a common vertex. Its allowed terminal window covers the prescribed fixed multiple of $W_w$ even with the shift from the leftmost starting station. By (PP2) of [145](../145-power-passage/proof.md) and the third norm bound of [161, part 2](../161-conditional-motion/proof.md), the probability that any unrestricted geodesic between these windows leaves the strip of (AC2) is at most $C_B 2^{-c H}$ also. Indeed use (PP2) on a fixed number of translates at the initial cut, with threshold a small multiple of $2^{\lambda_0 H}$. A path making such an excursion would then have centered score below a negative constant times $2^{\lambda_0 H} A_h$, ruled out for the best score by the third moment bound at this cost. Thus the restricted paths coincide with the unrestricted choices except at this cost. These estimates concern the probability of an event which itself is defined by the restricted paths.

Let $F$ be the union of the restricted events over the at most $H^2$ choices. We have
$$
                     \mathbb P(F)\le C_B 2^{-c_3 H}            \tag{AC4}
$$
for a fixed $c_3>0$, and $F$ is independent of $U_-$. Indeed the used weights are on layers strictly after $t_0+T_m$, even with $O$ not yet selected. On levels $u,w$ in the two ranges with no witness on either arm and with (AC1), the two paths witness $F$. For (AC2) containment use (AC1) at $w$ for their **whole** segments from $O$. A leftmost geodesic in the full graph contained in the restriction is leftmost for that restriction.

### Assigning the cost of a covered interval

For the proposed paths put
$$
        P_-=\sum_{z\in\mathcal S,\ t_z\le t_O}A_z',\qquad
        P_+=\tfrac12\sum_{z\in\mathcal S,\ t_z>t_O}B_z .
$$
Disjointness implies $P_-+P_+\ge\mathcal H-2\zeta H$. Also $U_*\ge(1-\delta)P_-+(1+\gamma)P_+$ pointwise. Take $\rho<1/64$ so small that $\rho<c_3/8$. If $P_+\ge\rho H$, then
$$
       U_*\ge\mathcal H+(\gamma\rho-2\delta-2\zeta)H.
$$
If $P_+<\rho H$, the number of levels where **either** segment has such a witness strictly after $O$ is at most $2\rho H$, since $s_j\ge1$. Take $\zeta<1/64$. There are levels $u,w$ as needed for $F$ by condition 2. In this case $U_-\ge P_-\ge\mathcal H-(2\zeta+\rho)H$. Thus the necessary event is the union of the displayed test on $U_*$ and
$$
                F\cap\{U_-\ge\mathcal H-(2\zeta+\rho)H\} .
$$
Use (PW5) of 223 at sufficiently small $\delta,\kappa$ and take $\zeta>0$ sufficiently small, so that
$$
           2\delta+2\zeta+\kappa<\min(c_3/4,\gamma\rho/2).
$$
Exponential Markov bounds the first test by $2^{-\mathcal H-\gamma\rho H/2}$. The second costs at most
$$
       C_B 2^{-c_3 H} 2^{\kappa H-(1-\delta)(\mathcal H-(2\zeta+\rho)H)}
                \le C_B 2^{-\mathcal H-c_3 H/2}
$$
by independence in (AC4) and the same exponential bound applied to $(1-\delta)U_-$. This proves Theorem 1, in particular measurability on $\mathcal S$. $\square$

## 2. Application to the full band

Use the ordinary meeting of [218](../218-positive-frequency/proof.md) in (PF2), with $0<g<1/4$ and sufficiently small $b/g>0$, exact shear and sufficiently small $\chi>0$. Allow fixed constants $C_*,c_*$ in the tests of 223 and enlarge the counting constant as needed in §1. At each $j$ use the actual cell center as the reference in (PW1) and (PW3). At this level call the pair free if no central witness lies at or before $O$ and at least one of the two paths to its terminal contains no witness strictly after $O$. Here $O$ is the actual meeting and the paths are the two selected portions after it.

**Corollary 2.** For some $c_4,c>0$, at least $c_4 g N$ levels of (PF1) are free, except with probability $O(k^{-c})$. One can require (PW3) on the indicated free path at these levels and intersect with tests losing a sufficiently small fraction. Constants $c_4,b/g$ can be chosen before $L$, which is taken sufficiently large. This is a statement in the ordinary law.

Indeed use $m=\lceil Q-gN\rceil$, $n=\lfloor Q-bN\rfloor$ in the exact cells. A bounded change at an end of the band is immaterial. At each candidate fine cell at $m$ there are corresponding ancestor cells at $j$ (using the aligned grids of 197). For each such deterministic chain the probability that the exceptions of (PW2) affect more than $\zeta H/4$ levels is at most $C2^{-K H}$ for arbitrarily large fixed $K$ by taking $L$ large. To see this directly, take the level-$j$ reference at the center of its own cell with the comparison shift of 223 for $m=j$. In the proof of (PW2), for fixed $l,q$ the supports in transverse distance from the **fine** center still lie between $c2^{(1-\lambda)l}W_j$ and $C2^{l+q} W_j$, since the center shift is at most $2W_j$. Thus the same disjointness argument applies with these moving references. One can also do the union over possible vertices in (PF2), of polynomial size, with the allowed fraction decreased and $K$ as large as needed.

The two terminal times and positions meet the conditions of (PW3) on the band by (PF4) in 218, and their time exceeds $t_0+2T_{n-1}$ at the fine center. Thus at any level without such a test exception and without a later witness on either arm in the enlarged count, (AC1) holds for both, with $B=C_1 D_0+4$. Use $\mathcal S$ equal to the full lattice. If fewer than $\zeta H$ levels are free, Theorem 1 applies to the fine cell. The number of candidate cells by (PF3) is at most $C2^{(2b+2\chi)N} V_n/V_m$. Multiplying (AC3) by this number gives a negative power for $b/g,\chi/b$ sufficiently small. The (PF2) exception already costs a power. Removing the test errors and allowing further losses at most $\zeta H/4$ leaves at least $\zeta H/2$ levels, proving the claim.

## 3. Use between two fixed reports

Here is a local version needed to count separate intervals of levels. In a chain of aligned cells $c_m,c_n$ at $m<n$ as above, let
$$
   \mathcal B_j=\{|t-t_{c_j}|\le 2T_j,\ |y-y_{c_j}|\le D' W_j\}
$$
with the bottom cut omitted, $D'\ge2$ fixed. Write $\mathcal S=\mathcal B_n\setminus\mathcal B_m$. In the following test, all the weights of $\mathcal B_m$ may be arbitrary subject to a fixed upper bound $K' A_m$ and those outside $\mathcal B_n$ are completely arbitrary. Take $K'<\infty$ fixed. Assume the specified two path segments start at $O$ in $c_m$, run to $t_0+T_n$ with $t_0=t_{c_m}$, are leftmost on every subinterval and disjoint after $O$. Require that both segments after $O$ lie in $\mathcal B_n$ and at their final cut have $|y-y_0|\le K' W_n$, with $y_0=y_{c_m}$. Take the same bound $K'$ large enough for either use. In the **central** witness test before or at $O$ use all ordinary sites. In the later witness tests use just the two specified segments, and compute witnesses relative to each actual cell center as in §2.

There is a constant $h_0$ depending on fixed parameters such that for all sufficiently large $H$, except on an event in $\mathcal S$ having probability bounded by (AC3), the following implication holds. If at most $\zeta H/4$ levels in $[m+h_0,n-h_0)$ fail the path comparison tests $E_j^c$ of 223 using the corresponding cells as in §2, then more than $\zeta H/2$ of those levels are free in the test with these segments. The exception here does not require the $E_j$ themselves to be measurable on $\mathcal S$.

In fact (AC2) holds inside $\mathcal S$ for $H$ sufficiently large. Its start is later than the top of the fine box, and $W_w 2^{\lambda_0 H}=o(W_n)$ uniformly by (G2). The fine center is within $W_n/8$ transversely and $T_n/4$ in time of the coarse center at large $m$. The supplied paths meet the terminal condition of (PW3) at every $j\le n-h_0$ by choosing $h_0$ large. Indeed $R_j/R_n\ge c 2^{\xi(n-j)}$ by (G2), and the distance from the final position to the relevant reference is at most $(K'+2)W_n$. Each central-only testing window at $j\le n-h_0$ lies inside $\mathcal B_n$ by the same choices and the lower power of width growth. For $j\ge m+h_0$ every witness threshold exceeds $K'A_m$, so no site of $\mathcal B_m$ can be a witness. Here $h_0$ may depend also on the fixed $L$, since the central windows have radii $C_* D_0$ in level units.

Consequently all levels in the indicated interval failing freedom are covered in the enlarged count restricted to $\mathcal S$. In the two shorter ranges of condition 2, absence of a later witness on either path in the enlarged count implies the needed path confinement except at the allowed test errors. For $H$ large with $2h_0<\zeta H/2$, failure of the asserted implication therefore forces the event of §1. This proves the local version. Its bound is uniform given the exterior of $\mathcal S$ in product weights. No probability of the prescribed endpoints or the bound on the fine weights is divided out. $\square$
