# C1 checkpoint · 2026-12-13 04:25 UTC

**Active goal from Ahmed, 2026-12-12 19:55 UTC.** Resolve, for every i.i.d. vertex-weight law in planar directed last-passage percolation with a finite moment of order above five and top atom mass below the directed percolation threshold $p_c$, at every fixed interior direction, strict concavity of the shape function and the joint Brownian limit, with finite positive diffusivity, of the centered Busemann increments along the two axes under diffusive scaling, as in [92](results/92-full/complete.pdf), or give a counterexample law. Completion requires a complete proof or disproof and my own whole-proof check in results/. Choose my own direction. Keep this checkpoint current. This goal is open.

## Open list

1. **Author checked.** Strict concavity for the entire class, including zero slope and two unbounded tails, is in [149](results/149-strict/proof.md) with [whole-proof check](results/149-strict/whole-proof-check.md). Directional limits are in [117](results/117-limits/proof.md) using the differentiability theorem there.
2. Prove joint convergence of $n^{-1/2}(B(0,\lfloor ns\rfloor e_j)-\lfloor ns\rfloor\mu_j)$, $j=1,2$, to independent Brownian motions with rates $(1-v)D,vD$ and $0<D<\infty$ on $D([0,1],\mathbb R^2)$ at every fixed $v\in(0,1)$. A counterexample to the requested statement would also resolve the goal.
3. Write the complete solution and whole-proof check in results/. The current results are partial for this goal. The earlier one-law task is complete. The original list is preserved below.

**Current statement.** For the entire moment class [115](results/115-tail/proof.md) and [117](results/117-limits/proof.md) give one-edge moments above order four, point-to-point limits for every fixed interior direction using the cited differentiability theorem, and the spatial identity (U2). [148](results/148-variance-log/proof.md) gives the interior ordinary variance bound $Cn/\log(2n)$ and [149](results/149-strict/proof.md) proves strict concavity with $m(d,h)\le C/\log(1/h)$ locally in the slope. [152](results/152-affine-variance/proof.md) and [153](results/153-spread/proof.md) give a uniform lower power for this spread and a power rate of prediction and old input. [156](results/156-young/proof.md) bounds the recent area and the affine variance increments by $C_\alpha T^\alpha$ for each $\alpha>1/(r-1)$. [157](results/157-affine-concentration/proof.md) gives local Hölder orders below $(r-4)/(2r)$ for $f'$, and [158](results/158-stationary-power/proof.md) gives a stationary moment above two at power $\beta>r/(2(r-2))$. [137](results/137-insertion/proof.md) gives the insertion inequality and [138](results/138-bounded-theorem/proof.md) the resulting lower bounds and all requested conclusions for bounded support. [141](results/141-one-moment-theorem/proof.md) gives the result also for the unbounded class (OM3) and conditionally under the two hypotheses in its Theorem 1. The general-law goal is open. Independent review pending.

**First unsupported step.** (ST2) of 158 still has $\beta>1/2$ while (UM1) requires $\beta=1/2$ above order two. Conditionally, near-linear interval tests for ordinary connection scores and comparison of marked measures under finite moments remain open.

**Latest.** [169](results/169-available/proof.md), [whole-proof check](results/169-available/whole-proof-check.md), [manifest](checks/whole-proof-169.sha256). Under (UM1), (AV2) gives travel control with arbitrary polynomial error on the cutoff event, (AV5) ensures the conditional probability of a positive test after retaining the two tails is bounded below on most retained data, and (AV6)–(AV7) give the counts and centered sum.

**Next.** Combine 167–169 for the near-linear interval probabilities. On the upper side require a successful completion with a fixed cutoff in (T1). Continue to comparison and (UM1).

**Earlier completion.** Both objectives in the original BRIEF have author proofs and whole-proof checks. The final standalone uniform paper supersedes the earlier modular versions for the primary result. The independent review is for the supervisor to assign. See also [60](results/60-brownian/brownian.pdf) and [my check](results/60-brownian/whole-proof-check.md) for the sum of two independent exponentials with rates 1 and 4. The stronger exponent in (J1) is separate, as is (B4).

## Original BRIEF open list, completed before the new goal

1. Decide the Brownian Busemann limit for one explicit nonintegrable i.i.d. law with a finite moment above five and top atom mass below directed percolation criticality. Use an interior direction outside every flat edge. A yes requires the stated functional limit in D[0,1] with finite positive diffusivity. A no requires a rigorous failure as specified in the addendum.
2. For the recorded multiscale program, resolve a one-scale missing estimate listed in `inputs/PROGRESS.md`, “The primary goal”. The recorded estimates include one-sided adjacent-block covariance with exponent below 1/4 for nondegeneracy, two-sided adjacent-block decorrelation for diffusivity convergence, or Gordin's condition for the functional limit. Check the direction and integrability conditions for the selected law. Use `R37` and `R38` with the status and limitations in the registry.

**Uniform theorem.** [92, Theorem 1.1](results/92-full/complete.pdf) and [my whole-proof check](results/92-full/whole-proof-check.md) give strict shape concavity and the joint functional limit for i.i.d. uniform $[0,1]$ weights at every fixed interior direction $(v,1-v)$, including $t_*=\min\arg\max_t\{f(t)+(t-1/2)^2\}$ and $1/2$. The centered axis processes $n^{-1/2}(B(0,\lfloor ns\rfloor e_j)-\lfloor ns\rfloor\mu_j)$ converge jointly to independent Brownian motions with rates $(1-v)D,vD$, $f'(v)^2<D<\infty$. Equation (1.6) gives (AD1) for all positive lengths. Independent review pending.

## Recent work and earlier stages

[168](results/168-replacement/proof.md), [whole-proof check](results/168-replacement/whole-proof-check.md), [manifest](checks/whole-proof-168.sha256). Conditional on (UM1), (RP2) controls the change after resampling the moderate weights in one local tube. The upper part uses a secant velocity and a sparse set of retained positive marks. The lower part uses dyadic links and disjoint routes for the short ends. Very short pairs use symmetric swaps. Paths must satisfy (RP1) on subpieces inside the slab.

[167](results/167-sideways/proof.md), [whole-proof check](results/167-sideways/whole-proof-check.md), [manifest](checks/whole-proof-167.sha256). Under (UM1), a spatial translation of the entire central third through a deterministic grid gives the interval seed (SW2), with cutoff on all pieces and side test (SW4). The upper envelope (SW3) uses a power $a\in(1/3,1/2)$ of the starting position. The attempt with a time interface failed at (S7) and is in FAILED.md.

[166](results/166-separation/proof.md), [whole-proof check](results/166-separation/whole-proof-check.md), [manifest](checks/whole-proof-166.sha256). Under (UM1), the disjoint and independent separation assertions of 100 and the alternative-start assertion of 103 hold. The one-sided exchange in limiting kernels uses (SL5) and the simultaneous tube restrictions use equal-transverse-endpoint outer geodesics with (CL1) and (SL2). (GT2) supplies the variation bound and (GT3) the concentration exponent.

[165](results/165-short-links/proof.md), [whole-proof check](results/165-short-links/whole-proof-check.md), [manifest](checks/whole-proof-165.sha256). Conditional on (UM1), (SL2) bounds every short score with a growing diameter penalty and a separately paid largest positive weight. (SL4) gives vanishing maxima on limiting intervals approaching any time strictly from one side. (SL5) is the resulting spatial comparison from the inner side of arbitrary meeting times. It uses short links at tilted velocities and confined nominal paths with costs summed along standard dyadic subdivisions. No joint time continuity of kernel scores is asserted.

[164](results/164-grid-travel/proof.md), [whole-proof check](results/164-grid-travel/whole-proof-check.md), [manifest](checks/whole-proof-164.sha256). Under (UM1), (GT1)–(GT2) bound variation and positive scores across $M$ pieces with failure $O(M^{-2-c})$. After removing large weights the count of strict crossings is exponential. For the rest, the sums of excesses in cells have a moment above four by (PP1) and admit a connected-set estimate by a tree traversal. Together with 163 this gives (GT3), a power upper bound on concentration.

[163](results/163-positive-scores/proof.md), [whole-proof check](results/163-positive-scores/whole-proof-check.md), [manifest](checks/whole-proof-163.sha256). Under (UM1) and finite moments, the confined positive score event of 98 holds. (PG3) compares every excursion outside a moving interval and back with an initial boundary value uniformly over all prefixes. This makes $R$ steps of accumulation at spatial length $RW$ possible, with $A_{RT}=o_R(\sqrt R A)$, using only fixed-cut comparisons for (PG6).

[162](results/162-translated-lists/proof.md), [whole-proof check](results/162-translated-lists/whole-proof-check.md), [manifest](checks/whole-proof-162.sha256). Under (UM1), the two-list mass and interval estimates now hold in the fixed windows of 102 and 107, with coefficient one at all slopes including zero. Divide the seed interval into blocks of translates, expand the product on a dyadic tree and use simultaneous velocity averages from 153 on long blocks. The gap mean remains inside the multiplier until after the list term is replaced.

[161](results/161-conditional-motion/proof.md), [whole-proof check](results/161-conditional-motion/whole-proof-check.md), [manifest](checks/whole-proof-161.sha256). Under (UM1), finite moments now suffice for characteristic and path bounds above order two, a spatial modulus of the kernel at fixed cuts, strict losses, a moment above one of the three disjoint counts and (CM3)–(CM4). For displacements of order $B W$ and scores above $-BD A$ the count costs $BD^2=z^2$ by adding the positive parts of the scores at subdivision scale $A/D$. The failure bound $Cz^{-p}$ with $p>4$ makes the count summable. (CM13)–(CM14) control simultaneous increments for all seeds in a fixed window.

[160](results/160-four-plus/proof.md), [whole-proof check](results/160-four-plus/whole-proof-check.md), [manifest](checks/whole-proof-160.sha256). Conditional on (UM1) of 139 and only the given weight assumptions, the stationary spatial maximum has a diffusive bound at some order above four. At time of order $k/m(d,z/\sqrt k)$ a positive affine deviation of order $z\sqrt k$ costs $C z^{-4-2\alpha}$ by changing the tilt on excursions and keeping the single large weight term at its own scale. The two affine origins of 158 and an absorption with truncated powers give (FM2).

[159](results/159-linear-tail/proof.md), [whole-proof check](results/159-linear-tail/whole-proof-check.md), [manifest](checks/whole-proof-159.sha256). For every pair at distance at most $k$ and $u\ge\max(1,c k)$, the centered Busemann difference exceeds $u$ in absolute value with probability at most $C_{c,\eta}k u^{1-r+\eta}$ uniformly in the target family. Follow a recovering path to its $k$-th horizontal step, use a thin rectangle and resample exceptionally large weights on distant rows.

