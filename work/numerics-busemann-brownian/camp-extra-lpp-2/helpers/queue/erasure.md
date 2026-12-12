# Conditional entropy of one missing gap

Let the vertex weights be independent uniform on $[0,1]$, let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$, and let $B$ be the point-to-point Busemann limit in direction $(t_*,1-t_*)$. Use existence, recovery, additivity, the finite run estimate and the moments at the scope of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Write
$$
 Y_i^r=B((-i,r),(1-i,r)),\qquad J_i^r=B((-i,r),(-i,r+1)),\qquad W_i^r=\omega_{(-i,r)}\,.
$$
The index $i$ increases in queue time. Write $\mu_1=\mathbb E Y_0^0$, $\mu_2=\mathbb E J_0^0$. For an integer $m\geq1$ let $\mathcal E_m$ be the field of weights outside $[-m,0]\times[0,m-1]$ and $\mathcal G_m=\mathcal E_m\vee\sigma(Y_1^0,\ldots,Y_m^0)$. Write $h$ for differential entropy, $\mathsf I$ for mutual information, and use natural logarithms.

**Theorem 1.** Proved at author level using 01. There is a finite $C$ depending only on the law and the selected direction such that for every $m\geq1$
$$
 h(Y_0^0\mid\mathcal G_m)\geq -C-\tfrac12\log\log(2m)\,.
 \tag{QE1}
$$
In particular the same bound holds when the conditioning is reduced to all $Y_i^0$ with $i<0$ and $1\leq i\leq m$. Also, for a fixed $c>0$ depending only on the law and direction,
$$
 \mathbb E\operatorname{Var}(Y_0^0\mid \mathcal G_m)\geq \frac{c}{\log(2m)}\,.
 \tag{QE2}
$$

**Theorem 2.** Proved at author level using 01. For $j,k\geq1$ put
$$
 \alpha_j(k)=\mathsf I(Y_0^0\,;\,(Y_i^k)_{i\leq-j}\mid(Y_i^0)_{i<0})\,.
$$
For a possibly larger finite constant $C$ and every $m,k\geq1$,
$$
 \sum_{j=1}^m\alpha_j(k)\leq k(C+\tfrac12\log\log(2m))\,.
 \tag{QE3}
$$
Consequently for every bounded natural innovation $u$ of $(Y_i^0)_{i\leq0}$, defined by $\mathbb E[u\mid (Y_i^0)_{i<0}]=0$, we have
$$
 \sum_{j=1}^m\|\mathbb E[u\mid(Y_i^k)_{i\leq-j}]\|_2^2
 \leq 2\|u\|_\infty^2\, k(C+\tfrac12\log\log(2m))\,.
 \tag{QE4}
$$

The proof of Theorem 1 shifts all observed bottom heights together. This changes only the missing gap. At sites with weights near the ends of the allowed interval the shift is held constant across the site and its two successors. Independent uniforms make large connected sets of these constraints rare. Averaging over random connected sets gives a Lipschitz vector field whose divergence has a second moment of order $\log(2m)$ at fixed distance from the ends. A separate cutoff handles constraints that would join the bottom to a fixed side. The proof of Theorem 2 then applies (QE1) at each queue in a tandem. This replaces the logarithm in the innovation estimate [QI2](information.md) by a double logarithm.

## Proof of Theorem 1

**Step 1, proved.** Use coordinates $(i,r)$ for the original vertex $(-i,r)$. Set
$$
 D=\{0,\ldots,m\}\times\{0,\ldots,m-1\},\qquad
 E=(\{-1\}\times\{0,\ldots,m-1\})\cup(\{0,\ldots,m\}\times\{m\}),\qquad
 F=\{0,\ldots,m\}\times\{0\}\,.
$$
For $z=(i,r)$ in $D$ let $p(z)=(i-1,r)$, $q(z)=(i,r+1)$, and write $S_z=\{z,p(z),q(z)\}$. Define heights $H_{i,r}=B((-i,r),(1,m))$ on $D\cup E$. The boundary heights on $E$ are $\mathcal E_m$-measurable by the point-to-point representation. Recovery and additivity give
$$
 W_z=H_z-\max(H_{p(z)},H_{q(z)}),\qquad Y_i^0=H_{i,0}-H_{i-1,0}\quad(0\leq i\leq m)\,.
