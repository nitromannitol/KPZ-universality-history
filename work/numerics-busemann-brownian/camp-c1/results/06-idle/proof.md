# Idle times and integer parts in the uniform model

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$, let $L(x,y)$ omit the last weight, and let $g$ be the shape. Set $t_*$ to the smallest maximizer on $[0,1]$ of $g(t,1-t)+(t-1/2)^2$. Use the limit $B(x,y)=\lim_z(L(x,z)-L(y,z))$ in direction $(t_*,1-t_*)$. For every $i\in\mathbb Z$ write
$$
\begin{aligned}
W_i&=\omega_{(i,0)}, & J_i&=B((i,0),(i,1)),\\
I_i&=B((i,0),(i+1,0)), & A_i&=B((i,1),(i+1,1)),\\
D_i&=I_i-W_i, & N_i&=\lfloor I_i\rfloor,\qquad E_i=\{I_i\}\,.
\end{aligned}
$$
Here $\{x\}=x-\lfloor x\rfloor$. The **idle time** $D_i$ is nonnegative by recovery. The horizontal mean is $\mu=\mathbb E I_0>1/2$ and the weight variance is $\tau^2=1/12$. For each stationary sequence $X$ below define
$$
 S_X(a,n)=\sum_{j=a}^{a+n-1}(X_j-\mathbb E X_0),\qquad
 v_X(n)=\mathbb E S_X(0,n)^2,\qquad
 C_X(m,n)=\mathbb E[S_X(0,m)S_X(m,n)]\,.
$$
Write $v=v_I$ and $C=C_I$. Let $\phi(s)=s(1-s)$ for $0\leq s\leq1$. For integers $j\geq0$ put
$$
 b_j=\mathbb E[\phi(W_0)\mathbf1_{\{D_{-j}=\dots=D_{-1}=0\}}]\,,
\qquad b_0=\mathbb E\phi(W_0)=2\tau^2
$$
with the empty restriction at zero. These $b_j$ are unrelated to predictor norms.

**Theorem 1.** Proved, author claim. There exist $c,K>0$ depending only on the law and direction such that $0\leq b_{j+1}\leq b_j\leq K\exp(-c j^{1/6})$ for every $j\geq0$. For every $n\geq1$,
$$
\begin{aligned}
 v_D(n)&=v(n)+n\tau^2-\sum_{j=0}^{n-1}b_j,\\
 v_N(n)&=v(n)+n\tau^2-\sum_{j=1}^{n}b_j\,.
\end{aligned}\tag{I1}
$$
For every $m,n\geq1$,
$$
\begin{aligned}
 C_D(m,n)-C(m,n)&=\tfrac12\sum_{j=0}^{n-1}(b_j-b_{j+m}),\\
 C_N(m,n)-C(m,n)&=\tfrac12\sum_{j=1}^{n}(b_j-b_{j+m})\,.
\end{aligned}\tag{I2}
$$
Each correction is nonnegative, uniformly bounded, and increasing in either length in the weak sense. In particular for each fixed $0\leq\gamma<1/4$ the estimate
$$
 C_X(m,n)\geq-K_X(m+n)^\gamma\qquad(m,n\geq1)
\tag{I3}
$$
with a finite constant is equivalent for $X=I,D,N$. The same equivalence holds for a two-sided absolute bound with a fixed exponent $\gamma\geq0$.

**Theorem 2.** Proved, author claim. For each finite $s\geq0$ and each $X=D,N$, the following two functional limits in $D[0,1]$ are equivalent, where $W$ in these limits denotes standard Brownian motion:
$$
\begin{aligned}
 n^{-1/2} S_I(0,\lfloor n\cdot\rfloor)&\ \Longrightarrow\ sW\,,\\
 n^{-1/2} S_X(0,\lfloor n\cdot\rfloor)&\ \Longrightarrow\ \sqrt{s^2+\tau^2}\,W\,.
\end{aligned}\tag{I4}
$$

The direction and moment bounds are from [01-moments, Theorem 1 and Corollary 2](../01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf) for differentiability. The queue equations follow by additivity and recovery, as in [the checked projective calculation, (J7) and (J8)](../../checks/helper-01/projective.md). The lower bound (I3) for $I$ is the question in [R37, §9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) with its [partial review](../../inputs/checks/2026-12-07-homogenization-lower-referee.md). No conclusion from R37 or R38 is used here.

