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

## A finite conditional law inside a gap

There is a description using only finitely many uniform weights for the *heights* in a Markov bridge. It uses an actual first meeting in the recovery graph. No generation of an entire state by its single recovering path is needed. Throughout this section take either the horizontal sites $x_j=(j,0)$ above, or sites $x_j=(j,-j)$ on an antidiagonal. The statements using $\mathcal H_r$ concern only the horizontal case.

Fix $a<b$. Let $M$ be the first common vertex of the paths from $x_a,x_b$, and let $\tau=M_1+M_2$ be its level. Let $\Gamma$ be the two path segments up through $M$, including their start vertices. This is finite almost surely by the coalescence statement used in (DC26). Denote the horizontal coordinates of the two paths at level $q$ by $L_q,R_q$. For horizontal starts and $a\le q<b$ put $R_q=q+1$, a convention that includes all reachable vertices on the right of the left path at these levels. Define
$$
 D=\{(i,q-i): |x_a|_{\rm lev}\le q<\tau,\quad L_q<i<R_q\},
 \qquad |z|_{\rm lev}=z_1+z_2 .
$$
Every successor of a site in $D$ belongs to $D\cup\Gamma$. Each $x_j$ with $a<j<b$ belongs to this union as well. These follow from the zero-or-one step rule, including at $q=b-1$ in the horizontal case. Put $\beta_z=B(z,M)$ for $z\in\Gamma$. This is the sum of weights from $z$ to but excluding $M$ along the specified path.

