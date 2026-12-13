# The selected edge and recent area at the endpoint exponent

Retain the real i.i.d. law with $\mathbb E|\omega|^r<\infty$ for $r>5$, top mass below $p_c$, and the entire family of sufficiently high integer two-sided clips. The labels lie in a fixed compact interval. Use the notation and independence assumptions of [155](../155-selected-edges/proof.md) and [156](../156-young/proof.md). In particular $D_x$ is an absolute spatial or parent edge from stationary input or a profile of arbitrary affine age. The selector $x(\lambda)$ and the two lists of offsets used in the difference $U$ of two maxima are jointly independent of the evolving profile and its past weights. The lists are independent of price. The selectors need only be measurable. Write $q_{k,T}$ for the nonnegative mass of sources over the last $T$ layers as in 156, either in stationarity or starting from a line. Let $V_T(k)$ denote the variance of the spatial difference at length $k$ after $T$ steps from the line.

**Theorem.** There is a nonnegative summable sequence $a_j$, $j\ge0$, such that, for $2^j\le u<2^{j+1}$ and $L\ge0$,
$$
  \int\mathbb E\big[\mathbf1_{|\lambda-U|\le L}
          \mathbf1_{D_{x(\lambda)}>u}\big]\,d\lambda
                        \le a_j (L+u)u^{1-r}.                    \tag{SA1}
$$
For $k,T\ge1$ and **every** $B=2^j$,
$$
        q_{k,T}+|V_T(k)-V_T(k-1)|
                          \le C B+a_j T B^{2-r}.                 \tag{SA2}
$$
The bounds are uniform in the family above. In particular $\sup\mathbb E D_x^{r-1}<\infty$ at fixed stations with uniform integrability of those powers, and the left side of (SA2) is $o(T^{1/(r-1)})$ uniformly.

Throughout the proof summable sequences may be increased by adding other summable sequences or multiplying by fixed constants. For each fixed $c>0$ the original law has a summable sequence
$$
    b_j(c)=2^{rj}\mathbb P(|\omega|>c2^j)
                 +2^{(r-1)j}\mathbb E[|\omega|;\ |\omega|>c2^j].
                                                                    \tag{SA3}
$$
Indeed sum the two geometric series separately at each value of $|\omega|$. This bound also dominates every clip. Shifting indices by bounded amounts, or taking a sum of translates with summable nonnegative coefficients, preserves summability, with zero extension outside the index set.

## 1. Ordinary errors in the presence of one altered site

Use the ordinary events of [154](../154-slope-control/proof.md) with the constants $C_*,\epsilon,\nu$ there, decreasing $\epsilon$ as necessary. In its dyadic test for a straight run of $H$ steps replace the error threshold at $n=2^l H$ by
$$
                     C_* n^{1-\epsilon}+2c_1 H .                  \tag{SA4}
$$
For sufficiently small fixed $c_1>0$ and large $H$ a straight start still forces one of the errors. Indeed the Jensen gap between consecutive dyadic prefixes in §1 of 154 is now at most $C(n^{-\epsilon}+c_1 H/n)$, by optimality and the three score comparisons. The affine terminal comparison with a rounded contact has the same bound at the last dyadic scale, since the duration is between $n$ and $2n$. Apply (SLP3) there and to the prefixes as in (SLP4). The total variation tested by the telescoping comparison of clipped slopes is bounded by
$$
                   C\big(H^{-\epsilon/(1+\nu)}+c_1^{1/(1+\nu)}\big).
$$
In stationarity the limiting clipped slope is still $d$ almost surely as established there independently of the test thresholds. Taking this bound below one excludes a straight start by the clipping margin.

Consequently for an error $E_n$ at (SA4) and a specified site $z$ in the counted square, (SE6) of 155 holds with
$$
                     D'_z=\{w<|\omega_z|\le c_1 H\} .
