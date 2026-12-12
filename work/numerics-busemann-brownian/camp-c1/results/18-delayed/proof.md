# Coalescence from a variance bound at one length

Let the weights on $\mathbb Z^2$ be independent uniform variables on $[0,1]$. Let the last-passage time omit the last vertex, let $g$ be the shape and write $f(s)=g(s,1-s)$. Fix $t=t_*$, the smallest maximizer of $f(s)+(s-1/2)^2$, and $\mu=\nabla g(t,1-t)$. Write $B$ for the point-to-point Busemann limit in that direction. Let $e_1=(1,0),e_2=(0,1)$, $b_0=e_1-e_2$, and let $p_T$ be the probability that the recovering paths from $0,b_0$ have distinct vertices after $T$ steps. The three choices for $v$ below are
$$
 v(n)=\operatorname{Var}B(0,ne),\qquad e\in\{e_1,e_2,b_0\}.
$$

**Theorem 1.** Author proof. For every $0<\delta\le1/2$ there are $0<\eta<1/100$ and $N_0<\infty$ depending only on the law, direction and $\delta$ such that for every integer $N\ge N_0$ and real $V$ with
$$
 N^{3/5}\le V\le N^{2-\delta},\qquad v(N)\le V,
$$
one has
$$
 p_{\lfloor N^{1-\eta}V\rfloor}\le N^{-1-\eta}.
 \tag{DW1}
$$
Consequently if $v(n)\le C_0 n^\beta$ for every $n\ge1$ for one $3/5\le\beta<2$, then for some $\zeta>0$,
$$
 p_T\le C T^{-1/(1+\beta)-\zeta}
 \qquad(T\ge1),
 \tag{DW2}
$$
where $C,\zeta$ may depend on $C_0,\beta$ and the fixed model and direction. The second statement is conditional. In particular the exponent in (DW2) is strictly above $1/2$ under a linear variance upper bound.

Use [01, (M1)–(M3)](../01-moments/proof.md) for existence, moments and ordinary passage bounds, [09, (L1)](../09-labels/proof.md) for fixed relative deviations, [11, (BA13) and (BA15)–(BA20)](../11-basins/occupancy.md) for the preimage tests, and [17, (ET1)–(ET2)](../17-variance-power/tests.md) for a rare event observed frequently at entrances. The selection of narrow preimages with a rare event on forward paths is related to [the one-length comparison, Steps 2–4](../../checks/r11-direction/power.md). We give the full change to the estimates here.

After observing the width of a preimage interval we wait before using the scores of later exposed layers. This permits counting every site where the score could be used by means of fresh weights, while controlling the size of the interval by its earlier width. A bound on the total centered reward limits the number of time intervals where the rare-event test might fail. This allows a separate score estimate at every width, even with only one variance bound available.

## Proof

**Step 1. Parameters and a local mark, proved.** We treat $e=e_1,b_0$. The vertical assertion follows by interchanging axes. For that application the reflected direction has the same support bound, and (L1), the gap tests and the proof of (ET2) hold at the reflected direction. Reflection interchanges the two starting sites up to a translation.

Take $\gamma>0$ at most $1/12$ and at most the exponent $\gamma_*$ of (ET2). Use the parameters
$$
 \tau=\delta/16,\qquad \eta=\tau\gamma/100,\qquad
 H=\lfloor N^\tau\rfloor,\qquad T=\lfloor N^{1-\eta}V\rfloor .
$$
All constants below can depend on the fixed parameters. We take $N$ sufficiently large.

The event $E_H$ in (ET2) may be replaced by an event $E$ depending only on weights at $(i,j)$ with $0\le i\le H$, $1\le j\le H$, with
$$
 P(E)\le H^{-\gamma}.
 \tag{DW3}
$$
Indeed in [17, Step 2](../17-variance-power/tests.md) each start is in an interval of $w_{m/K}$ columns centered at $j_{m/L}$ with $K,L$ fixed and $m\le H^{1/4}$. By [15, Step 1](../15-all-lengths/proof.md) one has $j_r/r\to\rho=t/(1-t)>0$ and $w_r=o(r)$. Discard bounded heights before the independent test selection, so that all starts are nonnegative. Restrict every maximizing column to at most $H$, keeping the original deterministic centering and threshold. The event can only decrease. Outside probability $C\exp(-cH)$ none of the maxima change. In fact beyond $H$ the linear tangent deficit for the displacement gives an exponential upper bound for the probability of beating the vertical path, by (M3) summed over those columns. The starting columns and heights are $O(H^{1/4})$ and there are polynomially many of them. Reducing $\gamma$ if needed gives (DW3) and the same (ET2) outside probability $C\exp(-c H^{1/10})$.