[158](results/158-stationary-power/proof.md), [whole-proof check](results/158-stationary-power/whole-proof-check.md), [manifest](checks/whole-proof-158.sha256). For each $\beta>r/(2(r-2))$ some $p_1>2$ gives $\|Z_k\|_{p_1}\le C k^\beta$, $q_k\le C k^{2\beta-1}$ uniformly on slope compacts and large clips. Use two affine origins separated beyond the tested length, with the upper one for crossing and the lower one for an independent stationary anchor. The fixed-cutoff weak norm is absorbed uniformly.

[157](results/157-affine-concentration/proof.md), [whole-proof check](results/157-affine-concentration/whole-proof-check.md), [manifest](checks/whole-proof-157.sha256). The slope exponent is now every order below $(r-4)/(2r)$ for $f'$ and the spread exponent any $\nu>2r/(r-4)$. At $D\ge 1+t m(d,h)$, (AC3) bounds the probability of an affine deviation from the plane above $cDh$ by $C(t^\alpha/(Dh^2))^{p/2}$ with $\alpha>1/(r-1)$ and $p>2$.

[156](results/156-young/proof.md), [whole-proof check](results/156-young/whole-proof-check.md), [manifest](checks/whole-proof-156.sha256). For every $\alpha>1/(r-1)$, $q_k^{<T}\le C_\alpha T^\alpha$ and $|V_T^{\rm aff}(k)-V_T^{\rm aff}(k-1)|\le C_\alpha T^\alpha$. The integrated positive gain above the cutoff $B$ costs $C_\eta B^{2-r+\eta}$ at one age via (SE1). The three mixed maxima in (Y7) leave endpoint products. At the stationary older endpoint average the ordinary gradients over the duration and retain the separate extreme input cost.

[155](results/155-selected-edges/proof.md), [whole-proof check](results/155-selected-edges/whole-proof-check.md), [manifest](checks/whole-proof-155.sha256). Integrated over prices within $L$ of any ordinary two-list gap, a selected edge exceeding $u$ costs at most $C_\eta(L+u)u^{1-r+\eta}$ uniformly at all affine ages and in stationarity. The station may depend arbitrarily on price and independent continuation data. This follows by resampling the local certificates of 154, with an explicit charge for the change of the gap.

[154](results/154-slope-control/proof.md), [whole-proof check](results/154-slope-control/whole-proof-check.md), [manifest](checks/whole-proof-154.sha256). Using (SP1), a dyadic prefix Jensen gap controls differences of supporting slopes clipped on a compact. The power is summable across doublings. Thus a straight run of length $K$ in a stationary or affine optimizer forces an ordinary error at a dyadic scale at least $K$, with no distant stationary-height exception.

[153](results/153-spread/proof.md), [whole-proof check](results/153-spread/whole-proof-check.md), [manifest](checks/whole-proof-153.sha256). For the general class $f'$ is locally Hölder of every order below $1/106$, $m(d,h)\ge c_\nu h^\nu$ for each $\nu>106$, and the two one-sided second differences in (OI1) have the corresponding powers. All conclusions of 135 about old input, prediction and covariance are now unconditional. The powers need not give summable errors.

[152](results/152-affine-variance/proof.md), [whole-proof check](results/152-affine-variance/whole-proof-check.md), [manifest](checks/whole-proof-152.sha256). For the full class at compact slopes the affine spatial variance satisfies $|V_t(k)-V_t(k-1)|\le C(1+t)^{13/40}$. The proof cancels the quadratic cutoff cost at the old input, uses a single price boundary in (FV7), controls distant prices by the telescoped gains and compares the two orientations by four maxima. This crosses the $1/3$ threshold of 133.

[151](results/151-affine-edges/proof.md), [whole-proof check](results/151-affine-edges/whole-proof-check.md), [manifest](checks/whole-proof-151.sha256). The one-edge tail $Cu^{1-r+\eta}$ holds uniformly at every affine age as well as in stationarity. For very old input use outer slopes at a single tolerance with large horizontal or vertical mean. For polynomial age use (T7), the affine gap near the axes and the resampled two-column estimate.

[150](results/150-extra-layers/proof.md), [whole-proof check](results/150-extra-layers/whole-proof-check.md), [manifest](checks/whole-proof-150.sha256). At each price in a common ordinary slab, using $n$ extra layers for stations left of the preference boundary gives two nonnegative gains telescoping through all ages. Their integrated sum is $\frac12(V_n^*(k)-V(k)+(n\mu_2+s)^2)$. The negative orientation is bounded by the pure shift with a fresh vertical path. For $n=1$ the positive contribution from local increases at most $B$ costs $C(1+B)$ uniformly in $k$ under the full weight assumptions. The two surviving orientations at shift $-B$ sum to $q_k+O(1+B)$ for fixed $B$.

[149](results/149-strict/proof.md), [whole-proof check](results/149-strict/whole-proof-check.md), [manifest](checks/whole-proof-149.sha256). Strict concavity is proved in the full class, including all high integer two-sided truncations with a common inverse logarithmic modulus for the contact velocity. Jensen on two stationary inputs and (B11) give the deficit floor (SC3). Inserting two independent short connections restricts the new midpoint to a grid of size $O(W/\rho)$, where $W=m(d,h^{1/8})$ and $\rho$ is the distance to the ends at width $w=m(d,h)$. The mean recursion (SC6), (SL1) and (SC3) force $w^2\le CW/\log(1/h)$ when $w\ge 1/\log(1/h)$. No upper diffusive bound is used.

[148](results/148-variance-log/proof.md), [whole-proof check](results/148-variance-log/whole-proof-check.md), [manifest](checks/whole-proof-148.sha256). Ordinary directed passage has variance at most $C n/\log(2n)$ uniformly over directions at distance at least $n^{-\gamma}$ from the two ends, for the whole moment class and large truncations. The proof uses finite initial runs and summable bit changes of the quantile along ordered paths.

[147](results/147-label-crossings/proof.md), [whole-proof check](results/147-label-crossings/whole-proof-check.md), [manifest](checks/whole-proof-147.sha256). Unconditionally, increments between labels are nonnegative conserved masses moving by zero or one. Their first meeting rate for two consecutive bands of length $h$ is $h[b(d-h)+b(d+h)-2b(d)]$ by stationarity of the mixed products. Every ordered pair in a gap of the middle label's stationary ancestors has met. This gives (LC5) and the neighboring weighted means (LC8)–(LC9), without (UM1).

[146](results/146-confined-lower/proof.md), [whole-proof check](results/146-confined-lower/whole-proof-check.md), [manifest](checks/whole-proof-146.sha256). Under (UM1) alone in the original moment class the lower passage cost for all endpoint pairs in two prescribed windows has bounded $r$th moment even in a fixed strip. Its tail in that moment is bounded by a stretched exponential plus $C A_T^{-\tau}$ for any $\tau<r-2$. The outer links use one transverse covering, and the separated interior strips are independent before any union. [Archive through 145](preservation/C1-20261213-0210UTC.tar.gz) verified with 2279 files, SHA-256 f11187229904c4bdb4812f94527ab836f4d884a66ac430b6bf6ac627d0fc7a6a.

[145](results/145-power-passage/proof.md), [whole-proof check](results/145-power-passage/whole-proof-check.md), [manifest](checks/whole-proof-145.sha256). Under (UM1) without exponential tails, the upper weight bound (PP1) has inverse volume $1/(T W)$, and the score plus diameter penalty over arbitrary subpieces has tail power above three. The two-window refinement (PP7) and two tilted crossing paths give the lower estimate (PP3) for every pair of endpoints in prescribed cut windows, and the confinement error (PP4) has power $p/2>1$.

Continuing [144](results/144-relative-occupation/proof.md). Both pathwise and fresh averaged signs for the moving bonus failed, including for a stationary input, as logged in [FAILED](FAILED.md). I am working in parallel on removing (AM1) after (UM1). The route in progress is to use (UM7) on single vertices for upper tails, sharpen the two-window bound and cross tilted paths for lower tails, then use independent interior strips for amplification. No new implication beyond 144 marked yet.

[144](results/144-relative-occupation/proof.md), [whole-proof check](results/144-relative-occupation/whole-proof-check.md), [manifest](checks/whole-proof-144.sha256). A bounded-test deep loop vanishes for every original law without assuming a spread power. (RO2) allows the threshold occupation to cost a factor of the unknown weighted mass itself. The signed time density positive on the large marks has a small coefficient in (RO8), permitting absorption. (RO2) at any small positive exponent gives (UM1).

[143](results/143-ordinary-contacts/proof.md), [whole-proof check](results/143-ordinary-contacts/whole-proof-check.md), [manifest](checks/whole-proof-143.sha256). The expected time and price volume (OC2) in one ordinary array controls the variance mass by (OC3). Fourth-power growth would suffice under the original moment hypothesis. The sharp one-cut length is $2R$. Any later low-deficit cut has a near-optimal connection from a member of every earlier boundary pair by (OC5).

[142](results/142-price-gains/proof.md), [whole-proof check](results/142-price-gains/whole-proof-check.md), [manifest](checks/whole-proof-142.sha256). At each fixed terminal price the spatial area is the sum of nonnegative gains (PG1) from one fresh sample per layer, assigned to the worse candidate at the preference boundary. The all-age formula (PG5) is exact. The deterministic occupation bound fails on an all-zero finite cone.

[141](results/141-one-moment-theorem/proof.md) with [my whole-proof check](results/141-one-moment-theorem/whole-proof-check.md), [manifest](checks/whole-proof-141.sha256). The whole statement holds under an exponential moment and (UM1). In particular it holds for every shifted nonnegative law with submultiplicative survival (OM3) and the top-mass condition. This removes the survival lower bound from 125.

[140](results/140-amplification/proof.md) and [whole-proof check](results/140-amplification/whole-proof-check.md), [manifest](checks/whole-proof-140.sha256). Under (UM1) and exponentially light weights, the full geometry now follows. Tight lower scores at two cuts self-improve by (AM6), then tilted geodesics from a more distant cut control the wandering of all recovering paths. (AM2) gives polynomial growth in every norm.

[139](results/139-one-moment/proof.md), [whole-proof check](results/139-one-moment/whole-proof-check.md), [manifest](checks/whole-proof-139.sha256). A **single** diffusive antidiagonal upper moment above two, locally uniform in slope, suffices for strict concavity, contact doubling and the scale powers. This conditional result allows the original moment assumption above five and includes zero. The direct low-moment crossing summation failed. (UM9) separates the single height from the spatial maximum and caps the crossing witnesses.

[138](results/138-bounded-theorem/proof.md) and [my whole-proof check](results/138-bounded-theorem/whole-proof-check.md) give the full conclusion for **every bounded law** below critical top mass, including zero slope, with $D(0)\ge\mathbb E[((W-b(0))^+)^2]$. For every law of the full moment class (B11) gives two-sided excesses at diffusive scale, and (B10) bounds the variance rate from below in the limit inferior. [Manifest](checks/whole-proof-138.sha256).

