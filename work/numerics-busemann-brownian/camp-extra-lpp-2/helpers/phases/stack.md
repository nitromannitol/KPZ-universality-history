# A limitation of finite stacks of uniform queues

Let $\mu>1/2$. For an input $(I_i^0)_{i\in\mathbb Z}$ and independent uniform $[0,1]$ services $(W_i^r)_{i\in\mathbb Z,r\geq1}$ independent of the input, define rows successively by
$$
 J_i^r=\sup_{m\geq0}\left(\sum_{l=0}^{m}W_{i+l}^r-\sum_{l=0}^{m-1} I_{i+l}^{r-1}\right),\qquad
 I_i^r=W_i^r+(I_i^{r-1}-J_{i+1}^r)^+\,.
 \tag{FS1}
$$
Use $S^r(B)=\sum_{i\in B}(I_i^r-\mu)$ for a finite interval of integers. For $L=[-n,0)\cap\mathbb Z$ and $R=[0,n)\cap\mathbb Z$ write
$$
 v_r(n)=\mathbb E S^r(R)^2,\quad
 b_{r,n}^-=\|\mathbb E[S^r(L)\mid\sigma(I_i^r:i\geq0)]\|_2,\quad
 b_{r,n}^+=\|\mathbb E[S^r(R)\mid\sigma(I_i^r:i<0)]\|_2\,.
$$

**Theorem 1.** Proved at author level. For every $\mu>1/2$ there are bounded input processes with mean $\mu$ and deterministic lower bound strictly larger than $1/2$, each a stationary ergodic factor of independent columns using only columns $j\geq i$ at index $i$, with the following properties. For every fixed $r\geq1$, all of (FS1) through row $r$ exists almost surely. The output rows are stationary ergodic with mean $\mu$, have all moments, and satisfy the exact row recursion, the independence of the fractional parts from higher rows, and the fractional projection bounds (FP1)–(FP2) of [the calculation on natural predictions](proof.md). The constants may depend on $r$.

1. For the first input one has $v_0(n)=c n$ with $0<c<\infty$, $v_r(n)=cn+O_r(\sqrt n)$ and, for both choices of sign, every sufficiently large integer $k$ satisfies
$$
 b_{r,2^k}^\pm\geq c_r 2^{k/2}/k\quad\text{with }c_r>0\,.
 \tag{FS2}
$$
Thus neither orientation has Maxwell–Woodroofe summability.
2. For the second input and both orientations,
$$
 v_r(n)\asymp_r n^{2/3},\qquad b_{r,n}^\pm\asymp_r n^{1/3}\qquad (n\to\infty)\,.
 \tag{FS3}
$$
In particular the subsequence assertion (P2) and both Maxwell–Woodroofe series hold, but the variance per unit length tends to zero.

The queue equations are the ones used in [06, (I5) and (I7)](../../main/results/06-idle/proof.md). Theorem 1 concerns arbitrary fixed finite depths without a fixed point assumption. The means can be chosen to match the horizontal mean of the selected uniform model. It gives no counterexample to (J1) or to summability at the actual fixed point. In the first construction the predictable signal is read from a nonlinear statistic, the average of squared sums in shorter intervals. Conservation transmits this statistic through each fixed number of rows. The second construction uses the power-law linear filter in [the natural predictions note, Proposition 2](../../results/implication.md), with rescaling to give a positive margin above $1/2$.

## Proof of Theorem 1

**Step 1. Fixed-depth control, proved.** Suppose $I_i^0\geq a>1/2$ almost surely and the input is a bounded stationary factor as stated. We use induction on $r$. Once row $r$ exists, splitting off the first service in (FS1) gives
$$
 J_i^r=W_i^r+(J_{i+1}^r-I_i^{r-1})^+,\qquad
 I_i^r=I_i^{r-1}+J_i^r-J_{i+1}^r\,.
$$
Assume these identities and exponential tails of the workloads for all previous rows. For $m\geq0$ we have
$$
 \sum_{l=0}^{m-1} I_{i+l}^{r-1}\geq a m-\sum_{h<r,\ h\geq1}J_{i+m}^h\,.
$$
For some $c,C>0$ depending on $a$ and $r$, the probability that the candidate at $m$ in (FS1) exceeds $u\geq0$ is at most $C e^{-c(m+u)}$. Indeed choose $a'\in(1/2,a)$. Either the sum of previous workloads exceeds $(a-a')m+u/2$, with the stated bound by a union bound, or the service sum exceeds $a'm+u/2$. For the latter use a small $\lambda>0$ with $\mathbb E e^{\lambda(W_i^r-a')}<1$, accounting for the extra service by a bounded factor.

