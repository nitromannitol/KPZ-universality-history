# Direction averaging

## 2026-12-11 23:53–23:56 UTC

Parent requested an author-level attack on the main target by choosing a direction. Read BRIEF.md, LESSONS.md, inputs/AGENTS.md, the primary instructions in inputs/PROGRESS.md and the Dec 7 addendum, and the registry, controls and style files. Relevant starting records are [09](../../results/09-labels/proof.md), [the mixed slopes](../moments/REPORT.md), [the existing Baire dichotomy](../moments/contact.md), and [transport](../diffusivity/REPORT.md).

First attempt, incomplete. If any deterministic strict slope label of the uniform law has unbounded variance divided by length, the negative criterion in the addendum holds. Otherwise the argument in [Corollary 3](../moments/contact.md) gives an open interval of labels with a uniform upper bound of order length and a 1/2-Hölder modulus up to a power of a logarithm for the slope map. This argument already exists. Search for a new consequence there.

Second attempt, incomplete. If `H_a` denotes the horizontal total with tilt `a=f'(t)`, its distributional derivative in the label is a nonnegative measure of mean at most the length times Lebesgue measure. Therefore the mixed second derivative of `K(a,b)=Cov(H_a(left),H_b(right))` is bounded below by `-mn` as a distribution. Integrating over rectangles with a corner at the diagonal gives bounds from three off-diagonal values and a cost `mn h^2` at width `h`. To improve on a linear upper bound for two equal lengths `N` this requires widths `h=o(N^(-1/2))`. The fixed-angle result in 09 has no such uniformity. A uniform estimate for mixed covariances at that width does not follow from shape upper and lower contact alone in this argument. Look at the tilt integral of the mixed covariance, and the transport of mass with a given tilt.

No numerical experiments performed.

## 2026-12-12 00:00–00:11 UTC

Open attempts. Weighting the square of a horizontal derivative by the random label-derivative measure gives a candidate gradient norm preserved by transport before averaging over a row. This bears on the energy methods of [the diffusivity report](../diffusivity/queue.md). At discontinuities one needs to integrate across the jump with additional interpolation arguments, and the weighting measure has no established lower bound relative to the ordinary environment law. The cut comparison in [marks](../diffusivity/marks.md) has the same obstruction.

The regularity in [the existing Baire alternative](../moments/contact.md) gives the conditional mixed bound and variance of an angular average in [REPORT](REPORT.md). The same-label trace is still missing. The elementary replacement of the trace by a nearby mixed covariance in the first attempt would require a label gap smaller than $N^{-1/2}$ while the proved bound gains a power only above $N^{-1/6}$.

## 2026-12-12 00:12–00:20 UTC

An attempt to improve the logarithms in the conditional modulus by applying the quantile argument of [10](../../results/10-endpoint/endpoint.md) at the endpoint of linear variance would still leave the logarithms in the maximal estimate for a random stationary exit. The deterministic tilt perturbation of a common stationary profile avoids charging the entire maximum but leaves the fluctuation of the signed difference of two perturbed maxima. I switched to a horizontal rank count.

Author result [windows](windows.md). The empty-entrance argument uses (BA13) at a large fixed multiple of the middle length. Distinct good lengths of the three labels initially presented a problem because one could not take the difference of the two small-variance blocks at a common length. The convolution in (DA19) allows distinct lengths and keeps all multiplicities nonnegative. This gives an unconditional all-length bound of order $n^{2/3}$ up to logarithms at almost every slope label, and a log-free modulus in the conditional interval of uniform linear variance. The chosen uniform-law direction may be exceptional.

No numerics so far.

## 2026-12-12 00:21–00:38 UTC

[Conditional critical endpoint](critical.md), author proof. If the antidiagonal variance obeys a power upper bound with exponent $\beta>0$, then the tail in (BA14) is little-o at that exponent. This covers the conditional linear case at the chosen uniform direction via (E2) of the projective report. I checked the steps of the written proof and sent the record to the parent.

