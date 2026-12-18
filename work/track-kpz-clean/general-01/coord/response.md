# A criterion using only the law of the height evolution

Proposed theorem for a scaling limit. This is the coordinator's independent contribution. Please challenge its proof, especially the signed comparison with a general terminal response. It is meant to cover scalar KPZ evolutions without requiring any exact max rule or paths.

Let $E$ be the continuous sublinear profiles in the norm weighted by $(1+|x|)^{-1}$. Take a time-homogeneous Markov transition $P_t$ on $E$, weakly continuous from this norm to local convergence. Require stochastic order under ordered inputs, commutation with addition of constants and invariance under spatial translations. For each $t,y$ the finite continuous mean $F(f)=\mathbb E(P_t f)(y)$ is submodular, in the sense

$$
 F(f\vee g)+F(f\wedge g)\le F(f)+F(g)\,.
$$

Here $P_t f$ denotes a sample from the transition. Require a variance-two two-sided Brownian initial state $B$, pinned at zero, to be stationary after repinning. Let $X_t$ be this process with $X_0=B$, and $D_t=X_t-B$. For each $T$ take bounded moments of every order of $D_t(0)$ over $t\le T$. For any one or two times $s,t\in[0,T]$, $t>0$, $s\le t$, require rapid decorrelation of the following two lists. Split space at any deterministic point. On each side take its internal increments of $B$ and changes $D_s,D_t$ on that side at distance at least $r$ from the split. The total variation distance to independence is at most $C_{T,k}(t^\gamma/r)^k$ for each $k$ and $r\ge t^\gamma$ with some $\gamma>1/2$. In the two-time test only large $r$ at fixed times are needed.

Claim under these hypotheses. Up to a translation in space and in height linear in time, the process is either the identity or it is the KPZ fixed point run at a constant rate. If the maps are defined in a common coupling with independent time intervals, order and composition, DZ Theorem 1.3 gives the joint landscape. No curvature, drifted invariant states, path duality or transposed kernel are required for the unknown process.

## Determination of the response

Use coefficients at zero in $z$ only. Define

$$
 A_t(z)=\lim_{R\to\infty}\mathbb E D_t(0)e^{z(B(R)-B(-R))-2Rz^2}\,.
$$

This limit exists and $A_{s+t}=A_s+A_t$. To see existence, double $R$ and split at $\pm R$. Brownian increment factors on the two exterior intervals have expectation one. Coefficient errors are $O_k(R^{k/2}(t^\gamma/R)^M)$ by separation, Cauchy–Schwarz and moments, with arbitrarily large $M$. This also compares any cutoff between $R$ and $2R$. To see additivity apply the formula to $D_{s+t}-D_s$. Replacing the exponential in $B$ by the one in $X_s$ has no effect in the limit. Indeed it introduces a factor $e^{z(D_s(R)-D_s(-R))}$. Split at $\pm R/2$. The two new exterior factors including their Brownian increments have product of means equal to one to arbitrary accuracy by doing the same splitting without $D_{s+t}-D_s$ and using Brownian increments of $X_s$. Use the Markov property and stationarity. Coefficients are bounded on bounded time intervals and hence linear in time.

Fix $1/2<a<b<\min(\gamma,2/3)$ and put $g=h^a,\ l=h^b$. Replacing $R$ by $l$ at time $h$ changes coefficients by $O(h^\infty)$ by the same doubling. After subtracting mean motion, $D_h(0)$ has norms $O_k(\sqrt l)$ in every order, since $D_h(0)-D_h(2l)$ is a difference of Brownian increments and the two terms are independent to rapid error. Coefficients of degrees $j\ge3$ are thus $O(l^{(j+1)/2})=o(h)$ and vanish. Hence $A_t(z)=t(c+d z+e z^2)$. Submodularity and constant shifts give convexity of the mean by finite interpolation as below, so $e\ge0$ by tilting $B$ on $[-R,R]$. In the frame $X_t(x-dt/2)-ct$ the response is $et z^2$. This uses only Brownian increments and their variance two. Use as $Q_t$ the KPZ fixed point at time $et$, or the identity when $e=0$.

## Comparing transitions

In manuscript/common/growth.tex Section 9.1 and the first part of 9.2 take $X,Y$ equal to $B,P_hB$ or $-Q_h^\top(-B),B$, where the transpose refers only to the directed landscape. The short record comparison applies without alteration, using the response above in place of the tilt calculation. One can observe one of the two profiles on consecutive cells of size $2g$, skipping one cell at each switch, with equal record laws up to $O(h^\infty)$, measured relative to the first observation. The proof also works when starting with $Y$. Include whole half-lines of observations on both sides by compact exhaustion, with only polynomially many potential switch points.

