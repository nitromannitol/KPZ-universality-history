# Frequency of the tests around the separation

Use the arrival kernels, slope $d$, velocity $v=v(d)$ and scales $W_T,A_T$ of [the layer estimates](../../synthesis/02-layers.md). Write $X$ for station minus a line of velocity $v$, divided by $W_T$, and $e$ for the arrival score minus the plane increment, divided by $A_T$. At a source use the update (4.5) of the [release](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L182-L197). The two marked arrivals are either the two uniform ranks or the two original weights increased by fixed $0\leq\beta\leq\alpha\leq1/8$.

Use the nested cells (9.3)–(9.4) in [§9.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec09.tex#L131-L174), without bins. Let $P$ replace $n$, $P\leq k\leq P^2$, $N=\lfloor\log_2 P\rfloor$, $\gamma=\kappa/16$ for the exponent in (LC1), and $0<\zeta<\gamma/16$. From each band take every $L$th integer $r$ backwards, starting at its largest integer, with $L\geq3$ large enough that the widths decrease by factors of at least eight. Write $T=2^r$. The band sizes are at least $c_b\log P$ for large $P$, where one can take $c_b=\gamma/(20L)$ on the principal band and $c_b=\zeta/(5L)$ on the fine band. Take $K_0>4$ and use the retained cells and pinned initial layer of §9.2.

**Frequency theorem, conditional on the layer inputs listed below.** Fix a compact slope interval, $E>0$ and $0<\epsilon<1$. For sufficiently large $P$, in each band the following tests hold together on at least a fraction $1-\epsilon$ of its indices. Exceptions within the truncation have ordinary probability, displaced mass and shifted mass at most $C P^{-E}$. The displaced mass weights a success at each retained source by $K_F\leq1$. The shifted mass sums the probabilities of successes at $0\leq s<P^{K_0}$, $-s\leq x\leq0$. The constants are uniform in the fixed shifts. Only the fine band is needed for the shifted mass.

1. Each arm from the meeting or marked child, and the common backward path from the meeting or common parent, stays within $C W_T$ of the line through its starting vertex for its first $8T$ steps.
2. Fix $0<\rho,\lambda,\eta\leq1$ and $B\geq1$. The following bounds hold on all subintervals of $[-8T,8T]$ in local time, simultaneously for the ordinary option and every one-source option in the cell. The first bound holds for every path, and the second for the displayed endpoints. For some uniform $b_0>0$,
$$
 e(\pi)\leq C-b_0\operatorname{diam}X(\pi)+\lambda|X_{\rm start}|,
 \qquad \max_{p\to q} e\geq-C
 \quad\text{if } t_q-t_p\geq\rho T,\quad |X(p)|,|X(q)|\leq B.
 \tag{FC1}
$$
These bounds hold on the actual array and have probability at least $1-\eta$ under independent sampling inside the box given its exterior. One may use a fixed finite list of translations of the line and restrictions to smaller intervals. Constants are uniform in the translations and box radius.
3. Include any fixed finite list of actual or exterior tests using only layers at distances in $[aT,bT]$ from the candidate time, for fixed $0<a<b<\infty$, with sufficiently small product failure probability. This includes bounds on the failure probability under fresh product sampling at those layers.

Constants may depend on the law, compact interval, $K_0,E,\epsilon$, the indicated test parameters and $c_b$. No principal choice depends on $\zeta$. The age losses outside the truncation are separate.

The first assertion follows by testing a single tangent to a concave function at the largest normalized deviation. The second follows by joining rounded characteristics on deterministic time intervals. Both proofs use the same count of failures.

## Counting the layers

**Counting lemma, proved.** For each deterministic candidate, let failures indexed by $(p,r)$ use only layers in a group depending on $p$. Assume there are at most $C_0\log P$ groups and the groups are disjoint within each residue class modulo a fixed $m$. Let $J_p$ be the largest $1+|p-r|$ among failures in group $p$, or zero if none. Suppose that for each fixed $b'>0$ the test parameters can make $\sup_p\mathbb E\exp(b'J_p)$ arbitrarily close to one. The number of bad levels is at most $2\sum_p J_p$. For any $D>0$ and loss fraction $\delta>0$, take $b'=4m(D+1)/(\delta c_b)$ and $C_0\log\sup_p\mathbb E\exp(b'J_p)\leq1$. Exponential Markov in each residue class bounds the probability of more than $\delta c_b\log P$ bad levels by $m P^{-2D-1}$.

