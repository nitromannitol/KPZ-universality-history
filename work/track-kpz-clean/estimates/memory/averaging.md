# Tests using only plane growth in undirected first passage

Here is a version of the averaged preparation of [B, (BC2)–(BC3)](../polymer/comparison.md) for paths allowed to move in either time direction. The proof includes calibration of the limiting heights. It gives a second option in addition to [the fixed observation test](plane.md).

**Theorem, conditional on the displayed plane tests, [the trajectory theorem](comparison-theorem.md) and its identification input.** Let edge costs on $\mathbb Z^2$ be nonnegative, i.i.d. and have all finite moments. First suppose the mass at the essential infimum is less than $1/3$. For $q$ in an open bounded interval about $d$ let $\mathcal N_q$ be an unbounded sequence of positive integers. For $N\in\mathcal N_q$ let $D_N$ be distance restricted to the strip $0\le t\le N$ and suppose
$$
 F_N^q(i,t)=\sup_k\{qk-D_N((k,0),(i,t))\}
$$
is finite almost surely. Let $U_N$ be uniform on the integers in $[N/4,N/2]$, independent of the costs. Write $X_N^q(i)=F_N^q(i,U_N)-F_N^q(0,U_N)-qi$. Use linear interpolation in space. Assume with constants locally uniform in $q$ and uniform over its indicated sequence
$$
 \|X_N^q(m)\|_j\le C_j\sqrt m\qquad(m\ge1,\ j\ge1).
 \tag{CA1}
$$
At $q=d$ assume also
$$
 \liminf_m\liminf_{N\to\infty,\ N\in\mathcal N_d} \frac{\mathbb E(X_N^d(m))^2}{m}>0,\qquad
 \lim_m\limsup_{N\to\infty,\ N\in\mathcal N_d} e_m(X_N^d)=0.
 \tag{CA2}
$$
Here $e_m$ is A's interchange cost on $[0,2m]$ defined in [the cut test](../equilibrium/periodic.md). Thus all the hypotheses concern the forcing and the law of deterministic plane growth observed in the strip.

Then (CT3)–(CT7) and the point field and singular profile conclusions of [models.md](models.md) hold with a speed and a row law supplied by the construction below. The physical transition kernels in this conclusion are unrestricted least costs. The same construction gives these conclusions when the mass condition at the lower end is replaced by (CT1)'s power condition on the speed obtained below. For an essential infimum zero with a larger mass, the power conclusion still follows by [forcing.md](forcing.md) if (CA1) and finiteness hold. Without any mass or power condition (CA1) and finiteness suffice for the stationary hypotheses (CM1), calibration and (CI1).