The first failed test was integration against the law seen from an invariant path. The upper and lower marginal densities may be singular jointly and the density is unspecified. Instead I used the number of sites reaching zero from a remote level, before taking its limit on upper windows. In a second failed attempt the score involved all basins touched by a window at level zero. The indicator selecting them varies with the scored weight. A fixed predecessor rank among those basins still alive at a higher level resolves this in (DCr18)–(DCr20). The rank is tight using invariance at the higher level. No power gain over (BA14) is established.

No numerics performed.

## 2026-12-12 00:39–00:47 UTC

Attempts still open. In a two-sided comparison between upper and lower incoming profiles the law of a maximizing site favors upper and lower fields separately. A lower bound on that bias via ordering alone is missing. Even for independent identically distributed profiles on a large cycle the marginal of the translated upper profile need not have a large density. For example take independent random phases of a sine wave and maximize their sum. Conditional on the first phase the maximizing phase of the sum is uniform on an interval of length $\pi$, up to sets of probability zero. Thus the conditional probability of any specified site being the maximizer is at most twice its unconditional probability on a regular cycle. This example only concerns arbitrary stationary profiles. It has none of the fresh-weight recursion.

I explored integrating adjacent covariance in the angular variable $-dt(a)$, with $a=f'(t)$ a label and $t(a)$ its leftmost inverse. The integration weights an ordered pair of discrepancies at $b<c$ by $t(b)-t(c)$ when the inverse is continuous at both labels. This relative speed equals the crossing flux divided by the product of the two mean masses. The exact stationary current, however, uses the indicators of moving left at the particular site in the update, in place of the deterministic speed of the label. Their conditional expectations in the product of two discrepancies are unavailable. The resulting mixed centered term remains to be bounded.

A separate route to rapid angular localization using a lower quadratic tangent deficit and dyadic ordinary geodesics also remains incomplete. Across almost affine regions of the shape the midpoint deficit does not control the angular change at an individual doubling. A singular continuous derivative can have variation supported on intervals much shorter than the scale under consideration.

Positive development. The disjoint future tests in [the sign report](../sign/power.md) may be applied under the law in (DCr3), with polynomially small losses. Only the future steps following an outgoing vertical step need be tested. I will combine this with the random basin derivative and horizontal comparison (BA17). No numerics performed.

## 2026-12-12 00:48–00:58 UTC

[Power improvement](power.md), author record, checked for the new arguments and sent to parent. The one-length application is (DP1)–(DP2), and under all-length linear variance there is a strict power over $1/2$ in (DP3). An attempt to apply the rare future tests directly to every width in (BA18) failed for very small widths. The probability of choosing starts in such basins can itself be smaller than the cost of the tested event. Counting $\min(N_u,N)$ in (DP6) weights those basins by their width and lets the one-length argument proceed. Under an all-length power bound the narrow bins are already negligible by (BA18).

New approach to the full theorem. The improved two-start probability makes the squares of the probabilities of a site having a preimage summable in time. Under Gaussian interpolation with a sufficiently small fixed correlation, this gives power decay in the covariance between two scaled Busemann profiles even for Lipschitz tests of the entire path. The diagonal covariance still corresponds to correlation one. The preliminary calculation gives no uniform decay there. No numerics performed.


## 2026-12-12 00:59–01:01 UTC

[Noise estimate](noise.md), author argument conditional on linear variance. The derivative bound uses the sum of absolute partial derivatives of a smooth sup-norm Lipschitz test, which is at most one. This controls early rows without a separate approximation by a shortened slab. Orthogonal expansion extends the small-correlation estimate to any fixed Gaussian correlation below one. The result forces independent copies in subsequential limits for noisy environments. The bound does not extend to two adjacent blocks in the same environment, since at correlation one the summation by (DN7) diverges. A proposed replacement by independent erasure of whole site values also has an obstruction. For a single nonatomic variable with an event of probability $r$ and a coupling retaining the value with probability $q>0$, the joint event has probability at least $qr$. A two-input estimate by the product of $L^p$ norms for any fixed $p<2$ would require $qr\leq C r^{2/p}$ for all small $r$, which fails. This concerns only that input estimate. It does not rule out a different argument for site resampling.

