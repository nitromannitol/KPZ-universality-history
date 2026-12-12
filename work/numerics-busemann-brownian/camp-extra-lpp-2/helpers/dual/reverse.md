# Conditional input profiles at a uniform queue

Let $B$ be the cocycle at the fixed direction $t_*$ of [01, Corollary 2](../../main/results/01-moments/proof.md) for independent uniform $[0,1]$ vertex weights. Write $L(x,y)$ for passage omitting $y$. Write $I_i=B((i,0),(i+1,0))$, $A_i=B((i,1),(i+1,1))$, $J_i=B((i,0),(i,1))$ and $W_i=\omega_{(i,0)}$. Put $D_i=I_i-W_i$ and $N_i=\lfloor I_i\rfloor$. The same conclusions hold upon interchanging the two coordinates of this fixed model. The inputs below have the status of the author claims [01](../../main/results/01-moments/proof.md) and [06](../../main/results/06-idle/proof.md).

## Proposition 1. Finite conditional law

Proved at the scope of 01. For an integer $M\geq1$ let $\lambda_M$ be the law of $((A_i)_{0\leq i<M},J_M)$. For $x,a\in[0,\infty)^M$, $b\geq0$ put
$$
 j_i(x,a,b)=b+\sum_{l=i}^{M-1}(x_l-a_l),\qquad
 K_M(x,a,b)=\prod_{i=0}^{M-1}\mathbf1_{\{j_i\geq0\}}\mathbf1_{\{x_i\leq1\text{ or } j_i\leq1\}}\,.
$$
The density of $(I_i)_{0\leq i<M}$ with respect to Lebesgue measure on $[0,\infty)^M$ is
$$
 p_M(x)=\int K_M(x,a,b)\,d\lambda_M(a,b)\,.
 \tag{DU1}
$$
In particular $0\leq p_M\leq1$. For almost every observation $x$ the conditional law of the input $(a,b)$ is $K_M(x,a,b)\,d\lambda_M(a,b)/p_M(x)$, and $J_i=j_i(x,a,b)$ for $0\leq i<M$ under that conditional law. The density $p_M$ and the same conditional formula apply with $\lambda_M$ replaced by the law of the entire exterior configuration of the $M$ sites $(i,0)$, $0\leq i<M$, and $a,b$ its corresponding functions.

Proof, proved. The input is measurable in the exterior by the point-to-point limit. Starting at $i=M-1$ and going to zero, recovery and additivity give
$$
 x_i=W_i+(a_i-j_{i+1})^+,\qquad
 j_i=W_i+(j_{i+1}-a_i)^+=j_{i+1}+x_i-a_i\,.
$$
Conditional on the exterior, this is a sequence of translations of independent uniforms, each by a function of later variables only. The inverse is $W_i=\min(x_i,j_i)$, so its belonging to $[0,1]$ is exactly the indicated restriction. Successive change of variables gives joint measure $dx\,K_M(x,a,b)\,d\lambda_M(a,b)$. Integrating and then normalizing proves the assertion.

Proved consequence. If $x_i>1$ then $0\leq j_i\leq1$. In particular, if $k\geq i$ is the next index with $x_k>1$, then
$$
 0\leq j_i\leq 1+\sum_{l=i}^{k-1}x_l\leq1+k-i\,.
 \tag{DU2}
$$
Furthermore $\lambda_M$ has density bounded by one. Indeed $A$ has the same density $p_M$ by stationarity and $J_M$ is a uniform plus a nonnegative variable, by recovery, with that uniform independent of the second variable and of $A$. For a fixed $x,b$ one may change variables $a_i=x_i+j_{i+1}-j_i$ with determinant of absolute value one. The support restrictions from $a_i\geq0$ and $K_M=1$ become $0\leq j_i\leq x_i+j_{i+1}$ when $x_i\leq1$, and $0\leq j_i\leq1$ when $x_i>1$. These restrictions therefore split into disjoint runs separated by the latter sites. The prior law on $a,b$ still enters the conditional formula. The support calculation by itself gives no conditional independence between runs.

## Proposition 2. Gaps larger than one

Proved at the scope of 01 and 06. Fix $0<\alpha<1/5$ and $0\leq\beta<1-2\alpha$. For some $c,C>0$ depending only on $\alpha,\beta$ and this model, for all integers $K\geq1$,
$$
 \mathbb P\left(\min\left\{\sum_{i=0}^{K-1}D_i,\sum_{i=0}^{K-1}N_i\right\}\leq K^\beta\right)
 \leq C\exp(-cK^\alpha)\,.
 \tag{DU3}
$$
Consequently the distance to the next $I_i>1$ has a stretched exponential tail. For every fixed $A>0$ and $0<\alpha<1/5$, the probability of some run of length greater than $C_{A,\alpha}\log^{1/\alpha}(2K)$ without such a gap among the first $K$ sites is at most $C'_{A,\alpha}K^{-A}$.

The argument extends [01, Steps 3 and 4](../../main/results/01-moments/proof.md) to horizontal prefixes with a prescribed positive deficit. The passage deficit term decreases through the same sequence of doubling scales.

