# A test with one-sided maxima

Take the independent uniform weights on $[0,1]$, the selected direction $t=t_*$ of [01, Corollary 2](../../results/01-moments/proof.md), and the notation [in (AV1)](equivalence.md). Write $H_i=-S_i$. All statements have author status pending checks. These arguments also apply under [(AB1)](boxes.md) with $t\leq1/2$.

**Theorem 1.** Proved. There exist constants $\lambda,c>0$ such that for every nonempty finite deterministic set of integers $I$ and any positive deterministic numbers $a_i$, with
$$
 p_i=\frac{a_i e^{\lambda H_i}}{\sum_{j\in I}a_j e^{\lambda H_j}},
$$
one has
$$
 \mathbb E\sum_{i\in I}p_i^2\geq c.
\tag{LR1}
$$
The same inequality holds conditionally on $I,(a_i)$ when these are random and independent of the profile.

For $\delta>0$ define
$$
 L_\delta=\left(\sum_{k\geq0}e^{\lambda(H_{-k}-\delta k)}\right)^{-1},
 \qquad
 R_\delta=\left(\sum_{k\geq0}e^{\lambda(H_k-\delta k)}\right)^{-1}.
\tag{LR2}
$$
Then $\mathbb E L_\delta,\mathbb E R_\delta\leq\lambda\delta$. There is a constant $C_1$ such that for every integer $N\geq1$ and $0<\delta\leq1$ satisfying $\delta\geq C_1\sqrt{v(N)}/N$,
$$
 \mathbb E[L_\delta R_\delta]\geq
 \frac{c\delta}{h(N)+\sqrt{v(N)}} .
\tag{LR3}
$$
The constants in (LR1) and (LR3) may differ.

**Corollary 2.** Conditional on $v(N)\leq C_0 N$ for all $N\geq1$. We have $\mathbb E[L_\delta R_\delta]\geq c'\delta^2$ for all $0<\delta\leq1$, and
$$
 \frac{\mathbb E[L_{\delta_N}R_{\delta_N}]}{\delta_N^2}
   \geq c'\sqrt{N/v(N)},\qquad
 \delta_N=C_1\sqrt{v(N)}/N
\tag{LR4}
$$
for every sufficiently large $N$. Hence the single upper bound
$$
 \mathbb E[L_\delta R_\delta]\leq C_2\delta^2
    \qquad(0<\delta\leq1)
\tag{LR5}
$$
would imply $\inf_N v(N)/N>0$ under the stated upper variance hypothesis. For (LR5) it would suffice to have $\mathbb E[L_\delta R_\delta]\leq C_3\mathbb E L_\delta\,\mathbb E R_\delta$. Neither upper bound on this product is established.

Here (LR1) uses the positive drift of an exponential average after one fresh row whenever each site carries little weight. With the deterministic penalty $\delta |i|$ the maximizing sites in this average must lie in a controlled interval with high probability. Each two-sided normalized exponential weight is dominated by each of its two one-sided counterparts. Summing their products gives (LR3).

## Proof

**Step 1. A bound from a fresh row, proved.** The symmetry of $f$ gives $t_*\leq1/2$ by its choice as smallest maximizer. Thus $\mu_2=f(t)-t f'(t)\leq f(t)<1$. Indeed $f'(t)\geq0$ by symmetry and concavity, and for any path of $n$ steps
$$
 \mathbb P\left\{\sum_{z\in P\text{ except last}}\omega_z\geq15n/16\right\}
 \leq e^{n/2}8^{-n}
$$
by the exponential moment at $-8$ of $1-\omega_z$. Summing over at most $2^n$ paths from the origin and using the shape limit proves $f(t)\leq15/16$. The direction and stationary cocycle properties used below are as in [01](../../results/01-moments/proof.md), with differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf).

Take the profile on row zero and an independent row of fresh weights $W_i=\omega_{(i,-1)}$. The heights one row lower, still relative to the initial anchor on row zero, are
$$
 F_i=B((i,-1),0)+\mu_1 i-\mu_2
 \ \geq\ H_i+W_i-\mu_2
$$
by additivity and recovery. They are centered and $(F_i-F_0)_i$ has the law of $(H_i)_i$. Thus for every $\lambda>0$ and the finite sum in the theorem,
$$
 0=\mathbb E\log\frac{\sum_i a_i e^{\lambda F_i}}
                           {\sum_i a_i e^{\lambda H_i}}
   \geq\mathbb E\log\sum_i p_i e^{\lambda(W_i-\mu_2)} .
$$
Choose a fixed $\lambda$ sufficiently large that $d=\mathbb E e^{\lambda(W_i-\mu_2)}>1$. This is possible since $\mu_2<1$. Conditional on the profile, the weighted sum on the right has mean $d$ and variance $\operatorname{Var}(e^{\lambda(W_i-\mu_2)})\sum_i p_i^2$. It lies in a fixed compact subinterval of $(0,\infty)$. Taylor's inequality for the logarithm therefore bounds the conditional expectation below by $\log d-C\sum_i p_i^2$. This proves (LR1).

