# Busemann unit moments for unbounded vertex weights

Let the vertex weights on $\mathbb Z^2$ be i.i.d. with a nonconstant law $F$, let $m=\mathbb E\omega_0$ and let $\sigma^2=\operatorname{Var}\omega_0$. Write $L(x,y)$ for the maximum up-right path sum omitting $y$, let $g$ be its shape, let $\xi(t)=(t,1-t)$ and let $f(t)=g(\xi(t))$. Write $B_t$ for the point-to-point Busemann limit in direction $\xi(t)$, in the sign convention $L(x,z)-L(y,z)$. A step from $x$ to $x+e_i$ **recovers** the weight if $B_t(x,x+e_i)=\omega_x$. Write $R_i$ for the greatest length of an initial string of recovering steps in direction $e_i$ from zero, allowing infinity. Set $I_i=B_t(0,e_i)$.

**Theorem 1. Proved, author claim pending review.** Suppose $\mathbb E|\omega_0|^p<\infty$ for some real $p>4$. For each deterministic $0<t<1$ the limit $B_t$ exists almost surely. For each $0<d<1/2$ there are constants $c>0$ and $C<\infty$ depending only on $F,p,d$ such that for each deterministic $d\le t\le1-d$, each $i=1,2$, each integer $k\ge1$ and each real $u\ge1$,
$$
\begin{aligned}
\mathbb P(R_i\ge k)+\mathbb P(B_t(0,ke_i)\le (m+c)k)&\le C k^{-\rho},\qquad \rho=p-2-\tfrac18,\\
\mathbb E |I_i|^{p-1}&\le C,\\
\mathbb P(I_i>u)&\ge c u\,\mathbb P(\omega_0>C u).
\end{aligned}
\tag{LC1}
$$
Consequently no larger universal moment order than $p-1$ holds even for nonnegative laws with unbounded support.

