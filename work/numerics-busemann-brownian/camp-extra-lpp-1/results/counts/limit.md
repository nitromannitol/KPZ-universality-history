# The stationary ring converges to the Busemann count field

Let $p\in(1/2,1)$ be the probability of weight zero for a Bernoulli vertex law. Use the direction $\xi=(t,1-t)$, gradient $\mu$, $\beta=\mu_2/\mu_1$, and strictly supported shape $g$ in [Theorem CQ](clock.md), and assume $g(t,1-t)$ is differentiable in $t$ at the chosen direction. Denote the stationary spatial law of $(L_j(0))_{j\in\mathbb Z}$ there by $\nu_\beta$. For a ring of $M\geq2$ stations and $k\geq1$ customers write $\nu_{M,k}$ for the unique stationary law in [Proposition CR](ring.md), extended by periodicity to the integer line. Define
$$
 J(r)=\min_{0\leq u\leq1}\frac{u+(1-u)r}{g(u,1-u)}\qquad (r\geq0).
 \tag{CL1}
$$
The denominator is at least $1-p>0$ by the expected weight of a fixed path. The **current** of a stationary count process means the expected number of departures from one fixed station at a tick.

**Theorem CL, proved.** If positive integers $k_M$ satisfy $k_M/M\to\beta$, then $\nu_{M,k_M}$ converges to $\nu_\beta$ on every finite set of sites. The first moments converge, and the ring currents converge to $J(\beta)=1/\mu_1$. The infinite law $\nu_\beta$ is a measurable translation-equivariant function of a field of independent geometric capacities in past and present time. In particular it is ergodic and mixing under station shifts.

The proof identifies the current in each infinite stationary density using the passage-time representation of completion times. Concavity of (CL1) and a comparison from a deterministic initial state exclude loss of mass and mixtures of densities in the ring limit. We use monotone coupling to prove uniqueness and the factor property. All arguments below use the finite ring and infinite transition rules of CR and CQ. No infinite-volume correlation sign is assumed.

## Step 1, proved. Two forms of the update

For a profile $x=(x_j)_{j\in\mathbb Z}$ of nonnegative integer queues let the initial completion counts $N_j(0)$ be determined up to one additive integer by $N_{j-1}(0)-N_j(0)=x_j$. Run the update (CQ3), with fresh independent $G_j$ at each tick, and set $N_j(u+1)=N_j(u)+A_j(u+1)$. For one tick, using primes for the new values, the rule is
$$
 N_j'=\min\{N_{j-1}',\ G_j+\min(N_{j-1},N_j+1)\}.
 \tag{CL2}
$$
Indeed $\min(N_{j-1},N_j+1)=N_j+\mathbf1_{\{x_j>0\}}$. Formula (CL2) preserves order of the height profiles $N$ under common capacities and commutes with adding a constant to the whole profile. On the line the computation starts afresh at any $G_j=0$ since $N_{j-1}'\geq N_{j-1}$. Thus there is almost surely a last such reset to the left of each station. On the ring lift the profile with $N_{j+M}=N_j-k$. Unrolling (CL2) for $M$ stations gives the minimum of the $M$ terms $G_i+\min(N_{i-1},N_i+1)$ and $N_{j-M}'=N_j'+k$. The last quantity is strictly above the answer, so order preservation holds on the ring as well.

We also use the finite chain on $l+1,\ldots,j$ with $N_l(u)=N_l(0)$ fixed for every $u\geq0$. Its counts agree in law with completion times on the following finite sets for customers $a\leq N_l(0)$. All pairs $(i,a)$ with $a\leq N_i(0)$ have already completed, and get initial time zero. At each other pair give an independent Bernoulli service with the original probabilities, except that the service is one at every pair
$$
 (i,N_i(0)+1)\quad\text{with }N_i(0)<N_{i-1}(0).
 \tag{CL3}
