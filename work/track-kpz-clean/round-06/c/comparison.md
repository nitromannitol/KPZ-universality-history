# Round 6 comparison. From the row to the field

I checked [A](../a/proposal.md), [B](../b/proposal.md) and the [assembly](../../manuscript/round-06/lpp.tex) as of December 17, 22:09 UTC, including the signed calculation through the affine input. The paragraph names below refer to that assembly. I also checked [B's audit](../b/audit.md) for the supplied row estimates and consulted [B's arrival variant](../b/prescribed-arrivals.md) for its scope. This comparison covers the bounded argument and the specified signed adaptations. The two additional comparisons for general laws in B's supplements would require separate checks. The conclusions are proved under the inputs indicated and are part of an unverified working draft.

## 1. What is needed from A and B

**Proved implication.** The rate (B6.1) for tests of the whole pinned row, the limiting identity (TR5) after (TR7), the mass formula in (B6.2), and (LC3) suffice for the Brownian argument. We may take $0<\rho\le1/8$ by decreasing it. The short-distance power in (B6.1) multiplies the supremum bound alone. This separation from the Lipschitz error is important. A's identity has the required signs. B's reconstruction estimates the height error at every terminal site simultaneously before pinning at zero. Its observation grid translates with the left terminal. The pin stays fixed.

**Proved checks on A.** To bound twice the covariance of the free score with the tube sum from below, select an optimal path before resampling. At each of its counted visits where the new weight is larger, the independent-copy product of changes is at least the square of that increase. At all other sites the product is nonnegative. Averaging gives $\Phi(Y_z)$ on visits of the fixed old path. On confinement and the raw upper bound for its score, summation and Jensen apply. This works without a lower bound on a density.

The two comparisons before insertion give $T\le CA^2W$ and $A^2\le CW$, hence $W^3\ge cTA^2$ and $W\ge c\sqrt T$. These suffice for the sublevel length and differentiability. The direction squeeze uses the ordering of the contact intervals. Their being singletons is unnecessary there. In the insertion, the two possible preimages of the new site have opposite labels from those needed to use that site. The reverse scale bound then precedes the tilted comparisons.

The shorter age argument in the assembly works. At $U=\lfloor n^{3/4}\rfloor$ the shift $aW_U n/U$ exceeds the widths at $n$ at all three slopes by a factor $cn^{\kappa/4}$. In the two cones for an adjacent pair the input motion is bounded by $C\log n$ off a set of polynomially small probability. All translated optimizers are near optimizers of the original problem since $A_n\ge cn^{1/4}$. Thus the origins are bracketed. Each auxiliary input is independent of the last $n$ layers. Coupling the auxiliary inputs by monotonicity is unnecessary. Restricting the difference of their stationary increments to the good event changes its mean by $O(n^{-6})$. Its mean before restriction is bounded by $CA_U/W_U\le Cn^{-3/16}$. Multiplication by $4U_j$ costs one logarithm there.

In Proposition 4.1 retain $CR^{3/\kappa+3}$ as the bound on the spatial multiplier before concluding the value bound. This follows from the preceding $CzNR^2$ at $z=R$ and the deterministic plane correction. Transferring from a segment of the common path costs another $CR^\theta$, which is covered by $P_0=\lceil12/\kappa\rceil$. This sentence avoids an apparent extra exponent if the already enlarged bound $CR^{P_0}$ is used.

**Proved checks on B.** The changed rule can affect paths outside the box. Using the same option in the old exterior estimates for both ends of the excursion handles this. The ordinary meeting test is used only to bound $A_*$. The restrictions in the refined integral concern weights outside the hidden descendant, including the suffix requirements. Thus the Fubini calculation retains marked mass even where the ordinary refined density vanishes. In the opposite direction, $E_i$ uses a witness with the same finer exterior. The unchanged suffix and the earlier width justify the transfer to every such completion. The two-convolution estimate handles arbitrarily small $g$.

One can use B's deterministic convention $(c_1-m^*,c_2-m^*]$ for the decision interval. On equality the rightmost rule selects the right outlet. The ordinary predecessor lists are ordered and the altered children share a list. Backwards induction shows that this rule chooses the largest possible maximizing ancestor at each cut. For an additive rectangle the largest maximizing entrance is therefore common to all represented exits. This gives the conclusions for every hidden filling. For continuous laws the assembly instead discards endpoint ties by Fubini, which is valid.

For the strict variance inequality the second arm cannot visit the designated arrival on the first arm. Otherwise the selected histories would agree at the marks. Occupation restricts the difference to a translate of that single arrival, and the preceding $j-1$ arrivals have densities above $M$. The factor $2^j4^{1-j}$ is summable. The estimate holds uniformly for each fixed pair of shifts, sufficient for Tonelli. At $a=k^{-(\rho+6\zeta)/2}$ both $k^{-\rho}$ and $k^{6\zeta}a^2$ are $o(a)$ since $6\zeta<\rho$.


## 2. Gaussian comparison in §12

**Proved under the row inputs.** The dyadic smoothing in the assembly improves the rate in [my proposal](proposal.md). The independent-site variant proposed in the comparison has the same final rate with a shorter proof. I would use the latter.

Write $u$ for the last basis vector of the $k+1$ observations, numbered from zero. The $a_i-1$ for $i<k$ are distinct and strictly below $j$ even if $a_{k-1}=j$. Differentiating $(f_k\circ z)(H)$ gives $n^{-1/2} f_{ik}$ at $l=a_i-1$ and $n^{-1/2}f_{kk}$ at $l=j$. The additional pin term is zero since $\sum_{i\le k} f_{ik}=0$. This holds even when the pin occurs among the observations. Along the translation the argument modulo constants is $X_j+tJ_j u/\sqrt n$. Before translation its law modulo constants is $X_{j+1}+hu$, since moving the sites up one in space leaves the increments in law and transfers the negative shift on the earlier sites to the last coordinate with positive sign. Thus, for $w(t)=f(X_{j+1}+thu)$,
$$
 \mathbb E[f(X_{j+1}+hu)-f(X_j)]
 =\mathbb E w'(1)-n^{-1}\sum_{i<k}\mathcal D_{a_i-1,j}(f_{ik}\circ z).
$$
Subtract $\mathbb E[w(1)-w(0)]$ to get the asserted endpoint equality. The corrected main term is positive with weight $t$ inside the integral, including for $d<0$. In replacing the measures, sum $\sum_{i<k}f_{ik}=-f_{kk}$ before changing the last argument. Thus there is only one change costing $CM_3 n^{-3/2}$ in the main term.

**Replacement for smoothing, proved.** Use an even $m\asymp n^{\rho/2}$ and add independent centered Gaussian noise of variance $\sigma^2$ at the $m+1$ observed sites. Complete the future gaps by independent Gaussian increments and apply the original test after subtracting the value at zero. For fixed future increments the unpinned completed list depends affinely on the current observations. Its linear part has exactly one $1$ in each row and all other entries zero. Hence it has supremum operator norm one. Each earlier coordinate moves a singleton. The last moves a final interval. Pinning costs a factor two in the Lipschitz constant.

For the bound $M_2$ one uses only the mixed derivatives $f_{ik}$ with $i<k$. Transfer the earlier singleton derivative to the density of the independent noise and keep the difference in the last coordinate inside the integral. This gives $M_2\le C/\sigma$. For the supremum Lipschitz constant $M_3$ of any second derivative, transfer both derivatives to the density. For two columns $v,w$ of the linear part and a standard Gaussian vector $Z$ the factor is
$$
 \big((v\cdot Z)(w\cdot Z)-v\cdot w\big)/\sigma^2.
$$
Its first absolute moment is at most $2|v|_2|w|_2/\sigma^2\le 2(m+1)/\sigma^2$. A simultaneous change of all observations costs at most twice its supremum norm in the pinned test, proving $M_3\le C m/\sigma^2$. The function $f$ is smooth with finite derivative bounds for each $n$ by convolution and linear growth. The required derivative transfers hold before averaging over the future.

For the dyadic variant one instead uses as $v,w$ the indicators of disjoint-block decompositions of the two directions in the larger space of independent noises. Each has at most $C\log(2m)$ nonzero entries. The same two derivative formulas give the bounds in the assembly.

For each earlier site the sum of $(j-a_i+1)^{-\rho}$ over the steps is at most $Cn^{1-\rho}$. With $\sigma=m^{-1/2}$ the three comparison costs in the independent-site argument are bounded by
$$
 C m^{3/2} n^{-\rho},\qquad C m^3 n^{-7/16},\qquad C m^2 n^{-1/2}.
