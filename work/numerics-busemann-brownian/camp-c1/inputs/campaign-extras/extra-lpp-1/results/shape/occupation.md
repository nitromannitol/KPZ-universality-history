# A covariance formula from the separation of two inverse positions

Take the uniform law and directions $u<t<s$ of [Theorem 1](proof.md), with $t$ the smallest maximizer of $f(z)+(z-1/2)^2$. Keep the means $a,b$, the ratios $c_A,c_D$ and the three covariances $G$ of that theorem. For integers $i,r$ set
$$
 \mathcal U(i,r)=(B^t-B^s)(0,(i,r)),\qquad
 \mathcal V(i,r)=(B^u-B^t)(0,(i,r)).
$$
Each function is nondecreasing in $i$ and nonincreasing in $r$. Let $U_i^r,V_i^r$ be their respective increments from column $i$ to $i+1$ and let $X_i^r=\mathcal U(i,r)-\mathcal U(i,r+1)$, $Y_i^r=\mathcal V(i,r)-\mathcal V(i,r+1)$. For real levels $\lambda,\beta$ write
$$
 x_r(\lambda)=\max\{i:\mathcal U(i,r)\leq\lambda\},\quad
 y_r(\beta)=\max\{i:\mathcal V(i,r)\leq\beta\}.
$$
The maxima are finite almost surely for all real levels, by horizontal ergodicity and the strictly positive means $a,b$. Put $\Delta=c_A-c_D>0$ and $q=ab\Delta$. The speed inequalities in [Theorem 1, Step 1](proof.md) are strict at $t$ since equality of a tangent at another point would give an affine interval ending there.

At site $(j,r)$ form the rectangle in the plane of levels
$$
 \Gamma_{j,r}=[\mathcal U(j+1,r+1),\mathcal U(j+1,r))
             \times[\mathcal V(j,r+1),\mathcal V(j+1,r+1)).
$$
Its area is $X_{j+1}^r V_j^{r+1}$ with expectation $q$ by [the flux identity (SH5)](proof.md). Define a probability measure on environments and a pair of levels by
$$
 \mathbb E^\times Z=\frac1q\mathbb E\int_{\Gamma_{0,0}}Z(\omega,\lambda,\beta)\,d\lambda\,d\beta.
$$
For $r\geq1$ put $g_r=x_r(\lambda)-y_r(\beta)$. For positive integers $m,n$ set $N=m+n$ and $w_{m,n}(d)=\max(0,\min(d,m,n,N-d))$.

**Theorem 3.** Proved at author level. Almost surely in this probability measure $g_r\geq1$ for every $r\geq1$. For every integer $d\geq1$,
$$
 \mathbb E[U_d^0 V_0^0]=q\ \mathbb E^\times\sum_{r\geq1}\mathbf1_{\{g_r=d\}}.
\tag{SH7}
$$
Consequently for all $m,n\geq1$ the adjacent covariance satisfies
$$
 C(m,n)=G+ab\left(mn-\Delta\ \mathbb E^\times\sum_{r\geq1} w_{m,n}(g_r)\right).
\tag{SH8}
$$

Call a direction $z$ strictly supported if its tangent lies strictly above $f$ at every other point of $[0,1]$. The direction $t$ has this property. The neighboring labels $u,s$ can be fixed strictly supported on the two sides of $t$, as verified below.

**Theorem 4.** Proved at author level. Fix $u<t<s$ strictly supported. Then
$$
 \sup_{m,n\geq1}|G|<\infty,\qquad
 \mathbb P^\times(|g_r-\Delta r|\geq\delta r)\leq C_{\delta,A} r^{-A}
 \quad(r\geq1,\ \delta>0,\ A>0).
\tag{SH9}
$$
Also $\mathbb E^\times g_r\leq C r$. Constants here may depend on the law and the three fixed labels. For every $0<\gamma<1/4$, the estimate [05, (B4)](../../main/results/05-slab/proof.md) at exponent $\gamma$ is equivalent to the existence of $C_\gamma<\infty$ such that
$$
 \mathbb E^\times\!\!\sum_{\lceil N^{\gamma/2}\rceil\leq r\leq \lfloor 2N/\Delta\rfloor}
 w_{m,n}(g_r)\leq \frac{mn}{\Delta}+C_\gamma N^\gamma
 \qquad(m,n\geq1).
\tag{SH10}
$$

