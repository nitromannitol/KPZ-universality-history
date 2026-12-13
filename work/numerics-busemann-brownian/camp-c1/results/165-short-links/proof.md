# Short links and spatial comparison from one side of a time

Assume (UM1) and the moment and upper-atom hypotheses of [161](../161-conditional-motion/proof.md). Use the arriving notation $R_d,K,A=A_T,W=W_T,v=v(d)$ and $x=(i-vt-c_*)/W$, allowing any compact of slopes inside the given open set. Time in the limiting parameter is in $[0,1]$, with cut $s$ taken at $\lfloor sT\rfloor$. For integer $B\ge1$ let
$$
       P_T(B;s,t)=A^{-1}\max\{\omega(i,l)^+: |x(i,l)|\le B,\
                       \lfloor sT\rfloor<l\le\lfloor tT\rfloor\}
$$
with empty maximum zero. We do not assume this vanishes on the full rectangle. The useful fact is that every sequence of disjoint intervals has maxima tending to zero in the limits used below.

## 1. Short time and positive weights

**Proposition 1.** Take $0<\gamma\le\xi$ with $\xi$ from (G2) of [96](../96-geometry/proof.md), as established in [139](../139-one-moment/proof.md). Take $M$ large, $1\le M\le T$, $n=\lceil T/M\rceil$. Suppose $e$ is any deterministic slope in a fixed compact enlargement with
$$
       M^{-P}\le W_n(e)/W\le C M^{-\gamma},\qquad
                         n|v(e)-v|\le C W                    \tag{SL1}
$$
for fixed finite $P,C$. There exist small $\eta,\delta>0$ such that except with probability at most $C_B M^{-\delta}$, every piece $\pi$ of length at most $2n$ contained in $|x|\le B$ satisfies
$$
   R_e(\pi)/A+c\,\frac{A}{A_n(e)}\operatorname{diam}_{x_e}\pi
               \le M^{-\eta}+A^{-1}\max_{z\in\pi}\omega_z^+ ,
             \qquad x_e=(i-v(e)t-c_*)/W .                   \tag{SL2}
$$
The maximum over $\pi$ uses only the charged sites. For $e=d$ condition (SL1) holds by (G2), changing the lower power if necessary. In particular if the score is bounded below in $A$ units and $P_T(B;0,1)$ is bounded, then for $e=d$ the transverse diameter is at most a constant times $M^{-\xi/2}$.

**Proof.** For $0<\eta$ small, and $M$ as stated,
$$
           T W\,\mathbb P(\omega>A M^{-2\eta})
                                     \le C M^{2\eta(4+\beta)}.       \tag{SL3}
$$
Indeed use (FM11) of [160](../160-four-plus/proof.md) and (UM2) at $1/A$ and $M^{2\eta}/A$. The latter radius is small at large $T$ since $A\ge c T^{1/4}$. Cover the times by $O(M)$ overlapping intervals of length at most $4n$, each possible piece contained in one. One can use intervals starting at multiples of $n$ and add unused independent layers to reach length $4n$ at the last ones. The probability that any such interval contains two distinct weights in the window above this threshold is at most $C_B M^{-1+4\eta(4+\beta)}$, by independence and at most $C_B nW$ relevant sites per interval. Choose $\eta$ small so the exponent is negative.

In any interval write $F=A_{4n}(e)$ and $w=F^2$. Use moving bins of width $w$ in the $e$ frame. There are only $C_B M^P$ bins intersecting the original window on this interval by (SL1) and (G2). At a given starting bin apply (GT4) in [164](../164-grid-travel/proof.md) in $F,w$ units to all pieces starting there. The variable $U_b$ there has uniform exponential tail after fixing a sufficiently large cutoff $D$. Write
$$
              y=M^{-\eta} A/F,\qquad b_*=M^{-2\eta} A/F .
$$
Decrease $\eta$ further to have $2\eta<\gamma/2$, so $b_*\to\infty$ and $y/b_*=M^\eta$. Require $U_b\le y/4$. For each integer $J\ge1$ consider all vertices in bins within $J+2$ of this bin in the interval. The sum of expectations of
$$
                   V_z=(\omega_z/F-D)^+\mathbf1_{\{\omega_z/F\le b_*\}}