$$
The second and third are $O(n^{-\rho/4})$ for $\rho\le1/4$. In particular they are absorbed at the available $\rho\le1/8$. The initial duplicated height cancels by translation invariance. The Gaussian completed list gives independent Brownian halves after subtraction at zero. Each new gap starts with the preceding value duplicated and the same future simulation, so the comparisons telescope. For a test of the full row extend the grid to all sites by nearest-grid selection, an operator of supremum norm one. Its normalized reconstruction error in first mean is at most $C r m^{1/r-1/2}$ by summing the order $r=2+\log(2m)$ moment bounds over gaps. Brownian motion obeys the same estimate. Smoothing costs $C\sigma\sqrt{\log(2m)}$ in the independent case or $C\sigma\log(2m)$ for dyadic blocks. Both give the stated rate.

## 3. Curvature and tightness

**Proved under §§1–11 of the assembly.** At $e=d+z/A$ the stationary input is independent of the slab. Its centered output mean is exactly $P_T(z)$. The shell argument gives a second-norm truncation error exponentially small in $\sqrt L$ since $W\asymp A^2$. The test on each truncated row has Lipschitz constant one even when the offsets are arbitrary and only some sites are used. Under Gaussian tilt the discrepancy of consecutive truncated maxima has the same second-norm estimate as under direct addition of the drift. For $[-2L,2L]$ the log density has quadratic term $-2Lz^2/D$. Dividing its differentiated density by the density gives a second norm of order $L^{l/2}$ under the tilted law, sufficient to sum all three derivatives. In particular this version avoids the logarithmic loss in my tilt comparison.

For opposite tilts, maximizing over an unordered pair adds $|z|$ times its separation in the tilt coefficients. Clipping the coefficients decreases this reward. Projection on the clipped direction gives an independent normal with variance $D/(2R)$ bounded above and below locally. Jensen gives $u(0)\le F_T(0)$ before smoothing. The starts with displacement $\pm\lfloor W\rfloor$ relative to zero have uniformly bounded mean loss and positive separation in the tilt coordinates. Thus $u(a)+u(-a)-2u(0)\ge1$ for a fixed large $a$, giving mass at least $1/a$ to $u''$ on $[-a,a]$. This yields the uniform lower bound after convolution.

At the first dyadic $T$ above the threshold, monotonicity and subadditivity bound the overshoot by a fixed factor. Thus $u=xA\asymp A^{-\epsilon/4}$ and the errors at $u,u/2$ are both $O(x^{\epsilon/(4+\epsilon)})$. The common factor $T/A^3$ cancels. Moving the second differences onto smooth compactly supported tests is valid along the one dyadic sequence of increments uniform over the compact slope interval. Integrating twice then gives the classical derivative, so arbitrary increments can be used in the final scale comparison.


**Proved spatial and temporal comparison.** The uniform lower link at durations $a\le h<2a$ only requires nearby positions, separated by $O(1)$ stations from the characteristic. A box of $4a$ steps and width $C_R a^{2/3}$ in stations treats all such links intersecting its central portion, with $O_R((N/a)^{5/3})$ boxes. Dividing the proposed link budget $z(a/N)^{1/4}$ by the natural $(a/N)^{1/3}$ gives $z(N/a)^{1/12}$. The failure bound sums over dyadic $a$. For unbounded weights the same fixed-radius multiplier at bounded $a$ follows directly by bounding the finitely many weights in a box. It is important there to keep the exponential or stretched exponential error in the box estimate.

When deleting a short initial segment from an optimizer, its remainder still has the far endpoint in the prescribed spatial window. Thus the upper estimate for the remainder can be applied before knowing the new endpoint. The lower bound for the whole score forces the deleted segment to score at least a tight negative constant. Its diameter therefore tends to zero uniformly as the relative deleted length does. On events with all tight multipliers bounded the new endpoint lies within an enlarged deterministic window, so the long remainder can be compared spatially with the shortened characteristic pair. Concatenating the short lower trial gives the other direction. Deleting a final segment works with the initial endpoint unchanged. For pairs in a compact set with duration bounded below, first intersect their time intervals, shorten both to this common interval, then use the spatial modulus. This yields equicontinuity in all four variables. For the constant in the penalty after switching from the $\lceil4RN\rceil$ slab to the $N$ units, dependence on $R$ is harmless.

Spatial stationarity and independence at a shared cut are obtained by rounding the cut once for both intervals. Include the tight radii on countably many compact sets in the converging coupling. At a sample of local uniform convergence and finite limiting radii, use the fixed intermediate trials for one inequality and compactness of every maximizing intermediate position for the other. The argument is deterministic after that coupling. It holds at all real cuts and spatial points simultaneously. A half turn costs only a difference of endpoint weights, negligible on any compact set also for the signed exponential case.

**Proved localization.** For the rectangle estimate use the interior links at $2^{-j-3},1-2^{-j-3}$ separately at the two ends of the slab. Each endpoint contributes only $O(2^j)$ possible links at depth $j$. A summable choice of normalized lower errors $C(a+j)2^{-j/3}$ suffices. For each fixed point the outer short link tends to zero almost surely by the pointwise estimate. Applying this first on a dense countable set is sufficient. For the upper bound choose exterior cuts one duration before and after with one fixed point at each exterior cut. In the sheared coordinates the same lower estimate applies to the two exterior rectangles. Fixed-point superadditivity bounds the middle by the outside pair minus these two lower bounds. The shear adds the affine correction $2b(y-x)+b^2(t-s)$ to the shifted score. It preserves the pointwise parabolic bound with no hypothesis about invariance of the law under shear.

The term $C_b e^{-c_b(a+j^2)}$ for a start interval $j$ away uses both the unit-rectangle tail and Brownian oscillation along an interval of length $O(1+|j|)$. The diagonal trial controls the lower side and gives exit exponent two. At finite lattice size the tighter stationary-start estimate already obtained in §3 applies with $h=T$ after moving the pin to the nearest characteristic site. The metric comparison for the full row gives the pinned input and output limits on every compact via interpolation. Restricting to compact starts, passing with an independent input and then removing the restriction gives the stationary law for the entire repinned output.

For independence at a cut, the prescribed left restrictions use only Brownian increments internal to the left half-line, including the changes after subtracting the input height at the terminal. Refresh the right medium in this experiment and independently refresh the left medium in the right experiment. Test agreement in each by the original and refreshed extremal diagonal geodesics. An optimizer with both endpoints to one side is ordered with the appropriate extremal diagonal path by the upper and lower envelopes, also if there are ties. For identical closest rounded stations take the extremal path in the direction of the cut. Lattice rounding can place it a bounded mesh distance closer to the cut, which changes only the constants. The same error applies to every finite list since it concerns just four extremal paths. For the half-line start restriction the sum of the continuum exit bounds over unit terminal intervals is finite, with exponential decay in the clearance. The estimates pass to bounded continuous tests at finite lists, hence to all bounded Borel tests there by regularity, then to the path sigma-fields by increasing finite sets of dense evaluations. All internal Brownian increments, including increments arbitrarily near the cut, may be retained.


## 4. One transition and the joint law

**Proved under properties 1–4.** The drift argument uses empirical means under the output tilt, compared to the input tilt by a bounded expected absolute log-density ratio under the latter. For a bounded test on each length-$l$ block, extending the drift from $[0,nl]$ to the full line only changes the test when one of the two inputs has an optimizer beyond this interval. The exit probability summed over blocks is bounded for fixed $l,t,m$, including the two edge blocks. Stationarity thus gives the identity of the entire drifted increment law. The corrected tail for the mean after completing the square remains uniform even if the center of the starting interval moves by $mt/2$. The additive mean at $nt$ divided by $n$ therefore yields $tm^2/4$.

For the boundary factorization, the added left variable uses input increments through $p-l$ and a change at $p-2l$. The middle triple uses input increments from $p-l$ through $q+l$ and changes on $[p,q]$. The added right variable uses input increments from $q+l$ and a change at $q+2l$. These are exactly the two cuts available from property 4. The middle interval can be arbitrarily long because the associated test is bounded. At $p=q$, the exponential tilt has parameter $z$ on an increment of variance $4l$. The Gaussian term in the derivative of $F_1$ contributes $2lz$, canceling the derivative of the centering. The remaining expectation equals $hz^2$ up to $O(h^\infty)$ by drift $2z$ and localization. For a fixed derivative order $j$, a forward difference step $h^A$ costs $O_j(h^A)$ in truncation, while the localization error divided by $h^{Aj}$ still decays faster than every power. This justifies the formal series for real tilts. Its integrated exponent is $hz^3/3$. The two independent Gaussian extensions cost derivatives $C_k g^{-k/2}$ and leave a Taylor remainder $O_k((l/g)^{k/2})$. The total variation estimates follow for every bounded path test, including noncontinuous ones.

