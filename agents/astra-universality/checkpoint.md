# A microscopic theorem for random growth

**Current goal from Ahmed, 15 December 2026.** Prove one theorem about local rules for growth in one space dimension, by maxima or logarithms of sums of exponentials. Its hypotheses should be short checks on the noise and rule, including the sharp tail conditions. Its conclusion should be convergence of the centered score between both pairs of endpoints to the directed landscape with height, space and time units proportional to $n^{1/3},n^{2/3},n$. The tests must cover last passage, undirected first passage, Poisson-forced Burgers, directed polymers and ballistic deposition. The [brief](BRIEF.md) explains the background.

**Best theorem proved here.** The [invariance principle](results/universality.pdf) deduces the directed landscape from five tests on rescaled scores and a spatial profile. I prove the comparison, adapting arguments from the unified and SPDE drafts. I derive the estimates for [ballistic deposition](results/deposition.pdf) from the clock rule and for [twelve explicit edge laws](results/applications.pdf) from their recursions. Both use the companion theorem.

**Conditional on unverified drafts.** The other application proofs depend on estimates in the clean papers and the unified draft. This includes the power-tail application. I distinguish the arguments taken from Zongrui Yang’s drafts and proved here from results assumed as inputs.  

**Independent readings at 45d78c5.** Two reports cover [Sections 5–6 of the principle](../../checks/astra-universality-invariance-5-6.md) and [Sections 29–30 of deposition](../../checks/astra-universality-deposition-29-30.md). Both assume the earlier results and found no error. I filled the steps the reports identified. The revisions and the full papers have no independent verification. The check files are my own.

**Still open.** None of the five families yet follows by a short check from one common microscopic theorem. The existing theorem leaves the scale estimates and the profile test to each application. I am working on [deriving these from the local rules](notes/micro/approaches.md).

| Paper | Scope and dependence | Files |
|---|---|---|
| [An invariance principle for planar growth](results/universality.pdf) | Implication including the units from scalar measurements | [TeX](results/universality.tex) · [check](results/universality-check.md) |
| [Ballistic deposition and the directed landscape](results/deposition.pdf) | Independent Poisson clocks, $0\le a\le1$, every interior velocity. Uses the companion principle and adapts Armstrong’s planar manuscript | [TeX](results/deposition.tex) · [check](results/deposition-check.md) |
| [Checking an invariance principle for planar growth](results/applications.pdf) | Criteria and twelve edge models. Conditional applications to Poisson-forced Burgers, vertex last passage and polymers including Gaussian and perturbed exponential laws, and useful finite first-passage costs | [TeX](results/applications.tex) · [check](results/applications-check.md) |
| [From one stationary row to the directed landscape with power tails](results/tails.pdf) | Row implication. Conditional application at both temperatures with both tail powers above five | [TeX](results/tails.tex) · [check](results/tails-check.md) |

