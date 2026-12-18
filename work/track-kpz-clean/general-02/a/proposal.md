# A test on one equilibrium pair

Let $X_s$ be the evolution from two-sided Brownian motion $B$ of variance rate two pinned at zero. Write $D_s=X_s-B$. Use the order, continuity, equilibrium and separation hypotheses of [Theorem 1.1](../../manuscript/evolution/evolution.tex). We omit the mean inequality. All results below are unrefereed.

For $0<r<e^{-1}$ put $d=\sqrt r\log^2(1/r)$ and let
$$
 \phi_r(x)=(1-|x|/r)_+,\qquad
 Z_r=\frac{2B(0)-B(-r)-B(r)}{2r}.
$$
Let $B'$ be a copy of $B$ independent of the entire evolution and put $W=B'-B$. Let $E_r$ be the event
$$
 W(\sigma(r+u))-W(\sigma r)\le 10d
 \quad(0\le u\le1,\ \sigma\in\{-1,1\}).
$$
This concerns only exterior increments. Define
$$
 C_s(r)=\frac1r\int_{\mathbb R}\big\{\phi_r(y)+
    \mathbb E[D_s(y)Z_r\mid E_r]\big\}\,dy.
 \tag{GA1}
$$
The integrand is nonnegative. Without the conditioning, $C_s(r)$ is at most one.

**Theorem, conditional on the stated hypotheses.** Let $\gamma_0=\min(\gamma,2/3)$ where $\gamma$ is the separation exponent. Assume that the quadratic coefficient $\kappa$ in Section 2 of the manuscript is nonnegative and that for some $0\le\delta<2-1/\gamma_0$,
$$
 \liminf_{r\downarrow0} r^\delta\int_0^1 C_s(r)\,ds<\infty.
 \tag{GA2}
$$
Then Theorem 1.1 holds. The same result applies after changing the sign of all heights and evaluating both tests in this orientation. For $\gamma\ge 2/3$ the allowable range is $\delta<1/2$.

**Proved implication.** The old hypotheses imply this test with $C_s(r)\le1$ for all $s,r$. The new test only uses equilibrium observations. In particular it does not ask for convexity even at a single initial profile. The conclusion of the theorem implies the old hypotheses on the mean. Thus the point of weakening the assumptions is to change what one needs to verify.

Sections 2 to 5 of the manuscript give the short-time comparison used below. Sections 1 and 2 of this note replace precisely the uses of submodularity. Section 3 gives sufficient tests, and Section 4 gives a criterion on local random updates with an explicit limiting case. Section 5 treats nonlinear viscous equations. Section 6 proves a uniform bound for each pair of initial conditions in asymmetric nearest-neighbor exclusion and related schedules of biased exchanges.

## 1. The meaning of the integral

**Proved.** Section 2 of the manuscript gives all the moment estimates and the formal response without using the mean inequality except for the sign. In that section omit the paragraphs on bounded changes and use the assumed sign. The linear shift and constant centering do not affect (GA1), as is also clear from its interpretation below.

Fix $s,y$ and let $F$ be the mean height at $y$. On almost every Brownian input it is finite, and order and addition of constants give finiteness and a $1$-Lipschitz bound for bounded changes there. For $b>0$ put
$$
 w_{x,b}(Y;y)=\frac{F(Y)-F(Y-b\phi_r(\cdot-x))}{b}\in[0,1].
$$
These weights are invariant under addition of constants. For the direction $\phi_r-1$, only the two central Brownian increments change. The law of $B-b(\phi_r-1)$ has density $\exp(-bZ_r-b^2/(2r))$ and the event $E_r$ is unchanged. Apply this to the mean of the height change and differentiate the density at zero, justified by Gaussian moments and the second moment of the change. Thus
$$
 \lim_{b\downarrow0}\mathbb E[w_{0,b}(B;y)\mid E_r]
   =\phi_r(y)+\mathbb E[D_s(y)Z_r\mid E_r].
 \tag{GA3}
$$
The same formula holds without conditioning. For any finite mesh $x_i=x_0+ir$ the sum of the unconditioned limits is at most one. Indeed the score for the sum of the hats is the sum of their Gaussian scores, after pinning the direction at zero. The sum of the hats is at most one, so its difference quotient is at most one. Space translation moves $x$ to zero and $y$ to $y-x$. Average over $x_0$ uniform on $[0,r]$ and exhaust the mesh to obtain the unconditioned bound in (GA1). Adding a constant to the output leaves the weights unchanged. Translating the output just translates the integral over $y$.

Under submodularity each weight decreases when the input increases outside its hat, by applying the inequality to the two separate increases from $B-b\phi_r$. The conditional exterior comparison in Section 5 of the manuscript with independent outward increments bounds the conditional expectation in (GA3) by the unconditioned one. This proves the claimed implication and verifies (GA2) for the reference transition.

## 2. Replacement for the last estimate in Section 5

**Conditional proof.** In the notation of Sections 4 and 5 choose
$$
 \tfrac12<a_0<a<b_0<\gamma_0,\qquad a+a_0(1-\delta)>1.
$$
Keep $g=h^a$, $l=h^{b_0}$ and $\eta=\sqrt g\log^2(1/h)$. Use $r=h^{a_0}$, so $\eta/d$ tends to zero by a power. Fix $0<T\le1$. Work for either pair in (4.2) of the manuscript. Denote the independent reference obstacle by $A$. Keep the switching rule and the reconstruction unchanged. A successful change has length at most $11\eta$ in the variable of integration and
$$
 0\le Y-\widehat Y\le10\eta\,\mathbf1_{\{A-Y\ge\sup(A-Y)-40\eta\}}.
 \tag{GA4}
