# Confined lower tails using several separated routes

Use the hypotheses of [145](../145-power-passage/proof.md). Thus we assume a single normalized spatial moment of order $p>2$ as in (UM1), locally uniformly on an open set of slopes. The weights need only the original absolute moment of order $r>5$ and the upper atom restriction. On the chosen compact of slopes let $A_T,W_T$ be the scales (G1)–(G2), where $W_T=A_T^2$. We work in the arriving convention. At station $i$ and time $s$ use the unscaled transverse position $y=i-vs-c_*$ and the dimensionless position $x=y/W_T$. For $B\ge4$ let $Y_T^B$ be the maximum of $(-K^B/A_T)^+$ over all endpoint pairs in $|x|\le1$ at two given cuts $T$ apart. Here $K^B$ is the best centered score with the path required to lie in $|x|\le B$. Take $T\ge T_0$ as in (PP4), so such paths exist for every pair. Constants may depend on the compact and its enlargement.

**Theorem 1.** For any $0<\tau<r-2$ there are fixed $B_*,C<\infty$ and $c,\theta>0$ such that for all $T\ge T_0$, all origins and $z\ge1$,
$$
                  \mathbb E\big[(Y_T^{B_*})^r\mathbf1_{\{Y_T^{B_*}>z\}}\big]
                         \le C e^{-c z^\theta}+ C A_T^{-\tau}.  \tag{CL1}
$$
In particular at any exponent up to $r$, the normalized lower costs in a fixed transverse window at the two cuts have bounded moments, including with confinement to a sufficiently large fixed strip. The window version for larger windows is made precise in §4. No assumption (AM1) from [140](../140-amplification/proof.md) is needed.

The proof uses (PP4), the ratios (G2), independence on disjoint sets of charged vertices and the one-weight moment for bounded times. The possibility of changing the strip width during the first part of the proof is useful. A single bad link at a fixed fraction of the duration can be bypassed at interior cuts. Near the endpoints a link can use much more transverse space in its own units.

## 1. The routes

Write
$$
    p_B(z)=\sup_{T\ge T_0,d,c_*,\text{origins}}
                 \mathbb P\{Y_T^B>z\},\qquad
    \rho(B)=\lim_{z\to\infty}p_B(z).
$$
The limit exists by monotonicity. We allow that it might be positive at first. By (PP4), $\rho(B)\le C B^{-p/2}$. Any bounded range of $T\ge T_0$ gives zero in this limit. Indeed the rounded straight-line paths there involve a bounded total number of sites, with a finite moment of order $r$ for their absolute scores uniformly over the data.

Fix an integer $n$ large. Split a duration $T$ into $n$ links with lengths $t_j$ the two roundings of $T/n$ and write
$$
 w=W_{\lfloor T/n\rfloor},\quad w_j=W_{t_j},\quad D=W_T/w .
$$
We take $T$ sufficiently large depending on $n$ so that $t_j\ge T_0$ and $w$ is large. There is a fixed $C_0\ge2$ with
$$
    w\le w_j\le C_0w,\qquad
    c n^\xi\le D\le C n^{1-\xi},\qquad
    A_{t_j}/A_T\le\sqrt{C_0/D} .                         \tag{CL2}
$$
Take $n$ so large that $2D/n\le1/8$. In each application $D$ is large enough that $\sqrt{C_0/D}\le1$.

For given endpoints with transverse positions $y_0,y_n$ choose target positions at intermediate cuts $j=1,\ldots,n-1$ as
$$
     (1-j/n)y_0+(j/n)y_n+a_i\,w\,h_j,\qquad
      h_j=\min(j,n-j,H),\qquad |a_i|\le 1/32,             \tag{CL3}
