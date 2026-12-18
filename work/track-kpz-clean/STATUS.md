# Working record

This track contains AI-generated mathematical drafts. None is marked REFEREED. Each occurrence of proved under hypotheses means a derivation in this draft. The 58-page LPP paper gives a proof from the weight and direction hypotheses in its Theorem 1.1. The common theorem in the separate 23- and 27-page papers assumes properties of stationary heights. The distinction concerns the hypotheses of the theorems. All the drafts still require independent mathematical verification. The release and history texts are working sources. No claim of human verification or of a new Lean verification is made.

- The source for the LPP theorem is [KPZ-universality at da25e8f](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp).
- The sources for alternative proofs are [KPZ-universality-history at fbcb42f](https://github.com/nitromannitol/KPZ-universality-history/tree/fbcb42f661cd549cc745d9839349a4045c7695a6), in particular [the short unified text](../../unified/kpz-unified-short.tex) and [the comparison papers](../../agents/astra-universality/results).
- The theorem statement and external hypotheses of the original Lean project are in [Paper.lean](../../Lean/LPP/Paper.lean).

Each round has three independent GPT-6.3 Astra drafts at xhigh reasoning effort, followed by an exchange of drafts. The coordinator checks the dependencies, contributes an additional argument and assembles the next version. Only selected arguments are included in the branch. Independent work times are UTC on 17 December 2026 unless a different date is given.
## Round 1

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, separation and stationary comparison | 19:48:38 | 20:01:21 | 12m43s |
| B, curvature and tightness | 19:48:45 | 19:59:35 | 10m50s |
| C, identification | 19:48:53 | 19:59:33 | 10m40s |

The coordinator supplied the argument from independent low events, the two tangents and the comparison of sublevels. The three authors exchanged drafts and checked how to join the arguments. Their comparisons gave the direct construction of nearby velocities and a common choice of the two trials in the curvature argument. The assembled version uses only the fixed-accuracy estimate for exact geodesics. It retains the formula for the two refined densities in §10.7, the exponential one-pair bound and the separate proof of (5.1).

The optional redraw estimates at finer scales and the alternative proof using only time layers are outside this version. The mathematical status is conditional on the estimates identified in the assembled argument. The source proofs of those estimates have not been independently verified here.
## Round 2

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, strict variance inequality | 20:05:46 | 20:16:31 | 10m45s |
| B, comparison without terminal height bins | 20:05:54 | 20:16:32 | 10m38s |
| C, scales and paths on time layers | 20:06:04 | 20:16:37 | 10m33s |

The coordinator supplied the exact last-coordinate formula and its quantitative Brownian comparison, including the lattice and continuum applications. The three authors exchanged their arguments and checked them against that formula. In the synthesis the lower bound uses the exterior interval at the same levels as the upper comparison. A single arrival in the bounded part of a density suffices. The last pair of independent differences in the suffix gives the density bound by convolution. Gaussian smoothing in consecutive differences controls the endpoint estimate, including a moving suffix of observations.

The result is conditional on the stated manuscript inputs. In particular the exterior regularity and central meeting tests remain imported. The possible change of density hypothesis is recorded separately and is outside the theorem. [The arithmetic check](verification/check_endpoint.py) tests (E4) in 420 finite cases by isolating the translation discrepancy in a periodically shifted row. It verifies algebra in those cases only.
## Round 3

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, translation and age | 20:22:35 | 20:33:22 | 10m47s |
| B, comparison in the first part of a box | 20:22:42 | 20:33:23 | 10m41s |
| C, frequency of tests | 20:22:52 | 20:33:22 | 10m30s |

The coordinator supplied the proof of positive scores by clipping each slab at zero, the two-trial inequality for the mean loss and the derivations of insertion, path counting, high intervals and the observations used in the comparison. The independent authors compared all three drafts and the high-score proof. They checked the use of arbitrary fillings, the dependence on the width of a box and the order of the tests on fresh layers. The version for a fixed number of time intervals now uses only the mean of the long path by Jensen's inequality.

The reading copy has 58 letter pages in 11-point type with one-inch margins. It is a working assembly with local numbering and references to the release. The three external identification inputs remain explicit. Its compilation, page inspection and source checks are separate from the mathematical review. No relaxation of Condition B is claimed.
## Round 4

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, Brownian reference law | 20:43:51 | 20:54:50 | 10m59s |
| B, joint kernel law | 20:43:58 | 20:54:38 | 10m40s |
| C, single-input law | 20:44:04 | 20:54:43 | 10m39s |

A replaced exponential last passage by Brownian rows and checked the Hermitian density. B and the coordinator independently obtained the first-order cancellation. The coordinator gave the construction using a single common upper profile and the proofs of compactness from the stationary variance, the matrix identity and sharpness. C passed from finite tests to entire profiles and simplified the comparison with two barriers. During comparison all three authors checked the other two drafts and the coordinator's versions. They identified a necessary repair to spatial separation. A probability bound for each of finitely many terminals does not by itself give a uniform bound for whole half-lines. The proof now uses the extreme optimizer for one endpoint pair on each side. They also supplied the short one-row comparison, the cut at the half-unit abscissa, the spectral Jacobian, the clipped Taylor test and the extension of composition to all real time cuts.

This is a replacement of the identification step. It assumes the three indicated lattice conclusions. The direct version uses no specialized input from DOV, DV or DZ for the definitions in the released theorem. The references acknowledge the construction and source arguments. The short alternative imports DOV and DZ. The draft is unverified. All eighteen pages were rendered and inspected.
## Round 5

| Assignment | Independent start | Independent close | Elapsed |
| --- | --- | --- | --- |
| A, the scales and high scores | 21:03:20 | 21:19:38 | 16m18s |
| B, terminal choices with ties | 21:03:27 | 21:17:28 | 14m01s |
| C, tightness and critical tails | 21:03:34 | 21:20:00 | 16m26s |

The 68-page reading copy joins the full lattice and limit arguments at a single set of three estimates. The coordinator proved the signed horizontal bound, the two-sided estimates, the integration of unbounded marks and the argument for large frequencies from the winning vertex at one layer. The three independent authors compared their drafts, these proofs and the joining argument. They supplied the fixed-endpoint tangent comparison, the proof for mixtures with absolute continuity above the shape and a finite criterion involving paths of singular weights. The joined argument stays within the open set of nonsaturated directions. It includes one upper-tail assumption for the horizontal estimate. The direct replacement for a bounded law permits atoms.

The 53-page supplement contains alternatives, with the last part treating the fifth-tail condition separately. The vanishing fifth tail is necessary for tightness with a counted endpoint. The proposed sufficiency result in this generality is conditional on an additional one-point estimate and Brownian marginal limits. The applications in the two papers remain unrefereed and the short paper still uses some cross-references to the longer numbering. Both PDFs were compiled in 11pt type with one-inch margins and all rendered pages were inspected. This checks the files and their layout only.
## Round 6

| Assignment | Independent start | Independent close | Elapsed | Comparison interval |
| --- | --- | --- | --- | --- |
| A, stationary rows and the two scales | 21:30:03 | 22:07:03 | 37m00s | 22:07:43–22:24:46 |
| B, comparison of two laws and interval estimates | 21:30:10 | 22:07:17 | 37m07s | 22:07:51–22:24:23 |
| C, Brownian approximation, identification and critical tails | 21:30:17 | 22:07:18 | 37m01s | 22:07:59–22:24:04 |

All three authors read both of the other proposals, the coordinator's [covariance calculation](synthesis/06-selection.md) and the available assembly. A supplied the one-sided loss on a whole interval, checked the signed comparison, and verified the conditioning argument. B supplied the product estimate and the observable test for arbitrary perturbations, together with the repair to the conditioning on finer observations. C checked the comparison of Gaussian increments, the Brownian reference law and the identification, and proposed two further reductions for the fifth-tail question. The coordinator supplied the convexity shortcut for one selected path, independent Gaussian smoothing on the grid, the change of conditional densities for the Gaussian perturbation and the joined signed argument. B simplified the normalization of those conditional densities.

[The final round-six draft](manuscript/round-06/lpp.pdf) is a 52-page standalone paper. It has a single numbering and a common proof for the stated signed and bounded laws. The two appendices cost about four pages together. Standard analysis and probability, including Brownian motion and Itô calculus, are used throughout. The specialized lattice and identification arguments are included. See the [guide](synthesis/06-assembly.md) for the exact hypotheses and remaining scope.

Each comparison covered the manuscript as it stood during review. The coordinator combined those changes and completed the appendices. There has been no independent referee decision on the resulting manuscript. The 420 finite checks of the endpoint algebra passed again. The source compiled with no unresolved references or box warnings and all 52 rendered pages were inspected. These checks concern transcription, algebra in finite examples and layout. The full result remains an unverified research claim.
## After the six rounds

The coordinator combined the [58-page paper](manuscript/general/lpp.pdf) using the stationary, geometric and limiting arguments of round six and the earlier [interval estimates](synthesis/05-comparison.md). The [reading guide](synthesis/general.md) states the added hypotheses and conclusions. This version uses the count of nearly optimal paths twice, to bound the total measure of exteriors and to list possible sources before testing a later tube. The estimate on this list suffices also for the strict variance inequality. The two probability estimates at the last observations now use one range of scales.

**Numerical and file checks.** The [finite tests for the treatment of atoms](verification/check_atoms.py) passed for 19,683 nonnegative arrays, 729 height lists, 16,875 terminal comparisons and 4,096 atomic laws. The [endpoint calculation](verification/check_endpoint.py) passed 420 exact checks. The 11-point LaTeX source compiled with no warnings about references or boxes. All 58 rendered pages were inspected. These checks do not establish the probabilistic estimates. No independent mathematical referee has approved the general paper.

## From stationary increments to the directed landscape

The [initial 22-page paper](https://github.com/nitromannitol/KPZ-universality-history/blob/ab1635100d679bcaeeb0c9f300384d88932a2895/work/track-kpz-clean/manuscript/common/growth.pdf) is a common proof conditional on (1.2)–(1.4) and the stationary growth assumptions of Section 1. It includes the Brownian example. The [guide](synthesis/common.md) spells out the independent inputs supplied for lattice LPP by the 58-page draft. It also lists the three applications still requiring proofs of the assumptions. The coordinator supplied the comparison of two strips, the deduction of compactness from crossing and the passage from a single Brownian slope to all slopes without assuming independence of the limiting initial row. The proof of identification adapts the one in round six.

The standalone LaTeX source compiled without unresolved references or box warnings. All 22 pages were rendered and inspected. These are layout and file checks. The mathematical argument is unrefereed.

## Weaker moment assumptions and a correction to the Brownian example

The 22-page version used the explicit stationary construction to justify the vertical law of Brownian last passage. The wording also allowed other solutions. The [23-page revision](manuscript/common/growth.pdf) uses the two nearby constructed slopes to prove uniqueness among the stated solutions and specifies the terminal plane in the reversed comparison. The [27-page paper](manuscript/tails/growth.pdf) includes the same corrections.

The coordinator derived the weaker spatial hypothesis by keeping the two comparisons at deterministic cuts, using a larger slope change on each shorter interval and eliminating the two heights at a random crossing. Eight independent middle routes then give an estimate for short connections across all the models, including the polymer with its two probabilities of visits. The proof uses the earlier idea of joining endpoints to coarser time cuts in round six. Its order of deriving Brownian spatial laws on rational cuts and continuous time afterwards is explained in the [new guide](synthesis/tails.md).

**Finite and numerical checks.** [The tests](verification/check_links.py) checked 99 moment choices, 16 sets of parameters for the containment and separation of middle routes, and 30,720 exact pairs of restricted polymer tests. Both papers compiled without unresolved references or box warnings. All 23 and 27 rendered pages were inspected. The mathematical arguments remain unverified.

## A displacement at a random interval

18 December 2026 UTC. The [11-page comparison](manuscript/moves/moves.pdf) is proved for finite independent ordered matrices under the hypotheses of Theorem 1.1. Its application to a Brownian limit is conditional on uniform estimates stated in Sections 5–6. The two earlier papers starting from stationary heights are separate. The current proof derives neither the existence of these heights for every model nor convergence of the full field from the finite comparison alone.

The sources are Armstrong's displacement argument in Sections 21–22 and the matrix comparison in Sections 18–20 of [Planar growth and the directed landscape](../../agents/astra-universality/results/microscopic.tex). This version uses a single draw in a triangle. A path quantile gives disjoint witnesses in a polymer interval. The nested conditional argument in Lemma 5.1 uses the conditional variances of martingale differences. The final Gaussian comparison uses one deterministic smoothing at each gap. [Notes for the other groups](synthesis/parallel.md) list the related work and what remains to be proved.

Numerical checks use [exact rational arithmetic and finite enumeration](verification/check_moves.py). For each of Bernoulli probabilities 1/2, 1/3 and 4/5 the displacement, the conditional sums and the weighted losses agree for each of four unit price intervals and affine tests on that interval. Each law uses 1,024 environments and 32,768 triangles. The integrated values equal 29/256, 1096/6561 and 4376/390625. The polymer check enumerates 2,340 ordered pairs, including 1,754 meeting the separation condition and 314 of these having positive meeting probability. A further 1,506 conditional second moment identities agree on finite binary trees. These are checks of formulas. They do not verify the infinite-volume estimates.

## General round 1

18 December 2026 UTC. [An equilibrium criterion for the KPZ fixed point](manuscript/evolution/evolution.pdf) is the selected draft from the first round on general models. It gives a conditional classification, with a proof under the hypotheses of Theorem 1.1 and the DOV results listed in Section 3. The joint extension uses DZ. The proof remains unrefereed. [What the three approaches contribute](synthesis/general-01.md) and [the range of the proposed result](synthesis/scope.md) distinguish a statement about limiting evolutions from a proof that particular microscopic models converge.

| Assignment | Independent start | Independent close | Time |
| --- | --- | --- | --- |
| A, Brownian increments and nested boxes | 00:30:15 | 00:51:41 | 21m26s |
| B, Poisson forcing and first passage | 00:30:23 | 00:51:16 | 20m53s |
| C, independent departure vectors and stochastic heat kernels | 00:30:31 | 00:52:11 | 21m40s |

All three then compared the other drafts and the coordinator's proposed transition argument, starting at 00:53:16, 00:53:22 and 00:53:29 respectively. Each comparison lasted more than ten additional minutes. The comparisons tested the signs of both switches, the conditional use of separation, the terminal order inequality, the Brownian approximation for the reference and the passage to a common coupling. They also identified the positive-temperature counterexample to a proposed initial-data condition. These are internal checks. Independent refereeing is outstanding.

The coordinator combined the short-interval comparison from Section 9 of [the earlier paper](manuscript/common/growth.tex) with a single obstacle, a slope response computed from the stationary change and a new sum of mean differences for overlapping triangular functions. A median argument removed the fluctuation moment assumption. A conditional expectation onto a central interval removed a second time from the separation hypothesis. A bounded-change convexity argument reduced the mean hypothesis to bounded inputs. The paper includes a direct derivation of Brownian invariance and a counterexample to including the diffusive exponent.

[Exact finite checks](verification/check_evolution.py) cover 13,122 overlapping lowerings, 15,250 discrete switch tests and 93 series coefficients. These are checks of finite examples. All eleven pages were inspected and the source compiles without unresolved references or overfull boxes.


## General round 2

18 December 2026 UTC. [Stationary heights and the scale of KPZ growth](manuscript/scale/scale.pdf) contains a conditional theorem on local evolution, proofs from the rates for two kinds of particle system and partial tests for other models. [A variance criterion for the KPZ fixed point](manuscript/variance/variance.pdf) is a separate conditional theorem about limiting transitions. Both are unrefereed. [The reading guide](synthesis/general-02.md) distinguishes their conclusions and assumptions.

| Assignment | Independent start | Independent close | Time | Comparison |
| --- | --- | --- | --- | --- |
| A, scalar mean, nonlinear updates and comparison | 01:08:08 | 01:30:53 | 22m45s | 14m23s |
| B, conservative particle systems | 01:08:15 | 01:29:56 | 21m41s | 14m56s |
| C, equilibrium and compactness | 01:08:23 | 01:32:00 | 23m37s | 13m43s |

A and B independently found a comparison by ordering binary discrepancies. B extended it to packets at a zero range site. A supplied the entropy and viscous tests. The coordinator contributed the selection and interpolation of radii, the convexity proof by shifting stationary rows, a compactness argument on linearly growing inputs and the covariance and smoothing proof for the separate variance theorem. In comparison, B removed the restriction on the power by a bounded change of Brownian drift. A and C both reduced the dependence test in the variance proof to pairs. C gave another construction using only stationary test trajectories. The selected manuscript uses regular initial tests as well. All three authors checked the other approaches. These comparisons do not constitute independent refereeing.

Both standalone sources compiled without unresolved references or box warnings. All 25 and 13 pages were visually inspected. The [finite calculations](verification/check_scale.py) checked 1,020 inversion weights, 1,538 exchanges, 5,664 ordered prefix updates, 15,368 packet comparisons, 28,230 consecutive group comparisons and 24 exponent and normalization examples. The [checks of the obstacle calculation](verification/check_evolution.py) also pass. These are finite tests only.


## Stationary rows in general round 3

18 December 2026 UTC. The [eight-page row argument](manuscript/rows/rows.pdf) gives a conditional proof of the spatial Brownian limit at the selected radii from (1.4) and convergence of the variance per unit length to a positive constant. It is unrefereed. The local comparison, moment, mean and maximum assumptions are specified on pages 1 and 2. Two of the general round 3 approaches led independently to comparing profiles by using a row of intermediate slope. The coordinator used comparison in successive time intervals to avoid having to assume a crossing property. Section 5 uses equality of quadratic variations for two profiles evolved in the same noise. All eight pages have been inspected. This draft does not derive (1.4) for an arbitrary stationary row.

## General round 3

18 December 2026 UTC. [Local growth and the KPZ fixed point](manuscript/unified/unified.pdf) contains the common proof on pages 1–20, applications, point sources and additional criteria in 48 pages. The draft is unrefereed. The [guide](synthesis/general-03.md) distinguishes the general hypotheses from the models verified in the paper.

| Assignment | Independent start | Independent close | Time | Comparison |
| --- | --- | --- | --- | --- |
| A, local forcing, curvature and Brownian drifts | 01:49:10 | 02:14:10 | 25m00s | 14m50s |
| B, point sources, upper semicontinuous data and particle comparisons | 01:49:18 | 02:14:21 | 25m03s | 16m12s |
| C, white noise, equilibrium and positive kernels | 01:49:25 | 02:14:24 | 24m59s | 12m41s |

The coordinator extended the exponential drift argument to polynomial drifts using a spatially varying parameter in the logarithmic sum, proved the first moment criterion for the limiting row and extended it to slowly varying variance. A derived the response estimate for finite curvature at a single slope. B supplied the proof for the infinite pile, the entrance criterion, and the shorter comparison at a crossing. C supplied the direct stationary calculation and a proof of equality of quadratic variations by covering the intervals of bounded variation. All three comparisons led to using the same point source argument for the stochastic heat kernel. The estimates requiring ordered minors were removed from this draft. The alternatives for testing a spatial row remain a subject of investigation. These checks are exchanges among authors, without independent referee status.

The source compiles without unresolved references or box warnings. All 48 final pages were inspected, using rendered page hashes to identify unchanged pages in the last editing pass. The [new finite checks](verification/check_unified.py) cover 65,892 slant comparisons, 6,936 particle label rates, 53 discrete crossings, 22,308 tests of convexity after changing the temperature, 108 normalizations and 630 reward changes. The earlier [obstacle](verification/check_evolution.py) and [particle](verification/check_scale.py) calculations were also rerun. None verifies a limiting argument.
 
## Equilibrium response and comparison in general round 4

18 December 2026 UTC. The [physical hypotheses](synthesis/physics.md) distinguish the prediction for a single field from the current conditional proof. The coordinator's [static test](synthesis/response.md) gives the spatial assumptions under a bound on the response of two-point functions to weak fields. The [order example](synthesis/order.md) derives the equilibrium parameters and tests exact comparison for the speed-dependent exclusion model of Ferrari and Liu. Both arguments are unrefereed. [Finite checks](verification/check_response.py) covered 7,936 ring balances, 600 ordered contacts and 2,047 correlation sums. They do not verify the proofs. Both upstream main branches remained at fbcb42f and da25e8f at 02:58 UTC.
 
## Spatially correlated driving

18 December 2026 UTC. The [spatial covariance argument](synthesis/correlated.md) uses Gaussian interpolation and a random boundary height. The common proof applies under (CG2) with the stated stationary, speed and maximum assumptions. Under (CG3) the joint conclusion with constant scales fails for any stationary input theory. This unrefereed note has a new proof of the necessity under (CG3) and a conditional sufficiency argument using the existing draft. It leaves the exponents and other possible limits under (CG3) open.

## General round 4

18 December 2026 UTC. The [guide](synthesis/general-04.md) and [test from a plane](synthesis/planes.md) combine the alternatives and specify the remaining model assumptions. All the results here are AI-generated research drafts, unrefereed, and subject to the dependencies in the individual arguments.

| Assignment | Independent start | Independent close | Time | Comparison |
| --- | --- | --- | --- | --- |
| A, equilibrium and prediction | 02:36:03 | 03:11:39 | 35m36s | 23m37s |
| B, positive temperature and correlated rewards | 02:36:16 | 03:12:14 | 35m58s | 17m07s |
| C, comparison with memory | 02:36:19 | 03:11:45 | 35m26s | 24m17s |

The coordinator combined response under a weak field, averaging from a plane, subadditivity after a change of variables, and the Gaussian comparison. A developed the interchange, single-frequency and finite observation tests. B provided a proof by changes for independent polymer energies. C derived the coupling for dependent initial rows by counting approximate values on the boundary. The comparison gave plane tests for undirected first passage, killed walks and polymers with memory. The extended calculations are in the folders for [equilibrium](estimates/equilibrium/comparison.md), [polymers](estimates/polymer/energies.md) and [memory](estimates/memory/comparison.md). The comparison checks are partial. In particular, disjoint paths may cross at the modified layer in the polymer proof. The checked determinant arguments use disjointness above that layer. The full estimates for successive scales still need independent verification. None of the existing PDF manuscripts were changed in this round.

As of 03:27 UTC the preceding 23 commits on this track are on main at 6dcf0c1, a fast-forward of fbcb42f. Further updates go directly to main.

## Coupling in general round 5

18 December 2026 UTC. The coordinator's [separate proof of the coupling](synthesis/coupling.md) uses one pair of Brownian profiles, as in Section 16 of the LPP manuscript. It replaces the application of DZ in Section 10 of the general manuscript. The new comparison uses order on each side of the short interval and removes the need for a maximum formula for the unknown maps in this part of the proof. DOV and the preceding estimates in the general manuscript are used. Both manuscripts remain unchanged. The new proof is AI-generated and unrefereed.

18 December 2026 UTC. The coordinator's [conditional interpolation](synthesis/interpolation.md) joins the two-parent calculation with the estimate in Section 12. The exchange added (EI8) for Section 17 and the total variance proof for the sign of curvature. [Exact checks](verification/check_interpolation.py) passed for 21 conditioning events, 7,315 rate comparisons and 2,833 conditional expectations on small examples. They give no verification of the general limit. Unrefereed.

18 December 2026 UTC. Updated the [general paper](manuscript/unified/unified.pdf) to 49 pages. Pages 1–20 still give the common argument. Theorem 12.2 on page 23 adds simultaneous updates on the line to the applications. Its proof combines the product pair and curvature calculation with conditional interpolation and two auxiliary stationary slopes. The reference to Kołodziejek, Sorensen and Zeng gives the origin of the models. No results are imported from it. The new argument also replaces the two word comparisons in Sections 12, 13 and 17. This is an unrefereed proof.

## General round 5, comparison

18 December 2026 UTC. The coordinator obtained the [one-point test](synthesis/one-point.md) for dependent increments from a tightness estimate, ordered peaks and approximation from both sides.