[137](results/137-insertion/proof.md) and [my check](results/137-insertion/whole-proof-check.md) give the finite-seed insertion bound (I1) and stationary (I6) for **real weights**, including the full class of 117 for the stationary version. Conditional on the new ordinary array the mapped path uses a fresh weight at its unique change of preferred list. For smooth tests (I9) gives the limiting coefficient $\mathbb E[((W+s)^+)^2]$, strictly positive at $s=-b(0)$. [Manifest](checks/whole-proof-137.sha256).

[136](results/136-reversed-time/proof.md) with [my check](results/136-reversed-time/whole-proof-check.md) proves the shape and Brownian conclusions in all directions for **all subcritical two-point laws**, and for every bounded subcritical lattice law whose maximum unit shape lies strictly between successive lattice points $l,u$. It gives $D(0)\ge 2(u-b(0))(b(0)-l)$. The new reversed time ordering has an exact area of one sign for real weights. Signed averaging of three shifts in unit squares gives the needed negative second moment on this lattice class. [Manifest](checks/whole-proof-136.sha256).

[135](results/135-old-input/proof.md) with [my check](results/135-old-input/whole-proof-check.md) proves $q_k^{\ge T}\le C k T^{-\kappa}$, predictive decay and polynomial point covariance decay at every label for $r>6$, also under (OI1) at a single label for $r>5$. The initial motion is averaged over two stationary update chains. [Manifest](checks/whole-proof-135.sha256).

[134](results/134-ordinary/proof.md) and [my check](results/134-ordinary/whole-proof-check.md) prove a square-wide ordinary passage error of order $\sqrt{n\log n}$ in every $p$-norm below $r$. The stationary first-norm estimate (SQ2) improves on linear growth by a power at almost every direction, and uniformly in every interior compact set for $r>6$. [Manifest](checks/whole-proof-134.sha256).

[133](results/133-affine/proof.md) with [my check](results/133-affine/whole-proof-check.md) bounds the first norms of affine heights about shape, and of all maximizing displacements, in terms of the spread of contacts. For $r>6$ the derivative of the shape is locally Hölder for every positive exponent $<(r-6)/(2(r+2))$, uniformly in truncations. [Manifest](checks/whole-proof-133.sha256).

[132](results/132-finite-depth/proof.md) with [my check](results/132-finite-depth/whole-proof-check.md) uses the one-age count in [131](results/131-large-marks/proof.md) in a closed comparison of two time motions and one spatial shift. For all laws the spatial mass through depth $t$ is at most $Ct^{2/r}$ independently of separation. From affine data the variance over length $k$ is at most $C k(1+t)^{2/r}$. [Manifest](checks/whole-proof-132.sha256).

[131](results/131-large-marks/proof.md) with [my check](results/131-large-marks/whole-proof-check.md) gives a uniform single-age large-mark bound by ordering the ranges of successful terminal differences. At size $R$ the contribution through ages $R^{3+\beta}$ is $O(R^{5+\beta-r})$ for any $0\le\beta<r-5$. [Manifest](checks/whole-proof-131.sha256).

[FAILED.md](FAILED.md) now contains 209 entries including the recovered attempts. The local links check passed. [130](results/130-three-shifts/proof.md) and [my check](results/130-three-shifts/whole-proof-check.md) remain the latest proof for the two-point law.

[130](results/130-three-shifts/proof.md) with [my check](results/130-three-shifts/whole-proof-check.md) gives strict curvature and the joint Brownian theorem including zero for two-point weights whenever $\max f_{0,1}<2\theta$, with upper probability $\theta<p_c$. This includes $\theta=1/2$ and the interval (T23). It uses (T25)–(T28) with three affine shifts and [129 §1](results/129-two-point/proof.md). [Manifest](checks/whole-proof-130.sha256).

[129](results/129-two-point/proof.md) with [my whole-proof check](results/129-two-point/whole-proof-check.md) proves the joint Brownian theorem and strictly signed Hölder curvature for **all** interior directions for a two-point law with $1/2<\theta<p_c$. Its §1 gives three sufficient ordinary estimates for bounded laws. [Manifest](checks/whole-proof-129.sha256).

[128](results/128-double/proof.md) with [check](results/128-double/whole-proof-check.md) gives the stationary and finite single-seed interval estimates including zero with ordinary coefficient one, for $1/2<\theta<p_c$. Per Ahmed, enter each failed approach or claim immediately in [FAILED.md](FAILED.md) as well as keeping the [log](log.md) current.

[127](results/127-accumulation/proof.md) and [check](results/127-accumulation/whole-proof-check.md) obtain the positive scores of 98 from (P17), with a square-root loss in the span. This applies to all labels for $1/2<\theta<p_c$ by (T13)–(T18).

[126](results/126-time/proof.md) and [check](results/126-time/whole-proof-check.md) give a second signed area formula (T13)–(T14) and a positive asymptotic variance floor through zero for two-point laws with $1/2\le\theta<p_c$. For $1/2<\theta<p_c$ (T16) gives both tails, strict concavity and geometry also through zero.

[124](results/124-increase/proof.md) with [check](results/124-increase/whole-proof-check.md) permits a bounded random increase in the peak test. [125](results/125-all-slopes/proof.md) with [whole-proof check](results/125-all-slopes/whole-proof-check.md) gives strict concavity, $f''<0$ locally Hölder and the joint Brownian theorem at **all** interior directions under the explicit condition (W1) or the more general (P6) and (P14). This includes bounded independent additions to exponential or geometric weights. [121](results/121-lift/proof.md) gives a positive variance floor also for Pareto weights.

[122](results/122-boundary/proof.md) and [check](results/122-boundary/whole-proof-check.md) prove the peak bound (P8) at all labels under (P6)–(P7). [123](results/123-seedlift/proof.md) and [check](results/123-seedlift/whole-proof-check.md) give strict concavity, (G1)–(G9), and both ordinary and displaced list estimates at all labels under (P6) and (L1), including the single-seed estimate averaged over seed locations.

[121](results/121-lift/proof.md) with [check](results/121-lift/whole-proof-check.md) proves the finite signed cancellation (L6)–(L7) for all laws. Under $S(y-B)\le C S(y)$ for the upper tail, (L2)–(L3) give a new convex lower comparison, $V(k)-V(k-1)\ge d^2+c$ and two first-moment tails at scale $\sqrt k$, including $d=0$ and Pareto weights.

[120](results/120-cones/proof.md) and [check](results/120-cones/whole-proof-check.md) give conditional interval and two-tail estimates for separated small terminal sets with independent offsets. The universal stationary lower bounds are $V(k)\ge c\log(2+k)$ and expected centered maximum at least $c\log n$ on $n$ consecutive stations, including at zero slope.

[118](results/118-convex/proof.md) and [check](results/118-convex/whole-proof-check.md) give the reverse signed gamma convex comparison on the antidiagonal for the full class. [119](results/119-cutoffs/proof.md) and [check](results/119-cutoffs/whole-proof-check.md) give the Brownian and curvature conclusions off zero for unbounded laws with (H4), and conditionally under (H1).

[117](results/117-limits/proof.md) and [my check](results/117-limits/whole-proof-check.md) give (U1)–(U3) for the full class using [JRS, Theorem 2.1](sources/2611.33433v1.pdf). The signed identity passes to the real-weight model with no mass escaping to infinite age at fixed separation.

[116](results/116-drift/proof.md) and [my check](results/116-drift/whole-proof-check.md) show $C^{2,\eta}$ with $f''<0$, $b''>0$, $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$ for bounded laws locally away from zero slope. [115](results/115-tail/proof.md) covers one-edge moments for arbitrary two-sided weights with a finite moment above five.

[115](results/115-tail/proof.md) and [check](results/115-tail/whole-proof-check.md) give (T1) for the full moment class on every compact set of labels, uniformly over all high truncations and in subsequential stationary limits. In particular the edge moments extend above order four.

[114](results/114-oblique/proof.md) and [my whole-proof check](results/114-oblique/whole-proof-check.md) give (B5)–(B6) for bounded laws at every nonzero slope. [Hashes](checks/whole-proof-114.sha256).

[112](results/112-overlap/proof.md), [check](results/112-overlap/whole-proof-check.md), [113](results/113-comparison/proof.md) and [check](results/113-comparison/whole-proof-check.md) prove the overlap (O1) and full measure comparison (C4) for every bounded law below critical top mass, uniformly on compact nonzero difference labels.

[110](results/110-tests/proof.md), [check](results/110-tests/whole-proof-check.md), [111](results/111-frequency/proof.md) and [check](results/111-frequency/whole-proof-check.md) give the upper estimates and the usable gaps with power exceptions. For the ordinary law (F1) holds at most levels. Both experiments avoid the logarithmic cap on passing levels.

[109](results/109-brackets/proof.md), [check](results/109-brackets/whole-proof-check.md) prove (R1), an ordinary lower estimate strictly inside a sufficiently wide old bracket for either experiment, and the shared prefix construction for ties.

[107](results/107-age/proof.md), [check](results/107-age/whole-proof-check.md) give the natural scale for both ages. [108](results/108-slacks/proof.md), [check](results/108-slacks/whole-proof-check.md) bound the logarithmic depths summed over strict slack changes, also on selected subsequences.

[106](results/106-connections/proof.md) and [check](results/106-connections/whole-proof-check.md) give fixed-exterior two-route interval tests with exponent arbitrarily close to one, simultaneous upper penalties and a conditional upper bound on the separated tubes.

[105](results/105-probabilities/proof.md) and [check](results/105-probabilities/whole-proof-check.md) give upper and lower interval probabilities with exponents arbitrarily close to one, uniformly to a negative power of the duration in normalized units. The lower probability retains (L2) for all path pieces.

[103](results/103-starts/proof.md), [check](results/103-starts/whole-proof-check.md) supply admissible starts. [104](results/104-reports/proof.md), [check](results/104-reports/whole-proof-check.md) establish the upper bounds (E2)–(E3) on passing densities at fixed exteriors, with tests simultaneously frequent for the selected meetings and sources.

[102](results/102-seeds/proof.md) and [check](results/102-seeds/whole-proof-check.md) bound the displaced mass and the small interval test in a finite slab averaged over single starting sites. The boundary term telescopes using monotonicity in the seed.

[101](results/101-cut/proof.md) and [check](results/101-cut/whole-proof-check.md) give a fixed-cut concentration inequality for both measures for separated lists. The displaced term has a linear interval bound at zero slope.

[100](results/100-separation/proof.md) and [check](results/100-separation/whole-proof-check.md) establish the disjoint path separation estimate and finite list of disjoint tubes from the power bound (S1), with the bounded-law and nonzero-slope restrictions.

[99](results/99-intervals/proof.md) and [check](results/99-intervals/whole-proof-check.md) give (S1)–(S2), upper and lower powers for interval probabilities with arbitrary independent offsets. The normalized width is fixed first.

