# Conditional covariance from visible sites on a horizontal row

Use the uniform law and selected $t_*$ of [01, Corollary 2](../../results/01-moments/proof.md). We use the path states $\mathcal P_x$ and their Markov property (DC26) in [the corner report](REPORT.md). All statements here are author claims. This gives a covariance identity with a random interval containing the junction of the two blocks. It leaves their sign open.

## The visible sites

Write $x_j=(j,0)$, $h_j=B(x_j,0)$, $I_j=h_j-h_{j+1}$ and $\mathcal L=\sigma(\omega_z:z_2<0)$. The states $\mathcal P_{x_j}$ are independent of $\mathcal L$ jointly, and their sequence has the Markov property by (DC26). Write $S_j$ for a random variable encoding $\mathcal P_{x_j}$ up to null sets on a standard Borel space, for instance a countable sequence of indicators. Such a code exists since the product $L^2$ is separable. Take a countable dense set in the indicator subspace for $\mathcal P_{x_0}$ in the $L^2$ metric, then translate. The difference $h_i-h_j$ is a measurable function of $S_i,S_j$ by the coalescence observation before Theorem 10. All sigma algebras are completed.

For $r\geq1$ let $K_r(i)$ be the column of the first entrance into row zero along the recovering path from $(i,-r)$. Put $K_0(i)=i$. These entrances exist and are unique simultaneously by (M1) of 01 and uniqueness of recovery. For $k\geq i$ let $G_{r,i}(k)$ be the maximum path weight from $(i,-r)$ to $(k,-1)$ including both endpoints. The maximum over $k$ of $G_{r,i}(k)+h_k$ is $B((i,-r),0)$, with unique maximizer $K_r(i)$. Indeed every path continued by the step to row zero gives a lower bound by domination and additivity, the recovering path gives equality, and each maximizing path must be recovering. Thus $K_r$ is nondecreasing by planarity and the common suffix after meeting. Its image $A_r=K_r(\mathbb Z)$ is unbounded in both directions. It is unbounded on the right since $K_r(i)\geq i$, and on the left by stationarity of the finite displacements $K_r(i)-i$ and monotonicity. For the latter, at any fixed $b$ the probability of $K_r(-m)\geq b$ tends to zero as $m\to\infty$.

Define
$$
 \mathcal H_r=\mathcal L\vee\sigma\big(K_r(i):i\in\mathbb Z,\quad
                     S_j\mathbf1_{\{j\in A_r\}}:j\in\mathbb Z\big).
 \tag{VC1}
$$
The code is set to a fixed null code outside $A_r$. We call the sites of $A_r$ visible at depth $r$.

**Lemma 1.** Proved. The sets $A_r$ decrease and their intersection is empty almost surely. The sigma algebras in (VC1) decrease and
$$
 \bigcap_{r\geq0}\mathcal H_r=\mathcal L
 \qquad\text{modulo null sets}.
 \tag{VC2}
$$

Proof. Every path from row $-r-1$ enters row $-r$ and then follows the recovering path from the entrance. This gives $A_{r+1}\subset A_r$. Given $\mathcal H_r$ we know all heights at row $-r$ up to the same additive constant by the maximum formula, since all needed differences among visible sites are read from the codes and all $G$ are known. For $r=0$ use the full array of codes. Optimizing the first entrance from row $-r-1$ into row $-r$ using these heights and the fresh row in $\mathcal L$ determines the entrances and hence $K_{r+1}$. This proves the decreasing property.

By [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 2.2(i)](../../sources/1510.00860v3.pdf), each site has only finitely many ancestors in the family of recovering paths. We use the same identification and hypotheses as before (DC26). This proves the claim about $A_r$. Resample any finite set of sites on or above row zero independently. Almost surely for all sufficiently large $r$ none of the recovering paths from row $-r$ visits these sites in either the original or the resampled environment, by the finite ancestor assertion in both. For each such start, its path state agrees in both environments. Indeed, as in (DC30), all optimizing paths to sufficiently late targets in its cone lists avoid the resampled set and so agree by uniqueness, and the intervals between the paths avoid the set at the finitely many tested levels. This argument holds simultaneously at the countably many roots. Thus $K_r$ agrees, and the path states at the visible sites also agree. Their paths are suffixes avoiding the resampled set in both environments. The lower weights are unchanged.

Any bounded random variable in the intersection in (VC2) has representations in the data of each $r$, and so is unchanged almost surely by this resampling. It therefore has zero conditional variance given the unresampled weights, by comparing two conditionally independent copies. Exhausting the upper half-plane by finite sets shows that the variable is measurable in $\mathcal L$. For instance the conditional projections given the lower weights and the remaining upper weights converge to projection onto the lower weights, first for finite-coordinate functions by independence and then for all $L^2$ functions by approximation. The reverse inclusion is immediate.

## Hidden intervals and refinements