$$
is at most $C J D^{-3}$ by (PP1) of [145](../145-power-passage/proof.md) and volume at most $C J n w$. As $0\le V_z\le b_*$, the log moment generating function of their sum at $1/b_*$ is at most $(\exp(1)-1) C J D^{-3}/b_*$. Taking $D$ large, the chance that this sum exceeds $y/4+(c_0/4)J$ is at most $\exp(-c(y+J)/b_*)$, where $c_0$ is in (GT4). Sum this bound over $J$, bins and intervals. The extra factor $1+b_*$ is polynomial in $M$ by (SL1), so the total exceptional probability from these tests and $U_b$ is smaller than any inverse power of $M$.

For each path choose $J$ one more than the integer part of its transverse diameter in $w$ units. All its charged sites are among those tested. Except for at most one weight they contribute at most the sum just bounded, and that one contributes at most the maximum on the path divided by $F$. Absorb the constant rounding error into $y$ and retain half the diameter penalty. After multiplying by $F/A$, the diameter coefficient in $W$ units is a constant times $A/F\asymp A/A_n(e)$. This proves (SL2). $\square$

We record two immediate consequences for $e=d$.

* The maximum $P_T(B;0,1)$ is tight with tail at most $C_B z^{-4-\alpha}$ for $z\ge1$, by (PP1). For paths of score at least $-B A$ and one endpoint at $|x|\le B$, confinement to a larger fixed window has probability arbitrarily close to one by (PP2). For paths with both endpoints there, on this event the two complementary pieces to any subpiece have scores bounded above simultaneously in $A$ units in probability, using (PP2) at their outer endpoints. Thus all the subpiece scores are bounded below in these units. Applying (SL2) with $M$ dyadic gives a tight common modulus of continuity of these paths in space scaled by $W$ as functions of time scaled by $T$. In detail sum the failure bounds over dyadic $M\ge M_0$ through $T$ and use the nearest smaller dyadic $M$ to $T/l$ for a duration $l\ge1$. Linear interpolation at smaller separations respects the same power after decreasing it below one.
* Suppose a deterministic sequence of $T$ tends to infinity with labels and origins as permitted. The normalized kernels at every dyadic cut pair, interpolated in space, are jointly tight on compact spatial sets by (CM2) of 161 and (G2). As in [100 §2](../100-separation/proof.md), set inaccessible values to zero for this interpolation, since eventually every pair in any fixed compact for fixed distinct cuts is accessible. Use the product over countably many cut pairs and local uniform convergence on $\mathbb R^2$. Include also $P_T(B;s,t)$ for all positive integer $B$ and dyadic $s<t$, which are jointly tight on the countable product. Take any subsequential limit denoted $\mathcal K_{s,t},P(B;s,t)$. Almost surely for any $u\in[0,1]$ and any dyadic cut intervals lying strictly to one side of $u$ with both endpoints tending to $u$,
$$
                           P(B;s,t)\longrightarrow0.         \tag{SL4}
$$
Indeed for fixed $a>0$ the maximum number of disjoint intervals $(s,t]$ with $P_T(B;s,t)>a$ has bounded expectation depending only on $B,a$, by the expected number of weights above $a A$ and (SL3) or (FM11) at this fixed ratio. For finite sets of dyadic intervals the bound passes to the limit using open strict tests. Exhaust the intervals and take countably many $a\downarrow0$. Any violation has a subsequence of pairwise disjoint intervals since both endpoints tend to $u$ strictly from the same side. This proves the assertion simultaneously for all $u$.

## 2. A comparison at endpoints approaching a time

