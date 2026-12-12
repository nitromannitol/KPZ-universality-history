# Regeneration at an empty station forces exponential service

Consider a stationary infinite tandem of queues indexed by $\mathbb Z$. We number the stations so that a customer leaving $i$ goes to $i-1$. Each nonempty station serves one customer at a time in arrival order. Every new service starts immediately when both a customer and the server are available. Service times are independent with common positive law $W$. For a customer $k$ at station $i$ the completion recursion is the vertex last-passage recursion
$$
 T_{i,k}=W_{i,k}+\max(T_{i+1,k},T_{i,k-1}) .
$$
At a fixed physical time let $n_i$ be the number at station $i$. Record $X_i=0$ at an empty station and $X_i=(n_i,Z_i)$ otherwise. Here $Z_i$ is the state of the service in progress. We use either of two specifications.

- The state is the age of the current service, with continuous bounded hazard rate $r$ on $[0,\infty)$. The initial state is zero. The remaining survival probability at age $z$ for another $t$ time units is $s_t(z)=\exp(-\int_z^{z+t}r(v)\,dv)$. Assume almost sure finite duration.
- The state is the transient phase of a finite continuous-time Markov chain run until absorption. The initial distribution is $\pi$ on its transient states. For transient generator $Q$, put $s_t=e^{tQ}\mathbf1$ and $r=-Q\mathbf1$. Assume absorption almost surely from every state.

Write $\pi$ also for the initial point mass in the age case. For either specification let $r_t(z)=-\partial_t s_t(z)$, $S(t)=\pi s_t$ and $f(t)=\pi r_t$. Then $r_0=r$, and $S,f$ are the survival function and density of $W$. New service states and subsequent service randomness are independent in the two specifications. In particular, when one departure starts services at two stations, both start afresh. Assume $W$ has finite mean and essential infimum zero. Assume stationarity both under translations of the station index and in time for the Markov evolution just described.

The possible regeneration property is
$$
 (X_i)_{i<0}\ \text{and}\ (X_i)_{i>0}\ \text{are independent given }X_0=0 .
 \tag{ES1}
$$
This is a candidate for producing a spatial limit from independent intervals between empty stations. It includes the current service states on both sides. We do not assume that the positive occupations within such an interval are independent.

**Theorem ES, proved.** Suppose $P(X_0=0)>0$,
$$
 q=P(X_1=0\mid X_0=0)>0,\qquad
 h=E[\mathbf1_{\{n_1=1\}}r(Z_1)\mid X_0=0]>0 .
$$
If (ES1) holds, then $W$ is exponential.

This obstruction concerns a time slice of the tandem. It uses neither independence of interdeparture times nor a finite hidden Markov hypothesis on them. The proof first uses stationarity at an empty site to recover a factorization just before a last customer departs. Balance on two consecutive singly occupied sites then forces the difference of two independent service times to have a two-sided exponential law. Balance on three sites rules out nonreal zeros of the Laplace transform of the service law. This last step is needed because a difference law determines only the modulus on the imaginary axis.

## Step 1, proved. A factorization in the flux into an empty station

All equations below are stationarity equations of bounded cylinder tests. In the age specification one can first use products of bounded continuously differentiable functions of the ages with bounded derivatives, together with indicators of the occupation numbers. In the phase specification one can use arbitrary bounded tests of finitely many states. The expected instantaneous rate of change of each such test is zero. Indeed only jumps in its finite support and from the next station can change its value. The rates are bounded, so the probability of two relevant jumps in an interval of length $u$ is $O(u^2)$, also including the neighbors needed for one jump. Between jumps the ages increase at speed one. Conditioning on the initial state and using bounded convergence gives the asserted equation. For rate integrals that contain no derivatives, identities for this test class extend to bounded measurable cylinder functions by the monotone class theorem.

Let $U=(X_i)_{i<0}$ and $V=(X_i)_{i>0}$. For a test $F$ of $U$ let $F^+$ be its conditional mean after adding a customer at $-1$. If that station was empty, the new service starts with law $\pi$. Take cylinder tests $F,G$ of $U,V$ with both means zero under the conditioning $X_0=0$. Apply stationarity to $\mathbf1_{\{X_0=0\}} F(U)G(V)$. While the station is empty, changes on either side, including the loss when a customer arrives from station 1, have mean zero by (ES1) and centering on the opposite side. The only gain is from a last departure at station zero. Thus
$$
 E[\mathbf1_{\{n_0=1\}}r(Z_0) F^+(U) G(V)]=0 .
 \tag{ES2}
