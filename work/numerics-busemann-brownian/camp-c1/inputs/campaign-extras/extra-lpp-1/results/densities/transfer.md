# Finite row densities and sparse integer increments

Take i.i.d. uniform $[0,1]$ vertex weights, let $g$ be the shape and let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Write $B$ for the point-to-point Busemann cocycle in direction $(t_*,1-t_*)$. Read each row from right to left. For $i\in\mathbb Z$ put
$$
\begin{aligned}
 I_i&=B((-i,0),(1-i,0)),& A_i&=B((-i,1),(1-i,1)),\\
 J_i&=B((-i,0),(-i,1)),& W_i&=\omega_{(-i,0)},\\
 D_i&=I_i-W_i,& N_i&=\lfloor I_i\rfloor\,.
\end{aligned}
$$
The sigma field $\mathcal U$ consists of the weights on rows at least one and the weights $W_j$ with $j\leq0$. For $i\geq1$ let $X_i=\sum_{a=1}^i A_a-J_0$ and $Y_i=\sum_{a=1}^i I_a$. Set $Y_0=0$.

**Proposition 1. Proved at author level, pending review.** For every $n\geq1$, the vector $(Y_1,\ldots,Y_n)$ has the following Lebesgue density given $\mathcal U$, with $y_0=0$,
$$
\mathbf1_{\{0<y_1<\cdots<y_n\}}
\prod_{i=1}^n\mathbf1_{\{X_i\leq y_i\}}
\prod_{i:\ y_i-y_{i-1}>1}\mathbf1_{\{X_i\geq y_i-1\}}\,.
\tag{FDY1}
$$
The unconditional density of the gaps $(I_1,\ldots,I_n)$ is bounded by one. Its one-dimensional marginal has a jump downwards at one of size $\mathbb P(D_1=0)>0$ and has no log-concave version.

For every $0\leq\theta<1$, $H>0$ and $0<\alpha<\min\{1/5,(1-\theta)/2\}$ there are $c,C>0$ depending on $\theta,H,\alpha$ and the fixed model such that for all integers $n\geq1$,
$$
 \mathbb P\left(\sum_{i=1}^n N_i\leq Hn^\theta\right)
 +\mathbb P\left(\sum_{i=1}^n D_i\leq Hn^\theta\right)
 \leq C e^{-c n^\alpha}\,.
\tag{FDY2}
$$
In particular for any $0<\alpha<1/5$ the probability that the last product in (FDY1) has no index in a fixed interval of $n$ output gaps is at most $C e^{-c n^\alpha}$.

The input on the shape, moments and direction is [01, Theorem 1, Corollary 2 and estimates (M3) to (M8)](../../main/results/01-moments/proof.md), including the differentiability theorem of Janjigian, Rassoul-Agha and Seppäläinen cited there. The queue recursion is [08, (S4)](../../main/results/08-sign/proof.md) in reversed order. The density is an inverse description of this recursion. The sparse-count estimate extends the turning argument in 01 to paths whose weight misses the cocycle value by a sublinear amount.

## Proof of Proposition 1

**Step 1. The density, proved.** By additivity, recovery and measurability of the upper row and $J_0$ in $\mathcal U$,
$$
 I_i=W_i+(A_i-J_{i-1})^+,\qquad
 J_i=Y_i-X_i,\qquad Y_i=\max(X_i,Y_{i-1})+W_i\,.
$$
Conditionally on $\mathcal U$, the $W_i$ for $i\geq1$ are independent uniforms. The transition density for $Y_i$ lies on the unit interval starting at $\max(X_i,y_{i-1})$ and equals one there. Its lower endpoint requires both $y_i\geq y_{i-1}$ and $X_i\leq y_i$. Its upper endpoint restricts $X_i$ only if $y_i-y_{i-1}>1$. Multiplication gives (FDY1) up to null boundaries. The transformation to gaps has Jacobian one, so averaging preserves the upper bound.

The variable $D_1=(A_1-J_0)^+$ is independent of $W_1$. Its law has no atom on $(0,\infty)$ by conditioning on the upper rows and $W_j$ for $j<0$, because $J_0=W_0+(J_{-1}-A_0)^+$. By [01, Corollary 2 and its proof](../../main/results/01-moments/proof.md), the two means $\mathbb E I_1,\mathbb E J_1$ exceed $1/2$. Thus $\mathbb P(D_1>0)>0$ and $\mathbb P(D_1=0)>0$, the latter since $J_1>W_1$ forces $I_1=W_1$. The density of $I_1$ equals $x\mapsto\mathbb P(x-1<D_1\leq x)$. Its left and right limits at one differ by $\mathbb P(D_1=0)$. The point one lies in the interior of the convex hull of the support because $D_1=0$ and $D_1>0$ both have positive probability. A log-concave density would be continuous there.

