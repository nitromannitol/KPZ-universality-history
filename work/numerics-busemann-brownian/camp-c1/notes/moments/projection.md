# Predicting one direction from the path state in another

Use the uniform model at two distinct fixed strict supporting labels $t,s$, as in [09, (L1)](../../results/09-labels/proof.md). Write $\pi_t(u)$ for the recovering path from $u$ and $\mathcal P^t_u$ for its state defined before [the corner report, (DC26)](../corner/REPORT.md). The proof uses the following feature of this state. When one weight is redrawn, every bounded function of the state is unchanged off the event that the original or new path visits that weight. This is the finite replacement argument in the proof of (DC30) there. In particular, it applies to the larger state, without having to identify it with just the path and its weights.

Take a nonempty finite set $E$ of lattice points, any constants $c_x$ for $x\in E$, and a lattice point $y$. For a real one-Lipschitz function $\Psi$ put
$$
 H=\Psi\left(\max_{x\in E}\{B_s(x,y)+c_x\}\right),\qquad
 N=2+\max_{z\in E\cup\{y\}} |z-u|_1 .
$$

**Theorem 17.** Author proof pending the lead's check. For every $1\leq p<\infty$ and $\epsilon>0$,
$$
 \|\mathbb E[H\mid\mathcal P^t_u]-\mathbb E H\|_p
 \leq C_{p,\epsilon,s,t} N^\epsilon .
 \tag{MP12}
$$
There is no restriction on the order of the starting points. For $u=0$, if $t<s$ and every point of $E\cup\{y\}$ lies on the horizontal ray $\{i e_1:i\geq r\}$ with $r\geq0$, then for each $A>0$,
$$
 \|\mathbb E[H\mid\mathcal P^t_0]-\mathbb E H\|_p
 \le C_{p,A,s,t}(1+r)^{-A}.
 \tag{MP13}
$$
The latter estimate also holds for $s<t$ with the ray $\{i e_1:i\leq-r\}$.

In [09, (L2)](../../results/09-labels/proof.md) both tests are Lipschitz in cocycle differences. Here one may use any measurable test of a full path state, provided it is controlled in the dual norm. The new issue is that the value of this test in a configuration missing a site may be large when changing just that site makes the path visit it. We count such possible visits by putting several increases into one field simultaneously and reverting them one by one.

## Proof

**Step 1. Simultaneous changes and an order of removal, author proof.** For a weight field $W$ let $W'$ be an independent copy. For any finite set of sites $D$ write $W^D$ for the field with the weights in $D$ replaced by the corresponding ones in $W'$, and write $W^z$ at a singleton. Work on the simultaneous probability-one event of path uniqueness, coalescence and the ordinary variational representation for all these countably many fields.

Suppose a nonempty finite set $D$ satisfies for every $z\in D$
$$
 z\notin\pi_t(u;W),\qquad z\in\pi_t(u;W^z).
 \tag{MP14}
$$
Then each change is an increase. Moreover $\pi_t(u;W^D)$ visits at least one site of $D$. To see this, use a terminal antidiagonal above every changed site and the starting point, with common terminal profile at $t$ in all the fields. The profile can be read above that antidiagonal and is identical after these finite changes, by the point-to-point limit. The maximizing value strictly increases under each separate change, since the old maximizing path avoids the site and the new one visits it uniquely. Thus every change is positive, so the value under all the changes together also increases strictly. This proves the assertion. The same holds for every nonempty subset of $D$. There is consequently an ordering of the sites in which each site lies on the path with all the still unreverted changes, just before that site is reverted.

**Step 2. Actual intersections for many fields, author proof.** Translate $u$ to zero. Take $\mathcal B=\{z:|z|_1\leq C_0 N\}$ with a sufficiently large fixed $C_0=C_0(s,t)$. Let $V$ be any product-law field, with arbitrary dependence on $W,W'$. Fix a positive integer $k$ and $0<\eta<1$. Except on an event of probability $O_{A,k,\eta}(N^{-A})$ for every $A>0$, one has simultaneously
$$
 \#\{\mathcal B\cap\pi_t(0;W^D)\cap\pi_s(x;V)\}\leq C N^\eta
 \quad\big(x\in E\cup\{y\},\ D\subseteq\mathcal B,\ |D|\leq k\big).
 \tag{MP15}
