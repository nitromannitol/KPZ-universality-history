# What can be tested by growing a plane?

The [short statement and proof](planes.md) give a conditional theorem for ordered height updates on the line. The observation is a row of height differences after running the dynamics from a deterministic plane. There is no stationary law to specify. We give several ways of making the test, including one using only two copies at one deterministic time. These are AI-generated research drafts. The proofs, including those they use from [the common manuscript](../manuscript/unified/unified.pdf), are unrefereed.

## The argument

1. **Proved under the bounds in the plane test.** Observe the increments at a uniform time before $N$. A bound on the variance of a block under weak fields gives spatial moments and a stationary law in the limit. At one slope test whether the variance per unit length converges to a positive constant and whether the covariance of distant blocks is negligible under weak fields. Those covariances are the mixed second derivatives of the logarithm of the moment generating function. Integration gives independence in the limit. This yields the Brownian row.
2. **Proved reduction.** Exponentiate the local update. Subadditivity gives a uniform bound on the error in evolving a maximum of several profiles. For certain additive noises, Section 19 of the common manuscript supplies the lower bound on the departure of the speed from linearity.
3. **Conditional on the common proof.** The same spatial and temporal scales and the same directed landscape then work for all continuous inputs with the stated linear bound. A slowly varying correction is allowed. For independent time layers with a Gaussian spatial component the [covariance argument](correlated.md) gives a separate version under two quadratic bounds on the speed. It also gives an obstruction for sufficiently strong positive correlations.

The hard question is how to get the spatial bounds and decorrelation directly from the noise and the update.

## Alternatives and extensions

| Observation or model | What the notes supply | What still has to be checked |
| --- | --- | --- |
| [Interchange two neighboring blocks](../estimates/equilibrium/periodic.md) | A coupling error small compared with the square root of the length implies the required prediction estimate. A logarithmic improvement also gives the curvature constant. | The coupling and the spatial moments and lower variance. |
| [Two copies at a deterministic time](../estimates/equilibrium/slants.md) | In a two-parent polymer with bounded positive incoming weights bounded away from zero, [the pair calculation](../estimates/equilibrium/pairs.md) reduces the spatial question at a nonexceptional slope to a test at time $m^4$. The two weights at a vertex can be dependent. | The [identity (AM5)](../estimates/equilibrium/middle.md) in the limit. An exceptional slope is one where a plane evolves deterministically. |
| [Independent vertex and edge energies](../estimates/polymer/energies.md) | A separate working proof at fixed positive temperature starts from bounded independent energies, with at least one type random. It gives curvature and the full field for a fixed interior direction by modifying the [LPP argument](../manuscript/general/lpp.pdf). | This is a long proof by changes. The estimates on conditional path probabilities and on many successive scales still need independent checking. |
| [Undirected first passage and killed walks](../estimates/memory/averaging.md) | Averaging over a strip gives stationary heights and the required path identities under the specified tests. | Spatial moments, variance, interchange or an alternative, and the stated assumptions on the costs. |
| [Polymer with internal states and time jumps](../estimates/polymer/comparison.md) | The same construction allows the specified dependence of the rewards. | The plane tests (BC2)–(BC3) and the assumptions on jumps and rewards. |

For the last two rows, the [trajectory theorem](../estimates/memory/comparison-theorem.md) uses comparison on a slightly larger cylinder. The [independence argument](../estimates/memory/independence.md) counts the possible approximate values along the bottom and sides. It recovers independence at the scale of observation without having to assume that an equilibrium row is independent of all later noise. The theorem uses Sections 5–10 of the common manuscript for identification. Convergence from prepared or singular inputs has separate requirements.

The [equilibrium comparison](../estimates/equilibrium/comparison.md) and [checks of memory and path crossings](../estimates/memory/comparison.md) describe the scope of the checks. Throughout the notes A denotes the equilibrium calculations, B the polymer arguments and C the comparison with memory. L and U refer to the LPP and common manuscripts. The [physics notes](physics.md) describe where the current hypotheses leave out expected examples.
