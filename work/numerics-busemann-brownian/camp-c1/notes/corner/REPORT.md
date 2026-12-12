# Cross covariance at a down-right corner

Let $B$ be the cocycle of [01, Corollary 2](../../results/01-moments/proof.md) for i.i.d. uniform $[0,1]$ weights at the direction in (M2). Put $H_n=B(0,ne_1)$, $V_k=B(0,ke_2)$ and $H^-_m=B(-me_1,0)$. Centered versions are denoted by bars. The target is one finite $A$ and $0\leq\gamma<1/4$ with
$$
\mathbb E[\bar H^-_m\bar H_n]\geq -A(m+n)^\gamma\qquad(m,n\geq 1)\,.
\tag{DC1}
$$
This is [R37, Section 9](../../inputs/work/numerics-busemann-brownian/neon-open-questions/homogenization-lower/REPORT.md) after translation, under the selected law and direction. The estimate is open. All statements below are author claims.

## A conditional expectation

Proved. Let $G_m(k)$ be the maximum weight including both endpoints of a path from $-me_1$ to $-e_1+ke_2$. Let $\mathcal Q$ be the sigma algebra of weights on $\mathbb Z_{\geq0}^2$. Then
$$
H^-_m=\max_{k\geq0}(G_m(k)-V_k),\qquad
\mathbb E[\bar H^-_m\bar H_n]=\mathbb E[\bar H_n\,\Phi_m(V)],\qquad
\Phi_m(v):=\mathbb E_G\sup_{k\geq0}(G_m(k)-v_k)\,.
\tag{DC2}
$$
Here $\mathbb E_G$ acts only on the west strip. The second formula uses finite expectations at the sampled $V$. For deterministic profiles $v$ the supremum and expectation can be extended real.

Proof, proved. Every path entering column zero at $(0,k)$ gives a lower bound on $H^-_m$ by domination and additivity. Starting at $-me_1$ and choosing recovering steps gives equality at its first entrance. Such an entrance exists almost surely. Indeed the estimate (M1) in [01](../../results/01-moments/proof.md) and countable translation exclude infinite vertical runs starting anywhere, and a path staying in those $m$ columns forever would have such a run. The vertical prefixes and $H_n$ are $\mathcal Q$-measurable by the point-to-point limit. The strip is independent of $\mathcal Q$. Conditioning and using the second moments of 01 gives (DC2).

What remains. A lower bound on the second expectation in (DC2) of order $-O((m+n)^\gamma)$ with one fixed $\gamma<1/4$ is missing. The effect of optimization over $k$ is part of that estimate.

## The two strip kernels

Proved. Let $V^-_k=B(-ke_2,0)$ and $\Psi_k$ be the transpose of $\Phi_k$ from (DC2). Then
$$
\operatorname{Cov}(H_m,V_k)=\operatorname{Cov}(\Phi_m(V),\Psi_k(H))\,.
\tag{DC3}
$$
Indeed $H^-_m-V^-_k=B(-me_1,-ke_2)$ has the same law as $H_m-V_k=B(ke_2,me_1)$ by translation. Both pairs also have the same marginal laws. Equating variances of their differences gives equality of covariances. Conditional on $\mathcal Q$ the negative-arm sums $H^-_m$ and $V^-_k$ are independent by (DC2) and its transpose, since the two strips use disjoint fresh weights. Their conditional means depend only on $V$ and $H$, respectively.

The full law of the difference is available here. In particular the characteristic function of $H_m-V_k$ equals the expectation of the product of the west and south conditional characteristic functions at opposite arguments. This does not assert equality of the joint laws of the two pairs.

## A one-sided coupling criterion

Let $\mu_1=\mathbb E H_1>0$. Denote by $\mathbb P^*$ the law with density $H_1/\mu_1$ relative to $\mathbb P$. Couple $V$ in its original law and $V^*$ in its law under $\mathbb P^*$. For integer $r\geq0$ let
$$
 d_k=V_k^*-V_k,\qquad D_r=\sup_{l\geq k\geq r}(d_l-d_k)\,.
$$
This tests only increases of the difference of the two profiles. No bound on its total variation or its decreases is required.

**Proposition 1.** Conditional on the coupling estimate below. Suppose that $a>3/4$ and $C<\infty$ have the following property. For each $r\geq1$ there exists a coupling such that
$$
\mathbb E D_r\leq C r^{-a}\,.
\tag{DC4}
$$
Then (DC1) holds for every $\gamma$ in $(\max(0,1-a),1/4)$. The coupling may vary with $r$.

Proof. Step 1, proved, gives a deterministic comparison of the two strip differences. Use the same west strip for the two profiles and all starts. Write $Z_b(v)=\max_k(G_b(k)-v_k)$ for positive integers $b$ and $Z_0(v)=0$ for $v_0=0$. All maxima at $V,V^*$ exist almost surely by (DC2), independence of the strip and absolute continuity of the tilted profile law. For integers $b>i\geq0$, choose an optimal exit $l$ for $Z_b(V)$ and $k$ for $Z_i(V^*)$, with $k=0$ if $i=0$. Then
$$
[Z_b(V^*)-Z_i(V^*)]-[Z_b(V)-Z_i(V)]\geq -(d_l-d_k)^+\mathbf 1_{\{l\geq k\}}\,.
\tag{DC5}
$$
For $l\geq k$ use the same exits to lower bound $Z_b(V^*)$ and $Z_i(V)$. For $l<k$ we have $i\geq1$. A path from $-be_1$ to $-e_1+le_2$ and one from $-ie_1$ to $-e_1+ke_2$ must meet. On their common columns the first enters the first such column at least as high as the second, and terminates lower. Within each column each path visits an interval of heights, and the exit height of one column is the entrance height of the next. Thus disjointness would preserve the vertical order. Exchange the two optimal tails at a meeting, counting the meeting vertex once on each path. This gives $G_b(k)+G_i(l)\geq G_b(l)+G_i(k)$. Using the exchanged endpoints for $Z_b(V^*)$ and $Z_i(V)$ proves (DC5) in this case.

Step 2, proved, excludes a very early exit for the shorter start. Fix $0<\epsilon<1$, take $i\geq1$ and put $r=\lfloor i^{1-\epsilon}\rfloor$. With $k$ as in Step 1 we have
$$
\mathbb P_{\rm coupling,strip}\{k<r\}\leq C_\epsilon e^{-c_\epsilon i^{\epsilon/10}}\,.
\tag{DC6}
$$
First use an untilted boundary. A maximizing prefix, including its last horizontal step into column zero, recovers the weight on every step by domination, additivity and equality of its weight with the cocycle. If it has $k<r$ vertical steps, then one of at most $r$ horizontal runs has length at least $i/r\geq i^\epsilon$. Its start belongs to $[-i,-1]\times[0,r-1]$. A union bound over at most $i^2$ sites and [01, (M1)](../../results/01-moments/proof.md) with $\alpha=1/10$ gives the asserted bound in the original law, even for the event that some optimal exit is below $r$. Tilting the boundary and keeping the strip independent costs at most $\|H_1\|_2/\mu_1$ times the square root of the original probability by Cauchy–Schwarz. This changes only the constants.

Step 3, proved under (DC4), sums the comparisons. For the specified $r$ and its coupling,
$$
 D_0\leq D_r+V_r^*+V_r\,.
$$
Indeed clip both endpoints of a tested interval up to $r$, and use nonnegativity of increments on each profile for the remainder. All increments on both profiles have $L^2$ norms bounded uniformly in the index by stationarity, Cauchy–Schwarz and the finite fourth moments of 01, so $\|V_r^*+V_r\|_2\leq C' r$. Fix the positive integer $m$ and let $b=m+i$. By (DC5) the expected loss in the comparison costs at most
$$
 \mathbb E D_r+\mathbb E[(V_r^*+V_r)\mathbf1_{\{k<r\}}]
 \leq C r^{-a}+C'_\epsilon r e^{-c'_\epsilon i^{\epsilon/10}}\,.
$$
Translation of the right edge at $ie_1$ to the origin, followed by (DC2), identifies the increment of covariance as
$$
 \operatorname{Cov}(H^-_m,H_{i+1}-H_i)
 =\mu_1\mathbb E\big[Z_b(V^*)-Z_i(V^*)-Z_b(V)+Z_i(V)\big]\,.
