# The shared part of the comparison

Use [Lemma 1](interior.md), the observations of 71 and the constructions of 70. The following deterministic comparison includes the one-box case. In each history off the exceptional flag take an old realization as in [71, Proposition 2](../71-history/boundary.md), with a common upper bound $B_0\ge2$ for (H18) in the two experiments, using potentially different pins $p_{\rm pin}$ and old options. Thus (H20) holds in each for every new option, even if the source differs from that in the old realization. Divide new scores by $A$ and write
$$
 \widehat H^\star(p)=(Z_{\rm new}^\star(p)-p_{\rm pin})/A .
$$
For a route all the way to $Y$ the normalization of the terminal value is relative to $\mathcal Z_Y$ as in (H20). The ordinary time evolution up to the bottom of each box remains unchanged.

## 1. Layout and conditions

Take $z_0=z$ of [70, Proposition 4](../70-routing/meeting.md) and its $\sigma$. Hereafter $z$ will always mean the left endpoint of the reported **bin**. For a time fraction in this proof use a positive integer length $\tau$ from (P4) for the pulses, with $\tau<h/32$, and a short record length $s_r<T/16$ for the last rectangle interval. Put
$$
 s_0=-h-\tau,\qquad s_1=h+\tau+s_r .
$$
Fresh weights through $s_1$ are shared in the two translated boxes. Only the respective exteriors of the boxes can differ through this part of the sampling. Use the following consecutive intervals.

| Interval | Portion | Center or centers in $X$ |
|---|---|---|
| $[-2T,s_0-T/4-\tau]$ | initial | |
| $[s_0-T/4-\tau,s_0-T/4]$ | first pulse | $0$ |
| $[s_0-T/4,s_0]$ | first rectangle | $0$ |
| $[s_0,-h]$ | second pulse | $0$ |
| $[-h,h]$ | middle $I$ | $0$ to $-z_0,z_0$ |
| $[h,h+\tau]$ | double pulse | $-z_0,z_0$ |
| $[h+\tau,s_1]$ | last rectangles | $-z_0,z_0$ |

Use windows of radius $2\alpha$ in $X$ about the prescribed centers at the ends of a rectangle interval, with $2\alpha<\min(\sigma,z_0/4)$ and $\alpha<1/8$. The rounded pulse tubes of radius $\alpha$ lie inside the respective windows at adjoining cuts, for large $T$. Denote the site window at $s_0$ by $J_0$, and those at $s_1$ by $J_{\mathrm L},J_{\mathrm R}$. All these windows are inside $|X|\le1$.

We use the following simultaneous conditions. Their probabilities and the final order of choices are given below and in [the comparison](comparison.md).

* On the initial and first rectangle intervals use (H11) with a common constant $C$ and $\gamma\le b_0/100$, and require a connection of score $e\ge-C$ between every pair of sites at their two cuts in $|X|\le2$. Use the tests of Lemma 1 on $I$ with the stated constants and require $C\ge 2+2(C_0+C_1)+C_2$ there. Take $D$ sufficiently large for Lemma 1 and for all the maximizing paths between the tested endpoints in the initial and first rectangle intervals to be forced into $|X|\le D$ by the score bounds. This is possible independently of $B_0$.
* Put
$$
 B=100(1+C+B_0+D_{\max})
 \tag{O3}
$$
where $D_{\max}$ is a common upper bound on all box radii in the current band. On the last rectangle interval require (H11) with constant one and (H12) across each same-side rectangle with constant one. Require $e<-200B$ for any path from either input window to the opposite output window. All same-side optimizers must stay in $|X|\le D$ by (H11) for our choice of $D$.
* On each of the three rectangles, one at the first and two at the last such interval, require the additive form of the kernel in [68, (C5)](../68-counts/proof.md). By confinement the full values there equal their restrictions to the common region. Use all sites in the windows.
* On the pulses require (P5)–(P7) of [70](../70-routing/pulses.md) with $\gamma$ as above, $R=2$ and gain $F_0>100B$. Require mismatch at most one for the double pulse. With $f_0,f_1,f_{2,\mathrm L},f_{2,\mathrm R}$ the respective free maxima, put
$$
 P^\star_{\rm sum}
        = f_0+f_1+f_{2,\mathrm L}+\beta^\star .
 \tag{O4}
$$
This is common in the two experiments on each shared fill, but need not be known from any observation.

