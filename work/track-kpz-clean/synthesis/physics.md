# What physical assumptions should imply the KPZ fixed point?

[The common proof](../manuscript/unified/unified.pdf) · [Precise hypotheses](general-03.md) · [Two-point functions in equilibrium](response.md) · [An example where order fails](order.md)

[Tests on growth from a plane](planes.md) · [Which assumptions remain for which models?](general-04.md)

## A proposed statement

**Conjectural.** Work in the bulk of a one-dimensional system with one fluctuating conserved field at the characteristic speed under study. Write the field as the slope of a height $H$. In an interval of mean slopes $q$ around $d$, suppose there is a homogeneous stationary state, with no phase coexistence. Measure the mean height growth rate $b(q)$ in this state. Let $D$ be the asymptotic variance per unit length of the height at a fixed time at slope $d$. Orient the height so that $\lambda=b''(d)>0$. Suppose $0<D<\infty$ and $0<\lambda<\infty$.

These two numbers set the units. Put
$$
 S=(D^2\lambda T/2)^{1/3},\qquad W=2S^2/D,\qquad v=-b'(d)\,.
 \tag{PS1}
$$
Follow the characteristic at speed $v$. When there is local relaxation, short-range driving and no other slow field contributing on these scales, the prediction for a continuous initial scaled height $f$ of at most linear growth is
$$
 \frac{H(vTt+Wy,Tt)-d(vTt+Wy)-b(d)Tt}{S}
 \ \Longrightarrow\ \sup_x\{f(x)+\mathcal L(x,0;y,t)\}\,.
 \tag{PS2}
$$
Here $\mathcal L$ is the directed landscape. The stronger question, when the dynamics specify how to use the same randomness for different inputs, is whether several evolutions have this limit jointly with one $\mathcal L$. The size of the errors in local relaxation, the dependence on the noise, tails and the influence of other fields all require quantitative tests. As worded this is a physical prediction. The two measured numbers alone do not encode the hypotheses of the proof.

## What in the physics suggests this statement?

* **The local equation.** [Kardar, Parisi and Zhang, pp. 889–891](https://courses.physics.ucsd.edu/2020/Winter/physics116/KPZ%20Model.pdf) use a local smoothing term, the quadratic change of growth speed with tilt and short-range noise. Their normal growth example explains the quadratic term. Their transformations relate the equation to Burgers flow and directed polymers. This suggests expanding the stationary speed at the slope being observed. A coefficient in a bare microscopic rule need not equal this derivative.
* **The parameters.** [Krug, Meakin and Halpin-Healy, abstract](https://journals.aps.org/pra/abstract/10.1103/PhysRevA.45.638) report tests using stationary measurements for ballistic deposition, restricted solid-on-solid growth and finite-temperature directed polymers. [Spohn, Section 2, equations (2.7)–(2.14) and (2.24)](https://arxiv.org/pdf/1201.0645) uses the average current and integrated covariance. In the convention $H_i-H_{i-1}=\eta_i$ for conserved particles we have $b=-j$ and $v=j'$. His wedge prediction concerns a one-point distribution. Formula (PS2) asks for an evolution.
* **The observer and the initial condition.** [Spohn, Sections 3–5](https://arxiv.org/pdf/1601.00499) distinguishes fixed directions of Eden growth, propagation along a characteristic in equilibrium and the different one-point laws. [Takeuchi, Sections 5.5–5.6, 6 and 7](https://arxiv.org/pdf/1708.06060) compares the flat, curved and stationary regimes and two-time observations. At a fixed point in space a moving stationary profile can create fluctuations of order $\sqrt T$. The choice of frame in (PS2) matters even when the equilibrium law is very simple.
* **The mode.** [Spohn, Sections 3, 4 and 7.3](https://arxiv.org/pdf/1305.6412) expands the currents in normal modes of the linearized equations. In that theory different characteristic speeds separate the peaks, and the quadratic coupling of a mode to itself matters. For coincident speeds the separation argument fails. A prediction for a density two-point function does not by itself specify a joint height law. In an anharmonic chain it is the projected sound mode one should investigate. The common proof has no such reduction yet.

## A threshold suggested by physics

[The spatial covariance argument](correlated.md) deals with additive Gaussian noise independently refreshed in time. Suppose its spatial covariance is positive and comparable to $|j|^{-\beta}$ at large separation. [Canet and Moore, equation (13)](https://arxiv.org/pdf/cond-mat/0604301) give a prediction for when long-range noise matters. In the one-dimensional scaling the dividing power is $\beta=1/2$.

* **Conditional.** For $\beta>1/2$ we can remove the finite dependence range from the common proof under the other hypotheses specified in (CG1)–(CG2). This includes the stationary bounds and two quadratic bounds on the mean growth. The region influencing a terminal height can be approximated by a moving cylinder. The covariance cost of separating two such cylinders, divided by the squared height scale, goes to zero.
* **Proved obstruction in the draft.** For $0<\beta\leq1/2$ even joint convergence from finitely many linear profiles and their maxima with the usual constant units is impossible. A random boundary height lets one measure how strongly the terminal still responds to interior noise. This gives a lower covariance bound at large scaled separations incompatible with the directed landscape. The argument at equality rules out this limit even if the exponent of the fluctuations stays $1/3$.

## What we can prove, and where to change the proof

**Proved under explicit hypotheses in unrefereed drafts.** A [short two-point test](response.md) derives the spatial Brownian limit and all the spatial moment bounds from equilibrium response on a block. Put a small field of order $m^{-1/2}$ on each of a few intervals in $m$ sites. It suffices that the variance per site stay bounded under a constant field near $d$, that the variance rate at $d$ be positive and that distant covariances make a vanishing total contribution per site under these fields at $d$. The mixed second derivatives of the log moment generating function then vanish between separated intervals. This yields independent increments in every spatial limit. No rate of decay is needed. Even pairwise independence at zero field is insufficient, as shown at the end of the note.

**Conditional on the dynamics.** The current proof also needs local comparison, sufficiently independent driving, and an estimate on the evolution of a maximum. [Theorem 1.1](../manuscript/unified/unified.pdf) derives the quadratic dependence up to a slowly varying correction from a weaker assumption on $b$. Theorem 18.1 gives the constants in (PS1) under a condition on splitting the equilibrium profile. Thus a model need not come with an exact formula for $b$.

**Proved limitation.** The [speed-dependent exclusion example](order.md) has strictly positive susceptibility and quadratic response and satisfies the static test. The model used for a numerical test in [Ferrari and Liu, Section 4.2.1](https://arxiv.org/pdf/2412.11626) fails even stochastic order at small times. An assumption of exact microscopic order excludes this example. The natural question for the common argument is whether one can prove comparison with an error small relative to $S$, only where the limiting height can be affected.

This review is in progress. The first search returned 3,370 unique arXiv records from seven overlapping queries. Of those, 1,597 matched the KPZ name or acronym in the title or abstract. These are retrieval counts. The reading list excludes the papers on quantum gravity and the unrelated scaling relation with the same initials. The links above identify the parts used for this note. Searches also cover growth rules, polymers, currents, stochastic equations and transport. Several uses of the acronym describe other questions. Papers used to motivate the hypotheses are separate from the mathematical inputs to the common proof.
