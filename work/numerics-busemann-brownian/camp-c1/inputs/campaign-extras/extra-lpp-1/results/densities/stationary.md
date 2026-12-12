# Distant near-maxima of a centered stationary horizontal profile

Work with the uniform model and the direction $(t,1-t)$ specified in [01, Corollary 2](../../main/results/01-moments/proof.md). Thus $t$ is the smallest maximizer of $g(t,1-t)+(t-1/2)^2$, $g$ is the shape, $B$ the point-to-point Busemann limit, $\mu_j=\mathbb E B(0,e_j)$ and $S(0,i)=B(0,ie_1)-i\mu_1$ with $S(0,0)=0$. For $0\leq i\leq h$ let $M_i$ be deterministic finite numbers and put
$$
 Q_i=M_i-S(0,i),\quad Q^*=\max_{0\leq i\leq h}Q_i,
 \qquad A_s=\{i:Q_i\geq Q^*-s\}\qquad(s\geq0).
$$
For $n\geq1$ write $\ell_n=\log(2n)$, $w_n=(n/\ell_n)^{1/6}$.

**Theorem 7. Author proof, pending review.** Fix $b\geq1$ and $A>0$. There are constants $c>0$ and $C<\infty$ such that for every $1\leq L\leq h\leq L^b$, every $s\geq0$ and every array with $\max_i M_i-\min_i M_i\leq c L^{2/3}\ell_L^{1/3}$,
$$
 \mathbb P(\operatorname{diam} A_s\geq L)
 \leq C\left(\frac{s\sqrt{\ell_L}}{w_L}
          +\left(\frac{s}{w_L}\right)^{2/3}+L^{-A}\right).
 \tag{LB1}
$$
If a pair of near-maximizers at distance at least $L$ is required to include at least one index of $[\lfloor L/32\rfloor,h-\lfloor L/32\rfloor]$, the bound holds with the second term deleted. The same estimates hold conditionally on arrays independent of the upper environment. In particular $M_i=0$ gives the centered profile itself.

This is for the actual stationary profile. It differs from [the independent reference estimate](localize.md) in the allowable scores and the power of $L$. The condition of near-maximality relative to all the intervening sites is essential in the argument. A small difference of the two endpoint scores alone supplies no comparison with a site between them.

The inputs are [01, (M3) and Corollary 2](../../main/results/01-moments/proof.md) with its version 1 differentiability input, [05, (B6), (B7), (B9)](../../main/results/05-slab/proof.md), and the ordering of exits of [07, Step 1](../../main/results/07-variation/proof.md). The comparison of passage times at the same vertex uses the convex shape deficit as in [02, Step 1](../../main/results/02-variance/proof.md). We include its derivation since here it has to hold along every prefix from any near-maximizing start.

## Proof

We can assume $L$ sufficiently large, and $s\leq w_L$ by the trivial probability bound for larger $s$. Write $\rho=t/(1-t)$. For any $i$ the recovering path from $(i,0)$ attains every higher row, and has a unique choice at each vertex almost surely. Indeed the two successor heights differ by the difference of two independent uniforms plus a function of weights on strictly higher antidiagonals. Let $K_y^i$ be its first entrance column on row $y$ and put $K_0^i=i$. The map $i\mapsto K_y^i$ is nondecreasing by planarity and coalescence on meeting. By (B6) in 05 and stationarity,
$$
 \mathbb E(K_y^h-K_y^0)=h \qquad(y\geq0).
 \tag{LB2}
$$

**Step 1. Confinement from comparisons in the allowed directions.** Use $n=L$ or $n=h$ and put
$$
 q=\lfloor n/32\rfloor,\qquad r=\lfloor q/2\rfloor,
 \qquad T=\left\lfloor c_0 n^{4/3}\ell_n^{-1/3}\right\rfloor