## 2. Consequences for each option

**Lemma 2.** Under the stated conditions, for any common filling of $H^-$ and option, the following hold with the usual almost sure qualifications on uniqueness.

1. On $J_0$ the normalized heights have common differences between experiments. At every site there the winner at the start of the first rectangle interval is in its prescribed input window.
2. On $J_{\mathrm L}\cup J_{\mathrm R}$ every selected path back to $s_0$ stays in the shared region and uses a site of $J_0$. In the last rectangle interval it passes the input window on its own side. Its endpoints on $I$ are in $|X|\le2\alpha$ at $-h$ and within $2\alpha$ of its own side center at $h$. The heights satisfy
$$
 |\widehat H^\star(p)-P^\star_{\rm sum}|\le B
       \qquad(p\in J_{\mathrm L}\cup J_{\mathrm R}).
 \tag{O5}
$$
3. For a route to either terminal as in (H20), take the portion from first to last contact and its part through $s_1$, called the prefix part. Its initial and final transverse positions, if nonempty, are $X_a,X_b$. Then
$$
 e_{\rm pre}\le P^\star_{\rm sum}+B-(b_0/2)|X_b-X_a|.
 \tag{O6}
$$
Use zero score and displacement if empty.

### Proof

We bound these prefix portions and also the portions from first contact to an indicated intermediate site using the convention of (H20). Cut at the interval boundaries. On a middle piece use (O2), since any endpoint strictly inside the time interval $I$ must be a lateral contact of the large box, far outside $H^+$. On an ordinary piece use (H11). Call a pulse used if the path covers the full time interval of the pulse, visits a core and stays within the corresponding full tube throughout the pulse. A used piece scores at most
$$
 f+2\alpha b_0-b_0 |X_{\rm end}-X_{\rm start}|
$$
using the corresponding maximum. Any other pulse piece present satisfies (H11) with constant one by (P6),(P7). Indeed, if the time span of the piece is a proper part of a pulse, then an endpoint at a time strictly inside it must be at the lateral face within $2/W$ and hence outside every pulse tube. A visit to a core costs the penalty in (P7) in this case. This covers also a full piece visiting both cores. Missing pieces contribute zero.

All these bounds can be summed with only endpoint displacement retained, by (P1). The starting point is within $D+1$ of zero, and the position coefficients total at most $7\gamma<b_0/2$. Thus on the portion,
$$
 e\le \sum_{\rm used} f+\beta^\star\mathbf1_{\{I\text{ encountered}\}}
       +C_4-(b_0/2)|X_b-X_a|,
 \quad C_4=4C+10+7\gamma(D+1).
 \tag{O7}
$$
If no middle term is used we can still add $\beta^\star\ge0$. The sum of used maxima is at most $f_0+f_1+f_{2,\mathrm L}+1$. This proves (O6). On a path to an internal site add the initial term from (H20), at most $B_0$.

For an output in $J_0$, a competing path starting at the bottom site nearest zero uses the first free maximum with two connections, for normalized height at least $f_0-2C-B_0$. By (O7) through this cut, with no middle term, missing the pulse would give at most $C_4+B_0$. Thus the optimizer uses the first pulse. The initial point of its first rectangle portion is in the required window. By additivity all outputs in $J_0$ have the same differences, determined by the kernel alone. More explicitly the maximum over the prescribed inputs of their values plus an additive matrix has these differences. The actual maxima equal those restricted ones by what was just proved.

For an output in $J_{\mathrm L}\cup J_{\mathrm R}$ take a candidate using all three pulses, the last one on that side, with ordinary connectors and (O1) on $I$. Together with the lower price at the bottom and the unit cost on the last rectangle, this gives normalized height at least
$$
 P^\star_{\rm sum}-3C-B_0-2 .
 \tag{O8}
$$
Missing a pulse gives at most $P^\star_{\rm sum}+1-F_0+C_4+B_0$ by (O7), too small. Taking the wrong tube on the double pulse and then going to the other side costs more than $200B$ in score loss on the last rectangle. The remaining pieces give at most $P^\star_{\rm sum}+1+C_4+B_0$ by (O7) through the start of the last rectangle, another contradiction. This proves the cut positions and (O5). Between $s_0$ and $s_1$ the pulse pieces are confined by use, the middle by Lemma 1 for its endpoints and the last rectangle by its bound. This proves the remaining assertion.


