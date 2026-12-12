# Information in a finite vertical block about the infinite horizontal past

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let $g$ be their last-passage shape and $t_*$ the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. Use the point-to-point Busemann limit $B$ in direction $(t_*,1-t_*)$ from [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). We use additivity, recovery, stationarity, the finite second moments, absence of infinite straight recovering runs and the fact that edge increments are measurable in the weights weakly northeast of their starts. For the rate we use exactly the recorded R31 coalescence input of [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md), as specified below. Let
$$
 I_i^r=B((i,r),(i+1,r)),\qquad J_i^r=B((i,r),(i,r+1)),\qquad
 R_k=(J_0^r)_{0\le r<k},\quad Y=(I_i^0)_{i<0}\,.
$$
All information uses natural logarithms. We use $H$ for discrete entropy, $h$ for differential entropy and $\mathsf I$ for mutual information. Infinite lists denote their generated sigma fields.

**Theorem 1.** Author proof using the indicated inputs. For all $k\ge1$,
$$
 \mathsf I(R_k;Y)+\mathsf I(R_k;(J_0^r)_{r\ge k})\le C k^{3/4}\log^2(2k)\,.
 \tag{FE1}
$$
The same conclusion holds with the coordinates interchanged. Thus a block on either axis has at most this much information about the rest of its ray.

The proof extends the rounding and coalescence argument in [EN2–3](../entropy/information.md) to both outgoing sides of a square. The principal issue is that their edge sums obey a continuous equality fixed by the exterior. We use one height per distinct vertex and disclose the remaining scalar at a separate logarithmic cost.

## Proof

**Step 1. Heights on two sides.** Fix $n\ge1$, let $D=[-n,-1]\times[0,n-1]$ in integer coordinates and write $\mathcal O$ for the weights outside $D$, $\mathcal W$ for those in $D$. Put
$$
 F=([-n,-1]\times\{0\})\cup(\{-n\}\times[1,n-1]),\quad
 d=|F|=2n-1,\quad Z_z=B(z,(0,0)),\quad Z=(Z_z)_{z\in F}\,.
$$
Here and below an interval with lower endpoint larger than upper endpoint is empty. We will show
$$
 \mathsf I(Z;\mathcal O)\le C n^{3/4}\log^2(2n)\,.
 \tag{FE2}
$$
The boundary heights at the top $[-n,-1]\times\{n\}$ and right $\{0\}\times[0,n-1]$ are $\mathcal O$-measurable, by moving along the top and right via edge increments. In the square,
$$
 Z_z=\omega_z+\max(Z_{z+e_1},Z_{z+e_2})\,.
$$
Hence given $\mathcal D$, the weights outside $F$, all the other heights in the square are fixed. The map taking the free weights in $F$ to $Z$ is an invertible composition of successive translations in decreasing order of coordinate sum. It preserves Lebesgue measure on $\mathbb R^d$. Given $\mathcal D$, the law of $Z$ has density one on the image of $[0,1]^d$, so $h(Z\mid\mathcal D)=0$. Given any subfield its density is at most one, with finite averaged entropy by the second moments and the normal entropy bound.

For $\delta=1/n$ let $Q=(\lfloor Z_z/\delta\rfloor)_{z\in F}$. Its discrete entropy is finite by first moments. A cell has volume $\delta^d$. Each free weight varies by at most $2\delta$ within a cell given $\mathcal D$, by the inverse formula. Hence the cells meeting the support given $\mathcal D$ are contained in the image of $[-2\delta,1+2\delta]^d$. This gives $H(Q\mid\mathcal D)\le d\log((1+4\delta)/\delta)$, while $h(Z\mid Q)\le d\log\delta$. The chain rule yields
$$
 \begin{aligned}
 \mathsf I(Z;\mathcal O)
 &\le\mathsf I(Q;\mathcal O)+\mathsf I(Z;\mathcal D\mid Q)\\
 &=\mathsf I(Q;\mathcal O)+h(Z\mid Q)-h(Z\mid\mathcal D)+H(Q\mid\mathcal D)\\
 &\le H(Q\mid\mathcal W)+d\log(1+4\delta)\,.
 \end{aligned} \tag{FE3}
$$
The last step uses independence of $\mathcal W,\mathcal O$.

