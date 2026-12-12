# A larger necessary cancellation on a sequence of lengths

Use independent uniform $[0,1]$ vertex weights. Let $L$ be last passage omitting the last vertex, $g$ the shape, $f(u)=g(u,1-u)$ and $t$ the smallest maximizer on $[0,1]$ of $f(u)+(u-1/2)^2$. Take $B$ from the point-to-point limit in direction $(t,1-t)$ with the starting weight counted. Set $\mu_i=\mathbb E B(0,e_i)$, $\rho=t/(1-t)$ and $S_j=B(0,je_1)-j\mu_1$ for $j\in\mathbb Z$. For two fields sharing the rows strictly below $h$ with independent rows from $h$ upward, use primes for the second field and set
$$
 X_{h,n}=S_n-S'_n,\qquad
 Y_{h,n}=S_{2n}-S_n-(S'_{2n}-S'_n),\qquad
 Z_{h,n}=(-X_{h,n}Y_{h,n})^+ .
$$
Write $r_{h,n}$ for the smaller of $|X_{h,n}|,|Y_{h,n}|$ when their signs differ, and zero otherwise.

**Theorem 1.** Author derivation. Put $\beta_*=(13-\sqrt{97})/12$, approximately $0.2626$. For every $0\leq\beta<\beta_*$ one has
$$
 \limsup_{n\to\infty} n^{-\beta}\mathbb E|S_n|=\infty.
 \tag{OF1}
$$
For each such $\beta$ there are arbitrarily large integers $n$ with the following bounds simultaneously at all the indicated integer heights,
$$
 \mathbb E\sqrt{Z_{h,n}}\geq\mathbb E r_{h,n}\geq n^\beta,
 \qquad \mathbb E Z_{h,n}\geq n^{2\beta}
 \qquad (0\leq h\leq n^{2\beta}).
 \tag{OF2}
$$
In particular the sum over $h\geq0$ of $(1+h)^{-\eta}\mathbb E Z_{h,n}$ is at least $c_\eta n^{(4-2\eta)\beta}$ on this sequence for each $0\leq\eta<1$. This improves the subsequence obstruction in [the cancellation test](obstruction.md). The first-moment estimate there at every length retains its separate scope.

The proof uses [01, Theorem 1, Corollary 2 and (M1), (M3)](../../main/results/01-moments/proof.md), including differentiability from Janjigian, Rassoul-Agha and Seppäläinen, [Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). We use the independent-slab choice rule in [03, (E4)–(E5)](../../main/results/03-exits/proof.md), the row maximum and its residual in [05, (B1), (B9)–(B10) and Step 5](../../main/results/05-slab/proof.md), and the fixed-cone exclusion in [the basin proof, (TC7)](../triple/sharp.md). The tilted comparison is from [the diffusivity note, (AD4)](../../main/notes/diffusivity/REPORT.md). The improvement of the maximum through one side of the shape derivative is adapted from [the row argument, (RE8), (RE13)–(RE15)](../row/envelope.md). We give the comparison and the power iteration here. In particular the proof assumes no bound on the variance below a row.

## Proof

It suffices to consider $13/50\leq\beta<\beta_*$. Suppose towards a contradiction that
$$
 \mathbb E|S_n|\leq C n^\beta\qquad(n\geq1).
 \tag{OF3}
$$
The bound extends to negative indices by stationarity with $|n|$ on the right.

**Step 1. A maximum of centered sums.** Put
$$
 b(d)=\min\{f'(t-d)-f'(t), f'(t)-f'(t+d)\}.
$$
It suffices throughout to take $0<d<\min(t,1-t)/2$. Suppose for some $0\leq\theta\leq1$ that $b(d)\leq C_\epsilon d^{\theta-\epsilon}$ for every $\epsilon>0$. This holds initially for $\theta=0$ by concavity on a compact interior interval. Set
$$
 r=\frac{1+\theta}{1+2\theta},\qquad
 p=1+\frac{1-\beta}{r},\qquad h=1/p.