$$
where $i$ indexes a finite number of routes and $H$ will be specified. Round to the nearest station at that cut. Use $h_0=h_n=0$. Consecutive transverse changes are bounded by $(2D/n+1/32)w+1$. Links can therefore be tested with both stations in a unit window of radius $w_j$ about a suitable center in the unscaled moving coordinate. More explicitly group the two endpoints into cells of length $w/16$ on a fixed grid, using representatives within $w/16$ of the actual values, clipped to $[-W_T,W_T]$ if necessary. Use the target at the beginning of the link in (CL3) with representative endpoints as the link center. The endpoints of the actual rounded link are within $w_j$ of this center. There are at most $C D^2$ pairs of endpoint cells.

When using a union bound over the possible links of a **single index** $j$ on one route, only $C D$ windows are necessary. The unrounded starting targets vary in an interval of length $2W_T$ plus a fixed translation. Use a grid of spacing $w/8$ on this interval, adding a nearest grid point at each end. The two endpoints of any actual link again fit in a unit window centered at a grid point. When simultaneous independence of different routes is needed, we use the first construction with fixed representatives instead.

For a sequence of link tests using confinement widths $b_j$ in the link units, require the testing strips to be contained in $|y|\le B W_T$. The variables tested on a link have exactly the law used in $p_{b_j}$ for that time and choice of origin. On different links they are independent for deterministic choices of the centers because the charged layers are disjoint. On one link, tests in disjoint strips are independent because the charged sites are disjoint. A successful test at threshold $u$ supplies paths of score at least $-u A_{t_j}$ between all the required stations of that window. In particular the paths can be joined at their specified rounded intermediate stations without any endpoint cost.

## 2. The limiting error at large widths

We prove for every fixed $a>0$ that
$$
                          \rho(B)\le C_a B^{-a}.         \tag{CL4}
$$
Suppose this is known at some $a>1$, initially $a=p/2$. We improve the exponent. Take $B$ large, $n=\lceil B\rceil$, $H=n$, and $M\ge2$ routes at equally spaced $a_i=i/(32M)$, $1\le i\le M$. Put $s_j=\min(j,n+1-j)$ and $m=\lceil B^\delta\rceil$ with $0<\delta<1$ to be chosen. Call the links with $s_j\le m$ outer, and the others interior. Their centers in either construction are within $B W_T/3$ of the macro center for all sufficiently large $B$, since $H\le B+1$ and $D\to\infty$ uniformly by (CL2).

On the outer links allow confinement width $b_j=c_0 B D$ in link units, with $c_0=1/(8C_0)$. On interior links allow $b_j=s_j/(512 M C_0)$, increasing $B$ so these are all at least four. These choices give contained strips. For fixed representative endpoints, on the same interior link the centers for two routes are separated by at least $(s_j-1)w/(32M)$, because $h_{j-1}\ge s_j-1$. Their testing strips are therefore disjoint.

Consider $Y_T^B>z$. For each route from a pair witnessing the event there must be a failed link test at threshold $z/n$ since the time scale ratios in (CL2) are at most one. For the outer links we may simply charge the event of failure for any of the $O_M(mD)$ tests in the single-index covering. If none of these fail, for some pair of representative endpoints every route must have an interior failure. For this pair of representatives the collections of interior tests are independent across the routes by §1 and the separation. Consequently this second probability is bounded by
$$
                     C D^2\left(\sum_{s_j>m}p_{b_j}(z/n)\right)^M.
$$
There is no assertion of independence after conditioning on any outer tests.

Pass to the supremum over the data and then $z\to\infty$. In the outer part with $D$ variable use the dyadic ranges $d_0\le D<2d_0$ allowed by (CL2). In each range bound the probability by $C_M m d_0 p_{c_0 B d_0}(z/n)$. There are finitely many ranges at fixed $B$, so the supremum of these bounds has limit at most the largest of their limits. The bounded times omitted in §1 give zero. By the assumption at exponent $a$ the outer cost is at most
$$
                    C_{a,M} m B^{-a} n^{-\xi(a-1)} .
$$
In the interior part use $D\le Cn$ and the sum of $C_{a,M}s_j^{-a}$ at $s_j>m$. We have proved
$$
       \rho(B)\le C_{a,M}
              \left(B^{-a+\delta-\xi(a-1)}
                       + B^{2-M\delta(a-1)}\right).       \tag{CL5}