No numerical work performed.


## 2026-12-12 01:02–01:08 UTC

[Almost affine intervals](flat.md) gives (DF2), (DF3) and a necessary condition for failure of the negative alternative. The initial idea was to compare the two pieces of a path split at a midpoint with all of their possible endpoint columns. This has too many columns for the logarithmic fluctuation estimate. I rounded the midpoint and used extra independent rows to make the needed extensions. Taking an extra length of order $n/(\log n)^2$ would cost $n b_0/\log n$ after iteration at tangent error $b_0$. I used $n/(\log n)^3$ to keep an additional logarithm. The proof does not select between the alternatives and gives no admissible flat direction for the target.

No numerical work.


## 2026-12-12 01:10–01:12 UTC

[Conditional regularity](regularity.md), author proof (DR2)–(DR4) under (DR1). For the test observables, forcing the interval of starting columns to lie to the right of zero by truncating its leftmost index avoids using a rate for $w_m/m$. The issue for a lower power of $A_m$ was absence of the quadratic contact. The lower stationary first moment bounds the ordinary low-cost width above by $C A_m^2$. I checked the dependence of the power improvement and sign estimates on the profile direction. The full Brownian limit and same-environment covariance remain open.

No numerical work.

## 2026-12-12 01:13–01:24 UTC

[Ordinary growth](growth.md), author proof (DG1)–(DG23) pending independent check. I initially tried to replace single-site variables in the entropy estimate by larger blocks. A conditional array of independent replicas and a random bit choosing each coordinate would permit an entropy inequality over those bits. The influence term, however, would be computed after freezing the entire arrays. Even a large family of replicas has a conditional selection probability of order the inverse family size on the event that only one replica is favorable. Encoding that family by bits can cost a logarithm of its size, absorbing the desired logarithmic gain. I also considered quantizing entire block transfer matrices. The first missing estimate is a uniform modulus for near-optimal connector displacements at the edges of the low-cost interval.

The useful change was to look at a critical sequence directly. Small widths would give a negligible benefit for choosing a different start in the next slab, by (DG12)–(DG14), hence nearly linear cost growth. Large widths at the square-root threshold force a subsequential path of bounded variation via (DG15)–(DG16). At fine enough meshes, a given function of bounded variation belongs to a collection of predetermined lists costing arbitrarily little exponential entropy. The negative mean (DG18) defeats this possibility. I checked all displayed formulas and the fixed-ratio quantifiers. I weakened the hypothesis to first moments after observing that both uses of the stationary upper estimate concern first moments only.

Possible extension. Try to use a much longer ordinary path and a uniformly chosen subinterval to rule out width growth with exponent one under only a lower power for ordinary costs. A fixed fraction of records at different heights suffices if there is an upper bound on their normalized widths and a common bound on the path displacement after rescaling. The current proof does not supply this extension.

No numerical work performed.

## 2026-12-12 01:25–01:30 UTC

[The width implication](width.md), author proof (DH1)–(DH18). I obtained the record variant by taking an ordinary optimizer through many copies of the selected row interval, with the interval chosen uniformly after the path. The score threshold can be made negligible even when $A_m$ grows rapidly at some of the selected records. Widths divided by height cannot increase by more than a common factor after each record. Thus, if the final width has exponent close to one, there are arbitrarily many records in a short band of relative widths and at bounded typical separations of their dyadic indices. The list count in Steps 5–6 defeats that scenario. I checked the density extraction, row and first-entrance conventions, variation normalization, weak convergence of all finite meshes and order of choices in the list count. This gives a negative direction if a non-polynomially strict tangent exists. That condition remains open.

The preceding conditional power proof in [growth.md](growth.md) is retained separately. Its small-width branch used the stationary upper bound to control a maximum in probability, avoiding a logarithmic loss in expectation. A separate attempt to remove that loss using only second moments at scale $w$ stalls when summing over annuli larger than $w$. The union estimate with a linear displacement cost gives a cost comparable to $w/A$ on every annulus.

No numerical work performed.

