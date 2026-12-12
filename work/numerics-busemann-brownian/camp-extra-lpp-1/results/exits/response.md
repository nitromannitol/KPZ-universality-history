# Response to moving one end of a deletion

Use the setting of [the deleted-level identity](levels.md). Thus the weights are independent and uniform on $[0,1]$, $B$ is the point-to-point Busemann limit for the least maximizer of $g(t,1-t)+(t-1/2)^2$, and $z(r,j)=(r-j,j)$. Let $r\geq m\geq1$ and $n\geq1$. Let $\mathcal E$ contain all the weights outside the levels $r$ and $r+n$. Condition on $\mathcal E$ and write $U_j=\omega_{z(r,j)}$, $V_j=\omega_{z(r+n,j)}$. These two arrays have the independent product uniform law.

Write $L_x(i)$ for the ordinary passage value from $xe_1$ to $z(r,i)$ omitting the last weight. Let
$$
 b_j=B(z(r+n+1,j),z(r+n+1,0)),\quad B_j=\max(b_j,b_{j+1}),\qquad
 G(W)=\max_{0\leq i\leq r-m}(A_i+W_i),\quad A_i=L_m(i)+B_i\,.
$$
For $x=0,m$, let $F_x$ be the ordinary maximum from $xe_1$ to level $r+n+1$ with terminal scores $b_j$. Write $J^x_s$ for the second coordinate of its maximizing path at level $s$. We use conditional covariances
$$
 c_x=\operatorname{Cov}(F_x,G(U)-G(V)\mid\mathcal E)\,.
$$

**Theorem 1. Author proof.** There are nonnegative functions $K_i(W)$ depending on $(A_j)$ and the indicated array, zero for indices outside $[0,r-m]$, such that
$$
 \begin{aligned}
 c_x&=\mathbb E[K_{J^x_r}(U)-K_{J^x_{r+n}}(V)\mid\mathcal E],\\
 0\leq K_i(W)&\leq\tfrac12 W_i(1-W_i),\qquad
 \mathbb E\left[\sum_i K_i(W)\ \middle|\ \mathcal E\right]\leq \tfrac1{12}
 \end{aligned}
 \tag{DR1}
$$
for either array $W=U,V$. In particular $|c_x|\leq1/12$, $|c_0-c_m|\leq1/6$. On events of strictly positive probability at $m=n=1$ and $r=9$, the pair $(c_0,c_m)$ takes each of the four values
$$
 (0,1/12),\quad(0,-1/12),\quad (1/12,1/12),\quad(-1/12,-1/12)\,.
 \tag{DR2}
$$
The signs of both $c_0$ and $c_0-c_m$ can therefore fail conditionally even at one deleted level. This has no immediate implication for their unconditional signs. The quantity in [the ordered series (DL4)](levels.md) is $D(r;m,n)=\mathbb E(c_0-c_m)$.

