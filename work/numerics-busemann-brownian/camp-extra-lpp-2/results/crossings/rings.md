# Identification by periodic approximations

Continue with the fixed Bernoulli model in [law.md](law.md) and the stationary update [Theorem 1](process.md). This note proves that the infinite stationary law used in (CR6) is the local limit of the stationary laws on finite rings with matching mass per site. It supplies a finite-volume formulation of the open estimate. It does not verify (CR6).

Consider the split map on pairs $(u,v)\in\mathbb Z_{\ge0}^2$,
$$
 F_D(u,v)=\left((u+v-a-D)^+,\,a+\min(u+v-a,D)\right),\qquad
 a=\mathbf1_{\{u>0\}},\qquad \mathbb P(D=d)=p(1-p)^d .
$$
In one parallel step $(U_i,V_i)$ becomes $F_{D_i}(U_{i-1},V_i)$ with independent $D_i$. The density is the average of $U_i+V_i$ or equivalently $G_i=U_{i-1}+V_i$. The current is the mean of $U_i$ per site. A stationary law here is invariant under the parallel update with fresh independent variables. Spatial shift invariance is specified separately.

**Theorem 3.** For each $\lambda\ge0$ there is exactly one stationary and shift-invariant law $\pi_\lambda$ on the whole line having finite mean mass and deterministic spatial density $\lambda$ almost surely. The law at $\gamma$ in (CR3) is exactly the time-zero mass law under $Q$. The current of $\pi_\lambda$ is
$$
 \chi(\lambda)=\max_{0\le s\le1}
       \frac{\lambda f(s)-s}{f(s)+1-s}.
 \tag{RG1}
$$
The function is strictly convex. If $\lambda'>\lambda$ there is a stationary, shift-invariant ordered coupling of $\pi_\lambda,\pi_{\lambda'}$ under the same driving variables.

On a ring of length $N\ge1$ with total integer mass $M\ge0$ there is a unique stationary law, and it is shift invariant. Its current $\chi_N(M/N)$ satisfies
$$
 \chi_N(M/N)\le\chi(M/N).
 \tag{RG2}
$$
For $M_N/N\to\lambda<\infty$ the stationary ring configurations, extended periodically, converge locally in law to $\pi_\lambda$, with convergence of first moments.

## Proof

**1. The minimum recursion.** Given initial masses, set $Z_0(0)=0$, $Z_i(0)-Z_{i-1}(0)=G_i(0)$, $Z_i(-1)=Z_i(0)+U_i(0)$. The update (CR4) is exactly
$$
 Z_i(k+1)=\min\{Z_i(k),\
             Z_{i-1}(k)+1+D_i(k),\
             Z_{i-1}(k-1)+D_i(k)\}.
 \tag{RG3}
$$
Indeed the smaller of the last two entries is $Z_{i-1}(k)+\min(1,U_{i-1}(k))+D_i(k)$. Subtracting the minimum from $Z_i(k)$ gives the new $U_i$, and subtracting $Z_{i-1}(k)$ from the minimum gives the new $V_i$. On a ring these formulas hold on the periodic lift with $Z_{i+N}(k)=Z_i(k)+M$.

For $\lambda\ge0$, let $a_n(\lambda)$ be minus the expectation of $Z_0(n)$ on the line with deterministic initial positions $Z_i(0)=Z_i(-1)=\lambda i$. We allow real initial positions in (RG3). At depth $n$ this minimum is taken over a finite set of backwards routes ending on row $0$ or $-1$ at an index $j\in[-n,0]$. Each choice moves to an earlier row by one or two and adds the cost indicated in (RG3). A route uses at most one random variable on any given time layer. Thus $0\le a_n(\lambda)\le n\lambda$, $a_n/n$ is convex and $1$-Lipschitz, and any change of the two initial lines changes the final value by at most the largest change on the indicated initial window. Future variables throughout are independent of initial masses.

For a stationary and shift-invariant configuration with finite first moment, let $L$ be its spatial average, possibly random. The ergodic theorem gives the same average to the left and right, also for $G$. Thus
$$
 \mathbb E\max_{-n\le j\le0}
 \big(|Z_j(0)-Lj|+U_j(0)\big)=o(n).
 \tag{RG4}
$$
Indeed the first maximum divided by $n$ tends to zero almost surely by the spatial law of large numbers and is uniformly integrable, being bounded by $L$ and an average of identically distributed integrable masses. For the second maximum truncate at any fixed bound, sum the excesses, divide by $n$ and then send the bound to infinity. The same argument applies for periodic stationary configurations using periodic driving. On the whole line we obtain from (RG3), (RG4) and $Z_0(n)=-\sum_{k=1}^n U_0(k)$ that
$$
 \mathbb E U_0(0)=\lim_{n\to\infty}\mathbb E[a_n(L)/n].
 \tag{RG5}
$$

**2. The current from the shape.** The construction (CR1)–(CR5) works with the same Bernoulli law at every fixed interior direction $s$, using the bounded-law inputs of 01, the means
$$
 m_1(s)=f(s)+(1-s)f'(s),\qquad m_2(s)=f(s)-s f'(s)
