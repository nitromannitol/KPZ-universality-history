# Stretched exponential control on stationary boxes

Take the two-rate model of [43](../43-kernel/extended.md), with fixed rates $0<a/b<1/2$ and either order of service phases. Use labels $p$ on a fixed compact subinterval of $(a^{-1}+b^{-1},\infty)$, choosing a slightly larger compact interval for tilted comparisons. The exposed contacts used below are guaranteed by [33](../33-growth/shape.md). Use downstream station indexing. Write $H_l(t)$ for the ordinary stationary heights of [35](../35-order/ancestors.md) and $j(l)$ for the station of site $l$.

Say a family has a uniform stretched exponential bound if
$$
 P(|X|>z)\le C\exp(-c z^\beta)\qquad(z\ge1)
 \tag{MO1}
$$
for fixed positive $c,C,\beta$. We may equivalently use $\|X\|_q\le C q^A$ for all $q\ge1$ with a finite exponent $A$. This follows by tail integration in one direction and Markov with $q$ the integer part of a small multiple of $z^{1/A}$ in the other. Constants and exponents may change, always uniformly in the stated ranges. Finite sums, products and fixed positive powers preserve the type of bound, without independence. For a family of at most $m$ variables with the same bound one can estimate the maximum in $q$-norm by $C m^{1/q}q^A$.

**Proposition 1.** For $s\ge1$ write $n=W(s)$. For $B\ge1$ define the potential
$$
 U_l(u)=H_l(u)-ru+\lambda j(l)-D_0(0).
$$
Then the following variables have a uniform bound (MO1).
$$
 \begin{split}
 &\frac{1}{\sqrt{B n}}
    \sup_{0\le u\le s,\ |j(l)-vu|\le B n}|U_l(u)|,\\
 &\frac1n
    \sup_{0\le u\le s,\ |j(l)-vs|\le n}
        |j(L_u(l))-v(s-u)|.
 \end{split}
 \tag{MO2}
$$
In the second line $l$ is any terminal coordinate at time $s$ and $L_u(l)$ its sweep ancestor at age $u$. All left and right limits are allowed. The centering in (MO2) is common to the window.

## 1. Stationary moment bounds with order dependence

For either lattice axis, the centered Busemann increments over $m\ge1$ divided by $\sqrt m$ have a uniform exponential bound by (T3) of [transfer](../../checks/c2-0411/transfer.md) with the two-rate application checked in [29](../29-clock/check-input.md). The means are bounded on the compact interval. This holds independently of the phase order since the event array uses the common sum law. Hence the spatial maxima (SW20) of [32](../32-scale/match.md) have $q$-norm at most $C q^A\sqrt L$ at radius $L$. To see the order dependence, on a dyadic cover up to the next power of two the $2^i$ subintervals at scale $2^{-i}$ have maximum centered increment of norm at most $C q^A\sqrt L\,2^{-i(1/2-1/q)}$. Sum for $q\ge4$ and use the fourth norm for smaller orders.

We spell out the corresponding improvement of (SW18). In the notation of its proof use $w=w_m,A=A_m,j=j_m,F_0=S(0,(j,m))$ and $H(y)=S((y,m),(j,m))$ for the lattice cocycle $S$. For fixed $\delta>0$ the variable
$$
 V=\sup_y\{|H(y)|/A-\delta |y-j|/w\}
$$
has (MO1). Indeed on dyadic shells of radii $D w$, $D=1,2,4,\ldots$, the maximal absolute increment divided by $A$ is at most $\sqrt D$ times a variable with (MO1), by (SW17) and the spatial estimate. Use the central window separately, then sum $C\exp[-c((z+c_\delta D)/\sqrt D)^\beta]$ over the shells. This sum is stretched exponential in $z$ since the argument before taking the power bounds a constant times $\sqrt z+\sqrt D$ below. The maximum in (SW12) has an exponential tail, and the negative part of $R_0^m(j)/A$ has an exponential tail by the cdf secant bound of 32 and its bounded first absolute moment there. By (SW19), $F_0\ge R_0^m(j)$ since $H(j)=0$. In the upper bound for the value at the recovering entrance, absorb the term $\delta |y-j|/w$ into the negative displacement term of (SW12), using $|j-\rho m|\le Cw$ and a fixed sufficiently small $\delta$. This gives (MO1) for $F_0/A$ and the largest path deviation divided by $w$, with a one-step endpoint allowance as in (SW18). The spatial bound from $j$ to $\lfloor\rho m\rfloor$ then yields (MO1) for $S(0,(\lfloor\rho m\rfloor,m))/\sqrt w$.

Apply [30, Inverting at one station](../30-stations/transport.md). For arbitrary downstream station $h$ and time $t>0$, the event array time at the integer label $k_0$ nearest $rt-\lambda h$ differs from $t$, in units of $\sqrt{1+|h|+t}$, by a variable obeying (MO1) by the two axes. For $h=\lfloor vt\rfloor,t\ge1$, the same holds in units of $\sqrt{W(t)}$, since $|k_0-\rho h|\le C$ and widths at comparable durations are comparable by (SG1). Call the respective scale $A'$. In the inversion at distance $l\ge2$ either this time difference exceeds $c l$ or one of two centered horizontal increments over $l$ or $l-1$ labels exceeds $c l$ in absolute value, adjusting for bounded $l$. The latter probabilities are exponentially small in $l$ by (T3). The pre/post count ordering in 30 transfers the bound to the ordinary law with an extra unit. One may do this for the slower-first system and then use the same ordinary departure law in the swapped system as in [37, Lemma 3](../37-avoidance/excursions.md). Thus both
$$
 \frac{D_h(0)-D_0(0)+\lambda h}{\sqrt{1+|h|}},
 \qquad
 \frac{D_{\lfloor vt\rfloor}(t)-D_0(0)-rt+\lambda\lfloor vt\rfloor}
      {\sqrt{W(t)}}\quad(t\ge1)
 \tag{MO3}