$$
with a sufficiently small fixed $c_0>0$. For any prescribed $D>0$ the constants $c_0$ and $c$ can be chosen depending on $b,D$ such that except on an event of probability $C n^{-D}$ the following holds for every $i\in A_s$ and each vertex $(x,y)$ on its recovering path through the first entrance to row $T$,
$$
 \begin{aligned}
 x-i-\rho y&< r && \text{if }i+r\leq h,\\
 x-i-\rho y&>-r && \text{if }i-r\geq0.
 \end{aligned}
 \tag{LB3}
$$

To prove this, first restrict $K_T^i-i\leq T\ell_n^{12}$ for all $0\leq i\leq h$ with the stated exceptional cost, using (B7) in 05 and $h\leq n^b$. By (M3) in 01 and a union bound all passage values from starts $(j,0)$, $0\leq j\leq h$, to all comparable points with first coordinate at most $h+T\ell_n^{12}$ and row at most $T$ differ from their shapes by at most $C_{b,D}\sqrt{(1+m)\ell_n}$ for a displacement of length $m$ in the sum norm. This holds outside another event of probability $C n^{-D}$. All indices are in a polynomial size rectangle and the length zero case is exact.

For $z,y\geq0$ set
$$
 \Delta_y(z)=\mu_1 z+\mu_2 y-g(z,y).
$$
The function is convex in $z$, vanishes at $z=\rho y$ and satisfies
$$
 \Delta_y(z)\geq (1-t)^2\frac{(z-\rho y)^2}{z+y}
$$
away from the origin by homogeneity and the global quadratic deficit at $t$. If $d=|z-\rho y|\geq r$ and $\varepsilon=\operatorname{sgn}(z-\rho y)$, then $z-\varepsilon r$ is between $z$ and $\rho y$. Convexity yields
$$
 \Delta_y(z)-\Delta_y(z-\varepsilon r)
 \geq \frac rd\Delta_y(z)\geq c_1\frac{r d}{T+d}\qquad(0\leq y\leq T).
 \tag{LB4}
$$
If $d\leq T$, this is at least $c_2 n^2/T$ whereas the combined concentration errors for the two starts are at most $C_{b,D,t}\sqrt{T\ell_n}$. Choose $c_0$ small so that they are at most a quarter of that gain. If $d>T$, the gain is at least $c_3 n$ and the concentration errors are at most $C_{b,D,t}\sqrt{T\ell_n^{13}}=o(n)$. These bounds use $r$ proportional to $n$ for sufficiently large $n$.

Suppose (LB3) fails in an available direction $\varepsilon$, put $z=x-i$, and compare the same vertex from $i$ and $i+\varepsilon r$. Recovery gives equality to the passage value from $i$ and domination bounds the passage value from $i+\varepsilon r$ from above by its cocycle. Therefore
$$
 Q_i-Q_{i+\varepsilon r}
 \leq M_i-M_{i+\varepsilon r}
  +L((i,0),(x,y))-L((i+\varepsilon r,0),(x,y))-\varepsilon r\mu_1.
$$
Here $L(u,v)$ denotes the passage value omitting the last weight. The shape contribution after centering equals minus the left side of (LB4). The errors just bounded, a small enough $c$ in the oscillation assumption and $s\leq w_L$ give $Q_i-Q_{i+\varepsilon r}<-s$, a contradiction. This proves (LB3).

**Step 2. Dependence on one common shift.** For the chosen $T$ represent the uniforms strictly below row $T$ and at nonnegative rows as $\omega_v=\Phi(G_v)$ with independent standard normals $G_v$ and standard normal distribution function $\Phi$. At this $T$ we may replace $Q_i$ in every score comparison by
$$
 \widetilde Q_i=M_i+i\mu_1+
 \max_{k\geq i}\{G_{i,T}(k)+B((k,T),(0,T))\},
 \tag{LB5}