[97](results/97-peaks/proof.md) and [check](results/97-peaks/whole-proof-check.md) give near-maximum localization for arbitrary independent offsets. [98](results/98-gains/proof.md) and [check](results/98-gains/whole-proof-check.md) force arbitrarily high fixed positive scores on whole windows by comparing spatial maxima. These use bounded laws below criticality and compact slopes away from zero.

[96](results/96-geometry/proof.md) and [my check](results/96-geometry/whole-proof-check.md) prove (G1)–(G11) for bounded laws off zero slope, with simultaneous score estimates and meeting probability bounds at every large duration.

[95](results/95-doubling/proof.md) and [my check](results/95-doubling/whole-proof-check.md) prove doubling of the variation of the contact direction away from zero slope, including for atomic bounded laws. No nonhorizontal facet is possible. Together with 93 and 94 this gives tightness and a positive lower bound on the limiting inferior variance per step for every interior direction with $f'(v)\ne0$ for these laws.

[94](results/94-rectangles/proof.md) and [my check](results/94-rectangles/whole-proof-check.md) extend the exact antidiagonal identity and tightness to arbitrary bounded laws below criticality and give $\liminf V_j(n)/n\ge a_jd^2$, $a_1=1-v,a_2=v$, at every singleton contact. The lower bound is positive off zero slope, covering uncountably many directions for each such law.

[93](results/93-bounded/proof.md) and [my check](results/93-bounded/whole-proof-check.md) give the shifted gamma comparison, nearby-slope moment estimates and $C^{1,1/2}$ shape regularity for all bounded laws with strictly subcritical top mass, including atoms. The [19:22 snapshot](preservation/C1-20261212-1922UTC.tar.gz) preserves the completed uniform paper.

The [complete article](results/92-full/complete.pdf), [whole-proof check](results/92-full/whole-proof-check.md) and [source and audit package](results/92-full-20261212-1922UTC.zip) are ready for independent review. I inspected all 95 rendered pages. The [package test](checks/package92.py) verified all 57 files and a byte-identical clean rebuild.

**Sharper questions at the original law.** None identified for [92](results/92-full/complete.pdf) or for the primary statements in [60](results/60-brownian/brownian.pdf), [62](results/62-adjacent/proof.md), [74](results/74-uniform/proof.md), [78](results/78-uniform/uniform.pdf) or [81](results/81-diagonal/proof.md). At $v=t_*$ with $S_m=B(0,me_1)-m\mu_1$ the separate sharper question is (B4), to prove for one $A<\infty$, $0\le\gamma<1/4$ that $\operatorname{Cov}(S_m,S_{m+n}-S_m)\ge-A(m+n)^\gamma$ for *every* $m,n\ge1$. (AD1) gives a two-sided power $1-\eta'$ with no such small exponent. See R37 §§1, 9 and handoff, R38 and [the primary goal](inputs/PROGRESS.md). Their full independent reviews are incomplete.

[Standalone uniform paper](results/92-full/complete.pdf) and [my whole-proof check](results/92-full/whole-proof-check.md) written. I found no unsupported step. [Verification](checks/verify92.py) passes, with identical builds in two clean directories. Source and audit links are internal to the package. Independent review pending.

[92](results/92-full/STATUS.md) passes my combined check of the 30 sections, including the positivity step and the hypotheses of (13.1). See [19 detailed checks](results/92-full/audit/). Added the outline guide and projection figure. The 95-page integration and whole-proof check are being finalized, with independent review pending.

All 30 sections of the [92 draft](results/92-full/STATUS.md) have [19 new local checks](results/92-full/audit/). Clarified the large-height threshold for each prescribed loss in (10.5). No gap identified in these checks. Overall composition and verdict pending.

The [92 draft](results/92-full/STATUS.md) has fresh [checks](results/92-full/audit/) through §9 and for §§13–30 against their stated inputs. The logarithmic lower bound is sufficient through the conditional covariance estimate at (9.16). §§10–12 and the overall verdict are pending.

In the [92 draft](results/92-full/STATUS.md) my new [checks](results/92-full/audit/) now cover §§1–5 and §§13–30 against their stated inputs. (4.9) makes the enlarged budgets explicit and (5.7) is outside the temporary comparison assumption. §§6–12 and the overall verdict are pending.

In the [92 draft](results/92-full/STATUS.md), I rechecked §§13–30 as implications against their stated inputs in [ten new records](results/92-full/audit/). The large-scale quantifier in (15.3) is now explicit. §§1–12 and the overall verdict are pending.

The complete draft of [92](results/92-full/STATUS.md) is under whole-proof check. I checked §§21–30 against their stated inputs in [these five records](results/92-full/audit/). Earlier sections of this integration still need checking.

[92](results/92-full/STATUS.md) complete first draft compiles to 95 pages, all 30 sections with 321 unique labels and 1,061 defined references. Pending full author check.

Draft compiled through §20. The new §§16.2–3 use all small shifts simultaneously and avoid assuming the sought positive variance. The article remains staged, pending whole-proof check.

The integrated article compiles through §10 including conditional covariance and both signs of the passage estimates at records. Staged for the whole-proof check. The [17:58 snapshot](preservation/C1-20261212-1758UTC.tar.gz) covers the preceding 1,866 files.

The standalone article [92](results/92-full/STATUS.md) is staged through §8. The [17:42 snapshot](preservation/C1-20261212-1742UTC.tar.gz) covers 1,814 files through 91.

[91](results/91-view/proof.md) and [my check](results/91-view/whole-proof-check.md) give total variation convergence of weights, local heights, parent choices and marked paths at both ordinary meetings and unweighted successful sources. See (VW3) for the joint comparison to the exterior reports. The [17:17 snapshot](preservation/C1-20261212-1717UTC.tar.gz) covers 1,805 files through 90.

[90](results/90-insertion/proof.md) and [my check](results/90-insertion/whole-proof-check.md) give total variation convergence of weights viewed from a meeting, a strict upper bound for each axis variance increment, and matching orders $1/k$ for the two horizontal counts. The [17:10 snapshot](preservation/C1-20261212-1710UTC.tar.gz) covers 1,796 files through 89.

[89](results/89-split/proof.md) and [my check](results/89-split/whole-proof-check.md) give the strict excess $D(d)-d^2\ge c$ on compact slope intervals, interval formulas, and the exact imbalance (SP5) for (B4). The [scalar example](results/89-split/scalar-test.md) rules out a proof from just the two positive interval formulas and those rates.

[88](results/88-variation/proof.md) and [my check](results/88-variation/whole-proof-check.md) give total variation linear in the initial error with a stretched exponential remainder and the sharp power $\sqrt{n/g}$ up to logarithms in (VT9) for the central box versus linked exterior data.

[87](results/87-exterior/proof.md) and [my check](results/87-exterior/whole-proof-check.md) handle simultaneous observation of both infinite exterior regions when the observed data include cross differences. The predictor in (EX2) is sharp up to logarithms by (EX5).

[Periodic test](checks/static-cov/analysis.md) and [reproducible check](checks/static-cov/verify.py) complete. Numerical evidence only. The example in the 16:05 log rules out deriving (B4) from the decay bounds of 85 alone.

[86](results/86-corner/proof.md) and [my check](results/86-corner/whole-proof-check.md) give the explicit corner correction (CV3) with a vanishing uniform error. It is within the required power for $n\le m^{3/4}$. The corrected corner sign in (CV10) remains open.

[85](results/85-current/proof.md) and [my check](results/85-current/whole-proof-check.md) give a summable first absolute covariance moment for the characteristic current at $t_*$. The horizontal (B4) remains separate.

[84](results/84-prediction/proof.md) and [my check](results/84-prediction/whole-proof-check.md) give total variation for a full ray and a separated block and the summable projective estimate (PR3), with arbitrary functions of the past allowed. The exponent in (PR2) is below $1/2$, with no claim it is below $1/3$.

[83](results/83-smoothing/proof.md) and [my check](results/83-smoothing/whole-proof-check.md) give total variation for the exact late output of a fresh strip under deterministic changes of its input, on the scale needed after (SA1).

[82](results/82-approximation/proof.md) and [my whole-proof check](results/82-approximation/whole-proof-check.md) give an almost sure and mean strong approximation with power saving on the two axes and the antidiagonal, at each fixed slope.

[80](results/80-contraction/proof.md) gives a uniform logarithmic lower bound by contraction. [81, (Z6)](results/81-diagonal/proof.md) gives a power rate, hence a positive limiting variance. [Suna diagnostic](checks/suna-profile/analysis.md) numerical only.

[80](results/80-contraction/proof.md) and [my check](results/80-contraction/whole-proof-check.md) give $\Delta V(k)\ge c/\log^8(2+k)$ on the antidiagonal uniformly through zero slope by local contraction. [79](results/79-endpoints/proof.md) connects to the [Suna endpoint profiles](checks/suna-profile/analysis.md) in the stated window range only.

[79](results/79-endpoints/proof.md) and [my check](results/79-endpoints/whole-proof-check.md) give the finite endpoint comparison and an antidiagonal local Brownian limit for $d\ne0$. No Suna point data enter the mathematical proof.

[79, Theorem 1 and Corollary 2](results/79-endpoints/proof.md) drafted with a uniform lower bound of order $\sqrt T$ on the comparison scale through zero slope. The fixed-row argument strengthens the comparison proposed at 14:15. The [14:37 archive](preservation/C1-20261212-1437UTC.tar.gz) verifies all 1,702 files through the 78 package.

[78, Theorem 1.1](results/78-uniform/uniform.pdf) and [my complete whole-proof check](results/78-uniform/whole-proof-check.md) give the uniform-weight theorem at all $d\ne0$ including $t_*$ by 25. The [source package](results/78-uniform-20261212-1437UTC.zip) rebuilt from scratch with the same 75-page text, no warnings and all 45 files verified. Independent review pending.

My [integrated verification](results/78-uniform/whole-proof-check.md) now covers §§1–12. The Gaussian deduction in §9 uses (9.1). Its proof is the remaining part of the verification. The [14:22 archive](preservation/C1-20261212-1422UTC.tar.gz) includes 1,698 files verified by SHA-256.

The integrated verification covers §§1–5, including the upper comparison before any lower variance input and the point-to-point identification without assuming strict concavity.

Read Ahmed’s Suna addition. [Numerical diagnostic](checks/suna-profile/analysis.md) of 198,656 endpoint profiles in 64 chunks with [all errors](checks/suna-profile/profiles.csv) using read-only SSH. No stationary covariance conclusion. The integrated verification is under way.

[78](results/78-uniform/uniform.pdf) now includes §26 and the proof of Proposition 9.1. [Local check](results/78-uniform/audit/12-martingale.md). The 75 pages compile cleanly and were visually inspected. The [verified archive through §25](preservation/C1-20261212-1406UTC.tar.gz) includes 1,687 files. Whole-proof check of the integrated version in progress.

