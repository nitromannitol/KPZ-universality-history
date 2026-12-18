# The stochastic heat equation

Let $W$ be space-time white noise on the line. For fixed $\kappa,\tau>0$ and $\beta\ne0$ let $Q_{s,t}(x,y)$ be the fundamental solution of the Itô equation
$$
 dU=\tfrac{\kappa}{2}U_{yy}\,dt+\beta U\,dW.
$$
Evolve a continuous height $f$ of at most linear growth in absolute value by
$$
 K_{s,t}f(y)=\tau\log\int e^{f(x)/\tau} Q_{s,t}(x,y)\,dx.
$$
This defines the Cole–Hopf solution of the KPZ equation. Write $a=\beta^2/\kappa$ and $c_*=\beta^4/\kappa$.

**Proposition 1, proved.** The hypotheses of [Theorem 1.1](../../manuscript/scale/scale.tex) hold at every slope $d\in\mathbb R$. One can use every $p>2$ and $\alpha=0$. The constants are
$$
 b(q)=\frac{\kappa q^2}{2\tau}-\frac{\tau c_*}{24},
 \qquad D=\tau^2a,\qquad v=-\frac{\kappa d}{\tau},
 \qquad S=\tau(c_*T/2)^{1/3},\qquad W_0=\frac{2S^2}{D}.
 \tag{SH1}
$$
Almost surely all ordered two-by-two minors of $Q$ are nonnegative, simultaneously for $s<t$.

**Corollary, conditional on Theorem 1.1.** Joint trajectory convergence holds with the constants in (SH1), from the continuous initial data of that theorem. The corresponding point-to-point conclusion follows in [Proposition 2](positive.md).

We verify the microscopic hypotheses directly. To prove stationarity we differentiate expectations of functions of finitely many integrals of the initial mass. Conditioning on a later interval replaces their test densities by random densities and gives the same derivative at every time.

**Reduction, proved.** Under the change $(x,t)\mapsto(ax,c_*t)$ the kernel has the law of $a$ times the kernel with $\kappa=\beta=1$, by scaling white noise and changing its sign when necessary. Height is multiplied by $\tau$. It suffices to use $\kappa=\beta=\tau=1$.

## The kernel and comparison

**Construction, proved.** Let $p_r$ be the centered normal density of variance $r$ and $P_r$ the heat semigroup. For $s<t$ form $Q$ by summing over $j\ge0$ the ordered Itô integrals of
$$
 \prod_{i=0}^j p_{r_{i+1}-r_i}(z_{i+1}-z_i),
 \qquad (s,x)=(r_0,z_0),\quad (r_{j+1},z_{j+1})=(t,y),
 \quad s<r_1<\cdots<r_j<t.
$$
Here the integrating measures are $W(dr_i\,dz_i)$ for $1\le i\le j$. Put $h=t-s$ and $R=Q/p_h(y-x)$. The squared second norm of term $j$ of $R$ is
$$
 2^{-j}\sqrt\pi\,h^{j/2}/\Gamma((j+1)/2)
 \tag{SH2}
$$
by $p_r^2=p_{r/2}/(2\sqrt{\pi r})$, convolution and the simplex integral over the gaps. For $k\ge2$ the $k$-norm is at most $C_k^j$ times the second norm by iterating the martingale moment inequality and Minkowski. This proves convergence, the mild equation and the bounds $\|R\|_k\le C_{k,H}$ for $0<h\le H$. Splitting the integrals at an intermediate time gives composition by heat convolution, with passage to the limit by independence of the two intervals and these bounds. The noise can be realized on a standard Borel space using its coordinates in a countable orthonormal basis. The series gives measurable maps using only the noise of the interval. Spatial and temporal translations, transposition with time reversal and simultaneous shears of the endpoints by $x\mapsto x+us$ and $y\mapsto y+ut$ preserve the law of $R$ as a field. For shears use the Gaussian bridge densities in the normalized integrals.