## 2026-12-12 01:30–01:34 UTC

[First moment comparison](comparison.md), author proof (DI1)–(DI9). I initially obtained this for dyadic record heights by adapting (DG12)–(DG14). The all-height estimates and the earlier interval selection suggested by the moments helper permit the statement at every height. Instead of requiring controlled future growth after ruling out spatial variation, I use (DI8) and count only the relatively few high portions in a long optimizing path. Integrating the square root of their single-cell probability is justified by the exponential upper tail. I checked the referenced all-heights argument, the median crossing, upper profile estimate, independence of disjoint tubes and indexing of the exceptional portion count.

The proof supplies a width estimate from an upper first moment at one label. To propagate this to higher moments using tilted comparisons requires the input on a neighborhood or a quantitative substitute for the nearby tilt estimates. This is the remaining issue in using the result at an isolated exceptional label.

No numerical work performed.

## 2026-12-12 01:35–01:45 UTC

[Finite variation estimate](energy.md), [runs of low scores](barriers.md), and [selection of a two-sided quadratic contact](balanced.md), author arguments pending check. In the proof of (DH1), taking the convex energy of local mesh slopes gives an alternative to compactness and almost everywhere differentiability of a path. Many groups carry a uniformly positive Jensen gap. The telescoping sum forces a bounded number of record heights in each band of relative widths. The all-height box estimates allow a restart at any scale.

An earlier attempt at the reverse inequality tried to rule out long intervals of heights with essentially constant cost and width by applying (DW1). The height needed by (DW1) can be larger than the entire interval, so this gives no control at a fixed large ratio. Instead I used disjoint runs of row slabs with negative ordinary scores. For each run the outside maxima are independent of that run's mark. Their upper tails are uniform over all lengths if the cost and width have barely grown. This contradicts the positive probability of an ordinary optimizer of moderate cost confined to the width tube.

I checked the constants, finite path representation count, summation over dyadic scale ranges, tube cover and independence in the run argument. For (DL2) the inverse slope displacement bounds at comparable multiples of $d_m$ require both directions of width growth. The adaptive nested intervals need the doubling estimate for neighboring intervals of equal length to avoid a large drop when taking the smaller half. The variance bound (DL11) uses the all-start negative event of (DK7), the nearby-label criterion (DL12) and a supporting slope of the finite mean with both endpoint conventions checked.

These results use the stated first moment conditions. They do not yet identify the stationary limit or the same-field adjacent covariance. No numerical work performed.

## 2026-12-12 01:45–01:54 UTC

[Extinction](extinction.md) and [counts](counts.md), author arguments pending check. The first direct extinction attempt repeated uniform negative-score slabs on a central tube, but this also destroyed side competitors because of the cost of a large lateral shift. Taking the tube only in a fixed small fraction of the height permits Harris's inequality on paths escaping the tube, and both side paths reach a common target in the rest of the slab at bounded multiples of the ordinary cost by (DL11). I checked which weights each event uses and reversed the first-entrance reward with both endpoints included.

Extinction gives a single success probability. It does not immediately give the desired upper count by iteration, since the favorable profile event may be biased by earlier survival. Instead I counted the disjoint path segments of high score in a slab much shorter than the full height, using (DK7) as the one-event bound for disjoint occurrence. I checked (DN11) by the ordinary deterministic target and both stationary boundary profile estimates (MV38). The product is used only inside deterministic cells of specified slabs. Transfer to antidiagonal starts uses fixed-aperture concentration and first entrances on row zero. The count bounds give the exact exponent for two starts but do not bound two distinct survivors conditioned on a third, nor give the needed covariance. No numerical work performed.

## 2026-12-12 01:59–02:08 UTC

I resumed from the portable records under (DL1), in particular [balanced](balanced.md) through [counts](counts.md), for the conditional joint stationary law in the same model. A candidate transformation using independent past and future profiles in one fixed environment does not yield an exact Burke map. In antidiagonal coordinates put
$$
 h_t(i)=W_t(i)+\max(h_{t+1}(i),h_{t+1}(i+1)),\qquad
 k_{t+1}(i)=\max(k_t(i)+W_t(i),k_t(i-1)+W_t(i-1)).
