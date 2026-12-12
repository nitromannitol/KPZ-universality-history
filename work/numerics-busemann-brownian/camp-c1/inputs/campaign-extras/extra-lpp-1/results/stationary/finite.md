# Stationary rows with a finite hidden state space

Use the queue (RN1) of [Independent increments](renewal.md). Let the nonconstant nonnegative service $W$ have essential infimum zero, and let $M(s)=\mathbb E e^{sW}$. Assume $M$ is finite on $[0,s_+)$ for some $s_+>0$, possibly infinite, and tends to infinity as $s\uparrow s_+$. This includes every nonconstant bounded service with this normalization.

Let the stationary arrival process $(A_i)$ have integrable nonnegative coordinates of mean $\mu>\mathbb EW$. A **finite hidden Markov representation** consists of a finite irreducible stationary Markov chain $(Z_i)$ with transition matrix $P$ and stationary row vector $\pi$, and a nonnegative measure $P_{ab}(dx)$ on $[0,\infty)$ of mass $P_{ab}$ on each transition. Given the chain, the emissions $A_i$ are independent with law $P_{ab}(dx)/P_{ab}$ on transitions $Z_{i-1}=a,Z_i=b$ of positive probability. All services are i.i.d. and independent of the arrivals. The queue state $Y$ in (RN1) is stationary.

**Theorem FM, proved.** If $(A_i)$ has a finite hidden Markov representation and the entire sequence $(D_i)$ has the law of $(A_i)$, then $(A_i)$ is i.i.d. and the service law is exponential or scaled geometric as in Proposition RN. In particular a nonconstant bounded service cannot have such a fixed point.

The proof below obtains a transform identity for the workload and the state, first at a small tilt for which the tilted inputs still give a stable queue. It then continues the identity to the first pole of the workload transform. At that pole the last services determine the departures under the tilt. The law of the tilted departure past remains uniformly dominated by the original law, which forces independence.

## Step 1, proved. A pole occurs at a finite positive tilt

Enlarge the arrival space with a representing chain independent of all services. The formula (RN2) and its proof of adaptation apply because the arrivals are stationary ergodic, and the services are independent of them. Indeed the finite irreducible chain with independent emissions and independent services is ergodic, including in the periodic case. One can use the strong law on successive excursions to a state, which gives the mean $\pi$ for the state occupations. For bounded functions of fixed blocks, splitting excursions into classes modulo a number larger than the block length gives the same strong law for block rewards, since the blocks begun during each excursion use at most that many later excursions. The limit of the time average is constant and equals the stationary expectation. Integrable variables follow by truncation and the ergodic theorem.

Let $P_s=(\int e^{-sx}P_{ab}(dx))_{a,b}$ have Perron eigenvalue $\lambda(s)$ and positive right eigenvector $r_s$, normalized by $\pi r_s=1$. These are real analytic at each $s>0$, since the matrix entries are analytic and the Perron eigenvalue is simple. At zero they are continuous, $\lambda(0)=1$, $r_0=\mathbf1$, and $\lambda'(0+)=-\mu$ by differentiating the simple eigenvalue. Consequently $M(s)\lambda(s)<1$ at all sufficiently small $s>0$.

If $s_+<\infty$, then $\lambda(s_+)>0$. If $s_+=\infty$, we give a lower bound on $\lambda(s)$ using the fixed point. Choose $d>0$ such that $\mathbb P(W\geq4d)>0$. For every $n\geq1$,
$$
 \mathbb P\left(\sum_{i=1}^n A_i\leq nd\right)>0 .
 \tag{FM1}
$$
To see this, iterate the stationary row map through $l$ independent service rows. In row $j$ let $A_i^{j-1}$ denote the input, $A_i^j$ the output and $Y_i^j$ the queue state. The upper row has $A_i^0=A_i$. The map is well defined by (RN2) on the past, and each output has the original law by induction. Set $H_i^0=\sum_{k=1}^i A_k$ for $0\leq i\leq n$, and $H_i^j=H_i^{j-1}+Y_i^j$. Then
$$
 H_i^j-H_{i-1}^j=A_i^j,\qquad H_i^j=W_i^j+\max(H_i^{j-1},H_{i-1}^j)\quad (i\geq1).
