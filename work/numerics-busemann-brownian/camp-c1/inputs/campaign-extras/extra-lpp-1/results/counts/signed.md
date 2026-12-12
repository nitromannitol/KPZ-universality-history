# An inverse by simultaneous moves and a symmetry at a moving pair

Take $0<p<1$, $m=1-p$. On a ring of $M\geq2$ sites and total mass $k\geq1$, each configuration $x$ consists of nonnegative integer counts. Write $z_i=\mathbf1_{\{x_i>0\}}$. Let $P_p$ be the geometric part alone of [CR, (CR1)](ring.md), moving mass one site to the right at a time. For real $s$ define the matrix $T_s$ by its action on functions $F$,
$$
 T_s F(x)=\sum_{d\leq z}s^{\sum_i d_i}(1-s)^{\sum_i(z_i-d_i)}
 F\big((x_i-d_i+d_{i-1})_i\big),\qquad d_i\in\{0,1\}.
 \tag{SI1}
$$
Here $0^0=1$. For $s\in[0,1]$ each occupied site independently sends one customer right with probability $s$, simultaneously. Outside this interval the weights in (SI1) can have either sign. On the integer line $T_s$ acts on bounded functions of finitely many counts using only the finitely many relevant choices. It then has a bound depending on the size of the support and $s$. Write $P_p$ also for the infinite geometric update, using the almost sure resets.

**Theorem SI, proved.** On each such ring,
$$
 P_p^{-1}=T_{-p/m}.
 \tag{SI2}
$$
On the integer line $P_p T_{-p/m} F=F$ for every bounded cylinder test. Consequently for the stationary count law of [CQ](clock.md), or on the ring for the stationary law in [CR](ring.md),
$$
 E T_1 F=E T_{-p/m} F.
 \tag{SI3}
$$
The infinite-law assertion uses the hypotheses of CQ. These include the fair Bernoulli example justified in Step 2 below.

For $p=m=1/2$ put $B_n=\sum_{i=1}^n x_i$. For every bounded real function $\phi$ on the integers,
$$
 E[z_0\phi(B_n)]=E[z_n\phi(B_n-1)]\qquad(n\geq1)
 \tag{SI4}
$$
on the line, and for $1\leq n<M$ on a ring. In particular $P(x_1=r+1)=P(z_0=1,x_1=r)$ for $r\geq0$.

Form a binary string by placing $x_i$ ones immediately before the zero representing site $i$, in increasing order of $i$. Condition the counts on $z_0=1$ and mark the pair $10$ ending at the zero of site zero. In this conditional law let $U_l$ count ones in the first $l$ symbols strictly to the right of the marked pair, and $V_l$ count ones in the first $l$ symbols strictly to its left. For fair Bernoulli service on the line,
$$
 U_l\ \overset{\rm law}= V_l\qquad(l\geq 1).
 \tag{SI5}
$$
This is equality for each fixed length. No independence or equality of the joint laws over lengths is assumed.

Formula (SI2) follows by cancellation of the geometric flow weights in [CR, Step 1](ring.md) against the simultaneous moves. At $p=1/2$ the cancellation in (SI3) also removes the quadratic term at the endpoints of any one interval. This gives (SI4), and recoding the counts gives (SI5). The recoding is the usual one for the totally asymmetric exclusion process in terms of gaps. A simultaneous move of a customer swaps $10$ to $01$.

![A pair and the words on either side](pair.svg)

The vertical ticks above zeros show the corresponding station indices. In the example the left four symbols and the right four symbols contain two and three customers. The counts in (SI5) need only agree in law.

## Step 1, proved. The inverse

Fix $x,y$ on the ring with mass $k$. For the first update write $h_i$ for the nonnegative geometric flow from $i$ to $i+1$ and $u_i=x_i+h_{i-1}-h_i$. For each admissible flow giving $u\geq0$, the probability of this flow is $m^{o(u)}p^{\sum h_i}$, where $o(u)$ is the number of positive coordinates. Indeed the geometric capacity is exactly $h_i$ if $u_i>0$ and at least $h_i$ if $u_i=0$. The flows are disjoint outcomes by [CR, Step 1](ring.md). For the subsequent $T_{-p/m}$ the weight of any chosen vector $d\leq\mathbf1_{\{u>0\}}$ is $m^{-o(u)}(-p)^{\sum d_i}$ since $1+p/m=1/m$.

Group the terms leading to $y$ by $f=h+d$, so $y_i=x_i+f_{i-1}-f_i$. Given $f$ the available vectors $d$ have independent binary choices subject to
$$
 d_i\leq f_i,\qquad d_i\leq y_{i+1}.
$$
Indeed $h=f-d$ must be nonnegative, and $u_i=y_i+d_i-d_{i-1}$ must be at least $d_i$. These conditions suffice. The combined weight is $p^{\sum_i f_i}(-1)^{\sum_i d_i}$. The sums are absolutely convergent since there are at most $2^M$ choices for $d$ at each $f$ and $\sum_{f\geq0}p^{\sum f_i}<\infty$.

If some $f_i>0$ then for some such index also $y_{i+1}>0$. Otherwise at a positive flow entering a zero of $y$ the next flow is at least the entering flow. Continuing around the ring would force $y$ to be identically zero. Thus every nonzero $f$ gives zero after summing over $d$. The all-zero vector occurs only for $x=y$ and contributes one. This proves $P_p T_{-p/m}=I$ and hence (SI2) by finite dimensionality.

