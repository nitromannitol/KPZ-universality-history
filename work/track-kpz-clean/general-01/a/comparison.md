# Comparison of four routes to a common KPZ theorem

Let $P_t$ act on the space $E$ of continuous sublinear functions with norm $\sup_x |f(x)|/(1+|x|)$. Let $X_0=B$ be two-sided Brownian motion pinned at zero with variance rate two, let $X$ evolve by $P$, and put $D_t=X_t-B$. This note checks [the response argument](../coord/response.md), [the proposed scope](../../synthesis/scope.md), [the count](../b/proposal.md) and [the product comparison](../c/proposal.md). G denotes [growth.tex](../../manuscript/common/growth.tex). The checks are unrefereed.

**Recommendation, conditional.** Use the response theorem for the scalar limiting evolution. Its assumptions can omit the two-time test, the moment bounds on the stationary change and continuity of the mean. Keep finiteness of each mean, the order hypothesis and weak continuity in the input. Require measurability in time, or state the theorem on rational times. The proof of the quadratic response works under the one-time half-line test alone. I find no sign error in the comparison against a general terminal observable. Sections 1–4 give the details and necessary qualifications. Section 5 gives a shorter route from the positive-kernel estimates to this theorem, conditional on joint strip independence and the all-orders version of the stationary estimates. Section 6 compares the microscopic arguments. Section 7 reduces the separation hypothesis to a single power 39 at the KPZ scale and shows that the order-40 kernel estimates in C already suffice under joint strip independence.

## 1. A single separation assumption suffices

**Lemma 1, proved under the stationary Markov and equivariance assumptions.** Suppose $P$ commutes in law with shifts in space and height, the increments of $X_t$ have Brownian law, and the one-time separation test of [the response argument](../coord/response.md) holds. Write $\epsilon(t,r)$ for a uniform bound on total variation at duration $t$ and separation $r$, using the convention in which the maximum distance is one. The test must include the increments of the initial Brownian path right up to the cut on each side. Then the two-time test at times $0\leq s\leq t$ holds with bound
$$
 \min\{1,3\epsilon(s,r/2)+6\epsilon(t-s,r/2)\}\,.
 \tag{GAC1}
$$
Use zero error for zero duration and the trivial bound one for small radii. In particular every exponent of the original test survives.

**Proof.** Split at zero and let $\mu$ denote Brownian law modulo constants. Conditional on the preceding history through $s$, the changes $Y=X_t-X_s$ at $x\leq-r$ and $x\geq r$ have a kernel $K_b$ depending only on the increments $b$ of $X_s$. This uses the Markov property and height equivariance. The law of $b$ is exactly $\mu$. Write $K^-_a$ for the conditional law of the left change given the increments of $b$ to the left of $a$, and $K^+_a$ for the right analogue. These are kernels evaluated on the corresponding restrictions of $b$.

At the cut $-r/2$, the increments on either side are independent. The total variation between two laws with the same first marginal is the integral of the conditional distances over that marginal. Hence
$$
 \int\|K_b-K^-_{-r/2}\otimes K^+_{-r/2}\|_{\rm TV}\,\mu(db)
 \leq \epsilon(t-s,r/2)\,.
$$
This identity follows by taking a countable generating algebra on the output space, taking pointwise suprema and choosing the first test within a given positive error. At the cut $r/2$ keep only the right change and the increments of $b$ on $[-r/2,\infty)$. The same calculation gives
$$
 \int\|K^+_{-r/2}-K^+_{r/2}\|_{\rm TV}\,\mu(db)
 \leq \epsilon(t-s,r/2)\,.
$$
Thus one can replace the conditional kernel given the entire past by the product with indices $-r/2,r/2$ at integrated cost $2\epsilon(t-s,r/2)$. The arguments of these kernels are known from the respective first-step lists at clearance $r/2$ since $X_s=B+D_s$. Replace those lists by independent ones at cost $\epsilon(s,r/2)$ and add the changes on each side. The resulting law is a product. Each true marginal differs from the corresponding replacement marginal by at most the total cost, proving (GAC1). Conditioning the second step only on a *truncated* first row without this disintegration would need justification.

**Lemma 2, proved under the same assumptions.** If $\epsilon(t,r)\leq C_{T,k}(t^\gamma/r)^k$ for every $k$, $0<t\leq T$, then
$$
 \|D_t(0)-\mathbb E D_t(0)\|_p\leq C_{T,p} t^{\gamma/2}\qquad(1\leq p<\infty)\,.
 \tag{GAC2}
$$
The mean exists. Its value $m(t)$ is additive and equals $ct$ for a measurable semigroup or for rational times.

**Proof.** By equivariance $D_t$ is stationary in space. Put $r=t^\gamma z$ for $z\geq1$ and use a cut halfway between $0$ and $2r$. If $a_t$ is a median, then
$$
 \tfrac12 P\{D_t(0)>a_t+t^{\gamma/2}z\}
 \leq C_{T,k} z^{-k}+P\{D_t(0)-D_t(2r)>t^{\gamma/2}z\}
 \leq C_{T,k}z^{-k}+C e^{-cz}.
$$
The last difference is a difference of two Brownian increments, so the union bound suffices. Reverse the inequality for the lower tail. Integration and the triangle inequality prove (GAC2). Stationarity after repinning, height equivariance and the Markov property give additivity.

**Time caveat, proved.** If only continuity in the input is required and the old bounded-moments assumption is removed, a discontinuous additive function $a$ gives a counterexample $P_t f=f+a(t)$. For example extend the rationally independent numbers $1,\sqrt2$ to a rational basis and take the coefficient of $\sqrt2$. All separation errors and centered fluctuations vanish. The mean at each fixed time is continuous and submodular, but there is no linear height centering. This example is excluded by temporal measurability, which is already part of some definitions of a Markov semigroup. A bound on the means over one time interval suffices as well.


## 2. The response is quadratic

**Lemma 3, proved under Lemmas 1–2 and temporal measurability.** For $u<v$ write
$$
 W_{u,v}(z)=\exp\{z(B(v)-B(u))-(v-u)z^2\}.
