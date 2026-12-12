# Correctors on down-right paths

Let $B^c(x,y)=B(x,y)-\mu\cdot(y-x)$ for the selected cocycle of [REPORT](REPORT.md). Write $h_x=B^c(x,x+e_1)$ and $j_x=B^c(x,x+e_2)$, with $h=h_0$. Put
$$
 \mathcal H_x=\sigma(h_{x+i e_1}:i\geq0),\qquad \mathcal H=L^2_0(\mathcal H_0).
$$
We use real centered square integrable functions and write $f_x$ for a translate of $f\in\mathcal H$. Write $S,Q$ as in [noise](noise.md), so $S f=f_{e_1}$ and $(Qf)_{e_2}=\mathbb E[f\mid\mathcal H_{e_2}]$. Their adjoints
$$
 P f=\mathbb E[f_{-e_1}\mid\mathcal H_0],\qquad
 R f=\mathbb E[f_{e_2}\mid\mathcal H_0]
$$
are commuting contractions by the queue formula. Define
$$
 u=P h,\qquad v=-\mathbb E[j_0\mid\mathcal H_0],\qquad
 G(i,l)=\mathbb E[B^c(-i e_1+l e_2,0)\mid\mathcal H_0]\quad(i,l\geq0).
$$
Thus $\|G(n,0)\|_2=b_n^-$ from [Proposition 1](REPORT.md). This note uses the author claims of [01](../../results/01-moments/proof.md) and [09, (L1)](../../results/09-labels/proof.md).

## Proposition 16. Two equivalent corrector equations

Author claim. The following are equivalent.

1. $\liminf_n\|G(n,0)\|_2<\infty$.
2. $\liminf_n\|G(0,n)\|_2<\infty$.
3. There is $g\in\mathcal H$ satisfying either of the equations
$$
 (1-P)g=u,\qquad (1-R)g=v.\tag{G1}
$$
4. There is $g\in\mathcal H$ such that the two increments
$$
 D_x=h_x+g_x-g_{x+e_1},\qquad K_x=j_x+g_x-g_{x+e_2}\tag{G2}
$$
satisfy
$$
 \mathbb E[D_x\mid\mathcal H_{x+e_1}]=0,\qquad \mathbb E[K_x\mid\mathcal H_x]=0.\tag{G3}
$$

Under any of the four conditions, $g$ is unique and solves both equations. Along every fixed deterministic down-right path, the increments $D$ on the right steps and $-K$ on the down steps are reverse martingale differences for the filtration revealing the outgoing horizontal rays and the down-step increments from each vertex onward. For each $i,l$,
$$
 G(i,l)=g-P^iR^l g,\qquad
 \lim_{i+l\to\infty} G(i,l)=g\quad\text{in }L^2.\tag{G4}
$$
In particular the reversed natural predictors of the signed antidiagonal sums of [Theorem 6](antidiagonal.md) converge in $L^2$ too. The conditioning in item 2 uses a horizontal ray, which may convey more information than the natural vertical observations below the endpoint.

**Step 1. Causality and additivity, proved.** From a horizontal ray at $x$ and all weights strictly below its row at columns at or to the right of $x$, one recovers the horizontal rays at every $x+i e_1-l e_2$ with $i,l\geq0$, as well as every $j_{x+i e_1-l e_2}$ with $l\geq1$. Indeed (J7) and (J8) of [REPORT](REPORT.md) apply to each new row. These lower weights are independent of all variables from the environment at or above the row of $x$. In particular, when conditioning a variable from above on the ray at $x$ and then on observations below, conditioning first on that ray and integrating its conditional expectation against the observations gives the same result as direct conditioning. This follows by adjoining the independent lower weights to the ray before applying the tower property. For a shift to the right, use the nesting of rays. Consequently
$$
 \mathbb E[f_{-i e_1+l e_2}\mid\mathcal H_0]=P^i R^l f.
$$
Both orders agree since $P R=R P$. Following first right then down, or first down then right, in the definition of $G$ gives
$$
 G(i,l)=R^l U_i+V_l=U_i+P^i V_l,\qquad
 U_i=\sum_{a<i}P^a u,\quad V_l=\sum_{b<l}R^b v,\tag{G5}
$$
with sums starting at zero. For example a downward step ending at height $b$ contributes $\mathbb E[-j_{b e_2}\mid\mathcal H_0]=R^b v$. At $(i,l)=(1,1)$ the compatibility relation is
$$
 (1-R)u=(1-P)v.\tag{G6}
$$

**Step 2. Escape of the upper prefix, proved.** For every $f\in\mathcal H$,
$$
 \lim_{T\to\infty}\|P^T f\|_2=\lim_{T\to\infty}\|R^T f\|_2=0.\tag{G7}