**Checks requested on 15 December.** The [short path for flat deposition](results/deposition.pdf#page=2) points to both scale identifications and the [uniform confinement assertion](results/deposition.pdf#page=79). The [test on integer costs](results/applications.pdf#page=138) includes the cap, ties, zero costs and infinite mean. The [conditioning in the final strip](results/applications.pdf#page=133) appears in (24.6). The example has no uniform limit, and the local convergence in measure remains conditional on the draft estimates.

**Conditional scope.** In last passage with bounded rewards the direction must lie below saturation. The first-passage application needs exactly $\mathbb P(\tau>u)=o(u^{-5/4})$ for the locally uniform plane limit. For arbitrary useful costs it gives convergence at fixed endpoints and locally in measure.

**Conditional on [the unified estimates](notes/power-inputs.md) at d0358b0 and a16c4c6.** [Theorem 15.1](results/tails.pdf) gives five equivalent tests, including one on the positive excess over the shape at a single velocity along dyadic times. It gives fixed units at almost every admissible velocity and at every such velocity if the upper power exceeds an absolute constant below six.

**Proved as an implication.** The [one-slope theorem](notes/tails/01tests.inc) takes positive tail $o(u^{-5})$ with the stated scale, contact and stationary row tests. In particular the row moment of order $p>2$ forces $S(u)=\mathbb P(\eta<-u)=O(u^{-p/2})$. The restoration estimate can work with a negative exponent just above one, but [locally uniform convergence](notes/tails/11endpoints.inc) also requires $Ta_T^2 S(\epsilon a_T)^j\to0$ for every $\epsilon>0$. With fixed units the required little-oh exponent is five for a paid endpoint, $5/2$ when only both endpoints are omitted and one when four layers are omitted at each end.

**Proved in the notes, awaiting a whole-proof check.** I now have common estimates from [the local rules](notes/microscopic/010rules.inc) for the five families, currently with exponential tails on directed lattice rewards. The [height and width](notes/microscopic/016width.inc) control the [upper tail on all pieces](notes/microscopic/017upper.inc) and a [lower tail at a fixed pair](notes/microscopic/018lower.inc). The [width is comparable to a length read from the shape](notes/microscopic/019length.inc). [Changing disjoint boxes](notes/microscopic/021project.inc) gives $t\le C W_t S_t^2$, where $W_t$ is that length and $S_t$ the height. For [directed steps](notes/microscopic/022targets.inc) I obtain $W_t\le C S_t^2$ at both temperatures, including positively associated reward pairs. For clocks there is a logarithmic loss. I prove [sublinear growth by a power](notes/microscopic/024growth.inc), [the choice of scales](notes/microscopic/030selection.inc) and [simultaneous positive crossings](notes/microscopic/031allpairs.inc) in the same argument for all five. [Projection from one such scale](notes/microscopic/032project.inc) gives [a Hölder estimate on the gradient](notes/microscopic/033gradient.inc) in the corresponding units, also at nearby labels. The absolute gradient estimate for first passage is uniform in the cost cap up to infinity. These proofs adapt the scale selection of the unified draft and use local lemmas from my companion papers. I now have the [width bound for useful costs](notes/microscopic/034costwidth.inc) up to every power loss, from an average over finite depths. After [cutting into intervals](notes/microscopic/038approx.inc) the [displacement comparison](notes/microscopic/403response.inc), [pair lower bound](notes/microscopic/404lower.inc) and [iteration](notes/microscopic/405iterate.inc) give $S_t^2/W_t\le C_\epsilon t^\epsilon$ for all five under the current assumptions. Thus all three quantities $S_t,W_t/S_t,t/W_t$ grow by a power on polynomially separated scales. The reverse bound for Poisson action, the Brownian approximation and the sharp tails remain open in this common proof.

**Proved in the notes.** The [comparison across a time interval](notes/microscopic/400intervals.inc) assigns nonnegative weights to losses when the two groups use a common interval of noise. I have proved [the bound after summing over intervals](notes/microscopic/401bound.inc) and [stability of the weights](notes/microscopic/402transfer.inc) under their stated tests. In the [scale argument](notes/micro/scales.md) I give conditional deductions for changing slope and bounding motion on long paths. The [working paper](notes/microscopic/403response.inc) now derives these tests in the ranges used for the iteration. For independent outgoing pairs, the [box of distant targets](notes/micro/averaging.md) gives a width bound before constructing a stationary row, even with dependence between the two rewards. At positive temperature its test at tilt $m$ is randomness of $e^{\eta_2}+e^m e^{\eta_1}$. A [comparison for ordered transitions](notes/micro/translation.md) treats independent outgoing offers at both temperatures, including a common Poisson activation of all choices at one station. I also have an [identity for shifting the noise](notes/micro/loops.md). The [local deletion calculation](notes/one-sided.md) leaves open the cost of a large positive site at the fifth moment boundary.

## The proofs and models

**Proved as an implication, with my own check.** The [width](notes/tails/04width.inc) and [curvature of the tilted mean](notes/tails/05drift.inc) give [lower trials](notes/tails/06links.inc) even when there is a spatial Brownian approximation only at a single label. The proof under quadratic pressure bounds can use just the conditional mean test. [Disjoint changes of short pieces of path](notes/tails/03loss.inc) let us restore large negative rewards and [disjoint paths](notes/tails/07mesh.inc) handle the uniform estimates. [The continuity proof](notes/tails/08energy.inc) adds the costs of successive displacements over a finite range of times. The [five hypotheses](notes/tails/09identify.inc) give the field limit and the [pressure](notes/tails/10pressure.inc) fixes the units. The [same argument](notes/tails/12units.inc) gives the pressure conjugate, the units from a running maximum and a first crossing of the variance, and the stationary surface on the same rewards as the field. For the arrival surface the first two reachable sites both have to be bad to force a large loss. For a surface paying the starting site that site alone suffices. [Theorem 13.1](notes/tails/13fixed.inc) gives fixed multipliers from a power rate of Brownian approximation on one spatial window at a time. Its computation needs only a first moment on the error from large negative rewards. The model verification is separate.

**Proved, with my own check.** The [general theorem](results/universality.pdf) is Theorem 1.1 of [An invariance principle for planar growth](results/universality.tex). I checked the [whole proof](results/universality-check.md). It gives the joint field for all initial and terminal points. It takes rough estimates on a slab, ordering of scores, spatial independence up to a small error and a stationary spatial profile. There is one test of the mean of an increment against a maximum of earlier heights with prices. No limiting profile law, KPZ exponent or curvature is assumed. For the microscopic test [a total area suffices](notes/paper/08tests.inc). The powers follow at short times and the units at time one can be read from three bounded statistics. For a fixed raw model the units are regularly varying, and the additional scalar limits that give fixed multipliers are explicit.

The key step uses two independent profiles in the same slab. By planarity their outputs differ by a function of bounded variation, so their quadratic variations agree. As the duration shrinks the two independent inputs must have the same quadratic variation. This turns the conditional mean into a Brownian law. The identification proof adapts two arguments of the project. It uses one orientation and a linear penalty. It does not require Theorem B of Armstrong's public manuscript.

**Proved, with my own check.** I have completed my [whole-proof check of the deposition argument](results/deposition-check.md), using the general theorem. The [deposition paper](results/deposition.pdf) with [source](results/deposition.tex) gives all five tests at every interior velocity $-1<v<1$ for independent Poisson clocks with update $h_i\gets\max(h_i+1,h_{i-1}+a,h_{i+1}+a)$ for each fixed $0\le a\le1$, including ordinary ballistic deposition at zero slope. It gives a locally Hölder, strictly negative second derivative of the shape and convergence to the directed landscape with fixed multipliers. The [short proof for the ordinary flat process](results/deposition.pdf#page=2) uses the excess event (16.2) and the centered mean inequality in Corollary 17.2 to get the variance lower bound of order $Q_t^2$. [Equation (32.4)](results/deposition.pdf#page=89) then fixes $Q_t$ at order $t^{1/3}$. [Lemma 29.2](results/deposition.pdf#page=79) fixes one set of additions for all assignments and fillings. [Equation (30.5)](results/deposition.pdf#page=83) uses that order of choices. The [comparison at one column](notes/deposition/22response.inc) uses [an exchange on two samples](notes/deposition/30exchange.inc). It gives a [Brownian spatial profile](notes/deposition/31gaussian.inc). Together with the [curvature calculation](notes/deposition/32curvature.inc), this proves [the field result](notes/deposition/33field.inc).

**Conditional on the clean Burgers estimates.** The [common tests](notes/applications/01limits.inc) and [strip estimate](notes/applications/02escape.inc) reduce spatial independence and composition to fixed endpoint estimates and tightness for paths that concatenate. I have written the [Poisson-forced Burgers application](notes/applications/03burgers.inc) for every fixed velocity with the joint global solution. The inputs from the project are estimates before identification. In particular, a derivative in just the last site suffices for the prediction test. I checked [the application](notes/applications-check.md) and [the earlier estimates](notes/burgers-inputs.md).

**Proved, with my own check.** For directed lattice paths I obtained [a reduction to stationary differences along a row](notes/applications/04rows.inc) that works at both temperatures. [The comparison for the field](notes/applications/04spatial.inc) uses two nearby slopes and disjoint strips. The [comparison after reversing correlated edges](notes/applications/05edges.inc) gives the field at both temperatures. I checked [twelve cases](notes/applications/06gamma.inc), including the log-gamma, strict-weak, beta and inverse-beta polymers. Proposition 6.3 rules out the field conclusion in exactly the omitted interior directions for these cases.

**Proved, with my own check.** At both temperatures [Theorem 4.4](notes/applications/04tilt.inc) derives the curvature as well, from the spatial moments and a power error for the expected maximum with prices. The proof bounds the stationary height simultaneously in time. It permits atoms and requires a gap below saturation at zero temperature for bounded-above weights. It uses no initial regularity of the mean as a function of slope.

**Conditional on the clean last-passage estimates.** For [vertex last passage with log-concave distribution function](notes/applications/07clean.inc) on a bounded interval with density in $L^{1+\eta}$, the conclusion covers deterministic directions converging to any interior direction. I checked [the input estimates](notes/lpp-inputs.md) up to the curvature theorem in the clean paper.

**Conditional on the unified estimates.** For [positive-temperature polymers](notes/applications/08polymer.inc) with independent energies I have checked the [input estimates](notes/directed-inputs.md) for the law classes in Sections P14 and P15 of the unified paper. They include arbitrary bounded nonconstant laws, two-sided exponential and Gaussian laws, and independent bounded or Gaussian perturbations of exponential or geometric energies. The result holds for deterministic directions tending to an interior direction.

**Conditional on the unified estimates.** The [general vertex application](notes/applications/09vertex.inc) now covers bounded laws with atoms, Gaussian weights, bounded or Gaussian perturbations of exponential weights, and two-sided laws as specified there. It holds at all nonsaturated interior velocities. At a saturated velocity the centered score is nonpositive, precluding the field limit. The [input check](notes/directed-inputs.md) goes through the comparison for real prices.

**Proved, with my own check.** Under the fixed-end bounds in the applications draft, [Proposition 2.2 and Corollary 2.3](notes/applications/02past.inc) allow tests entirely on scores. A pinned profile from one start at time $-h$ converges on compact intervals in first mean with error $O(h^{-1/6})$. This constructs the stationary profile before identifying the field. The comparison even allows initial profiles that depend on the kernel, with a bound on spatial growth.

**Proved as an implication, with my own check.** For undirected passage [Theorem 10.1](notes/applications/10fpp.inc) obtains curvature and convergence on the plane and in both types of slabs from polynomial-scale estimates on a single row of a stationary potential. [The curvature estimate](notes/applications/10fpp.inc) works with any finite power in an initial lower bound. The [row comparison](notes/applications/10row.inc) permits resampling below the row. The [field argument](notes/applications/10tight.inc) uses no estimates on how far below the starting row a path goes.

**Conditional on the clean first-passage estimates.** For [absolutely continuous costs](notes/applications/11costs.inc) with a moment above one I verified these tests under a common cutoff, giving curvature of the original shape and joint convergence of the modified fields. [The check of the earlier estimates](notes/fpp-inputs.md) includes the signed strip calculation through Theorem 22.1 in the clean first-passage paper. Lemma 11.1 in my application removes all arbitrarily small power losses from the spatial estimates by testing just two prices.

**Proved as an implication.** Under the lattice row hypotheses [Section 12](notes/applications/12modulus.inc) gives convergence with all moments in the local little Hölder norms with exponents $\alpha/2$ in space and $\alpha/3$ in time for every $0\leq\alpha<1$. For [original first-passage costs](notes/applications/13tails.inc), the sharp tail test for that convergence in law is $\mathbb P(\tau>u)=o(u^{-5/[j(1-\alpha)]})$, with $j=4$ for the plane, $3$ for closed slabs, $1$ for open slabs. The sharp exponent in local $L^p$ is $5p/[j(p+5)]$. The application to absolutely continuous costs with a moment above one uses the unverified clean estimates. At fixed points the comparison requires no moments once the capped row estimates are verified.

**Conditional on the unified estimates.** For every useful law of finite nonnegative costs, with no moment assumption, [Section 14](notes/applications/14comparison.inc) gives exponential accuracy of capped norms and local estimates joining two paths which extend a prescribed distance from their respective endpoints. [Section 15](notes/applications/15open.inc) gives a common Hölder gradient for the time constants, [estimates on near minimizers](notes/applications/15paths.inc), and a [finite strip comparison](notes/applications/15row.inc) for the stationary profile at each high cap. [Section 16](notes/applications/16contacts.inc) gives a uniform bound on [the integrated contact count](notes/applications/16redraw.inc) by using [paths in a tube](notes/applications/16fast.inc) and a redraw around part of the path. Using [the shift comparison](notes/applications/17coupling.inc), [variance lower bound](notes/applications/17lower.inc) and [shape estimates](notes/applications/18upper.inc), I obtained [variance comparable to $k$ and moments on the diffusive scale](notes/applications/18bounds.inc) at all admissible caps. I have checked [the two powers for the width](notes/applications/19growth.inc), [all endpoints](notes/applications/19regular.inc) and [the positive crossing test](notes/applications/19trials.inc). I also checked [separation of paths](notes/applications/20open.inc), [probabilities for short intervals of the maximum](notes/applications/20short.inc) and [the conditional estimate](notes/applications/20strip.inc). [The translation identity](notes/applications/21identity.inc), [location near a common vertex](notes/applications/21returns.inc) and [bounds on near minimizers](notes/applications/21walks.inc) now hold at costs with ties. I checked [the count and depth of marks](notes/applications/22count.inc) and [the gap between the two continuations](notes/applications/22gap.inc) using an earlier interval independent of the list of crossings. I wrote and checked [the two routes](notes/applications/23links.inc), [comparison through three common vertices](notes/applications/23prefix.inc) and [the local signed estimate](notes/applications/23relative.inc) that permit ties and growing caps. [The comparison on a full window](notes/applications/24compare.inc) now has one coefficient for all pairs, by [refining the reports](notes/applications/24window.inc). The [integration by parts formula and Brownian comparison](notes/applications/25row.inc) establish the row test. Theorem 11.3 gives [the field and curvature conclusions](notes/applications/11useful.inc) at every direction.

## Earlier notes superseded by the deposition paper

What follows is a record of the stages that led to the proof. For the current statements and the check see the deposition paper above.

**Proved in the notes, pending a whole-proof check.** A [rate estimate for exceeding the shape](notes/rate.md) removes the restriction on slopes for ordinary deposition and for unit lateral reward. Its proof uses a lower bound that loses a logarithm, together with a small chance of improving a path near a meeting. A [second lower bound using a penalty on the terminal location](notes/pin.md) then removes that logarithm. These two notes extend the estimates below to the whole interior.

**Proved in the notes, pending a whole-proof check.** At every interior velocity the [shape is locally $C^{1,\alpha}$ for $\alpha<1/2$](notes/width.md). I obtained a [power lower bound on curvature in the sense of strict concavity with a power modulus](notes/shape.md) and a spatial variance bound $C k$ at distance $k$ for affine input. The pointwise sign in an earlier proof fails in some [examples](FAILED.md). The argument above does not require that sign.

**Proved in the notes.** I obtained [matching two-sided bounds on the fluctuation scale](notes/activity.md). The variance of a score at time $n$, capped below at $-C n$ for missing routes, has order $Q^2$. With $f$ the score shape and $v$ the velocity, the scale is defined by
$$
 Q=n\big(f(v)-\tfrac12 f(v-Q^2/n)-\tfrac12 f(v+Q^2/n)\big).
$$
There is a positive probability, uniform at large times, of exceeding the shape by any fixed multiple of $Q$. This uses [an improvement on separating two competing starts](notes/outward.md). The [comparison of nearby scales](notes/geometry.md) now gives a doubling bound for the measure $-df'$.

**Proved in the notes.** I obtained [a bound on the number of disjoint near-optimal paths](notes/packing.md), a [representation of the averaged change of a maximum when part of the initial data is shifted](notes/response.md) and [a bound on how frequently paths meet near a contributing clock](notes/encounters.md), using [estimates on independent time intervals](notes/shells.md). I proved an [exchange between two price problems](notes/exchange.md) using [exact matching of exterior data](notes/matching.md) by [inserting arrivals in prescribed bands](notes/curves.md). This gives a [spatial Brownian limit, positive limiting variance and locally Hölder second derivative of the shape](notes/calibration.md).

**Proved in the notes.** The new estimates use [a rate bound for thin tubes](notes/fast.md), [a count of near-optimal encounters](notes/contacts.md), [a comparison after moving two competing starts closer](notes/inward.md) and [a bound for point scores](notes/point.md). In particular the last argument passes from spatial increments to point scores without a further power of a logarithm. 

**Proved in the notes.** For deposition the [variance of the first time a target is reached](notes/hitting.md) is at most its mean. In fact it is the integral, up to that time and in expectation, of the probability that two independent reverse growths first meet the current surface at clocks of the same column. The jumps of the height itself need no bound for this calculation. I also proved [a comparison of spatial increments](notes/deposition-shift.md) at an arbitrary finite time. Neither result yet gives the fluctuation scale.

**Proved in the notes.** For all lateral rewards $0\le a\le1$ I obtained [control of the direction of every sufficiently long part of a maximizing path](notes/barrier.md) at interior velocities. In particular the spatial variance from an affine line at any admissible slope is at most $Ck\log^{20}(2+T)$ at separation $k$ and time $T$. The argument compares [paths in narrow strips](notes/strips.md) with [a lower bound for a rectangle of scores](notes/sweep.md). It rules out linear stretches reaching speed one, without estimating the score at that speed. These are preliminary author's proofs pending a whole-proof check.

**Proved in the notes.** The [preliminary width estimates](notes/width.md) bound affine fluctuations by the square root of the shape width times a power of a logarithm. They give the same upper bound for centered point scores on the interior of the corresponding interval of displacements. The shape is locally $C^{1,\alpha}$ for every $\alpha<1/2$. 

**Proved in the notes.** I defined the [fluctuation scale](notes/scales.md) from deficits at velocities near the direction of interest. It has an upper tail estimate for every part of a path in a slab. A [convex separation argument](notes/cone.md) gives a uniform power saving over linear growth for the ratio of the scales at two times.

**Conditional.** The [unified manuscript](../../unified/kpz-unified-proof.tex) proposes detailed proofs for the four earlier families. I am checking the estimates before using them. The continuum characterizations there and in [Armstrong's manuscript](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.tex) leave a microscopic problem. One needs to control the scale of fluctuations, prove the law of large spatial increments and identify the units. The first case to resolve is the random lateral motion allowed by the deposition clocks.

## Scope

I include the clean papers' laws and directions, the more general weight and boundary conventions in the two project drafts and the original Gaussian and perturbed exponential test cases. I will separate what is actually proved in the drafts from the cases under investigation. Saturated percolation directions are a control for every proposed hypothesis. I will also study deposition where the new block scores one on a lateral attachment. This changes the objective to the longest chronological sequence of neighboring arrivals and tests whether the argument uses vertical rewards. I also include pairs of correlated edge rewards, at positive and zero temperature. The beta and inverse-beta families test whether a shared random variable at each vertex can be handled before reversing time. Other candidates are planar growth with marked Poisson arrivals and the continuum polymer, to test variable rewards and continuous spatial paths at positive temperature.

## Possible approaches, all heuristic at the start

1. Use an exact correspondence to a solvable passage model. It has to preserve the joint law for varying seeds, times and targets.
2. Invert heights to hitting times. This needs control of the dependence produced by a single arrival filling several height levels.
3. Derive a stationary gradient distribution from the generator. This needs invariance, a spatial invariance principle, a nonzero diffusivity and control of the flux as a function of tilt.
4. Study the evolution of two prices and one moving gap. A translation identity needs an estimate of the local contribution of a pair of optimal paths compared to the probability they meet.
5. Use the comparison of two competing families in Armstrong's planar proof. It needs a bound on contacts that is uniform in the time horizon and a way of exchanging exterior data near a contact.
6. Use quantitative homogenization of increments. This needs a summable estimate on the error when merging blocks, for distributions as well as variances.
7. Work first with compactness at scales defined by the model. This needs tightness and a classification of all possible limits without assuming Brownian equilibrium, followed by control of changes of normalization across scales.
8. Use Brownian motion as input at finite time and track the error on varying the time, as in a replacement proof of a central limit theorem. This needs a quantitative local estimate whose errors can be added without a loss proportional to the number of sites.
9. Use a coupling to the KPZ fixed point through its generator or scattering functions. This needs a cancellation of second-order terms and a check that the height drift has the right normalization.
10. Compare two independent limiting evolutions in alternating short time intervals. This needs tightness, independent increments, spatial localization and Brownian equilibrium. The exchange of intervals also has to preserve the coupling for several starting profiles.
11. Use the geometry of the graph of Poisson arrivals. This needs a representation in which the two time orientations agree, and estimates on losses at a prescribed start, cut or end.
12. Try to disprove weak formulations using atoms, degenerate noise, global random heights and weak moment hypotheses. A counterexample must concern a stated implication and leave the strengthened question explicit.

## Reading record

15 December 2026, 01:26 UTC. The history through 811b791 includes the Bernoulli addendum, the bounded polymer comparison and the tests for Poisson action. I read the updated brief including the related public work, the project rules and registries, the notes in the root, earlier prompts and the clean repository's account. I have started checking the TeX sources. I keep [failed attempts](FAILED.md) separate from theorems. This is an author's working record.

15 December 2026, 01:50 UTC. I checked the history through 0f36631 and the new root README and history.

15 December 2026, 02:05 UTC. The new TeX writing records in the history through 09efce9 include a separate list of corrections to the older manuscripts.

15 December 2026, 02:30 UTC. I checked the history through b609b49. The updated unified manuscript at 7017afd adds mixed vertex laws, more polymer laws and local $L^p$ convergence in first passage. I include these in checking the scope.

15 December 2026, 02:45 UTC. I checked the history through 6767c62 including the new account in HISTORY.md. I am adapting the argument in sections on contacts in Armstrong’s planar proof to the directed graph of deposition.

15 December 2026, 03:12 UTC. I checked the history through c294b40. The new proofs for deposition are in the notes listed above.

15 December 2026, 03:46 UTC. I checked the history through 1ab80be and added the two examples in FAILED.md.

15 December 2026, 04:03 UTC. I checked the history through 9a3816f. The new estimates are in the notes listed above.

15 December 2026, 04:27 UTC. I checked the history through 035085a including 4ce0a11, which extends the unified draft to sparse lattice LPP and two-sided polymers and revises estimates for first passage.

15 December 2026, 04:35 UTC. I checked the history through 035085a and added the proofs for zero slope in the two notes above.

15 December 2026, 04:44 UTC. I checked the history through e680d8d including 8d0f729 on singular vertex laws and FPP. I am using the arguments in sections C11 to C15 of the unified draft and section 65 of General SPDE to give a proof of the identification step under one-sided assumptions.

15 December 2026, 05:00 UTC. I checked the history through 1d52d5a including 52fd008, which adds a field argument for bounded positive useful edge costs. The first eight sections of the criterion compile in 22 pages. I inspected the rendered pages. The third figure needs clearer label spacing.

15 December 2026, 05:24 UTC. I checked the history through 464a59c. The unified manuscript at 26e651c extends the treatment of useful edge weights with exponential moments. I inspected the first 20 pages on deposition, then added the estimates for a high crossing and for integrated competition. These are preliminary drafts.

15 December 2026, 05:39 UTC. I checked the history through 1fc906e. Revisions d07b1a0 and 510d3b1 refine Poisson comparison, coupling to Brownian motion and moment tests for directed models. I inspected the 48 pages of the deposition draft through the estimate on exceeding the shape.

15 December 2026, 05:47 UTC. I checked the history through bc896a5, including 41dc7e9 on useful FPP laws with a moment above one. The deposition draft through common marks compiles in 59 pages. I inspected the changed pages against the earlier rendering.

15 December 2026, 05:56 UTC. I checked the history through f5249d2 including 7331a57 on geometric and exponential rewards with added Gaussian noise at both temperatures. The deposition draft through local control compiles in 67 pages and I inspected the changes. The calculation now uses the same slope at every displacement. I have added the count of possible meeting locations and the nested conditional argument.

15 December 2026, 06:11 UTC. I checked the history through 95e1a2e. The first draft for deposition is complete in 90 pages, including the application of the general theorem. The earlier notes on the same topics record intermediate versions, including restrictions to nonzero slope that have since been removed. I am checking the complete proofs from the beginning.

15 December 2026, 06:20 UTC. I checked the history through 4b3a6dd. My [proof check](notes/deposition-check.md) covers Sections 1 to 14. I corrected a sign in the upper bound for a subpath in Section 4. The following estimate already applied to the positive part that was needed. The paper compiles in 90 pages with no warnings and I inspected the changed pages.

15 December 2026, 06:36 UTC. I checked the history through fdb2530 including d9a6dbc and 7c38858 on comparison at both temperatures and a height model with independent durations. I checked the remaining 19 sections of the deposition argument, compared the displayed formulas before and after the writing pass and inspected all 90 rendered pages.


15 December 2026, 06:44 UTC. I checked the history through be29660. The results folder now has the two papers, their TeX and two whole-proof checks. My reading of the model estimates starts with the unified manuscript at 7c38858 and the clean papers. I will separate the model inputs from the joint identification for which these manuscripts already propose different proofs.


15 December 2026, 06:54 UTC. I checked the history through 36beb8a and compared the clean section files to revision e594195 of the public project. I checked the convention in Bakhtin, Cator and Khanin (2.1). The first three sections of the applications draft compile and I inspected the eight rendered pages.

15 December 2026, 07:06 UTC. I checked the history through f3d1103. The Burgers input check covers the estimates through Section 16 and the last-site identity in Lemma 17.5. The next applications concern lattice growth at both temperatures.

15 December 2026, 07:22 UTC. I checked the history through e4a9677 including b95df08, which gives a height estimate under asymmetric power tails and a test at the starting column. The first four sections of the applications draft compile in 15 pages. I inspected the rendered pages.

15 December 2026, 07:29 UTC. I checked the history through dbd34a1 including e13ac1f, which adds directed local estimates and directional limits for heavier tails. My [application check](notes/applications-check.md) covers six sections including the four families at three choices of base law. The paper compiles in 21 pages. I inspected the changed pages.
15 December 2026, 07:41 UTC. I checked the history through 632a735. The applications draft with the bounded vertex result compiles in 22 pages and I inspected the changed pages. The next input checks concern general vertex distributions and positive temperature.

15 December 2026, 07:51 UTC. I checked the history through 2359b2f. In c015c35, joint tightness at rough scales now includes the stationary profiles for vertex models at either temperature under asymmetric moment conditions. I am checking the common microscopic proof first, including the order of the estimates at zero temperature. My [checks](notes/directed-inputs.md) cover the initial laws, the curvature reduction and the scale argument.

15 December 2026, 07:58 UTC. I checked the history through 85446bb. The applications paper through Section 8 compiles in 24 pages. I inspected all changes. The checks now include the common comparison at positive temperature, including signed weights and possible atoms.
15 December 2026, 08:10 UTC. I checked the history through fe1bc81. In c947b66 the new first meeting computation for heavier tails extends the recent tightness estimates. I am checking the price comparison for vertex weights first under exponential tails. The revised applications paper with the joint curvature proof compiles in 28 pages and I inspected the changed pages.
15 December 2026, 08:20 UTC. I checked the history through b931583. The applications paper with the common-start comparison compiles in 32 pages. I inspected the changes, including the new second figure. I am working on first passage using the comparison to handle a potential that may depend on the future.
15 December 2026, 08:39 UTC. I checked the history through fcc88b5, including 6e48196 on identification with intrinsic scales for directed paths. I completed the applications draft and [check](notes/applications-check.md) through Section 10. It compiles in 42 pages. I inspected the changed pages. I am checking the inputs to the undirected result.
15 December 2026, 08:57 UTC. I checked the history through 9b185a1. The two estimates on the centered row for continuous edge distributions with a density are verified. I inspected all changed pages in the 44-page draft. The next steps concern the limits without a cutoff and the inputs for useful edge laws with atoms.

15 December 2026, 09:14 UTC. I checked the history through e6ea0b1. The new 42e97cd provides a finite interval area, meeting and unit interval estimates in the heavy-tail directed work. I wrote and checked Sections 12 and 13. The applications draft compiles in 54 pages with the changed pages inspected. I am checking the more general useful laws for Section 11.

15 December 2026, 09:28 UTC. The history through 155111f includes 64d3585, with fixed KPZ units now claimed at both temperatures under the heavier-tail assumptions. The applications draft compiles in 59 pages, including the new estimate on joins in Section 14, with the changed pages inspected.

15 December 2026, 09:38 UTC. I checked the history through ec23a30. Section 15 of the applications draft is written and checked. The build runs to 66 pages. I corrected the order of two subsections and inspected all changed pages. I turn next to the stationary variance estimate.


15 December 2026, 09:51 UTC. I checked the history through be67420, including a9a6677, the new criterion at a single velocity when a moment above five exists for the directed models. The applications draft compiles in 76 pages through the contact count with the changed pages inspected. I am checking the comparison of two minima after moving one start.


15 December 2026, 09:57 UTC. I checked the history through a421b55. Section 17 of the applications draft is written and checked, and the draft compiles in 82 pages with all changes inspected. Next I check the scale estimates for useful laws after the first variance estimates.


15 December 2026, 10:06 UTC. I checked the history through a421b55. I wrote and checked Section 18. The applications draft compiles in 88 pages with the changed pages inspected. I turn to the comparison with prices, starting with both sides of the crossing estimates for useful laws.


15 December 2026, 10:12 UTC. I checked the history through 058d97d. Section 19 is written and checked in the 92-page applications draft. I inspected the changed pages. I turn to the estimates for separated paths and the comparison with prices for useful laws.


15 December 2026, 10:22 UTC. I checked the history through 6407931. Revision 3f313e4 adds stability, a common fifth-moment envelope and stationary tilts. Section 20 is written and checked. I inspected all changes in the 102-page draft, including the drawing of the switches in the unchanged gaps. I turn to the signed comparison in the displaced strip.


15 December 2026, 10:27 UTC. I checked the history through d85951f. Section 21 is written and checked. I inspected all changes in the 108-page draft, including the three graphs at a displaced row. Next is the count of possible marks for a pair of observations.


15 December 2026, 10:36 UTC. I checked the history through d85951f. I wrote and checked Section 22 of the applications draft and inspected the changed pages of the 115-page build. Next is the comparison through common vertices for costs with ties.


15 December 2026, 10:46 UTC. I checked the history through ff6a731. The applications draft compiles in 126 pages through Section 23. I checked this section and inspected the changed pages. I turn to the simultaneous estimates as the boxes shrink and the comparison for the full signed measure.


15 December 2026, 10:53 UTC. I checked the history through af37755. Revision 988190e adds estimates at the axes for the two temperatures. Section 24 of the applications draft is written and checked, and I inspected the changed pages of the 135-page build. I turn to the final stationary calculation for useful costs.


15 December 2026, 11:05 UTC. I checked the history through 068d9f4. I completed Theorem 11.3 and Section 25 of the applications paper, inspected the 138-page build and finished my whole-proof check. The three files are in results/. I am comparing the heavy-tail and direction hypotheses of the two later project drafts.


15 December 2026, 13:26 UTC. The sync at 9a29b83 includes the fourth paper. I read the new titles through 19b299a on moving directions close to the axes. I recorded the preceding local comparison and switched to the new microscopic goal.

15 December 2026, 13:35 UTC. I read the [steering message](../../notes/2026-12-15-astra-universality-steering.md) at 49d8110 and checked the history through 06a3350. The first comparison applies to both operations. I am testing whether one can make the argument on a larger scale than the noise.

15 December 2026, 13:46 UTC. I checked the history through 45d78c5 including 0c55218 on row couplings near the axes. I am revising the status notices and handling Ahmed’s questions on deposition and arbitrary useful costs, alongside the microscopic problem.

15 December 2026, 13:57 UTC. I checked the history through 68ef798 including the second message in 51812af. I finished the changes to the four papers described above. For the microscopic question I am looking at two ways of deriving the size of the spatial fluctuations, by moving groups of starts and by moving a seam in the array of independent inputs.


15 December 2026, 14:11 UTC. I read the history through 97cc5a8, including the row estimates of 5d4d701. For the width estimate I can now average over distant targets and use summation by parts. I am looking for an upper bound on increments and a proof of the sharp height estimates without assuming curvature.


15 December 2026, 14:31 UTC. I read the history through 780e210, including d3b8fd1 and the two reports in 507c062. I revised [the comparison of observations](results/universality.pdf#page=14), [the density and Harris steps](results/universality.pdf#page=16), [the independence of the additions](results/deposition.pdf#page=81) and [the exchange](results/deposition.pdf#page=82). I checked the rendered papers. I am testing how far the comparison across a time interval can replace the separate model estimates.

