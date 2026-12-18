# A common theorem for one-dimensional KPZ growth

**Research target, 18 December 2026.** Take the large-time limit at fixed microscopic parameters. Another problem sends the asymmetry or noise strength to zero to obtain the KPZ equation. The fixed equation is itself one example for the large-time problem. [Quastel's survey](https://epubs.siam.org/doi/10.1137/25M1805643) explains the distinction.

## Current result

The [combined draft](../manuscript/unified/unified.pdf) gives the conditional scalar theorem on pages 1–20, with applications to exclusion, zero range, interacting Brownian heights and space-time white noise. The [guide](general-03.md) lists the exact restrictions on the dynamics, equilibrium and starting data. The table below is a list of tests for the larger research question.

## The statement we want to prove

Follow one scalar height near a characteristic in the bulk. It can be a current, a moving interface, a passage score, the logarithm of a partition function or a solution of a random evolution equation. At local slope $q$ let $b(q)$ be the mean growth per unit time and $D$ the limiting variance of a spatial height difference divided by distance in equilibrium. Orient the height so that $\lambda=b''(q)>0$. Put

$$
 v=-b'(q),\qquad H^3=D^2\lambda/2,\qquad A=2H^2/D\,.
 \tag{GS1}
$$

At time zero subtract $qz$ and divide heights by $H n^{1/3}$ at positions $z=A n^{2/3}x$. Suppose the resulting profiles converge to $f$. For continuous data use local uniform convergence and a common linear upper bound. For a maximum with a localized continuous kernel, a narrow wedge and more general upper semicontinuous data can be treated by convergence of hypographs and the upper bound. Positive temperature also requires enough mass near the starting points, as detailed below. At time $nt$ put $z=vnt+A n^{2/3}y$. The proposed limit is

$$
 \frac{h(nt,z)-qz-nt b(q)}{H n^{1/3}}
 \ \Longrightarrow\ \sup_x \{f(x)+\mathcal L(x,0;y,t)\}\,.
 \tag{GS2}
$$

First ask for the height evolution in space and time. For several initial profiles started at different times in common randomness, ask for joint convergence with **one directed landscape** $\mathcal L$. For point-to-point models ask for the four-variable field locally uniformly away from the time diagonal, with the endpoint convention specified. The first assertion makes sense even when a point-to-point field does not exist. Initial data depending on future noise require separate joint hypotheses.

The drafts here are AI-generated and unrefereed. The program is conjectural for the full list of models below. Even the existence of $D$ and $\lambda$ can be part of the proof. We should also allow measurements on the equilibrium height to determine the two scales when the derivatives have yet to be established.

## The common mathematical problem

We can ask which random evolution can occur as a limit, and what microscopic assumptions put a particular model in that class. The [11-page identification theorem](../manuscript/evolution/evolution.pdf) addresses the first question. It is an unrefereed proof under the hypotheses below. It assumes no Tracy–Widom marginals, paths, exact solvability or variational representation for the unknown evolution.

Start with a continuous-profile Markov evolution on the line, with stochastic order, translation symmetry in space and time and commutation with addition of constants. Suppose a Brownian spatial profile of variance rate two is stationary after subtracting the value at zero. Require measurability in time, continuity in law in the input, a finite first moment at zero from a flat profile and the following tests.

1. **Spatial separation.** On each side of a cut observe the Brownian increments on that side and the changes in height on that side at distance at least $r$ from the cut. At short duration $t$ the error from treating these observations independently should decrease faster than every power of $r/t^\gamma$ for some $\gamma>1/2$. Use total variation, retaining the initial increments all the way to the cut.
2. **The effect of changing the initial profile.** At one terminal point at a time set $F(f)=\mathbb E h_t(f)$. Ask for submodularity on bounded continuous profiles,

$$
 F(f\vee g)+F(f\wedge g)\le F(f)+F(g)\,.
 \tag{GS3}
$$

3. **Nondegeneracy.** Some stationary time step changes the initial profile by more than a deterministic translation in space and height.

Theorem 1.1 gives the KPZ fixed point transition up to deterministic centering and units under these tests. Dropping test 3 permits only one additional possibility, a deterministic translation. Formula (6.1) recovers all constants from the equilibrium pair at time one. The proof derives moments at equilibrium and uses no bound on two successive time steps. The Edwards–Wilkinson example in Section 6 shows that allowing the exponent $1/2$ would invalidate this classification. The first test concerns only equilibrium. The second concerns a scalar mean. One can check it after passage to subsequences. The [operator theorem of Dauvergne and Zhang, Theorem 1.3](https://arxiv.org/pdf/2412.13032v3) can then identify the coupling with independent time increments. Tightness and verification of the hypotheses are separate problems.

**Proved elementary checks of (GS3).** For $F(f)=\sup_x(f(x)+k(x))$, the value at the maximum of two inputs is the larger output and the value at the minimum is at most the smaller output. For $F(f)=\tau\log\int\exp(f/\tau)\,d\mu$ with $\tau>0$, the two integrals for the maximum and minimum have the same sum as the original two, and their larger member is at least the larger original integral. Their product can only decrease. Both inequalities survive averaging. Neither check requires planarity.

## Examples against which to test it

In this table a test is a proof obligation. Inclusion makes no claim that the assumptions have been verified for that model.

| Models | What is seen as a height | Main proof obligation |
| --- | --- | --- |
| Vertex or edge last passage, Brownian last passage, Hammersley and polynuclear growth | Best score | Establish equilibrium and the scales outside saturated directions. |
| Directed polymers on a lattice, in continuous time or in space and time, stochastic heat equation and KPZ equation | Logarithm of a partition function or positive solution | Prove the spatial limit and localization for the polymer measure. Control endpoint regularity. |
| Planar first passage, Eden growth with its passage-time representation, random travel times in the plane | Negative passage time, or the position of a front after inversion | Bound returns to a cut and check interpolation. [Random Riemannian metrics](https://arxiv.org/abs/1407.0209) test the argument beyond independent edges. |
| Ballistic deposition, local interface updates, finite-range growth | Height of the surface | Establish an equilibrium profile and adequate separation of the randomness. |
| Random Hamilton–Jacobi equations, forced Burgers equations, general viscous growth | Potential for the velocity | Test the mean inequality or a weaker response bound. Treat memory for temporally smoothed noise. See [Bakhtin and Khanin](https://arxiv.org/abs/1708.02134) and the [SPDE working draft](https://github.com/nitromannitol/KPZ-universality-history/blob/c19895f5cbb326b86ee5b0afa01a28f72cf84286/work/zongrui/SPDE_KPZ_run_07_monograph/1.pdf). |
| Exclusion processes, stochastic vertex models, zero range and other driven lattice gases | Integrated current | Obtain or recover order and the Markov property for the observed height. Compare [Quastel and Sarkar](https://arxiv.org/abs/2008.06584) and [Aggarwal, Corwin and Hegde](https://arxiv.org/abs/2403.01341). |
| Random walk in a time-dependent medium | Log probability conditional on the medium | Requires estimates on spatial rows. |
| Random walk and Brownian web distances | An oriented distance | Check locality and direction in a common noise. [Dauvergne and Zhang](https://arxiv.org/abs/2412.13032) also discuss the coupling question. |
| A sound mode of a system of conservation laws, fluctuating fronts, entanglement in random circuits | A projected current, displacement or entropy | Identify an autonomous scalar evolution or prove the appropriate weaker prediction. [Anharmonic chains](https://arxiv.org/abs/1305.6412) and [random circuits](https://arxiv.org/abs/1608.06950) illustrate why a prediction of KPZ statistics need not specify a whole coupled field. |

A boundary or a finite circumference can change the limit. The [half-space landscape](https://arxiv.org/abs/2604.10020) and [periodic fixed point](https://arxiv.org/abs/2603.01964) require corresponding versions of (GS2). Several conserved quantities moving together, vanishing effective curvature, heavy favorable tails and long-range correlations each require an explicit analysis. A blanket fifth-moment condition would overlook the difference between a forced endpoint, an edge that can be bypassed and a reward that can attract optimal paths. The [history repository's comparison of local laws](https://github.com/nitromannitol/KPZ-universality-history/blob/83103bb412b18274da40c8478dbf16fb45cb6491/agents/astra-universality/results/criterion.tex#L6936) records this distinction.

## A check on the need for locality

**Proved.** Add the same independent Brownian motion of time to the KPZ fixed point at every spatial position. Order, the mean, submodularity and every spatial increment of every row are unchanged. At a fixed characteristic in equilibrium the variance acquires an extra term linear in time. Two far-separated changes retain a common random component. Thus equilibrium spatial increments and the mean response alone cannot force the desired transition. The example leaves open how far the quantitative separation test can be weakened.

## What counts as a narrow wedge for a polymer?

**Proved, conditional on convergence and localization of the kernel.** Suppose the scaled output is $\tau_n\log\int e^{(f_n(x)+K_n(x,y))/\tau_n}\,\mu_n(dx)$, where $\tau_n\downarrow0$, $K_n\to K$ locally uniformly and $K$ is continuous. Suppose compact volumes have $\limsup_n\tau_n\log\mu_n(C)\le0$, the hypographs satisfy the upper bound $\limsup_n f_n(x_n)\le f(x)$ whenever $x_n\to x$, and the contributions of $|x|>R$ on the scaled logarithmic scale tend to $-\infty$ as $R\to\infty$ after a limsup in $n$, uniformly on compact sets of $y$. Require also at every $x$ with $f(x)>-\infty$ and every neighborhood $I$ of $x$,
$$
 \liminf_n\tau_n\log\int_I e^{f_n(z)/\tau_n}\,\mu_n(dz)\ge f(x)\,.
 \tag{GS4}
$$
Restrict to a small neighborhood of a nearly maximizing start to get the lower bound. Bound the compact integral by its volume times the largest integrand and then let the compact increase for the upper bound. These arguments apply along every sequence $y_n\to y$ and give the claimed maximum at $y$ when it is finite.

**Proved obstruction.** A continuous triangular spike of height zero at zero and base width $2e^{-1/\tau_n^2}$ above a floor $-n$ converges in hypographs to the narrow wedge of height zero. For Lebesgue measure and kernel $-x^2$ the unscaled integral is at most $2e^{-1/\tau_n^2}+\sqrt{\pi\tau_n}\,e^{-n/\tau_n}$. Its scaled logarithm tends to $-\infty$. This rules out hypograph convergence alone. An actual point mass gives the correct narrow wedge with the normalization in (GS4).