$$
Take $\delta=\min(1/2,\xi(a-1)/2)$ and then $M$ large. This improves $a$ by at least $\xi(a-1)/2$. Constants for smaller $B$ are harmless by $\rho\le1$. Iterating gives (CL4).

## 3. A fixed strip suffices

We now fix a sufficiently large $B$ and take $n=\lceil B^P\rceil$ with fixed $P>1$ sufficiently large. Use two routes, $a_1=-1/32,a_2=1/32$, and take $H=\lceil 128 C_0 B\rceil$ in (CL3). The outer links now have $s_j\le H+1$. Test **all** links with width $B$ in their own units. Since $D$ is large by (CL2), every testing strip is contained in the original one. Indeed the distance of each center from the original center is at most $W_T+(H/32+1)w$, and the link strip adds at most $C_0 B w$. At each interior link the two centers in the same pair of endpoint cells have separation $H w/16>2 C_0 B w$. Hence interior failures on different routes are independent for those representatives. The conditions include $2(H+1)<n$ by increasing $B$.

Set
$$
                 L=\sqrt{D/C_0}/2,\qquad L'=2n .
$$
If the sum of the normalized link costs weighted by $A_{t_j}/A_T$ exceeds $z$ on a route, either one exceeds $L z$ in its own units or two exceed $z/L'$ there. In fact with only one term exceeding $z/L'$ and none above $Lz$, that one contributes at most $z/2$ and the remainder at most $z/2$. For $Y_T^B>z$ both routes must give such excessive cost for the witnessing endpoint pair. We obtain two types of charges.

* One outer test exceeds $L z$. We use the single-index covering, taking at most $C B D$ tests.
* Two independent tests exceed $z/L'$. For this claim use the representatives for interior links and assign a single-index grid window by the actual targets for outer links. If an outer test exceeds $Lz$ it has already been charged. Otherwise a route with two moderate failures gives disjoint link times. If neither has two such failures, each has an interior failure above $Lz$, and the two are independent for the fixed representatives. Take a union over all possible choices, restricting to pairs having these deterministic independence properties. There are at most $C n^6$ pairs since $n D^2\le C n^3$ bounds the total number of tests up to a fixed factor. Representatives and actual targets need not be selected probabilistically before the weights are drawn.

Take $P$ so that $\xi P((r-\tau)/2-1)>1$. Then by increasing $B$ the first charge has coefficient
$$
                     C B D L^{-r} D^{\tau/2}\le1/4                   \tag{CL6}