$$
Indeed if two paths have two common sites separated by at least $N^\eta$ steps in this ball, their suffixes from the first have the same displacement at a step between $N^\eta$ and $2C_0N$. One of the displacements is outside a fixed cone about its label, taking the two cones disjoint. By [09, (L1)](../../results/09-labels/proof.md) the probability at each fixed start, step and field is $O_B(N^{-\eta B})$ for any $B$. Take the union over the polynomially many sites, steps and possible $D$. Each $W^D$ at a deterministic $D$ has product law. No conditional estimate given either path is used. The same bound holds when $\pi_s(x;V)$ is replaced by a union $\Gamma(V)$ of the path from $y$ and one path with start chosen in $E$ as any function of $V$, with twice the constant. A path has only one vertex per level, giving the cardinality estimate from the separation estimate.

**Step 3. Counting single-site changes in an interpolation, author proof.** Fix a finite set $\Lambda$ and $0<\theta<1$. Independently at each $z\in\Lambda$ draw a flag $\sigma_z$ with probabilities $p_0=\theta$, $p_1=1-\theta$, independent of $W,W'$. Form $V$ by using $W_z$ at flag zero, $W'_z$ at flag one and $W'_z$ outside $\Lambda$. For $\alpha=0,1$ define
$$
 L_\alpha=\sum_{z\in\Lambda\cap\mathcal B}
     \mathbf1_{\{\sigma_z=\alpha,\ z\in\Gamma(V)\}}
     \mathbf1_{\{z\in\pi_t(0;W)\ \text{or}\ z\in\pi_t(0;W^z)\}} .
$$
We claim that for each integer $k\geq1$,
$$
 \|L_\alpha\|_k
 \leq C_{k,\eta} N^\eta (1+p_\alpha/p_{1-\alpha}).
 \tag{MP16}
$$
For the terms with $z\in\pi_t(0;W)$ use (MP15) and the deterministic bound $|\mathcal B|$ on the exception. Let $L'_\alpha$ denote the remaining count. For $1\le j\le k$, expand $\mathbb E\binom{L'_\alpha}{j}$ over sets $D$ of $j$ sites. On the event for $D$, (MP14) holds, all those sites lie in $\Gamma(V)$, and all have flag $\alpha$. At the $j$ specified sites exchange $W_z$ and $W'_z$ and reverse the flag. This keeps $V$ fixed and the integral over the original event equals $(p_\alpha/p_{1-\alpha})^j$ times the integral over the transformed event under the original law.

In the transformed variables the path in the field with all changes made is now the path in $W$. By Step 1 there is an ordering $z_1,\ldots,z_j$ of $D$ for which
$$
 z_l\in \Gamma(V)\cap\pi_t(0;W^{\{z_1,\ldots,z_{l-1}\}})\cap\mathcal B
 \qquad(1\leq l\leq j).
