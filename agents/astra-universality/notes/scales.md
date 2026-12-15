# Choosing the fluctuation scale by a central interval of velocities

## Proved in the notes. Definition and first bounds

Fix a compact set of center velocities $v$ in $(-1,1)$. Keep a larger compact subinterval of $(-1,1)$ for auxiliary velocities. Define
$$
 g(u)=f(v)-\tfrac12(f(v-u)+f(v+u)),\quad
 p(u)=\frac{f(v+u)-f(v-u)}{2u},\quad
 \lambda(u)=g(u)/u .
$$
We suppress $v$ in these functions. This choice of secant follows the symmetric second differences in [Armstrong's planar argument](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). The quantity $g$ is convex and nondecreasing on positive $u$, with $g(0)=0$. Both $g$ and $p$ extend continuously to zero. Work up to $u_*(v)$ chosen so $v\pm u_*(v)$ are in the larger compact interval and $\inf_v g(u_*(v))>0$. Such a continuous choice is possible by the velocity note. In detail, if the rightmost zero-slope contact is $b_0<1$, then the only possible interval of linearity is $[-b_0,b_0]$. Take $u_*=(b_0-|v|)^++c$ with $c>0$ sufficiently small. We have
$$
 |p(u)-f'(v)|\le \lambda(u),\qquad
 f(v+z)-f(v)-p(u)z\le
 \begin{cases}
 g(u)& |z|\le u,\\
 -\lambda(u)|z|& |z|\ge u .
 \end{cases}
 \tag{1}
$$
The first inequality follows by the two secants and the upper bound inside from the tangent at $v$. The outer bound follows by concavity. The support gap on the central secant at any velocity $v+z$ with $|z|\le\kappa u$ is at most $2\kappa g(u)$ in absolute value, by concavity and the first inequality. Fix $\kappa=1/32$.

For $t$ large let $Q=Q_t(v)$ be the unique positive solution $tg(Q^2/t)=Q$. It exists by continuity and strict growth of $g(u)/\sqrt u$ at positive values. The quantities $Q$ and $Q^2/t$ are respectively nondecreasing and nonincreasing in $t$. Uniformly $t^{1/4}(\log t)^{-C}\le Q\le C\sqrt t$ for large $t$. Indeed at $u=Q^2/t$ the sublevel in [the width note](width.md) for slope $p=p(u)$ at budget $3Q$ contains $[v-u,v+u]$ and has length at most $6u$ by (1). Hence $w_t(p)\asymp Q^2$ by contraction for positive levels and the ratio test. The slope $p$ lies in a compact subset of $\mathcal D$ since it is the derivative at some intermediate velocity. Now use (9) of that note.

For $s>0$ and an auxiliary velocity $y$ define
$$
 X_s(y)=s f(y)-\max\{-C_0(s+1),K_s(0,\lfloor sy+U\rfloor)\},
 \qquad m_s(y)=\|X_s(y)^+\|_P ,
$$
where $U$ is an independent uniform in $[0,1]$, $P$ is a fixed integer at least $100$ and $C_0$ is a sufficiently large fixed constant. Keep $P$ free to increase. Only missing routes need the cap. Set $\xi=1/16$. Define
$$
 D(t,u)=C_1 t^\xi+\sup_{0<s\le t,\ |y-v|\le\kappa u} m_s(y) .
 \tag{2}
$$
At zero duration use $m_0=0$. When $sy$ is not integral the two nearest displacements are used with their linear interpolation probabilities. This makes $m_s(y)$ continuous, including at $s=0$ since the chance of a nonzero displacement there is $O(s)$. Use the finite diagram with its moment bounds and the absence of a clock at a fixed deterministic time. Thus $D$ is continuous and nondecreasing in $u,t$.

We have $D(2t,u)\le2D(t,u)$ for $t\ge1$ on increasing $C_1$. Indeed split each duration $s\le2t$ in half, using the same phase at time zero and the new fractional part at the midpoint to round. Both phases are uniform. If both routes exist the positive deficit of the full score is at most the sum of the two positive deficits. On the other event use the bound $C(s+1)$ and its probability $C e^{-cs}$ from the velocity margin. Minkowski adds only a uniform constant which the floor absorbs. More generally splitting into intervals of length $t$ and one remainder gives
$$
 D(T,u)\le\lceil T/t\rceil D(t,u),\qquad T\ge t\ge1 .
 \tag{3}
$$
In this deduction one may always split $s$ into $\lceil s/t\rceil$ **equal** pieces. For $k=\lceil s/t\rceil\ge2$ each piece has length in $[t/2,t]$, so the crude exceptional term for $k$ pieces need not be bounded by a union bound over all of them. Instead use balanced binary splitting until every leaf has length $s/k$ by splitting the integer number of leaves as evenly as possible. Every internal vertex has two pieces of comparable duration, with the same bounded Minkowski error as before. There are $k-1$ such vertices. Finally $j-j^\xi\ge c(j-1)$ for $j=\lceil T/t\rceil$, so a fixed $C_1$ suffices. Only the dyadic comparison is needed for choosing the scale.

For $t$ large define $u_t$ as the largest $0\le u\le u_*(v)$ with
$$
 D(t,u)\ge 10\,t g(u).
$$
There is equality at $u_t$. Indeed $D(t,u_*)\le C\sqrt{t\log(2+t)}$ by (1) and its tails in the velocity note, and at zero the inequality is strict. Put
$$
 A_t=tg(u_t),\qquad r_t=t u_t.
$$
For bounded dyadic $t$ one can use the original supremum definition with $u_t=u_*$ if needed and replace $A_t$ there by $D(t,u_t)/10$. We use comparisons only above a fixed starting dyadic time. Then
$$
 u_{2t}\le u_t,\qquad A_{2t}\le2A_t,\qquad
 \frac{r_{2t}}{A_{2t}}\ge\frac{r_t}{A_t},\qquad
 D(s,u)\le 10\{A_s+s g(u)\}.
 \tag{4}
$$
The first three follow by (3) and monotonicity of $\lambda$. The last follows by comparing $u$ to $u_s$. For $s\le t$ and $u\le u_t$ with $s,t$ dyadic above the threshold one has the sharper $D(s,u)\le10 A_s$. These inequalities use no regularity in adjacent velocities.

### Comparison with $Q$

For some uniform finite $C$,
$$
 (\log t)^{-C}Q_t\le A_t\le(\log t)^C Q_t,\qquad
 (\log t)^{-C} Q_t^2\le r_t\le(\log t)^C Q_t^2.
 \tag{5}
$$

**Upper bound.** We first make precise a point estimate following from the width note. For any compact velocity set in the interior, for all large $h$, and a fixed point pair at velocity $y$ in that set, the $P$ norm of the centered score error, with either cap on missing routes, is at most $C(\log h)^C Q_h(y)$. Indeed use the slope $p(Q_h(y)^2/h)$ at velocity $y$ as for (1). The displacement $hy$ has margin $cQ_h^2$ to both ends of the sublevel at budget $3Q_h$. The proof of (10) of the width note works without change for this fixed multiple of the width budget. The initial lower bound on $G$ merely subtracts $3Q_h$ instead of the original budget, and one increases the constant in the first step. All analytic comparisons in that proof continue to hold. This also works for a fixed rounding of the displacement, and the bad event contributes negligibly by the word bound. More generally it controls the score centered at the same slope on that whole inner interval.

Uniformly for $|y-v|\le\kappa u$, $1\le h\le t$,
$$
 Q_h(y)^2\le C(Q_t(v)^2+t u).
 \tag{6}
$$
To see this set $x=Q_t(v)^2/t$. If $B(x+u)$ exceeds a fixed positive compact margin in velocity, the assertion follows from $Q_h^2\le C h$ after increasing the final constant. Otherwise use the centered second difference at $y$ of radius $x'=B(x+u)$ for fixed large $B$. The triangular weight in the integral of $-f''$ on $[y-x',y+x']$ is at least $B/2$ times that of radius $x$ at $v$ when $|y-v|\le\kappa u$. More precisely it is at least $(x'-|y-v|)/x$ times the latter by subtracting the distance to $v$. The integral identity follows by integrating the monotone derivative, with the Stieltjes measure of $-f'$. Hence $t g_y(x')\ge (x'-|y-v|)Q_t(v)/x\ge \sqrt{t x'}$ for large $B$. Monotonicity in $h$ and the defining equation yield (6).