$$
Conditionally on the exterior, the height vector on $D$ therefore has density one on the set
$$
 \Omega=\{H\in\mathbb R^D:0\leq W_z(H)\leq1\text{ at every }z\in D\}\,.
$$
Indeed the change of variables is triangular with successive translations by processing $r$ from high to low and $i$ from low to high. The set is bounded for each fixed boundary vector. Splitting according to the larger successor at each site gives finitely many polyhedra, with ties irrelevant to volume. A tie between two fixed boundary values uses only one of the two coincident affine expressions.

**Step 2, proved.** For $v=(i,r)$ use the target shift
$$
 \tau(v)=\frac{(m-r)(i+1)}{m(i+1+r)}
$$
on $D\cup E$, setting $\tau(-1,0)=0$. This takes values in $[0,1]$, equals zero on $E$ and one on $F$. Set $d_z=1+i+r$ for $z=(i,r)\in D$. On $S_z$ the oscillation of $\tau$ is at most $C/d_z$, since decreasing $i$ or increasing $r$ by one changes the ratio $(i+1)/(i+1+r)$ by at most $2/d_z$ and $1/m\leq 2/d_z$. We have $\sum_{z\in D}d_z^{-2}\leq C\log(2m)$ by counting at most $d$ vertices with $d_z=d$.

Fix $0<\epsilon\leq\epsilon_0=2^{-12}$. For a real $w$ define $\chi_\epsilon(w)$ to be one if $\min(w,1-w)\leq\epsilon$, zero if $\min(w,1-w)\geq2\epsilon$, and linearly interpolated in between. Given the heights, open each $S_z$ independently with probability $\chi_\epsilon(W_z(H))$ and connect all three of its vertices when open. For each connected component use the following value at every vertex. Give it zero if it touches $E$, one if it touches $F$ and misses $E$, and otherwise the average of $\tau$ over the component. Isolated vertices count as components. Let $\theta_v(H)$ be the expectation of the value at $v$ over this auxiliary random graph. The values at $E$ are fixed at zero.

Separately let $c_\epsilon(H)$ be the conditional probability that no component joins $E$ and $F$ for opening probabilities $\chi_{2\epsilon}(W_z(H))$. If the graph of all $S_z$ with $\chi_\epsilon(W_z)>0$ has such a connection, then $c_\epsilon=0$. In fact every one of these triples is certain to open in the enlarged graph. Consequently
$$
 X_v^\epsilon=c_\epsilon\theta_v,\qquad
 X_v^\epsilon=0\ \text{on }E,\qquad X_v^\epsilon=c_\epsilon\ \text{on }F\,.
 \tag{QE5}
$$
For every $z$ with $W_z\leq\epsilon$ or $W_z\geq1-\epsilon$ the three values of $\theta$ on $S_z$ agree. All functions defined here are globally Lipschitz in $H\in\mathbb R^D$, since the expectations are polynomials in finitely many Lipschitz opening probabilities. The cutoff $c_\epsilon$ increases to one as $\epsilon$ decreases to zero, almost surely under the product law.

**Step 3, proved.** We bound derivatives with respect to the free heights on $D$. All bounds of this step hold uniformly in the fixed exterior. Call a triple active if its enlarged opening probability $\chi_{2\epsilon}(W_z)$ is positive. Under the original law of the weights the active indicators are independent with probability $8\epsilon$. For active $z$ let $C_z$ be the union of vertices in the connected set of all active triples containing $S_z$, where triples are adjacent if they intersect. Set $C_z=\varnothing$ when $z$ is inactive. There are constants $C,c>0$ independent of all the parameters with
$$
 \mathbb P(|C_z|\geq l\mid\mathcal E_m)\leq C\epsilon e^{-cl}\qquad(l\geq1)\,.
 \tag{QE6}
$$
Indeed the graph on triple indices has degree at most eight, since adjacent indices have coordinate differences of at most one. Every connected set of $a$ indices containing $z$ can be recorded by a walk of length $2a-2$ on a spanning tree from $z$, so there are at most $8^{2a-2}$ choices. Sum $(8\epsilon)^a8^{2a-2}$ over $a\geq l/3$ using $512\epsilon_0<1$.