The proof first tests a block against the original fresh weights. It then generates the same output by keeping the fractional parts of the horizontal increments as the fresh weights. Given these parts and the input, the integer parts count a uniformly shifted grid in consecutive intervals of unrounded idle time. One shared phase implements the rounding of the entire row. It costs a bounded variance on every interval. Both choices of fresh sequence are independent of the row above, giving (I4).

## Proof of Theorem 1

**Step 1. The site contribution, proved.** The upper row $A$ has the same law as $I$ and is independent of $W$ by the limit representation. Additivity and recovery give
$$
 J_i=W_i+(J_{i+1}-A_i)^+,\qquad
 D_i=(A_i-J_{i+1})^+,\qquad
 I_i=A_i+J_i-J_{i+1}\,.
\tag{I5}
$$
If $D_a=\dots=D_{a+j-1}=0$ then $j$ consecutive horizontal edges from $(a,0)$ recover the weights. The bound on $b_j$ follows by stationarity and [01, (M1)](../01-moments/proof.md) with $\alpha=1/6$. Monotonicity follows by nesting.

For $l\geq1$,
$$
 \operatorname{Cov}(D_0,W_l)=-\tfrac12(b_{l-1}-b_l)\,.
\tag{I6}
$$
Indeed $J_{l+1}$ is measurable in weights of columns at least $l+1$. Hold it, $A$ and all other site weights except $W_l$ fixed. The finite iteration of (I5) down to index zero gives a Lipschitz function of $W_l$ with derivative
$$
 -\mathbf1_{\{D_0>0,\,D_1=\dots=D_{l-1}=0\}}
$$
almost surely. There are almost surely no ties $J_{i+1}=A_i$, by the additive independent uniform variable $W_{i+1}$ conditional on $A$ and the later weights. Integrate by parts using $u-1/2=-\phi'(u)/2$ and $\phi(0)=\phi(1)=0$. Translating index $l$ to zero gives (I6). For $l\leq0$ the covariance is zero by independence.

Consequently
$$
 v(n)=v_D(n)+n\tau^2-\sum_{l=1}^{n-1}(n-l)(b_{l-1}-b_l)\,.
$$
Summation by parts and $b_0=2\tau^2$ give the first line of (I1).

**Step 2. A uniform phase, proved.** For $i\in\mathbb Z$ let $q_i=\{J_i\}$. The sequence $E$ is i.i.d. uniform independent of $A$, and for each fixed $i$ the variable $q_i$ is uniform independent of the pair $(A,E)$. To see this, condition on $A$ and on all $W_j$ above a fixed index $d$, meaning $j>d$. For $i$ descending from $d$ to $a$ the translation $E_i=\{W_i+D_i\}$ has $D_i$ determined by $A$ and $W_j$ for $j>i$. In fact iteration of (I5) up to the first vertical exit gives
$$
 J_i=\max_{k\geq i}\left(\sum_{j=i}^k W_j-\sum_{j=i}^{k-1}A_j\right)
\tag{I7}
$$
by domination and the finite run bound of Step 1. Thus the finite vector $(E_a,\ldots,E_d)$ consists of independent uniforms, independent of $A$ and all $W_j$ with $j>d$. Also $q_{d+1}$ is uniform given $A$ by (I5). Since
$$
 q_i=\{q_{i+1}+E_i-A_i\}\,,
$$
for every $a\leq i\leq d$ the conditional law of $q_i$ given $A,E_a,\ldots,E_d$ is uniform. Increasing the finite interval proves both assertions.

**Step 3. Rounding the cumulative idle time, proved.** Put
$$
 R_i=\sup_{k\geq i}\sum_{j=i}^{k-1}(E_j-A_j),\qquad T_i=(A_i-E_i-R_{i+1})^+\,.
$$
The summand has negative mean since $\mu>1/2$. The partial sums tend almost surely to minus infinity by the ergodic theorem on each row separately, so $R_i$ is finite and attained. The pair $(A,T)$ has the law of $(A,D)$. Indeed substituting $W'_j=E_{j-1}$ for $W_j$ in (I7) gives $J'_{i+1}=E_i+R_{i+1}$, and $W'$ is i.i.d. independent of $A$.

By (I5) and $I_i=E_i+N_i$,
$$
 J_i=\max\{q_i,\ J_{i+1}+E_i-A_i\}\,.
$$
If $N_i=0$, then the second term is $J_i$. If $N_i>0$, then $I_i\geq1$ forces $J_i=W_i<1$ almost surely, so the first term is $J_i$ and the second is smaller. Iterate to the right, using $J_k/k\to0$ almost surely by the second moment and Borel–Cantelli. The resulting formula is
$$
 J_i=\sup_{k\geq i}\left(q_k+\sum_{j=i}^{k-1}(E_j-A_j)\right)\,.
