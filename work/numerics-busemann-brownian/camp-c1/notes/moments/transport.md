# Coupling a whole family of cocycles away from one path state

Use the uniform model. Fix strict supporting labels $s_-<t<s_+$ in $(0,1)$. Take any countable collection $\mathcal S$ of strict supporting labels in $(0,s_-]\cup[s_+,1)$. The fields $B_s$ for $s\in\mathcal S$ are taken on common weights. Put $\mathcal P=\mathcal P_0^t$, the path state in [Theorem 17](projection.md), which includes the path and its weights in direction $t$ from zero. Write $\Delta_s(x,y)=B_s(x,y)-\widehat B_s(x,y)$ for a second family $\widehat B$ to be constructed.

**Theorem 18.** Author proof pending the lead's check. On an extension one may couple the original field to a family $\widehat B$ having the joint law of $(B_s)_{s\in\mathcal S}$ and independent of $\mathcal P$, so that for every $1\leq p<\infty$, $\epsilon>0$ and integer $N\geq2$,
$$
 \left\|\sup_{s\in\mathcal S}\ 
    \max_{|x|_1,|y|_1\leq N} |\Delta_s(x,y)|\right\|_p
 \leq C_{p,\epsilon} N^\epsilon.
 \tag{MP18}
$$
The constants here and below may depend on $s_-,t,s_+$ but are independent of the cardinality and choice of $\mathcal S$. On the same coupling, for all $p$ as above, $A>0$ and integers $r\geq0$,
$$
 \begin{aligned}
 &\left\|\sup_{s\in\mathcal S,\ s\geq s_+}\ 
     \sup_{i,j\geq r}|\Delta_s(i e_1,j e_1)|\right\|_p
 +\left\|\sup_{s\in\mathcal S,\ s\leq s_-}\ 
     \sup_{i,j\leq-r}|\Delta_s(i e_1,j e_1)|\right\|_p\\
 &\hspace{12em}\leq C_{p,A}(1+r)^{-A}.
 \end{aligned} \tag{MP19}
$$
An empty supremum in these formulas denotes zero.

The estimate (MP18) applies in particular when one selects endpoints or labels as measurable functions of the path state. It also allows any function of the whole displayed list with Lipschitz constant one in the maximum norm, possibly depending on the state itself. The direction $t$ is excluded and no rate is asserted as $s_-,s_+$ approach $t$.

## Proof

**Step 1. Three independent weight fields, author proof.** Start with finite lists of labels and cocycle coordinates and write $Y(V)$ for their vector on the field $V$. The end of the proof passes to countable lists. Let $S(W)$ be an encoding of $\mathcal P$ by a random element of a compact metric space, with $W$ the underlying weight field. For instance use countably many bounded real coordinates that generate the state up to null sets. Such a family exists since $L^2(\mathcal P)$ is a closed subspace of the separable $L^2$ space on the weight field. The finite replacement property before Theorem 17 then applies simultaneously to the coordinates.

Take three independent product fields $W,W',U$. Write $W^D$ for $W$ after replacing the weights in $D$ by those of $W'$ as in Theorem 17. For any site $z$ put
$$
 I_z=\mathbf1_{\{z\in\pi_t(0;W)\ \text{or}\ z\in\pi_t(0;W^z)\}} .