**Step 2. Counting exits.** For each $z\in F$ follow the recovering path up to its first exit from $D$, writing $K_z$ for its exit vertex on the top or right. Ties have probability zero since the two successor heights differ by independent continuous successor weights after conditioning on later levels, using a common reference on a later level. Paths meeting before exit therefore share an exit. For each side of $F$ in its natural order, break the list into consecutive runs of equal exits, keeping the two lists separate. Let $b$ be the total number of runs. Then
$$
 \mathbb E b\le C n^{3/4}\log(2n)\,.
 \tag{FE4}
$$
Indeed, for adjacent horizontal starts $(-j,0),(1-j,0)$ with $2\le j\le n$, the first path either visits the second start or moves to $(-j,1)$. In the latter case the two available successors $(-j,1),(1-j,0)$ are a translate of $(-1,1),(0,0)$. Neither path from these two sites can exit in $j-2$ steps. The exact R31 input is that the probability of no common vertex up to step $r$ from $(-1,1),(0,0)$ is at most $C r^{-1/4}\log(2+r)$ for $r\ge1$. Use this bound unconditionally with $r=j-2$, and the trivial bound for $j=2$. For adjacent vertical starts $(-n,n-j),(-n,n-j+1)$, a first step missing the second start produces the same pair up to translation and ordering, and the same estimate applies. Summation plus two initial runs proves (FE4).

Write $G(z,v)$ for the maximal total of weights from $z$ until first exit at $v$, omitting the exit vertex, with all earlier vertices in $D$. It is determined by $\mathcal W$ for every attainable pair. Additivity, domination and recovery give $Z_z=G(z,K_z)+Z_{K_z}$. Let $L=1+\max_{z\in F}|Q_z|$. The absolute heights on the two sides are bounded by the sum of all increments along the bottom and the left side of the square. Thus $\mathbb E L\le C n^2$.

Given $\mathcal W$, specify $b,L$, then for each run its first index, exit vertex and initial rounded height. There are at most $d(2n)(2L+1)$ choices per run after $b,L$ are given. The remaining rounded heights in a run of length $l$ are determined by the initial fractional remainder and the differences of $G$ inside the run. As the remainder ranges over $[0,1)$, each of the other $l-1$ floors changes at most once in the same direction, so at most $l\le 2n$ possibilities remain. Hence
$$
 H(Q\mid\mathcal W)\le H(b,L)+C\mathbb E b\log(2n)+\mathbb E[b\log(2L+1)]\,.
$$
A nonnegative integer of mean $m$ has entropy at most $\log(e(1+m))$ by comparison with a geometric law. This bounds the first term by $C\log(2n)$. Jensen's inequality with density $b/\mathbb E b$ bounds the last term by $\mathbb E b\log(1+2d\mathbb E L/\mathbb E b)\le C\mathbb E b\log(2n)$. Now (FE3) and (FE4) prove (FE2).

**Step 3. One side and the vertical continuation.** The horizontal increments $I_{-n}^0,\ldots,I_{-1}^0$ are determined by $Z$ using $Z_{(0,0)}=0$. The entire horizontal ray $(I_i^0)_{i\ge0}$ is $\mathcal O$-measurable. Thus (FE2), applied with coordinates interchanged and then translated, proves
$$
 \mathsf I(R_k;(J_0^r)_{r\ge k})\le C k^{3/4}\log^2(2k)\,.
 \tag{FE5}
$$
This interchange requires neither equality of the two slopes nor changing the chosen law. The proof uses the same translated pair in (FE4) and the assumptions for both edge directions.

Now take $n=k+1$ in the original square. Set $U=(J_{-n}^r)_{r\ge n}$. It is generated by $(J_0^r)_{r\ge n}$ and the weights $[-n,-1]\times[n,\infty)$. In fact an increment of a left column can be computed by maximizing up the column until the first east step, with the right-column heights as terminal data up to a common constant. For column $x$, right-column vertical increments $J_{x+1}^r$ determine
$$
 I_x^j=\sup_{s\ge j}\left(\sum_{r=j}^s\omega_{(x,r)}-\sum_{r=j}^{s-1}J_{x+1}^r\right),\qquad
 J_x^j=I_x^j+J_{x+1}^j-I_x^{j+1}\,.
 \tag{FE6}
