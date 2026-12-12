# Gaussian quantile concavity for limits of convex uniform scores

Use $\Phi$ for the standard normal distribution function. The argument below is a heat equation proof. It needs neither a Gaussian approximation of the passage field nor the Busemann variance estimates. The CDF transform is slightly modified during the proof to give its logarithmic derivative a lower bound.

**Theorem 28. Author proof pending checks.** Let $W$ consist of $N$ independent uniform random variables on $[0,1]$. Let $F_i:\mathbb R^N\to\mathbb R$, $1\le i\le d$, be deterministic convex functions with
$$
 |F_i(x)-F_i(y)|\le \epsilon\sum_{j=1}^N|x_j-y_j| .
 \tag{IGQ1}
$$
Along a sequence with fixed $d$, arbitrary $N$ and $\epsilon\to0$, suppose
$$
 (F_1(W),\ldots,F_d(W))\ \Longrightarrow\ X
$$
for a finite real random vector $X$. Then the joint distribution function $H(r)=\mathbb P\{X_i\le r_i,\ 1\le i\le d\}$ obeys
$$
 \Phi^{-1} H(\lambda r+(1-\lambda)q)
 \ \ge\ \lambda\Phi^{-1}H(r)+(1-\lambda)\Phi^{-1}H(q),
 \quad 0<\lambda<1,
 \tag{IGQ2}
$$
whenever $H(r),H(q)>0$, allowing $\Phi^{-1}(1)=+\infty$. In particular every nonconstant single-coordinate limiting law has unbounded upper support. If both a scalar limiting law and its reflection about zero admit such representations, that law is Gaussian, possibly a point mass.

For uniform LPP the conclusion applies to any fixed number of maxima of path scores with deterministic rewards and deterministic constraints on their path families, after deterministic centering and division by scales tending to infinity. Each is a maximum of affine functions with coordinate coefficients zero or one before scaling. The functions tested together need not refer to the same families of paths or to independent regions. This assertion concerns the maxima. A difference of two maxima requires a further argument.

## Proof

**Step 1. The auxiliary distribution functions.** For $M\ge2$ let $B$ be a smooth convex version of the function $x\mapsto\max(x,-M)$ obtained by convolution with an even smooth probability density supported on $[-1,1]$. In particular
$$
 B\ge-M,\qquad 0\le B'\le1,\qquad B''\ge0 .
$$
Define $\Psi$ as the distribution function with density proportional to
$$
 x\longmapsto \exp\left(-\int_0^x B(v)\,dv\right).
$$
On the right this is a Gaussian density up to normalization. On the far left it is proportional to $\exp(Mx)$. The functions $\Psi$ converge pointwise to $\Phi$ as $M\to\infty$. For instance on $x<0$ the unnormalized densities are bounded by the integrable one at $M=2$ by monotonicity, while they converge pointwise to $e^{-x^2/2}$. The inverse functions converge at each point in $(0,1)$ by strict monotonicity and continuity of $\Phi$.

**Step 2. Semiconcavity under Gaussian averaging.** Suppose $f(r,x)$ is a smooth function on $\mathbb R^d\times\mathbb R^N$, bounded together with all derivatives needed below for $r$ in each compact set, uniformly in $x$. Suppose
$$
 D^2_{r,x}f\le \delta I,\qquad |\nabla_r f|\le L
 \tag{IGQ3}
$$
for constants $\delta>0$, $L\ge0$. Use $G$ a vector of $N$ independent standard normals and define
$$
 u(t,r,x)=\Psi^{-1}\mathbb E\Psi(f(r,x+\sqrt t G)),\qquad 0\le t\le1 .
$$
On every compact set of parameters $r$, $u$ is bounded uniformly in $t,x$, since $f$ is so bounded. The same holds for its derivatives up to the required order by differentiation of the Gaussian average and the inverse on that range. The heat equation for the average gives
$$
 u_t=\tfrac12\Delta_x u-\tfrac12 B(u)|\nabla_x u|^2 .
 \tag{IGQ4}
$$
For completeness, differentiation in $t>0$ inside the Gaussian integral and integration by parts in each Gaussian coordinate give the heat equation, extending to $t=0$ by continuity of the derivatives. Formula (IGQ4) uses $\Psi''=-B\Psi'$.

Write $g=\nabla_x u$ and
$$
 \mathcal L=\partial_t-\tfrac12\Delta_x+B(u)g\cdot\nabla_x .
$$
Differentiation in any fixed unit parameter direction gives $\mathcal L u_e=-B'(u)|g|^2 u_e/2$, so $|\nabla_r u|\le L$. Indeed at fixed $r$ the drift is bounded and the potential $B'|g|^2/2$ is nonnegative. Compare $u_e$ and $-u_e$ to $L+\eta e^{Kt}(1+|x|^2)$ with $K$ sufficiently large for the drift and dimension, and then send $\eta$ to zero. The extra term forces strict inequality under the differential operator and keeps any first contact in a bounded set of $x$. This argument is applied to each unit direction and does not multiply $L$ by the parameter dimension.

For a fixed unit vector $v=(v_r,v_x)$ in the whole space write $h_v=D^2_{vv}u$. Twice differentiating (IGQ4) gives
$$
 \mathcal L h_v=
 -\tfrac12 B''(u)(D_vu)^2 |g|^2
 -\tfrac12 B'(u) h_v |g|^2
 -2 B'(u) D_vu \,g\cdot\nabla_x D_vu
 -B(u)|\nabla_x D_vu|^2 .
 \tag{IGQ5}
