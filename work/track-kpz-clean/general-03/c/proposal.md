# White-noise KPZ at fixed coefficients

For $\kappa,\tau>0$, $\beta\ne0$ evolve $h=\tau\log U$ by the Itô equation $dU=(\kappa/2)U_{xx}\,dt+\beta U\,dW$ on the line. Write $Q$ for its heat kernel with respect to Lebesgue measure. For every fixed slope $d\in\mathbb R$ put
$$
 D=\tau^2\beta^2/\kappa,\qquad
 b(d)=\frac{\kappa d^2}{2\tau}-\frac{\tau\beta^4}{24\kappa},\qquad
 v=-\kappa d/\tau,\qquad S=\tau(\beta^4 T/(2\kappa))^{1/3},\qquad W_0=2S^2/D.
$$

**Theorem, proved for the microscopic hypotheses, conditional on [Theorem 1.1 and Section 2](../../manuscript/scale/scale.tex) for convergence.** The hypotheses hold at $d$ with every $p>2$ and $\alpha=0$. In addition to all the continuous initial trajectories of Theorem 1.1, for $X=vTs+W_0x$ and $Y=vTt+W_0y$ we have jointly in law, locally uniformly on $s<t$,
$$
 \frac{\tau\log Q_{Ts,Tt}(X,Y)-d(Y-X)-b(d)T(t-s)}{S}
 \ \longrightarrow\ \mathcal L(x,s;y,t)
$$
with the same directed landscape. The expression uses the density in the original terminal coordinate. Using the scaled terminal coordinate would add $\tau\log W_0/S\to0$.

**Proof.** The [five-page insert](insert.pdf) gives the complete argument with the status of each step. The [TeX source](insert.tex) uses the preamble notation of the manuscript. The only specialized input for convergence is the internal theorem with its own DOV and DZ inputs. The microscopic verification and the tail estimates below require just Gaussian integration, ordinary heat kernels, Brownian motion and basic stochastic integration.

**Proved checks.** The [applicability checks](audit.md) address the earlier log-gamma drift computation, the scope of exterior resampling, the simultaneous kernel identities and the dependence on the provisional theorem.

**Proved details.** [The stationary equation](white.md) gives the kernel construction, the verification of the moving-cylinder comparison on a common full probability set, and a direct proof of the invariant Brownian law and its drift. For comparison, a backward Brownian path stopped at the sides or base gives a positive boundary measure after smoothing the noise in space. In the limit we only need convergence of its integrals against solutions. The expected replacement error is an ordinary hitting-law integral because the weight and the earlier solution use disjoint noise intervals.

For stationarity, take a smooth $F$ of a vector of masses $M_i=\int g_i e^B$ satisfying $F(aM)=F(M)+c\log a$. The crucial calculation is (SH9). Weighting by $e^{B(x)}$ translates the entire Brownian path by its covariance with $B(x)$. Differentiating twice cancels the quadratic variation term and leaves
$$
 \frac12\big(c/4-c+2c/3\big)=-c/24.
$$
This computation works for continuous tests of rapid decay independent of the initial motion and the evolving noise, subject to the moment bounds in (SH6). Applying it to the adjoint kernel of an independent future interval proves the identity for the right derivative at every time. The cases $c=0$ and $c=1$ give stationarity and the mean. The shear law then gives all slopes exactly.

**Conditional extension to positive kernels.** [Proposition 2](positive.md) uses only ordered two-by-two minors, composition, and Theorem 1.1 for both the original and reflected transposed kernels with the same local growth function and diffusivity. No path law or pointwise lower estimate on polymer weights is needed. The same proof works directly from the stationary solutions and bounds (PK2)–(PK3), their compact tightness with continuous limits, and joint convergence for countably many continuous tents from fixed times. The latter formulation allows different microscopic ways of obtaining the stationary estimates.

**Proved estimates and conditional stronger convergence for white noise.** Write $h=t-s$ and let $p_{\kappa Th}$ denote the normal density of variance $\kappa Th$. [Proposition 5](tails.md) proves the finite-$T$ bound
$$
 \mathbb P\left\{
 \sup_{-H\le s<t\le H,\ x,y\in\mathbb R}
 \frac{|\tau\log(Q_{Ts,Tt}(X,Y)/p_{\kappa Th}(Y-X))-b(0)Th|}
 {S(h^{1/3}+T^{-1/12}h^{1/4})\log^{2/3}(3+|x|+|y|+1/h)}
 >u\right\}\le C e^{-c u^{3/2}}
$$
for every $H>0$, $T,u\ge1$ with positive constants depending only on $H$ and the fixed coefficients. The argument is independent of the identification theorem. Conditional on the convergence above, the corrected kernel divided by $S$ converges to $\mathcal L(x,s;y,t)+(x-y)^2/h$ in the weighted supremum norm dividing by $h^{1/4}\log^{2/3+\delta}(3+|x|+|y|+1/h)$ for every $\delta>0$. All positive moments of this norm converge. The pure power $h^{1/4}$ without a logarithm fails even at zero spatial coordinates for every fixed $T$, as proved after (PK7). [Corollary 4](positive.md) treats singular input measures including point masses and admits an upper quadratic growth coefficient strictly below the inverse of the longest allowed duration.

## Deterministic changes of coefficients

**Corollary, conditional on the fixed-coefficient kernel convergence.** Let $\kappa(t)>0$ almost everywhere and let $\kappa,\gamma,c$ be deterministic locally integrable functions on the line. Let $\beta(t)^2=a\kappa(t)$ for fixed $a>0$. Write $\Theta,V,C$ for the primitives of $\kappa,\gamma,c$ vanishing at zero. For the equation
$$
 dU=\big(\tfrac12\kappa(t) U_{xx}+\gamma(t)U_x+c(t)U\big)\,dt+\beta(t)U\,dW
$$
let $Q$ be its fundamental solution. Suppose for some $N=N(T)\to\infty$ the functions $A_T(t)=\Theta(Tt)/N$ converge locally uniformly to a strictly increasing continuous $A$. The deterministic coefficients may vary with $T$ subject to these assumptions and the same $a$. Use the scales $v,b(d),W_0,S$ above for $\kappa=1,\beta=\sqrt a$ and duration $N$. Put
$$
 X=v\Theta(Ts)+W_0x-V(Ts),\qquad
 Y=v\Theta(Tt)+W_0y-V(Tt).
$$
Then locally uniformly on $s<t$ the law of
$$
 \frac{\tau\log Q_{Ts,Tt}(X,Y)-\tau[C(Tt)-C(Ts)]
       -d[Y-X+V(Tt)-V(Ts)]-b(d)[\Theta(Tt)-\Theta(Ts)]}{S}
$$
converges to the law of $\mathcal L(x,A(s);y,A(t))$.

**Proof, conditional.** For the kernel $Q^a$ with unit diffusivity and coefficient $\sqrt a$, the exact field identity in law is
$$
 Q_{s,t}(x,y)=e^{C(t)-C(s)}
 Q^a_{\Theta(s),\Theta(t)}(x+V(s),y+V(t)).
$$
Indeed the deterministic propagators agree by substitution. In each ordered stochastic integral change variables $(r,z)\mapsto(\Theta(r),z+V(r))$. The pushforward of $\operatorname{sgn}(\beta(r))\sqrt{\kappa(r)}\,W(dr\,dz)$ is white noise on the clock range by its Gaussian covariance. This proves the identity term by term, also giving the mild solution. The rescaled expression is precisely the fixed-coefficient field evaluated at $A_T(s),A_T(t)$. On each compact with $s<t$ the limiting gaps are bounded away from zero, so local uniform convergence proves the assertion.
