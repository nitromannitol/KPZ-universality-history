# Decorrelation of horizontal increments under matching first moment bounds

Use the notation and hypothesis [in (DO1)](predictors.md). In particular the weights are independent uniforms, $p$ is a horizontal mean in $J_0$, and the first absolute moments of the centered horizontal sums are between $c_0 n^\beta$ and $C_0 n^\beta$ for all $n\geq1$ and all means in the larger interval $J$, with $0<\beta<1$. For disjoint finite nonempty sets $A,B\subset\mathbb Z$ let $D=\min_{i\in A,j\in B}|i-j|$. Write $X_A=(X_i(p))_{i\in A}$ and likewise for $X_B$.

**Theorem 27. Conditional on (DO1), author proof pending check.** Suppose $F:\mathbb R^A\to\mathbb R$ and $G:\mathbb R^B\to\mathbb R$ satisfy
$$
 |F(x)-F(x')|\leq\sum_{i\in A}L_i |x_i-x'_i|,\qquad
 |G(y)-G(y')|\leq\sum_{j\in B}M_j |y_j-y'_j|
$$
with nonnegative coefficients. There is a constant $C=C(c_0,C_0,\beta,J,J_0)$ with
$$
 |\operatorname{Cov}(F(X_A),G(X_B))|
 \leq C D^{2\beta-2}
       \left(\sum_{i\in A}L_i\right)\left(\sum_{j\in B}M_j\right).
 \tag{DP11}
$$
In particular for $\beta=1/2$ this gives $|\operatorname{Cov}(I_0,I_k)|\leq C/k$ for all $k\geq1$. The constant has no logarithmic factor.

A consequence is that an interval of (DO1) with exponent $\beta>1/2$ gives uniform superlinear variance growth on strict labels. For $\beta<1/2$, [(MV38)](../moments/linear.md) gives uniformly sublinear variance growth. The conditional scenario [in (DF10)](flat.md) uses $\beta=1/2$. There (DP11) is borderline for summing spatial covariances.

The proof uses [Theorem 26 on prediction](predictors.md), [the count and tube bounds (DN10)–(DN11)](counts.md) and the deterministic variation estimate of [07, (O7)](../../results/07-variation/proof.md). We decompose the covariance by revealing dyadic ranges of rows in decreasing order. At each height, a predictor depends little on the weights outside a tube around its characteristic segment. To charge rare excursions, we average the location of this tube over a distance equal to the ordinary width, which lets us use (O7) on all those starts.

## Proof

**Step 1. Two fields on a common slab, conditional on (DO1).** Take an integer $T\geq1$, $W=w_T(p)$. Let two random fields agree on rows below $T$ with each field marginally independent and uniform. We need no further assumption on their coupling. In the two fields take the increments $I_i$ and $\widetilde I_i$ and the corresponding entrance maps $K_T(i)$ and $\widetilde K_T(i)$ at the same mean. For every interval $H$ of $W$ consecutive integer sites, one has
$$
 \left\|\sum_{i\in H}|I_i-\widetilde I_i|\right\|_q
 \leq C_q W^\beta\qquad(1\leq q<\infty).
 \tag{DP12}
$$

In fact let $i_0$ be the smallest site of $H$ and take the union of the two ranges of the entrance maps at $i_0,\ldots,i_0+W$. Its cardinality has every fixed moment bounded uniformly by [Theorem 25](counts.md). Let $L$ be the smallest positive integer such that the union lies within $L W$ of $i_0+\lfloor\rho(p)T\rfloor$. By [(DO4)](predictors.md), $L$ also has bounded moments of all finite orders. In each field, at row $T$, for a fixed integer $l\geq1$, the oscillation of its centered Busemann profile within $l W$ of that deterministic column has every $q$th norm at most $C_q(lW)^\beta$ by [(MV38)](../moments/linear.md) and stationarity. Taking $l=L$ gives the same norm bound $C'_q W^\beta$ by summing over dyadic ranges of $L$ with Hölder and a sufficiently high moment bound for $L$. By (O7), applied to the two boundary profiles on row $T$ in the shared slab, the sum on the left of (DP12) is bounded by the cardinality of the union times the sum of these two oscillations. Their equal deterministic centerings cancel in the difference of the profiles. Hölder proves (DP12).

**Step 2. The effect of resampling outside a tube, conditional on (DO1).** For $Z=F(X_A)$ define
$$
 U_T(Z)=\mathbb E[Z\mid\mathcal F_T],\qquad
 V_T(Z)=U_T(Z)-U_{2T}(Z)\qquad(T\geq1).
$$
Write $L=\sum_{i\in A}L_i$. Then
$$
 \|V_T(Z)\|_q\leq 2 C_q L W^{\beta-1}
 \tag{DP13}
$$
by [(DO3)](predictors.md) and conditional Jensen.

Assume $D\geq 32 W$. Take an auxiliary integer $k$ uniform on $\{0,\ldots,W-1\}$ independent of the fields. In rows $T\leq r<2T$ keep the original weights at sites $(x,r)$ satisfying
$$
 \min_{i\in A}|x-\rho(p)r-i-k|\leq D/4.
 \tag{DP14}
$$
In those rows replace all other weights by fresh independent uniforms, leaving the remaining rows unchanged. Let $\widetilde V_T(Z)$ use the modified field. We claim for every $s>0$,
$$
 \|V_T(Z)-\widetilde V_T(Z)\|_2
 \leq C_s L W^{\beta-1}(W/D)^s.
 \tag{DP15}
$$
The norm here includes the independent choice of $k$.

The terms $U_{2T}(Z)$ are unchanged. The two $U_T(Z)$ integrate over the same lower slab, so by the Lipschitz bound the first norm of their difference is at most the sum over $i\in A$ of $L_i$ times $\mathbb E|I_i-\widetilde I_i|$, using identical lower rows for both versions of each tested increment. Shift the entire pair of fields horizontally by $-k$ so that the set of kept sites (DP14) has centers at the points of $A$. The resulting joint law does not depend on $k$, and in it the tested site is $i-k$. Denote the two increments with these fixed centers again by $I,\widetilde I$. Thus each required expectation equals
$$
 W^{-1}\mathbb E\sum_{j=i-W+1}^i |I_j-\widetilde I_j| .
 \tag{DP16}
$$

All the summands vanish if in both fields the paths from the $W+1$ starts $i-W+1,\ldots,i+1$ stay in the kept sites in the tested rows through their first entrances on row $2T$. Indeed the upper profile there is the same up to an additive constant. Every selected path gives the same score in the other maximization with common normalization. Thus the maxima are equal by comparison in both directions. By (DO4) at height $2T$ the exceptional probability is at most $C_N (W/D)^N$ for every fixed $N>0$. Here $w_{2T}\asymp W$ by [(DL5)](balanced.md), so only a bounded number of intervals of starts is needed, and $D/4-W\geq D/8$. By Cauchy–Schwarz and (DP12) each expression (DP16) is bounded by $C_N W^{\beta-1}(W/D)^{N/2}$. This proves the required first-norm bound after summing the $L_i$. Interpolate with the fourth-norm bound (DP13) for both versions to obtain (DP15), choosing $N\geq6s$.

**Step 3. Covariance of the differences, conditional on (DO1).** Put $Z'=G(X_B)$ and $M=\sum_{i\in B}M_i$. Apply Step 2 to the two observables using independent fresh fields and independent shift choices. If $D\geq32W$, the two sets of kept sites are disjoint for every choice of the two shifts. Given $\mathcal F_{2T}$ and the shifts, the two new differences have conditional mean zero and are independent, since each uses only its own modified rows in $[T,2T)$ besides the shared upper rows. Subtract their zero product expectation and apply Cauchy–Schwarz using (DP13), (DP15) for both observables. When $D<32W$ use (DP13) directly. The bound in the two cases is
$$
 |\mathbb E[V_T(Z)V_T(Z')]| \leq C_s L M W^{2\beta-2}
                    \min(1,(W/D)^s).
 \tag{DP17}
$$

For the first terms $V_0(Z)=Z-U_1(Z)$ and $V_0(Z')=Z'-U_1(Z')$, the same product bound holds with $W=1$. For large $D$, keep row zero within distance $D/4$ of each starting set and resample the rest for that observable. The disjointness and conditional argument is the same. The chance of a change at site $i\in A$ is at most the chance that one of four paths from $i,i+1$ in the two fields has more than $D/4-1$ consecutive right steps. This has faster than polynomial decay uniformly by [01, (M1)](../../results/01-moments/proof.md). Hölder with the fourth moment bound there and summation give second norm errors $C_s L D^{-s}$ and $C_s M D^{-s}$. The unchanged terms $U_1$ cancel, and the differences have second norms at most $C L,C M$ by centering at the observable evaluated on all zeros and using the unit moments. For bounded $D$ use just these last bounds.

**Step 4. Summing over the rows, conditional on (DO1).** The variables are $\mathcal F_0$-measurable by the point-to-point limit. At infinity $U_T(Z)$ and $U_T(Z')$ tend to their means in second norm by (DO3) and (DL5). Orthogonality of consecutive differences for the nested sigma fields gives
$$
 \operatorname{Cov}(Z,Z')=\mathbb E[V_0(Z)V_0(Z')]+
 \sum_{j\geq0}\mathbb E[V_{2^j}(Z)V_{2^j}(Z')].
$$
Each dyadic band $[v,2v)$ contains at most a bounded number of widths $w_{2^j}(p)$, by the lower growth estimate in (DL5). Summing (DP17) over bands with $s>2-2\beta$ proves (DP11).

## Scope

At $\beta=1/2$ the bound on increments gives at most $C n$ on summing between adjacent blocks of length $n$. There is no strict gain in the exponent for (B4) or (AD1). The direction and the comparison (DO1) are conditional. 