The exact law (SH7) uses the first-entrance order of [07](../../main/results/07-variation/proof.md) at the middle label, the flux of [Theorem 1](proof.md) and only $p_T\to0$ from [07, (O9)](../../main/results/07-variation/proof.md), where R31 (CE16) is taken at its recorded scope. The cone and resampling arguments for (SH9) use [the fixed-cone proof (DC12) and Proposition 6](../../main/notes/corner/REPORT.md). We give the details for the Busemann sums and the two inverse positions here. The basic inputs are [01, Theorem 1, Corollary 2 and (M3)](../../main/results/01-moments/proof.md), including the reliance on [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the version 1 preprint](https://arxiv.org/pdf/2611.33433v1) for differentiability and [GRS, Theorems 3.1 and 5.2](https://arxiv.org/pdf/1510.00859v2) for the fixed-direction cocycles.

An inverse position is the site holding a given level of cumulative discrepancy. When followed downward, the first position can cross from the right to the left of the second only once. Every pair making such a crossing is counted exactly by a rectangle $\Gamma_{j,r}$. Thus the expected product of two separated discrepancies is a constant times the expected number of visits to that separation when traced upward from a sampled crossing. The constant is the stationary crossing flux. The unknown term is the excess over constant occupation density $1/\Delta$ after weighting by the number of edge pairs at the given distance.

## Proof of Theorem 3

**Step 1. The crossing rule.** Proved. We use the inverse entrance map $F_r$ of [Theorem 1, Step 3](proof.md), the last $t$-idle position at or to the left of its argument on row $r$. For all real levels,
$$
 x_r\leq F_r(x_{r+1}),\qquad y_r\geq F_r(y_{r+1}).
\tag{SH11}
$$
In fact $x_r\leq x_{r+1}$ and $U_{x_r}^r>0$ by the maximal index convention, so $x_r$ is $t$-idle. At a $t$-idle position $i$, $Y_i^r=0$. Thus for $i=F_r(y_{r+1})$,
$\mathcal V(i,r)=\mathcal V(i,r+1)\leq\beta$, proving the second comparison.

Suppose $x_{r+1}>y_{r+1}$ and $x_r\leq y_r$. For $j=y_{r+1}$ one has $x_r\leq j$ since $y_r\leq y_{r+1}$. Hence $(\lambda,\beta)\in\Gamma_{j,r}$. Conversely, membership gives $x_{r+1}>j=y_{r+1}$ and $x_r\leq j$. Since $x_r$ is $t$-idle, (SH11) yields $x_r\leq F_r(j)\leq y_r$. Once $x_{r+1}\leq y_{r+1}$, (SH11) gives $x_r\leq y_r$. Consequently every pair of levels belongs to at most one crossing rectangle over all sites. Membership in $\Gamma_{0,0}$ gives $x_r>y_r$ for every $r\geq1$.

**Step 2. Counting.** Proved. Fix $d,T\geq1$. Let $M_{d,T}$ be the set of pairs of levels for which $x_T=d$, $y_T=0$. Its area is $U_d^T V_0^T$. For $F=F_0\circ\cdots\circ F_{T-1}$, (SH11) shows that $F(0)=F(d)$ ensures all these pairs cross in rows $0,\ldots,T-1$. This event fails with probability at most $d p_T$ by [Theorem 1, Step 3](proof.md). The second moment of $U_d^T V_0^T$ is bounded uniformly by [01, (M1)](../../main/results/01-moments/proof.md) and Cauchy–Schwarz. Thus by disjointness of the crossing rectangles, with vertical bars denoting area,
$$
 0\leq\mathbb E[U_d^0 V_0^0]-
 \sum_{r=0}^{T-1}\sum_{j\in\mathbb Z}
 \mathbb E|\Gamma_{j,r}\cap M_{d,T}|
 \leq C\sqrt{d p_T}.
$$
Translate by $(j,r)$ and subtract $(\mathcal U(j,r),\mathcal V(j,r))$ from the two levels. This preserves area in every realization. Stationarity and additivity make the summand equal to
$$
 q\,\mathbb P^\times\{x_{T-r}=d-j,\ y_{T-r}=-j\}.
$$
The sum in $j$ is $q\,\mathbb P^\times(g_{T-r}=d)$. Let $T$ increase to infinity, using $p_T\to0$ and monotone convergence. This proves (SH7).

**Step 3. Adjacent intervals.** Proved. Exactly $w_{m,n}(d)$ pairs $(i,j)$ with $-m\leq i<0\leq j<n$ satisfy $j-i=d$. By (SH7), stationarity and nonnegativity,
$$
 \mathbb E[AD]=\sum_{d=1}^{N-1}w_{m,n}(d)\mathbb E[U_d^0 V_0^0]
             =q\,\mathbb E^\times\sum_{r\geq1}w_{m,n}(g_r).
$$
Substitute this equality into [Theorem 1, (SH1)](proof.md).

## Proof of Theorem 4

**Step 1. Paths at a fixed angle.** Proved. We first verify the estimate from [the fixed-cone proof (DC12)](../../main/notes/corner/REPORT.md) at the exact scope needed here. For a fixed strictly supported label $z$, for every $\delta>0$ and $A>0$, the probability that a recovering path from zero visits $x$ on level $l=x_1+x_2$ with $|x_1/l-z|\geq\delta$ is $O_{\delta,A}(l^{-A})$.

First obtain a bound $O_\delta(l^{-1/3}\sqrt{\log(2l)})$. Write $h_z=(\mu_1(z),\mu_2(z))$. The tangent gap at distance at least $\delta$ is bounded below by some $c_\delta>0$ by compactness when that set of directions is nonempty. At almost every auxiliary $v$ the monotone derivative $f'$ has a finite derivative and [01, Step 1](../../main/results/01-moments/proof.md) gives
$$
 \mathbb E |B^v(0,j e_i)-j\mu_i(v)|\leq C_v j^{2/3}\sqrt{\log(2j)}
 \quad(i=1,2,\ j\geq1).
$$
Choose such labels on either side of $z$ with mean vectors within $c_\delta/16$ of $h_z$ in maximum norm. At a fixed point $y$ of level at most $l$, bound $B^z(0,y)$ below by the horizontal sum for the larger label and then the vertical sum from $y_1e_1$ for the smaller label. Markov's inequality gives a joint lower bound $h_z\cdot y-3lc_\delta/16$ with the stated exceptional probability. Use a fixed grid of coordinates $\lfloor l j/M\rfloor$ for $0\leq j\leq M$, rounded down from each point of level $l$, with $M$ large in terms of $c_\delta,h_z$. Nonnegativity extends the lower bound to $h_z\cdot x-lc_\delta/4$ simultaneously at level $l$ for large $l$. By [01, (M3)](../../main/results/01-moments/proof.md) all ordinary values are at most $g(x)+lc_\delta/4$ except with exponentially small probability. At a recovering endpoint the ordinary and cocycle values agree. This proves the initial estimate.

There are arbitrarily many strictly supported directions in $(z-\delta,z)$ for small $\delta$. Indeed $f'$ cannot be constant there. Take $w<v$ inside with $f'(w)>f'(v)$. Choose $\kappa>0$ small and vary $\alpha$ in $(f'(v)+2\kappa,f'(w))$. A maximizer $b$ of $f(p)+\kappa p^2-\alpha p$ lies in $(w,v)$ by the signs of the derivative. It satisfies
$$
 \delta_b(p):=f(b)+f'(b)(p-b)-f(p)\geq\kappa(p-b)^2
$$
by maximality. Distinct $\alpha$ give distinct $b$. Reflection gives arbitrarily many such directions on the other side. This also gives the choice of $u,s$ around the original label $t$.

Take $J=\lceil 3(A+2)\log_2 l\rceil$. For every $j<J$ and every recovering path let $p_j,p_{j+1}$ be its horizontal fractions on levels $2^jl$ and $2^{j+1}l$. By (M3), except with probability $O(\exp(-c\sqrt l))$,
$$
 2 f(p_{j+1})-f(p_j)-f(2p_{j+1}-p_j)\leq l^{-1/4}.
$$
Indeed take all three passage values for the two points and zero within $(2^j l)^{3/4}/4$ of their shapes, using a union bound on $O((2^j l)^2)$ pairs at each $j$, and use additivity along the geodesic.

Choose more than $64(3(A+2)+1)$ fixed distinct $b$ as above in $(z-\delta,z)$, with common $\kappa>0$. If $p_j<b$ with $b-p_j\geq l^{-1/16}$, the next fraction must be below $b-(b-p_j)/4$. In fact the left side of the last display is nondecreasing in the next fraction above $p_j$ by concavity. At the indicated threshold $p'=b-(b-p_j)/4$ it is at least $\delta_b(p_j)-2\delta_b(p')\geq\kappa(b-p_j)^2/2$ by convexity of $\delta_b$. If the threshold is not admissible because $2p'-p_j>1$, it is automatically unattainable. This proves the claim for large $l$. Starting below $z-\delta$ or at it, traversing each of the disjoint intervals $[b-h,b]$ with $h$ fixed smaller than the spacings and the distance from $z-\delta$ requires at least $(\log_2 l)/64$ steps. Indeed the first entry stays at distance at least $h/4$ below $b$ and each step can reduce that distance by a factor of at most four until it falls below $l^{-1/16}$. Using first hitting times of the endpoints makes the step intervals disjoint. Thus the path would remain below the largest $b$ at level $2^J l$. The initial estimate there with fixed aperture $z-\max b$ costs $O_A(l^{-A})$. Reflect to obtain the opposite tail.