$$
uniformly in all data, and $L>1$. Use (CL4) at sufficiently large fixed exponent, then take $B$ large and fix it, so that for some $z_0\ge1$ we have
$$
                   C n^6(L')^r p_B(z_0)\le 1/4 .          \tag{CL7}
$$
Here the constants in the two counts are independent of $B$ and $P$, and the limit in (CL4) permits $z_0$ to depend on the chosen $B$.

For a fixed instance let $F_T(z)=\int_z^\infty r t^{r-1}\mathbb P(Y_T^B>t)\,dt$. We first prove $F_T(0)\le C_*$ by induction in duration. Take $C_*\ge 2(L' z_0)^r$, also large enough for the finite range of times where the subdivision requirements in §1 with this $n$ are not met, using the one-weight moment. For greater times integrate the preceding union bound above $L'z_0$. Use induction for the single large test. In an independent pair use induction for one and the bound $p_B(z_0)$ for the other. After scaling the integration variable, this gives
$$
      F_T(0)\le (L' z_0)^r+
       C_*\left[C B D L^{-r}+ C n^6 (L')^r p_B(z_0)\right]\le C_*.
$$
This proves the uniform $r$th moment estimate.

To sharpen it, use $F^{\rm sub}(z)$ for the maximum of $F_{t_j}(z)$ for the link tests of the subdivision, with each instance retaining its own time scale, center and label. From
$$
                \mathbb P\{Y_{t_j}^B>w\}\le
                  (1-2^{-r})^{-1} w^{-r} F_{t_j}(w/2)
$$
by the integral on $[w/2,w]$, the same union estimate gives for $z>0$
$$
 F_T(z)\le C B D L^{-r} F^{\rm sub}(Lz)
            + C_n z^{-r} F^{\rm sub}(z/(2L'))^2 .          \tag{CL9}
$$
Here the second term uses the tail bound just displayed at $w=z/L'$ for one test of each pair and the integrated bound above $z/L'$ for the other. The constant $C_n$ can absorb all fixed powers of $n,L'$ and $B$.

Choose $0<\eta\le1$ with $(2L')^\eta\le2$. We show by induction that
$$
               F_T(z)\le a\exp(-(z/Z)^\eta)+b A_T^{-\tau}
                          \quad(z\ge0).                    \tag{CL10}
$$
Take $a=e C_*$ and then $Z\ge1$ large. The bound is immediate up to $Z$. With $B,n$ already fixed choose $b$ sufficiently large for all durations in the initial finite range, by $F_T(0)\le C_*$. At larger times insert the bound for shorter times in (CL9). The first term costs at most a quarter of the proposed bound since $L\ge1$, $A_T/A_{t_j}\le\sqrt D$ and (CL6) holds. For the square in the second term, put
$$
                U=a\exp(-(z/(2L'Z))^\eta),\qquad
                V=b D^{\tau/2} A_T^{-\tau}.
$$
It is bounded by $\min(C_*,U+V)^2\le 4U^2+2C_* V$ by separating $U\ge V$ and $U<V$. Since $U^2\le a^2\exp(-(z/Z)^\eta)$ and $D\le C n$, choosing $Z$ sufficiently large gives at most half the proposed bound for the second term when $z>Z$. This choice is independent of $b$. This proves (CL10). Finally
$$
   \mathbb E[(Y_T^B)^r\mathbf1_{\{Y_T^B>z\}}]
                         \le (1-2^{-r})^{-1} F_T(z/2),
$$
since $F_T(z/2)=\mathbb E[((Y_T^B)^r-(z/2)^r)^+]$. This proves (CL1) with $B_*=B$.

## 4. Larger windows

For $J\ge1$ and $T\ge C J^{P_1}$ consider all endpoint pairs at the extreme cuts within $|y|\le J W_T$. With confinement to $|y|\le (J+C_1) W_T$, the maximum normalized negative cost $Y_{T,J}$ satisfies, for some $C,C_1,P_1$ and all $z\ge1$,
$$
                     \mathbb E\big[(Y_{T,J}/(C J^{P_1}))^r
                         \mathbf1_{\{Y_{T,J}> C J^{P_1} z\}}\big]
                                 \le C e^{-c z^\theta}+C A_T^{-\tau}.           \tag{CL8}
$$
To verify this take $n=\lceil C_2 J^{P_2}\rceil$ so large that $2J D/n\le1/8$ by (CL2), then take $T\ge C_3 n$ to meet all short-duration requirements. Use just the linear interpolation in (CL3), with no transverse offsets. All link tests have width $B_*$ in their own units and lie inside the stated strip for $C_1$ sufficiently large. At most $C n(1+JD)$ single-index windows are required. The cost of one route is bounded by $n$ times the largest tested cost. On exceeding $n b_1 z$ the largest tested cost exceeds $b_1 z$. Bound its $r$th power there by the sum of the $r$th powers of the tests exceeding $b_1 z$. Use (CL1), with $A_{t_j}^{-\tau}\le D^{\tau/2} A_T^{-\tau}$, and choose $b_1$ a polynomial in $J$ with $b_1^r\ge C n(1+JD)D^{\tau/2}$. Divide by $b_1^r$ and increase $P_1,C$ as needed. This gives (CL8), completing Theorem 1.