The existence input is [Janjigian, Rassoul-Agha and Seppäläinen, Theorem A.1](JRS.pdf), arXiv:1908.09040v3, together with [their differentiability preprint, Theorem 2.1](../../sources/2611.33433v1.pdf), arXiv:2611.33433v1. The bound on $R_i$ extends the finite-horizon argument of [01, Steps 1, 3, 4 and Alternative for finite moments](../../results/01-moments/proof.md), using truncation and the bounded-law [R19, Lemma 4.1(1), (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md). The proof of the endpoint moment uses resampling. A large summand in a long recovering segment need not be independent of the segment length. Resampling it retains an approximate equality sufficient to apply the first bound.

## Proof

**1. Ordinary passage estimates, proved.** Set $\tau=1/(16p)$ and let $\kappa=19/20$. We allow $c,C$ to change within the proof, always with the dependence in Theorem 1. For every $n\ge 1$ and any translate $Q$ of $\{0,\ldots,2n\}^2$,
$$
\begin{aligned}
\mathbb E|L(0,z)-g(z)|&\le C n^\kappa \qquad (z\in\mathbb Z_+^2,\ |z|_1\le4n),\\
\mathbb P\!\left(\max_{x,y\in Q,\ x\le y}|L(x,y)-g(y-x)|>C n^{1-\tau}\right)&\le C n^{-\rho}.
\end{aligned}
\tag{LC2}
$$
Here and below comparisons of vertices are coordinatewise. Clip the weights to $[-b,b]$ with $b=n^{2/5}$, indicating clipped objects by the subscript $b$. The mean error bound (PV16), applied after translating the clipped law by $b$, gives $|g_b(z)-\mathbb E L_b(0,z)|\le C b\sqrt{n\log(2n)}$. This bound also holds when the clipped law is constant. By [Martin, Lemma 3.6, (3.10)](../../sources/Martin.pdf), the shape error is at most $C n b^{1-p/2}$, since the square root of the positive tail probability and the negative tail probability are bounded for $s\ge b$ by $C s^{-p/2}$ and $C s^{-p}$ respectively. Martin's integrability hypotheses follow from the moment assumption. The expected sum of $|\omega_x|\mathbf1_{\{|\omega_x|>b\}}$ over a square of side $4n+1$ is at most $C n^2 b^{1-p}\le C n^{4/5}$. This sum dominates the clipping error for every path in the square. For a fixed pair of endpoints the clipped passage time uses at most $4n$ independent antidiagonals. Changing one changes the value by at most $2b$. Bounded differences give expected absolute centered fluctuation at most $C b\sqrt n$ and probability at most $2\exp(-c n^{1/5-2\tau})$ of deviation above $n^{1-\tau}$. This proves the first estimate and supplies a summable error for union over at most $(2n+1)^4$ pairs in the second.

For the clipping error in probability, put $a=n^{1-2\tau}$. The probability that some $|\omega_x|>a$ in $Q$ is at most $C n^2a^{-p}=C n^{-\rho}$. For $Y_x=|\omega_x|\mathbf1_{\{b<|\omega_x|\le a\}}$ we have $\mathbb E e^{Y_x/a}\le1+(e-1)\mathbb E Y_x/a$. Thus the probability that $\sum_{x\in Q}Y_x>n^{1-\tau}$ is at most $\exp(-n^\tau+C n^{4/5}/a)$. This proves (LC2).

**2. The cocycle and a first lower-tail bound, proved using the cited preprint.** The positive and negative moments satisfy (A1) to (A3) of arXiv:2611.33433v1. Theorem 2.1 gives differentiability at every interior direction. By [Martin, Theorem 2.4, (2.8)](../../sources/Martin.pdf), homogeneity and reflection,
$$
f(v)=m+2\sigma\sqrt v+o(\sqrt v)\quad(v\downarrow0),\qquad f(1-v)=f(v).
\tag{LC3}
$$
Thus no support line at an interior direction touches either endpoint. Both components of every interior gradient exceed $m$.

Use Theorem A.1(a) to (k) of arXiv:1908.09040v3. Its hypotheses are i.i.d. real weights with positive variance and a finite moment above two. It gives an integrable stationary cocycle, denoted provisionally by $B_t$, of mean vector $h(t)=\nabla g(\xi(t))$. It recovers by minimization over the two outgoing edges, dominates $L$ on comparable pairs, and is nondecreasing in $t$ on vertical edges and nonincreasing on horizontal edges. Each deterministic direction has only one version almost surely by part (k). Part (l) identifies the limit. For clarity, the argument below derives this identification from (a) to (k), since the introduction to A.1 lists only (a) to (k).

For fixed $s$, a path following recovering steps has all subsequential directions in the set of contact between $f$ and the supporting line at $s$. Indeed at its successive vertices the passage time equals the cocycle, so this follows from (LC2), Borel-Cantelli and A.1(j). These arguments apply also from each translated start. The contact set at $t$ is an interval $[\ell,r]\subset(0,1)$ by concavity and (LC3). Choose deterministic auxiliary slopes $s_j\uparrow\ell$ from the left and $r_j\downarrow r$ from the right. Their contact sets lie strictly to the left and right of $t$ respectively, since a common contact point in the interior would imply equal gradients by differentiability.

For all sufficiently distant targets $z$ along a fixed sequence in direction $\xi(t)$, a recovering path for $r_j$ from zero is to the right of $z$ at level $|z|_1$, for each fixed $j$. It crosses a maximizing path from $e_1$ to $z$ because at level 1 its first coordinate is at most 1. At a crossing vertex $x$, concatenation and domination give
$$
L(0,z)-L(e_1,z)\ge L(0,x)-L(e_1,x)\ge B_{r_j}(0,e_1).
$$
The recovering path for $s_j$ from $e_1$ crossing a maximizing path from zero gives the upper bound $B_{s_j}(0,e_1)$. The bounds converge almost surely to $B_t(0,e_1)$ by monotonicity and convergence of their expectations to $h_1(t)$, since the gradient is continuous and constant on $[\ell,r]$. Reflection and translation identify every edge, hence every difference by telescoping. In particular all these cocycles may be used as functions of the weights at each fixed direction. The horizontal shift is ergodic on the weights.

Choose one deterministic $s\in(0,d)$ where $f'$ has a finite derivative. Such $s$ have full measure there by monotonicity. Then $0\le h(s)\cdot\xi(s+v)-f(s+v)\le C v^2$ for small $v$, by integrating the linear bound on changes of $f'$. For any displacement $z\in\mathbb Z_+^2$ of length $N\ge1$,
$$
\mathbb E|B_s(0,z)-h(s)\cdot z|
\le 2(h(s)\cdot z-g(z))+C N^\kappa.
$$
Indeed the expectation of the negative part of the centered cocycle is bounded by the tangent error plus the first estimate in (LC2), using domination. Apply the displayed bound at $z=(\lfloor sN\rfloor,N-\lfloor sN\rfloor)$ and $z+k e_2$ with $N=\lceil k^{2/(1+\kappa)}\rceil$. The tangent errors are at most $C(k+1)^2/N$ for large $k$. Additivity and stationarity imply
$$
\mathbb E|B_s(0,k e_2)-k h_2(s)|\le C k^{2\kappa/(1+\kappa)}.
$$
Since $\eta=(h_2(s)-m)/4>0$, monotonicity and Markov's inequality give, for $t\in[d,1-d]$,
$$
\mathbb P(B_t(0,ke_2)\le(m+2\eta)k)\le C k^{-1/39}.
\tag{LC4}
$$

**3. A fixed angle and the sharper lower tail, proved.** Fix $1<a<1/(1-\tau)$ and then an integer $J$ with $a^J>39\rho$. At a large integer $K$ use levels $n_j=\lceil K^{a^j}\rceil$ for $0\le j\le J$ and write $T=n_J$. Apply the box estimate in (LC2) at every $n_j$ with lower corner zero. The probability of any failure is at most $C K^{-\rho}$. On the resulting event we claim that every geodesic from zero to level $T$ with first coordinate at most $b_0 K$ at level $K$ has first coordinate at most $b_J T$ at level $T$. Here $b_J\in(0,1/4)$ can be chosen as small as desired and $b_0>0$ is a fixed constant depending on it.

To see this, construct the thresholds backwards. Given $b_{j+1}$, the line $l_j(v)=f(b_{j+1})+f'(b_{j+1})(v-b_{j+1})$ satisfies $l_j(0)>m$ by (LC3). Fix $0<b_j<b_{j+1}$ small enough that $l_j(v)-f(v)\ge c_j>0$ for $0\le v\le b_j$. Each support line at an interior $w\ge b_{j+1}$ lies above $l_j$ on this interval. Indeed it majorizes $f$ at $b_{j+1}$ and has slope at most $f'(b_{j+1})$. For two successive fractions $v,w$ of the first coordinate let $r=n_j/n_{j+1}$. The fraction of the displacement is $z=(w-rv)/(1-r)$. For $v\le b_j$ and $w\ge b_{j+1}$ one has $w<1$ since $r>0$ and $v<1$. Applying the supporting line at $w$ to $z$ gives
$$
n_{j+1}\{f(w)-rf(v)-(1-r)f(z)\}
\ge n_j\{f(w)+f'(w)(v-w)-f(v)\}\ge c_j n_j.
$$
Along the geodesic the left side is at most $C n_{j+1}^{1-\tau}$ by three applications of the box bound. This is $o(n_j)$ by the choice of $a$. The fixed finite number of transitions therefore gives the claim.

Choose $b_J$ small enough that $f(v)\le m+\eta/4$ for $0\le v\le b_J$. If there exists a recovering path from zero to level $K$ with first coordinate at most $b_0K$, then extend it to level $T$ by recovery. On the event of ordinary passage bounds its endpoint $y$ satisfies $B_t(0,y)=L(0,y)\le (m+\eta/2)T$ for large $K$. Let $k'=\lfloor(1-b_J)T\rfloor$. Since $k'e_2\le y$, domination and $g(z)\ge m|z|_1$ give $B_t(k'e_2,y)\ge m(T-k')-C T^{1-\tau}$. Subtraction gives $B_t(0,k'e_2)\le(m+2\eta)k'$ for large $K$. The probability of this event is at most $C K^{-\rho}$ by (LC4). In particular $\mathbb P(R_2\ge K)\le C K^{-\rho}$.

To bound $\mathbb P(B_t(0,ke_2)\le(m+c)k)$, take a recovering path for $k$ steps from $ke_2$ to $y$, and write $v=y_1/k$. By translation the preceding bound allows us to exclude $v\le b_0$ at cost $C k^{-\rho}$. Using (LC2) at scale $k$ and $B_t(ke_2,y)=L(ke_2,y)$ gives, at the same order of exceptional probability,
$$
B_t(0,ke_2)\ge L(0,y)-L(ke_2,y)\ge k\{2f(v/2)-f(v)\}-C k^{1-\tau}.
$$
The continuous function $2f(v/2)-f(v)$ has minimum strictly above $m$ on $[b_0,1]$. Indeed equality at any $v>0$ forces affinity on $[0,v]$, contrary to (LC3). This proves the first line of (LC1) with some $c=c_0>0$, using reflection for the other axis.

**4. Resampling a moderate summand, proved.** Put $X_j=\omega_{je_2}$ and $Y_j=\omega_{e_1+je_2}$. On $\{R_2=r\}$ the next horizontal edge recovers and
$$
I_1=\sum_{j=0}^{r}X_j-B_t(e_1,e_1+r e_2)
\le X_r+\sum_{j<r}(X_j-Y_j),
\tag{LC5}
$$
where all sums start at zero. Let $\overline F_{\rm abs}(u)=\mathbb P(|\omega_0|>u)$, $M=\lceil u^{7/4}\rceil$ and $\delta=1/(64p)$. The probability of $R_2>M$ is at most $C u^{-7\rho/4}$, with $7\rho/4>p-1$ for $p>4$.

For $R_2\le M$, first consider the event that all $X_j,Y_j$ through the index $R_2$ are at most $\delta u$ in absolute value. On this event (LC5) and $I_1>u$ force a partial sum of $D_j=X_j\mathbf1_{\{|X_j|\le\delta u\}}-Y_j\mathbf1_{\{|Y_j|\le\delta u\}}$ up to length $M$ above $(1-\delta)u$. The $D_j$ are independent, centered, of bounded second moments and absolute value at most $2\delta u$. For $\lambda=4p\log u/u$ Taylor's bound gives
$$
\log\mathbb E e^{\lambda D_j}\le C\lambda^2 e^{2\delta u\lambda}
\le C\lambda^2 u^{1/8}.
$$
Thus a union bound over lengths up to $M$ costs at most $M u^{-4p(1-\delta)}\exp(C M\lambda^2u^{1/8})\le C u^{-2p}$ for large $u$.

It remains to bound the probability of a summand larger than $\delta u$ in absolute value by time $R_2$. Up to $\lceil u\rceil$ this costs at most $C u\,\overline F_{\rm abs}(\delta u)$. For larger indices group runs by $k\le R_2<2k$ with $k=2^j\lceil u\rceil$, $j\ge0$. There are at most $4k$ variables in the two columns through index $2k-1$. If one exceeds $\beta k$ in absolute value, with $\beta=c_0/8$, then the cost is at most $4k\,\overline F_{\rm abs}(\beta k)$.

For a given site $x$ among the $4k$ suppose $\delta u<|\omega_x|\le\beta k$. Replace it by an independent draw conditioned on $|\omega_x|\le\beta k$, and mark the modified quantities by hats. For large $k$ the modified joint law has density at most 2 with respect to the original law. The point-to-point limit gives
$$
|\widehat B_t(0,ke_2)-B_t(0,ke_2)|\le |\widehat\omega_x-\omega_x|.
$$
Indeed, for a fixed common target each of the two passage values varies in the same weak direction by at most this amount. Both limits exist almost surely in the coupling. Since $R_2\ge k$ forces $B_t(0,ke_2)=\sum_{j<k}X_j$, we obtain
$$
\widehat B_t(0,ke_2)\le\sum_{j<k}\widehat X_j+4\beta k.
$$
It follows that $\widehat B_t(0,ke_2)\le (m+c_0)k$ or $\sum_{j<k}\widehat X_j>(m+c_0/2)k$. The modified event is independent of the original $\omega_x$ and has probability at most $C k^{-\rho}$ by Step 3 and (LC2), using the density bound. Therefore the cost of the moderate summands is at most $C k^{1-\rho}\overline F_{\rm abs}(\delta u)$ in this group.

Summing the bounds and increasing $C$ for bounded $u$ gives
$$
\mathbb P(I_1>u)\le C\left(
u^{-7\rho/4}+u^{-2p}+u\overline F_{\rm abs}(\delta u)
+\sum_{j\ge0} 2^ju\,\overline F_{\rm abs}(\beta 2^j u)
\right).
\tag{LC6}
$$
The first two terms are integrable against $u^{p-2}du$ over $[1,\infty)$. The third term is integrable by the moment assumption. The integral of the term of index $j$ is at most $C 2^{-j(p-1)}\mathbb E|\omega_0|^p$. The negative part satisfies $I_1^-\le\omega_0^-$ by recovery. Reflection completes the moment bound.

**5. Lower tail estimate for the positive part, proved.** The infinite-target difference with starting points in the half-plane $x_1\ge1$ uses only the weights in that half-plane. By domination, for every $k\ge0$,
$$
I_1\ge X_k+\sum_{j<k}X_j-B_t(e_1,e_1+ke_2).
$$
For $0\le k\le u$ the last two terms together have expected absolute value at most $C u$, uniformly in $t$, by stationarity and Step 4. They are independent of $X_k$. Thus with $C_1$ large enough, the probability that $X_k>C_1u$ and the right side exceeds $u$ is at least $q/2$ where $q=\mathbb P(\omega_0>C_1u)$. The intersection for two distinct $k$ costs at most $q^2$ by independence of the two $X_k$. Increase $C_1$ so that $(\lfloor u\rfloor+1)q\le1/2$ for every $u\ge1$, using Markov's inequality. Inclusion-exclusion through pairs gives probability at least $u q/4$. Reflect for $I_2$.

For example, a nonnegative law with survival function $u^{-p}(1+\log u)^{-2}$ for $u\ge1$ and one for $0\le u<1$ has a finite moment of order $p$ and infinite moments of every larger order. By the lower bound in (LC1), $I_i$ has infinite moments of every order above $p-1$ for this law. This proves the last assertion.

## Scope

The theorem excludes infinite one-step variance as a source of failure of the Brownian statement under the stated moment hypothesis. No estimate on the rate of growth of $\operatorname{Var}B_t(0,ne_1)$ follows here beyond square integrability and the $o(n^2)$ consequence of the mean ergodic theorem.
