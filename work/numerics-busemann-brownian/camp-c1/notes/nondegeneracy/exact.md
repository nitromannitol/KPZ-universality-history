# Divergence at the two-thirds exponent at every length

Let the vertex weights be independent uniform random variables on $[0,1]$ on $\mathbb Z^2$. Last-passage times omit the last vertex. Let $g$ be the shape and $f(t)=g(t,1-t)$. Assume $0<t<1$, differentiability at $t$, and for some $\kappa>0$
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq 1).
\tag{EX1}
$$
In direction $(t,1-t)$ let $B(x,y)$ be the point-to-point Busemann limit, $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$, $S_i=B(0,ie_1)-\mu_1 i$ for $i\in\mathbb Z$ and $v(n)=\mathbb E S_n^2$ for $n\geq1$.

**Theorem 1.** Proved at author level, pending checks. At every $t$ as above,
$$
 \lim_{n\to\infty}\frac{v(n)}{n^{2/3}}=\infty .
\tag{EX2}
$$
In particular this holds at the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, by [01, Corollary 2](../../results/01-moments/proof.md) and [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf).

We use [the growth and rank estimates, (AT3)–(AT27)](two-thirds.md), [the entrance argument, (CR5)–(CR11)](critical.md) and [the test of a terminal column, (TW1) and (TW3)](../sign/terminal.md). The latter uses only uniqueness and stationarity of the paths, measurable continuation on the higher rows, and the uniform distribution. For (EX1) these inputs follow from [01, Theorem 1](../../results/01-moments/proof.md) and [05, Step 2](../../results/05-slab/proof.md). For the directional passage limit we use [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 3.1(i)](../../sources/1510.00859v2.pdf) as in 01. All the new estimates have project author status.

We assume that $v(N)\leq C_0 N^{2/3}$ on a sequence tending to infinity. First we bound the mean costs at heights up to $N^{5/3}$ by $C N^{1/3}$. When this fails the excess ratio tends to infinity on a subsequence. We use that ratio as the base of the logarithms in the height selection of (AT10)–(AT11). The extra possibility is that the mean costs vary little on that scale throughout a long range of heights. In that case the ranks of the highest starting scores may be too small for the argument of (AT14).

To handle this possibility, we use the test of an entrance on a stationary path to control a rare discrepancy at a starting column chosen by another path. In particular we use it for a reverse stationary path that determines a start in the very slab used to score the forward paths. Upon revealing both paths, a translated partner still admits a comparison by Harris's inequality. We use a second comparison of this kind to force the two paths to intersect with a fixed positive probability. Exchanging their tails gives a cheap deterministic displacement. Finally the mean cost bound along the sequence permits the argument using both halves of the environment at a typical entrance in (CR5)–(CR11).

## Estimates at all heights

**Step 1. The scales, proved.** Use the notation of [Steps 1 and 5 of the all-length proof](two-thirds.md). A slab of height $m$ uses rows zero through $m-1$, and $R_i^m(y)$ is its reward from column $i$ to $y\geq i$ including both end weights, less $\mu_1(y-i)+\mu_2m$. Write $U_i^m=\max_{y\geq i}R_i^m(y)$, $a_m(j)=-\mathbb E R_0^m(j)$ and let $j_m$ be the least minimizer. Set
$$
 D_m=\mathbb E|U_0^m|,\qquad e_m=a_m(j_m),\qquad A_m=D_m+e_m,\qquad
 C_m=\max_{1\leq l\leq m}A_l,\qquad w_m=|\{j\geq0:a_m(j)\leq 2 C_m\}|.
$$
Thus $w_m$ uses $C_m$ throughout this proof. Write $h_r=\mathbb E\max_{0\leq i<r}(-S_i)$, $M_r=\max_{|i|\leq r}(-S_i)$. We use constants $c,C$ depending on the direction, $\kappa$, $C_0$ and the stated choices of fixed parameters.

For $L,z\geq1$ the following estimates hold.
$$
 \begin{aligned}
 \mathbb P\{\text{some }j\geq0:\ |j-j_m|\geq L w_m,\ R_0^m(j)\geq-z C_m\}
   &\leq C(z/L+L^{-1/2}),\\
 c C_m\leq w_m\leq C\sqrt{m C_m},\qquad D_m^2 w_m&\geq c m,\\
 c m^{1/5}\leq C_m\leq C\sqrt{m\log(2m)},\qquad
 \mathbb E M_r&\leq C(A_m+r C_m/w_m).
 \end{aligned}
\tag{EX3}
$$
The first line is [(IN3)](../sign/intrinsic.md) with threshold $C_m$ in place of $A_m$. The crossing proof of (AT3) applies unchanged since $a_m(j_m)+D_m\leq C_m$. The width bounds are (IN2), and the other scale bounds follow by (AT4). To see the last estimate, the interval with cost at most $2 A_m$ has length at least $c A_m w_m/C_m$. Indeed interpolate the endpoints of the larger interval toward $j_m$ by a factor $A_m/(2 C_m)$ and round toward $j_m$, keeping at least one column. Apply (AT13) to this shorter interval.

For integers $l\leq m$ and $K\geq1$,
$$
 \begin{aligned}
 C_{Km}&\leq 2K C_m,& w_{2m}&\leq C w_m,\\
 \frac{w_m}{C_m}&\geq c\frac{w_l}{C_l},&
 |j_{Km}-K j_m|&\leq C K C_m w_{Km}/C_{Km}.
 \end{aligned}
\tag{EX4}
$$
For the first inequality split every height at most $Km$ into at most $K$ heights at most $m$ and concatenate ordinary optimizers and deterministic displacements as in (AT6). The doubling estimate follows from [(IN4)](../sign/intrinsic.md) with $C_{2m}\leq4 C_m$. For the ratio bound concatenate $\lfloor m/l\rfloor$ copies of the interval of width $w_l$ and one fixed displacement for the remaining height if positive. The resulting interval of width $\lfloor m/l\rfloor(w_l-1)+1$ costs at most $C\lfloor m/l\rfloor C_l$ at height $m$. Every point is within $C\lfloor m/l\rfloor C_l w_m/C_m$ of $j_m$ by convexity as in (AT6), using also $C_m\leq C\lfloor m/l\rfloor C_l$. This gives the ratio estimate when $w_l\geq2$, and when $w_l=1$ use $C_l\geq1/4$ and (EX3). Using $K$ copies of $j_m$ gives the last bound.

For every height $l$ we claim
$$
 A_l\leq C(D_l+h_{\lceil C w_l\rceil}).
\tag{EX5}
$$
In the proof of [the crossing estimate (IN12)](../sign/intrinsic.md), with an ordinary maximizing displacement median $y$, one has
$$
 \mathbb P\left\{ R_0^l(y)+\max_{0\leq i\leq C w_l} U_i^l\geq -C D_l\right\}\geq c.
