# A criterion at one observation time

Use [Theorem 1](transport.md), [Theorem 2](current.md) and [Proposition 3](pairs.md). For real $\varphi,\psi\in C_c^\infty(\mathbb R)$ put $d_j^\psi=\psi_j-\psi_{j+1}$, where $\psi_j=\psi(j/n)$, and set
$$
 K_{ij}^{\varphi,\psi}=\varphi_i d_j^\psi-\varphi_j d_i^\psi,\qquad
 \mathcal Q_n(\varphi,\psi;f)
     =\frac1n\sum_{i<j} K_{ij}^{\varphi,\psi} Q_{ij}^{(n)}(f).
$$
Unless specified otherwise $f$ observes just $Y_n(\psi)$, so $Q_{ij}^{(n)}(f)$ uses this same function $\psi$ on the updated bottom state of the pair. These weights are signed and their absolute sum including the factor $1/n$ is bounded independently of $n$.

**Theorem 4.** For $\varepsilon<1/2$ the variance of $B(0,me_1)$ divided by $m$ converges if and only if for some $\delta$
$$
 \frac1n\sum_{k=1}^n q(k)\longrightarrow\delta .
 \tag{ST15}
$$
In this case $0\le\delta\le\varepsilon$ and the limiting normalized variance is $\mu_1^2(1-2\delta)$. The Brownian functional limit holds if and only if (ST15) holds and for every real $\psi\in C_c^\infty(\mathbb R)$, $u\in\mathbb R$, with $f_u(x)=e^{iux}$,
$$
 \mathcal Q_n(\psi,\psi;f_u)
    -\mathcal Q_n(\psi,\psi;1) E f_u(Y_n(\psi))\longrightarrow0.
 \tag{ST16}
$$
The variance parameter is then $\sigma_B^2=\mu_1^2(1-2\delta)>0$.

This is a reduction. It concerns the mean and weighted averages of a backward pair at two different stations at **one time**. The ingredients are the two-clock estimates of [29](../29-clock/check-input.md) and (ST1)–(ST14). In particular the condition on the marks is necessary only in the tested form given here.

## A weak identity

