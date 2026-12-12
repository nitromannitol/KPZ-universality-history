# Growing truncations of the west strip

Use the uniform law of [01](../01-moments/proof.md) with $t=t_*$ or any fixed interior direction satisfying [(PA1)](../17-variance-power/proof.md). Put $\rho=t/(1-t)$, $(a,b)=\nabla g(t,1-t)$, $H_n=B(0,ne_1)$, $V_l=B(0,le_2)$. Use the independent west strip of [25](../25-caps/strip.md). Thus $G_m(k)$ is the maximum weight from $(-m,0)$ to $(-1,k)$, including both endpoints. Write
$$
 H^-_{m,l}=\max_{0\le k\le l}\{G_m(k)-V_k\},\qquad
 Z_{m,l}=E_G[H^-_{m,l}-G_m(l)+V_l],
$$
where $E_G$ integrates the strip only. The family of strip weights is independent of the whole family of increments of $B$ in the closed northeast quadrant. Set $p=\min(1,\sqrt{l/m})$ when $m,l\ge1$.

**Theorem 1. Author claim.** For all integers $m,l\ge1$ and $u\ge0$,
$$
 \mathbb P\{G_m(l)-G_m(l-1)\le u\}\le C(1+u)p.
 \tag{WE1}
$$
Fix $0<\lambda<1/\rho$, $0<\tau<1$, $1\le q<\infty$. For every $1\le l\le\lambda m$,
$$
 \|Z_{m,l}\|_q\le C_{\lambda,\tau,q}p^\tau,\qquad
 \sup_{n\ge1}\frac{|\operatorname{Cov}(H_n,H^-_{m,l}+V_l)|}
                         {\sqrt{\operatorname{Var}(H_n)}}
 \le C_{\lambda,\tau}p^\tau .
 \tag{WE2}
$$
In particular the limit (CSb) of 25 holds for *every* $l=o(m)$. The next [spatial estimate](separation.md) handles $l$ of order $m$ below $m/\rho$.

For (WE1) the new comparison extends a finite rectangle by a block of fresh columns. A small gap at the end of the original rectangle forces a large expected excess over the sum of the new weights on the last row. Concavity of the ordinary mean in the number of columns bounds this excess. For (WE2) we use a more horizontal direction in the reversed strip to control all earlier rows. The slope choice uses [27, Theorem 1](../27-selection/selection.md), and the quantitative inputs are [20, (PF2)](../20-profile/proof.md) and [(PF16)](../20-profile/exits.md).

## Proof

**Step 1. Expected horizontal excess.** Couple the finite rectangles by starting at $(1,0)$, ending at $(i,l)$ and using independent weights $W_{j,h}$ throughout. Denote this inclusive score by $F(i,l)$ and its expectation by $M(i,l)$. At fixed $m$ the vector over $l$ at $i=m$ has the $G_m$ law. For $i\ge2$ the expected excess
$$
 d_i=M(i,l)-M(i-1,l)-1/2
$$
is nonnegative by extension and nonincreasing in $i$. Indeed the optimizer from $(1,0)$ to $(i+1,l)$ meets the one from $(2,0)$ to $(i,l)$. Exchange tails as in [15, Step 1](../15-all-lengths/proof.md), then take expectations to get $2M(i,l)\ge M(i+1,l)+M(i-1,l)$. When $1\le l\le m$,
$$
 M(m,l)\le g(m-1,l)+1/2\le m/2+C\sqrt{ml}.
$$
The first inequality follows by omitting the last weight and using superadditivity in expectation. For the second use the near-axis bound [01, (M5)](../01-moments/proof.md), symmetry and homogeneity for $l\le m-1$, and boundedness for $l=m$. Hence for $m\ge2$ and $i>m$,
$$
 d_i\le\frac{M(m,l)-M(1,l)-(m-1)/2}{m-1}\le C\sqrt{l/m}.
 \tag{WE3}
$$

**Step 2. Testing a small gap.** For $k\ge1$ append $k$ columns. Put $J=F(m,l)-F(m,l-1)$ and $Q_k=\sum_{i=m+1}^{m+k}(W_{i,l-1}-W_{i,l})$. Continuing on the last row or one row below with a last vertical step gives
$$
 F(m+k,l)-F(m,l)-\sum_{i=m+1}^{m+k}W_{i,l}
 \ge (Q_k-J)^+.