$$
Our wider interval is allowed. The expected maximum of $U_i^l$ on this interval is at most $h_{\lceil C' w_l\rceil}$ by testing the maximizing start and displacement in the stationary formula (AT12). Given the slab, the independent top height at this displacement has mean zero. The maximum's negative part has expectation at most $D_l$. Markov's inequality and [(IN9)](../sign/intrinsic.md), which bounds the mean cost given a fixed positive probability of a high ordinary reward, prove (EX5). In particular if $l\leq m$ and $A_l=C_l$, then by (AT7), (EX3) and (EX5)
$$
 C_l\leq C(A_m+w_l C_m/w_m).
\tag{EX6}
$$

**Step 2. Long displacements, proved.** Write $K_m(i)$ for the first entrance column on row $m$ of the stationary recovering path from $(i,0)$. For every sufficiently small $0<\lambda<c$ let
$$
 U_\pm=\max_{j\geq0}\{R_0^m(j)\pm\lambda(j-\rho m)\}.
$$
We use
$$
 \mathbb E(U_+\vee U_-)^+\leq C(C_m+m\lambda^2),\qquad
 |j_m-\rho m|\leq C\sqrt{m C_m}.
\tag{EX7}
$$
Indeed each tilted maximum has mean at most $C m\lambda^2$ by [04, (P5)–(P6)](../../results/04-spread/proof.md) and completing the square as in [the proof of (TW6)](../sign/terminal.md). Since $U_++U_-\geq2U_0^m$ and both are increasing, Harris's inequality applied to one and the sign of the other centered bounds their centered first absolute moments by twice the first absolute moment of their sum, giving (EX7). The deterministic bound follows from (P6) at $j_m$.

Let $H_N=N^{5/3}$ and $B_N=N^{1/3}$. Suppose throughout the rest of the proof that $v(N)\leq C_0 B_N^2$ on a sequence tending to infinity. We first prove
$$
 C_{\lfloor H_N\rfloor}=O(B_N).
\tag{EX8}
$$
Suppose to the contrary, along a subsequence,
$$
 L=C_{\lfloor H_N\rfloor}/B_N\longrightarrow\infty .
$$
For the proof of (EX8) write $u\ll v$ when $u/v\leq C L^{-c}$ for some $c>0$, and say **with high probability** for failure probability $\ll 1$. In all the uses below $m/H_N,C_m/B_N,w_m/N$ lie between $L^{-C}$ and $L^C$ for some fixed $C$.

On a fixed row write $H(y)$ for the centered stationary heights anchored at $j_m$, so $H(y)=-B((j_m,m),(y,m))+\mu_1(y-j_m)$ in the top row of the slab. Suppose that with high probability
$$
 H(y)\leq C C_m\{n L^{\tau/2}/w_m+L^{-\xi}|y-j_m|/w_m\}
 \quad\text{for all }y
\tag{EX9}
$$
where $w_m\leq n\leq N L^C$ and $\tau,\xi>0$ are fixed. Then with high probability
$$
 |K_m(0)-j_m|\leq n L^\tau.
\tag{EX10}
$$
Indeed the score at $j_m$ is at least $-C_m L^{\tau/2}$ with high probability. For distances $p w_m<|y-j_m|\leq2p w_m$ starting at $p=n L^\tau/w_m$, apply (EX3) with $z=C'(n L^{\tau/2}/w_m+p L^{-\xi})$. This costs $O(L^{-\tau/2}+L^{-\xi})$ per annulus. Stop after passing distance
$$
 D=(n+m C_m/w_m)L^{2\tau}.
$$
There are $O(1+\log L)$ annuli by the normalized scale bounds. For all distances above $D$ use (EX7) with $\lambda=c_0 C_m/w_m$ for a sufficiently small fixed $c_0$. This is admissible by (EX3), and $|j_m-\rho m|=o(D)$ by (EX7). For a terminal at these distances to maximize, the larger tilted reward must be at least $c\lambda D$ by (EX9). The probability is $O(L^{-2\tau})$ by (EX7). This proves (EX10). The same proof applies if the bound (EX9) is only required at distances at least $n L^\tau$.

## Height selection with base $L$

**Step 3. Logarithmic exponents, proved under failure of (EX8).** Pass to a subsequence with $\log L/\log N\to p\geq0$, finite by (EX3). For each $s$ in the open interval $\mathcal D=(-5/(3p),\infty)$ if $p>0$, and in $\mathbb R$ if $p=0$, pass to limiting logarithms
$$
 m=H_N L^{s+o(1)},\qquad
 C_m=B_N L^{a(s)+o(1)},\qquad w_m=N L^{x(s)+o(1)},\qquad b(s)=x(s)-a(s).
$$
The convergence is uniform on compact subintervals, as in the rational mesh argument of (AT10). To check this for all integer heights, $C_m$ is nondecreasing and $C_m/C_l\leq 2\lceil m/l\rceil$ for $m\geq l$. The ratios $w_m/C_m$ have bounded decreases by (EX4). To control their increases, double $l$ until reaching or exceeding $m$ and apply (EX4) once more. Thus the logarithms at two exponents differ by at most a constant times their distance plus $O(1/\log L)$. All are bounded on compacts by (EX3)–(EX4) and the normalization at zero. We get nondecreasing Lipschitz $a,b,x$ and
$$
 a(0)=1,\qquad d(s)=s-a(s)\text{ nondecreasing},\qquad
 a(s)\geq s/5,\qquad b(s)\leq d(s)/2,\qquad x(s)+2a(s)\geq s .
\tag{EX11}
$$
Here the upper bound on $b$ and lower bound on $x+2a$ are just (EX3).

**Step 4. A wide interval of cheap displacements, proved.** We give a separate comparison usable even if the mean costs grow nearly linearly over a long range. Write $V=\sqrt{v(N)}$. For all $h$ with $w_h\geq N$ and every $m$,
$$
 C_m\leq C(C_h+V+mV^2/N^2).
\tag{EX12}
$$
There is no assumption on $C_{\lfloor H_N\rfloor}$ or $V$ in this comparison. We give the argument in Steps 4–6. The upper tail argument below uses disjoint occurrence as in [04, Step 2](../../results/04-spread/proof.md). Related estimates for path segments were studied independently in [the estimates at records](../sign/boxes.md).

On any row take stationary heights $H$ anchored at a deterministic column $z$, so $H(z)=0$. There exist nonnegative $P,Z$, measurable in the rows at or above this row, with
$$
 H(y)\leq P+Z |y-z|/N\quad(y\in\mathbb Z),\qquad
 \mathbb E P\leq 2 C_h+C V,\qquad \|Z\|_2\leq C V .
\tag{EX13}
$$
To prove this, use a slab of height $h$ immediately below that row. With the top fixed, take conditional expectations $q_i'=\mathbb E_s F_i$ in (AT12). Fix $N$ consecutive displacements $j$ of cost at most $2 C_h$. For each $y$ and each such $j$, $H(y)\leq q_{y-j}'+2 C_h$. Let $I$ be the $N$ starts $z-j$. Put
$$
 Z_i=\sup_{p\ne0}|q'_{i+pN}-q'_i|/|p|\quad(i\in I),\qquad
 Z=N^{-1}\sum_{i\in I}Z_i.
$$
By conditional Jensen and the stationary maximal bound in the proof of (AT21), $\|Z_i\|_2\leq C V$. Average the inequalities for $H(y)$ over $j$ and reduce the $N$ starting columns $y-j$ modulo $N$ to $I$. They use each $i\in I$ once with a shift by at most $1+|y-z|/N$ periods. This proves (EX13) with $P=2C_h+Z+N^{-1}\sum_{i\in I}q_i'$, nonnegative by taking $y=z$.

Suppose (EX12) fails with unbounded ratio. Reduce $m$ to a height attaining $C_m$ if needed, only decreasing the denominator. Along this sequence let
$$
 A=A_m=C_m,\qquad W=\sqrt{m A},\qquad C_h+V+m V^2/N^2=o(A).
\tag{EX14}
$$
Here $m,A$ tend to infinity since $C_h\geq1/4$, and $W=o(m)$ by (EX3). For $D\geq W$ let $A_D=A+C_h+(1+D/N)V$, so $A_D\leq C(D/W)A$. By (EX13),
$$
 \mathbb E M_{\lceil D\rceil}\leq C A_D,\qquad
 \mathbb E\left(\sup_{|i|\leq D}U_i^m\right)^+\leq C A_D .
\tag{EX15}
$$
For the second bound test the ordinary winning start and terminal in (AT12) against the independent centered upper profile. This bounds the expectation of the supremum by that of the stationary row maximum with the same interval. The negative part has expectation at most $D_m$.

**Step 5. A tail bound for ordinary passage under (EX14), proved.** We claim
$$
 \mathbb E\left[((U_0^m)^+)^2\right]\leq C A^2
\tag{EX16}
$$
where the left side means the second moment. Fix a large constant $C_1$ and take $W\leq D\leq C_1 m$. Put
$$
 \lambda=\sqrt{A_D/m},\qquad d=\sqrt{D\sqrt{m A_D}},\qquad z=\lambda d .
$$
Then $\lambda=o(1)$ uniformly, $d\geq W$, $d\leq C D$, and
$$
 z=(D/d) A_D\geq c A_D,\quad z\leq C A(D/W)^{5/4},
 \qquad \lambda D/z=D/d\geq c(D/W)^{1/4}.
\tag{EX17}
$$

For a directed nonempty path segment $\pi$ starting at $(x,j)$ and ending at $(y,k)$ in rows zero through $m-1$, give it tilted score
$$
 T_\sigma(\pi)=\sum_{v\in\pi}\omega_v-\mu_1(y-x)-\mu_2(k-j+1)
       +\sigma\lambda\{y-x-\rho(k-j+1)\},\qquad \sigma\in\{-1,0,1\}.
$$
Write $Z_\sigma$ for the maximum over segments all of whose vertices $(i,r)$ satisfy $|i-\rho r|\leq 2D$. We will show
$$
 \mathbb P\{Z_\sigma>u z\}\leq C e^{-cu}\qquad(u>0).
\tag{EX18}
$$

First attach connectors to a segment with tilted score greater than $u z$. Choose the earliest row where such a segment ends, with any deterministic tie rule depending only on rows up through that row. Append an ordinary maximizing path in the remaining rows, starting with a vertical step into those rows. By $D_l\leq A$ and (TW6) at each remaining height $l\leq m$, its additional tilted score is at least $-C(A+\lambda W)$ with conditional probability at least $3/4$. For zero remaining rows the addition is zero. Thus with probability at least $(3/4)\mathbb P(Z_\sigma>u z)$ some path from inside the tube to row $m-1$ has tilted score above $u z-C(A+\lambda W)$, with no tube restriction after its start. For this second event choose the latest possible starting row of such a path, breaking ties using only weights on and above that row. Prepend an ordinary optimizing path through the lower rows using reflection and the same estimates. Its reward is at least $-C(A+\lambda W)$ after tilting and its initial column lies within $2D+C W$ of zero, simultaneously with conditional probability at least $3/4$. The segments join by vertical steps and the tilted scores add exactly. The probability that some complete path from $|x|\leq C_2 D$ has tilted score above $(u-C_3)z$ is therefore at least $(9/16)\mathbb P(Z_\sigma>u z)$ for suitable fixed $C_2,C_3$.

We bound the probability for complete paths. Use a deterministic grid of starts $b$ of spacing $\lceil d\rceil$ spanning the starting interval with an extra grid point on each side. There are at most $C D/d$ points. Except with probability at most $1/16$, all ordinary maximizing terminals $J_b$ satisfy $|J_b-b-\rho m|\leq C_4 d$ by (TW6) at height $m$ and $D W/d^2\leq1$, for fixed large $C_4$. If $\sigma(y-x-\rho m)>(C_4+2)d$ take the nearest grid point in direction $\sigma$ from $x$. Then the path from $x$ to $y$ intersects the ordinary optimizer from $b$. Exchanging tails gives
$$
 R_x^m(y)\leq U_x^m-U_b^m+R_b^m(y).
$$
Consequently on the grid event every complete tilted score is bounded above by
$$
 \sup_{|x|\leq C_2D} U_x^m+(C_4+2)\lambda d+
 \sum_b\big\{(U_b^m)^-+(U_{b,+}\vee U_{b,-})^+\big\},
$$
where the two tilted maxima are as in (EX7) shifted to start at $b$. This also bounds scores without a large transverse displacement in the chosen direction. The positive part of the display has expectation at most $C(A_D+\lambda d+(D/d) A_D)\leq C z$ by (EX7), (EX15) and (EX17). Markov's inequality now gives $\mathbb P(Z_\sigma>C_5 z)\leq1/2$ for a fixed sufficiently large $C_5$.

Split a segment at the first prefix of tilted score larger than $C_5 z$, and repeat from the next vertex. Each overshoot is bounded by a constant, since adding a vertex changes the score by a bounded amount. Cutting an edge changes the sum of the two scores from the original score by at most another constant, including for horizontal cuts. As $z\geq c$, a segment of score above $u z$ therefore contains at least $\lfloor c' u\rfloor$ vertex-disjoint segments above $C_5 z$, for sufficiently small fixed $c'$. Apply the increasing-event disjoint occurrence inequality of [04, Step 2](../../results/04-spread/proof.md) repeatedly, truncating uniform binary expansions from below and passing to the limit as there. This proves (EX18).

It remains to sum over tube widths. The ordinary optimizer from zero has terminal $J_0$ with exponentially small tail beyond $C_6 m$ for fixed sufficiently large $C_6$ by [04, (P5)](../../results/04-spread/proof.md). Its reward is bounded in absolute value by $C(m+J_0)$, so this tail costs $o(1)$ in (EX16). Otherwise all transverse distances $|i-\rho r|$ on it are at most $C_1 m$ for $C_1$ large enough. Paths staying within $W$ have their positive rewards bounded by $Z_0^+$ at $D=W$, with second moment at most $C A^2$ by (EX18). Group the remaining paths by their largest transverse distance in $[D,2D]$, $D=2^j W$, $j\geq0$. If the total ordinary reward is nonnegative, take a vertex attaining this distance and split after that vertex. With the appropriate sign, the prefix has a tilt increment at least $\lambda(D-\rho)$, and the original total differs from the sum of the two untilted scores by at most a constant. Thus the tilted prefix or the ordinary suffix has score at least $\lambda D/4$ for large $m$, allowing a zero score for an empty suffix. This event has probability at most $C\exp(-c(D/W)^{1/4})$ by (EX17)–(EX18). The full positive reward is at most $Z_0^+$ on the same tube. Cauchy–Schwarz, using its fourth moment from (EX18), bounds the second moment contribution by $C A^2(D/W)^{5/2}\exp(-c'(D/W)^{1/4})$. The dyadic sum proves (EX16).

**Step 6. Contradiction to (EX14), proved.** Take the stationary quantities in (AT12) at height $m$ anchored at $\lfloor\rho m\rfloor$. Write $K=K_m(0)$ and
$$
 B_s=-\mathbb E_s R_0^m(K)\geq-\mathbb E U_0^m\geq0,\qquad
 B_0=\mathbb E B_s=\mathbb E H(K).
$$
For a sufficiently small tilt (EX7) gives $\lambda\mathbb E_s|K-\rho m|\leq C(A+m\lambda^2)+B_s$. Optimizing for $A+B_s\leq m$, and using the cap otherwise, gives
$$
 \mathbb E_s(|K-\rho m|\wedge C_7 m)\leq C(C_7)\sqrt{m(A+B_s)}.
\tag{EX19}
$$
For fixed large $C_7$ the event $K>C_7m$ has probability smaller than every inverse power of $m$ by [09, (L1)](../../results/09-labels/proof.md) applied to the recovering path at level $\lfloor C_7m\rfloor$. Indeed if first entrance has not yet occurred, the horizontal fraction at that level is at least $1-m/\lfloor C_7m\rfloor$, bounded away from $t$. By [05, (B6)](../../results/05-slab/proof.md) the fourth moment of $K$ is polynomially bounded. We may therefore insert this cap at cost $o(1)$ when multiplying by $Z/N$ from (EX13), using Cauchy–Schwarz and $V\leq C N$ by the unit second moment.

Apply (EX13) to $H(K)$ and take expectation using (EX19) and Cauchy–Schwarz. We get
$$
 B_0\leq 2 C_h+C V+C(V/N)\sqrt{m(A+B_0)}+o(1)=o(A)+o(\sqrt{A B_0}).
$$
Thus $B_0=o(A)$, $-\mathbb E U_0^m=o(A)$ and $\mathbb E |K-\rho m|\leq C W$. By (EX5), (EX13), $w_m\leq C W$ and (EX14), we have $D_m\geq c A$.

Let $J=J_0$ be the ordinary maximizing terminal column. Since $J$ and the centered upper profile are independent, $\mathbb E H(J)=0$, and by (EX13) and (TW6),
$$
 \mathbb E|H(J)|=2\mathbb E H(J)^+\leq C(C_h+V+V W/N)=o(A).
$$
Also $F_0-U_0^m-H(J)\geq0$ has mean $-\mathbb E U_0^m=o(A)$. Hence $F_0-U_0^m=o(A)$ in probability. Take an integer multiple $l$ of $N$ with $l/W\to\infty$ and $(l/N)V=o(A)$, possible by (EX14). By the first moment of the stationary exit, paths from $0,l$ have different terminals with probability tending to one. Apply the singleton comparison (AT16) with $\sqrt{v(l)}\leq(l/N)V$ to get $F_0-q_0=o(A)$ in probability, with $q_0$ the median given the upper rows. Thus $U_0^m-q_0=o(A)$ in probability. These two variables are independent. Since $\mathbb P(U_0^m\leq-c A)\geq c$ by (AT5) and $D_m\geq c A$, this forces $q_0\leq-c A/2$ and then $U_0^m\leq-c A/4$ with probabilities tending to one. By (EX16) the positive part of $U_0^m$ has expectation $o(A)$. This contradicts $-\mathbb E U_0^m=o(A)$ and proves (EX12).

## Choosing a height where the cost changes

**Step 7. A record when there is growth, proved.** Return to (EX11) under failure of (EX8). The function $d$ must reach $-1/2$ on the positive axis. Otherwise $a(s)>s+1/2$ and $x(s)=a(s)+b(s)\geq a(s)+b(0)$ for all $s>0$. Fix $s'>0$ with $x(s')>0$, then $s>s'$ with $a(s)>a(s')$. Apply (EX12) at $m=\lfloor H_N L^s\rfloor$ with $h=\lfloor H_N L^{s'}\rfloor$. We have $w_h\geq N$ and
$$
 a(s)\leq\max(a(s'),0,s)<a(s),
$$
a contradiction. Write $s_R$ for the first point where $d=-1/2$.

Suppose in this section that there is $s_L<0$ in $\mathcal D$ with $0<a(s_L)<1$. When $p>0$ such a point exists since $a(s)\leq s/2+1/(2p)$ by (EX3), negative near the left endpoint. When $p=0$ we are only leaving out the case $a(s)=1$ for every $s\leq0$.

We need an integer height $m=H_N L^{s+o(1)}$ with $s_L<s<s_R$, writing $a,b,x$ for the exponents at $s$. Put $A=C_m,w=w_m$. The required estimates for some $c>0$ and $0<\alpha_-<\alpha_+<1$ are
$$
 \begin{aligned}
 &\mathbb P(U_0^m\leq-c A)\geq c,\qquad
 C_{km}\leq C k^{\alpha_+}A,\qquad |j_{km}-k j_m|\leq C k^C w,\\
 & C_{\lfloor m/k\rfloor}\leq C k^{-\alpha_-}A,
 \qquad c k^{-C}w\leq w_{\lfloor m/k\rfloor}\leq C k^{-\alpha_-} w
 \qquad(1\leq k\leq L^c,\ k\text{ integer}).
 \end{aligned}
\tag{EX20}
$$
In particular $a>0$, $b\leq-1/4$, and we require one of these two alternatives.
1. $x+2a>0$.
2. There exist $s<s'<s''$ with $b<b(s')<b(s'')$ and $x(s'')<0$.

For the construction take $s_C\in(s_L,s_R)$ with $a(s_C)>a(s_L)$. Subtract from $\log_L(C_n/B_N)$ a continuous piecewise linear function of $\log_L(n/H_N)$ with slopes $\alpha_-,\alpha_+$ to the left and right of $s_C$, respectively. Choose these slopes so that
$$
 a(s_C)-a(s_L)>\alpha_-(s_C-s_L),\qquad
 a(s_R)-a(s_C)<\alpha_+(s_R-s_C).
$$
This uses $d(s_C)<d(s_R)$. Maximize over integer heights with exponents in $[s_L,s_R]$. By uniform convergence pass to a subsequence with the maximizing exponents tending to an interior $s$ with $a(s)>a(s_L)$. Each maximizer $n$ has $A_n=C_n$, since otherwise the preceding integer has strictly larger objective. For every integer $l$ in the same range,
$$
 C_l\leq C_n (l/n)^{\alpha_-}\quad(l\leq n),\qquad
 C_l\leq C_n(l/n)^{\alpha_+}\quad(l\geq n).
$$
Choose a fixed large integer $K$ and put $m=\lfloor n/K\rfloor$. Then $C_m\leq K^{-\alpha_-} C_n$ and $w_n\leq C(K)w_m$ by (EX4). Apply the proof of [(AT8)](two-thirds.md) with the envelope widths. Specifically, in the proof of [(IN12)](../sign/intrinsic.md) at height $n$, partition the interval of starts into $C(K)$ intervals of length at most $w_m$, and prepend to each possible maximizing start a slab of height $m$ with deterministic displacement from the cheap interval. The expected negative part of its reward is at most $3 C_m$. This gives $C_n\leq C(D_n+C_m)+C(K)D_{n+m}$ with the first constant independent of $K$. Choose $K$ so $C K^{-\alpha_-}<1/2$. As $0\leq n-K m<K$, concatenation gives $D_n+D_{n+m}\leq C(K)(D_m+1)$. Since $C_n\to\infty$, this proves $D_m\geq c C_n$. It gives the probability in (EX20) by (AT5). Its remaining assertions follow from (EX4) and the bounds on $C_l$, taking $c$ sufficiently small that the needed exponents stay in the chosen interval and $m/L^c$ tends to infinity.

If $x+2a\leq0$, then $x<0$. Let $s_1$ be the earlier of $s_R$ and the first later point with $x(s_1)=0$, taking $s_R$ if necessary. At $s_1$ one has $x(s_1)+2a(s_1)>0$ by positivity of $a$ or by (EX11) and $s_R>0$. If $b(s_1)>b$, continuity supplies the second alternative. Otherwise $b$ is constant on $[s,s_1]$, so $x+2a=b+3a$ gains by growth of $a$. Choose a new left endpoint between $s$ and $s_1$ where $x+2a>0$ and $a<a(s_1)$. Repeat the maximization with this left endpoint and the same $s_R$. Its exponent gives the first alternative.

**Step 8. Ranks and conditional medians without a loss depending on $N$, proved.** Here are the details needed to use the proof of (AT2) with $L$ in place of the base $N$. The ratio $\log N/\log L$ need not be bounded.

First, if $w_l\geq4r$ and $R\geq 8r$, let $G_R$ be the gap to rank $2r$ among $R$ consecutive stationary heights. Then
$$
 \mathbb E G_R\leq C C_l+C(r/R)h_R .
\tag{EX21}
$$
Use (AT12) at height $l$ and take $4r$ consecutive displacements of mean cost at most $2 C_l$. The interval of terminal columns reachable by each of these displacements from the $R$ starts has length $R-4r+1$. Choose the highest upper value on this interval. Conditional on the upper rows the $4r$ rewards realizing these displacements to that terminal have negative parts of expectation at most $3 C_l$ each. At least $2r$ of the negative parts are at most twice their average. Thus the expectation of the $2r$th bottom value is at least $h_{R-4r+1}-6 C_l$. The expected maximum on the bottom is $h_R$. Concavity of $h_R$ from the proof of (AT14) gives (EX21).

We use twice the following consequence of the stationary maximal inequality. For any integer $R\geq1$, a centered stationary profile anchored at zero satisfies, for $u\geq1$,
$$
 \mathbb P\left\{\exists i:\ H(i)>u\,\mathbb E M_R(1+|i|/R)\right\}\leq C/u.
\tag{EX22}
$$
For $i\geq0$ dominate $H(i)$ by the sum of the nonnegative maxima on successive intervals $[jR,(j+1)R]$, relative to their respective left ends, up to the interval containing $i$. Apply the stationary maximal inequality [02, proof of (V7)](../../results/02-variance/proof.md) to their initial averages. For $i\leq0$ use the analogous intervals in reverse. Each term has mean at most $\mathbb E M_R$.

Take the height of Step 7 and $k_0=\lfloor L^\eta\rfloor$, $l=\lfloor m/k_0\rfloor$, $r=\lfloor w_l/4\rfloor$ with $\eta>0$ sufficiently small. By (EX20) we have
$$
 r\geq c w L^{-C\eta},\qquad r\ll w,\qquad
 \sup_{R\geq w}\mathbb E G_R\ll A.
\tag{EX23}
$$
The last inequality uses (EX21) and (EX3). For the first alternative in Step 7 put $n=N\lceil w/N\rceil$. The inequality $\sqrt{n v(n)/r}\ll A$ holds, since its ratio to $B_N$ has upper exponent at most $x+C\eta$ if $x\geq0$, and $-x/2+C\eta$ if $x<0$. Use $b=x-a<0$ or $x+2a>0$, respectively. For the maxima $M_p'$ on successive length-$n$ intervals as in (AT21), we obtain for some $\xi>0$ with high probability
$$
 M_p'\leq M_0'+ A L^{-\xi}(1+|p|) \qquad(p\in\mathbb Z).
\tag{EX24}
$$
Indeed the same proof bounds each difference by the rank gap $G_{n,p}$ plus $|p|Z'$, with $\|Z'\|_2\leq C\sqrt{n v(n)/r}$. For all gaps simultaneously use stationarity and
$$
 \sum_{p=1}^{\infty}\mathbb P(G_{n,p}>p u)\leq\mathbb E G_n/u
$$
for both signs of $p$ with $u=A L^{-\xi}$. This proves (EX24).

Anchor the period zero at $j_m$. With high probability $M_0'\leq C(n/w) A L^{\tau/2}$ by (EX3). Thus (EX24) implies (EX9) and then (EX10), for arbitrarily small fixed $\tau>0$. Use (AT15)–(AT16) on $n$ starts with a translation $n\lceil L^{2\tau}\rceil$, which has $\sqrt{n v(n\lceil L^{2\tau}\rceil)/r}\ll A$ for sufficiently small $\tau$. The intersection probability is $\ll1$ by (EX10) at the two endpoints. Take $q$ to be the $r$th highest conditional median, and choose $X$ uniformly among the first $r$ medians. As in the proof of (AT20)–(AT22), (EX23) ensures $2r$ scores are within $u\ll A$ of the maximum with high probability. At most $r-1$ of these have median strictly above $q$. So (AT15)–(AT16) bound the maximum by $q+2u$ and $q$ by $F_X+u$ with high probability. All terminal columns lie within $2n L^\tau$ of $j_m$ with high probability by monotonicity. Taking $\tau<\xi/2$ gives (AT17) by (EX24), increasing $u\ll A$ as needed. On a final row after $k=\lfloor L^\delta\rfloor$ such slabs, (EX20) places the shifted interval in at most two periods at distance $O(k^C)$ periods from the one based at $j_{km}$. Equation (EX24) gives (AT19) for sufficiently small fixed $\delta>0$. The contradiction in [Step 7 of (AT2)](two-thirds.md) applies with (EX20) and $L$ in place of the probability base, since the $k$ failure probabilities sum to $o(1)$ and $C_{km}=o(k A)$.

**Step 9. A smaller interval, proved.** In the second alternative take $h'=\lfloor H_N L^{s'}\rfloor$, $h''=\lfloor H_N L^{s''}\rfloor$ and write $A'=C_{h'}$, $w'=w_{h'}$ and similarly at $h''$. We have
$$
 w\ll w'\ll w''\ll N,\qquad A''/w''\ll A'/w'\ll A/w,\qquad V\ll A.
