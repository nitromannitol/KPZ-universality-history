# Information retained after moving to a new row

Use the cocycle, fixed direction, information notation, horizontal increments $I_i$ and natural fields $\mathcal H_i,\mathcal L_{-d}$ of [the information estimate](information.md). Fix $T\geq1$ and put
$$
 A_i=B((i,T),(i+1,T)),\quad Y_i=I_i,\quad
 L_d=\sigma(A_i:i\leq-d),\quad H_u=\sigma(A_i:i\geq u),\quad
 s=\lfloor \rho T\rfloor,\quad \rho=t_*/(1-t_*)\,.
$$
Write $a_d=\mathsf I(Y_0;\mathcal H_d\mid\mathcal L_{-1})=\mathsf I(Y_0;\mathcal L_{-d}\mid\mathcal H_1)$ for $d\geq2$, as in (EN8). This sequence is nonnegative and nonincreasing. All statements below are author derivations with the inputs of [Theorems 1–4](information.md). In particular (DC12) is used only at fixed apertures.

**Theorem 1.** The conditional information
$$
 D(T,d)=\mathsf I(L_d;H_0\mid\mathcal H_0)
$$
is finite for $d\geq2$. For $M\geq1$, $B>0$ and $0<\epsilon<1$, uniformly over large integers $d$ and $1\leq T\leq M d$, put $r=\lceil\epsilon d\rceil$, $u=\max(0,s-r)$ and $v=s+r$. Then
$$
 \sum_{j=d}^{d+u-1}a_j-C_{M,B,\epsilon}d^{-B}
 \leq D(T,d)\leq
 \sum_{j=d}^{d+v-1}a_j+C_{M,B,\epsilon}d^{-B}\,.
 \tag{ET1}
$$
Moreover
$$
 \mathsf I(L_d;H_u\mid\mathcal H_0)\leq
 \sum_{j=d+u}^{d+v-1}a_j+C'_{M,B,\epsilon}d^{-B}
 \leq 2r a_{d+u}+C'_{M,B,\epsilon}d^{-B}\,.
 \tag{ET2}
$$
For integers $d\geq2$ and $1\leq T\leq d$ one also has
$$
 D(T,d)\leq C T\log^6(2d)\,a_d+C d^{-3}
 \quad\text{if }T\leq d\,.
 \tag{ET3}
$$
In particular the information retained about the entire left ray by the entire right ray, beyond the information in the lower right ray, tends to zero uniformly over $1\leq T\leq d^{1/4}/\log^9(2d)$. The unconditional mutual information of infinite half-rays need not be assumed finite.

The terms in (ET1) are computed by the natural one-step conditional information. The observation at the bottom of the slab loses little of the information about a distant left profile supplied by the upper right tail starting near its characteristic displacement. The estimate is on the loss, and an absolute upper bound on the information that is still retained is a different question.

## Proof

**Step 1. Stopping the calculation at a finite right endpoint.** Write $A_{[0,N)}=(A_0,\ldots,A_{N-1})$ and use the same notation for $Y$. Put
$$
 D_N=\mathsf I(L_d;A_{[0,N)}\mid Y_{[0,N)})\,.
$$
By the chain rule and the equality in law of the two rows,
$$
 D_N=\mathsf I(\mathcal L_{-d};Y_{[0,N)})
      -\mathsf I(L_d;Y_{[0,N)})
      +\mathsf I(L_d;Y_{[0,N)}\mid A_{[0,N)})\,.
 \tag{ET4}
$$
The first information on the right is finite by the entropy argument for left conditioning in Corollary 3 of the information estimate. The second is finite by the density bound from the fresh bottom weights. To estimate the last term let $R_N$ be the vertical segment of $T$ increments at column $N$ from row zero to row $T$. The vector $Y_{[0,N)}$ is computed from $A_{[0,N)}$, $R_N$ and fresh weights in $[0,N)\times[0,T)$. Those weights are independent of the pair $(R_N,(A_i)_{i\in\mathbb Z})$. Thus
$$
 \mathsf I(L_d;Y_{[0,N)}\mid A_{[0,N)})
 \leq \mathsf I(L_d;R_N\mid A_{[0,N)})
 \leq h(R_0\mid A_{[-N,0)})-h(R_0\mid\sigma(A_i:i<0))\,.