$$

**Step 1, proved.** Take an independent offset uniform on $[0,r]$ and use the mesh $x_i=x_0+ir$ in $[-M-2,M+2]$. Put $V=A-Y$, $m=\max_i V(x_i)$ and select exactly the vertices with $V(x_i)\ge m-2d$. On a further good event of complement $O(h^\infty)$, both $A$ and $Y$ oscillate by at most $d/10$ on every interval of length $2r$ in the mesh and its two neighboring cells. Use Brownian reflection, the local Brownian estimate of Section 5 and a union bound over the polynomial mesh. Thus lowering $Y$ by $10\eta$ times the sum of selected hats gives a profile below $\widehat Y$ by (GA4), since both endpoints of a changed cell are selected.

For every sufficiently small fixed $\rho>0$, the number of selected vertices is at most $h^{-\rho}$ outside an event of probability $O(h^\infty)$. Here are details. The exterior moment estimate of Section 5 applied beyond $h^{-\rho/2}$ gives $V(x)\le-|x|/2$ there, while $V$ at the vertex nearest zero exceeds $-h^{-\rho/2}/4$ except with the same small probability. In each unit interval of the integer partition a selected vertex is within $2d$ of the maximum over its vertices. By the local Brownian estimate it suffices to count such vertices for a Brownian motion of variance rate four. Fix a candidate maximizing vertex and read the increments outwards in each direction. Count the visits of this walk to $[-2d,0]$ before its first positive observation. At a visit it has probability at least a fixed $c>0$ to be positive after $k=\lceil d^2/r\rceil$ more steps by Gaussian scaling. Take the next visit at least $k$ steps later and iterate. Thus the probability of more than $jk$ visits is at most $(1-c)^{j-1}$, by independence of the future increments at these stopping indices. The count in a finite interval is bounded by this count on an infinite walk on the event that the candidate wins. Take $j=\lceil\log^2(1/h)\rceil$ and sum over polynomially many candidates and unit intervals. The resulting bound on the count is $O(h^{-\rho/2}\log^6(1/h))$.

**Step 2, proved.** For any deterministic list $0\le t_i\le10\eta$ let
$$
 \mathcal T Y=Y-\sum_{i\ {\rm selected}} t_i\phi_r(\cdot-x_i).
$$
Conditional on $A$ and the mesh, the image by $\mathcal T$ of the repinned Brownian law restricted to the preceding good event has density at most two relative to the original law after repinning. The selection is invariant under constant shifts. Any further restriction involving the absolute level of $Y$ or the other observed path has conditional probability at most one and can be dropped after keeping the increment and count bounds. To see this, work modulo constants with the Brownian increments between successive vertices, including one extra vertex on each end. The bridges and all further increments are unchanged. On each selection pattern the map is a translation. The images are disjoint. Indeed
$$
 \max_i\{A(x_i)-\mathcal T Y(x_i)-t_i\}=m
$$
before repinning, and the indices within $2d$ of this maximum are precisely the originally selected ones, since unselected values were only decreased in this formula. This recovery is invariant under repinning. In the Gaussian density the absolute change in logarithm from at most $2h^{-\rho}$ affected increments is bounded by
$$
 C h^{-\rho}(\eta d+\eta^2)/r=o(1)
$$
for $0<\rho<(a-a_0)/2$, as each original increment is at most $d/10$ in absolute value. This proves the density bound.

**Step 3, proved.** Lower the selected hats one at a time, cycling through the same deterministic list of vertices $n$ times with decrement $b=10\eta/n$ per visit. Before each visit the profile has the form $\mathcal T Y$ in Step 2. A selected vertex $x_i$ satisfies the event $E_i(A,\mathcal T Y)$ that $A-\mathcal T Y$ rises by at most $10d$ on the two unit intervals outward from $x_i\pm r$, measured from the adjacent endpoint. Indeed all selected vertices lie in $[-h^{-\rho/2},h^{-\rho/2}]$ on the good event. Every point in these intervals is within $r$ of a mesh vertex, the original value of $V$ at the selected vertex is at least $m-2d$, and the change is at most $10\eta$. Therefore by order, telescoping and Step 2, the expected loss in $F$ on the good event is bounded by
$$
 20\eta\sum_i\mathbb E\big[w_{x_i,b}(Y;y)\mathbf1_{E_i(A,Y)}\big].
$$
The telescoping bound before expectation is independent of the integrated shift.