**Positivity and order, proved.** Replace the noise by its spatial convolution with a smooth even probability density $\rho_e$ supported in $[-e,e]$. The resulting $R^e$ is the Brownian bridge average from $(x,s)$ to $(y,t)$ of
$$
 \exp\left\{\int_s^t\int \rho_e(X_r-z)\,W(dr\,dz)
               -\tfrac12 h\|\rho_e\|_2^2\right\},
 \tag{SH3}
$$
where $X$ is independent of $W$. Indeed iterating the stochastic exponential and averaging convolves each spatial noise variable of the ordered integrals with $\rho_e$. For fixed $e$ the exponential series converges in second mean uniformly in the path by the exponential series for its squared norm. Contraction and approximate identity convergence in (SH2) give $R^e\to R$ in second mean. Thus $R\ge0$ almost surely at fixed arguments.

The smoothed kernels have nonnegative ordered two-by-two minors after integrating the two terminal variables over disjoint ordered intervals. Run two independent Brownian motions from ordered points. Exchanging their continuations at the first meeting preserves their law and the product of (SH3), since the sum of the two noise integrands is unchanged. All pairs ending in reversed order must meet. This cancels the reversed term in the determinant. The argument holds conditional on the noise by Fubini. Pass to the limit in the integrated kernels by (SH2).

**Negative moments, proved.** For $0<h\le1$ reveal the noise up to time $r$ and let $M_r=\mathbb E[R\mid\mathcal F_r]$. This martingale is continuous by the ordered integrals and the martingale maximal inequality. Composition expresses $R$ as a nonnegative weighted integral of future normalized kernels with weights summing to $M_r$. Conditional Jensen and (SH2) give
$$
 \mathbb E[(R-M_r)^2\mid\mathcal F_r]\le C\sqrt h\, M_r^2.
$$
This holds at stopping times by dyadic approximation and integrability of $\sup_r M_r^2$. After first hitting $2^{-l}$ the conditional chance of hitting $2^{-l-1}$ is at most $4C\sqrt h$ by the martingale maximal inequality. Starting from one gives $\mathbb P(R<2^{-l})\le(4C\sqrt h)^l$. For every $k>0$ this bounds $\mathbb E R^{-k}$ uniformly when $2^k4C\sqrt h\le1/2$. For $h\le H$ split into a bounded number of such intervals and use Jensen under the deterministic bridge law of the intermediate positions and independence. This gives $\|R^{-1}\|_k\le C_{k,H}$ for $k\ge1$.

**Continuity and growth, proved.** There is a continuous version satisfying, for every $H\ge1$, almost surely on $-H\le s<t\le H$ and $x,y\in\mathbb R$,
$$
 |\log R_{s,t}(x,y)|\le A_H h^{1/8}(1+|x|+|y|),
 \qquad \|A_H\|_k\le C_{k,H}\quad(1\le k<\infty).
 \tag{SH4}
$$
Here are details. With noise coefficient $0<\lambda\le1$, on bounded boxes with durations bounded away from zero, the $k$-norms of $R-1$ and of its increments are at most $C_k\lambda$ and $C_k\lambda (|\Delta x|^{1/2}+|\Delta y|^{1/2}+|\Delta s|^{1/4}+|\Delta t|^{1/4})$, with constants depending on the box. For terminal variations write the stochastic convolution for $Q-p$. Its squared norm is bounded by $C_k\lambda^2$ times the integral of the squared heat kernel difference against $p_{r-s}(z-x)^2\,dz\,dr$, using zero after a terminal time. On the early half of the shorter interval the derivatives are bounded and $\int p_{r-s}^2\le C(r-s)^{-1/2}$. Later the weight is bounded. At distance $u$ from the nearer terminal time the squared spatial second norm of the difference is bounded by
$$
 C\min\{u^{-1/2},|\Delta y|^2 u^{-3/2}+|\Delta t|^2u^{-5/2}\}
$$
by differentiating the heat kernel. Integration, adding $C|\Delta t|^{1/2}$ for the unmatched interval, gives the claim after division by the heat density. Time reversal handles initial variations. The same bounds hold for $\log R$ by Hölder, the negative moments uniform in $\lambda$ and $|\log z-\log w|\le |z-w|(1/z+1/w)$. Dyadic chaining in four variables gives continuity and the bound $C_k\lambda$ for the norm of the supremum of $|\log R|$, taking moment order greater than $16$ and then decreasing it.