$$
where $G_{i,T}(k)$ is the greatest sum from $(i,0)$ to $(k,T-1)$ including both endpoints. The common difference is $B(0,(0,T))$ by (B9) of 05. The terminal data are measurable in the weights on rows at least $T$. In particular they are unchanged by a shift of any finite set of normals in those lower rows. The maximizing prefix is the recovering prefix. Only field realizations where this holds simultaneously for every start are needed.

In addition to the high probability event of Step 1, require that every path segment from one of the $h+1$ starts of length at most $C_4 T$ vertices in rows $0,\ldots,T-1$ contains fewer than $T/8$ vertices with $|G_v|>C_5$. Here $C_4>4+2\rho$ is fixed. Choose $C_5$ sufficiently large. For any such segment the chance of at least $T/8$ exceptions is at most $2^{C_4 T}\mathbb P(|G_v|>C_5)^{T/8}$. The number of segments is at most $(h+1)(1+C_4T)2^{C_4 T}$. Hence this extra failure has probability at most $C e^{-c_6 T}$. Call the intersection of the good conditions, also including the almost sure identities in (LB5), $\mathcal G_n$. We have $\mathbb P(\mathcal G_n^c)\leq C n^{-D}$.

Let $\mathcal R$ be a finite strip of $m$ vertices in those rows and write $g=m^{-1/2}\sum_{v\in\mathcal R}G_v$. Condition on the normals orthogonal to that common direction and all the outside data. Then $g$ is standard normal. A change $g_1\to g_2>g_1$ adds $(g_2-g_1)/\sqrt m$ to every normal in the strip. A maximizing prefix at $g_1$ with at least $T/4$ vertices of $\mathcal R$ having $|G_v|\leq C_5$ there gives, when $g_2-g_1\leq\sqrt m$,
$$
 \widetilde Q_i(g_2)\geq\widetilde Q_i(g_1)
       +c_7\frac{T}{\sqrt m}(g_2-g_1).
 \tag{LB6}
$$
This uses the same path at $g_2$ and the positive minimum of $\Phi'$ on $[-C_5,C_5+1]$. Conversely, a maximizing prefix from $j$ at $g_2$ which avoids $\mathcal R$ gives $\widetilde Q_j(g_1)\geq\widetilde Q_j(g_2)$. Thus if $i$ is near-maximizing at $g_1$ and $j$ is near-maximizing at $g_2$, with the indicated paths,
$$
 g_2-g_1\leq 2s\sqrt m/(c_7 T).
 \tag{LB7}
$$
Indeed the greatest score at $g_2$ is at least the old greatest score minus $s$ plus the gain in (LB6), and is at most the old greatest score plus $s$ by the path from $j$. If $j$ maximizes exactly, the latter $s$ can be removed. This comparison requires the stated path properties only at the two values of $g$. No assertion about the intervening maximizing paths is needed.

**Step 3. An interior near-maximizer.** Take $n=L$ and partition the interval into cells $I=[u,u+q)\cap[0,h]\cap\mathbb Z$ with $u$ a nonnegative multiple of $q$. For each nonempty cell let $E_I$ be the event that $I$ contains an index $i\in A_s\cap[q,h-q]$ and $A_s$ contains another index at distance at least $L$ from $i$. Use the strip
$$
 \mathcal R_I=\{(x,y):0\leq y<T,\ u-q\leq x-\rho y\leq u+2q\}.
$$
The integer sites are understood, so $m$ is between constant positive multiples of $qT$. On $E_I\cap\mathcal G_L$, the prefix from $i$ lies inside this strip by (LB3) on both sides. Its length is at least $T$ and at most $(1+\rho)T+r\leq C_4 T$, so (LB6) applies. On $\mathcal G_L$ any near-maximizer at distance greater than $4q$ from $I$ has its prefix outside the strip. Indeed (LB3) always applies in the direction towards $I$. In particular this applies to the remote index on $E_I$.

