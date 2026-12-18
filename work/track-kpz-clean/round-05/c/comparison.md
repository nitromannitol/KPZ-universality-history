# Which parts of the comparison use a density

Let $Y$ have a fixed real vertex law and put $S(x)=\mathbb P(Y>x)$ and $F=1-S$. Use the arrival convention of [the scale estimates](../a/proposal.md) and the stationary inputs, terminal pairs and polynomial cutoffs of [the terminal comparison](../b/proposal.md). All statements concerning those inputs are conditional on the estimates cited. Constants can depend on the law, a fixed compact set of admissible slopes, the fixed cutoff powers and the accuracy exponents.

**Conclusion, conditional on the cited layer and comparison estimates.** The route through (SA7), (TB1) and (TB3) permits atoms. The shorter route through (AC1) and (EX1) works even for some laws with a singular part, by §2 below. The applications to Gaussian weights and an exponential plus an independent bounded or Gaussian perturbation use the signed row estimate in either route. For a unified argument use the general comparison in §3 after (SA1)–(SA19), retain the density proof as the short alternative for the two named models and use (SA7) for the lower links of the field. The vanishing fifth tail gives a separate reduction in §4, conditional on two probability estimates.

## 1. Signed weights and the scale proof

**Tail hypotheses, proved.** In [the signed row argument, (HR1)–(HR4)](../../synthesis/05-rows.md) the upper inequality is needed only with a sufficiently large shift. For example take $b>0$ with $C S(b)\leq 1/2$ in (HR1). Each increment $a+b$ decreases $S$ by a factor at least two wherever the starting argument is nonnegative. Iterating after the one use of the product bound at shift $a$ proves the bound $C'e^{-c'l}S(u)S(v)$ at shifts $l\geq a$. The shifted hypothesis therefore suffices for (SA1). The area calculation in (HR3) has no need of a density. For $t<0$ and $v\geq0$, put $z=t+v$. When $t\geq c_*$ one has $h(t)=0$ and $z\geq t-l$, so the first line gives $-F(t-l)S(z)$. The second line gives $-F(t-l)S(z-h(t))$ because the positive part vanishes. Both cases therefore have the factor $F(t-l)$ at fixed $t,z$. This is the region requiring the lower residual bound or the stated variant. Suppressing $S(z-h(t))$ would leave the ratio $F(t-l)/S(v)$, which diverges as $v$ grows for an unbounded upper tail whenever $F(t-l)>0$.

**Applications, proved.** Translate so that the mean is positive and both half-lines have positive probability. For a Gaussian the logarithms of both tails are concave. For instance the ratio of the density to the upper tail is increasing since the reciprocal is proportional to $\int_0^\infty\exp(-(xs+s^2/2)/\sigma^2)\,ds$ for the centered law of variance $\sigma^2$. This gives both residual estimates. For an exponential of rate one plus an independent bounded or Gaussian $Z$ the upper tail is bounded above by $e^{-x}\mathbb E e^Z$ and below by $c e^{-x}$ for $x\geq0$, using a bounded interval of positive $Z$-probability. In the bounded case the lower endpoint is finite. In the Gaussian case condition on the exponential and use the Gaussian lower residual bound uniformly below a fixed upper endpoint. These laws are absolutely continuous by convolution. A log-concave distribution function is not needed. Indeed for $Z$ equally likely to equal $0$ or $1$ the distribution function of the sum has strictly positive value and an upward jump of its derivative at one. The derivative of its logarithm jumps upward too. This excludes that hypothesis in [the log-concave argument, §1](../../synthesis/05-unbounded.md) for general bounded perturbations.

**Scale and insertion, conditional on the scale and insertion estimates.** Use the translated profile differences in (HR2), undo the deterministic translation and use the common lower bound $Y_U$ in the insertion proof by subtracting it from each $D_i$. The nonnegative argument then applies and adding back the integrable term preserves convergence of the means. The needed gap below the essential supremum holds on compact subsets of the nonsaturated directions by (SA6). In its half-line calculation the ordinary set at a successful block is a subset of the half-line ending at the old right edge. Taking the union with the same new interval increases its final right edge at least as much as for the full half-line, since the operation of taking descendants preserves unions. This justifies using the smaller set even when it has holes.

## 2. A finite test for using the density proof

