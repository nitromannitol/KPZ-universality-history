# Opposite large increments on one antidiagonal

Use the uniform model and selected direction of [Theorem 6](predictors.md). Let $x_i=(i,-i)$ and $D_i=B(x_i,x_{i+1})$.

**Proposition 7. Proved, author claim pending review.** For every integer $k\ge1$,
$$
\mathbb P(D_0<-k,\ D_k>k)=0,\qquad
\mathbb P(D_0<-k)>0,\qquad
\mathbb P(D_k>k)>0.
\tag{LC22}
$$
In particular the stationary signed antidiagonal increments have no finite dependence range.

**Proof, proved.** Define $H(x)=-B(x,0)-x_1-x_2$. Then
$$
H(x)=1-\omega_x+\min_{i=1,2} H(x+e_i),\qquad D_i=H(x_{i+1})-H(x_i).
$$
If both inequalities in the joint event hold, choose $j\in\{1,k\}$ minimizing $H(x_j)$ over these two sites. Then each of $H(x_0),H(x_{k+1})$ exceeds $H(x_j)+k$. Follow minimizing steps from $x_j$ for $k$ steps to $z$. The costs are nonnegative, so $H(z)\le H(x_j)$. The first coordinate of $z$ is in $[j,j+k]$. The intervals $[0,k]$ and $[k+1,2k+1]$ cover the integer points of this interval. Thus at least one of $x_0,x_{k+1}$ can reach $z$ in $k$ up-right steps. Each step costs at most one, a contradiction.

By additivity, $D_i$ has the distribution of $I_0-J_0^0$ in the notation of Theorem 6. The support result [08, Corollary 2](../../results/08-sign/proof.md) gives $\mathbb P(I_0>k+1)>0$, which forces $J_0^0\le1$ by recovery. For the opposite sign choose an integer $r>2(k+1)$ and impose $I_i^1<1/4$ for $0\le i<r$ using the same support result at height one. Independently require $W_i^0>3/4$ for $0\le i<r$. Dominating the path first following $r$ horizontal steps then one vertical step, and using additivity at height one, gives
$$
J_0^0\ge\sum_{i=0}^{r-1}(W_i^0-I_i^1)> r/2.
$$
Thus $I_0\le1$ by recovery and both strict marginal bounds hold.

The deterministic joint exclusion works at every slope for every bounded law, with threshold $k$ times the width of the weight support after translation. The support argument here uses 08 only at the selected uniform direction. The exclusion leaves absolute covariance decay and the Brownian limit open.
