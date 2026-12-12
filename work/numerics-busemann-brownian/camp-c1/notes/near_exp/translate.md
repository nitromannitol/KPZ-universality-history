# Summing the translates of the product-equilibrium inverse

Use [Theorems 20](tag.md) and [21](aggregation.md) with the same parameter $0<z<1$. On $\mathbb Z$ let $\nu$ be product geometric with masses $(1-z)z^k$ per site. Write $b_i=\mathbf1_{\{x_i>0\}}$, $V_i=1-b_i$ and $\mathcal D_i=\Delta_i-\Delta_{i+1}$. The generators on local tests transfer a unit from each nonempty queue at rate one,
$$
 \mathcal K F(x)=\sum_i b_i(x)(F(x-e_i+e_{i-1})-F(x)),\qquad
 \mathcal K^* F(x)=\sum_i b_i(x)(F(x-e_i+e_{i+1})-F(x)).
$$
The sums have finitely many nonzero terms. They are adjoint on local functions under $\nu$, for instance by restricting to any finite interval with the tests supported strictly inside and using the open-tandem adjoint. Put
$$
 f_s=\mathbf1_{\{x_s=0,x_{s+1}=1\}}-\mathbf1_{\{x_s=1,x_{s+1}=0\}} .
$$
Let $U^{(s)}$ be the limit of Theorem 21 started on sites $s,s+1,\ldots$.

**Theorem 22. Author proof.** For each local $F\in L^2(\nu)$ the series
$$
 \mathcal R(F)=\sum_{s\in\mathbb Z}\langle U^{(s)},F\rangle
\tag{NY1}
$$
converges absolutely. It defines a translation-invariant linear functional with $\mathcal R(1)=0$ and
$$
 \mathcal R(-\mathcal K^* F)=\sum_{s\in\mathbb Z}\langle f_s,F\rangle.
\tag{NY2}
$$
If $F$ is supported in a length-$n$ interval, then
$$
 \sum_s|\langle U^{(s)},F\rangle|\le C_z n^{3/2}\|F-\mathbb E_\nu F\|_2 .
\tag{NY3}
$$
For a test of at most $r$ consecutive block totals inside that interval the right side can be replaced by $C_z (1+r)\sqrt n\|F-\mathbb E_\nu F\|_2$. A version $\mathcal R_0$ of the functional satisfying the same equation and $\mathcal R_0(x_i)=0$ is obtained by a density adjustment below.

This is a solution of the equation on local tests for the order-two source in gap coordinates. In the binary ring of [Theorem 6](ring.md), labeling the particles from left to right with $x_i$ the gap after particle $i$, the signed count $\#1011-\#1101$ is $\sum_i(\mathbf1_{10}-\mathbf1_{01})(x_i,x_{i+1})$. Reflecting the gap labels exchanges the directions of the generator and gives the sign in (NY2). The present construction neither asserts uniqueness for the infinite-volume equation nor justifies differentiating an infinite-volume stationary law in the atom parameter.

## Step 1. Uniform summability of two-tag probabilities

Fix $i<j$. For $s\le i$ let $B_{ij}^{(s)}$ be the two-tag probability (NW7) on the open interval of queues $[s,j]$, with tags started at $i,j$. Thus the initial states are $x_s,\ldots,x_j$, Poisson input is at $j$ and the event is an exit by the first tag at $s$ while the second tag is at $s+1$ and this ordinary queue is empty, with the tags still distinct.

Pointwise in the initial counts one has
$$
 \beta_{ij}=\sum_{s\le i} B_{ij}^{(s)}\le1 .
\tag{NY4}
$$
To see this, fix any lower index $l\le i$ and couple all the events with $l\le s\le i$ by using the process on $[l,j]$. Ordinary queues on each $[s,j]$ are autonomous. The tag that crosses from $s$ to $s-1$ in this coupling exits the process restricted to $[s,j]$ at that instant. Stop at collision or exit of the first tag from $[l,j]$. Before stopping, with tag positions $P<Q$, the total rate of counted jumps, including the possible last exit, is
$$
 \mathbf1_{\{Q=P+1\}}V_P V_Q.
$$
The collision rate is $\mathbf1_{\{Q=P+1\}}V_Q$. Each level $s$ can give at most one counted jump, and there is at most one collision. Integration of the rates up to stopping proves the bound on the sum of the probabilities. More formally one can first stop also at a deterministic time $t$ and then let $t$ tend to infinity by monotone convergence. Letting $l$ decrease proves (NY4). The events at distinct $s$ need not be disjoint.

## Step 2. Martingale differences on a test interval

Let $F$ be supported on $[a,b]$ with $n=b-a+1$. Set
$$
 F_j=\mathbb E[F\mid x_a,\ldots,x_j]-\mathbb E[F\mid x_a,\ldots,x_{j-1}],
 \qquad a\le j\le b.