**Step 2. A horizontal path with sublinear deficit, proved.** Fix $0<\alpha<1/5$ and $H'>0$. We prove the second term of (FDY2) with threshold $H'n^s$ for any $s<1-2\alpha$. Translate the segment to start at zero and trace the path in the increasing horizontal coordinate direction. Its total cocycle value minus its weight equals the sum of its $D_i$. Append recovering edges after the first $n$ steps, available by recovery. On the stated small-deficit event every subpath of this path has cocycle value minus weight in $[0,H'n^s]$, since the excesses on individual edges are nonnegative.

Use the proof of 01, Step 3, with the two axes interchanged, and write $p_j$ for the vertical fraction at level $n_j=2^j n$, $0\leq j\leq J=\lfloor n^\alpha\rfloor$. On the same event of ordinary passage time concentration as there, whose complement has probability at most $C e^{-c n^\alpha}$, the shapes for the three pairs of endpoints $0,x,y$ with $x,y$ on consecutive levels differ from their ordinary passage times by at most $C\sqrt{n_j n^\alpha}$ simultaneously. At the path points,
$$
 0\leq L(0,y)-L(0,x)-L(x,y)\leq H'n^s\,,
$$
because the path through $x$ is within $H'n^s$ of $B(0,y)\geq L(0,y)$. Thus (M6) becomes
$$
 0\leq 2f(p_{j+1})-f(p_j)-f(2p_{j+1}-p_j)
 \leq C\sqrt{n^\alpha/n_j}+H'n^s/n_j\,,
$$
where $f(p)=g(p,1-p)$ is symmetric. Choose $b$ with $4\alpha<b<\min\{1-\alpha,2(1-s)\}$ and set $P=n^{-b}$. For $p_j<P$ and $p_{j+1}>p_j$ put $q=\min(P,p_{j+1})$. The left side is nondecreasing in the second argument above $p_j$, so (M7) gives for all large $n$
$$
 q-p_j\leq C(H')\big(P^{5/4}\sqrt{\log(2/P)}
 +P^{3/4}(n^\alpha/n_j)^{1/4}
 +P^{3/4}(n^s/n_j)^{1/2}\big)\,.
$$
Summing through the first possible crossing and dividing by $P$, the right side costs at most
$$
 C(H')\big(n^{\alpha-b/4}\sqrt{\log(2n)}
 +n^{(b+\alpha-1)/4}+n^{b/4+(s-1)/2}\big)=o(1)\,.
$$
Since $p_0=0$ there is no crossing. For $T=n_J$, the endpoint $y$ thus has vertical fraction at most $P$. Let $\eta>0$ be the constant in the horizontal version of (M4). By continuity at the axis, concentration for the last pair and $H'n^s=o(T)$, we have
$$
 B(0,y)\leq L(0,y)+H'n^s\leq (1/2+\eta)T
$$
for all large $n$. Additivity and nonnegativity bound $B(0,\lfloor(1-P)T\rfloor e_1)$ by the same quantity, which is at most $(1/2+2\eta)\lfloor(1-P)T\rfloor$. By (M4) this costs at most $C T^{-1/3}\sqrt{\log(2T)}\leq C' e^{-c n^\alpha}$. This proves the small-deficit estimate.

**Step 3. Integer counts, proved.** The fractional parts $E_i=I_i-N_i$ are independent uniforms by the recursion in Step 1. Indeed, given $\mathcal U$ and the preceding fresh weights, each $E_i$ is a translate modulo one of an independent uniform. Separately each of $\sum_{i=1}^n E_i$ and $\sum_{i=1}^n W_i$ differs from $n/2$ by at most $n^{(1+\alpha)/2}$ outside probability $2e^{-2n^\alpha}$ by bounded differences. No independence of the two sums is used. On both good events,
$$
 \sum_{i=1}^n D_i\leq \sum_{i=1}^n N_i+2n^{(1+\alpha)/2}\,.
$$
Now use Step 2 with $H'=H+2$ and $s=\max(\theta,(1+\alpha)/2)<1-2\alpha$. Stationarity gives the last assertion, since the gaps have no atom at one.

## What remains

Open. On the typical configurations described by (FDY2), the upper cumulative data $X_i$ lie in unit intervals at the indices of the last product in (FDY1). The constraints between those indices are separate order inequalities. The prior law of the $X_i$ couples all these intervals, so (FDY1) does not give conditional independence of pieces after averaging. The target remains the lower bound
$$
 \operatorname{Cov}(Y_m,Y_{m+n}-Y_m)\geq -A(m+n)^\gamma
 \qquad(m,n\geq1)
$$
for some $A<\infty$ and $0\leq\gamma<1/4$. This is the same adjacency as [05, (B4)](../../main/results/05-slab/proof.md) by stationarity and symmetry of the covariance defect $2C(m,n)=v(m+n)-v(m)-v(n)$.
