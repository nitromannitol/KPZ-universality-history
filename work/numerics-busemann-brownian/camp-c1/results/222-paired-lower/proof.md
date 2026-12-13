# Lower connections with the two endpoint weights omitted

Use the full law hypotheses of [117](../117-limits/proof.md) and **(UM1)** on an open slope interval, with compact uniformity and scales as in [146](../146-confined-lower/proof.md). Take $5<r<6$ by lowering the moment if necessary. Write $y=i-vt$ with $v=v(d)$. For a station $z=(i,t)$ put
$$
      D_z=\max_{\sigma=\pm1}\min(\omega_z^-,\omega_{z+(\sigma,0)}^-).
$$
At the better of two adjacent weights, $D_z=\omega_z^-$. In all centering below subtract the plane $d\,\Delta i+b(d)\,\Delta t$ for the **whole** interval.

For two given cuts at distance $T$, a transverse center $y_*$ and a fixed $B\ge4$, take every pair $p,q$ in that order on these cuts with $|y-y_*|\le W_T$ at both. Let $Y_T^B$ now be the maximum over these pairs of the negative part of the best centered score divided by $A_T$, with the following conventions.
* Use paths confined to $|y-y_*|\le B W_T$.
* Sum the weights strictly between the two cuts and add $-D_q$ at the final cut.

In particular any lower bound applies also if both endpoint weights are simply omitted. For $U\ge1$ and fixed $J$ let $E_T^B(U)$ exclude pairs of **distinct** sites at distance at most $J$ (maximum norm of the two lattice coordinates) both with weight below $-U$, in the same strip on the $T$ layers after the initial cut through the final cut.

**Theorem 1.** Given $\epsilon>0$ there are $B,J,C,c,\theta,T_0$ fixed such that for $T\ge T_0$, $U\ge1$ and $z>0$,
$$
 \mathbb P\{Y_T^B>z,\ E_T^B(U)\}
     \le C\exp(-c w^\theta),\qquad
       w=\min\{z,z A_T/(U T^\epsilon)\}.                       \tag{PL9}
$$
There is no restriction on positive weights.

## 1. Two routes and the last cut

For $T$ sufficiently large the straight interpolation between any two admissible endpoints has steps with mean displacement strictly between zero and one. There are two paths disjoint except at the endpoints, both within a further three lattice units of the interpolated line. Indeed, writing $a\in(0,1)$ for its slope, at the intermediate steps $1\le l<T$ use the two displacements $\lfloor la\rfloor$ and $1+\lfloor la\rfloor$ from the starting station. The last increment to $Ta$ is respectively one or zero. Increase $T_0$ to ensure the strip contains both paths and to meet the lower time thresholds in 146. Take $B$ at least as large as in (CL1) there. The variables $Y_T^B$ are uniformly tight. For the original arriving scores this follows from (CL1). The change for a pair is at most $2|\omega_q|$ in absolute value and the maximum on the final unit window divided by $A_T$ is uniformly tight by $W_T=A_T^2$ and the moment assumption.

Apply the route construction in [195 §1](../195-cutoff-lower/proof.md), including (CL2)–(CL3) of 146. Take $B$ large and then $n$ sufficiently large fixed. With $t_j$ the link lengths, $u=W_{\lfloor T/n\rfloor}$, $D=W_T/u$, take $C_0$ as there with $W_{t_j}\le C_0 u$. Use the two routes with slopes $\pm1/32$ and $H=\lceil128 C_0 B\rceil$, joining each intermediate cut at the better of the nearest station to the target and its right neighbor. Both choices have rounding error at most two. The same fixed windows apply at large $T$. Indeed the unrounded transverse step is at most $(2D/n+1/32)u$, we can take $2D/n\le1/8$, and using the endpoint cells of length $u/16$ costs at most an additional $u/16$ for the representative targets. Each link fits the unit window at its representative starting target. Both strips of radius $B W_{t_j}$ are contained in the original strip since their centers are within $W_T+(H/32+1)u$ of the original center and $D\ge c n^\xi$. At each interior index $\min(j,n+1-j)>H+1$ the two strips for the given representatives are disjoint by separation $H u/16$. Every $D_q$ needed in a test depends only on the strip of that test by the gap from the unit window to its sides.

The sum of the best scores under the link conventions is at most the score attained for the macro pair by concatenation. Indeed at every intermediate join $-D_q=-\omega_q^-\le\omega_q$. The last charge is exactly the required one. Thus for
$$
              L=\tfrac12\sqrt{D/C_0},\qquad L'=2n ,