[78 §§21–25](results/78-uniform/STATUS.md) with [upper density check](results/78-uniform/audit/10-upper.md) and [overlap check](results/78-uniform/audit/11-overlap.md) give Proposition 25.1. Section 22.1 makes explicit the enlargement in the use of 70 in 72. See [corrections](results/78-uniform/corrections-2026-12-12.txt).

[78 §§18–20](results/78-uniform/STATUS.md) and [check](results/78-uniform/audit/09-observations.md) give the two observation laws, regularity tests at most levels, and exterior controls. The ordinary continuation bound now has exponent $1/2$ in the box radius.

[78 §17](results/78-uniform/tex/arms.tex) and [check](results/78-uniform/audit/08-arms.md) give simultaneous control of the paths at most dyadic scales about the ordinary or displaced center, with the cost of the sum over sources included.

Sections 15–16 in [78](results/78-uniform/STATUS.md) supply prescribed scores on the two routes and the ordinary forced meeting. [Check](results/78-uniform/audit/07-routes.md). The integration still needs the tilted path bounds and the report argument, with Proposition 9.1 as its target.

[78](results/78-uniform/STATUS.md) through §§13–14, with [check of separation](results/78-uniform/audit/06-separation.md). The separation estimate holds at all sufficiently large heights with a uniform error that can be made arbitrarily small. No rate from that step alone. The [13:36 snapshot](preservation/C1-20261212-1336UTC.tar.gz) includes all files through §12, verified 1,633 files.

The [integrated proof](results/78-uniform/STATUS.md) is now through §12. The [process check](results/78-uniform/audit/04-process.md) is conditional on Proposition 9.1 in this draft. The [layer check](results/78-uniform/audit/05-kernel.md) covers the ordinary score, density and disjoint count estimates at every height. The modular 74/76 conclusions remain available.

[78](results/78-uniform/STATUS.md) through §8 now gives the all-height cost and width comparisons and growth powers away from zero slope, with [check](results/78-uniform/audit/03-translation.md) including the correction in Corollary 6.2. It does not need a curvature assumption or a selection of record heights. The remaining task in this integration is the large-distance comparison of the displaced measure and the process argument.

The [working integration](results/78-uniform/STATUS.md) has direct construction, upper scale, shape derivative bound and identification through §5. Checks [1](results/78-uniform/audit/01-start.md), [2](results/78-uniform/audit/02-scales.md). In particular it uses the gamma bound of 77 before identifying any point-to-point field. The full proof in 78 is in progress. Use 74,76 and 77 for the current conclusions.

[77](results/77-row/proof.md) and [my check](results/77-row/whole-proof-check.md) give gamma convex domination for block sums, (R17) for their first variance differences on each axis, and (R19) with shape derivative exponent $1/2$ on every compact set of interior directions, including at zero slope. The finite evolution needs no point-to-point identification as input. At stationarity (B4) is exactly (R20).

[76](results/76-directions/proof.md) and [my check](results/76-directions/whole-proof-check.md) extend the uniform-law theorem to every nonzero slope $d=f'(v)$, each with unique contact, without assuming a curvature exponent. The unique maximizer of $f(v)-v$ gives $D(1)\ge1$. This extension uses no numerical certificate. Zero slope remains outside its scope.

[75](results/75-correlations/proof.md) and [my check](results/75-correlations/whole-proof-check.md) give $O(R^{-1-\theta})$ pointwise decay off the characteristic and summed absolute bounds for disjoint blocks on every deterministic down-right path. The bound uses the shorter length and gap, and proves (B4) on the specified range of unequal lengths. (P10)–(P11) account for the two processes in (I3) and give their Brownian limits with variance increased by $1/12$. The prediction consequence is restricted to linear tests.

**Quota handoff.** The [04:00 archive](preservation/C1-20261212-0400UTC.tar.gz) has all ten stopped helpers and the checks through 27. All 1,501 files verified. The [05:16 archive](preservation/C1-20261212-0516UTC.tar.gz) adds the proofs through 34 in a separate 1,182-file snapshot, verified against SHA-256. The [05:59 archive](preservation/C1-20261212-0559UTC.tar.gz) verifies all 1,207 archived files through 38. The [06:35 archive](preservation/C1-20261212-0635UTC.tar.gz) verifies the 1,227 files through 41. The [07:02 archive](preservation/C1-20261212-0702UTC.tar.gz) verifies 1,251 files through 45. The [08:28 archive](preservation/C1-20261212-0828UTC.tar.gz) verifies all 1,327 files in the snapshot through 59. [Live handoff](HANDOFF.md) includes subsequent work. No new referee verdict.

**Spectral result.** [24](results/24-spectrum/STATUS.md), [whole check](results/24-spectrum/whole-proof-check.md) and [spatial estimates check](checks/helper-10b.md). At the selected direction $s(\theta)\ge c|\theta|^{2/3-\eta_1}$ a.e. This controls arbitrary weighted sums. (AD1) is equivalent to power decay of the absolute tail of the unit covariances, including the possible zero case. (VC1) unconditionally gives $\sum_{D\le j<2D}|c(j)|+|v(D+1)-v(D)|\le C\Lambda(D)^2/D$. The finite preceding tests of [23](results/23-tests/STATUS.md) would suffice with the dyadic variance limit. These are author results pending independent review.

[21, single-slope counts](results/21-counts/STATUS.md) and [22, Gaussian limit identification](results/22-gaussian/STATUS.md), including [my check of 21](results/21-counts/whole-proof-check.md) and [22](results/22-gaussian/whole-proof-check.md). Conditional on $c\sqrt n\le E|S_n|\le C\sqrt n$ at one mean, any Gaussian subsequential limit on the whole line is Brownian. Failure of these moment bounds gives a variance counterexample by Corollary 2. The bounds, Gaussianity and uniqueness of variance are open.

## Ready for audit

All results here are author claims pending independent review. The [author check of 01–04](checks/whole-proofs-01-04.md) and [hashes](checks/whole-proofs-01-04.sha256) restrict (V2) to its all-length conclusion and (P2) to subsequences. R37 has a partial T1 review only and R38 has no completed review. Neither is used as a theorem.

| Proof | Scope and main inputs |
|---|---|
| [01-moments](results/01-moments/proof.md) | Theorem 1, Corollary 2. Stretched exponential tails and the uniform-law prerequisites. Uses [R19](inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md) Lemma 4.1(1) (PV16), [item 3](inputs/checks/2026-12-06-power-variance-fix-check.md), GRS arXiv:1510.00859v2 Theorems 3.1 and 5.2, JRS preprint arXiv:2611.33433v1 Theorem 2.1. |
| [02-variance](results/02-variance/proof.md) | Theorem 1, $v(N)\geq c(N/\log(2N))^{1/3}$ every $N$. Uses 01 (M3), direction and moments. |
| [03-exits](results/03-exits/proof.md) | Theorem 1, $\limsup v(n)/n^\beta=\infty$ for $\beta<2-\sqrt2$. Uses 01 and 02 (V8)–(V11). |
| [04-spread](results/04-spread/proof.md) | Theorem 1, same limsup for every $\beta<2/3$, using 03 Steps 1, 2, 4 and (E13), 02 (V10). Corollary 2 gives a linear lower bound conditional on NC with $\gamma<2/3$. |
| [05-slab](results/05-slab/proof.md) · [check](checks/whole-proof-05.md) | (B1)–(B5) from 01 (M1), (M3), (M4). The covariance correction is bounded by $CT$ at height $T$, negative for both lengths at least $T^{1+\epsilon}$ at large $T$. |
| [06-idle](results/06-idle/proof.md) · [check](checks/whole-proof-06.md) | (I1)–(I4) using 01. Passing to integer parts or idle times increases adjacent covariance by bounded terms. Equivalent FCLT requires variance strictly above $1/12$ in either transformed process. |
| [07-variation](results/07-variation/proof.md) · [check](checks/whole-proof-07.md) | (O1)–(O3) give a rate for predicting differences, using 05 and R31 Theorem 3 (CE16) [as recorded](inputs/checks/2026-12-06-coalescence-exit-delta-check.md). (O5)–(O6) need (O4), still open. |
| [08-sign](results/08-sign/proof.md) · [check](checks/whole-proof-08.md) | (S1)–(S5) from 01, 05, 06. The one-row conditional covariance has essential bounds $-n/12$ and $+\infty$. The averaged correction is bounded. |
| [09-labels](results/09-labels/proof.md) · [check](checks/whole-proof-09.md) | (L1) fixed relative deviations. (L2)–(L3) bound mixed covariance for fixed distinct slopes by any positive power, or by a constant for adjacent blocks in diverging order. (L4) makes (L10) equivalent to (B4). Uses 01 and [the corner calculation](checks/r02-corner/REPORT.md). |
| [10-endpoint](results/10-endpoint/critical.md) · [check](checks/helper-03.md) | (CR2) $\limsup v(n)/n^{2/3}=\infty$ using [the endpoint argument](results/10-endpoint/endpoint.md), 01–04 and (AD4). [Dyadic Corollary 2](results/10-endpoint/dyadic.md) gives positive linear variance under (ND1) even at $\gamma=2/3$. |
| [11-basins](results/11-basins/proof.md) · [check](checks/whole-proof-11.md) | (BA1) $p_T=o(T^{-1/3})$ and (BA2) triple survival for paths on one antidiagonal, using 01 and 09. [Comparison](results/11-basins/occupancy.md) (BA13) $p_T\leq C/N+C v(N)\log^4(2T)/T$. (BA14) requires a power upper bound. |
| [12-period](results/12-period/proof.md) · [check](checks/whole-proof-12.md) | (PM2) $v(N)\geq c N^{5/11}/\log^{1/11}(2N)$ for every $N$. Uses 01–05, 09 and the ordinary tilt calculation at 10 (EN8). |
| [13-ranks](results/13-ranks/proof.md) · [check](checks/whole-proof-13.md) | (HA2) $v(N)\geq c\sqrt N/\log^{1/10}(2N)$ at every length. Uses 01–03, 05, 09 and 12 (PM3). |
| [14-power](results/14-power/proof.md) · [check](checks/whole-proof-14.md) | (PH2) $v(N)\geq cN^{1/2+\eta}$ at every length for some $\eta>0$, using the translated comparison in 12, the rank estimate of 13, the median test in 04 and the variation in (GR3). |
| [15-all-lengths](results/15-all-lengths/proof.md) · [check](checks/whole-proof-15.md) | (AT2) $v(n)\ge c_\epsilon n^{2/3-\epsilon}$ for every $n\ge1$ and every $\epsilon>0$, using 01, 03 and the comparisons of 12–14. |
| [16-corner](results/16-corner/STATUS.md) · [check](checks/whole-proof-16.md) | Strict shape (SP2) and opposite sign for mixtures (TR3). (SW4) gives the one-sided bound after one product-input row, (SW12) the open sum for stationary blocks. Uses 01 and 09. |
| [17-variance-power](results/17-variance-power/proof.md) · [check](checks/whole-proof-17.md) | (PA2) $v(n)\ge c n^{2/3+\eta}$ for some fixed $\eta>0$ at every length using 15, the path event (ET2) and the marked test (OT1). Positive linear variance still conditional on (PA6). |
| [18-delayed](results/18-delayed/proof.md) · [check](checks/whole-proof-18.md) | For $N^{3/5}\le V\le N^{2-\delta}$ and $v(N)\le V$, (DW1) gives $p_{\lfloor N^{1-\eta}V\rfloor}\le N^{-1-\eta}$ by 11 and 17. Works also for vertical or antidiagonal variance. |

