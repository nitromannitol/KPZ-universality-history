# A comparison between first moments at one slope and higher moments

Let the vertex weights be independent and uniform on $[0,1]$. Use the parameter $a>1/2$ of [the ordinary estimates (TU1)–(TU5)](../../results/19-tilts/basic.md), the corresponding vertical coefficient $b(a)$ and the notation $A_m$, $w_m$ of those estimates, with $w_m$ defined at $2A_m$. We write the parameter as an argument when necessary. Let $B_a$ be the point-to-point Busemann limit for an interior direction with mean vector $(a,b(a))$, taking the same limit almost surely at every fixed pair of such directions. Define
$$
 S_a(x,n)=B_a(x,x+ne_1)-an,\quad
 H_i=-S_a(0,i),\quad h_a(n)=\mathbb E\max_{0\leq i\leq n}H_i ,
\qquad i\in\mathbb Z,\quad n\geq1.
$$
The notation $S_a(0,i)$ is used also for $i$ negative. Constants below depend on a fixed compact interval $I\subset (1/2,\infty)$, and a subscript $p$ permits additional dependence on $p$.

**Theorem 1.** Conditional author proof assuming [19, (TU21)](../../results/19-tilts/proof.md). There are $c,C>0$, $0<\beta<1$ and $\lambda>0$ such that for all $a\in I$ and all positive integers $r\leq n$, $m$,
$$
 h_a(w_m)\asymp A_m,\qquad
 h_a(n)\leq C(n/r)^\beta h_a(r).
\tag{HM1}
$$
For every $u\geq0$,
$$
 \mathbb P\left\{\max_{|i|\leq n} H_i>u h_a(n)\right\}
 \leq C e^{-c u^\lambda}.
\tag{HM2}
$$
In particular, for every fixed $1\leq p<\infty$,
$$
 \|S_a(0,n)\|_p\leq C_p h_a(n).
\tag{HM3}
$$
These estimates concern positive maxima and absolute moments at individual lengths. The maximum of the negative parts is a separate quantity.

The comparison at affordable widths is [the argument of (AV2)](equivalence.md) with the compact uniform estimates of [19, (TU1)–(TU5)](../../results/19-tilts/basic.md). The bound (HM2) uses the slope comparison of [the propagation argument (MV40)–(MV41)](../moments/linear.md). At length $n$, to test an excess $u h_a(n)$ with $u$ large, we compare to slopes within distance $u h_a(n)/n$ of $a$. At length $\lceil n/u\rceil$ the expected maximum for all these slopes is at most a constant times $h_a(n)$ by monotonicity. The second estimate of (HM1) at each comparison slope then gives a cost of order $u^\beta h_a(n)$ at length $n$. The strict inequality $\beta<1$ leaves a power of $u$ for the tail bound.

## Proof

**Step 1. The maximum at an affordable width, proved under the ordinary estimates of 19.** We work throughout on a slightly larger compact interval $I'$ contained in $(1/2,\infty)$ with $I$ in its interior.
Existence, linear means, moments, monotonicity, and the direction statement follow as in [09, Theorems 1–2](../../results/09-labels/proof.md), with the differentiability input of [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1](../../sources/2611.33433v1.pdf). The contact ratios over $I'$ lie in an interior compact interval by 19. Monotonicity and equality of the means give equality of the horizontal increments at two fixed directions with the same $a$, then equality of the vertical increments by the corresponding monotonicity. By translation and centering the expected maximum on $n+1$ consecutive columns equals $h_a(n)$ regardless of the columns or the deterministic anchor used for the centered heights. Thus $h_a$ is nondecreasing and subadditive, and $\mathbb E|S_a(0,i)|\leq2h_a(|i|)$, using $h_a(0)=0$. The independent additive initial weight in $S_a(0,1)$ gives $h_a(1)=\frac12\mathbb E|S_a(0,1)|\geq1/8$.

Fix $m$ and write $A=A_m,w=w_m$. With $R_i^m(y)$, $U_i^m$ and $j_m$ from 19, let
$$
 P(y)=B_a((y,m),(j_m,m))+a(y-j_m),\qquad
 F_i=\max_{y\geq i}\{R_i^m(y)+P(y)\}.
$$
Then $\mathbb E F_i=0$, $F_i-F_0=H_i$, and $P$ is independent of rows $0,\ldots,m-1$ by [05, (B9)](../../results/05-slab/proof.md). These identities use only the path recovery and cocycle properties and the point-to-point limit, with finite first entrance at row $m$ by [09, (L1)](../../results/09-labels/proof.md).
Testing $F_0$ at the winner of $P$ over the $w$ consecutive affordable displacements gives $h_a(w-1)\leq2A$. Thus $h_a(w)\leq C A$ by subadditivity and boundedness of $h_a(1)$.