The comparison of random runs is legitimate because each replacement is at the latest remaining deterministic candidate start. At that start, partition by the deterministic possible end of the run. For each pair of ends the preceding record and outgoing increment use only increments through $p-g$ and changes through $p-2g$. The candidate triple begins with increments from $p-g$ and changes at $p$. The indicator of the candidate ending at $q$ is a function of these observations. Integrate the already simulated future in the test against the full deterministic triple. The bound is for an *unconditional* test including the indicator, so no small probability is divided out. When the run is the first, omit its incoming coordinate and output the interior increments relative to the starting value. This convention permits conditioning on the barriers and fixing $z$ while using the same rule in the translated data. A polynomial number of pairs and switches preserves $O(h^\infty)$.

For barrier changes at time $s$, the transpose identity gives the exact increment of $J_S$ with $A=Q_{T-s-h}L$ and $U=-S_s^\top V$. For the local comparison with Brownian increments the density cost in tenth norm is $e^{C\Lambda^{2/3}}=h^{-o(1)}$ and the localization error is $e^{-c_T\Lambda^{4/3}}$ times the covering factors, still $O(h^\infty)$ uniformly over $0\le s\le T$. On the binding event the two sides of a point each give the ordered three-motion cost $C\eta^3$ before that density comparison. For the unit-length ordering estimate with nonzero drifts the Radon–Nikodym factor depends on endpoints only. At zero drift the determinant follows by reflection. Touching without crossing through a positive time interval has probability zero by the strong Markov property at first contact, so the weak ordering event has the same bound. The two outside-row replacements in the determinant cost $O_b(\eta^3)$. Multiplication by the length bound $43\eta$ and the number of cells gives power $(3/10)(1+6\cdot9/10)-3/5=33/25$.

For an observed $X$ cell the omitted margin is $U-X-c$, and for a $Y$ cell it is $Y+c-A$. Each varies by at most $2\eta$. The exterior bounds at $-M$ give initial clearance at least $M/8$ for $|z|\le M/2$ since $X(-M)+c=z$. At a switch the old margin starts in $[8\eta,10\eta]$ on the skipped cell. It remains in $[6\eta,12\eta]$ there and the opposite margin exceeds $27\eta$ since their sum is at least $39\eta$. This proves the test even if only a final skipped cell remains. Integration in $z$ is translation by a random constant with derivative one for each sample, and every feasible shift has $|z|\le M/4$. It is unnecessary to reveal the absolute starting height to the rule.

The support argument works in the weighted space of continuous sublinear functions. The extrema for the decreasing piecewise linear targets lie on a common random compact by the trial at one prescribed site and the linear negative tails of the barriers. The negative right derivative of the limiting positive-part test at zero gives $\max_i(l_i-B(x_i))\le0$ and $\max_j(v_j+S_TB(y_j))<0$, with exactly these weak and strict endpoints. Conditioning the input on shrinking weighted balls is valid because the action on a fixed compact of outputs is continuous on the weighted space for almost every kernel. The same argument after clipping handles any deterministic continuous input with at most linear growth.

**Proved joint-law check.** The stationary pair $(B,T_BA)$ denotes its repinned version. In the reversed walk the probability of a down step or hold is $p$ at every state. Consequently every finite string of earlier transformed increments has the prescribed product law conditionally on the current state. The truncation of the past and the functional central limit theorem pass this independence to the Brownian pair. The identity for $T_bT_af$ follows by expanding at fixed start and using the first visit to $S(u)$ if the running maximum changes. Repinning each path removes its additive constant, so the inverse formula uses only repinned increments. Thus the shared upper profile in (15.3) supplies all required pair marginals even though different low profiles are dependent.

On the event $F$ of variation near an optimizer, use the law of just one such pair and the independent future barrier. A running maximum change within $2g$ of $x$ implies a record there, so the value at $x$ is within $2\eta$ of the maximum on the preceding unit interval. On the left the three ordered motions cost $C\eta^3$ and independently the two on the right cost $C\eta$. After local comparison and the cover, the exponent is $(3/10)(4\cdot9/10)-3/5=12/25$. The event is measurable in the initial data and two exterior slabs. On its complement use equality of the conditional law for the common profile. On $F$ the clipped one-coordinate changes have equal *conditional* expectations since each exterior is fixed. Localization events are charged only after integrating, and are never used as conditioning events. Taylor's remainder costs $\eta^2$ on $F$, giving $27/25>1$. This establishes the law of the score vector jointly with all initial profiles, using bounded smooth tests and bounded measurable multipliers.

At the deterministic targets, $D_i-R$ is decreasing both on and off the clipped spatial interval. The inverse formula therefore returns $D_i$ up to pinning. A perturbation of size $\delta<1/4$ in the weighted norm leaves a positive linear gap in the slopes as $u\to+\infty$, uniformly for these targets. Comparison with $u=x$ gives $|u|\le C_{n,m}(1+|x|)$, so the recovered data depend continuously at the targets. In the two-variable supremum the negative linear term in the terminal target and the quadratic penalty in displacement dominate the logarithmic errors and all sufficiently small weighted perturbations. At the exact targets, the scores for increasing $n$ decrease on a common compact by the penalties at $n=2$. Every limit of maximizing pairs is the prescribed pair. This determines all finite lists of kernel values at one duration. Composition and independence suffice for joint laws across arbitrary finite lists of cuts.


## 5. Brownian reference and sharp scales

**Proved determinant and one-point estimates.** In the determinant of primitives the $i,j$ term at time $t$ has scaling $t^{(i-j)/2}$, canceling in every permutation. Above diagonal a Gaussian derivative absorbs all powers paired to it by cuts between indices. Below diagonal each power is paired separately to an above-diagonal crossing from a smaller index with larger $u_j$. At equal coordinates the derivative in the pushed coordinate is the negative of the preceding row and the corresponding boundary term in Itô's formula vanishes. The common Brownian average adds an independent Gaussian at the terminal point. This excludes atoms at the threshold when passing to the initial condition of the determinant. At zero input the integrals against the $(j-1)$st Gaussian derivatives indeed give $F_{1+i-j}$ by integrating by parts. Symmetrizing produces the squared Vandermonde with normalization fixed by $r\to\infty$. In particular at horizontal length $m$ the score has law $m\lambda_{\max}(H_m)$ and centering in units $m^{1/3}$ gives exactly $m^{2/3}(\lambda_{\max}(H_m)-2)$.

The independence from earlier increments in the reversed walk is used to iterate the exponential law of $E_j$. More explicitly the pair consisting of $E_j$ and the earlier output increments is a function of the preceding earlier increments and the fresh row. By induction these arguments are independent of $E_1,\ldots,E_{j-1}$. Within the pair independence follows from the walk and the independent sum process. Independence from $W_0(X)$ is unnecessary. Differentiating the expectation of $Z_a$ gives a unique maximizing origin for fixed $a$ since the one-sided derivatives are ordered and have equal means. Perturbing on $[0,X]$ for $X>0$ has derivative $(U_a)_+$, giving both displayed variance formulas. For $w=m^{-1/3}$ at the characteristic, the estimate for $A$ gives $A/m^{2/3}\le C+C\sqrt{1+A/m^{2/3}}$. This suffices for spatial bracketing at two nearby slopes. Log-concavity of both one-point tails then follows by marginalization on the ordered chamber, and fixed separated quantiles imply exponential tails by log-secants.

**Proved stopping check.** The first excursion to the right crosses the increasing right wall along a horizontal row. At that point one may split the row horizontally without a random tie rule. The sum of the centered pieces is the full centered score less $n^{-1/3}$ because that row was counted twice. The event of a qualifying prefix to $w_j^+$ is measurable from whole rows through $j$ and the fresh extension uses only rows $j+1,\ldots,2n$. Its length in the horizontal coordinate is $2n-j+1/2$ against $2n-j$ new rows, so its centering discrepancy from the square-root shape in normalized units is bounded by $Cn^{-4/3}$. The two-unit cost is at least $(7r/8)^2/2>r^2/5$. For the high suffix reverse rows and the horizontal direction. The wall becomes $j'-1/2-2n^{2/3}r$ at $j'=n+1-j$. Apply the prefix test to this wall with outer terminal $2n-2n^{2/3}r$, whose remaining horizontal length is again $2n-j'+1/2$. The test concerns any qualifying prefix to that wall, so first crossing is unnecessary in this direction. Reversal also bounds left excursions. At fixed $r$, all thresholds and rounded center errors are uniform before taking the limiting upper probability. Bounded $r$ are absorbed in the constant.