$$
Domination proves the upper bound on each term and a finite recovering run attains equality. Iterate (FE6) to obtain the asserted dependence. The added weights are independent of the whole vertical ray on column zero. Consequently
$$
 \mathsf I(R_k;U)\le \mathsf I(R_k;(J_0^r)_{r\ge k})\,.
 \tag{FE7}
$$

**Step 4. The endpoint difference.** The variable $C_*=B((-n,n),(0,0))$ is $\mathcal O$-measurable. We claim
$$
 \mathsf I(R_k;C_*\mid U)\le C\log(2n)\,.
 \tag{FE8}
$$
Condition on $\mathcal D_0$, the weights outside $\{(0,j):0\le j\le k\}$. This field contains $U$ since $n=k+1$. Let $H_j=B((0,j),(0,n))$ for $0\le j\le n$. Then $H_n=0$ and
$$
 H_j=\omega_{(0,j)}+\max(H_{j+1},B((1,j),(0,n)))\,,\qquad 0\le j<n\,.
$$
The second argument is fixed under $\mathcal D_0$, by moving up column one and then left at height $n$. Conditional on $\mathcal D_0$, the vector $(H_j)_{0\le j<n}$ has density one on the feasible set by the same triangular change of variables as in Step 1. The linear change to $(R_k,H_0)$ has determinant of absolute value one, since $J_0^j=H_j-H_{j+1}$ for $0\le j<k$. Since
$$
 C_*=B((-n,n),(0,n))-H_0
$$
with the first term fixed, the conditional law of $C_*$ given $\mathcal D_0,R_k$ is uniform on its one-dimensional feasible set of length $\ell$. Simultaneously shifting all $H_0,\ldots,H_k$ by $s$ preserves $R_k$ and changes each inferred weight by at most $|s|$. Therefore $\ell\ge 2\Delta$ almost surely for
$$
 \Delta=\min_{0\le j\le k}\min(\omega_{(0,j)},1-\omega_{(0,j)})\,.
$$
A union bound gives $\mathbb P(2\Delta\le u)\le nu$, so $h(C_*\mid\mathcal D_0,R_k)=\mathbb E\log\ell\ge -1-\log n$. Both unconditional and averaged conditional upper entropy bounds are $C\log(2n)$ by $\mathbb E C_*^2\le Cn^2$. Monotonicity under conditioning gives (FE8).

**Step 5. The entire output.** The fields $R_k,U,C_*$ are all contained in $\mathcal O$. The bottom part of $Z$ determines $I_{-n}^0,\ldots,I_{-1}^0$. With $C_*$, the whole of $Z$ determines $J_{-n}^0,\ldots,J_{-n}^{n-1}$ by consecutive differences, including the common lower left vertex. Thus $Z,C_*,U$ determine the full vertical ray at $-n$. By (FE6) the remaining $I_i^0$ for $i<-n$ are generated from that ray and fresh weights on columns $x<-n$ at nonnegative heights. Those weights are independent of $(R_k,Z,C_*,U)$ by northeast measurability and the specified reference paths. It follows that
$$
 \begin{aligned}
 \mathsf I(R_k;Y)
 &\le \mathsf I(R_k;U,C_*,Z)\\
 &\le \mathsf I(R_k;U)+\mathsf I(R_k;C_*\mid U)+\mathsf I(\mathcal O;Z)\,.
 \end{aligned}
$$
Combining (FE2), (FE5), (FE7) and (FE8) proves (FE1). $\square$

## A summable bound for innovations

Let $Z^r=(I_i^r)_{i\ge0}$, now using the infinite ray in place of the finite vector $Z$ of the proof. For $k,j\ge1$ let
$$
 \alpha_j(k)=\mathsf I(I_0^0;(I_i^k)_{i\ge j}\mid (I_i^0)_{i\ge1})\,.
$$
A bounded natural innovation is a bounded real function $u(Z^0)$ such that $\mathbb E[u(Z^0)\mid(I_i^0)_{i\ge1}]=0$.

