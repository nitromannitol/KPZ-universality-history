# A common side test for all displaced layers in a cell

Assume **(UM1)** with the general law of [117](../117-limits/proof.md) as in [188](../188-exterior-upper/proof.md). Use compact uniformity. In cell coordinates write $s=t-t_c$ and $X=(i-vt-y_c)/W$ with $T$ dyadic, $W=W_T$, $A=\sqrt W$. The ordinary product array is used to formulate the tests, including at the unused weights. All statements are for sufficiently large $T$.

**Theorem.** The additional tests of 188 for its fixed-exterior bounds (EU2) at a given cell may be taken as follows. Given a fixed confinement bound $B_0$ in (EU1) and arbitrarily small $\delta>0$, choose $D$ sufficiently large. There are two tests, each with failure probability at most $\delta$ under ordinary product law, independent of the particular center position, displacement option or marks within the cell. Their respective supports are
$$
  \{-2T<s\le2T,\ D/2\le |X|\le D\},\qquad
  \{T<s\le 3T/2\} .                                          \tag{US1}
$$
Here the second set can include an entire spatial slab of layers. At a given cell with center time within $T/12$ and transverse coordinate within $W/32$ of the actual center, passing these tests and (EU1) suffices in both experiments for the integral bounds of 188. The bounds are on the indicated restricted integrals at each fixed exterior as there, with no claim conditional on passing the tests. In particular the total integral is at most a constant. The point of (US1) is to estimate losses using a number of cells in place of a number of individual vertices.

## 1. Uniform interior connections under product law

Here is the lower estimate used on each side. Fix $K\ge2$ and $0<\lambda_0\le1$. For endpoints in $|s|\le 2T$, $|X|\le K$ at **arbitrary integer times** separated by at least $\lambda_0 T$, there is a path inside $|X|\le K'$ with
$$
       \sum_{\text{strictly internal}}\omega_z
          -d\,\Delta i-b(d)\Delta t-D_{\rm end}\ge -C A        \tag{US2}
$$
simultaneously with probability at least $1-\delta'$ for any prescribed $\delta'>0$, for fixed sufficiently large $C,K'$. Here $D_z$ is the adjacent-pair penalty of [222](../222-paired-lower/proof.md),
$$
                 D_z=\max_{\sigma=\pm1}
                    \min(\omega_z^-,\omega_{z+(\sigma,0)}^-).
$$
The assertion applies with any deterministic translated origin and with moving-line centers rounded to the lattice. The latter changes the necessary windows by bounded factors.

For details put $U=A^{4/5}$ and $n_0$ dyadic between $T^{1-\theta_0}/2$ and $T^{1-\theta_0}$ for a sufficiently small fixed $\theta_0>0$. By $T\le C A^4$ and (G2),
$$
                   A_{n_0}\ge c A T^{-\theta_0/2}.
$$
So $U h^\epsilon\le A_h$ for $n_0\le h\le 4T$ and small enough fixed $\epsilon,\theta_0>0$. Use (PL9) of 222 at these durations. The probability of a violating pair at its fixed distance $J$ and level $-U$ in the whole required enlarged strip is at most $C T W U^{-2r}=o(1)$. Take the enlargement to include all tests below and their necessary neighbors. For a given time block of length $h$ use a grid of lower tests with centers at spacing $W_h/4$ in transverse coordinate out to $(K+2)W$. There are $O_K(1+W/W_h)$ centers. With their own pair exclusions these tests have failure probability at most $C\exp(-c z^\theta)$ each at cost $z A_h$ by (PL9).

For durations in $[n_0,2n_0]$ impose every such test with $z=(\log T)^P$ with $P\theta>2$, at all pairs of cuts. Their number is polynomial. For all dyadic blocks in the slab aligned from its left time of lengths $h=2^{-a}T\in[n_0,T]$, impose them with $z=Z(1+a)^P$. The count at fixed $a$ is at most $C_K 2^{2a}$ since $W/W_h\le C2^a$. Summing failure probabilities, then including the cost of a pair violation, gives the desired error by choosing $Z$ large and then $T$ large.

Join the endpoints by links following linear interpolation in transverse coordinate. Use two end lengths in $[n_0,2n_0]$ to reach the $n_0$ grid. Decompose the rest into maximal dyadic blocks subdivided if necessary to lengths at most $\lambda T$, for a small fixed $\lambda>0$. There are at most $C_\lambda$ blocks at each length, as in 222 §2. At internal joins use the better weight at the nearest station and its right neighbor. The drift in transverse coordinate over a link of length $h$ is at most $2K W h/(\lambda_0 T)+4\le W_h/2$ by (G2) with $\lambda$ small. Thus one grid test covers each link. All needed strips fit a fixed enlargement chosen after the constants of (PL9), and at the join $-D_z\le\omega_z$ by the better-site choice. The two end costs are $o(A)$ since $A_{2n_0}/A\le C T^{-\theta_0\xi/2}$. The remaining costs divided by $A$ sum to at most
$$
            C_\lambda Z\sum_{a\ge0}(1+a)^P 2^{-\xi a/2}.