For a fixed $z$, the derivative of $\theta_v$ in the opening probability of $S_z$ equals the difference of its expectations with this triple forced open and forced closed. When the probability has nonzero derivative as a function of $H$, the index $z$ is active. Only vertices $v\in C_z$ can change and the difference is bounded by the oscillation of $\tau$ on $C_z$. Indeed the rules at a pinned component also choose values in the range of $\tau$ there. This oscillation is at most $C|C_z|/d_z$. For $|C_z|\geq d_z/8$ this follows from $0\leq\tau\leq1$. Otherwise successive neighboring vertices inside $C_z$ have $1+i+r$ within a factor two of $d_z$, so sum the oscillation estimate of Step 2 along a simple path. Each opening probability has nonzero partial derivatives at at most three vertices, each bounded by $1/\epsilon$. At each vertex at most three triples can contribute a derivative. Squaring and summing gives, for the squared Hilbert-Schmidt norm of the derivative,
$$
 \sum_{v,w\in D}|\partial_{H_w}\theta_v|^2
 \leq C\epsilon^{-2}\sum_{z\in D}|C_z|^3d_z^{-2}\quad\text{almost everywhere}\,.
$$
By (QE6) its conditional expectation given $\mathcal E_m$ is at most $C\epsilon^{-1}\log(2m)$.

The derivative of $c_\epsilon$ in the enlarged probability of a triple has absolute value at most one. A nonzero contribution to its height derivative requires that $C_z$ touch both $E$ and $F$. This forces $|C_z|\geq c d_z$. Indeed reaching the top and bottom requires diameter at least $m$, while reaching the side $i=-1$ and the bottom from $z$ requires diameter at least $\max(i+1,r)$. A connected set here has cardinality at least its diameter in the maximum norm. Thus by the triangle inequality, (QE6), and $|\theta_v|\leq1$,
$$
 \left\|\sum_{v\in D}\theta_v\partial_{H_v}c_\epsilon\right\|_{2\mid\mathcal E_m}
 \leq C\epsilon^{-1}\sum_{z\in D}\mathbb P(|C_z|\geq c d_z\mid\mathcal E_m)^{1/2}
 \leq C\epsilon^{-1/2}\,.
$$
The same count without square roots gives $\mathbb E[1-c_\epsilon\mid\mathcal E_m]\leq C\epsilon$.

**Step 4, proved.** We have the identity
$$
 \int_\Omega(\operatorname{div}\theta)^2\,dH
 =\int_\Omega\sum_{v,w\in D}\partial_{H_v}\theta_w\,\partial_{H_w}\theta_v\,dH\,.
 \tag{QE7}
$$
For a smooth field it follows by applying the divergence theorem to $(\operatorname{div}\theta)\theta-(D\theta)\theta$. On each external face of a polyhedral piece, where some $W_z$ is zero or one, the corresponding components $\theta_z,\theta_{p(z)},\theta_{q(z)}$ agree in a neighborhood by Step 2. The normal is parallel to the difference between the unit vectors of $z$ and its selected successor, using zero for a fixed successor. The field therefore has zero normal component in a neighborhood, and both terms in the boundary integral vanish. The internal face terms cancel. For the Lipschitz field above, mollify the globally defined field with arbitrarily small smooth compactly supported kernels of mass one. The equality of its three components persists on a narrower collar of each external face, since the functions $W_z$ are Lipschitz. The identity passes to the limit by $L^2$ convergence of first derivatives on the bounded domain. The right side of (QE7) is bounded by the integral of the squared Hilbert-Schmidt norm from Step 3. Applying the product rule to (QE5) now gives
$$
 \|\operatorname{div}X^\epsilon\|_{2\mid\mathcal E_m}
 \leq C\epsilon^{-1/2}\sqrt{\log(2m)}\,.
 \tag{QE8}
$$

