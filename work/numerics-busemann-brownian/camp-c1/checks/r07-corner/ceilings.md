# Heights under upper bounds and conditioning on the path geometry

Use the uniform law and the selected direction in [01](../../results/01-moments/proof.md). The target is (DC1) in [the corner report](REPORT.md). We obtain a sign after conditioning on the geometry of the middle path, allowing a residual tail of upper weights. This sign is nonpositive. It identifies a term in the lower bound that needs a size estimate or cancellation. Statements below are author claims.

## A finite graph

Let a finite directed acyclic graph have a set $D$ of interior vertices and a set $E$ of terminal vertices. Every interior vertex has a successor and every terminal is a sink. Given fixed $b=(b_z:z\in E)$, set $X_z=b_z$ on $E$ and recursively
$$
 X_z=W_z+\max_{u:z\to u}X_u\qquad(z\in D),
$$
where $W_z$ are independent uniform $[0,1]$ variables. For ceilings $t=(t_z:z\in D)$ let
$$
 Z(t,b)=\mathbb P(X_z\le t_z\text{ for every }z\in D).
$$
A nonnegative function $f$ of several real arguments is log-supermodular here if $f(x\wedge y)f(x\vee y)\ge f(x)f(y)$ for every $x,y$, using coordinatewise minimum and maximum. We include functions that vanish.

We will use two elementary facts. A product of such functions is log-supermodular, with any repetitions, identifications and shifts by constants in the arguments. Integration over some of the real coordinates preserves log-supermodularity for finite nonnegative integrals. To verify the second fact for one coordinate, fix $x,y$ for the remaining coordinates. Write
$$
 a(u)=f(x,u),\quad b'(u)=f(y,u),\quad
 c(u)=f(x\wedge y,u),\quad d(u)=f(x\vee y,u).
$$
For $u<v$ the products $A=a(u)b'(v)$ and $B=a(v)b'(u)$ are at most $C=c(u)d(v)$, and $AB\le Cc(v)d(u)$ by applying the inequality at $u,v$ separately. If $C>0$, expand $(C-A)(C-B)\ge0$ and divide by $C$ to see that $A+B\le C+c(v)d(u)$. This holds also if $C=0$. Integrate over $u<v$. Iteration gives the claim for finitely many coordinates whenever the intermediate integrals are finite. In the applications all integrations at fixed parameters can be restricted to bounded intervals.

**Lemma 1.** Proved. The function $Z(t,b)$ is log-supermodular jointly in $(t,b)$. It is increasing in $t$ in the non-strict sense.

Proof. Eliminate one interior source $i$ of the graph. A source exists if the interior is nonempty, since terminals have no successors. For its weight write $u=t_i-W_i$. Conditional on this weight the event at $i$ imposes upper bounds $u$ on each successor. For a successor in $D$ replace its ceiling by $\min(t_z,u)$, giving the reduced ceiling vector $t'$. For a successor in $E$ use a separate factor. With $Z'$ the corresponding function on the reduced graph,
$$
 Z(t,b)=\int_{\mathbb R}\mathbf1_{\{0\le t_i-u\le1\}}\,
      \prod_{z\in E:\,i\to z}\mathbf1_{\{b_z\le u\}}\, Z'(t',b)\,du .
 \tag{CE1}