$$
This proves (US2).

## 2. Side paths simultaneously over options

Fix either sign $\sigma=\pm1$, set $H=D/2$ and use the moving line $\sigma X=H+J_*$, for a sufficiently large fixed $J_*$. Start and end at the nearest stations to this line at $s=-2T,2T$. Consider ordinary transitions and every choice of a single change in the central time range $|s|\le T/8$ which replaces predecessors $i-1,i$ by $i,i+1$ on the whole side $\sigma X\ge H$. The ordinary steps apply on the right even under a displacement. No marks are in this side. Require in each case existence of a path between these endpoints which is maximizing against all paths in $\sigma X\ge H$ for that option, with
$$
                 H+1\le \sigma X\le D-1
$$
on the entire path.

The simultaneous requirement has probability at least $1-\delta/4$ for $J_*$ and then $D$ sufficiently large. First apply (US2) with origin on this line, $K=2$ and $\lambda_0=1$, with arbitrarily small error. For a switch at time $s_*$ choose one station $p$ within two of the line at that time with both weights at times $s_*-1,s_*$ there at least $-U$. This is possible simultaneously at every such time on the pair exclusion of §1. Among two adjacent choices the four sites have mutual distance at most one and we can increase $J$ to at least one. Use (US2) from the start to $(p,s_*-1)$ and from $(p,s_*)$ to the end. The step with no change of station works in both graphs. Require also the ordinary weight at the final fixed endpoint to be at least $-U$, with vanishing failure probability. Since the penalties are nonnegative, adding the actual endpoint weights on the two links costs at most $2U$, and the remaining step costs at most $U+C$. We obtain a trial with score at least $-C_1 A$ throughout these options in a fixed strip about the line, hence inside the side if $J_*$ is sufficiently large.

By (PP2) of [145](../145-power-passage/proof.md), outside arbitrarily small probability every ordinary piece beginning at the fixed start, or ending at the fixed end, obeys the following bound in terms of its transverse diameter in units of $W$,
$$
                  R/A\le C_2-c\,\operatorname{diam}_X .
$$
Use $W_{4T}\asymp W$ for this assertion. Take any side path at the altered option. Split it just before the switch. Apply the bound to the prefix and to the suffix including the switched arrival, the latter by starting a new ordinary piece one step before that arrival from the same station as the arrival. This artificial ordinary step changes the plane by at most $|d|$ and counts the same weights. The sum of diameters controls the total diameter up to $O(1/W)$ because the two starting stations of the step differ by at most one. Thus any maximizing path on this side has diameter bounded by a fixed constant when the trial succeeds. For the ordinary option use the unsplit inequality. All constants before the choices of $J_*,D$ are uniform in translation of the line. Taking $J_*$ larger than this bound with margin and $D/2$ sufficiently larger than $J_*$ proves the stated probability, by making the initial errors small enough. This proof estimated the probability using unrestricted passage tests. The actual path requirement is measurable on the side, since every competing path is restricted to the side and the starting weight is not charged.

## 3. Using only the retained side strips

Take both signs in §2 and on an ordinary product slab retain the two side strips in (US1). For the other side weights complete with new independent draws. Require conditional probability at least $1/2$ that both simultaneous path requirements hold. This test uses only the first support in (US1), and by the preceding error bound and Markov its failure has probability at most $\delta$. It gives the conditional comparison paths of [188 §1](../188-exterior-upper/proof.md) for each particular displacement in the cell, as the true side rules and all charged weights there are covered. The event in the completion need not be tested on the actual exterior.

For the other test use the finite selection of [166 §5](../166-separation/proof.md) as in 188 §2 with arbitrarily small fixed error. It uses only the second support in (US1) and is unchanged between options. Now the proof in 188 §§2–3 for the fixed exterior applies without any change to the integrals. In particular the portion of the selected paths needed from the start at $-2T$ up to the selected list cut lies in the box by (EU1). In the completion all excursions beyond a comparison path can be replaced without changing use or nonuse of the marks. The given conditional probability gives the same factor two for the resulting upper bound per possible source, and integrating the completed slab permits use of [187, (IP1)](../187-incoming-path/proof.md). The outside offsets for the lists and the interval of differences allowed by the exterior do not depend on the displacement time being tested inside the cell. This proves the theorem. $\square$