\tag{DC7}
$$
Thus for each $i\geq1$ this covariance is bounded below by $-C''_\epsilon i^{-a(1-\epsilon)}$ uniformly in $m$. For $i=0$ use (DC4) at $r=1$ and $\mathbb E D_0\leq \mathbb E D_1+\mathbb E(V_1^*+V_1)$ in (DC5). Given $\gamma$ as stated, choose $\epsilon>0$ so small that $a(1-\epsilon)>1-\gamma$. Summing the bounds from $i=0$ through $n-1$ costs at most $C'''_\gamma n^\gamma$, which implies (DC1).

First gap. Estimate (DC4) is unproved. At an exponential Burke corner the two profiles can be taken equal. At a general corner a coupling obtained by changing weights in a fixed neighborhood has no justification for the size tilt, because $H_1$ depends on the infinite quadrant.

## Localizing the service part of the size tilt

Let $X_k=B(e_1,e_1+ke_2)$ be the incoming vertical prefixes. For profiles $v,w$ with $v_0=w_0=0$ write
$$
 D_r(v,w)=\sup_{l\geq k\geq r}\big[(w_l-v_l)-(w_k-v_k)\big]\,.
$$
Let $q(X)=\mathbb E[H_1\mid X]$. The input $X$ has the original law of $V$, and $q=\Phi_1$ by translation of (DC2). Let $X^q$ have the law obtained by giving $X$ density $q(X)/\mu_1$. Define transport costs
$$
 d_r^+=\inf\mathbb E D_r(V,V^*),\qquad d_r^-=\inf\mathbb E D_r(X,X^q)\,,
$$
each infimum over couplings of the indicated laws, in the extended nonnegative reals.

**Proposition 2.** Proved at author level. For constants $c>0$ and $C<\infty$ depending on the law and the direction, every integer $r\geq1$ satisfies
$$
 d_r^+\leq d_r^-+ C e^{-c r^{1/10}}\,.
 \tag{DC8}
$$
For almost every realization of $X$ one can couple a fresh column and a column conditionally tilted by $H_1$ so that the two output rays agree in all increments above a random height $K$. Under $X^q$ that height has tail at most $C e^{-c k^{1/10}}$ for $k\geq1$.

Proof. Step 1, proved, gives the column formulas. Put $W_j=\omega_{(0,j)}$, $S_l=\sum_{0\leq j<l}W_j$ and $J_k^h=B(ke_2,ke_2+e_1)$. The superscript denotes a horizontal edge. The column $W$ is independent of $X$. Taking the first horizontal step in the same way as in (DC2), we have
$$
 J_k^h=X_k-S_k-\min_{l\geq k}(X_l-S_{l+1}),\qquad
 V_k=H_1+S_k+\min_{l\geq k}(X_l-S_{l+1})\,.
 \tag{DC9}
$$
The second equality follows by adding the cocycle around the rectangle. In particular $H_1=\max_{l\geq0}(S_{l+1}-X_l)$. Every such maximum is attained, since the drift $\mu_2-1/2$ is positive by [01, Corollary 2](../../results/01-moments/proof.md) and the laws of large numbers apply by the product shift and the strong law for $W$. All the constructions below concern the full-measure set of input profiles with $X_l/l\to\mu_2$.

Step 2, proved, couples the conditional tilts. Write $Z_l=\max_{0\leq j\leq l}(S_{j+1}-X_j)$, $Z_{-1}=0$ and $R_l=Z_l-Z_{l-1}$ for $l\geq0$. These terms are nonnegative with sum $H_1$, and each $R_l$ depends only on $X$ and $W_0,\ldots,W_l$. They are at most one since $X$ is nondecreasing. If $R_l>0$, then every maximizing exit for $H_1$ is at height at least $l$. The first $l$ steps recover vertically, so (M1) of 01 gives
$$
 \mathbb E R_l\leq C e^{-c l^{1/10}}\qquad(l\geq1)\,.
 \tag{DC10}
$$
Here the expectation is for the original product of $X$ and $W$.

Now couple $X$ and $X^q$ arbitrarily, and take $W$ independent of this pair. Given $X^q=x$, select an index $K$ independently of $W$ with probabilities $\mathbb E_W R_l(x,W)/q(x)$. The denominator is at least $1/2$ from $R_0$. For $K=l$, give $W_0^*,\ldots,W_l^*$ the law of the corresponding independent uniforms multiplied by density $R_l(x,W)/\mathbb E_W R_l(x,W)$, independently of the remaining coordinates. Set $W_j^*=W_j$ for $j>l$. The mixture has conditional density $H_1(x,W)/q(x)$ by summing the records. Thus the pair $(X^q,W^*)$ has the original joint law multiplied by $H_1/\mu_1$, and $\mathbb P(K=l)=\mathbb E R_l/\mu_1$. This gives the stated tail by (DC10).

Step 3, proved, compares the outputs. For the same input $X^q$ let $Z$ and $V^*$ denote the output prefixes from $W$ and $W^*$, respectively, in (DC9). They agree in all increments indexed by $j>K$, since the profiles above $K$ depend only on the input and the services above $K$. For all $j$ the change in $J_j^h$ costs at most $K+1$ from the maximum representation in (DC9), hence the change in each output prefix costs at most $2(K+1)$. Therefore
$$
 D_r(Z,V^*)\leq 4(K+1)\mathbf1_{\{K\geq r\}}\,.
$$

For common $W$ the map in (DC9) contracts $D_r$. To see this let $L_i=\min_{j\geq i}(X_j-S_{j+1})$ and write $L_i'$ for its version at $X^q$. For $l\geq k\geq r$ choose a minimizing index $a$ for $L_k'$ and $b$ for $L_l$. If $a\leq b$, then
$$
 (L_l'-L_l)-(L_k'-L_k)\leq(X_b^q-X_b)-(X_a^q-X_a)\leq D_r(X,X^q)\,.
$$
If $a>b$, then $a\geq l$ gives $L_l'=L_k'$ and $L_l\geq L_k$, so the left side is nonpositive. The constants $H_1$ cancel from differences and the common $S$ drops out. This proves $D_r(V,Z)\leq D_r(X,X^q)$. The triangle inequality for $D_r$, the bound on $K$ and the infimum over input couplings give (DC8).

**A version using the common phase.** Proved for almost every fixed input $X=x$. In this paragraph both outputs use that same input. One can avoid changing the far increments even in the randomly rounded representation of the queue. Write $e_j=\{V_{j+1}-V_j\}$, $E_l=\sum_{0\leq j<l} e_j$, $\Delta=\{H_1\}$. Conditional on the east quadrant, $\Delta,e_0,e_1,\ldots$ are independent uniforms. In fact $u_j=\{B(je_2,e_1)\}$ are independent uniforms conditional on that quadrant. In every finite window of indices, expose their values successively from the largest down, conditioning also on the values and weights later in the column. The new $W_j$ gives an independent uniform translation modulo one by recovery. Taking $\Delta=u_0$ and $e_j=\{u_j-u_{j+1}\}$ preserves the product law on every finite prefix.

For $L_k=\inf_{l\geq k}(X_l-E_l)$ one has
$$
 H_1=\Delta-\lfloor\Delta+L_0\rfloor,\qquad
 V_k=E_k+\lfloor\Delta+L_k\rfloor-\lfloor\Delta+L_0\rfloor\,.
 \tag{DC11}
$$
Indeed $N_k=V_k-E_k$ is a nondecreasing integer sequence starting at zero, and $J_k^h=H_1+X_k-V_k\geq0$ gives $N_k\leq\lfloor H_1+L_k\rfloor$. There are infinitely many strict increases of $N_k$ since $N_k/k\to \mu_2-1/2>0$. At the first index $l\geq k$ with $N_{l+1}>N_l$ we have $J_l^h\leq W_l<1$ by recovery, giving $N_l=\lfloor H_1+X_l-E_l\rfloor$. Hence $N_k=N_l\geq\lfloor H_1+L_k\rfloor$. Equality at $k=0$ gives the formula for $H_1$ and then the second formula follows.

In (DC11), put $T_k=\lfloor\Delta+\min_{0\leq l\leq k}(X_l-E_l)\rfloor$. The nonnegative contributions to the tilt $H_1$ are $\Delta$ and the drops $T_{k-1}-T_k$ for $k\geq1$, each at most one. A positive drop at $k$ implies $\lfloor J_j^h\rfloor\geq1$ for every $0\leq j<k$ by (DC11), so the vertical steps through level $k$ recover the weights. Consequently the same bound (DC10) holds for these contributions. Choose an index $K$ by their conditional expectations and tilt its finite prefix as in Step 2, using $K=0$ for $\Delta$. Given $K=k$ only $\Delta,e_0,\ldots,e_{k-1}$ need be resampled with their tilted density. Define
$$
 e_k^*=\{e_k+\Delta^*-\Delta-E_k^*+E_k\},\qquad e_j^*=e_j\quad(j>k)\,.
$$
The step $e_k^*$ stays uniform independently of both pasts since $e_k$ is fresh, and $\Delta^*-E_{k+1}^*$ and $\Delta-E_{k+1}$ differ by an integer. Therefore the two floors in the formula for an interval entirely above $k$ have the same extra integer. Its outgoing increment sum is unchanged. This avoids a discrepancy on the entire ray from a change of the single phase.

First gap after Proposition 2. It suffices to prove $d_r^-\leq C r^{-a}$ for one $a>3/4$ at every integer $r\geq1$. This remains open. In the original coordinates the reweighted input has the decreasing density
$$
 \frac{q(X)}{\mu_1}=\frac1{\mu_1}\mathbb E_W\max_{k\geq0}(S_{k+1}-X_k)\,.
$$
Monotonicity of this density does not assert stochastic domination under a dependent input law. For instance give the input increments $(0,1,1,\ldots)$ and $(1,0,1,1,\ldots)$ probabilities $1/2$ each. Their respective values of $q$ are $1$ and $\frac12+\mathbb E(W_1+W_2-1)^+<1$. Indeed all candidate rewards past the first two further steps decrease. Thus the decreasing tilt increases the mean of the second increment. This finite dependence example concerns the inference from monotonicity only. It has neither stationary input nor a queue fixed point.

## Concentration in every fixed cone

**Theorem 3.** Proved at author level for the selected law and direction. Fix $\epsilon>0$ and $A>0$. With probability at least $1-C_{\epsilon,A}n^{-A}$ every recovering path from the origin to level $n$ ends at a point $x$ satisfying
$$
 |x_1/n-t_*|<\epsilon\,.
 \tag{DC12}
$$
Here level means the sum of coordinates. The constants may depend on the aperture with no rate. The proof uses the shape and cocycle inputs of [01](../../results/01-moments/proof.md). It needs no upper contact at $t_*$.

**Step 1, proved.** Put $t=t_*$, $h=\nabla g(\xi(t))$ and $\delta_s(p)=f(s)+f'(s)(p-s)-f(p)$ for interior $s$. By 01, Corollary 2, $\delta_t(p)\geq(p-t)^2$ on $[0,1]$ and $f$ is differentiable throughout $(0,1)$. For any fixed $\eta>0$ we first have
$$
 \mathbb P\{\text{some recovering path to level }T
            \text{ ends with }|x_1/T-t|\geq\eta\}
 \leq C_\eta T^{-1/3}\sqrt{\log(2T)}\,.
 \tag{DC13}
$$
Indeed, use the full-measure set of auxiliary slopes in Step 1 of 01, where the tangent error is bounded above by a constant times the squared displacement locally. For each such $s$, that step and interchange of axes give
$$
 \mathbb E|B_s(0,ke_j)-k h_j(s)|\leq C_s k^{2/3}\sqrt{\log(2k)}
 \quad(j=1,2,\ k\geq1),\qquad h(s)=\nabla g(\xi(s)).
$$
Choose $s_-<t<s_+$ in this set so that both mean vectors are within $\eta^2/16$ of $h$ in max norm. This is possible by continuity of $f'$ at $t$ by concavity and differentiability. Use the coupled cocycles and their monotonicity from Step 1 of 01. For any $u=(a,b)$ with nonnegative integer coordinates and $a+b\leq T$,
$$
 B_t(0,u)\geq B_{s_+}(0,ae_1)+B_{s_-}(ae_1,u)\,.
$$
Take a fixed positive integer $M_0$ and use all such points with coordinates of the form $\lfloor T k/M_0\rfloor$, $0\leq k\leq M_0$. By stationarity, Markov's inequality and a union bound on at most $(M_0+1)^2$ points, both terms on the right differ from their respective means by at most $T\eta^2/16$ at all these points, outside probability $C_{\eta,M_0} T^{-1/3}\sqrt{\log(2T)}$. Any point $x$ at level $T$ has such a point $u\leq x$ with $|x-u|_1\leq2T/M_0+2$. Fix $M_0$ large enough in terms of $h,\eta$ and then $T$ sufficiently large that $h\cdot(x-u)\leq T\eta^2/16$. By nonnegativity and additivity, $B_t(0,x)\geq h\cdot x-T\eta^2/4$ simultaneously. By (M3) of 01, except for exponentially small probability every passage value $L(0,x)$ at that level is at most $g(x)+T\eta^2/4$. The two estimates are incompatible with $B_t(0,x)=L(0,x)$ for $|x_1/T-t|\geq\eta$, proving (DC13).

**Step 2, proved.** For every integer $M$ and $0<\epsilon<t$ there exist
$$
 t-\epsilon<s_1<\cdots<s_M<t,\qquad
 \delta_{s_i}(p)\geq\kappa(p-s_i)^2\quad(0\leq p\leq1)
 \tag{DC14}
$$
with a common $\kappa>0$. Indeed $f'$ is nonconstant on $(t-\epsilon,t)$ because otherwise concavity and differentiability at $t$ would contradict the bound on $\delta_t$. Take $u<v$ strictly inside that interval with $f'(u)>f'(v)$ and choose $\kappa>0$ so small that $f'(v)+2\kappa<f'(u)$. For each $\lambda\in(f'(v)+2\kappa,f'(u))$ maximize $f(s)+\kappa s^2-\lambda s$ over $[0,1]$. The derivative is positive on $(0,u]$ and negative on $[v,1)$, so a maximizer lies in $(u,v)$. Differentiation and maximality give $\delta_s(p)\geq\kappa(p-s)^2$. Two different choices of $\lambda$ cannot have a common maximizer by differentiability. Choosing $M$ values and sorting yields (DC14).

**Step 3, proved.** For $0\leq p\leq q$ with $2q-p\leq1$ put
$$
 D(p,q)=2f(q)-f(p)-f(2q-p)\,.
$$
For fixed $p$ this is nondecreasing in $q$ by concavity, as in 01, Step 3. For any $s$ in (DC14), if $p<s$ and $q\geq s-(s-p)/4$ then
$$
 D(p,q)\geq \tfrac12\delta_s(p)\geq\tfrac12\kappa(s-p)^2\,.
 \tag{DC15}
$$
In fact put $q'=s-(s-p)/4$. This is admissible since $q'\leq q$. Convexity and $\delta_s(s)=0$ yield $\delta_s(q')\leq\delta_s(p)/4$, so
$$
 D(p,q)\geq D(p,q')=\delta_s(p)+\delta_s(2q'-p)-2\delta_s(q')\geq\delta_s(p)/2\,.
$$

**Step 4, proved.** Set $J=\lceil 3(A+2)\log_2 n\rceil$ and $n_j=2^j n$ for $0\leq j\leq J$. By (M3) of 01, except for probability at most $C e^{-c\sqrt n}$, all triples $0,x,y$ with $x\leq y$ on levels $n_j,2n_j$ for $j<J$ have all three passage values within $n_j^{3/4}/4$ of their shapes. Indeed (M3) covers the biases for sufficiently large $n$, the tails for each of the three values are bounded by $C e^{-c\sqrt{n_j}}$, there are $O(n_j^2)$ pairs at each scale and the resulting bounds sum over the doublings. Thus for every recovering path to level $n_J$, writing $p_j$ for its horizontal fraction at level $n_j$, (M6) of 01 gives
$$
 D(p_j,p_{j+1})\leq n^{-1/4}\quad\text{whenever }p_j\leq p_{j+1}\,.
 \tag{DC16}
$$
This uses only additivity of path weights and optimality.

Choose $M>64(3(A+2)+1)$ in (DC14), and $b>0$ smaller than every spacing between successive points of the list $t-\epsilon,s_1,\ldots,s_M$. For each $s=s_i$, whenever $p_j<s$ and $s-p_j\geq n^{-1/16}$, (DC15) and (DC16) give
$$
 s-p_{j+1}>(s-p_j)/4
$$
for large $n$ depending on $\kappa$. This also holds for $p_{j+1}<p_j$. Suppose $p_0\leq t-\epsilon$ and $p_J\geq s_M$. For each $s_i$ consider the interval of indices from the first $j$ with $p_j\geq s_i-b$ through the first $j$ with $p_j\geq s_i$. The intervals have disjoint interiors by the ordering of their thresholds. At the first index of each interval the distance below $s_i$ is at least $b/4$ by the bound applied to the preceding index. Getting this distance below $n^{-1/16}$ takes at least $(\log_2 n)/64$ steps for all sufficiently large $n$, since each step can reduce it by at most a factor of four until then. Reaching $s_i$ requires passing below this distance. The required total exceeds $J$, a contradiction.

Extend every recovering path to level $n_J$ by recovery. Hence on the event of (DC16) a path with $p_0\leq t-\epsilon$ forces one with $p_J<s_M$. By (DC13) at $\eta=t-s_M$ its probability is at most $C_\eta n_J^{-1/3}\sqrt{\log(2n_J)}\leq C_{\eta,A} n^{-A}$. Interchanging axes gives the upper tail by the same argument for $p\mapsto f(1-p)$ with contact at $1-t$. This proves (DC12) for small $\epsilon$ and hence for every fixed positive $\epsilon$.

## A tilted input on two finite windows

Let $\rho=(1-t_*)/t_*$, put $H_{i,m}^{\rm left}=B(-(i+m)e_1,-ie_1)$ and set
$$
 Q=\lceil\rho i/4\rceil,\qquad r=\lfloor\rho i/2\rfloor,\qquad R=\lceil5\rho i\rceil\,.
$$
Use integers $i$ large enough that $Q<r$. For $a\leq b$ let $\Phi_w^{[a,b]}$ be (DC2) with the maximum over $a\leq l\leq b$. Use $\Phi_0^{[0,b]}=0$. For $1\leq k\leq i/8$, $1\leq m\leq i$ define
$$
 q_{i,k}(v)=\Phi_k^{[0,Q]}(v)-\Phi_{k-1}^{[0,Q]}(v),\qquad
 F_{i,k,m}(v)=\Phi_{i+k+m}^{[r,R]}(v)-\Phi_{i+k}^{[r,R]}(v).
 \tag{DC17}
$$
These functions depend respectively on the increments with indices in $[0,Q)$ and $[r,R)$. In particular the base height $v_r$ cancels in the second difference.

**Proposition 4.** Proved at author level. For every $A>0$, uniformly in these $k,m$, and $X$ of the original vertical ray law,
$$
 \operatorname{Cov}(H_1,H_{i,m}^{\rm left})
 =\operatorname{Cov}(q_{i,k}(X),F_{i,k,m}(X))+O_A(i^{-A}),\qquad
 \mathbb E q_{i,k}(X)=\mu_1+O_A(i^{-A})\,.
 \tag{DC18}
$$
Both functions in (DC17) are nonnegative and decreasing in the individual increments in their respective windows. For $D_{[a,b]}$ defined by restricting $D_a$ to $a\leq j\leq l\leq b$ the differences satisfy
$$
 q_{i,k}(w)-q_{i,k}(v)\geq -D_{[0,Q]}(v,w),\qquad
 F_{i,k,m}(w)-F_{i,k,m}(v)\geq -D_{[r,R]}(v,w).
 \tag{DC19}
$$

Proof. Take the vertical profile at column $k$ for $X$, and use the same independent strip for all starts. The maxima with unrestricted exits at that column represent the two random variables on the left of (DC18) by (DC2). Modify the two starts of $H_1$ to allow only exits at or below height $Q$. If $k=1$ the second start is already at the boundary, with exit zero and value zero. Modify the two starts of $H_{i,m}^{\rm left}$ to allow only paths which first enter column zero at heights at least $r$ and which enter column $k$ at or below height $R$. These modifications use disjoint sets of fresh weights. The first uses only columns $0,\ldots,k-1$ through height $Q$. The second uses these same columns only from height $r$ upward. Thus the two modified variables are conditionally independent given $X$.

Every optimizing path for an unrestricted maximum is recovering, as in (DC6). From a start at width $w\leq i/8$ to column $k$, an exit above $Q$ forces horizontal fraction at most $w/(w+Q)\leq1/(1+2\rho)<t_*$ at level $w+Q$ from the start. From either west start, let $u$ be its width to column zero, $i\leq u\leq 2i$. If it first enters there below $r$, extend the recovering path if needed to level $u+r$ from the start. Its horizontal fraction is then at least $u/(u+r)\geq1/(1+\rho/2)>t_*$. An exit above $R$ at column $k$ forces horizontal fraction at most $(u+k)/(u+k+R)\leq17/(17+40\rho)<t_*$ at level $u+k+R$. Every level used is comparable to $i$. By (DC12) each excluded event has probability $O_A(i^{-A})$ for arbitrarily large $A$, uniformly. This also covers the two west maxima clipped only at exits $[r,R]$ without the condition on first entrance at column zero, since the paths with both restrictions have exits in that interval.

The unrestricted maxima have $L^4$ norms $O(i)$ by 01, (M1), stationarity and the triangle inequality for sums of horizontal increments. The restricted maxima have absolute values at most $i+m+k+R+X_R$ since weights are in $[0,1]$, profiles are nondecreasing and there are admissible paths. These also have $L^4$ norms $O(i)$. Hence replacing a maximum by either restriction costs $O_A(i^{-A})$ in $L^2$, by Hölder's inequality with a sufficiently large power in the event estimate. This holds for their conditional means as well. Conditional independence gives (DC18) after replacing the conditional mean of the second modified difference by its counterpart with only the exit restriction. The error estimate for covariances follows by Cauchy–Schwarz.

For nonnegativity, prepend horizontal steps at height zero to a path from the nearer start. For $k=1$ use exit zero for a direct nonnegative lower bound on the first maximum. For (DC19), the switching proof of (DC5) still works because both exits are allowed for both starts, with the same convention at width zero. Take strip expectations. If the increments of $w$ are smaller than those of $v$ on the corresponding window then $D_{[a,b]}(v,w)=0$, proving monotonicity.

**Corollary 5.** Conditional. Give $X^{i,k}$ the law of $X$ multiplied by $q_{i,k}(X)/\mathbb E q_{i,k}(X)$. Suppose for some $a>3/4$ and $C<\infty$ that at every sufficiently large $i$ one can choose $1\leq k\leq i/8$ and a coupling with
$$
 \mathbb E D_{[r,R]}(X,X^{i,k})\leq C i^{-a}\,.
 \tag{DC20}
$$
Then (DC1) holds for every $\gamma$ in $(\max(0,1-a),1/4)$. Only the coupled increments with indices in $[r,R)$ are tested. It suffices to couple the two marginal laws there.

Proof, conditional on (DC20). The second part of (DC18) ensures the normalization is positive for large $i$. Multiplication of the second inequality in (DC19) by this normalization and (DC18) give
$$
 \operatorname{Cov}(H_1,H_{i,m}^{\rm left})\geq-C' i^{-a}\qquad(1\leq m\leq i).
$$
Finitely many smaller $i\geq1$ are covered by enlarging $C'$. For arbitrary $m$, partition the left block starting at its right end, using a piece of length $i$ at distance $i$, then length $2i$ at distance $2i$ and so on, truncating the last piece. The costs of the pieces sum to at most $C'i^{-a}/(1-2^{-a})$. At $i=0$ separate the nearest left edge and use the last estimate at $i=1$ for any remainder. Translate each edge of $H_n$ to the origin and sum the estimates as in (DC7). This proves (DC1).

First gap. Neither (DC20) nor the corresponding one-sided lower estimate on the right of (DC18) is proved. Compared to (DC8), (DC20) has a finite test interval of bounded aspect ratio. Taking $k=1$ retains the original input density up to truncation of its maximum, whereas $k=\lfloor i/8\rfloor$ takes an expectation over a growing number of independent columns before testing the biased input. The latter is not a product law.

## Rapid decoupling for diverging directions

In this section use a compact interval $K\subset(0,1)$ of labels containing $t=t_*$. All labels under discussion are deterministic and all cocycles use the same environment. Write
$$
 H^v=B_v(0,e_1),\quad \mu(v)=\mathbb E H^v,\quad
 X^v_j=B_v(e_1,e_1+je_2),\quad x^v_j=X^v_{j+1}-X^v_j \qquad(v\in K).
$$
By the GRS coupling and the point-to-point identifications in 01, $H^v$ is nonincreasing and $x_j^v$ nondecreasing in $v$ for each finite collection of labels. Put $c_0=\min K/4$ and define
$$
 P_v(j,d)=\mathbb P\{\text{some recovering path of label }v\text{ from }0
  \text{ has }|z_1-vn|\geq dn+c_0 j\text{ at some level }n\geq1\},\qquad
 E_{a,b}(j)=P_a(j,(a-b)/2)+P_b(j,(a-b)/2)\quad(a>b).
 \tag{DC21}
$$
For any fixed label $v$ with a strictly supporting tangent, meaning $\delta_v(p)>0$ for all $p\ne v$, and fixed $d>0$, one has $P_v(j,d)=O_A(j^{-A})$ for every $A>0$. Indeed (DC12) holds for such a label. In (DC13) replace $\eta^2$ throughout the proof by $\min_{|p-v|\geq\eta}\delta_v(p)>0$ for small $\eta>0$. In Step 2 strict support excludes a constant derivative on either interval ending at $v$. The rest is unchanged. Sum (DC12) over $n\geq c_0j$. In particular fixed strictly supporting labels $s>t>u$ can be chosen arbitrarily close to $t$ by (DC14) and its reflected version. This observation gives no uniform estimates in shrinking label gaps.

**Proposition 6.** Proved at author level. For $a>b$ in $K$ and sufficiently large $j$ in terms of $K$, the joint law of
$$
 (H^a,(x^b_l)_{l\geq j})
$$
can be coupled to the product of its marginals with mismatch probability at most $4E_{a,b}(j)$. For fixed strictly supporting $a,b$ this is $O_A(j^{-A})$ for every $A>0$.

Proof. Step 1, proved, controls finite resampling. Suppose two environments agree outside a finite set $D$. For any fixed start $y$, in either environment almost surely every subsequential path limit of point-to-point geodesics from $y$ to a deterministic sequence in direction $v$ is recovering. To see this, if a fixed finite path segment occurs along a subsequence, on each edge of the segment the passage differences to those targets equal the weight at the initial vertex of the edge. Take the point-to-point limits of 01 in direction $v$. This proves the assertion by countability. If no recovering path in either environment from $y$ touches $D$, then all geodesics from $y$ to those targets eventually avoid $D$. Otherwise take a subsequence touching one fixed site of the finite set, then a path subsequence by diagonal selection. Passage values from $y$ to those targets in the two environments must then agree eventually, by lower bounding each by the same paths as in the other environment. Thus an edge is unchanged if this avoidance holds from both endpoints. This argument concerns two environments with the original marginal law, with any dependence.

Step 2, proved, separates the cones. Put $c=(a+b)/2$. Split the lattice by the affine line
$$
 z_1=1+c(z_1+z_2-1-j/2)
$$
and include the line in the right region. For the right region keep the original weights there and replace the left region by fresh independent weights. For the left region do the reverse, using another fresh field. The two resulting environments are independent. In the right environment compute $H^a$, in the left compute the tail of $x^b$.

A recovering path of label $a$ from $e_1$ leaving the right region has horizontal displacement strictly below $cn-cj/2$ at some level $n$ from its start. For a start at zero the bound is $cn-cj/2+1-c$. Either event has probability at most $P_a(j,(a-b)/2)$ for sufficiently large $j$. A path of label $b$ from $e_1+je_2$ leaving the left region has horizontal displacement at least $cn+cj/2$ at some level $n$ from its start, costing at most $P_b(j,(a-b)/2)$. This last bound covers all starts $e_1+le_2$ for $l\geq j$ together. Indeed at the level of the later start, a path from the earlier start is weakly to its right. If a path from the later start reaches the right region, then either the earlier one does also, or the two paths meet first, allowing concatenation of recovering segments. This does not require uniqueness.

First replace only a finite subset of each region. By Step 1, the probability of any mismatch is at most the sum of the three path bounds in both the original and the corresponding changed environments. This is at most $4E_{a,b}(j)$. Exhaust both regions by finite sets. The increments in the partially changed environments converge in probability to their values in the fully changed ones. Indeed approximate each increment by the difference of passage values to a fixed distant target in its direction. The approximation error in probability is the same for all the environments by equality of their marginal laws, and at any fixed target the finite boxes eventually agree. A finite list of increments therefore inherits the same mismatch bound by passage to the limit, for instance by first testing differences above a positive threshold and then sending it to zero. Exhaust the countable list to finish the proof.

**Lemma 7.** Proved. Suppose finite measures $M,N$ of equal mass on $\mathbb R_+^{\mathbb Z_{\geq0}}$ have tail marginals $M_j,N_j$ on indices $l\geq j$. There is a coupling of $M,N$ whose mass of pairs differing anywhere on that tail equals $\sup_A |M_j(A)-N_j(A)|$ for every $j$ simultaneously.

Proof. At $j=0$ couple the common part of the two measures diagonally, with common part defined by the smaller density relative to their sum. Starting at $j=1$, project the residual two measures to the tail from $j$. Take their common part, couple it diagonally on that tail, and use conditional distributions of the two prefixes given this common tail to lift the coupling. Subtract the coupled mass from each residual measure and repeat. The disintegrations exist on these countable products of standard Borel spaces. At each step the earlier coupled parts are equal on the current tail, so the difference of the residual tail measures is the original signed difference $M_j-N_j$. The uncoupled mass after step $j$ is thus its total positive mass, equal to the stated supremum. Any mass remaining after infinitely many steps can be coupled arbitrarily. The resulting coupling has disagreement mass at most that supremum at each $j$, and the reverse inequality holds for every coupling.

**Proposition 8.** Proved at author level. Use finite windows $r\leq j<R$ and let $d^-_{[r,R]}$ denote the cost in Proposition 2 with $D_{[r,R]}$ in place of $D_r$. For $s>t>u$ in $K$ and $0<\epsilon<1$, uniformly in these three labels with $t=t_*$ and all sufficiently large $r$,
$$
 \begin{aligned}
 \mu(t)d^-_{[r,R]}\ &\leq\mathbb E\left[(H^t-H^s)
            \sum_{j=r}^{R-1}(x_j^t-x_j^u)\right]\\
 &\quad +C_{K,\epsilon}\sum_{j=r}^{R-1}
 \left(E_{s,t}(j)+E_{t,u}(j)+E_{s,u}(j)\right)^{1-\epsilon}.
 \end{aligned}
 \tag{DC22}
$$
The first term is nonnegative. For fixed strictly supporting labels the second term is $O_A(r^{-A})$ for every $A$, uniformly over $R$. The first term has no such estimate here.

Proof. First consider finite measures given by weighting the law of $(x^b_l)_{l\geq0}$ by $H^a$, compared with weighting by the constant $\mu(a)$, for $a>b$. By Proposition 6 the total variation distance in the convention of Lemma 7 on the tail from $j$ is at most $C_{K,p} E_{a,b}(j)^{1-1/p}$ for each $p>1$. In fact use the coupling in that proposition on each indicator multiplied by the weight. The difference vanishes on agreement and the sum of the two weights has bounded $L^p$ norm by (M1) of 01, uniformly on $K$. By subtraction, for the measures on $x^u$ weighted by $H^t-H^s$ and by $\mu(t)-\mu(s)$ the corresponding bound is $C_{K,p}(E_{t,u}(j)+E_{s,u}(j))^{1-1/p}$. Both are nonnegative measures.

Under the couplings of Lemma 7 the integral of the absolute coordinate difference at $j$ is bounded by a constant times the corresponding tail variation to the power $1-1/p$. Indeed the two coordinates have uniformly bounded $p$-th moments under these finite measures by Cauchy–Schwarz, stationarity and 01. Apply Hölder on the disagreement event. Choosing $p$ large enough that $(1-1/p)^2\geq1-\epsilon$ gives the error term in (DC22) on summing, with an adjusted constant.

Now the measure of $x^t$ weighted by $H^t$ splits into those weighted by $H^s$ and by $H^t-H^s$. For the first part the coupling just proved with $a=s,b=t$ gives the required error for the cost $D_{[r,R]}$, bounded by the sum of absolute coordinate differences. For the second part use the coupled measures on $x^u$ weighted by $H^t-H^s$ and $\mu(t)-\mu(s)$. Extend each marginal back to the corresponding pair of profiles $x^t,x^u$ by conditioning on $x^u$. Both extensions preserve $x^t\geq x^u$ coordinatewise. Denote the weighted pair by a prime and the other pair by no prime. At each coordinate
$$
 (x_j^{t\prime}-x_j^t)^+\leq (x_j^{t\prime}-x_j^{u\prime})+|x_j^{u\prime}-x_j^u|.
$$
The first term gives the first expectation of (DC22) upon integration and summation. The second is already estimated. A zero-mass second part can be omitted. Adding the two couplings and normalizing by $\mu(t)$ gives exactly the two marginals in $d^-_{[r,R]}$, since the conditional mean of $H^t$ given $X^t$ is $q(X^t)$. This proves (DC22).

In particular if the right side of (DC22) were $O(i^{-a})$ for some $a>3/4$ at the windows of (DC17), with possibly varying labels, (DC20) would follow with $k=1$. To check the harmless truncation, the $L^p$ distance between $q(X^t)$ and $q_{i,1}(X^t)$ is $O_A(i^{-A})$ for every fixed $p,A$, by (DC10) and the moment bound of 01, or the exceptional event argument of Proposition 4. The normalized densities then differ in $L^1$ by $O_A(i^{-A})$. An ordinary maximal coupling and the moment bound for $X_R$ give the same arbitrary-power error in window cost. The triangle inequality finishes the comparison.

First gap after (DC22). The two-label cone estimate is unconditional for any two fixed strictly supporting labels. To use (DC22) one needs a bound on the first expectation and joint control of the cone errors as the labels approach $t$. Taking fixed distinct labels in the raw nonnegative product loses its mean product. For fixed labels the ergodic theorem in $L^2$ shows that the expectation divided by $R-r$ tends to $(\mu(t)-\mu(s))\mathbb E(x_0^t-x_0^u)$ as $R-r\to\infty$, uniformly in translations of the block by stationarity of the $L^2$ averages. This product is generally positive. A centered refinement is needed unless the varying-label bounds are strong enough.

## Conditioning on the middle path

A different conditional expectation separates both whole rays in (DC1) at once. This step has zero conditional covariance for all block lengths. It does not estimate the covariance of the resulting predictors.

Let $z_N=(\lfloor Nt_*\rfloor,N-\lfloor Nt_*\rfloor)$, and let $\pi_N$ be the ordinary maximizing path from 0 to $z_N$. It is unique almost surely by the continuous independent weights. On each nonnegative level, consider the smallest interval of horizontal coordinates containing the points of all paths in the list $\pi_M,\pi_{M+1},\ldots$ which reach that level. The union of the lattice points of these intervals is denoted by $D_M$. Let
$$
 \mathcal G_M=\sigma\big(\pi_N:N\geq M,\quad
        (\omega_x\mathbf1_{\{x\in D_M\}})_{x\in\mathbb Z^2}\big),\qquad
 \mathcal G=\bigcap_{M\geq1}\mathcal G_M\,.
 \tag{DC23}
$$
Use completed sigma algebras here and below. They decrease in $M$ since the intervals shrink and are determined by the paths.

**Theorem 9.** Proved at author level. The following two arrays are conditionally independent given $\mathcal G$:
$$
 \left((H^-_m)_{m\geq1},(V_k)_{k\geq1}\right),\qquad
 \left((H_n)_{n\geq1},(V^-_l)_{l\geq1}\right).
 \tag{DC24}
$$
In particular
$$
 \operatorname{Cov}(H^-_m,H_n)
   =\operatorname{Cov}\big(\mathbb E[H^-_m\mid\mathcal G],
                           \mathbb E[H_n\mid\mathcal G]\big)
 \quad(m,n\geq1).
 \tag{DC25}
$$
On any fixed finite set of levels, $D_M$ eventually agrees with the unique $t_*$-recovering path from 0. The path and its weights are $\mathcal G$-measurable. No equality of $\mathcal G$ with just the sigma algebra of that path and its weights is asserted.

Proof. Step 1, proved, treats a finite list $M\leq N\leq L$. Denote the corresponding finite union of level intervals and its sigma algebra by $D_{M,L}$ and $\mathcal G_{M,L}$. First fix a deterministic possible list of paths. Call sites strictly to the left of its intervals at levels $0$ through $L$ left sites, and use the corresponding definition on the right. At negative levels put sites with negative horizontal coordinate on the left and those with nonnegative horizontal coordinate on the right. Weights above level $L$ are irrelevant.

Given the weights inside the deterministic intervals, the event of this list being optimizing is the intersection of a left event and a right event. For each prescribed path, compare it to every excursion which leaves it at a vertex, returns at another vertex, and stays strictly off the path in between. Optimality is equivalent to requiring that no such excursion has larger weight between its endpoints. Indeed any competitor splits into such pieces and common edges by listing its meetings with the prescribed path. An excursion stays strictly on one side of that path throughout its interior, since horizontal coordinates change by zero or one at each level. Since the intervals contain the prescribed path on all of its levels, an excursion on the left can use only interval sites and left sites, with the corresponding statement on the right. These inequalities over the finite list prove the factorization. Ties can be ignored on a set of probability zero. The original weights in the two side regions are independent given the interval weights. Conditioning further on that factored event preserves their conditional independence. Applying this argument separately on each of the finitely many possible lists proves the required independence for the two side weight collections given $\mathcal G_{M,L}$, using the regions determined by the list.

Step 2, proved, transfers the independence to finite targets. Fix $N$ in the list and take a finite selection of the differences in (DC24) with starting points below $z_N$ coordinatewise. Replace each cocycle $B(y,y')$ in that selection by $L(y,z_N)-L(y',z_N)$, where $L(\cdot,\cdot)$ denotes ordinary passage time. Starting at $-me_1$ or $ke_2$, an optimizing path to $z_N$ can be taken to follow $\pi_N$ after first meeting it, by optimality of its suffixes. Before any meeting its horizontal coordinate is strictly smaller than the path coordinate at the same nonnegative level. This follows from the order at the first common level and the zero-or-one step rule. From $-me_1$ it also has strictly negative horizontal coordinate at every negative level. For starts $ne_1$ or $-le_2$ the order is reversed, with nonnegative horizontal coordinate at negative levels. The common start 0 uses $\pi_N$ itself. Thus the first group of differences can be computed using only the interval and left sites, and the second group using only the interval and right sites. By Step 1 they are conditionally independent given $\mathcal G_{M,L}$.

Step 3, proved, passes to the limits. Test the two finite groups against bounded continuous functions, one function of each group. For fixed $M,N$ let $L\to\infty$. The sigma algebras $\mathcal G_{M,L}$ increase to $\mathcal G_M$, because the finite intervals grow to the full ones and all paths are revealed. Martingale convergence of the conditional expectations of each test and of their product gives conditional independence for that target given $\mathcal G_M$. Now send $N\to\infty$, using the point-to-point limits in 01 and bounded convergence in $L^1$ for the tests and their product. Thus the two finite groups of actual cocycles are conditionally independent given $\mathcal G_M$. Sending $M\to\infty$ gives conditional independence given $\mathcal G$ by reverse martingale convergence. Bounded continuous cylinder tests determine the joint law, proving (DC24). The moment bound in 01 then gives (DC25).

Step 4, proved, identifies the path observed in any fixed window. Every subsequential path limit from 0 is recovering by the argument of Proposition 6, Step 1. Recovery is unique almost surely at all sites as in [09, proof of Theorem 2](../../results/09-labels/proof.md). Indeed, given the weights beyond the two successors, their height difference is a translate of the difference of their two independent continuous weights. Hence the finite paths eventually agree on any fixed finite prefix, and the intervals reduce there to the limiting path. Reading all sufficiently late paths and their weights gives the path and its weights in each $\mathcal G_M$ and therefore in $\mathcal G$.

First gap after (DC25). One still needs a uniform lower bound of order $-(m+n)^\gamma$ with $\gamma<1/4$ for the covariance on the right of (DC25). Neither the finite-list factorization nor the two-slope bounds of 09 give that covariance a sign. Even if the sigma algebra in (DC23) could be reduced to the middle path with its weights, both predictors would see this same information.

## A Markov family indexed by down-right paths

Here the target sets in (DC23) are enlarged to obtain translation covariance. For each positive integer $M$ put
$$
 T_M=\{z\in\mathbb Z_+^2: |z|_1\geq M,\ |z_1/|z|_1-t_*|\leq 1/M\}.
$$
For a root $x$ take all ordinary paths from $x$ to the targets in $T_M$ which dominate it coordinatewise. As in (DC23), reveal these paths and all weights between their smallest and largest horizontal coordinates at each level. Write $\mathcal P_x^M$ for this sigma algebra and $\mathcal P_x=\bigcap_M\mathcal P_x^M$, using completions. The translations act on functions by $(\tau_z F)(\omega)=F((\omega_{y+z})_y)$. For each $x$ we have
$$
 \mathcal P_x=\tau_x \mathcal P_0.
$$
Indeed $x+T_M$ and $T_M$ form cofinal families, since any fixed shift changes horizontal fraction by $O_x(1/|z|_1)$ and $t_*$ is interior. More precisely for each $M$ both inclusions $x+T_{M'}\subset T_M$ and $T_{M'}\subset x+T_M$ hold for large enough $M'$. Path and interval data for a smaller list are read off from the larger list.

We use [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 2.2(i),(ii)](../../sources/1510.00860v3.pdf). Its differentiability, exposure and weight hypotheses hold by [01, Corollary 2](../../results/01-moments/proof.md) and boundedness, nonconstancy and continuity of the uniform law. At every lattice root simultaneously, the finite paths to targets in $T_M$ agree on any prescribed finite prefix for all sufficiently large $M$. Otherwise one can choose a violating sequence of endpoints tending in direction to $(t_*,1-t_*)$, contradicting the simultaneous assertion of part (ii). The limit is the recovering path by the point-to-point comparison used for Theorem 9. By part (i) the paths from any two roots meet. Thus the recovering path from $x$ and all its weights are $\mathcal P_x$-measurable. For any $x,y$ the difference $B(x,y)$ is $\mathcal P_x\vee\mathcal P_y$-measurable, since it is a difference of prefix sums up to a meeting point by additivity and recovery.

Use $x\preceq y$ to mean $x_1\leq y_1$ and $x_2\geq y_2$. This is the order generated by $e_1$ and $-e_2$.

**Theorem 10.** Proved at author level. For each $x$ the sigma algebras
$$
 \bigvee_{y\preceq x}\mathcal P_y
 \quad\text{and}\quad
 \bigvee_{z\succeq x}\mathcal P_z
 \quad\text{are conditionally independent given }\mathcal P_x.
 \tag{DC26}
$$
Consequently on the complex space $L^2(\mathcal P_0)$ the contractions
$$
 P_d^\theta f=\mathbb E[e^{\mathrm i\theta B(0,d)}\tau_d f\mid\mathcal P_0],
 \qquad \theta\in\mathbb R,
$$
satisfy
$$
 P_d^\theta P_b^\theta=P_{d+b}^\theta=P_b^\theta P_d^\theta
     \quad(0\preceq d,\ 0\preceq b),\qquad
 (P_d^\theta)^*=P_{-d}^\theta .
 \tag{DC27}
$$
Only the Markov property along ordered roots is asserted. In particular (DC27) does not state commutation with the adjoints.

Proof. Fix finitely many roots on each side of $x$ in the order $\preceq$, and then $M$ large enough that all targets in $T_M$ dominate all these roots and $x$. For a finite sublist of those targets, reveal the corresponding paths and interval weights from $x$ as in Theorem 9. Every path to one of the same targets from a root $y\preceq x$ stays weakly to the left of the matching path from $x$ at common levels. At their first common level the ordering follows either from $y_1\leq x_1$ or from $y_2\geq x_2$, according to which starts later. The paths cannot switch order before meeting, and uniqueness gives the same suffix after meeting. Before the level of $x$, a path from such $y$ has horizontal coordinate strictly less than $x_1$, since its vertical coordinate is at least $x_2$. The reversed statements for starts $z\succeq x$ put them weakly to the right at common levels and at horizontal coordinate at least $x_1$ before the level of $x$.

The entire finite-list data of a root $y\preceq x$ can thus be computed from the revealed data of $x$ and left weights. For the paths use maximization restricted to that region, which contains the unique optimizers. For the interval weights use the fact that the rightmost position of those paths is no farther right than the right endpoint of the intervals for $x$. The same reasoning applies on the right. The excursion factorization in Theorem 9, Step 1, gives conditional independence of the two collections of finite-list data.

Exhaust $T_M$ by increasing finite lists. Test first by bounded functions of fixed finite-list data on the two sides, and pass to the limit in their conditional expectations and that of their product by martingale convergence. The limits give conditional independence for these tests given $\mathcal P_x^M$. The test classes generate all the chosen $\mathcal P_y^M$ and $\mathcal P_z^M$ since the intervals increase, so this holds also for the full data at $M$. In particular it holds for functions of the smaller sigma algebras $\mathcal P_y$ and $\mathcal P_z$, separately joined on the two sides. Now reverse martingale convergence as $M\to\infty$ gives (DC26) for these finite collections. Exhaust the countably many roots.

For (DC27) the translated inner expectation in the operator product is conditional on $\mathcal P_d$. By (DC26) it is unchanged on additionally conditioning on $\mathcal P_0$, since its integrand is measurable with respect to $\mathcal P_d\vee\mathcal P_{d+b}$. The first factor $e^{\mathrm i\theta B(0,d)}$ is $\mathcal P_0\vee\mathcal P_d$-measurable, so the tower property and additivity give the composition identity. Interchange $b,d$. The adjoint follows from stationarity and $B(x,y)=-B(y,x)$. Contraction is immediate from conditional Jensen.

**Proposition 11.** Proved at author level. On the event $A_j$ that the recovering path at 0 begins with step $e_j$, the traces of $\mathcal P_0$ and $\sigma(\omega_0)\vee\mathcal P_{e_j}$ coincide modulo null sets. In particular for $f\in L^2(\mathcal P_0)$,
$$
 \mathbf1_{A_j}P_{e_j}^\theta f
   =\mathbf1_{A_j}e^{\mathrm i\theta\omega_0}\tau_{e_j} f.
 \tag{DC28}
$$

Proof. Let $A_j^M$ be the event that all paths used in $\mathcal P_0^M$ start with $e_j$. These events increase and their union is $A_j$ up to a null set by path convergence. For large $M$ all endpoints dominate $e_j$. On $A_j^M$ the lists for the two roots differ precisely by prefixing the root and first step. The level intervals agree above the root, so the two finite-$M$ data sets, including $\omega_0$ on the successor side, determine one another on $A_j^M$.

For a bounded real function measurable on the successor side in the claim, multiply it by $\mathbf1_{A_j^M}$. This gives a $\mathcal P_0^M$-measurable variable, by reading the suffix data on that event and using zero elsewhere. Take the limit to obtain a $\mathcal P_0$-measurable variable. For the reverse inclusion take a bounded $\mathcal P_0$-measurable variable, and at each sufficiently large $M$ evaluate its bounded data representation after adjoining the first step and root weight to the successor data. This is a variable in $\sigma(\omega_0)\vee\mathcal P_{e_j}^M$ agreeing with the initial variable on $A_j^M$. The limsup agrees on $A_j$ and lies in $\bigcap_M(\sigma(\omega_0)\vee\mathcal P_{e_j}^M)$. This intersection equals $\sigma(\omega_0)\vee\mathcal P_{e_j}$ modulo null sets by independence of $\omega_0$ from the successor data. To see this, on bounded products of a function of the weight and one of the largest successor data, the conditional expectations factor, and reverse martingale convergence applies to the second factor. Approximation by sums of products proves equality of the projections. This proves the trace statement. For (DC28) use the first inclusion and recovery.

## A monotone coupling off the middle path

Write $\pi_x$ for the recovering path from $x$ and $\omega$ for the original field.

**Proposition 12.** Proved at author level. For each fixed root $x$, on an enlargement one can construct an i.i.d. uniform field $\eta$, independent of $\mathcal P_x$, such that simultaneously for all sites $z$,
$$
 \eta_z\geq\omega_z\quad\text{if }z\notin\pi_x,\qquad
 \mathbb E|\eta_z-\omega_z|=\mathbb E[\omega_z^2\mathbf1_{\{z\in\pi_x\}}].
 \tag{DC29}
$$
Consequently the total expected absolute change summed over any antidiagonal is at most one. In particular the bound applied to a union of sites outside a fixed cone does not require a count of all sites there.

Proof. Step 1, proved. Fix a site $z$, a finite set $F$ of other sites, and a threshold $0\leq b\leq1$. For a finite target list from $x$ use the sigma algebra of its paths and interval weights, enlarged by the weights on $F$. Outside the revealed intervals the conditional probability of $\omega_z\leq b$ is at least $b$. More precisely this holds on the event that $z$ is outside the intervals. Indeed after fixing any possible finite list of paths and conditioning on the weights in the intervals and on $F$, the remaining product law is restricted by the maximizing inequalities. These inequalities are decreasing in each remaining weight since none occurs on a prescribed path. For each fixed setting of the other remaining weights, the allowed values of $\omega_z$ form a lower interval. Equivalently, integrating over the others gives a nonincreasing density on $[0,1]$ after normalization. The resulting lower-tail probability is at least $b$. This argument only needs the finitely many variables in the finite path comparisons and in $F\cup\{z\}$.

Exhaust $T_M$ by finite lists. Forward martingale convergence gives the same lower bound given $\mathcal P_x^M\vee\sigma(\omega_y:y\in F)$ on the event of being outside its full intervals. Then let $M\to\infty$. The intervals at the level of $z$ eventually agree with the path, or are absent if it is below $x$. By reverse martingale convergence the inequality holds on $\{z\notin\pi_x\}$ given the intersection of the enlarged sigma algebras. Finally condition down to the possibly smaller $\mathcal P_x\vee\sigma(\omega_y:y\in F)$, using that this event is $\mathcal P_x$-measurable. This last step avoids any interchange between intersection and adjoining $F$. Using a countable dense set of thresholds gives the assertion simultaneously at all thresholds by right continuity.

Step 2, proved. Enumerate the lattice sites in a sequence without repetition. At site $z$ let $C_z$ be the conditional distribution function of $\omega_z$ given $\mathcal P_x$ and the earlier weights in this enumeration. With additional independent uniforms $U_z$, independent of the original field, put
$$
 \eta_z=C_z(\omega_z-)+U_z(C_z(\omega_z)-C_z(\omega_z-)).
$$
The conditional rank is uniform even with atoms. Indeed for each conditional law its distribution function maps its atom intervals to disjoint intervals on the uniform probability scale, and the displayed rule fills each such interval uniformly. Equivalently, for a uniform $U$ and the generalized inverse $C^{-1}(U)$, the conditional law of $U$ given that inverse is uniform on the corresponding interval, with singleton intervals interpreted as point masses. Conditioning also on earlier $U_y$ changes nothing. Induction over the enumeration gives the product law independent of $\mathcal P_x$. Off the path $C_z(b)\geq b$ gives $C_z(\omega_z-)\geq\omega_z$, and on the path $\omega_z$ is known, so $\eta_z=U_z$ there.

The two coordinates $\eta_z,\omega_z$ have the same mean. Since only path sites can have $\omega_z>\eta_z$, we get
$$
 \mathbb E|\eta_z-\omega_z|
 =2\mathbb E(\omega_z-\eta_z)^+
 =2\mathbb E\left[\mathbf1_{\{z\in\pi_x\}}
                     \int_0^{\omega_z}(\omega_z-a)\,da\right].
$$
This proves (DC29), and each antidiagonal contains at most one site of $\pi_x$.

**Proposition 13.** Proved at author level. Suppose that $D$ is a deterministic set of sites. Put $p=\mathbb P(\pi_x\cap D\ne\varnothing)$. For bounded $F$ depending on weights in $D$,
$$
 \|\mathbb E[F\mid\mathcal P_x]-\mathbb E F\|_1\leq4\|F\|_\infty p.
 \tag{DC30}
$$
For $F$ with coordinate Lipschitz constants $c_z$ and depending only on a finite set of sites we also have
$$
 \|\mathbb E[F\mid\mathcal P_x]-\mathbb E F\|_1
   \leq\sum_z c_z\mathbb E[\omega_z^2\mathbf1_{\{z\in\pi_x\}}].
 \tag{DC31}
$$
For any fixed $F\in L^p(\mathcal P_0)$ with $1\leq p<\infty$, $\mathbb E F=0$, and any fixed nonzero $d$ with $0\preceq d$,
$$
 \| (P_d^0)^n F\|_p+\|(P_{-d}^0)^n F\|_p\longrightarrow0.
 \tag{DC32}
$$
There is no claimed rate on the space in (DC32).

Proof. For a finite subset $D_0\subset D$ resample those weights independently. On the event that both the original and the resampled recovering paths from $x$ avoid $D_0$, the data in $\mathcal P_x^M$ coincide for all sufficiently large $M$. Indeed, by convergence on finite levels all their finite optimizing paths to the same targets avoid $D_0$ and the intervals at the levels of $D_0$ avoid those sites too. Since each path has the same weight in both configurations, uniqueness gives the same optimizer for every target of the list. Thus any fixed $\mathcal P_x$-measurable variable agrees in both configurations on that event, by using its representations in each of the countably many data sets. If $Y$ is such a variable bounded by one, its resampled version differs on an event of probability at most $2p$. For $F$ depending on $D_0$ the resampled $Y$ is independent of the original $F$. Hence $|\operatorname{Cov}(Y,F)|\leq4\|F\|_\infty p$. Approximation by bounded finite-coordinate conditional expectations gives the bound on all of $D$, and taking the supremum over $Y$ gives (DC30). For (DC31) use the independent field $\eta$ in Proposition 12 and bound $|F(\omega)-F(\eta)|$ by the coordinate sum.

Finally $(P_d^0)^n F=\mathbb E[\tau_{nd}F\mid\mathcal P_0]$ by Theorem 10. The same identity for $-d$ follows by adjoints, and both extend to the stated $L^p$ spaces by truncation. For a bounded cylinder $F$ in the entire environment, the translated support in either direction can be reached by a recovering path from 0 only with probability $O_A(n^{-A})$ for each $A>0$. If both coordinates of $d$ are nonzero, one of the translated coordinates is eventually negative. On the axes use (DC12) and a union bound over the fixed support. Thus (DC30) and boundedness give convergence in $L^p$ of the conditional expectations of the translates to the mean. Approximate $F$ in $L^p$ by bounded cylinders and use contraction. Cylinder approximants need not belong to $\mathcal P_0$ because the last argument concerns the conditional expectation of a single translate.

First gap after (DC29). All the estimates on changes in ambient weights are localized at the path. The horizontal increment itself is a function of the infinite quadrant. Changing a distant region can change the optimizing choice even when the two neighboring paths in each configuration eventually meet. In particular (DC30) for cylinder functions provides no uniform power for a translated increment, and (DC32) alone gives no summable bound for the predictors in (DC25).

## Innovations when revealing states from southwest to northeast

Use $w=x-e_1$, $s=x-e_2$ and the sigma algebras
$$
 \mathcal D_x=\mathcal P_w\vee\mathcal P_s,\qquad
 \mathcal E_x=\bigvee_{y\notin x+\mathbb Z_+^2}\mathcal P_y.
$$
The states $\mathcal P_x$ need not be identified with the bare paths.

**Proposition 14.** Proved at author level. The following conditioning identities hold.
$$
 \mathbb E[F\mid\mathcal E_x]=\mathbb E[F\mid\mathcal D_x]
 \qquad(F\in L^1(\mathcal P_x\vee\mathcal D_x)).
 \tag{DC33}
$$
For the antidiagonal roots $x_i=(i,-i)$, $y_i=x_i-e_2$, the sigma algebras $\mathcal P_{x_i}$ are conditionally independent given $\mathcal Y=\bigvee_i\mathcal P_{y_i}$. Define
$$
 Z_x=B(x,s)-\mathbb E[B(x,s)\mid\mathcal D_x],\qquad
 \sigma_{\rm rev}^2=\mathbb E Z_0^2.
$$
Then $0<\sigma_{\rm rev}^2<\infty$ and the variables $Z_x$ are pairwise orthogonal. If $c,d$ are finitely supported coefficient sequences of sum zero and $h_z=B(z,0)$, write $F_c=\sum_i c_i h_{x_i}$. Then
$$
 \mathbb E\operatorname{Cov}(F_c,F_d\mid\mathcal Y)
    =\sigma_{\rm rev}^2\sum_i c_i d_i .
 \tag{DC34}
$$
The forward analogue, conditioning combinations of the heights at $y_i$ on all the $\mathcal P_{x_i}$, has constant $1/12$.

Proof. First, for every $z$ we have
$$
 \mathcal P_z\subset\sigma(\omega_z)\vee\mathcal P_{z+e_1}\vee\mathcal P_{z+e_2}.
 \tag{DC35}
$$
The choice is determined by the sign of $B(z+e_1,z+e_2)$, measurable on the two successor states. The trace assertion in Proposition 11 then gives (DC35). Take $x=0$ and let $\mathcal L=\bigvee_{v\preceq w}\mathcal P_v$, $\mathcal R=\bigvee_{v\succeq s}\mathcal P_v$. Theorem 10 at $w$ and then $s$ gives, for $F\in L^1(\mathcal P_0)$,
$$
 \mathbb E[F\mid\mathcal L\vee\mathcal R]
 =\mathbb E[F\mid\mathcal P_w\vee\mathcal R]
 =\mathbb E[F\mid\mathcal D_0].
$$
The roots in $\mathcal E_0$ missing from $\mathcal L,\mathcal R$ have both coordinates strictly negative. By (DC35) their states are measurable from $\mathcal L,\mathcal R$ and the weights with both coordinates strictly negative, recursively up to the two axes. Those weights are independent of the other three data sets $\mathcal L,\mathcal R,\mathcal P_0$, which see only northeast quadrants of their roots. This proves (DC33) for $F\in L^1(\mathcal P_0)$ and the general form follows by adjoining $\mathcal D_0$ and translating.

For $x=x_i$ all $\mathcal P_{x_j}$ with $j\ne i$ and all $\mathcal P_{y_j}$ occur in $\mathcal E_x$, and $\mathcal D_x\subset\mathcal Y$. Thus (DC33) and the tower property give the asserted conditional independence by factoring finite products one index at a time. The same argument gives $\mathbb E[Z_x\mid\mathcal E_x]=0$. For two distinct sites choose one maximal in the coordinatewise order among the two. Then the other's $Z$ is measurable in the exterior sigma algebra of this one, proving orthogonality.

To see strict positivity, call the state at 0 hidden if neither $\pi_w$ nor $\pi_s$ starts by going to 0. Write $D_i=B(x_i,x_{i+1})$. The hidden event is $D_{-1}>0>D_0$ since $D_i$ is the difference of the horizontal and vertical increments at $y_i$. Each sign has positive probability by recovery and the strict inequalities for the two means in 01. The antidiagonal sequence is ergodic as a factor of the product shift. If positive followed by negative had zero probability, stationarity would give the same for negative followed by positive. There are no ties, so the signs would be constant in space and hence deterministic, a contradiction.

Condition on all weights except $\omega_0$. For this paragraph measure heights relative to $(1,1)$, so the two neighbors $x_{-1},x_1$ and both successors of 0 have heights independent of $\omega_0$. The height at 0 is $\omega_0$ plus the larger successor height. The hidden event is exactly that this height lies below both neighbor heights. Thus on that event the conditional law of $\omega_0$ given the other weights and the event is uniform on a nonempty initial interval of positive length almost surely. On the hidden event the two predecessor states are readable from the other weights alone by Proposition 11, because their chosen successors are the two outer neighbors. Also $h_s$ relative to the same reference is then fixed by the other weights. So $B(0,s)$ and $\omega_0$ have positive conditional variance there, even with that extra information. It follows that both $\mathbb E\operatorname{Var}(B(0,s)\mid\mathcal D_0)$ and $\mathbb E\operatorname{Var}(\omega_0\mid\mathcal D_0)$ are strictly positive. Finiteness follows from 01. Outside the hidden event $\mathcal D_0$ already determines the missing state on the relevant trace, by Proposition 11.

Finally $h_{x_i}-h_{y_i}=B(x_i,y_i)$ and the zero-sum combination of the $h_{y_i}$ is $\mathcal Y$-measurable by coalescence. By (DC33) the residual of $F_c$ after conditioning is thus $\sum_i c_i Z_{x_i}$. Orthogonality gives (DC34). In the forward direction use $h_{y_i}=\max(h_{x_i},h_{x_{i+1}})+\omega_{y_i}$, where the new weights are independent of the upper states. The zero-sum assumption again cancels the reference.

**Theorem 15.** Proved at author level. Use $x=0$. For level $n\geq0$ write $L_n,R_n$ for the horizontal coordinates at that level of the paths $\pi_w,\pi_s$, respectively, and put
$$
 \mathcal I_n=\{(j,n-j):L_n<j<R_n\}.
$$
Suppose $Z$ is bounded, measurable on $\mathcal P_0\vee\mathcal D_0$ and $\mathbb E[Z\mid\mathcal D_0]=0$. For bounded $F_z\in\mathcal P_z$ at level $n$,
$$
 \mathbb E[Z F_z]=\mathbb E[Z F_z\mathbf1_{\{z\in\mathcal I_n\}}],\qquad
 \sum_{z_1+z_2=n}|\mathbb E[Z F_z]|
   \leq \|Z\|_\infty\sup_z\|F_z\|_\infty .
 \tag{DC36}
$$
The first identity holds also for $Z=Z_0$ and bounded $F_z$. The intervals $\mathcal I_n$ are empty after the predecessor paths meet, which occurs almost surely. Their expected cardinalities are at most one at every level. For a single tested site on either positive coordinate axis the right side of the first identity is $O(\exp(-c n^{1/10}))$ for uniformly bounded tests and bounded $Z$.

Proof. First take $z=(j,n-j)$ and work on $\{j>R_n\}$. We need a variant of (DC26) because $z$ may be northeast of $s$ in the usual coordinate order. On this event $\mathcal P_z$ lies on the right side of the path from $s$ in the following conditional sense:
$$
 \mathbf1_{\{j>R_n\}}\mathbb E[F_z Y\mid\mathcal P_s]
 =\mathbf1_{\{j>R_n\}}\mathbb E[F_z\mid\mathcal P_s]
                              \mathbb E[Y\mid\mathcal P_s]
 \quad (Y\in L^\infty(\mathcal P_w\vee\mathcal P_0\vee\mathcal P_s)).
 \tag{DC37}
$$
Indeed use finite lists of common targets in $T_M$, with $M$ sufficiently large. Restrict first to the event that at level $n$ all listed paths from $s$ lie strictly to the left of $z$. This is an event of the revealed data from $s$. From that level onward the path from $z$ to each listed target lies weakly to the right of the matching path from $s$, by uniqueness and ordering. Hence its paths and all its interval weights are obtained from the revealed data and right weights alone, whereas the $w,0$ data use only the revealed and left weights as in Theorem 10. Thus (DC37) holds for finite data with that event. As the lists increase to $T_M$, the events decrease to the corresponding full-list event. The conditional expectation identity passes to the limit for fixed finite-data tests by martingale convergence and boundedness, and hence for all tests on the corresponding sigma algebras at $M$. As $M\to\infty$ the events increase to $\{j>R_n\}$ up to null sets by convergence on that level. Apply reverse martingale convergence to the fixed tail tests. This proves (DC37). On $\{j=R_n\}$ the state at $z$ itself can be read from $\mathcal P_s$ by repeated use of Proposition 11 on the prescribed path to level $n$.

Consequently $\mathbb E[ZF_z\mathbf1_{\{j\geq R_n\}}]=0$, since $\mathbb E[Z\mid\mathcal P_s]=0$. The reflected argument at the path from $w$ gives zero on $\{j\leq L_n\}$. Their intersection has $j=L_n=R_n$ by ordering and contributes zero as well, since that event and the state at $z$ on it are readable from $\mathcal D_0$. This proves the first identity. Truncated approximation in (DC37) extends it to integrable $Z$ with the same conditional-mean property.

By ordering $R_n\geq L_n$, and their expectations differ by exactly one by translation invariance at the equal starting levels. Thus $\mathbb E|\mathcal I_n|\leq\mathbb E(R_n-L_n)=1$, proving the sum bound. If $(n,0)$ lies in the open interval, the path from $s$ must have taken $n+1$ consecutive horizontal steps, since its horizontal coordinate cannot exceed $n+1$. If $(0,n)$ lies there, the path from $w$ must have taken $n+1$ consecutive vertical steps. Apply (M1) of 01.

**Corollary 16.** Proved at author level. Let $C_x$ denote the conditional distribution function of $\omega_x$ given $\mathcal D_x$ and take extra independent uniforms $U_x$. The centered ranks
$$
 T_x=C_x(\omega_x-)+U_x(C_x(\omega_x)-C_x(\omega_x-))-1/2
 \tag{DC38}
$$
are i.i.d. uniform on $[-1/2,1/2]$. They are independent of the respective $\mathcal E_x$ and $\mathbb E[T_0\omega_0]>0$. In (DC36) one may take $Z=T_0$.

Proof. By (DC33) this is the randomized conditional rank given $\mathcal E_x$, so it has the stated law independently of that exterior. For finitely many sites take a maximal one in the coordinatewise order. All other ranks are measurable in the exterior there with the addition of their independent uniforms. Thus the rank at the maximal site is independent of the others. Remove that site and repeat. For the strict positivity, condition on $\mathcal D_0$. If $U$ is uniform and $Q$ is the generalized inverse of the conditional distribution, the conditional expectation is $\int_0^1(u-1/2)Q(u)\,du$. This is positive whenever the inverse is nonconstant almost everywhere, by comparing two independent copies. The positivity assertion about $\omega_0$ in Proposition 14 gives positive probability of such a conditional law. Finally condition out the extra uniform before applying (DC36).

First gap. The conditional covariance defect (DC34) is for a linear height combination under a single update. The conditional means after one step are nonlinear. The mass estimate in (DC36) is at a fixed level and does not give a summable error over levels. Neither result bounds the negative part of (DC25) with the desired exponent.

## Revealing a horizontal row from below

The [visible sites note](revealed.md) gives an exact reverse martingale representation on the target row. Knowing all lower weights and the paths from depth $r$ reveals the entrance sites and their states on that row. Consecutive entrance sites cut the unknown states into conditionally independent intervals with separate upper bounds on the intermediate heights. In revealing depth $r-1$, a given interval supplies no random datum beyond the absence of a new site if none appears. The resulting representation (VC4) has contributions to the adjacent covariance only from the interval containing the junction. Each terminal site is newly visible once by (VC6). The missing estimate is the signed bound stated after (VC6).

## A signed bound after conditioning on a common slab

[Theorem 1 in diagonal.md](diagonal.md) gives (DT2)–(DT4) and (DT11), an author estimate under the two-sided first moment hypothesis (DT1). The negative part of the conditional covariance of the threshold indicators, integrated over all thresholds, costs at most $C_\epsilon K(T^{2/3}/K)^{-3/2+\epsilon}$ when $K\leq w_T$ at a two-sided quadratic contact with exponent $1/2$ in (DT1). This uses the signed order in (MV53), allowing both signs of the copy differences but no absolute value on their product. The assumption (DT1), the upper quadratic contact and the remaining predictor covariance bound remain open at the selected $t_*$.

## A bound before compensation in the stopped formula

[Theorem 2 in inner.md](inner.md) gives (CT1)–(CT3) under the same hypothesis (DT1), for the horizontal $b_s^{\rm in}$ of [the stopped covariance formula](../diffusivity/stop.md). At fixed $h$ rows from the translated terminal the set of common starts with both paths through that terminal is an interval. When its width is at most $2K-1$ the killing estimate in the proof of (MV53) charges its visits to a drop in survival probability. Translation of the terminal sums the row contributions without a loss for the number of columns.

[Theorem 3 in sides.md](sides.md) and [Theorem 4 in double.md](double.md) give (CT4)–(CT18), also conditional author estimates. The probability of a fixed terminal being used from level $-T$ in each of two copies with a common lower slab and independent upper fields is at most $C w_T^{-1-\zeta}$ for some $\zeta>0$. In the proof one side out of two ordinary competitors to a common terminal must meet the central recovering ray. This forces a large increment without conditioning on the continuation of that ray. Comparing at separated scales then gives a bound on the second upper profile conditional on the common lower environment. The exponent has no useful numerical lower bound yet. Even at a two-sided contact the full early cost in (ST7) remains uncontrolled.


## At the selected $t_*$ without a stationary moment hypothesis

The [sector estimate (CS2)](sectors.md) compares increments at distance $2^j$ to increments at labels shifted by a multiple of $\Lambda_a(2^j)/2^j$. The comparison paths lie between deterministic median paths with probability of failure decreasing faster than exponentially in the number of included scales. This bounds the frequency of large positive $S_a$ at both ends of a centered interval on any prescribed family satisfying (CS1). It uses the actual width scale of [20](../../results/20-profile/STATUS.md) and a change to the separating curve of (MV61).

[Theorem 6, (CS11)](records.md) bounds the probability of no large side competitor over a positive fraction of record scales at the selected uniform direction. It uses the negative event over an interval from (NL6), then connects the side starts to a point in the middle of the cheap displacements of the final slab. [Theorem 7, (CS19)](fixed.md) applies these two bounds to obtain a power saving for the probability of a terminal used in both fields over a shared slab, relative to one-field occupancy. This yields the improvement (CS20) of the earlier (ST3).

The stronger [Theorem 8, (CS29)](marked.md) gives
$$
 \sum_{s\ge T}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 \le C K^{2-\eta}\Lambda_a(K)^2 T^{-\zeta/2}p_T
 \qquad(T>K)
$$
for some $\eta,\zeta>0$. Here $p_T$ is the probability that two adjacent antidiagonal paths remain distinct after $T$ steps. The proof uses the local mark from 17–18 in a score on thin descendant intervals. It applies at $t_*$ without the interval assumption (DT1) and does not need the old logarithmic tail proof (TC5). These are all author proofs awaiting the lead's check. This still leaves the favorable terms against the adverse cost at earlier levels in (ST7), and therefore (B4), open. See [my checks](fixed-check.md).


## Charging the two opposite signs at the same threshold

[Theorem 11, (CS46)](cells.md) gives the following estimate at $t_*$ without a moment hypothesis. For $s>K$ compare two copies with independent continuations of the common levels below $s$, and let $D_K(s)$ be the maximum over $m,n\le K$ of the negative part of the product of the two changes of the horizontal sums on $[-m,0)$ and $[0,n)$. Then
$$
 \frac1T\sum_{s=T}^{2T-1}\mathbb E D_K(s)
 \le C \frac{K^{2-\eta}\Lambda_a(K)^3}{T}
 p_T\Lambda_a(\lceil1/p_T\rceil)\log^B(2T),
 \qquad T>K .
$$
This controls the signed loss for both original sums and integrated threshold tests at a single common cut for all these lengths. At a peak of the height difference the smaller drop is the measure of shifts making the center choose the first field and both exterior starts the second. A cell about the first terminal excludes both other terminals. Each of its possible left endpoints gives a narrow interval to which the score of (CS35) applies. The first unresolved estimate remains the sign in the predictor covariance.

Under two-sided first absolute moments of order $n^\alpha$ at just $a$, [Theorem 12, (CS57)](cell-width.md) improves that average to
$$
 C_\epsilon T^\epsilon K^{1+\alpha} w_T^{\alpha-1}M(K)/T .
$$
Here $M(K)$ is the first dyadic height of width at least $K$. For $\alpha=1/2$ with upper and lower quadratic bounds at the contact, this is $C_\epsilon K^3 T^{-4/3+\epsilon}$. Neither extra assumption is established.

[Theorem 10, (CS40)](ranks.md) applies the marked score to nearby ordered ranks at the selected middle label. It gives an upper bound proportional to their exact meeting intensity times $K^{1-\eta}(\Lambda(K)+d K)^2$ and logarithms per possible initial column, for shifts bounded by $d$. This is an alternative to the crossing argument under an interval hypothesis in (DT6).

For ordinary maxima [Theorem 9, (CS38)](amplify.md) gives a logarithmic lower bound for the ratio of costs at larger widths starting at any record in (CS37). It uses (IGQ2) only to find a positive ordinary score with positive probability. When a whole range of preceding costs has grown increasingly slowly, (CS37) may fail throughout the range. I have not obtained a power comparison for arbitrary widths. All these author proofs are pending the lead's review. See [my checks of these arguments](cells-check.md).