**Step 2. One-sided expectations, proved.** Horizontal ergodicity gives $H_i/i\to0$ almost surely at both ends. Both sums in (LR2) are finite almost surely. Write $L_{\delta,i},R_{\delta,i}$ for their translated reciprocals, with $H_{i\pm k}-H_i$ in place of $H_{\pm k}$. Then
$$
 -\log(1-L_{\delta,i})=\lambda(H_i-H_{i-1}+\delta)
     +\log L_{\delta,i-1}-\log L_{\delta,i}.
$$
The difference of the last two logarithms has integrable negative part by this equality. It has zero expectation and is integrable since they have the same law. In fact truncate both below at $-M$, use equality of positive and negative part expectations, and increase $M$ to infinity with both parts nondecreasing. Consequently $\mathbb E[-\log(1-L_\delta)]=\lambda\delta$. The analogous calculation with the other orientation gives the same identity for $R_\delta$. Use $x\leq-\log(1-x)$ on $[0,1)$ to conclude.

**Step 3. Confinement in terms of one variance, proved.** Write $V=\sqrt{v(N)}$, $D=h(N)+V$. There exist nonnegative random variables $P,Z$ on the upper profile with
$$
 H_i\leq P+Z |i|/N\quad(i\in\mathbb Z),\qquad
 \mathbb E P\leq C D,\qquad \mathbb E Z\leq C V .
\tag{LR6}
$$
This is an application of [the averaging argument of (EX13)](exact.md). Take the first dyadic height $m$ with $w_m\geq N$, where $w_m$ is defined by [(AB2)](boxes.md). Existence and $w_m\leq C N$ follow from (IN1), (IN2), (IN4) of [the mean costs](../sign/intrinsic.md) as in [Step 5 of (AV3)](equivalence.md). By (AV2) and subadditivity $C_m\leq C h(N)$.

Evolve the profile through the preceding $m$ rows and take the conditional expectations $q_i$ of the centered lower heights given the profile as in (AV4), with upper anchor zero. For $N$ consecutive displacements $j$ of cost at most $2 C_m$ we have $H_i\leq q_{i-j}+2C_m$. Write $J$ for the interval of $N$ columns $-j$. For $l\in J$ set
$$
 Z_l=\sup_{p\in\mathbb Z\setminus\{0\}} |q_{l+pN}-q_l|/|p|,
 \qquad Z=N^{-1}\sum_{l\in J} Z_l .
$$
The differences over consecutive periods are stationary and have second moment at most $V^2$ by conditional Jensen. The stationary maximal inequality on the squares and Cauchy–Schwarz bound $\mathbb P(Z_l>u)$ by $\min(1,2V^2/u^2)$, using both signs. Thus $\mathbb E Z\leq C V$. Average the bounds on $H_i$ over $j$ and reduce each $i-j$ to $J$ modulo $N$. Every $l\in J$ occurs once with a shift of at most $1+|i|/N$ periods. This gives (LR6) with
$$
 P=2 C_m+Z+N^{-1}\sum_{l\in J} q_l ,
$$
nonnegative by taking $i=0$ and of expectation at most $C D$ by centering.

**Step 4. Summing the two-sided test, proved.** Put
$$
 p_i=\frac{e^{\lambda(H_i-\delta|i|)}}{\sum_{j\in\mathbb Z} e^{\lambda(H_j-\delta|j|)}} .
$$
The denominator is finite by ergodicity, and (LR1) holds over all integers by increasing finite intervals and bounded convergence. Fix a sufficiently large constant $K$. By (LR6), if $\delta\geq C_1 V/N$ with $C_1$ sufficiently large, the event
$$
 P\leq K D,\qquad Z\leq\delta N/2
$$
has probability at least $1-c/4$ for $c$ in (LR1).
On this event, for $|i|>M=\lceil 4 K D/\delta\rceil$ one has $p_i\leq e^{-\lambda K D}$ since the denominator includes the term one. Therefore the sum of $p_i^2$ outside this interval is at most $e^{-\lambda K D}$ there. Since $D\geq h(1)>0$ we can choose $K$ large enough to make this at most $c/4$. As the total sum of squares never exceeds one,
$$
 \sum_{|i|\leq M}\mathbb E p_i^2\geq c/2.
$$
By $|i\pm k|-|i|\leq k$ for all $k\geq0$, each $p_i$ is bounded by both $L_{\delta,i}$ and $R_{\delta,i}$. Thus $(2M+1)\mathbb E[L_\delta R_\delta]\geq c/2$. Since $\delta\leq1$ and $D\geq h(1)$, this proves (LR3).

**Step 5. The implication, proved under the upper variance hypothesis.** If $v(N)\leq C_0 N$ globally then (AV3) gives $D\leq C\sqrt N$. For any $0<\delta\leq1$ apply (LR3) with $N=\lceil C_1^2 C_0/\delta^2\rceil$ to get the lower bound $c'\delta^2$. For each large $N$, $0<\delta_N\leq1$, so applying (LR3) directly gives (LR4). This yields the variance lower bound under (LR5), since every remaining finite length has positive variance by the independent initial weight as in [02](../../results/02-variance/proof.md).

## What remains

The one-sided estimates treat each half of the profile separately. The missing estimate (LR5) concerns how often the two half-lines have large normalized weights at the same column. The result supplies a criterion for nondegeneracy under a variance upper bound. It does not establish the adjacent covariance target [05, (B4)](../../results/05-slab/proof.md).