$$
After the exchange, drop all conditions except the existence of such an ordering. On (MP15) the number of these ordered lists is at most $(C N^\eta)^j$ since at each stage the set of earlier sites has size below $k$. On the exceptional event it is at most $|\mathcal B|^j$. Thus
$$
 \mathbb E\binom{L'_\alpha}{j}\leq C_{k,\eta}
 (p_\alpha/p_{1-\alpha})^j N^{\eta j}.
$$
The expansion of $(L'_\alpha)^k$ as a sum of constant multiples of these binomial coefficients gives (MP16). The point of retaining the flags is that the cost of the change of variables after taking a $k$th root is at most first order in their probability ratio.

**Step 4. The covariance, author proof.** Take any bounded $F$ measurable in $\mathcal P_0^t$, with $\|F\|_{p'}\leq1$, $1/p+1/p'=1$. For $z\in\Lambda$ write $V^{z,\alpha}$ for the field $V$ with the flag forced to $\alpha$ at $z$. Differentiation of the finite polynomial in $\theta$ gives
$$
 \frac{d}{d\theta}\mathbb E[F(W)H(V)]
 =
 \tfrac12\sum_{z\in\Lambda}
 \mathbb E[(F(W)-F(W^z))(H(V^{z,0})-H(V^{z,1}))].
 \tag{MP17}
$$
Here one first differentiates the independent flag at a single site, then exchanges the two independent weights at that site. The product on the right has the same law under that exchange. All expectations are finite by the moments in 01 and finiteness of the set of endpoints.

The difference of $F$ vanishes unless one of the two $t$ paths visits $z$. For $H$, choose $\Gamma(V)$ as the union of the $s$ path from $y$ and the $s$ path from a maximizing $x$ in the displayed formula for $H$, with a fixed tie rule. Then
$$
 |H(V^{z,0})-H(V^{z,1})|
 \leq 2\sum_{\alpha=0,1}\mathbf1_{\{z\in\Gamma(V^{z,\alpha})\}}.
$$
Indeed each height relative to a common profile on a sufficiently high antidiagonal is nondecreasing and one-Lipschitz in the changed weight. Both the maximum of the heights with the offsets and the height from $y$ have this property. A strict increase of either requires its winning path in the higher field to visit the site. Their difference is the argument of $\Psi$.

For $z\in\mathcal B$ bound $|F(W)-F(W^z)|$ by the sum of the absolute values times the visit indicator. By exchange of the two weights it suffices, at a factor of two, to keep $|F(W)|$ when summing the two indicators for $H$. For each $\alpha$, the expectation of the term with $\Gamma(V^{z,\alpha})$ equals the expectation with $\Gamma(V)$ and flag $\alpha$, divided by $p_\alpha$. Hence by Hölder and (MP16) with an integer $k\geq p$, the contribution of $\mathcal B$ to the absolute derivative is at most
$$
 C_{p,\eta}N^\eta
 \left(\frac1\theta+\frac1{1-\theta}\right).
$$
It is also at most $C|\mathcal B|$ by the single-weight bound and the first moment of $F$. Using the latter on the two end intervals of length $N^{-3}$ and the former elsewhere costs at most $C_{p,\eta}N^\eta\log(2N)$ after integration.

For $z$ outside $\mathcal B$ use (MP17) as written, with the forced fields. A common visit to $z$ of either $t$ path and an $s$ path from any of the candidate starts has probability $O_B(|z|_1^{-B})$ for every $B$. Indeed the two displacements have lengths differing by at most $N$, and their horizontal coordinates differ by at most $N$. For large $C_0$ they cannot both lie in the disjoint fixed cones used in Step 2. Apply (L1) and take the union over $O(N^2)$ starts and the finitely many fields, raising the exponent. The forced fields separately have product law. Hölder with $p,p'$ and summation over $z$ cost $O_A(N^{-A})$ for any $A$.

At $\theta=0$ the fields are independent. At $\theta=1$ let $\Lambda$ increase to the full lattice. The expectation tends to $\mathbb E[F(W)H(W)]$ by conditional expectation on the increasing sets of weights in $\Lambda$. Taking $\eta<\epsilon$ proves (MP12) by duality and truncation of the dual tests.

**Step 5. The diverging order, author proof.** For (MP13) use (MP17) with forced fields for every site. For $t<s$ choose cone bounds $t<\alpha<\beta<s$. If $z$ lies on the $t$ path, it is in the first quadrant, at step $l=|z|_1$. A common visit from some $i e_1$, $i\geq r$, requires $i\leq z_1\leq l$. If $z_1>\alpha l$ use (L1) on the first path. Otherwise $l-i\ge(1-\alpha)l$ and $z_1-i\le\alpha(l-i)$, so the second path violates its cone, again controlled by (L1). For $s<t$ and starts $-i e_1$, $i\ge r$, take $s<\alpha<\beta<t$. If $l\geq c_0 r$ with $c_0>0$ small, charge $z_1<\beta l$ to the first path. In the other case $z_1+i\geq\beta(l+i)$, so the second path violates its cone. If $l<c_0r$, then $(z_1+i)/(l+i)\geq1/(1+c_0)>\beta$ for sufficiently small $c_0$ and $i\ge r>0$. Sum the bounds for this second path over all $i\ge r$. The probability per site of a common visit is therefore bounded by $C_B(1+l+r)^{-B}$ in either order for any $B>0$, using the trivial bound at bounded $l+r$. Apply Hölder and sum over $l+1$ sites per level as in Step 4. This proves (MP13) uniformly over the finite set chosen on either ray.