**Step 2. Two distinct labels.** Proved. For fixed strictly supported $v<w$, horizontal increments on row zero at columns $0$ and $j\geq1$, respectively at labels $v$ and $w$, have covariance $O_A(j^{-A})$ for every $A>0$. To verify this, set $c=(v+w)/2$ and split the plane by
$$
 x_1-c(x_1+x_2)=(1-c)j/2.
$$
For the left increment retain the original field to the left and replace the rest by independent fresh weights. For the right increment do the reverse with another independent copy, assigning equality to the right region. The resulting two fields are independent. In either marginal field the probability that a recovering path from one of the two endpoints of that increment touches the replaced region is $O_A(j^{-A})$. Indeed, starting from either endpoint it takes at least a constant times $j$ steps for large $j$, and the horizontal fraction from the start must differ from the label by at least $(w-v)/2$. Apply Step 1 at each possible length with exponent $A+2$ and sum.

For clarity, first replace finite subsets of the regions. If in both versions all recovering paths from a given endpoint avoid the changed sites, then point-to-point geodesics to a fixed sequence of targets in that direction eventually avoid them. Otherwise a subsequence through one fixed changed site gives by a diagonal selection a path through that site recovering the cocycle, using the point-to-point limit along the sequence. The two passage values therefore agree eventually by testing each avoiding path in the other version. This bounds the probability of a mismatch of the increments by the sum of the path probabilities. Exhaust the changed regions by finite sets. Each increment in the partially changed field converges in probability to its value after full replacement by approximation by fixed-target differences, whose error in probability is the same in every marginal field. Thus the mismatch bound passes to the limit by first testing differences above a positive threshold. Cauchy–Schwarz with fourth moments from [01, (M1)](../../main/results/01-moments/proof.md) now gives the covariance estimate, raising the input exponent as needed. Summing over the at most $j$ pairs at distance $j$ for each of the three terms in $G$ proves the uniform bound.

