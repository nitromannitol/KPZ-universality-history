# Near exponential stationary law

## 2026-12-11 23:54 UTC

Heuristic. Start from the antidiagonal kernel $D_i'=D_i^+-D_{i+1}^-+W_i-W_{i+1}$ with $x^-=(-x)^+$. Exponential Burke gives a local transfer for perturbations of the law of $W$. Test whether the centered source cancels slow modes sufficiently to yield a stationary law with a functional CLT. RO-10 excludes a bounded inverse on centered $L^2$ of the unperturbed row. No inference from an unbounded formal inverse. Only the fixed nonclassical iid law, an interior direction outside every flat edge and the full limit with positive finite variance count as a positive answer.

## 2026-12-12 00:05 UTC

Heuristic and local obstructions. Signed antidiagonal slopes with i.i.d. additive height correction have form $D_i=X_i+U_i-U_{i+1}$ for independent i.i.d. arrays $X,U$. They are 1-dependent. At lag two the covariance after one update equals
$$
 \operatorname{Cov}\left(\mathbb E[\min(0,X_1+U_1-U_2)\mid U_2],\mathbb E[(X_2+U_2-U_3)^+\mid U_2]\right).
$$
For square-integrable laws with $X$ unbounded in each direction and nonconstant $U$, the two functions are strictly oppositely monotone. The covariance is strictly negative by differencing against an independent copy. Thus this correction cannot be an invariant law. A general dependent correction remains open. Another obstruction is the one-site tangent computation in geometric LPP. If the first-order density on every horizontal-vertical corner pair were a sum of one-edge density corrections then its dependence on the same pair through a perturbation of the vertex law would have to split as $k(\min(a,b))+h(a-b)=c(a)+d(b)$. Subtracting the mixed difference at $(a,b)=(n,n)$ forces $k(n+1)-k(n)$ to be constant, hence an exponential tilt. The same obstruction leaves infinite-range first-order density corrections open.

Heuristic. A hyperexponential perturbation preserves positive dependence of signed terminal outputs at the first corner under a sufficiently spread product input. At the second corner the density has a sharper cusp at zero after marginalizing the hidden geometric minimum. Total positivity away from zero would not fix the jump. I moved to level set contours.

The lead works on positive phase-type delays. I use an atom at zero followed by rate-one exponential delay. A clock at 10 initiates a cascade in its surrounding run $1^a0^b$. Each new active pair crosses instantly with probability $q$, or settles with probability $p=1-q$. The predecessor of an observed configuration is a substring starting at 0, ending at 1, reordered to all ones then all zeros. Its weight is $q^{A-1}p^c$, with $A$ the number of 01 inversions of the substring and $c$ the new 10 pairs, including across the two ends. A product or first-order Markov spatial law appears obstructed at order $q^2$. The general measure problem is open. A preparatory contour-to-Busemann transfer for continuous services is in [general.md](../diffusivity/general.md). Simultaneous births from the atom would need separate treatment.

