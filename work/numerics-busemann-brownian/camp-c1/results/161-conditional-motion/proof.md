# Stationary paths, endpoint regularity and disjoint counts under one spatial moment

Keep the hypotheses and compact-slope conventions of [160](../160-four-plus/proof.md). In particular this result is **conditional on (UM1)** of [139](../139-one-moment/proof.md) on an open set, in addition to the absolute weight moment of order $r>5$ and the upper atom restriction. Fix
$$
      4<p<\min(4+2\alpha,r-1)
$$
as in (FM1), decreasing $\alpha$ below $1$ if needed. Write $A=A_T$, $W=W_T=A^2$, $x=(i-vt-c_*)/W$, $R=R_d$, $K=K^d$ and $Z=Z_d$ in the notation of [96 §1](../96-geometry/proof.md). Here $R$ charges arrivals, $Z$ is the centered stationary profile in that convention and $v=v(d)=-b'(d)$. Use (UM2) and (G1)–(G2) from 139. The constants are uniform in origins and the given compact. Powers denoted by $P$ are finite and may increase.

**Theorem 1.** The following bounds hold for a deterministic pair of cuts $T$ steps apart, taken at $0,T$.

1. For $L\ge1$ and $T\ge C L^P$, all endpoint pairs in $|x|\le L$ communicate. For any $2<q<\min(3,p/2)$,
$$
 \left\|\max_{i,j}|Z(j,T)-Z(i,0)|/A\right\|_q+
 \left\|\sup_\pi\big(\operatorname{diam}_x\pi+|R(\pi)|/A\big)\right\|_q
                      \le C_q L^P .                         \tag{CM1}
$$
The maximum uses these pairs. The supremum uses all stationary recovering paths ending at $|x|\le L$, with **no** initial restriction. For an end window of unit radius the path bound holds for every $T\ge1$.
2. For the same pairs there exist $\theta,\delta>0$ with
$$
 \mathbb P\left\{\max_{(i,j)\ne(i',j')}
     \frac{|K(i,j)-K(i',j')|}{A((|i-i'|+|j-j'|)/W)^\theta}
                     > C L^P u\right\}\le C u^{-\delta}
                         \quad(u\ge1).                     \tag{CM2}
$$
Also $\|\max |K(i,j)|/A\|_3\le C L^P$.
3. For fixed $F,L>0$, with probability bounded below by a positive constant depending on $F,L$, all full paths ending at $|x|\le L$ have score at most $-F A$. This holds for all sufficiently large $T$, and also with the window imposed at the start.
4. Each of the three counts in [96, Theorem 1](../96-geometry/proof.md) for $L\ge1$ has norm at most $C L^P$ at some order strictly above one. They count disjoint full paths with scores at least $-LA$ and both endpoints in the window, disjoint full geodesics with both endpoints there, and distinct stationary ancestors at time zero for the final window, respectively. In the third case take the lower maximizing parent at every tie. Consequently
$$
 \mathbb P(\tau_k>T)\le C k/W,\qquad
 \mathbb P(\tau_k\le T)\le C_q(W/k)^q                       \tag{CM3}
