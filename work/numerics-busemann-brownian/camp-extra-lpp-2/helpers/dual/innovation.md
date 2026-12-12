# A natural innovation and the fresh column

Let $B$ be the fixed uniform cocycle of [01, Corollary 2](../../main/results/01-moments/proof.md) and write
$$
 H=(I_i)_{i\geq0},\quad I_i=B(ie_1,(i+1)e_1),\quad
 \mathcal H_1=\sigma(I_i:i\geq1),\quad
 \mathcal E=\sigma(\omega_{(i,j)}:i\geq1,\ j\geq0)\,.
$$
Let $X_k=B(e_1,e_1+ke_2)$ for $k\geq0$, and let $U_1,U_2,\ldots$ be independent uniform $[0,1]$ variables independent of $\mathcal E$. For $0<a<1$ put
$$
 \lambda_a(X)=\mathbb P\left(\sum_{i=1}^k U_i\leq X_k+a\text{ for all }k\geq1\,\middle|\, X\right)\,.
$$

## Theorem 1

Proved at the scope of [the near-axis estimate (DA1)](near-axis.md). For every $0<a<1$,
$$
 \mathbb E[\lambda_a(X)^{-1}]<\infty\,.
 \tag{DI1}
$$
Consequently, with $C_a=2(1+\sqrt{\mathbb E[\lambda_a(X)^{-1}]/(1-a)})$, for every square-integrable real function $F=f(H)$,
$$
 \|F-\mathbb E[F\mid\mathcal H_1]\|_1
 \leq C_a\,\|F-\mathbb E[F\mid\mathcal E]\|_2\,.
 \tag{DI2}
$$
The condition $a>0$ in (DI1) cannot be dropped.

The input profile $X$ is the sum of its own vertical site weights and nonnegative idle times. Small idle sums are unlikely by (DA1). To compare $X$ to an independent uniform walk we divide time into blocks of lengths $1,3,5,\ldots$ and require the sum on one block to be at most the preceding input block plus an allowance. Once the cumulative idle time has a lower bound, the allowance between consecutive blocks is larger than their fluctuation scale. Before that point the reciprocal cost grows subexponentially in elapsed time. The rare small-idle event and the reciprocal cost have opposite monotonicities in the site weights.

### Step 1. An estimate for one block, proved