Let $L$ have law of bounded density relative to $B(x)-|x|$, plus a constant. Take $\chi$ a smooth bounded function of finitely many heights with compact support. Compare

$$
 J(s)=\mathbb E\int \mathbf1_{\{Q_{T-s}L\le B+c\}}\chi(P_s(B+c))\,dc\,.
$$

All samples are independent unless coupled by evolution. The step $s$ to $s+h$ replaces the second pair above by the first in $\mathbb E\int\mathbf1_{\{A\le X+c\}}\chi(P_s(Y+c))\,dc$ with $A=Q_{T-s-h}L$. Only $Q$ needs a dual. Take $M$ of size $h^{-1}$ aligned to cells. Outside rapid error all of $X,Y,A$ oscillate by at most $\eta=\sqrt g\log^2(1/h)$ on a few cells, $|X-Y|\le\eta$ inside, and $A$ is below both profiles by $M/2$ outside $[-M,M]$. Truncate $z=Y(-M)+c$ to $|z|\le M/4$ by moments of stationary evolution and support of $\chi$.

Observe $Y$ except near the lower obstacle. Switch to $X$ at margin $Y+c-A\le10\eta$, switch back at $X+c-A\ge16\eta$, using one skipped cell each time. Test the constraint on every observed $X$ cell. The margin estimates show this suffices and every skipped cell has positive margin. On success fill missing $Y$ by $X-5\eta$ there and linearly interpolate on skipped cells from values lowered by $5\eta$ also on the adjacent observed $Y$ endpoints, tapering to actual $Y$ within one cell. This gives a continuous $\widehat Y\le Y$ with loss at most $10\eta$. It differs only on

$$
 E_\eta=\{x:A(x)-Y(x)\ge\sup(A-Y)-40\eta\}\,,
$$

and only for a range of $c$ of length $O(\eta)$ for each pair of paths. Compare the recorded tests using $\widehat Y+c$. By order the error for each $c$ is bounded by the Lipschitz constant times the sum of mean differences $F(Y)-F(\widehat Y)$ over the terminal sites. There is no assumption that $P_s$ has a max representation.

## The gain at the contact

Use a spatial grid and the extension of $F$ to step profiles by the infimum over continuous majorants. This is increasing, commutes with constants and is submodular by taking maxima and minima of majorants. On step approximations with constant tails converging in weighted norm to a continuous sublinear $f$, sandwich the values between $F(f\pm\delta(1+|x|))$ using sublinear continuous upper envelopes of the actual errors with norm tending to zero. For example, take the supremum of the error on each unit interval, then linearly interpolate the larger of the adjacent two suprema at each integer. Smooth the finite vector by convolution. Gradient components $w_i$ are nonnegative, sum to one, are shift invariant and decrease when other coordinates increase. Row sums of the Hessian are zero, so it is positive semidefinite. Thus the loss is bounded by $10\eta\sum w_i(Y)\mathbf1_{\{x_i\in E_\eta\}}$ by convexity, choosing the true values at grid points for both inputs.

At each $x_i$ subtract $Y(x_i)$. The two sides of $Y$ have independent Brownian increments. Conditional on $A$, increments moving outward are independent, $w_i$ is decreasing in them and the condition that $A-Y$ be within $40\eta$ of its maximum on $[x_i-1,x_i+1]$ at $x_i$ is increasing in them. Apply the product inequality in opposite directions and then average in $A$. The contact probability is $O(\eta^{2-\epsilon})$ for any $\epsilon>0$ by the local Brownian comparison in Section 9.2 and Brownian reflection on both sides. Sum using $\sum\mathbb E w_i=1$. The mean loss is $O(\eta^{3-\epsilon})$, and the range of $c$ gives $O(\eta^{4-\epsilon})=o(h)$. This proves the comparison upon summing time steps. No union over locations appears in the mean loss.

Finally $J(0)$ is the same for $P,Q$, so $J(T)$ agrees. Use the shrinking balls and narrow continuous test peaks from the existing proof. A peak of height $a$ at the origin lets one differentiate the shift integral in $a$ and gives the joint law of $B,P_T B$. Extend to all $E$ by continuity. Approximate rational wedges by decreasing bounded continuous profiles with a floor tending to minus infinity for the coupled statement. At intermediate times compare finite approximants to their minimum with the earlier evolution. Their means after a further evolution are computed by the just proved one-input transition, so passage to the limit follows by order and the reference parabolic bound. This gives the order condition in DZ Theorem 1.3.