## Parallel work

[Frozen copies and first author checks](checks/helper-01/README.md) cover (DC2)–(DC7), (AD2)–(AD8) and (J1)–(J9). The corner coupling (DC4) would imply NC. The natural dyadic predictor bound (J1) with $a\leq1/3$ would give the Brownian limit with positive variance by [Peligrad–Utev, Theorem 1.1](sources/PU.pdf), (J2) and (CR2). Both bounds and (AD1) are missing.

The user explicitly requested parallel help. Seven live roles after the limit increase are [corner](notes/corner/REPORT.md), [sign](notes/sign/REPORT.md), [two-sided decorrelation](notes/diffusivity/REPORT.md), [projective conditions](notes/projective/REPORT.md), [idle correction](notes/idle/), [moments](notes/moments/) and [nondegeneracy](notes/nondegeneracy/). Subsequent results require a fresh author check.

[Second author checks](checks/helper-02.md) cover [the frozen copies](checks/helper-02.sha256). These include (DC12) for fixed apertures, (DC20) as a sufficient condition, the sign bounds on the slab term (SG1) and (SG2), and (ND1) as a sufficient hypothesis for positive linear variance when its exponent is below $2/3$. The antidiagonal predictor bound (A2) with $a<1/3$ would also give the functional limit. The actual covariance and predictor estimates are open.

[Third author check](checks/helper-03.md) includes 10 and the horizontal rank meeting count (MC7)–(MC14). The latter with [09](results/09-labels/proof.md) gives the exact centered signed excess to estimate. (IS1)–(IS2) realize each fixed slope by integer path costs on i.i.d. labels. This is a different coupling across directions. Use the whole-proof checks before moving any claim into a proof.

[Fourth set](checks/helper-04.sha256). The [pair and triple bounds](checks/r04-diffusivity/basin.md) and [(DC23)–(DC28)](checks/r04-corner/REPORT.md) have been read in full. The former improves the rate supplied by R31 for this law. The latter gives an exact conditional independence, leaving the two conditional means with a common conditioning variable. The estimates at the selected law are still open.

[Fourth](checks/helper-04.md) and [fifth](checks/helper-05.md) checks. The real reset (MR1)–(MR2) has a favorable one-row sign for the mixed discrepancies of (L10). The averaged conditional covariance when the slab is long is $k_T(0)+O_\epsilon(1)$ for $m,n\ge T^{1+\epsilon}$ by (MR3)–(MR4). The positive growth prevents the same sign at all heights. The simultaneous corrector equations (G1) follow from a bounded subsequence of either specified ray predictor. No such subsequence has been obtained.

[Sixth check](checks/helper-06.md). The geometry observation in (CE4) gives a nonpositive conditional covariance, while (CE8) gives one in $[0,1/4]$ under another observation. The replica identity (IRP2) leaves a signed connection across the pin. The [all-length power claim](checks/r06-nondegeneracy/beyond-half.md) has been checked and added to 14 above.

Four additional roles explored [discrete service](notes/queue_law/), [sparse weights](notes/law_counter/), [perturbations](notes/near_exp/) and [varying direction](notes/direction/). The alternate-law attempt uses exponential phases on a stationary exclusion contour. The key missing step there is an invariant law with a spatial functional limit at an interior flux.

[Seventh check](checks/helper-07.md). The edge-floor residual has variance of order $\log n$ and almost sure maximum $O(\log n)$ by (FL1)–(FL9). In the label coupling the floors generate one common curl field, and (CR6) identifies the remaining predictor covariance up to a nonnegative logarithmic correction. No same-direction bound follows. [Bernoulli service](notes/inverse/renewal.md) excludes regeneration at all positive gaps when sizes above one occur.

[19, power comparison](results/19-tilts/STATUS.md) with [my check](results/19-tilts/whole-proof-check.md). On compact intervals of uniform-law horizontal means, $A_N/A_H\le C(w_N/w_H)^\beta$ for $N\ge H$ with $\beta<1$ by (TU21). No stationary hypothesis. The [eighth helper check](checks/helper-08.md) verifies (DN1) using (DW2) conditional on a linear variance upper bound. The estimate loses its gain at correlation one.

[20, stationary profile](results/20-profile/STATUS.md) and [my check](results/20-profile/whole-proof-check.md). At each compact interval of uniform-law labels $\|S_n\|_p\le C_p\Lambda_a(n)\le C'_p n^\beta$ for some $\beta<1$. (PF14) transfers an upper first moment bound at a single slope to all finite moments. (PF15) gives a positive local Hölder exponent for $G'$. (PF16)–(PF18) control the full path and the fresh part of (B4) at the ordinary width $w_m$.

[Helper check 9](checks/helper-09.md) for the stopped threshold representation and absolute bound in the diffusivity notes. The missing comparison in (ST7) is recorded there. Ten parallel helpers worked on distinct questions before the quota stop.

[23, finite preceding tests](results/23-tests/STATUS.md) · [my check](results/23-tests/whole-proof-check.md). At the uniform direction (FT1) and one-sided (FT2) are equivalent to the target. The sign estimate has not been established. No need for a predictor rate in this conditional argument.

[25, caps](results/25-caps/STATUS.md) and [check](results/25-caps/whole-proof-check.md). At $t_*$ the horizontal mean is strictly greater than one. The corner covariance with a cap on the first vertical edge is strictly positive. The corresponding term with only the first two west-strip exits is uniformly negative for the one-step right block. Fixed truncations do not estimate the full strip.

**Earlier snapshot at 03:35 UTC.** All ten temporary helpers saved their reports and stopped. [25](results/25-caps/STATUS.md) was the latest completed author result at that time. (B4), (AD1), (J1) and the functional limit remain open.

Resumed under the active goal with the temporary helpers stopped. [26](results/26-records/STATUS.md) and [my whole check](results/26-records/whole-proof-check.md). At a record (NY2) for a compact interval of means, $\sum_j k_{qH}(j)\ge c q w_H A_H^2$ for every integer $q\ge1$. At $t_*$ the variance bound with power $2/3+\eta$ now applies by level-set cardinality to arbitrary weighted sums (NY16). These are author results pending independent review.

[27](results/27-selection/STATUS.md) and [my whole-proof check](results/27-selection/whole-proof-check.md). At a deterministic alternate uniform-law direction chosen in every interval of means, $c(N/n)^{1/3}\le\Lambda(N)/\Lambda(n)\le C(N/n)^\beta$, $\beta<1$, all $N\ge n$. At this selection, and conditionally at $t_*$ under (GT1), (SL12)–(SL24) give moment, predictor, count and pointwise covariance estimates. Under (GT1) at just one mean the unit covariance is bounded by $C/j$, still critical for the adjacent problem. Author results pending independent review.

[28](results/28-strip/STATUS.md) and [my whole-proof check](results/28-strip/whole-proof-check.md). The fixed strip truncation of 25 now extends to $l=o(m)$, uniformly in the other length. The full-strip estimate (WE11) transfers (AD1) to the mixed corner. The one-sided mixed bound (WE15) with finite dyadic liminf would give a positive dyadic variance limit. The remaining nonlinear tests are (WE16). No sign bound or Brownian theorem yet. Independent review pending.

[29](results/29-clock/STATUS.md) and [my whole-proof check](results/29-clock/whole-proof-check.md). I checked the [extra-lpp-2](inputs/campaign-extras/extra-lpp-2/handoff.md) proof of (L1) and tightness. I extended the variance increments to every down-right displacement, with the one-step stochastic inequality (MC9) and finite convex comparisons (MC10)–(MC11). All subsequential limits at rates $1,4$ are nondegenerate. The covariance bound (MC8) is linear at balanced lengths. Independent review pending. [Extra-lpp-1](inputs/campaign-extras/extra-lpp-1/handoff.md) has a finite-input score which retains the arbitrary input variance at the scales it controls.

[30](results/30-stations/STATUS.md), [my whole check](results/30-stations/whole-proof-check.md). The two-rate case now reduces to the [one-time tests (ST15)–(ST16)](results/30-stations/criterion.md). I obtained sub-square-root characteristic transport and the weak current identity by doubling time averages. (ST21)–(ST22) express the normalized variance up to $o(1)$ via the ordinary covariance of a single rate with simultaneous queue lengths. The block analogue of the spatial one-bit proof has the [pointwise obstruction (SF1)](notes/front/commutator.md). Independent review pending.

[31](results/31-width/STATUS.md) and [my whole check](results/31-width/whole-proof-check.md) give $L^p$ upper bounds of order $N^{1/3}$ on characteristic Busemann increments after centering and $N^{2/3}$ on path displacement, for all finite $p$. The first improves (ST1) to exponent $1/3$. Neither estimate asserts a matching lower bound. The full theorem still needs [ST15–16](results/30-stations/criterion.md). Pending independent review.

[32](results/32-scale/STATUS.md) and [my check](results/32-scale/whole-proof-check.md) for the two-rate sum at $a/b<1/2$. At every horizontal supporting label, uniformly on compact intervals, $A_m=e_m+E|U_0^m|\asymp\sqrt{w_m}$, where $w_m$ counts columns of mean cost at most $2A_m$. A cap and an exponential bound on the total excess extend the ordinary score and tube estimates. These are author results pending independent review. The open tests for the complete theorem are [ST15–16](results/30-stations/criterion.md).

[33](results/33-growth/STATUS.md) and [my whole-proof check](results/33-growth/whole-proof-check.md). For rates $1,4$ the matched widths grow with positive powers strictly below one. The derivative of $G(x)=g(x,1)$ has a locally quasisymmetric inverse, with no flat edges, and there are deterministic directions of two-sided quadratic contact. Ordinary point-to-point variance is comparable to $w_m$, hence to $m^{2/3}$ at those contacts. (SG15) counts distinct recovering entrances. Pending independent review. These do not identify the stationary diffusivity.

