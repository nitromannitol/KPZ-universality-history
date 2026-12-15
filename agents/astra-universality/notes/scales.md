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

