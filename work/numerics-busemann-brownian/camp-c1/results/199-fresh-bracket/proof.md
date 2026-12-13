# An ordinary lower comparison and a shared prefix with unbounded hidden values

Use [197](../197-slack-band/proof.md)–[198](../198-price-meeting/proof.md), in particular (UM1) and (VS1), and their near-age levels and full fresh boxes. Fix $Z$ in the order $F$ minus $G$ as in 197. Use the selected stations $l_F<l_G$ at the top cut $s=2T$ of the current cell, the difference of continuations $\Delta$ there and the bracket
$$
             D_-=\Delta(l_G),\quad D_+=\Delta(l_F),
             \qquad D_-\le Z\le D_+,\quad g_i=D_+-D_- .
$$
These quantities use the old realization. The test $Z_{\rm new}$ below is on the independent ordinary filling of the whole fresh box at the old exterior $\mathfrak h$. All heights and prices in the proof are as in 198.

**Theorem 1.** For any prescribed positive fractional loss there are tests passing on both experiments at all but this fraction of levels except on probability and mass $C k^{-c}$ for some $c>0$. At any passing level put $s'=\min(1,g_i/A)$. For each $0<\epsilon<1$, if $s'\ge T^{-\lambda_0}$,
$$
    \mathcal L_{\mathfrak h}\{|Z_{\rm new}-Z|\le A s'\}
                             \ge c_\epsilon(s')^{1+\epsilon}.       \tag{FB1}
$$
Here $\mathcal L$ includes an ordinary meeting in the cell. The tests are independent of $\epsilon$ and $\lambda_0>0$ can be fixed independently of the geometry, loss and $\epsilon$. We use $D$ sufficiently large as specified in the proof, allowing any fixed lower requirement on $D$ before the dependent parameters are fixed.

We also prove the shared prefix and suffix assertions of [109 §§4–5](../109-brackets/proof.md) for two aligned histories having passing **ordinary** witnesses. In particular arbitrary real hidden fillings and marks are allowed in this two-history comparison. For (FB1) a single witness may be displaced, and then only ordinary resampling is required. This distinction permits use of [194](../194-ordinary-barriers/proof.md) and (PM1) for precisely the comparisons proved there. The term aligned means that translation of the integer cell centers identifies the cells, fresh boxes and local coordinates, including the moving coordinate defined with the true $v$. The histories can have different terminal lengths when they have the same $d,T$ and satisfy these conditions.

## 1. Fresh tests

Write $h=T/8$, $I=[-h,h]$, and take $z_0,\sigma,C_{\rm m},p_{\rm meet}$ from (PM3) of 198. Use $b_0\le1$ as in (PM5), reducing it for (LT1) of [196](../196-slab-tests/proof.md), and $0<\gamma_0<b_0/100$. Choose
$$
      0<\delta_0<\min(p_{\rm meet}/100,1/300).
$$
In a slab comparison using (LT1) we write
$$
              e(\pi)\le C+\gamma_0|X_{\rm start}|-b_0 d_X(\pi)    \tag{FB2}
$$
or its translated version, for all pieces within $|y|\le8M$. Here $e=R/A$ and $d_X$ is the diameter in full units. By 196, we can require fresh conditional probability at least $1-\delta_0$ of (FB2) and the needed confined lower tests on $I$, also at fixed translated windows. We describe the choices in their order. In these tests on $I$ allow any graph with **zero placeholders** at the two mark sites in the cell as well as the ordinary graph. A comparison in a new arbitrary filling uses that graph with its own actual values at the marks.

First take on $I$ the translated tests of (LT1) and (LT2) at the four lines $\pm R_0,\pm 2R_0$, for windows of radius three about these lines and duration at least $T/256$. Let $C_0$ bound the upper and lower constants, also increasing it to bound the confinement radii there. Take
$$
              R_0>10+4(2C_0+4)/b_0 .
$$
This order is possible by the translation uniformity of 196. Next take the tests at zero for radius $R_0+3$ with constant $C_1$, again including the confined lower comparisons on $I$. The same method gives upper tests and lower connections for endpoints within two of zero on the initial interval and first rectangle below, both of lengths at least $T/4$. Use an allocation of total conditional errors below $\delta_0$ for the tests on $I$, and below $\delta_0$ on each of these other intervals. These assertions concern the stated intervals alone and follow by restricting the conclusions on the larger slab in 196, since a connection over fixed times uses only their charged layers. The graphs on the two other intervals are ordinary. The required events on each interval can be formulated entirely in its charged weights.

For the actual old data take the arm and price tests in 198, along with the exterior barriers there. Use a fixed $L_0$ as in (PM1). Choose $D$ large for $C_{\rm m}$, all prescribed connecting paths above, the lines at $\pm2R_0$ and the later tubes as far out as $\pm(L_0+1)$, with any fixed additional margin needed below for comparisons. Take the price bound $B_0$ of (PM1) after $D$. At a passing old choice of data all continuations defining the bracket are finite. The old terminal estimates also allow the contact upper bound (PM2) for arbitrary new weights. In all the comparisons with (FB2) on a changed array, it suffices to bound the portions of optimizing paths between their first and last contacts as in (PM2), or optimizers between two inner sites. All these portions lie within $|y|\le7M$ by 194 when the fresh fillings change. This is the only restriction of the range of upper estimates, and it still allows the altered transition to change the graph on the exterior.

### Exterior tests on other intervals

We will also use ordinary product tests from [161](../161-conditional-motion/proof.md), [171](../171-rewards/proof.md) and [172](../172-routes/proof.md) on intervals a fixed fraction of $T$ away in time from every possible center vertex in the cell. At each deterministic cell keep its fresh set on the indicated interval. For conditional upper, lower or additive kernel requirements with arbitrarily small product failure, Markov gives an exterior test of arbitrarily small failure for having conditional failure at most $\delta_0$. For the reward and route requirements use the exterior tests in 171 and 172 directly. These are tests of ordinary weights on those intervals alone, with their true exterior weights held fixed. The earlier regularity tests with an interval containing the center used 196 separately.

For a fixed possible center vertex, the strips of these additional tests at one level are in times at distance between $T/32$ and $4T$ from it, for large $k$. Splitting exponents into a bounded number of residue classes gives disjoint charged layers and independence within each class. One can take the tests jointly on a whole collection of pieces at a level, with any prescribed small product failure. Thus exponential Markov or summation over subsets as in 197 gives an exceptional probability smaller than any prescribed inverse power for a fixed positive loss, followed by the polynomial union over possible center vertices and source sum. This reasoning is applied with all the geometry fixed before looking at the chosen center. The allowed product errors for the additional exterior tests may be chosen first from the needed frequency since the number of families is fixed. In particular the exterior test for a whole route in 172 does not cost one failure per subinterval.

## 2. Arbitrary hidden fillings

In $I$ put
$$
        H^-=\{|s|\le3h/4,\ |X|\le1\},\qquad
        H^+=\{|s|\le7h/8,\ |X|\le R_0\}.
$$
The possible marked sites of a source in the cell are in $H^-$. For one or two exteriors, use a common fresh draw in aligned coordinates. On $I$ require off $H^-$ that a common completion in $H^-$ has positive probability of the tests of §1 on $I$ in all the histories. With such a completion use the placeholder rule corresponding to any new option. Every path avoiding $H^-$ uses precisely the same weights for that option on the completion and on the new filling, including when its transition in the exterior is altered. Use the corresponding ordinary option for the ordinary graph.

Use as entries of $H^+$ the sites on its lower time face in $|X|\le R_0+1$ and the sites within one of either lateral face over the time range of $H^+$. Exits use the upper time face and the same lateral ranges. This includes the inside sites of first entry or last exit, by the step bound. From any site within two of zero at $-h$ one can reach every entry at cost at most $C_1+C_0$ avoiding $H^-$ and staying within the agreement box. For the lower face use the long connection of §1. For a lateral entry connect first to the nearest station to that lateral line at $-15h/16$ then take the translated connection, whose remaining duration is at least $h/16$. Its confinement keeps it outside $H^-$. Use the reversed order via $15h/16$ to connect any exit to any site within two of zero at $h$. All duration requirements are met since $h/16=T/128$.

For any new filling and option every maximizer in $I$ between sites in $|X|\le R_0+1$ stays inside $|X|\le D$. First, by 194 it stays within $|y|\le7M$. Take the two translated full links near $\pm2R_0$ supplied in §1, within the regions $3R_0/2\le\pm X\le5R_0/2$ on the respective sides. They remain available, and each subpiece has a uniform lower bound by subtraction of the two complementary upper bounds. An excursion past $D$ in absolute position must meet the comparing path on that side twice, since the order cannot reverse there without meeting. The part on the far side between such meetings avoids $H^-$ and by (FB2) has score at most
$$
                        C_1+3\gamma_0 R_0-b_0(D-3R_0).
$$
Require $D$ large in §1 to make this strictly worse than the comparing portion. No bound on the weights inside $H^-$ has been imposed.

Let $\beta^\star$ be the maximum normalized score of a forward path between an entry and an exit restricted to $|X|\le D$ inside $I$ in the new filling and option. Allow a zero link on a lateral face. This gives a finite common $\beta^\star\ge0$ for the aligned histories. By attaching the avoiding links, every full connection across $I$ within two of zero at both ends has value at least $\beta^\star-2(C_1+C_0)$, attained or exceeded within the box. For every piece in $I$ in the large strip with its endpoints outside $H^+$,
$$
          e\le\beta^\star+C_2-b_0|X_1-X_0|+\gamma_0|X_0|,\qquad
             C_2=2C_1+(2b_0+\gamma_0)(R_0+1)+1 .            \tag{FB3}
$$
Here $X_0,X_1$ are its end positions. Between the first and last visits to $H^+$ the maximum is at most $\beta^\star$ by the just-proved confinement. The two remaining pieces avoid $H^-$, including at their adjacent entry or exit sites, and their total diameter is at least $|X_1-X_0|-2(R_0+1)$. Apply (FB2), also covering a piece missing $H^+$ by that inequality alone.

## 3. The common prefix

We specify the seven intervals and the comparisons, following the geometry of 109 §4. With reward duration $\tau'<h/32$ and final rectangle duration $s_r<T/16$ fixed below, take $s_0=-h-\tau'$, $s_1=h+\tau'+s_r$. In forward order use

1. an initial interval from $-2T$ through $s_0-T/4-\tau'$,
2. a single reward at zero ending at $s_0-T/4$,
3. a first rectangle ending at $s_0$,
4. a single reward at zero ending at $-h$,
5. the interval $I$,
6. paired rewards at $\pm z_0$ ending at $h+\tau'$,
7. two final rectangles on these sides through $s_1$.

Take common reward radius $\alpha$, with corresponding rectangle windows on the two cuts of radius $2\alpha<\min(\sigma,z_0/4,1/4)$. Use $J_0$ for the output window at $s_0$ and $J_{\rm L},J_{\rm R}$ at $s_1$. Require additivity on each rectangle between its own windows. Use (FB2) and lower bound $-C$ on connections between all sites within two of zero on the initial interval and first rectangle, with a common
$$
                 C\ge 2+2(C_1+C_0)+C_2
$$
also covering the constants there. Use $D$ sufficiently large for the confined links and for the confinement implied by (FB2) with the given lower bounds. Put
$$
                            B=100(1+C+B_0+D).
$$
On the final rectangle interval require (FB2) with constant one, same-side lower bounds $-1$, and upper bounds below $-200B$ for opposite windows. Include in the earlier choice of $D$ the confinement following from the unit upper and lower bounds. This does not depend on $B$. Use the reward tests of 171 with penalty two, coefficient at most $\gamma_0$, threshold $F_0>100B$ and paired mismatch at most one.

Here are details ensuring these requirements can be made in this order. For $s_r=\lfloor T/L_r\rfloor$ choose $L_r$ large. By (PM4) and (G2) at this duration, $\rho_{s_r}\to0$ uniformly as $L_r\to\infty$ at large $T$. The upper tests of constant one and the opposite-window loss have arbitrarily high product probability since the opposite windows are separated by at least $z_0$ for small $\alpha$. By (CL8) at its own scale take a large fixed lower constant, then $L_r$ large and $2\alpha W\le W_{s_r}/4$ for the same-side lower bounds. Use (CM4) at the first and final rectangles, each of duration a fixed fraction of $T$ up to rounding. The errors for full kernel additivity are then arbitrarily small by decreasing $\alpha$ at large $T$. This means additivity of the full matrices in the given arrays, including their exterior on these intervals. On the events used here those matrix values for inner endpoints are attained within the box. Indeed the lower connections are available and any optimal path between such endpoints lies within the large strip by 194 and then within the fresh width by (FB2). For the first rectangle this reasoning uses only the part of the draw on that interval, since we may complete elsewhere in the box arbitrarily. The final rectangle is wholly after the source so these are ordinary kernels.

The failure probabilities just discussed may be taken small enough for the exterior tests of §1. Choose the reward subdivision parameter in 171 last, ensuring the indicated duration and uniform positive conditional probability in one history or on the shared weights in two passing histories. The final and first rectangle and initial interval have the requisite conditional success probabilities by §1, decreasing the individual error tolerances to accommodate all tests.

Let $E$ require the specified fresh events outside $I$ through the end of the prefix and positive common completion probability on $I$ as in §2. It uses only prefix weights outside $H^-$. Let $E_{\rm full}$ require the events outside $I$, the actual fresh tests on $I$ of §1 and the meeting event (PM3) of 198 on an auxiliary ordinary product array on $I$ agreeing on the box. The latter array is completed independently outside the shared part on $I$. Then $E_{\rm full}$ implies $E$ almost surely by disintegration. Its probability is bounded below by a fixed $p_{\rm pre}>0$ since the ordinary intervals use the sum of the small failure bounds, the three reward intervals have positive conditional probabilities on shared draws by 171, and $I$ has probability at least $p_{\rm meet}-2\delta_0$. Requirements are independent across the disjoint charged intervals for fixed exteriors. One may additionally require on the auxiliary array any events of total failure probability at most $p_{\rm meet}/4$, with a reduced positive lower bound independent of those events.

### Consequences holding on every common hidden filling on $E$

Let $f_0,f_1,f_{2,{\rm L}},f_{2,{\rm R}}$ be the free maxima, and set
$$
                  P^\star_{\rm sum}=f_0+f_1+
                                f_{2,{\rm L}}+\beta^\star .
$$
Write $H^\star_{\rm norm}$ for the new centered heights minus $p_*$ in units $A$. We verify the score comparisons for portions in (PM2), up to $s_1$ or up to a tested site at $s_0$ or $s_1$. A reward is used if covered throughout, visiting its core and staying in its tube. Its score is bounded above by $f+2\alpha b_0-b_0|\Delta X|$. Any partial reward has a cut inside the interval only at a lateral contact well outside the tubes, so (HR1) gives the unused bound (FB2) with constant one, also valid for a full unused reward. The middle interval, if present, uses (FB3), since an internal end in that interval must be a lateral contact outside $H^+$. On the remaining intervals use (FB2). For endpoints of this prefix part at $X_a,X_b$ we obtain
$$
 \begin{split}
 e_{\rm pre}&\le\sum_{\rm used} f+
         \beta^\star\mathbf1_{\{\text{middle present}\}}+
            C_4-(b_0/2)|X_b-X_a|,\\
 C_4&=4C+10+7\gamma_0(D+1).
 \end{split}                                                   \tag{FB4}
$$
Indeed the starting position is at most $D+1$ in magnitude, and all seven starting positions are bounded by this plus the sum of intermediate endpoint displacements in absolute value. The coefficients multiplying those displacements use less than half the common penalty. In particular an upper bound, including for the empty prefix part, is $P^\star_{\rm sum}+B-(b_0/2)|X_b-X_a|$ with empty displacement taken as zero. These are bounds for the required optimizing contact portions, which are in the large strip by (PM2).

At each site of $J_0$ a candidate using the bottom input near zero and the first reward has normalized height at least $f_0-2C-B_0$. Without this reward the upper bound is $C_4+B_0$. Hence all winners use the input window of the first rectangle. Between that window and $J_0$ they attain the full matrix, which is realized in the box, so differences of heights on $J_0$ are fixed by this additive matrix and common to aligned histories.

At a final window a candidate using all rewards on its indicated side has normalized height at least $P^\star_{\rm sum}-3C-B_0-2$ by §2 and the lower connections. Missing any reward gives at most $P^\star_{\rm sum}+1-F_0+C_4+B_0$ by (FB4) and (PM2). If the last side is wrong the last link costs more than $200B$ after an upper bound $P^\star_{\rm sum}+1+C_4+B_0$ on the preceding portion. Both losses are strict. Thus every winner to the final windows uses $J_0$, the three specified reward intervals and the appropriate side. It lies within $2\alpha$ of the indicated centers at $-h$ and $h$ and stays in the common box from $s_0$ to $s_1$. Here the reward tubes, confinement in §2 and the same-side final link confinement cover the entire interval. We obtain
$$
            |H^\star_{\rm norm}-P^\star_{\rm sum}|\le B
                     \quad\text{on both final windows}.      \tag{FB5}
$$

Choose a reference site nearest each nominal final center, with normalized heights $U^\star,V^\star$ respectively and $m^\star=U^\star-V^\star$. Then $|m^\star|\le2B$. The two relative lists on the final windows, with the respective reference height subtracted, are bounded by $2B$ and determined solely by the additive final rectangles. They do not depend on the option or hidden filling. The difference $m^\star$ is common for aligned histories for a fixed common filling and option, by the common differences on $J_0$ and common restricted optimization thereafter.

For each side all sites of its final window have precisely the same maximizing input set at $h+\tau'$. Indeed all winners are restricted to the respective input window and the additive matrix makes this set independent of the output site. Every maximizing path to one of those input sites can be used for every such final output. Thus the ordinary selected paths from that side agree from their smallest maximizing input backwards. Paths selected on opposite sides are distinct at $h+\tau'$. The reference paths and all lower-index choices back through $s_0$ are common between aligned histories, since all winners in this range use the common region and the input differences at $J_0$ agree. On $E_{\rm full}$ the ordinary references have first meeting in the cell by (PM3), using their positions and confinement on $I$.

For a displaced option, the sets of possible marked origins on a side agree with those of its reference and are common across histories, since the marked transition occurs between $s_0$ and $s_1$. If a terminal can use a given side optimally it can use all these possible earlier origins. In particular if two terminals can both use the same side they cannot have success requiring different marks for every maximizer. These conclusions concern all hidden real values including tied values.

## 4. Terminal routes and the lower bound

On $[s_1,2T]$ use two routes of [172, Theorem 2](../172-routes/proof.md) from $\pm z_0$ to $\pm(L_0+1)$ with $B'=4B$ and penalty two on rewards. Keep the initial reward tubes inside $J_{\rm L},J_{\rm R}$ and the final ones strictly outside $[-L_0,L_0]$ on their respective sides. Use $N_1$ connections with $(2N_1+1)N_1^{-3}<\min(b_0/4,1/(D+1))$, then the indicated sufficiently small radius, sufficiently large
$$
               F_0'>1000(B'+1)(N_1+1)(1+K_{N_1})
$$
and large subdivision in that theorem. Call the first two sets of route requirements in the theorem $\mathcal S$. For each side $\iota$ let $V_{\iota,Y}$ be the normalized maximum along its prescribed route for terminal $Y$ including the relative list of that side at $s_1$ and the actual price $R_Y$ from (PM1) at the top cut as rewards. These top prices depend only on the old normalization and the continuations from the top. The suffix exterior tests in §1 do not use the rewards or any target interval. The relative lists use only the visible part of the prefix and each list can be restricted to the initial reward tube stations.

We claim that on $E$ and $\mathcal S$ all maximizing paths to either terminal use one of these routes, with
$$
      \frac{\widehat Z^\star_{\rm new}(Y)-\mathcal Z_Y}{A}
            =\max\{U^\star+V_{{\rm L},Y},
                                V^\star+V_{{\rm R},Y}\}.     \tag{FB6}
$$
A candidate through the free maxima and prescribed connections on one side has value at least $P^\star_{\rm sum}+Q_0-25B'$, where $Q_0$ is the sum of left suffix free scores. Indeed (FB5) covers the input, the total mismatch is at most one, the total connection cost at most $20B'$ and the terminal price at least $-B_0$. In particular the value exceeds one and (PM2) excludes a path missing the closed box. In the upper comparison apply (FB4) to the prefix part of the contact portion. On the suffix a used reward contributes at most $f+2\alpha'-|\Delta X|$ for suffix radius $\alpha'$. Unused rewards, including partially traversed ones at lateral contacts, use (HR1) with upper bound $1-|\Delta X|+N_1^{-3}|X_{\rm start}|$. The connection pieces use (CR1). The starting position coefficients sum to at most $(2N_1+1)N_1^{-3}$, so their cost fits the penalties and two additional units, starting from $|X|\le D+1$ and including the prefix endpoint displacement. The resulting upper bound is
$$
  P^\star_{\rm sum}+\sum_{\rm used\ suffix} f+
           B+2B_0+4(N_1+1)+N_1 K_{N_1}+2 .
$$
Missing a suffix reward therefore gives a strict loss, including the case of an empty suffix portion. With every reward used, the portion covers $[s_1,2T]$ since the first and last reward intervals are used in full. Any switch or forbidden excursion costs more than $200B'$ while the other connections give at most $20B'$ together. The upper bound would then be at most
$$
                   P^\star_{\rm sum}+B+Q_0+1-200B'+20B'+B_0
$$
by (FB5), again a strict loss. Thus all winners use their prescribed route and the full restricted alternatives in (FB6) are attainable by independent choices of input and continuation at the two cuts. This proves (FB6).

At the final left stations the difference of the top prices is $(\Delta-Z)/A\ge(D_+-Z)/A$, and at the final right stations it is at most $(D_--Z)/A$. Both comparisons use monotonicity of $\Delta$ in station. The inequalities persist in the corresponding differences $V_{\iota,F}-V_{\iota,G}$. Set
$$
               H=V_{{\rm L},F}-V_{{\rm R},G}.
$$
Thus on
$$
             (D_--Z)/A < m^\star+H < (D_+-Z)/A              \tag{FB7}
$$
the left terminal must use the left route and the right terminal the right route. The new raw difference equals $Z+A(m^\star+H)$. These are strict conclusions on the side choice even at ties among paths of a single side. For a given history, $H$ uses only the relative lists, prices and suffix. For every interval of length $r$ in $[-4B',4B']$, $T^{-\lambda}\le r\le1$, Theorem 2 of 172 gives
$$
       \mathbb P_{\rm suffix}\{\mathcal S,\ H\text{ strictly inside the interval}\}
                              \ge c_\epsilon r^{1+\epsilon} .      \tag{FB8}
$$
The exponent $\lambda>0$ is independent of all the geometric choices and $\epsilon$. This uses the conditional product draw at the given exterior after fixing the prefix and uses only bounded endpoint rewards. The exterior event is independent of the prescription in the sense of being the same test for every target. The suffix probabilities do not condition on meeting or success.

For (FB1) use $E_{\rm full}$ and the ordinary option in one history. At least one side of zero in the normalized bracket of (FB7) has length at least $s'/2$. Require $m^{\rm ord}+H$ on that side with absolute value strictly between $s'/8$ and $3s'/8$. After subtracting $m^{\rm ord}$ the interval for $H$ has length $s'/4$ and is in the stated range. Take $\lambda_0=\lambda/2$ so it meets (FB8) for large $T$. The new selected paths have the reference meeting in the cell and the difference in the required interval. Integrating the positive lower prefix probability proves (FB1).

All requirements on histories described through old tests can be expressed by positive ordinary or displaced density of passing old realizations at a fixed exterior, with any indicated additional gap condition. These are product integrals, including (AR1) on the displaced side. A passing realization gives positivity almost surely by disintegration. To use the shared construction on two fixed ordinary histories admitting witnesses, take any one such witness at each. No simultaneous measurable selection is used. The almost sure assertions about completions follow from disintegration in the shared auxiliary product space. This completes the theorem. $\square$
