# A square-summable gradient bound at the two-queue source

Use [Theorem 20](tag.md) and its notation. In particular $0<z<1$, $K_N$ transfers one unit from each nonempty queue $i$ to $i-1$ at rate one, with Poisson input of rate $z$ to queue $N$ and exit at queue 1, and $\nu_N$ is product geometric. We consider the mean-zero inverse and its boundary gradient
$$
 U_N=(-K_N)^{-1}f,\qquad d_N=\Delta_N U_N,\qquad
 f=\mathbf1_{\{x_1=0,x_2=1\}}-\mathbf1_{\{x_1=1,x_2=0\}} .
$$
Drop the subscript on the product law when the domain is clear.

**Theorem 21. Author proof.** Set $L(n)=(\log(2+n))^{1/4}$. With constants depending only on $z$,
$$
 \|d_N\|_2^2\le C N^{-5/4}L(N),\qquad
 \sum_{N\ge2}\|d_N\|_2^2<\infty.
\tag{NX1}
$$
The martingale $(U_N)_{N\ge2}$ has an $L^2$ limit $U_\infty$ on the infinite product with
$$
 \|U_\infty-U_N\|_2^2\le C N^{-1/4}L(N).
\tag{NX2}
$$

This proves (NG7) of [Theorem 12](gradient.md) for the actual two-site source. The result is at the unperturbed geometric equilibrium. The summed perturbation over all source sites and the nonlinear response at fixed nonzero atom mass require further estimates.

In the reversed direction write $P_t,Q_t,R_t$ for coalescing low-priority customers, called tags, initially at sites $1,2,3$. The reversed process has input at 1 and transfers to the right. A tag moves to the right only when an ordinary service attempt would have been unused at its current site. The tags use the same clocks without affecting the ordinary process. The proof first localizes their positions using only equilibrium queue laws. The two gaps between the three tags are preimage counts in the original direction. A second-moment identity for those counts bounds the time integral of the product of the gaps in (NW8).

## Step 1. Localization of one tag

Take the reversed process on the positive integers, started from product equilibrium and run with independent input and service clocks. Its finite initial segments are autonomous. For a tag $Z_t$ started at 1 there are constants $C_D$ for each fixed $D>0$ such that
$$
 \mathbb P(|Z_t-ct|> C_D t^{3/4} L(t))\le C_D t^{-D}\qquad(t\ge1),
 \qquad c=(1-z)^2 .
\tag{NX3}
$$

For a parameter $u$ near $z$ let $X_i^u(0)$ be independent geometric counts with masses $(1-u)u^k$. Write $D_k^u(t)$ for the number of departures at queue $k$ by time $t$ with Poisson input $I^u$ of rate $u$. Then $D_k^u(t)$ is Poisson of mean $ut$. Indeed on the finite first $k$ queues, the stationary reversal is the opposite product tandem, in which the reversed departures from $k$ are the independent Poisson inputs to $k$. This follows from the single transition rates and the ratios of the geometric weights. It also proves that a system restricted to sites starting at any $l$ has the same law after shifting the labels. Its incoming departures from $l-1$ are Poisson, independent of the initial states and service clocks at sites $l,l+1,\ldots$ by the product initial law and autonomy upstream.

Use the same service clocks across parameters. Couple initial counts and input processes monotonically in $u$, by common quantiles and Poisson thinning. Define
$$
 H_0^u(t)=I^u(t),\qquad
 H_k^u(t)=D_k^u(t)-\sum_{i=1}^k X_i^u(0) .
$$
The queue length at $i$ equals $H_{i-1}^u-H_i^u$. Thus on a potential service at $i$ the update is
$$
 H_i^u\longmapsto\min(H_i^u+1,H_{i-1}^u).
$$
For fixed $k,t$ there are only finitely many service marks in the first $k$ queues before $t$. Recursively expanding the minima expresses $H_k^u(t)$ as the minimum of a finite collection of terms of two types,
$$
 H_i^u(0)+b\quad(i\ge1),\qquad H_0^u(s)+b\quad(0\le s\le t).
$$
The indices, times and nonnegative integer costs $b$ depend only on the service clocks. Call these bottom and left terms, respectively.