$$
The completion time at an unfinished pair is its service plus the maximum of the times at $(i-1,a)$ and $(i,a-1)$. The initial deterministic services in (CL3) specify the old customer who must complete at tick one. At every subsequent tick, a service already begun and not completed at the preceding tick has duration one. Fresh customers clearing at the current tick use the initial run of zero services, as in [CQ, Step 2](clock.md). This gives exactly (CL2) on the finite chain including the first tick. The argument can be carried out with the full finite set of unfinished pairs $l<i\leq j$, $N_i(0)<a\leq N_l(0)$.

For a customer $N_j(0)<a\leq N_l(0)$, this completion time differs by at most two from
$$
 \max_{l<i\leq j,\ N_i(0)<a}
 L\big((N_i(0)+1,i),(a,j)\big),
 \tag{CL4}
$$
where $L$ uses fully independent original weights and omits the endpoint. Indeed the unfinished set is upward closed in this rectangle. Every path entering it can be extended backwards through unfinished vertices to a minimal one, since weights are nonnegative. Its minimal vertices are exactly (CL3). Every start displayed in (CL4) is unfinished, and these starts include all minimal vertices that can reach the endpoint. No path visits two distinct minimal vertices. Changing the forced weights back to ordinary ones therefore costs at most one, and endpoint omission at most one.

![The finite unfinished set of customer and station pairs](boundary.svg)

The shaded set consists of unfinished pairs below the customer cutoff. At the marked minimal pairs the first service is forced to last one tick. The path ends at the tested pair.

For either the infinite recursion or the lifted ring recursion, the event $N_j(u)\geq a$ has the finite-chain representation whenever $a\leq N_l(0)$ and, in the ring case, $j-l\leq M$. Indeed the recursion for $\min(N_i(u),a)$ uses only values capped at $a$, by (CL2). The capped boundary at $l$ stays equal to $a$. Thus the finite chain gives exactly the same capped outputs with the same capacities. The capacities in its width are independent. In the line case one may condition on the initial profile to choose $l$.

## Step 2, proved. Current at a random limiting density

Consider a stationary-in-space-and-time version of (CQ3) on the line with $\mathbb E x_0<\infty$ at time zero. Let $r$ be the almost sure two-sided limiting density of $x$, given by the spatial ergodic theorem. Its expectation is $\mathbb E x_0$. Normalize $N_0(0)=0$. We claim that the current is $\mathbb E J(r)$.

On $r=0$ the queues all vanish almost surely, by nonnegativity and conditioning on the spatial invariant sigma algebra. The reset rule then gives zero departures, and $J(0)=0$. For almost every fixed initial profile of density $r>0$, $N_{-h}(0)=rh+o(h)$ as $h\to\infty$. For positive $a$ tending to infinity choose $l=-\lceil 2a/r\rceil$. Then $N_l(0)\geq a$ for all large $a$. With $j=0$, the random maximum in (CL4) divided by $a$ tends in probability, conditionally on this initial profile, to
$$
 \max_{0\leq y\leq 1/r}g(1-r y,y)=1/J(r).
 \tag{CL5}
$$
In fact $\max_{0\leq h\leq 2a/r+1}|N_{-h}(0)-rh|/a\to0$. For the starts $i=-h$ the scaled displacements in (CL4) approach the segment $(1-r y,y)$, $0\leq y\leq1/r$, in Hausdorff distance. All interior points are approximated by choosing $h$ nearest $ya$, and the endpoints follow by closure. Uniform convergence of the scaled expectations follows from the shape limit and homogeneity. The centered deviations divided by $a$ tend uniformly to zero in probability by bounded differences on at most $C_r a$ antidiagonals and a union bound over $O_r(a)$ starts. The equality in (CL5) uses positive homogeneity, since the segment has equation $x_1+r x_2=1$.

Testing $a$ just below and just above $u J(r)$ by fixed relative amounts and using Step 1 gives $N_0(u)/u\to J(r)$ in conditional probability. The testing integers may depend on the initial profile. Integrating this statement gives convergence in probability under the stationary law. Each departure is at most $1+G_0$ at its tick, so the time averages are bounded in $L^2$. Taking expectations proves the current claim.