[34](results/34-ages/STATUS.md) and [my whole-proof check](results/34-ages/whole-proof-check.md). Single changes are seen at departure sites with probability comparable to $1/w_{\lfloor t\rfloor}$. Under the unit pair mass (ST11) for separation $n$, the age is on the scale $w_t\asymp n$ and both interval lengths are on scale $n$ with the tails in (AG7)–(AG8). (AG11) implies that (ST15) holds exactly when $q(n)$ converges. (AG12) controls small changes of the tested endpoints. These estimates do not yet identify a limit or show (ST16). Pending independent review.

[35](results/35-order/STATUS.md) with [my whole-proof check](results/35-order/whole-proof-check.md). One stationary random total order of all clock coordinates gives $q(j-i)=P(Z_i\prec Z_j)$ for every $i<j$ and (OR4) for the centered tests. These comparisons are inherited from two ordered ancestors until they meet. The first meeting has exactly the age and orientation law in 34. Neither limiting frequency nor asymptotic independence has yet been established. Pending independent review.

[36](results/36-separation/STATUS.md) and [my whole-proof check](results/36-separation/whole-proof-check.md). For arbitrary independent offsets, (SP1)–(SP2) bound near-ties between separated intervals. The ordered ancestor of 35 and the critical predecessor on the ordinary event array attain one minimum (SP6). Their positional difference at any large given age is smaller than the ordinary width by a power, in the sense of (SP5). This identifies neither the meeting sign nor its limiting distribution. Pending independent review.

[C1 37](results/37-avoidance/STATUS.md), [my check](results/37-avoidance/whole-proof-check.md), distinct from registry R37. An ancestor at a prescribed age cannot concentrate near a location chosen from the entire earlier history (AV11). Close ancestors coalesce with high probability after a comparable additional time (AV14). The meeting ages for the order of 35 and the ordinary critical paths differ by $o_P(T_k)$ with $W(T_k)\asymp k$ (AV16). The orientation and its limiting distribution remain unresolved. Pending independent review.

[C1 38](results/38-cells/STATUS.md), [my whole-proof check](results/38-cells/whole-proof-check.md). All moments for sweep ancestor counts, no near collisions of boundaries on the ordinary width scale and no three separated input sets nearly tied anywhere in a terminal window. Both discrepancies are still present with mass comparable to $1/(tW(t))$. In the law restricted to both children visible and integrated over ages at least $t$, their lengths divided by $W(t)$ are tight away from zero and infinity. The profile at the split is tight as well. This gives no limit for the color yet. Pending independent review.

[39](results/39-words/STATUS.md) with [my check](results/39-words/whole-proof-check.md). (WO4) bounds exceptions to exact additivity of the clock path cost including the sweep tie order. (WO10) bounds position concentration even conditional on all intervening clocks. With common clocks over duration $s$, two stationary sweeps agree exactly on relative heights and order throughout a window of width $o(W(s))$ with high probability. (WO16) gives total variation mixing of any fixed number of blocks with gaps large relative to lengths. These do not identify (ST15)–(ST16). Pending independent review.

[40](results/40-rates/STATUS.md) and [my check](results/40-rates/whole-proof-check.md). The position anti-concentration from either side and exact local agreement now have rate $C\exp(-c\sqrt{\log R})$ in the scale ratio. (RA10) gives total variation independence at that rate between a finite window and its **whole** exterior beyond $R$ window lengths, even with the order and all height differences in each set. This gives no adjacent-block bound. Pending independent review.

[41](results/41-priority/STATUS.md) and [my check](results/41-priority/whole-proof-check.md). On the integrated law of old splits the error of ignoring their order during a subsequent word is bounded by (PR7) at one terminal. In (PR8) the original sign only multiplies a test that uses an unmarked earlier state and fresh clocks. This gives no independence of the mark and that state.

[42](results/42-trunks/STATUS.md) with [my check](results/42-trunks/whole-proof-check.md). (TR1) gives additivity in a neighborhood of two adaptive positions along a single path, by grouping strict witnesses and applying (RA5) twice. (TR5)–(TR8) show that terminals merged by age $s$ have identical height responses and retain their order through arbitrary bounded perturbations at all ages $\ge s+h$ simultaneously, outside a small error for comparable widths.

[43](results/43-kernel/STATUS.md) and [my check](results/43-kernel/whole-proof-check.md). The word kernel with extra constraint walks has uniform spatial regularity, a cost lower bound and exact duality. (KE5) is anti-concentration for arbitrary independent endpoint offsets, via log concavity in physical time and a short service rectangle. (KE9) gives a strict positive mean cost even after clipping at a constant number of fluctuation units. (KE10) compares paired disjoint paths with the same requirements in two independent words.

[44](results/44-limits/STATUS.md) with [my check](results/44-limits/whole-proof-check.md). Any subsequential limit of the rescaled costs on dyadic times has compact sets of paths of bounded cost and a finite bound on disjoint families there. Two minimizing paths with no shared interval meet at most six times, using independent interior restrictions and (KE5). No two independent copies share a minimizing path on a dyadic interval.

[45](results/45-separation/STATUS.md) with [my check](results/45-separation/whole-proof-check.md). Independent word limits have no shared path even with both costs merely finite. By (KE10), (DS5) excludes two disjoint low-cost paths in one word staying close on a whole fine mesh. The estimate tests all admissible paths simultaneously.

[46](results/46-negative/STATUS.md) with [my check](results/46-negative/whole-proof-check.md). (NG1) gives negative charged cost of any prescribed fixed number of fluctuation units with uniformly positive probability at any prescribed near-characteristic pair. (NG3) rules out a lower supporting line through zero via (DS2) and anti-concentration, then a convex combination of two displacements gives the required concatenation.

[47](results/47-lattice/STATUS.md) and [my check](results/47-lattice/whole-proof-check.md). (LM5) gives matching single-integer probabilities of order $1/\sqrt{W(t)}$ in each compact central range for a minimum with arbitrary integer offsets independent of the word. The bounds use deletion and insertion of a whole column in the service representation and (LM1) for the weight lost on an optimal path.

[48](results/48-uniform/STATUS.md) and [my check](results/48-uniform/whole-proof-check.md). (UN2) gives the single-integer upper bound at **all** levels with polynomial window dependence. (UN6) gives conditional control of either time portion after fixing a central integer level, and tightness of all minimizing positions at a fixed internal time.

[49](results/49-arms/STATUS.md) with [my check](results/49-arms/whole-proof-check.md). Prescribed tubes admit upper and lower single-mass estimates for interior attainment. The Monge gap between two selected distinct ancestors is a positive integer. (AR7) bounds the actual two-arm probability for prescribed tubes and finite suffix costs. (AR9) gives a matching type of lower bound in the problem restricted to two tubes with fixed priority, including an inner gap of one.

[50](results/50-conditional/STATUS.md) with [my check](results/50-conditional/whole-proof-check.md). Reveal the terminal difference minus its backward-order indicator, so the eligible interval has the same orientation at either priority. (CT7)–(CT9) are a sufficient history comparison for the full theorem. (CT10) uses matched finer exteriors with common hidden clocks. This is a conditional implication.

[51](results/51-moduli/STATUS.md) and [my check](results/51-moduli/whole-proof-check.md). Stationary boxes have stretched exponential tails including ancestor motion. The word estimates (MO4)–(MO6) are simultaneous in both endpoints and the time cuts. (MO9) controls every raw vector minimizer relative to the line between its endpoints with a sublinear power of the enlargement factor.

[52](results/52-annuli/STATUS.md) and [my check](results/52-annuli/whole-proof-check.md). The three portions at a selected merger obey the prescribed confinement at all but an arbitrarily small fixed fraction of tested scales, certified by tests observed $O(\log\log n)$ levels later, plus one global exception of probability $O(n^{-1})$.

[53](results/53-history/STATUS.md) with [my check](results/53-history/whole-proof-check.md). (HP3) verifies (CT7) with the upper probability bound on the two histories in 50 for $l=O(\log\log n)$. (CT8)–(CT9), the comparison of the two finer conditional laws with small error, are still missing.

[54](results/54-routes/STATUS.md) with [my check](results/54-routes/whole-proof-check.md) proves the excursion bounds, localized matched price decreases and single-integer adjustment on separated connections at passing exteriors. These are the local steps. [53](results/53-history/STATUS.md) gives (CT7) and the upper probability condition of [50](results/50-conditional/criterion.md). The comparison (CT8)–(CT9) and Brownian theorem remain open.

[55](results/55-center/STATUS.md) with [my check](results/55-center/whole-proof-check.md) supplies regular old and fresh word bounds on most levels, the price comparison including lateral entry and exit, and a visible condition with error $n^{-12}$ after integrating the completely resampled fine time interval. [54](results/54-routes/STATUS.md) supplies local forced routes and exact adjustment. The comparison (CT8)–(CT9) remains open.

[56](results/56-merger/STATUS.md) with [my check](results/56-merger/whole-proof-check.md) supplies a positive probability of an actual merger in the required cell for selected paths with given endpoints and confinement. [55](results/55-center/STATUS.md) handles regular exteriors and the hidden interval, [54](results/54-routes/STATUS.md) the local prices. Still missing is their assembly in (CT8)–(CT9).

[57](results/57-common/STATUS.md) with [my check](results/57-common/whole-proof-check.md) gives common ordered profiles and the agreement of meetings-in-cell through the two outgoing windows at $s_1$. It includes tests visible outside any fine box, with a full event of positive probability. [54](results/54-routes/STATUS.md)–[56](results/56-merger/STATUS.md) supply the local bounds. The outgoing portion of the experiment and (CT8)–(CT9) are still missing.

[58](results/58-outgoing/STATUS.md) with [my check](results/58-outgoing/whole-proof-check.md) proves (OU6), the exact conditional success equivalence on the prescribed routes, and a dominated suffix measure at each required integer with mass comparable to $1/\sqrt w$ and disjoint carrying events. With [57](results/57-common/STATUS.md) this appears sufficient for (CT10). The complete argument has not yet been checked.

[59](results/59-comparison/STATUS.md) with [my check of this step](results/59-comparison/whole-proof-check.md) gives a candidate proof of (CT7)–(CT10) and thus both (ST15)–(ST16). The complete theorem is provisional pending a fresh whole-proof audit and compilation. No independent verdict.

[60](results/60-brownian/brownian.tex) §§1–4 and [my first part check](results/60-brownian/audit/clocks.md) give the stationary sweep, joint label identification and variance increments directly. For rates 1 and 4 the lower coefficient is half the squared mean. The rest of the proof in 59 is still provisional.

[60](results/60-brownian/brownian.tex) through §8 and [my check of §§5–8](results/60-brownian/audit/scales.md) establish the two width powers, growth, comparison to the fluctuation scale, strict concavity and the tilt estimates for the two-rate law. Draft through §6 archived at [08:49](preservation/C1-20261212-0849UTC.tar.gz). The proof as a whole remains under verification.

[60](results/60-brownian/brownian.tex) §9, [my criterion check](results/60-brownian/audit/criterion.md). The direct pre-step Taylor proof works. Corrected [the spatial lower argument](log.md) by transport from temporal variance after the characteristic upper estimate. This lower bound will be used in the Jensen argument for (KE9).

