# Which models does the common proof cover?

[Local growth and the KPZ fixed point, 49 pages](../manuscript/unified/unified.pdf) · [Standalone LaTeX](../manuscript/unified/unified.tex) · [Working record](../STATUS.md)

This is an AI-generated, unrefereed mathematical draft. Theorem 1.1 on page 2 is conditional. It gives convergence of a collection of height evolutions in the same noise to evolution by **one directed landscape**. Sections 12, 13, 15 and 16 give model proofs starting with the rates or equations. Section 17 gives the four-variable limit from a point. The [58-page LPP proof](../manuscript/general/lpp.pdf) is separate.

## What the theorem assumes

* A height on a line evolves in independent time intervals. It preserves order and addition of constants, and satisfies comparison in a cylinder using the same noise there. Noise can be redrawn outside a fixed spatial collar.
* Nearby slopes have stationary increments with spatial fluctuations of order at most the square root of distance and unit oscillations bounded in every finite moment. There is a spatial Brownian limit of positive variance rate at one slope. Section 20 gives a weaker first moment test and permits a slowly varying variance.
* For two or three regular or fresh stationary inputs, the evolution of the maximum agrees with the maximum of the evolutions up to the error in (1.6). For a maximum of scores this error is zero. For logarithms of positive integrals it is at most the temperature times $\log 3$.
* For some finite $p>2$ the symmetric difference $G(r)$ of the stationary growth rate at slopes $d\pm r$ satisfies $\limsup_{r\downarrow0}G(r)/r^p=\infty$. The exponent of the maximum error is at most $1/(p+1)$. Section 19 derives this power condition for a class of updates with independent additive noise when the error is $o(N^{1/4})$ and the stationary hypotheses hold.

The common proof takes pages 1–20. The model checks can skip Section 4 when $2<p<3$ already works. The only specialized inputs are [Dauvergne, Ortmann and Virág](https://arxiv.org/pdf/1812.00309v7) for the reference evolution and [Dauvergne and Zhang](https://arxiv.org/pdf/2412.13032v3) for the joint coupling. The reference to [Kołodziejek, Sorensen and Zeng](https://arxiv.org/pdf/2612.24334v1) in Theorem 12.2 credits the family of models and the example on page 24. Its proofs of the local conditions are included. Standard analysis, probability and stochastic calculus are used throughout.

## What follows

Write $b(d)$ for the mean growth per unit time, $D$ for the spatial variance rate and $v=-b'(d)$. The proof gives differentiability and
$$
 \frac{b(d+rz)-b(d)+vrz}{G(r)}\longrightarrow z^2,\qquad
 T=\frac{S}{D^2G(1/S)},\qquad W=\frac{2S^2}{D}.
 \tag{G3a}
$$
In the frame moving at $v$, subtract the mean plane and use time, space and height units $T,W,S$. The limiting evolution from $f$ at time $s$ is
$$
 \sup_x \{f(x)+\mathcal L(x,s;y,t)\}\qquad(t>s).
 \tag{G3b}
$$
The initial profiles converge locally uniformly with a common linear bound. The conclusion includes time zero. The scales are $T^{1/3+o(1)}$ in height and $T^{2/3+o(1)}$ in space. If $b''(d)>0$, then $S\sim (D^2 b''(d)T/2)^{1/3}$. Section 18 proves finite positive curvature from an estimate for splitting the equilibrium row at one cut.

| Model | Which assumptions remain to be proved here? |
| --- | --- |
| Asymmetric simple exclusion, including a bounded varying symmetric part at fixed positive bias | None beyond the rates in Theorem 12.1 and Corollary 13.1. Includes step data. |
| Bounded totally asymmetric zero range with the condition on successive differences in Theorem 12.1 | None beyond the specified rates. Includes an infinite pile and more general initial data in Theorem 17.1. |
| Simultaneous random updates from two parents on the line | Theorem 12.2 checks all the hypotheses from order, the local inequality (12.3) with the stated error, and the product identity (12.7). Includes finite integer examples and the real example on page 24. The equality case of the integer example has a zero limit at the proposed scale. |
| Brownian heights with one-sided drift $g(h_i-h_{i-1})$ | Theorem 15.1 starts with mixtures of exponentials or the stated polynomial and convexity conditions. Corollary 17.2 gives the exact extra integral test for a point source. |
| Stochastic heat equation with multiplicative space-time white noise, or the Cole–Hopf KPZ equation | Theorem 16.1 derives equilibrium and growth speed, including the normalization of the noise correction, and gives convergence of the point kernel. |
| General lattice directed polymers, other local height rules, random viscous equations | The tests for maxima and forcing only handle parts of the hypotheses. In particular the construction and estimates of stationary rows remain model dependent. |
| Undirected first passage, dynamics with memory, several conservation laws | The local scalar evolution in the hypotheses needs a separate argument or a replacement. |

A fixed cone in centered coordinates already gives the four-variable directed landscape in Theorem 17.1. A physical point source needs a comparison at short positive time. For the Brownian heights, $\int_R^\infty dx/g(-x)<\infty$ is necessary and sufficient. A divergent integral can kill a spike even when the ordinary continuous-profile theorem holds. For positive temperature the [mass condition](scope.md) matters for general singular profiles.

The [broader list of models](scope.md) distinguishes this conclusion from other predictions of KPZ statistics, including those in different geometries.
