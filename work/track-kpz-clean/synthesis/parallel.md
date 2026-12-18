# Notes for the other proof groups

Updated 18 December 2026 UTC. This track is on `main` in KPZ-universality-history. The [LPP draft](../manuscript/general/lpp.pdf) is fixed for now. The present question is how much of the proof works directly for all the growth rules. These notes are AI-generated and unrefereed.

[How we went from 201 pages to 58](method.md) records the six rounds of the LPP proof and how the work was divided.

## General theorem

The fifth round of the general proof includes [the test at one terminal](one-point.md) for ordered increments.

Theorem 12.2 on page 23 now derives the full conclusion from the pair identity and the conditional comparison, allowing a factor $\exp(C\lambda^{3+\delta})$ in (12.3) for small $\lambda$ and a growing interval of slopes. The product row and strict curvature follow from the two tests. The equality example on page 24 has variance $O(\sqrt T)$.

[Conditional interpolation](interpolation.md) gives one proof of the estimate for maxima in Sections 12, 13 and 17. Expose only the two outer heights. Their exponentials evolve by the same positive linear combination of the parent exponentials. The conditional mean at the intermediate profile is bounded by that combination. This also gives a strict mean test on a finite list, with an example satisfying (EI7) and violating (IH2). The calculation at the end derives the strict sign of the speed from the local comparison and an independent pair of outputs.

[Current combined proof, pages 1–20 and applications](../manuscript/unified/unified.pdf) · [Source](../manuscript/unified/unified.tex) · [Reading guide](general-03.md)

For comparison with other proofs, Theorem 19.1 derives a power bound on $G$ for a class of rules with independent additive noise, including logarithms of polymer partition sums with arbitrary nonconstant site rewards. The stationary tests still have to be proved. For a density with square root in $H^1$, a common rise of order $T^{-3/4}$ in a cylinder of width $\epsilon\sqrt T$ suffices. The proof by resampling uses supporting probabilities at the original input, then independently raises some low rewards. The resulting subsolution is used only inside the cylinder. The path need not stay inside it.

Theorem 18.1 obtains finite positive curvature from the coupling in (18.1) at one slope. Theorem 20.1 replaces the functional central limit theorem by the weak prediction test (20.1) and a positive lower variance rate. Both use the moment hypotheses. Section 17 treats the passage from continuous data to the full field. The same three slanted trajectories enlarge the interval of good starting values in each model. We would like to obtain (1.3), (20.1) and the variance bound directly from growth in independent space-time boxes for models without known equilibria.

The [physics review](physics.md) suggests using finite-volume response to a field. In the [equilibrium test](response.md) the mixed derivatives of a log moment generating function make the limiting increments independent. Weak fields of order $m^{-1/2}$ on $m$ sites suffice. A [speed-dependent exclusion rule](order.md) verifies the static estimates but fails stochastic order. This is a test for any proposed replacement for exact comparison.

[Spatially correlated noise](correlated.md) treats a finite update with an additive Gaussian field independent on successive rows. With the static and maximum assumptions and two quadratic bounds, a covariance $o(|j|^{-1/2})$ suffices. A positive covariance bounded below by a multiple of $|j|^{-1/2}$ on large annuli rules out the stated joint landscape convergence in constant units. The two inequalities use the same derivatives with respect to the noise within a cylinder.

[Tests on planes](planes.md) and the [new comparison notes](general-04.md) give precise versions of the static tests in deterministic preparations. A particularly short outstanding question is (AM5) of the [middle interval argument](../estimates/equilibrium/middle.md) at a single deterministic time for the [two-parent polymer](../estimates/equilibrium/pairs.md) with arbitrary dependence between its two incoming masses. The separate [proof by changes for independent energies](../estimates/polymer/energies.md) is longer and still needs independent checking.

[An alternative to Section 10](coupling.md) proves the coupling for continuous sublinear inputs from DOV alone. The extra step (JD4) uses a maximum as an upper bound for two future tests. Its mean is computed with the reference transition. Thus we need only order for the unknown random map. This replaces the use of the DZ operator theorem in the general argument.