Let $\rho$ be the mass of the singular part in the Lebesgue decomposition of the weight law. For $p\in[0,1]$ mark sites independently with probability $p$. Let $\chi_l(p)$ be the expected number of sites reachable from one start at time $l$ by paths with all arrivals marked. Assume that for some integer $l\geq1$,
$$
 \chi_l(\rho)<1.
 \tag{CM1}
$$
For $l=1$ the expectation is $2\rho$. For $l=2$ it is $4\rho^2-\rho^3$ since each extreme site requires two marked arrivals and the middle one requires itself and at least one of its two parents. In particular (CM1) includes $\rho=1/2$.

~~~
       o   o   o      time 2
        \ / \ /
         o   o        time 1
          \ /
           o          time 0
~~~

The middle endpoint has two possible parents. It contributes only once when both are marked.

**Proposition, conditional on the same lattice inputs as (AC1) and (EX1).** Under (CM1), [the density estimates, (AC1) and (AC2)](../../synthesis/05-density.md) and [the shifted estimate, (EX1)](../../synthesis/02-excess.md) hold with changed constants and with a possibly smaller power in (AC1). All path choices at ties are rightmost. The test (CM1) concerns only this route.

**A fraction of regular arrivals, proved.** Let $N$ be a Lebesgue null set carrying the singular part and $f$ the density of the absolutely continuous part with its original mass. For large $M$ use the set
$$
 E=\{y\notin N: |y|\leq M,\quad f(y)\leq M,\quad S(y)\geq 1/M\}.
$$
The probability $p=\mathbb P(Y\notin E)$ decreases to $\rho$ since the absolutely continuous part gives zero mass to $\{S=0\}$. The function $\chi_l$ is a polynomial by finiteness of the cone. Fix $M$ with $r=\chi_l(p)<1$. Increase $p$ slightly by independent extra marking if necessary so that $r>0$. Call every arrival outside $E$ bad.

Take $n=\lfloor T/l\rfloor$ complete blocks. On a path with at most $\epsilon T$ arrivals in $E$ there are at most $\epsilon T$ unrestricted blocks. In the others use only bad sites. From every initial site the expected number of endpoints after a prescribed list of $j$ unrestricted blocks is at most $(l+1)^j r^{n-j}$. Condition successively on the reached sets and use the union bound and fresh layers. Thus the probability of such a path from a single start is at most
$$
 \sum_{j\leq\epsilon T}\binom{n}{j}(l+1)^j r^{n-j}\leq C e^{-cT}
$$
for fixed sufficiently small $\epsilon>0$. Indeed the rate per block is at most $\log r+H(2l\epsilon)+2l\epsilon\log((l+1)/r)$ for large $T$, with $H$ the binary entropy. The bound absorbs polynomially many starts. Use as $G_T$ the event that every path has at least $\epsilon T$ arrivals in $E$. This argument applies also to the observed tubes and independent extensions in the last part of the density proof.

**The single-layer estimate, proved.** Freeze everything except $Y_z$ at a prescribed site, so the scored maximum is $X=\max(a+Y_z,b)$. A winning arrival at $z$ in $E$ has $a+Y_z>b$ almost surely even if the law has atoms elsewhere. Its density in $X$ is bounded by $M^2 S(b-a)$ and supported on $a+[-M,M]$. Integrating the factors $S(b-a)$ and summing on the layer gives at most one because strict winning at $z$ requires every maximizer to visit $z$. This proves (AC2). Averaging over the layers on $G_T$ loses only a factor $1/\epsilon$.

**Large frequencies, conditional on the local comparison preceding (TB5).** In the single-layer redraw use $m=\lfloor T^\zeta\rfloor$ groups of equal length up to one, covering all layers except $m+1$ gaps of length $\lceil T^{1-\eta}\rceil$ before, between and after them. Take $\eta$ from that comparison and $0<\zeta<\eta$, decreasing $\zeta$ further as in the proof of (AC1). Thus the gaps use $o(T)$ layers, each gap permits the local comparison and each fixed layer has selection probability at most $2m/T$. Conditional on the full redrawn array the selected indices remain independent uniforms. Its rightmost winner on $G_T$ has at least $\epsilon T/2$ regular arrivals inside the groups, giving a conditional expected count of at least $\epsilon m/3$ at the sampled indices. An exponential bound for independent indicators gives at least $\epsilon m/6$ regular arrivals outside probability $Ce^{-cm}$.