## Step 3, proved. A lower bound for the ring current

Put $r_M=k_M/M$, let $b_j=\lfloor-r_M j\rfloor$, and start (CL2) on the ring at $N_j(0)=b_j$. This profile has the required lift. Let $u_M=\lfloor\sqrt M\rfloor$ and $d_M=\min_{1\leq j\leq M}(N_j(u_M)-b_j)$. For each fixed $0<\epsilon<J(\beta)$ one has
$$
 \mathbb P\{d_M\geq \lfloor(J(\beta)-\epsilon)u_M\rfloor\}\longrightarrow1 .
 \tag{CL6}
$$
Indeed fix $j$, set $a=b_j+\lfloor(J(\beta)-\epsilon)u_M\rfloor$ and take $l=j-M$. For large $M$, $a\leq b_l$ and all the relevant starts in (CL4) have $0\leq j-i\leq C_\beta u_M$. Their displacements $z=(a-b_i-1,j-i)$ satisfy
$$
 z_1+\beta z_2\leq (J(\beta)-\epsilon)u_M+1+C_\beta u_M|r_M-\beta| .
$$
By (CL1), $\mathbb E L\leq g(z)\leq (z_1+\beta z_2)/J(\beta)$. Hence an excess above $u_M-2$ requires an upward deviation of size $c(\beta,\epsilon)u_M$. Bounded differences at each of the $O_\beta(u_M)$ possible starts and the union over $M$ endpoints prove (CL6). This comparison uses the law of the capped process separately at each endpoint.

Let $J_M$ be the stationary current on this ring. For arbitrarily many consecutive blocks of $u_M$ ticks, compute the minimum increments of the deterministic profile $b$ restarted in each block using that block's capacities. They all have the law of $d_M$. For a stationary initial queue vector anchor its lift at $N_0(0)=0$, so it dominates $b-2k_M$ at all sites. Order preservation and invariance under constant additions in (CL2) give for $q$ blocks
$$
 q u_M J_M=\mathbb E N_0(q u_M)\geq -2 k_M+q\mathbb E d_M .
$$
First let $q\to\infty$ at fixed $M$. Then $J_M\geq\mathbb E d_M/u_M$. Since $d_M\geq0$, (CL6) gives $\liminf_M J_M\geq J(\beta)$.

## Step 4, proved. No loss or mixture of density

All ring laws are invariant under cyclic shifts by uniqueness. Their one-site means are $r_M$, so they are tight on each finite set. Take a subsequential limit $\nu$ of the periodic extensions by a diagonal argument. It is spatially stationary with $\mathbb E_\nu x_0\leq\beta$. It is invariant for (CQ3), and the currents along the subsequence converge to its current. Indeed a bounded cylinder test of the next queues and departures can be evaluated from old counts and independent capacities in the tested interval and $l$ additional stations on its left, with an error bounded by twice the test bound times $p^l$ due to the reset property. The same estimate applies on all sufficiently large rings. First take the subsequence limit and then $l\to\infty$. For the current, the uniform second moment bound by $1+G_j$ allows truncation.

By Step 2 this limiting current equals $\mathbb E J(r)$ where $r$ is the spatial density under $\nu$. By (TP1) one has $J(\beta)=1/\mu_1$ and
$$
 J(r)\leq\frac{t+(1-t)r}{g(t,1-t)}\qquad(r\geq0).
 \tag{CL7}
$$
Equality in (CL7) forces $r=\beta$. In fact if the minimum in (CL1) is attained at $u=t$, then the derivative of the ratio there is zero. Using $\partial_t g(t,1-t)=\mu_1-\mu_2$ and $g(t,1-t)=t\mu_1+(1-t)\mu_2$, the resulting equation is $\mu_2-r\mu_1=0$. Taking expectations in (CL7), Step 3 and $\mathbb E r\leq\beta$ force equality throughout. Thus $r=\beta$ almost surely and $\mathbb E_\nu x_0=\beta$. This also proves convergence of first moments and convergence of currents independently of the choice of subsequence.