**Proposition 2.** In every limit just described the following holds almost surely. Fix positive integers $B,H_0$ and a dyadic cut $b$. If dyadic $s_i<b$ tend to $u<b$ strictly from above, $|x_i|,|x'_i|,|y_i|\le B$, $x_i-x'_i\to0$ and $\mathcal K_{s_i,b}(x_i,y_i)\ge-H_0$, then
$$
     \liminf_i\big(\mathcal K_{s_i,b}(x'_i,y_i)
                           -\mathcal K_{s_i,b}(x_i,y_i)\big)\ge0.    \tag{SL5}
$$
The statement is simultaneous in $u$ and the sequences. The same holds for changing the final station when the final dyadic cut tends to a time strictly from below with a fixed earlier cut. More generally the other cut can vary among dyadic cuts, provided the durations are bounded away from zero.

### The auxiliary velocities

Let $M$ be a large fixed power of two, with $T\to\infty$ first. Put $a_0=\xi/4$, decreasing $\xi$ below $1/2$ as needed. Choose two slopes $e$ with
$$
                 v(e)=v\pm M^{-a_0} W M/T .                 \tag{SL6}
$$
For each fixed $M$ at all sufficiently large $T$ this is possible within our enlargement, by continuity, strict monotonicity and (G2). For $h'=|e-d|$ and $D=h'A$, (UM2) gives
$$
 m(d,h')\asymp |v(e)-v|\asymp m(e,h'),\qquad
        c M^{(1-a_0)/\beta}\le D\le C M^{(1-a_0)/\alpha}.
$$
In fact the one-sided interval has comparable mass by a half-radius test. Compare its mass to $W/T=m(d,1/A)$ to get these powers. The time $U=(h')^{-2}/m(e,h')$ has $W_U(e)=W/D^2$. Thus $n/U\asymp D^2 M^{-a_0}$ for $n=\lceil T/M\rceil$. We may decrease $a_0$ further to ensure $a_0<2(1-a_0)/\beta$, so $n/U$ grows at least as a power of $M$. Then (G2) gives
$$
       M^{-P_1}\le W_n(e)/W\le C M^{-a_0} .
$$
Indeed the upper bound follows even using just the linear ratio power from $U$ to $n$. Also $n|v(e)-v|\le C M^{-a_0} W$. The two slopes meet (SL1) with $\gamma=a_0$. Use this choice in (SL2), also for $d$.

### Lower scores along the auxiliary lines

For a dyadic interval of length $1/M$ with arbitrary dyadic starting cut, consider a station pair on a line of velocity $v(e)$ rounded by at most one station at each end, in $|x|\le B+1$. We need an available connection with
$$
                            R_e/A\ge -C M^{-\eta_1},         \tag{SL7}
$$
staying in $|x|\le B+3$, for some $\eta_1>0$. We give the simultaneous probability statement precisely. For any finite collection of the dyadic intervals, at all stations in question and for both slopes the upper limiting failure probability as $T\to\infty$ is at most $C_{B,N}M^{-N}$ for every fixed $N$, independently of the finite collection.

Subdivide each such interval into the maximal standard dyadic intervals contained in it. There are at most two per scale, all of length $1/m$ for powers of two $m\ge M$, and finitely many for the given finite collection. Use the same straight line at the integer times $\lfloor sT\rfloor$ of the cuts, rounding the intermediate stations. For the duration of an individual dyadic link, its width $w_m$ at $e$ satisfies
$$
       c M^{-P_1}(m/M)^{-(1-\xi)}\le w_m/W
                   \le C M^{-a_0}(m/M)^{-\xi}\le C m^{-a_0}.
$$
Use (G2) with the bounded duration roundings for each fixed finite collection at sufficiently large $T$. The required station pairs on that link can be covered by $C_B(1+W/w_m)$ applications of (CL1) of [146](../146-confined-lower/proof.md), centering lines at a mesh of spacing at most $w_m/2$ on the first cut and using $w_m$ large for the rounding. They cover the prescribed endpoint pairs to within a unit window about each such line in its own units. By the confinement in (CL1) and (SL6), for large $M$ all connections stay within $|x|\le B+3$. Choose $0<\eta_1<a_0/2$. The ratio of the allowed cost $A m^{-\eta_1}$ to $\sqrt{w_m}$ grows at least as a positive power of $m$. The failure probability from (CL1) in the upper limit is therefore at most $C\exp(-c m^\theta)$ per test. Here the error in (CL1) involving $w_m$ tends to zero at every fixed $m$. Sum over the polynomial number of windows and the $m$ standard intervals at each scale, and then from $M$ up. Summing the costs along each line gives (SL7). This proves the finite-collection assertion, with the order of limits as stated.

### Exchange

We give the limiting argument at fixed integer $B,H_0$. For an additional integer $L>B+5$, use the following common requirements in the discrete arrays, with probability of failure tending to zero as $L\to\infty$ uniformly in large $T$.

* Every path of score at least $-(H_0+1)A$ with both endpoints in $|x|\le B+1$, between arbitrary cuts in the slab, stays in $|x|\le L-3$. Its subpieces have scores at least $-L A$.
* The maximum $P_T(L;0,1)$ is at most $L$.

The first follows by (PP2) at the two outer endpoints, using upper bounds for both complementary pieces. The second follows by (PP1) and a union over the window. Denote a common failure bound by $p_L\to0$.

Take dyadic $s<t$ with $t-s\ge 2/M$. Use discrete positions, including the new position, in $|x|\le B+1/2$. Suppose $K$ for the pair in question is at least $-(H_0+1)A$. Use any optimizer. The piece over $[s,s+1/M]$ has transverse diameter in $x$ at most $C L M^{-\xi/2}$ on the above requirements and (SL2) at $d$, using $A_n(d)/A\le C M^{-\xi/2}$. To change the starting position from $x_1$ to $x_1'$ with $|x_1-x_1'|< M^{-P_2}$, take a connecting path of (SL7) starting at $x_1'$ and directed across the old optimizer on that interval. That is, if the new position is to the left choose the plus sign in (SL6), and otherwise choose the minus sign. Its endpoint is displaced in $x$ by $\pm M^{-a_0}$ up to vanishing rounding, so for $P_2$ large, $M$ sufficiently large depending on $L$, then $T$ sufficiently large, the order is reversed. Equal starts need no comparison. Exchange at a meeting to obtain a path from the new start to the old final site and another path across just the short interval. The latter lies within $|x|\le L$ and has $R_e/A$ bounded from above by $M^{-\eta}+P_T(L;s,s+1/M)$ by (SL2). In the exchange, the different initial sites cost at most $D |x_1-x'_1|$ when returning from the plane at $e$ to the plane at $d$. Therefore the change of the full normalized kernel is bounded below by
$$
            -C M^{-\eta_2}-P_T(L;s,s+1/M)                 \tag{SL8}
$$
for $\eta_2>0$ fixed, by $D\le C M^{(1-a_0)/\alpha}$ and the choice of $P_2$. For the final station use $[t-1/M,t]$ and the connecting path ending at the new site with its start on the opposite side. Its departure station is prescribed by the same nominal line calculation. The resulting comparison has $P_T(L;t-1/M,t)$ on the right. These exchanges use arriving scores throughout.

For clarity, pass to the limit as follows. Choose $M_0$ a large power of two depending on $L$. For **any finite** collection of $M\ge M_0$, cut pairs and position comparisons as above, the probability of any failure has upper limit at most
$$
                         p_L+C_L M_0^{-\delta'}
$$
for some $\delta'>0$. The term $p_L$ is paid once. Use a dyadic sum of the (SL2) errors and (SL7) at each $M$. The resulting inequalities hold in the limit with this same exceptional bound simultaneously over all such comparisons, using threshold $-H_0$ on the normalized kernel and positions bounded by $B$. Indeed take an almost sure representation for convergence on compact sets at fixed dyadic pairs and simultaneous convergence of the maxima. If for some such positions a strict violation occurs, nearest lattice positions give a violation for all large $T$, with the extra unit in the discrete threshold and window and with strict endpoint-distance test. Thus Fatou applies at the level of the finite collection of cut pairs and scales with **all** spatial arguments. These events are measurable, for example by taking a countable union of closed tests with a fixed positive margin for each strict inequality on the compact of positions. Exhaust the countable cut pairs and scales. By taking $L$ large and then $M_0$ large we obtain an event of probability one on which some finite $L,M_0$ give all the limiting comparisons.

On this event, for any sequences of (SL5) choose dyadic $M_i\to\infty$ sufficiently slowly so that $|x_i-x'_i|<M_i^{-P_2}$ and the duration requirement holds. The intervals $[s_i,s_i+1/M_i]$ lie strictly above $u$ and both endpoints tend to $u$. Apply (SL4) in (SL8). The other endpoint case uses the intervals strictly below the meeting time. This proves Proposition 2. $\square$

This comparison does not assume continuity in time of the kernels or a uniform bound over all negative endpoint weights in the slab.