$$
Taking $F=\mathbf1_{\{X_{-1}=0\}}-q$ gives $F^+=-q$, since the two conditional empty probabilities at the neighbors are equal by translation invariance. Hence (ES2) holds with $F^+=1$, and the centering on $F$ can be dropped. Every test of the old $U$ can be obtained as $F^+$ by taking $F$ to undo the added unit at $-1$. If the new occupation is one this undoing sets the station to empty. Otherwise it retains the phase or age and subtracts one. The test can be set to zero on the post-arrival impossible event of an empty station. This proves that for all bounded cylinder tests $H,G$,
$$
 E[\mathbf1_{\{n_0=1\}}r(Z_0) H(U) G(V)]
 = E[\mathbf1_{\{n_0=1\}}r(Z_0) H(U)]\,E[G(V)\mid X_0=0].
 \tag{ES3}
$$

## Step 2, proved. The first three occupation balances

Use the notation $E_0$ for conditioning on $X_0=0$. For $j=1,2,3$ put
$$
 g_j(t_1,\ldots,t_j)=
 E_0\left[\mathbf1_{\{n_1=\cdots=n_j=1,\ n_{j+1}=0\}}
       \prod_{i=1}^j r_{t_i}(Z_i)\right],\qquad
 G_j=\frac{g_j}{q h^j}.
$$
Use $g_0=q$, $G_0=1$. Define
$$
 \begin{aligned}
 b_0&=E_0[\mathbf1_{\{n_1=2,\ n_2=0\}}r(Z_1)],\\
 b_1(z)&=E_0[\mathbf1_{\{n_1=2,\ n_2=1,\ n_3=0\}}r(Z_1)r_z(Z_2)],\\
 K&=b_0/h^2,\qquad B(z)=b_1(z)/h^3 .
 \end{aligned}
$$
We will use the following three identities, for all $x,y,z\geq0$:
$$
 \begin{aligned}
 G_1(x)&=S(x),\\
 G_2(x,y)&=\int_0^\infty [S(x+t)+K f(x+t)] f(y+t)\,dt,\\
 G_3(x,y,z)&=\int_0^\infty
  \big[G_2(x+t,y+t) f(z+t)+ f(x+t) f(y+t) B(z+t)\\
  &\hspace{39mm}{}+K S(x+t) f(y+t) f(z+t)\big]\,dt .
 \end{aligned}
 \tag{ES4}
$$
In addition (ES3) gives
$$
 G_2(0,z)=G_1(z),\qquad G_3(x,0,z)=G_2(x,0)G_1(z) .
 \tag{ES5}
$$
For the first equality, use (ES3) at station 1 with the empty site at 0 in the left test and the remaining two sites in the right test. For the second use (ES3) at station 2. In the latter case the left test after multiplication by the rate at 2 has expectation $g_2(x,0)/q$ under $E_0$, by (ES3) with an empty site at 3. The right test has mean $g_1(z)$ under conditioning at 2. Normalization gives (ES5).

To prove (ES4), first replace every $r_{t_i}$ in $g_j$ by $s_{t_i}$, writing $\widetilde g_j$ for the resulting quantity and likewise $\widetilde b_1$ for the corresponding change at station 2 only. Multiply the cylinder test by $\mathbf1_{\{X_0=0\}}$ and divide its stationarity equation by $P(X_0=0)$. Loss due to an arrival at $j+1$ has rate $E_0[\mathbf1_{\{n_1>0\}}r(Z_1)]$ times $\widetilde g_j$, by (ES1). Gain due to an exit emptying station 0 has rate $E[\mathbf1_{\{n_0=1\}}r(Z_0)]/P(X_0=0)$ times $\widetilde g_j$ by (ES3). These constants are equal by stationarity of the single empty indicator, so the terms cancel. Evolution of each active service until its exit contributes the derivative in $t_i$ of the corresponding survival factor. In the age case this is $\partial_z s_{t_i}(z)-r(z)s_{t_i}(z)=\partial_{t_i}s_{t_i}(z)$. In the phase case it is $Q s_{t_i}=\partial_{t_i}s_{t_i}$. The exit itself always destroys the tested occupation pattern.

![Single-occupancy patterns and their two sources](empty.svg)

The arrows point in the direction of customer motion. At a rightmost gain the right boundary empties. At an interior gain two services start simultaneously.

There are two types of remaining gains.

