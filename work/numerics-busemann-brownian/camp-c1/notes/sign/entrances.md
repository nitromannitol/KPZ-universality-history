# The future at a first entrance

Use the independent uniform weights, direction and notation of [the logarithmic slab estimates](logscale.md). Write $P$ for the product law of the weights, $\theta_z$ for translation of the origin to $z$, and $\mathcal F$ for the sigma field of rows at heights at least zero. For $T\geq1$ define the probability law $Q_T$ on $\mathcal F$ by
$$
 Q_T X=\frac1T\sum_{r=T}^{2T-1}
      \mathbb E[X(\theta_{(K_r,r)}\omega)]
$$
for bounded $\mathcal F$-measurable functions $X$. The symbol $\ell_T$ stands for $(\log(2+T))^\epsilon$.

**Lemma 1.** Conditional on [the variance bound (LS1)](logscale.md), for every integer $T\geq1$ and every $E\in\mathcal F$,
$$
 Q_T(E)\leq C \ell_T^{15/14} P(E)^{27/100}\,.
\tag{EQ1}
$$
In particular for every $\mathcal F$-measurable $X$ in product $L^4$,
$$
 Q_T|X|\leq C' \ell_T^{15/14}\|X\|_4\,.
\tag{EQ2}
$$
The constants depend only on the law, direction, $\epsilon$ and the constant in (LS1). All claims are at author level, pending check.

The test follows [10, (CR6)](../../results/10-endpoint/critical.md). At one site, integration by parts introduces the factor $\phi(\omega)=\omega(1-\omega)$ at that site. To avoid dividing by a possibly small weight factor, the coefficient of each site tests the event at several later first entrances along its own path. The contributions to a given entrance telescope to one minus a product of factors $1-\phi$. A path count makes this product exponentially small in the number of preceding steps, while the coefficient still omits the variable tested at that site.

## Proof of Lemma 1

**Step 1. The coefficients and their second moments, proved.** Denote the recovering path from each site $z$ by $P_i^z$ at step $i$, including $P_0^z=z$. The paths exist uniquely almost surely by [01](../../results/01-moments/proof.md) and [09, Step 1](../../results/09-labels/proof.md). Take $p=P(E)$ and fix $1\leq b\leq T$ for the moment. Let
$$
 N=T^{3/5}\ell_T^{24/35},\qquad
 \mathcal W=\{(j,r):T\leq r<2T,\ |j-\rho r|\leq bN\}\,.
$$
For large $T$ choose $L=\lceil C_1\log(2T)\rceil<T$ and for $1\leq k\leq L$ set
$$
\begin{aligned}
 B_{z,k}={}&\mathbf1_{\{P_k^z\in\mathcal W,\ P_k^z-P_{k-1}^z=e_2\}}
            \mathbf1_E(\theta_{P_k^z}\omega)
            \prod_{i=1}^{k-1}\big(1-\phi(\omega_{P_i^z})\big),\\
 B_z={}&\sum_{k=1}^L B_{z,k},\qquad
 Z=\sum_z (2\omega_z-1)B_z\,.
\end{aligned}
\tag{EQ3}
$$
There are at most $C T b N$ possible sites with nonzero coefficient for large $T$. Indeed their rows are in $[T-L,2T)$ and their horizontal distance from the line of slope $\rho$ in these row coordinates is at most $bN+(1+\rho)L$. The coefficient at $z$ is measurable in rows strictly above its row and sites strictly to its right on its own row. The choice of path from $z$ uses only these variables since the weight at the start enters both competing choices additively. Crucially the last step at $k$ is vertical. Hence the event tested at its endpoint uses only strictly higher rows, even when the observable reads arbitrarily far to the left. Distinct terms in $Z$ are thus orthogonal, using the lower row for terms on different rows and the leftmost variable for a pair in one row.

The probability that the event in $B_{z,k}$ holds is at most $(k+1)p$ by summing over possible endpoints. The expected value of the product there is at most $C e^{-ck}$, with numerical constants. In fact on every path except on an event of probability at most $C e^{-ck}$, the sum of $\phi$ over steps $1,\ldots,k-1$ is at least $c_1 k$ for $k\geq2$. To see this, choose $\delta>0$ so small that $4\sqrt{4\delta}<1$. The union over paths and subsets that at least half the $k-1$ weights have $\phi<\delta$ costs at most $4^{k-1}(4\delta)^{(k-1)/2}$. On the complementary event use $1-u\leq e^{-u}$. By Hölder with $\theta=99/100$,
$$
 \mathbb E B_{z,k}^2\leq ((k+1)p)^\theta (C e^{-ck})^{1-\theta}\,.