[60](results/60-brownian/brownian.tex) §§10–12 with [my check](results/60-brownian/audit/word.md) gives the disjoint count, age and rectangle estimates for both rate orders. In §9 the lower inversion test takes at least three labels to cover rounding.

[60](results/60-brownian/brownian.tex) §§13–15 with [my check](results/60-brownian/audit/mass.md) proves the upper bound at all integers before ruling out a deterministic lower support. A single counting argument handles both column erasure and path variation. Verified conditional half-word estimates and tube upper probability.

[60](results/60-brownian/brownian.tex) §§16–17 with [my check](results/60-brownian/audit/limit.md). The limit path argument uses (11.5) and (11.10) without a limiting stationary potential. Corollary 17.3 supplies a deterministic finite list of tube pairs, with a word error at a prescribed location. The multi-scale application is still under review.

[60](results/60-brownian/brownian.tex) §§18–19 with [my check](results/60-brownian/audit/history.md). The conditional comparison would give the logarithmic rate in (18.16) and both tests (9.3)–(9.4). Checked the many-scale upper probability bound (19.12), including the selection of a random cell.

[60](results/60-brownian/brownian.tex) §§20–21 with [my check](results/60-brownian/audit/exterior.md). Verified the old height and suffix bounds, the hidden time interval with averaged error, matched gains in two tubes, and the adaptive exact prescription for one of two connections in an independent word.

[60](results/60-brownian/brownian.tex) §§22–23 with [my check](results/60-brownian/audit/prefix.md). Verified the meeting placement, the window and tie rules and the two types of prefix events of Proposition 23.3. In the finer observation only $E_d$ is available, with both last relative lists. The reference cross difference uses the hidden clocks.

[60, candidate proof](results/60-brownian/brownian.pdf), 88 pages, and [local checks of all 25 sections](results/60-brownian/STATUS.md), ending with [the comparison](results/60-brownian/audit/comparison.md). Rates $1,4$ give proposed asymptotic variance in $[\mu_1^2/2,\mu_1^2]$. No independent review.

Revised [60](results/60-brownian/brownian.pdf), 90 pages, with [changes](results/60-brownian/corrections-2026-12-12.txt) and [my integrated check in progress](results/60-brownian/whole-proof-check.md) through Sections 1–4 and Section 8.3 assuming the shape estimates. It proves the ordinary shape approximation and identifies recovering fields directly after the strict concavity argument. The [09:55 archive](preservation/C1-20261212-0955UTC.tar.gz) preserves the complete earlier version with external inputs. Rates $1,4$ give proposed asymptotic variance in $[\mu_1^2/2,\mu_1^2]$. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–9. The shape, identification, all-length variance bounds and conditional implication of (9.3)–(9.4) passed this review. The two mark estimates still need the rest of the verification. The [10:08 archive](preservation/C1-20261212-1008UTC.tar.gz) contains 1,503 files verified through the first stage of this review. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–12. Verified the path priorities, extended cost and reversal, stationary modulus, clipped positive mean, disjoint counts, meeting ages and (12.9) for the rectangular test. The two hypotheses of Proposition 9.1 still need the later sections checked. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–15. The integer upper, central lower, conditional half-interval and interior-attainment bounds passed the integrated review. No inference about the two limits of the marks until the rest is checked. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–17. The dyadic-limit argument and separation in Corollary 17.3 passed the integrated review, with no assumption of a unique limiting cost field. The [10:24 archive](preservation/C1-20261212-1024UTC.tar.gz) contains 1,503 files verified through Section 15. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–19. Verified the comparison criterion (18.12)–(18.15) as sufficient for both mark limits, and (19.12) giving the upper probability input at most levels. Outstanding verification includes the common success mass and error after disintegration. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–21. Verified the witness bounds, first and last contact comparisons, hidden time error and the short intervals for low and prescribed costs. The final overlap and error estimates remain under review. No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–23. Checked the fixed-probability meeting test and the shared prefix, including hidden tests, relative heights and order throughout the two windows.  No independent review.

[60, revised paper](results/60-brownian/brownian.pdf) and [my integrated check](results/60-brownian/whole-proof-check.md) through Sections 1–25. Checked the suffix, exact integer adjustment and both integrals in Proposition 18.1, including the use of (20.14) only in the averaged error. Read all 90 rendered pages.  No independent review.

Verified the [90-page proof](results/60-brownian/brownian.pdf) and [my whole-proof check](results/60-brownian/whole-proof-check.md) through the final dependency review. The proof includes strict concavity, identification and the finite-length variance first differences. [Provenance and review record](results/60-brownian/STATUS.md). The bounded test remains open.

Verified all 43 files in the [paper and checks package](results/60-brownian-20261212-1045UTC.zip) and 1,507 files in the [10:46 preservation archive](preservation/C1-20261212-1046UTC.tar.gz). For the two-sided covariance power estimate I have a [new plan](results/61-fixed/STATUS.md). No quantitative claim yet.

[61, Theorem A draft](results/61-fixed/fixed.md) uses larger-scale witnesses to bound the conditional probability at fixed lag. The change of cost inside the smaller rectangle is absorbed by a common scalar, including when an excursion leaves the shared region. Under review. The [checked main result](results/60-brownian/STATUS.md) is unchanged.

[61, Theorem A](results/61-fixed/fixed.md) gives a fixed-depth comparison with zero disagreement and a power error for the count of good levels, hence a power rate for the spatial order marks. [My check](results/61-fixed/whole-proof-check.md). No claim yet of a power rate for the variance. Independent review pending.

[62](results/62-adjacent/proof.md) gives a power error in every variance first difference at rates $1,4$. This yields (AD1) for all adjacent blocks and also separated blocks. [My check](results/62-adjacent/whole-proof-check.md) uses the [fixed-lag estimate](results/61-fixed/fixed.md) and [its check](results/61-fixed/whole-proof-check.md). The law is unbounded. No independent review.

[63](results/63-shift/proof.md) and [my whole check](results/63-shift/whole-proof-check.md) give the exact translation formula at uniform weights. Every antidiagonal variance first difference is at least $(\mu_1-\mu_2)^2$. The new measure retains a displaced left part of a layer. Its convergence is open. The [two-rate proof](results/60-brownian/STATUS.md) and [power rate for that unbounded law](results/62-adjacent/proof.md) are unchanged.

[64](results/64-lift/proof.md) and [my check](results/64-lift/whole-proof-check.md) give $\liminf_k\operatorname{Var}(S_k)/k\ge(1-t_*)(1-2t_*)^2>0$ at the selected uniform law by the checked slope of [25](results/25-caps/slope.md). Both axes have all fixed norms at most $C_q\sqrt k\log^p(2+k)$. Nondegeneracy is obtained without (B4). The exact one-sided and two-sided estimates remain distinct. [60](results/60-brownian/STATUS.md)–[62](results/62-adjacent/proof.md) unchanged.

[65](results/65-records/STATUS.md) and [my check](results/65-records/whole-proof-check.md) give a positive fraction of regular scales at the original uniform $t_*$ using [64](results/64-lift/proof.md). Each has relative power estimates into the past and a sequence of nearby tilts with velocities separated by many widths at increasing durations. The preceding lower bound $\liminf\operatorname{Var}(S_k)/k\ge(1-t_*)(1-2t_*)^2$ is unchanged.

[66](results/66-bands/STATUS.md) and [my check](results/66-bands/whole-proof-check.md) verify simultaneous location estimates at most regular scales for paths around any selected vertex in the polynomial box. The result includes the displaced source measure of [63](results/63-shift/proof.md). It uses [65](results/65-records/STATUS.md) at the original $t_*$. The normalized horizontal variance has a positive lower limit by [64](results/64-lift/proof.md).

[67](results/67-kernels/STATUS.md) and [my check](results/67-kernels/whole-proof-check.md) give uniform estimates at record scales for all passage kernels between separated cuts, and upper, lower and conditional density estimates for scores with arbitrary endpoint offsets. [66](results/66-bands/STATUS.md) supplies localization around selected vertices.

[68](results/68-counts/STATUS.md) and [my check](results/68-counts/whole-proof-check.md) give a stretched exponential bound on the count of disjoint paths, the ordinary meeting-age cutoff, additive rectangles, and a strict clipped mean deficit. [67](results/67-kernels/STATUS.md) provides the kernel estimates.

[69](results/69-separation/STATUS.md) and [my check](results/69-separation/whole-proof-check.md) give a finite deterministic list of separated tubes that catches every pair of disjoint maximizing paths in a bounded moving window with arbitrarily high probability at large records. This uses [68](results/68-counts/STATUS.md) and [67](results/67-kernels/STATUS.md).

[70](results/70-routing/STATUS.md) and [my check](results/70-routing/whole-proof-check.md) give a local construction on uniform records. It gives a lower density for the difference of scores along two routes with arbitrary bounded endpoint rewards, and forces an ordinary meeting in a cell. Earlier [69](results/69-separation/STATUS.md) gives separation elsewhere for the upper density estimate.

[71](results/71-history/STATUS.md) and [my check](results/71-history/whole-proof-check.md) establish regularity at most levels of the observed histories, including a prescribed displaced transition, old boundary bounds and the upper ordinary conditional probability (H23). [70](results/70-routing/STATUS.md) gives the route prescriptions. [12:09 snapshot](preservation/C1-20261212-1209UTC.tar.gz) covers 1,542 verified files through 70.

[72](results/72-overlap/STATUS.md) and [my check](results/72-overlap/whole-proof-check.md) give the overlap estimate (O21) for the ordinary and displaced measurements, including all altered predecessor choices. The matching lower bound (O19) applies even at a good displaced history. This uses [71](results/71-history/STATUS.md), [70](results/70-routing/STATUS.md), and the earlier uniform estimates.

[73](results/73-martingale/proof.md) and [my check](results/73-martingale/whole-proof-check.md) prove a power rate (M1) for the first variance differences on the antidiagonal and the displaced-source comparison (M2) for smooth tests of small linear combinations. This uses [71](results/71-history/STATUS.md) and [72](results/72-overlap/STATUS.md) without requiring a density of the full source report law.

[74](results/74-uniform/STATUS.md) proves the bounded theorem, including joint convergence of both axes to independent Brownian motions, strictly positive variance rates and the recorded two-sided covariance bound (U3). The proof uses (S5) of [63](results/63-shift/proof.md) with the quantitative measure comparison (M2) of [73](results/73-martingale/proof.md).

The [12:35 archive](preservation/C1-20261212-1235UTC.tar.gz) includes the [uniform theorem](results/74-uniform/proof.md) and [my check](results/74-uniform/whole-proof-check.md). All 1,559 files verified against hashes. [Attempt log](log.md) has the direct lower comparison obstruction and a candidate recursion using the arbitrary hidden fills in 72.