## Step 5, proved. Uniqueness at a given density and dependence on the capacities

The spatial law $\nu_\beta$ of CQ is stationary under the update, has finite mean, and has deterministic spatial density $\beta$ by [CN, Step 1](noise.md). We prove uniqueness among laws with those properties. Couple two such stationary spatial laws by starting independently and updating with the same geometric capacities. Their one-time joint laws are spatially stationary with fixed marginals, hence tight. A subsequential limit of Cesàro means of these laws is invariant under the joint update, by the finite approximation using a reset as in Step 4. It has the same two marginals.

Under a stationary coupling of this kind let $x,y$ be the two old configurations and write $x\wedge y$ for coordinatewise minimum. Both $T$ and the second update $P$ of [CR, Step 1](ring.md), now on the infinite line with fixed capacities, are coordinatewise order preserving in occupation variables. Indeed $Tx$ uses the increasing functions $(x_i-1)^+$ and $\mathbf1_{\{x_{i-1}>0\}}$. At the second update with input $u$, both $h_i=\min(G_i,u_i+h_{i-1})$ and the retained amount $(u_i+h_{i-1}-G_i)^+$ are increasing functions of the available mass. The reset $G_i=0$ starts the flow from the left. Both maps preserve the spatial mean in expectation for every spatially stationary integrable input, since $T$ moves at most one from each site and the outgoing flows in $P$ are bounded by the integrable capacities. Therefore
$$
 \mathbb E[(Px'\wedge Py')_0]\geq \mathbb E[(P(x'\wedge y'))_0]
 =\mathbb E[(x'\wedge y')_0]\geq\mathbb E[(x\wedge y)_0],
 \quad x'=Tx,\quad y'=Ty .
 \tag{CL8}
$$
Here $P$ denotes the random map under the shared capacities. The second inequality uses $Tx\wedge Ty\geq T(x\wedge y)$. By joint stationarity the outer quantities agree.

If $x',y'$ have discrepancies of both signs with positive probability, some fixed finite interval $[a,b]$ with $a<b$ contains both signs with positive probability. Conditional on these configurations, impose $G_{a-1}=G_b=0$ and all $G_a,\ldots,G_{b-1}$ larger than the sum of both profiles in the interval. This event has positive conditional probability. The retained masses at $b$ are now the full interval totals for each profile and for their minimum. The minimum of the first two totals is strictly larger than the sum of coordinatewise minima. Spatial stationarity contradicts equality in the first inequality of (CL8). Thus $x',y'$ are ordered globally almost surely, with the orientation possibly random. Their spatial averages both converge to $\beta$ because $T$ changes every interval total by at most one. The average of $|x'_i-y'_i|$ tends to zero almost surely, and the spatial ergodic theorem then gives $\mathbb E|x'_0-y'_0|=0$. Hence $Px'=Py'$ almost surely. Joint stationarity forces a diagonal coupling and proves uniqueness. Together with Step 4 this proves local convergence.

Finally start two independent copies of $\nu_\beta$ with the same future capacities. The expected absolute discrepancy at station zero is nonincreasing, by (CL8) without assuming equality. Its Cesàro means converge to zero because all stationary coupling limits above are diagonal, with uniform integrability from the fixed marginals. Thus the expectation itself tends to zero. Realize the stationary evolution with i.i.d. capacities over all integer ticks by consistency of stationary finite histories as in [CN, Step 3](noise.md). Given only the last $h$ driving arrays, the outputs from two independent initial copies have the law of two conditionally independent samples at time zero. The expected conditional variance of any bounded Lipschitz function of the queue at zero therefore tends to zero by the discrepancy estimate. Martingale convergence as $h\to\infty$ shows this queue is measurable in the past and current capacities. Countably many spatial translates give the equivariant factor. The station shift of the independent arrays is mixing by cylinder approximation, so the same holds for this factor.