Heuristic. For integer service with first success probability $r$, later probability $s$, the parallel contour state consists of a string and marks on the 01 pairs that crossed in the last update. A current pair 10 has first success probability if a neighboring 01 is marked. Try density proportional to a string potential times $(s/(1-s))^{\#\text{marks}}$ divided by the product of the active failure probabilities. The no-hop balance works. An isolated hop having $d$ neighboring 01 pairs requires the string-potential ratio to contain $e(d)=\omega+(1-\omega)(1-s)^d$ times an exponential in $d$, where $\omega=r(1-s)/(s(1-r))$. For 1010 and arbitrary exterior bits, swapping first one 10 then the other in either order forces $e(2)=e(1)^2$. Their difference is $s^2\omega(1-\omega)$, excluding every nonclassical $0<r,s<1$. General local mark interactions remain open. No numerical tests.

## 2026-12-12 00:18 UTC

Author proof [Theorem 1](REPORT.md) excludes a fixed point with constant prediction immediately after an empty departure slot for every nonclassical zero-inflated geometric service under strict load. This includes binary renewal at zeros and the binary Markov case. The bounded transform $F_t$ is a projection of the conditional generating function of the workload and input history onto a Perron eigenvector. The output at zero forces an empty-system probability independent of history. That permits the projection to be solved from an infinite run of future ones. The assumption on prediction is not available for general stationary laws.

Heuristic. Matrix-valued hidden binary processes introduce a commutation relation between the probability-generating transfer matrix of arrivals and the conditional generating function of the queue length. A markovian finite-dimensional coupling on all down-right cuts is already excluded by [the queue-law computation](../queue_law/REPORT.md). Observing only the dominant projection may avoid that restriction, but for a fully visible Markov arrival phase, the intertwining relation forces a singular matrix pencil at the output. I have no such representation. No numerical tests.

## 2026-12-12 00:30 UTC

Author proofs [Theorem 2](finite.md) and [Proposition 3](three.md). The finite-customer contour with exponential delays plus an atom at zero gives an exact signed correction source at order $q^2$. For the critical unperturbed tandem, Schütz's transition determinant loses all first differences after projection to gaps except an explicit second-order time derivative. I used [Matetski and Remenik, §§2 and 3.1](https://arxiv.org/pdf/2107.07984) to confirm the determinant context and checked the kernel directly. Subtracting the derivative gives an $\ell^1$ inverse on compact sources of total mass zero for each fixed number of customers. The first correction has infinite first absolute moment by a cubic harmonic test. An infinite-volume expansion by bounding absolute second moments at each iteration therefore fails. The next route is a norm respecting cancellation at every collision and the number of customers. No numerics.

## 2026-12-12 00:35 UTC

Author proof [Theorem 4](resolvent.md). The $N$-customer operator $L_q^*-a_q L_0^*$, with $a_q=(1+q)/(1-q)^2$, has a bounded inverse image under $L_0^*$ on a weighted $\ell^1$ of its inputs. The norm is $O_{N,\gamma}(q)$. The coefficient $a_q$ removes free second differences by common translation. Near collisions the linear error is in the direction of the blocked customer and becomes a second difference by (NR8). The integral of the second differences to the squared span costs a logarithm, absorbed by the extra transition bound for terminal configurations near a collision. In particular I obtained actual stationary weights for three customers for sufficiently small $q$, summably close to the product trial in [Proposition 3](three.md). This still gives no stationary law at any fixed positive density. Next test whether joining connected corrections of lower particle counts can be handled by the same operator.

## 2026-12-12 00:46 UTC

Author proof [Theorem 5](four.md). The ordered additive extension of the order-$q^2$ correction fails at four customers. Even allowing a finitely supported change of the residual, no absolutely summable remainder exists. One obtains $L_{0,3}^* b=\Delta_2 u$ modulo finite support by summing over the rear gap. An integrated cutoff of the cubic harmonic polynomial violates solvability. This still permits corrections with cancellation depending on density, interactions between nonconsecutive customers or summation in a different order.

Heuristic. In binary coordinates the order-$q^2$ source at every particle count is the signed count of 1011 versus 1101. Its translation sum is pure cubic in centered Bernoulli variables. This suggests a perturbation at fixed positive density in the orthogonal chaos of a product stationary contour. I will test the precise operator identities and whether a uniform estimate holds on this source.

## 2026-12-12 00:49 UTC

Heuristic predictions before numerics. On the binary ring of length $n$ and fixed occupation count $m$, write $L$ for ordinary right TASEP, $D=-(L+L^*)/2$, $A=(L-L^*)/2$, $G_k=\sum_i\eta_i\eta_{i+k}$, $T=\#1011-\#1101=A G_2$. For the mean-zero solution $-L^*U=T$ the second response $C_k=n^{-1}\mathbb E[G_k U]$ should have $C_1=C_2>0$, $C_3-C_2=-n^{-1}\mathbb E[U D U]<0$, and $C_k-C_{k+1}\ge0$ up to the middle of the ring. At half occupation I predict an asymptotic $C_k-C_{k+1}$ of order $k^{-3}$ for $1\ll k\ll n$, positive energy per site bounded away from zero, and bounded $n^{-1}\mathbb E[U^2]$. I will check finite cases by translation-reduced sparse iteration. No inference to infinite volume based on this.

## 2026-12-12 00:50 UTC

Numerical. [ring_half.txt](ring_half.txt) from [ring.c](ring.c), sizes 8,12,16,18,20,22 confirms the exact energy identities and monotonicity before the middle, and is compatible with the other predictions. The nearest-neighbor response matches $m(m-2)^2/(8(n-1)^2(n-3))$ at $n=2m$. Predict a general rational dependence on occupation count proportional to $(m)_3(n-m)_3$ for falling factorials. I will vary occupation at $n=12,16,18,20$ to test this. The elementary Poisson equation for total activity may replace a full eigenvector deformation.

## 2026-12-12 00:52 UTC

Numerical. [ring_other.txt](ring_other.txt) confirms the guess proportional to $(m)_3(n-m)_3$ at $n=12,16,18,20$. I found the exact response by a Poisson solution based on the height maximum against a uniform independent bridge. The tilted-generator context is in [Prolhac, §2](https://arxiv.org/pdf/1411.7008). The argument here uses direct finite generator identities.

Heuristic. For two binary ring contours $\eta,\xi$, update $\eta$ to the right or $\xi$ to the left until $\max(H_\eta-H_\xi)$ decreases by a prescribed amount. If one update suffices, all required cells form a finite skew Young diagram with a unique minimum for the right dynamics, or a unique maximum for the left dynamics, with probability $q^{\#\text{cells}-1}$ after activating the requisite clock. A three-cell L shape has unequal counts of minima and maxima and destroys this symmetry at order $q^2$. Testing the stationary current against all deterministic second contours gives a possible nonlocal transform.

## 2026-12-12 00:57 UTC

Author proof [Theorem 6](ring.md). At fixed density on an ordinary TASEP ring, the correction relative to the trial $[(1+q)/(1-q)]^{\#11}$ obeys (NB1), with exact nearest response (NB2) and uniform positive energy bounds (NB3). The Poisson solution in Step 2 requires the unique maximum of a difference of two bridges. A separate reflection decomposition and an eight-site cancellation yield the energy estimates. No estimates uniform in the ring size for fixed $q>0$ yet.

## 2026-12-12 01:01 UTC

Heuristic. After factoring $p^{\#10}$, $p=1-q$, the binary incoming transitions carry just $p q^{A-1}$ where $A$ is the number of 01 inversions within the selected interval. A matrix ansatz with $X_0=E,X_1=D$ and a right inverse $EZ=I$, $D Z=q Z D$ collapses these incoming sums. On the unilateral shift basis $Z e_n=e_{n+1}$, $E=Z^*$, $D=\sum_k d_k Z^k q^N$ one has $Z^b D E^b=q^{-b}D\mathbf1_{N\ge b}$, so the incoming rate summed at terminal 1 sites corresponds to inserting $(p/q)N$ at each $D$. The memory of the previous or next zero in the outflow term remains. I will test this infinite-dimensional ansatz and its queue-cascade interpretation. No additional numerics.

## 2026-12-12 01:02 UTC

Heuristic. For a scalar shift ansatz the hidden heights $h_i$ on gaps $g_i$ between particles have weights $\prod_i q^{h_i} d_{g_i+h_{i+1}-h_i}$ with $d_k=0$ for $k<0$. A formal trace cancellation would require mean total height $q/p$ times the number of positive gaps. In a sea of zero gaps, a single gap $g$ gives $Z_g=[x^g]\prod_{j\ge0}\sum_{k\ge0}d_k(q^j x)^k$ for $d_0=1$. Two unit gaps at distance $D$ give $(1-q^D)Z_1^2+q^D Z_2$, by separating the allocations to the two sites or requiring both before the first. The claimed mean would force $D(Z_2-Z_1^2)=q Z_2/p$ for every $D$ by applying $q\partial_q$ with $d_k$ held fixed. This contradicts positive $Z_2$. The missing trace-to-weight argument motivates a more general Gibbs obstruction.

Plan. In [Theorem 4](resolvent.md) replace the weight by $1+R M$ to control the entire fixed-$q$ three-customer correction at collisions. The cubic cutoffs of [Theorem 5](four.md) then show the same annulus lower bound as [Theorem 2](finite.md) at small fixed positive $q$. A uniformly positive continuous spatial conditional odds function of summably small variation implies a pointwise stationary equation at periodic words and then finite particle patterns, by averaging cylinder indicators. If its variations decay faster than order three, this gives exponentially or sufficiently rapidly decaying corrections on isolated triples, contradicting the annulus bound.

## 2026-12-12 01:04 UTC

Author proof [Theorem 7](locality.md). For all sufficiently small fixed $q>0$ the stationary infinite contour cannot have bounded continuous log conditional odds of worst-case variation $o(r^{-3})$. The sharper weight $1+R M$ gives a nonzero cubic moment obstruction to rapidly decaying triple corrections at fixed atom. Balancing periodic configurations follows from stationarity on cylinders and continuous odds by (NL9)–(NL12), since the number of altered bits is at most twice the square root of the inversion count. This leaves typical conditioning and summable algebraic tails open.

## 2026-12-12 01:05 UTC

Heuristic. The infinite first response in physical particle gaps may be treated by the polynomial basis $\prod_i\mathbf1_{y_i\ge k_i}\leftrightarrow\prod_i z_i^{k_i}$. At geometric tilt $z_i$ the polynomial equals the expectation. Then the source $S(y_i,y_{i+1})$ in (NU2) has polynomial $(1-z_i)(1-z_{i+1})(z_{i+1}-z_i)$. Its translation sum equals exactly $\frac13\sum_i(z_i-z_{i+1})^3$, since the discrepancy is $F(z_{i+1})-F(z_i)$ for $F(z)=z-z^2+z^3/3$. The ordinary reversed zero-range generator on this basis is $\sum_i(z_{i+1}-z_i)(1-z_i)R_i$ with $R_i f=(f-f|_{z_i=0})/z_i$. The degree-preserving part moves a unit one step right from each occupied coordinate, while the raising part adds one signed dipole there. This may allow a dual expansion using cancellation between nonconsecutive terms. The first test is its four-unit sector.

## 2026-12-12 01:07 UTC

Author proof [Proposition 8](polynomial.md). The exact cubic-gradient source in the gap polynomial basis does not repair absolute convergence. Raising the three-unit term into the next degree and projecting the rear unit out leaves the forbidden difference in (NU3) plus a boundary term killed by the same cutoff.

## 2026-12-12 01:09 UTC

Heuristic then derived identity. The mixed-maximum Poisson solution for $G_1$ in (NB4) also computes the full weighted row sums of $M$ in [Theorem 6](ring.md). For $w_i=1-2i/(n-1)$, pairing with $T_k$ turns $(M w)_k$ into an expectation of the sum of adjacent 11 counts on both ordered uniform bridges of Step 2. In a two-step transfer matrix, the observable differs from a commuting derivative of a free one-body perturbation only when both paths are adjacent and both gain one. The kernel at this event counts adjacent returns by Catalan determinants. I derive $(P I-M)w$ as a positive tail of this contact count, of order $w_k/\sqrt{k}$. This gives aggregate control and suggests testing whether $P I-M$ has nonpositive off-diagonal entries.

## 2026-12-12 01:09 UTC

Predictions before new numerics. I predict all off-diagonal $M_{ij}\ge0$ on $2\le i,j\le\lfloor n/2\rfloor-1$ and bulk off-diagonals decay with distance like $|i-j|^{-3/2}$ before the boundaries affect them. I will compute the full matrix at $n=12,18,20$ and several occupations and verify the weighted row formulas. These finite sizes cannot establish the asymptotics.

## 2026-12-12 01:12 UTC

Author proof [Theorem 9](rows.md). The weighted row sums of $M$ are positive with exact formulas and the complement has scale $w_k/\sqrt{k}$. The nonintersecting transfer differs from its commuting derivative at a single adjacent-height transition. The contact convolution is controlled by elementary binomial estimates and positive coefficients from two staggered paths. Numerical [matrix.txt](matrix.txt) confirms all tested off-diagonal signs and the formula to $6\cdot10^{-14}$.

## 2026-12-12 01:19 UTC

Heuristic. The sign of off-diagonal $M$ could follow from a positive process on distances if $R=P I-M$ were a Dirichlet-to-Neumann matrix. Under the ordinary TASEP coupling, an exchange difference $f(10)-f(01)$ at two tagged sites propagates by two second-class particles killed when they meet at an active clock. A second difference with a third inserted bit does not give the same closed evolution. For three marked sites write $F_a$ for the value with only $a$ occupied and $G_a$ for the value with all except $a$ occupied. The difference $(G_b+F_b)-(G_a+F_a)$ under an arrow from the third site $c$ to $a$ changes to $G_b-G_c+F_b-F_a$, outside the span of these differences. No sign estimate results.

Heuristic. A conjugacy by additive site potentials preserving both directed edge weights at each vertex requires the potential to be constant on each anti-diagonal. An i.i.d. target then forces the potential difference deterministic by taking empirical averages along each anti-diagonal. The marked geometric matrix of [Tracy and Widom, §3](https://arxiv.org/pdf/math/0210255) uses an ascent pair with a leftward phase and restrictions on repeated labels, so its maximizing rule does not give the ordinary weak–weak vertex sum. No exact solvable deformation obtained here.

## 2026-12-12 01:28 UTC

Heuristic then exact conditional estimate. The mixed maxima in [contact.md](../diffusivity/contact.md) suggested replacing the disjoint-target event in (TC2) by the positive part of the adjacent product for two upper profiles. When a terminal $j$ wins at the two exterior starts in separate copies, but is excluded in opposite directions at the middle start, reducing its two independent uniforms to one small shared uniform makes the normalized height difference increase through the three starts. The kernel cost is bounded by the positive product times the available slack of the terminal at the first start. The total slack has an exponential tail, conditionally on all candidate scores before adding the last uniforms. Interpolating the negative part of the residual covariance then bounds the outer term by the negative product estimate of [twofields.md](../diffusivity/twofields.md), up to logarithms. This addresses the sign restricted to adverse residual drift. The large block-length losses remain.

## 2026-12-12 01:37 UTC

Author proof [Proposition 10](outer.md), conditional [Corollary 11](outer.md). Equations (NO3)–(NO8) control only the restricted outer term when the interpolated residual is negative. The estimate does not bound the outer term without truncation.

Heuristic and obstruction. For ordered starts $A<B<C$ the outer event forces strict score inequalities across $A,B$ at terminals $j<r$ and across $B,C$ at terminals $l<j$. At least one of the other diagonal inequalities is strict by the merge order of paths to $j$. However this does not force three disjoint macroscopic trunks. The matrix $G(i,k)=\max(t_i,z_k)$ with $t=(3,1,0)$ and $z=(-1,1.5,2)$ has both required strict inequalities, only one diagonal strictness and a two-state factorization with all choices unique. An argument that opposite strictness alone rules out a two-state factorization had the sign reversed. The same issue was independently noted by diffusivity. More generally if an actual slab factors through two ordered vertices with monotone $t_i$, all terminal perturbations change a scalar gap $Y$ between their scores. The adjacent increments are then monotone functions of that same scalar, so the residual product is nonnegative pointwise. This does not force the sign of its single-layer derivative.

## 2026-12-12 01:41 UTC

Heuristic leading to a new fixed-density inverse. Replace the critical upstream rate one by a geometric equilibrium input parameter $z\in(0,1)$ and use the reversed ordinary tandem on variables $x_1,\dots,x_N$. The open source feeds $x_N$ at rate $z$, each nonempty queue feeds its predecessor at rate one, $x_1$ exits freely. The inverse $U_N$ of the generator on a fixed source at $x_1,x_2$ is a martingale as $N$ grows, since the stationary departure process into the first $N-1$ queues is Poisson and independent of their initial states. For $D_N=U_N-U_{N-1}$ and $d_N=\Delta_N D_N$ the exact equation is $-K_N D_N=(\mathbf1_{x_N>0}-z)d_{N-1}$. A geometric product Dirichlet computation suggests $\|d_N\|_2^2$ contracts with a defect controlling all the internal gradients of $D_N$. The equality mode is total particle count. I will derive the operator exactly and investigate decay on the actual cubic source.

## 2026-12-12 01:48 UTC

Author proofs [Theorem 12](gradient.md) and [Theorem 13](cycles.md). At fixed positive density the inverse in a finite equilibrium tandem is a spatial martingale. Its last-coordinate gradients evolve by a single mean-preserving $L^2$ contraction with exact defect (NG2). Iterates converge weakly to the mean and are fourth-power summable against each fixed centered cylinder. The new-coordinate geometric average is a positive Markov transfer $Q$ observed at the occupation time of consecutive unused services, obtained by reversing a single queue then exchanging two Poisson rates. The missing estimate is the squared norm sum (NG7), even at the two-queue source, and then control after summing over source translates.

The [threshold argument](../diffusivity/stop.md) from diffusivity offers a stronger alternative to the restricted outer bound above, removing its role in the conditional negative covariance telescope if verified.

## 2026-12-12 01:51 UTC

A stronger cancellation. For every function of total count $T=\sum x_i$, one has $-K_N^*H(T)=z\Delta_N^*(\Delta H)(T)$. Pairing (NG1) gives $\mathbb E[d\mid T]=\mathbb E[g\mid T]$ exactly. Thus the actual two-queue source produces gradients centered conditionally on every total, at all sizes. This also implies preservation of the input expectation under all nearby geometric product laws. However $\mathcal T$ is not positive. Splitting the renewal cycle at the first Poisson event gives $(I-zP)Q=(1-z)I+K_{\mathrm{old,no\ arrivals}} Q$. When the old system is one queue, $g=\mathbf1_{y\ge2}$, $d(1,0)<0$ by monotonicity of $Q$ between old states 0 and 1 and strictness from a positive-probability trajectory.

## 2026-12-12 01:55 UTC

A defect factorization. Let $J$ invert the newest forward difference on functions centered at the newest coordinate. Then $\mathcal A=J^*(-K_N/z)J$ has $\mathcal A+\mathcal A^*=I+SS^*+E^*E$ for the cylinder extension $S$ and the internal differences $E$ of (NG2). The actual source $f=\mathbf1_{01}-\mathbf1_{10}$ of two gap counts has initial gradient $d_2=\mathcal A^{-1}E^*v$ with $v$ the single local empty-pair indicator in the first slot of $E$. Thus $\mathcal A^{-1}E^*$ lies in the coisometric defect of $\mathcal T=\mathcal A^{-1}S$. This should upgrade local fourth-power summability to squared summability against every fixed test and provide an analytic transfer bound for observed defect responses.

## 2026-12-12 01:56 UTC

Author proof [Theorem 15](bessel.md). The exact forced defect identity (NS5) avoids the need to construct an infinite-volume inverse operator. The two-queue source arises by a single localized forcing, and the family $d_N$ obeys a uniform Bessel bound (NS1) against all fixed tests. The observed transfer is bounded on the unit disc as in (NS2), giving bounded Cesàro sums (NS3). Strong summability (NG7) is still separate.

## 2026-12-12 02:01 UTC

New trial. In $L^2$ at geometric parameter $z=r^2$, the one-site backward unit shift is a coisometry. Conjugate it by the Möbius automorphism fixing the product vacuum, so that $\Delta_i=(1-r^2)r^{-1} A_i(I+r A_i)^{-1}$ in the new basis, where $A_i$ lowers an integer by one with killing at zero. Then $-K_N=(1-r^2)^2\sum C_i^*(C_i-C_{i-1})$ for $C_i=A_i(I+r A_i)^{-1}$ and its Dirichlet form is comparable to the unperturbed $A_i$ differences uniformly in $N$, since $C_i-C_j=(I+r A_i)^{-1}(A_i-A_j)(I+r A_j)^{-1}$. The antisymmetric part couples all polynomial degrees at sites of multiple occupation. I will test weighted energy bounds for the total local inverse using drift and the cancellation at each total.

## 2026-12-12 02:04 UTC

For rate-one exponential positive services plus atom $q$, consider a stationary additive arrival process with hidden phase, silent generator $Q_0$, batch-$b$ rate matrices $Q_b$, and intertwining matrices $R_k$ from the departure phase to the input phase at queue length $k$. Put $p=1-q$, $S=R_0$. The formal equations are $[Q_0,S]=0$, $[Q_0,R_k]=-R_k+\sum_{b<k}R_{k-b}Q_b+p S Q_k$ for $k\ge1$, $Q_b S=q^{b-1}R_b+q^b S Q_b$ and $Q_bR_k=pq^{-k}Q_{b+k}S$ for $b,k\ge1$. With $S,Q_1$ invertible the last two force $Q_k=Q_1 A^{k-1}$ and $R_k=p S A^k$. Then $[Q_0,A]=-A+Q_1$ whereas the equation at $k=2$ gives $[Q_0,A^2]=-A^2+A Q_1+Q_1 A$. Leibniz would imply $A^2=0$, contradicting positive long-batch rates. I will seek a version for singular operators and investigate whether the algebra can generate stationary additive processes directly.

The spatial Fock estimate gives $\sum\|(\Delta_i-\Delta_{i+1})U\|^2$ at first order, with no state norm. The identity $[C_i,C_i^*]$ proportional to the empty-site projection leaves the term $\sum\langle(C_i-C_{i+1})U,\mathbf1_{x_i=0} C_i U\rangle$ on testing the inverse by $\sum C_j^* C_jU$. The shift of the empty-site indicator upon spatial telescoping has no clear sign, so a direct weighted energy argument did not close.

## 2026-12-12 02:05 UTC

New candidate. Write $X_b=Q_b S$, $q\in(0,1)$, $p=1-q$. The identities $Q_bR_k=pq^{-k}X_{b+k}$ make the Hankel array $X_{b+k}$ finite rank if the hidden phase is finite. The scalar relation $Q_b\mathbf 1=X_b\mathbf1+\sum_{k\ge1}p q^{-k}X_{b+k}\mathbf1$ then controls the exponential radius of all $Q_b$. If $\lambda<q$ is the radius parameter of the nonnegative $X_b$, its generating function leading coefficient $E$ at $1/\lambda$ is nonnegative and nonzero. The formulas for $R_k$ identify the leading coefficient at $q/\lambda$ as $q E$. Multiplication by fixed $Q_b$ gives $Q_b E=(p/q)\lambda^b E$. The no-departure equation gives $Q_0 E=E(F(q/\lambda)-I)$ for $F(u)=Q_0+\sum Q_j u^j$. Taking the image of the positive Perron vector of $F(q/\lambda)$ would force all $Q_b$ to have constant row sums and hence the raw process to be compound Poisson. This picks out a candidate obstruction even without any invertibility of the hidden transfer matrices.

## 2026-12-12 02:07 UTC

A path to the general finite-rank obstruction. A compound phase process observed after a departure history has input-phase posterior joint with queue length $\nu_k$. Let $H_0$ be the silent service generator, $H_j$ the observed batch-$j$ matrix, $P_0$ the selector of empty state, and $Q_i$ the analogous input matrices. Then $(I+H_0)1=P_0(I+qQ_0)1$, $H_0P_0=P_0Q_0$ and $H_jH_kP_0=(p/q)H_{j+k}P_0+q^k H_jP_0Q_k$ for $j,k\ge1$. Thus after an observation ending with a jump one can extract $\nu_0$ tested against the entire input predictive space if the last identity iterates with silent letters as well. The silent letters during observation may not be inserted to the right of $H_jP_0$ directly, since the state just before this operation is no longer known. I will resolve this by examining conditional output states after arbitrary histories.

## 2026-12-12 02:08 UTC

Resolved the silent-letter issue. Put $Z_j=q^{j-1}(Q_j+q[Q_0,Q_j]-q\sum_{b<j} Q_{j-b}Q_b)$. The identity $[H_0,H_jP_0]=-H_jP_0+\sum_{b<j}q^b H_{j-b}P_0Q_b+P_0 Z_j$ uses $H_jP_0Q_0$ for the second term of the commutator. Thus for $v$ tested in the after-jump space with $Q_0v$ in that space, $Z_jv$ lies in the fully observable empty-state space, stable under $Q_0$. Move silent letters past jumps by induction on weighted inversions of the word, weighting a jump by its size. This proves every input observable can be recovered after a jump ending a history. No full intertwining is needed. Define $X_b$ by $\nu H_bP_0 v=\alpha X_b v$ where $\alpha,\nu$ correspond to the same respective observable past in input and output. Then $Q_b X_k=q^k X_b Q_k+(p/q)X_{b+k}$ is a finite-rank Hankel identity directly. The commutator error $\nu P_0 Z_k v$ has a faster exponential rate than $X_k$, so the Perron argument still works.

## 2026-12-12 02:12 UTC

Author proof [Theorem 16](batch.md). For the causal fixed point with exponential services conditional on $W>0$ and $0<\mathbb P(W=0)<1$, the assumptions of a finite-intensity stationary ergodic batch point process and finite queue rule out finite rank across the continuous-time cut. In particular all finite hidden-phase descriptions of the arrivals are excluded, without an intertwining hypothesis. The conditioning argument also gives the rate bound $\lambda\le1$ for the event intensity under the finite-rank hypothesis via $\mathbb E(\lambda-1)^+\le q\mathbb E(\lambda-1)^+$. I will derive rate and operator identities without finite rank to study approximation of predictors.

## 2026-12-12 02:21 UTC

The finite-rank algebra does not extend by algebraic cancellation on an arbitrary history space. In particular if $Q_j f(H)=\lambda_j(H) f(H^j)$ with a jump of size $j$ appended at time zero, these functions evaluate $f$ on a Palm history with a jump exactly at zero. The silent equation only describes a derivative for positive ages. Cancelling $Q_j$ on general predictable histories is unjustified even with all $\lambda_j$ strictly positive. This recovers the obstruction noted at 02:04 to a naive operator analysis with invertible factors.

There is a direct replacement for rate and single-gap predictions. Compose independent stationary queues in tandem and inspect a deterministic time. Let $N\ge0$ be the distance from the terminal site of interest back to the nearest occupied queue, $L$ its positive occupancy. Conditional on the full past, the first departure at the terminal site occurs after $E+\sum_{i=1}^N W_i$ for an independent rate-one exponential $E$ and fresh services $W_i$. The infinitesimal rate of size at least $j$ equals $\mathbf1_{L\ge j}q^{jN+j-1}$. Under the Palm distribution of occupied queues along space let $D$ be the spacing to the next occupied queue. Then the customer Palm temporal gap $X$ has the exact law $\sum_{i=1}^D W_i$ with the sum independent of $D$ conditional on its length. This law identity does not give independent service representations jointly over gaps. The next duration also depends on the upstream queue evolution through the preceding interval.


## 2026-12-12 02:24 UTC

Author proof [Theorem 17](gaps.md). Equality of the single temporal gap with the compound spatial spacing law follows by taking the Laplace transform of the residual waiting time (NT1) and inverting the Palm identity. The customer interarrival variance difference satisfies (NT4) with $b_n=\mathbb E R_n-(2n-1)/(2a)$. To control $b_n$ I will compare the unconditioned present state with the state just after a customer departure, propagating the two profiles with the same service field.


## 2026-12-12 02:29 UTC

Two attempted shortcuts fail. Conditioning a stationary time on the terminal queue being occupied does not give the law immediately before a completion. The current positive service has its length-biased law. Also preserving multivariate total positivity on signed contours at a single corner update is demanding even in discrete perturbations. For independent geometric inputs with respective tail ratios $a,b$ and separately modified zero probabilities, the difference law has masses $k_i=k_+a^i$ for $i>0$, $k_{-i}=k_-b^i$ for $i>0$, and $k_0$. With services of positive tail ratio $ab$, the two updated variables with opposite signs satisfy the total positivity inequalities only if $k_0\ge k_+,k_-$ from rectangles at differences $\pm1$ and $k_0^2\le k_+k_-$ from rectangles across the positive diagonal. With strictly positive atom and tail probabilities this forces both inputs to be unmodified geometric.

There is a correction for the length bias. Define $M_n=\max_{1\le i\le n}(A_i-C_0-\sum_{j=1}^{i-1} W_j)$ under the customer Palm law with $A_i$ arrival epochs and $C_0$ the epoch of activation of the zeroth customer. Replacing $W_0$ by $w$ gives future elapsed time $T_n^{(w)}=\sum_{j=1}^n W_j+(M_n-w)^+$. Occupation-Palm inversion then gives
$$
 b_n=-q-\frac1{2a}+d_{n-1}-(ap)^{-1}\operatorname{Cov}(U_0,R_n),\qquad d_n=\mathbb E[(1+q+M_n^+)e^{-M_n^+}] .
$$
The sequence $d_n$ is summable if the stationary sojourn time has a moment above two. A long interval without an idle customer keeps the sojourn time process equal to a random walk driven by independent services conditional on all arrivals. Inspecting a fixed number of well-separated checkpoints and using small-ball bounds on the sums of services then gives summable tails for the residual busy period. I will write this argument and check the Busemann application for the positive exponential law with an atom at zero by truncating in the finite-moment alternative of 01.


## 2026-12-12 02:32 UTC

Author proofs [Theorem 18](occupation.md) and [Proposition 19](application.md). The initial busy indicator comparison (NU2) applies to the Busemann row at every $0<q<1$, with the shape-maximizer direction and dependence on the version 1 differentiability preprint. The service-size-bias error has a superpolynomial tail. The argument extends the finite-moment alternative in 01 by a chain bound on positive excess sites beyond logarithmic truncation. I will seek the spatial sign in (NU2) or a scale-saving estimate there.


## 2026-12-12 02:41 UTC

The sign in (NU2) cannot be read from elementary positive association of the queue update. A common clock coupling of lengths does not preserve their coordinate order, since an arrival to the smaller empty queue can transfer through it instantly while the larger queue is busy. A comparison by shifting the root to the next occupied queue also biases the spatial spacing. For the test $G=\sum_{i=1}^n(R_{m+i}-R_i)$ a customer-index change by $K$ inserts the sum of $K$ double increments $B_{m+n+j}-B_{m+j}-B_{n+j}+B_j$. Even one such term has no evident size below the target power by absolute moments.

An alternative anti-diagonal approach. Set $u_i$ to be the difference of incoming gaps along a diagonal. The update is $u_i'=u_i^+-u_{i+1}^-+W_i-W_{i+1}$. A proposed stationary law of the form $u_i=Z_i+W_i-W_{i+1}$ with independent i.i.d. $Z$ and $W$ would require the split values $u_i^+-u_{i+1}^-$ to be i.i.d. $Z$, by cancellation of the nowhere zero characteristic function of the services. But two such split values at distance two share $W_{i+2}$ alone. One is strictly decreasing in its conditional mean as $W_{i+2}$ grows sufficiently large, and the other is strictly increasing there. This forces negative covariance at that lag for finite second moments. For the weaker proposal of a one-dependent stationary difference process, one must at least have $\operatorname{Cov}(u_i^-,u_{i+1}^+)=0$ from the same lag. Exact independence remains unsupported.

For an anti-diagonal finite-matrix ansatz, let $L(s)=A(s)+B(s)$ be the signed exponential transform, using $A$ for positive and $B$ for negative values. With $h$ the service transform the update has edge matrices $h(t-s)(A(t)+B(s))$. A similarity certificate $T(s)L(s)=h(t-s)(A(t)+B(s))T(t)$ with invertible matrices would imply finite translation rank of $1/h$ by multiplying by inverse factors wherever $L$ is invertible. This already excludes $q+(1-q)/(1-s)$ there. No general invertibility or regular representation of this sort is available.

Returning to the unperturbed open tandem, the remaining target (NG7) is to sum the full squared norms of the propagated gradients. I will test the effect of the exact block observation and of the unperturbed queue's position in a bidirectional equilibrium on this sum.


## 2026-12-12 02:53 UTC

The full-norm problem (NG7) is the potential of a forward service modification near the input, evaluated in the product equilibrium. The energy alone has no uniform gap. Position-weighted Fock energy also leaves a nonhomogeneous commutator, since in the shifted basis $C=A/(1+\sqrt z A)$ satisfies $[C,\mathcal N]=C-\sqrt z C^2$ for number operator $\mathcal N$. There is instead a useful dual process with one or two extra customers of lower priority.

For the actual source write $V_i=1-b_i$, $\mathcal D_i=\Delta_i-\Delta_{i+1}$ with $\Delta_{N+1}=0$. For a low-priority customer starting at $i$ and jumping to $i-1$ at an unused service, let $h_i$ be the conditional probability that queue 2 is empty when the customer exits queue 1. Set $h_0=V_2$. Then $K_N h_i=V_i(h_i-h_{i-1})$. The exact divergence $U_N=-z\sum_i\mathcal D_i^* h_i$ and the uniform energy bound give $\|U_N\|_2^2\le C_z\sqrt N$ and $\|\Delta_NU_N\|_2^2\le C_z/\sqrt N$. For $i<j$ the antisymmetric difference $B_{ij}=\Delta_i h_j-\Delta_j h_i$ is the probability for two such customers, initially at $i,j$, to have the first exit before coalescence while the other is at queue 2 and that queue is empty. In particular $0\le B_{ij}\le1$. One obtains $\Delta_N U_N=z\sum_{i<N}\mathcal D_i^* B_{iN}$. An average power saving on $\sum_{i<N}\mathbb E B_{iN}$ would give (NG7) by the loss-of-norm identity. This expectation has a representation via three coalescing customers in reversed time. The [Krishnan–Rassoul-Agha–Seppäläinen finite-mean result](https://arxiv.org/abs/2610.27433) for the first coalescence of three geodesics motivates this direction. The bound needed here involves a product of gaps while the three customers remain separated.


## 2026-12-12 02:56 UTC

Breakthrough for (NG7). The three-tag integral in (NW8) of [Theorem 20](tag.md) is exactly the forward mass aggregation observable. Start a low-priority tag at every positive site, with coalescing motion toward exit at site 1, and write $M_i(t)$ for the number now at site $i$. Stationarity in space and aggregation at unused services give
$$
 \frac{d}{dt}\mathbb E M_1^2 = 2\mathbb E[V_2 M_1 M_2].
$$
Reversal identifies $(M_1,M_2)$ with $(Q_t-P_t,R_t-Q_t)$ from (NW8) and sends $V_2(X_t)$ to $V_2(X_0)$ in that integral. The two gaps have mean one. Single-tag location concentration in a window of width $t^{3/4+\epsilon}$ about $(1-z)^2 t$ follows by comparing stationary integrated currents at $z\pm c t^{-1/4+\epsilon}$ via the minimizing boundary in the service-count variational formula. Thus $\mathbb E M_1^2\le C t^{3/4+\epsilon}$. Splitting the three-tag integral at time $C M$ gives $\sum_{N\le M}A_N\le C' M^{3/4+\epsilon}$. Equation (NW4) and a dyadic induction would then give $\|d_N\|^2\le C N^{-5/4+\epsilon}$. I will write and check the proof.


## 2026-12-12 02:59 UTC

Author proofs [Theorem 20](tag.md) and [Theorem 21](aggregation.md) complete (NG7) for the source $\mathbf1_{01}-\mathbf1_{10}$ at fixed product density, with $\|d_N\|_2^2\le C N^{-5/4}\log^{1/4}(2+N)$. I checked the generator directions, the tag commutators, the order of the preimage intervals upon reversal, the equilibrium height comparison including ties, and the cancellation of single-site squares only after taking the infinite-volume limit.

There is an extension that should also handle the spatial sum of the perturbation. At each lag $l$ the number of pairs $i,i+l$ across adjacent preimage intervals of lengths $a,b$ equals $(a\wedge l)+(b\wedge l)-((a+b)\wedge l)$. The aggregation identity for $M_i\wedge l$ bounds $\sum_N\mathbb E B_{N-l,N}$ by one uniformly in $l$. This allows an absolutely convergent sum of the perturbed expectations for bounded local tests under all spatial translates of $U_\infty$. I will derive the translation-invariant equation and see what topology on source terms it controls.


## 2026-12-12 03:01 UTC

A stronger observation dispenses with averaging the preimage counts for spatial summation. For fixed $i<j$ and any present queue profile, use one pair of tags started at $i,j$ and follow them toward lower indices. For the source starting at site $s\le i$ the event in $B_{ij}^{(s)}$ is a leading-tag jump at $s$ when the tags are adjacent and the rear tag is at an empty queue. Until collision the rate of each such jump, summed over $s$, is $V_{\rm front}V_{\rm rear}$ on adjacency. The collision rate is $V_{\rm rear}$ on adjacency. Therefore $\sum_{s\le i} B_{ij}^{(s)}\le1$ pointwise. This gives absolute summability of the contributions from all translates for each local test. I will formalize the resulting translation-invariant linear response, including its density normalization and Poisson equation.


## 2026-12-12 03:08 UTC

Author proof [Theorem 22](translate.md). The spatially summed inverse is a translation-invariant functional (NY1) solving (NY2) on all square-integrable local tests, with the estimate (NY3) and a sharper bound on tests of a fixed number of block totals. I checked the adjoint orientation, projection onto the first queue, normalization to keep density fixed, and the pointwise rate domination argument. The linear equation alone does not identify the perturbation derivative or give its higher-order remainder.

For a possible further bound, define $\beta_{ij}$ on a whole two-sided tandem as the probability that the leading ordinary queue is empty when tags from $i<j$ collide. This is the full-input version of (NY4). Each realized coalescing flow gives a binary tree of intervals. If $D_{ij}$ is the signed reward of the first meeting, its mixed difference between consecutive $i$ and consecutive $j$ can be nonzero only on the sequence of mergers involving one of the two adjacent tags before they meet. The expected number of such mergers is bounded by spatial mass transport, since a merge can contribute to at most two as-yet-unmerged adjacent cuts. I will test whether this yields a stable norm on conservative derivatives.


## 2026-12-12 03:17 UTC

The mixed-difference bound has a direct deterministic proof. For each initial cut $k$ let $T_k$ be the time when tags $k,k+1$ first meet. Let $w_k$ indicate that the ordinary queue at the meeting site is then empty. The mark of the meeting of $i<j$ equals that of the largest $T_k$ for $i\le k<j$. Its mixed difference across cuts $a=i-1,b=j$ vanishes unless all strictly intermediate times are smaller than both endpoint times. Such pairs form a noncrossing graph. On $n$ successive cuts the graph has at most $2n-3$ edges, so stationarity gives expected degree at most four. This yields an absolutely summable response bound for conservative differences against arbitrary disjoint remote tests. It controls one discrete spatial derivative, with no summation estimate yet on the underlying covariance itself.

The simple coboundary trial of a random-walk profile on the anti-diagonal plus i.i.d. site offsets also fails by the lag-two covariance obstruction described at 02:41. A monotone change that only lowers weights at inactive valleys would leave the optimizing skeleton in that direction intact, but the chance to be such a valley depends strongly on neighboring heights and can be arbitrarily small conditional on them. No mechanism here produces distinct i.i.d. weights.


## 2026-12-12 03:19 UTC

Author proof [Theorem 23](cuts.md), on mixed differences of the kernel and summability of the conservative derivative. A related coupling observation is that adding an ordinary customer at either endpoint of an initial cut $k$ has the same effect once its two possible discrepancy trajectories have coalesced. It cannot change a stopped tagged pair from $j,j+1$ before that pair meets unless the two cuts are joined in the noncrossing graph. Thus the sum of conservative variations of any bounded functional of a stopped adjacent pair is bounded by a constant in first norm under the product equilibrium. I will seek closure of this estimate under the perturbation.


## 2026-12-12 03:29 UTC

A route to adjacent-tag survival. In the right-moving product tandem the integrated departure heights satisfy a min-plus variational formula over the initial profile. A surviving adjacent cut means that some terminal site has a specified rightmost minimizing initial index. Compare all the terminal sites in the $t^{3/4}\log^{1/4}t$ localization window after reversing time and space in the service clocks. Two auxiliary equilibrium profiles at $z\pm C t^{-1/4}\log^{1/4}t$ then dominate the two sides of the variational comparison. They need the same clocks and independence of the higher-rate profile on the left from the lower-rate profile on the right.

I found an elementary verification of the needed two-class product coupling. Scan sites right to left matching an independent geometric request count of parameter $u$ against a geometric supply of parameter $v>u$. With state the unused requests and output $m$ matched, $k$ unused supply, the unweighted transition matrices are $X_{m,0}(r,s)=\mathbf1_{\{r\le m+s\}}$ and $X_{m,k}(r,s)=\mathbf1_{\{r\le m,\ s=0\}}$ for $k>0$. The hat matrices for the right-moving shared clocks are $X_{m-1,k}$ when $m>0$, zero when $m=0<k$, and $-I$ at $(0,0)$. The two-sided comparison now costs two independent one-sided ballot probabilities. I will verify this and the resulting survival estimate in detail.


## 2026-12-12 03:31 UTC

Author proofs [Lemma 25](two.md) and [Theorem 26](survival.md). The two-class matching does give the independence in the required order, and multiplication of two ballot probabilities gives $\mathbb P(T_j>t)\le C t^{-1/2}\sqrt{\log(2+t)}$. This uses only the service-clock variational formula and the equilibrium localization of Theorem 21. I checked the signs of the two cost comparisons, including the tie convention for the greatest minimizing index.

Next, for a pair initially at a fixed adjacent cut, its stopped observations can be resampled on initial states farther than $m$ away at total error probability $O(m^{-2/3+\epsilon})$. Up to time $m^{4/3-\epsilon}$ a single extra discrepancy from such sites remains separated from both tagged paths outside a superpolynomial tail by (NX3). Changing one unit at a time costs only a polynomial factor after averaging the geometric weights. The survival event is counted only on the original trajectory. This estimate should sum the first-order response of a local collision mark to all independent initial occupancies and leave a bounded remainder for the block variance coefficient.


## 2026-12-12 03:33 UTC · Quota transition

Stopped on parent instruction. Latest author proof [Theorem 27](sums.md) gives a uniform linear response bound for block variances for the solution of (NY2) only. Neither convergence of the Cesàro term of (NZA2) nor nonlinear control follows. The mixed-difference bound in [23](cuts.md) controls one spatial derivative and leaves the original covariance unresolved. The next planned test was to localize changes in potential service clocks in spacetime to estimate visibility of distant cut pairs. The initial-count resampling in 27 does not yet justify this additional localization. Current scope, dependencies and first gaps are in the quota section of [REPORT.md](REPORT.md). No complete theorem or disproof claimed.

