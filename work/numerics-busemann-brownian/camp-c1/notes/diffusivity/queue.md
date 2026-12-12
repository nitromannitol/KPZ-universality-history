# Two identities for the horizontal queue

Use the selected stationary horizontal process of [REPORT](REPORT.md). Write $A_i$ for the input increment, $I_i$ for the output increment and $W_i$ for the independent fresh uniform weight. With $J_i$ the vertical increment to the input, the local update is
$$
I_i=W_i+(A_i-J_{i+1})^+,\qquad
J_i=W_i+(J_{i+1}-A_i)^+.
$$
We call $i$ idle when $A_i>J_{i+1}$ and busy otherwise. Ties have probability zero because the fresh $W_{i+1}$ enters $J_{i+1}$ additively. Let $K(i)$ be the greatest idle index at most $i$. The run estimate (M1) in [01](../../results/01-moments/proof.md) gives almost surely finite busy runs in both directions, with all finite moments for their lengths at a fixed index. Let $QF(A)=\mathbb E_W F(I)$.

**Lemma 1. Proved at author level.** Let $F$ be a continuously differentiable function of finitely many coordinates with bounded derivatives. Set $G_i=\partial_i F(I)$ and $H_i=G_{K(i)}$. Then
$$
\partial_{A_i} F(I)=H_i,\qquad
\partial_{W_i} F(I)=G_i-H_{i-1},\qquad
\partial_i QF(A)=\mathbb E_W H_i.
\tag{D4}
$$
For any real $c$ put $N_c(F)=\mathbb E\sum_i(A_i-c)(\partial_i F(A))^2$. Then
$$
N_c(F)-N_c(QF)
=\mathbb E\sum_i (A_i-c)\operatorname{Var}_W H_i
+\mathbb E\sum_i (W_i-c)(G_i^2-H_{i-1}^2).
\tag{D5}
$$
The variance on the right is taken at a fixed input. In particular $N_c$ need not be positive when $c>0$.

Proof. An input perturbation at $i$ passes to the first idle on its left, including $i$ itself. A service perturbation at $i$ increases $I_i$ and decreases $I_{K(i-1)}$ by the same amount. These assertions follow by iterating the displayed recursion for infinitesimal changes, since every comparison up to that first idle is strict. For arbitrary finite changes in one input coordinate the sum of absolute output changes is at most the absolute size of the change. At each subsequent site to the left the output change has sign opposite to the incoming workload change, while the remaining workload change has the same sign, allowing zeros in both cases. Their absolute values sum to the magnitude of the incoming change. At the initial site the absolute change splits into the output and the opposite workload change. This gives dominated convergence for the third identity in (D4).

For each idle $l$, let $j$ be the next idle strictly to its right. The output increments at $l+1,\ldots,j-1$ are their services, while $J_l=W_l$ and $J_j=W_j$. Summing $I_i=A_i+J_i-J_{i+1}$ gives
$$
\sum_{i=l}^{j-1}(A_i-c)=I_l-W_l+\sum_{i=l+1}^{j}(W_i-c).
$$
Multiply by $G_l^2$ and sum over idle $l$. The service at $i$ in the last sum is paired with $G_{K(i-1)}^2$. All idle excesses $I_l-W_l$ at nonidle sites vanish. Thus
$$
\sum_i (A_i-c)H_i^2
=\sum_i(I_i-W_i)G_i^2+\sum_i(W_i-c)H_{i-1}^2.
$$
The sums have finite absolute first moments by the finite support and uniform bound for $G$, the displayed busy interval identity with $c=0$, and the run and moment estimates of 01. Apply stationarity and the last identity of (D4) to obtain (D5).

**Local estimate. Proved.** At fixed input and all services except $W_{i+1}$, whenever $i$ is idle write $s=A_i-J_{i+1}$ for its slack. Then
$$
\mathbb E\left[\mathbf1_{\{i\text{ idle}\}}(1-W_{i+1}-s)^+
   (G_i-H_{i-1})^2\right]
\le 4\mathbb E\left[\operatorname{Var}_{W_{i+1}}H_i+
                         \operatorname{Var}_{W_{i+1}}H_{i-1}\right].