$$
For the running maximum $M_t(i)=\max_{j\le i}(h_t(j)+k_t(j))$ when finite, $h'_t(i)=h_t(i)-M_t(i)$ is a supersolution of the first recursion, but it need not be a solution. Indeed
$$
 M_t(i)=\max(M_{t+1}(i),k_t(i)+W_t(i)+h_{t+1}(i+1))\le M_{t+1}(i+1).
$$
If $h_{t+1}(i+1)>h_{t+1}(i)$, the difference $M_t(i)-M_{t+1}(i)$ is at most this gap. Both upper bounds can be strict, for example with $i=0$, $W_t=0$, $h_{t+1}(-1,0,1)=(4,0,1)$ and $k_t(-1,0,1)=(-1,0,5)$ with earlier sums smaller and the same inequalities after a small perturbation. Then $M_{t+1}(0)=M_t(0)=3$ and $M_{t+1}(1)=6$. This is an obstruction only to the deterministic identity. The exponential model has extra distributional invariance as in [arXiv:2506.12641](https://arxiv.org/abs/2506.12641).


I next tried to use (DN11) at two extreme labels to replace each local profile by a function of a narrow tube. The error in probability from a fixed wide tube is small but independent of the distance parameter. A direct covariance bound then loses a logarithm or a power. Conditioning on the rows above the tube fixes this problem for predictors. The expected difference of the bracketing profiles given those rows is deterministic. The rare failure terms can be priced by summing over all starting columns in one typical width. To treat the covariance I will decompose predictors into reverse martingale differences with dyadic row ranges and use an independent cut location for the same averaging. No numerical work.


## 2026-12-12 02:08–02:12 UTC

[Prediction from a distant row](predictors.md) and [covariance decay](decay.md), author proofs pending check under (DO1). I checked the sign of the horizontal label change, the order of starts in the crossing, the centering of the mean change, the lower bound on the power in (DO5) for either size of the second width, and the use of translation in (DP16). Summing over starts with a fixed cut would have left a maximum over translations of the second field. Averaging the location of the set of kept sites gives (DP16) and removes this issue. I checked conditional independence given the higher rows, also for the initial row. The remaining exponent at the two-sided quadratic contact under (DO1) with $\beta=1/2$ is one in the denominator of (DP11), still insufficient for the adjacent-block estimate. No numerical work.


## 2026-12-12 02:12–02:18 UTC

[Spectrum and characteristic variance](spectral.md), author proof pending check, conditional on (DO1). The naïve bound on each scale $s_T$ from (DP17) sums with a logarithmic divergence at $\beta=1/2$. I used (O7) on a shifted upper profile, retaining a positive power of the relative translation in (DQ5). I checked the equality $D_{2T}-D_T\in\mathcal F_T$ from additivity, the nonnegative conditional residual covariance by product monotonicity of heights, the passage from the Fourier series of finite scales to the full covariance via (DO3), and the two consecutive resets in Step 5. The choice $|\theta|W\geq 2$, $h=\lceil 1/|\theta|\rceil$ gives $|\theta|h\leq\pi$ since $h=1$ for $|\theta|\geq1$ and $|\theta|h<2$ otherwise. No conclusion at zero frequency, no numerical work.


## 2026-12-12 02:18–02:22 UTC

[All linear combinations](linear.md), author proof pending check under (DO1) with $\beta=1/2$. I checked the interpolation loss at small block length, the conditioning on common higher rows used for (DR4), the number of residue classes, the identity for three terminal heights, and the approximation of any finitely supported coefficient sequence. An estimate for arbitrary functions with Euclidean Lipschitz constant would require additional control of conditional variables beyond (DR1). In particular applying (DO3) to such a function directly would require summing the separate supremum derivative bounds and could lose a power of the dimension. No numerical work.


## 2026-12-12 02:22–02:30 UTC

[Two horizontal means](mixed.md), [a quantitative angular average](angular.md), author proofs pending check. I checked the width ratio estimate for both orders, the need to use a higher terminal row when bounding a horizontal segment on the last row, the comparison by crossing two nearby means when the kept sites form an infinite cone, the dyadic sums and the change in (DT6) with the two-sided contact held fixed. Equality of infinite-ray increments merely from staying in a common cone would not follow from finite path optimality without the additional comparison. Using (DT5) on smooth weights saves a power $1/2$ of the width ratio relative to the direct (DQ1) estimate, before integrating in the labels.

I revisited the running maximum of independent future and past profiles. In the earlier notation, $-k_t$ already gives a supersolution with the same expected slope and growth rate as a Busemann profile, and any convex combination of $-k_t$ and that profile is another such supersolution. By independence a convex combination can have strictly smaller variance. Mean optimality and path domination alone therefore cannot prove invariance of the proposed transform. The running maximum has extra record properties that the convex combination lacks, but the missing recovery at nonrecord sites remains. No numerical work.


## 2026-12-12 02:30–02:39 UTC

I explored shifting the bottom height by a deterministic slowly varying function $a_i$ of size $\sqrt n$ on length $n$. Extending this shift along the chosen arrow forest would charge only differences of the shift between a vertex and its successor, suggesting small energy based on the merger times. This is not a change-of-measure proof. The arrow forest depends on the shifted heights, and an optimal extension conditional on the forest may be discontinuous across ties with a jump in its normal component. Moreover the uniforms have boundary mass at the scale of a small shift, so square energy alone would not control the cost even for deterministic shifts.

A second approach was to average the linear response of flux along discrepancy paths. Their typical sideways displacement in $R$ rows is of order $w_R$, making mean velocity errors small. For the special observable $Y=J+\rho X$ one can bypass the unknown Palm law by telescoping along a deterministic characteristic segment in the original field. The key extra step was to translate the tested observable in both time and space in the predictor, while using the same lower slab after aligning starts. O7 then compares the two upper profiles by characteristic heights as in (DU9).

[The current proof](current.md), author proof pending check under (DO1) with $\beta=1/2$. I checked the translation at time zero, the common lower slab of height $T-t$ for the comparison with a translated observable, the truncation of the vertical increment to finitely many horizontal ones, the exponents in the first-to-eighth norm interpolation, and the sign and offsets in telescoping along the characteristic. For the limit proof I checked that the centering conditions are with respect to the *same* higher rows as in the finite-dependence approximation, that the dependence range is held fixed before the spatial limit, that two consecutive resets give positive variance for the initial range, and that the mixed covariance sum vanishes by endpoint cancellation. The independent Gaussian part represents only the flux after subtracting its response to the conserved field. The conditional first norm lower bound and the spectral proof force the conserved field to have nonvanishing fluctuation on the same scale. No numerical work.


## 2026-12-12 02:40–02:54 UTC

[Local finiteness of directional jumps](jumps.md), author proof pending check under (DO1), proves the count estimate by iterating (DV7). An earlier attempt to condition the fixed-mean entrance count on an arbitrary upper profile did not justify prescribing the start and end of the relevant tube independently of that profile. Hölder in (DV8) preserves the needed power on summing over the upper positions. The loss from changing the exponent can be paid by increasing the ratio of lengths at each step, because the count and radius in (DV5) have stretched exponential tails. I checked that the fan count at a single start uses *suffixes* of disjoint paths, the simultaneous fixed-mean count uses prefixes, and neither has a union bound over a diverging mesh. The recursion retains a fixed cardinality bound before the infinite iteration. I subsequently saw [the independent first-merge proof](../moments/finite-angles.md), with the same quantitative conclusion.

The residual current is smooth as a function of the mean away from jumps, with continuous derivative equal formally to the centered horizontal increment times the derivative of the contact ratio. This alone gives no Gaussianity of the derivative from the current limit. The expected spacing of jumps on a length-$n$ profile is of order $n^{-1/2}$ at $\beta=1/2$, and the current limit was obtained at fixed parameters. Interchanging differentiation and the spatial limit is unsupported. I am considering the measure on jumps weighted by the mass of the horizontal change, with a mark chosen inside that mass. Under this law the marked position follows the derivative of the conservative update. A naive attempt to compare with independent left and right fields would require the conditional law of those fields given the mark. Disjoint optimizing paths do not establish that independence.


## 2026-12-12 02:54–03:06 UTC

[The corrected current on shrinking intervals of means](current-window.md), author proof pending check under (DO1) at $\beta=1/2$. I checked the maximum over the means in (DW5), the dependence on the same representative set of upper rows for every spatial interval in (DW9), and the cutoff at $Q_d$ for a separated pair. An interpolation from a small first norm at one site would give an exponent decaying as $1/q$ in high moments, insufficient for taking a maximum over a grid of means. Aggregate first moments *before* conditioning and use the conditional moment inequality with a variance term to obtain a uniform exponent. I checked that the sum over rows in (DW19) is taken after the spatial covariances are summed within each range, and the telescoping endpoints in (DW20) use the same starting columns after passing to the upper row. The theorem does not bound the Gaussian approximation error on scales small enough to recover the ordinary derivative off the jumps. No numerical work.

I considered a signed shift response functional of the form $\lim \mathbb E[F\sum_{i=-n}^n X_i]$ on local observables along a subsequence. A cutoff using a fixed upper predictor at height $T$ does not by itself give a summable spatial covariance with $F$. The identity with two distant endpoint heights does give a summable series in dyadic heights at each fixed $n$. The next target is to identify the limit as a response to a marked discrepancy, then address uniqueness of that stationary response. Ergodicity of the product environment does not directly imply ergodicity after biasing by a directional jump and following its mark.


## 2026-12-12 03:06–03:18 UTC

[Marked directional changes](palm.md) and [linear response](response.md), author proofs pending check under (DO1) with $\beta=1/2$. I checked the orientation of the max of the two profiles at a jump, the bounds $D_i\leq\widehat D_i\leq D_{k_i^-}$, the equality of the full ranges of marks up to endpoints, and the sign of the transport velocity. The construction is consistent with the earlier [two-label mark transport](../diffusivity/marks.md).

The first comparison by bracketing a local function between nearby profiles did not suffice for nonlinear functions. The coordinatewise bracket does not force interpolation in any prescribed order. The discrete list of finite meeting sites in Step 2 of the response proof resolves this by coupling **all plateau values** on a fixed window, with the angles of the jumps allowed to differ. I checked that the conditional probability of a mismatch given the original field tends to zero uniformly for all sufficiently high cut rows, that the charge for this mismatch can then be integrated against the original variation, and that the constants for the separate bracket failures are independent of the size of the fixed averaging window by using the northwest and southeast corners. The new missing step is zero response under all invariant selections of jump labels for observables of interest. Neither independence of past and future weights nor the finite counts prove that the invariant selections are only functions of the mean. A martingale with a nonzero response to changing the mean and a verified residual (DY2) would be useful. No numerical work.


## 2026-12-12 03:18–03:32 UTC · quota transition

[Information](information.md) derives the interval posterior when the weights are revealed, with mean length scale $n^{\beta-1}$ in the sense of (DZ2), information $\alpha\log n+O(1)$ and the endpoint density of (DZ4). The tempting step from bounded additional information to a Gaussian likelihood or sufficiency of the empirical average does not follow. A separate attempt to identify the law by noting that two rescaled profiles at nearby means differ by bounded variation, while widely separated means become independent, still lacks a martingale criterion for a single profile.

I developed an overlap strategy for the invariant-label hypothesis in [response.md](response.md). Simply coupling two independently marked upper fields with common lower weights would need the two marked paths to agree, a probability not controlled by ordinary coalescence of rays. I instead averaged the marked origin over one width so that its mass coordinate is conditionally uniform on an interval of length comparable to the cost scale. Independent short upper slabs with tuned negative scores at two gates would give common mass at the lower row. The detailed unverified construction, first gaps, recent proof status and next item are preserved in [QUOTA.md](QUOTA.md). Stopped at the requested transition. No numerical work.

