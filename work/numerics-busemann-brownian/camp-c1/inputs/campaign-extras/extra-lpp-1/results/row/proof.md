# Signed contributions of the fresh rows to adjacent covariance

Take the i.i.d. uniform law on $[0,1]$ and let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use the Busemann cocycle $B$ at $(t_*,1-t_*)$ with the starting weight counted. Put $I_i=B((i,0),(i+1,0))$, $\mu=\mathbb E I_0$ and $S(a,b)=\sum_{i=a}^{a+b-1}(I_i-\mu)$. Write $\mathcal F_h$ for the weights on rows at heights at least $h$. For $h\geq0$ and integers $m,n\geq1$ define
$$
 A_h(a,b)=\mathbb E[S(a,b)\mid\mathcal F_h],\qquad C_h(m,n)=\mathbb E[A_h(0,m) A_h(m,n)]\,.
$$
Thus $C_0=C$ in [05](../../main/results/05-slab/proof.md). A recovering path follows the unique outgoing edge attaining the minimum Busemann increment at each vertex. Write $K_h(x)$ for the column where the path from $(x,0)$ first reaches row $h$, including $K_0(x)=x$. Define the integer
$$
 Y_h(j)=\max\{x\in\mathbb Z:K_h(x)\leq j\}\,.
$$
Use the following pair of environments for each integer $h\geq0$. They share all weights on rows at heights at least $h+1$ and all weights strictly to the right of the origin in row $h$. At $(0,h)$ the pair of weights has joint density
$$
 12(\min(u,v)-uv)\quad(0<u,v<1)\,.
$$
Use independent copies at all other sites. All pairs at different sites are independent. Each environment separately has the product law with the single weight at $(0,h)$ changed to density $6u(1-u)$. Write $\mathbb E_h^*$ for expectation for this pair, primes for the second copy, and
$$
 L=Y_{h+1}(-1),\qquad R=Y_h(0),\qquad
 \Lambda_{m,n}(k)=\min(|k|,m)+\min(|k|,n)-\min(|k|,m+n)\,.
$$
In particular $\Lambda_{m,n}(0)=0$, and $\Lambda_{m,n}$ vanishes for $|k|\geq m+n$.

**Proposition 1.** Proved at author level. For all such $h,m,n$, with $\Lambda=\Lambda_{m,n}$,
$$
 C_h(m,n)-C_{h+1}(m,n)
 =\frac1{24}\mathbb E_h^*\left[\Lambda(R-R')+\Lambda(L-L')-\Lambda(R-L')-\Lambda(L-R')\right]\,.
 \tag{RW1}
$$
For fixed $m,n$ the series of these expected signed differences over all $h\geq0$ is absolutely convergent and sums to $C(m,n)$. No summability of the four terms taken separately is asserted. At $h=0$, the two cross terms combined have value
$$
 -\frac1{12}\mathbb E_0^*\Lambda(-L)
 =-\frac12\sum_{r=0}^{n-1}(b_r-b_{r+m})\,,
 \qquad b_r=\mathbb E\big[\omega_{(0,0)}(1-\omega_{(0,0)})\mathbf1_{\{I_j=\omega_{(j,0)},\,-r\leq j<0\}}\big]\,.
 \tag{RW2}
