# A Gaussian subsequential limit is Brownian

Use the i.i.d. uniform vertex law on $[0,1]$. Let $a>1/2$ be a fixed horizontal mean with a strict interior contact $\rho$ for the support of $G(x)=g(x,1)$. Use $B_a$ for the point-to-point Busemann limit as in [20](../20-profile/proof.md). This includes the selected direction of [01](../01-moments/proof.md). Define
$$
 S_i=B_a(0,ie_1)-a i,\qquad
 P_n(i/n)=-S_i/\sqrt n\quad(i\in\mathbb Z)
$$
with linear interpolation. Denote the space of continuous real functions $p$ on $\mathbb R$ with $p(x)/(1+|x|)\to0$ as $|x|\to\infty$ by $\mathcal C$, with norm $\|p\|_*=\sup_x |p(x)|/(1+|x|)$.

**Theorem 1. Conditional author claim.** Suppose
$$
 c_0\sqrt n\le\mathbb E|S_n|\le C_0\sqrt n\qquad(n\ge1).
 \tag{GT1}
$$
Then $P_n$ is tight in $\mathcal C$, and every subsequential limit in $\mathcal C$ that is a Gaussian process is a two-sided Brownian motion times a finite positive constant.

The hypothesis is imposed only at $a$. We do not assume a parabolic approximation of the shape, any limit for the variances, a bound on a spectral density, or a Gaussian law for the ordinary passage times. The theorem does not prove that a Gaussian subsequential limit exists or that its variance is unique.

Here is the main argument. If the incoming profile has a Gaussian limit, one can force it to be close after division by a large $L$ to the covariance with a smooth scalar observable, at a known probability cost. Its passage through independent rows changes the profile according to the change of the supporting plane at slopes within $O(L/\sqrt n)$ of $a$. By stationarity the outgoing profile has the same Gaussian tail for the observable. This gives a signed inequality. Reversing the test in space converts it to an equality. A spectral calculation then identifies the covariance.

## 1. Tightness, decay and covariance

By [20, (PF2)–(PF4),(PF14)](../20-profile/proof.md) and (GT1) the $q$th norm of the maximum of $|S_i|$ on $|i|\le m$ is at most $C_q\sqrt m$ for every $q\ge1$. Consequently
$$
 \|P_n(x)-P_n(y)\|_q\le C_q |x-y|^{1/2}
$$
uniformly, first at mesh points and then by linear interpolation. Indeed within one mesh interval use $\sqrt n|x-y|\le|x-y|^{1/2}$, and across intervals split off the two end pieces. These estimates imply tightness on compact intervals by the continuity criterion with $q>2$. Also the $q$th norm of $\sup_{|x|\ge R}|P_n(x)|/(1+|x|)$ is at most $C_q R^{-1/2}$ for $R\ge1$, by summation over dyadic annuli. This proves membership and tightness in $\mathcal C$ by compact exhaustion. The limits have stationary increments by approximating each translation by a mesh translation. They vanish at zero and are centered by uniform integrability. For each limit $P$ put $V(x)=\mathbb E P(x)^2$. By (GT1), the same estimates and stationarity,
$$
 c|x|\le V(x)\le C|x|,\qquad
 \mathbb E P(x)P(y)=\tfrac12[V(x)+V(y)-V(x-y)] .
 \tag{GT2}
$$

Fix a subsequence with a Gaussian limit $P$. For a real smooth function $g$ of compact support put
$$
 X(g)=-\int g'(x)P(x)\,dx,\qquad
 f(x)=\mathbb E[P(x) X(g)],\qquad Cg(x)=f'(x).
$$
Thus $f(0)=0$ and $|f(x)|\le C_g\sqrt{|x|}$. From (GT2), $Cg$ is convolution with $V''/2$ in the distribution sense. In particular $C$ commutes with reflection and translation. The function $f$ is smooth. Writing $(\tau_x g)(y)=g(y-x)$ gives
$$
 f(x+u)-f(x)=\mathbb E[P(u) X(\tau_{-x}g)]