## 3. Visible lists and hidden quantities

Choose as reference sites $l_{\mathrm L},l_{\mathrm R}$ the stations nearest their two centers at $s_1$. Put $U^\star,V^\star$ for their normalized heights and $m^\star=U^\star-V^\star$. Define $r_p$ on each window by subtracting its own reference value from the normalized height. By (O5)
$$
 |m^\star|\le2B,\qquad |r_p|\le 2B .
 \tag{O9}
$$
The two lists $r_p$ depend only on the last two restricted rectangles, independently of the inner fill, the option, or the history after translating. Indeed on each rectangle its output differences equal the differences of any one input row in the centered kernel in units of $A$. The column terms inserted by the plane transformation have already been included in that kernel.

In a fixed option, the paths from $J_{\mathrm L}\cup J_{\mathrm R}$ back through $s_0$ and the value $m^\star$ agree between the two experiments. They are computed from the common weights, the common transition option and the input differences on $J_0$. All full winners used in this comparison are confined by Lemma 2. Within each side the outputs have a common ancestor at $h+\tau$ by additivity and uniqueness as in (C5). Those two ancestors are distinct, as they lie in separated windows. Consequently the reference pair determines the first meeting in any descendant of $c$ for the ordinary calculation whenever one winner is on each side. Likewise for an option $O=(x,-s')$ in such a descendant, using one winner on each side, whether the two source sites $x,x+1$ are selected as required is determined by that pair, including the value of $K_{\rm wt}$. Indeed those two sites are in the shared region and fresh. If both terminal paths later use the same side then they have the same ancestor at $h+\tau$ and cannot meet for the first time in $c$ or use distinct source sites there.

Thus with common prefix data and a common hidden draw, we have a common number $m^\star$ for each option and a common test by distinct ancestors at the source or a common ordinary meeting test in each descendant. For selecting a first meeting in $c$, knowing the paths in this common region suffices, because the whole cell lies after $s_0$ and before $h+\tau$ in physical time. If the relevant meeting were even earlier it would already fail the test. Ties in the restricted computations can be given deterministic rules. In probabilistic applications the winning paths are unique for almost every fresh full array for the fixed observed exteriors used, simultaneously over all options, by the null-set argument below.

## 4. How often the conditions hold

Call the prefix product law on the box $\Pi$, including its layers through $s_1$. It has the same law after translation for two principal cells at the same level. The following formulation allows the finer observation to be fixed before a hidden fill.

**Proposition 3.** For any prescribed small loss fraction the constants can be chosen as below, and one can impose conditions on individual histories so that, except for that fraction of levels, the conditions hold under $\mu$ or $\nu$ outside total probability or mass $O(n^{-D_0})$ in the relevant band. They have these consequences.

* A passing history has an old realization as above. For a pair of passing principal histories at the same level, there is an event $E$ on the common prefix **outside $H^-$**, depending also on the fixed exteriors, on which the deterministic conclusions of Sections 1–3 hold for all common hidden fills with the stated uniqueness qualifications. The same assertion holds for a single passing history in either band. In the pair case all parameters, including the lists' bounds, agree.
* In the common prefix law, with auxiliary randomness if needed, an event $E_{\rm full}$ of probability at least $p_{\rm pre}>0$ implies $E$ up to null sets and gives a first meeting of the two ordinary reference paths in the cell $c$. The positive constant is uniform in the passing histories and in all large $n$ once the choices are fixed. A pair means that after translation the same cell and the same ordinary reference meeting serve both.

Here and in the following use, loss fractions and fixed constants in the principal construction need not depend on $\zeta$. The prefix conditions allow the choices for the outgoing intervals in [the comparison](comparison.md).

### Proof

Use $z_0,\sigma,p_*,C_*$ of Proposition 4 in 70. Fix a small $\delta<\min(p_*/40,1/100)$. Use (H13) to require conditional probabilities at least $1-\delta$ for the combined regularity tests of Section 1 of Lemma 1 on $I$, conditional on each observed exterior and **before** conditioning the fresh weights on the meeting. A finite union bound over translations suffices. Choose $C_0,R_0,C_1$ as indicated. On the initial and first rectangle intervals use the analogous tests with the specified window and fixed duration thresholds small enough to include those intervals, with the same probability bounds. Use the appropriate restrictions to each listed time interval so requirements on the fresh draw involve no other intervals.

Take $L_0$ for the location part of Proposition 2 in 71 and choose the radii large enough for that result, the deterministic confinement requirements of Sections 1–2 and $D>C_*+2$. They can also meet the conditions of (H23) by choosing the lower bound on $D$ after the constants there. Any requested lower bound for the outgoing tubes, whose centers are fixed by $L_0,z_0$, can be included. The use of (H13) had constants independent of these radii. Take $B_0$ for the old realization, imposing existence by Proposition 2 in 71, and take $B$ as in (O3).

For the last rectangles, take $s_r$ from (E13) at $T$ with sufficiently large fixed parameter. This is a record of uniform parameters and $s_r/T$ is between two fixed positive bounds with arbitrarily small upper one. By (P2),(P3) of [70](../70-routing/pulses.md) the piece bound with constant one and the cross penalty hold with arbitrarily small product error, since the opposing centers have separation $2z_0$ and $\alpha$ can be chosen sufficiently small. By (K2) on the two same-side windows at the shorter scale with their own origins we can likewise require the unit lower score bound at arbitrarily small product error. In detail, first take the fixed prefactor at that scale large for the desired error. Then make $A_{s_r}/A$ sufficiently small, and finally take $2\alpha W\le w_{s_r}/4$. The probability of nonadditivity on any of the three rectangles can then be made arbitrarily small by (C5) and a further reduction of $\alpha$. Require for the old exterior at each of these times that the fresh conditional failure probability for the corresponding full-array tests is at most $\delta$. This excludes at most the product error divided by $\delta$ for each deterministic exterior test by averaging.

All last-rectangle and additivity tests and the tests of the exteriors of the three pulses use only times at distance at least $T/16$ and at most $3T$ from every possible center time of the cell. Thus their product errors at a fixed cell may be made sufficiently small for the time-strip count at the end of [71, Proposition 1](../71-history/regularity.md). For the pulses use Lemma 1 of 70 after choosing $F_0$, with $M$ large enough for the indicated exterior error and duration bound. The distances used in this count do not shrink with the pulse durations. All choices work with further decreases of the radius $\alpha$ before choosing $F_0,M$. This proves the asserted frequency of the individual conditions, also for $\nu$ by taking sufficient powers for the product errors in the count estimates before summation over possible sources.

At passing histories draw the shared product array on the prefix. On the three pulse intervals impose the respective events for both exteriors using Lemma 1 of 70. Each has a uniform positive lower probability for the shared sample. On the initial and rectangle intervals impose all the required conditions, with conditional failure probability small by the preceding bounds and the union bound for the two histories. Include the first rectangle regularity with its additivity condition before making the union bound. On $I$ use the following event for $E$ on the weights outside $H^-$. Require that the probability of the regularity tests on $I$ in both histories is positive on a common independent trial in $H^-$. This implies the hypotheses of Lemma 1 and completes the definition of $E$.

For $E_{\rm full}$ use the same events on all intervals off $I$. On $I$ impose the regularity tests for the actual draw in both histories, and the auxiliary meeting event of Section 2 of [Lemma 1](interior.md). This has probability at least $p_*-2\delta$ on $I$, and implies the just specified outside event almost surely by conditional positivity. The events on the distinct portions of the table are on disjoint sets of counted layers, with independent auxiliary randomness where used. Their product gives a uniform lower bound $p_{\rm pre}$. The ordinary selected paths of the reference pair have the initial and terminal sites on $I$ required by Proposition 4 of 70 by Lemma 2 above, and are confined. Thus their first meeting is in $c$.

All exceptional sets due to ties or undefined conditional laws may be dropped at each fixed $n$. For each deterministic cell the product of its initial profile, exterior and fresh law gives the original law, in which all winning choices for all the options are unique almost surely. Fubini gives uniqueness for almost every full fresh draw for almost every exterior. Histories on either experiment have densities against the common counting and exterior measures in (H6), so inherit this qualification. It persists when using the same fresh array for a pair by a union bound. For the restricted prefix calculations the winner paths used in the conclusions are actual winners on the event, obtained by retaining the true candidates and their strict comparisons. The assertion for almost every fill as used here is under the fresh product measure, and exceptional observations or fills of zero mass need no quantitative estimate. The two-box arguments include the single-history case by using the same exterior twice. This proves the proposition.

