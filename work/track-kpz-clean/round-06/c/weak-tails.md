# A single quantile and one Brownian row

Consider arrival last passage on the square lattice with i.i.d. finite real weights $\omega$. Fix $0<v<1$, $\alpha,\beta>0$ and $b,d\in\mathbb R$. Write $i$ for the station on layer $l$, with steps zero and one in the station coordinate. Put
$$
 S_N=\alpha N^{1/3},\qquad W_N=\beta N^{2/3},\qquad
 K_N=\frac{L_{l,k}(i,j)-d(j-i)-b(k-l)}{S_N}
$$
at time $l/N$, position $(i-vl)/W_N$ and corresponding terminal coordinates. Use zero at infeasible mesh pairs or nonpositive durations for multilinear interpolation in the four indices. Ignore such pairs in maxima. Use nearest stations for deterministic positions. For individual paths use the same centering. Constants may depend on the fixed law, the units, $v,d,b$ and the function $A$ introduced below. A subscript records additional dependence.

**Theorem, proved under the conditions below and [Theorem 2](proposal.md#4-an-identification-theorem-for-continuous-kernels).** Assume
$$
 u^5\,\mathbb P(|\omega|>u)\longrightarrow0 .
 \tag{W1}
$$
On the unit slab suppose there are inputs independent of the weights of that slab such that the input and its output under maximization against $K_N$ both converge marginally, after pinning at zero, to variance-two two-sided Brownian motion, locally uniformly in law. Suppose there is a nondecreasing $A:[0,\infty)\to[1,\infty)$ with $A(R)/R^2\to0$ such that at every fixed $y\in\mathbb R$,
$$
 \limsup_{N\to\infty}
 \mathbb P\big(|K_N(0,0;1,y)+y^2|>A(|y|)\big)\le p,\qquad p=10^{-14}.
 \tag{W2}
$$
Then the fields converge locally uniformly in law on $s<t$ to the directed landscape in the units above. In particular the full limiting exponential estimate (FT1) of the earlier tail argument follows with common constants over all fixed endpoints.

The proof obtains the estimates at other thresholds. Section 8 shows how to use just four fixed displacements when the pointwise expansion of the shape is available. No mean shape expansion is needed. The subquadratic bound fixes the time unit. In fact localization and tightness below use just one sufficiently large scale $D$ where the error in (W3) is smaller than $D^2/1000$ and the same bound on its inner scales. The proof of [Theorem 2](proposal.md#4-an-identification-theorem-for-continuous-kernels) then gives the landscape up to a deterministic time factor for each subsequential limit. We do not prove these input conditions from (W1).

## 1. Rounding and a bound on every segment

**Moving endpoints, proved.** Fix $D\ge2$. There is $B_D=o(D^2)$ as $D\to\infty$ such that uniformly for deterministic lattice pairs of scaled duration $1\le h\le401$ and displacement $|a|\le3D$,
$$
 \mathbb P(|K_N+a^2/h|> B_D)\le 12p
 \tag{W3}
$$
for all sufficiently large $N$ depending on $D$. By translation and changing $N$ to the integer step count it suffices to prove sequential bounds for duration one and displacement $y_N\to y$, $|y|\le3D$. Split a path into lengths $\lfloor N/2\rfloor$ and $N-\lfloor N/2\rfloor$. Vary the intermediate station over the moving interval $[y_N/2-1/8,y_N/2+1/8]$ in $N$ units. On either piece in its own units the possible displacements belong to $[-10D,10D]$ for large $N$. Put $a_*=A(12D)$. At every fixed displacement in that interval the probability of error greater than $a_*$ eventually lies below $2p$ by (W2). By bounded convergence the bad set where this fails has measure tending to zero. Every mesh displacement where the probability of error above $a_*+1$ exceeds $2p$ accounts for a full bad cell of width $1/W_m$ in the units of that piece of length $m$, since rounding changes the quadratic correction by $o(1)$ on this compact. Thus only a vanishing fraction of the intermediate stations are bad on either piece. Choose one deterministic station good on both.

The two quadratic costs sum to at most $y_N^2+1+o(1)$ in the original units. This follows by writing the intermediate position as $y_N/2+r$ with $|r|\le1/8$ and expanding the two squares. Concatenation gives the lower bound with tolerance $4(a_*+1)$ and upper limiting error $4p$. To get the upper bound extend to duration $2N$ at fixed displacement $2^{1/3}y$ in $2N$ units. The extra piece has displacement tending to $y$ in $N$ units. Subtract its lower bound from (W2) for the double interval. The two parabolic costs in $N$ units are $2y^2+o(1)$ and $y^2+o(1)$, respectively. This gives upper limiting error $5p$ with tolerance $8(a_*+1)$. Subsequence extraction on the compact displacement set and $401^{1/3}<8$ prove (W3), for instance with $B_D=100(A(12D)+1)$.

**Rare segments, proved.** Fix $D$ sufficiently large that $B_D\le D^2/1000$, put $H=D^2/20$, and partition the moving spatial coordinate into cells of width $D/10$. In a deterministic interval of $N$ steps consider the following test for a fixed cell of center $z$. Some segment starting in that cell, at some time in the interval, has either

* score at least $H$ and absolute displacement at most $D+1/W_N$, or
* score at least $-H$ and displacement in $[D,D+1/W_N]$ or $[-D-1/W_N,-D]$.

The test has probability at most $40p$, uniformly in the cell for all large $N$. For the first alternative, in coordinates where the time interval is $[0,1]$, stop at the earliest end of a qualifying segment. Attach a fresh piece to $(201,z)$. Its duration is at least $200$ and its displacement at most $1.1D$ for large $N$, so conditionally it costs at most $H/4$ with probability at least $1-12p$ by (W3). For this extended event stop backwards at the latest start in the original cell and time range of a segment scoring at least $3H/4$ to $(201,z)$. Prepend from $(-200,z)$, again with cost at most $H/4$ with the same conditional probability. The earlier layers through the selected start are unused since the segment counts arrivals. The resulting pair would have score at least $H/2$ and displacement $o(1)$, with probability at most $12p$.

For the second alternative with a prescribed sign $\sigma$, attach to $(2,z+\sigma D)$ and prepend from $(-1,z)$. Each extra displacement is at most $D/10$ and duration at least one. Each cost is at most $D^2/100+B_D<H/4$ with conditional probability at least $1-12p$. Stop backwards for a segment scoring at least $-5H/4$ to the extended terminal. The resulting score would be at least $-3H/2$, while the parabolic cost is $D^2/3+o(1)$. Thus each of the three probabilities is bounded by $12p/(1-12p)^2$. All stopping tests use only one side of their chosen layer. The same bound holds with the cell prescribed at the end by stopping backwards first and using the reflected anchors.

~~~
         time      −1         0                       1        2
 center z+D                                        o-----------o
                                                  /
                                                 /
 center z           o------------o--------------'
~~~

The two external pieces pin a positive displacement near $D$. The long nearly centered extensions for the high-score test use times $-200$ and $201$.

**Large positive steps, proved.** Let the starting cell be fixed and write $z$ for its center. For $k\ge1$ let $B_k$ be the sum of $(\omega/S_N-H/2)_+$ over all $N$ layers within distance $4Dk$ of $z$. Under the positive part of (W1) the first two moments of each summand are $o(S_N^{-5})$ by tail integration. There are at most $C_D k NW_N$ sites, so
$$
 \mathbb E B_k+\operatorname{Var} B_k\le\epsilon_N k,\qquad
 \epsilon_N\to0
$$
uniformly in $k$ and the center. Chebyshev at dyadic $k$ and monotonicity yield
$$
 \mathbb P(\text{some } k\ge1\text{ has }B_k>Hk/4)=o(1).
$$
Indeed the sum of the probability bounds at threshold $Hk/8$ over dyadic $k$ is $O_H(\epsilon_N)$. This uses independence of site weights and counts the entire strip even when a path revisits the same cell.

**Every segment, proved.** There are constants $C,c>0$ such that in every deterministic interval of $N$ steps and a deterministic spatial interval of width one in moving coordinates, for every $a\ge1$,
$$
 \limsup_N\mathbb P\left(\sup_\pi \{K_N(\pi)+c\,\operatorname{diam}\pi\}>a\right)
 \le C e^{-ca}.
 \tag{W4}
$$
Here $\pi$ ranges over all segments in the time interval with either endpoint in the spatial interval. Diameters and scores are in the indicated $N$ units. The bound holds for centers depending on $N$.

Cut a path from the given starting cell whenever since the preceding cut its score first reaches $H$ or its absolute displacement first reaches $D$. For $k$ completed pieces, all sites are within $4D(k+1)$ of $z$ and the diameter is at most $3D(k+1)$. A completed piece scores at most $2H$ plus the excess counted at its final site for large $N$, as the deterministic step centering is $o(1)$. It scores below $-H$ unless it passes the test. The last incomplete piece scores below $H$. If $b$ pieces pass, the total score outside the preceding exception is at most
$$
 H(1+3b-k)+H(k+1)/4.
$$
There are at most $25^k$ lists of cells for the starts of the completed pieces since the absolute displacement of each is at most $D+1/W_N$. For specified passing indices and cells the probability of those tests in time order with disjoint counted layers is at most $(40p)^b$. Stop at the earliest possible end of the first required segment and iterate in the remaining fresh layers. Dropping all constraints except the indicated tests only increases the event. Consequently the probability of some path with $k$ pieces and at least $k/5$ passes is bounded by
$$
 50^k(40p)^{k/5}\le 2^{-k}
$$
since $50(4\cdot10^{-13})^{1/5}<1/2$. Below this number of passes the score bound becomes $H(5/4-3k/20)$. Take $c\le H/(100D)$. Off the latter event the penalized score is at most $2H$. On it the score plus penalty is at most $4H(k+1)$. Summing for $k+1\ge a/(4H)$ proves (W4) for starting cells. For a terminal cell cut backwards with the same score convention and disjoint counted layers. Count possible overshoots at the arrivals of the added steps, and stop at latest qualifying starts. A bounded cover by cells completes the proof.


## 2. Short connections

**Lemma, proved.** For every $R<\infty$, for every reachable pair at duration $m$ and scaled displacement at most $R$ in its own units, and $a\ge1$,
$$
 \mathbb P(K_m<-a)\le C_R e^{-c_Ra}+C_Rm^{-2/3}a^{-5}.
 \tag{W5}
$$
For each fixed $m$ the left side is $o(a^{-5})$ as $a\to\infty$. In particular at every fixed $R$ the limiting lower tails at bounded displacements are exponential.

**Existence of a path, proved.** First take $R=1$. Uniformly over these pairs there is $s=s(1)$ so that with probability at least $1/2$ some path has every segment scoring strictly above $-s$. For large $m$ use (W3) at the single fixed $D$ chosen in §1 to bound the parent below with probability at least $9/10$, and (W4) to bound all prefixes from the start and suffixes to the end above with probability at least $9/10$. Subtract the two bounds from the parent on an optimizer. For bounded $m$ take one deterministic path. Increase $s$ above $2+(|b|+|d|)/\alpha$.

**Disjoint witnesses, proved.** Raise the floor of the weights to $-S_m$. The preceding event remains increasing and every centered step now scores at least $-s$. Let $U$ at a site be minus the largest centered score from the start in these units. Along every edge $U$ increases by at most minus the actual edge score, hence by at most $s$. If the terminal $U$ is at least $2ks$, then on every connecting path and for every $0\le j<k$ take the first vertex with $U\ge(2j+1)s$ and the last preceding vertex with $U\le2js$. The segment scores at most $-s$ and every counted arrival belongs to
$$
 B_j=\{z:2js<U(z)\le(2j+2)s\}.
$$
The sets are disjoint. For a fixed set of vertices $B$ the event that every path has such a low segment using only arrivals from $B$ decreases in the weights in $B$ and depends only on them. It excludes the existence event above.

In the union over disjoint lists of sets, giving each of the $k$ event positions an independent array can only increase probability. Split one coordinate at a time, conditioning on all the others. Each candidate list either fails, passes automatically or imposes a lower interval condition on that coordinate in just one position. With a shared variable the lower intervals are nested, so their union has probability equal to the largest probability over positions. Independent copies give at least this probability. Iterating and then dropping disjointness in the independent arrays gives $2^{-k}$ as an upper bound. This proves the exponential bound for the floored score.

**Removing the floor, proved.** Choose a floored optimizer by a fixed ordering. Conditional on weights off a prescribed path, its selection is increasing in its weights. Indeed increasing weights on it cannot improve a competing path relative to this one. Its restoration loss is decreasing. The covariance of an increasing and a decreasing function of independent variables is nonpositive by the two-copy formula for one coordinate and induction. Thus after summing over paths the tail of the actual loss is bounded by that of $m$ independent draws of $(-S_m-\omega)_+$ added together. If the sum exceeds $a S_m$, for some $k\ge1$ at least $k$ draws exceed $a S_m/(2k^2)$ since $\sum_k(2k^2)^{-1}<1$. By (W1) the probability is at most
$$
 \sum_{k=1}^m (em/k)^k
   \mathbb P(-\omega>S_m)^{k-1}
   \mathbb P(-\omega>S_m(1+a/(2k^2)))
 \le C m^{-2/3}a^{-5}.
$$
Use $m S_m^{-5}=\alpha^{-5}m^{-2/3}$ and $\sum_{k\ge1}(C/k)^k k^{10}<\infty$. Splitting the loss budget in half proves (W5) for $R=1$. For general fixed $R$ divide the segment into $J>8(1+R)^3$ nearly equal pieces and round the chord at intermediate cuts. For all large $m$ the displacement in each piece's own units is at most $R J^{-1/3}+o(1)<1$. Concatenate and apply (W5) to the pieces with an equal share of the loss budget, increasing the constants for bounded thresholds. At each fixed $m$ the score on a single path and (W1) give the little-oh assertion and cover the bounded sizes.

## 3. Spatial oscillations from one Brownian input

Let $M_N(r)$ be the largest absolute change of a score when moving either spatial endpoint by at most $r$ at fixed cuts within a box $[-R,R]$, restricting both endpoints to this box. For deterministic durations in a compact interval of positive scaled times, $0<r<1/2$, $u>0,z\ge1$ we have
$$
 \limsup_N\mathbb P(M_N(r)>u)
 \le C_R e^{-c_R z}
     +C_Rr^{-1}\exp(C_R z^2-c_Ru^2/r).
 \tag{W6}
$$
Here constants may also depend on the duration interval.

**Proof, proved.** Use translation and the actual integer step count as the unit duration. The factor changes in the spatial and height normalizations are bounded above and below on compact duration intervals. Reversal handles the starting variable, since arrival and departure sums differ by the endpoint weights and (W1) makes their largest absolute value $o_{\mathbb P}(S_N)$ on compact space-time windows by a union bound. It remains to prove (W6) for terminal changes at unit duration. Assume $R\ge2$. Suppress slab times and write $B_N$ and $Y_N$ for the input and output, repinning $B_N$ only.

Put $a=-R-1$, fix $M>R+4$ and set $H=z+C_R$. By (W4) and (W5) the slab satisfies
$$
 K_N(x,a)\le H-\gamma |x|\quad(-M\le x\le R+1),\qquad
 K_N(R+2,a)\ge-H
$$
except with upper limiting probability $C_R e^{-c_Rz}$ for some fixed $\gamma>0$. For the independent input require
$$
 B_N(x)<1+\gamma |x|/2\quad(-M\le x\le R+1),\qquad B_N(R+2)>2H+3 .
$$
The lower limiting probability is at least $c_Re^{-C_R z^2}$, independently of fixed $M$. Indeed on the negative half-line Brownian motion has positive probability of never hitting the line $1/2+\gamma|x|/2$ by the exponential martingale. On the positive half-line keep the path inside $(-1/2,1/2)$ to $R+1$ and use one last Gaussian increment. Apply convergence on the compact interval with strict inequalities, or with a further fixed margin for rounding.

A maximizing origin below $-M$ at $a$ would imply
$$
 Y_N(-M)-Y_N(a)\ge K_N(-M,-M)-K_N(-M,a)
$$
by switching. At each fixed $M$ the left side has a Brownian limit of size $O_{\mathbb P}(\sqrt M)$. The right side is at least $cM-O_{\mathbb P}(1)$ in the iterated limits by (W4) and (W5) on the diagonal. Thus the upper limiting probability tends to zero as $M\to\infty$.

Outside this last exception the slab and input tests force an optimizer at $a$ to start above $R$. Rightmost optimizing starts are nondecreasing in terminal position by path switching. Switching the optimizer at $y$ with the path from $x$ to $y'$ therefore gives
$$
 K_N(x,y')-K_N(x,y)\le Y_N(y')-Y_N(y)
$$
simultaneously for all $x,y,y'$ in the box with $y<y'$. All additional pairs are feasible by the crossing. Use a prescribed start to the left of the box and the optimizer at $y'$ to get the opposite inequality by the reflected construction.

Multiply the probability of a slab test passing with some upper increment above $u$ by the probability of the prescribed input event. The result is at most the distant-origin probability plus the output modulus probability. Brownian reflection on overlapping intervals bounds the upper limit of the latter by $C_R r^{-1}e^{-c_R u^2/r}$. Divide by the input probability, send $N$ then $M$ to infinity, and add the slab failure probability after division. This proves (W6).

## 4. All times

**Lower links, proved.** Work on the box with absolute times and positions at most $R$ and durations at least $1/R$. Fix $0<\delta<1/(100R)$ and let $m_*$ be the largest dyadic integer at most $\delta N$. At each dyadic scale $m\le m_*$ use cuts divisible by $m$ with station mesh $\lceil m^{2/3}\rceil$, rounding the moving origin. At $m=1$ this gives every vertex. From every grid point choose links in both time directions to the nearest moving position at the next coarser scale with time gap between $m$ and $2m$. At small fixed scales keep the full station grid until the rounded movement fits inside the two characteristic margins. This is possible since $\min(v,1-v)m$ eventually exceeds $(2m)^{2/3}+2$. At $m_*$ append one more link in the same direction of length $2m_*$ using the same grid.

Each chain lies in a fixed enlargement, moves by $O_R(\delta^{2/3})$ in space and changes time by between $\delta$ and $4\delta$. There are at most $C_R (N/m)^{5/3}$ links at scale $m$. Use loss budget
$$
 H S_m\log(2N/m)+\epsilon S_N m^{-1/16}
$$
in raw units, for fixed $\epsilon>0$. By (W5) the exponential terms sum to $O_R(\delta)$ for sufficiently large $H$. The polynomial terms after the count are bounded by $C_{R,\epsilon}m^{-2/3+5/16}$, summable over dyadic $m$. At every fixed $m$ the counted errors tend to zero by the little-oh assertion of (W5). Dominated convergence gives a vanishing sum at fixed $\delta,\epsilon$. The total budget per chain in $N$ units is at most $C_R(\delta^{1/3}\log(2/\delta)+\epsilon)$.

**Comparing the coarse pairs, proved.** Extend each original pair by the outside links at both ends and also shorten it by the inside links. By concatenation the original score is between the inner and outer scores up to twice the preceding budget. For two original pairs at distance at most $\delta/4$, compare the outer pair for the first with the inner pair for the second. At both ends the cuts are separated by $h\in[\delta,9\delta]$ and the spatial positions by $O_R(\delta^{2/3})$. At fixed $\delta$ the number of distinct coarse comparisons is polynomial in $1/\delta$, independently of $N$.

Put $Z=H_R\log(1/\delta)$. Uniformly in this polynomial list, the outer score is at least $-C_R Z$ by (W5). For an outer optimizer cut at the first inner time, the remaining score is at most $C_R Z$ by (W4) using the terminal and a fixed enlargement of the time interval. Applied on the removed piece at its own scale, (W4) gives
$$
 K_N(\text{removed piece})\le C Z h^{1/3}
          - c h^{-1/3}\operatorname{diam}\pi_{\rm removed}.
$$
Its diameter is thus at most $C_R Z\delta^{1/3}$. Repeat from the other end. All these estimates hold outside a total upper limiting probability tending to zero as $\delta\downarrow0$ by first taking $N\to\infty$ at fixed $\delta$ and then taking $H_R$ sufficiently large. The moving cuts have no effect on the bounds since the integer duration is used as the unit at each comparison.

Now apply (W6) on the inner slab in a fixed enlargement with $r=\delta^{1/4}$, $u=\delta^{1/16}$, $z=Z$. The cut diameters and coarse spatial errors sum to less than $r$ for small $\delta$. Since $u^2/r=\delta^{-1/8}$, the second error beats the polynomial count, and the first does so for large $H_R$. The outer score is at most the inner score plus $2u+C_R Z\delta^{1/3}$. Interchange the two original pairs. Taking $\epsilon=u$ yields equicontinuity in probability on the mesh. Multilinear interpolation preserves it because all corners on the fixed box are eventually feasible and cell diameters vanish. Tightness follows by (W4), (W5) at fixed pairs and compact exhaustion.

## 5. Calibration

**Identification, proved using Theorem 2.** In each subsequential limit translations, independence on adjacent slabs and reversal follow from the discrete laws and (W1). At every fixed duration use its own integer step count for the input and output hypothesis. Then (W4) and (W5) give (C11) of [the identification theorem](proposal.md#4-an-identification-theorem-for-continuous-kernels). For every fixed compact set of endpoints, an optimizer for a fixed pair has vanishing upper limiting probability of exiting a growing strip, by comparing its diameter bound (W4) with (W5) at that pair. For the central diagonal this probability is at most $Ce^{-cr}$ at each radius $r\ge1$. These are precisely the two exit estimates used in [Lemma 1](proposal.md#passing-composition-and-independence). Its proof gives composition at rational cuts, Brownian stationarity and the spatial independence estimate, the latter two at every fixed duration. The proof of composition holds at every fixed triple as well by treating that triple separately.

Theorem 2 first identifies the field up to a time factor $4\chi$. Its one-point law at duration one and displacement $y$ is
$$
 (4\chi)^{1/3}X-y^2/(4\chi),\qquad X=\mathcal L(0,0;0,1).
$$
By weak convergence at every fixed $y$, (W2) bounds the probability of a strict error above $A(|y|)$ for this law by $p<1$. If $4\chi\ne1$ then that probability tends to one as $|y|\to\infty$. Thus $4\chi=1$ for every subsequence. Convergence of the full sequence and the uniform exponential estimate at fixed pairs follow, the latter from (C26) and weak convergence with the threshold halved.

**Scope, proved.** The two-sided fifth condition is necessary for this full field, irrespective of the Brownian input, by the local recursion in §11 of [the main argument](proposal.md). The reduction gives no sufficiency statement from (W1) alone. Its use of (W2) is a single-quantile assumption on every critical-scale displacement. The probability estimates do not give a construction of such a Brownian input for a general weight law.


## 6. Shape and moments from a single quantile

**Proposition, proved.** Under (W1) and (W2) alone the mean shape per step $f$ has the pointwise expansion
$$
 f(v+r)=b+dv+dr-\frac{\alpha}{\beta^2}r^2+o(r^2),\qquad r\to0.
 \tag{W7}
$$
The $p'$th powers of the absolute scores on the unit slab at bounded displacements are uniformly integrable for $0<p'<4$. Neither assertion uses an input row. Conversely if (W7) is known, then for field identification with (W1) and the Brownian input and output it suffices to assume (W3) directly for one fixed $D\ge100$ with $B_D\le D^2/1000$.

**Moment bound, proved.** The negative tails follow from (W5). For the positive tail strengthen (W4). For $\max(2,p'+1)<q<5$ each summand in $B_k$ in §1 has $q$th moment $o(S_N^{-5})$ by tail integration. Uniformly in large $N$ the probability that $B_k$ exceeds $\lambda k$ for fixed $\lambda>0$ is at most
$$
 C_{\lambda,q} k^{1-q}\log^q(2+k).
$$
Indeed discard summands above $k/(C_0\log(2+k))$ at this cost by the union bound on $O_D(kNW_N)$ sites. The remaining sum has mean below $\lambda k/2$ for large $N$ and variance $O(k)$. Bernstein's inequality gives $k^{-q}$ for large $k$ by choosing $C_0=C_0(\lambda,q)$ sufficiently large. Increase the constant for small $k$.

In the path count permit $B_{k+1}\le H(k+1)/4+a/4$ for every $k\ge0$ at score threshold $a\ge1$. Its failure costs $C_q a^{1-q}\log^q(2+a)$ by grouping $k+1\le a$ first and then successive doubled ranges. The same geometric count with threshold $3a/4$ applies. This proves the asserted uniform integrability including every bounded displacement set by a bounded cover.

### Comparing one scale with the shape

**Lemma, proved.** For fixed $\kappa>0$ let $v_N\to v$ and suppose $p_N,d_N$ are bounded deterministic numbers. For a pair of length $hN$ let $w=(j-i-v_NhN)/W_N$ and let $\widetilde K_N$ subtract $hNp_N+d_N w W_N$ before division by $S_N$. Suppose for a fixed $D\ge100$ with $\kappa D^2\ge10^4$ and every $1\le h\le401$, $|w|\le3D$ on the mesh one has
$$
 \mathbb P\left(\left|\widetilde K_N+\kappa w^2/h\right|>
                   \kappa D^2/1000\right)\le12p .
 \tag{W8}
$$
It suffices to assume this on a given unbounded sequence of sizes $N$. Then on the same sequence for all sufficiently large $N$,
$$
 |f(v_N)-p_N|\le C\kappa D^2 S_N/N
 \tag{W9}
$$
with a numerical $C$. Starting sizes may depend on all fixed data.

**A connected-set estimate, proved.** For independent identically distributed nonnegative $Z_i$ on the square lattice with horizontal, vertical and diagonal adjacency,
$$
 \mathbb E\sup_{E\ni0}\frac{\sum_{i\in E}Z_i}{|E|}
 \le C\int_0^\infty\sqrt{\mathbb P(Z_0>a)}\,da\le C'\|Z_0\|_3
 \tag{W10}
$$
over finite connected sets. For indicators of probability $\pi$, a set of size at most $m$ admits a tour from zero of length at most $2m$ on a spanning tree. If there are $k$ marked sites, their order of first visit specifies a list of $k$ distinct sites with summed coordinate variation at most $4m$ starting at zero. Counting the nonnegative absolute coordinate increments by stars and bars and assigning their signs gives at most $(Cm/k)^{2k}$ lists. The probability of one such list is at most $(Cm\sqrt\pi/k)^{2k}$ after summing. For a density threshold $r\ge C_0\sqrt\pi$ sets of size at most $1/r$ need a mark within distance $1/r$, at cost $O(\pi/r^2)$. For sizes in $[2^j/r,2^{j+1}/r]$ use $k=2^j$ and the larger size. Summing the bounds gives $O(\pi/r^2)$ for large $C_0$. Integrating the probability bound in $r$ gives $C\sqrt\pi$. Integrate this assertion for the level sets of $Z_i$ and use Markov's inequality with the third moment above $\|Z_0\|_3$.

This bound on single sites for $|\omega|$ gives finite linearly bounded means. Define $f$ at rational speeds by the supremum of the means per step along multiples of the corresponding vector. Superadditivity gives the limit along multiples and a concave rational function by concatenation. Extend continuously in the interior by concavity.

**Lower bound in (W9), proved.** Apply the proof of §1 in the moving frame $v_N$ with $H=\kappa D^2/20$ and with all parabolic costs multiplied by $\kappa$. All thresholds in the three test estimates are multiplied by the same factor. The counting estimates now have numerical constants in units $H$ for the score and $D$ for displacement, since all normalized step centerings are $o(1)$ and the excess estimates hold for fixed $D,H$. At either integer displacement bracketing $Nv_N$, (W8) gives a parent score above $-H$ with probability at least $9/10$. Bound prefixes and suffixes above by $C H$ by the proof of (W4), with numerical $C$ for all sufficiently large $N$. Use the proof of (W5) at this full duration only, taking $s=C'H$ with numerical $C'$. Integrating the exponential bound for the floored score and subtracting at most $N\mathbb E(-S_N-\omega)_+/S_N=o(1)$ in expectation by the selection estimate gives a mean lower bound $-C''H$ in normalized units. Interpolate the two shape upper bounds on the point means by concavity. This gives $f(v_N)\ge p_N-C''H S_N/N$.

**Upper bound in (W9), proved.** Cap positive weights at $S_N$ temporarily and put hats on capped scores. The three segment tests are increasing events in the weights, so their bounds continue to hold. Every capped step is at most two in normalized units for all large $N$. The count proving (W4), now with no overshoot error, gives an exponential tail with numerical constants for the supremum of
$$
 \widehat{\widetilde K}_N(\pi)/H+c\,\operatorname{diam}\pi/D
$$
over segments starting in one of the cells of width $D/10$. Use consecutive slabs of $N$ layers. For a prescribed pair of cells $i,j$ the exponential moment at a small fixed positive parameter of this supremum with half the diameter penalty retained and those endpoint cells prescribed is bounded by $C e^{-c'|i-j|}$. Use independence of successive slabs and sum over the cell indices at successive boundaries. Exponential Markov gives, with probability tending to one as $k\to\infty$ at fixed large $N$, for every path from zero through $k$ slabs,
$$
 \widehat{\widetilde K}_{\rm total}/H
       +c_1\sum_{j=1}^k \operatorname{diam}_j/D\le C_1 k
 \tag{W11}
$$
with numerical constants. The diameter is measured separately in each slab.

To remove the cap use boxes of $N$ consecutive layers and columns of $\lceil W_N\rceil$ stations in moving coordinates with rounded origin. Sum $(\omega/S_N-1)_+$ over each box to form $Z$. These box sums are independent with common law and $\|Z\|_3=o(1)$ by integrating (W1) for each of the first three powers and expanding the cube. The boxes visited by a path from zero are connected up to adding the initial box, with size at most $C(k+\sum_j\operatorname{diam}_j)$. The moving coordinate changes by at most one station per step with the rounded origin. By (W10) the total excess is bounded on all such paths by
$$
 o_{\mathbb P}(1)(k+\sum_j\operatorname{diam}_j)
$$
with one random coefficient tending to zero as $N\to\infty$, simultaneously in $k$. For fixed $D,H$ and all sufficiently large $N$, require this coefficient at most $\min(H,c_1 H/D)$ at probability at least $3/4$. Then (W11) bounds the true total score by $(C_1+1)H k$ with probability at least $1/2$ for all sufficiently large $k$.

At each rational speed $w$ concatenate independent copies of a fixed rational block with mean per step arbitrarily close to $f(w)$. Along suitable multiples of its length and $N$ their average converges to this mean. Comparing with the preceding event of probability at least $1/2$ gives $f(w)\le p_N+d_N(w-v_N)+(C_1+1)H S_N/N$. Continuity gives the upper bound at $v_N$. This proves the lemma.

**Expansion, proved.** Take $\kappa=1$. First (W9) with $v_N=v$ gives $f(v)=b+dv$. For fixed large $U$ and $a_N\to U$ or $a_N\to-U$, use
$$
 v_N=v+a_N W_N/N,\qquad d_N=d-2a_NS_N/W_N,\qquad
 p_N=b+d v_N-a_N^2 S_N/N .
$$
The new score adds $2a_N w+h a_N^2$ to the original centered score. Thus (W8) holds with
$$
 D=\max(100,\sqrt{2000 B_{500U}})
$$
for all sufficiently large $U$ followed by sufficiently large $N$, since $D=o(U)$ and the original displacements have magnitude at most $3D+401|a_N|\le1500U$. Apply (W3) with parameter $500U$. For $r\to0$ of fixed sign take $N$ nearest $(U\beta/|r|)^3$ and $a_N=rN/W_N$, passing to subsequences if necessary. Comparing (W9) with the desired polynomial gives
$$
 \limsup_{r\to0}
 \left|\frac{f(v+r)-f(v)-dr}{r^2}+\frac{\alpha}{\beta^2}\right|
 \le \frac{C\alpha D^2}{\beta^2 U^2}.
$$
Let $U\to\infty$.

**Converse calibration, proved.** Suppose only the single fixed-scale version of (W3), (W1), the Brownian hypothesis and (W7). The preceding tightness and identification show that on every convergent subsequence the limiting field has the form $\mathcal L(x,\tau s;y,\tau t)$ for some $\tau>0$. Write $\kappa=1/\tau$. For each fixed $a$ replace $a_N$ by $a$ and multiply the spatial and time corrections $2aS_N/W_N,a^2 S_N/N$ in $d_N,p_N$ by $\kappa$. The limiting corrected values of $\widetilde K_N+\kappa w^2/h$ have the law of $(\tau h)^{1/3}X$ on this subsequence. Choose a fixed $D$ sufficiently large depending only on $\tau$ and this distribution so the strict tail at half the threshold in (W8) is less than $p$ uniformly for $1\le h\le401$. Convergence on compact sets gives (W8) by subsequence extraction for every fixed $a$, with a starting size allowed to depend on $a$. The resulting constant in (W9) is independent of $a$. By (W7), taking $N\to\infty$ gives $|1-\kappa|a^2\le C\kappa D^2$. Let $|a|\to\infty$. This proves that every time factor is one.


## 7. Two ways of supplying the quantile

**Far displacements only, proved.** In (W2) it suffices to assume for every $\epsilon>0$ that
$$
 \limsup_{|y|\to\infty}\limsup_{N\to\infty}
 \mathbb P\big(|K_N(0,0;1,y)+y^2|>\epsilon y^2\big)\le10^{-17}.
 \tag{W12}
$$
Take $R_j\uparrow\infty$ for integers $j\ge1$, with $R_1\ge2$, so that at $\epsilon=1/j$ the inner upper limit is at most $2\cdot 10^{-17}$ whenever $|y|\ge R_j$. On $[R_j,R_{j+1})$ use the tolerance $t^2/j$. Its running supremum is subquadratic.

To supply the missing compact range fix $D=20R_1$ and $|y|\le R_1$. For the lower bound split at the half time with intermediate position in $[D,D+1]$ in the original units. Both pieces in their own units have displacements of modulus between $R_1$ and $4D$. As in §1, all but a vanishing fraction of intermediate stations give tests on each piece at error threshold $16D^2+1$ with failure at most $4\cdot10^{-17}$. This bounds the score below by $-100D^2$ with error probability at most $8\cdot10^{-17}$. For the upper bound extend to duration $2N$ at the fixed displacement $2D$ in $2N$ units. The new leg has displacement tending to $2^{5/3}D-y$ in $N$ units. Split that leg into two nearly equal lengths, using an interval of width one about the halfway position on its chord. Each new displacement in the piece's units again has modulus between $R_1$ and $4D$. Thus the same lower estimate applies to this leg while the double pair obeys the given upper quantile. The common tolerance $200D^2$ on the compact range suffices. Take its running maximum with the tolerance on the remaining ranges to obtain (W2).

### Changing bounded laws

The next result uses cutoffs for which equality of the arrays on each compact window is likely. The result for smaller negative cutoffs in §7 of [the earlier supplement](../../manuscript/round-05/hypotheses.md) uses a comparison of values in place of this equality.

**Proposition, proved.** Assume (W1). Put $\widehat\omega_N=\max(-L_N,\min(M_N,\omega))$, where $1\le L_N,M_N\le C S_N$ for all large $N$, the ceilings $M_N$ are nondecreasing and
$$
 N^{5/3}\mathbb P(\omega\notin[-L_N,M_N])\to0 .
 \tag{W13}
$$
For the law clipped at $N$ require its own unit slab input and output Brownian hypothesis and (W2) at that duration with $10^{-20}$ in place of $p$, at the same fixed units and centering for every $N$. Then the true model satisfies the hypotheses of the theorem. On every compact subset of $s<t$, the true field and the field clipped at $N$, coupled by clipping the same array, agree identically with probability tending to one.

**Obtaining the cutoffs, proved.** One may take $L_N=M_N=o(S_N)$. For each integer $j\ge1$ use $S_N/j$ beginning sufficiently late that it is at least one and $N^{5/3}\mathbb P(|\omega|>S_N/j)\le1/j$ for all subsequent $N$. Take the successive starting times strictly increasing. Switch to the next prescription when it becomes available. The running maximum of the cutoffs can only reduce the tail. For each fixed $j$ this maximum is eventually bounded by the maximum of a fixed constant and $S_N/j$. No rate for (W1) is used.

**Restoring a floor, proved.** Conditions (W1), (W13) imply
$$
 \mathbb E[((\omega-M_N)_+/S_N)^q]
   +\mathbb E[((-\omega-L_N)_+/S_N)^q]=o(N^{-5/3})
 \quad(q=1,2).
$$
For terms below one use (W13), and above one integrate the tails from $S_N$. For a fixed pair of length $m$ the expected decrease of the clipped score on removing the floor is at most $m\mathbb E(-L_N-\omega)_+$ in raw units by selection as in §2. Increasing the ceiling can only help. Thus a lower bound at clipping size $r$ transfers to size $N\ge r$, up to $o_{\mathbb P}(1)$ in $N$ units whenever $r,m$ are comparable to $N$. This applies also to the true model.


**A range of durations at clipping size $N$, proved.** To prove (W3) at clipping size $N$, consider lengths $N\le m\le401N$ with $m/N\to h$ and displacements $a_N\to a$ in $N$ units where $|a|\le3D$. For the lower bound divide the chord into $402$ nearly equal pieces, rounding the intermediate stations. For each piece use the lower bound from the good intermediate station argument of §1. Use each half of that piece at its own clipping size $r$ and duration $r$, then remove its floor and raise the ceiling to $M_N$. The half lengths satisfy $N/1000\le r\le N$ for large $N$. In their own units all displacements are bounded by $C D$ for a numerical $C$. The two-half parabolic correction differs from the chord correction by a bounded quantity per piece because the middle station can vary in an interval of radius $1/8$ in the piece's units. The $402$ chord costs sum to $a^2/h+o(1)$ in $N$ units. The lower error tolerance is at most $C'(1+A(CD))=o(D^2)$ and the failure probability has upper limit at most $4\cdot402\cdot10^{-20}$, allowing an additional fixed tolerance of one for the finitely many restoration errors.

For the upper bound extend by $N$ steps to the fixed displacement $a(h+1)^{1/3}/h$ in $(m+N)$ units. The extra leg has limiting displacement $a/h$ in $N$ units, so the just proved lower bound applies at size $N$. Compare the extended score clipped at $N$ to the one clipped at $m+N$ by removing the former floor and raising the ceiling. The extended parabolic cost less the added one is $a^2/h$. Apply the given test on the full length at its own clipping size. The two tails together have upper limiting probability less than $12p$ with a tolerance $B_D=o(D^2)$. Subsequence extraction as in §1 proves (W3) uniformly in the indicated range.

**Diameter and equality on a unit slab, proved.** In the clipped array (W4) has a finite-size exponential bound with no overshoot error, taking $D$ also large enough that $H$ exceeds the bounded normalized step. This uses only the just proved (W3). For a path in the same slab the positive difference of the true score above the clipped one is at most the sum of $(\omega-M_N)_+/S_N$ over its sites. The strip argument for $B_k$ in §1 with the restored moments shows this is at most $o_{\mathbb P}(1)(1+\operatorname{diam}\pi)$ simultaneously for all paths with one endpoint in a prescribed unit interval. Divide the possible diameters into dyadic ranges and use the containing strip centered on that interval. Absorb half the diameter penalty to get (W4) for the true array.

For bounded displacements the original unit scores have the lower quantile of (W3) from the clipped model and floor restoration, increasing the tolerance by one and the failure bound to $13p$. The proof of (W5) now applies in the original array. The clipped array has the same limiting lower estimate at bounded displacements on the unit slab. Indeed at each fixed displacement range first use (W3) with sufficiently large $D$, obtain the path with bounded segment losses using the clipped (W4), and use disjoint witnesses with $s$ exceeding the bounded clipped step cost. Both models thus have tight diameters for all optimizers at a fixed pair.

For each fixed spatial compact at the two cuts bound all optimizing paths in each array between the two extreme optimizing paths with both endpoints at the left edge or both at the right edge. Ordering of envelopes gives this bound without uniqueness. The extreme path diameters are tight. The chance of a clipped site in each fixed enlarged strip tends to zero by (W13), since there are $O_R(N^{5/3})$ sites. Thus the two kernels agree with probability tending to one on the compact. This proves (W2) for the true model.

**Input and output, proved.** Take a copy of the input independent of the entire original array, which preserves its joint law with the clipped slab. The optimizing origins for the clipped experiment are tight for a compact terminal interval by (C10) at the two extreme terminals, using the clipped (W4), the diagonal lower tail and the assumed Brownian output. Restrict its independent input to a deterministic compact interval growing sufficiently slowly that on every fixed compact terminal window both the kernel equality and this origin restriction hold with probability tending to one. Choose it diagonally over integer windows. Put $-\infty$ outside the restriction, or use a finite negative constant of sufficiently large magnitude to make the probability of a competing offer on the growing window at most $1/N$ by finiteness of the cones. This is an independent input for the true model with unchanged compact limits for both input and output.

**The complete field, proved.** The theorem now gives tightness for the true field. On a compact set of pairs of positive duration, all true optimizing paths are confined to a tight spatial box by (W4) at a fixed multiple of $N$ and the uniform lower bound in probability from tightness. Thus their scores are unchanged under clipping with probability tending to one by (W13), giving a common lower bound in probability for all clipped scores. To bound clipped path diameters cover the time window by finitely many consecutive $N$-step slabs. On each slab the clipped version of (W4) holds for all segments starting in the unit cell $j$ at cost $X+C\log(2+|j|)$ simultaneously in $j$, with $X$ tight by a summable union bound. Along each path absorb the finitely many logarithms by half the sum of diameter penalties and a constant, since every $|j|$ is at most the sum of diameters plus a fixed constant. This confines clipped optimizers as well. Equality on the enlarged box proves the assertion including interpolation by taking a fixed compact enlargement first.


## 8. Four fixed displacements suffice when the curvature is given

The preceding proof of tightness can also be run with a finite number of quantiles. The desired short connections have almost zero displacement. They are obtained by composing two paths at prescribed opposite shifts, adjusting their lengths until the stations match.

**Theorem, proved under (W1), the input and output Brownian hypothesis and the four tests below.** Fix $a\ge1$ and put $D=100a$, $b_*=D/3^{2/3}$. At each of the following fixed displacements require the indicated inequality to fail with upper limiting probability at most $10^{-14}$ on the unit slab. We suppress the common starting point and terminal time.
$$
 \begin{array}{c|c}
 y & \text{inequality}\\ \hline
 a & -1.1a^2\le K_N(y)\le0\\
 -a & -1.1a^2\le K_N(y)\\
 b_*,-b_* & K_N(y)\le -b_*^2/2
 \end{array}
 \tag{W14}
$$
Then the fields are tight, and every subsequential limit has law $\mathcal L(x,\tau s;y,\tau t)$ for some $\tau>0$. The time factor equals one for every subsequence if either (W7) holds or there is a sequence $y_j$ with $|y_j|\to\infty$, numbers $\epsilon_j\to0$ and a fixed $\delta>0$ for which
$$
 \liminf_{N\to\infty}
 \mathbb P\big(|K_N(y_j)+y_j^2|\le\epsilon_j y_j^2\big)\ge\delta
 \qquad\text{for every }j .
 \tag{W15}
$$
The second alternative may use just one sign. The curvature calibration uses the two-sided vanishing fifth tail as in §6.

**Matching two displacements, proved.** For $m$ steps and a displacement of modulus at most $0.9a$ in the $m$ units, choose $j$ between $\lceil m/100\rceil$ and $\lfloor99m/100\rfloor$. The sum of the raw station displacements for the two tests at $a$ over $j$ steps and $-a$ over $m-j$ steps is
$$
 R(j)=\operatorname{nint}(vj+aW_j)
       +\operatorname{nint}(v(m-j)-aW_{m-j}),
$$
where $\operatorname{nint}$ denotes nearest integer with fixed rounding of ties by $\lfloor x+1/2\rfloor$. At the extreme choices of $j$ the normalized displacements about $vm$ tend to
$$
 \pm a(0.99^{2/3}-0.01^{2/3}),
$$
whose modulus exceeds $0.9a$. For all large $m$ the first summand changes by zero or one at each step and the second by zero or minus one, since the unrounded step sizes tend uniformly to $v,-v$. Hence $R(j)$ passes through the prescribed integer. Concatenating and using $u^{1/3}+(1-u)^{1/3}\le2^{2/3}$ gives the uniform deterministic lower test
$$
 \mathbb P(K_m<-2a^2)\le4p,\qquad p=10^{-14}
 \tag{W16}
$$
for all these displacements and sufficiently large $m$. This uses only the two lower quantiles. In particular the parent bound in §2 is available for $R\le0.9a$. For bounded larger $R$ use the final subdivision in §2 with $J$ chosen so each displacement is below $0.9a$.

**The high-score test, proved.** Use the segment tests of §1 with threshold $H=D^2/20=500a^2$ but cell width $a$. For the high test let $B=125000=50^3$. Prescribe an outer pair at times $-B,B+1$ whose displacement in its own units is the test at $a$, with spatial midpoint within one mesh of the cell center. Choose the station displacement by the same rounding as in (W14). The earliest qualifying end in the middle slab is at distance at most $D+a/2+o(1)$ from the cell center. Its displacement to the fixed outer terminal, in the added piece's own units, is at most
$$
 a\frac{(2B+1)^{2/3}}{2 B^{2/3}}+
 \frac{D+a/2+o(1)}{B^{2/3}}<0.9a .
$$
The latest qualifying start in the given cell obeys the same bound relative to the fixed outer start. Each extension has length between $B$ and $B+1$ in $N$ units. Thus by (W16) it costs at most $2a^2(B+1)^{1/3}<H/4$ with conditional probability at least $1-4p$. The extended pair would score strictly above zero. The two stops from §1 give test probability at most $2p/(1-4p)^2$ for all sufficiently large $N$.

**Displacement tests, proved.** At a displacement $\sigma D+O(1/W_N)$ for sign $\sigma$, choose the exterior start at the cell center at time $-1$ and the exterior end at time two by prescribing exactly the raw station displacement for $\sigma b_*$ in $3N$ units. Its displacement is $\sigma D+o(1)$ in $N$ units. The two extensions have absolute displacement at most $a/2+o(1)$ and length between one and two, so each costs less than $H/4$ with the same conditional probability. The extended pair would score at least $-3H/2=-3D^2/40$, exceeding the bound $-D^2/6$ in $N$ units from (W14). These tests have the same probability bound as the high test. The terminal-cell tests follow by using the same outer midpoint for the high test, and fixing the outer terminal at the cell center for the displacement tests, prescribing the same signed raw displacement. Stop backwards first in this case.

**Counting and conclusion, proved.** The total test probability is below $40p$. At most $205$ choices for the next cell occur after each completed piece. In the dyadic overshoot argument of §1 use the smaller budget $H(k+1)/8$, still with failure $o(1)$ by the same second moment bound. For $k$ pieces and $b$ successes the score is then at most $H(9/8-7k/8+3b)$. Below $k/4$ successes this is at most $H(9/8-k/8)$, so it absorbs the same diameter penalty. The probability for some list with at least $k/4$ successes is at most $[410(40p)^{1/4}]^k\le 2^{-k}$. This proves (W4). With (W16), §§2–5 now give tightness and identification up to the time factor, without using (W3). If (W7) holds the last paragraph of §6 applies unchanged. Under (W15) weak convergence along the subsequence gives the same lower probability for the closed test interval in the limit at each fixed $y_j$. But the limiting variable is $\tau^{1/3}X-y_j^2/\tau$, so this lower bound is impossible as $j\to\infty$ unless $\tau=1$.

**Scope.** The quantiles in (W14) suffice for tightness with the Brownian input. Their tolerances at four displacements do not assert a large-shift asymptotic. The normalization in this statement uses the separate calibration (W7) or (W15). For example (W12) supplies (W14) at large $a$ and (W15) by taking a diagonal sequence. The result is conditional on these quantitative tests and the Brownian row law. It does not assert their validity for arbitrary weights having the sharp vanishing fifth tails.


**Diagonal symmetry, proved.** At $v=1/2$ with $d=0$ only the tests at $a,b_*$ in (W14) are needed. For a negative shift at duration $m$ choose the nearest station obtained by subtracting the positively rounded displacement from $m$. This amounts to rounding ties down for the negative shift. The two summands in $R(j)$ still have changes in $\{0,1\}$ and $\{0,-1\}$ respectively since both rounding conventions are monotone and commute with integer translation. Axis interchange preserves the law and gives the two negative-shift inequalities. The same time calibration as in (W14) is required.