A gap of $A_r$ is an open interval of integer sites $G=(a,b)$ with $a,b\in A_r$, $a<b$, and no site of $A_r$ strictly between them. Empty gaps may be ignored.

**Lemma 2.** Proved. Given $\mathcal H_r$ the collections of states strictly inside distinct gaps of $A_r$ are independent. For a fixed realized gap $G=(a,b)$, conditionally their law in $G$ is the Markov bridge of the original state chain given $S_a,S_b$, restricted to upper bounds on $h_j-h_a$ at the separate interior sites. Those bounds are $\mathcal H_r$-measurable. The assertion concerns almost every observation.

Proof. For fixed $a,b$ let $\mathcal O$ consist of $\mathcal L$ and all the row states outside $G$. By (DC26) at $a$ and at $b$ the conditional law of the interior given $\mathcal O$ is its law given $S_a,S_b$. This follows first on finite test products by dropping the left exterior using $a$, and then the right exterior using $b$. Here independence of the lower weights is used.

Assume $r\geq1$. Compute the maximizing columns $k_i$ using only sites outside $G$, whenever unique maximizers exist for all starts. This is an $\mathcal O$-measurable computation since the heights relative to $h_a$ are known outside $G$. With probability one the event that $G$ is a gap is described by the following tests:
1. These outside maximizers exist uniquely and their image contains $a,b$.
2. For each $a<j<b$ and every $i\leq j$,
$$
 h_j-h_a < G_{r,i}(k_i)+h_{k_i}-h_a-G_{r,i}(j).
 \tag{VC3}
$$
Indeed if $G$ is a gap then all true maximizers are outside and these tests hold by uniqueness. Conversely the inequalities keep the outside maximizers unchanged after allowing all sites. The list of strict bounds in (VC3) is used as is, so no issue about attainment of an infimum arises.

On this gap event all the data of $\mathcal H_r$ are read from the outside computation. In particular the trace of $\mathcal H_r\vee\mathcal O$ there is the trace of $\mathcal O$ there. The conditional distribution of the interior on this event given $\mathcal O$ is obtained by restricting the endpoint bridge to (VC3) and normalizing. This follows by conditional expectation of the gap indicator times an interior test, and the normalizing probability is positive almost surely on the event. On this event $k_i=K_r(i)$ and $k_i,a$ are visible. Thus the list on the right of (VC3) and the two endpoint codes are known in $\mathcal H_r$. The restricted kernel is consequently already $\mathcal H_r$-measurable there. This proves that conditioning further on the exterior adds no information about the interior beyond $\mathcal H_r$ on that event. Factoring finite products for any distinct prescribed gaps on the event they occur gives the conditional independence assertion. There are only countably many such finite lists. The case $r=0$ is empty.

**Lemma 3.** Proved. Fix $r\geq0$ and condition on $\mathcal H_{r+1}$. For every gap $G$ of $A_{r+1}$ the new data at $r$ inside it are a function of $\mathcal H_{r+1}$ and the states in $G$ alone. More precisely, $\mathcal H_r$ is generated by $\mathcal H_{r+1}$ together with such separate observations $U_G$ for the gaps, each deterministic given the coarser data on the event that $G$ contains no newly visible site. In particular the $U_G$ are conditionally independent.

Proof. If $r=0$, take $U_G$ to be all the states in $G$. For $r\geq1$, reconstruct from $\mathcal H_{r+1}$ the optimizing paths from row $-r-1$ up to their known entrances in row zero. They use only known lower weights and are uniquely optimizing up to those endpoints. Hence their first entrance columns $J(i)$ in row $-r$ are known, and
$$
 K_r(J(i))=K_{r+1}(i).
$$
As for $K_r$, the columns $J(i)$ are nondecreasing and their image extends unboundedly in both directions. For consecutive image columns $l<l'$ of $J$ we know $K_r(l),K_r(l')$. If they agree, monotonicity gives the intermediate values. Otherwise those two values are consecutive sites $a<b$ of $A_{r+1}$, since the latter is precisely the image of $K_r$ on the columns of $J$. For $l<i<l'$ the maximization giving $K_r(i)$ can be restricted to $[a,b]\cap[i,\infty)$ by monotonicity. The comparison uses only the lower weights, the two known endpoint states and states inside the gap $G=(a,b)$. Take $U_G$ to include those new maximizing columns and the codes of the newly visible sites there. If $G$ is empty, or on the event no interior site becomes visible, the comparison can instead use just the accessible endpoints and hence gives no extra random choice on that event. Lemma 2 gives the independence.

## The covariance identity

For finite real coefficients $c=(c_j)$ of sum zero, write $F_c=\sum_j c_j h_j$. For a gap $G=(a,b)$ of $A_{r+1}$ let
$$
 V_G(c)=\sum_{a<j<b} c_j(h_j-h_a),\qquad
 \Delta_{r,G}(c)=\mathbb E[V_G(c)\mid\mathcal H_r]
                     -\mathbb E[V_G(c)\mid\mathcal H_{r+1}].