For a bounded $C^2$ function $f$ with bounded first and second derivatives, we first show
$$
 \frac vr E\big[Y_n(\varphi) f(Y_n(\psi))\big]
   =\left(\int\varphi\psi\right) E f'(Y_n(\psi))
                  -\mathcal Q_n(\varphi,\psi; f')+o(1).
 \tag{ST17}
$$
Complex tests use the real and imaginary parts. By [P1, first line](../../checks/c2-0411/pairs.md),
$$
 r^{-1} E\big[(c_i-r) f(Y_n(\psi))\big]
 =\mathcal M\big[B_i\{f(Y_n(\psi,H^1))-f(Y_n(\psi,H^0))\}\big].
$$
Here the notation $Y_n(\psi,H)$ means evaluation at a given profile. The identity passes to the line at every fixed $n$ as in Proposition 3, using (ST14) to dominate by a finite sum of pair integrals with convergent tails. The first difference in the argument is $n^{-1/2}\sum_j d_j^\psi A_j$. Taylor expansion at $H^0$ leaves an error bounded in absolute integral by $C n^{-1}$, since the square is at most $n^{-1}\|\psi'\|_1\sum_j |d_j^\psi| A_j$ before multiplication by $B_i$. Sum with weights $\varphi_i/\sqrt n$ and use (ST6) for the left side. For $i<j$ the integrated product $B_i A_j$ with the weight $f'$ equals $E f'(Y_n(\psi))-Q_{ij}^{(n)}(f')+O(n^{-1/2})$ by (ST11). For $i>j$ it equals $Q_{ji}^{(n)}(f')$ and for $i=j$ it is zero. Now $\sum_{j>i}d_j^\psi=\psi_{i+1}$. Collecting terms gives (ST17).

## Scalar part

First one has
$$
 \frac vr E[Y_n(\varphi)Y_n(\psi)]
 =\int\varphi\psi-\frac1n\sum_{i<j} K_{ij}^{\varphi,\psi}q(j-i)+o(1).
 \tag{ST18}
$$
Use a smooth clipping of the identity agreeing on $[-A,A]$ with uniformly bounded first derivative, for fixed $A$ in (ST17). By (ST7) and (ST1) the $Y_n$ have uniformly bounded fourth moments. Thus removing the clipping on the left costs $o_A(1)$ uniformly in $n$. For the last term use (ST12) on the absolute difference of the derivatives and then $A\to\infty$, since the test is bounded Lipschitz at each fixed $A$. This proves the claim.

For clarity view the right side along a subsequence where the step functions $q(\lfloor nx\rfloor+1)$ on $x>0$ have weak star limit $q_*(x)$ on compact intervals. Such subsequences always exist by (ST12) and separability of $L^1$ on each bounded interval. Then
$$
 \lim \mathcal Q_n(\varphi,\psi;1)=
 \int_{x<y} [\varphi(y)\psi'(x)-\varphi(x)\psi'(y)]q_*(y-x)\,dx\,dy.
 \tag{ST19}
$$
Indeed sum first at fixed distance $j-i$, approximate $n d_i^\psi$ uniformly by $-\psi'(i/n)$ and use the uniform Riemann approximation in the first coordinate, with compact support in distance. All errors tend to zero by boundedness. In particular (ST15) implies every such limit is the constant $\delta$, by testing intervals with one endpoint zero and then subtracting. In that case (ST19) is $2\delta\int\varphi\psi$.

By (ST1) the profiles have uniformly bounded moments of every fixed order on each compact, including for their supremum by the dyadic argument in Theorem 1. Along any subsequence where $X_n$ converges in law to $X$, (ST7) implies joint convergence of $Y_n(\varphi)$ to
$$
 Y(\varphi)=-\int \varphi'(x) X(x)\,dx
$$
for finite lists of functions, with convergence of second moments. Consequently (ST15) gives covariance $(r/v)(1-2\delta)\int\varphi\psi$ for these variables. Approximation of interval indicators by convolution with a smooth compactly supported probability density on shrinking intervals gives the corresponding covariances of increments of $X$. This follows also in second norm since $\|X(y)-X(x)\|_2\le C|y-x|^{1/2}$ by (ST1). The label inversion in Theorem 1 and uniform integrability from (T3) of [transfer](../../checks/c2-0411/transfer.md) give normalized variance $(1-2\delta)/r^2$ in the limit. This holds for every subsequence.

Conversely suppose the label variance ratio has limit $d$. Take any joint subsequence for $X$ and $q_*$. By the inversion and uniform integrability, $X$ has stationary increments with $E X(x)^2=\chi |x|$, $\chi=r^3 d/v$. It is centered by (ST5) and stationary increments. Polarization or approximation by step functions now gives $E Y(\varphi)Y(\psi)=\chi\int\varphi\psi$. Thus (ST19) must equal $(1-\chi v/r)\int\varphi\psi$. For $\varphi$ supported strictly to the left of $\psi$ this means
$$
 \int_{x<y}\varphi(x)\psi'(y)q_*(y-x)\,dx\,dy=0 .
$$
Choose $\psi$ compactly supported in $(0,\infty)$ and let $\varphi$ approximate a point mass at zero. Translation continuity of the smooth factor gives $\int_0^\infty\psi'(y)q_*(y)dy=0$. Hence $q_*$ is constant almost everywhere there, by the zero distributional derivative. Testing overlapping functions identifies the constant as $\delta=(1-r^2 d)/2$. Testing the interval $(0,1)$ shows (ST15).

## Nonlinear part

Assume (ST15) and (ST16). In (ST17) put $\varphi=\psi$ and $f=f_u$. Along a subsequence converging to $X$, its limit is
$$
 E[Y(\psi)e^{iuY(\psi)}]=
 iu\frac rv(1-2\delta)\left(\int\psi^2\right) E e^{iuY(\psi)}.
 \tag{ST20}
$$
The resulting differential equation of the characteristic function with value one at zero has the unique solution $\exp[-u^2(r/v)(1-2\delta)\int\psi^2/2]$. Applying this to every $\psi$, hence also to their linear combinations, identifies a joint Gaussian law for the smoothed increments. The interval approximation above gives a two-sided Brownian motion of variance rate $r(1-2\delta)/v$. All subsequences give the same law, so the limit and (ST2) prove sufficiency.

Conversely, the Brownian limit gives the scalar convergence by uniform integrability. Then (ST15) holds, and (ST20) is the Gaussian identity for each subsequential profile, of known variance rate. Comparing to (ST17) gives (ST16) at $u\ne0$ after division by $iu$. At zero (ST16) is an identity. $\square$

## Direct scalar formula

Put $\alpha=v/r$ and $v_B(m)=\operatorname{Var} B(0,me_1)$. Independently of either condition in the theorem,
$$
 \frac{r^2 v_B(m)}m
 =1-\frac2{\alpha m}\sum_{1\le k\le\alpha m}q(k)+o(1).
 \tag{ST21}
$$
To see this, take the same joint subsequences for $X,q_*$ as in (ST19). Use $\varphi=\psi$ given by the convolution of $\mathbf1_{[0,t]}$ with a smooth symmetric probability density of support $[-d,d]$, $0<2d<t$. As $d\downarrow0$, (ST19) tends to $2\int_0^t q_*(u)du$. In fact the term with $\psi'(x)$ equals
$$
 \int \psi'(x)\int_0^\infty \psi(x+u)q_*(u)\,du\,dx .
$$
For $x$ within $d$ of zero the inner expression differs from $\int_0^t q_*$ by $O(d)$, and for $x$ within $d$ of $t$ it is $O(d)$, by the sup bound on $q_*$. The derivative has mass $+1$ and $-1$ on the two neighborhoods. The other term gives the same answer by reflection. Thus (ST18) yields
$$
 \frac vr E X(t)^2=t-2\int_0^t q_*(u)\,du .
$$
Use $t=\alpha$ and the label inversion, which gives $v_B(m)/m\to E X(\alpha)^2/r^2$ along this joint subsequence with $n=m$. The integral is the subsequential limit of $m^{-1}\sum_{k\le\alpha m}q(k)$. This proves (ST21) by subsequence extraction. Its error here has no asserted power.

The number $q(k)$ also has the ordinary covariance expression
$$
 q(k)=1-\frac1r E[(c_0-r)(Z_k-Z_0)]\quad(k>0).
 \tag{ST22}
$$
Indeed the first identity (P1) gives the expectation divided by $r$ as $\mathcal M[B_0 A_k]=1-q(k)$. On the line apply it first with clipped height differences. Their Lipschitz constants stay bounded, the differences are integrable by (ST1), and (ST11) dominates the integrands. This proves (ST22) without assuming uniform integrability of queue sizes on the rings.