Proof. Step 1, proved, controls the directions of the prefixes. We prove the $D$ estimate with threshold $2K^\beta$. On this event, concatenate the initial $K$ horizontal steps with a recovering continuation from $(K,0)$. The difference between the cocycle and the weight of any prefix ending after the first $K$ steps is $\sum_{i<K} D_i\leq 2K^\beta$. Put
$$
 4\alpha<b<\min(1-\alpha,2-2\beta),\qquad
 P=K^{-b},\qquad J=\lfloor K^\alpha\rfloor,\qquad n_j=2^jK\quad(0\leq j\leq J)\,.
$$
The range for $b$ is nonempty. Let $p_j$ be the vertical fraction of the path at level $n_j$, so $p_0=0$. By [01, (M3)](../../main/results/01-moments/proof.md), outside probability $C\exp(-cK^\alpha)$, for all $j<J$ and all comparable vertices $x,y$ of levels $n_j,2n_j$, the three passage values between $0,x,y$ differ from their shapes by at most $C_1\sqrt{n_jK^\alpha}$. Indeed $\log(2n_j)\leq C_\alpha K^\alpha$, the number of pairs is at most $(2n_j+1)^2$ per scale and one can choose $C_1$ large enough that the failure bound for each value is $2e^{-2K^\alpha}(2n_j+1)^{-6}$.

With $x,y$ the actual vertices of the path at those levels, we have
$$
 0\leq L(0,y)-L(0,x)-L(x,y)\leq2K^\beta\,,
$$
since $L(0,y)\leq B(0,y)$ and the two passage values on the right dominate the weights along the prefix. For $f(t)=g(t,1-t)$, put $D(p,q)=2f(q)-f(p)-f(2q-p)$. By symmetry of $f$ and homogeneity of the shape we obtain
$$
 0\leq D(p_j,p_{j+1})\leq C_2\sqrt{K^\alpha/n_j}+2K^\beta/n_j\,.
$$
Suppose $p_j\leq P$ and $p_{j+1}>p_j$. For $q=\min(p_{j+1},P)$ the same upper bound holds by monotonicity of $D(p_j,\cdot)$ to the right of $p_j$. Now [01, (M7)](../../main/results/01-moments/proof.md) gives, for all sufficiently large $K$,
$$
 q-p_j\leq C_3\left[P^{5/4}\sqrt{\log(2/P)}
   +P^{3/4}(K^\alpha/n_j)^{1/4}
   +P^{3/4}(K^\beta/n_j)^{1/2}\right]\,.
$$
Summing up to any first reaching of $P$ and dividing by $P$ costs at most
$$
 C_4\left[K^{\alpha-b/4}\sqrt{\log(2K)}
 +K^{(b+\alpha-1)/4}+K^{b/4+(\beta-1)/2}\right]=o(1)\,.
$$
Here the last two terms are summed geometrically. Thus the path stays below $P$ at every listed level.

Step 2, proved, bounds the probability. Put $T=n_J$ and $\ell=\lfloor(1-P)T\rfloor$. For some fixed $\eta>0$ the horizontal version of [01, (M4)](../../main/results/01-moments/proof.md) gives
$$
 \mathbb P\big(B(0,\ell e_1)\leq(1/2+2\eta)\ell\big)
 \leq C_5\ell^{-1/3}\sqrt{\log(2\ell)}\,.
$$
For the endpoint $y$ of the prefix at level $T$, the good event of Step 1 gives $y_1\geq\ell$ and $L(0,y)\leq(1/2+\eta)T$ for all large $K$, by continuity of the shape at the axis and the concentration bound at $j=J-1$. Since increments are nonnegative,
$$
 B(0,\ell e_1)\leq B(0,y)\leq L(0,y)+2K^\beta\leq(1/2+2\eta)\ell\,.
$$
The probability in question is therefore bounded by $C_6e^{-c_6 K^\alpha}$, after absorbing the discarded event from Step 1. The estimate extends to every $K\geq1$ by increasing the constant.

Step 3, proved, transfers to integer parts. By [06, (I8)](../../main/results/06-idle/proof.md) the sum of $N_i$ on an interval can be coupled to the sum of $D_i$ on an interval of the same length with absolute error at most one. Hence a sum of $N_i$ at most $K^\beta$ has probability at most the probability of a sum of $D_i$ at most $2K^\beta$. All $I_i$ have continuous distributions by the independent uniform service $W_i$. The absence of a gap larger than one is therefore almost surely the event that all $N_i$ vanish. A union bound over the $K$ possible starts gives the last assertion by choosing $C_{A,\alpha}$ large enough.

## Remaining issue

The posterior in (DU1) gives an exact formula on finite natural observations, with the local restrictions (DU2) and the run estimate (DU3). It does not bound the dependence induced by $\lambda_M$ across those runs. In particular it does not establish a bound on the projected sum of the vertical increments up the column, or on the natural horizontal predictor of [the projective estimate (J1)](../../main/notes/projective/REPORT.md).
