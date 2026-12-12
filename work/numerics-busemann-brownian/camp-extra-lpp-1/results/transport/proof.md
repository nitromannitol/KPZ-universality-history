# Transport of diffusive tightness along a characteristic

Let the vertex weights on $\mathbb Z^2$ be i.i.d., with a nonconstant law on a bounded interval. Subtract the essential infimum so that $0\leq W_x\leq b$. Write $L(x,y)$ for the maximum weight of an up-right path, omitting $y$, and $g$ for the continuous homogeneous shape. We use the shape in the sense that $\mathbb E L(0,z)=g(z)+o(|z|_1)$ on the positive quadrant. Fix $0<t<1$, $\xi=(t,1-t)$, and $\mu\in\mathbb R^2$ such that
$$
 g(\xi)=\mu\cdot\xi,\qquad
 g(z)<\mu\cdot z\quad\text{if }z\in\mathbb R_+^2\setminus\mathbb R_+\xi .
 \tag{TP1}
$$
Let $B$ be a stationary integrable cocycle, measurable and shift covariant in these weights, with $\mathbb E B(0,e_j)=\mu_j$, additive on triples of lattice points and satisfying $\min_{j=1,2} B(x,x+e_j)=W_x$ almost surely for all $x$. Put $C(x,y)=B(x,y)-\mu\cdot(y-x)$. These hypotheses hold for the uniform example at the direction of [01, Corollary 2](../../main/results/01-moments/proof.md) with the differentiability input there. The argument below assumes no quantitative shape regularity.

Use $a=e_1-e_2$, $e_1$, or $e_2$. Write
$$
 q_{e_1-e_2}(x)=(1-t)x_1-tx_2,\qquad
 q_{e_1}(x)=\frac{q_{e_1-e_2}(x)}{1-t},\qquad
 q_{e_2}(x)=-\frac{q_{e_1-e_2}(x)}{t}.
$$
Thus $q_a(a)=1$ and $q_a(\xi)=0$. By **diffusive tightness on $a$** we mean tightness in $C[0,1]$ of the polygonal interpolations of $n^{-1/2}C(0,ja)$ at times $j/n$ for $0\leq j\leq n$.

**Theorem TP, proved conditional on diffusive tightness.** Under (TP1) and the cocycle hypotheses, suppose there is diffusive tightness on one such $a$. For every $K<\infty$ with $K>0$ one has
$$
 \frac{1}{\sqrt n}\max_{x,y\in[-Kn,Kn]^2\cap\mathbb Z^2}
 \left| C(x,y)-C\left(\lfloor q_a(x)\rfloor a,\lfloor q_a(y)\rfloor a\right)\right|
 \ \longrightarrow\ 0\quad\text{in probability}.
 \tag{TP2}
$$
In particular diffusive tightness on one ray gives it on all three. A Brownian functional limit on one ray gives a Brownian functional limit on all three, jointly by projecting a common two-sided Brownian motion as in (TP2). The variances per unit Brownian time satisfy
$$
 \sigma_{e_1}^2=(1-t)\sigma_{e_1-e_2}^2,\qquad
 \sigma_{e_2}^2=t\sigma_{e_1-e_2}^2 .
 \tag{TP3}
$$
The Brownian assertions are equivalent for step functions in $D[0,1]$ with the usual Skorokhod topology and polygonal functions in $C[0,1]$. A zero limit is allowed. If for some $p>2$ one has
$$
 \sup_{n\geq1} n^{-1/2}\|C(0,na)\|_p<\infty
 \tag{TP4}
$$
and both unit increments have all finite moments, then (TP2) holds in $L^s$ for every $1\leq s<p$. In this case a Brownian limit also gives convergence of the normalized variances. Condition (TP4) itself implies the required tightness.

For the proof we compare the stationary heights with last passage to a line with deterministic linear boundary values. The point-to-line maximum concentrates on a scale $o(\sqrt n)$ by a random-shift entropy estimate. Its centering at this scale is not supplied by the shape theorem. We obtain it by adding two consecutive characteristic increments, using only tightness to control the terminal profile. At fixed height two tight stationary profiles then control the supremum of the point-to-line maxima across a spatial interval. Concentration of this supremum and a decomposition of time into dyadic intervals give uniform control in the whole box.

![Projection of a box onto one level](projection.svg)

The two parallel dashed lines run in the characteristic direction. The same argument uses the horizontal line or the antidiagonal for the terminal level.

## Step 1, proved. Coordinates, passage to a level and concentration at a point