\tag{D6}
$$
On the left use the slack only on the idle event. Indeed a redraw of $W_{i+1}$ above $W_{i+1}+s$ makes $i$ busy, so the new $H_i,H_{i-1}$ agree. In the original idle configuration $G_i=H_i$. Use the squared triangle inequality and the variance formula for the two independent draws. Each variance on the right is at most the corresponding full conditional variance after expectation.

**Lemma 2. Proved at author level.** A deterministic change in two rows can preserve all output heights and switch a specified busy site $i$ to an idle with positive slack satisfying $W_{i+1}+s<1$, without changing any other idle statuses of this row.

Proof. Write $z_k,a_k,b_k$ for the heights in three consecutive rows, listed from upper to lower. Thus $I_k=b_k-b_{k+1}$ and the two service rows are
$$
V_k=a_k-\max(z_k,a_{k+1}),\qquad
W_k=b_k-\max(a_k,b_{k+1}).
$$
Work with strictly interior services $0<V_k,W_k<1$, no ties in the original decisions, and an idle to each side of $i$. Let $j>i$ be the nearest idle on the right. Choose
$$
0<s<\min(I_i,1-W_{i+1},\ldots,1-W_j).
$$
Replace $a_k$ for $k\le j$ by
$$
a_k'=\max\{a_k,b_{i+1}+s-(k-i)^+\}.
$$
At $j$ the second term is at most $b_j-1+s<a_j$, since the intermediate output increments on $[i+1,j)$ are services. Thus $a'_j=a_j$. For $k\le i-1$ the barrier is strictly below $b_i$ and hence below $b_{k+1}$. For $i<k<j$ the barrier is at most $b_k-1+s<b_{k+1}$. Consequently the lower services are unchanged except at $i$, where $W_i'=I_i-s$ lies strictly between zero and one. An earlier idle $l<i$ has $a_l>b_{l+1}\ge b_i$, so only finitely many sites change.

The barrier is nonincreasing with steps in $[0,1]$. Taking its maximum with the middle heights preserves $a_k'\ge\max(z_k,a_{k+1}')$ and $a_k'\le1+\max(z_k,a_{k+1}')$. Hence all upper services lie in $[0,1]$. To make them strictly interior, take a sufficiently small convex combination of this barrier with a line of slope $-1/2$ on the finite changed window and its two fixed endpoints. All strict bounds on the barrier at $l,j$, on $k\ne i$, and at $i$ persist. For example one may choose the line through $(i,b_{i+1}+s)$ so the slack is unchanged. The new barrier has all consecutive decrements strictly between zero and one. The two inequalities for upper services are then strict, including when the maximum uses an unchanged height at one end. No vertex outside the window changes.

**Open.** For $c=0$, the second summand of (D5) contains $W_i(G_i-H_{i-1})^2$ and the cross term $2W_i H_{i-1}(G_i-H_{i-1})$. The first expression is useful in a weighted Poincaré inequality. There is no bound absorbing the cross term. Lemma 2 establishes feasibility. The max operation can map a positive volume of middle heights to fixed values, so it gives no integral comparison under the i.i.d. measure. Strong idles also remain a separate problem. If $I_i>2$, then $A_i-J_{i+1}=I_i-W_i>1$ and the factor in (D6) vanishes for every input producing this output. Even the probability of a busy on a full redraw given $A$ can vanish. In fact
$$
\mathbb P_W(i\text{ busy}\mid A)>0
\quad\Longleftrightarrow\quad
\exists k\ge1:\ \sum_{j=i}^{i+k-1} A_j< k
$$
almost surely. This follows from the workload supremum, since $\mathbb EA_i>1/2$ by 01 ensures a finite maximizer. Each strict inequality on the right can be met by choosing $k$ consecutive services sufficiently near one. If $\mathbb E A_i>1$, the right side fails with positive probability. The cumulative walk of $A_i-1$ tends to infinity and has an attained minimum on the nonnegative half-line. At such an index every forward partial sum is nonnegative, and stationarity gives the claim. No inequality $\mathbb E A_i>1$ at $t_*$ is used or asserted.
