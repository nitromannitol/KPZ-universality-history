# Failure of total positivity for the conditional exits

Work with the i.i.d. uniform $[0,1]$ model, $t$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$ and $B$ the Busemann limit in direction $(t,1-t)$. As in [Theorem 1](proof.md), write $x_j=(1-j,j)$, $U_j=\omega_{x_j}$ and
$$
 Z_j=B(x_j,x_0)-U_j+U_0 \qquad(j\geq 0).
$$
For $b\geq1$ let $p_b(j)$ be the probability conditional on this profile that $j$ is the largest maximizing index in
$$
 \max_{0\leq i\leq b}\{L(-(b-1)e_1,x_i)+U_i+Z_i\}.
$$
Here $L$ omits the terminal weight and all weights on levels at most one, including the $U_i$, are fresh uniforms. The parameter $b$ is the number of steps, one larger than the subscript of $M$ in [Theorem 3](currents.md).

**Proposition 4. Proved at author level.** For each integer $h\geq3$, there is positive probability that
$$
 p_{h-1}(0)p_h(1)-p_{h-1}(1)p_h(0)<0.
\tag{DY8}
$$
In particular the stochastic order of the conditional exits from [07, Step 1](../../main/results/07-variation/proof.md) does not extend to total positivity of order two. The event can depend on $h$. The proposition says nothing about a determinant after averaging over the terminal profile.

## Proof

**Step 1. Two exterior rays, proved.** Fix $h\geq3$, $J=h+1$, $A=1/2$ and $D_0=h+1/4$. We show that for any $\epsilon>0$ there is positive probability of
$$
 |Z_j+A|<\epsilon\ (1\leq j<h),\qquad
 |Z_h-(D_0-A)|<\epsilon.
\tag{DY9}
$$
At level $2+k$ write $y_{k,j}=(2+k-j,j)$. For a large integer $D>J$ put $H_j=B(y_{D,j},y_{D,0})$ and $T_i=B(y_{0,i},y_{D,0})$ for $0\leq i\leq J$. Additivity and recovery give
$$
 Z_j=\max(T_j,T_{j+1})-\max(T_0,T_1)\qquad(0\leq j\leq h).
$$
Each $T_i$ is the maximum to level $2+D$ with terminal rewards $H_j$, by the recovery and domination argument of [Theorem 1, Step 1](proof.md).

Write $\rho=\mathbb E H_1$. Then $\rho=\mu_1-\mu_2=1-2t\in[0,1)$ where $\mu_i=\mathbb E B(0,e_i)$. The mean gradient and interior differentiability are the inputs of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). The derivative of $g(s,1-s)$ at t equals $1-2t$ by maximality, and $t\leq1/2$ by symmetry and the specified choice. The increments of $H$ are functions of the i.i.d. field shifted along an antidiagonal, hence are stationary and ergodic. Indeed mixing for this shift follows by approximation by cylinder functions. The ergodic theorem for a fixed level, followed by stationarity in the level, gives
$$
 D^{-1}\max_{0\leq j\leq D+J}|H_j-\rho j|\longrightarrow0
 \qquad\text{in probability}.
$$
To see the maximum bound, on a level fixed throughout the limit, bound $|H_j-\rho j|$ by $\delta j$ eventually and absorb the finitely many earlier terms after division by $D$.

Put $c=(1-\rho)/2$ and $\delta=c/10$. Fix $D$ sufficiently large that the event $\max_j |H_j-\rho j|\leq\delta D$, on the above range, has positive probability and the strict inequalities below hold. Condition on any terminal profile in this event. All weights from levels $2$ through $D+1$ remain fresh by the point-to-point representation in 01.

First prescribe deterministic weights zero everywhere in the finite reachable slab, apart from weight $c$ on $y_{k,k}$ for $J\leq k<D$. All the $J+1$ starts can reach $y_{J,J}$. Passing through this point and following the ray to $y_{D,D}$ gives at least
$$
 c(D-J)+\rho D-\delta D>\rho(D+J)+\delta D.
$$
Paths missing the ray receive at most the right hand side. A path meeting the ray later can be improved by following it from $y_{J,J}$ until that meeting. Thus every $T_i$ equals the same value $M$ and
$$
 M\leq cD+\rho(D+J)+\delta D.
$$

Change the weights of $y_{k,0}$ for $0\leq k<D$ to a common number $u\in[0,1]$ and those of $y_{k,k+J}$ on the same range to a number $v\in[0,1]$. The rays are disjoint from the prescribed positive weights. The first one is accessible only from $y_{0,0}$ and the second only from $y_{0,J}$. At $u=1$ the first start has value at least $D+H_0=D>M+A$. At $v=1$ the last has value at least $D+H_{D+J}>M+D_0$. Both strict inequalities hold for all large $D$ by the choice of $c,\delta$. Each maximum depends continuously on its own parameter. There is a choice giving
$$
 T_0=M+A,\qquad T_i=M\ (0<i<J),\qquad T_J=M+D_0.
$$
This yields (DY9). The inequalities persist in a relative open neighborhood in the finite cube of fresh weights by continuity. Hence the conditional probability is strictly positive throughout the terminal event. Integrating proves (DY9).

**Step 2. A negative minor, proved.** Take $\epsilon=1/32$ and suppose (DY9) holds. In the maximum defining $p_b$ subtract the common starting weight. The remaining fresh contribution to each path score consists of $b$ uniforms, counting the terminal uniform. For $b=h$ every score with index $1,\ldots,h-1$ is at most $h-1/2+\epsilon$, whereas the score at $h$ is at least $h-1/4-\epsilon$. Therefore $p_h(1)=0$. The paths to $0$ and $h$ are unique and disjoint after the start. Requiring all fresh contributions to the first to exceed $1-1/(32h)$ and all to the second to be less than $1/(32h)$ gives a strict win at zero and has positive probability. Thus $p_h(0)>0$.

For $b=h-1$, require all reachable fresh nonterminal weights and $U_1$ to exceed $1-1/(32h)$, and all other reachable terminal uniforms to be less than $1/(32h)$. Then the score at $1$ is at least $b-1/32-1/2-\epsilon$ while all others are at most $b-1+1/(32h)$. This gives $p_{h-1}(1)>0$ and proves (DY8).

## What remains

The obstruction excludes a pointwise likelihood-ratio ordering of the conditional exits even at arbitrarily large levels. It supplies no lower bound on the probability of the obstruction uniform in $h$. A signed estimate for the transported differences in [Theorem 3, (DY6)](currents.md) after averaging remains open.