$$
Given a finite set $\Lambda$, independently of the fields put a flag at every site of $\Lambda$, retained with probability $\theta$ and fresh with probability $1-\theta$, independently. Use $V_z=W_z$ at retained sites, $V_z=U_z$ everywhere else. Put $Y_\theta=Y(V)$. Define the random vector
$$
 b_\theta=\frac1{1-\theta}\sum_{z\in\Lambda}\mathbf1_{\{z\ \mathrm{fresh}\}} I_z
       (\mathbf1_{W_z>U_z}-\mathbf1_{W'_z>U_z})\,\partial_{V_z}Y(V)
 \qquad (0\leq\theta<1).
 \tag{MP20}
$$
Here the derivative at any deterministic coordinate in the list is
$$
 \partial_{V_z} B_s(x,y)
  =\mathbf1_{z\in\pi_s(x;V)}-\mathbf1_{z\in\pi_s(y;V)}.
 \tag{MP21}
$$
To verify the formula, fix a terminal antidiagonal strictly above $z,x,y$ and use the common terminal profile. Each starting height is a maximum of finitely many affine functions in the changed weight, Lipschitz with slopes zero or one. Both maximizers are unique almost surely and give the indicated paths by recovery, as in [09, proof of Theorem 2](../../results/09-labels/proof.md). This also proves the absolute continuity of the dependence on the changed weight, taking the finite-maximum version on the null exceptional set of values.

For every bounded measurable $f(S,y)$ continuously differentiable in the vector variable $y$ with bounded gradient,
$$
 \frac{d}{d\theta}\mathbb E[f(S(W),Y_\theta)]
 =\mathbb E[\nabla_y f(S(W),Y_\theta)\cdot b_\theta].
 \tag{MP22}
$$
Indeed differentiating the flag polynomial one site at a time gives the expectation of the change when $V_z$ is set to $W_z$ instead of an independent weight. Use $W'_z$ for this independent weight, keeping $V$ elsewhere fixed. The contribution on $I_z=0$ vanishes. In fact exchanging $W_z,W'_z$ preserves that event, gives the same state there by finite replacement, and negates the change. Multiply the change by $I_z$ and integrate its derivative in the variable $V_z$ from $W'_z$ to $W_z$. The fresh variable $U_z$ is independent of $W,W'$, the flags and the other sites of $V$. It implements the integral on $[0,1]$ with the signed indicator difference in (MP20). Requiring the flag at $z$ to be fresh and dividing by its probability now gives exactly (MP22). In particular the two weights exchanged for the test of the path state need never be used to evaluate the derivative in (MP21).

**Step 2. Uniform bounds on actual intersections, author proof.** Let $\mathcal B_N=\{z:|z|_1\leq C_0N\}$ with $C_0$ large and fixed depending only on the three separating labels. For any integer $k\geq1$ and $0<\eta<1$, the estimate
$$
 \#(\pi_t(0;W^D)\cap\pi_s(x;V)\cap\mathcal B_N)\leq C N^\eta
 \tag{MP23}
$$
holds simultaneously for all $|x|_1\le N$, $s\in\mathcal S$ and $D\subseteq\mathcal B_N$, $|D|\leq k$, except with probability $O_{k,A,\eta}(N^{-A})$ for each $A>0$. This is the argument of (MP15) with a uniform cone bound. At any fixed starting site the recovering path with $s\geq s_+$ lies weakly to the right of the one at $s_+$, and the corresponding left bound holds for $s\leq s_-$. This follows from ordering of the increments, uniqueness and the impossibility of passing without meeting. The countable collection of sites and labels can be taken together. Thus only the cone bounds of [09, (L1)](../../results/09-labels/proof.md) at $t,s_-,s_+$ are necessary for the two common visits argument. All fields in it have the product marginal law for every deterministic $D$. No independence across those fields is needed.

**Step 3. The maximum over possible visits, author proof.** Set
$$
 K_N=\sup_{s\in\mathcal S,\ |x|_1\le N}
 \sum_{z\in\Lambda\cap\mathcal B_N}
    \mathbf1_{\{z\ \mathrm{fresh}\}} I_z\mathbf1_{z\in\pi_s(x;V)} .
$$
We claim, uniformly over $\theta$ and $\Lambda$, that
$$
 \|K_N\|_p\leq C_{p,\epsilon}N^\epsilon
 \qquad (1\le p<\infty,\ \epsilon>0).
 \tag{MP24}
$$
The terms involving an actual visit by $\pi_t(0;W)$ are controlled by (MP23). For the others call the count at a single $x,s$ the count of changed visits. Take a positive integer $k\geq p$ and expand the binomial coefficients of orders $1\le j\le k$ of these counts as in Step 3 of Theorem 17. In taking their maximum over $x,s$, it suffices to upper bound the binomial coefficient of the largest count by the number of $j$-element sets $D$ that qualify for at least one choice of $x,s$. In the corresponding probability for each deterministic $D$, every site of $D$ is fresh. Exchange $W_z,W'_z$ at these sites. This preserves the law and leaves $V$ unchanged, so no ratio of flag probabilities is incurred. The order of removal from Step 1 of Theorem 17 gives an ordering $z_1,\ldots,z_j$ of $D$ and a single choice of $x,s$ with
$$
 z_l\in \pi_s(x;V)\cap \pi_t(0;W^{\{z_1,\ldots,z_{l-1}\}})\cap\mathcal B_N
 \quad(1\le l\le j).
$$

For any fixed field $V$, all the paths in $\mathcal B_N$ from the indicated starts have at most $C N^3$ different relevant prefixes. In fact there are $O(N^2)$ starts. From each start choose one common step number $\lceil(C_0+2)N\rceil$, beyond all possible visits to $\mathcal B_N$. Any two prefixes to the same site at that step agree by uniqueness of ordinary finite geodesics for continuous weights, and there are $O(N)$ such sites. Thus, even though $x,s$ may be selected after the exchange, (MP23) bounds the total number of possible ordered lists by $C N^3(CN^\eta)^j$. The exceptional set costs at most $|\mathcal B_N|^j$ times its probability. Summing the probabilities after the exchange and expanding the $k$th power in binomial coefficients gives a $k$th moment bound $C_{k,\eta}N^{3+\eta k}$. Take $k$ large and then $\eta$ small for (MP24).

**Step 4. An integrable bound for (MP20), author proof.** Write $|\cdot|_{N,\infty}$ for the maximum over the listed coordinates with endpoints of norm at most $N$. Then
$$
 \int_0^1\big\| |b_\theta|_{N,\infty}\big\|_p\,d\theta
 \leq C_{p,\epsilon}N^\epsilon .
 \tag{MP25}
$$
For sites in $\mathcal B_N$, (MP20)–(MP21) bound the random maximum by $2K_N/(1-\theta)$. Integrate (MP24) with exponent $\epsilon/2$ up to $1-N^{-6p}$. On the remaining interval $K_N$ vanishes unless at least one site of $\Lambda\cap\mathcal B_N$ is fresh. Thus
$$
 \|K_N\|_p\le C N^2 (C N^2(1-\theta))^{1/p}.
$$
After division by $1-\theta$ the integral on that last interval is bounded by a constant. This proves the desired estimate for the indicated sites.

For $z\in\Lambda$ outside the ball, conditional on a fresh flag there, the fields $W,W^z,V$ each have product law. The probability of $I_z=1$ and any visit by a path from the indicated starts at any of the labels $s$ is at most $C_B |z|_1^{-B}$ for each $B>0$, by the far-site estimate in Step 4 of Theorem 17 and the uniform cone bounds of Step 2 here. Hence the $L^p$ cost in (MP20) of this site after the denominator is at most $C_{p,B}(1-\theta)^{1/p-1}|z|_1^{-B/p}$. Sum over $z$ and integrate in $\theta$, giving (MP25).

For the maximum over the coordinates on the two rays in (MP19), the corresponding integral is bounded by $C_{p,A}(1+r)^{-A}$. Indeed on any level $l\geq0$ of a $t$ path from zero, the joint visit probability just used is at most $C_B(1+l+r)^{-B}$ for any $B$ by Step 5 of Theorem 17. Ordering at $s_-,s_+$ again suffices. Use the same site bound for every site, without the restriction to the outside of a ball. The number of eligible sites on level $l$ is $l+1$.

**Step 5. Transport conditional on the state, author proof.** We give the coupling argument to preserve the $p$th moments of the largest change, including for large $p$. Keep $\Lambda$ and the vector dimension $d$ finite. For $h>0$ let $\varphi_h$ be the positive Gaussian density on $\mathbb R^d$ with covariance $h^2$ times the identity. Conditional on $S=S(W)$ put
$$
 r_\theta(y)=\mathbb E[\varphi_h(y-Y_\theta)\mid S],
 \qquad m_\theta(y)=\mathbb E[b_\theta\varphi_h(y-Y_\theta)\mid S].
$$
For almost every state these are smooth in $y$, $r_\theta>0$, and
$$
 \partial_\theta r_\theta+\operatorname{div}_y m_\theta=0
 \qquad(0\leq\theta<1).
 \tag{MP26}
$$
Indeed use (MP22) with bounded functions of $S$ times $\varphi_h(y-\cdot)$. Versions can first be taken at rational $y,\theta$ and then extended by continuity. Equivalently, use conditional distributions for each of the finitely many fixed flag patterns, which give $r_\theta$ polynomial in $\theta$ and $m_\theta$ smooth for $\theta<1$. All derivatives in $y$ here are justified by bounded Gaussian derivatives and the deterministic bound $|b_\theta|_\infty\leq 2|\Lambda|/(1-\theta)$.

For fixed $0<\tau<1$ solve
$$
 \dot y(\theta)=m_\theta(y(\theta))/r_\theta(y(\theta)),
 \qquad 0\leq\theta\leq\tau,
$$
starting from an independent sample of density $r_0$. This initial density is independent of the state because $Y_0$ uses only $U$. The vector field is locally Lipschitz in the spatial variable, continuously differentiable there and bounded on this time interval by $2|\Lambda|/(1-\tau)$ in maximum norm. Thus the ordinary differential equation has a unique flow on the whole interval with measurable dependence on the state, for instance by local Picard iteration or Euler approximations on compact subsets. The conditional density along this flow is $r_\theta$. To check it, the derivative of the spatial Jacobian determinant of the flow is that determinant times the divergence of the vector field along the flow. Formula (MP26) then says that $r_\theta$ evaluated at the evolved point times the Jacobian is constant. The flow is invertible by reversing the differential equation.

Under this conditional law, the velocity is the conditional mean of $b_\theta$ given $S$ and $Y_\theta+hZ$, with $Z$ an independent standard Gaussian vector. Consequently Jensen and Minkowski give, for the maximum on any sublist $J$ of coordinates,
$$
 \big\| |y(\tau)-y(0)|_{J,\infty}\big\|_p
 \leq \int_0^\tau \big\| |b_\theta|_{J,\infty}\big\|_p\,d\theta .
 \tag{MP27}
$$
The norm averages over the state as well as the conditional flow. The same coupling satisfies this bound simultaneously for all $p$ and sublists.

**Step 6. Limits, author proof.** For a fixed finite vector and fixed $\Lambda$, take $\tau\uparrow1$ and $h\downarrow0$. The law of $(S,y(\tau))$ tends to that of $(S,Y_1)$ because the flag probabilities are polynomial and the Gaussian error tends to zero. The initial point converges in law to $Y(U)$ independently of $S$. The marginals give tightness of the triples, so a weak limit along a subsequence gives a coupling with those marginals. All bounds (MP27) with the right sides of Step 4 pass by lower semicontinuity. Now increase $\Lambda$ to the full lattice. The field with $W$ on $\Lambda$ and $U$ elsewhere gives a vector converging in probability to $Y(W)$ by approximation by finite-coordinate functions of the weight field. The same tightness argument thus gives the coupling of $S,Y(W)$ with an independent-of-$S$ copy having the original vector law.

Finally exhaust the countable list of all endpoint pairs and labels, using the estimates simultaneously for every sublist in each finite problem. By disintegration, each coupling can be extended to the full list on both sides with the two required marginals, using the state on the original side and the vector alone on the independent side. These marginals give tightness in the countable product, and a subsequential limit retains all estimates for finite sublists. Monotone convergence proves (MP18)–(MP19). Disintegrating once more given $S$ and the original cocycle family realizes the coupling on an extension of the original weight space. This completes the proof.
