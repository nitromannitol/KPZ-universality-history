# C1 approaches and claims that failed

This file records where an argument failed, including failures in an otherwise successful line of work. A failure of a derivation says nothing by itself about the truth of the proposed theorem. Entries at and before 23:36 UTC on 12 December 2026 were recovered from my [attempt log](log.md). Dates identify the attempt. The current proof status and outstanding goal are in [the checkpoint](checkpoint.md).

## Current entries

### 2026-12-12 23:36 UTC · The single-slab peak argument with the full interval

[127, (P17)](results/127-accumulation/proof.md) allows an error proportional to $\epsilon\sqrt R$. To make that probability small requires tolerance of order $1/\sqrt R$ or smaller. In [98, (H1)–(H3)](results/98-gains/proof.md) enlarging the input window already costs order $S/\sqrt R$ for a large $S$. Thus the expected drop need not exceed the cost. In 127 I used losses on several slabs and enlarged the window once at the long time.

### 2026-12-12 23:31 UTC · Nonlinear test at equal probabilities

In [126, (T18)](results/126-time/proof.md) at $\theta=1/2$ the two triangles have equal area and equal absolute density. The old marked wins persist. If only one tested endpoint was marked the argument of $g'$ can nevertheless change. This prevents the comparison for general nonlinear tests. The affine variance bound survives.

### 2026-12-12 23:31 UTC · Reversing the probability imbalance

For $\theta<1/2$ the adverse triangle in (T18) has density $(1-\theta)^2$ exceeding the favorable $\theta(1-\theta)$. Preservation of the indicators alone fails to prove even the affine sign cell by cell.

### 2026-12-12 23:31 UTC · Localizing the time sign

In [124, (P15)](results/124-increase/proof.md), with $s\in J$ and $t>J$, expansion of $J$ to the right can take in $t$. The last row can go from positive to zero since both competitors are now in the same marked class. This precludes transferring the individual truncated coefficients by the win-preserving comparison of 126. The full interval avoids this issue at a cost in the span.

## Earlier attempts

### Restoring a competitor by a random overshoot