It is enough to treat $a=e_1-e_2$ and $a=e_1$, reflecting the coordinates for the vertical case. Use the following two choices of space and time coordinates $x(i,r)$ and speed $\rho$.
$$
 \begin{array}{c|c|c}
 a & x(i,r) & \rho\\ \hline
 e_1-e_2 & (i,r-i) & t\\
 e_1 & (i,r) & t/(1-t)
 \end{array}
$$
Thus $q_a(x(i,r))=i-\rho r$. For $h>0$ let $G_h(x,k)$ be the maximum from $x$ to $x+x(k,h)$ with first entrance into the final level at that endpoint and its weight omitted. The allowed $k$ are $0\leq k\leq h$ in the first case and $k\geq0$ in the second. In the second case this is the usual passage to $x+(k,h-1)$ plus the weight there. Set
$$
 R_h(x,k)=G_h(x,k)-\mu\cdot x(k,h),\qquad
 U_h(x)=\sup_k R_h(x,k).
 \tag{TP5}
$$
Use only $k=0$ at $h=0$ with $R_0=U_0=0$.

The expected ordinary passage to $z$ is at most $g(z)$ by concatenating translates and taking the shape limit. Consequently $\mathbb E G_h(x,k)\leq g(x(k,h))$, since the entrance restriction can only decrease passage. Each antidiagonal of independent weights used in a path can change its total by at most $b$, and the same holds for the maximum over a fixed set of endpoints. For a maximum using at most $d$ consecutive antidiagonals the two-sided bounded differences bound around its expectation is $2\exp(-2u^2/(db^2))$ at distance $u$. This applies also to the supremum of absolute values of a finite set of such tilted maxima in the same strip.

For the row case, (TP1) at $e_1$ gives constants $D>1$, $c>0$ with
$$
 \mathbb E R_h(x,k)\leq -2ck,\qquad
 \mathbb P\{R_h(x,k)>-ck\}\leq C_0 e^{-c_0 k}\quad(k\geq Dh).
 \tag{TP6}
$$
Here and below positive constants may depend on $b,\mu,g,t$ and on the fixed size of a box or interval under discussion. Indeed $k+h\leq2k$ in this range and homogeneity and continuity give the first bound, then bounded differences give the second. Increase $D$ so that $-cDh<-\mu_2 h\leq R_h(x,0)$ for $h>0$. The supremum is attained almost surely. Truncation at $k\leq Dh$ changes $U_h(x)$ in every fixed $L^s$, $1\leq s<\infty$, by at most $C_s e^{-c_s h}$, by summing (TP6) with the deterministic bound $|R_h(x,k)|\leq C(k+h)$. For every $v\geq0$ the probability of some optimizer beyond $D(h+v)$ is at most $C_0' e^{-c_0'(h+v)}$. In the antidiagonal case take $D=1$ and use the whole allowed set.

We claim
$$
 (U_h(0)-\mathbb E U_h(0))/\sqrt h\ \longrightarrow\ 0\quad\text{in probability}.
 \tag{TP7}
$$
First average the version truncated to $k\leq Dh$ over translates $z\in\{0,\ldots,m-1\}^2$ in ordinary lattice coordinates, where $m=\max(1,\lfloor h^{1/4}\rfloor)$, and call the average $F$. For the full maximum let $d(z)=z_1+z_2$ or $z_2$ according to the level choice. For $h>2m$, appending an optimizing path to a path from zero to $z$ gives
$$
 U_h(z)\leq U_{h+d(z)}(0)+\mu\cdot z .
$$
In splitting the right-hand maximum at level $h$, every optimizing path stays in a box of side $C h$ except on an event of probability $C'e^{-c'h}$ by (TP6). In this box the second part contributes at most $C''(m+\log(2h))$ in expected positive maximum. Indeed it is bounded by the largest positive part of $U_{d(z)}(y)$ over the possible first entrances $y$. For each such $y$, displacement at most $D(d(z)+v)$ costs at most $C(d(z)+v)$ deterministically, and the probability of a larger optimizing displacement is bounded above after (TP6). A union bound over at most $C h$ entrances followed by integration gives the assertion. The exceptional event contributes $O(e^{-c''h})$ by Cauchy–Schwarz and the $O(h)$ second norms of the two full maxima. Thus the expected positive part of $U_h(z)-U_h(0)$ is at most $C(m+\log(2h))$. The means coincide, so
$$
 \|F-U_h(0)\|_1\leq C(m+\log(2h)).
 \tag{TP8}
$$

