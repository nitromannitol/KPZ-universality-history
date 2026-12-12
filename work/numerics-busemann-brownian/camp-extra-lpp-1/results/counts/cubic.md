# An exact third difference from a product input

Use Bernoulli vertices with probability $p=3/4$ of weight zero. Use the greatest maximizing direction in [CS, (CS3)](spread.md), and let $\nu_\beta$ be the stationary spatial law of the queues in [CQ](clock.md), of mean $\beta=\mu_2/\mu_1$. Write $P=P_p$ for the geometric pass, $T=T_1$ for the simultaneous move and $K=TP$ for the count transition. They act on functions, with expectations of a function $F$ denoted by $\nu F$. Write $T^\ell$ for the simultaneous move in the reverse direction. The orientations for $T$ and $P$ in $K$ are both to the right.

Let $0<\lambda<1$, $a=2\lambda/3$, $u(z)=1-az$. Let $\zeta$ be the product law of independent counts with probabilities
$$
 \zeta(x_i=l)=\frac{1-\lambda}{1-a}
 \begin{cases}1&l=0,\\ \lambda^l/3&l\ge1.\end{cases}
 \qquad
 b(\lambda)=\zeta x_i=\frac{\lambda}{3(1-\lambda)(1-a)} .
 \tag{CU1}
$$
For each integer $j$ define a probability law $\mathcal H_j$ as follows. Start with independent variables as in (CU1), replacing the two counts at $j,j+1$ by independent geometric counts with probabilities $(1-\lambda)\lambda^l$, $l\ge0$. Simultaneously send one unit from each occupied site $i<j$ to $i+1$ and one unit from each occupied site $i>j+1$ to $i-1$. The two special sites send nothing. Let $e_i$ denote addition of one unit at $i$, and set
$$
 D_j^3 F(x)=\sum_{h=0}^3(-1)^{3-h}\binom3h
 F(x+(3-h)e_j+h e_{j+1}),\qquad
 \kappa=\frac{a^3}{2(1-a)^3}.
$$

**Theorem CU, proved.** For every $\lambda$ as above and every bounded cylinder function $F$,
$$
 \begin{aligned}
 \zeta T^\ell P&=\zeta,\\
 (\zeta T-\zeta T^\ell)F&=\kappa\sum_j\mathcal H_j D_j^3 F,\\
 (\zeta K-\zeta)F&=\kappa\sum_j\mathcal H_j D_j^3 P F .
 \end{aligned}
 \tag{CU2}
$$
In particular the second line vanishes on all polynomials of degree at most two in finitely many counts. It does not vanish on all polynomials of degree three. With the unique choice $b(\lambda)=\beta$ one has
$$
 \nu_\beta F=\zeta F+\kappa
 \lim_{L\to\infty}\sum_{k=0}^{L-1}\sum_{j\in\mathbb Z}
 \mathcal H_j D_j^3 P K^k F .
 \tag{CU3}
$$
The sum in $j$ is absolutely convergent at every $k$. No absolute convergence in $k$ is asserted. In fact $\zeta K^L$ converges to $\nu_\beta$ on every fixed finite set with convergence of first moments.

The inverse of the geometric pass is [SI, (SI2)](signed.md) on the ring. The current formula and the order coupling used below are [CL, Steps 2, 4 and 5](limit.md). The difference in (CU2) comes from changing the direction of simultaneous moves at one site at a time. An extra factor carried at the separating site makes the two lower orders cancel separately at every change. The special value $p=3/4$ gives an exact cubic polynomial after this correction.

![Direction changes at two neighboring sites](cubic.svg)

For the two successive laws in the telescoping sum, the center site sends nothing. The law in the last row has two special sites, from which the additional three units are allocated in $D_j^3$.

## Step 1, proved. The reversed move

For a collection of real $z_i\in(0,1]$, all but finitely many equal to one, use the generating function $F_z(x)=\prod_i z_i^{x_i}$. The single-site generating function in (CU1) is $C u(z)/(1-\lambda z)$, where $C=(1-\lambda)/(1-a)$. For the move $T_s$ of [SI, (SI1)](signed.md), the factor contributed by site $i$ is
$$
 C\,\frac{u(z_i)+(s\lambda/3)(z_{i+1}-z_i)}{1-\lambda z_i}.
 \tag{CU4}
$$
This follows by putting the zero term aside and summing the geometric series for the positive counts. The calculation is valid on rings with the cyclic convention for $z$, too.

For $s=-3$, the numerator after removing $C$ is $1-\lambda z_{i+1}+(\lambda/3)z_i$. Its product over the ring equals the product of the numerators for $T^\ell$ by reindexing. The denominators are the same. Thus on rings $\zeta T_{-3}=\zeta T^\ell$ by uniqueness of the generating function. Here the product input on a ring has random total, and the signed measure is finite for each ring. On the zero sector take both passes to fix the zero state. On every positive sector (SI2) gives $T_{-3}P=I$. This proves $\zeta T^\ell P=\zeta$ on rings. For any fixed finite observation on the line, a fresh zero capacity to its left starts the geometric pass independently of more distant inputs. Couple larger rings with the line on a growing neighborhood, allowing also for the one-site range of $T^\ell$. With probability tending to one this gives equality of the observations, proving the first line of (CU2).