One random increase need not restore both boundaries of the two marked classes. The excess can extend the right class. In 124 I separated the coefficients according to which boundary matters. [Attempt of 2026-12-12 23:13 UTC](log.md#L1252)

### Imposing (P7) on all clipped laws

A strictly positive translation of a weight near the clipped top exits its support. The translated measure has no bounded density relative to the clipped law. In 125 I established the needed inequalities before restricting the finite boxes. [Attempt of 2026-12-12 23:07 UTC](log.md#L1248)

### Substituting a seed chosen after the experiment

The supremum of conditional tests over the seed is uncontrolled by their average. In (A11) the interval is deterministic given the other data and the counted slab is still fresh. [Attempt of 2026-12-12 23:07 UTC](log.md#L1248)

### Simple removal of the lift in a peak test

Lowering the earlier competitors preserves two prescribed marked wins. It can also extend the left interval, erasing a coefficient of the test in 97. The bounded-cost restoration in 122 needs an extra hypothesis. [Attempt of 2026-12-12 23:01 UTC](log.md#L1244)

### Using the translated survival bound at the top

At a finite upper endpoint $b$, $S(b)=0$ and $S(b-B)>0$ for each $B>0$. The cancellation in (L7) leaves terms in this region, including ties at a top atom. [Attempt of 2026-12-12 23:01 UTC](log.md#L1244)

### Obtaining a power by reweighting the fresh cone only by age

At age $s$ the cone of one terminal has $s+1$ sites. Cauchy–Schwarz bounds the squared signal divided by the cost by $\sum_{s<k}1/(s+1)$. The logarithm in 120 falls short of a linear variance bound. [Attempt of 2026-12-12 22:46 UTC](log.md#L1238)

### Fresh delays in a monotone clock coupling

A delay independent in law after the previous departure has occurred also has the same law on the complementary event by stationarity. Monotonicity then forces $S(u+v)\le S(u)S(v)$, false for Pareto tails. [Attempt of 2026-12-12 22:36 UTC](log.md#L1234)

### Taking the cutoff limit of the Brownian theorem

The convergence rate in 114 depends on the support. The array $\mathbf1_{k\le e^M}$ illustrates the failure of interchanging the length and cutoff limits. The box argument used in 119 has additional moment hypotheses. [Attempt of 2026-12-12 22:36 UTC](log.md#L1232)

### Requiring the gamma-type moment bounds at every order

Already at one edge (H1) or (P6) forces exponential tails. Recovery transfers the obstruction to the weight, so this assumption excludes polynomial tails even when a moment above five exists. [Attempt of 2026-12-12 22:36 UTC](log.md#L1232)

### Obtaining both increment tails from calls alone

In (Q4) the conversion of an expected excess into a probability costs $k/V(k)$. The needed upper bound on $V(k)/k$ is missing for general unbounded laws. [Attempt of 2026-12-12 22:36 UTC](log.md#L1230)

### Passing the rectangle identity at fixed ages only

Nonnegative terms give only a lower bound after taking limits. Mass could escape to infinite age. The long- and short-interval estimates of 117 were needed to get (U10). [Attempt of 2026-12-12 22:20 UTC](log.md#L1226)

### Interpolating a profile by the maximum of two translates

The max interpolation commutes with updating the layer. Reparametrizing by the common scalar absorbs $B$, and the centered end correction has mean zero. This loses the desired quadratic lower term. [Attempt of 2026-12-12 22:15 UTC](log.md#L1222)

### Repairing the two lifted marks by the same change

Lowering both marks can admit an exterior competitor. Raising the common parent can also raise the competitor at $x+2$, which uses the same parent. Before cancellation even the relative interval may exclude all interior marks, as in the two-point example in the log. [Attempt of 2026-12-12 22:15 UTC](log.md#L1220)

### Reading uniformity in the cutoff from the box volume

The volume $O(A^5)$ in 116 is obtained at fixed curvature and diffusivity constants. Their dependence on the support is uncontrolled, so a moment above five alone does not justify uniform comparison through this estimate. [Attempt of 2026-12-12 22:09 UTC](log.md#L1212)

### Bounding the edge tail by a union over all observed weights

In 115 the naive union with the long-run bound loses more than one moment. For $r$ near five this misses the required exponent above four. The joint resampling estimate (T10) saves the additional power. [Attempt of 2026-12-12 22:02 UTC](log.md#L1206)

### Shifting the row sign for long upper tails

For Pareto tails $S(u+v)/S(u)\to1$ at fixed $v$ for any fixed shift. If $S(v)<1$ the kernel $S(u)S(v)-S(u+v)$ becomes negative. The bounded-law comparison in 93 therefore has no such extension. [Attempt of 2026-12-12 21:56 UTC](log.md#L1202)

### Inserting the two marks at an ordinary split

Deleting the parent layer removes a possibly larger weight from the duplicated parent than from its competitors. The marked weights can lack any remaining room to recover the deficit. [Attempt of 2026-12-12 21:56 UTC](log.md#L1200)

### Replacing the scale by an observed fluctuation norm

There is no lower growth bound on that norm at zero label in this argument. The outgoing power estimate uses a quadratic support inequality still unavailable there. [Attempt of 2026-12-12 21:56 UTC](log.md#L1198)

### Direct ordering of a move to the next profile

In the two varying child maxima, the triangular area from ordering the changes left first has the wrong sign for the desired lower estimate. Keeping the endpoint corrections in 126 led to a different signed formula. [Attempt of 2026-12-12 21:47 UTC](log.md#L1194)

### Applying the uniform local contraction to atomic weights

At ordinary sites even a tiny continuous contraction can change the law to a singular one. The two Lebesgue integrations at the marks in (AR1) give no freedom to move those ordinary weights. [Attempt of 2026-12-12 21:47 UTC](log.md#L1192)

### Letting the nonzero label tend to zero in 114

The constants in 95, 97, 104 and 111 are only uniform on compacts avoiding zero. Also $D(d)\ge d^2$ degenerates. This limiting step proves neither positive diffusivity nor exclusion of a horizontal segment. [Attempt of 2026-12-12 21:40 UTC](log.md#L1188)

### Using the square martingale directly for unbinned comparison

The fine exceptional probability is multiplied by the density cutoff, whose exponent need not be smaller. In 113 I used the first absolute moment and a power close to one. [Attempt of 2026-12-12 21:35 UTC](log.md#L1184)

### Multiplying upper tests evaluated at the realized filling

Resampling can destroy the tests in a previously exposed box. In 110–111 I used only tests visible from the retained data and the latest required interval. [Attempt of 2026-12-12 21:30 UTC](log.md#L1180)

### Selecting a single earlier optimizer with ties

One optimizer can suffice to specify an ordinary path. For displaced success another earlier maximizer could miss the required mark. In 109 all earlier winners on the two sides are retained. [Attempt of 2026-12-12 21:23 UTC](log.md#L1176)

### Charging a small slack at every cut

The same nearly tied alternative may survive unchanged across many cuts. Only a strict change supplies a distinct competing path avoiding the original one on the required strip, as used in 108. [Attempt of 2026-12-12 21:18 UTC](log.md#L1172)

### Dividing upper and lower interval powers

The exponents in 105 differ, so division need not give the uniform conditional half-slab bound of 92. The constrained middle-third argument of 106 uses a fresh comparison. [Attempt of 2026-12-12 21:12 UTC](log.md#L1168)

### Bounding the wider probability by one in (L16)

This loses the desired nearly linear lower exponent. In 105 the estimate is first iterated over successively wider radii at the same short scale. [Attempt of 2026-12-12 21:03 UTC](log.md#L1164)

### Using the whole fresh slab estimate with its exterior already fixed

The conditioned exterior can include counted weights of the slab. In (E7) I conditioned instead on the chosen interior, resampled the outside and retained the later offsets. [Attempt of 2026-12-12 20:49 UTC](log.md#L1160)

### Bounding each initial line integral by absolute variation

This discards the cancellation with the output edge in (A3). In 102 the average over seeds and the monotonicity of the difference of maxima give a summation by parts. [Attempt of 2026-12-12 20:41 UTC](log.md#L1154)

### Discarding exceptional coalescence levels one at a time

A typical long-slab failure estimate need not pay for the ratio of time scales or for all possible centers. In 103 I tested several departures in one annulus. [Attempt of 2026-12-12 20:41 UTC](log.md#L1154)

### Selecting a time cut using earlier weights

The independence used in (C2) holds for a fixed cut with independent later data. A union over all possible selected cuts can overwhelm the bound. [Attempt of 2026-12-12 20:25 UTC](log.md#L1150)

### Keeping terminal bins for lattice laws

The ordinary difference for integer weights is integer valued. On displaced success the difference contains the continuous integration variables $u-v$. The support comparison in the bin argument of 92 cannot be transferred literally. [Attempt of 2026-12-12 20:13 UTC](log.md#L1142)

### Reconnecting the two original sites of a short interval

The full-scale diameter bound does not control their displacement in units of the shorter scale. In 99 I used a replacement at the same speed and adjusted a longer link. [Attempt of 2026-12-12 20:13 UTC](log.md#L1140)

### Reading the localized soft-maximum sign at one station

A term at one $j$ may have either sign. The proof in 97 sums over the two consecutive marked intervals before using positivity. [Attempt of 2026-12-12 20:04 UTC](log.md#L1136)

### Deducing positive scores from a loss and a count of disjoint paths

An optimizer can choose its starting position outside the prescribed loss event. Paths passing through many different sites at one cut can meet on both sides, so a disjoint-path count does not bound those sites. [Attempt of 2026-12-12 19:55 UTC](log.md#L1128)

### Centering at a randomly selected launch site

Centering at every fixed site does not imply centering after selection. In 95 I controlled the conditional means on a full interval in (D13). [Attempt of 2026-12-12 19:47 UTC](log.md#L1124)

### Tilting just past a high-mass interval

The resulting use of (BL2) needs a bound on contact variation on a still wider interval, precisely what is missing before doubling. The two searches in 95 avoid this. [Attempt of 2026-12-12 19:47 UTC](log.md#L1124)

### Universal support of scaled affine maxima

For fair bits the centered maximum over all half-sized subsets, divided by $\sqrt n$, tends to $\min(N(0,1/4),0)$. Its upper endpoint is an atom despite the vanishing size of every input coefficient. [Attempt of 2026-12-12 19:41 UTC](log.md#L1120)

### Integrating against a weight density in the signed area proof

An arbitrary bounded law can have atoms or singular continuous parts. In 94 averaging the two orders of two independent copies supplies Lebesgue area without assuming a density. [Attempt of 2026-12-12 19:34 UTC](log.md#L1116)

### Restarting the directed site test at a minus vertex

The next successor would cost a factor two after a crossing. The condition $\phi<1$ does not absorb that factor. In 93 I restarted at a plus vertex in the split graph. [Attempt of 2026-12-12 19:30 UTC](log.md#L1112)

### Log concavity of the score distribution for bounded laws

For a single Bernoulli score with upper probability $r$ the cdf at $1/2$ is $1-r<\sqrt{1-r}$ on the unit interval. This violates the log concavity used for the uniform law in 92. [Attempt of 2026-12-12 19:30 UTC](log.md#L1112)