$$
For $j=a$ the second mean is unconditional. Use $J_j$ for the centered one-site inverse of $\Delta_j$ as in Theorem 15. It sums its argument over $0\le k<x_j$ in coordinate $j$ and subtracts its conditional mean over that coordinate. Its operator norm is bounded by $\sqrt z/(1-\sqrt z)$ by the one-site inequality of Theorem 12. For our centered $F_j$ let
$$
 G_j=J_j^* F_j=\sum_{n'>x_j} z^{n'-x_j} F_j(x_a,\ldots,x_{j-1},n').
$$
The formula follows by swapping the two sums first for finite support and then by boundedness. All $G_j$ are supported on $[a,j]$.

If $s>j$, then $U^{(s)}$ is independent of $F_j$. If $s=j$, its projection on the first queue is
$$
 u(x_j)=(1-z)(z-b_j).
$$
Indeed averaging the two-queue source over the second site gives $(1-z)(z V_j-\mathbf1_{\{x_j=1\}})$, equal to $(1-z)K_1 b_j$. Projection to the first site intertwines the generators as in (NG4), and the inverse is mean zero. If $s<j$, projecting $U^{(s)}$ onto the queues through $j$ gives the finite inverse on $[s,j]$. Since $F_j$ is centered in coordinate $j$ we may pair its $J_j^*$ transform with the last gradient of this inverse. By (NW3),
$$
 \langle U^{(s)},F_j\rangle
 = z\sum_{i=s}^{j-1}\langle B_{ij}^{(s)},\mathcal D_i G_j\rangle.
\tag{NY5}
$$
This computation also holds if the test uses sites earlier than $s$, by independence of those coordinates from the inverse.

For $i<a-1$ the difference $\mathcal D_i G_j$ vanishes. Using (NY4) and nonnegativity gives
$$
 \sum_{s<j}|\langle U^{(s)},F_j\rangle|
 \le z\sum_{i=a-1}^{j-1}\mathbb E_\nu|\mathcal D_i G_j|
 \le C_z(j-a+1)\|F_j\|_2 .
$$
The last bound uses the uniform operator norms of the differences and $J_j^*$. Together with the $s=j$ term, Cauchy–Schwarz in $j$ and orthogonality give (NY3). If $F$ depends only on the totals on at most $r$ consecutive blocks partitioning the interval, $G_j$ depends only on the preceding full block totals, the total before $j$ in its block, and $x_j$. Thus $\mathcal D_i G_j$ vanishes except at boundaries of these blocks and at $i=j-1$, at most $r+1$ indices. This proves the sharper bound. The same statement with a changed numerical constant applies if unused intervals are inserted, by treating those as further blocks.

In particular there is an exact expression
$$
 \mathcal R(F)=\sum_{j=a}^b\left(\mathbb E_\nu[u(x_j)F_j]
      +z\sum_{i=a-1}^{j-1}\mathbb E_\nu[\beta_{ij}\mathcal D_i G_j]\right).
\tag{NY6}
$$

## Step 3. Generator and normalization

For each fixed $s$, choose an interval $[l,m]$ with $l\le s$, $m\ge s+1$ and with the support of $F$ strictly inside it. On this interval the finite inverse on $[s,m]$ ignores the earlier sites and still solves the equation with source $f_s$, by autonomy. The adjoint on $F$ agrees with $\mathcal K^* F$. Project $U^{(s)}$ to that finite interval using the martingale identity and apply the finite adjoint relation. This gives
$$
 \langle U^{(s)},-\mathcal K^* F\rangle=\langle f_s,F\rangle.
$$
The left side sums absolutely by (NY3) applied to the local $L^2$ function $-\mathcal K^* F$. The right side vanishes for all but finitely many $s$ by independence and centering. This proves (NY2). Translation invariance follows from absolute convergence and the translated construction.

For the single-coordinate test $x_0$ one has $G_0=z(x_0+1)/(1-z)$ by direct summation, and (NY6) gives
$$
 \mathcal R(x_0)=-z(1-z)-\frac{z^2}{1-z}\,\mathbb E_\nu \beta_{-1,0}.
$$
Set
$$
 \mathcal T_z(F)=\frac1z\sum_i\operatorname{Cov}_\nu(x_i,F),\qquad
 \mathcal R_0(F)=\mathcal R(F)-(1-z)^2\mathcal R(x_0)\mathcal T_z(F).
$$
The sum in $\mathcal T_z$ is finite and $\mathcal T_z(x_i)=(1-z)^{-2}$. This is the derivative of the product mean with respect to $z$ for local tests by differentiating the finite product of probabilities. This remains justified on local $L^2(\nu)$ by Cauchy–Schwarz, since on a fixed number of sites the density ratios for nearby parameters and their first two derivatives have bounded second moments in a neighborhood of $z$. Invariance of the product mean for all such parameters implies $\mathcal T_z(\mathcal K^* F)=0$. This proves the claimed normalization. $\square$