$$
by stationarity of increments. Differentiating this identity in $x$ any fixed number of times, the corresponding increments of the derivatives are bounded by $C_g\sqrt{|u|}$ uniformly in $x$, by Cauchy–Schwarz and stationarity. Each derivative of positive order is therefore bounded, since its average on $[x,x+1]$ is a unit increment of the preceding derivative. We have
$$
 Cg(x)\longrightarrow0\quad\text{as } |x|\to\infty.
 \tag{GT3}
$$
Indeed for each fixed $u$, $\mathbb E[P(u) X(\tau_{-x}g)]\to0$ by [21, (WC8)](../21-counts/counts.md) with $\alpha=1/2$. To see this, write the translated test as an integral of $P(y-x)-P(-x)$ against $-g'(y)$. For each fixed $y$ these increment covariances are limits of normalized discrete block covariances by the moment bounds. After rounding the endpoints the lengths are at most $C_{g,u} n$ and the gaps are at least $|x| n/2$ for sufficiently large $|x|,n$. Apply (WC8) and dominated convergence. Approximate $f'$ by a fixed positive step difference quotient, with uniform error tending to zero as the step decreases. This proves (GT3). Also
$$
 \int g Cg=\int -g'f=\mathbb E X(g)^2 .
$$

## 2. A rescaled change of supporting plane

Use a positive integer $L$ and set
$$
 r=n/L^2,\qquad m=m(\lceil r\rceil,a),\qquad d=1/\sqrt r,\qquad B=L\sqrt n=L^2\sqrt r.
$$
Take $n\to\infty$ along the chosen subsequence at fixed $L$, then $L\to\infty$. We write $o(1)$ in this order, taking a limit superior in $n$ for errors. Define the convex function
$$
 H_{n,L}(v)=\frac m{\sqrt r}
 [\mathfrak b(a-dv)-\mathfrak b(a)-\rho d v].
 \tag{GT4}
$$
It is defined on every fixed compact interval for $r$ large, is nonnegative by testing the contact $\rho$, and vanishes at zero.

For every fixed $M$ these functions are bounded on $[-M,M]$ uniformly for sufficiently large $r$. To prove this choose $0<\epsilon<1$ small depending on $M$ and put $m_0=m(\lceil\epsilon r\rceil,a)$. By [21, (WC2)](../21-counts/growth.md), [20, Step 1](../20-profile/proof.md) and the first-height convention, for large $r$
$$
 w_{m_0}(a)\asymp\epsilon r,\quad A_{m_0}(a)\asymp\sqrt{\epsilon r},
 \qquad w_m(a)\asymp r,\quad A_m(a)\asymp\sqrt r,\qquad
 m_0\le m\le C_\epsilon m_0 .
$$
The first four comparisons have constants independent of $\epsilon$. For the last use the lower power for $w_m/w_{m_0}$ in (WC2). Thus $d M w_{m_0}(a)\le\epsilon_0 A_{m_0}(a)$ for sufficiently small $\epsilon$, where $\epsilon_0$ is the threshold in (PF5) on a compact neighborhood of $a$. With $b=a-dv$ and $|v|\le M$, (PF5) gives $A_{m_0}(b)\le C A_{m_0}(a)$, and (PF6) at $\rho$ gives $m_0[\mathfrak b(b)-\mathfrak b(a)-\rho d v]\le C A_{m_0}(a)$. This proves the boundedness.

After taking a further subsequence of $n$ simultaneously for all integers $L$, and then a subsequence of $L$, these functions converge locally uniformly in this order to a finite convex function $H$. Indeed convexity gives equicontinuity on each compact using the bounds on a larger compact. Also
$$
 H\ge0,\qquad H(0)=0,\qquad H\text{ is not affine}.
 \tag{GT5}
