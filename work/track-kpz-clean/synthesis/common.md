# From stationary increments to the directed landscape

[23-page paper](../manuscript/common/growth.pdf) · [Standalone LaTeX](../manuscript/common/growth.tex) · [Lattice LPP proof](../manuscript/general/lpp.pdf) · [27-page version with weaker moments](tails.md) · [Status](../STATUS.md)

**Conditional theorem, unrefereed.** The same proof gives a limit of the full field for lattice last passage, a positive-temperature lattice polymer, planar first passage, Poisson forcing of the inviscid Burgers equation, and Brownian last passage. The hypotheses are verified inside this paper for Brownian last passage. The [general LPP draft](general.md) supplies them for vertex last passage as explained below. The other applications still require proofs of the stationary hypotheses.

## What one has to prove about the model

At a fixed speed $v$ find heights with stationary increments having mean $q$ per spatial step and $b(q)$ per time step, for $q$ near one slope $d$. They solve the growth equation from every earlier cut. In first passage the score is minus the passage time. The height differences dominate the score in both orders, with equality on a path to every earlier cut. That case also requires $dv+b(d)<0$.

1. At $d$ alone, $b(d+u)=b(d)-vu+\Lambda u^2/2+o(u^2)$ with $\Lambda>0$.
2. At all the nearby slopes, for some $\rho>15/2$, centered spatial increments over distance $r$ have norm in $L^\rho$ bounded by $C\sqrt{1+r}$ and unit boxes have bounded oscillation in that norm.
3. At $d$ alone, centered spatial increments on one row have a functional central limit theorem with positive variance rate $D$. No rate of convergence is required.

The result uses height unit $\alpha N^{1/3}$ and spatial unit $\beta N^{2/3}$ with $\alpha^3=D^2\Lambda/2$ and $\beta^3=2D\Lambda^2$. It proves joint convergence of the row and future scores, a positive limiting variance in these units and both bounds on the transverse scale of paths. In a polymer the path is sampled from the polymer measure.

## Where lattice LPP enters

**Implication proved under the conclusions of Sections 2–13 of the general draft.** Use the coordinates $[i,t]=(i,t-i)$, and fix an interior speed with $f(v)<\operatorname{ess\,sup}Y$. Proposition 2.2 and (2.7) of the [general draft](../manuscript/general/lpp.pdf#page=6) give the stationary solution and all the required moments. Specifically, a displacement of one time unit at fixed station is a vertical displacement on the original lattice. The same-layer increment is a horizontal displacement followed by the opposite vertical displacement. These two bounds also control a unit box. Iterating the recursion gives the required maximum from every earlier layer.

The end of Section 13 gives $d=f'(v)$ and a strictly decreasing inverse $v(q)$ of $f'$ near this contact. Thus $b(q)=f(v(q))-qv(q)$ has $b'(d)=-v$ and $b''(d)=-1/f''(v)>0$. Proposition 13.1 on [page 41](../manuscript/general/lpp.pdf#page=41) gives (1.4) by testing the interpolated row on a fixed compact interval. If the interval is $[-R,R]$, divide the error for the first $\lceil mR\rceil$ sites on either side by $\sqrt m$. It tends to zero. Brownian interpolation converges uniformly on this interval by continuity. The proof of positivity of $D$ precedes this step. These inputs are available before identifying any limiting field. Reordering space and time in the argument list gives exactly the normalization in the LPP paper.

## Why the same proof works

| Pages | Argument |
| --- | --- |
| 1–3 | State the five growth rules and the common assumptions. |
| 3–5 | Construct the Brownian stationary example and its pair of invariant inputs. Compare it to all other solutions satisfying the stated bounds. |
| 5–9 | Compare two well separated strips on the same environment. The difference of two stationary time increments is a difference of spatial increments on the two end rows. Independent strip scores therefore bound the fluctuations of a single height. Changing the slope controls the probability of leaving the strip. |
| 9–11 | Cross paths from opposite ends to control a prescribed pair. Use the same comparison to vary an endpoint. Recover composition and independence in the limit. |
| 11–14 | Recover the stationary row from past kernels, prove Brownian invariance at every drift and improve the bounds in the limit using Brownian spatial increments. |
| 14–20 | Compare limiting fields, first at one input and then at a pair of inputs. |
| 20–23 | Identify the one-point law, the full field and the sharp spatial scale. Prove necessary tail tests. |

For the Poisson model, shear gives $b(q)=b(0)+q^2/2$ once the stationary solution at slope zero is available. For the polymer the probability of visiting prescribed intermediate vertices gives the comparison of path pieces, with a logarithmic error. In first passage, the proof permits paths to return across a time cut and derives independence from the future only after passing to the limit.

## What remains to check

The condition on $\rho$ suffices for this proof. Optimality is open. For convergence in the stated topology the paper proves the necessary conditions $u^5\mathbb P(|Y|>u)\to0$ in the vertex models and $u^{5/4}\mathbb P(\tau_e>u)\to0$ for an individual edge in first passage. These tests concern the whole field of endpoints.

The paper is AI-generated and has not received human mathematical verification. The main new estimates to check are the treatment of returns across a cut in Section 3, the uniformity of the estimates in Section 4, the crossing arguments in Section 5, and the recovery of independence in Section 6. The identification in Sections 9–12 is also a proposed proof. It incorporates the specialized arguments and uses ordinary background in analysis and probability, including Brownian motion and Itô calculus. It invokes no theorem from DOV, DV or DZ. See also the [source notes](06-assembly.md).
