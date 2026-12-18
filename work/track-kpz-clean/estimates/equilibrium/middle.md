# Testing covariance under a field between two intervals

**Theorem, proved under the hypotheses stated here.** Use the hypotheses of the first paragraph of [Lemma 1](response.md), including $\liminf_m D_m>0$. At slope $d$, write $Y_m(t)=X(mt)/\sqrt m$ for the centered row and $Y_m(I)$ for its increment across $I$, using linear interpolation where necessary. Suppose for every pair of bounded intervals $I<J$ with positive separation and every fixed real step function $\theta$ supported strictly between them, with finitely many pieces,
$$
 \operatorname{Cov}_{z,m}(Y_m(I),Y_m(J))\ \longrightarrow\ 0
 \quad\text{for all sufficiently small real }z.
 \tag{AM1}
$$
For this covariance multiply the initial row law by $\exp(z Z_m)$ and normalize, where $Z_m=\int\theta\,dY_m$ is a finite weighted sum of increments. Include $z=0$. Assume $\sup_m\mathbb E e^{a |Z_m|}<\infty$ for some $a>0$ allowed to depend on the test. It suffices that the exponential bound holds for single intervals, by Hölder's inequality. This exponential bound follows, for instance, from (SR1) of [the two-point note](../../synthesis/response.md). Only fields vanishing on the two tested intervals and outside the space between them enter (AM1).

Then the conclusions of [Theorem 1](response.md) about slow variation, Brownian motion and the growth limit apply, without its moment and slope-response tests (LSR1). No quadratic growth constant is claimed from this argument alone. If $D_m\to D>0$ the spatial variance rate is $D$.

**Alternative sufficient condition, proved.** One may omit all exponential integrability beyond the spatial moment estimates already assumed. Instead of (AM1), require for every such test and each integer $j\ge0$ that
$$
 \kappa\left(Y_m(I), Y_m(J),
       \underbrace{Z_m,\ldots,Z_m}_{j}\right)\longrightarrow0.
 \tag{AM2}
$$
Here $\kappa$ denotes a joint cumulant, given by the coefficient of the multilinear monomial with each argument treated separately in the formal logarithm of the moment generating series. This test concerns signed sums of cumulants with exactly one occurrence at each end. It requires no bounds on sums of their absolute values. In both versions the estimates need only hold on sequences used in the compactness argument, for every choice of power there.

**Proof, Step 1, proved.** Let $Y$ be a limiting row on a selected sequence as in Lemma 1. The moment estimates give uniform integrability of every fixed product. Write $A=Y(I)$, $C=Y(J)$, $Z=\int\theta\,dY$. Under (AM1) the covariance passes to the limit for small $|z|$ by the exponential bound and Hölder's inequality. Under (AM2) pass all coefficients by the moment bounds. Either way the following identity holds as a formal series in $z$,
$$
 \mathbb E(ACe^{zZ})\mathbb E(e^{zZ})
    =\mathbb E(Ae^{zZ})\mathbb E(Ce^{zZ}).
 \tag{AM3}
$$
Indeed after division by the square of the second factor, the left minus right is the mixed derivative in the two endpoints of the formal logarithm, at zero endpoint fields. By continuity in every finite moment this identity extends to adjacent intervals and step functions reaching their boundaries, provided the interiors are disjoint and the weight lies between the two intervals. The constant coefficient gives zero covariance for all disjoint increments. Stationarity and additivity of the variance now give $\mathbb E Y(t)^2=D_* |t|$, $D_*>0$. Lemma 1 gives deterministic quadratic variation $D_*\,dt$ on bounded intervals, with convergence of the masses in every fixed norm.

**Step 2, proved.** For any future interval $J$ and any step sum $S=\int\phi\,dY$ on an interval to its left, allowing contact at one point, we claim
$$
 \mathbb E(C S^l)=0\qquad(l=0,1,2,\ldots).
 \tag{AM4}