Take $u=u_t$. These estimates and (2) give $A_t\le (\log t)^C(Q_t+\sqrt{r_t})$. When $A_t\ge Q_t$, convexity gives $r_t\le A_t Q_t$, so $A_t\le(\log t)^{C'}Q_t$. This proves both upper bounds.

**Lower bound.** Only the case $A=A_t<Q_t=Q$ needs proof. Put $r=r_t$. Then $AQ\le r\le Q^2$. Use the sweep argument on intervals of starts, left and right ends of lengths comparable to $r$, with all displacements within $\kappa r/2$ of $vt$. Here $r$ grows at least as a positive power by (2) and the bound on $Q$. Center the rectangle at slope $d=p(Q^2/t)$ with height intercept $f(v)-d v$. By the argument after (1) the shape errors in this rectangle relative to that plane are bounded by $C r/Q$ **if one uses only the secant of radius $Q^2/t$**. For the expectation estimate use instead $d=p(u_t)$. The same errors are now bounded by $CA$ by (1). In fact $|p(Q^2/t)-d|\le 2/Q$ and $r/Q$ can exceed $A$, so below we specify the error bound needed at each step.

Each centered score has first absolute moment at most $C A$. For the negative part use (2) at the exact velocity of the pair, with no rounding, and (1). For the positive part the expected score (with the cap) is at most $tf(z/t)+O((t+1)e^{-ct})$ at displacement $z$. Indeed complete a failed trial at a missing target by staying at zero, and use (4) of the hitting note at any support for $z/t$. Thus a bound on the negative part and on the mean gives the claim.

With high probability, uniformly on the enlarged rectangle, every difference of two of these centered scores is bounded by $(\log t)^C\sqrt r$. To verify this, use part 4 of the width note with budget $3Q$ as above, taking an auxiliary box size $t^2$. Its two bracketing slopes differ from $p(Q^2/t)$ by at most $(\log t)^C/Q$. For each fixed start and every end under consideration, both signs of bracketing are available. For a difference of two ends, use an affine maximizer at the lower end from a start to the right of the given start for the upper inequality and the reverse bracketing at the other end for the lower inequality. Equation (3) of the width note bounds the error by $(\log t)^C\sqrt r$, since $r\le Q^2$. For differences of starts use the free scores in the other direction from that note. In detail, optimize $K_t(x,y)-e(y-x)$ from each start. If $e$ is greater than $p(Q^2/t)$ as in (11) there, the maximizing end has displacement less than the specified one by the same price comparison. The smaller slope gives the reverse order. Crossing gives the two inequalities for varying starts. The difference of the two centerings on any increment is bounded by $2r/Q$ times a constant, hence by $C\sqrt r$.

For clarity we give the resulting modification to the last step of the sweep note. The quantity $R_s$ there has first absolute moment at most $CA$ and with high probability is bounded by $(\log t)^C\sqrt r$. The average of its square is thus at most $C(\log t)^C A\sqrt r$ in expectation. The same bounds hold for differences across each of the averaging intervals. In summation by parts of the initial term, subtract the score variable at any one fixed start from all the $D_{s,y}$ first. This does not change the differences, and now their multiplier in the resulting telescoping and variation bounds is at most $(\log t)^C\sqrt r$. The sum of the nonnegative differences $R_{s-1}-R_s$ has expectation at most $CA$ by the endpoint moment bound. In the product of the two telescoped end differences one uses the high-probability bound on one factor and the first norm on the other. All exceptional events are negligible by the polynomial moments. Consequently the right side of the last inequality of the sweep note is at most $C(\log t)^C A/\sqrt r$ plus a negligible error. Choose $\lambda$ from $\{0,1/\log t\}$ to ensure $|d+\lambda|\ge1/(2\log t)$ at $a=0,1$ or at any fixed $0<a<1$ once $t$ is large. Thus $A\ge c\sqrt r/(\log t)^C$. Since $r\ge AQ$ this proves (5).


## Proved in the notes. All pieces in a slab

At a scale $t$ write $A=A_t$, $r=r_t$, $u=u_t$, $p=p(u)$, $\lambda=A/r$. For a path $\pi$ of duration $h$ let $z(\pi)$ be displacement minus $vh$ and put
$$
 L(\pi)=S(\pi)-h f(v)-p z(\pi),\qquad
 \mathop{\rm diam}(\pi)=\operatorname{osc}_{s\in\pi}(X(s)-vs).
$$
Then there are $C,c>0$ independent of $t$ and $v$ such that for $b\ge1$, every deterministic interval of transverse coordinates $I$ of length $r$,
$$
 P\{\exists\pi\text{ in }[0,t],\ X(\mathrm{start})-v\,\mathrm{start}\in I,\quad
 L(\pi)/A+c\,\mathop{\rm diam}(\pi)/r>b\}\le C e^{-c b}.
 \tag{7}
$$
Here no part of the path need touch a prescribed time. The proof takes the search over starts of the unified paper (its equation labelled $\texttt{eq:search}$) and uses the Poisson stopping rule to extend variable end times.

**Cheap point connections.** For $e=p,p\pm\lambda/2$ we have
$$
 0\le b(e)+e v-f(v)\le 2g(u)
$$
by (1). For a duration $h\in[t,4t]$ and a prescribed displacement within $\kappa r/4$ of $hv$, the $P$ norm of the negative part after centering by $h b(e)+e$ times the displacement is at most $C A$ with the cap. In this phrase the centering is $h b(e)+e\,(\text{displacement})$. Split $h$ into at most four equal pieces of duration at most $t$ with a uniform random rounding phase. The full displacement is an integer. Each piece uses the same velocity modulo rounding, so (2) and Minkowski apply. A missing route in some piece has probability at most $Ce^{-ct}$. The shape and plane differ there by at most $C A$ by (1). The same statement holds for any deterministic duration from $t/2$ to $4t$ on reducing the allowed displacement. We use this bound only with velocities in the fixed interior interval.

**Search over a set of starts.** For a fixed duration $3t$ and any interval $J$ containing at most $D r+2$ stations, $D\ge1$, we have
$$
 P\{\max_{i\in J} (U^e_{0,3t}(i)-3t b(e))>b A\}
 \le C\left(\frac1b+\frac{D}{b^2}\right)\qquad (b\ge1).
 \tag{8}
$$
It suffices to take $b$ larger than a fixed constant. For $b>t^2$ the word bound and a union bound suffice. Otherwise let $k=\lfloor c_0 b\rfloor$ with a small fixed $c_0$. In independent slabs of duration $3t$ numbered $j=k,\ldots,2k$ starting with slab zero, test the event on an interval of $\lfloor c_1 k r\rfloor$ stations centered within one of $3jtv$, with $c_1$ sufficiently small. These events have the same probability $q$ by translation. Every station in that interval can be reached from zero by $j$ prescribed displacements, each within $\kappa r/4$ of $3tv$. Distribute the displacement equally with integer rounding. Use the cheap connections in the earlier slabs.

Testing only slab $k$ first, on success use such connections and the successful free path. On failure use only central displacements in all $k+1$ slabs, chosen in advance. A missing connection anywhere can be handled by staying from time zero. Its probability is $O(k e^{-ct})$ by independence from the selected target for the earlier slabs and the fixed choice on failure. The total loss in the score lower bound from this replacement is negligible, since $b\le t^2$, we credit only $bA$ on success, and the centered score for staying is bounded below by $-C(k+1)t$. Thus nonpositive expected centered score gives $bq\le C(k+1)$. Choose $c_0$ small so $q\le1/2$.

Now use the first success and stop at the end of its slab, or at the end of slab $2k$ if all fail. On success the earlier tested slabs have laws conditioned on failure, independently given the index and successful slab. Consequently their expected negative parts and probabilities of missing a fixed connection increase by a factor at most two. Use the same reasoning on total failure. The stopping inequality (4) of the hitting note gives
$$
 b[1-(1-q)^{k+1}]\le C(2k+1).
$$
Reducing $c_0$ so the right side is at most $b/2$ gives $q\le C/b$. Cover $J$ by $C(1+D/k)$ test intervals to obtain (8).

**Freeing the times.** For paths in $[0,t]$ starting within any interval of transverse length $D r$, the probability that some path has $L+\lambda|z|/2>b A$ is at most the right side of (8) with a new constant. Use the two choices of $e$ and absorb the intercept error $2A$. Work first on a finite time grid. Among all witnessing paths for this slope choose one with latest starting time $s$. The choice at a specified $s$ depends only on the future. Prepend a connection from time $-t$ from the nearest integer to the chosen start minus $(s+t)v$. That earlier station lies in a fixed interval of length $Dr+2$. By the preceding point estimates the connection has centered score at least $-C_2 A$ with conditional probability at least $3/4$, using independence at each possible $s$. Hence, with at least three quarters of the original probability, there is a path from this earlier interval at time $-t$ to some end by time $t$ scoring above the reduced threshold. For this new test choose the earliest successful end time, from its past only. Append a connection by time $2t$ to a nearest central end, again with conditional probability at least $3/4$. Use (8) on the resulting interval of duration $3t$. Exhaust finite spatial boxes and increase the time grids. Because the score test is strict, the times may be rounded to approximate any witnessing path by preserving its marks with endpoints arbitrarily close. For starting on an interval boundary enlarge $J$ by two stations. This proves
$$
 P\{\sup_{\pi,\ \mathrm{start}\in I} (L+\lambda|z|/2)>b A\}
 \le C(1/b+D/b^2)
 \tag{9}
$$
when $I$ has transverse length $Dr$.

**Disjoint paths.** We use the product bound for disjoint witnesses of increasing events as in the unified proof (lemma labelled $\texttt{le:paired}$). In this application the witnesses are finite lists of marks. A witness gives a lower bound on score even after adding arbitrary marks, since one may ignore an arrival. For completeness, in a bounded space-time box divide each clock into small intervals. Sample the locations in advance with the law of one uniform point per interval and use independent Bernoulli occupancies with the probabilities of one or more marks. Conditional on locations, the product bound applies but its right side need not be a product after removing the conditioning. Instead use **independent binary expansions for Poisson counts and a deterministic time grid**, rounding times to cell boundaries, with a fixed order for coincidences. For finite boxes the probability of any cell of the common time grid having two marks in the whole box tends to zero. The increasing events for this approximation depend only on occupancies and can be tested after arbitrarily small relaxations of time and strip margins and of strict score thresholds. A witness in the true process gives one in the approximation, disjoint when the original mark lists are disjoint. Conversely along grids on which a relaxed test passes with relaxation tending to zero, compactness of the endpoint times and finiteness of the time-ordered lists give the weak threshold in the closed margins. We allow marks at a segment endpoint to belong to the segment or to be skipped. Thus we may use individual bounds with a weak inequality, or enlarge margins and lower the thresholds by an arbitrarily small amount. The tail estimates above apply with these changes. For iterated products one can first take levels at continuity points of the corresponding maxima, of which only countably many are excluded, and then use right limits. A tube boundary can be handled by projecting endpoints into the closed inequality and by first enlarging it by a vanishing amount. This gives the product bound for the tests below. We only use finitely many events per product.

In a tube of transverse width $D r$, write $Z$ for the supremum of $L$ over all pieces staying inside it, including the empty path. The gain of a prefix can jump by at most $1+|p|$, uniformly bounded. A path scoring above $2x+C$ can be cut after the first crossing of level $x$ into two pieces above $x$ with disjoint marks, with $C$ larger than that bound. Between jumps the prefix score is continuous. The disjoint bound and (9) give
$$
 P(Z>b\sqrt D\, A)\le C e^{-cb}\qquad (D,b\ge1).
 \tag{10}
$$
Indeed start at a fixed multiple of $\sqrt D A$ with probability at most $1/2$, and iterate squaring. The whole piece can be taken within the same closed tube, including the two states of every jump.

**Leaving the tube.** Take transverse lines at offsets $jBr$ from the center of $I$ for a large fixed integer $B$. Split a path successively when it first reaches the next line on either side of its current line. Assign the reached index and continue. The initial index is zero and a jump overshoots a line by at most one. For a complete leg the starting strip has width at most $r+2$, the path lies in a tube of width $3Br$, and $|z|\ge (B-2)r$. Thus (9) at the prescribed index gives probability $\le C/B$ of a complete leg with $L>-BA/4$, for either prescribed direction. If $M$ is the maximum $L/A$ for that leg, set it to $-\infty$ on absence. Bound (10) gives, for fixed small $\theta>0$,
$$
 E\exp(\theta M/\sqrt B)
 \le e^{-\theta\sqrt B/4}+C/\sqrt B
$$
by Cauchy--Schwarz on the rare event. For the final incomplete piece use the same tube test without the exit, with exponential moment bounded by $C$. Choose $B$ so twice the preceding bound is less than $1/2$.

For any prescribed sign list, the exponential of the sum on disjoint pieces, maximized over such path decompositions, has expectation bounded by the product of these moments. Indeed for nonnegative factors integrate the joint test that each factor exceeds its integration variable with disjoint witnesses. The union of the corresponding rectangles contains the rectangle for any selected decomposition. Sum over sign lists and over the number $k$ of completed legs, observing that the diameter divided by $r$ is at most $C B(k+1)$. For sufficiently small extra coefficient on the diameter the resulting series remains geometric. Exponential Markov proves (7). The same proof bounds tails of the number of completed legs on paths of score at least $-b A$ by $C\exp(C b-c k)$ for $k$ legs.

## Proved in the notes. More on the moment floor

For both time orientations the centered free score $U_s$ has a lower exponential tail at scale $A$ for $0\le s\le t$. Here center at $f(v)$ and $p$, as in $L$. A nearest central displacement gives $E U_s^-\le C A$ from (2), including a negligible missing-route correction using stays. Starting on a line in the other orientation uses the same fixed point comparisons by translation. At a fixed start the score at time zero is zero. Monitor the maximum as duration grows. In forward time a path can always stay, so downward motion is continuous and has rate bounded by a constant. In reverse time use the adjoint broadcast, which also never decreases heights before centering. On the first drop to $-B_1 A$ before $t$, all continuations start at that value or lower. By (7) the scores at transverse distances $j r$ at the stopping cut are also at most $(B_1-c|j|)A$ for all $j$ except with probability $C e^{-c B_1}$. This uses (7) in the orientation starting at the fixed site. In reverse time the same bound follows by running the variable-time extension and splitting argument with time reversed. Equivalently the word reversal sends a path of positive length to one with the order of visited marks reversed, with at most one unit of coordinate error at its ends and two units of reward error. To see this, list the visited marks, dropping ignored ones. The first earns the reward from the starting column, each later one earns the reward from the preceding marked column. Start the reversed path at the last marked column, visit the marks backwards and end at the first marked column. Between consecutive marks the reversed positions differ from the original by at most one. A path with no marks stays in place. These changes only enlarge the tubes by constants.

From the stopping cut the fresh diagram has, except with probability $C e^{-c' B_1}$, no continuation from any of the unit cells with enough gain to bring the score above $-B_1 A/2$. Use (7) at each cell, with a union bound at threshold a constant times $B_1+|j|$, using the smaller of the two bounds at the cut. Independent increments at the stopping time suffice since the first good event was used only by subtraction. Thus the probability of a drop by $B_1 A$ is at most $C/B_1+C e^{-c'B_1}$ by the final first moment. Fix $B_1$ making this less than $1/2$. After that drop restart from a maximizing column. A further fall by $B_1 A$ requires such a drop in the independent remaining time. Iteration gives the asserted exponential tail. The stopped argument is directed and does not use a density for the individual rewards.