Suppose conversely there is a sequence with $h_a(w)/A\to0$, allowing $a$ to vary over $I'$. For each fixed $R\geq1$ we have
$$
 \sup_{|i|\leq Rw}\mathbb P(|F_i-U_i^m|>\epsilon A)\longrightarrow0,\qquad
 \mathbb P\left(\max_{|i|\leq Rw} U_i^m>F_0+\epsilon A\right)\longrightarrow0
 \quad(\epsilon>0).
\tag{HM4}
$$
Here are the details of the argument of [Step 2 of (AV2)](equivalence.md). The random variable
$$
 Z=\sup_y P(y)/(1+|y-j_m|/w)
$$
satisfies $\mathbb P(Z>z)\leq2 h_a(w)/z$ for $z>0$. Indeed the heights to the right are bounded by successive sums of the nonnegative maxima on intervals of length $w$ relative to their left endpoints. Those maxima form a stationary sequence of mean $h_a(w)$. To see the weak first moment inequality for their successive averages, restrict the supremum to averages of at most $k$ terms. Among $p$ initial indices cover the indices violating the bound $z$ greedily, choosing a violating interval at the first uncovered such index and continuing beyond that interval. The sum through $p+k$ is at least $z$ times the number of violations. Take expectations and let $p$ and then $k$ tend to infinity. The left side of the profile uses the reversed sequence of intervals with maxima relative to their right endpoints. This proves the claim for $Z$, in particular $Z/A\to0$ in probability.

By (TU2) of 19 with $j_m/m$ as slope and finitely many intervals of $w$ starts, the quantities
$$
 R_i^m(y)/A+c|y-j_m|/w\qquad(|i|\leq R w,\ y\geq i)
$$
are bounded above simultaneously by a random variable of uniformly exponential upper tail, with constants depending on $R$. The ordinary maximizing column $J$ for one deterministic start in this range satisfies $|J-j_m|=O_{\mathbb P}(w)$, uniformly over the starts, by (TU4) for the ordinary lower tail. The same holds at a maximizing ordinary start in this interval since its score is at least $U_0^m$. Both columns are chosen independently of $P$, so $P(J)/A\to0$ in probability by $\mathbb E|P(y)|\leq2h_a(|y-j_m|)$ and subadditivity. In particular $F_i/A$ is bounded below in probability at each deterministic start. The preceding simultaneous bound and $Z/A\to0$ give $|Y_i-j_m|=O_{\mathbb P}(w)$ also at the maximizing column $Y_i$ of $F_i$ for each such start. Thus $P(Y_i)^+/A\to0$ in probability, giving the first assertion of (HM4). For the second, test the maximizing ordinary start and column in $F_i$ and use that the expected maximum of $F_i-F_0$ over the interval is at most $h_a(\lceil2 R w\rceil)=o(A)$.

By (TU2) and (TU4), the ordinary maxima divided by $A$ have uniformly exponential tails in both directions. For fixed $R\geq1$, $i=\lceil R w\rceil$, (HM4) and $\mathbb E|H_i|\leq2 h_a(i)$ give $(U_i^m-U_0^m)/A\to0$ in probability.
 Restrict each of the two optimizations to a tube centered at its own start with slope $j_m/m$ and radius $R w/3$. The restricted maxima are independent by disjointness, and differ from the original maxima with probability at most $C e^{-c R}$ by (TU2) and (TU4). This comparison holds for independent copies of the original maxima as well. Hence for every $\epsilon>0$ the upper limit of the probability that two independent copies of $U_0^m/A$ differ by more than $\epsilon$ is at most $C e^{-c R}$. Let $R\to\infty$. On a subsequence $U_0^m/A$ must converge in probability to a constant $-b$ with $b\geq0$ by (TU3), with convergence of first absolute moments.

If $b>0$, then (HM4) contradicts the consequence of [19, (TU17)](../../results/19-tilts/height.md) for the maximum over every fixed multiple of $w$ starts. If $b=0$, the argument for zero following (TU20) there applies. Explicitly, for fixed $\epsilon>0$ the ordinary free terminal lies within $Cw$ of $j_m$ with probability at least $7/8$ by (TU2) and (TU4). Each half of that interval cut at an integer median $y$, including $y$ in both halves, offers a reward at least $-\epsilon A$ with probability at least $1/4$ on late terms. Cross the right offer with the left offer rotated by a half turn about the midpoint of the origin and $(y,m-1)$. By Harris's inequality and tail exchange as in [19, (TU10)](../../results/19-tilts/basic.md),
$$
 \mathbb P\left(R_0^m(y)+\max_{0\leq i\leq2Cw}U_i^m\geq-2\epsilon A\right)\geq1/16 .
