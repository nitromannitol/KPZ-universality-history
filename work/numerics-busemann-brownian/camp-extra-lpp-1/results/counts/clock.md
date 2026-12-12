# A stationary queue of integer counts for Bernoulli vertices

Let the vertex weight be zero with probability $p\in(1/2,1)$ and one otherwise. Use [TP, (TP1)](../transport/proof.md) and its cocycle assumptions with $\mu=(\mu_1,\mu_2)$. Assume integer increments, all finite moments of unit increments, and forward-quadrant measurability of the outgoing increments. These assumptions apply to the stationary point-to-point limit at the strictly supported direction specified below. Put
$$
 \beta=\mu_2/\mu_1,\qquad v=\frac{1-t}{t+\beta(1-t)},\qquad
 T_{j,k}=B((-k,-j),0),\qquad
 N_j(s)=\max\{k\in\mathbb Z:T_{j,k}\leq s\}.
$$
The customer index $k$, station index $j$ and clock time $s$ are integers. The cocycle increases in $j$ and $k$ and satisfies
$$
 T_{j,k}=W_{j,k}+\max(T_{j,k-1},T_{j-1,k}),\qquad W_{j,k}=W_{(-k,-j)} .
 \tag{CQ1}
$$
In this note increasing permits equality. The two means are positive by (TP1) on the axes. Thus the maxima defining $N$ are finite by the line ergodic theorem. Let $I=T_{0,1}$. On the field with an extra integer $s$ define the probability measure
$$
 \overline{\mathbb E} f=\frac1{\mu_1}\mathbb E\sum_{s=0}^{I-1} f(W,s).
 \tag{CQ2}
$$
Under (CQ2), $N_0(s)=0$. Write
$$
 L_j(u)=N_{j-1}(s+u)-N_j(s+u),\qquad
 A_j(u)=N_j(s+u)-N_j(s+u-1).
$$
Thus $L_j(u)$ is the number waiting or in service just after clock time $s+u$, and $A_j(u)$ counts departures at that time.

**Theorem CQ, parts 1–2 proved and part 3 conditional.** Under (CQ2) the following statements hold.

1. The joint process of nonnegative counts $(L_j(u),A_j(u))$ is stationary under station and time shifts. The means are $\overline{\mathbb E}L_j(u)=\beta$ and $\overline{\mathbb E}A_j(u)=1/\mu_1$.
2. Conditional on the count history up to time $u-1$, the new counts have the following law. Use independent fresh $G_j$ with $\mathbb P(G_j=r)=(1-p)p^r$ for $r\geq0$. In increasing station order set
$$
 \begin{aligned}
 n&=L_j(u-1),\qquad a=A_{j-1}(u),\qquad z=\mathbf1_{\{n>0\}},\\
 d&=A_j(u)=z+\min(G_j,n-z+a),\\
 L_j(u)&=n+a-d .
 \end{aligned}
 \tag{CQ3}
$$
The recursion has a unique interpretation without a first station on $\mathbb Z$.
3. Define $S_0=0$ and $S_j-S_{j-1}=L_j(0)-\beta$ for all $j\in\mathbb Z$. If under (CQ2) the polygonal interpolation of $S_j/\sqrt n$ at $j/n$ converges on $[0,1]$ to Brownian motion of variance parameter $s_L^2$, then under the original weight law
$$
 \frac{B(0,\lfloor nr\rfloor e_1)-\mu_1\lfloor nr\rfloor}{\sqrt n}
 \ \Longrightarrow\ \mu_1\sqrt v\,s_L W(r)\qquad\text{in }D[0,1]
 \tag{CQ4}
$$
for standard Brownian motion $W$ and $s_L\geq0$.