$$
Thus $0.473<h<0.577$. Choose $s=3/2$ if $h\geq0.51$ and $s=1.38$ otherwise. In both cases
$$
 1<s<p,\qquad \beta+s-1<sh,\qquad h<2-2/s .
 \tag{OF4}
$$
For the first two comparisons one can use $0.26\leq\beta<0.263$ and $1/2.11\leq h\leq1/1.737$. The third uses $h<0.51$ when $s=1.38$. We claim for every $\epsilon>0$ that
$$
 \left\|\max_{|j|\leq n}(-S_j)\right\|_s
 \leq C_\epsilon n^{h+\epsilon}.
 \tag{OF5}
$$

First, for every horizontal interval $[i,i+l]$ of integer columns, except on an event of probability $C_{A,\epsilon}l^{-A}$ one has
$$
 \max_{i\leq j\leq i+l}(-S_j)
 \leq \max(-S_i,-S_{i+l})+C_{A,\epsilon} l^{r+\epsilon}.
 \tag{OF6}
$$
Here $A,\epsilon>0$ are arbitrary. Follow the recovering path from $je_1$ for $H=\lceil l^{2r}\rceil$ steps to a vertex $z$. Compare to the two paths from the ends of the interval to $z$. For nonnegative displacements $w$ the deficit $D(w)=\mu\cdot w-g(w)$ is convex in the first coordinate, with minimum zero at $w_1=\rho w_2$. One of the two changes of $w=z-je_1$ toward this coordinate ends before crossing it or the two new coordinates straddle it. In the former case use that feasible competitor, with no increase of $D$. In the latter case $w_1$ is within $l$ of the minimum location, so both changed displacements are feasible for large $l$ since $l=o(H)$ and $t$ is interior. Their horizontal fractions are within $4l/H$ of $t$. Choose the competitor on the side of the smaller derivative variation at $4l/H$. Integrating that variation in the formula
$$
 D(w)=(w_1+w_2)\left[f(t)+f'(t)\left(\frac{w_1}{w_1+w_2}-t\right)-
                       f\left(\frac{w_1}{w_1+w_2}\right)\right]
$$
shows that its deficit is at most $C_\epsilon l(l/H)^{\theta-\epsilon}\leq C'_\epsilon l^{r+\epsilon}$, using $1+\theta-2r\theta=r$. For every feasible comparison the ordinary rewards differ from their shapes by at most $C_A\sqrt{H\log(2H)}$ outside probability $C_A l^{-A}$, simultaneously by (M3) and a polynomial union bound. Recovery for $j$ and domination for the competitor bound the difference of their centered heights by the difference of their centered ordinary rewards. This proves (OF6), including bounded $l$ by increasing the exceptional-probability constant.

Round $n$ up to a power of two. For $n^h\leq u\leq n^{1+\epsilon}$ let $L$ be the largest power of two at most $\min(n,u^{1/(r+2\epsilon)})$. Apply (OF6) on each interval of length $L$ in the grid from $-n$ to $n$. Its error is at most $u/2$ for large $n$, and by taking $A$ sufficiently large the total failure probability is at most $Cn^{-10}$. Each value at a grid point is a sum of at most $1+\log_2 n$ increments on aligned dyadic intervals of lengths at least $L$. At length $l$ there are at most $2n/l$ intervals. A union bound and (OF3) at threshold $u/(2+2\log_2 n)$ give, for small positive $\epsilon$,
$$
 \mathbb P\left(\max_{|j|\leq n}(-S_j)>u\right)
 \leq C n^{-10}+C_\epsilon n^{C\epsilon}
         (n u^{-p}+n^\beta u^{-1}).