**Lemma 5.** Proved. Given $S_a,S_b$, the weights on $D$ have the uniform law on the following positive-volume convex coordinatewise decreasing subset $K$ of $[0,1]^D$, up to null sets. For every path from some $z\in\Gamma$ with at least one intermediate vertex, all intermediate vertices in $D$, and endpoint $z'\in\Gamma$, impose
$$
 \sum_{u\text{ intermediate}} w_u \le \beta_z-\omega_z-\beta_{z'} .
 \tag{VC7}
$$
The conditional heights $b_j=B(x_j,M)$ for $a<j<b$ are obtained by starting at $x_j$ and maximizing
$$
 \sum_{u\text{ before first hit}} w_u+\beta_{z'}
 \tag{VC8}
$$
over paths stopped upon their first hit $z'$ of $\Gamma$. In particular the height at a start already in $\Gamma$ equals its boundary value. On the event $(a,b)$ is a gap of $A_r$, the conditional law of the heights $h_j-h_a$ given $\mathcal H_r$ is given by the same construction $b_j-\beta_{x_a}$ with the extra restrictions (VC3). These are still linear upper inequalities on $w$ with nonnegative coefficients after expanding the maxima in (VC8).

Proof. Fix deterministic prefixes $\Gamma$ as above that can occur and work on their event. Thus $D$ is a fixed finite set for this argument. To characterize the event, use at level $\tau$ all reachable terminal values $B(v,M)$, which depend only on weights at and above that level. This measurability follows from the point-to-point limits in 01. By recovery and domination, the true height relative to $M$ at any start below this level is given by maximizing the weight up to but excluding the terminal vertex plus the corresponding terminal value. The maximizing path is almost surely unique by uniqueness of recovery.

Take the proposed values $\beta_z$ along the given prefixes, computed from their weights. For every $z\in\Gamma$ the proposed continuation must beat each alternative from $z$ starting with a different step, followed up to the next hit of $\Gamma$ or to level $\tau$ if earlier. In this comparison use the proposed boundary values at hits and the true terminal values elsewhere. These requirements are necessary by optimality and sufficient by backward induction on the levels of $\Gamma$. Strict inequalities may be used by uniqueness. If the first different step enters $D$, the continuation up to the next hit stays in $D$ and must hit by level $\tau$. Conversely every alternative starting in the exterior must stay out of $D$ before the next hit. To enter from either side one must visit a boundary vertex by the step rule. At levels before $b$ for horizontal starts, vertices beyond $R_q-1=q$ are unreachable. Thus all the tests split into exterior conditions and (VC7), where changing a strict inequality in (VC7) to a weak one affects only a null set. All necessary exterior data are measurable in the weights off $D$.

On the prescribed event both endpoint codes are also readable from exterior weights. Indeed iterate the trace assertion of Proposition 11 in the corner report along each of the specified prefixes. Only the prefix weights and the state at $M$ are needed, and the latter depends only on the northeast quadrant of $M$. Conversely the event and all coefficients of (VC7) are known from the two endpoint codes. Independence in the original product measure and integration over the coordinates in $D$ now show that the conditional law given the exterior and the specified event is uniform on $K$, with positive volume almost surely on that event. The kernel depends only on the two endpoint codes there, so conditioning just on them gives the same kernel. Use the countable partition by prefixes. In dimension zero use the point mass convention.

The maximizing formula (VC8) follows from the successor property, domination and recovery. Lemma 2 then gives the additional restrictions for a gap. The countably many upper bounds at each interior site in (VC3) can be collapsed to their infimum, keeping strictness if needed. After substituting (VC8), each nonconstant resulting affine equality is a null hyperplane. Constant comparisons impose no restriction on a positive-probability realization of the gap. Thus the restricted law for these heights uses a positive-volume convex downset again, modulo null sets.

**Lemma 6.** Proved. For the uniform law on any positive-volume set
$$
 K=[0,1]^d\cap\bigcap_{l=1}^m\{w:a_l\cdot w\le b_l\},
 \qquad a_l\ge0,
$$
a continuous piecewise affine function $F$ with finitely many pieces on $\mathbb R^d$ satisfies
$$
 \operatorname{Var}_K F \le 4\,\mathbb E_K\sum_i w_i^2 |\partial_i F|^2 .
 \tag{VC9}
$$

Proof. Set $w_i=y_i^2$ with $y_i>0$. The transformed domain is convex by the signs of the coefficients. The transformed density is proportional to $\prod_i y_i$ on it. Its negative logarithm has Hessian $\operatorname{diag}(y_i^{-2})$ in the interior. The Brascamp–Lieb variance inequality thus gives (VC9) after the chain rule. For completeness one can apply the full-space $C^2$ formulation in [Carlen, Cordero-Erausquin and Lieb, equation (1.3)](https://arxiv.org/pdf/1106.0709v2) as follows.

Include the upper cube inequalities among the $a_l\cdot w\le b_l$. Replace $-\log y$ below $1/k$ by its quadratic Taylor polynomial at $1/k$, obtaining a $C^2$ function $g_k$. Use the full-space potential
$$
 \sum_i g_k(y_i) + k\sum_l ((a_l\cdot y^2-b_l)_+)^4 ,
$$
where $y^2$ denotes coordinatewise squaring. Its Hessian is bounded below in matrix order by $\operatorname{diag}(\max(y_i,1/k)^{-2})$, strictly positive everywhere. Its exponential density with negative sign is integrable. Indeed $\exp(-g_k(y))\le 1+|y|$ and the cube penalties provide uniform integrable tails against any polynomial when $k\ge1$. For smooth test functions with bounded derivatives of first order, Brascamp–Lieb applied to $F(y^2)$ bounds the variance by the expected sum of $4y_i^2\max(y_i,1/k)^2|\partial_i F(y^2)|^2$. If needed, first insert smooth spatial cutoffs and remove them by the same tail bounds. Dominated convergence as $k\to\infty$ gives (VC9), since the limiting normalization is positive. Smooth convolution of the stated piecewise affine function preserves a common Lipschitz bound and gives convergence of gradients off the null boundaries between pieces. This extends the conclusion to the stated class.

**Theorem 7.** Proved. Let $\sigma_j$ be the number of vertices before the first hit of $\Gamma$ by the recovering path from $x_j$. For any deterministic coefficients $c_j$ on $a<j<b$,
$$
 \operatorname{Var}\left(\sum_{a<j<b} c_j (h_j-h_a)\,\middle|\, S_a,S_b\right)
 \le 4\,\mathbb E\left[ \sum_{u\in D}\omega_u^2
           \left(\sum_{j:\,u\in\pi_{x_j}} c_j\right)^2
                 \,\middle|\, S_a,S_b\right].
 \tag{VC10}
$$
Here $h_j=B(x_j,0)$ in either geometry. For a gap in the horizontal case one can condition both sides on $\mathcal H_r$ instead, on its event. In particular for $c$ supported at a single site $j$ with coefficient one, the right hand side is at most four times the corresponding conditional mean of $\sigma_j$. For each fixed $a<j<b$, this conditional variance given the two endpoint states has finite moments of every order less than $4/3$, by (BA1)–(BA2) in [11](../../results/11-basins/proof.md). The same moment bound holds uniformly over $r$ with $\mathcal H_r$ in place of the endpoints and the gap indicator multiplying the conditional variance.

Proof. In (VC8) a unique maximizing path gives a derivative in each interior coordinate equal to its path indicator. This holds almost surely under the bridge and its restrictions by uniqueness under the original law. After contact with $\Gamma$ there is no return to $D$. Lemmas 5 and 6 now give (VC10) and the corresponding restricted result. For the restricted result the path segments used for the derivatives are determined by (VC8) on the sampled weights. Their conditional law agrees as well. Indeed in Lemma 2 one can retain the entire interior states, which determine those segments, before restricting by (VC3).

The time $\sigma_j$ in the antidiagonal geometry is the first pairwise meeting time of three paths, since the middle one cannot be bypassed. For horizontal starts, a path from $x_j$ that has not hit either boundary by level $b$ lies strictly between the two boundaries at that level. The three positions then are among the $b-a+1$ sites with horizontal coordinates from $a$ to $b$ on level $b$. A union bound over the finitely many possible triples there, with the deterministic extra delay at most $b-a$, gives the same moment statement. Apply conditional Jensen for orders from 1 to $4/3$ exclusive at the upper end, using the gap indicator on the gap event. Smaller positive orders follow.

First gap after (VC10). The conditional variance operator for a height bridge is bounded by an expected sum of squared cumulative coefficients on path segments. This bound does not give a sign for the mixed conditional covariance. The moments of $\sigma_j$ stated here are for fixed gap width. They do not control the cancellation across random gaps in (VC4).