$$
The first two cases follow from centering and orthogonality. Suppose the assertion holds through degree $l-1$, $l\ge2$. In (AM3) the factor $\mathbb E(Ce^{zZ})$ has zero coefficients through order $l-1$. Hence
$$
 \mathbb E(A C Z^{l-1})=0.
$$
Partition the support interval of $\phi$ into a fine grid, splitting at its break points. Write $A_i$ for the increment on the $i$th cell, $\phi_i$ for its coefficient and $S_{>i}=\sum_{j>i}\phi_j A_j$. Add these cells from right to left and telescope
$$
 \mathbb E(C S^l)=
 \sum_i\sum_{h=1}^l\binom lh\phi_i^h
     \mathbb E(C A_i^h S_{>i}^{l-h}).
$$
The linear terms vanish exactly by the preceding identity with $Z=S_{>i}$. The sum for $h\ge3$ is $O_{J,\phi,l}(\sqrt\delta)$ at mesh $\delta$ by Hölder's inequality and the spatial moment estimates. For $h=2$ use the weighted quadratic variation on each constant piece as in Lemma 1. The right-end weight $C(\int_{(x,\infty)}\phi\,dY)^{l-2}$ is continuous with all supremum moments on the support. Thus that sum tends to
$$
 \binom l2 D_*\int \phi(x)^2\,
     \mathbb E\!\left[C\left(\int_{(x,\infty)}\phi\,dY\right)^{l-2}\right]dx=0
$$
by induction. Shortened cells at the break points are negligible by the same moment bounds. This proves (AM4).

**Step 3, proved.** No assertion about density of polynomials for an unknown row distribution is needed. Add cells of a step sum from left to right instead. For $S(x)=\int_{(-\infty,x]}\phi\,dY$, the linear terms vanish by (AM4). The same estimates at each $x$ give
$$
 \mathbb E S(x)^l=\binom l2 D_*\int_{-\infty}^x
           \phi(t)^2\mathbb E S(t)^{l-2}\,dt\qquad(l\ge2).
$$
The mean is zero. These are the normal moments of variance $D_*\int_{-\infty}^x\phi^2$. The normal law is determined by its moments, for instance by expanding the characteristic function and bounding the remainder of even order by the corresponding normal moment divided by its factorial. This proves the Brownian law of the row. The remaining passage from selected to all scales is as at the end of Section 2 of the proposal.

**Application to B, conditional only on the indicated hypotheses.** In the bounded independent vertex and edge polymer, B Section 1 gives the spatial exponential moment bounds and stationarity. [The lower power bound](forcing.md) and B (PB1)–(PB6) give the positive variance and the growth power. Thus the only additional test for this route is (AM1), at the chosen slope. This is a shorter conditional alternative to the first meeting argument. I have not derived (AM1) directly from B's elementary estimates. B's full Brownian approximation implies (AM1) by uniform integrability and independence in the limit.

**Scope of the test, proved.** In a static row (AM1) does not imply Brownian motion. Take increments $A G_i$ with $G_i$ independent standard normals and $A$ a common independent nonconstant variable taking values one and two. Conditional on $A$, both endpoint increments are independent centered normals unaffected by any interior field. For interpolated endpoints the strict gaps avoid any common lattice cells for all large $m$. Therefore (AM1) holds. Every normalized sum has the same non-Gaussian mixture law and the limiting quadratic variation on an interval of length $s$ is $A^2s$, by conditioning and the second norm computation for independent squared increments. This checks exactly which extra conclusion from the dynamics is used.


## One frequency and one field strength suffice

**Corollary, proved under the same dynamical hypotheses.** For each $I<J$ as above and each finite union $K$ of disjoint intervals strictly between them, let $A_m,C_m$ be the two row increments, and $Z_m=Y_m(K)$ the sum over $K$. Include the empty union. It suffices that
$$
 \mathbb E[A_m C_m e^{i Z_m}]\mathbb E[e^{i Z_m}]
  -\mathbb E[A_m e^{i Z_m}]\mathbb E[C_m e^{i Z_m}]\ \longrightarrow 0.
 \tag{AM5}