$$
For $P$ this follows from the trivial column tail as in [Proposition 2](REPORT.md). Put $\rho=t_*/(1-t_*)$. For each $0<\epsilon<\rho$ and $A>0$, bounded $f$ with $\mathbb E[f\mid\mathcal H_{m e_1}]=0$ at $1\leq m\leq(\rho-\epsilon)T$ satisfy
$$
 \|R^T f\|_2\leq C_{\epsilon,A} T^{-A}\|f\|_\infty.\tag{G8}
$$
In fact take a copy of the upper ray at height $T$ with the same tail from column $m$ and conditionally independent prefix given that tail, independent of the fresh weights of the strip. The bottom rays in the two constructions agree unless one of the two recovering paths from zero enters the top before column $m$. To verify this use the strip maximum as in [noise, (N3)](noise.md). For each start at column $i\geq0$ on the bottom, its first entrance to the top is to the right of or equal to the entrance from zero by order of the unique recovering paths. If both entrances from zero are at least $m$, all maxima may therefore be restricted to endpoints with column at least $m$. Comparing the maximizing values for consecutive starts using column $m$ on the top as reference now uses only the common tail and the strip, giving agreement. Each construction has the stationary law, so the failure probability is at most $C_{\epsilon,A} T^{-2A}$ by (L1) summed over possible entrance vertices. Indeed their horizontal fractions are bounded strictly below $t_*$. For every $L^2$ test function of the bottom ray the scalar product of the original upper $f$ with the test on the copied bottom is zero. Subtracting and using Cauchy–Schwarz on the failure event proves (G8). For fixed bounded centered $f$, the variables $f-\mathbb E[f\mid\mathcal H_{m e_1}]$ converge to $f$ in $L^2$ by the column tail. Apply (G8) at each fixed $m$ and then use contraction and density for all $f$, proving (G7).

**Step 3. Compatibility, proved.** If a subsequence $U_i$ is bounded, its weak limit on a further subsequence is a solution of the first equation of (G1), since $(1-P)U_i=u-P^i u\to u$ by (G7). The analogous assertion for $V_l$ uses the second equation. From the first equation and (G6), the difference $(1-R)g-v$ belongs to $\ker(1-P)$, which is zero by (G7). The other implication and uniqueness follow in the same way. Taking conditional expectations in (G2) gives (G3) exactly when both equations hold. Substituting in (G5) gives (G4), where strong convergence follows by commutation, contraction and (G7). This proves equivalence.

**Step 4. The path filtration, proved.** For a path $x_0,x_1,\ldots$ with steps $e_1,-e_2$, let $\mathcal F_k$ be generated by $\mathcal H_{x_r}$ for $r\geq k$ and by $j_{x_{r+1}}$ for downward steps with $r\geq k$. For a finite path stop these observations at its final vertex. A corrected step is measurable in $\mathcal F_k$ and uses only weights on or above the endpoint row. By Step 1, $\mathcal F_{k+1}$ lies between the endpoint ray and that ray augmented by independent weights strictly below its row. Hence the conditional means in (G3) give zero given $\mathcal F_{k+1}$. The predictor of the original sum before a fixed vertex against $\mathcal F_k$ is the translate of $G(i,l)$ by the same argument. Conditioning further on just the chosen observed future increments of the path gives the corresponding projection of $G(i,l)$. With a fixed endpoint and fixed forward observations, convergence of these projections follows from (G4), including a staircase realization of the signed antidiagonal with each step $e_1$ followed by $-e_2$. $\square$

## Proposition 17. Approximate simultaneous correctors

Author claim. Put
$$
 V(N)=\max_{1\leq n\leq N}\max\{v(n),\operatorname{Var} B(0,ne_2)\},\qquad
 g_N=N^{-2}\sum_{0\leq i,l<N}G(i,l).
$$
Write $D_N,K_N$ for (G2) at zero using $g_N$ in place of $g$. For every $N\geq1$,
$$
 \begin{aligned}
 \|g_N\|_2&\leq2\sqrt{V(N)},\\
 \max\{\|P D_N\|_2,\|\mathbb E[K_N\mid\mathcal H_0]\|_2\}
 &\leq \sqrt{V(N)}/N,\\
 \max\{\|D_N\|_2,\|K_N\|_2\}&\leq 7\sqrt{V(N)/N}.
 \end{aligned}\tag{G9}
$$
If $V(N)=O(N)$ at an unbounded sequence of lengths, a subsequence of the pairs $(D_N,K_N)$ converges weakly in $L^2$ to a pair $(D,K)$ satisfying (G3) and
$$
 D_0-D_{e_2}=K_0-K_{e_1}.\tag{G10}
$$
This does not assert that the weak limit is nonzero or that it approximates the horizontal sums in the required norm.