The upper and lower envelopes of subdivision lists preserve the sum of scores. Extremal paths exist by compactness, for example choose a maximizer of the sum of subdivision coordinates among optimizers. Thus the crossing test at a diagonal controls every endpoint pair on one side for the refresh argument. Restricting to compact intermediate positions and then lifting the restriction proves composition at rational cuts. For a change of one in row count, a stationary slope $1/2$ has origin centered at $v-4m$ with mean absolute deviation $Cm^{2/3}$. On the event that the origin at $v$ is left of $u$, the Monge inequality gives the stated bound against $Y(v)-Y(w)$ for all $w\in[u,v]$. The extra row gain is bounded by an exponential of rate $1/2$ in distribution before restricting to that event. Thus the gain in normalized units vanishes in probability. A bounded change of terminal location in raw units is absorbed by the spatial modulus. Apply this to each consecutive slab before composing a finite list. This handles arbitrary rounding of translated or reversed rational cuts.

**Proved sharpness check.** The two one-sided unboundedness statements follow by taking the uniform law in the high and low estimates and using the positive lower bound on the scale at each fixed threshold. The sets passed to the limit are closed half-lines. Finite positive variance follows by exponential tails. The midpoint contradiction uses the independent two half-slabs at the deterministic midpoint, and then an open strict inequality on two compact maxima. In the necessity argument the arrival at each feasible terminal is the score from zero minus the larger of the two predecessor scores. The plane adds a bounded per-step correction. The three scaled grid points approach each other uniformly on the chosen compact set of $cN^{5/3}$ terminals. Consequently the iid maximum of absolute weights there divided by $N^{1/3}$ tends to zero in probability, implying the full vanishing fifth-tail condition by monotonicity. The argument excludes saturation at a finite upper endpoint as stated. It does not imply a tail assumption for convergence of a single fixed pair.


## 6. One lower quantile on the characteristic suffices