For a site $x$ let $E(x)$ denote the mark $E$ translated by $x$. Use $|x|=x_1+x_2$ for the level. The mark uses strictly later levels up to $|x|+2H$. Write $\phi(w)=w(1-w)$. For a path segment from $x$ to $y$ write $C(x,y)$ for the sum of its weights omitting $y$, minus $\mu\cdot(y-x)$. It is additive along paths.

**Step 2. The total reward on the path, proved.** For $u\le T$ let $Y_u$ be the vertex reached from zero in $u$ steps. Uniformly in such $u$ we have
$$
 P\{C(0,Y_u)<-T H^{-1/2}\}\le
 \pi=C H\left(\frac{V}{N^2}+\frac{N^2}{T^2}+\frac{\log(2T)}T\right).
 \tag{DW4}
$$
For $e=e_1$ continue to first entrance on row $T+1$. For $e=b_0$ continue to level $T+1$. Let $Z$ be the endpoint and take $z_0$ on that same row or level with first coordinate $\lfloor \rho (T+1)\rfloor$ or $\lfloor t(T+1)\rfloor$, respectively. By (L1), $Z$ lies in $[0,C_1 T]^2$ outside probability $O_D(N^{-D})$ for every $D>0$ if $C_1$ is large enough. Indeed failing to reach row $T+1$ in $\lfloor C_1 T\rfloor$ steps would violate a fixed aperture.

By recovery and domination, writing $L$ for ordinary last passage,
$$
 C(0,Z)\ge L(0,z_0)-\mu\cdot z_0+B(z_0,Z)-\mu\cdot(Z-z_0).
$$
The first two terms together have second norm $O(\sqrt{T\log(2T)})$ by (M3) and the bounded tangent cost due to rounding. The maximum of $C(Y_u,Z)$ over possible segments with endpoints in the box has positive part with the same second norm bound. Indeed use $g(y)\le\mu\cdot y$ and a polynomial union in (M3). This bounds the suffix to subtract.

The maximum of $|B(z_0,z)-\mu\cdot(z-z_0)|$ over all possible $z$ in the box is bounded by the sum of absolute centered increments on $O(T/N)$ complete blocks of length $N$ along $e$ from $z_0$ in both directions, plus $C N$, outside probability $O_D(N^{-D})$. Indeed (L1) bounds all uncentered horizontal and vertical sums of length $N$ in the enlarged box by $C N$ after a polynomial union. By nonnegativity, the remainder of length at most $N$ costs at most $C N$ even on an antidiagonal, by following two axis pieces. The sum on complete blocks has second norm at most $C T\sqrt V/N$. Combining the bounds by Chebyshev proves (DW4).

**Step 3. Visits within a delayed window, proved.** Use the notation $v_{u,i}=(i,-u-i)$, $A_u$ for the interval of indices reaching zero from level $-u$, and $N_u=|A_u|$ from [11, (BA3)](../11-basins/proof.md). Put $s=\lfloor T/2\rfloor$ and $\mathcal I=[s,2s)\cap\mathbb Z$. Fix an even integer $K>40/(1-t)$. For $u\in\mathcal I$ and $i\in A_u$ let $P_i^u$ be the path to zero. Suppose
$$
 C(v_{u,i},0)\ge -T H^{-1/2}.
$$
Outside a single event of probability at most $C N^{-20}$ the following holds simultaneously for all such paths. With at most $C T H^{-1/12}$ exceptions among $s\le b<u$, we have
$$
 \sum_{\substack{x\in P_i^u\\ b+2H\le -|x|\le b+KH}}
  \phi(\omega_x)\mathbf1_{E(x)}\ge c H.
 \tag{DW5}
$$

Here and below the loss from integer endpoints is included in the constants. First exclude the $KH$ choices closest to $u$. For each remaining $b$, take the segment from level $-b-KH$ to $-b$. Simultaneously at all sites in $[-T,0]^2$, each recovering path travels at least $6H$ rows in $KH/2$ steps by (L1) outside probability $O(N^{-21})$, since $H$ is a fixed power of $N$ up to rounding. Also, every up-right segment there of length at most $KH$ has centered reward at most $H^{7/12}$ by (M3) and the tangent upper bound, with the same probability allowance by a union over endpoints. Apply the local version of (ET2) at all these sites. Except with the same probability allowance every path of $KH$ steps from such a site has fewer than $c_* H/2$ weights with $\phi(\omega)<\epsilon$ for a small fixed $\epsilon>0$, where $c_*$ is the frequency in (ET2). Indeed there are at most $2^{KH}$ paths and $2^{KH+1}$ subsets on each path, and the probability for any specified subset of at least $c_*H/2$ vertices is at most $P(\phi(\omega)<\epsilon)^{c_*H/2}$. These bounds absorb all polynomial unions.