$$
Summing the second norms over $k$ yields $\|B_z\|_2\leq C p^{\theta/2}$. Orthogonality gives
$$
 \mathbb E Z^2\leq C T b N p^\theta\,.
\tag{EQ4}
$$

**Step 2. The telescoping sum at each entrance, proved.** Put $d=\lceil3 b N\rceil$. By integration by parts in [02, (V10)](../../results/02-variance/proof.md), with each coefficient held fixed,
$$
 \mathbb E[S_d Z]=
 \mathbb E\sum_z B_z\phi(\omega_z)
     \big(\mathbf1_{\{z\in P^0\}}-\mathbf1_{\{z\in P^{de_1}\}}\big)\,.
\tag{EQ5}
$$
Here $S_d=B(0,de_1)-\mu_1d$, and membership in a path means a visit at some step. On either path consider the entrance on row $r$ at time $\tau$ and site $y$, with $T\leq r<2T$. The preceding $L$ vertices all exist since $\tau\geq T$. If $y\in\mathcal W$ and the translated event at $y$ holds, its total contribution before the sign is
$$
 \sum_{k=1}^L \phi(\omega_{z_k})\prod_{i=1}^{k-1}(1-\phi(\omega_{z_i}))
 =1-\prod_{i=1}^L(1-\phi(\omega_{z_i}))\,,
\tag{EQ6}
$$
where $z_i$ is the vertex $i$ steps before $y$. Indeed the path from a vertex on a recovering path has the same continuation. The order of the factors in the product of (EQ3) is immaterial. Every term of the sum in (EQ5) is accounted for this way since each vertical step is the first entrance to its new row.

![Scores on preceding sites contributing to one first entrance](entrance.svg)

Each preceding site tests the same event at the entrance. The coefficient at that site includes the product over the sites strictly between it and the entrance.

For the path from zero the product lost in (EQ6) is at most $T^{-4}$ for all the tested entrances except on probability $O(T^{-4})$. There are at most $C T b N$ candidate endpoints. At each, use the same subset count as in Step 1, now over paths of $L$ steps ending at this endpoint. Since $b\leq T$ and $N\leq T$ for large $T$, $C_1$ sufficiently large gives the asserted error both for the bad event and for the product on its complement. On the other path the contribution before the sign is at most one per entrance. By (LS2) and Markov's inequality the path from zero misses $\mathcal W$ on a given tested row with probability at most $C/b$. The path from $de_1$ enters $\mathcal W$ with probability at most $C/b$, using $d\geq3bN$ and stationarity. Thus (EQ4)–(EQ6) and Cauchy–Schwarz give
$$
 Q_T(E)\leq C\left(T^{-4}+\frac1b+
        \sqrt{\frac{bN v(d)}T}\ p^{\theta/2}\right)\,.
\tag{EQ7}
$$

**Step 3. Optimization and the fourth norm, proved.** If $p\geq T^{-2}$, set $b=p^{-27/100}$. This is at most $T$. The assumption $v(d)\leq C d^{2/3}\ell_d$ and $d\leq C T^2$ give
$$
 \sqrt{bN v(d)/T}\leq C b^{5/6}\ell_T^{15/14}\,.
$$
Indeed $1/2+(5/6)(24/35)=15/14$. Since $\theta/2-(5/6)(27/100)=27/100$, (EQ7) proves (EQ1) in this range.

For $0<p<T^{-2}$ use the second moment bound for $K_r$ in [05, (B6)](../../results/05-slab/proof.md) and a union over possible columns up to $M=\lceil T^{2/3}p^{-1/3}\rceil$. For every tested row this gives the bound
$$
 (M+1)p+C T^2/M^2\leq C T^{2/3}p^{2/3}\leq C p^{1/3}\,.
$$
This same estimate with the middle expression covers bounded $T$ after adjusting constants. Null events under $P$ stay null by countably many translations. This proves (EQ1).

For nonzero $\|X\|_4$ integrate (EQ1) using $P(|X|>s\|X\|_4)\leq\min(1,s^{-4})$. The resulting integral is finite since $4(27/100)>1$. This gives (EQ2), with the zero case following by absolute continuity.