$$
The second path even collects the additional $W_{m+k,l}\ge0$. Now $Q_k$ is independent of $J$, symmetric, with variance $k/6$ and fourth moment at most $C k^2$ by independence. Cauchy–Schwarz applied on $Q_k^2\ge k/12$ gives $\mathbb P(Q_k\ge\sqrt{k/12})\ge c$. Choose $k=\lceil48(1+u)^2\rceil$. The expectation on the right is at least $c\sqrt{k}\,\mathbb P(J\le u)$. By (WE3) the left expectation is at most $C k\sqrt{l/m}$ if $m\ge2$, $l\le m$. This proves (WE1) since the remaining cases are immediate.

**Step 3. Large distances below the cutoff.** For $1\le d\le l$ write
$$
 \Delta_d=V_l-V_{l-d},\quad Q_d^*=G_m(l)-G_m(l-d),\quad
 Y_d=E_G(\Delta_d-Q_d^*)^+ .
$$
All $Q_d^*\ge Q_1^*\ge0$ by extension. We claim that, uniformly for $l\le\lambda m$,
$$
 \mathbb P(\Delta_d\ge Q_d^*)\le C e^{-c d^\delta}
 \tag{WE4}
$$
for some $\delta>0$. Choose a second direction with ratio $\rho'$ strictly between $\rho$ and $1/\lambda$, satisfying (PA1) and with vertical mean $b'>b$. To justify this choice, let $G(x)=g(x,1)$. Its derivative decreases weakly and $G'(\rho)>G'(1/\lambda)$ by the unique contact at $\rho$. Choose a mean $a'$ strictly between these values as in 27. Its contact $\rho'$ lies in the indicated interval. Also $b'\ge G(\rho)-a'\rho>b$.

Reverse the rectangle about its center, translating the image of $(-1,l)$ to zero. The other endpoint is $z=(m-1,l)$. Extend the reflected product field independently to the whole plane. In that field $Q_d^*=L(0,z)-L(de_2,z)$ with the terminal weight omitted from both scores. Let $B'$ be the cocycle at $\rho'$. Except on probability $C e^{-c m^\delta}$ the recovering path from zero first enters row $l+1$ in a column at most $m-1$. Indeed [15, (AT4)](../15-all-lengths/proof.md) and [19, (TU1)](../19-tilts/basic.md) give $w_j'\le C(j^3\log(2j))^{1/4}$ by (PA1). For large $m$ we have $m-1-\rho'(l+1)\ge c_\lambda m$, so use (PF16). Increase constants for bounded $m$.

On this event the recovering path must meet a maximizing path from $de_2$ to $z$. On the shared rows the former starts weakly to the right and leaves the last row weakly to the left of the latter's endpoint. At a meeting $x$, follow the recovering prefix then the maximizing tail. Domination on the prefix from $de_2$ gives
$$
 Q_d^*\ge B'(0,x)-B'(de_2,x)=B'(0,de_2).
$$
Each of $\Delta_d$ and $B'(0,de_2)$ has a stretched exponential deviation bound for a fixed relative error about $bd$ and $b'd$, respectively, by (PF2) in the reflected coordinate order with $\beta<1$. Testing at $(b+b')d/2$ gives (WE4).

**Step 4. Summing.** Since $E_G$ leaves $\Delta_d$ fixed, (WE1) gives $Y_d\le C p\,\Delta_d(1+\Delta_d)$. The unit moments and stationarity yield $\|Y_d\|_q\le C_q p d^2$. On the other hand (WE4), Jensen and Hölder give $\|Y_d\|_q\le C_q e^{-c_q d^\delta}$ after adjusting constants. Taking the geometric mean with respective exponents $\tau,1-\tau$,
$$
 \|Y_d\|_q\le C_{\lambda,\tau,q}p^\tau e^{-c_{\lambda,\tau,q} d^\delta}.
 \tag{WE5}
$$
Sum using $0\le Z_{m,l}\le\sum_{d=1}^lY_d$. The second estimate in (WE2) follows from $\operatorname{Cov}(H_n,H^-_{m,l}+V_l)=\operatorname{Cov}(H_n,Z_{m,l})$ by independence of the strip. The variance in the denominator is positive by the independent initial uniform in $H_n$. $\square$