\tag{EX25}
$$
We first give estimates that require only (EX25), the normalized scale bounds, and $A$ comparable in exponent to $C_m$, meaning $C_m/A=L^{o(1)}$. They will also be used when $a$ is constant. Take stationary heights $F_i$ in (AT12) at height $h'$ and conditional medians $q_i$. For all deterministic $|i|\leq w'/8$ and $w\leq R\leq w'/8$ put $T_i=A\max(1,|i|/w)$. For some $\xi>0$ the following hold with high probability, separately for each $i,R$, uniformly in them:
$$
 \begin{aligned}
 &|K_{h'}(0)-j_{h'}|\leq N/8,\qquad |F_i-q_i|\leq A L^{-\xi},\\
 &|F_i-F_0|\leq T_i L^{-\xi},\qquad
 \max_{|j|\leq R}q_j-q_0\leq A(R/w)L^{-\xi}.
 \end{aligned}
\tag{EX26}
$$
Indeed (EX22) at radius $w''$ and (EX3) give $H(y)\leq C L^{\xi_0} A''(1+|y-j_{h'}|/w'')$ with high probability on the upper row anchored at $j_{h'}$. At distances at least $N/8$ this is bounded by $A' L^{-\xi_0}|y-j_{h'}|/w'$ for sufficiently small $\xi_0>0$. Apply (EX9)–(EX10) using $n=N L^{-\tau}/8\geq w'$ for a small $\tau$, with the evident rounding of the radius. This proves the first assertion. It gives the second via (AT16) with translation $N$.