At parameter $z$, add one ordinary customer to the initial queue 1 and use the same input and service attempts. The unique discrepancy moves exactly as $Z_t$. Thus the number departing from queue $k$ increases by one if and only if $Z_t>k$. Every bottom term decreases by one and no left term changes. Since the terms are integers, $H_k^z(t)$ decreases by one precisely when there was a minimizing bottom term, including a tie. Subtracting the extra initial customer in the definition of height shows
$$
 \begin{aligned}
 Z_t\le k&\ \Longrightarrow\ H_k^{z+h}(t)\le H_k^z(t),\\
 Z_t>k&\ \Longrightarrow\ H_k^{z-h}(t)\le H_k^z(t)
 \end{aligned}\tag{NX4}
$$
for $h>0$ small enough. In the first case use that a minimizing bottom term decreases weakly as the parameter increases. In the second case a minimizing left term decreases weakly as the parameter decreases.

For $k\le2t$, with $u$ in a fixed compact subinterval of $(0,1)$ around $z$, the mean and tails satisfy
$$
 m(u)=\mathbb E H_k^u(t)=ut-\frac{ku}{1-u},\qquad
 \mathbb P(|H_k^u(t)-m(u)|>x)\le C e^{-c_0 x^2/t},\quad 0<x\le t .
\tag{NX5}
$$
Indeed each centered Poisson count and centered initial sum in the definition has log moment generating function at most $C\lambda^2 t$ for $|\lambda|\le\lambda_0$ uniformly, by Taylor expansion of the respective log moment generating functions. Exponential Markov bounds at $\lambda$ proportional to $x/t$ and a union bound suffice. No independence between the two sums is required.

Take $w=B t^{3/4}L(t)$ with $B\ge1$ fixed. For large $t$ put $k_-=\lfloor ct-w\rfloor$, $k_+=\lceil ct+w\rceil$, so $1\le k_\pm\le2t$. At $z$ the derivative $m'(z)=t-k/c$ is at least $w/c$ for $k_-$ and at most $-w/c$ for $k_+$. On the compact parameter interval $|m''(u)|\le C_z t$. Set $h=\epsilon w/t$ for a sufficiently small fixed $\epsilon>0$ depending only on $z$. Taylor's formula implies
$$
 m(z+h)-m(z)\ge c_1 w^2/t\quad (k=k_-),\qquad
 m(z-h)-m(z)\ge c_1 w^2/t\quad (k=k_+).
$$
Combining with (NX4) and (NX5) bounds $\mathbb P(Z_t\le k_-)+\mathbb P(Z_t>k_+)$ by $C\exp(-c_2 w^4/t^3)$. Choosing $B$ large depending on $D$ and absorbing bounded time intervals proves (NX3).

The number of tag jumps is dominated by the jumps of a rate-one Poisson process. For instance, after each visit to a new site its first potential service takes a fresh exponential time, and the tag cannot advance sooner. The strong Markov property for any finite sequence of sites gives the domination and nonexplosion. In particular the fourth moments of $P_t,Q_t,R_t$ are at most $C(1+t)^4$. By spatial stationarity $Q_t-1$ and $R_t-2$ have the law of $P_t$, and order is preserved by coalescing. Consequently
$$
 \mathbb E(Q_t-P_t)=1,\qquad
 \mathbb E(Q_t-P_t)^2\le C(1+t)^{3/4}L(1+t).
\tag{NX6}
$$
For the second inequality use (NX3) on both tags with $D=10$. On the common good event the square is bounded by $C t^{3/4}L(t)(Q_t-P_t)$. On the complement use Cauchy–Schwarz and the fourth moments. Enlarge $C$ at small times.

## Step 2. Aggregation of labels in forward time

Use the original process with service toward site 1, in equilibrium on the positive integers. It is the consistent family of its finite open tandems. When an upstream queue is dropped, its departures are Poisson of rate $z$ independent of the remaining initial states and service clocks, as in Step 1. This proves consistency including the potential service marks on retained sites. The ordinary processes on sites $l,l+1,\ldots$ are therefore identical in law after translation.

Start one tag of mass one at each positive site in this original process. On an unused service at $i$ all mass there moves to $i-1$, aggregating with its mass or exiting at 0. Let $M_i(t)$ be the mass at $i$. It is the number of initial sites whose tags are now at $i$. For each finite $T$ the masses at any fixed site are bounded on $[0,T]$ by a random variable with all moments. Indeed a tag from $j\ge i$ can reach $i$ before $T$ only after at least $j-i$ potential services on its successive sites. By the domination from Step 1 the probability is at most $\mathbb P(\operatorname{Pois}(T)\ge j-i)$. A union bound over $j\ge i+m$ gives a faster than exponential tail in $m$ for the furthest contributing starting index. This justifies taking limits from finitely many initial tags and integrating the second-moment equations.