$$
for two selected paths from stations $k\ge1$ apart, where $\tau_k$ is first meeting age. For any intervals $I,J$ in the two respective windows with $T\ge C L^P$,
$$
 \mathbb P\{K(i,j)\ne a(i)+b'(j)\text{ as a matrix for any }a,b'\}
                      \le C L^P\max(\# I,\# J)/W            \tag{CM4}
$$
on $I\times J$. Here $b'$ in the matrix notation denotes a function of the station.

These estimates use moments of finite orders. The modulus (CM2) is spatial and does not take a maximum over pairs of times. The path diameter in (CM1) does include all intermediate times.

## 1. Matching the travel and score parameters

We establish a family of good events with a parameter $D$, on which the cost of counting the paths is controlled at the same power scale as the tail probability. For sufficiently large $T$ and
$$
       D_0\le D\le c_0 A,\quad h=D/A,\quad
       B=\frac{T m(d,h)}{W},\quad Y=BD,\quad z=D\sqrt B
                                                        \tag{CM5}
$$
use $D_0$ large and $c_0$ small fixed. We have $1\le B$, $cD^\alpha\le B\le C D^\beta$, and bounded ratios of $B,Y,z$ at consecutive dyadic $D$. Moreover $B W h=YA$, $B W h^2=z^2$, $B,Y\le z^2$. Take $T\ge C L^P$ and enlarge $P$ as needed. We claim that except with probability at most
$$
                           C L^P z^{-p},                    \tag{CM6}
$$
every path of the three families in the theorem, including all stationary recovering paths for the third family, satisfies
$$
            \operatorname{diam}_x\pi\le C B,\qquad
                         |R(\pi)|\le C Y A .                \tag{CM7}
$$
In the first family we may omit the initial window.

First, except with probability $C L z^{-4-2\alpha}$ we have, for all paths ending at $|x|\le L$,
$$
            R(\pi)\le C Y A-c h W\operatorname{diam}_x\pi .  \tag{CM8}
$$
It suffices to use end windows of unit radius. In (FM3) of 160 take $k=\lceil BW\rceil$, the parameter there equal to $10h\sqrt k\asymp z$, and $u=10hk\asymp YA$. Take $c_0$ small enough for this use. In particular $T\asymp k/m(d,h)$. We detail the diameter penalty. For diameter at most $C_1B$ use (FM5) and increase $C$ in (CM8). For diameters in $(C_1 JB,2C_1 JB]$, $J=1,2,4,\ldots$, split the path at a station farthest transversely from its end. On each part use $e=d+h$ or $d-h$ to obtain
$$
      R_e\ge R+h|\Delta i-v\Delta t|-h m(d,h)\Delta t .
$$
The sum of the two absolute displacements is at least half the physical transverse diameter. Thus for $c$ sufficiently small and $C_1$ large a violation of (CM8) forces one part to score at least $c'J u$ at its chosen $e$, in a strip of width $C_2 J k$ about the original line. The bounds (FM7)–(FM12) for that strip in 160 give probability at most
$$
         C_N(Jz)^{-N}+C J^{-3-\alpha} z^{-4-2\alpha}
$$
for arbitrarily large fixed $N$. They apply with $l=d$ and the two choices of $e$, and with a slightly smaller strict threshold. Sum in $J$. This proves (CM8).

For ordinary geodesics use (CL8) of [146](../146-confined-lower/proof.md) for the lower bound $K\ge-YA$ at cost $C L^P Y^{-r}\le C L^P z^{-p}$. For the score-restricted paths take $Y\ge L$, losing nothing since otherwise the bound in (CM6) can be taken at least one. In either case (CM8) implies (CM7).

For stationary paths again use a unit end window and take $i_0$ nearest its nominal center at time zero. By the unit or slightly enlarged version of (CL8), every output $j$ there satisfies
$$
                          Z(j,T)-Z(i_0,0)\ge -Y A
$$
with the same probability estimate, by testing from $i_0$. By (FM2) the initial profile satisfies
$$
 |Z(i,0)-Z(i_0,0)|\le Y A+(c/2)h|i-i_0|
                              \qquad(i\in\mathbb Z)
$$
except with probability $C z^{-p}$. Indeed the inner interval of radius $BW$ has scale $\sqrt B A$, and $Y/\sqrt B=z$. On the successive dyadic shells of radii $2^j BW$ the ratios to that shell's square-root scale are at least $c'2^{j/2} z$. For a winner from $i$ we have $|i-i_0|\le W(\operatorname{diam}_x\pi+2)$. Combine the two lower estimates with stationary equality and (CM8) to obtain (CM7) for every winner. A cover by $O(L)$ translates proves (CM6).

For the full moment claim (CM1) we give a direct bound which includes events beyond the range of $D$. Use a unit end window with center as before. By (PP2) of [145](../145-power-passage/proof.md) and (CL8) there are nonnegative random variables $U,V$ of bounded third moment with
$$
  R(\pi)/A\le U-\kappa\operatorname{diam}_x\pi,\qquad
                  Z(j,T)-Z(i_0,0)\ge -VA
$$
for all paths into that window and all its outputs. The variable
$$
        E=\sup_i\big(|Z(i,0)-Z(i_0,0)|/A-(\kappa/2)|i-i_0|/W\big)
$$
has bounded $q$th moment. For $t\ge1$, start with radius $t W$ and sum (FM2) on the successive doubled radii, obtaining $\mathbb P(E>t)\le C t^{-p/2}$. By stationary equality
$$
    -V\le [Z(j,T)-Z(i_0,0)]/A
                \le E+\kappa+U-(\kappa/2)\operatorname{diam}_x\pi
$$
for each recovering path into $j$. The same estimates bound $|R(\pi)|/A$ by $C(1+E+U+V)$. For a bounded range of $T$ one can instead use the finitely many weights in the cones, and (FM2) at the initial cut. Cover the larger window as above and use (FM2) across the initial window to finish (CM1).

## 2. Spatial modulus at the two cuts

The absolute bound on $K$ follows from (PP2) and (CL8), by a cover for the upper bound. Communication follows from (G2) and the compact interior range of velocities. We record a convenient form of the spatial estimate at any one cut $s$ for labels $e$ in a fixed enlargement. For $0<\theta<1/2-1/p$,
$$
 \left\|\max_{i\ne j}
 \frac{|Z_e(i,s)-Z_e(j,s)|}{A(|i-j|/W)^\theta}\right\|_p
                  \le C L^P                               \tag{CM9}
$$
on an interval of length at most $2LW+2$. Indeed round the length up to a power of two, and at dyadic depth $n$ the largest consecutive increment of that mesh has norm at most $C \sqrt{LW}2^{-n(1/2-1/p)}$ by (FM2). Cover any subinterval by disjoint dyadic intervals, with at most two of each size, all of length at most its own. Dividing each term by the corresponding normalized length to power $\theta$ and summing gives (CM9).

At $e=d\pm D/A$ as in (CM5), write $q_*=|v(e)-v|$. Then
$$
   q_* T\asymp B W,\qquad W_T(e)/(q_* T)\le C (BD^2)^{-\xi}.
                                                           \tag{CM10}
$$
The intervening one-sided interval has comparable mass to the full interval by (UM2) at its midpoint and by inclusion. Also $m(e,h)\asymp m(d,h)$. At $U=h^{-2}/m(e,h)$, $W_U(e)=h^{-2}$ and $T/U\asymp BD^2$, so (G2) proves the second inequality.

Take $w=L u$ for $u\ge1$, $D=(C_3 w)^{P_3}$ with constants large enough that $q_* T\ge 10 L W$ and $W_T(e)/(q_* T)\le c/w$ at both slopes, and first suppose $T\ge C w^{P_4}$ for a sufficiently large $P_4$ so $D\le c_0 A$. For $v(e)>v$ the stationary path from the rightmost output in the window starts to the left of the input window except with probability $C w^{-q}$ by (CM1) for a unit window centered on its own characteristic. By order all selected paths from that output interval start to the left on this event. For $v(e)<v$ apply the reverse order to the leftmost output. For $j_1<j_2$, crossing the path from $j_2$ at the faster velocity with a geodesic to $j_1$ from a given $i$ and exchanging at the meeting gives
$$
 K(i,j_2)-K(i,j_1)\ge Z_e(j_2,T)-Z_e(j_1,T)+(e-d)(j_2-j_1).
$$
The path from $j_1$ at the slower velocity gives the upper bound. This follows by keeping the stationary input value at its original station in the exchanged comparison, with the common centering plane subtracted. By (CM9) at the two slopes the quotient in (CM2) for fixed $i$ is bounded by $C w^P$ outside probability $C w^{-q}$, since the tilt error divided by $A$ is $D|j_2-j_1|/W$.

Under $(i,t)\mapsto(-i,T-t)$ a path still has the same types of steps and the same station displacement. The reversed arriving score differs by the two endpoint weights. Apply the last argument in the reversed environment. The largest absolute such weight over the two windows has $r$th norm at most $C (LW)^{1/r}$, and $A W^{-\theta}\ge W^{1/r}$ by the choice of $\theta$ (here $p<r$). This handles the first station and hence both. If $C L^P\le T<C w^{P_4}$, retaining the threshold for communication, a crude bound by $C T$ times one plus the largest absolute weight in the finite cones has $r$th norm polynomial in $w$. The factor $W^\theta/A$ is bounded. Increasing the power of $w$ thus gives the same failure bound. Reparametrizing $u$ by a fixed positive power proves (CM2).

## 3. Strict losses

Here we follow [96 §4](../96-geometry/proof.md), verifying the needed integrability and reversal. For prescribed output $j$, let $U_j=\max_i K(i,j)$, and let $i_0$ be nearest $j-vT$. The normalized maximum $U_j/A$ has bounded second moment by (PP2) and (CL8). For $i_1,i_2$ nearest $i_0\pm W$, with probability at least $1/2$,
$$
          K(i_1,j),K(i_2,j)\ge -C_4 A,\qquad U_j\le C_4 A
$$
for fixed $C_4$, by the same estimates. Choose a maximizer $i_*$ of $U_j$ using only the slab data. Conditional on these data the expected stationary change $Z(j,T)-Z(i_0,0)$ is at least $U_j$ by independence of the initial differences and their zero means. On the displayed event choose one of $i_1,i_2$ at distance at least $W/2$ from $i_*$. By (D3) as established in 139 §1, its initial centered difference from $i_*$ exceeds $(2C_4+1)A$ with conditional probability at least $\eta>0$, using either sign. This gives an additional gain of at least $A$ on success. Since the unconditional mean stationary change vanishes, $\mathbb E U_j\le-\eta A/2$. The second moment bound and Cauchy–Schwarz give $\mathbb P(U_j\le-4\gamma A)\ge2\eta'$ for fixed $\gamma,\eta'>0$.

Take the window of radius $W$ about this end. By (PP2), except with probability $\eta'/2$, no path of score at least $-4\gamma A$ to this window can come from outside a fixed larger initial window. In these two windows use (CM2) with sufficiently large fixed prefactor at further failure cost $\eta'/2$. Thus all ends within $\rho W$ of $j$ have maxima at most $-3\gamma A$ with probability at least $\eta'$, choosing $\rho$ small. Cover a window of radius $LW$ by a bounded number depending on $L$ of these intervals. The loss events are decreasing in the independent weights, so positive association gives a common positive lower bound depending on $L$. Reversal needs all possible endpoints of these paths. At the two cuts there are at most $C_L T$ such sites. The probability that the endpoint correction exceeds $\gamma A$ on any path is at most $C_L T A^{-r}=o(1)$ since $A\ge c T^{1/4}$. Thus with a fixed threshold $\gamma$ independent of $L$ the loss is available in both directions.

For the desired $F$, require also $R/A\le C_L-\kappa\operatorname{diam}_x$ for the full paths in question, with probability at least $1/2$ by (PP2). This forces the desired loss if the path leaves a fixed larger window $|x|\le L'$. Divide the time into $n$ nearly equal integer intervals. Their scales satisfy $\sum A_{t_i}\ge c n^{(1+\xi)/2} A$ by (G2). Choose $n$ large and fixed so $\gamma\sum A_{t_i}\ge F A$. Require the loss at rate $\gamma$ on each interval for paths ending in $|x|\le L'$ in original units, a bounded window in its own units by (G2). Intersect these decreasing events with the diameter event by positive association. This proves part 3 for sufficiently large $T$.

## 4. Counting by adding the scores

For an interval of duration $t$ sufficiently large and an end bin of width $W_t$ in station units, let $M$ count the maximum number of vertex-disjoint paths across it with endpoint in the bin and score at least $-A_t$. Initial stations are free. By part 3 with $F=2$, and disjoint occurrence for strict increasing tests of score $>-3A_t/2$,
$$
                            \mathbb P(M\ge j)\le(1-\eta)^j
$$
uniformly, for fixed $\eta>0$. The tests have disjoint witnesses among charged sites, so the product bound of [92, Lemma 4.2](../92-full/tex/paths.tex) applies just as in [145 §2](../145-power-passage/proof.md). Define $U$ to be the positive part of the supremum of $R/A_t$ into this bin across the interval. It has a bounded moment of order strictly above three by (PP2). Thus
$$
                            \|M(1+U)\|_3\le C               \tag{CM11}
$$
by Hölder. This controls the sum of $(1+R/A_t)^+$ over any such disjoint family, without a score constraint on the family.

For a fixed $D$ in (CM5) choose a large constant $K_0$ and
$$
         n=\lceil K_0 z^2\rceil,\qquad t_*=\frac{h^{-2}}{m(d,h)}
                   =T/z^2,\qquad A_{t_*}=A/D.
$$
Divide $T$ into $n$ intervals of the two integer roundings of $T/n$. By decreasing $c_0$ after choosing $K_0$ all these lengths are sufficiently large for (CM11), since $t_*\ge h^{-2}$. By (G2),
$$
  W_{t_i}\asymp_{K_0} W/D^2,\qquad
  \sum_i A_{t_i}\ge c K_0^{(1+\xi)/2} z^2 A/D
                                   =c K_0^{(1+\xi)/2} YA .
$$
Take $K_0$ sufficiently large so the last lower bound is at least twice the absolute score allowance in (CM7). The constant in that allowance was fixed before decreasing $c_0$. If (CM7) holds, every counted path has
$$
           \sum_{i=1}^n A_{t_i}(1+R(\pi_i)/A_{t_i})^+
                                 \ge \tfrac12\sum_i A_{t_i} ,
$$
where $\pi_i$ are its successive parts. They end in $|x|\le L+C B$, coverable at each cut by $C(L+B)D^2\le C L z^2$ bins in the corresponding interval's units. Any collection of distinct selected ancestors is represented by vertex-disjoint selected paths, since after a meeting in backward time they agree. Thus for each of the three counts $N$, on the event (CM7) we have
$$
     N\le V_D:=2\,\frac{\sum_i A_{t_i}
             \sum_{\text{bins at }i}M_{i,\mathrm{bin}}(1+U_{i,\mathrm{bin}})}
                                     {\sum_i A_{t_i}},\qquad
                        \|V_D\|_3\le C L z^2 .             \tag{CM12}
$$
Use (CM11) and the triangle inequality. The normalization by the total short-interval scale removes any factor for the number of possible qualifying times. No independence of the counts or scores across bins is required.

Take successive dyadic $D$ starting at $D_0$ through the last one at most $c_0 A$. On first success use (CM12). After the first index the previous event failed, with probability at most $C L^P z^{-p}$ by the bounded ratios and (CM6). For $a>1$ sufficiently close to one,
$$
                        2a-p(1-a/3)<0 .
$$
By Hölder the contribution to $\mathbb E N^a$ at each such index is at most $C L^P z^{2a-p(1-a/3)}$. The first index costs $C L^P$, and the sum is bounded by $C L^P$ since $z$ at least doubles. At the last index $h\asymp1$ in fixed constants, so $z^2=T h^2m(d,h)\asymp T$ by (UM2). If all events fail, use the deterministic $N\le C LW\le C L T$ and probability $C L^P T^{-p/2}$. This contributes a bounded power of $L$ since $a<p/2$. If $T$ is below a fixed polynomial in $L$ the deterministic bound suffices as well. This proves the three count claims.

For (CM3) use the expected number of ancestor changes across $\lfloor W\rfloor+1$ consecutive outputs. By monotonicity this is at most the third count, and by stationarity the probability of each change is the same. A union bound over $k$ neighbors gives the first estimate. Coincidence by age $T$ forces a displacement at least $k/2$ from one nominal input, so (CM1) gives the second.

For (CM4) every rectangle difference with aligned entries positive and crossed entries negative in the sum is nonnegative by path exchange. A positive difference witnesses nonadditivity. Translate $I,J$ together by multiples of $m=\max(\# I,\# J)$ from zero through $\lfloor W/m\rfloor m$. At every failing translate choose such a rectangle and a geodesic for the aligned entry with lower indices. The paths so chosen are disjoint. Indeed if two met, exchange would give zero difference for the rectangle on their endpoint pairs. Subdividing this rectangle gives a sum of nonnegative differences including the earlier positive witness. Apply the second count with $L+2$ and translation invariance to get (CM4), increasing the polynomial duration requirement for the larger window. This finishes the proof. $\square$

## 5. A stronger bracket and local increments

We include a quantitative consequence of the proof for later use. Take $D_0\le D\le c_0 A$ as in (CM5), with $D\ge C L^P$ and $T\ge C L^P$. The two simultaneous comparisons in §2 for all seeds and outputs in these windows hold at $e=d\pm D/A$ with failure probability at most
$$
                            C (D\sqrt B)^{-p}.                \tag{CM13}
$$
Indeed $T m(e,\rho h)\le C\rho^\alpha B W$ for $0<\rho<1$ by (UM2). For the label $e$ use (CM7) for the relevant single extreme output, with scale $A_T(e)$ and parameter $D'=\rho h A_T(e)$. Its associated $z'$ satisfies
$$
       (z')^2=T(\rho h)^2 m(e,\rho h)\asymp_\rho z^2
$$
by the two ratio bounds. The resulting displacement is bounded by $C T m(e,\rho h)$ with an absolute constant for this enlarged compact. Choose $\rho$ small so this is at most $q_*T/4$ by (CM10). We have $D'\ge D_0$ for $D$ large by (G2) at $U$ of (CM10), since $h A_T(e)\ge c (BD^2)^{\xi/2}$. The upper range follows from $\rho h\le c_0$ for the enlarged compact by taking $c_0$ smaller if necessary. The lower condition on $D$ ensures $q_*T\ge 10LW$. Thus (CM6) for these two extremes gives (CM13), with no need to consider a grid of intermediate times.

In particular there is $l_0>2$ such that for $1\le k\le W$ we have
$$
 \left\|\max_{i,j,j':\,|j-j'|\le k}
              |K(i,j)-K(i,j')|\right\|_{l_0}
                    \le C L^P (W/k)^{1/p}\sqrt k           \tag{CM14}
$$
using the same pair of windows. On the bracket at $D$, the maximum is at most $Dk/A$ plus the sum of two stationary maxima of increments of length at most $k$. Each latter term has $p$th norm bounded by $C L^P (W/k)^{1/p}\sqrt k$ by (FM2) on $O(LW/k)$ intervals of length $2\lceil k\rceil$. Use the first successful bracket among dyadic $D$ from a sufficiently large $C L^P$ through $c_0 A$, increasing the required polynomial lower bound for $T$ to include the first index. For the stationary terms, at any $l_0<p$, Hölder against the previous failure gains a summable factor $C D^{-p(1/l_0-1/p)}$ in norm after the first index. For the deterministic terms it suffices to sum $C (k/A)D^{1-p/l_0}$, using $k/A\le\sqrt k$. If all fail, the last event has probability at most $C T^{-p/2}$, and the absolute kernel bound in part 2 gives a cost
$$
                 C L^P A T^{-(p/2)(1/l_0-1/3)}
                           \le C L^P W^{1/p}
$$
for $l_0>2$ close enough to two. Indeed $1/2-p/12<1/p$, and $T\ge c W$. This proves (CM14).