$$
Indeed the geometric sum of $l^{\beta-1}$ is bounded by a constant times $L^{\beta-1}$. Integrate against $s u^{s-1}$ in this range. The two terms cost at most $C_\epsilon n^{C'\epsilon}(n^{sh}+n^{\beta+s-1})$, since $s<p$ and $s>1$. Use (OF4). Below the range use probability one, and above it use arbitrarily high fixed moments of the sum of the absolute unit increments on $[-n,n]$, available from (M1). Taking the initial $\epsilon$ arbitrarily small proves (OF5).

**Step 2. A first-moment estimate below a row.** For a positive integer $m$ denote by $\mathcal F_m$ the weights in rows at heights at least $m$. Use $K=K_m$ for the first entrance column of the path from zero to row $m$, $k_0=\lfloor\rho m\rfloor$ and
$$
 R(k)=L(0,(k,m-1))+\omega_{(k,m-1)}-\mu_1k-\mu_2m,
 \qquad U=\max_{k\geq0}R(k).
$$
Let $J$ attain this maximum and put
$$
 F(k)=B((k_0,m),(k,m))-\mu_1(k-k_0),\qquad
 H=B(0,(k_0,m))-\mu_1k_0-\mu_2m=R(K)-F(K).
$$
Write $Z=\mathbb E|F(K)|$ and $D_m=1+Z+\mathbb E|U|$. The choice rule of 03 gives for any integrable nonnegative integer $Q$ chosen from the slab below the row with independent additional randomness
$$
 \mathbb E R(Q)\leq-D((\mathbb E Q,m)).
 \tag{OF7}
$$
The maximizer $J$ has an exponential tail beyond a large constant times $m$, by (M3) and the far linear deficit of 03. Thus $\mathbb E U\leq0$. Since $\mathbb E H=0$ we have $\mathbb E F(K)\leq0$, $\mathbb E[U-R(K)]\leq Z$ and $\mathbb E|U-H|\leq2Z$.

We need only the first moment of the residual of a vertical sum. There is a constant $C$ such that
$$
 \mathbb E|H-\mathbb E[H\mid\mathcal F_m]|\leq C m^\beta.
 \tag{OF8}
$$
Indeed put $D_m^v(i)=B((i,0),(i,m))-\mathbb E[B((i,0),(i,m))\mid\mathcal F_m]$. By additivity the left side of (OF8) is $\mathbb E|D_m^v(0)|$. For a sufficiently large constant $C_0$ and $l=\lceil C_0 m\rceil$,
$$
 \mathbb P(K\geq j)\leq C_A j^{-A}\qquad(j\geq l)
 \tag{OF9}
$$
for each $A>0$. In fact if $K\geq j$ then the path reaches column $j$ at height at most $m$, on a level in $[j,j+m]$. The vertical fraction there is at most $m/j$, and (TC7) followed by summation proves (OF9). By (B9)–(B10) of 05 we may restrict the exit in $D_m^v(0)$ to columns strictly below $l$, recentering conditionally, at bounded cost in first norm. Call the resulting residual $D'$. Given $\mathcal F_m$, this variable is independent of the centered $D_m^v(l)$ because the lower slab columns used in the two maxima are disjoint. Jensen gives $\mathbb E|D'|\leq\mathbb E|D'-D_m^v(l)|$. Undo the restriction and use (05, Step 5) to bound the left side of (OF8) by
$$
 C+\mathbb E|D_m^v(0)-D_m^v(l)|
 =C+\mathbb E|S_l-\mathbb E[S_l\mid\mathcal F_m]|
 \leq C+2\mathbb E|S_l|.
$$
This proves (OF8) by (OF3).

Since $U$ is independent of $\mathcal F_m$ and $\mathbb E H=0$, Jensen now yields
$$
 \mathbb E|U|\leq\mathbb E|U-\mathbb E[H\mid\mathcal F_m]|
 \leq2Z+C m^\beta,\qquad D_m\leq1+3Z+C m^\beta .
 \tag{OF10}
$$

**Step 3. Conditional displacement.** The tilt argument below will be used for two choices of $\lambda,r_0>0$. If
$$
 D((k,m))\geq\lambda |k-\rho m|-r_0 \qquad (k\geq0)
$$
and $\lambda$ is smaller than a sufficiently small model constant, put $A_\pm=\max_{k\geq0}(R(k)\pm\lambda(k-\rho m))$. The maximizers are integrable by the same far linear bound and concentration as for $J$. Applying (OF7) gives $\mathbb E A_\pm\leq r_0$. Also $A_++A_-\geq2U$, so
$$
 \mathbb E|A_++A_-|\leq2r_0+4D_m .
$$
Both maxima are increasing in the slab weights. Positive association applied to $A_-$ and $\operatorname{sgn}(A_+-\mathbb E A_+)$ gives
$$
 \mathbb E|A_+-\mathbb E A_+|
 \leq\mathbb E|A_++A_--\mathbb E(A_++A_-)|\leq4r_0+8D_m .
$$
For this use, positive association follows from the scalar monotonicity inequality by successive conditioning in finite products and approximation by conditional expectations on finite sets of coordinates. Exchange the signs for the other estimate. Testing $A_\pm$ at $J$ and $K$ and using $\mathbb E|R(K)|\leq D_m$ shows
$$
 \mathbb E|J-\rho m|+\mathbb E|K-\rho m|
 \leq C(D_m+r_0)/\lambda .
 \tag{OF11}
$$
By the quadratic deficit of 01 and homogeneity,
$$
 D((k,m))\geq (1-t)^2(k-\rho m)^2/(k+m).
$$
Consequently we can take $r_0=C\lambda^2 m$ for all sufficiently small $\lambda$, treating $k$ above a sufficiently large multiple of $m$ by the linear bound there. We have $D_m\leq Cm$ by (OF10), (OF9) and the unit moments. Indeed at $K\leq C_0m+1$ the sum $F(K)$ is bounded by a sum of $O(m)$ absolute unit increments, and summing over $K>C_0m+1$ costs $O(1)$ by (OF9) and Cauchy–Schwarz. Choosing $\lambda=c\sqrt{D_m/m}$ for fixed sufficiently small $c>0$ in (OF11) gives the bound $C\sqrt{mD_m}$.

Use $\mathbb E_s$ for expectation given $\mathcal F_m$. Put
$$
 Y=1+\mathbb E_s[|K-\rho m|\mathbf1_{\{K\leq l\}}],
 \qquad z=\mathbb E_s[U-R(K)]\geq0
$$
with $l$ as in Step 2. We have $\mathbb E z\leq Z$. Choose $Q=K$ when $K\leq l$ and $K-\rho m\geq0$, using $J$ otherwise. After fixing the profile this is a slab choice, and $\mathbb E_s R(Q)\geq-D_m-z$. By (OF7) and the quadratic deficit,
$$
 |\mathbb E_s Q-\rho m|\leq C(\sqrt{m(D_m+z)}+D_m+z).
$$
The positive contribution from $K$ is bounded by this estimate plus $\mathbb E|J-\rho m|$. Use the analogous choice for the negative contribution. For $D_m+z\leq m$ absorb the linear term into the square root, and otherwise use the deterministic $Y\leq Cm$. Thus
$$
 \mathbb E Y^2\leq C m D_m .
 \tag{OF12}
$$

**Step 4. Cost of the stationary exit.** Let $b_0>h$ be arbitrarily close to $h$ with $b_0<2-2/s$, as permitted by (OF4). The $\mathcal F_m$-measurable variable
$$
 V=\sup_{k\geq0}\frac{(-F(k))^+}{(1+|k-k_0|)^{b_0}}
$$
has bounded $s$th moment uniformly in $m$. Indeed sum (OF5) on successive dyadic ranges with $\epsilon<b_0-h$. Since $\mathbb E F(K)\leq0$, it suffices to estimate $\mathbb E(-F(K))^+$ for $Z$. The range $K>l$ costs $O(1)$ as in Step 3. On the other range condition on the profile, apply Jensen using $b_0<1$, and use Hölder with $b_0s/(s-1)<2$ and (OF12). This gives
$$
 Z\leq C+C\mathbb E[VY^{b_0}]\leq C(1+(mD_m)^{b_0/2}).
$$
Combining with (OF10) yields $D_m\leq C_{b_0}(m^\beta+m^{b_0/(2-b_0)})$. In our range $\beta<0.263$ while $h/(2-h)=1/(2p-1)\geq1/3.22$. Therefore for every $\epsilon>0$,
$$
 D_m\leq C_\epsilon m^{1/(2p-1)+\epsilon}.
 \tag{OF13}
$$

**Step 5. A required displacement.** Set $a=1/(1+2\beta)$. There exists $c>0$ such that for all large integers $T$ some integer $m\in[(1-t)T/2,2T]$ has
$$
 \mathbb E|K_m-\rho m|\geq c T^a .
 \tag{OF14}
$$
We give the test to verify the first moment used here. Suppose all the expectations in that range are at most $c T^a$. For the recovering path from zero let $P_l$ be its vertex on level $l$ and let $(P_l)_1$ denote its column. For $T\leq l\leq2T$ take $m=\lfloor(1-t)l\rfloor$, so the level of first entrance to row $m$ is $K_m+m$. Comparing the two levels on the path gives
$$
 \mathbb E|(P_l)_1-tl|\leq2c T^a+C_t.
$$
For fixed small $\delta>0$ set $n=\lfloor\delta T^a\rfloor$. Then $n=o(T)$ and the probability of $|(P_l)_1-tl|>4n$ is at most $C c/\delta+o(1)$ at each tested level.

Let $q$ be continuous, equal to the identity on $[-6,6]$, zero off $[-7,7]$ and affine on the remaining pieces. For $z$ in the nonnegative quadrant on level $T\leq l\leq2T$ put $q_z=q((z_1-tl)/n)$, setting it to zero elsewhere. Write $\phi(v)=v(1-v)$ and
$$
 Y_*=\sum_z q_z(2\omega_z-1),\qquad
 D_*=\sum_z q_z\phi(\omega_z)\partial_{\omega_z} S_n .
$$
By the stopped path representation in [the cancellation test, Step 2](obstruction.md), the derivative is the difference of the two visit indicators from $0$ and $ne_1$. Thus $|D_*|\leq C T$ and $\mathbb E Y_*^2\leq C T n$. In the second term translate the path back to zero. With $x_l=((P_l)_1-tl)/n$ this gives
$$
 \mathbb E D_*=
 \sum_{l=T}^{2T-n}\mathbb E\big[\phi(\omega_{P_l})(q(x_l)-q(x_l+1-t))\big]+O(n).
$$
On $|x_l|\leq4$ the difference equals $-(1-t)$. The expected sum of $\phi(\omega_{P_l})$ on these levels before imposing this restriction is at least $(T-n+1)/2048$ by the segment count in [the cancellation test, Step 2](obstruction.md). Hence for $c/\delta$ sufficiently small we have $\mathbb E D_*\leq-c_1 T$ for all large $T$, where $c_1>0$ is independent of $\delta$.

Choose a continuously differentiable cutoff $\psi$ between zero and one, equal to one on $[-A\sqrt{Tn},A\sqrt{Tn}]$, zero outside the doubled interval and with $|\psi'|\leq C/(A\sqrt{Tn})$. For fixed large $A$, Chebyshev gives $\mathbb E[\psi(Y_*)D_*]\leq-c_1T/2$. Integration by parts in each uniform weight, as in [the cancellation test, Step 3](obstruction.md), gives
$$
 \mathbb E[\psi(Y_*)D_*]=
 \mathbb E\left[S_n\left(Y_*\psi(Y_*)-2\psi'(Y_*)\sum_z q_z^2\phi(\omega_z)\right)\right].
$$
The multiplier is bounded by $C_A\sqrt{Tn}$, so $\mathbb E|S_n|\geq c_2\sqrt{T/n}$ with $c_2$ independent of $\delta$. This contradicts (OF3) upon first fixing $\delta$ sufficiently small and then $c/\delta$ sufficiently small, since $a(\beta+1/2)=1/2$. This proves (OF14).

**Step 6. Iterating the derivative estimate.** Write $D_0(u)=f(t)+f'(t)(u-t)-f(u)$. By convexity, the derivative changes at $t-d$ and $t+d$ imply $D_0(u)\geq b(d)(|u-t|-d)$ throughout $[0,1]$. Hence
$$
 D((k,m))\geq\lambda |k-\rho m|-C_t\lambda dm,
 \qquad \lambda=(1-t)b(d)/2
$$
for all small $d>0$, using $k+m\leq |k-\rho m|+(1+\rho)m$. Differentiability and concavity imply $\lambda\to0$. Taking this tilt in (OF11) gives
$$
 \mathbb E|K_m-\rho m|\leq C (dm+D_m/b(d)).
$$
Choose $T=\lfloor(c_0/d)^{1/(1-a)}\rfloor$ with fixed $c_0>0$ so small that $Cdm\leq c T^a/2$ in the range of (OF14). Use the $m$ supplied there and (OF13). We have obtained $b(d)\leq C_\epsilon d^{\theta'-\epsilon}$ for every $\epsilon>0$, with
$$
 \theta'=\frac{a-1/(2p-1)}{1-a},
 \qquad p=1+(1-\beta)\frac{1+2\theta}{1+\theta}.
 \tag{OF15}
$$
On the other hand $D_0(u)\geq(u-t)^2$ by the selected direction. The two derivative changes are each at least $d$ by convexity, so any exponent in (OF15) must be at most one.

The map $\theta\mapsto\theta'-\theta$ is concave on $[0,1]$. Indeed $p$ is increasing and concave, and $p\mapsto-1/(2p-1)$ is increasing and concave there in its argument $p>1$. At $\theta=0$ the difference is strictly positive because $1+2\beta<3-2\beta$. At $\theta=1$ it is strictly positive because
$$
 (1-2\beta)(4-3\beta)>1+2\beta
 \quad\Longleftrightarrow\quad
 6\beta^2-13\beta+3>0 ,
$$
which holds for $\beta<\beta_*$. Thus the difference is bounded below by a strictly positive number. Starting at zero, finitely many applications give an exponent larger than one. The contradiction proves (OF1).

**Step 7. The two copies.** Set $d(n)=\mathbb E|X_{0,n}|$. By independence $d(n)\geq\mathbb E|S_n|$ and by horizontal ergodicity $d(n)/n\to0$. From [the cancellation test, (OC4a)](obstruction.md), using (B1) of 05, for every integer $h\geq0$,
$$
 d(n)-\tfrac12 d(2n)\leq\mathbb E r_{h,n}+C\sqrt h.
$$
If the minimum over $0\leq h\leq n^{2\beta}$ of $\mathbb E r_{h,n}$ were at most $n^\beta$ for all large $n$, dyadic iteration would give $d(n)\leq C'n^\beta$ for all large $n$, contradicting (OF1). Thus this minimum exceeds $n^\beta$ for arbitrarily large $n$. The pointwise inequality $r_{h,n}\leq\sqrt{Z_{h,n}}$, Jensen's inequality and summation prove (OF2) and the weighted statement.

## What remains

In the signed formula [for the common slab, (CM4)](../common/proof.md), at the height $\lceil(2n)^\gamma\rceil$ of [05, (B4)](../../main/results/05-slab/proof.md), $0\leq\gamma<1/4$, the error has order at most $n^\gamma$. For any $\beta\in[1/4,\beta_*)$ the positive part of $X_{h,n}Y_{h,n}$ must therefore compensate a negative part of size at least $n^{2\beta}$ along the sequence above if (B4) holds. The signed lower bound is still open.
