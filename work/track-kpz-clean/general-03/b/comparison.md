# Point sources for Brownian growth and the comparison at a crossing

Use the height conventions of [the scale manuscript](../../manuscript/scale/scale.tex). At a raw start $(j,r)$ subtract the plane of slope $d$ and rate $b(d)$, including the starting value. For
$$
 dh_i=dB_i+g(h_i-h_{i-1})\,dt
$$
use independent standard Brownian motions. A point source has height zero at the pin after centering, height $-\infty$ elsewhere, and its pin then follows its Brownian motion without drift. Sites to its left stay at $-\infty$. On the right take the decreasing limit from initial raw heights $-M(i-j)$ relative to the pin, $M\to\infty$.

**Theorem, conditional on the continuous trajectory theorem and the verified stationary estimates.** For the exponential mixtures of [A](../a/diffusion.md) and the polynomial growth hypotheses of [the coordinator](../coord/diffusions.md), the exact additional condition for this point field to converge is
$$
 \int_{R}^{\infty}\frac{dx}{g(-x)}<\infty
 \quad\text{for some }R>0\text{ with }g(-R)>0.
 \tag{BC1}
$$
Under (BC1) the field converges jointly in law locally uniformly on $s<t$ to the same directed landscape as all finite lists of trajectories in Theorem 1.1. All raw starts are included. The result for admissible initial heights converging in hypographs with a common linear upper bound follows by [the initial data argument](proposal.md#4-initial-data). If (BC1) fails, even the latter conclusion for general data is false. The regular cones of sufficiently small fixed slope still work. Section 4 below gives a common extension of the drift hypotheses.

The new comparison uses local order against a maximum only inside a moving cylinder. There the point-source gaps lie between two stationary gaps. No estimate on its steep gradients at the starting face is required. The same proof covers the positive heat kernel of [C](../c/white.md) directly from the microscopic kernel bounds. It does not need the ordered minors, a transposed construction, or time tightness of the kernel as an input.

## 1. A shorter comparison at a crossing

**Proved replacement for Section 4 of [the rows manuscript](../../manuscript/rows/rows.tex).** Retain $V,U,W$ and let $X$ evolve from the maximum of the initial rows $V,W$. At the top of a slab suppose $V-U>\delta S_n$ at $x$ and $U-X>\delta S_n$ at $y>x$. The right inequality implies $V-U<-\delta S_n$ there. At that time take a zero of the spatial interpolation of $V-U$ between the sites. Throughout the slab, on a fixed-width collar of the moving line through this zero, $|V-U|\leq\delta S_n/2$. Indeed the slab and its collar shrink to zero in scaled units and the trajectories $V,U$ converge uniformly to continuous limits. There is no required oscillation bound for $X$. One can take the dividing location rational within one raw space unit of the zero, uniformly enlarging the collar in this estimate. The witnesses are still strictly on their respective sides.

Thus on the middle collar both $V\leq U+\delta S_n$ and $U\leq X+\delta S_n$. At the fixed far left and far right collars the respective inequalities follow from the signs of $V-U$. Apply local comparison in the left and right cylinders separately. Both inequalities must fail somewhere on the corresponding bottom faces, giving witnesses in the same order on the preceding slab. Use the same rounded integer threshold throughout. This works for jumps, since it bounds the whole collar for all times of the slab. It only uses deterministic rational choices of the dividing line after taking a countable intersection. Iterating contradicts the base order. This removes the connected components and all measurability issues involving projections of marks.

**Three rows, proved check.** The use of the terminal maximum error in Section 3 is valid for shifts measurable in the limiting trajectories. For each fixed terminal and integer triple, couple uniform convergence on compacts with the two-sided linear envelopes and the errors for all rational shifts, using a diagonal subsequence. With the outer slopes strictly bracketing the middle, the input order with any positive slack persists microscopically. Approximate the middle shift downwards and the two outer shifts upwards to obtain a countable implication, then remove the slack by the constant-shift identity. The terminal conclusion only concerns the three individual outputs. For shifts $w,-w$ at the two outer rows, with $w=(A_{2M}-A_0)/2$, the maximum at the terminal is $(A_0+A_{2M})/2$. Therefore $2A_M-A_{2M}-2e_M\leq A_0$. In the subsequent conditional expectation retain only $2A_M-A_{2M}$ inside the conditional maximum after paying $2\mathbb E(e_M^++e_M^-)$ in absolute error. The terms $e_M^\pm$ need not be independent of the central input. The other two rows and their shared future are jointly independent of it. These facts survive weak convergence for each finite list. Prediction in Sections 3 and 5 is with respect to the past **increments**, as the absolute levels on a negative half-line can reveal a future increment via the pin at zero.

## 2. A local version of the point-source test

**Proved under the indicated comparison and stationary bounds.** Use the scales and constants of [Section 2 of the proposal](proposal.md#2-proof-of-field-convergence), including $H_0=\lceil n^{1/8}\rceil$, $U=(n/H)^{1/100}$, $R=UW_H$ and $P=uR=H\Delta(u)$. It suffices to have the following tests simultaneously for starts in a compact, with probability tending to one.

1. At age $H_0$ the centered source is bounded below by $-o(S_n)$ on the moving interval of radius $2R(H_0)$. One can use any earlier age if the comparisons apply starting there. For the upper comparison it suffices that the source be dominated by every evolution above its value at the pin, or that at delay at most $H_0$ it have the upper bound in (FS3) of the proposal.
2. Inside the cylinders used below, from age $H_0$ on, let $X$ be the source plus a constant, and let $V_j$ be one or two auxiliary trajectories. If $Y\leq X\vee\max_j V_j$ at the base and along the lateral collars, then at the terminal
$$
 Y\leq X\vee\max_j V_j+o(S_H),
$$
with the error added to the entire maximum. Here $H$ is the scale of the interval enlargement, with $H=n$ for the last comparison. The error divided by $S_H$ must vanish uniformly. Only the stated finite or polynomial lists of auxiliary trajectories are used. A supersolution within $o(S_{H_0})$ of the maximum from above suffices by the scale ratios. For the original per-input maximum assumption one can instead use the deterministic comparison at the initial time in the proposal.

Here are the changes to the interval enlargement. At age $H$ work on a cylinder of radius $40R$ centered on the cell's moving line, up to age $H+hH$, $1\leq h\leq8$. In the units of that proof use three stationary solutions started at the beginning of the cell with planes
$$
 p x+(t-t_1)p^2,\qquad (p\pm e)x+(t-t_1)(p\pm e)^2-e/2,
 \qquad |p|\leq 3/2,\quad e=1/64.
$$
Here $t_1$ is the time of the first face of this cylinder. Take a fixed finite mesh as before. On each lateral collar the corresponding outer plane exceeds the middle one by at least $e(39-24-1/2)$ since $2|p|h\leq24$. On the base outside $|x|\leq3/4$ the larger exceeds it by at least $e/4$. At the selected target both lose by $e/4$. These inequalities persist with half margins by the same stationary estimate on the cell. Apply test 2 with $Y$ the middle trajectory and the two other trajectories as $V_j$, raising $X$ by the current deterministic deficit plus $2P$. Thus the loss is at most $10P$ in one step. Use the original doubling argument beginning at $H_0$ to get the lower bound at the common grid time $b$. This comparison uses no independence of the three rows at the bottom of the cylinder. Throughout each such cylinder the displacement from the characteristic through the source is $o(H)$ since $R/H=o(1)$ uniformly.

For the final lower comparison take the earlier lower tent at $b$ with floor $-2J-|y|$ and compare to the source and the regular input $F(y)=-J+|y|$ started at $b$. Work on a cylinder of fixed large scaled radius centered at zero, containing the terminal compact in its interior. The trajectory from $F$ dominates that from the lower tent on its sides throughout the remaining window with arbitrarily high probability by continuous-input convergence. Indeed, in the limit, at large $|y|$ the tent output is at most $C-|y|+O_{\rm a.s.}(\log^2(3+|y|))$ by parabolic confinement, whereas the output from $F$ is at least $-J+|y|-O_{\rm a.s.}(\log^2(3+|y|))$ by the diagonal trial. The bounds follow uniformly down to zero elapsed time from DOV, Corollary 10.7. Use a strip of scaled width one for each collar. At fixed $J,\varepsilon$ there are just finitely many comparisons, so choose the radius after them. Every point of this cylinder has age at least $\varepsilon n-O(1)$ and lies at displacement $O_{J,\varepsilon}(W_n)=o(n)$ from the characteristic through the source. Test 2 gives the terminal lower comparison, since $F$ contributes a term tending uniformly to $-\infty$ in probability on the observed compact as $J\to\infty$. Upper tents and passage to the limit are unchanged. For diffusion models with $v>0$, all cylinders are therefore inside the region
$$
 v t/2\leq i-j\leq 2vt,\qquad t\geq H_0,
 \tag{BC2}
$$
where $t$ is raw age. Bounded enlargement for the predecessor sites is harmless.


## 3. A sharp entrance condition

**Step 1, proved for (BC1).** Take the raw pin at the origin of the space and height coordinates and use age $t$. On each finite prefix of the positive sites use the scalar construction with initial heights $-Mi$. Passage $M\to\infty$ is decreasing. The following scalar observation proves finiteness at each positive time. If the predecessor stays above $b$ for a time interval of length $a>0$ and the oscillation of the current Brownian motion there is at most $L$, then at the end the current height is at least
$$
 b-2L-C_a,
 \qquad \int_{C_a}^\infty\frac{dx}{g(-x)}<a.
$$
Indeed subtract the Brownian increment, then add $L-b$. The resulting variable has derivative at least $g$ of itself. Every finite starting value reaches $-C_a$ by time $a$ or is already higher. Use successive disjoint intervals of length $a$ along a path of sites and the Brownian lower bound thereafter. A finite upper bound follows by monotonicity from the construction at $M=1$. On compact age intervals away from zero the bounds permit passage to the integral equation on each finite prefix and imply continuity. Dependence on the starting time is continuous as well. For two starts compare their Brownian increments in the age coordinate on the prefix. If the maximum norm difference is $\delta$, the differences of the noise-subtracted solutions through site $i$ are bounded by $2i\delta$ by scalar comparison, uniformly in $M$. This proves simultaneous measurability and continuity of the limit.

Every full evolution above the source at the pin dominates it on the right. The drift there is nonnegative at the pin, and on any finite prefix the remaining initial heights dominate $-Mi$ for large $M$. Thus comparison and passage to the limit suffice, without any growth assumption on the negative values of these singular profiles.

**Step 2, proved coarse bound.** For each fixed $V<\infty$ there is $C_V<\infty$ such that with probability tending to one simultaneously for starts in the prescribed compact, $H_0\leq t\leq Cn$ and integers $0\leq i\leq Vt$ relative to the pin,
$$
 -C_V t\leq X_i(t)\leq C_V t.
 \tag{BC3}
$$
Here $X$ denotes the raw height relative to its initial pin. For the lower bound take $a=1/(2V+2)$ and use the preceding scalar estimate over $i$ consecutive time intervals. The loss at each step is bounded by $C_a$ plus twice the Brownian oscillation on that interval and the oscillation of the preceding site's motion during this step. For arbitrary starts in a raw unit time cell, enlarge each of the deterministic step windows based at the cell's left endpoint by one unit. Group the resulting terms by site. Their sum has an exponential moment at a fixed positive parameter at most $e^{C(i+1)}$ by independence across sites and Gaussian reflection on intervals of bounded length. From the last step to age $t$ the remaining loss is at most a single Brownian oscillation up to that age. Its tail at a large multiple of $t$ is $O(e^{-ct})$. Use integer age cells with the windows enlarged by one. A polynomial union bound proves the claim. This proves test 1 at age $H_0$ since $R(H_0)=o(H_0)$ and $H_0=o(S_n)$.

For the upper bound take a stationary trajectory of some fixed slope, begun before all starts in the window, and repin at each start. It dominates the singular evolution. Uniformly for $0\leq i\leq Vt$ this trajectory's raw increment at the considered displacement equals its mean plane plus $o(t)$ with high probability. Indeed at deterministic sites and integer times the centered increments have all norms $O_k(\sqrt t)$ by the Brownian temporal law and the square root spatial bounds. Use unit oscillations for arbitrary times, then sum high moment bounds over the polynomial grid using $t\geq H_0$. The same conclusion holds for each of finitely many fixed stationary slopes, however large.

**Step 3, proved gap comparison.** Couple $X$ with a full stationary trajectory $A$ having the same driving motions. At any positive time no strictly negative entry of $\nabla X-\nabla A$ precedes a strictly positive entry on the positive sites. Indeed on each fixed finite prefix and before taking $M\to\infty$, the gap differences $D_i$ are initially negative for large $M$. They solve
$$
 D_i'=-c_iD_i+c_{i-1}D_{i-1},\qquad c_i\geq0,
$$
with $c_i$ the negative secant slope of $g$ between the two gaps. At site one the incoming term is instead $g(\nabla A_0)\geq0$. By an integrating factor, the first difference can change sign only from negative to nonnegative. Inductively each successive difference stays negative until the preceding one first becomes nonnegative and can then change only to nonnegative. The assertion persists in the limit for strict signs.

Put $a=v/3$, $b=3v$, $V=b+2$. With high probability the gap at every $a t\leq i\leq b t$ lies between the gaps of two fixed stationary trajectories $A^-,A^+$ of sufficiently negative and positive slopes $q_-,q_+$. To see the lower bound take $m=\lceil (b+1)t\rceil$. By (BC3) and the stationary estimates,
$$
 (X_m-A^-_m)-(X_i-A^-_i)
 \geq -2C_V t-q_-(m-i)-o(t)>0
$$
for $q_-<-2C_V-1$. A negative gap difference at $i$ would preclude this increase. For the upper bound use instead
$$
 (X_i-A^+_i)-(X_0-A^+_0)
 \leq 2C_V t-q_+ i+o(t)<0
$$
for $q_+>(2C_V+1)/a$. A positive gap difference at $i$ would preclude this decrease. All stationary increments are compared at the same time so the rate terms cancel. These estimates hold simultaneously for the entire requested set, since the finite-prefix sign assertion is deterministic and the earlier moment events were simultaneous.

**Step 4, proved local maximum estimate.** The two stationary gap bounds yield $|\nabla X|\leq n^\delta$ with high probability on the cylinders for every $\delta>0$, by a polynomial union and unit oscillation moments. The same is true of all the stationary comparisons used in the enlargement and the finite list of regular auxiliary trajectories at $b$, using the bounds of [the drift construction](../coord/diffusions.md) or Section 4 below. With $m$ the power in the local convexity condition, take $\delta>0$ so small that $m\delta<1/24$. For exponential mixtures take a fixed temperature $1/\alpha$. For the other drifts take $\tau=Cn^{m\delta}$. The logarithmic sum of the two or three upper trajectories in the cylinder is a supersolution. Indeed after subtracting the common noise, its derivative is the weighted average of the drifts, and its incoming gap is $-\tau\log\sum_j p_j e^{-\eta_j/\tau}$ for those same weights and incoming gaps $\eta_j$. Apply Jensen to $z\mapsto g(-\tau\log z)$ on the indicated interval. Scalar comparison in each moving cylinder proves test 2 with cost $\tau\log3=o(S_{H_0})$. This proves the field assertion by Section 2. For admissible hypographs use the comparison at the pin for lower bounds, with upper bounds by the continuous theorem. No logarithm of a polymer kernel is required.

**Converse, proved.** If the integral in (BC1) diverges, then for fixed age $t$ and any finite upper bound on the predecessor and Brownian oscillation, the height at a site tends to $-\infty$ as its initial value tends to $-\infty$. Apply the reverse scalar comparison with a finite constant shift to the equation $y'=g(y)$. Thus the proposed source stays at $-\infty$ to the right. This failure also occurs for finite admissible profiles. At time zero use $di-M$ off the pin and zero there. All evolutions are bounded above by the evolution from $di$. At each fixed $n$ and site $[vn]>0$ the predecessor is consequently bounded above on $[0,n]$ for every $M$. Let $M$ increase, then choose a deterministic $M_n\geq n^2$ so the centered output divided by $S_n$ is below $-n$ with probability at least $1-1/n$. The scaled hypographs converge to a single spike with common upper bound zero.

For instance $g(x)=\sqrt{1+x^2}-x$ satisfies the coordinator's assumptions, with $g''/|g'|\geq [2(1+R^2)^{3/2}]^{-1}$ on $[-R,R]$, and fails (BC1). The powers $(-x)_+^\nu$ and $(\log(1+e^{-x}))^\nu$ with $\nu>1$ satisfy (BC1), as do A's exponential mixtures.


## 4. One class of drifts including both examples

**Conditional extension of the microscopic verification.** In [the coordinator's note](../coord/diffusions.md) keep the $C^1$ assumption, convexity, nonnegativity, monotonicity, the zero limit at positive infinity and nontriviality. In place of polynomial growth and polynomial local temperatures assume that for some $c,C>0$ and $L\geq0$ with $\lim_{R\to\infty}L(R)/R=0$ one has
$$
 \begin{split}
 &g(x)\leq C(1+e^{-cx}),\\
 &z\mapsto g(-\tau\log z)\quad\text{is convex on }
 [e^{-R_+/\tau},e^{R_-/\tau}]
 \quad\text{if }\tau\geq C\exp\{cR_-+L(R_+)\},\quad R_\pm\geq1.
 \end{split}
 \tag{BC4}
$$
This contains both classes and their finite sums. For instance $e^{-x}+(-x)_+^\nu$, $\nu>1$, works, as does $g(x)=\log(1+e^{-x})$ since $g''/|g'|=(1+e^{-x})^{-1}$. The last example gives the continuous theorem and regular cones only, since it fails (BC1). The distinction between the two sides of (BC4) is useful. We can make the logarithmic bound on the negative part of a regular gap arbitrarily small in coefficient by choosing a far negative stationary slope.

**Construction, proved adaptation.** A's construction by ordered finite cutoffs applies with exponent $c$ in the upper comparison. The product equilibrium and scalar Brownian reversal proof are unchanged. In the finite inlet take
$$
 \pi_z(dx)\ \propto\ e^{-zx-V(x)}\,dx,\qquad
 V(x)=-\int_0^x g(y)\,dy,\qquad z>0.
$$
Here $V$ is at least quadratic at negative infinity by a strictly negative secant of $g$, and $o(|x|)$ at positive infinity. The bound $|g'(x)|\leq g(x-1)$ and the exponential growth bound justify A's removal of the inlet at every fixed $z$. For clarity on strict curvature, the derivative $b'(d)$ is the covariance of $\eta$ and $g(\eta)$ divided by $\operatorname{Var}\eta$ under $\pi_z$. By two independent copies it is a weighted average of secant slopes and lies strictly between the limiting slopes since $g$ is nonaffine and the density positive. Hence the convex residual used by A tends to positive infinity at both ends. Two sign changes suffice for the strict quadratic moment inequality.

**Logarithmic bounds, proved.** Fix a regular raw input with gaps in $[a,b]$, a time horizon $N\geq1$, an origin $i_0$, $K\geq1$, $\epsilon>0$ and $k>0$. Put
$$
 r_i=K+2+N^3+|i-i_0|.
$$
Outside probability $C K^{-k}$ we have simultaneously in $i$ and $0\leq t\leq N$
$$
 -C-\epsilon\log r_i\leq\eta_i(t)\leq C\log r_i .
 \tag{BC5}
$$
Here $C$ may depend on $k,\epsilon$ and the fixed data, independently of $N,K,i_0$. For stationary trajectories with slopes in a prescribed compact the bound follows from the Gaussian lower tail and exponential upper tail of the stationary law, together with unit oscillations of the two Brownian heights. Sum over sites and unit intervals, using per-site probabilities $O(r_i^{-k-4})$.

For regular inputs let $A^-$ be stationary of mean slope below $a$, to be chosen, and $A^+$ of fixed mean slope above $b$. Use the coordinator's profiles
$$
 C_i^-=ai+\sup_{j\geq i}(A^-_j(0)-aj),\qquad
 C_i^+=bi+\sup_{j\leq i}(A^+_j(0)-bj).
$$
For the excess $C_i^--A_i^-(0)$ we can prescribe any exponential tail rate $\lambda$ by taking the parameter $z$ of the minus row large. Indeed if $Z$ denotes the normalizing integral then
$$
 \log\mathbb E_{\pi_z}\exp(\lambda(\eta-a))
 =-\lambda a+\log Z(z-\lambda)-\log Z(z)
 = \int_{z-\lambda}^z (q(u)-a)\,du\longrightarrow-\infty.
$$
Sum the resulting geometric bound over lengths in the supremum. For the plus excess a fixed exponential rate suffices by the same calculation in the opposite direction. Thus, with the same exception bound, both excesses are bounded respectively by
$$
 D_i^-=C_0+(\epsilon/4)\log r_i,\qquad D_i^+=C_0+C_1\log r_i.
$$
Choose $\lambda\epsilon/4>k+4$. The large $z$ is fixed before invoking the stationary gap bound, with $\epsilon/4$ in that bound.

By height order the evolved profiles lie above $A^\pm(t)$. They are bounded above by $A_i^\pm(t)+D_i^\pm+C_2N^{-2}t$. Indeed adjacent shifts differ by $O(r_i^{-1})$, and $|g'|$ on the shifted gaps is at most $C r_i^{c\epsilon/4}$ by the stationary lower bound. We may take $c\epsilon<1/4$, so the drift cost is $O(N^{-2})$. Compare first on finite cutoffs with zero drift at the left end. It follows that the evolved minus profile has gaps bounded below by
$$
 -C-(\epsilon/4)\log r_i-D^-_{i-1}-C_2N^{-1},
$$
and the plus profile has gaps at most $C\log r_i$. Initially the minus profile has gaps at most $a$ and the plus profile gaps at least $b$. Gradient order on common cutoffs follows by the cooperative equations and persists in the limit. This proves (BC5) for all the regular trajectories under consideration.

**The maximum bound, proved.** For $0<\delta<1/6$ choose $c\epsilon<\delta/4$. In the spatially varying temperature argument take $\tau_i=C_3r_i^\delta$. By (BC4) and (BC5) this suffices for Jensen on all the incoming gaps. Indeed at $R_+=C\log r_i$ one has $L(R_+)\leq C'+(\delta/2)\log r_i$ for large $r_i$, and the finitely bounded range of $r_i$ can be handled using a larger fixed interval in (BC4). The gap in Jensen lies between the extreme incoming gaps. Changing to $\tau_{i-1}$ costs $C r_i^{\delta-1}$ in the gap and hence $C r_i^{\delta+c\epsilon-1}=O(N^{-2})$ in drift. The supersolution argument of the coordinator gives the maximum error at most $C(K+N^3)^\delta$ on the observation box except with probability $C K^{-k}$. For each desired moment take $k$ sufficiently large and use the first good dyadic $K$, whose tail is bounded by $C K^{-k}$. This verifies the ordinary theorem's test with arbitrarily small positive exponents, also for lists combining regular and stationary trajectories.

For the local estimate in Section 3 the stationary bounds of Step 3 give (BC5) with $r_i$ replaced by $n$ simultaneously for the source gaps in the cylinders. For the polynomial lists of stationary rows use the same estimate by increasing $k$, and use (BC5) at regular grid starts with a sufficiently small coefficient in the lower bound. Thus $\tau=C n^\delta$ with any fixed $\delta<1/24$ suffices. This proves the field assertion for all drifts in (BC4) satisfying (BC1).

## 5. Kernel checks and shorter deduction for white noise

**Proved reduction under [C's microscopic bounds](../c/white.md).** For each $\delta>0$, on every fixed scaled compact of starts the raw duration-one centered score, at displacement $z$ from the characteristic, satisfies
$$
 -C z^2-C n^{2\delta}
 \leq X(i,r+1)\leq -c z^2+C n^{2\delta}
$$
simultaneously over starts and all real $z$ with probability tending to one. Translate (SH4) to each raw unit box of starts. Its constant is at most $n^\delta$ simultaneously over these polynomially many boxes by moments of all orders. Use the Gaussian density and absorb $n^\delta(1+|z|)$ into the quadratic and the constant. For the lower bound at age $H_0$, concatenate $H_0$ unit kernels. For each target in the required interval restrict intermediate points to intervals of length one centered on the line joining the endpoints. The speed is bounded since $R(H_0)=o(H_0)$. Enlarge the initial compact once to include these intermediate boxes. The total loss is at most $C H_0 n^{2\delta}=o(S_n)$ for $\delta<1/12$.

The local comparison of Section 2 holds at positive temperature with error $\tau\log3$. Use the logarithm of the sum of the unlogged upper solutions. This is a genuine solution. At the bottom face the sum has a linearly bounded logarithm by the presence of a regular auxiliary trajectory and the Gaussian upper bound on the point kernel. Thus C's local comparison for regular admissible data applies even though the point kernel by itself has a superlinear negative tail. This gives the ordinary four-variable field theorem directly. For log-mass data the tail comparison (FS12) also follows. Indeed at each scaled starting location $x$, in the translated unit-box estimate use threshold $n^\delta(1+|x|)^{1/4}$. Sum the probabilities over all scaled unit intervals, each containing only polynomially many raw boxes. This gives the all-start duration-one upper bound $C n^{2\delta}(1+|x|)^{1/2}-c z^2$. Divide its first term by $S_n$ and apply the last argument for (FS12) in [Section 4](proposal.md#4-initial-data). For the stronger weighted norm and the sharp tails, C's two-sided ordered-minor argument is useful separately.

**Checks of C's estimates.** The derivative of the Gaussian translation of the initial Brownian path is $\mathbf1_{y>x}-\mathbf1_{x<0}$. In the calculation of (SH9), the moved integral from $x$ to infinity has derivative $\mathbf1_{x>0}T_j-g_j(x)U(x)$. The extra terms at negative $x$ cancel by the two Euler identities in C's text, so there is no extra local term at zero. In the final symmetric integration the three coefficients are $1/4,-1,2/3$, giving $-1/24$ after multiplying by $1/2$. Conditional differentiation with the independent future kernel is justified by the stated positive and negative mass moments. In the stopped-path comparison the boundary weight is independent of both earlier solutions only conditional on the independently sampled stopped path. C uses that order, and extends almost sure identities by a countable dense family before using random boundary values.

In [the integral proof](../c/positive.md) the direction of (PK5) is correct. For $x'\geq x$, $y'>y$ the ratio $Q(x',y')/Q(x',y)$ bounds $Q(x,y')/Q(x,y)$ from above. The half-mass estimate is needed at $y$ for this upper comparison and at $y'$ for the lower one. The volume in the bound from (PK2) must be $W_0|I|$, as used there. In (PK6) the tilt at the far positive terminal is negative, so integration really gives the required negative slope. The time argument compares the exterior integral to a lower bound on the interior integral via its probability, avoiding an invalid lower bound by a point value.

In [the sharper tail proof](../c/tails.md), the conditional halving estimate extends to stopping times by decreasing finite-valued stopping times and conditional testing against events in the stopped sigma field. The factor $\sqrt{k-1}$ in the martingale norm comes from differentiating the $2/k$ power of the $k$th absolute moment and applying Hölder. In (ST5) integrating the three tails after $r=z/k^{1/3}$ gives respectively $O((C k^{2/3})^k)$, $O((C(M_k+k^{2/3})/A)^k)$ and $O((C k^{2/3}/\sqrt A)^k)$. These powers permit the absorption. For transposed stationary solutions in the general statement, assume the kernel identities and ordered minors on a common full event for all real cuts, not merely a separate event for each fixed cut. C states that assumption and proves the version for white noise by continuity.

## 6. Other interactions

**Proved checks and scope.** A's forcing argument uses independent coins only after choosing the subgradient path probabilities. The exponential estimate for the conditional mean number of rewards hit follows by Jensen over that frozen path and then independence of the coins at its different times. The path need not stay in the cylinder, because the supporting inequality is applied only to the sites where the rule is modified, with the full comparison on the collars. In the finite curvature argument, the expectation that vanishes after a spatial split is a product involving one centered independent factor in each summand. This uses the independent retained noises in addition to the two row couplings. The order $\rho>1$ immediately above one in (QR4) is sufficient by Hölder since the two other factors have all fixed moments. I did not obtain the same summability from the qualitative predictor in the rows manuscript alone.

For the combined paper I would prove the spatial estimates once, give the first-moment row criterion with the middle dividing line above, then the continuous theorem and the interval enlargement. Use the local test for continuous equations, and the comparison at the original starting face for the particle models. The exponential drift family, the polynomial drifts with (BC1), and the heat equation then use the same interval enlargement without any hypotheses on ordered minors. For the heat equation the separate weighted estimates remain stronger than the common conclusion.


## 7. One proof for all the named examples

**Proved refinement.** Use the local test of Section 2 with the stationary slants exactly as there. In the last comparison also replace $F$ by a single stationary trajectory of slope $d$ started before the window and lowered by $3J/2$ in scaled units. Uniformly in the time window its absolute centered deviation before shifting is at most $J/8+|y|/4$ except with probability tending to zero as $J\to\infty$, by the stationary envelope. This trajectory dominates the base floor everywhere, dominates the lower tent's output on the far lateral collars by the parabolic bound of Section 2, and loses throughout the terminal compact. All the auxiliary upper trajectories are now stationary. Thus for Brownian growth Section 3 needs only the stationary gap bounds at the two slants, at the two fixed comparison slopes and at this last row. The regular-input argument in Section 4 is needed to verify the continuous theorem.

For particles take the bottom face at age zero on the first interval enlargement, using the initial lower bound. Use the same first face for regular cones. If $X$ and the auxiliary trajectories are all defined from the raw start $r$, their maximum is bounded above everywhere and at all later times by the evolution from their maximum at $r$. Thus the local test follows by comparison on the cylinder and an estimate for this last maximum at the terminal. At each sampled start the list at $r$, including the shifts used here, is independent of the subsequent attempts. It may be dependent between rows. This causes no problem for exclusion, including variable symmetric rates. In zero range replace the dominating row in [Section 3, Step 1](proposal.md#3-particle-sources) by the sum $G$ of the at most three nonnegative occupation rows at $r$. Each has independent entries of uniformly bounded exponential moments or bounded deterministic entries. No independence between the rows is needed. To see this take a new independent equilibrium comparison row of mean greater than the sum of the suprema of the three means by one. For each interval of length $l$, the exponential moment of the centered sum of occupations in $G$ is at most $\exp(C\lambda^2 l)$ for all small $|\lambda|$, by Hölder between rows and independence within each. Thus the interval estimate against the comparison row is unchanged. This is the only use of the independent-entry assumption in that proof. In particular a common-past dependence between the two slants is allowed. The conclusion also applies to the product half-row $B$ of that section. The infinite pile then follows by its separate discrepancy comparison. All these tests use a polynomial list of starts and an unconditional polynomial union bound for the maximum error. The stationary estimates for the slants themselves cost only one event per cell.

For a sampled small regular cone under the general theorem, the stationary pair at $r$ need not be independent. In this case use the two deterministic profiles at $r$ and their stationary upper and lower bounds from [Section 2, Step 2](proposal.md#2-proof-of-field-convergence). They work in the same cylinders. The lower margin on the sides is retained because the corresponding stationary lower bounds lose just $2\kappa+\kappa(1+|x|)/2$ there, with $\kappa=e/10000$. The final single stationary auxiliary at $r$ is allowed by (1.6) after pinning at a specified site and discretizing its random shift on a polynomial grid. More precisely, on the envelope event its value at the nearest site to scaled zero has absolute centered value at most $2J$, in scaled units. Round this raw shift up to the nearest integer and use commutation with constants, increasing the error by at most one. Thus even in the original generality one can keep the same final comparison. If only the prescribed delayed maximum tests with deterministic auxiliaries are known, use the original $F$ instead as in the proposal.

This is one way to present a common proof including the continuous heat kernel and all the indicated particle and diffusion examples. It avoids any comparison of a singular point source at large negative heights with an equilibrium gap on its entire domain.