On the line fix a configuration and a bounded cylinder $F$. Take rings matching the configuration on larger and larger intervals about its support, inserting positive mass outside those intervals if needed. For the geometric update, a zero capacity to the left of the support of $T_{-p/m}F$ and inside the matching interval ensures that the ring and line evaluations agree under common capacities. The exceptional probability tends to zero and $T_{-p/m}F$ is bounded. Passing to the limit gives the asserted line identity. Since the count update is $T_1 P_p$ by [CQ, (CQ8)](clock.md), test its stationarity on $T_{-p/m}F$ to get (SI3).

## Step 2, proved. An admissible fair Bernoulli example

Set $p=1/2$ for the rest of the proof. Here the top mass is strictly below the directed site threshold. To see this, at site parameter $w$, from one open site the expected number of distinct open sites reachable in two steps using open vertices is
$$
 4w^2-w^3.
$$
The two paths to the middle site have three distinct vertices after the initial one. A union bound on the descendants from each site on the preceding even level gives an expected size at level $2l$ at most $(4w^2-w^3)^l$ conditional on the initial site being open. At $w=1/2$ the base is $7/8$, so the bound excludes infinite paths also on an open interval about $1/2$.

Take $t$ the greatest maximizer of $g(s,1-s)+(s-1/2)^2$. As after [CQ, (CQ4)](clock.md), [01, (M5)](../../main/results/01-moments/proof.md) gives interior maximizers and the supporting parabola with the differentiability input there gives strict support with quadratic deficit. The same moment and point-to-point inputs apply to this bounded law. The clock construction of CQ extends to this parameter. Indeed Step 1 there uses only positive axis means and finite moments, Step 2 uses the strict service drift and $p^r\to0$ for the fresh capacity reset, and Steps 3 and 4 use the same moment and shape hypotheses. Strict service drift on each axis follows from strict support evaluated at the corresponding endpoint of the shape simplex. Thus (CQ2), (CQ3) and the conditional transfer (CQ4) hold. This choice of $t$ pertains to the fair Bernoulli shape, which may differ from the example at $p=3/4$.

## Step 3, proved. One block and a recoding

Under (SI1) the total $B_n$ changes by $d_0-d_n$. Thus $T_s\Phi(B_n)$ is a polynomial in $s$ of degree at most two for each bounded $\Phi$. Its linear coefficient is
$$
 z_0[\Phi(B_n+1)-\Phi(B_n)]-z_n[\Phi(B_n)-\Phi(B_n-1)] .
$$
Since $-p/m=-1$, (SI3) shows that the expectation of this coefficient vanishes. Every finitely supported $\phi$ is the forward difference of some bounded $\Phi$, so (SI4) follows first for finitely supported tests and then by dominated convergence.

In particular the conditioning in (SI5) has positive probability, since $E x_0=\beta>0$. Let $D_n^+$ count the ones encountered after the marked pair and before the $n$th zero on its right. Let $D_n^-$ count the ones encountered before the marked pair when reading backwards up to the $n$th zero on its left. There are infinitely many station zeros in each direction. On the conditioning event $D_n^+=B_n$ and $D_n^-=\sum_{i=1-n}^0 x_i-1$. A station shift in the right side of (SI4) proves equality in law of $D_n^+$ and $D_n^-$. For $1\leq n\leq l$ the event $U_l\leq l-n$ is precisely $D_n^+\leq l-n$, since the $n$th zero is at distance $n+D_n^+$ into the word. The same statement holds for $V_l,D_n^-$. This proves (SI5).

## Step 4, proved. A nonzero cubic term

For a direct test, take $F(x)=\exp(\mathrm i t(x_1-x_2))$ on the line in the fair example, with real $t$. The cubic coefficient of $E T_s F$ is exactly
$$
 (e^{\mathrm i t}-1)^2(e^{-2\mathrm i t}-1)
 E[F(x)z_0z_1z_2].
$$
This follows by expanding the conditional product for $d_0,d_1,d_2$. The expectation tends as $t\to0$ to $P(x_0,x_1,x_2>0)>0$. Indeed the counts have limiting density $\beta>0$ to the left, by the spatial averages in [CN, Step 1](noise.md) and the ergodic theorem. The proof of these averages uses only the clock bias and unit moments, valid at $p=1/2$ by Step 2. The simultaneous moves change each interval total by at most one. After those moves there is a finite interval $[-b,0]$ with at least three customers. With positive conditional probability the geometric pass sends at least three available customers up to site zero, including those already there. It suffices to take capacities at least three on $[-b,-1]$. At sites $0,1,2$ prescribe capacities $2,1,0$ to leave a positive count at each. Stationarity gives the required probability. Thus the cubic coefficient is nonzero for small nonzero $t$, so (SI3) does not make the expected linear coefficient vanish for all tests of two adjacent blocks.

## Remaining estimate

For multiple disjoint blocks with different coefficients the cubic contribution to (SI3) can survive. The one-block identity does not estimate the variance of $B_n$ or establish a functional limit. The missing statement for the fair Bernoulli example is still a positive-variance spatial functional limit for $B_n-\beta n$, or a failure for the original horizontal Busemann process.