$$
and the density $\lambda_s=(1+m_2(s))/m_1(s)$. Only $m_i(s)>0$ and the directed stationary height construction are needed there. There is no need here for $\lambda_s>1$. The crossing process has deterministic spatial density $\lambda_s$. For clarity, for any fixed real $d>0$,
$$
 h(\lfloor nd\rfloor,-n)/n\ \longrightarrow\ m_1(s)d-m_2(s)
 \quad\text{almost surely}.
$$
For rational $d$ use the ergodic theorem along a fixed nonzero integer vector with these proportions, since the field is a factor of independent weights. The bounded coordinate remainder divided by $n$ vanishes by (M1) and a summable union bound. Then squeeze between rational $d$ by monotonicity. The same result under the crossing probability follows by absolute continuity of the field marginal. Bracket the threshold $n$ plus the sampled integer in (CR1) by taking $d$ just below and above $\lambda_s$. This proves $Z_n(0)/n\to\lambda_s$ almost surely. Since the masses are stationary this proves the assertion.

The map $s\mapsto\lambda_s$ is continuous and nondecreasing with limits $0,+\infty$ at the two endpoints. This follows from concavity, differentiability and the endpoint expansion (M5), which gives $m_1(s)\to\infty$, $m_2(s)\to p$ as $s\downarrow0$ and the reflected limits at one. Consequently for every positive density this constructs a stationary shift-invariant law and by (RG5)
$$
 \lim_n a_n(\lambda_s)/n=m_2(s)/m_1(s).
$$
For density zero take the empty law, with $a_n(0)=0$. These limits are (RG1). Indeed for any $u\in[0,1]$, the tangent bound $f(u)\le m_1(s)u+m_2(s)(1-u)$ gives
$$
 \frac{\lambda_s f(u)-u}{f(u)+1-u}
 \le\frac{m_2(s)}{m_1(s)},
$$
with equality at $u=s$. At density zero equality holds at $u=0$. The line in (RG1) indexed by an interior $s$ supports $\chi$ at only one density. If $s$ is optimal at a density $\lambda$, the derivative in $s$ vanishes. After clearing the denominator its equation is $\lambda m_1(s)=1+m_2(s)$, fixing $\lambda$. If $\chi$ were affine on any nontrivial interval of nonnegative densities, a supporting line at its positive midpoint would have to agree with both endpoints. An interior maximizer exists at that midpoint by the construction. This proves strict convexity, with each of the indicated supporting slopes $f(s)/(f(s)+1-s)$ strictly less than one. By dominated convergence in (RG5), any stationary shift-invariant law of finite mean has current $\mathbb E\chi(L)$.

**3. Ordering and uniqueness.** Given two stationary shift-invariant laws of finite first moment, start with any shift-invariant coupling and use common independent $D_i(k)$ subsequently. The Cesàro averages of the joint laws have a stationary shift-invariant limit along a subsequence. Tightness follows from the fixed marginals, and the update sends local bounded tests to local bounded tests, so stationarity passes to the limit. On finite rings the argument is the same.

In such a coupling put $d_i=U_i-\widetilde U_i$ and $e_i=V_i-\widetilde V_i$ for the two copies. At site $i$ the sum of the two absolute output discrepancies is at most $|d_{i-1}|+|e_i|$. Indeed the coordinatewise maximum of the two input pairs dominates both, and monotonicity and conservation give the bound by subtraction. Equality must hold at all sites and all future steps almost surely, by shift invariance, stationarity and integrability. On rings one can instead sum over the whole ring, requiring no shift invariance of either marginal.

No discrepancies of opposite signs can coexist. To verify this, arbitrarily large choices of $D$ route all input into the second component, and $D=0$ routes a discrepancy in the second component wholly into the first if the incoming first components agree. Both choices have positive probability, conditionally on the present states. If opposite signed inputs meet the same site, the large choice gives a strict loss. Otherwise use large choices to place a finite pair of opposite discrepancies into the second components, at distinct sites, without changing their signs. A first-component discrepancy goes one site to the right, a second-component discrepancy stays put, and discrepancies of the same sign can merge. Take consecutive nonzero discrepancies of opposite sign in this resulting interval. Hold the one on the right fixed by large choices. Move the one on the left one position right by using $D=0$ at its current position followed by large choices in the next tick. Keep all other positions fixed by large choices. Repeat until the two inputs meet and there is a strict loss. On the line this prescription needs only a finite region of dependence. In more detail, for an original pair with indices in $[a,b]$ the two new positions are in $[a,b+1]$, and at most $2(b-a+1)+2$ further ticks are needed. Impose the initial large choices and subsequent holding choices also on a buffer to the left and right of this width plus two sites. Influence travels at most one site per tick. The finite requirements have positive probability for each fixed starting pair of configurations, using choices large enough for the two finite input values at each stage. Choosing indices from a countable set rules out coexistence almost surely. The same prescription works around a ring by taking adjacent opposite signs in cyclic order.