$$
Choose $l$ so large that $H_n^0\leq 3ld$ with positive probability. Independently require $W_i^j\leq d$ for $1\leq i\leq n$ and $W_0^j\geq4d$ for $1\leq j\leq l$. Each of these finitely many events has positive probability. Since $H_0^j\geq H_0^{j-1}+4d$, induction in the displayed recursion gives $H_i^j-H_0^j\leq id+\max(0,H_n^0-3jd)$. This proves (FM1).

On each admissible transition let $b_{ab}$ be the essential lower endpoint of its emission. By (FM1) there are paths of every length with sum of these endpoints at most $nd$. Some simple directed cycle has average endpoint at most $d$. Otherwise removing cycles leaves a path of bounded length, and the minimum simple cycle mean is strictly greater than $d$, contradicting those paths. Along that cycle every transition has positive probability of an emission at most $b_{ab}+d$. Multiplying the eigenvector inequalities on the cycle gives $\lambda(s)\geq c e^{-2ds}$, with $c>0$ the geometric mean of these transition masses. Hence $M(s)\lambda(s)\to\infty$ in this case as well.

Let $\theta\in(0,s_+)$ be the first positive solution of $M(s)\lambda(s)=1$. For $0<s<\theta$, the stationary supremum from (RN2) gives
$$
 \mathbb E e^{sY_0}\leq M(s)\sum_{k\geq0} M(s)^k\pi P_s^k\mathbf1<\infty .
 \tag{FM2}
$$
This uses the bound of a maximum of exponentials by their sum. In particular $L(s)=\mathbb E[e^{sY_0}r_s(Z_0)]$ is finite there. Splitting the update at $Y_{-1}=A_0$ gives
$$
 (1-M(s)\lambda(s))L(s)
 = M(s)\mathbb E\left[r_s(Z_0)
 (1-e^{s(Y_{-1}-A_0)})\mathbf1_{Y_{-1}<A_0}\right].
 \tag{FM3}
$$
The event in (FM3) has positive probability since $\mathbb ED_0=\mu>\mathbb EW$. Its right side has a strictly positive finite limit at $\theta$. Thus $L(s)\to\infty$ as $s\uparrow\theta$.

## Step 2, proved. A change of measure on the past

For a bounded Borel function $F$ of a fixed finite block ending at zero, write $F(D)$ and $F(A)$ for the two evaluations. For every $s\in(0,\theta)$ we claim
$$
 \frac{\mathbb E[F(D)e^{sY_0}r_s(Z_0)]}{L(s)}
 =\mathbb E[F(A) r_s(Z_0)] .
 \tag{FM4}
$$
For small positive $s$ define a new transition and emission kernel by
$$
 \widetilde P_{s,ab}(dx)=\frac{r_s(b)}{\lambda(s) r_s(a)} e^{-sx}P_{ab}(dx) .
$$
Its stationary mean emission exceeds $\mathbb EW$ for small enough $s$ by continuity and the strict gap at zero. The chain has the original transition support. Services are unchanged and independent. Denote by $\widetilde{\mathbb E}_{s,a,y}$ expectation for this process started at $Z_0=a,Y_0=y$. Conditioning on all variables through zero under the original law, one has
$$
 \lambda(s)^{-n}\mathbb E\left[e^{-s\sum_{i=1}^n D_i}\mid\text{past}\right]
 = e^{sY_0}r_s(Z_0)\,\widetilde{\mathbb E}_{s,Z_0,Y_0}
 \left[\frac{e^{-sY_n}}{r_s(Z_n)}\right].
 \tag{FM5}
$$
This uses $\sum D_i=\sum A_i+Y_n-Y_0$ and the telescoping ratios of $r_s$.