The two swaps proving (TB5) give equality of the selected vertices even with ties. The swap between the full redraw and original winners produces a single-redraw maximizer using the full-redraw vertex. Hence the single-redraw rightmost vertex is at least that far right. The swap between the single-redraw winner and its complementary redraw produces the reverse inequality. A rightmost winner at every layer exists by taking the pointwise maximum of maximizing paths, using exchange at meetings and additive endpoint prices. Union over the $m$ required swaps costs $O(mT^{-c_1})$. Take the arc tolerance in (AC2) so that conditional on the original array and chosen indices the probability of a regular arrival and phase in the arc is at most $\epsilon/100$ for each single redraw. These tests are conditionally independent. A second exponential bound leaves at least $\epsilon m/12$ factors bounded by a constant strictly below one in the cosine product. This gives (AC1) and its independent-sum estimate with the original proof.

**The shifted pair, conditional on the fine-level tests in (EX1).** For an old success the two selected arms cannot meet after starting at distinct prescribed children. At a meeting the rightmost maximizing prefixes would agree. On the first arm take its first arrival $z$ in $E$ strictly after the mark. The probability that none occurs within $m_0=\lceil C_0\log k\rceil$ steps is at most $(l+1)r^{\lfloor m_0/l\rfloor}$. Choose $C_0$ so that the polynomial source count $O(k^{2K_0})$ times this bound is $O(k^{-10})$.

At depth $j\leq m_0$ retain a possible $z$ only if one of its parents can be reached from the mark by a bad path of length $j-1$. This test omits $Y_z$. The expected number retained is at most $2(l+1)r^{\lfloor(j-1)/l\rfloor}$. Given all weights except $Y_z$, the first maximum through $z$ is affine of slope one and the second avoiding $z$ is fixed. On the required event both equal the actual maxima. Since $Y_z\in E$, the interval $I$ for their difference costs at most $M|I|$. The fresh-product expectation of the count remains valid conditional on the exterior since the entire short cone lies inside the box. Sum the geometric bounds over $j$. This gives the same $C|I|$ per candidate as in (EX1), before imposing the remaining cell tests. This argument avoids a sum over all prefixes, which at $\rho=1/2$ need not decay.

## 3. General laws and two marks

**Counting and restriction, conditional on (TB1)–(TB3).** The strip test (TB2) needs a positive probability of a large confined link. Its covariance argument uses an increasing event and bounded overlap of strips. Successive conditional quantiles couple the original and increased arrays also for atomic laws. The test concerns the fresh array with the exterior fixed. A simultaneous estimate on the whole original array supplies necessary events for that test and must be used before conditioning. In the subsequent record count the witnesses are allowed to intersect until the prescribed $5R$ cutoff. This matters when transferring a record to the reference array by redrawing the strip, since the changed pieces need not themselves be disjoint optimizers. Past the strip, the original chosen subpaths are rightmost between their own endpoints in both arrays.

For a signed law integrate the two marked arrivals with
$$
 K_F(u,w)=F(\min(u,w))S(\max(u,w)).
$$
For independent copies $Y,Y'$ and nonnegative measurable $h$, the integral of $h K_F$ is the expectation of the integral of $h$ over the square $[Y,Y']^2$ on $Y<Y'$. This follows by Tonelli. Thus its mass is $\operatorname{Var}Y$, and the part outside $[-H,H]^2$ has mass $O(e^{-cH})$ under two exponential tails. With at most $P^D$ candidates, take $H=C_E\log P$ so $c C_E>D+E$. This leaves mass $O(P^{-E})$ for each prescribed $E$. For shifted pairs the ordinary array on the polynomial cones gives the same estimate after a union bound. Count possible sources uniformly over the restricted marks only. The marked-to-ordinary prefix loss is then $O_E(\log P)$ by the adjacent stationary increment bound. The estimates for arbitrarily filled hidden boxes in [the two-sided argument, last section](../../synthesis/05-unbounded.md) concern a different comparison and keep their full quantifier.

If a fine-level estimate integrates over a strip of $u$-length at most $Ag$ depending on $w$, the bound $K_F\leq1$ alone would leave an infinite integral in $w$. Instead use
$$
 \int_{\mathbb R}\sup_u K_F(u,w)\,dw
 =\int_{\mathbb R}F(w)S(w)\,dw=\tfrac12\mathbb E|Y-Y'|.