$$
The remaining term $\mathbb E_0^*\Lambda(L-L')/24$ is the averaged conditional covariance of the idle sums in [08, (S1)](../../main/results/08-sign/proof.md).

The inputs are the fixed direction, moment, and run estimates of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), the stopped maximum in [05, Step 2](../../main/results/05-slab/proof.md), and the ordering of the entrances in [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md). The sign at the first row uses only the averaged identity of [08](../../main/results/08-sign/proof.md). Differentiability for this choice of direction in 01 uses Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of the [version 1 preprint](https://arxiv.org/pdf/2611.33433v1). No rate for coalescence is needed for (RW1).

## Proof

**Step 1. The interval of starts, proved.** All the following almost sure path statements for either environment hold by absolute continuity with respect to the original product law. The entrance columns are almost surely finite and nondecreasing in $x$ by uniqueness and planarity. For each fixed $h,j$, the upper bound $Y_h(j)\leq j$ follows from $K_h(x)\geq x$. By stationarity under the product law and [05, (B7)](../../main/results/05-slab/proof.md), the events $K_h(-r)>j$ have summable probabilities over positive integers $r$, so $Y_h(j)$ exists almost surely. At $h=0$ this is immediate.

For every site $(j,h)$ the set of starts whose recovering path uses it is
$$
 \{x:K_h(x)\leq j\leq K_{h+1}(x)\}
 =\{x:Y_{h+1}(j-1)<x\leq Y_h(j)\}\,.
 \tag{RW3}
$$
The path visits every column between its first and last in the row. In particular $R\geq L$, with equality possible. For a block $[a,a+b)$ the derivative of its sum with respect to the single weight at $(j,h)$ equals almost everywhere
$$
 \mathbf1_{\{a\in(Y_{h+1}(j-1),Y_h(j)]\}}-
 \mathbf1_{\{a+b\in(Y_{h+1}(j-1),Y_h(j)]\}}\,.
 \tag{RW4}
$$
Indeed the block is a difference of the stopped maxima to row $h+1$, with a boundary term independent of this weight, by [05, (B9) and Step 5](../../main/results/05-slab/proof.md). Holding the other weights fixed, each maximum is a supremum of affine functions of the single weight with slopes zero and one. Almost surely as a function of the other weights it is finite for almost every weight value in $[0,1]$, hence finite and Lipschitz throughout the interval. At a value of differentiability its derivative is the slope of each attaining affine function. Apply (RW3). This also gives a Lipschitz version for the conditional mean after integrating out any set of other coordinates, and its derivative almost everywhere is the integrated derivative by the fundamental theorem of calculus and Fubini.

**Step 2. One coordinate at a time, proved.** For each integer $j$ put
$$
 \mathcal G_j=\mathcal F_{h+1}\vee\sigma(\omega_{(i,h)}:i\geq j),\qquad
 D_jZ=\mathbb E[Z\mid\mathcal G_j]-\mathbb E[Z\mid\mathcal G_{j+1}]\,.
$$
For $U=S(0,m)$ and $V=S(m,n)$, orthogonal projection gives
$$
 C_h-C_{h+1}=\sum_{j\in\mathbb Z}\mathbb E[(D_jU)(D_jV)]\,.
 \tag{RW5}
$$
Indeed at $j\to-\infty$ the projections converge in $L^2$ to the projection onto $\mathcal F_h$ and at $j\to\infty$ to that onto $\mathcal F_{h+1}$, as follows first for functions of finitely many coordinates by independence and then by density. Absolute convergence follows by Cauchy–Schwarz. The same argument in $h$ proves that the series of the differences on the left over $h\geq0$ is absolutely convergent with sum $C$.

For a single uniform variable $W$ and Lipschitz functions $f,g$,
$$
 \operatorname{Cov}(f(W),g(W))
 =\int_0^1\int_0^1(\min(u,v)-uv) f'(u)g'(v)\,du\,dv\,.
$$
Write each function as its initial value plus the integral of its derivative multiplied by $\mathbf1_{\{W>u\}}$, and use the covariance of the two indicators. Conditional on $\mathcal G_{j+1}$, apply this to the two conditional expectations given $\mathcal G_j$ as functions of the fresh coordinate. By Step 1 the derivatives are averages of (RW4). Thus the $j$th term on the right of (RW5) is $1/12$ times the expectation of the product of the two expressions in (RW4), using the indicated pair of copies with the exceptional site translated to $(j,h)$.

**Step 3. Summing over columns, proved.** Translate the exceptional site back to column zero in each expectation. For $F(x)=\mathbf1_{\{L<x\leq R\}}$, $G(x)=\mathbf1_{\{L'<x\leq R'\}}$ the result is
$$
 \frac1{12}\mathbb E_h^*\sum_{x\in\mathbb Z}
 (F(x)-F(x+m))(G(x+m)-G(x+m+n))\,.
$$
The sum of absolute values inside is at most $2m$ by comparing an interval and its translate, so the interchange is justified. Write $q(d)=\sum_x F(x)G(x+d)$. For integer $d$ direct counting gives
$$
 q(d)=(R'-L-d)^+-(R'-R-d)^+-(L'-L-d)^++(L'-R-d)^+\,.
$$
The preceding signed sum is $q(m)+q(n)-q(0)-q(m+n)$. For a term $(k-d)^+$ this operation gives $-\Lambda(k)\mathbf1_{\{k>0\}}$. The two copies are exchangeable, so the sum of all four terms has expectation half that of the same expression with the positive sign restrictions removed. This proves (RW1).

**Step 4. The first row, proved.** Here $R=R'=0$. If $l\geq0$ is an integer, then
$$
 \Lambda(l)=\sum_{r=0}^{n-1}(\mathbf1_{\{l>r\}}-\mathbf1_{\{l>r+m\}})\,.
$$
For $r\geq0$, $-L>r$ says that the path from $(-r,0)$ reaches column zero before taking a vertical step. This requires precisely the $r$ recovering horizontal edges in the definition of $b_r$. Since the changed marginal density is $6u(1-u)$, (RW2) follows. Subtract the averaged identity (S1) of 08 to get the remaining assertion.