For clarity the entropy calculation for $F$ is given here. Each truncated maximum uses paths with at most $C h$ weighted vertices. Fix a translation-covariant tie rule on the finite paths, and let $p_v$ be the average, over the $m^2$ shifts, of the probability that the selected path uses the weight at vertex $v$. Then
$$
 \sum_v p_v\leq C h,\qquad \max_v p_v\leq 2/m.
$$
For the second bound, translate all paths back to the origin in law. Each up-right path visits at most $2m$ vertices of $v-\{0,\ldots,m-1\}^2$. Resampling one weight independently changes an individual maximum by at most the weight difference times the indicator that the path used the site before or after. By averaging and squaring with Jensen, for the resulting variable $F^{(v)}$,
$$
 \mathbb E|F-F^{(v)}|\leq 2b p_v,\qquad
 \mathbb E|F-F^{(v)}|^2\leq 2b^2p_v .
$$
Fix $\delta>0$ and partition $[0,b]$ into finitely many intervals of length at most $\delta$. Put $f=\mathbb E[F\mid\text{interval labels}]$. Given the labels, resampling one coordinate moves the weight at most $\delta$. The conditional variance inequality for independent coordinates, followed by averaging over labels, gives $\mathbb E(F-f)^2\leq C h\delta^2$. The two displayed resampling bounds for $F$ also hold for $f$ under independent label resampling by conditional Jensen, coupling unchanged coordinates identically.

For a function of independent finite labels, expose them in some order and let $D_j$ denote its successive martingale differences. Write $V=\operatorname{Var}f$ and $p_*>0$ for the smallest positive label probability. Then
$$
 V\log\frac{V}{\sum_j(\mathbb E|D_j|)^2}
 \leq\sum_j\operatorname{Ent}(D_j^2)
 \leq \frac{4}{p_*}\sum_v\mathbb E\operatorname{Var}_v f .
 \tag{TP9}
$$
Here $\operatorname{Ent}(X)=\mathbb E[X\log(X/\mathbb EX)]$ for $X\geq0$, and $\operatorname{Var}_v$ holds all other labels fixed. Zero terms are omitted. The lower bound uses Jensen under density $D_j^2/\mathbb ED_j^2$ applied to $\log(1/|D_j|)$, followed by the log-sum inequality. For the upper bound, entropy tensorizes by the conditional entropy identity and convexity of entropy, the latter following from the log-sum inequality. On one coordinate $\operatorname{Ent}(u^2)\leq\operatorname{Var}(u^2)/\mathbb E u^2\leq4\operatorname{Var}(u)/p_*$, using $\log x\leq x-1$ and $\max u^2\leq\mathbb E u^2/p_*$. The operation subtracting the conditional average in one coordinate commutes with all the martingale differences, because these are differences of products of coordinate averages. Orthogonality then gives $\sum_j\mathbb E\operatorname{Var}_v D_j=\mathbb E\operatorname{Var}_v f$.

The $L^1$ norm of each $D_j$ is at most the resampling $L^1$ norm at the corresponding vertex. Hence the denominator on the left of (TP9) is at most $C h/m$ and the right side is at most $C h/p_*$. At fixed partition this forces $V=o(h)$. Taking the limit superior for $\operatorname{Var} F/h$ and then $\delta\downarrow0$ gives zero. This and (TP8) prove (TP7).

## Step 2, proved under tightness. Uniform localization and the unknown centering

Use stationarity and the ergodic theorem on lattice lines. The shift of a product field by a nonzero lattice vector is mixing, by independence for cylinder functions and approximation, so every stationary factor here is ergodic for such a shift. For a terminal level $R$ define $Z_R(j)=C(x(0,R),x(j,R))$. The sequence $(Z_R(j))_{j\in\mathbb Z}$ has the law of the centered partial sums along $a$, extended to negative indices by additivity. Hence $Z_R(j)/|j|\to0$ almost surely as $|j|\to\infty$ for fixed $R$. By translation and tightness on the ray, the polygonal interpolations of $Z_R(\lfloor nu\rfloor)/\sqrt n$ are tight on every compact $u$-interval, uniformly in deterministic $R$. To see this, translate an integer interval of length $O(n)$ to start at zero, use the tightness hypothesis at the enlarged length, then subtract the value at the translated origin. In particular for each $A<\infty$, $\epsilon>0$,
$$
 \lim_{\delta\downarrow0}\limsup_{n\to\infty}
 \mathbb P\left(\max_{|j|,|l|\leq An,\ |j-l|\leq\delta n}
 |Z_R(j)-Z_R(l)|>\epsilon\sqrt n\right)=0 .
 \tag{TP10}
