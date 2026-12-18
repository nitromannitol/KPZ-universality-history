# Scales and large scores in vertex last passage

Let $[i,t]=(i,t-i)$. A path takes steps $0,1$ in $i$ as $t$ increases by one. Let $L_{s,t}(i,j)$ be the maximum arrival sum among paths from $[i,s]$ to $[j,t]$, counting $(s,t]$, with independent copies of a nonconstant real weight $Y$ such that $\mathbb E e^{c_*|Y|}<\infty$ for some $c_*>0$. Write $m=\mathbb EY$ and $M_*=\operatorname{ess\,sup}Y$, allowing $M_*=\infty$. Write $L(x,z)$ for the maximum departure sum from $x$ to $z$, including $x$ and omitting $z$. In the notation of [the third reading copy](../../manuscript/round-03/candidate.md#time-layers-from-the-first-stationary-estimate), let
$$
 f(x)=\lim_{n\to\infty} n^{-1}\mathbb E L_{0,n}(0,\lfloor nx\rfloor),\qquad
 b(d)=\max_{0\le x\le1}(f(x)-dx),\qquad
 \psi_d(x)=b(d)+dx-f(x).
$$
A **contact** of $d$ is a zero of $\psi_d$. Let $\mathcal V=\{x\in(0,1):f(x)<M_*\}$ and $\mathcal D$ be the labels $d$ with all contacts in $\mathcal V$. The score $R(\pi)$ is the arrival sum minus $d(j-i)+b(d)(t-s)$. Write $K_{s,t}(i,j)$ for its maximum, $K_h(y)=K_{0,h}(0,y)$, with impossible scores $-\infty$ and empty scores zero. Put $a_h(y)=-\mathbb E K_h(y)$ and let $c_h$ minimize $\mathbb E K_h(y)^-$, choosing the leftmost minimizer. Use
$$
 A_T=T^{1/8}+\max_{0\le h\le T}\mathbb E K_h(c_h)^-,\qquad
 I_T=\{0\le y\le T:a_T(y)\le M A_T\},\qquad W_T=\#I_T,
$$
over integer displacements, with $M$ a sufficiently large constant depending on the law and the compact label range below. For bounded weights one may keep the original $1$ in place of $T^{1/8}$ throughout.

**Horizontal input.** For each $p>m$, start a horizontal row at $h_i^0=pi$ and iterate $h_i^{n+1}=\max_{r\le i}(h_r^n+\sum_{j=r}^i Y_j)$ with independent rows. Assume
$$
 \mathbb E e^{\theta(h_{i+k}^n-h_i^n-pk)}\le e^{C k\theta^2}
 \quad(n\ge0,\ i\in\mathbb Z,\ k\ge1,\ |\theta|\le c)
 \tag{SA1}
$$
locally uniformly in $p$. For bounded weights this follows from [the two-graph calculation, §2, (TR2)](../../synthesis/03-translation.md#2-a-horizontal-row) after translating and scaling. For weights satisfying (HR1) it follows from [the signed row calculation, (HR2)](../../synthesis/05-rows.md). The scale proof uses no density or log-concavity hypothesis. Section 9 proves the same scale conclusions under a single moment estimate in place of (SA1).

**Theorem, conditional on (SA1) and the insertion step specified in §5.** Every supporting line at a velocity in $\mathcal V$ has label in the open set $\mathcal D$. On $\mathcal V$ the derivative $f'$ exists and is locally $1/2$-Hölder. Each $d\in\mathcal D$ has a single contact $v=v(d)$. For fixed $d$, almost surely all departure differences converge for all lattice pairs along every sequence tending to this direction.

For every compact subset of $\mathcal D$ there are $c,C>0$ and $0<\kappa<1/4$ such that for all $d$ in this set and $1\le h\le T$,
$$
 W_T\asymp A_T^2,\qquad W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{SA2}
$$
The path, width, slope and low-score estimates (LC5), (LC6), (LC10), (LC9) of the reading copy hold in these units. In particular, for $R\ge2$, $T\ge C R^4$, integer $t\in[T/R,T]$ and every prescribed starting interval of length at most $RW_T$,
$$
 \mathbb P\{\text{all paths of duration }t\text{ from this interval score at most }-RA_T\}
 \ge e^{-C R^{13}}.
 \tag{SA3}
$$
For every fixed $D,L\ge1$ there are $p_0>0$, $R_0,T_0<\infty$ such that for $T\ge T_0$ and $|j-i-vT|\le D W_T$,
$$
 \mathbb P\{\text{some path from }[i,0]\text{ to }[j,T]\text{ scores above }LA_T
             \text{ and stays in }|k-i-vt|\le R_0W_T\}\ge p_0.
 \tag{SA4}
$$
Here $[k,t]$ ranges over vertices of the path. At such displacements $|K_{0,T}(i,j)|/A_T$ has a uniform exponential tail. Constants can depend on the law, the fixed compact set enlarged slightly in $\mathcal D$, the bounds in (SA1), and on $D,L$ in the last assertions.

The main change is proved before the stationary input is used. When a score is low, the negative forward maxima give disjoint sets of sites, each certifying that every path has a bad segment. This is the band argument of [the unified manuscript, lines 11296–11329](../../../../unified/kpz-unified-short.tex#L11296-L11329). Stopping at both ends first gives exactly (LC4) with the original width defined from means. Using the same inequality in reverse then proves (SA4) from one long path. This replaces the density argument (H3), even for a two-point law. We also give a direct check that saturated contacts have zero slope, so no classification by the percolation threshold enters the theorem.

## 1. Concentration, the shape and its contacts

**Concentration, proved.** Let $X$ be the maximum of a finite nonempty family of up-right path sums with deterministic additive prices in a lattice square of side $n\ge1$. Then
$$
 \|X-\mathbb EX\|_u\le C u\sqrt n\qquad (u\ge1).
 \tag{SA5}
$$
The bound is independent of the prices and family. For small $|t|$ tilt the product measure by $e^{tX}/\mathbb E e^{tX}$. Under this law every conditional one-site probability of $|Y|>z$ given the other sites is at most $C e^{-c z}$. Indeed replacing the site by zero changes $X$ by at most $|Y|$, so the ratio is bounded by $\mathbb E[\mathbf1_{\{|Y|>z\}}e^{|t||Y|}]/\mathbb E e^{-|t||Y|}$.

A chain of $k$ distinct sites in path order has two nondecreasing coordinate lists. For $1\le k\le2n+1$ there are at most $\binom{n+k}{k}^2\le(Cn/k)^{2k}$ choices. Successive conditioning bounds the probability that a prescribed list is above $z$ in absolute value by $(Ce^{-cz})^k$. Thus the expected maximum count over paths is at most $C n e^{-c'z}$, by summing $\min(1,(C n e^{-cz/2}/k)^{2k})$ over $k$. For a numerator below $1/2$ sum a geometric series, otherwise split at twice the numerator. Integration, decreasing the range of $t$ if needed, gives
$$
 \mathbb E_t\max_\pi\sum_{i\in\pi}(1+Y_i^2)e^{|t||Y_i|}\le C n .
$$

Apply the variance inequality for independent coordinates to $e^{tX/2}$, resampling site $i$ to get $X^{(i)}$. By symmetry retain $X>X^{(i)}$ in each squared difference, canceling the factor $1/2$. On this event a chosen original optimizer uses $i$, and $X-X^{(i)}\le |Y_i|+|Y_i'|$. The mean value bound, integration of the fresh draw and the preceding estimate give
$$
 \operatorname{Var}(e^{tX/2})
 \le C t^2\mathbb E\left[e^{tX}\max_\pi\sum_{i\in\pi}(1+Y_i^2)e^{|t||Y_i|}\right]
 \le C n t^2\mathbb E e^{tX}.
$$
For $|t|\le c/\sqrt n$ the centered log moment at $t$ is at most twice its value at $t/2$ plus $C'nt^2$. Iteration gives an upper bound $2C'nt^2$ since the derivative at zero vanishes. Exponential Markov gives (SA5).

**Shape, proved.** Superadditivity gives a homogeneous concave shape on rational rays and bounds every mean by its shape. For $\lambda>0$ small the path count gives the upper bound
$$
 f(x)\le\frac{\log\mathbb E e^{\lambda Y}-x\log x-(1-x)\log(1-x)}{\lambda}.
$$
Sending $x$ to either endpoint and then $\lambda$ to zero gives continuity there, since $f\ge m$. For the uniform lower approximation to means round both displacement coordinates down to multiples of $\lfloor n/K\rfloor$ for fixed large $K$. This uses finitely many rational rays, and the remaining deterministic continuation costs mean $m$ per step with at most $2n/K$ steps. Uniform continuity and then $K\to\infty$ give uniform convergence of the normalized means. By (SA5) it also holds almost surely and in first mean for all pairs in boxes of side $O(n)$ at duration $n$, using polynomially many pairs. These statements cover arrivals and departures separately. The two opposite boundary paths of displacement $(n,1)$ give independent sums of $n$ terms after canceling the common endpoint. The central limit theorem gives expected gain at least $c\sqrt n$ over the mean. Reflection gives the other axis. Thus for $p=b(d)+d$ both $p$ and $b(d)$ exceed $m$ uniformly on compact label sets, and contacts stay uniformly interior.

**No nonhorizontal support at saturation, proved.** Suppose $f(w)=M_*<\infty$. For $a<M_*$ call sites above $a$ open. For each fixed $h\ge1$ let $R_h(a)$ be the rightmost station reached in $h$ steps from the full half-line $i\le0$ using only open arrivals. This variable is bounded above by $h$ and has a geometric lower tail by independent vertical trials. We claim
$$
 \mathbb E R_h(a)\ge hw .
 \tag{SA6}
$$
Indeed a maximizing path from zero to $\lfloor nhw\rfloor$ in $nh$ steps has $o(n)$ nonopen arrivals in probability by the shape limit. For a fixed list of at most $\delta n$ blocks of $h$ steps update an upper bound on the position from zero, advancing by $h$ on the list and otherwise by the ordinary right edge from the entire half-line up to that bound. This dominates every path with only open arrivals outside the list. Its increments off the list are independent copies of $R_h(a)$ by fresh layers and translation. If (SA6) failed, then for small fixed $\lambda>0$,
$\log\mathbb E e^{\lambda R_h(a)}-\lambda hw<0$.
Exponential Markov therefore gives an exponentially small probability of reaching $\lfloor nhw\rfloor$, uniformly for small $\delta$, with exponent bounded away from zero. The list count is at most $\exp(n[-\delta\log\delta-(1-\delta)\log(1-\delta)])$ for $\delta<1/2$. Sending $\delta$ down contradicts the shape limit.

For $h=1$ the right edge is one minus the number of failed trials before the first open site scanning leftwards from one. Thus (SA6) forces a positive atom at $M_*$. Passing $a\uparrow M_*$ for each fixed $h$ gives (SA6) for paths of top weights alone by the geometric bound and finiteness of the relevant cones.

Suppose a supporting slope at $w$ is $-d_0<0$. Choose $B<\infty$ with $\mathbb P(M_*-B\le Y<M_*)>0$, and an integer $l>\max(1,B/d_0)$. Use $n$ blocks of $l$ steps from the half-line, updating the set of reached sites using top arrivals. At each block, with $x$ the current right edge, test whether column $x+1$ throughout the block has weights in $[M_*-B,M_*)$ and the other columns from $x$ to $x+l$ have only top weights. This has fixed conditional probability $\rho>0$. On success the ordinary new edge is $x$. Add the stations $x+1,\ldots,x+l$ to the reached set, each accessible from $x$ by waiting then moving right with loss at most $B$.

Allow this modification on the first $k$ blocks and compare to allowing it on the first $k-1$. On a success in block $k$ the ordinary set $A$ is contained in $H=(-\infty,x]\cap\mathbb Z$. For $D=\{x+1,\ldots,x+l\}$ and remaining ordinary evolution with final edge $r(\cdot)$,
$$
 r(A\cup D)-r(A)\ge r(H\cup D)-r(H).
$$
Indeed $r$ takes unions to maxima, with empty edge $-\infty$. The sets descended from the half-line have infinitely many sites almost surely by the vertical trials. The conditional mean of the right side is $l$ by translation. Thus the fully modified edge $R$ satisfies $\mathbb ER\ge nlw+nl\rho$ by (SA6). It is attainable at loss at most $B N$ where $N$ counts successes, $\mathbb EN=n\rho$. When $R\ge0$ the realizing start lies in $[-nl,0]$. The support inequality gives $d_0(R-nlw)\le BN+E_{nl}$ where $E_{nl}$ is the maximum positive deviation above the mean over these starts and feasible endpoints. This inequality also holds at $R<0$. By (SA5), $\mathbb E E_{nl}=o(n)$ at fixed $l$, a contradiction. Reflection excludes positive slopes.

This last modification is the half-line comparison of [the unified manuscript, lines 6368–6421](../../../../unified/kpz-unified-short.tex#L6368-L6421). The block count yielding (SA6) needs only saturation. A support touching saturation must now be horizontal, and hence cannot touch a nonsaturated point. Closedness of the contact graph and compactness give the assertion about $\mathcal D$ and the uniform gap on its compact subsets.


## 2. A lower tail from disjoint sets of arrivals

**Segment estimate, proved.** In a finite layered subgraph with prescribed sets of starts and terminals on its outer cuts let $K$ be the largest score over all connecting paths. Let $G_s$ be the event that some such path has every segment of score strictly above $-s$. If each centered step is at least $-s$, then for every $k\ge1$,
$$
 \mathbb P(K\le-2ks)\le(1-\mathbb P(G_s))^k .
 \tag{SA7}
$$
This uses only independent site weights and deterministic step prices. At each reachable vertex let $D$ be minus the best score from the starting set. On each edge $D$ increases by at most minus its score, thus by at most $s$. On the left event, every path goes from $D=0$ to $D\ge2ks$. For $0\le j<k$ consider the first visit to $D\ge(2j+1)s$ and the last preceding visit to $D\le2js$. The intervening segment scores at most $-s$, and all its counted arrivals lie in
$$
 B_j=\{z:2js<D(z)\le(2j+2)s\}.
$$
For a fixed set $B$ the event that every connecting path has such a low segment counted entirely in $B$ decreases in the weights in $B$ and uses no others. It implies $G_s^c$. The $k$ observed sets are disjoint.

~~~
     D / s
  4     |                          o
  3     |                     o----'      second set
  2     |                o----'
  1     |          o----'                 first set
  0     |     o----'
        +----------------------------------> time
~~~

The drawing shows two successive crossings. A counted weight belongs to the set of its arrival, including at a boundary of two intervals.

For a finite union of simultaneous tests on disjoint sets, giving each test position its own independent array can only increase the probability. Split one coordinate at a time, conditioning on all others. Each candidate list either fails, succeeds automatically or imposes a lower set condition on that coordinate at a single position. With a shared coordinate the union of these nested conditions has probability equal to the largest position probability. Independent copies give at least this probability. Iterate and drop disjointness in the independent arrays. This proves (SA7) and is the same calculation as [the path count in §2 of the third path note](../../synthesis/03-paths.md#2-counting-paths-by-splitting-one-weight-at-a-time), with sets of arrivals in place of paths.

**Clipping, proved.** On at most $CT^2$ sites put $E_s^\pm=\sum_i(\pm Y_i-s/2)_+$. For $s\ge a T^{1/8}$, each fixed $a>0$ and $z\ge0$,
$$
 \mathbb E e^{c E_s^\pm}\le\exp(C T^2 e^{-c's})\le C_a,\qquad
 \mathbb P(E_s^\pm>z)\le C_a e^{-cz}.
 \tag{SA8}
$$
This follows from independence and the exponential moment. For the lower bound on steps replace $Y$ by $\max(Y,-s/2)$, taking $s/2$ above the absolute deterministic step price. This only helps $G_s$ and raises the maximum by at most $E_s^-$. For bounded weights all uses below take $s$ larger than a deterministic constant or a fixed positive multiple of a diverging scale.

**The fixed-pair estimate, proved.** For each $h\le T$ let $U_h(i)$ and $V_h(j)$ be the free maxima from one start and to one terminal. Both have nonpositive mean. Indeed concatenating independent slabs, choosing the optimizing endpoint successively in forward or reverse time, gives superadditivity of the means. Their limiting rate is zero by §1. Testing $c_h$ shows $\mathbb E U_h(i)^+\le A$ and $\mathbb E V_h(j)^+\le A$ with $A:=A_T$. For $u\ge0$, $0<r\le1$ and a feasible pair with score $K$ of duration $h$,
$$
 \mathbb P(K\ge-u)\ge r
 \quad\Longrightarrow\quad
 \mathbb P(K<-z)\le C\exp\left(-\frac{c z}{u/r+A/r^2}\right)\quad(z\ge0).
 \tag{SA9}
$$
Indeed, for $b>2$, the probability of a prefix score above $bA$ from the prescribed start is at most $2/(b-2)$. Stop at the earliest such end and append the preferred displacement in the unused layers. With conditional probability at least $1/2$ it costs at most $2A$. Apply the bound on $\mathbb E U_h^+$. Stop backwards for suffixes using $V_h$. Each stop leaves the uncounted layers independent.

Take $b=2+8/r$. Except on probability at most $r/2$ all prefixes and suffixes obey these upper bounds. Thus $G_s$ holds with probability at least $r/2$ for $s=u+C A/r$ with $C$ sufficiently large. Apply (SA7) after the lower clipping and (SA8) to obtain $\mathbb P(K\le-3ks)\le (1-r/2)^k+C e^{-c k s}$ for $k\ge1$. This gives (SA9). Integration gives (LC4), including its dependence on $r$, before we know the width or a path estimate.

## 3. The upper bound on every segment

**A moving interval, proved.** Put $q=c_T/T$ and $W=W_T$. In each fixed time interval of $T$ steps let $\operatorname{diam}_q(\pi)$ be the diameter in the coordinate $i-qt$. For a fixed interval of width $W$ in that coordinate,
$$
 \mathbb P\left\{\sup_{\pi}\left(\frac{R(\pi)}A+
          c\frac{\operatorname{diam}_q(\pi)}W\right)>z\right\}
 \le C e^{-cz}\qquad(z\ge1),
 \tag{SA10}
$$
over every segment with either endpoint in the interval. Here and below constants may change at each occurrence.

First $A$ is nondecreasing in $T$ and subadditive by concatenation. By exchanging tails of paths from $0,1$ to $y+1,y$ on the same two cuts, $a_T$ is convex on integers. Hence $I_T$ is an interval. Sums of up to three preferred displacements of combined duration $T$ lie in $I_T$ for $M\ge3$. Subtract sums with the same remainder to obtain $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. Thus $c_r-qr$ is additive to error $2W$ modulo $T$, splitting at $T$ for a wrap. Average in the other argument to get $|c_r-qr|\le2W$ for $0\le r\le T$.

From $W$ consecutive starts the probability of a free score above $zA$ at duration $T$ is at most $8/z$ for $z\ge4(M+1)$. Prepend an independent $T$-slab whose translate of $I_T$ covers the starts. Conditional on the best start, the loss on the incoming connection has mean at most $(M+1)A$ by the free positive-part estimate. Use Markov twice, including $\mathbb E U_{2T}^+\le2A$.

Use a cell of width $DW$, a large integer $D$, and put $H=\epsilon DM$. We claim that the probability of a segment starting in this cell with either score at least $HA$, or absolute moving displacement at least $DW$ and score at least $-HA$, is at most $10^{-12}$. Stop at the earliest possible end and append a preferred link, then on the relaxed event ending at the last cut stop at the latest possible start and prepend a preferred link. Each extension costs at most $2A$ with conditional probability at least $1/2$. Each changes the moving displacement by at most $2W$. Thus at factor four in probability it suffices to test full paths with starting cell enlarged by $2W$ on each side and thresholds relaxed by $4A$ and $4W$.

The free maximum there exceeds $HA/2$ with probability at most $CD/H$ if $\epsilon D$ is sufficiently large. For a large right displacement round the start up to the next grid point $i'$ of mesh $\lfloor DW/8\rfloor$. All the boundedly many preferred grid scores are at least $-HA$ except with probability $C/H$. The terminal lies at or beyond $i'+c_T+DW/2$. Switch with the preferred path from $i'$ and subtract the free upper bound at the original start. Thus the score from $i'$ to this terminal is at least $-4HA$.

Put $y=c_T+\lfloor DW/2\rfloor$ and discard $y>T$. Let $r$ be the probability of some score at least $-4HA$ from $i'$ to a terminal at or beyond $i'+y$. A preferred path ending at $i'+y$ scores at least $-2A$ with probability at least $1/2$. The two increasing events have intersection probability at least $r/2$ by positive association. If $r>0$, then exclude a free score above $4A/r$ from the second start, at cost at most $r/4$. Switching and translation give $\mathbb P(K_T(y)\ge-(4H+2+4/r)A)\ge r/4$. Hence by (SA9)
$$
 c D M A\le a_T(y)\le C(H/r+1/r^2)A.
$$
The lower bound follows by convexity from $c_T$ through the first point outside $I_T$. Thus $r\le C(\epsilon+(DM)^{-1/2})$. Round down and reverse left and right for the other displacement. Choose $\epsilon$ small, then $D$ large, then $M$ large to obtain the claim.

Clip the weights above at $HA/2$ so each step scores at most $HA$, increasing $M$ if necessary. The tests for this array imply the original tests. Cut each path when its score since the preceding cut first reaches $HA$ or its absolute moving displacement first reaches $DW$. Completed pieces score at most $2HA$ and below $-HA$ unless the test occurs. The final incomplete piece scores at most $HA$. For $l$ completed pieces at most $2\cdot5^l$ lists of starting cells are possible, partitioning space into cells of width $DW$. For a fixed list, $k$ specified tests with ordered disjoint counted layers cost at most $10^{-12k}$ by stopping successively at the earliest possible end of each. Therefore existence of a path with $l\ge1$ completed pieces and at least $l/4$ successes costs at most $2\cdot10^l10^{-3l}$. Otherwise the score is at most $(1-l/4)HA$. The diameter is at most $2(l+1)(DW+1)$. With $c\le H/[16(D+1)]$ the penalized quantity is at most $2H$ off the exceptional event and at most $4H(l+1)$ always. Sum over $l$ and restore weights by (SA8) on the $O(T^2)$ possible sites. Running the proof backwards using departures, with the same fixed-pair laws and free bounds, gives the terminal assertion.

**Width from the shape, proved.** Let $\ell_d(s)$ be the length of $\{\psi_d\le s\}$ in $[0,1]$. Then
$$
 |Tx-c_T|\le C W(1+T\psi_d(x)/A),\qquad W\asymp T\ell_d(A/T).
 \tag{SA11}
$$
Group stations at time $rT$ in cells of width $W$ shifted by $rc_T$. By (SA10), the maximum $Y_{ij}$ between cells $i,j$ of consecutive cuts in units $A$ satisfies $\mathbb E e^{\theta Y_{ij}}\le C e^{-2\delta |i-j|}$ for some $\theta,\delta>0$. Sum products over cell sequences across $n$ independent slabs, retaining half the decay for net displacement. This gives $\mathbb E e^{\theta K_{nT}(y)/A}\le C^n e^{-\delta|y-nc_T|/W}$. Jensen with $y=\lfloor nTx\rfloor$ and the mean shape limit prove the first bound. For the reverse width inequality use $a_T(y)\ge T\psi_d(y/T)$ and dilation towards a contact, which gives $\ell_d(Ms)\le M\ell_d(s)$. The extra lattice unit is absorbed since the shape is uniformly Lipschitz near contacts and $A\ge1$. Each contact $v$ satisfies $|vT-c_T|\le CW$, so (SA10) holds also with $v$ as speed by a bounded cover.


## 4. Two scale comparisons before insertion

**The projection, proved.** We have $T\le C W A^2$. Fix the terminal at zero. A maximizing path for $V_T(0)$ lies in a deterministic tube of radius $C W$ with probability at least $3/4$ by (SA10) and the preferred trial. Also $\|V_T(0)\|_2\le C A$ by (SA9) and (SA10). Uniform shape convergence at rounded contacts gives $A_T=o(T)$ uniformly on compact label sets, splitting the maximum in its definition at a fixed large duration. Uniform convergence at all endpoints implies that the maximizing displacement divided by $T$ has $\psi_d$ tending to zero in probability. Hence the raw sum along the path is at most $(a-\delta)T$ with probability tending to one, where $\delta>0$ and $a$ are fixed with
$$
 \sup_{d,\ v:\psi_d(v)=0} f(v)<a-\delta<a<a+\delta<M_* .
$$
Here the supremum is over the chosen compact label set.

With probability at least $7/8$ all paths to zero have $\sum (a-Y_i)_+\mathbf1_{\{a-Y_i>B\}}\le\delta T/2$ for some fixed $B$. Indeed the counting estimate of §1 at $t=0$ bounds the expected maximum of this sum by $C T e^{-cB}$ after decreasing $c$. Consequently with probability bounded below the selected optimum stays in the tube and uses at least $\delta T/(2B)$ weights at most $a$. Let $S$ sum the centered weights in the tube. In the two-copy formula for covariance with each weight, every product of differences is nonnegative. At such a visited site retain the fresh draw above $a+\delta$, which raises the score by at least $\delta$. Thus $cT\le\operatorname{Cov}(V_T(0),S)\le C A\sqrt{TW}$.

**Low connections, proved.** Suppose $A$ is large, $\max_{h\le T}\mathbb E K_h(c_h)^-\ge A/2$ and, for some $a_0>0$,
$$
 W_h/W_T\ge a_0(A_h/A_T)^2\qquad (1\le h\le T).
 \tag{SA12}
$$
There is a deterministic $b_T\in[1,T]$ such that between every two prescribed intervals of length at most $RW_T$ on cuts $b_T$ steps apart every connection scores at most $-A/8$ with probability at least $\exp(-C_{a_0}(1+R)^2)$, for $R\ge1$.

Take $t$ attaining the maximum in this hypothesis. Every pair at duration $t$ has probability at least $p>0$ of scoring below $-A/4$. Indeed if this probability is below $1/2$, then (SA9) bounds the second norm of the negative part by $C A$. Its mean is at least $A/2$, so Cauchy–Schwarz gives the claim. Let $u$ be the first height with $A_u\ge\epsilon A$. For sufficiently large $A$ subadditivity gives $A_u\le2\epsilon A$ and $4u<t$ for $\epsilon<1/16$, since $A_t\ge A/2$. On the middle $b_T=t-2u$ steps choose the best connection between windows of $W_u$ sites. Fix outer endpoints so the two attachments use displacements in $I_u$. Conditional on the middle, the mean negative cost of both attachments is at most $2(M+1)A_u$ by independence. Choose $\epsilon$ with $32(M+1)\epsilon<p/2$. A middle score above $-A/8$ then gives an outer score above $-A/4$ except with probability at most $p/2$. This leaves probability at least $p/2$ for the desired middle upper bound, including unreachable windows. Cover both intervals using $W_u\ge a_0\epsilon^2 W_T$ and intersect the decreasing events by positive association.

~~~
          outer endpoint
                *
               / \
           [-------]      cut t-u
           |       |
           [-------]      cut u
               \ /
                *
          outer endpoint
~~~

Each end of the best middle connection can be attached by a displacement in $I_u$. The two attachments use fresh layers.

**Stationary construction, proved given (SA1).** Use the horizontal update at $p=b(d)+d$ and write $H_i(t)=h_i^{t-i}$ for $t\ge i$. Each fixed-depth launch is finite with integrable excess over $pi$ by a Chernoff bound over a polynomial number of paths at horizontal displacement $l$ using $p>m$, and by the vertical trial. At depth $r\ge1$,
$$
 H_0(r+k)-H_0(r)
 =\max_{l\ge0}\{B_l+L_{r-l,r+k}(-l,0)-pl\},
 \qquad B_l=H_{-l}(r-l)-H_0(r)+pl.
$$
The formula allows horizontal steps on the starting row since $r\ge1$. For $l>Dk$ with $D$ large, the path count $\binom{k+l}{k}\le e^{\epsilon l}$ with small $\epsilon$, and the mean gap imply
$\mathbb P(L_{r-l,r+k}(-l,0)-pl>-a l+z)\le Ce^{-c(l+z)}$
for small fixed $a>0$, $z\ge0$. Testing (SA1) at a small negative coefficient gives
$$
 \mathbb P(B_l>a l/2+z)\le C e^{-c(l+z)},\qquad l\ge1,\quad z\ge0.
 \tag{SA13}
$$
For each $l>Dk$ the vertical trial has probability at most $Ce^{-c(l+z)}$ of scoring below $-a l/4-z$ by increasing $D$ and using the exponential moment. Comparing each distant term with this trial and summing over $l$ shows that truncation to $l\le Dk$ costs $O(u)$ in $L^u$.

Replacing $B_l$ by zero on the truncated range costs $Cu\sqrt k$ in $L^u$ by (SA1). Indeed testing (SA1) at both signs of $c/\sqrt l$ gives the norm bound $Cu\sqrt l$ for each $B_l$. Dyadic subdivision of an interval of length at most $2Dk+2$ gives at level $j$ a largest increment of norm at most $Cu\sqrt k\,2^{-j(1/2-1/u)}$ for $u\ge4$ by summing moments. Use order four for smaller $u$. The remaining maximum has centered norm $Cu\sqrt k$ by (SA5) and mean $m_k$ independent of $r$. The shape limit gives $m_k/k\to b(d)$ since
$\sup_{z\ge0}((1+z)f(z/(1+z))-pz)=b(d)$
and $D$ may include all maximizing ratios.

Translate the depth origin to a uniform depth among $1,\ldots,N$ independent of the array and pin the field at the new origin. Fixed unit increments are tight by the preceding bounds. Extend to negative depths arbitrarily for this limit, since each fixed neighborhood visits the extension with probability tending to zero. A subsequential joint weak limit on the countable product has stationary differences by horizontal stationarity and telescoping the depth average. Recursion passes by continuity. Each layer of differences is independent of strictly later weights on finite cylinders. Uniform integrability gives horizontal mean $p$. If the vertical mean is $q_0$, then $|kq_0-m_k|\le C\sqrt k$ for all $k$, so $q_0=b(d)$. Thus centered increments on both axes have $L^u$ norms at most $Cu\sqrt k$. Splitting same-layer increments along these axes and repeating dyadic subdivision gives
$$
 \left\|\max_{|i|\le l}|H_i(t)-H_0(t)-di|\right\|_u\le C u\sqrt l.
 \tag{SA14}
$$

**The upper comparison, proved given the stationary construction.** Suppose $A_T^2/W_T$ is unbounded. Replace each selected height by the maximizing index up to that height for this ratio at the same label. Then (SA12) holds with $a_0=1$, $W=o(A^2)$ and $T^{1/8}=o(A)$ by the projection. The low connection estimate applies. Take $h=b_T$, a fixed terminal $j$, $i_0=j-c_h$ and $Z_i=H_i(0)-H_0(0)-di$. The free and stationary scores are
$$
 V_j=\max_i K_{0,h}(i,j),\qquad
 J_j=\max_i\{K_{0,h}(i,j)+Z_i-Z_{i_0}\}
     =H_j(h)-H_{i_0}(0)-d c_h-hb(d).
$$
In particular $\mathbb E J_j=0$. On shells of radius $lW$ for $l=1,2,4,\ldots$, (SA14) bounds the probability of a spatial error exceeding $(z+\delta l)A$ by $Ce^{-c(z+\delta l)/\sqrt l}$. Summing and taking $\delta$ small in (SA10), using $|qh-c_h|\le2W$, shows that $\|J_j\|_2+\|V_j\|_2\le CA$ and both optima stay in the tube of radius $LW$ about the line through $j$ of speed $q$ except on probability $Ce^{-c\sqrt L}$. For the lower tail use the trial at $i_0$ and (SA9).

On confinement $|V_j-J_j|$ is at most the profile oscillation on radius $(L+2)W$. By (SA14) and Cauchy–Schwarz,
$$
 \|V_j-J_j\|_1\le C_L\sqrt W+C A e^{-c\sqrt L}.
$$
In the same tube let $\widehat V_j$ be the restricted free maximum floored at $-LA$. Then $\|V_j-\widehat V_j\|_1\le C A e^{-c\sqrt L}$ by confinement and (SA9). Translate the terminal by $\lceil3LW\rceil+2$ to $j'$. The restricted variables are independent copies, whereas $\|J_j-J_{j'}\|_1\le C_L\sqrt W$ by (SA14) on the two cuts. Conditional Jensen bounds $\|\widehat V_j-\mathbb E\widehat V_j\|_1$ by $\|\widehat V_j-\widehat V_{j'}\|_1$. Since $\mathbb EJ_j=0$, sending the sequence to infinity and then $L$ to infinity proves $\mathbb E|V_j|=o(A)$.

But all paths from the starting interval of radius $RW$ on this line score at most $-A/8$ with probability bounded below by the low connection estimate with the other interval a singleton. The same event for the remaining starts has probability at least $1/2$ for large fixed $R$ by (SA10). Both decrease. Their intersection contradicts $\mathbb E|V_j|=o(A)$. Thus $A_T^2\le C W_T$.


## 5. Differentiability, insertion and the two powers

**Differentiability, proved under §4.** The two comparisons imply $W\ge c\sqrt T$ and $W^3\ge cTA^2$. By (SA11) this gives $\ell_d(s_T)\ge c s_T^{2/3}$ at $s_T=A/T$. Since $A\le C\sqrt T$, take the first dyadic $T$ with $s_T\le s$. Then $s_T>s/2$ for small $s$ by monotonicity of $A_T$. Thus $\ell_d(s)\ge c s^{2/3}$ for all small $s$. For supports of slopes $d_1>d_2$ at $x\le y$, the two tangents bound the middle label's sublevel length by $y-x+4s/(d_1-d_2)$. Locally these middle labels stay in a compact subset of $\mathcal D$ since the interval of supporting slopes at each nonsaturated point lies there by §1, and the support graph is closed with locally bounded slopes. Taking $s$ small at $x=y$ excludes corners. For $y>x$ choose $c s^{2/3}=2(y-x)$ to get $d_1-d_2\le C\sqrt{y-x}$.

**Identification, proved under §4.** Write $H([i,t])=H_i(t)$. Reverse both axes of the stationary field to obtain a departure cocycle $B(x,y)=H(-x)-H(-y)$ on the reversed weights. It dominates departure sums and attains equality on paths that choose a maximizing predecessor at each step. The increment bounds of §4 give sublinear centered errors simultaneously on every forward cone by a union bound and summability. Thus every accumulation velocity of every such path is a contact by the shape limit.

Fix $d$ and sample fields also at $d\pm1/n$ for all sufficiently large integers $n$ on the same array by conditional sampling. Their contact intervals are strictly ordered by concavity and differentiability. For $y=x+e_1$ the departure difference $L(x,z)-L(y,z)$ is nonincreasing in terminal station on a common layer by exchanging tails. At targets on a recovering path from $x$ it dominates the corresponding field difference, and along one from $y$ it is bounded above by that difference. Thus the path from $x$ at $d-1/n$ supplies a lower bound, the path from $y$ at $d+1/n$ an upper bound, uniformly in a neighborhood of the middle contact interval on sufficiently late layers. The same bounds contain the middle field difference by testing its two paths. For vertical edges monotonicity reverses and the labels exchange roles. The nonnegative bracket widths have means tending to zero by continuity of $p,b$. Their infimum is zero almost surely for every edge simultaneously. Telescoping gives convergence along every sequence approaching the contact interval, and one deterministic sequence gives the weight-measurable version. The event of vanishing oscillation is measurable by countability of targets and a countable sequence of neighborhoods.

**Insertion, conditional on [the two-source argument, (INS1)](../../synthesis/03-insertion.md).** For the stationary centered layer increments $Z_l$ this gives
$$
 \mathbb E Z_{l+1}^2-\mathbb E Z_l^2
 \ge\mathbb E(Y-p)_+^2+\mathbb E(Y-b(d))_+^2\ge c>0\qquad(l\ge1).
$$
Here $\min(p,b(d))\le f(v)$ at a contact, and §1 gives the uniform gap. The hypotheses just verified are differentiability at the chosen contact, integrable squared increments and convergence along every sequence there. For signed weights in the first-mean argument of that note replace the nonnegative difference $D_i(Z)$ by $D_i(Z)-Y_U\ge0$ since a first step to $U+e_i$ is available. The mean comparison is unchanged after subtracting the same variable from the limit. The departure reversal includes the two integrable endpoint terms already written there. For exceptional prices approach from below, using the bound $\Psi(q-s-X)\le\Psi(q)$ on $s+X\le0$. The missing weight is sampled before exposing further unused weights, and the two-source comparison uses no lower bound on its realized value. These are the only law adjustments to that input.

By (SA14), fourth-moment interpolation and centering give $\mathbb E(Z_l)_+\ge c\sqrt l$ for $l\ge2$. Test the stationary maximum with the two extreme displacements of $I_T$, pinning the input at one of them. The mean zero maximum is at least in expectation $\mathbb E(Z_{W-1})_+-2(M+1)A$ since each trial has negative cost at most $(M+1)A$ in mean. This proves $W\le CA^2$. Thus $A\ge c T^{1/4}$, (SA12) holds at all heights with a uniform $a_0>0$, and the low connection estimate now applies at every large height.

**Large losses, proved under the preceding bounds.** For $r=T/h$, $X=W_T/W_h$, (SA11) and dilation give
$$
 c\le X\le C r\max(1,A_T/(r A_h))\le C(r+\sqrt X),\qquad X\le C' r.
 \tag{SA15}
$$
For the event (SA3) use (SA10) in the contact frame. With probability at least $1/2$ all paths from the starting interval leaving a window of radius $C_1 R W_T$ score at most $-RA_T$, by covering the starts by $O(R)$ cells. With probability at least $1/2$ every segment starting in this wider window scores at most $C_2 RA_T$ by the same bound. Both events decrease.

Take $m=\lfloor T/(K R^4)\rfloor$ for a large fixed integer $K$, increasing the threshold on $T/R^4$ to ensure $m$ is sufficiently large. Use $B=\lfloor T/(Rm)\rfloor$ consecutive blocks of duration $b_m$, which fit since $B b_m\le T/R$. Require the low connection estimate across the entire wider window at each block. The joint probability including the two previous events is at least
$$
 \tfrac14 \exp\{-C B(1+R W_T/W_m)^2\}
 \ge \exp(-C_K R^{13})
$$
by positive association, $B\asymp K R^3$ and (SA15). Inside the window the loss is at least $B A_m/8-C_2 R A_T$. Since $A_m/A_T\ge c/(\sqrt K R^2)$, choosing $K$ large proves (SA3).

**Lower power, proved.** If $W_T\le2W_h$, then $A_T\le C A_h$. With probability at least $1/2$ a preferred path of duration $T$ stays within $C W_T$ of the contact line and has every segment scoring at least $-C A_T$. Indeed use Markov on its full negative part, then (SA10) for diameter, prefixes and suffixes. Each of the first $\lfloor T/h\rfloor$ disjoint $h$-slabs must therefore allow a path from its deterministic window scoring at least $-C' A_h$. By (SA3) at fixed large radius the probability of this simultaneous requirement is at most $(1-p)^{\lfloor T/h\rfloor}$ for some $p>0$ when $h$ is large. Hence $T/h$ is bounded, also for bounded $h$ by $W_T\ge c\sqrt T$. At an integer factor $B$ above this bound the width more than doubles. Iterate, using (SA15) for the remainder, to obtain the lower power $\log_B 2$. This is the independent-interval argument of [the unified manuscript, lines 11471–11502](../../../../unified/kpz-unified-short.tex#L11471-L11502).

**Upper power, proved.** Write $s=A/T$. For all large $T$,
$$
 \psi_d(x)\le2s\quad\Longrightarrow\quad |f'(x)-d|\le C A/W.
 \tag{SA16}
$$
These points stay uniformly inside $\mathcal V$ by compactness. Let $e=(d+f'(x))/2$, $\delta=|e-d|>0$ and $z$ a contact at $e$. For large $T$ the new label stays in a compact enlargement of the original label set since the derivatives approach $d$ uniformly there. The point $z$ lies between the contacts at $d$ and $x$. Using the tangent at $z$ and then bounding $\psi_d$ by zero from below on the side away from $x$, and by its tangent at $x$ on the other side, gives
$$
 \psi_d(z)+\delta|x-z|\le2s,\qquad
 \psi_e(y)\ge\delta|y-z|-6s.
$$
With $V=A_T(e)$, (SA11) gives $V^2\le C(V+6A)/\delta$. If $\delta W/A$ diverges along a sequence, then $V=o(A)$. At $y=c_T(e)/T$, $T\psi_e(y)\le V$ and changing back to label $d$ costs at most $T(\psi_d(z)+\delta |y-z|)\le V+8A$. The original negative part at $e$ has mean at most $V$, contradicting (SA3) at $R=10$ by Markov. This proves (SA16).

As the sublevel rises from $s$ to $2s$ both ends move by at least $cW/T$ by (SA16). Hence $\ell_d(2s)\ge(1+c_0)\ell_d(s)$ by (SA11). Choose an integer $B'$ large enough that $s_{B'h}\le s_h/2$ by (SA15). Iterating the resulting contraction for lengths, comparing widths only at the two ends and using (SA15) on the remainder, gives upper power $1-\log_{B'}(1+c_0)$. Choose $\kappa$ half the minimum of $1/4,\log_B 2,\log_{B'}(1+c_0)$. Bounded heights change only the multiplicative constants. This proves (SA2), so $\ell_d(s_T)\to0$ and the contact is unique. The first dyadic choice with $s_T\le s$ has $T\ge1/s$, giving $\ell_d(s)\le C s^\kappa$ by dilation. The inequality $\psi_d(v(e))\le |e-d|\,|v(e)-v(d)|$ gives local Hölder continuity of $v$.

## 6. Fixed pairs by two neighboring slopes

**Displaced means, proved under (SA2), (SA11), (SA16).** For every $R\ge1$, all $T\ge1$ and feasible $|y-vT|\le R W_T$,
$$
 \mathbb E K_T(y)^-\le C R^{1/\kappa} A_T .
 \tag{SA17}
$$
In particular (SA9) gives an exponential lower tail in those units. This step uses no simultaneous spatial estimate.

At height $U$ the interval of radius $2a W_U/U$ around $v$ is in the sublevel $\psi_d\le A_U/U$ for a small fixed $a>0$ by (SA16). Take $v'=v\pm a W_U/U$ and $e=f'(v')$. Then $|e-d|\le C A_U/W_U$ and $W_U(e)\asymp W_U$. To check the comparison, write $s=A_U/U$, $s'=A_U(e)/U$. The old interval has new deficit at most $Cs$ by subtracting the affine difference vanishing between the contacts. Hence $W_U(e)\ge c W_U\min(1,s'/s)$ by (SA11) and dilation. Since $W_U(e)/W_U\asymp(s'/s)^2$, this gives the lower bound. If $W_U(e)\ge W_U$, then the old contact is within $a W_U(e)/U$ of the new one, so the same argument with labels interchanged gives the upper bound.

Set $N=(C_0R)^{1/\kappa}$ and $U=\lfloor T/N\rfloor$. If $U$ is below a fixed threshold, then use the deterministic trial of expected negative part at most $CT$. Otherwise (SA2) gives
$$
 a W_U T/U\ge c N^\kappa \max(W_T,W_T(e)).
$$
For $C_0$ large the two displacements $c_T(e)$ thus straddle the entire required window by (SA11). At either displacement the cost in label $d$ is at most
$$
 A_T(e)+C(A_U/W_U)(T W_U/U+W_T(e))\le C N A_T
$$
by the affine difference, (SA15) and monotonicity of $A_T$. Interpolate $a_T$ by convexity and add the bound $\mathbb E K_T^+\le A_T$. This proves (SA17).


## 7. High scores from the same segment estimate

**An unlikely path, proved.** Fix a sufficiently large $H$, let $w=W_H$, $F=A_H$ and use arbitrary intervals of $w$ consecutive starts at a fixed cut. Let $G$ be the event that some path from this interval across $H$ steps has all segments scoring strictly above $-\epsilon F$. For $0<\epsilon\le1/8$ and $H\ge H_0(\epsilon)$,
$$
 \mathbb P(G)\le C\epsilon .
 \tag{SA18}
$$
By (SA3) every path scores at most $-2F$ with probability at least $p>0$ independent of $\epsilon$. After clipping from below at $-\epsilon F/2$, (SA8) shows every path still scores at most $-F$ with probability at least $p/2$ for large $H$. Apply (SA7) with $s=\epsilon F$, $k=\lfloor1/(2\epsilon)\rfloor$. Clipping only helps $G$, so $p/2\le(1-\mathbb P(G))^k$. This proves (SA18) without an interval probability estimate for the value of a maximum.

**A positive prefix or suffix, proved.** At cut $rH$ partition stations into cells of $w$ sites shifted by $r\lfloor vH\rfloor$, with cell zero at time zero containing station zero. Write $Y_{r,ij}$ for the maximum from cell $i$ to cell $j$ of the next cut in units $F$. Let $G_{r,i}$ be the event of (SA18) at its starting cell. For small fixed $\theta>0$, (SA10) gives $\mathbb E e^{2\theta Y_{r,ij}}\le C e^{-c|i-j|}$. By Cauchy–Schwarz and (SA18), for each $\lambda\ge1$,
$$
 \sup_{r,i}\sum_j \mathbb E\!\left[e^{\theta Y_{r,ij}}\lambda^{\mathbf1_{G_{r,i}}}\right]
 \le C(1+\lambda\sqrt\epsilon).
$$
Take $\lambda=\epsilon^{-1/2}$. Across $n$ independent slabs, the probability of a path from zero with score at least $-C_0\sqrt n F$ and $G_{r,i}$ true in at least $n/2$ of its starting cells is at most
$$
 e^{\theta C_0\sqrt n}\big(2C\epsilon^{1/4}\big)^n .
$$
Indeed sum the products of the preceding weights over cell lists and use Markov's inequality. There is no independence assumption inside a slab.

By (SA15) the preferred path at $nH$ has score at least $-C_0\sqrt n F$ with probability at least $3/4$ for a fixed $C_0$. Choose $\epsilon$ small and then $n$ a large fixed integer so the last probability bound is below $1/8$ and $n\epsilon/8>C_0\sqrt n$. Also require confinement of the preferred path to radius $C_1W_{nH}$ about its contact line, losing probability at most $1/8$ on this score event by (SA10). Thus with probability at least $1/2$ more than half the slabs have a segment of this path of score at most $-\epsilon F$. If all prefixes and suffixes of all these slabs scored at most $\epsilon F/4$, and the same upper bound held on whole slabs of the other type, then the full score would be at most $-n\epsilon F/8$. Consequently with probability at least $1/2$ there is a prefix or suffix of some slab, possibly the whole slab, scoring above $\epsilon F/4$, with endpoints in a deterministic moving window of radius $C_n w$ by (SA15).

**Deterministic endpoints, proved.** By a union bound fix one such slab and one of the two orientations with probability at least $1/(4n)$. Write $\eta=\epsilon/4$. Choose $l=\lfloor aH\rfloor$ for small fixed $a>0$ so that $8(M+2)A_l\le\eta F$ by (SA2), reducing $a$ further below if necessary. For a prefix stop at the first successful end in the deterministic window. Append the preferred displacement up to the next multiple of $l$ measured from the beginning of the slab, allowing zero steps and using fresh layers beyond the slab if needed. For a suffix stop backwards and prepend to the previous such cut measured back from the end. The conditional expected negative cost is at most $A_l$ and the extra moving displacement at most $Cw$ by the center bound of §3. Thus with probability at least $1/(8n)$ some score of one of the resulting durations exceeds $\eta F/2$. Its endpoints are in moving intervals of radius $C_n' w$.

There are at most $\lceil H/l\rceil$ possible durations, with fixed cuts for each. Cover each endpoint interval by intervals of $W_l$ sites. Their number is bounded independently of $H$ by (SA2). For some deterministic pair of cuts and intervals, a connection scoring above $\eta F/2$ has probability bounded below. Select its best connection using just the intervening layers. Attach two links of duration $l$ to fixed outer endpoints using displacements in $I_l$. These links are fresh because the event now concerns only the fixed middle layers. The mean total loss conditionally on the middle is at most $2(M+1)A_l$. Take $a$ small enough for this to be at most $\eta F/8$. Markov and (SA11) give constants $c_2,C_2>0$ and deterministic $h,y$ such that
$$
 c_2 H\le h\le 2H,\qquad |y-vh|\le C_2 W_H,\qquad
 \mathbb P(K_h(y)>c_2 A_H)\ge c_2 .
 \tag{SA19}
$$
The extension at a random cut uses the stopping property. For the subsequent attachments only the fixed middle event is retained.

**Prescribing the pair, proved.** Given $D,L$ take $C_D$ such that each prescribed connection of duration in $[T/2,T]$ with displacement within $(D+1)W_T$ of its contact line has score at least $-C_D A_T$ with probability at least $1/2$. This follows from (SA17) and (SA15). Use (SA19) at $H=\lfloor T/N\rfloor$ and put
$$
 J=\left\lceil\frac{(L+C_D+1) A_T}{c_2 A_H}\right\rceil .
$$
By (SA2) and (SA15),
$$
 J\le C_{D,L}\sqrt N,\qquad
 Jh/T\le C_{D,L}/\sqrt N,\qquad
 J|y-vh|/W_T\le C_{D,L}\sqrt{W_H/W_T}\le C'_{D,L}N^{-\kappa/2}.
$$
Fix $N$ large enough that the last two bounds are at most $1/2$ and one. Concatenate $J$ fresh translated links with displacement $y$, then the remaining prescribed connection. All endpoints are feasible for large $T$ since $W_T=o(T)$ and $v$ stays uniformly interior. Independence gives probability at least $c_2^J/2$ of exceeding $LA_T$. By (SA10) the probability of an excursion from a sufficiently large fixed tube by a path of such score is less than half this lower bound. This proves (SA4).

## 8. Dependencies and scope

**Proved reductions.** Sections 1–3, the projection and the low connection estimate in §4 use only the weight hypothesis, independently of the row construction. In particular the projection precedes insertion. The comparison of stationary and free scores needs just the upper bound on stationary increments and the recursion with the indicated means. The lower bound on stationary fluctuations is first used in §5 after differentiability and directional identification. Section 6 needs no stationary path comparison. Section 7 uses the segment inequality a second time, together with the low-score and scale estimates. It replaces (H3) in [the third high-score argument](../../synthesis/03-high.md) and the limiting many-slab argument of [the unified manuscript, lines 15656–15708](../../../../unified/kpz-unified-short.tex#L15656-L15708).

**Conditional scope.** For bounded laws the only imported proofs are [the affine estimate (TR2)](../../synthesis/03-translation.md#2-a-horizontal-row) and [the insertion estimate (INS1)](../../synthesis/03-insertion.md). For two-sided exponential tails the same statement uses (SA1), available subject to [the signed horizontal proof](../../synthesis/05-rows.md) under (HR1). The argument here does not establish (SA1) from an exponential moment alone.

**Testbeds, proved for the hypotheses of (HR1).** Translate by a constant to ensure $\mathbb E Y>0$ and $0<\mathbb P(Y\le0)<1$. Write $S(x)=\mathbb P(Y>x)$ and $F=1-S$. The two required bounds have the form
$$
 S(u+v+l)\le C e^{-cl} S(u)S(v),\qquad
 F(-u-l)\le C e^{-cl}F(-u)\qquad (u,v,l\ge0).
$$
For a Gaussian, the density ratio at $x+a$ and $x$ is decreasing in $x$ for each $a\ge0$. Consequently $S(x+a)/S(x)$, its average over the tail beyond $x$, decreases as well. Taking $x=u$ and then $x=v$ bounds the first ratio by $S(l)/S(0)^2$. Reflect for the second bound. For $Y=E+V$ with $E$ independent rate-one exponential and $V$ a translated bounded or Gaussian variable, $S(x)\asymp e^{-x}$ on $x\ge0$. Indeed condition on $V$ for the upper bound $e^{-x}\mathbb E e^V$, and retain $V\ge-B$ for a fixed large $B$ for the lower one. The left bound follows by conditioning on $E$ and applying the reflected Gaussian estimate uniformly at $u+E$, or directly from a finite lower endpoint. This includes every fixed positive perturbation size.

**Use for spatial bounds, conditional on the simultaneous comparison in [the layer proof, §5](../../synthesis/02-layers.md#5-uniform-spatial-estimates-without-a-mean-cost-lemma).** In the reading copy, the subsequent simultaneous spatial comparison can use a single fixed rule choosing the rightmost maximizing predecessor at every site for each stationary field. The resulting paths preserve order by coalescing whenever they meet. This suffices for both switching inequalities. For unbounded weights, reversal adds at most twice the maximum absolute endpoint weight. In a moving window of radius $R W_T$ and $T$ layers this exceeds $z R A_T W_T^{-\kappa/4}$ with probability at most $C e^{-c z}$ for $z,R\ge1$ by (SA2) and a union over $O(RT^2)$ sites. The minimum nonzero spatial distance is $1/W_T$, so this error is absorbed in the Hölder estimate. These changes concern the scale and support arguments only. In particular (SA18) says nothing about a density of a priced maximum or the later comparison of terminal choices.

## 9. A weaker horizontal hypothesis

**Variant, proved as a reduction.** In the theorem replace (SA1) by the single estimate
$$
 \|h_{i+k}^n-h_i^n-pk\|_\gamma\le C\sqrt k
 \quad(n\ge0,\ i\in\mathbb Z,\ k\ge1)
 \tag{SA20}
$$
for some $\gamma>2$, uniformly on compact slope intervals. Keep the two-sided exponential moment of the site law and the same insertion input. Then all conclusions of the theorem hold. The stationary bounds after identification hold at order $\gamma$. This variant makes no assertion about exponential tails for the stationary field.

**Vertical increments, proved under (SA20).** Use ordinary lattice coordinates $(x,y)$ in this section. The truncated maximum of §4 over $l\le Dk$ now has $L^\gamma$ error at most $C\sqrt k$ relative to the deterministic mean $m_k$ for the corresponding maximum with $B_l=0$. Indeed use the same dyadic sum at order $\gamma$ and (SA5). Restoring the omitted terms adds a nonnegative error with tail
$$
 \mathbb P(\text{error}>z)\le C(k+z)^{-\gamma/2}\qquad(z\ge0).
$$
For the contribution of the path sums and the vertical trial the earlier exponential estimates still apply. For the profile bound $\sup_{l>Dk}(B_l-a l/2)$ on doubled intervals $L\le l\le2L$ by dyadic subdivision and Markov. The sum of $C L^{\gamma/2}/(L+z)^\gamma$ over these $L$ is bounded by $C(k+z)^{-\gamma/2}$. Thus the vertical construction and passage of means work at each order $1<q<\gamma/2$. In particular $|m_k-kb(d)|\le C\sqrt k$. Write $\bar H(x,y)=H(x,y)-px-b(d)y$ for the centered stationary field, now indexed by ordinary coordinates. The upper tail of a centered vertical increment at $z\ge C\sqrt k$ is at most
$$
 C k^{\gamma/2}z^{-\gamma}+C(k+z)^{-\gamma/2}.
 \tag{SA21}
$$
The negative part has $\gamma$-norm at most $C\sqrt k$ since restoration only raises the score. These estimates pass by weak convergence using open tail events and truncation of moments. All differences at or below a horizontal row remain independent of strictly higher weights by the same finite-cylinder argument.

**Uniformity on a layer, proved.** Let $X_i=\bar H(-i,i)-\bar H(0,0)$ for $i\ge0$. The maximum of $X_i^-$ over $0\le i\le k$ has $\gamma$-norm at most $C\sqrt k$ by dyadic subdivision, using the negative vertical increment bound and the horizontal estimate on every link. For the positive maximum the corresponding sum $\sum_j 2^{-j(1/2-1/q)}$ diverges when $q\le2$. Stop at the first $i\le k$ with $X_i>z$. Append a path up to row $k+1$ with horizontal displacement between zero and $Dk$, requiring a vertical first step. With conditional probability at least $1/2$ its best centered score is at least $-C\sqrt k$.

To see this, after the first step there are $r=k-i$ vertical steps left. If $r>0$, then optimize over displacement $0\le l\le Dr$. After reversal the resulting maximum has the law of the affine maximum of mean $m_r$ with departure sums instead of arrival sums, after subtracting $rb(d)$. Changing endpoints costs the maximum of $O(k)$ absolute weights times two, of mean $O(\log(2k))$. The centered error in first norm is therefore $O(\sqrt k)$ by (SA5), the bound on $m_r$ and the first step. For $r=0$ use only that step. All involved rows are fresh since the test stops in increasing order of the second coordinate.

By domination this gives
$$
 \mathbb P\left(\max_{i\le k} X_i>z\right)
 \le 2\,\mathbb P\left(
 \max_{-k\le j\le Dk}\bar H(j,k+1)-\bar H(0,0)>z-C\sqrt k\right).
$$
On the right use (SA21) once vertically and (SA20) with dyadic subdivision horizontally. Thus the bound (SA21), up to constants, holds for $\max_{0\le i\le k}|X_i|$ as well. By translating the interval the maximum of the absolute increments in the opposite orientation is bounded in law by twice this maximum. In particular both have $q$-norm at most $C_q\sqrt k$.

**Comparison before differentiability, proved.** On the sequence $W=o(A^2)$ from §4, use (SA21) in shells of radii $lW$, $l=1,2,4,\ldots$. The expected excess of the maximum absolute row difference there over $\delta lA$, for fixed small $\delta>0$, is at most
$$
 C_\delta\big((lW)^{\gamma/2}(lA)^{1-\gamma}+(lW)^{1-\gamma/2}\big)
 \le C_\delta A l^{1-\gamma/2}.
$$
Here the lower limit of integration exceeds $C\sqrt{lW}$ for large indices in the sequence. For $J_j-V_j$ on these shells, (SA10) and (SA9) bound the expectation of $\sup_i(K_{0,h}(i,j)-V_j+\delta l A)_+$ over the shell by $CAe^{-cl}$ for large $l$. This follows by absorbing the $2W$ centering error in the displacement penalty. Summing for $l\ge L$ and using the local first norm inside gives
$$
 \mathbb E(J_j-V_j)_+\le C_L\sqrt W+C A L^{1-\gamma/2}.
$$
For $(V_j-J_j)_+$ evaluate at the free maximizer. Its location in the same shell costs probability at most $Ce^{-cl}$ by (SA10) and (SA9). Hölder with the $q$-norm bound on the profile gives a total at most $C\sqrt W$ after summing. Thus the independent-copy argument for the upper comparison is unchanged. Only the restricted free scores are needed there, so no second moment of $J_j$ is required.

**Identification and reflection, proved.** To obtain sublinear errors in every cone before reflection, take boxes of dyadic side $n$ in the positive quadrant of the departure field. On a fixed grid of mesh $\lfloor n/K\rfloor$ including one extra row and column, the centered cocycle is $o(n)$ almost surely by the $q$-moment bound and summability in dyadic $n$. For every intermediate site take coordinatewise lower and upper grid neighbors. Domination bounds the two errors of interpolation by the plane cost plus the absolute sums on deterministic connecting paths of length at most $2n/K$. These sums are at most $Cn/K$ eventually for each fixed $K$, by exponential Markov and a polynomial union bound. Take $K$ through the positive integers and intersect over all lattice origins. This suffices for identification in §5.

Only now interchange the two axes. The reflected construction at label $-d$ has horizontal estimate (SA20) and converges to the same departure differences in the reflected direction because both fields are identified on the same weights. Thus both axes have order $\gamma$ in the identified field. The insertion argument has its second moments. Interpolation between orders one and $\gamma$ replaces interpolation with order four in §5, and the remaining proofs are unchanged.