- A departure at $j+1$ can leave it empty and make station $j$ singly occupied. Previously $j$ was empty and $j+1$ had one. By (ES1) the contribution is $\widetilde g_{j-1} h S(t_j)$.
- For $1\leq i<j$ a departure at $i+1$ can produce two consecutive single occupations at $i,i+1$. Previously the pair was $(0,2)$. The two fresh service factors are $S(t_i)S(t_{i+1})$. By (ES1) at $i$ the remaining factor is $\widetilde g_{i-1}$ times $b_0$ if $i+1=j$, or times $\widetilde b_1(t_j)$ if $i+1=j-1$. These are all cases for $j\leq3$.

Thus the negative derivative of $\widetilde g_j(t_1+t,\ldots,t_j+t)$ in $t$ equals the sum of these gains with every argument increased by $t$. Integrate from zero to a finite $T$. Apply a negative forward difference quotient in each $t_i$ and let the mesh decrease to zero. All derivatives of the individual survival factors in their own arguments are bounded by the maximum rate, so bounded convergence gives the formula for $g_j$ with each single-site $S$ on the right replaced by $f$. Now let $T\to\infty$. Each $r_T(z)$ tends to zero since $r_T(z)\leq \|r\|_\infty s_T(z)$, and the gain integrals are nonnegative. This gives the recursion for $g_j$. Division by $q h^j$ gives (ES4).

## Step 3, proved. The difference of two services

By (ES4) and (ES5),
$$
 K\int_0^\infty f(t)f(t+z)\,dt
 =\int_0^\infty(1-S(t)) f(t+z)\,dt
 =\int_0^\infty f(t) S(t+z)\,dt .
$$
The second equality uses Tonelli's theorem. The last expression at zero is $1/2$. Hence $K>0$. Its derivative in $z$ is the negative of the first integral without $K$. Consequently with $\lambda=1/K$,
$$
 \int_0^\infty f(t) S(t+z)\,dt=\tfrac12 e^{-\lambda z},\qquad
 R(z):=\int_0^\infty f(t)f(t+z)\,dt=\tfrac\lambda2 e^{-\lambda z}.
 \tag{ES6}
$$
The first formula is the upper tail of the difference of two independent copies of $W$ for $z\geq0$.

Define $a(z)=K f(z)-S(z)$ and $b(z)=B(z)-K S(z)$. These are bounded integrable functions, since $W$ has finite mean and the densities of the remaining services integrate to one. By the second equality in (ES5),
$$
 \int_0^\infty f(t)\left[S(x+t)a(z+t)+f(x+t)b(z+t)\right]dt=0
 \quad (x,z\geq0).
 \tag{ES7}
$$
Indeed $G_2(x+t,t)=\int_t^\infty[S(x+s)+K f(x+s)]f(s)\,ds$. Thus the first term of the third line of (ES4) at $y=0$ contributes
$$
 G_2(x,0)S(z)-\int_0^\infty [S(x+t)+K f(x+t)] f(t) S(z+t)\,dt .
$$
The other terms give (ES7).

## Step 4, proved. Excluding nonreal zeros