For $h\in[r,2r]$ with $r\le1$ dyadic and $x\in[i,i+1]$, $y\in[j,j+1]$ for integers $i,j$, use spatial mesh $\sqrt r$ and temporal mesh $r^{3/2}/(10(1+|i|+|j|))$. Shear along the line between representative endpoints in each nonempty box and translate. After scaling time by $r$ and space by $\sqrt r$ the endpoints lie in a fixed bounded set, durations lie in $[1,2]$ and the noise coefficient is $r^{1/4}$. There are at most $C_H(1+|i|+|j|)^2r^{-4}$ boxes. Summing moment bounds of order greater than $32$ after weighting by $r^{-1/8}/(1+|i|+|j|)$ proves (SH4). Larger durations need only finitely many time scales.

The exponential of this continuous log version is positive everywhere. The ordered minors and composition now hold simultaneously by countable approximation, shrinking the terminal intervals for the minors. For composition the Gaussian densities dominate the exponential of linear growth on compact sets of times with positive gaps. The same domination gives continuity of the evolution for locally uniform convergence of inputs with a common linear bound. At the starting time (SH4) gives convergence to the input by heat approximation. More precisely if $|f(x)|\le L(1+|x|)$, Gaussian integration and restriction to $|x-y|\le\sqrt h$ give
$$
 |K_{s,t}f(y)|\le C_H(1+L+A_H)^2(1+|y|).
 \tag{SH5}
$$
The convergence on bounded time and space windows includes the initial row. Order, shifts and closure of this class under maxima follow directly. The error on three inputs is at most $\log3$ by the sum bound.

**Local comparison, proved.** Take a moving cylinder with rational data and an interior rational terminal point on its top face, allowing an arbitrary rational top time. Use the unlogged evolution $u$ from initial mass $g=e^f$ and its spatially smoothed version $u^e$. Run an independent Brownian motion backwards from the terminal point until it first reaches the base or either edge. Let $\xi_e$ be its hitting measure weighted by (SH3) on the stopped segment only. It is a positive finite measure determined by the noise in the cylinder enlarged in space by $e$. This measurability follows by approximating the stochastic integrals on the independent path space, using only the indicated restriction. The Brownian strong Markov property and multiplication of (SH3) give at the terminal
$$
 u^e=\int u^e(r,z)\,\xi_e(dr\,dz).
$$
Indeed condition on the stopped path, then integrate the independent continuation before it in chronological time. The expected cost of replacing $u^e$ under this integral by $u$ is at most the integral of $\mathbb E|u^e(r,z)-u(r,z)|$ against the ordinary hitting law. Conditional on the stopped path, the weight has mean one and uses noise independent of both earlier solutions. The cost tends to zero by (SH2), compactness of the boundary and dominated convergence. At the base the cost is zero.

Choose a common deterministic subsequence $e\downarrow0$ along which $\int u\,d\xi_e$ converges almost surely to the true terminal value for these countably many tests and a countable dense list of initial heights, including zero. The measure masses stay bounded since the solution from unit mass density has positive minimum on the compact boundary. By continuity under approximation with a common linear bound, the identity in the limit holds for every admissible input at once. Use representatives of the measures which are functions of the indicated noise restrictions. Thus two noises on this full probability set agreeing on the enlarged cylinder give the same measures for small $e$. Boundary order implies terminal order.

For arbitrary cylinders use a collar of width one. Raise the upper height by a positive constant. By continuity the strict base order persists for a short time on the original spatial range. Approximate the base time from above and the two parallel edges by rational data slightly inside the original edges, remaining in their collars. The preceding comparison holds at rational interior terminals for these shorter cylinders. Approximate each interior point, use the assumed edge order and then decrease the added constant to zero.

## Stationarity and the drift