For the remaining assertions use (AT25) with $A',w'$ as here. Its proof needs only the interval of $w'$ displacements with costs at most $2A'$. It supplies slab variables $V_j$ with
$$
 \mathbb E\max_{|j|\leq R}|F_j-F_0-V_j|\leq C R A'/w'.
$$
At $R=\max(w,|i|)$ both $V_i$ and $q_i-q_0$ approximate $F_i-F_0$ to within $T_i L^{-\xi_1}$ with high probability for some $\xi_1>0$. Since these two variables are independent, fixing one by averaging gives a deterministic $c_i$ with $|F_i-F_0-c_i|\leq C T_i L^{-\xi_1}$ with high probability. Put $c_0=0$. By stationarity, $|c_{2i}-2c_i|\leq C T_i L^{-\xi_1}$ whenever both indices are in range. For $w'/20\leq |i|\leq w'/8$ we have $|c_i|\leq C(A'+T_i L^{-\xi_1})$ by (EX3) and centering. Double any smaller nonzero $i$ until this range, dividing by the accumulated powers of two. In summing $2^{-j} T_{2^j i}$ the terms up through $2^j|i|\leq w$ cost at most $2A$. The remaining terms each cost at most $T_i$, and their number is $O(1+\log(w'/w))=O(1+\log L)$. Hence
$$
 |c_i|\leq C |i| A'/w'+C(1+\log L)T_i L^{-\xi_1}\ll T_i.
