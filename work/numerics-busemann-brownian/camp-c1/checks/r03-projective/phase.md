# The part of the predictor seen by fractional increments

Use [REPORT](REPORT.md), [the row transfer](noise.md) and the slab notation of [05, Theorem 1](../../results/05-slab/proof.md). Let $I=(I_i)_{i\geq0}$ be the bottom ray, $A^{(T)}$ the corresponding ray at row $T$, and $g_n(I)=\mathbb E[S(-n,n)\mid I]$. Let $E_T$ denote the orthogonal projection on $\ker Q^T\subset\mathcal H$, where $Q^T$ is the $T$th power of the one-row transfer. Set
$$
 G_T(I)=\mathbb E[D_T(0)\mid I]\,.
$$
The quantity $b_n^-$ of Proposition 1 is $\|g_n\|_2$.

## Proposition 5. Projected Gordin convergence

Author proof using 01 and 05. For every fixed $\epsilon>0$ there are $c_\epsilon,C_\epsilon>0$ such that for all integers $T\geq1$ and $n\geq 2T^{1+\epsilon}+2$,
$$
 \|E_T g_n+E_T G_T\|_2\leq C_\epsilon \exp\{-c_\epsilon n^{\epsilon/(6(1+\epsilon))}\},\qquad
 \|E_T G_T\|_2\leq C\sqrt{T}\,. \tag{F1}
$$
In particular the predictors conditional on the ray of fractional parts $\sigma(\{I_i\}:i\geq0)$ converge in $L^2$. More generally this convergence holds after orthogonal projection on the closed sum of all the spaces
$$
 \mathcal L_i=\{u(\{I_i\},I_{i+1},\ldots):u\in L^2,\quad
 \textstyle\int_0^1 u(v,I_{i+1},\ldots)\,dv=0\text{ a.s.}\}\,.
$$
The fractional parts themselves need not recover the integer parts.

Proof. Step 1, proved, considers a unit vector $u\in\ker Q^T$. Its conditional mean given all the weights on rows at least $T$ is $(Q^T u)(A^{(T)})=0$ by the strip representation, as in (N3). Additivity gives
$$
 S(-n,n)=S^{(T)}(-n,n)+V_T(-n)-V_T(0)\,,
$$
where $S^{(T)}$ is the translated centered sum on the top row. The inner product with $u(I)$ kills the first term and the two conditional means on the right, leaving
$$
 \langle g_n+G_T,u\rangle=\mathbb E[D_T(-n)\overline{u(I)}]\,.
$$
The current from $-n$ can be truncated to paths entering the top before column zero. After centering given the top, the truncation is orthogonal to $u(I)$ since it uses only fresh weights left of column zero. The $L^2$ error is bounded by the first right side in (F1), by the run argument of (N3) with $\alpha=1/6$. Taking the supremum yields the first inequality. The second follows from $\|D_T(0)\|_2^2=k_T(0)\leq CT$ in (B1).

Step 2, proved, checks the observed subspaces. Conditional on all the upper weights and on $W_j$ for $j>i$, equation (J7) gives $I_i=W_i+(A_i-J_{i+1})^+$ with a known shift of a fresh uniform variable. Thus $\{I_i\}$ is uniform and independent of these data, which include $I_{i+1},I_{i+2},\ldots$. Hence $\mathcal L_i\subset\ker Q$ for every $i$, and the spaces are pairwise orthogonal by conditioning on the output tail after the smaller index. The fractional parts are conditionally i.i.d. uniforms given the top, by iterating the same argument over finite sets. Every centered function of these parts therefore belongs to $\ker Q$ as well. Projecting (F1) at $T=1$ proves both convergence statements. $\square$

## Where the full bound is missing

For $T$ fixed, the space orthogonal to $\ker Q^T$ is the closure of the range of $(Q^*)^T$. Its contribution is not controlled by (F1). Even at $T=1$ the first current has a component transmitted from the top. Indeed $Qh(A)=1/2-\mu_1+\mathbb E[(A_0-J_1)^+\mid A]$, and this is $1/2-\mu_1<0$ at $A_0=0$, with the error bounded by $A_0$ for all inputs since $J_1\geq0$. The event $A_0<(\mu_1-1/2)/2$ has positive probability by (J7), stationarity, fresh uniform weights and the strict positive mean excess of the vertical increment in 01, Corollary 2. Hence $Qh\ne0$. This does not decide whether $g_n$ is bounded in $L^2$.