$$
Indeed replacing just that site by a fresh value with magnitude at most $c_1H$ changes all ordinary scores by at most $2c_1H$. The new sample fails the test at $C_*n^{1-\epsilon}$ independently of the old $D'_z$, so
$$
                 \mathbb P(E_n\cap D'_z)
                        \le C n^{2-r+2r\epsilon}\mathbb P(D'_z).
$$
The cost of requiring a small replacement is bounded uniformly for large $H$. To use (SE3) on the full square, the chain maximum on $D'_z$ costs at most $c_1H$ plus the maximum omitting $z$. Its excess over $C n$ is controlled in expectation on $D'_z$ by (SE4) with $z$ omitted and independence. This gives the price integral bound
$$
                    C(L+n)n^{2-r+2r\epsilon}\mathbb P(D'_z).     \tag{SA5}
$$
All sites translate with the price-selected station and the finite-horizon restrictions of 154 remain in force.

## 2. Two columns

We prove (SA1) at $u=2^j$ for large $j$. Intermediate values follow by monotonicity at the cost of a fixed factor. A finite initial range uses the bound $2L$. For one parent edge use (SE7) of 155, the sum of paired column differences until the first step toward the other column, plus one final weight. For an entirely straight path of finite affine duration use the last charged index and add $|d|$ as there. For a negative edge it suffices to test the output weight.

Take $K=\lceil u^{3/2}\rceil$. The cost of a straight run of length $K$ in (SE5) is at most $C (L+u)u^{1-r-\delta}$ for some $\delta>0$. Indeed the gaps $3(r-2)/2-(r-1)$ and $3(r-3)/2-(r-2)$ are strictly positive, so $\epsilon$ can be chosen small enough.

Clip the two columns for this comparison at $w=c_2 u$ with $c_2>0$ sufficiently small. The probability of a clipped partial sum up to $K$ exceeding $u/2$ is at most $C u^{-N}$, with $N$ prescribed as large as desired before fixing $c_2$. To see this, let $Y$ denote one clipped difference. These variables are independent, centered, of bounded second moment, and $|Y|\le2c_2u$. Set $\theta=M(\log u)/u$ with $M>2(N+3)$ and $2c_2 M<1/4$. Taylor's inequality gives
$$
          \mathbb E e^{\theta Y}\le
                          1+C\theta^2 e^{2c_2u\theta},
           \qquad K\theta^2 e^{2c_2u\theta}=o(1).
$$
Apply the exponential bound to each partial sum and sum over at most $K$ indices. The clipped single site and $|d|$ cost less than $u/2$ in total. As in 155, the price integral for the exceptional sums is at most $C(L+K)u^{-N/2}$ by (SE3) and the second norm of the absolute sum on the two columns. Taking for example $N>4r+10$ gives a summable cost after division by $(L+u)u^{1-r}$.

For a single specified magnitude larger than $c u$, the integral costs at most
$$
             C\big((L+1)\mathbb P(|\omega|>cu)
                           +\mathbb E[|\omega|;\ |\omega|>cu]\big)
                  \le C_c b_j(c)(L+u)u^{-r}
$$
by (SE3) with that single site. Use $c=c_2$ for the first $u$ indices on both columns, at total cost $C b_j(c_2)(L+u)u^{1-r}$. For each $H=2^i u<K$, $i\ge0$, and indices in $[H,2H)$ below $K$, magnitudes above $c_1 H$ cost at most $C b_{j+i}(c_1)(L+H)H^{1-r}$ in total. The normalized sum over these blocks is bounded by
$$
                         C\sum_{i\ge0}2^{-(r-2)i}b_{j+i}(c_1),
$$
summable in $j$. To charge the remaining magnitudes above $w$ we also require a run of at least $H$ steps. Use (SA5) at every $n=2^lH$ and sum over at most $2H$ sites, with the same squares as in 155. This costs at most
$$
                           C u^{-r}(L+H)H^{3-r+2r\epsilon}.
$$
The sum over $H$ divided by $(L+u)u^{1-r}$ is at most $C u^{2-r+2r\epsilon}$, also summable for the chosen small $\epsilon$.

These cases exhaust the comparison. A spatial edge is a difference of two edges to a common parent and uses the two estimates at $u/2$ with the corresponding offsets of the selector. At affine age zero it is deterministic. This proves (SA1). With a constant selector, dividing by $2L$ and letting $L$ diverge gives the fixed-station bound $C a_j u^{1-r}$, proving the assertion on moments by dyadic summation.

## 3. Integrated gain and older cut

Use the proof of (Y3) in 156 at $B=2^j$. In its case $D\le Z$ and $R\le Z<2R$, $R=2^i\ge B/2$, the conditional first moment of $Z$ on this range is at most $C b_i(1/2)R^{1-r}$ by the independent extra weights and (SA3). For $D>Z$ and $R\le D<2R$ use (SA1) with $L=6R$, threshold $R/2$, and the conditional first moment bound of $Z$. The price selector and offsets in the difference $U$ depend only on the independent continuation and additional layer as in (Y4). Summing the shells and enlarging the summable sequence, with the bounded initial shells covered separately, gives
$$
                  \int\mathbb E G_m^+(-B)\,d\lambda
                                        \le a_j B^{2-r}.
$$
Reflection uses the same estimate on an enlarged compact. The exact comparisons (Y5)–(Y8) therefore give at duration $m$ the upper bound
$$
             C(1+B)+a_j m B^{2-r}
                       +C\sum_{i=0,k}\mathbb E(n_i^2+(p_i^*)^2)  \tag{SA6}
$$
for the mass in (Y6), with $n_i,p_i^*$ evaluated at the older cut. The constant multiplying the sequence has been absorbed.

For either older increment $D_*$ the negative second moment and positive first moment are bounded as in 156 §4. In stationarity choose the duration $m\in[T,2T]$ of (Y10). For $u=2^i$, the fresh-weight union in (Y12) costs $C b_i(1/2)T u^{-r}$. The remaining event at an interior station requires both a stationary edge above $u/2$ in absolute value and an independent continuation gradient above $u/2$ in absolute value. The sum of the latter probabilities is at most $C T/u$ by (Y10). At the boundary use only the edge. By the fixed-station estimate this gives, for a summable sequence $c_i$,
$$
                \mathbb P(D_*>u)\le c_i(Tu^{-r}+u^{1-r}).
$$
In the affine case at duration $T$ the older changes are bounded above by the largest of $T+1$ fresh weights plus a fixed constant. Hence the same bound holds by (SA3), after enlarging $c_i$. For the second moment up to $B$ use $B\mathbb E D_*^+$. Above $B$ sum the last bound times $4u^2$ dyadically to get
$$
                \mathbb E D_*^2\le C B+
                    CT B^{2-r}\sum_{l\ge0}2^{-(r-2)l}c_{j+l}.
$$
The term from $u^{1-r}$ is uniformly bounded.

This proves the required mass estimate in (SA6). Nonnegativity in each age gives restriction to duration $T$ in stationarity. In the affine case (Y6) counts the last $T$ layers of duration $T+1$. Use duration $T-1$ there for total duration $T\ge2$ and the uniform bounded cost of the first layer as in 156 §5, also covering duration one. The affine identity (FD9) of [132](../132-finite-depth/proof.md) gives the remaining variance bound in (SA2). Finally use $B$ within a factor two of $\delta T^{1/(r-1)}$ at fixed $\delta>0$ and let $T\to\infty$, then $\delta\downarrow0$. $\square$