For the moment condition it suffices that the failure probability of a pair be at most
$$
 C(1+|p-r|)^C\exp\{-c Z^\theta 2^{\theta|p-r|}\}
 \tag{FC2}
$$
for some $\theta>0$ and an arbitrarily large fixed $Z$. Indeed sum these bounds times $\exp(b'(1+|p-r|))$ over $r$. At bounded $|p-r|$ an arbitrarily small constant suffices. In particular take $p=r$ for the separated tests in assertion 3 and choose $2^m>b/a$. A conditional failure probability above $\eta'$ costs at most the product error divided by $\eta'$ by Markov. This is a test of the exterior in the same layers, since the box is deterministic at the fixed candidate.

## One tangent at a maximum

**Change of velocity, proved under (LC1), (LC10) and the [slope comparison in §4](../../synthesis/02-layers.md#L204-L210).** Write $R_h=W_h/h$. For either sign $\sigma$, let $v'=v+\sigma q$ lie in a fixed compact subinterval of $(0,1)$, with $q>0$, and put $d'=f'(v')$. Let $\kappa_1\leq\kappa$ be a common exponent from (LC1) for the original and these additional slopes. Whenever $q/R_h$ exceeds a fixed constant,
$$
 \frac{qh}{W_{4h}(d')}\geq c(q/R_h)^{\kappa_1}.
 \tag{FC3}
$$
Indeed for $q$ sufficiently small take the largest integer $u$ with $q\leq aR_u$, where $a>0$ is the small constant in the velocity prescription of §4. For $q$ small this set contains a fixed sufficiently large index for the sublevel inclusion of §4, since $W_u\geq1$, and it is finite since $R_u\leq C u^{-\kappa}$. By (LC1) the ratios at consecutive heights are bounded in both directions, so $q\asymp R_u$. Also $u<h$ since $R_s\leq C R_h$ for $s\geq h$. The sublevel inclusion from (LC10) gives $|d'-d|\leq C A_u/W_u$, hence $W_u(d')\asymp W_u$. Now (LC1) gives $qh/W_{4h}(d')\geq c(h/u)^{\kappa_1}$ and $q/R_h\leq C h/u$. For $q$ bounded below take $u=1$ and use the same two inequalities on the larger compact set of slopes.

**Path lemma, proved.** Assume disjoint time intervals of layers carry independent randomness. Suppose oriented paths have signed displacement
$$
 Y(t)=\sigma\{e_0(\pi(t_*+e_0t)-i_*)-vt\},\qquad e_0,\sigma\in\{-1,1\}.
$$
Here $e_0$ specifies the time direction, and $i_*$ is the station at $t_*$. Write $s_+=1-v$ and $s_-=v$. Assume $Y(t)\leq s_\sigma t$. Assume that on every interval $[h/2,4h]$ with dyadic $h\geq2$, a finite comparison geodesic can be tested against each such geodesic. Strict ordering at both ends precludes the opposite strict order inside. For each deterministic line $z+qt$ in the signed coordinates, $0<q\leq(1-\kappa/2)s_\sigma$, assume that a comparison geodesic stays within $\delta_0 qh$ of it except with probability at most $C_{\delta_0}\exp(-c_{\delta_0}(q/R_h)^\nu)$ for each fixed $\delta_0>0$, $q/R_h$ sufficiently large and some $\nu>0$. Require only the existence event, measurable on the closed interval of layers.

Fix $D>0$, a loss fraction $\delta_1>0$ and $C<\infty$. For each deterministic origin, outside probability $O(P^{-D})$, the following holds on all but a fraction $\delta_1$ of the levels, simultaneously for every such geodesic from this origin of duration $P/4\leq\tau\leq P^{K_0+1}$ satisfying
$$
 \max_{t\leq\tau}|Y(t)|\leq C W_\tau(\log P)^2.
 \tag{FC4}
$$
For sufficiently large fixed $Z$ depending on $D,\delta_1,C,c_b,K_0$ and the comparison parameters one has
$$
 Y(t)\leq Z B_T(t),\qquad
 B_T(t)=W_T\big[(t/T)^{\kappa/2}+(t/T)^{1-\kappa/2}\big],\qquad 0\leq t\leq\tau.
 \tag{FC5}
$$
This statement uses (LC1), the counting lemma and the stated order and localization assumptions only.

**Proof, proved.** Let $M$ be the maximum of $Y(t)/B_T(t)$ over positive integer times and suppose $M>Z$. The maximizing time $t$ exceeds one since $B_T(1)\geq cT^{(1-\kappa)/2}$. It is less than $\tau/4$, since for later times (FC4) bounds the ratio by $C(\log P)^2(T/\tau)^{\kappa/2}=o(1)$ by (LC1). Take the unique dyadic $h=2^p$ with $h\leq t<2h$.

Put $q=M B'_T(t)$. Each power has exponent at most $1-\kappa/2$, so
$$
 c_1 M B_T(h)/h\leq q\leq(1-\kappa/2)Y(t)/t\leq(1-\kappa/2)s_\sigma.
$$
One may take $c_1=\kappa/4$ by differentiating the powers. The tangent to $M B_T$ at $t$ exceeds that function at $h/2$ and $4h$ by at least $4c_2 M B_T(h)$. Take $4c_2$ to be the minimum of $x^a+ax^{a-1}(y-x)-y^a$ over $x\in[1,2]$, $y\in\{1/2,4\}$ and $a\in\{\kappa/2,1-\kappa/2\}$. Strict concavity makes this minimum positive. Lower the tangent by $2c_2 M B_T(h)$. The line is now below $Y$ at $t$ and above $Y$ at both ends by at least $2c_2 M B_T(h)$.

~~~
     h/2               t              4h
      •                ×               •
        \            /   \           /
          \        /       \       /
            \    /           \   /
              +                +
            /    \           /   \
          /        \       /       \
        /            \   /           \
      ×                •               ×
~~~

Figure 1. The dots represent the comparison geodesic and the crosses the tested path, ordered in signed coordinates at the three cuts. Reversal of their order forces a meeting on each side of the middle cut.

The tests are deterministic. For each $m=2^j Z$ with integer $j\geq0$, cover $m\leq M<2m$. Set $U=m B_T(h)$. The intercept and slope of each lowered line are bounded in absolute value by $C U$ and $C U/h$. Round both down to multiples of $\delta U$ and $\delta U/h$, with $\delta<\min(c_1/2,c_2/10)$. The error is at most $5\delta U$ throughout. Keep slopes $q'$ between $c_1U/(2h)$ and $(1-\kappa/2)s_\sigma$. There are boundedly many tests, and tolerance $c_2 U/2$ is at least a fixed multiple of $q'h$. For each test,
$$
 q'/R_h\geq c m B_T(h)/W_h\geq c' m 2^{\kappa|p-r|/2}
$$
by the lower power in (LC1) for $h\leq T$ and the upper power for $h\geq T$. The tests are empty for $c_1 U/(2h)>1$, so the list is finite even before exploiting the failure bound. If the matching test succeeds, then the two strict orders contradict the comparison hypothesis. Summing the failure probabilities over $j$ gives (FC2) with $\theta=\nu\kappa/2$, since the exponent is at least $c Z^\nu 2^{j\nu}2^{\nu\kappa|p-r|/2}$. Use the counting lemma with four residue classes for the closed annuli at this origin and orientation. $\square$

## Applying the path lemma to the three arms

**Comparison hypothesis, proved under (FC3) and the [stationary path bound following (LC11)](../../synthesis/02-layers.md#L225).** In vertex LPP two geodesics in the same ordinary array with opposite strict orders must meet, since at each step their station difference changes by at most one. Between two meetings they agree by almost sure uniqueness. Reversing time or the sign reverses the corresponding order convention on both paths.

The cap on $q$ keeps $v+\sigma q$ at distance at least $(\kappa/2)\min(v,1-v)$ from either endpoint. Fix $\kappa$ on the original interval before taking $\kappa_1$ in (FC3). For $e_0=1$ trace a stationary path backwards from the station nearest
$$
 i_*+e_0\{4hv+\sigma(z+4hq)\}
$$
on the cut $t_*+4he_0$, rounding by $\lfloor x+1/2\rfloor$. For $e_0=-1$ first rotate both axes by a half-turn and use the transformed rounded site. The velocity in the oriented coordinates is $v+\sigma q$ in both cases. Rotation changes an arrival sum by the difference of the two endpoint weights, common for fixed ends. The $7h/2$ steps of this stationary path give an ordinary geodesic of the required kind. By (LC1), (FC3) and the stationary tail $C\exp(-c\sqrt z)$ in units of the width, the failure probability is at most $C_{\delta_0}\exp(-c_{\delta_0}(q/R_h)^{\nu})$ with $\nu=\kappa_1/2$. Thus $\theta=\kappa\kappa_1/4$ works in (FC2). The rounding error is at most $1/2$ and is absorbed by $\delta_0 qh/2$ for large $q/R_h$. We test only for existence of a finite geodesic on the specified layers. No stationary extension is observed.

**Full duration, proved under (LC1), (LC3), (LC5) and the stationary height bound following (LC11).** A meeting has age at least $k$ and a success age at least $k-1$. Take the full forward arms and $P$ steps on the common backward path. All have durations in the required range. In (4.5) both children use $\max(H_x,H_{x+1})$ on the preceding layer. Start the backward segment at this common maximizing parent, either $x$ or $x+1$. The forward segments start at the children. All three segments thus omit the exceptional transition.

With both evolutions using the same pin, at station $l$ the change in height at the modified update is at most
$$
 2+\max(|H_{l-1}-H_l|,|H_{l+1}-H_l|).
$$
This includes both forms of marks. At later ordinary updates take the maximum of this error on the corresponding backward cone. By (LC3) and a polynomial union it is at most $C_D\log P$ simultaneously, outside probability $O(P^{-D})$. Hence the chronological centered score $S$ of each chosen segment differs from its ordinary centered stationary height increment by at most $2C_D\log P$.

Let $U$ be the maximum distance from the characteristic through the chronologically later endpoint, divided by $W_\tau$. With the same probability estimate,
$$
 -C_D\big[(\log P)^2+(\log P)\sqrt{1+U}\big]\leq S/A_\tau\leq C_D\log P-cU .
$$
The right side follows from (LC5) at the later endpoint. For the left side split the height difference at the nearest station to its characteristic on the earlier cut. Use the stationary time bound with multiplier $C_D(\log P)^2$ and (LC3) at distances at most $1+U W_\tau$, with multiplier $C_D\log P$. All estimates are taken over the deterministic lists of sites, lengths and pairs before the paths are selected. Comparing the bounds gives $U\leq C'_D(\log P)^2$. Moving the line to the other endpoint costs at most a factor two. This proves (FC4). Use both signs in (FC5) and $B_T(8T)\leq16W_T$ to obtain assertion 1.

## Uniform score bounds by dyadic subdivision

**Deterministic intervals, proved under (LC1), (LC5) and the fixed-window lower estimate in §5 of the layer estimates.** Fix a candidate time $u$. Use the two intervals
$$
 [u+2^p,u+2^{p+1}],\qquad [u-2^{p+1},u-2^p],\qquad p\geq0,
$$
including $[u-1,u]$ and $[u,u+1]$ at $p=0$. Count each shared cut only in the interval ending there. For a level $r$ use every interval intersecting the local testing range in positive length, so $p\leq r+4$. Test the whole interval and every dyadic subinterval obtained by successive bisection down to unit length. Call these intervals **tiles**. They may extend beyond the testing range.

Let $\ell$ be a tile length, $w=\min(1,\ell/T)$ and $a=\kappa/4$. Require the following ordinary bounds on its two cuts, with a fixed large $Z$.
* Every path across it has $e\leq C Z w^a\log(2+|X_{\rm start}|)-2b_0\operatorname{diam}X$.
* Every feasible pair starting in $|X|\leq B+2$ and satisfying $|j-i-v\ell|\leq1$ has $e_{\max}\geq-C Z w^a$. For $\ell\geq\rho T/100$, require this also for all pairs with both $|X|$ coordinates at most $B+2$, including feasibility.

Here and below the constants in the second test may depend on $B,\rho$. To bound the first failure, cover each strip $l\leq X<l+1$, $l\in\mathbb Z$, by $C/w$ intervals of width $W_\ell$. Apply (LC5) in the contact frame at threshold $C Z w^{-a}\log(2+|l|)$. By (LC1),
$$
 A_\ell/A_T\leq C w^{2a},\qquad
 (A_\ell/A_T)(W_T/W_\ell)\geq c .
$$
Thus one can take $b_0>0$ uniform. Summing the exponential tails over strips costs at most $Cw^{-1}\exp(-cZw^{-a})$.

For the second test use the same cover in the fixed starting window. In units $W_\ell$ each starting interval and the corresponding terminal interval about its characteristic are in a bounded moving window. For $\ell\geq\rho T/100$ the entire prescribed window is bounded in those units. The fixed-window bound in [§5, last two paragraphs](../../synthesis/02-layers.md#L251-L253) gives simultaneous lower bounds in units $A_\ell$ with a stretched exponential multiplier. For bounded $\ell$ the deterministic bounded step cost suffices on feasible pairs. For the macroscopic lengths all pairs communicate for large $P$ because $W_T/T\to0$ and $v$ stays in a compact interior interval. Use multiplier $Z w^{-a}$. The failure probability is at most $C w^{-1}\exp(-c(Zw^{-a})^{\theta_0})$ with $\theta_0=1/(8\lceil10/\kappa\rceil)$ by the common exponent at the end of §5.

At most $C/w$ tiles have this length in group $p$. Summing over dyadic $\ell\leq2^p$ gives (FC2) with $\theta=a\theta_0/2$ for that group and level, since $\log_2(1/w)\geq(r-p)_+$ and the exponential absorbs $w^{-2}$. Also require the fresh probability of a group failure to be at most $c\eta(1+|r-p|)^{-2}$, choosing $c$ so these sum to at most $\eta$. The Markov factor $1+C(1+|r-p|)^2/\eta$ preserves (FC2). Each conditional test uses only the exterior in the same group of counted layers. Thus the counting lemma applies with one residue class. Tests at different levels sharing a group need no independence.

**Concatenation, proved.** If the exceptional transition is present, separate that single step and split the remaining ordinary portions into tiles. Each ordinary interval meets at most two partially used original intervals. On each partial interval the maximal contained dyadic tiles partition it and give at most two tiles of each length, since each parent meets a boundary. Including the whole original intervals gives at most eight tiles of each length per ordinary portion, hence at most sixteen in all. In particular $\sum w^a\leq C_\kappa$.

For an upper bound let $D'$ be the sum of tile diameters and the exceptional step diameter, at most $2/W_T$ for that step. Each tile starts within $D'$ of the original start in moving coordinates. The score of the exceptional step has modulus at most $C/A_T$. Adding the upper bounds gives
$$
 e\leq C_Z\big[1+\log(2+|X_{\rm start}|)+\log(2+D')\big]-2b_0 D'.
$$
Absorb the logarithms into $\lambda|X_{\rm start}|+b_0 D'+C_{Z,\lambda}$ and use $D'\geq\operatorname{diam}X$.

For the lower bound on intervals of length at least $\rho T$, at least one ordinary tile has length $\ell\geq\rho T/100$, since the shorter tiles together have length below $32\rho T/100$ and the exceptional step costs at most one unit of time. Reserve this tile. From each endpoint towards it follow the stations nearest to the characteristic through that endpoint, rounding by $\lfloor x+1/2\rfloor$. Consecutive station increments in chronological order are zero or one, and the displacement on each tile differs from $v\ell$ by at most one. At an exceptional transition use a stay, allowed at every station by (4.5), and restart the rounded line there. The total station error relative to the original line is at most two. All sites needed on the cuts lie in $|X|\leq B+2$. Connect the two resulting stations across the reserved tile. Adding the optimal scores on the tiles gives the second bound in (FC1). The argument is simultaneous over the source locations and the two kinds of marks.

The resulting (FC1) on a prescribed subinterval is itself a test of only its counted layers. Extra tiles used to estimate its failure probability impose no constraint when integrating over that subinterval. In particular, the fresh probability of (FC1) there is the marginal of the full fresh product law.

## Selection and use in the comparison

**Completion of the theorem, proved under the preceding estimates.** Within the truncation the deterministic candidate sites have $|i|,|t|\leq 2P^{K_0+1}$ for large $P$, by the step constraint and the dimensions of the largest cells. Include both possible parents and both children as origins for the path tests, and take the source itself as the candidate for the cell tests. All sites, integer lengths and cone coordinates needed in the full-duration estimates lie in $[-3P^{K_0+4},3P^{K_0+4}]$ in each coordinate. For example every list of pairs of sites and a length has size at most $C P^{5(K_0+5)}$. The tail multipliers can be chosen for an arbitrary power $D$ after this union. The annuli and tiles have $O_{K_0}(\log P)$ groups. Test only annuli contained in the observed layers, which include every annulus used by a segment. The tiles at a retained cell all lie strictly after the initial layer and before layer zero for large $P$.

Allocate the desired loss fraction among the finitely many tests, origins per candidate and signs. In the counting lemma and the full-duration bound take $D=E+6(K_0+5)$, then sum over at most $C P^{2(K_0+2)}$ candidates. A second factor at most $C P^{2(K_0+2)}$ covers the sum over sources, since the density of success for each source is bounded by one in the underlying product experiment. This remains true for the shifted weights by using the original independent array before applying the two increases. Thus the claimed exceptional masses follow. For two independent ordinary experiments intersect the conclusions by a union bound. The local cut offsets in (9.4) are at most $\Lambda_x/2+o(1)$ in space and $T/16$ in time. Allowing two further station units and one time step for the starts, assertion 1 places the common site at $-4T$ and each forward arm at both $2T$ and $4T$ in a fixed window $|X|\leq L_0$. $\square$

**Handoff, conditional on the deterministic comparisons in [the comparison note](../../synthesis/02-comparison.md), §§2–4, and [the shifted argument](../../synthesis/02-excess.md).** Choose $E=10$ and take the age cutoff of [the assembly](../../synthesis/02-assembly.md), §2. The age bounds (7.11) and Proposition 4.2 of the release supply the additional losses $O(P^{-10})$ for flags and the displaced truncation. There is no tail estimate needed for the shifted sum. In the latter take $P=k$.

* For the old-array requirement of §10.2 use the selected option, the sites just obtained and (FC1) with a fixed window containing those sites and the required boundary points. The cone bound $C_D\log P=o(A_T)$ compares all the old options, since $A_T\geq cT^{1/4}$ and $T\geq cP^\zeta$. The same estimate works when the shifted option supplies the old witness. The actual outcome yields a positive restricted integral almost surely in its own experiment, by integrating the restricted density over the reports where it vanishes. One may add this witness test separately for each fixed shift pair in the fine-level proof. The ordinary interior law used to obtain $a\geq c g$ stays unchanged. No common exceptional set over a continuum of shifts is used.
* Apply assertion 2 to the regularity requirements on $I$ in §10.3 with their translated lines. Apply assertion 3 to the separated tests in §10.7, including the fresh tests away from $I$, and to the ordinary probe and its additional kernel test in §2 of the comparison note. The separation constants for the former may be $\Delta_*/2$ and $3$ as in §10.7. Choose the unconditional error after the separation constants and the desired conditional error are fixed. This argument takes no fresh probability conditional on the meeting, the old path, the chosen cell or any success.
* In the principal proof the enlarged-window continuation bound uses an earlier level with bounded multiplicity by §2 of the comparison note. Divide its loss allowance by that multiplicity and discard the bounded number of missing indices. With total loss at most $1/16$ per experiment for the passing tests, another $1/16$ per experiment for the upper density after the martingale projection there, and a fixed final lag discarded, at least half the principal levels remain jointly outside probability $O(P^{-\eta_1})$. The exponent $\eta_1>0$ comes from that projection and can be decreased to at most $10$. On the fine band require total loss at most $1/4$ and use actual top positions as well as the passing tests. This gives at least half the levels in each marked experiment outside mass $O(P^{-10})$. The fine comparison costs at most $C\log P\cdot P^{27\zeta/5}\leq P^{6\zeta}$ by $T^2 A_T\leq C T^3$ and $T\leq P^{9\zeta/5}$.

## Dependencies and scope

**Conditional.** The layer inputs are (LC1), the unit and spatial moments (LC3), (LC5) in the true frame, the small change of slope after (LC10), the two stationary estimates following (LC11), and the fixed-window lower estimate at the end of §5. The low event (LC9) is used upstream in the scale proof. The tangent test replaces (9.2), the propagation of secants and both exclusions in §9.1. It needs no prescribed sequence of velocities. Dyadic subdivision replaces the short-interval stationary construction and the subdivision with two cutoffs in §10.1. Neither proof needs the bound on a density in $L^{1+\eta}$. Conditional on these inputs they apply to the continuous log-concave distribution functions with closed support $[0,1]$ in the brief. The order and localization assumptions in the path lemma are explicit for transfer to other models. The stay transition, unit steps, marking and uniqueness used here are specific to this application.