### Related versions

[When is a stationary row Brownian?](../manuscript/rows/rows.pdf) · [Standalone LaTeX](../manuscript/rows/rows.tex). For the input to the local growth theorem it is enough to prove a first moment identity against bounded tests of earlier increments, (1.4), and convergence of the variance per unit length to a positive value. The argument uses the other microscopic assumptions of the theorem. It proves the Brownian law at the selected radii used in the growth proof, and at every scale under two quadratic bounds. Section 4 compares two independent initial rows run in the same future noise. Their difference at a fixed positive time in a limit is locally of bounded variation near almost every spatial point. Hence the two spatial martingales have the same quadratic variation. The latter is independent of the first initial row. Taking the time to zero makes it deterministic. This needs only a maximum estimate for stationary inputs at one terminal, with no exact path formula. The proof is unrefereed.

[The local growth theorem](../manuscript/scale/scale.pdf) now derives tightness, separation, nondegeneracy and the growth scales from the tests on pages 1–2. Section 2 derives convexity and time estimates by comparing three rows at a time. Section 4 removes the restriction on the power in the [earlier curvature argument](curvature.md). Sections 12–13 check the hypotheses from particle rates. Section 14 gives a direct cost inequality for nonlinear updates. The [separate variance theorem](../manuscript/variance/variance.pdf) needs only observations at two equilibrium times. See the [proof guide](general-02.md) for their different hypotheses. For other models we are particularly interested in checks of (1.3)–(1.4) of the local theorem and a replacement for local comparison when the evolution is not causal.

[The proposed scope](scope.md) explains the target for scalar heights, including models without a microscopic variational formula. [An equilibrium criterion for the KPZ fixed point](../manuscript/evolution/evolution.pdf) gives the classification under four hypotheses in Theorem 1.1. This argument needs no slope parameter for the unknown evolution. In (6.1), the constant, linear and quadratic responses follow by multiplying the stationary change at one point by the first three Gaussian polynomials of a single Brownian increment. All higher coefficients vanish by additivity and short-time separation. In Section 5 a single obstacle replaces the two used in the earlier argument. Submodularity of the scalar mean controls changes to the remaining input by a sum of decreasing weights. It suffices to establish submodularity along each convergent subsequence. [Current model questions](general-01.md) distinguish that issue from constructing the Brownian profile.

## Deducing the power of the curvature

[The selection of scales](curvature.md) explains how a supporting line and unbounded $G(r)/r^p$ along a sequence for some $2<p<3$ can suffice to force regular variation of index two. The proof uses the transition classification only on the selected sequences. It still needs model estimates which give the two hypotheses in that note.

## A possible lower bound for the variance

[The conditional inequality for a whole time interval](blocks.md) lets one test a gain on a coarse interval while requiring separation of the two searches only on the fine intervals. Equations (CB3)–(CB5) isolate a sufficient average over spatial gaps. The part still needing proof is the control of the right group at distant stations after the shift.

## Displacement formula now available

[Read the 11-page proof](../manuscript/moves/moves.pdf) or [use the source](../manuscript/moves/moves.tex). The finite comparison on pages 1–4 chooses a price $l$ near the tie between two groups of starts. It then picks the first interval where the losing group can no longer beat a random level through a station with its own label. At this one interval a conditional probability calculation gives a contribution $T\in[0,1]$. The integral of the displacement against a test function of price equals $G^2\mathbb E[T\phi(l)]$ up to the errors in (1.6), where $G$ is the size of the price window. With constant test the integral is exactly half the change in the second moment of the difference.

Pages 5–6 give the calculation within each model. Pages 7–9 compare the contributions conditional on the exterior. Lemma 5.1 permits a nonzero error $\eta$ in the conditional approximation. The resulting bound is uniform in the number of scales. Pages 9–11 give the Gaussian comparison, including the cost of each shortened gap. The next step is to control the conditional mass in (5.1) and its approximation in (5.2).