Condition as in Step 2 and restrict to $|g|\leq C_8\sqrt{\ell_L}$ for a sufficiently large constant $C_8$ depending on $b,D$. The conditional set of values with $E_I\cap\mathcal G_L$ in this range has diameter at most
$$
 \delta=2s\sqrt m/(c_7 T)\leq C s/w_L
$$
by (LB7), since the range has length at most $\sqrt m$ for large $L$. If $\delta>\ell_L^{-1/2}$ for any cell, the claimed first term in (LB1) with an enlarged constant already bounds one. Otherwise, for each such $g$, every value in
$$
 [g+2\delta+\ell_L^{-1/2},\ g+2\delta+2\ell_L^{-1/2}]
$$
either fails $\mathcal G_L$ or has its maximizing index at distance at most $4q$ from $I$, by applying the exact-winner version of (LB7). On this interval the Gaussian density is at least a constant times its value at $g$ since $|g|\leq C_8\sqrt{\ell_L}$. The Gaussian mass of the conditional set is at most its diameter times the supremum of the density on it. Writing $J$ for the first maximizing index gives, after removing the conditioning,
$$
 \mathbb P(E_I\cap\mathcal G_L,\ |g|\leq C_8\sqrt{\ell_L})
 \leq C \frac{s\sqrt{\ell_L}}{w_L}
 \big[\mathbb P(\operatorname{dist}(J,I)\leq4q)+\mathbb P(\mathcal G_L^c)\big].
$$
There are at most $h+1$ cells and the neighborhoods of radius $4q$ have bounded overlap. Choose $D>A+b+3$ and $C_8$ so that each Gaussian tail costs at most $L^{-D}$. Summing proves the interior conclusion.

**Step 4. Opposite boundary cells.** A pair at distance at least $L$ not counted in Step 3 has one index $i<\lfloor L/32\rfloor$ and the other $j>h-\lfloor L/32\rfloor$. Take $n=h$ in Steps 1 and 2, so the new $q,r,T$ are based on $h$. On $\mathcal G_h$ the near-maximizing paths in these two edge cells have, respectively,
$$
 x-\rho y\leq h/4,\qquad x-\rho y\geq 3h/4
$$
through row $T$, by the inward bounds (LB3). For $R\geq1$ take the strip
$$
 \mathcal R=\{(x,y):0\leq y<T,\ -Rh\leq x-\rho y\leq h/4\}.
$$
Its size is between constant positive multiples of $RhT$. The right prefix avoids it. By (LB2), except on an event of probability at most $2/R$, at least $T/2$ rows $y\in[0,T-1]$ have $K_y^h-K_y^0\leq Rh$. On each such row $K_y^i\geq K_y^j-Rh\geq\rho y-Rh$. Thus the left prefix visits at least $T/2$ distinct sites of the strip. Its length is at most $(1+\rho)T+r\leq C_4 T$ by the inward bound at the last entrance. On $\mathcal G_h$, at least $T/4$ of those strip visits have $|G_v|\leq C_5$. The conditional event of this edge pair with the good conditions and $|g|\leq C_8\sqrt{\ell_h}$ therefore has diameter at most $C s\sqrt{Rh/T}$ by (LB7). Its probability is at most a constant times that diameter. Removing the exceptional events gives the bound
$$
 C\left(R^{-1}+\sqrt R\,s/w_h+h^{-D}\right).
$$
Take $R=(w_h/s)^{2/3}$ when $0<s\leq w_h$, and let $R\to\infty$ when $s=0$. Since $w_h\geq w_L$ for large $L$, this proves (LB1).

## Scope

The estimate controls displacement between near-maximizers of the same profile. For example two maximizing indices under the same upper field and two arrays whose difference has oscillation at most $s$ both belong to the first near-maximum set at tolerance $s$. To conclude (LB1) by this comparison the first array still needs the specified oscillation bound. The theorem supplies no sign for the projected covariance in [05, (B4)](../../main/results/05-slab/proof.md).