$$
There is no exponential moment assumption in this test. The same replacement is valid for (AS3) in [the finite experiment](slants.md). All endpoints can be restricted to rational values. Equivalently take two independent copies and use half the expectation of
$$
 (A_m-A'_m)(C_m-C'_m)e^{i(Z_m+Z'_m)}.
$$
Real and imaginary parts use only the cosine and sine of the two sums. In microscopic units the frequency is $1/\sqrt m$ on the selected intervals and zero elsewhere. No uniformity in the number of intervals is required.

**Proof, Step 1, proved.** Pass to limiting rows $Y,Y'$ independently with the same law. Use the empty union first. This gives orthogonality of disjoint increments, hence variance $D_*|t|$ and deterministic quadratic variation for $Y$ and $Y'$ by Lemma 1. Put $W=Y+Y'$. The sum of the products of the two rows' increments on a partition of an interval of length $L$ with mesh at most $\delta$ has second moment at most $D_*^2 L\delta$. Indeed the off-diagonal terms vanish by independence of the two rows and orthogonality within each. Thus $W$ has deterministic quadratic variation $2D_*\,dx$ on our grids.

**Step 2, proved.** Take any step function $0\le h\le1$ supported strictly between $I,J$, with finitely many intervals. Within each such interval use a fine grid and independently retain each cell with probability $h_j$, the constant value of $h$ there. Test (AM5) in the limit for each possible union and average. With $A=Y(I)$ and $C=Y(J)$ this gives
$$
 \mathbb E\left[(A-A')(C-C')
           \prod_j(1-h_j+h_j e^{i\Delta_j W})\right]=0 .
$$
This is an identity for each fixed grid. Grids and all intervals can first be rational, then extended by continuity. Almost surely the maximum mesh increment tends to zero. Uniformly in $0\le p\le1$ at $x$ near zero,
$$
 \log(1-p+p e^{ix})=ipx-\tfrac12p(1-p)x^2+O(|x|^3)
$$
using the branch continuous at zero. The sum of the cubic errors tends to zero in probability by the increment bounds. By Step 1 the product tends in probability to
$$
 \exp\left(i\int h\,dW-D_*\int h(1-h)\,dx\right).
$$
Its modulus is bounded by one before the limit. Pass the expectation by uniform integrability, cancel the deterministic nonzero factor, and use the two independent copies to get (AM3) at the characteristic-function level for all these step coefficients.

**Step 3, proved.** Fix any finite family of disjoint intervals in the gap. The last characteristic identity holds in the open box where all coefficients lie between zero and one. The identity is smooth to every finite order on real coefficients by the spatial moments. Every mixed derivative is therefore zero at the origin by continuity from that box. Taking directional derivatives, now in any signed direction, gives the formal identity (AM3) for arbitrary step sums as required. Finish by Steps 2–3 above. This argument tests only the response of two exterior increments to one selected set in the intervening region.


## Memory and fields on a slab

**Corollary, proved conditional on [C's trajectory theorem](../memory/comparison-theorem.md) and [independence estimate](../memory/independence.md).** In the setting of (CI1), (CI2), (CT1), one may replace (CT2) by any of (AM1), (AM2), (AM5). The conclusions about preparations retain (CT6).

**Step 1, proved.** Use Steps 1–8 of C with $D_0=2$ in the units there. Before any use of prediction, the upper and lower linear bounds on the variances pass to every selected limiting row $Y$. This suffices in Step 7 by interpolation with the fourth moment. Hence Step 8 still gives local bounded variation near Lebesgue almost every point almost surely for the difference of two central trajectories at fixed positive time $h$ in common future noise. The martingale part of Step 6 is not used here. For this corollary (AM3) at order zero already gives exactly linear variance, but the next proof of deterministic quadratic variation works with just the two bounds and along grids where the variance ratio has a limit.

**Step 2, proved.** For any two disjoint compact intervals $I,J$ of positive separation and arbitrarily small $\epsilon>0$, choose a slightly larger interval around each with disjoint closures. Take a central sample and two further central samples using the full common future box (CT5). In addition take two localized central samples using as conditioning noise the respective moving regions over the two larger intervals, from the same lower cut $3g$ through $T$ in C's raw time units. These regions have distance tending to infinity from one another, since velocities are fixed, spatial separations have order $W$ and noise range is fixed. Work on a full box containing these regions. Couple each further full sample with its corresponding localized sample as follows.

Use a common independent template for the initial row of each pair by (CI8), with $A$ there large enough for all observation boxes. Use independent templates between pairs. Given each template, sample using only the indicated conditioning noise and independent extra randomization for each draw. The two localized draws are independent, since their noises and templates are independent. The full samples have their usual joint law, including independence given the full noise. In every joint limit the two initial rows of each pair coincide after repinning, by (CI8) and $g^\beta/S\to0$. This use of (CI8) avoids any need to assume a row already independent of the microscopic future.

Compare each pair on an intermediate cylinder around its interval, contained in the shared region in the limit. For positive $h$ sufficiently small the two rows agree modulo constants throughout that interval at time $h$ with probability at least $1-\epsilon$, jointly for the two pairs. Indeed use the limiting comparison of Step 5 of C and auxiliary rows on the respective noises with large opposite fixed scaled slopes $\pm M$. Repin at the midpoint of the relevant interval. Lower both auxiliary rows there by $M$ times a radius strictly between the target radius and the comparison radius. At time zero the mean margins at the sides and on the target are then positive multiples of $M$, with the two required opposite signs. The centered spatial errors on the fixed interval have bounded norms independently of $M$. Choose $M$ large and then $h$ small by continuity of the finitely many limiting trajectories. The base agreement and side inequalities give the two orders at time $h$. The same assertion with one common $h$ holds for finitely many pairs of intervals by retaining their couplings separately on one extraction and reducing $h$ as needed. The sampled auxiliary trajectories do not affect the joint law of the central samples.

**Step 3, proved.** For a compact interval let $Q_\delta$ be the sum of squared increments on a uniform mesh of spacing $\delta$, with shortened end cells if needed. Its norm at every fixed order is bounded by a constant times the interval length, by the spatial estimates. For each further full sample the sum on its time $h$ row differs in second norm by $o(1)$ from the sum on the original time $h$ row, as $\delta\downarrow0$. Indeed the sum of squares for the difference of the two rows tends to zero in first norm. Partition first into fixed coarser cells. On any coarse cell where the difference has bounded variation the sum tends to zero by continuity and uniform integrability. A cell of length $l$ contributes at most $Cl$ times the square root of the failure probability by moment bounds. For fixed coarse mesh the cost of cells crossing its boundaries tends to zero. Send the coarse mesh to zero using local bounded variation almost everywhere and dominated convergence. Higher norm convergence now follows from the uniform bounds. Use Cauchy–Schwarz on the discrepancy of the two sums.

Thus for any two separated intervals as above the covariance of their $Q_\delta$ for $Y$ tends to zero. Indeed replace their time $h$ rows first by the further full samples, then by the independent localized samples. The latter error is at most $C_{I,J}\sqrt\epsilon$ by Step 2, and $\epsilon$ was arbitrary. To conclude on a bounded interval split into $n$ equal pieces first. For fixed $n$, crossing terms of the mesh have vanishing cost. All nonneighboring pairs of pieces have vanishing covariance and the diagonal and adjacent pairs contribute $O(1/n)$ in total by the second norm bounds. Send $n$ to infinity. This proves deterministic quadratic variation, including the convergence against random continuous weights by the argument of Lemma 1. In particular joint stationarity of a pair generated from a finite conditioning box was not assumed.

The proofs of (AM3)–(AM5) now apply as before. Use the resulting Brownian row at Step 9 of C and continue with C's identification and scale argument.