$$
Treat $z$ as formal. For each $j\geq0$ the coefficient of $z^j$ in $\mathbb E D_t(0) W_{-R,R}(z)$ tends to $a_j(t)$ as $R\to\infty$. These functions are additive. For every $j\geq1$,
$$
 |a_j(t)|\leq C_{j,T}t^{(j+1)\gamma/2},\quad 0<t\leq T\,.
 \tag{GAC3}
$$
Consequently if $\gamma>1/2$ the response is $A_t(z)=t(c+dz+e z^2)$. For $\gamma>2/3$ one has $e=0$.

**Existence and bound.** The coefficient of degree $j$ of $W_{u,v}$ has every fixed finite norm bounded by $C_{j,p}(v-u)^{j/2}$ by Gaussian scaling. Compare two intervals with ends between distances $R$ and $2R$ on either side of zero, first treating nested intervals and then their union. For the nested comparison split at the two inner ends. Each extra Brownian factor has mean one and the central factor uses only internal increments. For $j\geq1$ subtract $m(t)$ from $D_t(0)$. By two applications of one-time separation, Cauchy–Schwarz on a coupling and (GAC2), the coefficient difference is at most
$$
 C_{j,T,M}t^{\gamma/2} R^{j/2}(t^\gamma/R)^M,\qquad R\geq t^\gamma,
$$
for every $M$. Summing at radii $2^k t^\gamma$ proves existence and (GAC3). This estimate explicitly permits off-center intervals. It gives an error smaller than every power of $h$ when $t=h$ and $R=h^b$ with $b<\gamma$.

**Additivity.** For fixed $s,t>0$ put $Y=D_{s+t}(0)-D_s(0)$. Replace $B$ by $X_s$ in the cutoff exponential, keeping $Y$ as multiplier. Using the original Brownian path, write this new exponential as the product of the three factors
$$
 W_{-R,-R/2} e^{-zD_s(-R)},\qquad
 W_{-R/2,R/2},\qquad
 W_{R/2,R} e^{zD_s(R)}\,.
$$
Each coefficient of a fixed degree has polynomially bounded moments in $R$. By (GAC1) at $-R/2,R/2$, the expectations of their product factor up to $O_M(R^{-M})$ in each fixed coefficient, with $Y$ attached to the middle factor or omitted. With $Y$ omitted the product expectation equals one since $X_s$ has Brownian increments. The middle expectation is one as well. Thus the product of the two outer expectations is one to this accuracy. Keeping $Y$ shows that replacing the Brownian increments has no effect on the limit. With the new increments, the Markov property and repinning give the response of duration $t$. This proves $a_j(s+t)=a_j(s)+a_j(t)$ without any assertion of independence between $Y$ and $X_s$.

Each positive-degree coefficient is locally bounded by (GAC3), hence linear by additivity. A linear coefficient function bounded by $o(t)$ vanishes. This proves the degree claims. The argument does not assert convergence of the formal series on any complex neighborhood.

**Changing frames, proved.** For $k=-d/2$ set $\widetilde X_t(x)=X_t(x+kt)-ct$. The mean change term is removed. The response from $D_t(kt)$ is unchanged from that at zero by the off-center estimate. The extra Brownian increment $B(kt)-B(0)$ has covariance $2kt$ with $B(R)-B(-R)$ for $R>|kt|$, so contributes precisely $2kt z$, cancelling the linear response. Translation covariance gives the semigroup in this frame. The two-sided lists transform correctly as long as $r>2|k|t$. Each change uses an old change at clearance at least $r/2$ and an increment of $B$ on the same side. For full uniformity choose $1/2<\gamma'<\min(\gamma,2/3)$, use $r\geq C_Tt^{\gamma'}$ and increase constants below that threshold. Equivalently reapply Lemma 1 in the new frame. The original exponent need not survive a nonzero translation when $\gamma>1$.

**Mean continuity, proved.** Suppose the means are finite, the transition is stochastically ordered and it is weakly continuous from $E$ to local convergence. For $f_n\to f$ in $E$ the function $u=\sup_n|f_n|$ belongs to $E$. Indeed $u/(1+|x|)$ is the uniform limit of the finite maxima of $|f_n|/(1+|x|)$ together with $|f|/(1+|x|)$. The two integrable output values at $-u$ and $u$ bound, by stochastic order, the lower and upper tails of the output values at $f_n$. These values are therefore uniformly integrable, proving continuity of the mean.

**Sign, proved under the scalar mean hypotheses.** The finite-grid argument of the response draft gives convexity of $F(f)=\mathbb E(P_t f)(y)$. One correction is to avoid evaluating $F$ at $f\pm\delta(1+|x|)$, which need not belong to $E$. If $g_n$ are step samples with constant tails and weighted errors tending to zero, dominate $|f-g_n|$ by continuous sublinear $u_n$ by interpolating at each integer the larger of the suprema on the two adjacent unit intervals. The weighted norms of $u_n$ tend to zero. For the extension $F_*(g)=\inf_{v\in E,\ v\geq g} F(v)$ this yields $F(f-u_n)\leq F_*(g_n)\leq F(f+u_n)$. Every finite vector of step values has a finite, sup-norm Lipschitz extension by order and constant shifts. Maxima and minima of majorants prove submodularity. Convolution gives a smooth Hessian with nonpositive off-diagonal entries and zero row sums, hence a positive semidefinite matrix. Passing to limits proves convexity.

For the sign use the finite tilt $W_{-R,R}$, which adds $2z\max(-R,\min(x,R))$ to the pinned Brownian path. The tilted mean is convex in real $z$. The expectation is finite by the constant-shift bound and (GAC2), and differentiation at zero is justified by the Gaussian moments and Hölder. The coefficient of degree two is nonnegative for every $R$, hence $e\geq0$. This only tilts by a bounded function at each fixed $R$.

## 3. The record and the terminal observable

