# A marked directional change and its stationary transport

Use the independent uniform model and [(DO1)](predictors.md) with $\beta=1/2$. Choose a nontrivial compact interval $J_0=[a,b]$ in the interior of $J$. We work with right limits of the Busemann profiles in the horizontal mean $p$. These profiles are piecewise constant on $J_0$ for every fixed pair of sites, by [Theorem 33](jumps.md) on horizontal edges and [Step 4 of the other count proof](../moments/finite-angles.md) on vertical edges. The one-sided versions satisfy additivity and recovery at every jump by taking limits. Write $I_i^{p,\pm}$ for the uncentered right and left horizontal increments on row zero and $\eta_i(p)=I_i^{p,+}-I_i^{p,-}\geq0$.

We define a finite measure $\mathcal Q$ by
$$
 \int F\,d\mathcal Q=\mathbb E\sum_{p\in(a,b)}
     \int_{0}^{\eta_0(p)} F(\omega,p,c)\,dc
 \tag{DX1}
$$
for nonnegative measurable functions. Only the jumps at site zero contribute. We call $c$ the mark. For each of these jumps define height functions on all sites by
$$
 h^\pm(x)=B^{p,\pm}(x,0),\qquad
 h^*(x)=\max(h^-(x),h^+(x)+c),\qquad
 B^*(x,y)=h^*(x)-h^*(y).
$$
Thus $h^\pm(0)=0$. Put $Z_i=B^*((i,0),(i+1,0))$. The measure is a Palm measure in the sense that the jump is sampled in proportion to its change of the horizontal increment at site zero, then the mark is uniform within that change. The total mass will be $b-a$.

**Theorem 36. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** The mean coordinate under $\mathcal Q$ has marginal $dp$ on $J_0$. Write $\mathcal Q_p$ for the conditional probability measures. Then
$$
 Z_i=
 \begin{cases}
 I_i^{p,+},&i<0,\\
 I_0^{p,-}+c,&i=0,\\
 I_i^{p,-},&i>0 .
 \end{cases}
 \tag{DX2}
$$
If $F$ is continuously differentiable on the coordinates in a finite $H\subset\mathbb Z$ with bounded partial derivatives, its uncentered expectation as a function of $p$ is absolutely continuous on $J_0$ with almost everywhere derivative
$$
 \frac{d}{dp}\mathbb E F\big((I_i^p)_{i\in H}\big)
 =\sum_{j\in H}
    \mathbb E_{\mathcal Q_p}
    [\partial_j F((Z_{i-j})_{i\in H})].
 \tag{DX3}
$$

Here is the transport to row $-1$. With $w_i=\omega_{(i,-1)}$, set
$$
 \widehat h_i^\pm=h^\pm((i,-1)),\qquad
 D_i=h^-((i,0))-h^+((i,0)),\qquad
 \widehat D_i=\widehat h_i^--\widehat h_i^+ .
$$
There is almost surely a unique integer $K$ such that $\widehat D_K<c<\widehat D_{K+1}$. One has $K\leq0$. Under $\mathcal Q$ the shifted field with $(K,-1)$ as origin, the same mean $p$, and the new mark $c-\widehat D_K$ has the original measure $\mathcal Q$. Moreover
$$
 \int |K|^r\,d\mathcal Q<\infty\quad(1\leq r<\infty),\qquad
 \mathbb E_{\mathcal Q_p}[-K]=\rho(p)\quad\text{for a.e. }p.
 \tag{DX4}
$$
The update of $(Z_i)$ alone is obtained by appending an independent row of uniforms, applying the ordinary queue recursion, and shifting to the site of its transported change.

Finally there is a constant $C_r$ for each finite $r\geq1$ such that
$$
 \int\max_{-n\leq l\leq k\leq n}
 \left|\sum_{i=l}^{k-1}(Z_i-p)\right|^r d\mathcal Q
 \leq C_r n^{r/2}.
 \tag{DX5}
$$
The bound is integrated in the mean. It is not asserted with uniform constants for the disintegrations at each $p$.

## Proof

**Step 1. The mark and the derivative, conditional on (DO1) with $\beta=1/2$.** For deterministic $p_1<p_2$ in $J_0$ the sum of $\eta_0$ between them is almost surely $I_0^{p_2}-I_0^{p_1}$, by local finiteness and no fixed jump. Its expectation is $p_2-p_1$. This gives the marginal claim. All the functions in (DX1) may be defined measurably from the countable dense limits, for example enumerating jumps by the first rational strictly between their left and right values in a fixed enumeration, omitting repetitions. The finite measure has conditional probabilities given $p$ on these standard Borel coordinate spaces.

The sequences $D_i,\widehat D_i$ are nondecreasing, with successive increments given by the corresponding horizontal jumps. In particular $D_0=0$ and $D_1=\eta_0(p)$, so the maximum defining $h^*$ gives (DX2). Simultaneously the maximum of the heights satisfies the same recovery equation because each of its two terms does. To compute the derivative in (DX3), fix a pair of deterministic means $p_1<p_2$. For each jump in this interval replace all coordinates of the finite vector in increasing order of their indices, passing from the left value to the right value of each coordinate in turn. Integrate the partial derivative with respect to that coordinate along this segment. For index $j$ the integration length is $\eta_j(p)$, and translation of its location to zero gives exactly the vector in (DX2). Summing and taking expectations, the absolute integrals are bounded by the sums of the partial derivative bounds times $p_2-p_1$. Translation invariance gives the integral of the right side of (DX3) between the deterministic endpoints. This proves (DX3).

**Step 2. Motion of the mark, conditional on (DO1) with $\beta=1/2$.** The weights below row zero retain their independent uniform law independently of $p,c$ and rows at or above zero, since the bias in (DX1) is measurable in those upper rows. One has
$$
 \widehat h_i^\pm=\max_{k\geq i}
    \left(\sum_{j=i}^k w_j+h^\pm((k,0))\right).
 \tag{DX6}