$$
The indicators are log-supermodular since each support is closed under simultaneous minima and maxima. The map $(t,b,u)\mapsto(t',b)$ preserves meets and sends joins to vectors above the joins of the two images. The possible extra increase is only in ceilings. Thus the induction hypothesis and monotonicity in ceilings make the last factor log-supermodular as well. Integration and induction from the empty interior prove the claim. Monotonicity is immediate from the definition.

**Corollary 2.** Proved. On the set $Z(t,b)>0$, condition on all the stated upper bounds. Then the conditional distribution function of any one $X_i$ is nonincreasing when any of the ceilings or any of the terminal values increase, with other arguments fixed. For ordered pairs of parameter vectors in the positive set the same conclusion holds even if an intermediate vector is outside that set. In particular the conditional mean $m_i(t,b)$ is nondecreasing for the joint coordinatewise order and satisfies
$$
 |m_i(t,b)-m_i(\tilde t,\tilde b)|
 \le \|(t,b)-(\tilde t,\tilde b)\|_\infty .
 \tag{CE2}
$$
Any two individual heights under the conditioning have nonnegative covariance. These conclusions allow missing upper bounds, fixed in both parameter configurations.

Proof. The numerator of the conditional distribution function at $s$ is $Z$ with $t_i$ replaced by $\min(t_i,s)$, a log-supermodular function of $(t,b,s)$ by the same meet and join argument. Compare two ordered parameter vectors, using the smaller one with a high enough $s'$ that its numerator is its denominator and the larger one with $s\le s'$. The lattice inequality gives the claimed ordering. The statement is trivial at terminal vertices. Increasing all finite parameters by $\delta$ translates all conditional heights by $\delta$, so comparison with such translates gives (CE2). Missing upper bounds may be replaced by common sufficiently large finite values and then removed. For a pair of interior vertices, apply the lattice inequality to the two individual tightenings of the original ceilings. The conditional probability of both lower events is at least the product of the two conditional probabilities. Integrate the difference over the two thresholds, using boundedness of the heights for fixed terminal data. This gives the covariance assertion.

For example, the convex set of allowed weights in [the hidden interval construction](revealed.md), Lemma 5, is given by upper ceilings on the interior heights with terminals on $\Gamma$. At a boundary vertex with a successor in $D$, require that successor's height to be at most the prescribed height of the chosen successor. Substituting (VC8) gives exactly (VC7). The observations (VC3) are additional upper bounds. Hence in Theorem 7 there the conditional covariance of any two $h_j-h_a$ in the same gap is nonnegative. The mixed signs of the adjacent differences prevent a direct use of this statement in (VC4).

## A conditional sign at a middle path

Let $\pi$ be the recovering path from 0, with $\pi_i$ at level $i$, where the level of $z$ is $z_1+z_2$. Write
$$
 \mathcal A_K=\sigma(\pi_0,\ldots,\pi_K)\vee
       \sigma(\omega_z:z_1+z_2\ge K),\qquad
 \mathcal A=\bigcap_{K\ge1}\mathcal A_K .
 \tag{CE3}
$$
Use completed sigma algebras. These decrease since the next steps from $\pi_K$ are read from the upper weights by recovery and the point-to-point limits in 01. In particular $\mathcal A$ contains the whole path geometry. We make no identification of the intersection with that geometry alone.

**Theorem 3.** Proved. For every $m,n\ge1$, each $K>n$ and also the intersection in (CE3), one has
$$
 \operatorname{Cov}(H^-_m,H_n\mid\mathcal A_K)\le0,\qquad
 \operatorname{Cov}(H^-_m,H_n\mid\mathcal A)\le0 .
 \tag{CE4}
$$
Here $H^-_m=B(-me_1,0)$ and $H_n=B(0,ne_1)$.

Proof. Fix the upper weights and a prescribed prefix $p=(p_0,\ldots,p_K)$ from 0. Consider the finite set of reachable vertices up to level $K$ from the three starts $-me_1,0,ne_1$. On the proposed path put
$$
 \beta_0=0,\qquad \beta_i=-\sum_{j=0}^{i-1}\omega_{p_j}
      \quad(1\le i\le K).
$$
The vector $(\beta_1,\ldots,\beta_K)$ before restricting to the prefix event has density
$$
 \prod_{i=0}^{K-1}\mathbf1_{\{0\le\beta_i-\beta_{i+1}\le1\}} .
 \tag{CE5}
$$
The change of variables is triangular of absolute determinant one.

Take the vertices of the path and the reachable vertices at level $K$ as terminals. Give $p_i$ the value $\beta_i$ and a vertex $v$ at level $K$ the value $\beta_K+B(v,p_K)$. They agree at $p_K$. For all other vertices below level $K$ compute the heights recursively as in the finite graph. These vertices split into two disjoint sets, left and right of the prescribed path. At a nonnegative level compare the first coordinate with that of the prescribed path at the level. At negative levels all the reachable vertices are on the left since only $-me_1$ can reach them and their second coordinate is nonnegative. Before reaching the path or level $K$ no edge goes between the two sides, by the zero-or-one step rule.

The prefix event is characterized by upper bounds. At each $p_i$ with $i<K$ its unchosen successor must have height at most $\beta_{i+1}$. This follows by backward induction from level $K$, first checking heights relative to $p_K$ and then translating by $\beta_K$. Ties in true recovery have probability zero, so using weak inequalities does not change the event modulo null sets. On this event the heights computed are exactly $B(v,0)$ at every tested vertex. If an unchosen successor is at level $K$, its test depends only on the upper weights. The other tests are upper bounds of the type in Lemma 1 with each finite ceiling equal to a path height. At a reachable vertex with several such bounds use their minimum.

Thus, given the prefix event and the upper weights, the density in (CE5) is multiplied by the two finite graph probabilities $Z$ for the separate sides and normalized. For each fixed prefix this description is needed only for upper weight configurations with positive conditional prefix probability. Each factor is log-supermodular in $\beta_1,\ldots,\beta_K$ by Lemma 1, the meet and join argument for ceilings, and the terminal values being individual coordinates plus constants. The density (CE5) is itself log-supermodular. Its support is a bounded subset of $[-K,0]^K$.

We recall directly why a probability density $f$ on this box satisfying the lattice inequality gives nonnegative covariance for bounded coordinatewise increasing tests on its positive set. Induct on the dimension, first conditioning on the last coordinate. The conditional law at a fixed value inherits the same inequality, so conditional covariances are nonnegative. Conditional means of increasing tests are increasing in the last coordinate. To see this assertion with zeros allowed, one may integrate out one coordinate at a time. At two ordered vectors $x\le y$ of remaining arguments with positive marginal densities, the conditional densities in the deleted coordinate obey $f(x,u)f(y,v)\ge f(x,v)f(y,u)$ for $u<v$. Integration across any threshold shows stochastic ordering, so a common quantile couples the two values in order on their respective positive sets almost surely. Consequently the one-coordinate integral of the increasing test, normalized by the current marginal, is increasing. Iterate, using the integration property of log-supermodularity. The final covariance of the two conditional means is nonnegative by the one-dimensional independent-copy identity. This completes the induction.

Given the upper weights, prefix and $\beta$, the two sides are independent because they use disjoint weights and separate tests. Their conditional means for $B(-me_1,0)$ and $B(ne_1,0)$ are nondecreasing in $\beta$ by Corollary 2. A start on the proposed path just has its prescribed value. Apply the density inequality to the two means. They are bounded at fixed upper data on the bounded set of path heights. It follows that the conditional covariance of these two heights given $\mathcal A_K$ is nonnegative. Reversing the sign of the second gives (CE4). Reverse martingale convergence in $L^2$ for the two heights and in $L^1$ for their product, justified by 01, gives the claim at the intersection.

## What remains

Put $U_m=\mathbb E[H^-_m\mid\mathcal A]$, $V_n=\mathbb E[H_n\mid\mathcal A]$ and $R_{m,n}=-\mathbb E\operatorname{Cov}(H^-_m,H_n\mid\mathcal A)$. Then
$$
 \operatorname{Cov}(H^-_m,H_n)=\operatorname{Cov}(U_m,V_n)-R_{m,n},
 \qquad R_{m,n}\ge0.
 \tag{CE6}
$$
The first gap is to estimate $R_{m,n}-\operatorname{Cov}(U_m,V_n)$ from above by $A(m+n)^\gamma$ with one $\gamma<1/4$ for all $m,n$. Neither (CE2) nor the conditional sign (CE4) proves that estimate.
