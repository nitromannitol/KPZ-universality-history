# A common high-score test on fixed time intervals

Consider centered scores built by composing independent unit-time kernels. The units may depend on a parameter $H$ tending to infinity. At each integer time partition space into cells indexed by $\mathbb Z$, with the initial point in cell zero. For $m\geq1$ let $Y^{(m)}_j$ be the largest centered score in these units from cell zero to cell $j$ in $m$ units of time. Use $-\infty$ for an empty family. We assume translation invariance of these laws in time and cell index and independence on disjoint intervals. We assume that an upper bound on a score is obtained by summing cell maxima over the successive intervals used by that path. At each fixed $H$, let $S_n$ be the centered score from the original point to a prescribed point after $n$ steps. Assume $\limsup_{r\to\infty}\mathbb E S_{rm}/(rm)\geq0$ for every fixed $m$.

**Proposition, proved under the stated assumptions.** Suppose that for some $\lambda,c,C>0$ the one-step estimate
$$
 \mathbb E e^{2\lambda Y^{(1)}_j}\leq C e^{-2c|j|}
 \tag{BKT1}
$$
holds uniformly. Suppose along a sequence of $H$ the vectors of cell maxima for each fixed $m$ converge in finite-dimensional distributions to $U^{(m)}_j$ in $[-\infty,\infty)$. Then
$$
 1\leq\sum_{j\in\mathbb Z}\mathbb E e^{\lambda U^{(m)}_j}
 \quad\text{for each fixed }m .
 \tag{BKT2}
$$
In particular it is impossible that for all $m$ in an unbounded set all $U^{(m)}_j$ are nonpositive and
$$
 \sup_j\mathbb P(U^{(m)}_j\geq-\eta m)=o(1/m)
 \tag{BKT3}
$$
for a fixed $\eta>0$ along that set.

**Proof.** For fixed $H$ and $m$ the sum in (BKT2) with $Y$ in place of $U$ is at least one. Indeed Jensen's inequality and a sum over cell sequences on $n$ successive intervals of length $m$ give
$$
 e^{\lambda\mathbb E S_{nm}}\leq \mathbb E e^{\lambda S_{nm}}
 \leq\left(\sum_j \mathbb E e^{\lambda Y^{(m)}_j}\right)^n .
$$
Take $n$th roots and use the mean lower bound. Applying the same product calculation to unit intervals with the terminal cell fixed gives
$$
 \mathbb E e^{2\lambda Y^{(m)}_j}\leq C_1^m e^{-c|j|},
 \qquad C_1=C\sum_{k\in\mathbb Z}e^{-c|k|}.
$$
Keep half the decay of the jumps for their net displacement. Thus at each fixed $m$ there is uniform integrability at $\lambda$ and summability in $j$. This proves (BKT2) and the same tail estimate for $U$ by truncation. The contribution in (BKT2) from $|j|>Rm$ tends to zero for $R$ large and fixed. Under nonpositivity and (BKT3) the remaining $O(m)$ terms are individually at most $e^{-\lambda\eta m}+o(1/m)$, a contradiction.

## Two routes to a contradiction

**Absence of an atom, proved under (BKT1).** If $\lim_{a\downarrow0}\limsup_H\mathbb P(|Y^{(1)}_j|\leq a)=0$ for each fixed $j$, then for some finite $D$ and $\epsilon>0$, for all large $H$,
$$
 \max_{|j|\leq D}\mathbb P(Y^{(1)}_j>\epsilon)\geq\epsilon .
 \tag{BKT4}