$$

For all $i,r$ and $h=R-r\geq0$, put $k_h=\lfloor\rho h\rfloor$. By additivity and recovery,
$$
 C(x(i,r),x(i+k_h,R))
 =\max_k\{R_h(x(i,r),k)+Z_R(i+k_h)-Z_R(i+k)\}.
 \tag{TP11}
$$
Indeed each candidate is a lower bound by domination of path weights by $B$. A path taking recovering steps hits the level in finite time. For the row case, infinite horizontal continuation from some site would equate the horizontal mean with $\mathbb EW_0$ by the strong law and the ergodic theorem, contrary to (TP1) at $e_1$. Countability handles every site. The first entrance of the recovering path gives equality in (TP11).

For each fixed $A>0$ and deterministic $R=R_n$, uniformly over $|i|\leq An$ and $0\leq h=R-r\leq An$, all maximizers in (TP5) and (TP11) satisfy
$$
 \max |k-k_h|=o_{\mathbb P}(n).
 \tag{TP12}
$$
Here and below a maximum over starts includes the indicated maximizers. To prove this, fix $\delta>0$. If $|k-k_h|>\delta n$ and $n$ is large, then $d=|x(k,h)|_1\geq c_1(\delta,A)n$ and $x(k,h)/d$ stays in a compact subset of the simplex away from $\xi$. This follows from $h\leq An$ and $|k-\rho h|\geq\delta n-1$, also when $k$ is arbitrarily large in the row case. By (TP1) and bounded differences, except on an event of probability $o(1)$ one has $R_h(x(i,r),k)\leq-c_2(\delta,A)d$ simultaneously at all these indices. The exponential tails are summable over $k$, with only polynomially many choices of $i,h$. In contrast, $R_h(x(i,r),k_h)\geq-o_{\mathbb P}(n)$ uniformly, meaning the maximum negative part divided by $n$ tends to zero in probability. This uses $\mathbb E R_h(x(i,r),k_h)=o(h)$ as $h\to\infty$ from the shape limit, also for the last vertical step in the row case, followed by bounded differences and a union bound. Finally $\sup_{j\in\mathbb Z}|Z_R(j)|/(n+|j|)\to0$ in probability by the line ergodic theorem and equality in law for all $R$. Thus the profile perturbation for remote $k$ is uniformly $o_{\mathbb P}(d)$ in the sense of the corresponding ratios. This proves (TP12).

Combining both maximizing choices with (TP10) yields
$$
 \max_{|i|\leq An,\ 0\leq h\leq An}
 |C(x(i,R-h),x(i+k_h,R))-U_h(x(i,R-h))|=o_{\mathbb P}(\sqrt n).
 \tag{TP13}
$$
In particular for $z_h=x(k_h,h)$ and $b_h=\mathbb E U_h(0)$, (TP7) gives
$$
 C(0,z_h)=b_h+o_{\mathbb P}(\sqrt h).
$$
The variable $C(0,z_h)/h$ tends to zero in probability by the two axis ergodic theorems and stationarity, splitting the displacement into its two coordinate parts. Consequently $b_h=o(h)$. Additivity along $0,z_h,2z_h,z_{2h}$ and stationarity show $b_{2h}-2b_h=o(\sqrt h)$, since $z_{2h}-2z_h$ is zero or $a$. This is a deterministic statement obtained by cancellation of the corresponding random variables. If $\eta_h=\sup_{l\geq h}|b_{2l}-2b_l|/\sqrt l$, then $\eta_h\to0$ and
$$
 |b_h|\leq\sum_{j\geq0}2^{-j-1}|b_{2^{j+1}h}-2b_{2^j h}|
 \leq \frac{\eta_h\sqrt h}{2(1-2^{-1/2})}.
 \tag{TP14}
$$
We used $2^{-j}b_{2^j h}\to0$ for fixed $h$. No uniform integrability of the tight ray was needed.

## Step 3, proved under tightness. From a single line to all starting heights

For $h\geq1$ let
$$
 X_h=\max_{0\leq i\leq h}|U_h(x(i,0))| .
$$
We first have $X_h=o_{\mathbb P}(\sqrt h)$. Indeed by (TP13) on the terminal level $R=h$, the variables under this maximum are approximated before taking absolute values by
$$
 C(x(i,0),x(i+k_h,h))=C(0,z_h)-Z_0(i)+Z_h(i+k_h)-Z_h(k_h).