For each $a,y$ the Cesàro mean over $n$ of the expectation on the right tends to a constant $c_s>0$ independent of $a,y$. Indeed start a two-sided stationary tilted chain and queue and condition on $Z_0=a$, which has positive probability. The tilted queue is finite by negative drift as in Step 1. Its stationary time averages of $e^{-sY_n}/r_s(Z_n)$ converge almost surely to its positive expectation by ergodicity, since the queue is a measurable shift-covariant function of the past. Conditioning preserves this almost sure assertion. Replacing the initial queue by $y$ while keeping the future inputs and services leaves the queue unchanged after a finite random time by (RN2) and negative drift. The integrand is bounded by $1/\min_a r_s(a)$, which gives convergence of the Cesàro expectations.

Multiply (FM5) by $F(D)$ and take expectations and Cesàro means. The right side tends to $c_s\mathbb E[F(D)e^{sY_0}r_s(Z_0)]$ by (FM2). On the left use the fixed point in law, replacing $D$ throughout by $A$. Given the arrival past and state, the corresponding future transform is $r_s(Z_0)\widetilde{\mathbb E}_{s,Z_0}[1/r_s(Z_n)]$. Its Cesàro limit is $d_s r_s(Z_0)$ with $d_s>0$ independent of $Z_0$, by the same argument for the chain alone. Taking $F=1$ gives $c_s L(s)=d_s$ by normalization. This proves (FM4) for small positive $s$. The two sides are real analytic on $(0,\theta)$ by (FM2), local analyticity of the Perron vector and positivity of $L(s)$. The identity therefore holds throughout that interval.

## Step 3, proved. The tilted past becomes independent

Let $F(D)=\prod_{j=0}^{m-1} f_j(D_{-j})$ with real Borel $|f_j|\leq1$, $m\geq1$. In the numerator on the left of (FM4) replace the last pair $Y_0,D_0$ by $W_0+Y_{-1}-A_0,W_0$. This is exact when $Y_{-1}\geq A_0$. On the complement both exponential factors are bounded by $e^{sW_0}$, so the error in the expectation has magnitude at most $2M(s)\max_a r_s(a)$. After replacement, independence of $W_0$ and the eigenvector equation give
$$
 \lambda(s)\mathbb E[e^{sW} f_0(W)]\,
 \mathbb E\left[e^{sY_{-1}}r_s(Z_{-1})\prod_{j=1}^{m-1} f_j(D_{-j})\right].
$$
Each factor $\lambda(s)\mathbb E[e^{sW} f_j(W)]$ has magnitude at most $1$ for $0<s<\theta$. Iterating $m$ times and dividing by $L(s)$ gives a total error at most $2m M(s)\max_a r_s(a)/L(s)$, vanishing as $s\uparrow\theta$. Thus (FM4) gives
$$
 \mathbb E\left[r_\theta(Z_0)\prod_{j=0}^{m-1}f_j(A_{-j})\right]
 =\prod_{j=0}^{m-1}\frac{\mathbb E[e^{\theta W} f_j(W)]}{M(\theta)} .
 \tag{FM6}
$$
The arrival past under density $r_\theta(Z_0)$ is therefore i.i.d., with the displayed tilt of $W$. For every fixed cylinder function of that past, the time average towards negative infinity almost surely equals its original expectation by ergodicity, also under this density by absolute continuity. Under (FM6) it almost surely equals the product-law expectation. These agree for every cylinder function, so the original stationary process is i.i.d. Proposition RN now gives the classification.

## Range of the obstruction

For a lower bounded i.i.d. LPP law, subtract its essential infimum. If its moment generating function has the stated divergence and the stationary point-to-point horizontal increment has finite mean strictly above the service mean, then Step 4 of [RN](renewal.md) transfers this obstruction to an entire stationary row. An ergodic stationary hidden Markov output can always be represented using a single irreducible class of a finite chain if it has a finite stationary representation, by decomposing the stationary measure into closed classes and using extremality. Reading the row in reverse also preserves finite representability by reversing the stationary chain and keeping the corresponding transition emission laws. The proof places no prohibition on summable correlations or on a functional central limit theorem for an infinite state space.