**Step 1, proved. Finiteness near zero slope.** Finiteness in the first case is automatic on a nonempty open interval about zero. In fact if $\mathbb P(w=0)<1/3$, choose $\lambda$ so large that $3\mathbb E e^{-\lambda w}<1$ and then $c>0$ so small that $3e^{\lambda c}\mathbb E e^{-\lambda w}<1$. There are at most $4\cdot3^{l-1}$ self-avoiding paths of $l$ edges from a fixed vertex. By the exponential bound and summation, the probability that one of length at least $m$ has cost at most $c$ times its length is at most $Ce^{-c' m}$. Erasing loops suffices when computing distances. Almost surely all sufficiently distant starts have cost at least $c$ times their distance from the terminal, which proves the assertion for $|q|<c$. This preliminary check is optional for intervals where finiteness is already known.

**Step 2, proved. Stationary increments and (CM1).** Shift the time origin to $U_N$ in $F_N^q$ and in the full environment, and pin the height at that origin. Its differences along edges in the shifted strip are bounded in absolute value by the costs. This follows by concatenation and needs no attainment. Thus the countable collection of increments and costs is tight by coordinatewise bounds. Sites outside the shifted strip can be extended arbitrarily since each fixed finite set eventually lies inside. Take a subsequential limit at every slope separately. Horizontal translations preserve the joint law of the shifted array of increments and costs exactly. A fixed time translation changes the averaging interval by only a bounded number of terms, giving joint stationarity in the limit. The horizontal increment has expectation $q$. Indeed $F_N^q(i,t)-qi$ has the same marginal law for each $i$ and its unit differences are integrable. Truncating the two identically distributed values at $\pm K$ and then sending $K\to\infty$ gives expectation zero for their difference by domination by its absolute value. Mean increments pass to the limit by the moment bounds. Denote the mean vertical increment by $b(q)$, bounded by the edge first moment. Thus (CI1) holds by (CA1) and the unit edge bounds. Edge inequalities pass by closedness, implying (CM1) by summing on each finite path and taking the infimum. In particular the cheap path bound (CM2) of [models.md](models.md) now holds by its reflection proof using a fixed nonzero slope. That part of the proof used only (CM1), spatial moments and the product law of the costs.

**Step 3, proved. Calibration.** Fix a slope $q$, terminal $(0,0)$ in the moving experiment of Step 2 and cut $-h$ with $h$ a fixed positive integer. Supply the limiting heights at $q\pm e$, where $e>0$ is small, by sampling conditionally on the shifted environment. Their marginal laws are stationary since the shifted environment has its original law. Take any finite trial within $\delta\le1$ of the supremum at the terminal, and follow it backwards until its first visit to the cut, at site $l$. Write $C$ for the cost of this portion. By concatenation
$$
 C\le F_N^q(l,U_N-h)-F_N^q(0,U_N)+\delta.
$$
For either auxiliary height the corresponding difference from the terminal to $(l,-h)$ is at most $C$ by (CM1).

Outside probability $C_{j,h} R^{-j}$ for every $j$, no such portion can reach distance $R$ from the terminal. To see this choose $\alpha>0$ with $|q|\alpha<c/4$, where $c$ is the cost constant in (CM2). For $|l|\ge\alpha R$ use the auxiliary sign of $l$. The difference between the two displayed height bounds has a deterministic gap $e|l|$ up to a bounded term from the time change. Its centered error has every fixed norm at most $C_{k,h}(1+\sqrt{|l|})$ by (CA1), (CI1) and the $h$ vertical edges at $l$. This uses (CA1) only at $U_N$. Sum over these $l$ at high order. For $|l|<\alpha R$ use just the upper bound on $C$ and the same moments to obtain $C<cR$ except for the stated error. Reaching distance $R$ then contradicts (CM2) after summation on the sphere. All estimates are uniform for $N>4(h+2)$ in the sequence, and over all near-maximizing trials, since the inequalities concern only the cut heights and costs.

Erase loops. Existence of a path within the fixed finite box, starting at the terminal and ending at the cut, whose cost is bounded by the corresponding height difference plus $\delta$, is a finite union of closed events. Such trials exist at every sufficiently large $N$ outside the stated error. The event passes to the limit with at least this probability. Send $\delta$ down to zero inside the box and then $R$ to infinity. By (CM1) equality of the total cost forces equality at every step. Joint stationarity and countable intersection give calibration at all terminals and cuts for each specified slope. This argument does not require a common subsequence for different slopes.

**Step 4, proved conditional on the indicated inputs.** For each fixed $m$ the law of the interpolated increment path on $[0,2m]$ passes to the limit, with convergence of its second moments by unit moments. The interchange distance passes as an upper bound by tightness of nearly optimal couplings and lower semicontinuity of the nonnegative cost. Thus (CA2) passes to the stationary row. Apply [comparison.md](comparison.md) for prediction, [forcing.md](forcing.md) for the power condition in the specified cases and [models.md](models.md) for the physical kernels and point field. The normalization is determined by the resulting equilibrium speed and variance rate. No claim of uniqueness of the infinite-volume row law is used.

**Variant, proved.** In (CA1) it suffices, for each fixed $m,j$, to bound the limsup in $N$ by $C_j\sqrt m$, with constants locally uniform in $q$. Here is the uniform tail estimate needed for Step 3 with those quantifiers. Fix $R$ large and put $b=\lfloor\sqrt R\rfloor$. For all sufficiently large $N$ depending on $b,j$, the centered row displacement over $b$ sites has $j$th norm at most $C'_j\sqrt b$. Let $Z_i$ be the absolute centered displacement over the $i$th successive $b$-block, divided by $b$. For every $\epsilon>0$,
$$
 \mathbb P\left\{\sup_{k\ge1} k^{-1}\sum_{i=1}^k Z_i>\epsilon\right\}
 \le \epsilon^{-j}\mathbb E Z_1^j\le C_{j,\epsilon} b^{-j/2}.
$$
Indeed use Jensen for $Z_i^j$. To prove the maximal inequality for nonnegative stationary variables, first bound the admissible lengths by $K$. In a string of $n$ starting positions scan from left to right. At each successful start cover the witnessing interval of length at most $K$ and continue just after it. These disjoint intervals cover all successful starts. Their total length times $\epsilon^j$ is bounded by the sum of $Z_i^j$ through $n+K$. Take expectations, divide by $n$, then send $n$ and $K$ to infinity in order.

Use this argument on each side of zero. The maximum partial displacement within a single block has norm at most $C_j b$ by the edge costs. The probability that it exceeds $\epsilon(R+ib)$ on some block $i\ge0$ is bounded by $C_{j,\epsilon}(b/R)^{j-1}$ for $j>1$ by summation. Thus
$$
 |X_N^q(l)|\le 2\epsilon(R+|l|)\qquad(l\in\mathbb Z)
$$
with failure at most $C_{k,\epsilon}R^{-k}$ for every $k$ and sufficiently large $N$ depending on $R,k,\epsilon$. Vertical errors over $h$ edges have the same bound by a direct union over $l$. Choose $\epsilon$ small compared with $c,e\alpha$ in Step 3. The same two cases there apply. This proves the pointwise limsup variant since $R$ is fixed before $N$ tends to infinity. In particular the plane tests require estimates only in the order of limits $N$ first, then spatial scales.


## A finite-strip test by varying weak spatial fields

**Proved substitute for (CA1)–(CA2).** For a fixed integer $m$ write $Y_i=X_N^q(i)-X_N^q(i-1)$ on $1\le i\le m$. In the following variances tilt the joint law of the forcing and the sampled time by $\exp(\sum_i h_iY_i)$ and normalize. This is a change of the observation law only. Suppose for some $a>0$ that each fixed block has finite normalizations at constant fields $|h|\le2a/\sqrt m$ for all sufficiently large $N$, and
$$
 \limsup_{N\to\infty,\ N\in\mathcal N_q}
 \sup_{|h|\le a/\sqrt m}\operatorname{Var}_{h}(X_N^q(m))\le C m
$$
for every $m$ and $q$ locally uniformly. At $q=d$ keep the positive lower variance test in (CA2) and take finitely many separated intervals $I_1,\ldots,I_n$ of $[0,1]$ with positive gaps. Put $Y(I_j)=\sum_{i/m\in I_j}Y_i$. Suppose for each such list, each $i\ne j$ and some $a_*>0$ depending on the list,
$$
 \lim_{m\to\infty}\limsup_{N\to\infty,\ N\in\mathcal N_d}
 \frac1m\sup_{\max |z_l|\le a_*}
 |\operatorname{Cov}_{h}(Y(I_i),Y(I_j))|=0,\qquad
 h_k=\frac1{\sqrt m}\sum_l z_l{\bf1}_{k/m\in I_l}.
$$
In this version the normalized variance at zero field need not have a known limit. One gets the Brownian row with a slowly varying variance rate.

Indeed each $Y_i$ is centered by Step 2. Integrating the variance twice gives the exponential bound in [synthesis/response.md](../../synthesis/response.md), uniformly for large $N$ at fixed $m$. This implies (CA1) in the weaker variant just proved. Take any stationary subsequence as above. For each fixed $m$ the tilted mixed products defining covariances converge for all $\max|z_l|<\min(a_*,a/(4n))$ by Hölder and the exponential bounds on individual subintervals. Integrating the mixed derivatives gives factorization of the limiting moment generating functions along every subsequent scaling limit in $m$, as in that note's (SR4). Thus the increments are independent on separated intervals, then on adjacent intervals by continuity. They are stationary with mean zero, and have linear variance with its rate equal to the subsequential normalized variance at one, bounded above and away from zero. Taylor expansion on refinements gives a Brownian motion on each subsequence. This implies (CT2) by uniform integrability and exhaustion by subsequences. The speed test and the rest of the proof are unchanged. This argument is conditional on the covariance tests, which have not been verified for general first passage.


## The killed walk

**Proved extension under the corresponding tests.** The same reduction works for [the positive-temperature undirected model](green.md) under (GK1), taking the open slope interval inside $(-\kappa,\kappa)$. Replace $F_N^q(i,t)$ by the logarithm of the sum of walks from $(i,t)$ stopped on their first visit to time zero while staying at times at most $N$, weighted by the product of the step factors and $e^{qk}$ for final vertex $(k,0)$. At the base use $F_N^q(i,0)=qi$. The logarithm is finite since the total weight of walks of length $l$ from $(i,t)$ before the terminal factor is at most $e^{-\kappa l}$, the factor is at most $e^{qi+|q|l}$ and the direct vertical path is available. With this preparation (CA1) in the pointwise limsup version gives (GK2) and (CI1) for a stationary field. Together with (CA2), or the weak field substitute above, this yields the conclusions of [green.md](green.md) under either its growth power assumption or the independent additive reward hypothesis in [forcing.md](forcing.md), item 3.

Indeed the positive sum obeys the harmonic equation at interior vertices by splitting at the first step. Thus adjacent interior heights differ by at most $|\log\underline a|$, using each direction in turn. The time average and compactness argument of Step 2 applies unchanged, with these deterministic edge bounds. It remains to check the boundary equation (GK2) in the limit. Fix terminal $Q=(0,0)$ and cut $-h$, $h\ge1$. For each finite strip the identity holds with first-hit weights killed also at its upper boundary, by splitting the stopped walks at the first visit to $-h$ in translated coordinates. For each fixed endpoint on the cut these weights converge uniformly over the translated environments to the unbounded first-hit weights evaluated on those environments. Indeed reaching the ceiling requires at least $N/2$ steps, and all terms of such lengths have total mass $O_\kappa(e^{-\kappa N/2})$. Each unbounded first-hit weight is a continuous function on the space of environments satisfying (GK1), by uniform approximation with finite length sums.

For the sum over $|i|\ge R$ on the cut, use the maximal bound of the pointwise limsup variant with $\epsilon<(\kappa-|q|)/16$. On its good event, the difference from the pinned terminal height to the height at $(i,-h)$ is bounded above by $(|q|+4\epsilon)|i|+h|\log\underline a|$. Each first-hit coefficient is at most $e^{-\kappa |i|}/(1-e^{-\kappa})$. Thus the omitted portion tends to zero exponentially in $R$ with failure tending to zero, uniformly for large $N$ depending on $R$. Pass to the limit for the finite sums, then send $R$ to infinity to obtain (GK2). For example, apply convergence of bounded continuous functions to the absolute discrepancy capped at one for the finite sums, then use monotonicity of the positive sums. Countable intersection gives the assertion simultaneously over all integer cuts and terminals for each specified slope. This derivation allows infinitely many possible path lengths and does not assume that an infinite walk with the original transition factors reaches the earlier cut almost surely.


## Identifying the speed without the averaging subsequence

**Proved in both models.** With the stationary fields just obtained, the physical response from the plane $f(i)=qi$ satisfies
$$
 \|K_{0,t}f(0)-t b(q)\|_j\le C_j\sqrt t
 \qquad(t\ge1,\ j\ge1).
 \tag{CA3}
$$
The same holds for $F_N^q(0,t)$ when $N\ge t+t^\eta$ for fixed $\eta>0$. Constants can depend on $\eta$ and a compact subinterval of slopes. Thus the speeds from any averaging subsequences with these bounds coincide and are measurable from plane experiments.

To prove this, use the stationary height $H_q$ pinned at the base origin and two further ones at $q\pm e$, for fixed small $e>0$, pinned there on the same noise. Their values at $(0,t)$ differ from their respective means by $O_{L^k}(\sqrt t)$ for every $k$ by Step 1 of [proposal.md](comparison-theorem.md). For a starting site $i$ use the sign of $i$ in the auxiliary slope. Any single offer at $i$ with either the plane or the stationary input, minus $H_q(0,t)$, is at most
$$
 C(t+1)-e|i|+B_i,\qquad
 \|B_i\|_k\le C_k(\sqrt t+\sqrt{|i|}).
$$
This follows from (CM1), or from (GK3) for either Green or first-hit weights, absorbing its constant by $C$. The same estimate applies to the restricted kernels. Choose $C_1$ large enough. For $|i|>C_1 t$ the deterministic term is at most $-3e|i|/4$. The positive excesses $(B_i-e|i|/4)_+$ have sum of $j$th norms $O_{j,k}(t^{-k})$ for every $k$, by taking higher moments. Hence the total contribution of the distant offers to the upper bound is negligible, keeping the remaining decay $e|i|/2$ inside the sum at positive temperature. On $|i|\le C_1t$ replacing plane and stationary inputs costs $O_{L^j}(\sqrt t)$ by the dyadic spatial bound. The unrestricted stationary output is exactly $H_q(0,t)$ in first passage. In the killed walk each nearby stationary offer is at most that height plus $\log C_0$ by (GK3). Summing over the nearby starts costs an additional $O(\log(2+t))$ in log height. The lower bound for the sum over all starts follows from the first-hit representation.

For the lower bound in the strip the stationary paths until reaching the base stay below $N$ up to errors of probability $O_k(t^{-k})$ in first passage, or with stationary mass at least one half up to the same error in the killed walk, by the overshoot estimates of [models.md](models.md) and [green.md](green.md). Except on the same order of error, the distant stationary offers cannot be optimal in first passage, and in the killed walk they have mass less than $1/4$ by the preceding bound. Thus replacing the remaining starts by the plane loses at most the spatial supremum plus a fixed constant. On all exceptional events use the vertical path from zero, whose loss has norm $O_j(t)$ by the edge moments or (GK1). Hölder absorbs these events. This proves (CA3).