$$
At each fixed scaled point $i=\lfloor uh\rfloor$, $0\leq u\leq1$, the left side divided by $\sqrt h$ tends to zero in probability by stationarity, (TP7), (TP13) and (TP14). The right side has tight moduli of continuity on that scale by (TP10) on the two levels. A fixed mesh followed by the modulus bound proves the maximum assertion.

There are constants $C_1,c_3>0$ such that
$$
 \mathbb P(X_h>v\sqrt h)\leq C_1 e^{-c_3 v}\qquad(h\geq1,\ v\geq1).
 \tag{TP15}
$$
For $X_h$ with all displacements truncated at $Dh$, the defining maxima use a common set of at most $(D+3)h$ consecutive ordinary antidiagonals, including the range of starting columns. Bounded differences gives subgaussian tails at scale $\sqrt h$ around its mean. Since the truncated variable divided by $\sqrt h$ converges to zero in probability, these rescaled means are bounded. Indeed an unbounded subsequence would contradict that concentration. In the row case the absolute change under truncation is at most
$$
 \max_{0\leq i\leq h}\sup_{k>Dh} C(k+h)\mathbf1_{\{R_h(x(i,0),k)>-ck\}},
$$
with $c$ from (TP6) and some $C<\infty$. For this to exceed $v\sqrt h$, some $k\geq c_4(h+v\sqrt h)$ must satisfy the indicated event. Summing (TP6) proves (TP15), with constants adjusted for the truncated part. In particular $\|X_h\|_s=o(\sqrt h)$ for every finite $s\geq1$.

We now prove, for $A>0$ and deterministic $R=R_n$,
$$
 \left\|\max_{|i|\leq An,\ 0\leq h\leq An} |U_h(x(i,R-h))|\right\|_s
 =o(\sqrt n)\qquad(1\leq s<\infty).
 \tag{TP16}
$$
Enlarge the time interval to $[R-N,R]$ with $N$ a power of two between $An$ and $2An$ for large $n$. Decompose each $[R-h,R)$ into aligned dyadic intervals of this larger interval, with at most one interval at each length, using the binary expansion from the right. At scale $l=N2^{-j}$ define $Y_j$ as the maximum of $|U_l(x(i,u))|$ over those $2^j$ dyadic interval starts $u$ and all $|i|\leq C_2 N$, for a sufficiently large fixed $C_2$. Splitting a maximizing path at the intermediate first entrances bounds $U_h$ from above by $\sum_j Y_j$ as long as those entrances are in the stated spatial range. Conversely greedily concatenating optimizers on each subinterval gives the lower bound $-\sum_j Y_j$ when the greedy path stays in range.

For the antidiagonal a fixed $C_2$ suffices deterministically. For the row case, outside an event of probability $O_B(N^{-B})$ for each prescribed $B>0$, every optimizer for starts $|i|\leq C_2 N$, $R-N\leq u\leq R$ and lengths $l\leq N$ moves horizontally by at most $D(l+C_B\log(2N))$, by (TP6) and a union bound. For the full optimizing path its final displacement bounds all intermediate ones. On the greedy path the sum of the permitted displacements is at most $DN+O_B(\log^2(2N))$. Taking $C_2>2+2D$ works for both for large $N$ by induction along the greedy path. On the exceptional event, the maximum on the left of (TP16) has negligible $L^s$ contribution by choosing $B$ large, since each $U_h$ has $2s$ norm $O_s(1+h)$ and there are $O(N^2)$ starts and lengths.

By translation each $Y_j$ is the maximum of at most $C_3 4^j$ variables with the law of $X_l$, or variables bounded by such maxima, covering the spatial range in intervals of length $l$. For fixed $j$, $\|Y_j\|_s/\sqrt N\to0$. The union bound in (TP15) and integration from $v=C_4(j+1)$ with $c_3 C_4>\log 4$ give
$$
 \|Y_j\|_s/\sqrt N\leq C_s(j+1)2^{-j/2}.
$$
Minkowski's inequality and summability prove (TP16).

## Step 4, proved under tightness. Projection, functional limits and moments

For the box in (TP2) take one common terminal level $R=\lceil(2K+1)n\rceil$. For each $x=x(i,r)$ there and for its projected point $y=\lfloor q_a(x)\rfloor a$ one has $|i|,R-r\leq An$ in the corresponding coordinates for a sufficiently large constant $A=A(K,t)$. Their rounded projections onto the terminal level differ in space by at most one, since
$$
 i+k_{R-r}=\lfloor q_a(x)+\rho R\rfloor .