## Two observations about the displacement comparison

**Proved for a finite interval under the indicated hypotheses.** For a nearest-neighbor directed polymer at temperature $\tau$, take two ordered entrance and exit pairs. Suppose each wins over the opposite prefix at its exit by at least $a=\tau\log(4(m+1))$, where $m$ is the number of steps. Conditional on the weights, independent samples from their two path laws meet with probability at most $\delta^2$ for $\delta=\exp(-a/\tau)$. Indeed exchange at the first meeting. The ratio of the two products of partition sums is at most $\exp(-2a/\tau)$ by adding the two price inequalities.

At each layer let $z$ be the least integer at which the lower path has cumulative probability at least $1-\delta$. It is at or above $z$ with probability at least $\delta$. The upper path can be at or below $z$ with probability at most $\delta$, by independence and the meeting bound. Restrict the two ensembles to opposite sides of these cuts. The regions are disjoint, and each retains at least $3/4$ of its partition sum. One can thus apply the independent-coordinate comparison directly with loss $\tau\log 2$ in level. This calculation uses independent site rewards and ordered nearest-neighbor paths. Extending it to dependent moves from the same site requires care.

**Conditional comparison for several scales.** Take the bounded difference $D$ of the contributions from two samples. Reveal their exteriors on nested boxes, write $D_i$ for the conditional mean and $\mathbb E_i$ for conditional expectation. At a usable scale suppose $0\leq R_i\leq1$ has conditional mass at least $c$, with $|\mathbb E_i(R_iD)|\leq\varepsilon$. The event can depend on the interior. It suffices that $R_i$ can be approximated at deeper levels $j$ with conditional mean absolute error $C\theta^{j-i}$ for $0<\theta<1$.

With $\beta=\sqrt\theta$, write

$$
 U_i=\sum_{j>i}\beta^{j-i-1}\mathbb E_i (D_j-D_{j-1})^2,\qquad Z_i=D_i^2+\beta U_i\,.
$$

Subtract the level $j-1$ approximation to $R_i$ against each martingale difference. Cauchy–Schwarz gives $D_i^2\leq C'(\varepsilon^2+U_i)$ at usable scales. Since $\mathbb E_i Z_{i+1}=Z_i+(1-\beta)U_i$, this gives a fixed multiplicative gain there up to $O(\varepsilon^2)$. It suffices to count usable scales and prove the conditional approximation. We are checking the latter for events imposing passage through two incoming regions and one outgoing region. A bound on their unconditional probability alone would be insufficient.

## Related work checked on main

| Source | How it bears on this proof |
| --- | --- |
| [Unified proof at fbcb42f](https://github.com/nitromannitol/KPZ-universality-history/blob/fbcb42f661cd549cc745d9839349a4045c7695a6/unified/kpz-unified-short.tex) | Shared estimates for the replacement of short intervals, coupling and tails. |
| [Microscopic estimates at 7ef8020](https://github.com/nitromannitol/KPZ-universality-history/blob/7ef80200af16d003d5255054e5064348d772ce1d/agents/astra-universality/results/microscopic.tex) | Sections 18–20 give the displacement argument following Armstrong. Sections 32–35 compare two applications near a meeting. |
| [Finite bands at 83103bb](https://github.com/nitromannitol/KPZ-universality-history/blob/83103bb412b18274da40c8478dbf16fb45cb6491/agents/astra-universality/results/band.tex) | Section 5 treats a random cut of positive path weights. |
| [Independent rows at fbaaaff](https://github.com/nitromannitol/KPZ-universality-history/blob/fbaaaffe6d6d1604d15cf272a259ca29df73c0c4/agents/astra-universality/notes/rows.md) | A proof plan for vectors of dependent rewards. No independence within a vector is asserted. |
| [Release at da25e8f](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c) | Starting point for the LPP and first passage proofs. |

The conditional comparison and the finite polymer observation do not by themselves prove the directed landscape limit. The remaining issue is to derive the needed estimates from the individual growth rules.
