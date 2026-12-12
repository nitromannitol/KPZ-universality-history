# A smoothed observation of antidiagonal slopes

Use independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$ and passage values $L$ omitting the endpoint. Let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$, where $g$ denotes the shape. Take the point-to-point Busemann limit $B$ in direction $(t_*,1-t_*)$ at the scope of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). In particular all unit increments have finite moments of every finite order, and (M1) there controls initial runs of recovering paths. Write $I_i=B((i,0),(i+1,0))$, $\mu=\mathbb E I_0$, $X_i=I_i-\mu$, $\mathcal G=\sigma(I_i:i\geq0)$ and
$$
 b_n=\left\|\mathbb E\left[\sum_{i=-n}^{-1}X_i\mid\mathcal G\right]\right\|_2,
 \qquad v(n)=\mathbb E\left[\left(\sum_{i=0}^{n-1}X_i\right)^2\right]\,.
$$
The quantity $b_n$ is exactly the reversed predictor in [the projective note](../../main/notes/projective/REPORT.md).

For $j\geq0$ put $z_j=(-j,j)$, $D_j=B(z_{j+1},z_j)$, $\mathcal D_r=\sigma(D_j:j\geq r)$ and
$$
 Z=\max(-1,D_0-\omega_{z_1}),\qquad
 \Delta_r=W_2\big(\operatorname{Law}(Z\mid\mathcal G,\mathcal D_r),\operatorname{Law}(Z\mid\mathcal G)\big)\,.
$$
Here $W_2$ is the quadratic Wasserstein distance on the real line. All conditional laws can be taken as kernels because the variables generating the sigma fields have values in countable products of real lines. The distance is measurable, for instance by using quantiles. In one dimension the squared distance equals the integral of squared quantile differences. For bounded variables this follows by maximizing the expectation of their product at a common quantile, after shifting to make both nonnegative and integrating the intersection probabilities of pairs of upper tails. Truncation proves the formula for finite second moments.

**Theorem 1. Conditional on a scalar estimate.** Suppose for some $2\leq p<\infty$, $C<\infty$ and $\alpha>1/2+1/p$ one has
$$
 \|\Delta_r\|_p\leq C r^{-\alpha}\qquad(r\geq2)\,. \tag{DY1}
$$
Then for every $a>\max(0,1+1/p-\alpha)$ one has $b_{2^k}\leq C_a 2^{ka}$ for all $k\geq0$. In particular $\sum_{n\geq1}n^{-3/2}b_n<\infty$. If $\alpha>2/3+1/p$, then (J1) holds for the reversed predictor.

The estimate (DY1) at the stated exponents is open. Theorem 2 below gives a smaller exponent using the antidiagonal information estimate (DA1). The conditional result uses only (M1), the stated cocycle properties, and elementary conditioning. An exact formula up to a summable error for the natural observation gains is given in Step 3. The argument uses two unobserved uniforms to obtain a squared Hellinger modulus of order $\delta^2\log(2/\delta)$. A single translated uniform on a unit interval has squared Hellinger distance $2\delta$ at shifts $0<\delta<1$, by integrating on the symmetric difference.

## Proof

**Step 1. Antidiagonal dynamics and observation, proved using 01.** Let $Y=I_{-1}$ and $w_j=\omega_{z_j-e_1}$. The process of antidiagonal slopes viewed at the new origin $-e_1$ is
$$
 D'_j=D_{j+1}^+-(-D_j)^++w_{j+1}-w_j,\qquad
 Y=D_0^++w_0\,.
$$
Indeed the height at $z_j-e_1$ relative to zero is $B(z_j,0)+D_j^++w_j$ by recovery and additivity. Subtract successive heights to get the formula. The new ray of observations starts with $Y$ and continues with the old ray. The $w_j$ are independent of $(\mathcal G,D)$ by the point-to-point representation on levels at least zero.

In fact $w_0$ and $\omega_{z_1}$ are independent uniforms independent of $(\mathcal G,Z,\mathcal D_2)$. For $\mathcal G$ use measurability in columns at least zero. For $\mathcal D_2$ use measurability in rows at least two. For $Z$ use the formula
$$
 Z=\max\big(-1,B(z_1+e_1,0),B(z_1+e_2,0)\big)\,.