$$
The last inequality uses horizontal stationarity and enlargement of the conditioning in the second entropy. Each entropy is finite and nonnegative by the independent uniforms in $R_0$ as in Theorem 2 of the information estimate. Therefore the last difference tends to zero as $N$ increases at fixed $d,T$.

For any finite-valued variable $Z$ measurable in $L_d$ and fixed $q$, mutual information $\mathsf I(Z;A_{[0,q)}\mid\mathcal H_0)$ is the limit of its version with $Y_{[0,N)}$ replacing $\mathcal H_0$, by convergence of the conditional entropies of $Z$. Hence it is at most $\liminf_N D_N$. Taking the supremum over $q$ and finite partitions of $L_d$ gives
$$
 D(T,d)\leq\liminf_N D_N\,.
 \tag{ET5}
$$

**Step 2. Comparing the two left rays.** We first give an estimate with the vertical separator. For $w\geq2$, the conditional mutual information $\mathsf I(\mathcal L_{-d-w};\mathcal H_0\mid L_d)$ is at most the entropy error in (EN7), using $T$ vertical edges, with
$$
 p\leq C w T\exp(-c\lfloor (w-1)/T\rfloor^{1/6})\,.
 \tag{ET6}
$$
Indeed use a vertical path in column $x=1-d-w$. Its top endpoint has column at most $-d$. The left ray below is computed from its vertical vector $D$, the terminal heights to its left, and the fresh weights to its left. Those terminal differences are in $L_d$. Adjoin to $L_d$ the upper profile with indices greater than $-d$ and the slab weights in columns at least $-d+1$, calling the added data $Z$. These data and $L_d$ determine $\mathcal H_0$. To compare $D$ given $(L_d,Z)$ and given $L_d$, resample $Z$ independently conditional on $L_d$. The vertical vector is unchanged if all its paths in both environments enter the terminal row before visiting column $-d+1$. The terminal differences used then belong to $L_d$. The union bound of (EN6) proves (ET6). The $T$ weights on the vertical path are fresh given the conditioning data in both laws. The argument of (EN7) bounds $\mathsf I(D;Z\mid L_d)$, and the fresh slab strictly to the left of the path is independent of all data used in this comparison. This proves the claimed estimate.

For $T\leq d$, take $w=\lceil C_0 T\log^6(2d)\rceil$ with $C_0$ sufficiently large. Then $p\leq C'd^{-7}$ for large $d$ and the information error is at most $C''d^{-3}$. For every fixed $d,T$ it is finite at every finite $w$ by the same entropy and moment bounds.

For the more precise comparison, use now $w=v=s+r$ and the deterministic up-right separator of Theorem 4 of the information estimate with starting column $b=1-d-s-r$. Its top endpoint has column $1-d-r$. The left ray $\mathcal L_{-d-v}$ is computed using the increments $D$ along this path, the slab strictly to its left and the top profile to its left. The same resampling of $Z$ preserves all path increments if none of the corresponding recovering paths reach column $1-d$ below row $T$. Starting from a vertex $(b+s_j+e,j)$, with $s_j=\lfloor\rho j\rfloor$ and $0\leq e\leq1$, a visit to column $1-d$ before row $T$ has displacement $(h,k)$ satisfying
$$
 h-\rho k=s+r-s_j-e-\rho k\geq r-2\,.
