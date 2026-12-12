# A geometric conditional tail beyond the first gap

Let the service law have mass $q$ at zero and mass $p_b=(1-q)(1-s)s^{b-1}$ at each $b\geq1$, with $0<q,s<1$. We use the stable stationary queue of [(QH1)](horizontal.md).

**Theorem 1. Author proof, unreviewed.** Suppose the input is a stationary ergodic fixed point and there is a deterministic $0<a<1$ such that
$$
 \mathbb P(A_1=b+1\mid A_{\leq0})=a\mathbb P(A_1=b\mid A_{\leq0})
 \quad\text{almost surely for all }b\geq2.
$$
Then $q+s=1$.

The two probabilities at zero and one are allowed to depend on the infinite past. The proof uses a two-step conditional queue identity and compares its action on two functions of the past.

**Step 1. Author proof of the operator identity.** Let $e$ denote the constant one on the past of the fixed point. For bounded measurable $v$ on pasts set
$$
 X_b v=\mathbb E[\mathbf1_{\{A_1=b\}}v(A_{\leq1})\mid A_{\leq0}],
 \quad
 H_d v=\mathbb E[\mathbf1_{\{A_1-J_0=d\}}v(A_{\leq1})\mid D_{\leq0}]
 \quad(d\geq1).
$$
Each past is indexed to end at its displayed terminal time. We identify functions of the output past and input past by their common law. These operators are well-defined on bounded functions modulo null sets. For $b,d\geq1$,
$$
 X_b H_d=\sum_{j=0}^{b-1}p_j H_{b-j}X_{j+d}+\frac{p_b}{q}X_0 H_{b+d}.
 \tag{QT1}
$$
Indeed, on observing $D_1=b$ with positive idle gap $b-j$, the sojourn is $j=W_1$ and the next idle gap is $d$ exactly when $A_2=j+d$. This gives the sum, since conditional on the input through time one the extra observations through that time involve only the independent services. If the first idle gap is zero, changing the fresh service from zero to $b$ increases the first sojourn by $b$ and raises the threshold for the second idle gap by $b$. This gives the last term.

**Step 2. Author proof of the conditional generating functions.** Suppose $l=1-q-s\ne0$. Put
$$
 \eta=\frac l{1-s},\qquad \rho=\frac s{1-s},\qquad
 n(z)=1+\eta(z-1),\qquad d(z)=1-\rho(z-1).
$$
The service generating function is $P(z)=n(z)/d(z)$. We have $a\geq s$ by domination of the service by the output gap. Equality would contradict [past.md](past.md), Corollary 2 since the unconditional output law is unbounded. Thus $a>s$.

The conditional next-gap generating function $G(z)=\sum_{b\geq0}z^b X_b e$ has numerator of degree at most two over $1-az$. As in the proof of Corollary 2 in [past.md](past.md), the next idle gap has conditional generating function over the same denominator with numerator degree at most two, since clipping by the sojourn preserves this bound. Multiplication by $P$ gives $G$ on the output past. Thus $n(z)$ divides the numerator of $G$. Normalizing at one gives a bounded real function $g$ of the past such that
$$
 G(z)=n(z)\left(1+a g\frac{z-1}{1-az}\right).
$$
Replacing $n$ by $d$ gives the conditional idle generating function. Put $f=e-g$, $L_b=(1-a)a^{b-1}$, $c=a n(1/a)$, $h=a d(1/a)$ and $R=c/h=P(1/a)>1$. For $b\geq1$ the coefficients are
$$
 X_b e=c L_b g+\eta\mathbf1_{\{b=1\}}f,\qquad
 H_b e=h L_b g-\rho\mathbf1_{\{b=1\}}f .
 \tag{QT2}
$$

**Step 3. Author proof of a recurrence in the gap value.** Apply (QT1) to $e$ with $d\geq2$ and divide by $hL_d$. This gives
$$
 X_b g=R\sum_{j=0}^{b-1}p_j a^j H_{b-j}g+\frac{p_b}{q}a^b X_0 g.
$$
Applying (QT1) to $e$ at $d=1$ and subtracting $hL_1$ times this equation leaves $-\rho X_b f=q\eta H_b f$. Set $r=\rho/(q\eta)$, so
$$
 H_b f=-r X_b f.
 \tag{QT3}
$$
Substitute $H_b g=H_b e+r X_b f$ and $X_b g=X_b e-X_b f$ in the first equation of this step. With $\sum_{j\geq b}p_j=(1-q)s^{b-1}$ this yields
$$
 X_b f+Rr\sum_{j=0}^{b-1}p_j a^j X_{b-j} f
 =cL_b(1-q)s^{b-1}g+
 (\eta\mathbf1_{\{b=1\}}+R\rho p_{b-1}a^{b-1})f-
 \frac{p_b}{q}a^b X_0g.
$$
Multiply by $z^b$, sum over $b\geq1$ and multiply by $1-asz$. With $T(z)=\sum_{b\geq1}z^b X_b f$, this gives the formal power series identity
$$
 (A+Bz)T(z)=Cz+a\eta s(R-1)z^2 f,
$$
where $C=c(1-a)(1-q)g+(\eta+R\rho q)f-a p_1 X_0g/q$ and
$$
 A=1+R s/l=\frac{a(1-q)(1-s)}{l(a-s)}\ne0,\qquad B=as(R/q-1)>0.
$$
Put $\kappa=-B/A$. Then
$$
 X_{d+1} f=\kappa X_d f\ \text{ for }d\geq2,\qquad
 w=X_1 f-\kappa^{-1}X_2 f=\frac{a\eta s(R-1)}B f.
 \tag{QT4}
$$

**Step 4. Author proof of the contradiction.** Apply (QT1) to $f$ at $d=1$ and subtract $\kappa^{-1}$ times the equation at $d=2$. By (QT3) and (QT4) all terms on the right cancel except the one at $j=0$. The result is
$$
 -r X_b w=q H_b w.
$$
Since $w$ is a nonzero scalar multiple of $f$, comparison with (QT3) gives $X_b f=0$ for every $b\geq1$, and (QT4) gives $f=0$. Then $G$ is deterministic, so the fixed point is i.i.d. Theorem 1 of [horizontal.md](horizontal.md) gives geometric service, contradicting $l\ne0$.

**Scope.** This excludes the fixed conditional tail ratio starting at gap two for nongeometric Bernoulli-geometric services. It does not exclude approximate tail ratios, a fluctuating tail parameter, or more general infinite-memory kernels.