$$
For the last claim, there is a displacement $j$ of mean cost at most $2A_m(a)$ with $|j-\rho m|\ge(w_m(a)-1)/2$. By [19, (TU3)](../19-tilts/basic.md), $m\psi_a(j/m)\le2 A_m(a)$ where $\psi_a(x)=ax+\mathfrak b(a)-G(x)$. Testing that ratio in the supremum defining $\mathfrak b(a-dv)$ shows
$$
 \max\{H_{n,L}(v),H_{n,L}(-v)\}
 \ge |v|(w_m(a)-1)/(2r)-2A_m(a)/\sqrt r .
$$
The right side is positive bounded away from zero for a fixed sufficiently large $v$.

Fix $0<t\le1$, $T=\lfloor t L^2 m\rfloor$ and $j_*=\lfloor\rho T\rfloor$. For $L$ sufficiently large, $T\ge m_0$. By [19, (TU14)](../19-tilts/height.md) at the varying labels $b=a-dv$ just considered,
$$
 \sup_{|v|\le M} A_T(a-dv)/B\le C_M L^{-2\eta_0},
 \tag{GT6}
$$
where $\eta_0>0$ is the exponent of the height comparison on the compact neighborhood. This estimate uses the height comparison at the new labels, with (GT1) used only at the original label.

## 3. Testing propagation by affine functions

Use the bottom $T$ rows only. For any integer starting column $i$ let
$$
 z_i(y)=(y-i-j_*)/n,\qquad
 J_i(v)=\max_{y\ge i}\{R_i^T(y;a)/B+v z_i(y)\}.
$$
Here the label after the semicolon specifies the plane subtracted in the ordinary reward. Changing it exactly gives
$$
 J_i(v)=\frac{U_i^T(a-dv)}B+\frac{T}{L^2 m}H_{n,L}(v)
                         +\frac{v(\rho T-j_*)}n.
$$
By (GT6), (TU2) and (TU4) for first and second moments, and the iterated locally uniform limit of (GT4),
$$
 \sup_{i,\ |v|\le M}\|J_i(v)-t H(v)\|_2=o(1).
 \tag{GT7}
$$
The supremum is outside the norm. We will integrate over the starts.

For $p\in\mathcal C$ define
$$
 Y_i(p)=\max_{y\ge i}\{R_i^T(y;a)/B+p(i/n+z_i(y))\}.