**Boundary comparison, conditional on the KPZ reference.** Use G §9.1 with the spatially and vertically centered $P$, and $Q_t$ the reference at duration $et$. For $e=0$ use the identity. For a step $h$ take $1/2<a<b<\min(\gamma',2/3)$ and $g=h^a,l=h^b$. The $U_l,V_l$ of G have norms $O_p(\sqrt l)$ by (GAC2). In its equation labelled factor, all the factors to the left of $p-l$ and right of $q+l$ are separated from the triple, since each change in the triple lies between $p$ and $q$ and the two extra changes are at $p-2l,q+2l$. The internal increments of $B$ reach the cuts. At $p=q$ the derivative of the normalized generating function is exactly the cutoff response, with cancellation of the derivative of the Gaussian normalizer. Thus the series $L,N$ of G satisfy
$$
 L(z)\simeq N(-z)\simeq \exp(e h z^3/3)
$$
where $\simeq$ means agreement to arbitrary powers of $h$ at each fixed coefficient. This matches both reference orientations. The Gaussian convolution and Taylor argument of G now gives total variation errors smaller than every power, uniformly in the length of the run. The ratio of scales for the Taylor remainder is $l/g=h^{b-a}$. No reverse kernel of $P$ is needed.

At a switch from $Y$ to $X$, the two simulated jumps are a normal of variance $2g$ plus $V_g^P$ and a normal of variance $2g$ plus $-U_g^{Q^\top}$ respectively. From $X$ to $Y$ they use $U_g^P$ and $-V_g^{Q^\top}$. These signs follow by writing the second pair as $(-Q_h^\top(-B),B)$. At the start $p$ of an adaptive run the old record and its last outgoing increment use changes through $p-2g$ and input increments through $p-g$. Its proposed incoming increment uses the opposite side at the same cut. Thus replacing candidate runs in decreasing order of possible starts as in G is also valid starting with $Y$. For unbounded outer observations, first append arbitrary finite runs of $Y$ on each side and forbid switches there. The number of possible starts and ends stays polynomial in $1/h$ independent of the two run lengths. Rebase the record at the observed point $-M$, and exhaust the two half-lines. The sigma field is countably generated and total variation follows by approximation of events. Compact exhaustion alone would not suffice without the uniformity in the length of the two fixed runs.

**Testing shifts, conditional on the stated barrier estimates of G §9.2.** In the coordinator's formula put $z=Y(-M)+c$ with $M\asymp h^{-1}$. For each fixed $z$ condition on the independent obstacle $A$. The decisions and the argument of the terminal kernel can use only observed heights relative to $Y(-M)$ with $z$ added. There is no independence assertion conditional on $Y(-M)$ itself. The change of variables precedes expectation. If the support of the terminal test has length $C$ in its first coordinate, the integral of its absolute value is bounded by $C\|\chi\|_\infty$ pathwise for one draw of the continuation using height equivariance. Outside the proposed truncation in $z$ a nonzero contribution requires the terminal value at that site minus $Y(-M)$ to exceed $M/4-O(1)$ in modulus. This difference is a stationary change plus a Brownian increment of norm $O_p(\sqrt M)$, so its tail is $O(h^\infty)$. The same pathwise integral bound handles exceptional inputs before reconstruction. Afterwards the $z$ interval is bounded and $M O(h^\infty)=O(h^\infty)$.

The switch margins in the response draft work if tests are made on the *whole* observed $X$ cells. On a $Y$ run the lower margin at a switching endpoint lies between $8\eta$ and $10\eta$ because the prior endpoint exceeded $10\eta$ and the oscillation costs at most $2\eta$. Switching back from $X$, the margin lies between $16\eta$ and $18\eta$. A skipped cell costs $2\eta$ and changing profiles costs another $\eta$. Hence an omitted constraint stays positive and the next run begins on the correct side of its continuation threshold. On an observed $X$ cell the corresponding $Y$ margin stays below $19\eta$. On skipped cells and one-cell tapers a bound $26\eta$ suffices. Linear interpolation between the lowered endpoints is below $Y$ and costs at most $7\eta$, by the oscillation and $|X-Y|$ bounds. Thus on passing, $Y+c-A\geq-\eta$ everywhere. If a switch occurs, somewhere it is at most $10\eta$. The possible values of $c$ when the input was changed lie in
$$
 [\sup(A-Y)-\eta,\ \sup(A-Y)+10\eta]\,.
$$
All changes are confined to the near-maximum set with tolerance $40\eta$ in the response draft. Starting and ending in $Y$ is guaranteed by the external obstacle bound at this truncation. Compute estimates on the original samples off the rapid exceptions. Never condition the record laws on these good events.

**Signed comparison, proved under scalar submodularity and order.** For $f\geq g$, the two functions of the terminal vector $v$ given by $C\sum_j v_j\pm\chi(v)$ are increasing for $C\geq\max_j\|\partial_j\chi\|_\infty$. Truncate them monotonically in value and use integrability. Stochastic order gives
$$
 |\mathbb E\chi(P_s f)-\mathbb E\chi(P_s g)|\leq
 C\sum_j(F_j(f)-F_j(g)).
$$
This avoids a measurable choice of monotone couplings for random pairs. In particular a random common additive constant cancels in the mean difference. With the smoothed grid functional above, convexity bounds that difference by the gradient evaluated at the *higher* profile applied to the nonnegative losses of the grid samples. Use the endpoints as the constant-tail coordinates as well. A single weight $w_i(Y)$ is invariant under common shifts and decreases when other coordinates rise. The event that $A-Y$ at $x_i$ is within $40\eta$ of its local maximum is increasing in all increments of $Y$ directed outward from $x_i$. To apply the product inequality first include finitely many dense test points in the grid of independent increments, then increase those finite sets. The pinned differences of $Y$ are Brownian and independent of $A$, even if its absolute height is dependent. Averaging the inequality conditional on $A$ gives
$$
 \mathbb E[w_i(Y)\mathbf1_{\{x_i\in E_\eta\}}]
 \leq \mathbb E w_i(Y)\,C_\delta\eta^{2-\delta}.
$$
Here G §9.2, localbrownian, is used with Hölder exponent as close to one as needed, followed by Brownian reflection on each side. Its density constant raised to any fixed power is $h^{-o(1)}$ and is absorbed by decreasing the exponent slightly. Sum using $\sum_i w_i=1$, first for each finite grid. Integrating over $c$ costs $11\eta$ and the loss per component costs $10\eta$. Pass from smoothing and grids by Fatou on the nonnegative mean differences with the pass indicator. The bound is $O_\delta(\eta^{4-\delta})=o(h)$ for $\delta$ small enough that $a(4-\delta)>2$. A union bound over switching points inside this last estimate would destroy the gain.


## 4. Joint identification and initial profiles

**One-input recovery, conditional on G's reference estimates and the preceding comparison.** For each of $S=P,Q$ the difference $J_S(s+h)-J_S(s)$ compares $(B,S_h B)$ with $(-Q_h^\top(-B),B)$ in the proposed integral. This follows from Markov composition in the tested factor and max duality for the reference factor alone. The proof in §3 gives $o(h)$ uniformly in $s$ and either $S$. Telescoping gives equality at $T$. The negative right derivative in the peak height $a$ after passing to deterministic finite peaks is
$$
 \mathbb E\!\left[\mathbf1_{\{B(x_i)\geq l_i-a\ {\rm for\ all}\ i\}}
                 \chi(S_T B+a)\right].
$$
The derivative acts on the lower endpoint of the integration interval. The integrand is continuous in the shift by height equivariance, with bounded difference quotients for the integral. Passage to peaks by shrinking weighted balls uses the support and confinement from G §9.2 and the uniform integrated bound on $\chi$. At $a=0$ these tests determine the joint law. Weak continuity in the starting profile and support on the pinned space determine the transition on $E$ after adding constants.

**Narrow wedges, conditional on independent random maps and DZ.** I would make the extension explicit. Use a common measurable family of ordered maps on $E$, with independent disjoint time intervals, height equivariance and composition. For a rational finite wedge list $f$ use the decreasing continuous approximants
$$
 f_n(x)=\max\big\{-n,\ \max_{x_i:\,f(x_i)>-\infty}(f(x_i)-n|x-x_i|)\big\}.
$$
For rational times $u<v$, the images $A_{u,v}f_n$ decrease and converge locally uniformly almost surely to a continuous image $A_{u,v}f$. Indeed their individual laws converge in local uniform topology by the reference parabolic bound. At rational positions the values decrease to finite limits almost surely. On a compact interval, tightness of the individual moduli and a fixed finite grid show the sequence is Cauchy in probability for the uniform norm. A subsequence converges almost surely on all compacts. Monotonicity squeezes the whole sequence. Pointwise monotone convergence on dense sets alone would leave open the possibility of upward spikes elsewhere.

For $u<r<v$ and two lists $f,g$, fix $m$ and put $H=A_{u,r}f_m$. On $\{g\leq H\}$ compare $g_n$ with $\min(H,g_n)$, both in $E$. Conditional on $H$ their two images under $A_{r,v}$ have the same limiting *individual* law at each terminal point as the image of $g$ under the reference. Indeed $\min(H,g_n)$ retains the wedge values at the listed sites for all large $n$ and lies below $g_n$. Here the future is independent. For a bounded strictly increasing continuous $\psi$, order and composition give, at each rational output point,
$$
 [\psi(A_{r,v}g_n)-\psi(A_{u,v}f_m)]_+
 \leq \psi(A_{r,v}g_n)-\psi(A_{r,v}\min(H,g_n)).
$$
The right conditional expectation tends to zero on $\{g\leq H\}$. Send $n$ and then $m$ to infinity. This proves the required order on $\{g\leq A_{u,r}f\}$ simultaneously on the countable lists and times. No uniform integrability of the images of the wedge approximants is needed. The same argument with deterministic $H$ gives the initial-time case. Height shifts of lists with rational constants commute in the limit, either by comparing floors shifted by bounded amounts via monotonicity or by the same ordered marginal argument. Independence of disjoint intervals passes to the countable limits. The operator input used in [the identification synthesis, Step 11](../../synthesis/01-identification.md) is then available after time change when $e>0$, conditional on the indicated DZ theorem. At $e=0$ the ordered evolution on any countable deterministic set of profiles is the identity in the moving frame.

For each deterministic $H\in E$, take the supremum over countably many rational lower wedges. By order the image dominates the corresponding landscape action. The latter has the same law as the former, proving equality at each fixed input, jointly over countable deterministic families. This does not require pathwise continuity in the input. A pathwise assertion for all inputs or all real time intervals requires a specified regular version.

**Random profiles in a given coupling, proved with pathwise order.** Assume the order holds simultaneously on $E$ for the maps being compared. Fix an $E$-valued random profile $H$ in the coupling, with arbitrary dependence. Take deterministic compact subsets $K_j\subset E$ whose union carries its law. For each $j$ cover $K_j$ by finitely many compact sets of diameter at most $1/n$ and form the pointwise suprema and infima on every such set. These deterministic envelopes belong to $E$ by total boundedness and uniform weighted approximation using finite nets. Their images agree with the reference simultaneously since there are only countably many. On $H\in K_j$, squeeze between the two envelopes of a set containing $H$ and pass to the limit in the continuous reference action. This gives equality almost surely for that random profile. The law of the input with the reference environment still matters. Without simultaneous order, a statement valid at deterministic inputs need not apply at a random input.

**Deterministic real times, conditional on the reference bounds.** To pass from rational to real time indices for finite-dimensional laws, fix $s<t$ and $f\in E$. Take rational $s_n\downarrow s$, $t_n\uparrow t$. The output $f_n=A_{s,s_n}f$ converges to $f$ in probability in $E$ by its reference marginal at short time. For detail, the reference rectangle bound in G §8 summed over normalized unit intervals with logarithmic thresholds gives, for each fixed $0<\delta<1$, outside probability $C e^{-cL}$,
$$
 |K_\delta(x,y)+(x-y)^2/\delta|
 \le C\delta^{1/3}\{L+|\log\delta|+\log(2+|x|+|y|)\}
$$
simultaneously in $x,y$. This gives local convergence of the action on $f$ by its uniform continuity on compacts and the quadratic penalty. The bound $|f(x)|\le C_\epsilon+\epsilon|x|$, the diagonal trial and that penalty control the weighted tails uniformly as $\delta\downarrow0$. The same proof works after a fixed time rescaling and linear shifts.

For the central interval sandwich both inputs between $f_n\wedge f$ and $f_n\vee f$. Conditional on $f_n$, the two individual output laws are the reference ones. Under the reference, the expectations of a bounded strictly increasing continuous test at a fixed site differ by $o(1)$ in probability, by continuity on compact positive-duration intervals with high-probability confinement. Integrating and using tightness gives convergence to zero in probability of the difference of the two actual outputs at that site. For the final short interval the pair of heights from $s$ at $t_n,t$ has the two-time reference law by the Markov property and the one-input identification. Its difference tends to zero in probability by reference continuity at positive times. Thus $A_{s_n,t_n}f$ approaches $A_{s,t}f$ at each fixed site. Apply this simultaneously to a finite list and use the common rational-time representation. Joint process convergence in a space of continuous functions still requires tightness or choice of a continuous version.

**Initial-data qualification, proved.** Hypograph convergence with a common linear upper bound as in [scope.md](../../synthesis/scope.md) suffices for a maximum with localized kernels. It does not suffice for a log-integral approximation acting on the *prelimit* profiles. At temperature $\epsilon_n\downarrow0$ take a continuous triangular spike of height zero and width $2e^{-1/\epsilon_n^2}$ at zero, with floor $-n$ elsewhere. Its hypographs converge to the single narrow wedge of height zero, and the profiles are bounded above by zero. Yet under the deterministic continuous kernel $-x^2$ at terminal zero the integral is at most $2e^{-1/\epsilon_n^2}+e^{-n/\epsilon_n}\sqrt{\pi\epsilon_n}$. Multiplying its logarithm by $\epsilon_n$ tends to $-\infty$. A suitable replacement is a local Laplace lower bound. For each limiting finite value $f(x)$ and every open neighborhood $I$ of $x$ require
$$
 \liminf_n \epsilon_n\log\int_I e^{f_n(z)/\epsilon_n}\,\mu_n(dz)\geq f(x).
$$
Together with a hypograph upper bound, subexponential compact volumes and a uniform integrable tail after addition of the kernel, it gives the desired limit. For the lower bound restrict to a small neighborhood of a nearly maximizing point and use local kernel continuity. For the upper bound remove the tails and bound the integral by compact volume times the maximum exponential. A point mass is a legitimate narrow wedge under this measure formulation. This obstruction concerns the passage from the microscopic input to the limiting action, not the uniqueness argument on $E$.


## 5. A shorter bridge from positive kernels

**Proposition, conditional on C's kernel estimates and the response theorem.** Use [C's kernel criterion](../c/kernels.md) with all finite orders available in assumptions 1 and 2. Strengthen its strip independence to independence of the two sigma fields generated by the restrictions in two families of strips when the doubled strips from opposite families are disjoint. The strips within one family may overlap. Take jointly all required terminals and a countable dense set of initial slopes near $d$. Under the compactness and calibration conclusions in C, one can use the response theorem without reversal symmetry of the unknown kernel, a Brownian row at every slope, or the stretched exponential rectangle estimates of G §8. A calibrated limiting height at each fixed rational relative slope, with the indicated moment bounds, suffices for the final normalization.

