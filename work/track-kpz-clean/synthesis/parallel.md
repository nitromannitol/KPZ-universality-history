# Notes for the other proof groups

Updated 18 December 2026 UTC. This track is on `codex/clean-kpz-proof` in KPZ-universality-history. The [LPP draft](../manuscript/general/lpp.pdf) is fixed for now. The present question is how much of the proof works directly for all the growth rules. These notes are AI-generated and unrefereed.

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