For deterministic spatial densities the order is therefore forced when the densities differ. At equal deterministic densities the spatial average of the sum of absolute discrepancies is zero, since signs agree globally. Shift invariance and integrability imply equality at every site. This proves the assertions on the line. On a ring a stationary law exists by finiteness, and any two stationary marginals at the same total must coincide by the identical contraction argument and equality of totals. Translation invariance follows by uniqueness.

**4. Periodic comparison.** Run (RG3) on the line from the real affine initial positions of slope $\lambda=M/N$ but use $N$-periodic copies of the independent driving variables on each time layer. Let $a_n^{(N)}(\lambda)$ denote the negative expected value of $Z_0(n)$. The initial positions of the stationary ring, lifted as above and pinned at zero, differ from these affine ones by at most $2M$ on both initial lines. This follows by periodicity of the difference, monotonicity over one period and $0\le U_i\le M$. Thus $a_n^{(N)}(\lambda)/n\to\chi_N(\lambda)$.

For fixed $n$ replace one independent time layer at a time by periodic copies. Given all the other layers, the minimum defining $Z_0(n)$ has the form
$$
 \min\{a,\ \min_j(b_j+D_j)\},
$$
where $a$ accounts for paths skipping that layer or using no random variable there, the index set is finite and $a=+\infty$ is permitted. Each $b_j$ is the best cost excluding the variable on routes choosing that site. They are independent of the layer. For a group of sites of one residue modulo $N$ and a threshold $x$, the conditional probability that every $b_j+D_j>x$ in that group is the product of the individual probabilities for the independent layer. With periodic copies it is their minimum, which is greater than or equal to the product. The groups are independent. Thus the minimum increases stochastically under this replacement, for each fixed realization of the other layers. Repeating on every layer proves $a_n^{(N)}(\lambda)\le a_n(\lambda)$. Taking limits proves (RG2).

**5. Local limit.** For $\lambda_N=M_N/N\to\lambda$, periodic lifts of the stationary ring laws are tight by shift invariance and the first moment bound. Any weak limit $\nu$ is shift invariant and stationary for the line update, since the update of any fixed finite window eventually uses independent driving variables there. It has finite mean $\mathbb E_\nu L\le\lambda$. Let $\Delta=\lambda-\mathbb E_\nu L\ge0$. The second component at each site is stochastically bounded by $1+D$, including on rings, by (CR4) and stationarity. Its expectations therefore converge along the subsequence. Consequently the current converges along that subsequence to
$$
 \lambda-\mathbb E_\nu V_0
 =\Delta+\mathbb E_\nu \chi(L)
 \le\chi(\lambda),
$$
the last inequality by (RG2) and continuity. If $\lambda>0$, take an interior support $s$ at $\lambda$. With $\beta=f(s)/(f(s)+1-s)<1$,
$$
 \Delta+\mathbb E_\nu\chi(L)
 \ \ge\ \chi(\lambda)+(1-\beta)\Delta,
$$
with strict inequality if $L$ differs from $\lambda$ with positive probability by Step 2. Thus $\Delta=0$ and $L=\lambda$ almost surely. For $\lambda=0$ this follows already by nonnegativity. By Step 3 every subsequential limit equals $\pi_\lambda$. This proves local convergence and convergence of first moments. $\square$

**An additional bound for a finite ring.** The preceding proof also gives, for $1\le n<N$,
$$
 \frac{a_n(M/N)-1}{n}\le\chi_N(M/N)\le\chi(M/N).
 \tag{RG6}
$$
For the first inequality, condition on the driving field in (RG3) and take the mean over initial stationary ring positions. The minimum of affine functions is concave, so $-n\chi_N$ is at most the expectation for the mean initial positions. Their row-zero values are $\lambda i$ by shift invariance and their row-minus-one values are $\lambda i+\chi_N$. Raising the entire row-minus-one by a nonnegative amount increases the output by at most one. Indeed on the first step the other branch from row zero at the same index has penalty one instead, and all subsequent operations are nonexpansive in the maximum norm of the two lines. The deterministic affine initial recursion up to time $n<N$ uses no distinct indices of one layer congruent modulo $N$. Its expected value is $-a_n(\lambda)$, as claimed.

**Check.** I verified the backstep with cost $D$ skips one layer and never charges two sites on a single time layer. This ensures the stochastic comparison is on minima of individual random variables with deterministic shifts after conditioning. In (RG4) the almost sure spatial law is needed only for the mass average, and the excess maximum needs only finite first moment. At all interior directions, the existence and bounded-law moment inputs are those of 01 explicitly used in [law.md](law.md). The shape identity uses the whole interval of densities, including possible images of linear segments of $f$. No strict concavity of $f$ was assumed. In Step 3 it is the pair of input discrepancies at a site after reindexing the moving component that must have equal sign there. The finite routing argument ensures global order. The bounded second component in Step 5 accounts for any possible loss of first moments in the first component exactly at unit cost. The supporting slope is strictly below that cost. Neither local convergence nor the finite-time current sandwich gives a uniform bound on variances of growing blocks.