**Increasing the order in (KC4), conditional on C's time argument.** For fixed $p\geq6$ run (KC4) with norm $p$ and take order $10p$ in the row and large-deviation estimates. The geometric factor in the grid sum is $2^{5/p-1}<1$. The hit bound at radius $r$ in the first regime becomes
$$
 C_p M_p^p r^{-3p/2}\sum_{j\geq0}2^{-jp/2}.
$$
At $r=u^{3/4}R_q$ this is at most $C_p M_p^p u^{-9p/8}$. In the second regime the per-time spatial oscillation estimate costs $O(l^{-5p})$ and the union over times and unit boxes costs at most $C_p T^{1-5p}$ after summing over the spatial shells beginning beyond $C_1T$. In that use $u\leq C T^{2/3}$, so the latter is $O_p(u^{-3p})$. Beyond this range apply (KC2) directly. Comparing the restricted plane values with the random initial heights costs $O_p(u^{-10p(1-3/8)})$. Integration against $p u^{p-1}$ over $u>U$ leaves $C'_p U^{-p/8}M_p^p$ to absorb. The constants may depend arbitrarily on $p$ here. Thus (KC4) is available at every fixed $p$. This argument for all orders uses stronger inputs than order 40. Section 7 gives a finite-order replacement.

**One-time separation, conditional on these estimates.** Fix a limiting duration $t>0$ and use the spatial units of $(Nt)^{2/3}$ with the fixed multiplicative constant of C. Put the split at zero. For terminals in each unit interval at distance $j$ from the split, $j$ larger than a fixed constant, restrict positions to the strip of radius $j/4$ around the characteristic line through that interval's midpoint. In (KC3) use slope changes of both signs of size $c j/(Nt)^{1/3}$. At the first hit at distance comparable with $2^k j$, the deterministic gain is at least $c'2^k j^2(Nt)^{1/3}$. The same annulus estimate just proved bounds the probability of failure, uniformly over the terminal interval, by $C_p j^{-3p/2}$. The retained mass is at least one half on every grid and hence in the decreasing limit. In scaled log units the cost is at most $O((Nt)^{-1/3})$. This argument first takes fixed $t,j$ through the limit $N\to\infty$. The constants of the resulting estimate are independent of $t,j$ by using $Nt$ as the duration in (KC4). For the signs in this argument use the minus calibrated row and a fixed terminal.