$$
At a point where $v$ is an eigenvector of the full Hessian with eigenvalue $h=h_v>0$, one has $\nabla_x D_vu=h v_x$. Here
$$
 -2 D_vu \, g\cdot v_x
   =-2(D_vu)^2+2 D_vu\,(\nabla_r u\cdot v_r)\le L^2/2.
$$
This keeps the parameter directions in the estimate despite diffusion only in $x$. Therefore
$$
 \mathcal L h_v\le L^2 h/2+M h^2
 \tag{IGQ6}
$$
at such a point.

Let $k$ solve $k'=L^2k/2+M k^2$ with $k(0)=\delta$. For fixed $L,M$ and sufficiently small $\delta$, it is finite on $[0,1]$ with $k(1)\to0$ as $\delta\to0$, by direct integration or comparison while $k\le1$. We claim
$$
 D^2_{r,x}u(t,r,x)\le k(t)I.
 \tag{IGQ7}
$$
Fix $r$ and compare all $h_v$ to $k(t)+\eta e^{Kt}(1+|x|^2)$. At a first contact some $v$ attains the largest Hessian eigenvalue there, hence is an eigenvector. The differential operator applied to the difference in that fixed direction must be nonnegative there. But the Hessian is bounded for this $r$, so the polynomial on the right of (IGQ6) has a finite Lipschitz constant on the range between $k$ and any contacting eigenvalue. Choose $K$ larger than this constant plus a bound for the drift contribution and the Laplacian of the added quadratic divided by $1+|x|^2$. This gives a strictly negative operator value on the difference at contact, a contradiction. Compactness of the unit sphere, boundedness of the Hessian and growth of the positive quadratic justify the first-contact argument on the unbounded spatial domain. Let $\eta$ decrease to zero. The final bound $k(t)$ has no dependence on dimension or on the auxiliary derivative bounds.

**Step 3. Applying the estimate.** For a smoothing parameter $\tau>0$ put
$$
 f(r,x)=\tau^{-1}\min_{1\le i\le d}\big\{r_i-F_i(\Phi(x_1),\ldots,\Phi(x_N))\big\}.
$$
This function is $1/\tau$-Lipschitz in $r$. It satisfies (IGQ3) in the sense of semiconcavity with $\delta=\epsilon\|\Phi''\|_\infty/\tau$. Indeed after smoothing $F_i$ by convolution, each $F_i$ has nonnegative Hessian and coordinate derivatives bounded by $\epsilon$. Differentiating its negative after composing with $\Phi$ gives a nonpositive Hessian term and a diagonal term bounded above by $\epsilon\|\Phi''\|_\infty I$. A minimum preserves the upper Hessian bound, since subtracting the same quadratic from every function gives concave functions whose minimum is concave. Passing to the unsmoothed functions preserves that statement by uniform convergence on compact sets.

Convolve $f$ in all variables with smooth compactly supported probability densities at scales tending to zero. This preserves both bounds of (IGQ3). The smooth functions and derivatives are bounded when $r$ is restricted to a compact set, uniformly in $x$, for each fixed dimension and smoothing scale. For a fixed $N$ the original $f$ is globally Lipschitz, so the smoothed functions converge uniformly. Thus (IGQ7) by passing the semiconcavity inequality to the limit implies that
$$
 r\longmapsto
 \Psi^{-1}\mathbb E\Psi\left(\tau^{-1}\min_i(r_i-F_i(W))\right)
$$
is $k(1)$-semiconcave. We have used that $\Phi(G_j)$ are independent uniforms. Here $L=1/\tau$, and $k(1)\to0$ for fixed $\tau,M$ as $\epsilon\to0$.

**Step 4. Limits.** Under the assumed convergence in distribution, the bounded continuous test inside the expectation passes to the limit at every $r$. Its expectation is strictly between zero and one. Letting $\epsilon\to0$ therefore gives concavity of
$$
 r\longmapsto \Psi^{-1}\mathbb E\Psi\left(\tau^{-1}\min_i(r_i-X_i)\right).
$$
Next let $M\to\infty$ to obtain the same conclusion with $\Phi$. For $r,q$ and their interpolation point for which no coordinate is an atom of the corresponding marginal, send $\tau$ to zero to get (IGQ2) at positive probabilities. The interpolation probability is positive by the inequality before taking this limit when both endpoint probabilities are positive. For general $r,q$ increase all coordinates by a common positive $\zeta$ tending down to zero, avoiding the countably many exceptional shifts for those three points. Continuity from above gives (IGQ2) as stated.

**Step 5. Scalar consequences.** If a nonconstant scalar law had a finite upper endpoint, choose $r$ with $0<H(r)<1$ and $q>r$ above the endpoint. Equation (IGQ2) would give $H=1$ at every point strictly between $r$ and $q$, contradicting right continuity at $r$. Thus a nonconstant limit has unbounded upper support. If the reflection has such a representation as well, a nonconstant law has unbounded support in both directions. Then $\Phi^{-1}H$ is finite and concave on the real line, hence continuous and there are no atoms. Applying the concavity statement to the reflected variable shows $\Phi^{-1}H$ is also convex since $\Phi^{-1}(1-p)=-\Phi^{-1}(p)$. Thus it is affine with strictly positive slope, giving a Gaussian law.

## Scope

No conversion of the signed Busemann increments to this class has been made. In particular the conclusion on a scalar law and its reflection uses a separate representation for each.