Summation in $m$ proves exponential tails of $J_i^r$ and of the largest maximizing $m$, using the almost surely positive candidate at $m=0$. The recursion gives mean $\mu$, and $I_i^r\leq I_i^{r-1}+1$ yields a deterministic upper bound on each fixed row. The construction preserves the stated factor property with the fresh services added to the independent columns. A run of $m$ consecutive positions with $I_l^r=W_l^r$ forces a maximizing index at least $m$ in the queue starting there by the workload recursion. Thus its probability is exponentially small. The fractional parts are independent uniforms given higher rows, by conditioning on the service at each site from right to left. This proves the hypotheses used for the identities and estimates (FP1)–(FP2), with an exponential run bound available here.

For every finite $B=[a_0,b_0)\cap\mathbb Z$,
$$
 S^r(B)-S^0(B)=\sum_{h=1}^r(J_{a_0}^h-J_{b_0}^h),\qquad
 \|S^r(B)-S^0(B)\|_p\leq C_{r,p}\quad(1\leq p<\infty)\,.
 \tag{FS4}
$$

**Step 2. Encoding the first input, proved.** Let the columns contain mutually independent standard normals $\xi_{i,k}$ for $k\geq1$ and independent fair signs $\eta_i$, all independent of the services. Write $m_k=2^k$, $u_k=c_*/k$ with $c_*>0$ chosen so $\sum_k u_k^2=1$, and $p_k=2^{-k/8}$. Define
$$
 Z_i=\operatorname{sign}\left(\sum_{k\geq1}u_k\xi_{i+m_k,k}\right),\qquad
 T_{i,k}=\operatorname{sign}\left(\sum_{s=1}^{m_k}
 (\xi_{i+m_k-s,k}+\xi_{i+m_k+s,k})\right)\,.
$$
The first series converges almost surely by square summability. The $Z_i$ are independent fair signs by disjointness of the sets of normals. The $T_{i,k}$ are independent over $k$ at each $i$. Let $C_*=1+\sum_{k\geq1}p_k$, and put
$$
 V_i=C_*+\sum_{k\geq1}p_k T_{i,k},\qquad
 X_i=Z_i+\eta_i\sqrt{V_i},\qquad I_i^0=\mu+\varepsilon X_i\,.
$$
Here $1\leq V_i\leq2C_*$, and we choose $\varepsilon>0$ so small that $\mu-\varepsilon(1+\sqrt{2C_*})>1/2$. This is a bounded stationary factor of the indicated independent columns using only indices at least $i$. Conditioning on the normals and using the independent signs gives centered uncorrelated $X_i$ with variance $1+C_*$. Thus $v_0(n)=cn$ with $c=\varepsilon^2(1+C_*)$. Equation (FS4) gives the variance conclusion on all the other rows.

The dependence needed for prediction is
$$
 \mathbb E[Z_l T_{i,k}]=
 \begin{cases}
 (2/\pi)\arcsin(u_k/\sqrt{2m_k}) & 1\leq |l-i|\leq m_k,\\
 0&\text{otherwise}.
 \end{cases}
 \tag{FS5}
$$
Indeed the normalized Gaussian arguments have correlation $u_k/\sqrt{2m_k}$ precisely for those distances and zero otherwise. Two centered unit Gaussians of correlation $q$ are projections of a rotationally invariant standard Gaussian vector in the plane onto unit vectors with angle $\arccos(q)$. Their signs disagree with probability $\arccos(q)/\pi$, proving the formula.

**Step 3. A statistic measurable from the other side, proved.** Fix $n=2^k$ and let $B$ be one of $L,R$ with $D$ the other. Partition $D$ into consecutive intervals $K$ of length $h=2^{\lfloor k/2\rfloor}$. Define
$$
 Q_r(D)=\frac1n\sum_K S^r(K)^2\,.
$$
For the input the conditional expectation given the normals is
$$
 \mathbb E[Q_0(D)\mid\xi]
 =\frac{\varepsilon^2}{n}\left(\sum_K\left(\sum_{i\in K}Z_i\right)^2+\sum_{i\in D}V_i\right)\,.
$$
Given the normals, the signs in the two blocks are independent. Thus the covariance of $S^0(B)$ with $Q_0(D)$ equals the covariance of their conditional means. The product of one $Z_l$ with the squared sums of $Z_i$ has mean zero by simultaneous sign reversal of the normals. The other contribution is nonnegative term by term by (FS5). The scale $k$ alone gives
$$
 \operatorname{Cov}(S^0(B),Q_0(D))\geq c_1\sqrt n\,p_k/k\,.
 \tag{FS6}
$$
Indeed there are $n(n+1)/2$ pairs of sites in the two blocks at distance at most $n$, and $\arcsin(x)\geq x$ for $0\leq x\leq1$.