The sigma field for each such strip gives its restricted measure on starting positions for each prescribed terminal. Indeed the strip has compact initial section and its plane integrals give the Laplace transform of that finite measure on an open interval. The decreasing restrictions converge as measures, by domination by the unrestricted kernel on this compact section. Knowledge on a countable dense set suffices by continuity, and derivatives at an interior slope give all moments of an exponentially weighted version. Polynomial approximation yields integration against every continuous function. This also proves measurability. Independence of one scalar integral per strip would be insufficient in this step.

For any finite list of terminals use a coupling of the scaled centered initial row at $d$ with a limiting Brownian input, converging uniformly in probability on each required compact, with the pair independent of the future. This is possible by the given weak convergence on a Polish space. Replace the initial row in all restricted log integrals by that Brownian input. The absolute change is at most the uniform error on each initial section, since the log action is one-Lipschitz there. In a height change one pays this error twice. If a restricted integral vanishes, define the corresponding change to be zero, an event included in the restriction failure. The two restricted lists with Brownian input are now independent. Each uses only increments within its own half, by equivariance. No independence of the prelimit initial halves was used.

For a finite list, weak convergence to the desired limiting observations and agreement in probability up to error $\sum_{j\geq r-2}C_p j^{-3p/2}$ imply a total variation estimate against the product. To see this without a tightness assumption on the failed restrictions, test against a bounded Lipschitz function on the paired lists, then against independent copies for the product of marginals. Pass to the limit for each fixed test, with a cost at most six times this sum times its supremum norm. Bounded Lipschitz functions approximate bounded Borel tests in first norm for the two limiting finite measures by regularity. Pass to dense terminal lists and Brownian increments by countable generation. This gives the required one-time test with $\gamma=2/3$ and arbitrary powers. No identification of any other slope's row distribution is involved.