$$
Each term rounds the corresponding partial sum up to the least number with fractional part $q_i$ at least as large as that sum. This follows from the recursion for $q_i$. Monotonicity of rounding and attainment of $R_i$ give $J_i=R_i+u_i$ with $u_i=\{q_i-R_i\}$. Now $R_i=R_{i+1}+E_i-A_i+T_i$, so
$$
 N_i=T_i+u_i-u_{i+1},\qquad u_i=\{u_{i+1}-T_i\}\,.
\tag{I8}
$$
Each $u_i$ is uniform independent of $(A,E)$ by Step 2.

![A single grid for three consecutive intervals](idle.svg)

The intervals have lengths $1.3,0.4,1.5$ and share one grid translated by a uniform phase. Here the three integer counts from left to right are $1,1,1$.

For $Y=\sum_{j=0}^{n-1}T_j$, the sum of $N_j$ over the same indices is $Y+\{u_n-Y\}-u_n=\lceil Y-u_n\rceil$. Its conditional mean and variance given $A,E$ are $Y$ and $\phi(\{Y\})$. Thus
$$
 v_N(n)=v_D(n)+\mathbb E\phi(\{Y\})\,.
\tag{I9}
$$

**Step 4. The variance of the rounding, proved.** The two expressions $E_i+N_i$ and $E_{i-1}+T_i$ have the same row law by Step 3 and (I5). In the first representation the covariance of the block sum of $E_i$ with the block sum of $N_i$ equals its covariance with $Y$ by the conditional mean in Step 3. Equating the two block variances gives
$$
 v_N(n)-v_D(n)
 =2\operatorname{Cov}(E_{-1}-E_{n-1},Y)
 =-2\sum_{i=0}^{n-1}\operatorname{Cov}(W_n,D_i)=b_0-b_n\,.
$$
Indeed $E_{-1}$ is independent of $Y$, $E_{n-1}=W'_n$ in the shifted representation, and the last sum telescopes by (I6). This yields the second line of (I1). For each $X$,
$$
 2C_X(m,n)=v_X(m+n)-v_X(m)-v_X(n)
$$
by stationarity. Substitution of (I1) gives (I2). The summands are nonnegative by nesting, increase with $m$ and have summable upper bounds. This proves the conclusions about (I3).

## Proof of Theorem 2

Proved. For $X=D,N$ write $F_i=W_i,E_i$ respectively. In either case $F$ is i.i.d. uniform independent of $A$. By (I5),
$$
 S_X(0,k)=S_A(0,k)-S_F(0,k)+J_0-J_k\,.
\tag{I10}
$$
The maximum of $|J_k|/\sqrt n$ for $0\leq k\leq n$ tends to zero in probability by the fourth moment of 01 and a union bound. The independent scaled $F$ path converges to $\tau W$ by the i.i.d. invariance principle. Since $A$ has the law of $I$, the forward implication follows by independence and continuity of subtraction at continuous limits.

Conversely assume the second limit of (I4). By (I10) the scaled $A$ paths are tight with continuous limits. Indeed the $X$ and $F$ paths have this property and so do their sums, since the joint laws are tight with both coordinates continuous in every limit. The endpoint error vanishes uniformly in probability. Along every convergent subsequence for $A$ the $F$ path has its independent Brownian limit jointly with it. Subtracting gives the limit in the second line of (I4). At every finite list of times divide the characteristic function of that Brownian limit by the nonvanishing Gaussian characteristic function with variance coefficient $\tau^2$. This forces the $A$ limit to have the finite-dimensional laws of $sW$. Continuity of the limits identifies the law and proves the first line of (I4).

## What remains

The integer sequence has the unconditional bound $v_N(n)\geq n/12-O(1)$ by (I1). The target requires a Brownian variance coefficient strictly above $1/12$ for this sequence. The estimate
$$
 \operatorname{Cov}\left(\sum_{i=-m}^{-1}N_i,\sum_{i=0}^{n-1}N_i\right)\geq -K_N(m+n)^\gamma
 \qquad(m,n\geq1,\quad 0\leq\gamma<1/4)
$$
for one $K_N,\gamma$ remains open. The random rounding itself has bounded block error. The idle times in consecutive blocks still depend on the same upper profile. Independence of the fractional parts leaves this dependence intact.