The fixed example $p=3/4$ is nonconstant and outside the affine exponential and geometric families. The top mass is subcritical since the union bound over $2^n$ paths gives no infinite open path for every parameter below $1/2$. For this law one can take the least maximizer of $g(t,1-t)+(t-1/2)^2$. Indeed the near-axis expansion in [01, (M5)](../../main/results/01-moments/proof.md) puts every maximizer in the interior, and the supporting-parabola argument gives (TP1) with quadratic deficit using differentiability as in [01, Corollary 2](../../main/results/01-moments/proof.md). This uses [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1) for differentiability and [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 3.1](https://arxiv.org/pdf/1510.00859v2) for point-to-point identification as recorded there. A point-to-point limit of integer differences has integer values and forward-quadrant measurability. Unit moments are from [01, Theorem 1](../../main/results/01-moments/proof.md). The question here is the limit of the spatial partial sums in part 3.

![A single clock tick at a station](tick.svg)

There are three old customers and two new ones in this example. One old service finishes at the tick, two more customers finish immediately, and two remain.

## Step 1, proved. Stationarity and the two means

For each bounded test of the full count array one may replace $[0,I)$ in (CQ2) by the integer times in $[T_{l,0},T_{l,1})$ at any fixed station $l$. Indeed the change in the unnormalized sum is the sum from $T_{0,1}$ to $T_{l,1}$ minus the sum from $T_{0,0}$ to $T_{l,0}$, using signed half-open intervals. These two new sums are integrable since their lengths have finite expectation. Their expectations coincide by shifting customer indices by one, subtracting $T_{0,1}$ from all times and translating the test times by the same amount. Additive shifts of customer numbers cancel from the count array. This proves the replacement. Now shift station indices and reanchor the heights by subtracting $T_{l,0}$ to get stationarity in $j$. For stationarity in $u$, move the test time ahead by one in (CQ2). The difference consists of the two endpoint terms, again equal in expectation by the customer translation.

For the mean queue length use
$$
 N_0(s)-N_1(s)=\sum_{k\in\mathbb Z}\mathbf1_{\{T_{0,k}\leq s<T_{1,k}\}} .
$$
After summing over $[0,I)$ and translating each customer $k$ to zero, the expected total becomes
$$
 \sum_{r\in\mathbb Z}\mathbb E\,\#\big([T_{0,r},T_{0,r+1})\cap[0,T_{1,0})\cap\mathbb Z\big)
 =\mathbb E T_{1,0}=\mu_2 .
$$
The intervals partition the integer line, with empty intervals permitted. Similarly the expected total number of departures from station zero at times in $[0,I)$ is
$$
 \sum_k\mathbb P(T_{0,k}\in[0,I))=\sum_r\mathbb P(0\in[T_{0,r},T_{0,r+1}))=1 .
$$
Division by $\mu_1$ proves part 1.

## Step 2, proved. Fresh services at a clock tick

First work through finitely many stations following a fixed station $l$, using the sampling interval $[T_{l,0},T_{l,1})$ and the time origin $T_{l,0}$. The input schedule at station $l$ relative to that origin and the sampling interval then depend only on weights at stations $j\leq l$, by quadrant measurability. All later service rows retain their independent product laws.

The schedule in each subsequent row is obtained causally from its input and its own service row. To verify this without an initial customer, let $Y_{j,k}=T_{j,k}-T_{j-1,k}$ and $a_{j,k}=T_{j-1,k}-T_{j-1,k-1}$. The recursion is $Y_{j,k}=W_{j,k}+(Y_{j,k-1}-a_{j,k})^+$. The negative mean $\mathbb EW-\mu_1<0$ gives the past supremum representation by iteration as in [RN, Step 1](../stationary/renewal.md), using the ergodic theorem for the stationary inputs and stationarity and almost sure finiteness of $Y_{j,k}$. In particular the entire schedule up to customer $k$ uses no services later than $k$ in this row. These almost sure identities also hold with the length bias.

Fix the present tick $b$ in this clock. Given the entire input schedule to a row, its departure history through $b-1$ determines $k=N_j(b-1)$ and all completion times through that customer. If there are $n>0$ old customers in the queue, customer $k+1$ has already arrived. Its service began at $\max(T_{j,k},T_{j-1,k+1})\leq b-1$ and has not ended by $b-1$. Since service lasts zero or one tick, it began at $b-1$ and ends at $b$. Thus one definite departure occurs. If $n=0$, customer $k+1$ has not yet arrived by $b-1$, and no service for it has been tested. In either case the next $n-z+a$ available customers can continue to depart at $b$ precisely during the initial run of zero services. All these untested variables retain their original independent laws. Formally, for fixed $k$ the event specifying the past completions and the last index $k$ depends only on services through $k$ when the next arrival is later than $b-1$, and only through $k+1$ otherwise. This follows by the past representation and testing the next completion. Disjointly summing over $k$ justifies the fresh run law at the random boundary. The number of zero services before the next one has the distribution of $G_j$ in (CQ3).

For several rows the same conditional computation is valid in increasing order. Given the input from row $l$, the probability law of the histories through $b-1$ is obtained by successively generating each such history conditional only on the preceding history through $b-1$. A later arrival cannot affect earlier departures by (CQ1). Conditional on the preceding history, an independent later service row therefore supplies no further information about the untested part of the preceding service row through its own history at $b-1$. Equivalently, disintegrate the finite sequence of row kernels for histories through $b$ into the kernel for the history through $b-1$ and the just computed last-tick kernel. The former kernel is independent of the input at $b$, so all the former kernels may be applied first. The conditional last-tick kernels are then (CQ3) with the incoming batch at $l$ prescribed.

For the infinite system, $G_j=0$ forces $d=z$ regardless of $a$. Almost surely every finite set of stations has such a reset strictly to its left. Thus for fixed old counts the law of the new variables on a finite station interval as computed from any prescribed upstream input has dependence on that input bounded in total variation by $p^r$ when there are $r$ intervening stations, by the common-$G$ coupling. Test against a bounded cylinder of the past counts and a bounded cylinder of the new counts. Choose $l$ below all their indices, use Step 1 to root the sampling at $l$, and apply the finite-row calculation. The error in replacing the prescribed upstream input by the infinite recursion tends to zero as $l\to-\infty$. The infinite recursion is a measurable function of the old queues and the fresh $G$'s by the reset property. Exhausting the past cylinders proves part 2, also for ticks other than zero by time stationarity.

## Step 3, conditional on the spatial functional limit. Inversion to deterministic points

For $J>0$ fixed, the asserted convergence of the spatial sums extends to $[-J,J]$ with a two-sided Brownian limit by stationarity, translating an enlarged interval and subtracting its value at the translated origin. The identity $N_0(s)=0$ gives
$$
 S_j=-N_j(s)-\beta j .
$$
For each fixed real $c$ put $u=\lfloor c\sqrt n\rfloor$. We claim
$$
 \max_{|j|\leq Jn}\left| N_j(s+u)-N_j(s)-u/\mu_1\right|
 =o_{\overline{\mathbb P}}(\sqrt n).
 \tag{CQ5}
$$
At station zero the line ergodic theorem for $T_{0,k}$ and inversion of a monotone sequence give $N_0(s+u)/u\to 1/\mu_1$ almost surely for $u\to\pm\infty$. This assertion holds after biasing by $I$, and $s$ is finite. Stationarity of the departure counts in $j$ gives the required convergence in probability at each deterministic station sequence, with the case $c=0$ immediate. At either of the two clock times, the process given by $N_j$ minus its value at station zero plus $\beta j$ is tight in space after division by $\sqrt n$, by part 1 and the spatial hypothesis. Hence the difference has a tight modulus of continuity. Using a finite mesh proves (CQ5). Monotonicity in $u$ and another finite mesh in $c$ extend (CQ5) to a maximum over all integers $|u|\leq M\sqrt n$ for each fixed $M$.

Put $k_j=\lfloor-\beta j\rfloor$. Then $k_j-N_j(s)=S_j+O(1)$, uniformly in $j$. With probability arbitrarily near one, these differences have maximum absolute value at most $M\sqrt n/(2\mu_1)$ for a sufficiently large fixed $M$, by the spatial tightness. Use (CQ5) at the integer times around $\mu_1(k_j-N_j(s))\pm\epsilon\sqrt n$. Since $T_{j,k_j}\leq s+u$ is equivalent to $k_j\leq N_j(s+u)$, this gives
$$
 \max_{|j|\leq Jn}|T_{j,k_j}-s-\mu_1 S_j|
 =o_{\overline{\mathbb P}}(\sqrt n).
 \tag{CQ6}
$$
To spell out the rounding, on the event of error at most $\epsilon\sqrt n/(2\mu_1)$ in (CQ5), the floor of the lower time gives a count strictly below $k_j$ and the ceiling of the upper time gives a count at least $k_j$. The times fit in the tested range after choosing $M>2\epsilon+2$. The $O(1)$ error in $k_j-N_j(s)$ is harmless.

## Step 4, conditional on the spatial functional limit. Removing the clock bias

The integer time $s$ divided by $\sqrt n$ tends to zero in probability. The centered deterministic-line variables $T_{j,k_j}-\mu_1 k_j-\mu_2 j$ differ from $T_{j,k_j}$ by bounded amounts. Thus (CQ6) gives their two-sided Brownian limit with variance parameter $\mu_1^2 s_L^2$ under the biased weight law with density $I/\mu_1$.

We verify that the limit is the same under the original law. Write $F_n$ for a fixed bounded Lipschitz test on the scaled polygonal path of these centered deterministic-line variables over $[-J,J]$. Shifting the weights by a fixed number $b$ of customers and reanchoring changes this path by a quantity tending to zero in probability in supremum norm under the original law. Indeed at each station it costs a sum of $|b|$ horizontal increments and a common anchoring term, divided by $\sqrt n$. The union bound over $O_J(n)$ stations tends to zero by a unit moment of order greater than two. Hence for $I_b=T_{0,b+1}-T_{0,b}$ one has $\mathbb E[(I_b-I)F_n]\to0$, by stationarity, boundedness of the tests and integrability of $I$. Average over $0\leq b<B$, take $n\to\infty$ at fixed $B$, and then use $B^{-1}\sum_{b=0}^{B-1}I_b\to\mu_1$ in $L^1$ by ergodicity. Thus
$$
 \overline{\mathbb E} F_n-\mathbb E F_n\longrightarrow 0 .
$$
This removes the bias even though $I$ can vanish.

In the notation of [Corollary TO](../transport/oblique.md) the centered deterministic-line variable is $-C(0,-z_0(j))$. The points $-z_0(j)$ and $z_0(-j)$ differ by at most one horizontal step, negligible uniformly on the scaled interval by the same unit moment argument. Simultaneous sign and parameter reversal preserves two-sided Brownian law. Corollary TO now gives (CQ4).

## Consequences for computing the stationary measure

Proved. For fixed old occupation $n$ and incoming batch $a$ let $m=n+a-d$. The local law is zero unless $m,d\geq0$ and $d\geq\mathbf1_{\{n>0\}}$. On that support it is
$$
 \mathbb P(m,d\mid n,a)=(1-p)^{\mathbf1_{\{m>0\}}}p^{d-\mathbf1_{\{n>0\}}}.
 \tag{CQ7}
$$
If $R_j=(L_j(u-1)-1)^+$ and $Z_j=\mathbf1_{\{L_j(u-1)>0\}}$, then (CQ3) can also be written by defining $H_j=A_j(u)-Z_j$ as
$$
 H_j=\min(G_j,R_j+Z_{j-1}+H_{j-1}),\qquad
 L_j(u)=R_j+Z_{j-1}+H_{j-1}-H_j .
 \tag{CQ8}
$$
In words, first move one unit from each occupied station to the next, simultaneously. Then pass up to a geometric capacity out of each station after taking account of its new incoming units from the left. Formula (CQ7) is obtained by testing whether $G_j$ stops before the available batch is exhausted. Formula (CQ8) follows by substitution. Neither operation alone describes the stationary process.

Open. For $p=3/4$ at the stated direction, it remains to prove or disprove the nondegenerate spatial functional limit in part 3. A finite-range dependence claim does not follow from the one-tick resets, which do not erase the old queue lengths.