Let $F(w)=\int_0^\infty e^{-w t} f(t)\,dt$. By the difference law, $E e^{sW}<\infty$ for $0<s<\lambda$, since $E e^{s(W-W')}$ is finite there for an independent copy $W'$ and $E e^{-sW'}>0$. Hence $F$ is analytic on $\operatorname{Re}w>-\lambda$. Formula (ES6) gives
$$
 F(w)F(-w)=\frac{\lambda^2}{\lambda^2-w^2}
 \qquad (|\operatorname{Re}w|<\lambda).
 \tag{ES8}
$$
This also gives meromorphic continuation to the whole plane by reflection across that strip. Every zero $\zeta$ in the right half-plane is nonreal, and $F$ has a pole of the same multiplicity at $-\zeta$.

For $\operatorname{Re}\alpha>0$ define
$$
 (T_\alpha u)(z)=\int_0^\infty e^{-\alpha t} f(t) u(z+t)\,dt .
$$
These operators commute on bounded functions. For the set $\mathcal A$ consisting of $\lambda$ and every zero of $F$ in the right half-plane, we claim
$$
 T_\alpha(a+\alpha b)=0\qquad (\alpha\in\mathcal A).
 \tag{ES9}
$$
For $\alpha=\lambda$ integrate (ES7) against $f(x)\,dx$ and use (ES6). For a zero $\alpha$ put
$$
 u_\alpha(x)=\int_x^\infty e^{-\alpha(y-x)} f(y)\,dy,\qquad
 H(t)=\int_0^\infty u_\alpha(x) f(x+t)\,dx .
$$
Here $u_\alpha(0)=0$, $u_\alpha'=\alpha u_\alpha-f$, and $u_\alpha$ is bounded and integrable. Changing variables in $H$ and differentiating gives $H'=-\alpha H+R$ with $H(0)=\int_0^\infty e^{-\alpha t}R(t)\,dt=\lambda/(2(\alpha+\lambda))$. Therefore
$$
 H(t)=c e^{-\lambda t}+d e^{-\alpha t},\qquad
 c=\frac{\lambda}{2(\alpha-\lambda)},\qquad
 d=\frac{\lambda}{2(\alpha+\lambda)}-c\ne0.
$$
Integration gives $\int_0^\infty u_\alpha(x)S(x+t)\,dx=\int_t^\infty H(s)\,ds$. Integrate (ES7) against $u_\alpha(x)\,dx$. The term involving $c$ vanishes by the already established case $\lambda$ of (ES9), and the remaining term is $(d/\alpha)T_\alpha(a+\alpha b)$. All changes of order are justified by boundedness and integrability. This proves (ES9).

For any two distinct $\alpha,\alpha'\in\mathcal A$, commutation and elimination of $b$ give $T_\alpha T_{\alpha'} a=0$. We show that for each zero $\zeta$ of $F$ in the right half-plane this forces
$$
 F(\alpha+\zeta) F(\alpha'+\zeta)=0 .
 \tag{ES10}
$$
The Laplace transform of $a$ is $K F(w)-(1-F(w))/w$, which has a pole at $-\zeta$ since $K-1/\zeta\ne0$. The product of the two operators is integration of $a(z+t)$ against the convolution kernel $k(t)$ of $e^{-\alpha t}f(t)$ and $e^{-\alpha't}f(t)$ on the positive half-line. For $0<\operatorname{Re}w<\delta=\min(\operatorname{Re}\alpha,\operatorname{Re}\alpha')$, the transform of the zero output is
$$
 0= F(\alpha-w)F(\alpha'-w)\,\widehat a(w)
   -\int_0^\infty k(t)\int_0^t e^{w(t-s)} a(s)\,ds\,dt .
$$
The last integral is analytic for $\operatorname{Re}w<\delta$, since $k$ has absolute exponential moments of all orders below $\delta$ and $a$ is bounded. Meromorphic continuation of the first term to that half-plane therefore has no pole at $-\zeta$. This proves (ES10).

If $\zeta$ were a zero, then so would be $\overline\zeta$. Use $\alpha=\overline\zeta$ and $\alpha'=\lambda$. Since $F(2\operatorname{Re}\zeta)>0$, equation (ES10) forces $F(\zeta+\lambda)=0$. Now use $\alpha=\overline\zeta$ and $\alpha'=\overline\zeta+\lambda$. The two factors in (ES10) are strictly positive at positive real arguments, a contradiction.

## Step 5, proved. Identification of the service law

The analytic function $J(w)=(1+w/\lambda)F(w)$ has no zeros on the closed right half-plane and has modulus one on its boundary by (ES8). It has modulus at most one in this half-plane. Indeed divide by $(1+\epsilon w)^2$ for $\epsilon>0$ and use the maximum principle on right half-disks of growing radius, since $|F|\leq1$ and the quotient tends uniformly to zero on the semicircles. Then send $\epsilon$ to zero.

The function $-\log|J|$ is nonnegative harmonic on the right half-plane and continuous with value zero on its finite boundary. It equals $c\operatorname{Re} w$ for some $c\geq0$. To see this, compose with $w=(1+z)/(1-z)$ on the unit disk, obtaining $v(z)$. The measures $v(r e^{i\theta})\,d\theta/(2\pi)$ have constant mass $v(0)$ and converge weakly to $v(0)$ times the unit mass at 1, by uniform convergence to zero on closed boundary arcs away from 1. The Poisson formula on circles of radius $r\uparrow1$ gives $v(z)=v(0)(1-|z|^2)/|1-z|^2$. This proves the claim. Thus $e^{cw}J(w)$ is analytic of constant modulus one and equals one by its value at zero. It follows that $W$ has the law of $c$ plus an exponential variable of rate $\lambda$. Its essential infimum forces $c=0$.

## Scope

This excludes the single empty-station regeneration property (ES1) in the stated Markov descriptions of service. It does not exclude regeneration at more elaborate events, or a central limit theorem without regeneration. No claim of a stationary construction for a general service law is required for this implication.