**Continuity and moments, conditional on C's calibration and spatial estimates.** For the limit kernel write $K_t f(y)=\sup_x(f(x)+K_t(x,y))$. Upper semicontinuity and locality of the supremum under a common linear envelope follow from (KC7). For spatially compact output windows the upper tails of $\sup_x(K_t(x,y)+A|x|)$ for each fixed $A$ follow from the two upper bounds by calibrated height differences at slopes $\pm L$ with $L>A+1$. On a shell of radius $R$ the centered oscillation has norm $O_{p,L,t}(\sqrt{R+1})$. Summing dyadic shells against the linear penalty gives moments of every fixed order by taking $p$ larger. For the lower tail use the diagonal trial and (KC5), taking the relative tilts $\pm L$ for fixed $L$ before passing to the limit. At duration $t$ the failure at threshold $C_t L^2$ has limiting upper probability $O_{p,t}(L^{-3p/2})$ by the same oscillation bound. This gives moments of the lower diagonal bound uniformly on unit spatial intervals by translation. These bounds imply continuity of the finite mean on $E$ by dominated convergence. The output is in $E$ almost surely. Indeed use $|f(x)|\leq C_\delta+\delta|y|+\delta|x-y|$ for the upper bound, the diagonal trial for the lower bound, then sum the unit-interval tail estimates and let rational $\delta\downarrow0$. The maximum action is ordered and its mean submodular by the direct test in scope.md. Composition and independence give the Markov property. The normalization at slope zero gives $c=0$.

**Determining the remaining two constants, conditional.** By narrow wedge approximation, the response conclusion on $E$ identifies the law of $K_t(0,y)$ and its action on each affine function. The latter follows by clipping both tails and using (KC7) on each fixed sample. The identity alternative $e=0$ is impossible for a finite kernel, since a narrow wedge has value $-\infty$ off the translated site under a pure translation, whereas the true wedge image is finite everywhere. Let $k=d_{\rm resp}/2$ be the spatial displacement per unit time in the original normalized frame. Here $d_{\rm resp}$ is the coefficient $d$ of Lemma 3, distinct from the microscopic slope. Then the law is that of $Q_{et}$ evaluated at terminal $y+kt$, where $Q$ now denotes the unit-rate reference.

For rational $\ell$, the calibrated minus row $H_\ell$ satisfies
$$
 H_\ell(0,t)-H_\ell(0,0)=K_t(H_\ell(\cdot,0)-H_\ell(0,0))(0).
$$
After division by $t$ its left side tends in probability to $\ell^2/4$ by the centered norm bound $C t^{1/3}\sqrt{1+|\ell|t^{1/3}}$ from (KC4). The initial profile is $\ell x+o(|x|)$ almost surely by the spatial moment bounds on shells. It lies below the maximum of the planes with slopes $\ell\pm\delta$ plus a finite random constant. Applied to a plane of slope $a$, the reference value at $kt$ and duration $et$ divided by $t$ tends in probability to $ka+ea^2/4$, by completing the square and the parabolic reference bound. For a lower bound test the deterministic start $x=t(k+e\ell/2)$, using the reference one-point law at that site. Let $\delta$ tend to zero. This gives
$$
 \ell^2/4=k\ell+e\ell^2/4.
$$
In fact $\ell=1,-1$ suffice, so $k=0,e=1$. The initial slopes need neither Brownian laws nor independence from the kernel for this last squeeze. The kernel marginals used at deterministic starts suffice.


## 6. Adversarial comparison and recommendation

**B, conditional assessment of [disjoint prefixes](../b/proposal.md).** The insertion argument at (DP4) deals with a difficulty that remains in the general displacement formula. The inserted reward total is an upper bound on the improvement available to *every* competitor. Losing more than half the inserted points thus rules a competitor out, regardless of where its old path was located. This answers the distant-station objection for this specialization. The multiplicity is measured in the changed sample. It uses both the last possible disjoint-prefix time and a canonical optimizer. Knowing that two witnesses meet would not suffice. The same principle is useful for the smaller-cylinder argument in [my proposal](proposal.md) §4.

The sign in (DP7) checks out. With $A=U_N(-x)$, differentiation in the positive variable $x$ gives minus the initial momentum in the zero tilt frame. The sum of the derivatives in inserted positions telescopes to this value. The determinant $A_u D_z-A_z D_u$ on common activation is the left incoming momentum minus the right, and the shared activation length is the *smaller* deletion drop. At a positive tilt the telescoping endpoint term is the terminal momentum $m$. The truncation is useful because it only asks for an absolute first moment of the gap at the preliminary width. The deletion test needs the count at a slack comparable to the maximum reward, leading to the stated factor $L^{C(1+B_N)}$. For genuinely exponential rewards any cutoff with $\nu([B_N,\infty))\leq N^{-100}$ has $B_N\geq c\log N$, and this factor is not subpolynomial. This only shows a limit of that bound.