**The derivative at zero, proved.** Let $B$ be an independent standard two-sided Brownian motion pinned at zero. Put $U=e^B$ and write $U_h$ for the solution from $U$ at duration $h$. Take finitely many nonzero nonnegative continuous densities $g_i$ of Gaussian decay, and put
$$
 M_i(h)=\int g_i U_h,\qquad M_i=M_i(0),\qquad
 T_i(x)=\int_x^\infty g_i(y)U(y)\,dy .
$$
Take $F$ smooth on the positive orthant such that $F(e^{z_1},\ldots,e^{z_m})$ has bounded derivatives of orders one through three and $F(aM)=F(M)+c\log a$ for all $a>0$. We claim
$$
 \mathbb E F(M(h))-\mathbb E F(M)=-ch/24+o(h).
 \tag{SH6}
$$
All deterministic test families may use a common interval $[-J,J]$ on which every test has positive mass. The same holds when $g_i$ are independent of $(B,W)$ and, for every finite $L$, the variables $\sup_x e^{L|x|}g_i(x)$ and $(\int_{-J}^Jg_i)^{-1}$ have every finite moment for some common $J$.

We give the estimates for Taylor expansion. The bounds for $R,R^{-1}$, Gaussian integration and Jensen give
$$
 \|U_r(x)\|_k+\|1/U_r(x)\|_k\le C_{k,H}e^{C_k|x|}
 \qquad(0\le r\le H,\ k\ge2).
$$
Thus $M_i(r)$ and its reciprocal have all finite moments locally uniformly in $r$, using Jensen on $[-J,J]$ for the reciprocal. The mild equation gives
$$
 M_i(h)-M_i=A_i+I_i,\qquad A_i=\int g_i(P_hU-U),\qquad
 I_i=\int_0^h\int (P_{h-r}g_i)(x)U_r(x)\,W(dr\,dx).
$$
For every $k\ge2$,
$$
 \|A_i\|_k=o(\sqrt h),\qquad
 \left\|I_i-\int_0^h\int g_i(x)U(x)\,W(dr\,dx)\right\|_k=o(\sqrt h).
 \tag{SH7}
$$
For the second estimate use the martingale moment inequality and dominated convergence since $U_r(x)\to U(x)$ in every finite norm. For the first, on each half-line in the outward direction $dU=U\,dB+U\,d|x|/2$. Hence a deterministic $\varphi$ satisfies
$$
 \left\|\int\varphi\,dU\right\|_k\le C_k\|e^{C_k|\cdot|}\varphi\|_{L^2(dx)},
$$
integrating in increasing spatial order with the sign reversed on the negative half. Integration of $U(x+z)-U(x)$ and cancellation of the odd term in $z$ give
$$
 A_i=\int p_h(z)\int_0^z\int (g_i(u-r)-g_i(u))\,dU(u)\,dr\,dz.
$$
The bound just given justifies the interchange by approximation. Translations are continuous in the weighted second norm, with growth at most exponential in $|r|$. Set $z=\sqrt h\,w$ and apply dominated convergence, conditioning on random densities. This proves (SH7).

Use repeated indices for sums and write $F_i,F_{ij},F_{ijk}$ for derivatives evaluated at $M$. For deterministic $g$ put $D_i(x)=\mathbb E[U(x)F_i]$. Taylor's formula and (SH7) give
$$
 \mathbb E[F(M(h))-F(M)]
 =\int g_i(P_h-I)D_i
 +\frac h2\mathbb E\int F_{ij}g_i g_j U^2+o(h).
 \tag{SH8}
$$
Indeed the linear stochastic integral has conditional mean zero. The third order error is bounded by a constant times the expected cube of $\sum_i |M_i(h)-M_i|(M_i^{-1}+M_i(h)^{-1})$, which is $O(h^{3/2})$ by Hölder.

**Gaussian translation, proved.** Weighting by $U(x)$ translates $B(y)$ by $(|x|+|y|-|x-y|)/2$ and multiplies expectations by $e^{|x|/2}$, by the Gaussian density. Differentiating this shifted expectation gives
$$
 \begin{aligned}
 D_i'(x)&=\mathbb E\, U(x)\big(F_i/2+F_{ij}T_j(x)\big),\\
 D_i''(x)&=\mathbb E\, U(x)\big(F_i/4+2F_{ij}T_j(x)
       +F_{ijk}T_j(x)T_k(x)-F_{ij}g_j(x)U(x)\big).
 \end{aligned}
 \tag{SH9}