**Step 3. Concentration of block averages.** Proved. For fixed strictly supported $z$ and each $i=1,2$, for every $\eta,A>0$,
$$
 \mathbb P\big(\big|B^z(0,l e_i)-l\mu_i(z)\big|>\eta l\big)=O_{\eta,A}(l^{-A}).
\tag{SH12}
$$
Take $M$ a sufficiently large fixed positive integer. A path from zero to a recovering endpoint $y$ after $Ml$ steps gives by additivity and domination
$$
 B^z(0,l e_i)\leq L(0,y)-L(l e_i,y)
$$
when $y\geq l e_i$, where $L$ is ordinary passage. A path from $l e_i$ recovering for $Ml$ steps to $y'$ gives the reverse bound with $y'$ in place of $y$. By Step 1 both fractions relative to their starts differ from $z$ by at most $1/M$ except with probability $O_{M,A}(l^{-A})$. Thus $y\geq l e_i$ for large $M$ and the four displacement fractions differ from $z$ by at most $3/M$. Differentiability makes the four tangent errors bounded by $\eta l/4$ for sufficiently large $M$, since the lengths are at most $(M+1)l$. All passage fluctuations about shape are bounded by $\eta l/4$ outside an exponentially small event by [01, (M3)](../../main/results/01-moments/proof.md) and a union bound over $O(Ml)$ possibilities. This proves (SH12).

By additivity, stationarity and (SH12), for each fixed $c>0$, the differences
$$
 \frac{\mathcal U(\lfloor cr\rfloor,r)}{r}-a(c-c_A),
 \qquad \frac{\mathcal V(\lfloor cr\rfloor,r)}{r}-b(c-c_D)
$$
are within every fixed positive tolerance except with probability $O_A(r^{-A})$. This still holds under the sampling law by Cauchy–Schwarz with the density $X_1^0 V_0^1/q$ and uniform fourth moments. Both real levels have every moment under that law by the same argument since their bounding endpoints are sums of finitely many increments. Test the first difference at $c=c_A\pm\delta/4$ and the second at $c=c_D\pm\delta/4$, reducing $\delta$ to keep them positive. The real levels divided by $r$ lie between the corresponding values with the claimed exceptional probability by Markov's inequality using high moments. Thus both inverse positions are within $\delta r/3$ of their respective mean rays for all sufficiently large $r$ outside that event. This proves (SH9).