$$
This proves the third assertion. With one choice of the slab variables for all $|j|\leq R$, the bound $|V_j|\leq A(R/w)L^{-\xi_2}$ has high probability per deterministic $j$ for some $\xi_2>0$. The same holds at the maximizer of $q_j$ on that interval, independent of the slab. Use the uniform approximation above and the conditional probability at least $1/2$ for $F_j\geq q_j$ there, together with the second assertion at zero, as in the proof of (AT26). This gives the last part of (EX26).

Now use (EX23) and (AT15) on $[-R,R]$ with $q=\max_{|j|\leq R}q_j$, $u=A(R/w)L^{-\xi_3}$ and translation $N$. For $\eta,\xi_3$ sufficiently small,
$$
 R v(N)/(r u^2)\leq C L^{C\eta+2\xi_3}(w/R) v(N)/A^2\ll1 .
$$
As in the proof of (AT27), (EX26) and the rank gap put $M_R\leq C u$ with high probability per $R$. Sum these errors on dyadic radii from $w$ to $w'/8$, including the last radius, at cost $O(1+\log L)$. For all larger radii use (EX22) at width $w'$ and (EX25). For some $\xi_4>0$ this gives with high probability
$$
 -S_i\leq A L^{-\xi_4}\max(1,|i|/w)\qquad (i\in\mathbb Z).
\tag{EX27}
$$
At height $m$, (EX9)–(EX10) with $n=w$ give localization within $w L^\tau$ for small $\tau>0$. Use (AT16) with translation $N$ at the single start zero and (EX27) at its terminal, taking $\tau<\xi_4/2$. This gives (AT17) with $n=1$, $X=0$ and $q$ the conditional median at zero. For (AT19) use (EX27) on the final row and $|j_{km}-k j_m|\leq C k^C w$ for $k=\lfloor L^\delta\rfloor$ with sufficiently small $\delta$. As in Step 8 this contradicts [Step 7 of (AT2)](two-thirds.md). It follows that $p=0$ and $a(s)=1$ for every $s\leq0$ if (EX8) fails.

## Nearly constant mean costs

**Step 10. The location of the relevant widths, proved.** We have $p=0$ and $a(s)=1$ for all $s\leq0$. First, $x(0)\geq0$. Otherwise take $s>0$ with $x(s)<0$, $m=\lfloor H_N L^s\rfloor$, $w=w_m\ll N$, $A=C_m$ and $r=\lfloor w/8\rfloor$. By (EX21) at height $m$,
$$
 \mathbb E G_N\leq C A\ll N A/w,\qquad
 \sqrt{N v(N)/r}\ll N A/w .
$$
The second inequality follows from $V\leq C B_N$ and $a(s)\geq1$. The argument of (EX24) at period $N$ therefore gives, with high probability,
$$
 M_p'\leq M_0'+(N A/w)L^{-\xi}(1+|p|)\qquad(p\in\mathbb Z)
$$
for some $\xi>0$. At the top row anchored at $j_m$, (EX3) again gives $M_0'\leq C(N/w)A L^{\tau/2}$ with high probability. Thus (EX9)–(EX10) localize $K_m(0)$ within $N L^\tau$ of $j_m$ for any fixed $\tau>0$. Take $l=4N\lceil L^\tau\rceil$. Then (TW3) gives
$$
 c B_N^2 L^{s-\tau}\leq c' m/l\leq v(l)\leq C B_N^2 L^{2\tau}.
$$
Taking $3\tau<s$ proves $x(0)\geq0$.

Let $s_0$ be the first zero of $x$. By (EX11) we have $x(s)\leq(s+1)/2$ for $s\leq0$, so $-1\leq s_0\leq0$. By continuity choose
$$
 -3/2<s_-<s<s'<s''<s_0,\qquad
 x(s_-)<x=x(s)<x'=x(s')<x''=x(s'')<0.
$$
In particular $x-s<2$. Put
$$
 T=\lfloor H_N L^s\rfloor,\qquad A=B_N L,\qquad w=N L^x,\qquad W=\lceil w L^\tau\rceil
$$
for a sufficiently small fixed $\tau>0$. Use $h',h''$ as in Step 9. For $m\in[T,2T+1]$ we have, uniformly,
$$
 C_m=A L^{o(1)},\qquad A_m=A L^{o(1)},\qquad w_m=w L^{o(1)} .
\tag{EX28}
$$
Only the lower bound on $A_m$ needs proof. Let $m_-=\lfloor H_N L^{s_-}\rfloor$ and take $l\leq m_-$ attaining $C_{m_-}$. By (EX4),
$$
 (w_l/C_l)(C_m/w_m)\leq C(w_{m_-}/C_{m_-})(C_m/w_m)\ll1 .