$$
These maxima are finite and attained almost surely, since the rewards at larger and larger displacements go to minus infinity at a linear rate for fixed $n,L,T$ by (TU3) and [01, (M3)](../01-moments/proof.md), while $p$ grows sublinearly. We need the following local estimate. For each compact $K$ and $0<\delta\le1$, there are nonnegative random variables $E_i$ depending on the slab alone such that for $x=i/n\in K$ and $\|p-f\|_*<\delta$,
$$
 |Y_i(p)-f(x)-t H(f'(x))|\le E_i,\qquad
 \sup_{i:\,i/n\in K}\mathbb E E_i\le C_{K,g}(t^2+\delta)+o(1).
 \tag{GT8}
$$
The constant is independent of $t,\delta$.

Indeed let $M=2+\|f'\|_\infty$, $v=f'(x)$ and $U=\max\{J_i(M),J_i(-M)\}$. For every candidate at displacement $z=z_i(y)$ its affine score at $v$ is at most $U-2|z|$. At a maximizer for $J_i(v)$ we thus have $|z|\le (U-J_i(v))/2$. Taylor's formula, with $C_g$ chosen to bound the absolute second derivative, now gives the lower estimate
$$
 Y_i(p)\ge f(x)+J_i(v)-C_g (U-J_i(v))^2
                    -\delta(1+|x|+U-J_i(v)).
$$
For the upper estimate, after subtracting $f(x)+\delta(1+|x|)$ each candidate is bounded above both by $U-|z|$ and by $J_i(v)+C_g z^2+\delta |z|$. Use the former for $|z|\ge U-J_i(v)$ and the latter otherwise. Thus one can take
$$
 E_i=|J_i(v)-tH(v)|+C_g(U-J_i(v))^2+
                     \delta(1+|x|+U-J_i(v)).
$$
By (GT7), $\|U-J_i(v)\|_2\le C_g t+o(1)$, which proves (GT8). Neither a bound on the union of exceptional events over the starts nor convergence of a rescaled random passage field is required.

## 4. Comparing the Gaussian probabilities

Pin the upper profile at column $j_*$ on row $T$. Define $P_n^{\rm top}$ at $(y-j_*)/n$ as
$$
 [B_a((y,T),(j_*,T))+a(y-j_*)]/\sqrt n
$$
and interpolate linearly. It has the law of $P_n$ and is independent of the slab. If $p=P_n^{\rm top}/L$ then $Y_i(p)$ equals
$$
 [B_a((i,0),(j_*,T))-a(j_*-i)-T\mathfrak b(a)]/B
$$
by the first entrance maximum, as in [20, (PF8)](../20-profile/proof.md). Thus its linear interpolation at $x=i/n$, after subtracting its value at zero, is exactly $P_n/L$ at the bottom. Write $X_n(g)=-\int g' P_n$.

Let $s^2=\mathbb E X(g)^2$. We claim that
$$
 -\int g'(x) H(Cg(x))\,dx\le0 .
 \tag{GT9}
$$
This is immediate from $H(0)=0$ if $s=0$. Suppose instead $s>0$ and the left hand side is $b>0$. On the event $\|p-f\|_*<\delta$, integrate the linearly interpolated estimate (GT8) against $-g'$. The deterministic Riemann error tends to zero as $n\to\infty$ at fixed $t,L$, because $f+t H(f')$ is continuous on a compact neighborhood of the support. The random error is bounded by the integral of the interpolated $E_i$ against $|g'|$. Its expectation is at most $C_g(t^2+\delta)+o(1)$. Since $-\int g' f=s^2$, choosing $t>0$ small and then $\delta>0$ small gives, for all sufficiently large $L$ on the extracted sequence and then all sufficiently large $n$ on its subsequence,
$$
 \mathbb P\{X_n(g)\ge L(s^2+bt/2)\}
 \ \ge\ \tfrac12\mathbb P\{\|P_n/L-f\|_*<\delta\}.
 \tag{GT10}
$$
In fact the event that the error is small enough has probability at least $1/2$ by Markov's inequality, and can be taken in the slab alone by (GT8). The subtracted height at zero integrates to zero against $g'$.

First take $n\to\infty$ in (GT10), using the closed scalar event on the left and the open function event on the right. The left probability for $P$ is bounded by $\exp(-L^2(s^2+bt/2)^2/(2s^2))$. For the right probability decompose
$$
 P=\frac{f}{s^2}X(g)+P^\perp
$$
with $P^\perp$ independent of $X(g)$ by Gaussianity. Independence holds for the full continuous function since it holds at rational coordinates. Require $L s^2\le X(g)\le Ls^2+1$ and $\|P^\perp\|_*<L\delta/2$. These imply the open event for large $L$. Their joint log probability divided by $L^2$ tends to $-s^2/2$ by the Gaussian density and finiteness of the random norm. This contradicts the strictly smaller upper exponent and proves (GT9).

The extracted $H$ was chosen independently of the test. For $g(-x)$ the covariance convolution is reflected while the derivative changes sign. Hence (GT9) gives
$$
 \boxed{\ \int g' H(Cg)=0\ }\qquad(g\in C_c^\infty(\mathbb R),\ g\text{ real}).
 \tag{GT11}
$$
The [spectral argument](spectral.md) uses (GT2), (GT3), (GT5), (GT11) to conclude $V(x)=\sigma^2|x|$ for some $0<\sigma<\infty$. The covariance in (GT2) then identifies the Gaussian limit as stated. $\square$