**Step 4. Small and large values of $r$.** Proved. For levels sampled in $\Gamma_{0,0}$ we have $x_0\leq0$, $y_1=0$ and $y_r\geq0$ for $r\geq1$. If $j$ is the first $s$-idle position at or to the right of $x_r+1$ on row $r$, then $X_j^r=0$, so $\lambda<\mathcal U(j,r)=\mathcal U(j,r+1)$. Hence $x_{r+1}+1\leq j$. Iterating the first-entrance maps at $s$ gives $g_r\leq x_r\leq K_r^s(1)-1$ for $r\geq1$, where $K_r^s(1)$ is the first column on row $r$ of the recovering path from $(1,0)$ at label $s$.

Under the original law $\|K_r^s(1)-1\|_2\leq Cr$. Indeed the probability of displacement at least $C_0 r$ is $O_A(r^{-A})$ for large fixed $C_0$ by Step 1 at level $r+\lceil C_0r\rceil$ from the start, since the horizontal displacement on that level is at least $\lceil C_0r\rceil$ on this event. For displacement at least $h\geq r^2$, the union bound over a run of length at least $\lfloor h/r\rfloor$ gives $Cr(h+1)\exp(-c\lfloor h/r\rfloor^{1/6})$ by [01, (M1)](../../main/results/01-moments/proof.md), exactly as in [05, (B7)](../../main/results/05-slab/proof.md). The intervening range contributes at most $r^4 O_A(r^{-A})$ to the second moment. Cauchy–Schwarz with the sampling density gives $\mathbb E^\times g_r\leq Cr$.

For $r<N^{\gamma/2}$ use $w_{m,n}(g_r)\leq g_r$ and sum this bound to obtain $O(N^\gamma)$. For $r>2N/\Delta$ use $w_{m,n}(g_r)\leq N\mathbf1_{\{g_r<N\}}$ and (SH9) with $\delta=\Delta/2$ to get $O_A(N^{-A})$ for every $A>0$. Equation (SH8), boundedness of $G$ and positivity of the discarded terms now prove the equivalence.

## Scope of the occupation estimate

**Example 5.** Proved. At the level of abstract positive integer sequences, even a bounded difference $|g_r-\Delta r|$ and convergence of the expected number of visits to $d$ to $1/\Delta$ as $d$ grows are compatible with failure of (SH10). This example imposes no cocycle or crossing structure.

Fix $\Delta>0$, take $Z$ uniform on $[0,1)$ and for integers $d\geq0$ put
$$
 H(d)=\left\lfloor d/\Delta+1-(d+1)^{-1/2}+Z\right\rfloor,
 \qquad g_r=\min\{d:H(d)\geq r\}\quad(r\geq1).
$$
The function $H$ is nondecreasing, vanishes at zero and differs from $d/\Delta$ by at most two. Hence $g_r$ is positive and $|g_r-\Delta r|\leq1+2\Delta$. The number of visits through position $d$ is $H(d)$ and $\mathbb E H(d)=d/\Delta+1-(d+1)^{-1/2}$. First differences give convergence of the claimed expected visits. For $m=n=k$, summation by parts gives
$$
 \mathbb E\sum_{r\geq1}w_{k,k}(g_r)-k^2/\Delta
 =\sum_{j=0}^{k-1}\left((j+1)^{-1/2}-(k+j+1)^{-1/2}\right)\geq c\sqrt k
$$
for large $k$, by restricting to $j+1\leq k/4$. Removing $r<(2k)^{\gamma/2}$ changes the sum by $O(k^\gamma)$, and above $4k/\Delta$ all terms vanish for large $k$. Thus (SH10) fails in this example for every $0<\gamma<1/4$.

## What remains

The one-sided occupation bound (SH10) is open. The rate in (SH9) permits any fixed aperture, with no control of its constants as the aperture decreases. Even convergence of every normalized gap to the mean speed does not bound the signed excess in (SH10). The proof concerns the unconditioned covariance. Its equivalence with the conditional-mean estimate at height $\lceil N^\gamma\rceil$ uses [05, Corollary 2](../../main/results/05-slab/proof.md). The sign correction of [08, (S1) to (S3)](../../main/results/08-sign/proof.md) is available only after averaging when used at bounded cost. No covariance sign is assumed conditionally on a terminal profile.