If the whole segment has centered reward at least $-H^{2/3}/2$, then every prefix up to its first entrance $6H$ rows above the segment start has absolute centered reward at most $H^{2/3}$ by the suffix bound. The first-entrance displacement there is at most $KH/2\le H^2$. Thus (ET2) applies at scale $H$, with all counted sites in the levels used in (DW5). At least $c_* H/2$ of them have weight factor at least $\epsilon$, proving (DW5) in this case.

To bound the exceptions, split the $b$'s by residue modulo $KH$. In one class the segments are consecutive and disjoint except for endpoints. Extend the class down to $b\ge0$ with $b\le u-KH$, so the initial and final remainders each have length at most $KH$. If $q$ segments in this class have reward below $-H^{2/3}/2$, then
$$
 qH^{2/3}/2\le T H^{-1/2}+\big(T/(KH)+2\big)H^{7/12}.
$$
Sum over the $KH$ classes and use $KH\le C T H^{-1/12}$ to get the claimed exception count.

![Time intervals for scoring one segment](delay.svg)

The width at index $b$ is known before the rows of the score are drawn. The test near $x$ stays below level $-b+1$. The path to zero traverses the window in the direction of decreasing index.

**Step 4. The score for one width, proved.** Put $P_s=p_s$ and consider a dyadic integer $l$ in the range
$$
 L_*=\sqrt V N^{-10\eta}\le l\le N^{1+2\eta}.
 \tag{DW6}
$$
For $u\in\mathcal I$ write $D_u=\mathbf1_{\{l\le N_u<2l\}}$, $x=s^{-1}\sum_{u\in\mathcal I}\mathbb E D_u$. With $c_0>0$ as in [11, Step 1 of the gap tests](../11-basins/occupancy.md), set
$$
 n=N\lceil l/(c_0N)\rceil,\qquad v(n)\le C N^{4\eta}V .
$$
The bound follows by the triangle inequality for the second norm. We claim
$$
 x\le C\left(\frac{\pi}l+P_s H^{-1/12}
          +\left(\frac{P_s^3 v(n)}{T H^\gamma}\right)^{1/4}\right).
 \tag{DW7}
$$

Suppose $x$ exceeds large fixed multiples of the first two terms. Take $R^2=C_2 v(n)/(lx)$ for sufficiently large fixed $C_2$. Use $X_{u,i},F_u$ of [11, (BA16)–(BA17)](../11-basins/occupancy.md) with comparison length $n$, width parameter $l$ and threshold $R$. A visit is good if $D_u=1$ and at least $l/2$ of its indices satisfy both $|X_{u,i}|<R$ and the total reward requirement of Step 3. Write $M$ for the number of good visits. By (BA15), (DW4) and the second moment bound of the gap test,
$$
 \mathbb E M\ge s x-\frac{2s}l\big(Cv(n)/R^2+\pi\big)\ge 3s x/4 .
$$
The same translation count (BA15) applies to the total reward indicator because the segment of the path for $u$ steps is defined also when its terminal site is elsewhere. Since $M=0$ when $N_s=0$, we have $\mathbb E M^2\ge(\mathbb E M)^2/P_s$.

Let $\mathcal G_q$ be the field of the weights on levels at least $-q$ and define
$$
 \begin{aligned}
 G&=\sum_{u\in\mathcal I} F_u,\qquad
 \lambda_r=H^{-1}\!\!\sum_{\substack{b\in\mathcal I\\ b+2H\le r\le b+KH}}D_b,\\
 Z&=\sum_{r\in\mathcal I}\lambda_r
 \sum_{j\in A_r}(2\omega_{v_{r,j}}-1)\mathbf1_{E(v_{r,j})}.
 \end{aligned}
$$
By (DW3) and (BA3) all coefficients of the scores at layer $-r$ are known given $\mathcal G_{r-1}$, so these scores are orthogonal over all sites.

We have $\lambda_r^2\le K\lambda_r$. For each $b$ in the sum, on $D_b=1$ the interval $A_r$ is contained in
$$
 [\min A_b-(r-b),\max A_b]\cap\mathbb Z .
$$
This larger interval is $\mathcal G_{b-1}$-measurable and has size at most $2l+KH\le C l$ by (DW6). Every mark at level $-r$ uses only levels at most $-b$ and is independent of $\mathcal G_{b-1}$. Hence (DW3) gives
$$
 \mathbb E\left[D_b\sum_{j\in A_r}\mathbf1_{E(v_{r,j})}\right]
 \le C l H^{-\gamma}\mathbb E D_b .
$$
Sum over the contributing $r,b$ with the factor $H^{-1}$. Since $0\le G\le s\mathbf1_{\{N_s>0\}}$ we get
$$
 \mathbb E Z^2\le C l s x H^{-\gamma},\qquad
 \mathbb E[GZ]\le C s\sqrt{P_s l s x H^{-\gamma}} .
 \tag{DW8}