$$
Therefore $A_m\geq c C_l$ by (EX6), as needed.

Take $\tau$ so small that $W\ll w'$, $x+\tau-s<2$, and (EX26) implies the following bounds at $h'$ for some $\xi>0$ with $x+\tau-s+2\xi<2$. With $u=A L^{-\xi}$, they hold with high probability per deterministic $i$ for $|i|\leq4 W$, and the indicated maximum.
$$
 |F_i-F_0|\leq u,\qquad |F_i-q_i|\leq u,\qquad
 \max_{|j|\leq4W}q_j\leq q_0+u .
\tag{EX29}
$$
Indeed (EX25) holds with our $w,A$ since $a(s)=a(s')=a(s'')=1$. The constants in (EX26) at this $w,A$ are independent of $\tau$, so we may reduce $\tau$ before fixing $\xi$. The same statements hold after any deterministic horizontal and vertical translation.

In each slab of height $m\in[T,2T+1]$, with high probability
$$
 |K_m(0)-j_m|\leq W,\qquad |J_m-j_m|\leq W ,
\tag{EX30}
$$
where $J_m$ is the ordinary maximizing displacement from zero. The second bound follows from (EX3) and Markov's inequality at $U_0^m$ with threshold $C_m L^{\tau/4}$. For the first bound, (EX22) at radius $w'$ and (EX3) give with high probability
$$
 H(y)\leq C A' L^{\tau/8}(1+|y-j_m|/w').
$$
By (EX28) this satisfies (EX9) with $n=w_m$, exponent $\tau/2$ in place of $\tau$ and some positive slope exponent, reducing $\tau$ if necessary. Apply (EX10).

**Step 11. Rare events at a chosen entrance, proved.** Let $\mathbb P$ be the product law of the field, $\theta_z$ its translation by $z$, and $Q_T$ the average of the laws of $\theta_{(K_m(0),m)}\omega$ over $T\leq m\leq2T$. For any mark $0\leq g\leq1$ using only the rows strictly below zero or only the rows at or above zero, uniformly over marks satisfying the stated expectation bound,
$$
 \mathbb E_{\mathbb P} g\leq C V^2/u^2
 \quad\Longrightarrow\quad \mathbb E_{Q_T} g\ll1.
\tag{EX31}
$$
The marks may depend on $N$. First suppose that $g$ uses rows strictly below zero or strictly above zero. Take
$$
 \mathcal W=\{(i,m):T\leq m\leq2T,\ |i-j_m|\leq W\},\qquad
 X=\sum_{z\in\mathcal W} (2\omega_z-1)g(\theta_z\omega).
$$
The summands are centered and orthogonal as in (CR6), including on a common row. Thus
$$
 \frac{|\mathbb E[S_N X]|}{T}
 \leq C\sqrt{W v(N)/T}\,V/u
 \leq C L^{(x+\tau-s)/2-1+\xi}\ll1.
\tag{EX32}
$$
By the derivative identity [02, (V10)](../../results/02-variance/proof.md) the numerator before absolute values is the expected difference of the sums of $\phi(\omega_z)g(\theta_z\omega)$ on the recovering paths from zero and $Ne_1$ inside the window, with $\phi(a)=a(1-a)$.

The expected number of visits of the second path to the window is $\ll T$. To check the horizontal runs, first observe that $j_m$ is nondecreasing. Compare the paths from $(0,0)$ to $(j,m)$ and from $(0,1)$ to $(j+1,m)$. They must intersect, so exchanging tails and taking expectations gives
$$
 a_{m+1}(j+1)-a_{m+1}(j)\leq a_m(j+1)-a_m(j).
$$
This proves monotonicity of the least minimizers by convexity. Also $j_{2T+1}\leq C T$ by (EX7). Put $b_m=j_m+W$, $x_m=K_m(N)$ and $z_m=(b_m-x_m)^+$. As in (CR7) the number of visits on row $m$ is at most
$$
 \mathbf1_{\{x_m\leq b_m\}}+z_m-z_{m+1}+
 (b_{m+1}-b_m)\mathbf1_{\{x_{m+1}\leq b_{m+1}\}}.
$$
Each indicator has expectation $\ll1$ by (EX30) and $W\ll N$. Also $\mathbb E z_T\ll T$ since $x_T\geq0$ and $W=o(T)$. Summing proves the visit bound.

Keeping just the entrance visits of the first path and using (EX30) proves $\mathbb E_{Q_T}[\phi(\omega_0)g]\ll1$. For sufficiently small fixed $\delta>0$, the expected fraction of entrances with $\phi<L^{-\delta}$ is $\ll1$ by [Step 4 of the clipping estimate](../sign/clipping.md). Here (EX30) at $2T+1$ puts the whole relevant path in $[0,C T]\times[0,2T+1]$ with high probability. As there, to count $l$ distinct bad vertices ordered in both coordinates one bounds their possible coordinate lists by $(C T/l)^{2l}$ and each probability by $(4L^{-\delta})^l$. Summing gives an expected fraction $O(L^{-\delta/2})$ inside the rectangle. Dividing by $L^{-\delta}$ on the other entrances proves (EX31) for the first two types of marks.

For a mark using rows at or above zero, view each entrance from the preceding one. Since $\mathbb E K_{2T}(0)\leq C T$ by (L1) and (B6) as in Step 6, the expected fraction of jumps longer than $M$ is at most $C/M$ by telescoping. Therefore
$$
 \mathbb E_{Q_T}g\leq C/M+1/(T+1)+\sum_{j=0}^M\mathbb E_{Q_T}(g\circ\theta_{(j,1)}).