Apply (5.2) of the manuscript on a radius-two window separately at each vertex, representing the weight by a test against an independent uniform variable. With $B'$ an independent Brownian obstacle, the last display is at most
$$
 20\eta\,h^{-o(1)}N^\epsilon
 \left(\sum_i \mathbb E\big[w_{x_i,b}(Y;y)\mathbf1_{E_i(B',Y)}\big]\right)^{1-\epsilon}
 +O(h^\infty)
$$
by Hölder, where $N\le C h^{-2}$ bounds the number of vertices. The estimates are uniform in $n$. For fixed $h$ send $n$ to infinity. By (GA3), translation and the uniform offset, the inner sum has limit at most $\mathbb P(E_r) C_s(r)$. Reflection gives $\mathbb P(E_r)\le C d^2$. This argument uses only the marginal law of $Y$ after repinning and its independence of $A$.

**Step 4, proved.** Multiply by the length $11\eta$, sum over the finitely many terminal sites as in Section 5, and use Jensen's inequality in $s$. Along the sequence in (GA2) with $h=r^{1/a_0}$ we obtain
$$
 \int_0^{T-h}|J_R(s+h)-J_R(s)|\,ds
 \le C_T h^{-2\epsilon-o(1)}\eta^2(d^2 r^{-\delta})^{1-\epsilon}
       +O(h^\infty)=o(h).
$$
Choose $\epsilon>0$ so that $a+a_0(1-\delta)(1-\epsilon)>1+2\epsilon$. For the reference transition use the bound one in place of (GA2). The functions $J_R$ are continuous. Indeed replace $X$ by $Y$ in both indicators of the comparison identity in Section 5. The two new integrals agree in expectation by repinning and constant shifts. The previous truncation and exterior bounds show that each replacement costs at most $2\eta\|\chi\|_\infty+O(h^\infty)$ since the indicator can change only in a shift interval of this length. Divide the integrated difference by $h$ and take its signed limit to obtain $J_R(T)=J_R(0)$. The recovery argument in Section 5 is unchanged. The Markov property gives all $T>1$ by composition.

## 3. Sufficient scalar bounds

**Proved.** Write $w_0(B;y)=\liminf_{b\downarrow0}w_{0,b}(B;y)$. For each fixed $y$ this is a limit almost surely, by one-dimensional absolute continuity along the direction of the central hat and Fubini, since each translation in this direction after pinning gives an equivalent Gaussian law. Measurable versions suffice. Define
$$
 M_{s,r}(B)=\frac1r\int_{|y|\le r^{-1}} w_0(B;y)\,dy .
$$
The expectation is at most one and $M_{s,r}\le 2r^{-2}$. In (GA2) one may replace $C_s(r)$ by $\mathbb E[M_{s,r}\mid E_r]$. Indeed for $|y|>r^{-1}$ and small $r$, split at $y/2$ by separation, taking $B'$ independently. The centered variable $Z_r$ is independent of $E_r$. Therefore for every $k>0$,
$$
 |\mathbb E[D_s(y)Z_r\mathbf1_{E_r}]|
 \le C_k r^{-1/2}|y|^{-k}\qquad(0<s\le1)
$$
by the moment bound of Section 2 of the manuscript and Cauchy--Schwarz on the total variation error. The probability of $E_r$ is comparable with $d^2$ by reflection. Integrating proves the claim.

**A sufficient condition on changes of slope, proved.** Write
$$
 K_r(B)=\sum_{\sigma=\pm1}
       \{B(\sigma(r+1))-B(\sigma r)\}.
$$
Suppose $M_{s,r}e^{-L_r K_r}$ is nonincreasing in the outward increments on the two exterior unit intervals, where $L_r\ge0$ is $o(\sqrt{\log(1/r)})$. It suffices along a sequence of $r$ tending to zero, for almost every $s$ on $[0,1]$. For precision, condition on the other increments and the bridges of each dyadic partition of the two intervals. Require a version nonincreasing in each partition increment. This test allows the response at an individual terminal position to have either sign of change. It also allows a bounded positive logarithmic derivative of the integral in each outward increment.

The product inequality for independent increments from Section 5 of the manuscript gives
$$
 \mathbb E[M_{s,r}e^{-L_r K_r}\mid E_r]
 \le\mathbb E[M_{s,r}e^{-L_r K_r}].
$$
First use the event tested on the partition and then exhaust the intervals. On $|K_r|\le N\sqrt{\log(1/r)}$ for fixed large $N$, both exponential factors are $r^{-o(1)}$ or smaller. On the complement the variance-four Gaussian tail, $M_{s,r}\le2r^{-2}$ and $\mathbb P(E_r)\ge c r$ make both errors $O(r)$ by Cauchy--Schwarz, for instance with $N=20$. This gives (GA2) for every admissible positive $\delta$.

**A sufficient condition using moments, proved.** Suppose $1<p<\infty$ and $\|M_{s,r}\|_{L^p(ds\,d\mathbb P)}\le C r^{-\beta}$ on $[0,1]$ along a sequence $r\downarrow0$. Then (GA2) holds if
$$
 \beta+\begin{cases}
 3/(2p)-1/2,&1<p\le 2,\\
 1/(2p),&p\ge2
 \end{cases}
 <2-1/\gamma_0 .
 \tag{GA5}
$$
In particular when $\gamma_0=2/3$, a bounded moment of some order greater than $3/2$ suffices. We make no assertion that the moment test is necessary.

To prove this let $p_r(B)=\mathbb P(E_r\mid B)$. For each $\epsilon>0$,
$$
 \mathbb E p_r(B)^2\le C_\epsilon r^{3/2-\epsilon}.
$$
Use two independent copies of $B'$. On each side, the two distances below the common barrier form a Brownian motion with covariance matrix per unit time having diagonal four and off-diagonal two. Making the covariance the identity maps the positive quadrant to a wedge of angle $2\pi/3$, since the cosine of the angle equals the normalized off-diagonal entry of the inverse covariance. The starting radius is $O(d)$. For $0<\alpha<3/2$ the function $R^\alpha\cos(\alpha\theta)$ is harmonic and nonnegative in the wedge, with $\theta$ measured from its bisector. Its value on an arc of radius $u$ is at least $c_\alpha u^\alpha$. Stopping on that arc or exit gives probability at most $C_\alpha(d/u)^\alpha$ to reach the arc first, by the bounded harmonic martingale, first stopping also at an inner circle and sending its radius to zero. The probability to stay in the disk of radius $u$ for unit time is at most $C e^{-c/u^2}$ by independent increments on intervals of length $u^2$. Take $u=1/\log(1/r)$ and multiply the two independent side estimates. Let $\alpha$ approach $3/2$ to obtain the stated bound.

Apply Hölder to $\int_0^1\mathbb E[M_{s,r}p_r]\,ds$ with $q=p/(p-1)$ conjugate to $p$. For $q\ge2$ use $p_r^q\le p_r^2$. For $1<q<2$ interpolate the first and second moments with powers $2-q$ and $q-1$. Divide by $\mathbb E p_r\asymp d^2$ to get (GA5). This proof also allows a decomposition into nonnegative contributions obeying different tests, plus an exceptional contribution of unconditioned first moment $O(r^{1-\delta})$ in $ds\,d\mathbb P$, by $p_r\le1$.

## 4. A test on local updates

**Proved.** Consider a finite directed acyclic network of scalar updates. A node receiving $m$ heights applies a finite convex increasing function $U$ on $\mathbb R^m$ commuting with addition of constants. Increasing means nondecreasing in every coordinate. Put
$$
 c(p)=\sup_v\{p\cdot v-U(v)\}.
$$
A supporting plane at every $v$ gives $U(v)=\sup_p(p\cdot v-c(p))$. Each $p$ of finite cost is a probability vector by order and addition of constants. These costs include the local random data with arbitrary dependence. All bounds first hold for each fixed realization.

Let $\mathcal H(p)=-\sum p_i\log p_i$, with the continuous convention at zero. For every split $a=\lambda p+(1-\lambda)q$ of a finite-cost probability vector $a$ into probability vectors with $0<\lambda<1$, let $J$ and $I$ be the two nonnegative gaps, allowing $J=+\infty$ in the definitions
$$
 \begin{split}
 J&=\lambda c(p)+(1-\lambda)c(q)-c(\lambda p+(1-\lambda)q),\\
 I&=\mathcal H(\lambda p+(1-\lambda)q)
        -\lambda\mathcal H(p)-(1-\lambda)\mathcal H(q).
 \end{split}
$$
For each $\tau>0$ write $L_\tau(u,v)=\tau\log(e^{u/\tau}+e^{v/\tau})$, applied coordinatewise for vectors. The exact uniform error of commuting this operation through the node is
$$
 \sup_{u,v}\big\{U(L_\tau(u,v))-L_\tau(U(u),U(v))\big\}
   =\sup_{p,q,\lambda}(J-\tau I)=:e_U(\tau).
 \tag{GA6}
$$
In particular $0\le I\le\log 2$. To prove the formula, express a scalar $L_\tau$ as the supremum of a weighted average plus $\tau$ times the binary entropy of the weight. In $U(L_\tau(u,v))$ first choose a probability vector $a$, then a binary weight at each coordinate. The resulting two rows of masses are $\lambda p$ and $(1-\lambda)q$, with sum $a$. Summing the two expressions for their joint entropy gives the average binary entropy at the coordinates as $\mathcal H((\lambda,1-\lambda))-I$. If either row has zero mass, the choice gives a value at most $\max(U(u),U(v))$ and may be omitted.

If the cost domain is a face of the probability simplex, every split of $a$ has $p,q$ of finite cost when both weights are positive. Then the objective is
$$
 \lambda(p\cdot u-c(p))+(1-\lambda)(q\cdot v-c(q))
 +\tau\mathcal H((\lambda,1-\lambda))+J-\tau I.
$$
This proves the upper bound in (GA6). For the lower bound choose $u,v$ within $\epsilon$ of the respective cost suprema and add constants so that the binary optimizer for $L_\tau(U(u),U(v))$ is $\lambda$. Send $\epsilon$ to zero. Taking $p=q$ gives zero, also attained on the left for $u=v$.

For an arbitrary cost domain the exact formula uses **all splits of every finite-cost $a$**, declaring $J=+\infty$ if a positive row has infinite cost. In that case use $u$ or $v$ with the corresponding excess over $U$ arbitrarily large and adjust the constants as before. The supremum on the left is infinite. Thus the finite uniform estimate below requires finite costs on all probability vectors on the active parent set, which is equivalent to closure under these splits by convexity. A restricted domain alone does not give the estimate.

**Proved consequence.** For a terminal value $T$ of the network,
$$
 0\le T(f\vee g)-\max(T(f),T(g))
 \le \tau\log 2+\max_\pi\sum_{U\in\pi}e_U(\tau).
 \tag{GA7}
$$
Here $\pi$ ranges over dependency paths from the terminal node to an input. Indeed start with $f\vee g\le L_\tau(f,g)$ and propagate the upper bound by order, addition of constants and (GA6), carrying forward the largest incoming error.

Suppose every path has length at most $Cn$ and $J\le C_1 I^\alpha$ uniformly for all splits, where $2/3<\alpha<1$. Then $e_U(\tau)\le C_2(C_1,\alpha)\tau^{-\alpha/(1-\alpha)}$ by maximization. Taking $\tau=n^{1-\alpha}$ in (GA7) costs $O(n^{1-\alpha})=o(n^{1/3})$. For $\alpha=1$ take $\tau=C_1+1$. The conclusion also holds if $J=o(I^{2/3})$ uniformly as $I\downarrow0$ and $J$ is uniformly bounded, by bounding $J$ by $\epsilon I^{2/3}$ near zero and using $\tau=\epsilon n^{1/3}$, then sending $\epsilon$ to zero. More generally it suffices to have the right side of (GA7) be $o(n^{1/3})$ in probability.

The same conclusion permits unbounded local constants. Suppose $J\le C_U I^\alpha$ with common $2/3<\alpha<1$. It suffices that $\max_\pi\sum_{U\in\pi}C_U^{1/(1-\alpha)}=O_{\mathbb P}(n)$ by the same optimization. For instance, if each node has at most $m$ parents, all paths have length at most $Cn$, the network is deterministic and those powers of $C_U$ are independent with $\sup_U\mathbb E\exp(\lambda C_U^{1/(1-\alpha)})\le B$ for some $\lambda>0$, the chance of exceeding $Kn$ is at most $(m+1)^{Cn+1}B^{Cn}e^{-\lambda Kn}$ by a union bound. Choose $K$ larger than $C\log((m+1)B)/\lambda$.

For macroscopic profiles with the inputs and their maximum and minimum realized up to uniform $o(n^{1/3})$ errors, assume the four centered and scaled outputs at one point converge marginally with finite limiting means. Use the same local randomness throughout and divide heights by $Hn^{1/3}$ with fixed $H>0$. Along a further subsequence take a joint weak limit, possible by tightness of each marginal. By (GA7) the output for the maximum equals the larger limiting output almost surely. Order bounds the output for the minimum above by the smaller limiting output. Taking expectations in this coupling gives the original submodularity hypothesis without microscopic uniform integrability.

**Example, proved.** For two inputs take
$$
 U(v_0,v_1)=\xi+\sup_{0\le p\le1}
 \big\{(1-p)v_0+pv_1-b|p-p_*|^\nu\big\},
 \quad 4/3<\nu\le2,\quad 0<b\le C,\quad 0<p_*<1 .
$$
The reward $\xi$, $b$ and $p_*$ may vary from node to node. The cost is $b|p-p_*|^\nu-\xi$ on the full probability segment, by its supporting lines. Its derivative is Hölder of order $\nu-1$ with a uniform constant, so $J\le C'\lambda(1-\lambda)|p-q|^\nu$ by subtracting the tangent at the mixture. The binary entropy has second derivative at most $-4$ in the open interval, so $I\ge2\lambda(1-\lambda)|p-q|^2$ by concavity and continuity. Thus $\alpha=\nu/2$ works. This nonlinear update has neither a maximum formula over its two input sites nor a fixed positive log-sum formula. As a function of $v_1-v_0$ its derivative takes intermediate values on an interval and reaches both zero and one at finite differences. In particular this calculation allows arbitrary sequences of these updates interspersed with maxima and positive log sums of bounded temperatures. Their cost gaps are respectively zero and temperature times $I$.

**Obstruction at $\nu=4/3$, proved.** The threshold cannot be included for arbitrary networks of depth $O(n)$ even on continuous macroscopic inputs. Work backwards from a terminal node at zero. For $n$ steps on $\mathbb Z$ apply the two-input rule with $\xi=0,\ b=1,\ p_*=1/2,\ \nu=4/3$ to neighbors at displacement $-1,+1$. Then for $\lceil n^{2/3}\rceil$ steps send each site deterministically one step farther from zero, choosing right at zero. These latter nodes have a single active parent. The resulting terminal functional $T$ is the supremum over choices of successive right probabilities $p_j$ of the expected input at the eventual position minus the expected cost $\sum_{j=1}^n|p_j-1/2|^{4/3}$. This follows by induction on the number of remaining steps. Call the position after the first $n$ steps $X$. Take the two inputs
$$
 f(z)=-n^{1/3}\min(1,(-z/n^{2/3})_+),\qquad g(z)=f(-z).
$$
Their maximum is zero and $T(0)=0$. Couple the controlled steps by fresh uniforms with a symmetric walk ending at $S_n$. For expected cost $K$,
$$
 \mathbb E|X-S_n|\le 2\sum_j\mathbb E|p_j-1/2|\le 2n^{1/4}K^{3/4}.
$$
By symmetry and the second and fourth moments $n$ and $3n^2-2n$, each of $S_n>\sqrt n/2$ and $S_n<-\sqrt n/2$ has probability at least $3/32$, by Cauchy--Schwarz. If $K\le c n^{1/3}$ and $4c^{3/4}\le3/64$, then either wrong side of zero has probability at least $3/64$ by Markov's inequality. After the deterministic steps it costs $n^{1/3}$ on the corresponding input. Larger $K$ already costs $c n^{1/3}$. Hence both $T(f)$ and $T(g)$ are at most $-c n^{1/3}$ for such a fixed $0<c<3/64$.

To disprove even preservation of submodularity in general networks, append a maximum of $T$ and the value at zero of the original input minus $c n^{1/3}/2$. For $f,g,f\wedge g$ this returns $-c n^{1/3}/2$, and for $f\vee g$ it returns zero. The defect survives scaling. The extra branch may simply copy the input at zero until the last update. This construction uses location-dependent rules and a deterministic branching geometry. It says nothing against order plus Brownian equilibrium and separation, or against a sharper argument for homogeneous random rules.

## 5. Viscous equations

**Conditional on classical solutions and comparison.** For two solutions $u,v$ of
$$
 u_t=\nu(t,x)u_{xx}+H(t,x,u_x)+\xi(t,x)
$$
with the same coefficients and forcing, let $0\le\nu\le N$. Suppose that for some $c>0$ and $2\le p<4$, every relevant pair of slopes $a,b$ and every $\lambda\in[0,1]$ satisfy
$$
 \lambda H(a)+(1-\lambda)H(b)-H(\lambda a+(1-\lambda)b)
 \ge c\lambda(1-\lambda)|a-b|^p
$$
at the point in question. Assume comparison with classical supersolutions in the chosen class, including the one below, with order preservation and addition of constants for solutions. Put $w=L_\tau(u,v)$ and $\lambda=e^{u/\tau}/(e^{u/\tau}+e^{v/\tau})$. Differentiation gives
$$
 w_t-\nu w_{xx}-H(t,x,w_x)-\xi
 \ge \lambda(1-\lambda)\{c|u_x-v_x|^p-(N/\tau)|u_x-v_x|^2\}.
$$
For $p=2$ take $\tau\ge N/c$ positive and fixed. Then $w$ is a supersolution. For $p>2$ the right side is at least $-C(c,N,p)\tau^{-p/(p-2)}$ by scalar minimization. Add $C t\tau^{-p/(p-2)}$ to $w$. Its initial value dominates the maximum of the inputs, so at times $t\le C_0n$ the analogue of (GA7) has error at most
$$
 \tau\log 2+C C_0 n\tau^{-p/(p-2)}.
$$
Taking $\tau=n^{(p-2)/(2p-2)}$ for $p>2$ gives $o(n^{1/3})$. This applies, for example, to $H(t,x,a)=a^2+b(t,x)\sqrt{1+a^2}$ with arbitrary nonnegative $b$ for which the stated hypotheses hold, since the quadratic part gives $p=2$ and $c=1$. Additive kicks of a common function of space commute exactly with $L_\tau$ and may be inserted at deterministic or random times, finitely many on bounded intervals. The comparison adds the errors only over the actual elapsed time. This proves the mean inequality for limits under the marginal convergence conditions of Section 4. For irregular forcing this argument requires an approximation with common coefficients for all four inputs, the same constants in the comparison, and convergence of the four output laws. It does not construct such an approximation or the stationary law.

## 6. Biased nearest-neighbor exclusion and other schedules of local exchanges

**Proved finite comparison.** Let integer heights satisfy $h(i)-h(i-1)=2\eta_i-1$ with bits $\eta_i\in\{0,1\}$ and common parity of heights at each site. At a scheduled bond $(i,i+1)$ sort its bits into increasing order with probability $p$, and into decreasing order otherwise. Allow different $p\ge p_*>1/2$ at each update. Condition on the schedule and the parameters and use independent choices of direction. The schedule and parameters are external to these choices. In particular one can include independently sampled holds by omitting those updates. Use the same choices for every input. The corresponding height update changes only $h(i)$, to $\max(h(i-1),h(i+1))-1$ in the first case and $\min(h(i-1),h(i+1))+1$ in the second. Each update preserves order of heights and also preserves coordinatewise order of the bits.

Let $T$ denote a finite composition. Suppose $f-g$ is nonincreasing and constant on each of the two tails. Then for constants $C,c>0$ depending only on $p_*$ and every $k\ge1$,
$$
 \mathbb P\{\sup_i[T(f\vee g)(i)-\max(Tf(i),Tg(i))]\ge 2k\}
 \le C e^{-c k^2}.
 \tag{GA8}
$$
The estimate is uniform in the schedule length, the number of discrepancies and the inputs. It uses no invariant law for the original growth.

**Proof.** If the inputs do not cross, order suffices. Otherwise write $h=f\vee g$. The bit configurations are ordered $\eta^f\le\eta^h\le\eta^g$. On the finite ordered list of sites where $\eta^f<\eta^g$, write $L$ if the middle bit equals the lower one and $R$ if it equals the higher one. All letters $L$ precede all $R$ initially. Indeed the heights cross through equality by parity and the difference changes by at most two at a site.

The outer two configurations determine the motion of this list. Updating one discrepancy next to a common bit transports its letter unchanged, since the sorting acts on all three rows. Updating a pair of discrepancies leaves the outer two rows unchanged and sorts the corresponding adjacent letters with $L$ first with probability $p$, and $R$ first otherwise. Thus conditional on the evolution of the outer two rows the schedule of these adjacent letter updates is fixed and their choices are independent with their original probabilities. One may generate the outer rows first, leaving each coin at a pair of discrepancies unexamined. The numbers of both letters are fixed.

For fixed letter counts write $I$ for the number of pairs $R$ before $L$, and order words by the number of $R$ in each prefix. For every fixed adjacent update the sorting map is monotone in this order. Indeed if the prefix counts before and after the pair are $u,v$, the new intermediate count is $\max(u,v-1)$ or $\min(u+1,v)$, respectively. For fixed $p_*\in(1/2,1)$ put $z=(1-p_*)/p_*$. The law proportional to $z^I$ is invariant under every individual update with parameter $p_*$, since the two orderings of distinct letters have weight ratio $1:z$. Start that process from this law. Use common uniforms at each update to dominate the original process, whose initial word is minimal and whose probabilities of putting $L$ first are at least $p_*$. For $p_*=1$ decrease the lower bound first.

After the specified updates, the difference $Th(i)-Tf(i)$ is twice the number of $R$ through $i$, and $Th(i)-Tg(i)$ is twice the number of $L$ strictly beyond $i$, by the unchanged outer height differences on the far tails. Both counts increase in the word order. If both reach $k$ at a cut then $I\ge k^2$ there. Under the dominating law this costs at most
$$
 z^{k^2/2}\prod_{j\ge1}(1-z^{j/2})^{-1}.
$$
Indeed the normalizing sum is at least one and the numbers of $L$ after each successive $R$ form a nonincreasing list summing to $I$ which determines the word. The product sums the weights of all integer partitions by their part multiplicities and is finite. This proves (GA8) at each specified time.

**Proved consequence for the full line.** The same estimate applies at every fixed finite duration to independent Poisson clocks of bounded total rate per bond with the stated bias. This includes ordinary asymmetric nearest-neighbor exclusion, using the merged clocks of the two directions. To justify passage from finite schedules, for any fixed site the probability of a backwards dependency chain of length $j$ is at most $(2Ct)^j/j!$ for total rate bounded by $C$ and duration $t$. Indeed each update of a height reads a neighbor. Count the at most $2^j$ sequences and time-ordered Poisson events by their intensities. Repeated clocks use distinct ordered times and the same factorial moment bound by independence on disjoint time intervals. Hence finite boxes give the limiting outputs at finitely many sites. Exhaust the sites for (GA8).

**Proved bound for arbitrary inputs.** At one terminal site $y$, let a deterministic set of $m\ge 2$ sites contain all the initial sites of dependence, except with probability $\epsilon$. For arbitrary inputs $f,g$ of the stated parity and unit steps,
$$
 \mathbb P\{T(f\vee g)(y)>\max(Tf(y),Tg(y))
                +2k\lceil\log_2 m\rceil\}
 \le\epsilon+C m e^{-c k^2}.
 \tag{GA9}
$$
Indeed put one cone $(f\vee g)(j)-|i-j|$ at each of the $m$ sites $j$. Its whole profile lies below $f$ or below $g$, according to which supplies the value at $j$. Their maximum agrees with $f\vee g$ on the required set, since both inputs have unit steps. Merge consecutive groups by a balanced binary tree in order of $j$. The difference of an earlier cone minus a later one is nonincreasing with constant tails. The same holds for the two maxima at each merge. Indeed for all earlier and later pairs $u,v$ and $i<i'$ one has $u(i)+v(i')\ge u(i')+v(i)$, so maximize over both groups. Apply (GA8) at the fewer than $m$ merges. The errors accumulate only along a branch and every leaf output is bounded by $Tf$ or $Tg$. This proves (GA9). The cones need no scaling limits.

**Vanishing bias, proved.** If $p_*=1/2+\theta$ with $0<\theta<1/2$, then the explicit bound in the proof of (GA8) is at most $\exp(C/\theta-2\theta k^2)$. Indeed $z\le e^{-4\theta}$ and the logarithm of the product is bounded by $\sum_{l\ge1}1/(l(e^{2\theta l}-1))\le C/\theta$. For a polynomial number of input sites, (GA9) therefore gives an error of order $(\theta^{-1}+\sqrt{\theta^{-1}\log n})\log n$ outside probability $O_D(n^{-D})+\epsilon$, allowing a constant depending on $D$ and the polynomial exponent. In particular the error vanishes after division by $n^{1/3}$ when $\theta n^{1/3}/\log n\to\infty$ and $\epsilon\to0$. This estimate is solely for the coupling. It makes no assertion about the correct scaling at vanishing bias.

**Conditional transfer to the mean inequality.** For time at most $C_0 n$ in the Poisson case, the preceding dependency bound allows $m=O(n)$ and $\epsilon=O(e^{-n})$ by taking the interval radius a sufficiently large constant times $n$. The same argument works for every schedule with polynomial dependence range in probability. For each fixed $D>0$ in the Poisson case take $k=C_D\sqrt{\log(2+n)}$ to get error $O_D(\log^{3/2}(2+n))$ outside probability $O_D(n^{-D})$ in (GA9). Thus the mean inequality follows by the joint subsequence argument after (GA7) whenever the four marginal output laws converge as there. These are estimates for every fixed choice of the inputs, also for random inputs independent of the schedule and all choices of direction. No event simultaneous over all inputs is asserted.

For clarity, continuous bounded macroscopic functions can be realized by inputs of unit steps at any specified slope $q\in(-1,1)$, space scale $A n^{2/3}$ and height scale $Hn^{1/3}$ with $A,H>0$. First take bounded Lipschitz functions $f,g$. Round $qi+Hn^{1/3}f(i/(An^{2/3}))$ at site $i$ to the nearest integer of parity $i$, and similarly for $g$. The successive target values differ by strictly less than one for all large $n$, so successive rounded values have odd differences of absolute value less than three. Their maximum and minimum are valid unit-step inputs and realize the desired profiles after centering and scaling. For general bounded continuous functions use uniformly bounded Lipschitz approximants converging in the weighted norm, for example fine linear interpolation on growing compact intervals and constant continuation. Weak continuity and order between fixed constant inputs with integrable outputs give convergence of the four means by uniform integrability.

The argument establishes neither tightness nor Brownian equilibrium nor the separation estimate. It uses strict uniform bias and adjacent sorting and does not handle general longer jumps.

## 7. Two controls on the response test

**Proved.** These are tests on a single scalar mean at each position. We do not assert that they are transitions with all the other assumptions of the theorem.

First, $F_y(f)=\max((f(y-1)+f(y))/2,f(y+1))$ fails submodularity. Give the three sites the two triples $(2,-2,0)$ and $(-2,2,0)$. Both outputs and the output for the minimum are zero, while the maximum gives two. Still $C(r)\le 2$ for this mean. Indeed the weight in (GA3) is bounded by the sum of the two nonnegative quantities $(\phi_r(y-1)+\phi_r(y))/2$ and $\phi_r(y+1)$. Integrate and divide by $r$. A bound by the number of sites covers every increasing constant-equivariant functional of a fixed finite set of input sites, by the sup norm bound on the change at those sites. A uniform estimate for compositions whose number of sites grows needs separate proof.

**Proved obstruction.** Order, addition of constants, spatial stationarity and the positive sign of the quadratic response do not by themselves imply (GA2) for a family of scalar means. At one time consider
$$
 F_y(f)=\tfrac12\mathbb E\min_{|x-y|\le1}\{f(x)-B''(x)\}
         +\tfrac12\max(f(y),f(y+a)),
$$
where $B''$ is another independent Brownian motion of variance rate two. The minimum term is translation covariant after expectation by repinning. At $y=0$ the quadratic response to adding $2zx$ on a sufficiently large interval exists and is positive for large $a$. The minimum term has a fixed finite second derivative by the Gaussian density on $[-1,1]$ and the second moment of the minimum. The unweighted maximum term has second derivative $4a^2/\sqrt{4\pi a}$ at zero by differentiating $\mathbb E(B(a)+2az)_+$.

Nevertheless $C(r)\ge c r^{-1/2}\log^{-4}(1/r)$ for all sufficiently small $r$. For $|y|\le1/2$ put $U=B''-B$. If the maximum of $U$ on $[y-1,y+1]$ lies in $[-r/2,r/2]$, the minimum term before averaging contributes at least $1/4$ to $w_{0,b}$ for every $b>0$, by testing the same optimizer. On the central intervals impose $U(x)\le-2\sqrt r$ for $r/2\le |x|\le r$. This has probability bounded below by a positive constant by Brownian scaling. Independently, on each side beyond $\pm r$ require both $U$ and $W$ to rise by at most $\sqrt r$ from that endpoint for length two. Together these events imply the maximum claim and $E_r$.

Each exterior event has probability at least $c r^{3/4}$. Use the wedge from Section 3 starting on the bisector at radius $R_0=c_0\sqrt r$. The bounded harmonic function on the wedge intersected with the unit disk given by
$$
 R^{3/2}\cos(3\theta/2)+R^{9/2}\cos(9\theta/2)
$$
vanishes on the sides. On the arc it is $2\cos(3\theta)\cos(3\theta/2)$, positive only within $|\theta|<\pi/6$. Its starting value is at least $R_0^{3/2}$ and its supremum at most two. Stopping at exit gives probability at least $R_0^{3/2}/2$ to reach this central arc before hitting the sides. From the central arc a fixed ball stays inside the infinite wedge, so independent Brownian motion from there has uniformly positive probability to stay in the wedge for a further two units of time. The two sides are independent. Divide their product times the central probability by $\mathbb P(E_r)\le C r\log^4(1/r)$ and apply (GA3) integrated over $|y|\le1/2$ to obtain the lower bound.

The obstruction concerns automatic bounds for the scalar test alone. Whether the additional Markov, equilibrium and separation properties by themselves exclude such concentration remains open here.

## 8. Checks, inputs and remaining questions

**Conditional checks on the manuscript.** In Section 2 the truncation of the conditional mean uses the variation estimate for a bounded function of the entire observed path times the next change. The argument is valid because the latter has a bounded second moment under both measures, including the product obtained after splitting. In Section 4, for a fixed candidate run start, one must retain the previous outgoing increment in the past up to the midpoint of the gap. The split then uses just the separation assumed in the statement. This matches the source. In Section 5 the variable $z$ must be fixed after changing the integration variable and before comparing records. The stated order of operations does this. The substitution of $\widehat Y$ costs only the length in (5.4) since the pathwise upper bound for the loss ignores $z$.

**Proved clarifications.** The deterministic ordered-output estimate can dispense with choosing couplings. For a test $\chi$ of $m$ heights and $C\ge\max_i\|\partial_i\chi\|_\infty$, the functions $v\mapsto C\sum_i v_i\pm\chi(v)$ are increasing. Apply stochastic order by bounded truncation and pass to the limit using integrability. This gives the bound by $C$ times the sum of the differences of means. In the geodesic limit in Section 3 the affine time parameter in DOV Theorem 1.8 already inserts the linear change of station. On row $-j$ the normalized quantity in that theorem is precisely $(nw-j)/(2n^{2/3})$ at station $w$. In Section 6 when excluding $\gamma>2/3$, take a smaller exponent strictly between $2/3$ and $\min(\gamma,1)$ before centering, so the deterministic shift $vt$ preserves the bound used there.

**Dependencies.** The condensed proof is in [short.md](short.md). The replacement uses the manuscript's equilibrium moment and response argument, its short-step record comparison and its reference estimates. The only specialized external input for the single transition is [DOV, Theorems 1.5, 1.7 and 1.8, Lemma 10.2 and Corollary 10.7](../../verification/papers/1812.00309v7.pdf). The extra claim on joint random maps uses [DZ, Theorem 1.3 and Remark 1.4](../../verification/papers/2412.13032v3.pdf), with the hypotheses in Section 6 of the manuscript. The new estimates use only elementary Gaussian changes of density, Brownian reflection and stopping, ordinary convexity and elementary couplings. The viscous calculation is conditional on existence and comparison as explicitly stated.

**Open.** The comparison with (GA2) needs no pointwise inequalities for terminal means, but does not supply the bound for every ordered scalar model. Nor does it give compactness, a Markov limit, the equilibrium Brownian profile, positive $\kappa$ or short-time separation from a microscopic rule. The finite comparisons above verify the mean inequality on convergent subsequences under their respective hypotheses. Extending the response estimate to models with longer particle jumps, sign-changing local curvature or unresolved hidden state requires further input.