$$
The increments on its right only use the quadrants of the two arguments of each increment. Neither quadrant contains $z_1$ or $-e_1$. Clipping at $-1$ preserves the positive part since $\omega_{z_1}\leq1$. Thus $Y=w_0+(Z+\omega_{z_1})^+$ has conditional density $p_Z(y)$ with
$$
 p_z(y)=
 \begin{cases}
 \max(0,\min(1,y-z))&0<y<1,\\
 (1-|y-1-z|)^+& y>1,\\
 0&\text{otherwise}.
 \end{cases} \tag{DY2}
$$
For $0<y<1$ the event $0<y-(z+\omega_{z_1})^+<1$ only requires $(z+\omega_{z_1})^+<y$. For $y>1$ the same event is $y-1<z+\omega_{z_1}<y$, giving the stated triangle.

**Step 2. Smoothing, proved.** Define $H^2(p,q)=\int(\sqrt p-\sqrt q)^2\,dy$ for probability densities. For $\delta=\min(1,|z-z'|)>0$,
$$
 H^2(p_z,p_{z'})\leq C\delta^2\log(2/\delta)\,. \tag{DY3}
$$
Indeed $|p_z-p_{z'}|\leq\delta$. The integrand for $M=\max(p_z,p_{z'})>0$ is at most $\min(\delta,\delta^2/M)$. For $\delta\leq1/2$ each density takes values in $(0,\delta]$ on a set of length at most $3\delta$ by (DY2). The set $0<M\leq\delta$ has length at most $6\delta$. On $M>\delta$, split according to which density is larger. Integrating $1/p_z$ on $p_z>\delta$ costs at most $1+3\log(1/\delta)$ by the slopes of the nonconstant pieces, and the same holds for $p_{z'}$. For $\delta>1/2$ use $H^2\leq 2$.

Write $p_*=\mathbb E[p_Z\mid\mathcal G]$ and $p_r=\mathbb E[p_Z\mid\mathcal G,\mathcal D_r]$, both as functions of $y$. For every $0<\kappa<1$ and integer $r\geq2$ one has
$$
 H(p_r,p_*)\leq C_\kappa \Delta_r^\kappa\,.
$$
Indeed Cauchy–Schwarz gives joint convexity of $H^2$ under mixtures with a common mixing law. Couple the two conditional laws by common quantiles. Then use (DY3) with $\delta^2\log(2/\delta)\leq C_\kappa\delta^{2\kappa}$ and Jensen's inequality.

Let $F$ be a square-integrable $\mathcal D_r$-measurable variable and $\bar F=F-\mathbb E[F\mid\mathcal G]$. Define $\Lambda F=\mathbb E[F\mid\mathcal G,Y]-\mathbb E[F\mid\mathcal G]$. By conditioning on $Y$ with density $p_*$ and using Step 1,
$$
 \|\Lambda F\|_2^2
 =\mathbb E\int_{p_*>0}\frac{\operatorname{Cov}(F,p_Z(y)\mid\mathcal G)^2}{p_*(y)}\,dy
 \leq 4\mathbb E\big[\bar F^2 H^2(p_r,p_*)\big]\,. \tag{DY4}
$$
For the inequality write the conditional covariance as $\mathbb E[\bar F(\sqrt{p_r}-\sqrt{p_*})(\sqrt{p_r}+\sqrt{p_*})\mid\mathcal G]$. The conditional expectation of $(\sqrt{p_r}+\sqrt{p_*})^2$ is at most $4p_*$. In particular for $q=2p/(p-2\kappa)$, Hölder gives
$$
 \|\Lambda F\|_2\leq C_\kappa\|F\|_q \|\Delta_r\|_p^\kappa\,. \tag{DY5}
$$

**Step 3. Separation of the remote block, proved using 01.** Choose $0<\epsilon<1$. Let $m\geq1$, $s\geq m+1$ and $r=\max(2,\lfloor s^{1-\epsilon}\rfloor)\leq s$. Write
$$
 M_l^r=\max_{r\leq j\leq l}\left(L(-le_1,z_j)+\sum_{i=r}^{j-1}D_i\right)\qquad(l=s,s+m),
 \qquad F_{s,m}=\mathbb E_{<0}[M_{s+m}^r-M_s^r]-m\mu\,.
$$
The expectation integrates only the weights on levels strictly below zero. The resulting function is measurable in $\mathcal D_r$. All the paths used have columns at most $-r$. Hence their weights are independent of $(\mathcal G,Y,D)$ jointly, since $Y$ only uses columns at least $-1$ and $D$ only uses levels at least zero.

For the centered block $U_{s,m}=B(-(s+m)e_1,-se_1)-m\mu$ one has, for each finite $q\geq2$,
$$
 \|U_{s,m}-(M_{s+m}^r-M_s^r-m\mu)\|_q
 \leq C_{q,\epsilon}\exp(-c_{q,\epsilon}s^{\epsilon/6})\,. \tag{DY6}
$$
Indeed the unrestricted maximum from $-le_1$ with terminal heights $B(z_j,0)$ equals $B(-le_1,0)$ by domination and recovery. For an exit $j<r$, the $l-j$ horizontal steps occur in at most $j+1\leq r$ runs. For sufficiently large $s$ one run has length at least $s^\epsilon/2$. A union bound over at most $(l+1)^2$ potential starts and (M1) of 01 with exponent $1/6$ bound the probability by $C_\epsilon\exp(-c_\epsilon s^{\epsilon/6})$, since $l\leq2s$. If both unrestricted maxima have exits at least $r$, the common term $B(z_r,0)$ cancels. The $2q$ norms of the unrestricted and restricted maxima are at most $C_q s$ by the bounds $0\leq L\leq l$ and $\sum_{i<l}|D_i|$ on the absolute terminal terms. Hölder and absorption of the polynomial factor prove (DY6), including small $s$ by changing the constant.

In particular $\|F_{s,m}\|_q\leq \|U_{s,m}\|_q+C_{q,\epsilon}\exp(-c_{q,\epsilon}s^{\epsilon/6})$ and
$$
 \|\Lambda U_{s,m}-\Lambda F_{s,m}\|_2\leq C_\epsilon\exp(-c_\epsilon s^{\epsilon/6})\,.
$$
Here we used independence of the integrated slab and that $\Lambda$ is an orthogonal projection. Put $a_m=\|\mathbb E[U_{m,m}\mid\mathcal G]\|_2$. Then
$$
 \left|a_m-\left(\sum_{s=m+1}^\infty\|\Lambda F_{s,m}\|_2^2\right)^{1/2}\right|
 \leq C_\epsilon\exp(-c_\epsilon m^{\epsilon/6})\,. \tag{DY7}
$$
To verify this, project $U_{m,m}$ on the decreasing sigma fields $\sigma(I_i:i\geq j)$ for $j\geq0$. Their tail is trivial by inclusion in the decreasing independent column tails. The squared norm of the $j$th orthogonal difference equals $\|\Lambda U_{m+j+1,m}\|_2^2$ by translation. Apply the triangle inequality in the square sum and decrease $c_\epsilon$ to absorb the tail summation. The identity in (DY4) and (DY7) give an estimate in both directions without (DY1).

For every deterministic slab, the difference of maxima above is increasing in each $D_i$. More precisely, when the profile $d$ is replaced by $d'$, its increase is bounded above by
$$
 \max_{r\leq k\leq l\leq s+m}\sum_{i=k}^{l-1}(d'_i-d_i)\,.
$$
Indeed take a maximizing exit $l$ for the longer start with $d'$ and $k$ for the shorter start with $d$. When $l\geq k$, compare at the same exits. When $l<k$, the two paths cross, since at level $-s$ the longer path has horizontal coordinate at most $-s$, and at level zero it ends strictly farther right. Exchange tails at the intersection. This gives feasible paths for the longer start with $d$ and the shorter start with $d'$, with the same combined reward, so the increase is nonpositive. Interchanging $d,d'$ proves monotonicity.

**Step 4. Bootstrap, proved under (DY1).** Write $\lambda=\alpha\kappa(1-\epsilon)$ and take $P>q$. Choose $\theta\in(0,1)$ by $1/q=\theta/2+(1-\theta)/P$. Taking $\kappa$ sufficiently near one, $\epsilon$ sufficiently small and $P$ sufficiently large makes
$$
 \eta=\lambda-\tfrac12-\tfrac{1-\theta}{2}>0\,,
$$
since $\lambda\to\alpha$ and $1-\theta\to2/p$ in these limits. Throughout this step constants may depend on $p,C,\alpha,\kappa,\epsilon,P$, the fixed law and the fixed direction.

Suppose $\sqrt{v(m)}\leq C_0m^\beta$ at dyadic $m$ for some $1/2\leq\beta\leq1$. This holds initially with $\beta=1$ by the triangle inequality. By interpolation,
$$
 \|U_{s,m}\|_q\leq \|U_{s,m}\|_2^\theta\|U_{s,m}\|_P^{1-\theta}
 \leq C' m^{\theta\beta+1-\theta}\,,
$$
since $\|U_{s,m}\|_P\leq m\|X_0\|_P$. Using (DY1), (DY5), (DY6) and $r\geq s^{1-\epsilon}/2$ gives
$$
 \|\Lambda F_{s,m}\|_2\leq C' m^{\theta\beta+1-\theta}s^{-\lambda}\,.
$$
Since $\lambda>1/2$, summation in (DY7) shows for dyadic $m$
$$
 a_m\leq C' m^{e(\beta)},\qquad
 e(\beta)=\beta+(1-\beta)(1-\theta)+\tfrac12-\lambda\leq\beta-\eta\,.
$$
Split the reversed block at $2^k$ into the nearest increment and the dyadic blocks underlying $a_{2^j}$ for $0\leq j<k$. This gives $b_{2^k}\leq b_1+\sum_{j<k}a_{2^j}$.

For completeness put $w_m=\sqrt{v(m)/m}$. By stationarity the covariance of consecutive blocks of length $m$ has absolute value at most $b_m\sqrt{v(m)}$, by conditioning the left block on the right ray. Therefore $|w_{2m}^2-w_m^2|\leq w_m b_m/\sqrt m$. Division by $w_{2m}+w_m$ when positive gives $|w_{2m}-w_m|\leq b_m/\sqrt m$, also valid when both vanish. Set $\eta_0=\min(\eta,1/4)$. The bound on $a_m$ gives $b_m\leq C' m^{\beta-3\eta_0/4}$ at dyadic lengths, since $\beta-3\eta_0/4$ is positive and exceeds $e(\beta)$. If $\beta\geq1/2+\eta_0/2$, summing the estimate for $w_m$ gives $\sqrt{v(m)}\leq C''m^{\beta-\eta_0/2}$ on dyadics. Indeed the exponent of each dyadic summand is $\beta-1/2-3\eta_0/4$, strictly less than $\beta-1/2-\eta_0/2$, and at equality $\beta=1/2+\eta_0/2$ the sum converges. If $1/2\leq\beta<1/2+\eta_0/2$, the exponent of $b_m$ is below $1/2$, hence $w_m$ is bounded on dyadics. After finitely many iterations $\beta=1/2$ is thus valid.

Finally $e(1/2)=1+(1-\theta)/2-\lambda$ can be made arbitrarily close to $1+1/p-\alpha$. The preceding dyadic splitting gives the asserted bound for any strictly larger positive exponent $a$. For $a<1/2$, stationarity, the tower property and the triangle inequality give $b_{n+l}\leq b_n+b_l$, hence $b_n\leq C_a'n^a$ by binary expansion. This gives the stated summability. $\square$

## Inverting the observation on scalar laws

**Theorem 2. Proved at the scope of (DA1).** For every finite $p\geq2$ and $r\geq2$,
$$
 \|\Delta_r\|_p\leq C_p r^{-1/(8p)}\log^{4+1/p}(2r)\,. \tag{DY8}
$$
Here we use [the antidiagonal information estimate (DA1)](diagonal.md) at its author scope, including the coalescence input of [07, Step 2](../../main/results/07-variation/proof.md). The new step is inversion of the observation kernel. This concerns the clipped law defined above, since every value $z\leq-1$ gives the same density.

**Step 1. Transport by a primitive, proved.** For probability laws $\nu,\nu'$ on $[-1,R]$, $R\geq1$, let $F$ be the difference of their distribution functions. Then
$$
 W_2^2(\nu,\nu')\leq 4\int_{-1}^R\left|\int_x^R F(t)\,dt\right|dx\,. \tag{DY9}
$$
Let $X(u),X'(u)$ be the two quantiles at $0<u<1$. Let $O_+$ be the union of the open intervals $(X(u),X'(u))$ when $X(u)<X'(u)$, and $O_-$ the union of $(X'(u),X(u))$ when $X'(u)<X(u)$. These two open sets are disjoint by monotonicity of both quantiles. Let $\psi(x)$ be the distance to $O_+^c$ minus the distance to $O_-^c$. This function is one-Lipschitz. Indeed each distance has that bound and points of opposite signs are separated by a zero. It vanishes at both endpoints of $[-1,R]$. Fubini gives
$$
 \int_{-1}^R\psi(t) F(t)\,dt
 =\int_0^1\int_{X(u)}^{X'(u)}\psi(t)\,dt\,du
 \geq\tfrac14\int_0^1|X(u)-X'(u)|^2\,du\,.
$$
The last inequality integrates the distance to the nearer endpoint over each interval, with the sign chosen by its orientation. Integration by parts on the left using $|\psi'|\leq1$ proves (DY9).

**Step 2. A twofold inverse, proved.** For the same two laws put $g(y)=\int p_z(y)\,(\nu-\nu')(dz)$ with the density (DY2). Then
$$
 W_2^2(\nu,\nu')\leq 4(R+2)^2\|g\|_1\,. \tag{DY10}
$$
Put $A(y)=\int_{y-1}^y F(x)\,dx$ for $y>0$. The ramp in (DY2) gives $g(y)=A(y)$ for $0<y<1$ because $\max(0,\min(1,y-z))=\int_{y-1}^y\mathbf1_{z\leq x}\,dx$. The triangle is the difference of this ramp at $y$ and $y-1$, so $g(y)=A(y)-A(y-1)$ for $y>1$. Iteration gives $\int_0^{R+1}|A(y)|\,dy\leq(R+2)\|g\|_1$. For $-1<x<R$ we have $\int_x^R F(t)\,dt=\sum_{j\geq1}A(x+j)$ since these unit intervals partition $[x,\infty)$ up to endpoints. Only $j\leq R+2$ can contribute. Integrating the resulting absolute bound and using (DY9) gives (DY10).

**Step 3. The conditional laws, proved using (DA1) and 01.** Since $\mathcal D_r$ lies in the weights on rows at least $r$, the exterior version of (DA1) with horizontal translation to $-e_1$ gives
$$
 \mathbb E\int p_r(y)\log\frac{p_r(y)}{p_*(y)}\,dy
 =\mathsf I(Y;\mathcal D_r\mid\mathcal G)
 \leq C r^{-1/4}\log^2(2r)\,.
$$
Here $\mathsf I$ denotes conditional mutual information with natural logarithms. The inequality follows also by convexity of the relative entropy in its first argument when projecting the conditional density to a smaller field. By Cauchy–Schwarz, $\|p_r-p_*\|_1\leq2 H(p_r,p_*)$. The pointwise inequality $-\log u\geq2(1-\sqrt u)$ gives $H^2(p_r,p_*)\leq\int p_r\log(p_r/p_*)$. Thus
$$
 \mathbb E\|p_r-p_*\|_1\leq C r^{-1/8}\log(2r)\,.
$$

For $R\geq1$ apply (DY10) to the two conditional laws of $Z\wedge R$, and call their distance $\Delta_{r,R}$. The expected change of each mixture density in $L^1$ is at most $2\mathbb P(Z>R)$ since only that event changes the kernel. Hence
$$
 \mathbb E\Delta_{r,R}^2\leq C(R+2)^2\big(r^{-1/8}\log(2r)+\mathbb P(Z>R)\big)\,.
$$
Since $\Delta_{r,R}\leq R+1$, multiplication by $(R+1)^{p-2}$ bounds its $p$th moment. By coupling each conditional variable to its truncation and using conditional Jensen, $\|\Delta_r-\Delta_{r,R}\|_p\leq2\|(Z-R)^+\|_p$. From (M1) with increment exponent $1/4$, $\mathbb P(Z>u)\leq C\exp(-c u^{1/4})$ for $u\geq1$. Take $R=(C_p'\log(2r))^4$ with $C_p'$ large. The tail and the $p$th moment of the positive excess are then $O(r^{-2})$, by decreasing $c$ to absorb the polynomial in the tail integral. Substitution gives (DY8). $\square$

**Limitation of the inversion. Proved.** Without extra hypotheses on the scalar prior, no bound $W_2^2\leq C\|g\|_1^{1+\epsilon}$ holds for $\epsilon>0$ even on $[0,1]$. Take the laws assigning masses $1/2+t,1/2-t$ to $0,1$ and then exchanging them, with $0<t<1/4$. The squared transport distance is $2t$, whereas $\|g\|_1=2t\|p_0-p_1\|_1$. Also the relative entropy between the observation densities is $O(t^2)$. Indeed each density is at least $(p_0+p_1)/4$, and $\log x\leq x-1$ bounds relative entropy by the integral of the squared density difference divided by the second density. This example only addresses unrestricted scalar priors.

## Remaining estimate

The exponent $1/(8p)$ in (DY8) is below the thresholds in Theorem 1. The missing estimate is (DY1) with $\alpha>1/2+1/p$ for summability or $\alpha>2/3+1/p$ for (J1). One could instead bound the conditional covariances in (DY4) for the specific increasing functionals in Step 3 of Theorem 1. The calculation here gives no such bound.