$$
In fact the derivative of the shift in $x$ is $\mathbf1_{\{y>x\}}-\mathbf1_{\{x<0\}}$. In the translated variables the derivatives of $M_j,T_j$ are therefore $T_j-\mathbf1_{\{x<0\}}M_j$ and $\mathbf1_{\{x>0\}}T_j-g_j(x)U(x)$. Terms with $\mathbf1_{\{x<0\}}$ cancel by $F_{ij}M_j=-F_i$ and $F_{ijk}M_k=-2F_{ij}$. The formulas extend continuously through zero. Differentiation on compacts is justified by the moment bounds, since the shift is bounded by $|x|$, its derivative by one and $0\le T_j\le M_j$.

Divide (SH8) by $h/2$. The first term tends to $\int g_iD_i''$ by (SH9) and Gaussian integration. All arguments hold after conditioning on random $g$ and averaging. Indeed the absolute derivative bounds from (SH9) grow at most exponentially in $|x|$ times a polynomial in the weighted suprema and reciprocal masses above, and (SH7) and the Taylor estimates hold in the joint norms. The last term of (SH9) cancels the second term of (SH8) after division. Since $g_i U=-T_i'$, symmetry of the derivatives gives the remaining limit
$$
 \mathbb E\left[\tfrac14 F_iM_i+F_{ij}M_iM_j+
                   \tfrac13 F_{ijk}M_iM_jM_k\right]
 =c/4-c+2c/3=-c/12.
$$
Here we differentiated $F(aM)$ at $a=1$ three times. This proves (SH6).

**Every time and slope, proved.** For deterministic compactly supported test densities $\phi_i$, consider $H(t)=\mathbb E F((\int\phi_i U_t)_i)$. For $t>0$ apply (SH6) with
$$
 g_i(x)=\int Q^*_{0,t}(x,y)\phi_i(y)\,dy,
$$
where $Q^*$ is an independent copy. These densities satisfy the stated bounds. Gaussian decay follows from (SH4), weighted supremum moments from the local increment estimates for $R$ on translated boxes and Gaussian decay of the heat density, and reciprocal mass moments from Jensen and the negative moments of $R$. Indeed for fixed duration the law of $R$ on the product of a unit spatial interval and a fixed compact interval is independent of the location of the first interval, by shear. By composition and independence the left side of (SH6) is $H(t+h)-H(t)$. The continuous function $H$ therefore has constant right derivative $-c/24$ at every $t\ge0$. Continuity follows from (SH5) and Brownian growth. Thus $H(t)=H(0)-ct/24$.

Approximate point masses by the $\phi_i$. Use smooth bounded tests of log differences with bounded derivatives and then the log of one coordinate, passing to the limit by continuity and the moment bounds. At each $t$ the repinned log solution has law $B$. Before repinning the mean at zero is $-t/24$. From input $B(x)+qx$, completing the square and shearing the kernel gives the trajectory law
$$
 K_{0,t}(B+q\,\cdot)(y)\ \overset{\rm law}=\ qy+q^2t/2+K_{0,t}B(y+qt).
$$
In particular the repinned row at each time has law $B(x)+qx$.

For each deterministic space-time translation repin at the new origin. The new initial row has the original law by the preceding assertion and Brownian increments. It is independent of the new future noise, so composition gives stationarity of all joint differences. If a two-sided time field is desired, these laws on finite time windows are consistent by the same argument. Spatial moment bounds and the row limit are exact Brownian statements. Unit oscillation moments follow from (SH5), since $\sup_x |B(x)|/(1+|x|)$ has all moments by reflection on doubled intervals. The estimates are uniform on compact slope sets. Undoing the scaling gives (SH1), with $G(r)=\kappa r^2/(2\tau)$.