Let $F_n(t)=\mathbb P(S_n\leq t)$ for a sum $S_n$ of $n\geq1$ independent uniforms on $[0,1]$. The distribution function is log-concave. Indeed $F_1$ has this property. For the induction write $G(x)=\int_{x-1}^x F_n(u)\,du$. On $x>0$,
$$
 \frac{G'(x)}{G(x)}
 =\frac{F_n(x)}{G(x)}-\frac{F_n(x-1)}{G(x)}\,.
$$
The first ratio is nonincreasing since $F_n(x-t)/F_n(x)$ is nondecreasing in $x$ for each $0\leq t\leq1$ by log-concavity. The second ratio is zero for $x\leq1$ and nondecreasing for $x>1$ by applying the same argument to $F_n(x-1+t)/F_n(x-1)$ with reversed monotonicity. Thus $G=F_{n+1}$ is log-concave.

For every $0<b\leq n$, $F_n(b)\geq(b/n)^n$ by bounding each uniform, and $F_n(S_n)$ is uniform. It follows that
$$
 \mathbb E\frac1{F_n(S_n+b)}\leq1+\log(1/F_n(b))\leq1+n\log(n/b)\,.
 \tag{DI3}
$$
Here we integrated the reciprocal of $\max\{F_n(b),F_n(S_n)\}$.

There are absolute positive $c,C$ such that if $0<b\leq n/2$ and $b^2/n\geq4$ then
$$
 \mathbb E\frac1{F_n(S_n+b)}
 \leq1+C[1+n\log(n/b)]\exp(-c b^2/n)\,.
 \tag{DI4}
$$
For $S_n\geq(n-b)/2$, the inverse is at most $(1-e^{-b^2/(2n)})^{-1}$ by Hoeffding's inequality. For $0<S_n<(n-b)/2$ use log-concavity and the upper and lower tails at the two symmetric points to get
$$
 \frac{F_n(S_n+b)}{F_n(S_n)}
 \geq\frac{F_n((n+b)/2)}{F_n((n-b)/2)}
 \geq L:=\tfrac12 e^{b^2/(2n)}\,.
$$
The contribution of this region is bounded by $\int_0^1du/\max(F_n(b),Lu)=[1+\log(L/F_n(b))]/L$. These estimates give (DI4), since $b^2/n\leq n/4$ and $\log(n/b)\geq\log 2$.

### Step 2. A product lower bound, proved

Write
$$
 V_i=\omega_{(1,i-1)},\qquad D_k^*=X_k-\sum_{i=1}^k V_i\quad(k\geq1),\qquad D_0^*=0\,.
$$
The process $D_k^*$ is nonnegative and nondecreasing in $k$. Fix $d>4$ and use $l_x=\log_2(2x)$ for $x\geq1$. For $m\geq1$ let $G_m$ be the event
$$
 D_{j^2}^*\geq j^2/l_{j^2}^d\quad\text{for every integer } j\geq m\,.
$$
By (DA1) and a union bound, for constants depending only on $d$ and the model,
$$
 \mathbb P(G_m^c)\leq C\exp(-c m^2/l_{m^2}^{2d})\,.
 \tag{DI5}
$$
For example, take $m$ large so $x/l_{x^2}^{2d}$ is increasing for $x\geq m$. The sum over $j\geq m$ is then bounded by a geometric series. Smaller $m$ are absorbed in $C$.

Set $B_j=\{(j-1)^2+1,\ldots,j^2\}$ and let $u_j,v_j$ be the sums of $U_i,V_i$ on $B_j$, with $v_0=0$. Write $e_j=a/(4j^2)$, $b_1=0$ and $b_j=(j-1)/l_{(j-1)^2}^d$ for $j\geq2$. Choose $m_0$ large, depending only on $d$, so that
$$
 \sum_{j=m+1}^k b_j\leq (k-1)^2/l_{(k-1)^2}^d\quad(k\geq m+1,\ m\geq m_0)\,.
$$
Indeed $x/l_{x^2}^d$ is increasing beyond $m_0$, so the sum is at most $(k-m)$ times the last summand. For $m\geq m_0$, put
$$
 Q_m(V)=\prod_{j\geq1}F_{2j-1}(v_{j-1}+e_j+\mathbf1_{\{j>m\}} b_j)\,.
$$
This product is the conditional probability given $V$ of all the corresponding upper bounds on $u_j$. These bounds imply survival against $X$ on $G_m$. In fact for $i\in B_k$ they give
$$
 \sum_{r=1}^i U_r\leq\sum_{j=1}^k u_j
 \leq\sum_{r=1}^{(k-1)^2} V_r +a+D_{(k-1)^2}^*
 \leq X_i+a\,,
$$
using $\sum e_j\leq a$. Hence almost surely on $G_m$,
$$
 \lambda_a(X)\geq Q_m(V)\,.
 \tag{DI6}
$$

### Step 3. Reciprocal costs, proved

There is $C_{a,d}<\infty$ such that
$$
 \mathbb E[Q_m(V)^{-1}]\leq\exp(C_{a,d} m\log(2m))\qquad(m\geq m_0)\,.
 \tag{DI7}
$$
The factors use independent blocks of $V$. The first inverse factor is $1/e_1$. For $2\leq j\leq m$, put $n=2j-3$ and observe that $v_{j-1}$ has the law of $S_n$. By making the last two uniforms at most $e_j/3$ each, we have
$$
 F_{n+2}(v_{j-1}+e_j)\geq(e_j/3)^2 F_n(v_{j-1}+e_j/3)\,.
$$
By (DI3) the mean inverse is at most $(3/e_j)^2[1+n\log(3n/e_j)]$, with logarithm bounded by $C_a'\log(2j)$.

For $j>m$ one has $F_{n+2}(v_{j-1}+e_j+b_j)\geq F_n(v_{j-1}+b_j-2)$. Increase $m_0$ so that $b=b_j-2$ is in $(0,n/2]$ with $b^2/n\geq4$ for every $j>m_0$. By (DI4) the mean inverse is at most
$$
 1+C_d j^2\exp(-c_d j/l_j^{2d})\,.
$$
These excesses are summable. Multiplying over finite blocks and using monotone convergence proves (DI7).

### Step 4. Monotonicity and the inverse moment, proved

For almost every fixed exterior of the column of $V$, each $D_k^*$ is coordinatewise nonincreasing in $V$. Indeed write $A_i^*=B((2,i-1),(2,i))$ and $H_i^*=B((1,i-1),(2,i-1))$. Recovery and the first horizontal entrance, finite by (DA1), give for $i\geq1$
$$
 H_i^*=\sup_{r\geq i}\left(\sum_{s=i}^r V_s-\sum_{s=i}^{r-1}A_s^*\right),\qquad
 D_k^*=\sum_{i=1}^k(A_i^*-H_{i+1}^*)^+\,.
$$
The formulas with extended suprema supply monotone versions for every $V$. Thus $\mathbf1_{G_m^c}$ is nondecreasing in $V$, while $1/Q_{m+1}(V)$ is nonincreasing. Conditional on the exterior the $V_i$ are independent uniforms. The product correlation inequality for opposite monotonicities therefore gives
$$
 \mathbb E[\mathbf1_{G_m^c}/Q_{m+1}(V)]\leq\mathbb P(G_m^c)\,\mathbb E[1/Q_{m+1}(V)]\,.
$$
For countably many coordinates one may first truncate the inverse factor, condition both functions on increasingly many coordinates and use bounded martingale convergence. In finite products the inequality follows by successive conditioning from the one-variable identity with an independent copy. The last factor depends only on $V$ and is independent of the exterior.

The $G_m$ increase to an event of probability one by (DI5). Using (DI6) on $G_{m_0}$ and on $G_{m+1}\setminus G_m$ for $m\geq m_0$, we obtain
$$
 \mathbb E[1/\lambda_a(X)]
 \leq \mathbb E[1/Q_{m_0}(V)]+\sum_{m\geq m_0}\mathbb P(G_m^c)\mathbb E[1/Q_{m+1}(V)]<\infty
$$
by (DI5) and (DI7). At $a=0$ we have $\lambda_0(X)\leq X_1$. The event $A_1^*<H_2^*$ has positive probability, because $H_1^*=V_1+(H_2^*-A_1^*)^+$ has mean $\mu_1>1/2$ by 01. This event is independent of $V_1$, and $X_1=V_1$ there. Thus $\mathbb E[1/\lambda_0(X)]=\infty$.

### Step 5. The natural innovation, proved

Condition on $\mathcal E$, which contains $\mathcal H_1$. The first-entrance formula from Step 4 at column zero gives
$$
 I_0=\omega_0+\sup_{k\geq0}\left(\sum_{j=1}^k\omega_{(0,j)}-X_k\right)\,.
$$
The supremum is nonnegative and independent of the uniform $\omega_0$. Its conditional probability of being at most $a$ is $\lambda_a(X)$. Therefore the conditional law of $I_0$ has a density at least $\lambda_a(X)$ on $[a,1]$. Write
$$
 m=\mathbb E[F\mid\mathcal E],\qquad
 G=\frac1{1-a}\int_a^1 f(t,I_1,I_2,\ldots)\,dt\,.
$$
By the density lower bound and (DI1) the defining integral exists almost surely, and
$$
 \operatorname{Var}(F\mid\mathcal E)\geq(1-a)\lambda_a(X)\,(m-G)^2\,.
$$
Cauchy–Schwarz gives $\|m-G\|_1\leq\sqrt{\mathbb E[1/\lambda_a(X)]/(1-a)}\,\|F-m\|_2$. In particular $G$ is integrable and $\mathcal H_1$-measurable. Hence $\|F-\mathbb E[F\mid\mathcal H_1]\|_1\leq2\|F-G\|_1$, which proves (DI2).

## Remaining issue

Inequality (DI2) gives a bound for the change in prediction when the first edge is added to the conditioning ray. Summing this bound over many edges without cancellation may lose a factor growing with the block length. Controlling that accumulation sufficiently for [the predictor estimate (J1)](../../main/notes/projective/REPORT.md) remains open.