$$
By (HM4) the maximum divided by $A$ tends to zero in probability. Hence (TU4) gives $e_m\leq C(\epsilon A+D_m)$ with $C$ independent of $\epsilon$. Sending $\epsilon$ to zero contradicts $A=e_m+D_m$ and $D_m/A\to0$. This proves the first bound in (HM1).

**Step 2. Variation of slopes, proved assuming (TU21).** Take the exponent $\beta$ of (TU21) on $I'$. For each integer $n\geq1$ take $m(n)$ the first dyadic height at which $w_{m(n)}\geq n$. Such a height exists since (TU1) gives $w_m\geq c m^{1/3}$. By (TU6) and the bound on $w_1$, $w_{m(n)}\leq C n$. Thus $h_a(n)\asymp A_{m(n)}$ by Step 1 and subadditivity. Since $m(n)\geq m(r)$ for $n\geq r$, (TU21) gives the second bound in (HM1), uniformly on $I'$.

For $a,a'\in I'$ we have
$$
 h_{a'}(r)\leq h_a(r)+|a'-a|r .
\tag{HM5}
$$
Indeed if $a'\geq a$, the uncentered horizontal increments at $a'$ are at least those at $a$ by monotonicity in a common field. The height in the maximum therefore increases by at most $(a'-a)r$. If $a'<a$, every increase in the centered height is bounded above by the total increase in the uncentered height over the interval, of expectation $(a-a')r$.

Fix $n\geq1$, $a\in I$ and write $H=h_a(n)$. In particular $H\geq1/8$. Let $u\geq1$ satisfy
$$
 d=u H/n\leq d_{\rm cut} ,
$$
where $0<d_{\rm cut}<1/8$ is chosen so that all labels within $d_{\rm cut}$ of $I$ are in $I'$. We have $u<n$. Use $r=\lceil n/u\rceil$ and $n_j=2^j n$ for $j\geq0$. Then for every $a'$ with $|a'-a|\leq d$,
$$
 h_{a'}(r)\leq 3H,\qquad h_{a'}(n_j)\leq C (u 2^j)^\beta H .
\tag{HM6}
$$
The first bound follows by (HM5), and the second by (HM1).

**Step 3. Testing a whole interval of initial lengths, proved under the preceding bounds.** Set $\gamma=(1-\beta)/2$. For a fixed sufficiently large $C_1$ use
$$
 x_j=C_1(u^\gamma+j)(u2^j)^\beta H,\qquad
 d_j=d/4+\sum_{i\geq j}4x_i/n_i .
$$
Since $\sum_{i\geq0}(1+i)2^{-i(1-\beta)}<\infty$, for $u\geq u_0(C_1,\beta)$ we have $d_0\leq d/2$. In particular every test tilt lies between $d/4$ and $d/2$.

Use either of the two orientations below. For the positive sign, fix the right endpoint $(x,y)$ of the interval and consider whether $S_a((x-k,y),k)$ is large and positive. For the negative sign, fix the left endpoint $(x,y)$ and test whether $S_a((x,y),k)$ is large and negative. At stage zero, allow every integer length $1\leq k\leq 2n$. At stage $j\geq1$, allow $n_j\leq k<2n_j$.

For the positive sign take $a'=a+d_{j+1}$, for the negative $a'=a-d_{j+1}$. Use the first dyadic height $m$ with $w_m(a')\geq16 n_j$. By (HM6) and Step 1 as in Step 2, $A_m(a')\leq C(u2^j)^\beta H$. Denote the extreme affordable displacements by $l,r'$ so that $r'-l\geq 8 n_j$. All ordinary scores in the next display use this $a'$ in the slab from row $y$ to first entrance on row $y+m$. For the positive sign test
$$
 \max_k U_{x-k}^m\leq x_j,\qquad
 R_x^m(x+l)\geq-x_j,\qquad R_x^m(x+r')\geq-x_j .
\tag{HM7}
$$
For the negative sign replace $x-k$ in the first test by $x+k$. These tests fail with probability at most $C\exp\{-4(u^\gamma+j)\}$ upon choosing $C_1$ sufficiently large, by (TU2) and (TU4). Indeed the moving starts fit in the allowed width, and each fixed displacement has reward of first absolute moment at most $4 A_m(a')$.

For an allowed interval with left and right columns $s,t$ define
$$
 P'(z)=B_a((z,y+m),(0,y+m))+a' z,\quad
 F_i'=\max_{z\geq i}\{R_i^m(z)+P'(z)\},\qquad
 T=F_s'-F_t'=S_a((s,y),k)-(a'-a) k .
$$
Write $Y_i$ for its maximizing column at $i$. The maxima are attained since the tilt cancels at each terminal and the paths are the stationary ones at $a$. For $z\geq t$ set $D(z)=R_s^m(z)-R_t^m(z)$. Then $D$ is nonincreasing by crossing, as in [the slope comparison, Step 4](../moments/propagation.md).

Suppose that (HM7) holds with the positive sign and that $T>2 x_j$. Then $Y_s<t+l$, since otherwise $T\leq D(Y_s)\leq D(t+l)\leq2 x_j$. Testing instead the column $t+r'$ at the right start gives $T\leq 2 x_j+P'(Y_s)-P'(t+r')$. Thus the centered sum on the upper interval $[Y_s,t+r']$ exceeds $d_{j+1}$ times its length. With the negative sign and $T<-2 x_j$, we have $Y_t>s+r'$ since otherwise $T\geq D(Y_t)\geq D(s+r')\geq-2 x_j$. Testing $s+l$ at the left start gives $T\geq-2 x_j+P'(s+l)-P'(Y_t)$. The new centered sum on $[s+l,Y_t]$ is less than $-d_{j+1}$ times its length. Each new length is greater than $8 n_j$. The new fixed endpoint is determined by the old one, the sign and the stage index alone.

Begin with both fixed endpoints at zero in their respective tests. At stage zero, any violation of $\max_{|i|\leq n} H_i\leq uH$ gives an interval of one of the indicated signs with $1\leq k\leq n$ and $|T|>uH/2>2 x_0$ since $d_{1}\leq d/2$ and $4x_0/n<d/2$. After an update the new length lies in a class $j'>j$. Since $d_{j'}\leq d_{j+1}$, the new centered sum in absolute value exceeds $d_{j'}$ times the new length. Thus its new absolute $T$ exceeds $4x_{j'}$ by the choice of tilts, with the same sign as before.

At stage $j$ there are at most $2^j$ possible fixed endpoints per sign by recording the subset of earlier stages used. All are deterministic. Thus the total probability of a failed test is at most $C e^{-4 u^\gamma}$ by a union bound. If there is an initial violation and no failed test then there is an infinite sequence of tested intervals whose centered sums in absolute value exceed $d/4$ times their lengths. This has probability zero by [09, (L1)](../../results/09-labels/proof.md), since $d>0$ is fixed and there are at most $2^{j+1} n_j$ such candidates at stage $j\geq1$. The deviation estimate there with exponent four is summable over these candidates. This proves (HM2) with exponent $\gamma$ for $u_0\leq u\leq d_{\rm cut} n/H$.

**Step 4. Extension of the tail and the moment bound, proved.** By (HM1), $H\leq C n^\beta$, so after increasing the multiplicative constant the last tail estimate holds for $0\leq u\leq d_{\rm cut} n/H$ even if the cutoff is below $u_0$. For larger $u$, write $M=n/H$. At that cutoff we get an upper bound $C e^{-c M^\gamma}$. A second bound by [01, (M1)](../../results/01-moments/proof.md) on the unit increments and a union bound is
$$
 C n\exp\{-c(u/M)^{1/4}\}.
$$
Indeed an interval of length at most $n$ with centered height exceeding $uH$ must contain an absolute centered increase greater than $u/M$. We have $n\leq C M^{1/(1-\beta)}$ by (HM1). If $M\geq\sqrt u$, then use the first bound, and otherwise use the second. This proves (HM2) for $\lambda=\min(\gamma/2,1/8)$.

By stationarity $S_a(0,n)$ has the law of $H_{-n}$ and $-S_a(0,n)=H_n$. Integrating (HM2) gives (HM3).

## What remains

This conditional statement uses (TU21) as a hypothesis while 19 is being checked. The estimate $h_a(n)\leq C\sqrt n$, equivalently the global linear variance upper bound by (HM3) and [the averaging inequality (AV3)](equivalence.md) at the selected label, remains open. A lower bound comparing $\|S_a(0,n)\|_1$ and $h_a(n)$ at each individual length also remains to be shown.