$$

For the reverse bound, apply the integration by parts [11, (BA6)](../11-basins/proof.md) separately at each scored site. For each $u$ the test $F_u$ is nondecreasing in that site's weight when it is scored. The score coefficient at the site omits its own weight. If $u$ is a good visit and $i$ one of its qualifying indices, then the derivative of its term in $F_u$ is $1/(4lR)$ at each vertex of $P_i^u$ with a score, by the derivative property after (BA16). Membership of the prefix vertices in the corresponding $A_r$ follows by continuation. In this lower bound, goodness selects contributions after differentiation.

Off the exceptional event in Step 3, every such index for $u$ gets a contribution at least $c/(lR)$ per earlier good visit $b<u$ except for $C T H^{-1/12}$ choices of $b$, including those with $u-b<KH$. Indeed (DW5) cancels the factor $1/H$ in $\lambda_r$ and all levels counted for those visits have index in $\mathcal I$. The omitted visits can depend on the index $i$. Summing first over at least $l/2$ indices and then over $u$ yields
$$
 \mathbb E[G Z]\ge \frac cR
  \left(\frac{\mathbb E M^2}2-C T H^{-1/12}\mathbb E M-C T^2 N^{-20}\right)
 \ge\frac{c'}R\frac{(s x)^2}{P_s}.
 \tag{DW9}
$$
Here $\mathbb E M\le s x$ and $x$ exceeds a large fixed multiple of $P_s H^{-1/12}$. Also $P_s\ge1/(s+1)$ by (BA3), $T\le N^3$ and $H\le N$, so the last error is absorbed. Combining (DW8) and (DW9) gives $T x^3\le C P_s^3 l R^2 H^{-\gamma}$. Substituting $R^2$ proves (DW7).

**Step 5. Summing the widths, proved.** By [11, (BA13)](../11-basins/occupancy.md),
$$
 P_s\le C\big(N^{-1}+V\log^4(2T)/T\big)\le C N^{-1+2\eta}.
$$
For dyadic $l<L_*$ use [11, (BA18)](../11-basins/occupancy.md) with comparison length $\lceil l/c_0\rceil$. At that length the trivial variance bound is $C l^2$ by the triangle inequality and (M1).

Thus the sum of their $x$'s is at most
$$
 C P_s\log^2(2T)/T+
 C(P_s^3/T)^{1/4} L_*^{1/2}
 \le C N^{-1-3\eta}.
$$
Indeed the geometric sum over lengths above $\log(2T)$ costs $C L_*^{1/2}$ and the smaller lengths cost only a power of the logarithm, absorbed since $L_*\ge N^{3/10-10\eta}$. The exponent of the second term is at most $-1+7\eta/4-5\eta$.

For (DW6) the last two terms in (DW7) are bounded by
$$
 C N^{-1+2\eta-\tau/12}
 + C N^{-1+(11\eta-\tau\gamma)/4}
 \le C N^{-1-4\eta}.
$$
For the first term,
$$
 \frac{\pi}{L_*}\le C N^{\tau+10\eta}
 \left(\frac{\sqrt V}{N^2}+\frac{N^{2\eta}}{V^{5/2}}
       +\frac{\log(2T)}{N^{1-\eta}V^{3/2}}\right)
 \le C N^{-1-4\eta}.
$$
The first fraction is at most $N^{-1-\delta/2}$, and the last two use $V\ge N^{3/5}$. There are $O(\log N)$ dyadic lengths in the range. The remaining widths exceed $N^{1+2\eta}$, costing at most $N^{-1-2\eta}$ on average since $\mathbb E N_u=1$. Since $P(N_u>0)=p_u\ge p_T$ throughout $\mathcal I$, adding the bounds gives (DW1) for large $N$.

Finally under the power hypothesis take $\delta=\min(1/2,(2-\beta)/2)$ and choose $N=\lfloor(T/\max(C_0,1))^{1/(1+\beta-\eta)}\rfloor$, $V=\max(C_0,1) N^\beta$. The assumptions of (DW1) hold for large $T$ and the tested time is at most $T$. By monotonicity (DW2) follows with $\zeta=(1+\eta)/(1+\beta-\eta)-1/(1+\beta)>0$ after adjusting the constant at bounded times.

## Scope

The implication (DW1) requires just $v(N)\le V$ at the tested length. For example, if $v(N)\le C_0 N$ there, it improves the power for $p_T$ at a time strictly below $N^2$. A linear upper bound for all $N$ is open. Neither (DW1) nor (DW2) yields the signed lower bound
$$
 \operatorname{Cov}(B(-me_1,0),B(0,ne_1))\ge -A(m+n)^\alpha
 \qquad(m,n\ge1)
$$
with one $A<\infty$, $0\le\alpha<1/4$, or the functional limit.
