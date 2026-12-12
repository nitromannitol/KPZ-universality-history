# Absolute summability of the two-field contact terms

Here only the uniform law, stationary Busemann limits and moments in [01](../../results/01-moments/proof.md) are used unconditionally. Use the upward filtration $\mathcal H_s$ of [the stopped identity](stop.md). A difference $F=H(A)-H(B)$ can be either horizontal with $A$ west of $B$ on row zero, or between two vertices in increasing column order on the antidiagonal through zero. The same choices are available independently for $G$. For $s\ge0$ write
$$
 y_s(F,j)=\mathbf1_{\{P_s(A)=j\}}-\mathbf1_{\{P_s(B)=j\}},
$$
with a start strictly above level $s$ assigned $\partial$ as in that proof. In the coupling of [the covariance formula](contact.md) with retention parameter $r$ and special site $j$, denote the two realizations by superscripts 1 and 2. Put
$$
 \mathcal A_s(F,G)=\int_0^1\sum_j\mathbb E\big[
 K(u,v)|y_s^1(F,j)y_s^2(G,j)|\big]\,dr,\qquad
 K(u,v)=\min(u,v)-uv .
$$
The variables $u,v$ are independent uniforms at the special site and the upper profiles are independent above that level. For adjacent increments this includes both adverse terms of (TC2) and the favorable terms, all without signs.

For $a\ge0$ define
$$
 \mathcal L_a(F)=\int_{\mathbb R}
 \sqrt{\mathbb E\operatorname{Var}(\mathbf1_{\{F\ge\theta\}}\mid\mathcal H_a)}
 \,d\theta .
$$
These quantities are finite since the unconditional variance dominates the expected conditional variance and $F$ has a fourth moment.

**Theorem 1. Author proof.** For every integer $a\ge0$,
$$
 \sum_{s\ge a}\mathcal A_s(F,G)\le \mathcal L_a(F)\mathcal L_a(G).        \tag{AS1}
$$
In particular even the outer contribution in (TC2) is summable at fixed lengths, without any assumption on the variance growth. For $F,G$ the adjacent differences of [the stopped identity](stop.md), put $h=n$ in the horizontal case and $h=0$ in the antidiagonal case. For $a>h$, $b=a-h$, (AS1) gives
$$
 \sum_{s\ge a}\mathcal A_s(F,G)
 \le C mn\left[\log^4(2b)\,V_b(1)+b^{-6}\right].                       \tag{AS2}
$$
Here $V_b(1)$ is the absolute mean difference of the antidiagonal unit gaps with independent upper profiles above a common slab of depth $b$, as in [the upward estimate](upward.md). In (AS2) the exponent 6 can be replaced by any fixed positive number with a change of constant. Under a variance power strictly below two in the antidiagonal increments, $V_b(1)$ is bounded by a negative power of $b$ as detailed below. Without that hypothesis the right side of (AS1) still tends to zero at every fixed pair of lengths.

## Proof

Fix $s,j,r$. Condition on the lower layers $\mathcal H_s$, the random subset of sites other than $j$ whose uniforms are retained at level $s$, and those retained values. Write $\mathcal D$ for these data. It is enough to use the union of the finite cones of both pairs of starts, padding unused sites where needed. After placing a value $w$ at $j$, the two histories are conditionally independent and identically distributed on the remaining random inputs. The differences in a generic history will be written $F(w)$, $G(w)$. For $0<u<v<1$ set
$$
 D_{s,j,r}(F;u,v)=\mathbb E[|F(v)-F(u)|\mid\mathcal D].
$$
Both values in this difference use the same history. As a function of its own terminal weight $w$, $F(w)$ is monotone in each fixed history, though the orientation can depend on that history. Indeed it is a difference of maxima with each derivative either zero or a unit step from zero to one. The derivative is $y_s(F,j)$ at that weight almost everywhere. If a start is strictly above $s$, its height is held fixed relative to a common reference above both starts and $s$. Hence
$$
 \int_0^1\int_0^1 \mathbb E[K(w,z)|y_s^1(F,j;w)y_s^2(G,j;z)|]\,dw\,dz
 =
 \int_{0<u<v<1} \mathbb E[D_{s,j,r}(F;u,v)D_{s,j,r}(G;u,v)]\,du\,dv. \tag{AS3}
$$
On the left the special uniforms are set to the indicated values and the expectation is over everything else, at the fixed retention parameter. In fact both absolute differences integrate the absolute derivatives over $[u,v]$. Conditional independence gives the two factors, and integrating the event $u<\min(w,z)\le\max(w,z)<v$ gives $K(w,z)$. The left side of (AS1) is therefore a scalar product of two nonnegative functions of all the variables $s,j,r,u,v,\mathcal D$ on the right, with counting measure in $s,j$ and Lebesgue measure in $r,u,v$.

Take the threshold $U_\theta=\mathbf1_{\{F\ge\theta\}}$. Crucially its orientation as a function of $w$ is the same for all histories given $\mathcal H_s$, for almost every $\theta$. If $j$ is accessible from both starts the sign is given by $L_A(j)-L_B(j)-\theta$ as in [the proof of (ST5)](stop.md). If a start cannot use $j$, the sign is deterministic. It follows that
$$
 \begin{aligned}
 D_{s,j,r}(F;u,v)&=\int_{\mathbb R} |Q_{s,j,r}(\theta;u,v)|\,d\theta,\\
 Q_{s,j,r}(\theta;u,v)&=\mathbb E[U_\theta(v)-U_\theta(u)\mid\mathcal D].
 \end{aligned}                                                         \tag{AS4}