In the undirected argument I would retain the norm-regularity hypothesis prominently. The descent in §2.3 uses Hölder continuity of the gradient at all intermediate chords and the two-tilt crossing uses it again at macroscopic chords. The count itself uses only inputs 1–2, so the count can be imported earlier than the width conclusion. In the translation proof the claim needed for the saving is that the translated red edges are fresh. For an edge whose two original endpoints are red, no blue settlement can have supplied its translated image. Nor can a red settlement supply the image at the same address when both translated endpoints are blue. The last edge into $p$ has different colors and must be omitted, as done there. The deterministic lower cost is used in reconstructing $p$ even after the change and in turning a near-minimizing cost into length control. I found no way here to replace it by a mere positive time constant. These are checks of the proposed estimates, not an independent acceptance of the entire manuscript.

**C, conditional assessment of [the product comparison](../c/proposal.md).** Use the two inequalities (DC2) in place of association and disjoint occurrence at the finite-displacement stage wherever the factorization is genuinely available. The simultaneous uniform assignment is essential for the intersection sign, since the two clipped offers are oppositely monotone conditionally. One issue when iterating is the law conditional on the common product. At each step the common matrix selected before the new uniform is drawn has the original product-row law independently of all earlier assignments. Consequently one can condition on all the assembled matrices and still propagate expected assigned masses linearly. The clipping estimate for the independent sum uses at most $nm$ terms, since the two entering supports are disjoint. In (DC4) the suffix determines the last row on which the path would lose the designated copy, after the assignments are fixed. Replacing the prefix therefore does not multiply the error by the number of layers.

The conflict with the geometric comparison is genuine. Masking a transition by a tube *depending on its original entrance* may eliminate the common intermediate rows. A possible repair for the displacement comparison is to leave the product unrestricted, couple it to the mask, and charge the integrated disagreement of the four scalar tests as in C's window argument. This requires a quantitative disagreement estimate at each exterior, or an integrated bound before taking the expectation of the error. It does not by itself justify using masked paths in the separate meeting estimates. Negative correlation within a row is therefore allowed at one step of the proof without yielding a general high-line operation for such rows. The normalized-pair and common-layer examples in B and C exclude an inference of nonzero Brownian variance from a comparison of signs.

**A, conditional assessment of [the box comparison](proposal.md).** Its useful part for a common theorem is the cancellation of the probability of the observed box in Lemma 2, and the scalar estimate of the lag at a finer observation. It is still conditional on a regular hierarchy of geometries. I would not make the existence of a particular pair of incoming high lines a hypothesis of the general response theorem. The two applications are distinct. A model with known Brownian equilibrium does not need this multiscale proof. For a model without it, the approach still needs quantitative margins at fresh intervals, including the redrawn options at *every* possible mark in the cell, and a separate lower bound for the coefficient. The first-moment variant in §4 must retain the local witness requirement there to control the changed parent maximum. A count in expectation with no stable witness need not control an adaptively selected bad scale.

**An obstruction to checking the mean test one update at a time, proved.** Coordinatewise averaging and maximum each commute with constants, are increasing and satisfy the lattice inequality. Their composition need not. On three sites put
$$
 F(x)=\max\{(x_1+x_2)/2,x_3\},\qquad
 f=(2,-2,0),\quad g=(-2,2,0).
$$
Then $F(f)=F(g)=F(f\wedge g)=0$ but $F(f\vee g)=2$. The obstruction is only to composing arbitrary locally submodular scalar updates. A full max kernel or a full positive log kernel still satisfies the inequality on the initial profile. This matters for exclusion and general nonlinear Hamilton–Jacobi evolutions, where a pointwise test on an individual local rule would be much easier to satisfy than the required terminal inequality.

**Recommended assembly, conditional.** State one theorem on limiting Markov height evolutions using one-time separation and the mean inequality, with the trivial translation alternative. State its joint conclusion for a specified common ordered independent-interval coupling. Then give two verification routes. For positive kernels use (KC3), (KC5), (KC6), the strip-family condition of §5 above and either the all-orders or the finite-order time estimate. For measured passage scores with no known equilibrium use a displacement comparison to derive the Brownian input on free profiles. C's sign lemma and B's count enter in appropriate models, with A's coupling criterion only at the conditional comparison step. Neither microscopic route currently proves a scalar Markov limit for every system in scope.md. In particular the sharp transfer of initial data requires the distinction between a maximum and a logarithmic integral in §4.


## 7. A single finite power suffices at the KPZ scale

**Additional simplification, proved conditional on the comparison and reference estimates above.** In the scalar theorem with $\gamma=2/3$ it suffices to require the one-time total variation estimate with $k=39$. For the kernel application of §5 the order-40 hypotheses in C suffice, still requiring joint independence for opposing strip families. The numerical constants below are chosen for convenience. No optimization is claimed.

**Finite response calculation.** Use the following parameters throughout, with $M$ rounded up to align with the cells.
$$
 m=39,\quad p=38.8,\quad a=0.5005,\quad b=0.612,\quad
 \kappa=0.027,\quad M\asymp h^{-\kappa},\quad K=38.
$$
Put $\lambda=(b-a)/2=0.05575$ and $\rho=2/3-b=0.05466\ldots$. Lemma 1 retains $m$ and Lemma 2 gives moment order $p$. Moving frames preserves $\gamma=2/3$ since the shift per step is $O(h)$. Compute the response only through degree $K-1$. In the comparison of cutoff radii $R,2R$ apply Hölder with exponents $p$ for the change, $200$ for the Brownian polynomial and the remaining reciprocal for the event of coupling failure. At degree $j\leq37$ the error for a single comparison is bounded by
$$
 C h^{1/3}R^{j/2}(h^{2/3}/R)^{m(1-1/p-1/200)}.
$$
This is summable in dyadic $R\ge h^{2/3}$, and gives (GAC3) through degree 37. In the proof of additivity, a term of degree $j$ with $i$ factors of $D_s$ has at most $i+1$ change factors including $Y$ and degree $j-i$ in the Gaussian exponential. At fixed times its error on decoupling is bounded by
$$
 C R^{(j-i)/2-m(1-(i+1)/p-1/200)}=o(1).
$$
Indeed the exponent increases in $i$ and is at most $-39(1-38/38.8-1/200)<-0.60$. This accounting uses the zero spatial growth of the change moments. Thus the coefficients through degree 37 are those of the quadratic polynomial, with the same sign and normalization as before.