$$
Every translated mark uses only rows strictly above zero and has the same product expectation. Taking $M=\lfloor L^{\delta'}\rfloor$ with sufficiently small fixed $\delta'>0$ proves (EX31).

**Step 12. A selected start, proved.** For probabilistic statements in Steps 12–14 let $m$ be uniform in $[T,2T]\cap\mathbb Z$, independent of the field. A failure probability $\ll1$ for this choice also gives failure probability $\ll1$ per $m$ outside a deterministic fraction $\ll1$ of indices, by Markov's inequality, with a possibly smaller exponent.

In the slab starting on row $m$ of height $h'$, let $F_i,q_i$ be as in (EX29) and put $Y=K_m(0)$. Then
$$
 F_Y-F_{j_m}\leq 3u\qquad\text{with high probability}.
\tag{EX33}
$$
For each start $i$ put
$$
 \mathcal D_i=\{|F_i-F_{i+N}|>u/2\},\qquad d_i=\mathbb P_s(\mathcal D_i),
$$
where the conditional probability fixes all rows at or above $m+h'$ and averages over the slab of height $h'$. The indicator of $\mathcal D_i$ and $d_i$ are translations of two marks using only rows at or above their origin. Indeed the anchor cancels from the difference by (AT12). Their product expectations are at most $4V^2/u^2$ by stationarity. Therefore
$$
 \mathbb P(\mathcal D_Y)+\mathbb E d_Y\ll1
\tag{EX34}
$$
by (EX31). On $|Y-j_m|\leq W$, the paths from $Y$ and $Y+N$ through the slab are disjoint outside an event of probability $\ll1$. This holds simultaneously for every such $Y$ using (EX26) at $j_m+W$ and $j_m-W+N$ and monotonicity.

Fix $m$ and the rows at or above $m+h'$. Reveal the maximizing path from zero to first entrance on row $m+h'$ using the upper profile. Its entrance on row $m$ gives $Y$, and its remaining part realizes $F_Y$. If $F_Y>q_Y+u$, outside discrepancy and intersection the partner at $Y+N$ has an avoiding path with score above $q_Y+u/2$. For a fixed candidate maximizing path with its vertex weights fixed, the event of its winning is decreasing in the remaining weights. The threshold on $F_Y$ uses only the fixed weights and the boundary. The avoiding-partner event is increasing in the remaining weights, with probability at most the unrestricted probability $\mathbb P_s(F_{Y+N}>q_Y+u/2)\leq 1/2+d_Y$ for the given entrance. As in (AT15) apply Harris's inequality, integrate, and sum over candidate paths. The partner uses none of the prefix below row $m$. With $p_1=\mathbb P(F_Y>q_Y+u)$ after averaging, this gives
$$
 p_1\leq p_1/2+\mathbb E d_Y+\mathbb P(\mathcal D_Y)+O(L^{-c}).
$$
Thus $p_1\ll1$. Use (EX29) about $j_m$ and (EX30) to obtain (EX33).

Return to the slab from row zero to first entrance on row $m$. Write $\widehat F_i$ for its stationary heights in (AT12) with the upper profile $H$ anchored at $j_m$. Thus $H(y)=F_y-F_{j_m}$ in the preceding notation. Equation (EX33) gives $\widehat F_0\leq U_0^m+3u$ with high probability. The ordinary maximizing terminal $J_m$ is independent of the upper rows. By (EX29)–(EX30), $H(J_m)\geq-u$ with high probability. Testing this column gives $\widehat F_0\geq U_0^m-u$ with high probability. By (AT16) at zero with translation $N$ and (EX30), $\widehat F_0$ lies within $u$ of its median given the upper rows, with high probability. The ordinary maximum is independent of this median for fixed $m$. After removing a fraction $\ll1$ of the indices and fixing a value of the median by averaging for each remaining $m$, we obtain deterministic $c_m$ with
$$
 |U_0^m-c_m|\leq4u,\qquad |\widehat F_0-c_m|\leq7u
 \qquad\text{with high probability per remaining }m .
\tag{EX35}
$$

**Step 13. The additive constant, proved.** Fix any remaining $m$ and take $k=\lfloor L^\delta\rfloor$, with $0<\delta<-s$ sufficiently small. By (EX4), $|j_{km}-k j_m|\leq C k^C w_m\leq W$, and by $s<0$ and $a(s)=1$ on the negative axis, $C_{km}=A L^{o(1)}$. Apply (EX35) over $k$ successive slabs shifted by $j_m$ per slab and sum. By additivity, the centered value from zero to $(k j_m,km)$ is at most $k(c_m+7u)$ with high probability, choosing $\delta$ smaller than the failure exponent. The same value is at least the reward $R_0^{km}(j_{km})$ plus the centered height at $j_{km}$ anchored at $k j_m$ on row $km$. The first term has first absolute moment at most $3C_{km}$, and the second is at least $-u$ with high probability by (EX29). Thus
$$
 c_m\geq -7u-C(C_{km}+u)/k .
$$
On the other hand (AT5) gives $\mathbb P(U_0^m\leq-cD_m)\geq c$, so $c_m\leq4u-cD_m$. It follows that $|c_m|+D_m\ll A$. By (EX33), (EX35) and the stationary maximization formula, there exists a deterministic $u_1\geq u$, $u_1\ll A$, such that
$$
 D_m\leq u_1,\qquad |\widehat F_0|\leq u_1,\qquad R_0^m(K_m(0))\geq-u_1
\tag{EX36}
$$
with high probability, after the same type of exclusion of a fraction $\ll1$ of the indices. All subsequent uses can increase $u_1$ by a fixed factor.

**Step 14. A start chosen by the reverse path, proved.** For each $m$ fix an integer median $y$ of $K_m(0)$. Then $|y-j_m|\leq W$ by (EX30). In the reflected field
$$
 \omega^*_{(i,j)}=\omega_{(y-i,m-1-j)}
$$
use the stationary path from zero and put $x=y-K_m^*(0)$, where the star refers to this field. The path until its first entrance on reflected row $m$ is, on reversing and omitting that entrance, an optimizing path from $(x,0)$ to $(y,m-1)$ counting both endpoints. The choice uses only original rows below $m$. By (EX30), (EX36) and reflection,
$$
 |x|\leq2W,\qquad R_x^m(y)\geq-u_1
\tag{EX37}
$$
with high probability.

For this random $x$ we claim
$$
 \widehat F_x-\widehat F_0\leq 3u
 \qquad\text{with high probability}.
\tag{EX38}
$$
Evaluate the same difference using the stationary heights $F_i$ through height $h'$ from row zero, which is possible by additivity. Define $\mathcal D_i,d_i$ as in Step 12 for this slab. The indicator of $\mathcal D_x$ and $d_x$ are now marks on the *past* half of the reflected environment seen at the chosen entrance. Indeed the entrance corresponds to $(x,-1)$ in original coordinates, and the two marks use only original rows at or above zero. Explicitly the field at $(x+i,j)$ for $j\geq0$ is read at $(-i,-1-j)$ in the translated reflected field. The marks have no further dependence on $m$ or $y$ and product expectations at most $4V^2/u^2$. For each fixed $m$ the reflected field has the product law because $y$ is deterministic. Thus (EX31) yields
$$
 \mathbb P(\mathcal D_x)+\mathbb E d_x\ll1.
\tag{EX39}
$$

Outside probability $\ll1$, the forward optimizers at $x,x+N$ through height $h'$ are disjoint, by (EX26) at $2W,-2W+N$ and (EX37). Outside probability $\ll1$ the partner at $x+N$ also avoids the reversed path. Indeed an intersection permits exchanging the tails to obtain
$$
 R_{x+N}^m(y)+F_x\geq R_x^m(y)+F_{x+N},
$$
since $h'>m$. Thus outside $\mathcal D_x$ and the failures of (EX37) we would have $R_{x+N}^m(y)\geq-u_1-u/2$. Its reflected displacement $y-x-N$ differs from $j_m$ by at least $N-3W$ and is either infeasible or excluded with high probability by (EX3), using $w_m\ll N$ and $u_1\ll C_m$.

Now fix the lower rows below zero and the upper rows at or above $h'$. Reveal both the reflected winning path in the slab of height $m$ and the forward winning path from $x$ in the slab of height $h'$. For every fixed pair of candidates and fixed weights on their union, the event that both win is decreasing in the remaining weights. This is because the first winning event specifies the starting point $x$ of the second comparison and both boundary profiles are fixed. The event $F_x>q_x+u$ is decided by exposed weights on the candidate forward path when it wins. Outside the exceptional events the partner has an avoiding path above $q_x+u/2$ whenever this event holds. Harris's inequality gives the same bound $1/2+d_x$ as before, using avoidance of the *union*. The unrestricted partner probability conditional on the fixed outside rows is just the probability with the upper rows fixed, since the forward slab starts on row zero. Integrating and summing over pairs as in Step 12, and using (EX39), gives $\mathbb P(F_x>q_x+u)\ll1$. Now (EX29) at zero and for the maximum of the medians proves (EX38).

**Step 15. An affordable deterministic displacement, proved.** Fix an $m$ for which (EX36)–(EX38) hold with high probability, possible by the averaging in Step 12. In the slab of height $m$ with upper profile anchored at $j_m$ let $E$ be the event of some path from zero ending at a column $k\geq y$ with score including the upper height at least $-u_1$. By the definition of $y$ and (EX36), $\mathbb P(E)\geq1/2-o(1)$. We show that with probability bounded below a path witnessing $E$ intersects the reversed optimizer from $x$ to $y$.

If $x\geq0$, all witnesses intersect it by the ordering of the endpoints. If $x<0$, fix the rows below zero and those at or above $m$. For each candidate reversed optimizer with $x<0$, condition on its weights. Its winning event is decreasing in the remaining weights and the existence of an avoiding witness for $E$ is increasing there. Its probability is bounded by the unrestricted probability of $E$ given the upper rows. After Harris's inequality, integration and summation, the probability of $x<0$ with an avoiding witness is at most $\mathbb P(x<0)\mathbb P(E)$, since the conditional probability of $x<0$ uses only the lower outside rows and these are independent of the upper ones. But $\mathbb P(x<0)=\mathbb P(K_m(0)>y)\leq1/2$. This proves the claim.

On an intersection exchange tails, obtaining
$$
 R_0^m(y)+\widehat F_x\geq -u_1+R_x^m(y).
$$
By (EX36)–(EX38), $R_0^m(y)\geq-6u_1$ with probability bounded below. Applying (IN9) and $D_m\leq u_1$ gives $A_m\leq C u_1\ll A$, contradicting (EX28). This finishes the proof of (EX8).

## A critical sequence

**Step 16. Uniform bounds along the sequence, proved under the variance assumption.** Return to $v(N)\leq C_0 B_N^2$ and write $T=\lfloor H_N\rfloor$, $B_*=B_N$. We have $C_T\leq C B_*$ by (EX8), and $cN\leq w_T\leq C N$ by (EX3). The estimate (EX13) continues to hold with
$$
 H(y)\leq P+Z |y-z|/N,\qquad \mathbb E P+\|Z\|_2\leq C B_*.
\tag{EX40}
$$
Indeed take $r=\min(N,w_T)$ consecutive cheap displacements and let $I$ in the proof of (EX13) be any interval of $N$ starts containing their translates $z-j$. Reduce the $r$ starts $y-j$ modulo $N$ to distinct points of $I$. Use
$$
 Z=(r^{-1}\sum_{i\in I}Z_i^2)^{1/2},\qquad
 P=2 C_T+Z+\max_{i\in I}q_i' .
$$
The average slope over the reduced starts is at most $Z$ by Cauchy–Schwarz. We have $\|Z\|_2\leq C\sqrt{N/r}\,V$ and $\mathbb E\max_{i\in I}q_i'\leq h_N\leq C C_T(1+N/w_T)$ by conditional Jensen, stationarity and (EX3). This proves (EX40).

For every fixed $C_8$ and all $1\leq m\leq C_8 T$, anchor the upper profile at $\lfloor\rho m\rfloor$ in (AT12). Then
$$
 \mathbb E|K_m(0)-\rho m|\leq C(C_8) N,\qquad
 \mathbb E|F_0|+D_m+\mathbb E|R_0^m(K_m(0))|\leq C(C_8) B_* .
\tag{EX41}
$$
Indeed $C_m\leq C(C_8) B_*$ by (EX4). Repeat (EX19) with $C_m$ in place of $A$ and (EX40) in place of (EX13). The cap costs at most $O(1)$ uniformly by the same tail argument. Writing $B_0=-\mathbb E R_0^m(K_m(0))=\mathbb E H(K_m(0))$, this gives
$$
 0\leq B_0\leq C(C_8)\left[B_*+(B_*/N)\sqrt{m(B_*+B_0)}\right]\leq C'(C_8) B_*,
$$
where the final estimate follows by absorbing the square root using $T B_*=N^2+O(B_*)$. Thus the second moment of the conditional absolute displacement mean after capping as in (EX19) is at most $C(C_8)N^2$, which gives the first bound of (EX41). The positive part of the ordinary reward at the chosen column is dominated by $(U_0^m)^+$, hence its first absolute moment is at most $2D_m+B_0$. The expectation of $H(K_m(0))^+$ is bounded by the same argument with (EX40) since $P,Z$ are nonnegative. Its mean is nonnegative. This proves (EX41).

**Step 17. An invariant law at entrances, proved under the same assumption.** Use the laws $Q_T$ of Step 11 along the sequence. The proof of [the two marginal bounds (CR5)](critical.md) applies with window $|i-\rho j|\leq bN$, $T\leq j\leq2T$, and translation $d=N\lceil D\rceil$ for $D>b+1$. Indeed $\sqrt{v(d)}\leq C\lceil D\rceil B_*$ and $T\asymp N B_*^2$, so the Cauchy–Schwarz bound in (CR6) becomes $C T b^{1/2}\lceil D\rceil\sqrt{\mathbb P(E)}$ for an event $E$ of the past or strict future. The estimates of the second path's visits and of exits outside the window in (CR7) use (EX41) in place of (CR3). Thus the same choices, first of the tolerance for small $\phi$, then $b$, then $D$, and finally the product probability, give (CR5) for both half-planes, including the entrance row on the future side. The extension to that row uses $\mathbb E K_{2T}(0)\leq C T$ as before.

As in [Step 3 of (CR2)](critical.md), a weak subsequential limit $Q$ is therefore invariant under $\Theta\omega=\theta_{(K_1(0),1)}\omega$ and absolutely continuous on each of the two half-planes separately. Since $N/T\to0$, (EX41) gives the directional convergence needed there to compare the reflected prefix with the point-to-point limit. Hence with $B^-$ the cocycle on $\omega^-_{(i,j)}=\omega_{(-i,-1-j)}$ we have almost surely under $Q$
$$
 \mathcal G(l)=B^-(0,-l e_1)+B(0,l e_1)\geq0\quad(l\in\mathbb Z).
\tag{EX42}
$$
For any fixed $C_9,c>0$ we also have
$$
 \sup_{|l|\leq C_9 N} Q\{\mathcal G(l)\geq c B_*\}\longrightarrow0.
\tag{EX43}
$$
Indeed $S_l/B_*$ is tight uniformly on these indices under the product law by (EX40) and centering. Given any sequence of such indices, each fixed horizontal shift changes the normalized variable by $o(1)$ in product-law first moment by additivity and the unit first moment. By the same density truncation and ergodic averaging as in (CR9), the two normalized centered summands in (EX42) under $Q$ have the same limiting marginal laws as under the product law on every subsequence where those laws converge. The two product-law distributions are negatives of one another by stationarity. Hence in every joint limit the sum is zero almost surely by (EX42). This proves (EX43), including for bounded sequences of indices.

**Step 18. A simultaneous gap and contradiction, proved.** We verify the remaining uses of (CR3)–(CR4) in [Steps 4–6 of (CR2)](critical.md). At $n=N$ we have the simultaneous lower tail (CR10). In its proof take $s=\lfloor\delta H_N\rfloor$, $w=bN/4$, and $\lambda=h B_*/N$ with $h$ large and fixed. The initial bound $S_{z_\pm}\leq C_2 B_*$ with failure probability at most $1/16$ follows by (EX40) and centering for $|z_\pm|\leq B_0 N$, with $B_0$ a fixed outer radius as in (CR10). For each row $1\leq m\leq s$, the probability of any $|k-\rho m|>w$ with centered upper height $H(k)>(\lambda/2)|k-\rho m|$ is at most $C(b)/h$ by (EX40) anchored at $\lfloor\rho m\rfloor$. On the complement, a path losing at most $L_0 B_*$ before first entrance at that row at such a column requires
$$
 (U_+\vee U_-)-F_0+L_0 B_*\geq\lambda w/2
$$
with the tilted maxima of (EX7). Thus the probability for a bad row in (CR10) is at most $C(b)\{(1+L_0)/h+\delta h\}$ by (EX7) and (EX41). It can be made arbitrarily small uniformly per row by choosing $h$ sufficiently large and then $\delta$ sufficiently small. This also bounds, with the same choices, $\mathbb P(|K_m(0)-\rho m|>w)$ for every $m\leq s$. These bounds replace all uses of (CR3)–(CR4) in the tube comparison. In particular in the two clipping counts for paths from $z_\pm$ the indicators now have the arbitrarily small expectation just proved since $|z_\pm|\geq b N$ and $b N-w-\rho>w$. After division by $s$ the boundary term is $O(N/s)=o(1)$. The count of small $\phi$ and the transformation $a\mapsto a-(L_0 B_*/s)\phi(a)$ on the central tube are unchanged. Its image density has bounded second moment because $N B_*^2/s=O(1/\delta)$. This proves (CR10) along the sequence.

To get the spread in Step 5 of that proof, take $r=\lfloor C_{10} H_N\rfloor$ with large fixed $C_{10}$. By (TW3) no interval of $N$ consecutive columns can carry probability at least $1-\eta$ for $K_r(0)$, since otherwise $v(N)\geq c r/N>C_0 B_*^2$. The lower and upper $\eta/4$ quantiles are thus separated by at least $N$. In (CR11) use these two tail probabilities in place of $1/16$. By (EX41) at $r$ both ranges restricted to $|j-\rho r|\leq C_3 N$ contain an ordinary displacement of reward at least $-C_3 B_*$ with probability at least $\eta/8$ for sufficiently large $C_3$. The increasing-event comparison therefore still has a fixed positive probability, and $D_r\leq C B_*$ bounds the ordinary reward to the midpoint from above outside a smaller exceptional event. The simultaneous lower tail just proved, independence and the crossing in (CR11) give an event of probability at least $p_1>0$ on which the terminal site zero loses by at least $B_*$ from every possible start.

Translate that event to the slab from row $r$ to first entrance on row $2r$ at each column $y$ within $N$ of $2\rho r$. Its probability under $Q$ is at least $p_1-o(1)$ uniformly in $y$, since the density of the future marginal can be approximated in product-law first moment by a function of finitely many rows. By (EX41) and that marginal's absolute continuity, $Q(|K_{2r}(0)-2\rho r|>C_{11}N)<p_1/4$ for sufficiently large $C_{11}$. The reflected-slab representation in [Step 6 of (CR2)](critical.md), using (EX42), now gives $\mathcal G(y-K_{2r}(0))\circ\Theta^{2r}\geq B_*$ on each translated event. The relative indices are distinct for distinct $y$. Summing and using invariance gives
$$
 c N\leq\sum_{|l|\leq(C_{11}+1)N}Q\{\mathcal G(l)\geq B_*\}=o(N)
$$
by (EX43). This contradiction proves (EX2).

## What remains

Open. This proof does not give linear variance growth, convergence of the variance per site, or the required adjacent covariance estimate. A separate [proof of a fixed power gain](power-all.md) uses tests in disjoint future slabs in place of Steps 17–18 and needs only estimates to within subpower factors in the preceding steps.