$$
This occurs at a level $h+k$ between $r-2$ and $C_M d$. Thus the aperture from the characteristic is bounded below by a positive constant depending only on $M,\epsilon$. Apply (DC12) at every such level and each path start in both environments, and (EN7) for the path vector of length at most $2T$. This proves
$$
 \mathsf I(\mathcal L_{-d-v};\mathcal H_0\mid L_d)\leq C_{M,B,\epsilon} d^{-B}\,.
 \tag{ET7}
$$
The use of path increments in this estimate is valid because the path lies in columns at most $1-d-r$, so its weights are fresh given $(L_d,Z)$. For the vertical path independence of the weights to the left followed directly from the support of each increment. For a slanted path we include these exterior weights in the entropy comparison as explained in Step 3.

**Step 3. Exterior weights for slanted separators.** For the left path, let $U$ be all slab weights strictly to its left on each row. Then $U$ is independent of $(L_d,Z)$, and we bound
$$
 \mathsf I(D,U;Z\mid L_d)=\mathsf I(D;Z\mid L_d,U)\,.
$$
In the coupling keep $U$ fixed as well. Conditional on $(L_d,U,Z)$, all weights on the path are still fresh. Resampling $Z$ given $L_d$ also gives the conditional law of the new $D$ given $(L_d,U)$, since $U$ and all remaining slab weights are independent of the upper profile and the resampled slab. Thus (EN7) applies under the added conditioning. This justifies (ET7) without an independence claim between the path vector and the exterior weights $U$.

For the right-hand comparison, if $u>0$, use a path starting at $b=-\lfloor r/2\rfloor$ and ending at column $b+s\geq u$. Its increments, the slab weights strictly to its right, and the terminal heights to its right determine $\mathcal H_0$. Keep $H_u$ fixed and resample the upper profile on columns less than $u$ from its conditional law given $H_u$. For a path increment to change, a recovering path from a vertex $(b+s_j+e,j)$ in one of the two environments must first enter row $T$ at a column strictly less than $u$. Its displacement $(h,T-j)$ then satisfies
$$
 h-\rho(T-j)\leq u-b-s_j-e-\rho(T-j)\leq-r/2+1\,.
$$
As before its level is between $r/2-1$ and $C_M d$. Use (DC12) and (EN7) again, conditioning on the fresh exterior strictly to the right of the separator. We obtain
$$
 \mathsf I(L_d;\mathcal H_0\mid H_u)\leq C_{M,B,\epsilon}d^{-B}\,.
 \tag{ET8}
$$
For $u=0$ this information is zero because the lower right ray uses only $H_0$ and fresh slab weights.

**Step 4. The two differences.** By the chain rule,
$$
 \mathsf I(\mathcal L_{-d-w};Y_{[0,N)})-\mathsf I(L_d;Y_{[0,N)})
 \leq\mathsf I(\mathcal L_{-d-w};\mathcal H_0\mid L_d)\,.
$$
Moreover
$$
 \mathsf I(\mathcal L_{-d};Y_{[0,N)})-\mathsf I(\mathcal L_{-d-w};Y_{[0,N)})
 \leq\sum_{j=d}^{d+w-1} a_j
$$
by adding the $w$ observations from left to right and using (EN8). Combining with (ET4) and (ET5) proves finiteness at every $d,T$, (ET3) by (ET6) and the upper bound in (ET1) by (ET7). For the lower bound,
$$
 \begin{aligned}
 D(T,d)-\mathsf I(L_d;H_u\mid\mathcal H_0)
 &=\mathsf I(L_d;A_{[0,u)}\mid H_u,\mathcal H_0)\\
 &\geq\mathsf I(L_d;A_{[0,u)}\mid H_u)-\mathsf I(L_d;\mathcal H_0\mid H_u)\\
 &\geq\sum_{j=d}^{d+u-1}a_j-C_{M,B,\epsilon}d^{-B}\,.
 \end{aligned}
$$
The last step adds the $u$ observations from right to left and uses (ET8). This proves the lower bound in (ET1) and the difference bound (ET2). Substitution of (EN4) with the fixed-cone improvement into (ET3) proves the stated uniform decay. $\square$