**Proof.** Splitting the defining increment of $G(i,l)$ into its axis parts and projecting gives the first bound. By (G5), using $G(i+1,l)=u+P G(i,l)$ and its downward analogue, the errors $u-(1-P)g_N$ and $v-(1-R)g_N$ are
$$
 N^{-2}\sum_{l<N}\big(G(N,l)-G(0,l)\big),\qquad
 N^{-2}\sum_{i<N}\big(G(i,N)-G(i,0)\big)
$$
respectively. Each difference has norm at most $\sqrt{V(N)}$ by additivity and projection. The two errors are $P D_N$ and $-\mathbb E[K_N\mid\mathcal H_0]$. This proves the second bound. For the horizontal path of length $N$ subtract from each corrected increment its conditional mean given the endpoint ray. The differences are mutually orthogonal by the argument of Step 4. Their sum has norm at most $\sqrt{V(N)}+2\|g_N\|_2+\sqrt{V(N)}$ by telescoping the corrections and using the drift bound. Divide by $\sqrt N$ and add back a single conditional mean. This proves the last bound for $D_N$. Use a downward path for $K_N$. Weak subsequential compactness under the given hypothesis and bounded linearity of the relations yield (G3) and (G10). $\square$

## Proposition 18. A lower bound on the relative variances

Author claim. Suppose a stationary centered square-integrable pair $(D,K)$ of translated functions of the weights satisfies (G3) and (G10), with $D$ measurable in $\mathcal H_0$ and $K$ measurable in the upper ray $\mathcal H_{e_2}$ together with the row-zero weights in columns at least zero. Then
$$
 \|K\|_2^2\geq \rho \|D\|_2^2.\tag{G11}
$$
In particular this applies to the weak limits of Proposition 17. For the exact pair of Proposition 16 there is equality and both norms are positive under the additional author claims of [04](../../results/04-spread/proof.md) and [Theorem 14](envelope.md).

**Proof.** The horizontal $D$ variables in a row are mutually orthogonal. The $K$ variables in a column are also mutually orthogonal. Indeed the variables strictly below a given $K$ are measurable from its bottom ray and independent weights strictly below, by Step 1. Fix $0<\epsilon<\rho$, put $m=\lfloor(\rho-\epsilon)T\rfloor$, let $X,Y$ be the $D$ sums from column zero up to but excluding $m$ on rows $0,T$ respectively, and $Z_i=\sum_{r<T}K_{i e_1+r e_2}$. By (G8),
$$
 \mathbb E[XY]=o(T).
$$
For bounded $D$, apply (G8) to the function defining $Y$, with zero conditional expectation given the ray from column $m$ and sup norm at most $m\|D\|_\infty$, and test against $X$. For general $D$, clip it at height $L$ and center the clipped function given $\mathcal H_{e_1}$. This gives bounded innovations $D^{[L]}$ converging in $L^2$ to $D$. Orthogonality of their differences with $D$ across distinct positions bounds the error in the cross expectation by $C m\|D-D^{[L]}\|_2\|D\|_2$. This proves the estimate by sending $T$ and then $L$ to infinity.

The variable $Z_m$ is measurable in the ray on row $T$ from column $m$ and strip weights in columns at least $m$, so $\mathbb E[Z_mY]=0$ by conditioning on the upper ray tail and the independent strip. By (G10), $X-Y=Z_0-Z_m$, hence
$$
 \mathbb E[Z_0Y]=-m\|D\|_2^2+o(T).
$$
Cauchy–Schwarz and the column orthogonality give
$$
 m\|D\|_2^2\leq \sqrt{T m}\|K\|_2\|D\|_2+o(T).
$$
Let $T$ tend to infinity and then $\epsilon$ to zero, proving (G11). Measurability for the weak limit follows from weak closedness of each $L^2$ subspace and (J7) to (J8). For an exact pair (G2), telescoping and orthogonality give $v(n)/n\to\|D\|_2^2$ and $\operatorname{Var} B(0,ne_2)/n\to\|K\|_2^2$. If $D=0$, the horizontal variances are bounded, contradicting 04, (P2). Formula (E2) of [Theorem 14](envelope.md) and the two linear upper bounds imply $L_A(n)=O(n^{1/3})$ by splitting into boundedly many pieces of length at most $\lceil(1-t_*) n\rceil$. Thus both errors of (E1) are $o(n)$. Since $\lceil(1-t_*)n\rceil$ visits every positive integer, the horizontal limit implies $v_A(n)/n\to\|D\|_2^2/(1-t_*)$, and the vertical limit now yields equality in (G11). $\square$

## Remaining gap

The drift errors in (G9) converge to zero by the ergodic theorem in $L^2$ along each axis, which implies $V(N)=o(N^2)$. Boundedness of $g_N$ on a subsequence would imply (G1) by weak convergence and hence a positive Brownian limit. The first bound in (G9) itself grows without bound by 04. No bounded subsequence of these correctors, nor a bound of order $N^{1/3}$ for the original predictor, has been proved here.