For a bounded smooth test function $f$ of one variable with bounded derivative,
$$
 \mathbb E[c_\epsilon f'(Y_0^0)\mid\mathcal G_m]
 =-\mathbb E[(\operatorname{div}X^\epsilon)f(Y_0^0)\mid\mathcal G_m]\,.
 \tag{QE9}
$$
In fact the directional derivative in the direction $X^\epsilon$ of $Y_0^0$ is $c_\epsilon$, and that of every $Y_i^0$ for $1\leq i\leq m$ is zero by (QE5). Integrate the divergence of the product of the field with $f(Y_0^0)$ and an arbitrary bounded smooth function of $Y_1^0,\ldots,Y_m^0$ on $\Omega$ for each exterior. The boundary term is zero as in (QE7). The identity extends to every bounded measurable multiplier of $Y_1^0,\ldots,Y_m^0$ by approximation or uniqueness of finite measures.

**Step 5, proved.** Set $\epsilon_l=2^{-l}\epsilon_0$ for $l\geq0$, $c_l=c_{\epsilon_l}$ and $L_l=\operatorname{div}X^{\epsilon_l}$. Use $c_{-1}=L_{-1}=0$. Then $w_l=c_l-c_{l-1}\geq0$ and $\sum_l w_l=1$ almost surely. Given $\mathcal G_m$ the conditional law of $Y_0^0$ has a density, since conditionally on the exterior the bottom gaps together have a density by Step 1 and the change to bottom differences. Write $p_l$ for the density weighted by $w_l$, so that $\mathbb E[w_l\mathbf1_{\{Y_0^0\in A\}}\mid\mathcal G_m]=\int_A p_l(y)\,dy$ for Borel $A$. Let $p=\sum_l p_l$ and $a_l=\int p_l$. Subtract successive identities in (QE9) and take $f$ to be the primitive from $-\infty$ of a nonnegative smooth compactly supported density. Since $0\leq f\leq1$, this gives
$$
 \|p_l\|_\infty\leq C_l:=\mathbb E[|L_l-L_{l-1}|\mid\mathcal G_m]\,.
$$
It suffices to take a countable family of test densities approximating normalized indicators of bounded intervals with rational endpoints and then use Lebesgue differentiation.

Write $\bar a_l=\mathbb E a_l$. By Step 3 and (QE8), $\bar a_l\leq C2^{-l}$ and $\mathbb E C_l\leq C2^{l/2}\sqrt{\log(2m)}$ for all $l\geq0$. Convexity of $x\mapsto (x\log x)^+$ for $x\geq0$ and $p=\sum_l a_l(p_l/a_l)$ give
$$
 \mathbb E\int p\log p
 \leq\mathbb E\sum_l a_l\log\frac{1+C_l}{a_l}
 \leq\sum_l\bar a_l\log\frac{1+\mathbb E C_l}{\bar a_l}
 \leq C+\tfrac12\log\log(2m)\,.
$$
Zero masses make zero contributions. The middle estimate uses Jensen with the probability density $a_l/\bar a_l$ for each nonzero mean mass. The final estimate uses $\sum_l \bar a_l=1$, $\sum_l l\bar a_l<\infty$ and $\sum_l\bar a_l\log(1/\bar a_l)<\infty$, with uniform bounds from the geometric tail. The negative part of $p\log p$ has finite expected integral since $-p(y)\log p(y)\leq yp(y)+e^{-1-y}$ on $y\geq0$ and $Y_0^0$ has finite mean. This proves (QE1). Reduction of the conditioning increases differential entropy by nonnegativity of conditional mutual information. The earlier gaps are measurable in the exterior by the point-to-point representation. Finally the normal density entropy bound and Jensen give
$$
 h(Y_0^0\mid\mathcal G_m)\leq\tfrac12\log(2\pi e\,\mathbb E\operatorname{Var}(Y_0^0\mid\mathcal G_m))\,,
$$
proving (QE2).

## Proof of Theorem 2

**Step 1, proved.** For fixed $k$ define $\mathcal P_r$ for $0\leq r\leq k$ by the top past $(Y_i^k)_{i\leq0}$ and the weights $W_i^s$ with $i\leq0$ and $r\leq s<k$. The field $\mathcal P_r$ determines the past $(Y_i^r)_{i\leq0}$ by the queue restriction in [Q3](proof.md). Let $F_r=(Y_i^r)_{1\leq i\leq m}$. We claim
$$
 \mathsf I(\mathcal P_r\,;\, F_r)
 \leq \mathsf I(\mathcal P_{r+1}\,;\, F_{r+1})+ C+\tfrac12\log\log(2m)
 \qquad(0\leq r<k)\,.
 \tag{QE10}
$$
For brevity write $\mathcal P=\mathcal P_{r+1}$, $A=F_{r+1}$, $Y=F_r$, $R=J_0^r$. The queue recursion gives $R$ as a function of $\mathcal P$ and fresh past services $W_i^r$ with $i\leq0$. Those services are independent of $\mathcal P,A$, and
$$
 Y_i^r=W_i^r+(Y_i^{r+1}-J_{i-1}^r)^+,\qquad
 J_i^r=W_i^r+(J_{i-1}^r-Y_i^{r+1})^+\,.
$$
In particular $Y$ uses only $R,A$ and independent future services. Therefore
$$
 \begin{aligned}
 \mathsf I(\mathcal P_r\,;\,Y)
 &=\mathsf I(\mathcal P\,;\,Y)+\mathsf I(R\,;\,Y\mid\mathcal P)\\
 &\leq\mathsf I(\mathcal P\,;\,A)+\mathsf I(\mathcal P\,;\,R\mid A)+\mathsf I(R\,;\,Y\mid\mathcal P)\,.
 \end{aligned}
$$
The second term on the last line is bounded by $h(R)\leq\mu_2$, since $R$ given $\mathcal P,A$ contains the independent additive uniform $W_0^r$, so its conditional density is at most one. The entropy bound follows by comparison to the unit exponential density.

**Step 2, proved.** Write $A_i=Y_i^{r+1}$ and $A'=(A_2,\ldots,A_m)$, empty for $m=1$. By the displayed recursion, $Y$ is a function of $A_1-R,A'$ and fresh future services. Conditional on $\mathcal P$, the initial $R$ is independent of $A$. Thus
$$
 \begin{aligned}
 \mathsf I(R\,;\,Y\mid\mathcal P)
 &\leq\mathsf I(R\,;\,A_1-R,A'\mid\mathcal P)\\
 &=h(A_1-R\mid\mathcal P,A')-h(A_1\mid\mathcal P,A')\\
 &\leq C+\tfrac12\log\log(2m)\,.
 \end{aligned}
$$
The first entropy is bounded above by $\log 2+\mu_1+\mu_2$ by comparison to the density $e^{-|x|}/2$. It is nonnegative since $W_0^r$ is independent of the arrivals, the rest of the initial workload and $\mathcal P$. For the second entropy use (QE1) translated to the gap $A_1$ at row $r+1$. Its exterior contains $\mathcal P$, since the top past and all past services in that field lie in columns at least zero or are functions of weights there. The other observed gaps in (QE1) include $A'$. Hence (QE1) bounds this second entropy from below. This proves (QE10), with all mutual informations finite by starting from $\mathcal P_k$ where the joint conditional density of $F_k$ is at most one by the single-queue recursion.

**Step 3, proved.** Sum (QE10) and subtract $\mathsf I((Y_i^0)_{i\leq0}\,;\,F_0)=\mathsf I(\mathcal P_k\,;\,F_k)$ by stationarity. This gives
$$
 \begin{aligned}
 \sum_{j=1}^m\alpha_j(k)
 &=\mathsf I((Y_i^k)_{i\leq0}\,;\,F_0\mid(Y_i^0)_{i\leq0})\\
 &\leq \mathsf I(\mathcal P_0\,;\,F_0\mid(Y_i^0)_{i\leq0})
 \leq k(C+\tfrac12\log\log(2m))\,.
 \end{aligned}
$$
The first equality is the chain rule from left to right in chronological time and horizontal stationarity. The innovation estimate (QE4) follows by the total variation argument in [the proof of QI2, Step 4](information.md).

## What remains open

The estimates concern erasure and the conditional influence of a higher row on a natural innovation. They do not control the transfer of the entire centered current gap, which also has a component measurable in the earlier history. A uniform lower bound in (QE1) or a direct bound on that predictable component remains to be derived.