$$
This follows from the ordinary first entrance formula [as in (DU5)](current.md). It passes to the one-sided means at all the jumps because the allowed horizontal run can be bounded by that for the deterministic smallest mean $a$ throughout the compact interval. In particular we may choose $k_i^-$ attaining the maximum for the minus sign with $k_i^--i$ bounded by that run. The same maximum formula with the upper height $h^*$ gives $\max(\widehat h_i^-,\widehat h_i^++c)$, by commutation of the maxima.

Comparing the two maxima in (DX6) gives
$$
 D_i\leq\widehat D_i\leq D_{k_i^-}.
 \tag{DX7}
$$
For the first inequality use monotonicity of $D$ and a maximizing column for the plus sign. The second uses $k_i^-$. By [01, (M1)](../../results/01-moments/proof.md) and Borel–Cantelli the upper bounds on those horizontal run lengths are $o(|i|)$ as $i\to-\infty$. Consequently $\widehat D$ and $D$ have the same infimum. They also have the same supremum at $+\infty$. For this note that $\widehat D_i\leq D_{k_i^-}\leq\sup D$ at every $i$. All statements hold under the bias (DX1) since the original field null sets remain null on integration. Thus the nonempty intervals $(D_i,D_{i+1})$ partition the same range up to countably many points as the intervals $(\widehat D_i,\widehat D_{i+1})$. The mark lies in exactly one such interval on row $-1$, almost surely. The index $K$ of this interval is at most zero by (DX7). Recentring the two heights at site $(K,-1)$ changes the mark to $c-\widehat D_K$.

For stationarity, allow the mark to start in every interval $(D_i,D_{i+1})$ using Lebesgue measure on its absolute coordinate, and send it to the unique lower interval containing it. For each label the mass into any one lower interval equals its length, with Lebesgue measure on it. The construction commutes with translations, since renormalizing the two heights adds the same constant to all $D_i,\widehat D_i$ and to the absolute coordinate of the mark. The expected integral of any nonnegative test at the new origin over the marks starting at site zero therefore equals that over the marks arriving at site zero. Explicitly, sum over possible destination columns $j$ and translate the term for destination $j$ horizontally by $-j$. This sums the contributions from all source columns to destination zero. The change of coordinate of the mark has derivative one. By vertical stationarity this gives (DX1) at the new origin, as required. All labels used in this change of variables may be enumerated by the countable union of the horizontal jump sets on the two rows. A jump occurring on only one row could not have any interval of positive length on the other, which is excluded by equality of the two ranges.

The first statement of (DX4) follows because $K<-m$ implies $\widehat D_{-m}>c>D_0$, hence $k_{-m}^->0$ by (DX7). This requires the horizontal run for the lowest mean at column $-m$ on row $-1$ to exceed $m$. Its probability under (DX1) is bounded by Cauchy–Schwarz with $I_0^b-I_0^a$ and (M1). For the second statement of (DX4), the marks crossing from a nonnegative source column to a negative destination column have Lebesgue measure
$$
 \widehat D_0-D_0=B^{p,-}((0,-1),(0,0))-B^{p,+}((0,-1),(0,0)).
$$
This is the decrease of the vertical increment at that label. Sum over jumps in any deterministic interval $[p_1,p_2]\subset J_0$ and take expectations. The result is $\mu_2(p_1)-\mu_2(p_2)=\int_{p_1}^{p_2}\rho(p)\,dp$. On the other hand, summing over nonnegative source columns $i$ and translating by $-i$ gives the integral of $\sum_{i\geq0}\mathbf1_{\{K<-i\}}=-K$ over (DX1) restricted to the same interval. This proves the conditional expectation formula.

For the assertion about the update of the marked vector alone, the recursion gives the lower horizontal profile from its input $Z$ and $w$. More explicitly one can increase the single input coordinate $Z_0$ by $u$ within its jump gap, holding the other coordinates fixed. Formula (DX6) and the maximum representation for $h^*$ show that the output changes only at column $K$, there by $u$, for all sufficiently small $|u|$, since the mark lies in the open lower interval. Thus $K$ is determined by the output change under perturbations of that single input, using only $Z$ and the fresh row. The output, shifted by $K$, has the original marked-vector law conditional on the mean for almost every $p$.

**Step 3. Integrated moment bound, conditional on (DO1) with $\beta=1/2$.** Split $J_0$ into at most $1+C\sqrt n$ deterministic intervals $B$ of length at most $n^{-1/2}$. For a single such interval use translation invariance to average the marked location over sites $0,\ldots,n-1$. With such a location, every subinterval in (DX5) is contained in $[-n,2n)$. By (DX2) the uncentered sum on it lies between the two sums at the extreme means of $B$. Hence the maximum of the centered absolute sums in (DX5) is bounded by a common random variable $R_B$ with
$$
 \|R_B\|_s\leq C_s\sqrt n\qquad(1\leq s<\infty)
$$
using (MV38) for the two extreme profiles on $[-n,2n)$ and the deterministic centering change at most $3\sqrt n$. The total length of marks over these $n$ sites and means in $B$ is the difference of the two extreme uncentered block sums over $[0,n)$, of second norm at most $C\sqrt n$ by the same bound. Thus the contribution to (DX5) from $B$ is at most $n^{-1} C\sqrt n\|R_B\|_{2r}^r$ by Cauchy–Schwarz. Sum over the intervals $B$ to prove (DX5). $\square$

## Scope

The identities concern the stationary marked law. Neither independence between the two sides of the mark nor ergodicity of this law conditional on the mean follows from this construction.