## Step 2, proved. Moving the center

Let $G_j(z)$ be the generating function under (CU1) with simultaneous moves towards $j$, sending nothing at $j$. It tends to $\zeta T F_z$ for $j\to+\infty$ and to $\zeta T^\ell F_z$ for $j\to-\infty$, with equality sufficiently far out. Multiply it by $u(z_j)/u(1)$, which leaves both limits unchanged. In the difference of successive corrected functions, factor out the contributions from sites strictly outside $j,j+1$. Set $v=z_j$, $w=z_{j+1}$, $d=w-v$. By (CU4) the remaining part equals
$$
 \begin{aligned}
 &\frac{C^2}{(1-a)(1-\lambda v)(1-\lambda w)}
 \big[u(w)^2(u(v)+a d/2)-u(v)^2(u(w)-a d/2)\big]\\
 &\hspace{15mm}=
 \kappa d^3\frac{(1-\lambda)^2}{(1-\lambda v)(1-\lambda w)}.
 \end{aligned}
$$
Indeed $u(w)-u(v)=-a d$, so the bracket is $a d(u(w)-u(v))^2/2$. The outside factors and the two geometric fractions are precisely $\mathcal H_j F_z$, while $d^3 F_z=D_j^3 F_z$. Summing the differences proves the second line of (CU2) on generating functions.

For observations on a fixed finite set only terms with $j$ or $j+1$ in that set contribute. Coefficient comparison of the generating functions proves the identity on every bounded test of these counts, and also on their polynomials, by exponential tails. A third difference kills polynomials of degree at most two. For $F(x)=x_0 x_1^2$ the only contribution is at $j=0$, where the cubic coefficient in $h$ is $-1$, so the second line of (CU2) equals $-6\kappa$.

## Step 3, proved. Following the passes

For any fixed $k\ge0$, apply the second line to $P K^k F$ by first conditioning on the capacities of the $k+1$ geometric passes. The resulting function of the input is a bounded cylinder almost surely. Indeed, starting at a finite interval containing the test sites, for each pass go left to a zero capacity at or before the current left endpoint, and for each simultaneous step enlarge the interval by one to the left. These operations give a sufficient interval in the input for all configurations. The mean length is at most the original length plus $k+(k+1)p/(1-p)$, by independence of the capacities of successive passes. The sum of absolute third differences at fixed capacities is bounded by eight times the uniform bound on $F$ times one plus the interval length. Consequently the sums can be integrated and are absolutely convergent in $j$. Use Step 1 to get
$$
 (\zeta K^{k+1}-\zeta K^k)F
 =\kappa\sum_j\mathcal H_j D_j^3 P K^k F .
 \tag{CU5}
$$

## Step 4, proved. Convergence from the product input

The function $b(\lambda)$ increases strictly from zero to infinity. Now choose it equal to $\beta$. Start one count process from $\zeta$ and another independently from $\nu_\beta$, with common future capacities. Denote their states at tick $l$ by $X(l),Y(l)$. Each spatial mean remains $\beta$ by conservation and stationarity in space. The conditional proof of [CL, (CL5)](limit.md) for an initial profile with left density $r>0$ uses no time stationarity. With $r=\beta$ it gives convergence in probability of the time average of departures through zero in the first process to $J(\beta)$. The bound by one plus the fresh capacity at zero gives convergence in first mean as well.

The Cesàro averages of the joint laws through ticks $0,\ldots,L-1$ are tight by the first moments. Each subsequential limit is invariant under spatial shifts and the joint update. For the latter, approximate the one-tick expectation of a bounded cylinder uniformly by restricting the reset search to a finite interval, then telescope the Cesàro sum. The current of the first component of the limit is $J(\beta)$, since the mean one-tick departure as a function of the initial state is bounded and has the same uniform cylinder approximation. For this approximation the departure is bounded by one plus the capacity at zero, and the reset may be sought strictly to the left of zero.

Write $r$ for the spatial density of the first component in the limit. Then $E r\le\beta$ by truncation, and by CL, Step 2 the current is $E J(r)$. Using the contact $t$ in (CL1),
$$
 J(r)\le J(\beta)+\frac{1-t}{g(t,1-t)}(r-\beta),
$$
with equality only for $r=\beta$ by differentiation in the shape argument as in CL, Step 4. The positive coefficient and the current equality force $r=\beta$ almost surely. By CL, Step 5 every such stationary coupling with $Y$ is diagonal. Also the limiting first moments are both $\beta$, so convergence along the Cesàro subsequence gives uniform integrability of both coordinates at site zero. Thus the Cesàro averages of $E|X_0(l)-Y_0(l)|$ tend to zero. These expectations are nonincreasing by the common order coupling in (CL8), without time stationarity. They therefore tend to zero, proving the fixed-window convergence and first moment assertion. Telescoping (CU5) proves (CU3).

## Open estimate

The cancellation in (CU2) precedes the geometric pass. It need not persist after applying $P K^k$. For example, writing the site counts as differences of the completion profile, the four inputs in $D_j^3$ differ at just one profile height when matched with a common additive constant. The map (CL2) takes minima and can truncate a linear change at this height. The sum over times in (CU3) is still to be controlled for partial sums at increasing spatial scales.