$$
Otherwise extract a sequence with only nonpositive one-step limits, by taking $D\to\infty$ and $\epsilon\downarrow0$ and then using (BKT1) and diagonal compactness for all components, including successive time intervals. There is no atom at zero by the assumed small-interval bound and the open-set inequality. For large $t$ we have $\sum_j\mathbb E e^{t U^{(1)}_j}<1/2$ by dominated convergence with (BKT1). For a fixed number of steps the maximum over all paths is bounded by the maximum over sequences of cells of the corresponding sums. To pass this upper bound to the limit, first restrict the cells to a finite range. Paths passing beyond radius $R$ and scoring above $-L$ have probability at most $e^{2\lambda L} C_1^m e^{-cR}$ by the same jump sum. Thus one can take limits on each finite range and then let $R\to\infty$. Equivalently, for finite thresholds upper bound the probability on an open half-line by using a slightly smaller threshold and the closed-set inequality on the finite range. Independence passes to the limiting slabs. Nonpositivity follows, and the probability in (BKT3) is bounded by $(e^{t\eta}/2)^m$ for small $\eta$. Apply (BKT2).

For vertex LPP use the cells in [the direct proof](03-high.md). In particular (H3) supplies the absence of an atom. The direct proof requires only a single fixed long trial. The proof here also applies if the growth of the scales at a fixed ratio is not yet known to be sublinear.

**Quadratic cost, proved under the following hypotheses.** Suppose limits at each fixed length are given by maxima of sums of independent continuous unit kernels $K_r(x,y)$ on $\mathbb R$, with unit cells $[j,j+1]$. Suppose
$$
 K_r(x,y)\leq-b(y-x)^2
$$
simultaneously, with $b>0$, and for some $\delta,\xi,p>0$ and every deterministic $z$,
$$
 \mathbb P\left\{\sup_{|x-z|,|y-z|\leq\delta}K_r(x,y)\leq-\xi\right\}\geq p .
 \tag{BKT5}
$$
Then (BKT3) holds on multiples of a fixed integer, contradicting (BKT2).

In fact let $m=kl$. Consider a sequence of cut locations beginning in $[0,1]$ with total score at least $-\eta m$. Its total variation is at most $m\sqrt{\eta/b}$ by Cauchy–Schwarz. Group the $m$ times into $k$ blocks of length $l$, and round the position at the beginning of each block to the nearest multiple of $\delta/4$. If $\sqrt{\eta/b}\leq\delta/(16l)$, the integer sequence of mesh indices has total variation at most $2k$. There are at most $C_\delta C^k$ such sequences. Indeed there are boundedly many first indices, at most $2^k$ choices of signs and at most $\binom{3k}{k}$ choices of absolute differences with that sum bound. In all but at most $k/4$ blocks the variation is at most $\delta/2$, so every endpoint in such a block is within $\delta$ of its rounded center.

For each deterministic list of centers the chance that a given block has fewer than $pl/2$ occurrences of (BKT5) at its center is at most $e^{-c_p l}$ by independence. The probability that some list has at least $k/4$ such bad blocks is at most $C_\delta C^k 2^k e^{-c_p lk/4}$. Choose $l$ large enough for exponential decay, then $\eta$ small enough for the variation constraint and $\eta<\xi p/8$. Off this event at least $k/2$ blocks force a loss of $\xi pl/2$ each. All other steps are nonpositive. This excludes even a supremum above $-\eta m$ and proves the assertion.

**Application, conditional on the Poisson estimates in the [history manuscript](../../../unified/kpz-unified-short.tex#L7595-L7690).** Use its uniform estimates and compactness for the scaled Poisson action at an admissible amplitude, including independence on deterministic cuts, composition, translation and shear. Its estimate for a product of two unit intervals gives (BKT1) by the quadratic correction. Only the limit of the mean score at fixed $H$ is needed for the long-time lower bound. If the centered score at the origin has a fixed positive probability of absolute value at least $a>0$ in these units while every fixed positive excess vanishes in probability, take the compact limit. By shear every rational pair has nonpositive parabolically corrected value, hence all pairs do by continuity. The origin retains positive probability of score at most $-a$ by the closed-set bound. Continuity and translation give (BKT5). This contradicts (BKT2) and gives the positive score conclusion of [the coarse path lemma](../../../unified/kpz-unified-short.tex#L7691-L7770). The block counting argument in this application is the one used there. Passing to a fixed number of slabs before applying the count removes the estimate of the sum of rare positive errors along paths of unbounded length.