$$
have (MO1), by $t\downarrow0$ for the first. The spatial maximum over any interval relative to an endpoint has the same bound in units of the square root of its length in stations by the dyadic estimate above. At $t<1$ a bounded-time characteristic increment uses a bounded number of spatial increments and a Poisson count bound. First phases differ by at most one from their departures.

## 2. Time-dependent windows

Consider the rectangle of time fractions and centered spatial positions $(u/s,x/(Bn))\in[0,1]\times[-1,1]$. At level $i$ use dyadic mesh $2^{-i}$ in both variables, taking departures at stations nearest $vu+x$. Use levels $0\le i\le I=\lfloor\log_2 s\rfloor$. Adjacent spatial increments of the potential have $q$-norm at most $C q^A\sqrt{1+2^{-i}Bn}$ by (MO3). For time-adjacent grid points at the same centered position use the second estimate of (MO3) over $2^{-i}s$, with at most two extra spatial units. By (SG1) the resulting bound is $C q^A\sqrt{1+2^{-\eta i}n}$, with $\eta>0$ from (SG1). Taking $0<\eta\le1/2$ by reduction, $1\le C2^{-\eta i}n$ by $n\ge c\sqrt s$. Thus the maximum over all $O(2^{2i})$ neighboring pairs has norm at most
$$
 C q^A\sqrt{Bn}\, 2^{-i(\eta/2-2/q)} .
$$
Sum for $q\ge8/\eta$ using a bounded number of neighboring pairs per refinement in a chain to the central starting point. This bounds all the sampled points in the first estimate of (MO2).

For intermediate times use the closest earlier time mesh point, at distance at most two. At the actual station use an extra spatial increment of length at most $C(1+Bn/s)$ there and the departure clock count in the intervening time, plus a bounded centering change. Indeed the finest spatial mesh has spacing at most $2Bn/s$, and the motion of the characteristic in the remaining time is bounded. There are at most $C(1+s)(1+Bn)$ choices of the time interval and station needed, including a fixed margin. The maximum error thus has $q$-norm at most
$$
 C q^A \big[(1+s)(1+Bn)\big]^{1/q}
        \sqrt{1+Bn/s}.
$$
For very large $B$ the last bound can be improved by keeping the spatial refinement at each finest time all the way to single stations. In detail, at each of the $O(1+s)$ finest times, in each of the $O(1+s)$ spatial grid gaps, including rounding margins, the maximum over all the extra spatial increments costs at most $C q^A\sqrt{1+Bn/s}$ by (MO3) and its spatial maximum. Their combined cost has the factor $C(1+s)^{2/q}$ rather than the factor depending on $B$. The clock counts alone have bound $C q[(1+s)(1+Bn)]^{1/q}$. Since $Bn\ge c\sqrt s$, both separate bounds are at most $C q^{A'}\sqrt{Bn}$ for $q\ge12$. This proves the first part of (MO2), increasing constants for smaller $q$.

## 3. Ancestor positions

At a fixed terminal departure at station nearest $vs$, every minimizing input position at time zero for the extended word with stationary data lies within $X n$ of zero, with $X$ satisfying (MO1). Indeed repeat [43, Lemma 1](../43-kernel/extended.md) for (KE3) with (MO3). All tilted comparisons there have their characteristic and spatial errors bounded by (MO1) in the same units, uniformly in the enlarged label interval. The proof on dyadic annuli now sums stretched exponential probabilities as for $V$ in §1. Thus in either orientation of the endpoint restriction the random intercept in (KE3) can be taken with (MO1). For a minimizing input the charged cost is the actual centered height difference from that input to the terminal, by (DL1)'s path inequality or directly by feasibility. On a dyadic range $D n\le |j|\le 2D n$, $D$ large, the intercept bound requires cost at least $c D\sqrt n$ unless the intercept is at least $c'D$. But the maximum absolute height difference after centering in this range has (MO1) in units of $\sqrt{Dn}$ by (MO3). Summing the resulting tails for $D$ larger than a given threshold proves the assertion. Every sweep ancestor realizes this minimum. Translation gives the same estimate about the appropriate center from each fixed departure.

For the entire path use the proof of [39, Lemma 5](../39-words/blocks.md), with this improved fixed-duration position bound. Explicitly, use time steps $s2^{-i}\ge1$ on a dyadic grid and check displacements on all such steps for departures on a spatial mesh of spacing $w'=W(s2^{-i})$ covering the window of radius $10R n$ at the younger end, extending by bounding departures. The number of checks at level $i$ is at most $C R\,2^{2i}$ by (SG1), and each displacement error divided by $w'$ has (MO1). Take error thresholds $c_0 R n 2^{-\eta i/2}$, with $c_0$ small so the sum of twice the thresholds is at most $Rn$. Since $w'\le C n2^{-\eta i}$, for large $R$ these thresholds dominate the mesh rounding. The total failure probability is at most
$$
 \sum_{i\ge0} C R 2^{2i}
    \exp[-c(R 2^{\eta i/2})^\beta]
 \le C'\exp[-c' R^\beta].
$$
On the good event physical ordering includes all sites between the checked departures, including first phases. The binary expansion of any mesh age uses at most one displacement of each size, staying in the tested windows. Intermediate motion within the finest steps of length at most two uses the factorial bound for a chain of neighboring opportunities, with at most $C Rn(1+s)$ origins and a required length of order $Rn$ for a larger error. This costs at most $C e^{-c R}$ for large $R$ as $s\le C n^2$. Together these prove the second bound in (MO2). $\square$