Write $V_i(X_t)=\mathbf1_{\{X_i(t)=0\}}$. The joint law of $V_i(X_t),M_i(t)$ does not depend on $i$ since these variables only use sites at or upstream of $i$. For the second moment at site 1 an incoming jump from 2 adds $2M_1M_2+M_2^2$ to the square, and an outgoing jump removes $M_1^2$. Their rates are $V_2,V_1$. Integrating over time and cancelling the two single-site square terms by spatial stationarity gives
$$
 \mathbb E M_1(T)^2-1
 =2\int_0^T\mathbb E[V_2(X_t)M_1(t)M_2(t)]\,dt.
\tag{NX7}
$$
One can first use the finite tandem generator on the first finitely many tags and then pass to the limit by the moment bounds just given. The cancellation uses spatial stationarity only after this limit.

As in the threshold construction of (NW8), time reversal of a stationary interval of length $t$ gives the joint identity in law
$$
 (V_1(X_t),V_2(X_t),M_1(t),M_2(t))
 \ \stackrel{\rm law}{=}\
 (V_1(X_0),V_2(X_0),Q_t-P_t,R_t-Q_t)_{\rm rev}.
\tag{NX8}
$$
For a finite initial set of sites the reverse tags exit at the first site beyond that set. Thus the differences are the cardinalities of the two preimage intervals for forward positions 1 and 2. Passing to the infinite system follows from nonexplosion and the preceding moment bounds. Formula (NX6) therefore bounds the left side of (NX7) from above by $C(1+T)^{3/4} L(1+T)$.

## Step 3. Sum of the two-tag probabilities and gradient decay

With $A_N=\sum_{i<N}\|B_{iN}\|_2^2$ from Theorem 20, use $B_{iN}^2\le B_{iN}$ and (NW8) in the single reversed infinite tandem. For integers $M\ge2$ the resulting bound is
$$
 \sum_{N=2}^M A_N
 \le\int_0^\infty\mathbb E^{\rm rev}\left[
 V_1(X_0)V_2(X_0)(Q_t-P_t)(R_t-Q_t)\mathbf1_{\{Q_t\le M\}}\right]dt.
$$
Indeed the number of allowed $i$ in (NW8) for any given $N$ in $[Q_t,R_t)$ is $Q_t-P_t$. Up to $T=3M/c$ drop the indicator and $V_1$. Equations (NX7) and (NX8) bound that integral by $(\mathbb E M_1(T)^2-1)/2$. For $t>T$ the event $Q_t\le M$ has probability at most $C t^{-10}$ by (NX3), with $C$ enlarged for bounded $t$. The product of the gaps is bounded by $R_t^2$. Its expectation restricted to that event is at most $C(1+t)^2 t^{-5}$ by the fourth moment and Cauchy–Schwarz. This proves
$$
 \sum_{N=2}^M A_N\le C M^{3/4} L(M).
\tag{NX9}
$$

Set $y_j=\|d_j\|_2^2$. These numbers decrease weakly by (NG2). Taking square roots in (NW4), summing and applying Cauchy–Schwarz gives
$$
 M y_{2M}\le\sum_{j=M+1}^{2M} y_j
 \le C M^{3/8} L(M)^{1/2} y_M^{1/2}.
$$
If $y_M\le C_* M^{-5/4}L(M)$, the right side is at most $C C_*^{1/2} M^{-1/4}L(M)$. Taking $C_*$ large enough to cover $M=2$ and with $C C_*^{1/2}\le 2^{-5/4} C_*$ closes the induction over dyadic $M$. Monotonicity then gives the first inequality in (NX1) with an enlarged constant at all $N$. Summability follows.

Finally $U_j-U_{j-1}$ has zero conditional mean given the first $j-1$ sites and $\Delta_j(U_j-U_{j-1})=d_j$ for $j>2$. The one-coordinate estimate in Theorem 12 bounds its second moment by $z(1-\sqrt z)^{-2} y_j$. Summing these orthogonal martingale differences and using (NX1) yields (NX2). $\square$