The inputs on the direction and moments are [01](../../main/results/01-moments/proof.md) and [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](https://arxiv.org/pdf/2611.33433v1). The support argument uses [08, (S4) and (S5)](../../main/results/08-sign/proof.md).

## Proof

**Step 1. The response functions.** For independent uniform coordinates $W_i$, $0\leq i\leq r-m$, order the disclosures by increasing $i$. For $v\in[0,1]$ put
$$
 p_i(v)=\mathbb P\left(A_i+v>\max_{k\ne i}(A_k+W_k)\ \middle|\ W_0,\ldots,W_{i-1},\mathcal E\right).
$$
Take this to be one when there is no competitor. Define
$$
 K_i(W)=\int_0^1(\min(W_i,v)-W_i v)p_i(v)\,dv\,.
$$
The integrand is nonnegative and replacing $p_i$ by one gives the claimed upper bound. For a square-integrable test $f$ Lipschitz in each of these coordinates and with independent additional variables, the conditional covariance with $G(W)$ is
$$
 \mathbb E\left[\sum_i K_i(W)\partial_i f\ \middle|\ \mathcal E\right]\,.
 \tag{DR3}
$$
Indeed decompose the covariance by the martingale differences of these disclosures, first averaging any additional variables in $f$. Given previous disclosures, the $i$th term is a one-coordinate covariance of the two functions averaged over the undisclosed variables. For absolutely continuous functions $a,d$ with bounded derivatives and a uniform variable $W_i$ one has
$$
 \operatorname{Cov}(a(W_i),d(W_i))=\int_0^1\!\int_0^1(\min(u,v)-uv)a'(u)d'(v)\,du\,dv\,.
$$
This follows by integrating the covariance of $\mathbf1_{W_i>u},\mathbf1_{W_i>v}$. The derivative for the maximum after averaging the undisclosed variables is $p_i$ almost everywhere. The derivative of the averaged $f$ equals the corresponding average of its derivative by integration and Fubini. This proves (DR3) for the tests here, whose coordinate Lipschitz constants are at most one. Apply the formula to $f=F_x$ with $W=U$ and then $W=V$. The respective derivatives are the indicators of passage through the tested sites by uniqueness. This proves the first line of (DR1).

**Step 2. A sharp total mass estimate.** Apply (DR3) to $f=\sum_i W_i$. By integration by parts in each coordinate separately, with $\phi(w)=w(1-w)$, we obtain
$$
 \mathbb E\left[\sum_i K_i(W)\ \middle|\ \mathcal E\right]
 =\tfrac12\mathbb E[\phi(W_J)\mid\mathcal E],\qquad J=\operatorname{argmax}_i(A_i+W_i)\,.
$$
For arbitrary deterministic $A_i$, add competitors in order of nonincreasing $A_i$. The expectation of $\phi$ at the winner starts at $1/6$ and never increases. To see this, suppose a new competitor $k$ defeats the previous winner $i$. Write $d=A_i-A_k\geq0$ and set
$$
 H_i(u)=\prod_{j\ne i,\ j\ \text{previous}}\max(0,\min(1,u+A_i-A_j))\,.
$$
The contribution to the change from this previous winner is
$$
 \iint_{0\leq u,v\leq1,\ v>u+d}(\phi(v)-\phi(u))H_i(u)\,du\,dv\,.
$$
Reflect the domain by $(u,v)\mapsto(1-v,1-u)$. Averaging the two integrands gives
$$
 \tfrac12(v-u)(1-v-u)(H_i(u)-H_i(1-v))\leq0
$$
by monotonicity of $H_i$. Summing over previous winners proves the assertion and hence (DR1).

**Step 3. Support for monotone terminal profiles.** For every integer $l\geq1$ and nondecreasing list $a_0=0,a_1,\ldots,a_l$, every open neighborhood of that list contains
$$
 (B(z(l,j),z(l,0)))_{0\leq j\leq l}
 \tag{DR4}
$$
with positive probability. To prove this, on row $l+1$ prescribe horizontal increments at columns $i=0,\ldots,l-1$ within $\delta$ of $a_{l-i}-a_{l-i-1}$. By (S5) of 08, we can in addition require the increment at column $l$ to exceed any fixed $M$ and the conditional fourth moment of the vertical increment $J_{l+1}^{l}$ at $(l+1,l)$ to be at most the constant $K$ there. The following choice suffices.

The right boundary for a downward recursion through rows $l,\ldots,0$ is the collection $J_{l+1}^{s}$, $0\leq s\leq l$. For $s<l$ we have $J_{l+1}^{s}\leq1+J_{l+1}^{s+1}$ by (S4). Thus $\max_{0\leq s\leq l}J_{l+1}^{s}\leq l+J_{l+1}^{l}$. On the chosen upper event the conditional probability that $J_{l+1}^{l}\leq 1+(2K)^{1/4}$ is at least $1/2$. This event uses only weights in columns at least $l+1$ and the prescribed upper information. Fix $M>(l+2)(l+2+(2K)^{1/4})$. It follows that the upper event, the right boundary bound and the further prescription of every weight in $[0,l]\times[0,l]$ to be below $\delta$ hold together with positive probability.

In column $l$ the horizontal increment at each downward update drops by at most $J_{l+1}^{s}$ and increases by at most one, by (S4). The choice of $M$ keeps it above the right boundary throughout. Thus the vertical increments on column $l$ throughout the rectangle are its own weights, each at most $\delta$. For $i<l$, (S4) gives
$$
 J_i^s\leq\delta+J_{i+1}^s\leq(l+1)\delta\,.
$$
The heights at $(l-j,j)$ and $(l-j,l+1)$ therefore differ by at most $(l+1)^2\delta$ for every $0\leq j\leq l$. The horizontal prescriptions on the top row give (DR4) on choosing $\delta$ sufficiently small. The event that (DR4) lies in the neighborhood depends only on weights at levels at least $l$ by the point-to-point limit.

**Step 4. Both conditional signs.** Set $m=n=1$, $r=9$, so the terminal level is $11$. The two varied levels are $9$ and $10$. In the lower slab at levels $0,\ldots,8$ and in the nonnegative quadrant prescribe weights arbitrarily close to one on column two and arbitrarily close to zero off that column. In the limiting deterministic prescription,
$$
 L_0(7)=L_1(7)=7,\qquad L_x(i)=0\quad (i\geq8\text{ reachable from }x),\qquad L_x(i)\leq7
$$
for all reachable $i$ and $x=0,1$. The first equalities use every available weight of column two, at levels $2,\ldots,8$. All claims concern only finitely many weights.

By (DR4) with $l=11$ take $b_j$ arbitrarily close to the following nondecreasing scores, independently of the lower prescriptions,
$$
 b_0=\cdots=b_7=0,\qquad b_8=10,\qquad b_9=b_{10}=10+a,\qquad b_{11}=10+a+e,
 \qquad a\in\{4,11\},\quad e\in\{0,30\}\,.
$$
Consequently $B_i$ is near zero for $i<7$, near $10$ for $i=7$, near $10+a$ for $i=8,9$ and near $10+a+e$ for $i=10$. For every $U,V$ in the uniform cubes the maximizing index of $G$ is $7$ if $a=4$ and $8$ if $a=11$. The scores in $F_x$ are
$$
 L_x(i)+U_i+V_j+B_j,\qquad j\in\{i,i+1\}\,.
$$
For $x=1$ the maximizing pair is $(7,8)$. It beats $(7,7)$ by at least $a-1$ at the limiting prescription, every $i\geq8$ by at least $7-2$, and every $i\leq6$ by at least $a-2$. For $x=0$ the same conclusion holds if $e=0$. When $e=30$ the maximizing pair for $x=0$ is $(9,10)$, since this is the only way to reach $j=10$ and its advantage is at least $30-7-2$. The strict gaps make the conclusions valid on fixed sufficiently small neighborhoods of the prescriptions simultaneously for every $U,V$.

Now $c_1$ is the covariance of $U_7+V_8$ with $U_7-V_7$ for $a=4$ or with $U_8-V_8$ for $a=11$. These are $1/12$ and $-1/12$. For $e=0$ we have $c_0=c_1$ and for $e=30$ we have $c_0=0$. This proves (DR2).