We claim $\|Q_0(D)-\mathbb E Q_0(D)\|_2\leq C p_k$. For bounded deterministic $b_i$ and independent fair signs $\eta_i$, expansion gives $\mathbb E(\sum b_i\eta_i)^4\leq3(\sum b_i^2)^2$. Apply this conditionally for the $\eta_i\sqrt{V_i}$ and unconditionally to the $Z_i$. It follows that $\|S^0(K)\|_4\leq C\sqrt h$. Given the normals the squared sums on distinct intervals are independent, so the mean conditional variance of $Q_0(D)$ is at most $C h/n$. The contribution of the $Z_i$ to the conditional mean has the same variance bound by independence on disjoint intervals. For each $l\geq1$, the signs $T_{i,l},T_{j,l}$ are independent at $|i-j|>2m_l$. Thus
$$
 \left\|n^{-1}\sum_{i\in D}(V_i-C_*)\right\|_2
 \leq C\sum_{l\geq1} p_l \min(1,\sqrt{m_l/n})\leq C' p_k\,.
$$
Both geometric sums split at $k$ have the stated order, and $\sqrt{h/n}\leq p_k$. This proves the claim.

For each fixed $r\geq1$, (FS4) at $p=4$ and the input fourth norm give
$$
 \|Q_r(D)-Q_0(D)\|_2
 \leq C_r h^{-1/2}=O_r(n^{-1/4})\,.
$$
This follows by bounding each difference of squares with Hölder and summing over $n/h$ intervals. Hence $\|Q_r(D)-\mathbb E Q_r(D)\|_2\leq C_r p_k$. The cost of replacing $Q_0$ by $Q_r$ in (FS6) is at most $C_r\sqrt n\, n^{-1/4}$ by Cauchy–Schwarz. The cost of replacing $S^0(B)$ by $S^r(B)$ with $Q_r$ fixed is at most $C_r p_k$ by (FS4). These costs are $o(\sqrt n\, p_k/k)$. The statistic $Q_r(D)$ belongs to the observed natural ray in either orientation. Taking the conditional expectation of the target sum and using Cauchy–Schwarz proves (FS2). Divergence of the dyadic series follows from the harmonic series. For the all-length implication, the predictor norms satisfy $b_{m+n}\leq b_m+b_n$ by stationarity, nesting of the observed fields and the tower property. Hence $N b_N\leq2\sum_{i=1}^N b_i$ by summing $N$ such bounds with $b_0=0$. Multiplication by $N^{-3/2}$ and summation over dyadic $N$ show that all-length summability would imply dyadic summability.

**Step 4. The second input, proved.** Let $(U_i)_{i\in\mathbb Z}$ be independent fair signs, let $d=1/6$, $c_l=(l+1)^{-d}$ for $l\geq0$ and $q_l=c_{l-1}-c_l$ for $l\geq1$. Set
$$
 I_i^0=\mu+\varepsilon\left(U_i-\sum_{l\geq1}q_l U_{i+l}\right)\,.
$$
Since $q_l>0$ and $\sum q_l=1$, a choice $0<2\varepsilon<\mu-1/2$ gives the asserted lower bound and boundedness. Telescoping the coefficients gives
$$
 v_0(n)/\varepsilon^2=\sum_{l=0}^{n-1} c_l^2+\sum_{l\geq0}(c_l-c_{n+l})^2\asymp n^{1-2d}\,.
$$
The first sum has this order by integration. In the second use $c_l$ for $l<n$ and $dn(l+1)^{-d-1}$ for $l\geq n$ as upper bounds on the difference.

For $k\geq1$ the lag covariance satisfies
$$
 -\operatorname{Cov}(I_0^0,I_k^0)/\varepsilon^2
 =\sum_{l\geq1}q_l(q_k-q_{k+l})
 \geq c_{k-1}(q_k-q_{2k})\geq c' k^{-1-2d}\,.
$$
The first inequality keeps $l\geq k$ and uses monotonicity of $q_l=d\int_l^{l+1}x^{-1-d}\,dx$. For the last inequality, $k^{1+d}(q_k-q_{2k})\to d(1-2^{-1-d})>0$ and all finite differences are positive. Summing over the $n^2$ pairs in $L,R$, at distances at most $2n$, gives $\operatorname{Cov}(S^0(L),S^0(R))\leq -c'' n^{1-2d}$. By (FS4) each block norm changes by $O_r(1)$ and the covariance by $O_r(n^{1/2-d})$. Thus both output block norms are of order $n^{1/3}$, with absolute covariance bounded below by a constant times $n^{2/3}$. For either orientation project to the natural ray and test against the observed adjacent sum. Cauchy–Schwarz gives the lower bound on $b_{r,n}^\pm$, and contractivity gives the upper bound. This proves (FS3). $\square$

## Scope left open

The true directional law is invariant through arbitrarily many rows and is represented by a single independent weight environment. The examples use inputs selected separately and retain constants depending on the finite depth. They do not address whether that infinite stationary structure yields cancellation of the integer innovations.