$$
To specify these variables on the original space, for each fixed pair $a,b$ use the displayed expressions for that pair and multiply the difference by the $\mathcal H_{r+1}$-measurable gap indicator. All terms with a nongap or empty gap are set to zero. Put
$$
 \lambda_G(c)=\max_{a\leq k<b}\left(\sum_{k<j<b} c_j\right)
             -\min_{a\leq k<b}\left(\sum_{k<j<b} c_j\right),
 \qquad
 p_{r,G}=\mathbb P(A_r\cap G\ne\varnothing\mid\mathcal H_{r+1}).
$$

**Theorem 4.** Proved. For any two such coefficient vectors,
$$
 \operatorname{Cov}(F_c,F_d)
   =\sum_{r\geq0}\mathbb E\sum_{G\text{ gap of } A_{r+1}}
               \Delta_{r,G}(c)\Delta_{r,G}(d),
 \tag{VC4}
$$
with absolute convergence even when taking the absolute value inside the expectation and both sums. On a gap $G=(a,b)$
$$
 \left|\mathbb E[\Delta_{r,G}(c)\Delta_{r,G}(d)\mid\mathcal H_{r+1}]\right|
 \leq p_{r,G}\,(h_a-h_b)^2\,\lambda_G(c)\lambda_G(d).
 \tag{VC5}
$$
Moreover
$$
 \sum_{r\geq0}\mathbb P(j\in A_r\setminus A_{r+1})=1\qquad(j\in\mathbb Z).
 \tag{VC6}
$$
In the adjacent case $F_c=H^-_m=h_{-m}-h_0$, $F_d=H_n=h_0-h_n$, only a gap strictly containing 0 can have a nonzero term in (VC4). If this gap contains neither $-m$ nor $n$ in its interior, its contribution is nonpositive. No sign is claimed when either outer endpoint is in the gap.

Proof. Given $\mathcal H_{r+1}$, subtract at each interior test site the left endpoint height of its gap. The remaining linear combination of visible heights has coefficients of sum zero, so it is known by the endpoint codes. Consequently
$$
 \mathbb E[F_c\mid\mathcal H_r]-\mathbb E[F_c\mid\mathcal H_{r+1}]
       =\sum_{G\text{ gap of }A_{r+1}}\Delta_{r,G}(c).
$$
There are only finitely many nonzero terms for each realization. The equality can be checked on the countable $\mathcal H_{r+1}$-measurable partition specifying the endpoint indices for each test site. Thus only fixed-index integrable variables are used in the subtraction. By Lemmas 2 and 3, on each gap the finer conditional mean in this difference uses only $\mathcal H_{r+1}$ and $U_G$. This follows first against finite products of functions of the distinct observations by conditional independence and then by bounded approximation. Different gap differences are conditionally orthogonal. Across different $r$ the total differences are martingale differences for the decreasing sigma algebras, hence orthogonal. The initial data determine $F_c$, and (VC2) and independence give $\mathbb E[F_c\mid\bigcap_r\mathcal H_r]=\mathbb E F_c$. This proves (VC4) by reverse martingale convergence in $L^2$. In particular the sum of the mean squares for $c$ equals $\operatorname{Var}F_c$. Apply Cauchy–Schwarz to the two sums of squares to obtain the absolute convergence assertion.

Within $G$, $V_G(c)$ is a sum over $a\leq k<b$ of $I_k$ times $-\sum_{k<j<b}c_j$. The nonnegative $I_k$ have known sum $h_a-h_b$, hence the range of $V_G(c)$ given $\mathcal H_{r+1}$ has length at most $(h_a-h_b)\lambda_G(c)$. The range of the finer conditional mean satisfies the same bound. On the no-new-site event this finer mean is a single value given the coarser data by Lemma 3. Centering at that value instead of the mean bounds its conditional variance by $p_{r,G}(h_a-h_b)^2\lambda_G(c)^2$. If the no-new-site event has zero conditional probability, use the range bound directly. Conditional Cauchy–Schwarz proves (VC5). The nesting and finite ancestors in Lemma 1 give (VC6). Finally for both adjacent factors to change, the gap must contain 0, since otherwise it cannot contain both $-m$ and $n$ either. If the two outer endpoints are outside the interior, the changes are the same height change with opposite signs. This proves the last assertions.

First gap. In (VC4) for the two adjacent blocks the cost (VC5) can be large when the visible endpoints are far apart, despite (VC6). A newly visible site can change predictions on its entire old gap. No upper estimate of order $O((m+n)^\gamma)$ with $\gamma<1/4$ has been shown for the negative part of the signed sum. The positive and negative contributions must be compared, or another estimate must control the total.