$$
a failure at $z$ requires on each route one tested cost above $Lz$ or at least two above $z/L'$ in link units. Otherwise, as $A_{t_j}/A_T\le\sqrt{C_0/D}\le1$, the sum costs at most $z$. A failure therefore gives a single outer test above $Lz$ or a pair of independent tests above $z/L'$ each. In the second alternative use different indices for two failures on one route, or a failure on each of the two interior routes. Deterministic tests at distinct indices use disjoint layers even with the final penalty. The other required independence follows from the disjoint strips. Take a union over the deterministic indices and representative cells before using any random join choices.

For $p_T(z;U)$ the supremum of the left side of (PL9) over centers and origins at the given slope, we have at sufficiently large $T$,
$$
 p_T(z;U)\le C_n\max_j p_{t_j}(Lz;U)
                 + C_n\left(\max_j p_{t_j}(z/L';U)\right)^2 .
                                                               \tag{PL10}
$$
The pair exclusions of the smaller tests are implied by the large one and are measurable on their own strips. No estimate conditional on the large exclusion was used.

Take $n$ sufficiently large that
$$
  w(t_j,Lz)\ge2w(T,z),\qquad w(t_j,z/L')\ge w(T,z)/K
$$
for a fixed $K\ge2$, suppressing $U$. The first follows from $L$ large and $L A_{t_j}/A_T\ge1/(2\sqrt{C_0})$, while $T/t_j\ge n/2$. The second follows from the bounded ratios. Choose $J$ so large as to cover the diameter of every tested strip over the bounded range $T_0\le T<T_1$ preceding the recursion, with $T_1$ fixed to ensure all links meet $T_0$ and the preceding requirements. Then on $E_T^B(U)$ the two disjoint paths of §1 allow a choice with all interior weights at least $-U$, and the final penalty is at most $U$. On this range $Y_T^B\le C T U/A_T$ there. The order of choices works since (PL10) holds for every $J$.

Choose $\theta>0$ with $2K^{-\theta}>1$, and take $a$ large enough that
$$
               C_n e^{-a(2^\theta-1)}+
                   C_n e^{-a(2K^{-\theta}-1)}\le1 .
$$
For $w_0\le w\le K w_0$, uniform tightness and $z\ge w$ give $p_T\le\exp(-a(w/w_0)^\theta)$ by choosing $w_0$ large. Increase $w_0$ so the event is impossible above this range at initial times. For $w>K w_0$ both shorter arguments are in $[w_0,\infty)$, and induction on $T$ in (PL10) gives the same bound by the last display. For $w<w_0$ insert a factor $e^a$. This proves (PL9).

## 2. Arbitrary cuts around a possible center

Use the levels, $k,N,t_*$, exact-shear cells, $s,X$ and the ordinary product law in [218](../218-positive-frequency/proof.md), with $0<g<1/4$, $0<b<g/2$. Take any fixed $\chi_0\in(0,1/16)$ small enough for (PF2) there and consider **all** its possible center vertices $O$. At its cell on a level $j$ of (PF1) put $T=2^j$, $W=W_T$, $A=A_T$. Take $C_0'\ge4$, $0<c_1\le1$, $B_1\ge2$ fixed. Permit finitely many fixed translates $x=X-x_0$ and either the original weights or an independent product redraw on any one deterministic subset of the cell's fresh box (chosen per cell). We can also use the true vertex rather than the cell center as coordinate origin in the tests on original weights. Let $u_0=k^{1/3}$.

**Corollary 2.** For every $\eta,\delta>0$ there are $B_2,C_2$ fixed such that except with probability $O(k^{-c})$ for some $c>0$, simultaneously at all these centers, on all but $\eta N$ levels, the following property holds in original weights and has probability at least $1-\delta$ in a redraw given its exterior. Between **any** two stations $p,q$ in $|x|\le B_1$, $|s|\le C_0'T$ with time difference at least $c_1 T$ in that order there is a connection in $|x|\le B_2$ of centered score
$$
     \sum_{\mathrm{strictly\ internal}}\omega_z-
       d\,\Delta i-b(d)\,\Delta t-D_q\ \ge -C_2 A .           \tag{PL11}
$$
One can impose the test with a common exterior also for finitely many independent-draw specifications. In particular the cost for an arriving link with $\omega_q\ge -u_0$ is bounded by $C_2 A+u_0$.

Here is the frequency argument. In $|y|\le 10 k^{1+\chi_0}$ and ages up to $4 t_* k^{\chi_0/4}$ impose the pair exclusion with $U=u_0$ and the fixed $J$ of Theorem 1. Since $t_*\le Ck^2$ its failure costs at most
$$
                C_J k^{3+5\chi_0/4-2r/3}=O(k^{-c}).
$$
The probability at any single site in this region that $D_z>u_0$ is covered as well on interior sites. For the redrawn arrays, pairs of two fresh sites cost the same small bound. For mixed pairs, bound the total number of original sites below $-u_0$ throughout by $k^{3+5\chi_0/4-r/3+\epsilon_0}$ with probability loss $O(k^{-\epsilon_0})$ by Markov, where $\epsilon_0>0$ is sufficiently small. At any fixed exterior arising from such an array, there are at most $C_J$ times this number of possible mixed pairs needing a fresh low site. A union bound gives $o(1)$ for every redraw, uniformly in the subset. These are bounds on the conditional product probabilities for each cell separately.

Fix $g<g'<1/3$ and a dyadic $n_0=2^{m_0}\le t_* k^{-g'}<2n_0$. For $n_0\le u\le C t_*$,
$$
          A_u\ge c k^{(1-g')/2}\ge u^\epsilon u_0
$$
at large $k$ for sufficiently small $\epsilon>0$, by monotonicity of $W_t/t$. Thus by (PL9) each lower test with its **own** pair exclusion has failure probability at most $C\exp(-c z^\theta)$ at normalized cost $z$, paying only for failure with the exclusion satisfied. Write $F_l=A_{2^l}$, $w_l=W_{2^l}$. For the lower tests use centers on a transverse grid of spacing $W_u/4$ about each translated origin. Only windows and strips within the displayed large region are needed since (PF2) holds, $W\le k$, and $\chi_0/4<b$ as in 218. Within this region all cut pairs with duration $[n_0,4n_0]$ and all tested windows and center choices number at most a fixed polynomial. Take $z=(\log k)^P$ with $P\theta>2$. The failures of these tests with their pair exclusions, or conditional failure probabilities for such tests above $\delta/4$ on a redraw for their union at any cell, cost less than any inverse power in all, by Markov and a polynomial union. Only the localized events with their own pair exclusions are being tested before conditioning.

For each possible $O$ use [196 §3](../196-slab-tests/proof.md) with $m\ge m_0$ the dyadic annulus index in time relative to $O$, the two central blocks assigned to $m_0$. The intervals on both sides have extreme distances $2^m,2^{m+1}$ from $O$'s time, with the central blocks going from zero to distance $n_0$. Use the groups $m\le j+C_3$ with $C_3$ fixed large enough for the required time range. These groups are disjoint in charged layers for distinct $m$. In a group take all dyadic subblocks of lengths $2^l$ down to $n_0$, and on each take the grid of lower tests at threshold
$$
          Z_0\,2^{\alpha|j-m|}(1+m-l+\log(2+|h|))^P
$$
with grid index $h$ and $0<\alpha<\xi/4$ from (G2). Summing over $h,l$ and at most $4\cdot2^{m-l}$ subblocks per length gives probability at most $C\exp(-c(Z_0 2^{\alpha |j-m|})^{\theta'})$ for some $\theta'>0$ for any such failure at $(m,j)$. Include the failure to have conditional probability at most $c'\delta/(1+|j-m|)^2$ of their union on a redraw, with $c'$ chosen to sum to at most $\delta/4$. Markov preserves the displayed bound with adjusted constants. The combined event still depends only on the charged layers of group $m$. In each group count zero if there is no failure and otherwise one plus the largest $|j-m|$ of a failure. These counts are independent, have exponential moments at each fixed parameter tending to one uniformly as $Z_0$ increases, and their sum times two bounds the number of lost levels. There are $O(N)$ groups. Exponential Markov with a large fixed parameter and then sufficiently large $Z_0$ pays for the polynomial count of all possible $O$ at the desired loss. We may decrease the separate allowances for any fixed finite collection. On the remaining levels restore the pair exclusion by the preceding estimates, with the remaining allowance for the redraw.

Finally connect $p,q$ as in [196 §5](../196-slab-tests/proof.md), choosing lengths in $[n_0,2n_0]$ at each end to reach the relative grid, decomposing the rest into maximal dyadic subblocks inside the annuli and subdividing further to lengths at most $\lambda T$, for $\lambda>0$ sufficiently small fixed. This leaves a bounded number of links per length apart from the two end lengths. Indeed each partial annulus interval has at most two maximal subblocks per length, there are only two partial ends, and each full annulus contributes its own length before subdivision. Join at the better of the nearest station to the linear interpolation in $y$ and its right neighbor, retaining the two prescribed endpoints. The transverse change on a length $u$ link is at most $C_{B_1,c_1} (u/T)W+4\le W_u/2$ by (G2) for small $\lambda$ and large $k$. Both stations fit one test. The end links cost $O((\log k)^P A_{4n_0}/A)=o(1)$ in full units since $n_0/T\le k^{g-g'}$. On all other links $|h|\le C_{B_1}(1+W/w_l)$, and the sum of costs in those units is bounded by a constant times
$$
      Z_0\sum_{l\le j}2^{-(\xi/2-\alpha)(j-l)}(1+j-l)^P<\infty
$$
by (G2). Every strip lies inside a fixed enlargement. Concatenation as in §1 proves (PL11). $\square$