**Corollary 2.** Author proof using the inputs of Theorem 1. For every $k\ge1$,
$$
 \begin{aligned}
 \sum_{j=1}^{\infty}\alpha_j(k)
 &\le \mathsf I(R_k;Y)-\mathsf I(R_k;(I_i^k)_{i<0})\le C k^{3/4}\log^2(2k)\,,\\
 \sum_{j=1}^{\infty}\|\mathbb E[u(Z^0)\mid(I_i^k)_{i\ge j}]\|_2^2
 &\le 2C\|u\|_\infty^2 k^{3/4}\log^2(2k)\,.
 \end{aligned}\tag{FE9}
$$
In particular $\alpha_j(k)\le C k^{3/4}\log^2(2k)/j$. The second inequality is a bound on the first moment of the squared norms of the Wold coefficients of the transferred innovation.

**Proof.** We give the stationarity comparison from [QI1](../queue/information.md), keeping its difference of information terms. Fix $m\ge1$ and put $A=(I_i^k)_{-m\le i<0}$, $D=(I_i^0)_{-m\le i<0}$ and $R=R_k$. The axis interchange of (FE6) generates $Z^0,R$ from $Z^k$ and the slab weights on columns $i\ge0$ in rows $0,\ldots,k-1$. Those weights are independent of $(Z^k,A)$. Given $A,R$, the vector $D$ is generated by fresh independent weights in the rectangle $[-m,-1]\times[0,k-1]$, using boundary increments on the top and right, exactly as in Step 1 of Theorem 1. In particular
$$
 A\perp (R,Z^0)\mid Z^k,\qquad D\perp (Z^k,Z^0)\mid(A,R),\qquad
 D\perp Z^0\mid(Z^k,R)\,.
$$
By (FE5) with axes interchanged and by stationarity, $\mathsf I(A;Z^k)=\mathsf I(D;Z^0)<\infty$. Also $\mathsf I(R;A)\le\mathsf I(Z^k;A)$ and $\mathsf I(R;D)<\infty$ by (FE1). The chain rule gives
$$
 \begin{aligned}
 \mathsf I(D;Z^0)+\mathsf I(D;Z^k,R\mid Z^0)
 &=\mathsf I(D;Z^k,R)\\
 &=\mathsf I(D;R)+\mathsf I(A;Z^k\mid R)-\mathsf I(A;Z^k\mid D,R)\\
 &=\mathsf I(D;R)+\mathsf I(A;Z^k)-\mathsf I(A;R)-\mathsf I(A;Z^k\mid D,R)\,.
 \end{aligned}
$$
The right side is finite since $\mathsf I(A;Z^k\mid R)\le\mathsf I(A;Z^k)$. Cancel equal terms and use the conditional chain rule on $D$ in order $-1,-2,\ldots,-m$. By translation,
$$
 \sum_{j=1}^m\alpha_j(k)=\mathsf I(D;Z^k\mid Z^0)\le \mathsf I(D;R)-\mathsf I(A;R)\,.
$$
The two informations on the right increase to their infinite-list limits as $m\to\infty$ and the first is bounded by (FE1). This proves the first line of (FE9). Inclusion of the conditioned input rays gives monotonicity of $\alpha_j(k)$ in $j$.

For the second line enlarge each conditioning by $(I_i^0)_{i\ge1}$. The conditional mean given only this latter ray is zero. The difference of conditional means is at most $2\|u\|_\infty$ times the total variation distance between the two conditional laws of $I_0^0$, given the enlarged and original output-tail fields. Total variation here is the supremum of event probability differences. Its square is bounded by half the relative entropy by Pinsker's inequality, or by restricting to an event maximizing the probability difference and using the lower bound $4$ on the second derivative of binary relative entropy in its first argument. Integrating bounds the squared norm by $2\|u\|_\infty^2\alpha_j(k)$. Summing proves (FE9).

For the Wold interpretation let $U_j=\mathbb E[u(Z^0)\mid(I_i^k)_{i\ge j}]$. Orthogonality and the trivial tail of independent columns give $\|U_j\|_2^2=\sum_{l\ge j}\|U_l-U_{l+1}\|_2^2$. Thus the second sum in (FE9) is $\sum_{l\ge1} l\|U_l-U_{l+1}\|_2^2$. $\square$

The observable $I_0^0-\mathbb E I_0^0$ includes a generally nonzero term measurable in $(I_i^0)_{i\ge1}$. Estimate (FE9) does not control that term. The projective estimate (J1) remains open here.