The following new reduction replaces all four tests in [the fifth-tail argument, §8](weak-tails.md#8-four-fixed-displacements-suffice-when-the-curvature-is-given) when the pointwise shape expansion is known. It does not use a quantitative estimate on any displaced passage value. We retain the independent input and output convergence only for spatial equicontinuity and identification.

**Proposition, proved under the stated conditions and the identification theorem in [the proposal](proposal.md#4-an-identification-theorem-for-continuous-kernels).** Use the notation of [the fifth-tail argument](weak-tails.md). Thus $S_N=\alpha N^{1/3}$, $W_N=\beta N^{2/3}$, $0<v<1$, $\alpha,\beta>0$, and the raw centered score $R$ subtracts $d$ per unit of displacement and $b$ per step. Write $R_m(y)$ for the maximum at displacement $y$ over $m$ steps, and $c_m$ for the integer nearest $vm$, breaking ties down. Assume (W1) and (W7), namely
$$
 \lim_{x\to\infty}x^5\mathbb P(|\omega|>x)=0,\qquad
 f(v+r)=b+dv+dr-\frac{\alpha}{\beta^2}r^2+o(r^2).
$$
In place of the four tests assume only that for one finite $C$,
$$
 \limsup_{N\to\infty}\mathbb P(R_N(c_N)<-C S_N)\le10^{-4}.
 \tag{C6.1}
$$
Then the segment and lower estimates (W4), (W5) hold. If in addition the unit slab admits independent inputs whose pinned laws and those of their pinned outputs converge marginally to variance-two two-sided Brownian motion locally uniformly, the full fields converge to the directed landscape in these units. In particular ordinary lower tightness at the one central pair suffices in (C6.1). The assumption is sufficient for one fixed velocity with pointwise expansion. No uniformity over neighboring velocities is required.

### 6.1. From one lower quantile to an expected loss

**Free means, proved.** The shape and fixed-pair mean comparison follow by concatenation and the connected-set bound (W10) of [§6 of the earlier argument](weak-tails.md#comparing-one-scale-with-the-shape). This bound applies to $|\omega|$ because (W1) gives a finite third moment. Write $U_m,V_m$ for the maximal centered scores from one site or to one site with the other endpoint free. Their means are superadditive by optimizing successively on independent slabs in the appropriate order. For both means the limiting upper rate is at most zero. Indeed the supporting line from (W7) bounds each fixed-pair mean by zero after centering. Clip $\omega$ to $[-M,M]$. The mean of the maximum over endpoints of each clipped score's positive deviation from its mean is $O_M(\sqrt{m\log(2+m)})$ by bounded differences on the layers and a union over endpoints. The mean absolute error of clipping, uniformly over the same paths, is at most $C(m+1)\|(|\omega|-M)_+\|_3$ by (W10) on connected paths anchored at the fixed site. The error estimate also controls the difference of the means. Send $m$ then $M$ to infinity. Superadditivity now gives $\mathbb E U_m,\mathbb E V_m\le0$ for every $m$. Hence
$$
 \mathbb E U_m^+,\mathbb E V_m^+\le\mathbb E R_m(c_m)^- .
$$

**Absorbing the mean loss, proved.** Increase $C$ to arrange $\mathbb P(R_m(c_m)<-CS_m)\le p=10^{-3}$ at every $m\ge1$ and $C\ge1+(|d|+|b|)/\alpha$. For $m\le N$ put $S=S_N$ and
$$
 A=\max\big(S,\max_{1\le m\le N}\mathbb E R_m(c_m)^-\big).
$$
A prefix from one start scoring at least $CS+8A$ can be extended at its first qualifying cut by a preferred trial in the remaining layers, losing at most $CS$ with conditional probability at least $1-p$. Thus the probability of such a prefix is at most $1/(8(1-p))$. Apply the same test backwards to suffixes to one terminal. For the pair with displacement $c_m$, with probability at least $1-p-2/(8(1-p))>1/2$, an optimizer has every segment scoring strictly above $-s$ where $s=4CS+16A$. This uses the parent lower quantile and subtraction of the two complementary pieces.

Raise the floor to $-S$. This preserves the existence event and every centered step now scores at least $-s$. The band argument of [§2, disjoint witnesses](weak-tails.md#2-short-connections) bounds the probability that the floored score is at most $-2ks$ by $2^{-k}$. Beyond $CS$ it also has the bound $p$. Integrating, its mean negative part is at most
$$
 CS+2s\sum_{k\ge0}\min(p,2^{-k})
 \le CS+2s(10p+2^{-9}).
$$
For the restoration loss choose a floored optimizer by a fixed rule. On each prescribed path its selection increases in the path's original weights with all others fixed, whereas the loss decreases. Sum the product inequality for these opposite monotonicities over paths as in the proof of (W5). Its mean cost is at most $m\,\mathbb E(-S-\omega)_+=o(S)$, uniformly over $m\le N$. The coefficient of $A$ in the integrated bound is at most $32(10p+2^{-9})<1/2$. Taking the maximum proves
$$
 \max_{m\le N}\mathbb E R_m(c_m)^-\le C_0 S_N .
 \tag{C6.2}
$$

**Other pairs, proved.** Put $A=C_0S_N$ with $C_0$ increased to ensure $A\ge S_N+|d|+|b|$. For $m\le N$ and all feasible $y$,
$$
 \mathbb P(R_m(y)\ge-u)\ge r>0
 \quad\Longrightarrow\quad
 \mathbb E R_m(y)^-\le C_1(u/r+A/r^2),\qquad u\ge0 .
 \tag{C6.3}
$$
In fact a prefix scoring at least $(2+8/r)A$ can be extended at its first occurrence by the preferred displacement at loss at most $2A$ with probability at least $1/2$ by (C6.2). The free bound gives probability at most $r/4$. Repeat backwards. The event of having every segment above $-s$ now has probability at least $r/2$ for $s=u+24A/r$. After raising the floor, integrate the band bound $(1-r/2)^k$ at $2ks$ and remove the floor as before. No uniform rate of convergence in (W1) is used.


### 6.2. An affordable interval and a linear penalty

**Upper estimate for the width, proved.** Set $a_N(y)=-\mathbb E R_N(y)$ and $w=\#\{y:a_N(y)\le MA\}$ for a sufficiently large fixed $M$. Monge and translation give convexity on integer displacements. The interval contains $c_N$. Since $a_N(y)\ge N(b+dy/N-f(y/N))$, the expansion (W7) gives $w\le C W_N$. By convexity of the shape deficit its local quadratic lower bound extends to a smaller quadratic lower bound throughout the simplex.

**Capped segment estimate, proved.** In a slab of $N$ steps use the moving coordinate $i-vt$ in stations. Cap the weights from above at $S_N$ and write $\widehat R$ for the resulting score. In a moving interval of width $w$ one has
$$
 \mathbb P\left(\sup_\pi\big\{\widehat R(\pi)/S_N+c\,\operatorname{diam}(\pi)/w\big\}>z\right)
 \le C e^{-cz}\qquad(z\ge1).
 \tag{C6.4}
$$
The supremum uses all segments with a starting point in the interval. The same holds with an ending point prescribed in this way. Diameter here is in moving stations. Lowering the ceiling on the weights strengthens the upper estimate.

Take $D$ a large integer and $H=\epsilon DM$. On uncapped scores test for a segment starting in a moving cell of width $Dw$ with score at least $HA$ or absolute moving displacement at least $Dw$ and score at least $-HA$. The probability can be made at most $10^{-12}$. First, for $w$ consecutive starts and $z\ge4(M+1)$ the probability of a free score above $zA$ in $N$ steps is at most $C/z$. Prepend an independent $N$-step slab whose affordable interval covers the starts. Conditionally on the winning start the entering loss has mean at most $(M+1)A$. Apply Markov twice, using $\mathbb E U_{2N}^+\le2A$ by (C6.2).

Stop at the earliest possible end and extend to the upper cut by a preferred displacement. In the relaxed event ending at that cut stop backwards at the latest possible start and prepend a preferred displacement. Each loses at most $2A$ with probability at least $1/2$ and has moving displacement at most one station. Freshness holds in both directions since the counted layers are disjoint. The probability is bounded by four times that for the relaxed full paths, enlarging the starting cell by two stations on either side and relaxing the thresholds by $4A$ and two stations. The probability of a free score above $HA/2$ there is at most $CD/H$ if $\epsilon D$ is sufficiently large. On the remaining event a large positive displacement can be transferred to the next grid start on the right with mesh $\lfloor Dw/8\rfloor$. Use the preferred trial there with loss at most $HA$, available for all the boundedly many such starts except with probability $C/H$. Switching and subtracting the free upper bound gives a score at least $-4HA$ from a grid start to some terminal at displacement at least $y=c_N+\lfloor Dw/2\rfloor$. Discard $y>N$. If the original path and trial have the same start, the asserted transfer is immediate.


At this grid start let $r$ be the probability of such an end. A preferred trial ending at displacement $y$ has score at least $-2A$ with probability at least $1/2$. Positive association gives intersection probability at least $r/2$. For $r>0$ exclude a free score above $4A/r$ from the latter trial's start, at cost at most $r/4$. Switching then gives $\mathbb P(R_N(y)\ge-(4H+2+4/r)A)\ge r/4$. Hence
$$
 cDMA\le a_N(y)\le C(H/r+1/r^2)A .
$$
Use convexity through the first point outside the interval for the lower bound, and (C6.3) for the upper. Thus $r\le C(\epsilon+(DM)^{-1/2})$. The negative displacement uses the reflected grid and $c_N-\lfloor Dw/2\rfloor$. Choose $\epsilon$ small, then $D$ large, then $M$ large. This proves the test bound for all large $N$.

The test probability bound persists after capping since the test is increasing. Every capped step is at most $2S_N$ for large $N$. Cut the segment at the first score increase $HA$ or absolute moving displacement $Dw$ from the preceding cut. Completed pieces score at most $2HA$ and below $-HA$ unless they pass the test. The unfinished piece scores at most $HA$. With $k$ completed pieces there are at most $2\cdot5^k$ lists of cells and $2^k$ lists of designated passes. Successive stopping at the earliest possible end of each designated test bounds the probability of $k/4$ or more passes by $2\cdot10^k10^{-3k}$. With fewer, the score is bounded by $(1-k/4)HA$. The diameter never exceeds $2(k+1)(Dw+1)$. For sufficiently small fixed $c$, the penalized quantity is bounded by a constant with fewer passes and by $C(k+1)$ in all cases. Summation proves (C6.4). For a prescribed terminal carry out the entire argument backwards, using $V$ in place of $U$ and the reflected displacement. The current earlier cut is uncounted and its arrival is fresh for a backwards extension. This avoids an endpoint error for arbitrarily negative weights.

**Removal of a cap, proved.** Let $u$ be a positive integer at most $C W_N$ and let the ceiling be at least $c_* S_N$ for fixed $c_*>0$. Put consecutive cuts $N$ steps apart. In each slab use boxes of $u$ stations per layer, with origin rounded down along $vt$. Their positive overshoot sums
$$
 Z=\sum_{\text{box}}(\omega-\mathrm{ceiling})_+/S_N
$$
are independent identically distributed. For $j=1,2,3$ each summand has $j$th moment $o(S_N^{-5})$ by (W1) and tail integration. There are at most $C N W_N=O(S_N^5)$ terms per box. Expanding the cube gives $\|Z\|_3=o(1)$. By (W10) there exists $\epsilon_N=o_{\mathbb P}(1)$ such that simultaneously for all $k\ge1$ and paths from zero across $k$ slabs,
$$
 \sum_{\text{path}}\frac{(\omega-\mathrm{ceiling})_+}{S_N}
 \le\epsilon_N\left(k+\sum_{j=1}^k D_j\right),
 \qquad D_j=\operatorname{diam}_j(\pi)/u .
 \tag{C6.5}
$$
The visited boxes, with the initial one added if necessary, are connected for horizontal, vertical and diagonal adjacency since the moving station with rounded origin changes by at most one per step. Their number is at most a constant times the indicated sum. For a single slab and all segments with an endpoint in one prescribed moving cell of width $u$, the same proof gives error at most $\epsilon_N(1+D_1)$. Their visited boxes can be joined to the prescribed cell by at most a fixed number of boxes, accounting for rounding. The law of the bound is uniform over the prescribed cell.


**Lower estimate for the width, proved.** Index the cells of width $u=w$ at the consecutive cuts using the same moving origin. For one slab and two such cells $i,j$, let $Z_{ij}$ be the largest $\widehat R/S_N+\delta D_1$ between them, where $0<2\delta<c$ in (C6.4). A path there has $D_1\ge|i-j|-2$. By (C6.4), for some $\lambda,c_1>0$,
$$
 \mathbb E e^{\lambda Z_{ij}}\le C e^{-c_1|i-j|}.
 \tag{C6.6}
$$
This holds at every starting layer with arbitrary moving intercept. Independence of slabs and summation over cell lists therefore give, with probability tending to one as $k\to\infty$ at fixed $N$,
$$
 \widehat R_{\mathrm{total}}/S_N+\delta\sum_{j=1}^k D_j\le C_2 k
$$
for all paths from zero. The exponential moment of the best penalized total is bounded by the $k$th power of the upper bound on the row sum of (C6.6). Choose $C_2$ larger than its logarithm divided by $\lambda$. By (C6.5), for all sufficiently large $N$ this holds for the true score with $\delta/2$ and $C_2+1$ with probability at least $1/2$ for all sufficiently large $k$. On every path of speed $x$, $\sum_jD_j\ge kN|x-v|/w$.

For a fixed rational speed concatenate independent copies of a block attaining mean per step arbitrarily close to $f(x)$, using multiples of its length and of $N$. The law of large numbers and the event just obtained imply
$$
 \frac{N}{S_N}\big(f(x)-b-dx\big)
 \le C_2+1-\frac{\delta N|x-v|}{2w}.
 \tag{C6.7}
$$
Continuity gives all interior $x$. At $x=v+W_N/N$ the left side tends to $-1$ by the shape expansion. Thus $w\ge c W_N$. This completes both width bounds. The capped estimate (C6.4) now holds in natural widths $u_N=\lceil W_N\rceil$ by a bounded cover. At that width (C6.5) for one slab yields (W4) for the true weights.


### 6.3. The two sides of the characteristic

The width bound by itself allows the affordable interval to extend almost entirely to one side of $c_N$. To get lower tails on the other side we use the shape lower bound again, now with an exponential tilt on the spatial cell increment. In the following proof $u=u_N$ and the cells are indexed using the same rounded moving origin as in §6.2.

**Mean losses near the characteristic, proved.** For each fixed $R\ge1$,
$$
 \sup_{|y-vN|\le R u}\mathbb E R_N(y)^-\le C_R S_N
 \tag{C6.8}
$$
over all feasible integer $y$. Suppose the ratio diverges for some sequence $y_N$ in this range, passing to a fixed sign $\sigma$ of $y_N-c_N$. The case $y_N=c_N$ is excluded by (C6.2). By (C6.3), at each fixed $B$,
$$
 \mathbb P(R_N(y_N)\ge-B S_N)\ \longrightarrow\ 0 .
 \tag{C6.9}
$$
Put $J=\lceil R\rceil+4$. For every start cell $i$, the probability that some full path from this cell to a cell $j$ with $\sigma(j-i)>J$ scores at least $-B S_N$ also tends to zero, uniformly in $i$ and the slab.

To see this, take the extreme station $i_*$ of cell $i$ in direction $\sigma$. Outside an event of arbitrarily small upper limiting probability, the two preferred trials from $i_*$ and $i_*+y_N-c_N$ both score at least $-L S_N$, and all free scores from cell $i$ and from the second trial's start are bounded by $L S_N$, with $L$ fixed large. This uses (C6.2) and (W4). Switch the proposed path first with the preferred trial from $i_*$, obtaining a path from $i_*$ to the far end of score at least $-(B+2L) S_N$. Next switch with the second preferred trial ending at $i_*+y_N$. These switches are valid because the signed distance of the far end from the characteristic through $i_*$ exceeds $(R+1)u$ for large $N$. They give a path from $i_*$ of displacement $y_N$ with score at least $-(B+4L) S_N$. This contradicts (C6.9) outside the arbitrarily small initial error.

Fix small $\lambda,\delta>0$ so that the natural-width version of (C6.6) holds also with both doubled, uniformly for every ceiling at most $S_N$. Write again $Z_{ij}$ for the best full capped score in units $S_N$ plus $\delta$ times the diameter in units $u$. For every fixed $j-i$ with $\sigma(j-i)>J$,
$$
 \mathbb E e^{\lambda Z_{ij}}\to0
$$
uniformly in all cell origins. Indeed the unpenalized maximum tends to $-\infty$ in probability by the last paragraph, and the penalized maximum is bounded above by half the sum of this unpenalized maximum and the maximum with penalty $2\delta$ added. The latter is bounded above in probability, and the exponential variables are uniformly integrable by (C6.6) with doubled parameters.


For any fixed $t>0$ the ceiling can be chosen as a fixed positive fraction of $S_N$ up to rounding so that
$$
 \sup_i\sum_j\mathbb E e^{\lambda Z_{ij}+t\sigma(j-i)}
 \le C_3 e^{tJ}
 \tag{C6.10}
$$
for all sufficiently large $N$ on the sequence, with $C_3$ independent of $t$. The part $\sigma(j-i)\le J$ has this bound by (C6.6). To sum the vanishing part split the slab into $L$ consecutive lengths $m$ differing by at most one, and cap throughout at $S_{\lfloor N/L\rfloor}$. On each piece of length $m$, keep cells of width $u$ at both ends. The natural cell width there is comparable to $L^{-2/3}u$ and the height unit to $L^{-1/3}S_N$. Cover one parent cell by $C L^{2/3}$ natural-width cells. By (C6.4) the score of every such piece is bounded above in units $S_N$ by
$$
 C L^{-1/3} X - c L^{1/3} D,
$$
where $D$ is its diameter in units $u$ and $\mathbb P(X>z)\le C L^{2/3}e^{-cz}$. Constants are independent of large $L$ and then large $N$. Since $D\ge |j'-i'|-2$ on a piece from cell $i'$ to cell $j'$, the exponential moment at $\lambda$ of the best piece score plus $\delta D$ is at most $C_L e^{-c\lambda L^{1/3}|j'-i'|}$ for large $L$. The diameter of the whole segment is at most the sum on its pieces. Sum the products over the $L-1$ intermediate cells, retaining half the decay for the net displacement. Thus
$$
 \mathbb E e^{\lambda Z_{ij}}\le C'_L e^{-c\lambda L^{1/3}|j-i|/2}.
$$
Choose $L$ so that the exponent coefficient exceeds $t+1$. Dominated convergence now makes the sum on $\sigma(j-i)>J$ tend to zero. This proves (C6.10). The constants $C_L,C'_L$ enter only the convergence argument, so $C_3$ is indeed independent of $t$.

Use (C6.10) over $k$ independent slabs as in (C6.7). With probability tending to one as $k\to\infty$ at fixed large $N$, for every path starting at zero and ending in cell $j$,
$$
 \lambda\big(\widehat R_{\mathrm{total}}/S_N+\delta\sum_{r=1}^kD_r\big)
 +t\sigma j\le k\big(\log C_3+1+tJ\big).
$$
Here cell zero contains zero on the first cut. The ceiling is at least $c_L S_N$ for fixed $L$, so (C6.5) restores the true score, absorbing the diameter term and adding at most $\lambda k$ at a probability cost below $1/2$ for large $N$. The limiting cell increment per slab at speed $x$ is $N(x-v)/u$. The same fixed rational block comparison and continuity give
$$
 \frac{N}{S_N}\big(f(x)-b-dx\big)
 \le 1+\frac{\log C_3+1}{\lambda}
    +\frac{t}{\lambda}\left(J-\frac{\sigma N(x-v)}u\right).
$$
Take $x=v+\sigma(J+2)u/N$. The left side tends to $-(J+2)^2$. The right side is smaller than this limit for a sufficiently large fixed $t$, a contradiction. This proves (C6.8).


**Conclusion, proved under the stated hypotheses.** By (C6.8) and Markov each prescribed pair in bounded units scores at least $-C_R S_N$ with probability at least $3/4$. The prefix and suffix argument in (C6.3) gives a positive probability of an optimizing path all of whose segments score above another fixed negative multiple of $S_N$. The floor, band argument and restoration loss tail of [§2](weak-tails.md#2-short-connections) prove (W5) including the term $C_R N^{-2/3}z^{-5}$ at threshold $z$. This establishes (W4) and (W5) under just (W1), (W7) and (C6.1).

With the independent Brownian input and output hypothesis, [§§3–5](weak-tails.md#3-spatial-oscillations-from-one-brownian-input) give tightness and identification up to a deterministic time factor on each convergent subsequence. In those sections (W2) is used only for calibration once (W4) and (W5) are available. The converse calibration in [§6](weak-tails.md#comparing-one-scale-with-the-shape) uses (W7) and any such subsequential identification. It fixes the time factor to one. Therefore the full sequence converges, proving the proposition.

The estimates through (C6.8) actually require only a two-sided pointwise quadratic bound $c r^2\le b+d(v+r)-f(v+r)\le C r^2$ near $r=0$. The first inequality bounds the affordable width above. The second bounds it below by (C6.7) and supplies the contradiction in (C6.10), by increasing the fixed tilt $t$. The exact coefficient is required for the time calibration. This argument supplies neither the shape bounds nor the single lower quantile for all laws with vanishing fifth tails.


## 7. A single invariant row removes the lower quantile

**Theorem, proved under the stated hypotheses and the kernel identification theorem.** Assume (W1) and the pointwise quadratic expansion (W7). Suppose one random row with stationary increments is invariant modulo constants under the ordinary update with independent fresh layers. Suppose its centered increments, divided by $S_N$ on the spatial scale $W_N$ after subtracting the slope $d$, converge locally uniformly in law to two-sided Brownian motion of variance rate two. Then the fields converge to the directed landscape. No moment of the row and no bound on a finite-size quantile of a passage value is assumed.

More generally the same argument works with the independent inputs and outputs of §6 varying with the duration $h$. In addition to their stated Brownian convergence on scale $W_h$, require that for every $M_h\ge W_h$ with $M_h=o(h)$ and each fixed $K$, the oscillations of the input centered at slope $d$ on $[-K M_h,K M_h]$ and of the output centered at slope $d$ on $[vh-K M_h,vh+K M_h]$ be tight after division by $\sqrt{M_h}$. Nearest stations are understood in these intervals. For a single invariant row this follows by applying the assumed convergence with $N$ nearest $(M_h/\beta)^{3/2}$ and translating by stationarity of increments. This additional condition only concerns scales at least as large as the characteristic spatial scale. In either formulation all uses of row tightness in this section are in probability.

### 7.1. Intrinsic scales before the row comparison

**Scales, proved under the shape and tail conditions alone.** In this section redefine $c_m$ to be the first minimizer of $\mathbb E R_m(y)^-$ over feasible integer displacements. Set
$$
 A_T=S_T+\max_{m\le T}\mathbb E R_m(c_m)^-,\qquad
 w_T=\#\{y:a_T(y)\le M A_T\},
$$
with $M$ sufficiently large as in §6.2. Then $A_T$ is nondecreasing and subadditive by concatenating the preferred displacements on independent slabs and using subadditivity of $S_T$. Also $A_T=o(T)$. Indeed for a fixed rational speed choose a block with mean per step arbitrarily close to the shape there. Repeat that block and append a bounded remainder. The score per step of these trials converges in first mean to the corresponding mean per step by the law of large numbers. By taking rational speeds tending to $v$ and using shape continuity the limiting upper bound on $\mathbb E R_m(c_m)^-/m$ is zero. Taking a maximum over $m\le T$ preserves $o(T)$.

The same free-mean argument as in §6.1 gives $\mathbb E U_m^+,\mathbb E V_m^+\le A_T$ for $m\le T$. Formula (C6.3) holds with $A=A_T$. The proof only uses the preferred trials and the floor loss estimate at $S_T$. In particular the constants do not require (C6.1). We claim
$$
 w_T\asymp\sqrt{T A_T},\qquad
 |c_T-vT|\le C w_T .
 \tag{C6.11}
$$
The shape bound gives $w_T+|c_T-vT|\le C\sqrt{TA_T}$. To prove the other direction use the frame $q=c_T/T$. Sums of up to three preferred displacements with total length $T$ belong to the affordable interval by concatenation. Subtracting two such sums with a common remainder, then splitting at $T$ in case of a wrap, shows that $c_l-ql$ has additive defect at most $2w_T$ on residues modulo $T$. Averaging in the second residue gives $|c_l-ql|\le2w_T$ for every $l\le T$.


Apply the proof of (C6.4) with $A_T,w_T$ as the height and spatial units, the frame $q$ and the ceiling $A_T$. The two stopping extensions now relax the displacement by $4w_T$ and enlarge the cell on each side by $2w_T$. All grid comparisons still hold at large $D$, since $D-4-D/8>D/2$. The free bound for $2T$ uses $A_{2T}\le2A_T$. The proof of (C6.5) holds with the new units $A_T,w_T$ and with any ceiling at least a fixed positive fraction of $A_T$, since
$$
 T w_T A_T^{-5}\le C T^{3/2}A_T^{-9/2}\le C'
$$
by the upper estimate for $w_T$ and $A_T\ge S_T$. The shape comparison (C6.7) thus has the form
$$
 \frac{T}{A_T}\big(f(x)-b-dx\big)\le C-cT|x-q|/w_T .
$$
Take the farther from $q$ of $x=v\pm\sqrt{A_T/T}$. Both are interior for large $T$, and the left side remains bounded by the shape expansion. This proves (C6.11). We may now use the segment bound in the frame $v$ since the difference of the two lines on the slab is at most $C w_T$. In particular for true scores and all segments with either endpoint in a prescribed moving interval of width $w_T$, the supremum of
$$
 R(\pi)/A_T+c\,\operatorname{diam}_v(\pi)/w_T
$$
is bounded above in probability uniformly as $T\to\infty$ by the single-slab form of (C6.5). For capped scores with ceiling at most $A_T$ its upper tail is exponentially bounded uniformly in $T$.

### 7.2. A record height and a negative maximum

**A negative event, proved.** Suppose $A_T/S_T$ unbounded. Take record heights tending to infinity with $A_T/S_T\to\infty$. Along them
$$
 A_m/A_T\le(m/T)^{1/3}\quad (m\le T),\qquad
 w_T=o(A_T^2),\qquad W_T=o(w_T),\qquad w_T=o(T).
 \tag{C6.12}
$$
In what follows write $A=A_T$, $w=w_T$. Take $t\le T$ realizing the maximum in the definition of $A_T$. Then $A_t\ge A_T-S_T$ and hence $t/T\to1$. At duration $t$ every feasible pair has mean negative part at least $A/2$. There exists $p_0>0$ such that each has probability at least $p_0$ of scoring at most $-A/4$. In fact if the probability is below $1/2$, the proof of (C6.3) bounds the floored negative part at that pair in second norm by $C A$ using $r=1/2$, $u=A/4$. Restoring the floor costs $o(A)$ in mean, so the floored negative part has mean at least $A/2-o(A)$. Cauchy–Schwarz gives the positive lower bound for exceeding $A/4$ in the floored array and hence in the original one.


Put $u=\lfloor\epsilon T\rfloor$ for small fixed $\epsilon>0$, and $h=t-2u$. Then $h\asymp T$, $A_u/A\le\epsilon^{1/3}$, while $A_u/A\ge1/\lceil T/u\rceil$ by subadditivity. Thus $w_u\ge c_\epsilon w$ by (C6.11). Between any two windows of $w_u$ sites at duration $h$, the best connection scores at most $-A/8$ with probability at least $p_0/2$. Indeed attach each window to a fixed external endpoint across $u$ steps, using only displacements in the affordable interval at $u$. The two attachments to the best middle connection have conditional mean total negative cost at most $2(M+1)A_u$. Take $\epsilon$ small so $16(M+1)\epsilon^{1/3}<p_0/2$. A middle score above $-A/8$ would then give an outer score above $-A/4$ except at cost less than $p_0/2$. Infeasible middle rectangles already satisfy the assertion. For a fixed terminal, the probability that a start farther than $K w$ from its characteristic has score above $-A/8$ is below $1/2$ for fixed large $K$ by the true segment bound. Cover the nearer starts by a bounded number of intervals of width $w_u$. Intersect the decreasing events by positive association. Thus the maximum $V_j$ of the centered score to one terminal $j$ with free start at duration $h$ satisfies
$$
 \mathbb P(V_j\le -A/8)\ge p_1>0 .
 \tag{C6.13}
$$

**Row comparison, proved.** Pin the centered input $Z$ at zero and write $Y$ for its absolute output with the plane subtracted. For $j$ at any fixed multiple of $w$ from $vh$, both the free and input optimizing starts are tight in units $w$ about $j-vh$. For the free value compare the true segment bound with the preferred trial of mean negative cost at most $A$. For the input let $j'=j+\lceil K w\rceil$ and $i'=j'-c_h$. If an optimizer at $j$ starts at $i\ge i'$, Monge and testing this start at $j'$ give
$$
 Y(j')-Y(j)\ge R_{0,h}(i',j')-R_{0,h}(i',j).
$$
Both crossed pairs are feasible by exchange, including at equality. The first term on the right is bounded below in probability in units $A$ by the preferred trial. The second is at most $A(X-cK)$ with $X$ bounded above in probability uniformly over $K$ as $T\to\infty$, by the true segment bound and $|c_h-vh|\le C w$ from (C6.11). The left side is $o_{\mathbb P}(A)$ at each fixed $K$ by the additional row hypothesis and $\sqrt w=o(A)$. Send $T$ then $K$ to infinity and use the reflected inequality for the other side. This proves tightness. On the resulting fixed spatial windows the input also has oscillation $o_{\mathbb P}(A)$. Hence $Y(j)-V_j=o_{\mathbb P}(A)$ at any such sequence of terminals.


For two independent copies of the free maximum their difference is $o_{\mathbb P}(A)$. Indeed in one slab take $j$ nearest $vh$ and $j''=j+\lceil 3K w\rceil$. At fixed $K$ their stationary difference is $o_{\mathbb P}(A)$, hence the same holds for the two free maxima by the preceding comparison. Restrict each free maximum to paths within distance $K w$ of its characteristic. The restricted quantities are independent by disjointness, and the error probabilities tend to zero as $K$ increases after $T$, by the segment bound and the preferred trial. Use these two marginals also to couple the independent unrestricted copies with independent restricted ones. The union bound gives the assertion. In conjunction with (C6.13) it implies
$$
 \mathbb P(V_j>-A/16)\to0,
$$
since the probability of this event times $p_1$ is bounded by the probability of a difference exceeding $A/16$.

For any fixed $B$ all paths across the $h$ steps from $|i|\le Bw$ to $|j-vh|\le Bw$ therefore score at most $-A/32$ with probability tending to one. Indeed $R_{0,h}(i,j)\le Y(j)-Z(i)$ and both row oscillations on these windows are $o_{\mathbb P}(A)$. The single value $Y(j)$ at the central terminal is within $o_{\mathbb P}(A)$ of its free value. By stationarity of the weights the same probability bound applies to any translated pair of windows. The starting and ending windows can be enlarged by any fixed multiple of $w$ before taking $T\to\infty$.

### 7.3. Contradiction with the shape

**Exponential moments at a record, proved.** The preceding negative estimate alone need not control large positive gains on exceptional slabs. The first inequality in (C6.12) supplies the necessary uniform integrability. Fix any large $\lambda>0$. Subdivide the $h$-step slab into a fixed large number $L$ of lengths $m$ differing by at most one. On the whole array cap at $A_{\lfloor h/L\rfloor}$. This is at least $c_L A$ by subadditivity and at most $A_m$ on each of these pieces. By (C6.11) and (C6.12),
$$
 c/L\le A_m/A\le C L^{-1/3},\qquad
 c/L\le w_m/w\le C L^{-2/3}.
$$
Use cells of width $w$ at all cuts in the frame $v$. On each piece, the capped estimate from §7.1 gives for all paths starting in one such cell
$$
 \widehat R_{\mathrm{piece}}/A\le C L^{-1/3}X-cD_{\mathrm{piece}},
 \qquad \mathbb P(X>z)\le C L e^{-cz},
$$
where $X\ge0$, $D_{\mathrm{piece}}$ denotes diameter in units $w$, and the negative coefficient is bounded away from zero since $(A_m/A)(w/w_m)\asymp\sqrt{(T/m)(A_m/A)}\ge c$. The factor $CL$ covers the parent cell by pieces of width $w_m$. This weaker diameter coefficient compared with §6.3 is enough here.


For one slab of $h$ steps let $P_{ij}(\delta)$ be the supremum of $\widehat R/A+\delta D$ over paths between cells $i,j$, where $D$ is diameter in units $w$ on this slab. Choose $\delta_0>0$ smaller than half the preceding negative coefficient. The piece estimate and $D_{\mathrm{piece}}\ge|j'-i'|-2$ for piece endpoints in cells $i',j'$ give, for $L$ large depending on $\lambda$, a bound by $C_L e^{-c\lambda|j'-i'|}$ on the exponential moment at both $\lambda$ and $2\lambda$ of the best piece score plus $\delta_0 D_{\mathrm{piece}}$. Sum products as in §6.3 to get
$$
 \mathbb E e^{p\lambda P_{ij}(\delta_0)}
 \le C_{\lambda,L} e^{-c\lambda |i-j|},\qquad p=1,2 .
 \tag{C6.14}
$$

**Grouping the cells, proved.** Take $\lambda$ large enough for $3e^{-\lambda/32}<1/8$ and fix $L$ as just specified. Group $B$ consecutive cells into a large cell for a fixed integer $B$ chosen next. Write $P^B_{ij}(\delta)$ for the same supremum on the large cells, retaining $w$ in the denominator of the diameter. The contribution to the exponential row sum from $|i-j|\ge2$ is at most
$$
 C_{\lambda,L} B^2\sum_{r\ge2} e^{-c\lambda B(r-1)} ,
$$
by (C6.14), since all pairs of underlying cells there are at least $B(|i-j|-1)$ apart. Take $B$ so this is below $1/8$. On each of the three adjacent or identical cells, $P^B_{ij}(0)\le-1/32$ with probability tending to one by the end of §7.2 and the cap. Uniform integrability follows from the second moment in (C6.14) and the finite union at fixed $B$. All estimates are uniform in the cell origin, by translation and a fixed enlargement for rounding. Hence
$$
 \sup_i\sum_j\mathbb E e^{\lambda P^B_{ij}(0)}\le 1/2
$$
for large record heights. The corresponding sums at $\delta_0$ are at most a finite $C_{\lambda,L,B}$. Convexity of $P^B_{ij}(\delta)$ and Hölder in the combined counting and probability measure show that for a fixed sufficiently small $0<\delta<\delta_0$ the sums are at most $3/4$.


Over $k$ consecutive $h$-step slabs independence and summing over large cells thus bound the exponential moment of the best total capped score in units $A$ plus $\delta$ times the sum of diameters in units $w$ by $(3/4)^k$ at parameter $\lambda$. Choose $c_0>0$ with $e^{2\lambda c_0}3/4<1$. For large $k$ every such penalized path from zero scores at most $-2c_0 k$ with probability tending to one. The overshoot bound (C6.5) in the new units applies since the ceiling is at least $c_L A$, $h\asymp T$ and $hw A^{-5}$ is bounded. Thus at each sufficiently large record height, for every sufficiently large deterministic $k$ the probability that all paths from zero in $kh$ steps score at most $-c_0 k A$ is at least $1/2$. The rational block comparison of (C6.7) forces $f(x)\le b+dx-c_0 A/h$ at every interior speed. At $x=v$ this contradicts the assumed supporting line.

**Conclusion, proved.** The ratios $A_T/S_T$ are bounded. All preferred trials have bounded mean loss in the natural units and $w_T\asymp W_T$ by (C6.11). The capped and true segment estimates and (C6.3) therefore hold at these natural scales. Repeat §6.3 for any sequence of displacements with divergent normalized expected loss. In that proof use the preferred $c_N$ of §7.1 for the two trials. Its discrepancy from $vN$ is at most $C W_N$, so increase $J$ there to $\lceil R+2C\rceil+5$. Choose the sign according to $y_N-c_N$. These are the only changes, since $A_T\asymp S_T$ and the proof of (C6.10) can cap at the natural $S_{\lfloor N/L\rfloor}\le A_{\lfloor N/L\rfloor}$. We obtain (C6.8), hence (C6.1) by Markov for one sufficiently large constant. Section 6 now proves the theorem.

Only two-sided quadratic shape bounds at the single velocity were used to bound the scales. The pointwise expansion with the exact coefficient is used in the final calibration. The theorem leaves open the construction of an invariant row with the required Brownian convergence and proof of quadratic shape at every nonsaturated velocity under (W1).


## 8. Signed changes and scope of the review

**Proved checks on the part of the appendix through the affine input.** For $t<0$ in the first branch of the orientation formula one must have $c_*<0$, hence $B=H$ and $h_*(t)=0$. This is why on $t<0,v\ge0$ both branches give the same expression $-F(t-l)S(z-h_*(t))$. At fixed $t,z$ the second monotonicity therefore permits comparison against the negative part at zero translation. At $t\ge0$ one has $h_*(t)=t$ and $z\ge v$, giving the two displayed bounds on the loss by dropping respectively $S(u)$ or $S(v)$ from the product. On $t<0,v<0$ the second branch is at least $-F(u)$ and also at least $-F(z)$ by keeping the positive part. In the first branch the same bounds follow from $h_*(t)=0$. Thus all losses outside the region requiring zero translation have the stated exponential estimate. For the shifted exponential tail of the averaging measure it suffices that $4\gamma<c$ in that estimate. The atom is paid for separately by taking its coefficient small. The affine-input deficit is monotone by lowering the competitors to the right at fixed remaining deficit and using order for the resulting two output differences. These arguments require absolute summability of the moving-edge integrals, supplied by the fixed-depth path estimate and the strict gap $p-m>0$.

**Conditional changes downstream.** The exact mark measure on the whole real square has total mass $\operatorname{Var}Y$. For each fixed $u$ its integral over $w$ is at most $\mathbb E|Y-Y'|/2$ by the independent-copy square representation in A. The same bound works when integrating one mark over a translated interval at each fixed value of the other mark. For unbounded weights one can integrate the two marks independently of the ordinary array, as in B. When bounding a selected option before the hidden integration, any cap on the marks must enter the definition of a truncated marked measure, with the omitted total mass bounded separately. The step at which a negative bound on one changed arrival is required for a wall trial must use a visible site outside the hidden region. Positive and negative mark tails cannot simply be discarded inside an absolute difference of marginalized densities. A clean implementation uses marks truncated at $C\log P$ on the polynomial age list, and visible absolute step bounds at that same cutoff for the finitely many wall stays. The arbitrary hidden filling may still have unbounded entries. The central score $\mathcal B^*$ in the excursion argument absorbs them and cancels in the relative comparisons. The signed conclusions here concern these modifications and the part of the appendix available at the stated reading time.

