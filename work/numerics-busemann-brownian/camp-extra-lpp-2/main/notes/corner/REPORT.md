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