$$
When (TB1) already gives $Ag\geq P^\delta$, the total mass bound alone costs at most $Ag\operatorname{Var}Y$. The fixed-resolution sum comparison then has endpoint loss $O(R_0/(Ag))=O(R_0P^{-\delta})$. At the short slab transfer in (TB5), $h\leq C(1+R^q)^p$ implies $T<(R+1)h$ is polynomial in $R$. An exponential union bound on the relevant sites permits cost $O(h\log R)$ within the power slack there. No part of this calculation uses absolute continuity of the vertex law.

**Tangents, conditional on (FC4) with simultaneous endpoint bounds.** Work on the deterministic polynomial lists of cuts, endpoints and restricted marks. Repeat [the frequency estimate, (FC4)](../../synthesis/03-frequency.md) for each prefix from the actual split, extending the list to every candidate split and each integer $t\geq P^{\delta_0}$. The prefix loss against ordinary stationary heights is $O_E(\log P)$ on these lists. This is $o(A_t)$ and the same spatial and time estimates give $|Y(t)|\leq C_E(\log P)^2 W_t$ simultaneously. This uses the maximizing subpath between its own endpoints and does not condition on the selected split.

Take $T\geq cP^\zeta$ in (FC5), $\kappa<1/2$, and $0<\delta_0<\zeta(1-\kappa)/2$. At a maximizing violation with multiplier $M>1$ the speed bound gives $t\geq Y(t)>B_T(t)\geq cT^{(1-\kappa)/2}$. Thus the prefix bound applies. Concavity of $B_T$ and $B_T(0)=0$ give
$$
 0<MB_T'(t)\leq Y(t)/t\leq C_E(\log P)^2P^{-\kappa\delta_0}=o(1).
$$
Round down on the mesh in (FC3), keeping the slopes inside a compact neighborhood of the tested velocities in the nonsaturated set. The same argument works on the reflected arm. For the principal band use its own positive lower power before choosing the fine exponent. This verifies the order of choices in [the joining argument, (JN1)](../../synthesis/05-join.md).

## 4. Scope of the fifth-tail criterion

**Simplification, proved.** In [the tightness proof, §3](proposal.md) use (SA7) directly after flooring at $-S_m$. In scaled units choose $s>A+J$, where $A$ bounds the losses of every segment on the successful path and $J$ bounds a single step loss. With probability at least $1/2$ every segment of some path scores strictly above $-s$. Therefore the floored terminal score is at most $-2ks$ with probability at most $2^{-k}$. This removes the separate finite-bit approximation. Restoring the selected path still uses opposite monotonicities. The estimate $C m^{-2/3}z^{-5}$ for the restoration and the little-oh at each fixed $m$ remain necessary in the summation over short links in this proof.

**Scope, proved implications.** The one-point bound (FT1) forces the positive fifth tail by itself. Given (FT1) and the independent input with Brownian input and output marginals, the negative fifth tail (FT2) is necessary and sufficient for field tightness on compact sets of positive time gap. Given only (FT1) and (FT2), Theorem 3 gives the quadratic expansion at the specified velocity and the indicated convergence of moments whenever the centered passage variable converges in law. The identification of the entire field also uses [the limit argument, hypotheses 1–3](../../synthesis/04-limits.md). None of these implications identifies a stationary variance rate without the corresponding row information.

**Remaining estimates, conditional.** For general real laws with $u^5\mathbb P(|Y|>u)\to0$, the one-point estimate and the independent Brownian input and output are still required at the tested scale. This applies equally to the changing clipped laws in Theorem 2. The proof for each fixed clipping gives no uniform onset in its cutoff. For example take a symmetric law with $\mathbb P(|Y|>u)=u^{-5}/\log u$ for $u\geq e$ and put the remaining mass at zero. The fifth-tail test holds but both nonzero exponential moments diverge. Already at depth one the horizontal increment is the sum of an independent $Y_1$ and $(p-h^1_0)_+$. Since $p>\mathbb EY$, the latter is almost surely finite. The negative exponential moment of this sum is infinite by independence and strict positivity of the second factor after exponentiation, and the positive one is infinite as well. Thus (HR2) cannot provide the missing estimates for this example. This rules out that exponential-moment route only.