**Boundary comparison.** Measure coefficients of total degree $j$ in the variables of G after replacing each variable by itself divided by $\sqrt g$. The centered generating functions and their inverses when the constant term is one have bounded coefficients through degree 37. For the factorization of G the order-$j$ normalized coefficient has norm of order $p/j$ bounded by $C(l/g)^{j/2}$, also after decoupling, since all the increments have $p$-norm at most $C\sqrt l$. Thus the error on coupling is at most
$$
 C h^{j\lambda+m\rho(1-j/p)}=O(h^{2.13})
 \qquad(0\le j\le37).
$$
For degree zero use the bounded-test estimate directly. The smallest exponent is at zero and equals $2.132$. In differentiating with respect to the normalized variable the response coefficient of degree $j$ is multiplied by $g^{-(j+1)/2}$. The preceding dyadic estimate beginning at $R=l$ therefore gives cutoff error bounded by
$$
 C h^{(j+1)\lambda+\rho\{1/2+m(1-1/p-1/200)\}}=O(h^{2.13}).
$$
The smallest exponent here exceeds $2.14$. Formal multiplication, inversion and integration through degree 37 have bounded costs. Differentiation is needed only through degree 36 of the derivative. The nonzero normalized cubic coefficient itself is bounded since $h g^{-3/2}\to0$. The boundary comparison thus holds through degree 37 with these normalized errors. Enlarging from $l$ to $g$ by Gaussian convolution costs $O(h^{m\rho})$ and Taylor's remainder is at most $C(l/g)^{K/2}=C h^{2.1185}$. Consequently the error per fixed triple or switch law is $O(h^{2.11})$ in total variation. Separating a past at clearance $g$ costs even less.

**Accumulated errors.** There are $O(h^{-2(a+\kappa)})$ candidate runs, and the shift truncation has length $O(h^{-\kappa})$. After both losses the total error is
$$
 O(h^{2.11-2a-3\kappa})=O(h^{1.028}).
$$
In the original integral the omitted shifts cost $O(M^{-p})=O(h^{1.0476})$ by the compact support argument. Oscillations of the Brownian rows and of the reference obstacle on this window have the earlier rapid bounds. The envelope on the exterior for the two rows uses Brownian increments and a single absolute height at zero, giving error $O(M^{-p})$ plus a rapid error. For the pointwise change comparison on the window, take a union bound on the cell grid followed by the two Brownian oscillation estimates. The probability of an excessive change is
$$
 O(h^{p(1/3-a/2)-a-\kappa})=O(h^{2.69}).
$$
Even multiplying either exceptional probability by $M$ costs $o(h)$. The contact bound of §3 works with $\delta=0.001$, since $a(4-\delta)/2>1$. These estimates give the needed $o(h)$ without assertions at all orders for the unknown process.

**Kernel verification at order 40, conditional on C's remaining estimates.** Run the time argument (KC4) in order $26$ with $\theta=0.68$ and the given basic estimates in order $40$. The grid ratio is $2^{5/26-1}<1$. At the first exit the annulus bound is $C M_{26}^{26} r^{-39}$, so its power in $u$ is $39\theta=26.52$. The plane comparison and two translated heights have power $40(1-\theta/2)=26.4$. The second regime uses the original $T^{-18}$ and thus power $27$, and beyond the linear threshold (KC2) applies. All powers exceed $26$, giving absorption with factor $C U^{-0.52}$ in front of $M_{26}^{26}$.

In the half-line proof of §5 use geometric intervals $[j,9j/8]$ instead of unit intervals, with $j$ ranging over a geometric progression of ratio $9/8$ beginning at the required clearance in duration units. Center a strip of radius $j/4$ at each midpoint. Its doubled version is on its own side and every exit is at least $3j/16$ from the terminal in moving coordinates. The same oscillation bound applies on each enlarged annulus simultaneously for the entire interval of terminals. Its failure probability is $C j^{-39}$. Geometric summation preserves exponent 39. Thus the required separation follows with this single power. In §5 the moment arguments for continuity and calibration need only integrability on compact output windows and summable tails over unit intervals. For example on a shell of radius $R$ the order-26 norm of the centered part is $O(\sqrt R)$, giving probability $O(R^{-13})$ at a fixed multiple of $R$. To bound a positive excess above $u\ge1$ use $C R^{13}(u+cR)^{-26}$ and sum over dyadic shells, obtaining $O(u^{-13})$. The diagonal lower bound costs $O(L^{-39})$ at threshold $C_t L^2$. These suffice for all the remaining uses. This also explains why both the finite exponent bookkeeping and the geometric cover matter in the order-40 application.


**General exponents, proved by the same bounds.** For any $\gamma>1/2$ one finite power still suffices. Write $d_0=\min(\gamma,2/3)-1/2$ and weaken the separation scale to $h^{1/2+d_0}$. Take
$$
 m=\lceil24/d_0\rceil,\qquad p=0.9m,\quad K=\lfloor m/2\rfloor,
 \quad a=1/2+d_0/4,\quad b=1/2+3d_0/4,\quad \kappa=0.02.
$$
Then $\lambda=\rho=d_0/4$, where $\rho$ now denotes $1/2+d_0-b$. In the dyadic response use $h^{1/2+d_0}$ in place of $h^{2/3}$ and its square root in place of $h^{1/3}$. The absolute decay exponent in the additivity error is at least $m(1-K/p-1/200)-K/2>0.18 m$. For $j<K$ the factorization error exponent is at least $m\rho(1-K/p)\geq8/3$, the cutoff error exponent exceeds $5$ and the Taylor remainder exponent is $K\lambda\geq3-d_0/4$. The run and shift losses subtract at most $2a+3\kappa<1.15$. The exterior bound uses $p\kappa\geq2.59$ and the change on the grid costs exponent $3p d_0/8-a-\kappa>7$. Take $\delta=d_0$ in the contact estimate. Then $a(4-\delta)/2=1+d_0/4-d_0^2/8>1$. This proves the finite-power claim, with no change to the other hypotheses.