$$
Apply (TP13) and (TP16) to both sets of points, and (TP10) to the terminal discrepancy. Thus $\max_x|C(x,\lfloor q_a(x)\rfloor a)|=o_{\mathbb P}(\sqrt n)$. Additivity gives (TP2).

Rescaling and translating a compact interval as in (TP10) also transfers a Brownian functional limit to the two-sided process. Indeed on $[-J,J]$ for an integer $J$ one uses the translated law on $[0,2J]$ and subtracts the value at $J$. Brownian independent increments give the two independent halves. Now apply (TP2) on each of the other rays and (TP10) for rounding. For a Brownian limit the variance parameter is multiplied by the absolute value of the corresponding spatial speed under $q_a$, giving (TP3). Convergence in $D$ to a continuous law implies that the largest jump tends to zero in probability, since Skorokhod convergence to a continuous function implies uniform convergence. The distance from a step function to its polygonal interpolation is at most this largest jump. Conversely tightness of the polygonal interpolations gives the same jump bound from the modulus, which proves the assertion for both conventions.

Assume next (TP4). It yields
$$
 \left\|\max_{|j|\leq L}|Z_R(j)|\right\|_p\leq C_p\sqrt L\qquad(L\geq1)
 \tag{TP17}
$$
and tightness. For (TP17), round $L$ up to a power of two and bound every prefix sum by the sum of maximal dyadic increments, at most one at each scale. At scale $l$ the $L^p$ norm of the maximum is at most $C(2L/l)^{1/p}\sqrt l$ on either half by stationarity. The geometric series converges after division by $\sqrt L$ since $1/2-1/p>0$. For tightness, cover a fixed scaled interval by $O(1/\delta)$ intervals of length $2\lceil\delta n\rceil$ with overlaps of at least $\lceil\delta n\rceil$. For a prescribed positive modulus threshold, (TP17) and Markov's inequality give limit superior at most $C\delta^{p/2-1}$ for violation at distance $\delta$ after rescaling. This proves tightness. In particular (TP2) already holds in probability.

In the antidiagonal case the maximum in (TP13) is bounded by twice the largest $|Z_R|$ on a fixed multiple of the spatial interval, since every displacement is at most $h$. For the row case the same bound holds except on an event of probability $O(n^{-p/2})$. To see this, fix $A$ and take $D'$ sufficiently large. By (TP6), simultaneously for the relevant starts, $R_h(x(i,R-h),k)\leq-ck$ for all $k>D'n$ outside probability $O(e^{-c_5n})$. At $k=0$ one has $R_h\geq-\mu_2 An$. For $k\in[L,2L]$ with $L\geq D'n$, either criterion (TP5) or (TP11) choosing such a $k$ then requires
$$
 2\max_{|j|\leq (A/D'+2)L}|Z_R(j)|\geq cL/2
$$
if $D'$ is large enough. Here the profile terms at the common reference $i+k_h$ cancel in comparison with zero. Use (TP17) and sum over $L=2^j D'n$ to obtain the probability bound. On the good event (TP17) therefore gives a bounded $p$th norm for the maximum in (TP13) divided by $\sqrt n$. Its convergence in probability gives convergence in every $L^s$ with $1\leq s<p$ there.

For completeness, in the row case the normalized maximum in (TP13) on the whole space has $L^u$ norm $O_u(n^{1/2+2/u})$ for each finite $u\geq1$ by the assumed unit moments, additivity, (TP16) and a union bound over the $O(n^2)$ starting points. On the exceptional event its $s$th norm is therefore bounded by
$$
 C_u n^{1/2+2/u-(p/2)(1/s-1/u)}=o(1)
$$
for $u$ sufficiently large depending on $p,s$. The rounding discrepancy in Step 4 is bounded after rescaling in $L^p$ by (TP17) and tends to zero in probability, so it also vanishes in $L^s$. This proves the moment version of (TP2). In particular, choosing $2<s<p$ gives uniform integrability of the squared normalized increments on all three rays.

## Scope

Theorem TP does not prove tightness on the first ray. For the [recorded question](../goal-current.md), it suffices to give a Brownian functional limit for the stationary antidiagonal slopes in one strictly supported direction for an admissible bounded law. A finite nonzero variance parameter on the antidiagonal would give exactly the required horizontal limit by (TP3). The variance conclusion alone requires uniform integrability, which the theorem supplies under (TP4) and the stated moment assumption.