$$
Indeed, the threshold differences have fixed sign at each threshold, so the conditional absolute difference is the absolute value of the conditional difference. Tonelli applies to the resulting nonnegative integrand.

The squared norm of $Q(\theta)$ in the scalar product of (AS3), with $s\ge a$, is exactly
$$
 \|Q(\theta)\|^2=\sum_{s\ge a}
 \mathbb E\big|\mathbb E[U_\theta\mid\mathcal H_{s+1}]
               -\mathbb E[U_\theta\mid\mathcal H_s]\big|^2
 =\mathbb E\operatorname{Var}(U_\theta\mid\mathcal H_a).                 \tag{AS5}
$$
For the first equality differentiate the product expectation in two copies with terminal coordinates independently retained at common rate $r$, fixing $\mathcal H_s$ before that operation. Each term in the derivative is the covariance for the special uniform of two predictors with the other coordinates coupled as above. Conditional on $\mathcal D$ the two predictors agree as functions of the special uniform after integrating the remaining independent coordinates. The resulting variance is exactly the integral of $Q(\theta;u,v)^2$ over $u<v$. The product expectation interpolates between the square of the layer-$s$ predictor and the conditional second moment of the layer-$(s+1)$ predictor. This is the polynomial argument of (TC1) without differentiating the threshold indicator. The last equality in (AS5) is orthogonality of martingale differences and terminal measurability.

By (AS4), Minkowski's integral inequality and (AS5), $\|D(F)\|\le\mathcal L_a(F)$. Applying the same proof to $G$ and using Cauchy–Schwarz in (AS3) proves (AS1). Dominated convergence in the definition of $\mathcal L_a$ gives the stated convergence to zero, since the conditional variances tend to zero in mean for fixed thresholds. For a useful length bound, any $p>2$ gives $\mathcal L_a(F)\le C_p\|F-\mathbb EF\|_p$ by integrating the lesser of one and the square root of the Markov bound around the mean.

## Tail in terms of the unit increment

If $\tilde F$ is an independent conditional copy given $\mathcal H_a$, then
$$
 \int_{\mathbb R}\mathbb E\operatorname{Var}(\mathbf1_{\{F\ge\theta\}}\mid\mathcal H_a)\,d\theta
 =\tfrac12\mathbb E|F-\tilde F|.                                        \tag{AS6}
$$
This follows by integrating the squared difference of the two indicators. In particular $V_l(1)$ is nonincreasing in $l$ since expected conditional variances are nonincreasing. For an antidiagonal sum of $m$ increments the triangle inequality and translation give $\mathbb E|F-\tilde F|\le mV_a(1)$. For a unit horizontal increment starting at $x=(i,0)$ with $i<a$ use
$$
 H(x)-H(x+e_1)=\omega_x+\big(H(x+e_2)-H(x+e_1)\big)^+ .
$$
The two copies share the first term. The gap in the second term is a unit antidiagonal difference on level $i+1$. By the contraction of the positive part, the expected absolute change is at most $V_{a-i-1}(1)$. Summing the $m$ or $n$ terms and using the common lower bound $b=a-h$ on the available depths gives
$$
 \mathbb E|F-\tilde F|\le m V_b(1),\qquad \mathbb E|G-\tilde G|\le n V_b(1).
$$

The tail bound (M1) of [01](../../results/01-moments/proof.md) with exponent $1/4$ implies $\|F\|_p\le C m p^4$ for all $p\ge2$. Indeed represent $F$ by at most $2m$ signed unit increments and apply the triangle inequality after integrating their stretched exponential tails. Optimizing Markov's inequality in $p$ gives $\mathbb P(|F|\ge m x)\le C e^{-c x^{1/4}}$ for $x\ge0$. In the definition of $\mathcal L_a(F)$ the part $|\theta|>C_1m\log^4(2b)$ therefore costs at most $Cm b^{-3}$ for $C_1$ sufficiently large. On the remaining interval use Cauchy–Schwarz and (AS6) to get
$$
 \mathcal L_a(F)\le C m\big[\log^2(2b)\sqrt{V_b(1)}+b^{-3}\big].
$$
The same bound for $G$ proves (AS2). If $v_A(l)\le C_0 l^\beta$ for some $1<\beta<2$, the last step in [the two-field proof](twofields.md) and [the delayed score estimate](../../results/18-delayed/proof.md) give
$$
 V_b(1)\le C p_b^{1-\beta/2}
 \le C' b^{-(1-\beta/2)(1/(1+\beta)+\zeta)}
$$
for some $\zeta>0$. No such variance hypothesis is used in (AS1).

**Scope.** These estimates are for absolute contact costs after integrating the retention parameter and the special uniforms. They do not apply to an arbitrary fixed pair of terminal profiles. At $a=0$ the estimate by the two $\mathcal L_0$ factors allows a cost of linear order even assuming diffusive moments. A power error in the variance would require cancellation or an additional gain.
