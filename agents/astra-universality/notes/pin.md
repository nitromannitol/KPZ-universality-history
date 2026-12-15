# Lower bound on a rectangle at every slope

**Proved in these notes.** With the [improved rate](rate.md), the second version of the [contact bound](contacts.md), the [inward](inward.md) estimate with $m$ fixed and the [outward](outward.md) comparison with fixed improvement probability now apply at every slope of $\mathcal D$. Use a compact set of such slopes throughout. Here we adapt [Armstrong, planar proof, section on pinning the destination](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex#L1568-L1666), using a small fixed penalty.

Take two intervals of consecutive integer stations $I,J$, each of length at least $w$, used for starts and ends at time separation $n$. Let $w\to\infty$. Assume all displacement ratios are in a fixed compact interior interval, and
$$
 \sup_{i\in I,\ a'\in J}|f'((a'-i)/n)-p|\longrightarrow0 .
 \tag{1}
$$
For bounded $b$ and $H\ge1$, suppose
$$
 P\{|K_n(i,a')-bn-p(a'-i)|\le H\}\ge0.95
 \quad\text{for every prescribed }i\in I,\ a'\in J .
 \tag{2}
$$
Then
$$
 H^2\ge c w
 \tag{3}
$$
for all sufficiently large indices, with $c>0$ independent of the particular sequence. This covers (5) as used in the activity argument and the small-width test in the shape argument. We can assume the two lengths are $w$ to rounding and the stations are in $[-3n,3n]$ by restriction and translation. We work with broadcast clocks. The assertion for ordinary clocks follows by reversal and reflection.

### 1. Locating a maximizing end

Let $\lambda>0$ be a small fixed number, to be set later. Use the totals
$$
 V_i(a')=\max_y\{K_n(i,y)-bn-p(y-i)-\lambda|y-a'|\}.
$$
With probability at least $0.995$ every maximizing end at a prescribed pair $i,a'$ is within $R$ of $a'$, and
$$
 0\le V_i(a')-(K_n(i,a')-bn-p(a'-i))\le R ,
 \tag{4}
$$
where $R$ is sufficiently large in terms of $\lambda$ and the compact sets.

Indeed let $G^q(a')=\max_k\{K_n(k,a')+q k\}$. At $q=p+\lambda/2$ every maximizing start lies to the right of $i$ with probability tending uniformly to one. For a start on the left the displacement velocity is at least $u=(a'-i)/n$. The affine objective is increased at the shape level by at least $c_\lambda n$ by moving from $u$ to $u-c'_\lambda$, since on that short interval $f'-q\le-\lambda/4$ by uniform continuity and (1). On all more positive displacements use the supporting plane at $u$ and the rough free-score upper bound there on a polynomial grid of starts. The comparison point uses the rough lower bound with rounding. Starts at distance greater than $C n$ are excluded by the word bound from the terminal. This proves the assertion, and at $q=p-\lambda/2$ the analogous statement gives starts to the left of $i$.

For $y>a'$ on that event, by exchanging the path from $i$ to $y$ with the optimizer to $a'$ from the right,
$$
 K_n(i,y)-K_n(i,a')\le G^{p+\lambda/2}(y)-G^{p+\lambda/2}(a').
$$
Use the smaller slope for $y<a'$. Missing paths on the left cause no difficulty, with $K_n(i,a')$ finite on the high probability reachability event. The fourth moments of the increments on the right after subtracting the slope are at most $C(|y-a'|+1)^2$ by the inward estimate and reversal, for large separations also. Thus the probability of a maximum outside radius $R$ is at most $o(1)+C\lambda^{-4}/R$ by summation. Summing with threshold $R+\lambda |y-a'|/2$ also bounds the probability of a gain larger than $R$ by a quantity tending to zero. This proves (4).

For any two prescribed starts $i<j$ and the same $a'$, with probability at least $0.985$ a maximizing terminal of the first test can be used for the second within one of its maximum. Indeed both tests satisfy the localization with probability at least $0.99$. On $[a'-R,a'+R]$ the oscillation of $K_n(i,y)-K_n(j,y)$ tends to zero in probability. This difference is nonincreasing by exchange, and the mean difference between its two extreme values tends to zero by (1) and the following mean estimate. Write $D_n(z)=E\max(K_n(0,z),-n^2)$ on a slightly larger compact interval. Its neighboring differences are $f'(z/n)+o(1)$ uniformly. The argument in (2) of the velocity note gives concavity after subtracting an exponentially small quadratic, and $D_n=n f(z/n)+O(\sqrt{n\log n})$ there. Secants at distance $\lfloor n^{3/4}\rfloor$ on each side and continuity of the derivative suffice. A missing route on the fixed window has exponentially small probability, and all errors in applying this argument to the uncapped difference on the good event are negligible by the word bound. The penalties cancel, so an oscillation at most one suffices.

### 2. Improvement and averaging

Choose $m$ fixed as in the outward comparison with $K=3$, $\epsilon=1/10$, and success probability $p_*>0$ uniform for all terminal perturbations of Lipschitz constant below a fixed bound. Its constants are chosen before $\lambda$. Use $H'=8(H+R+2)$,
$$
 \chi(s)=\max(-H',\min(H',s)),\qquad
 B(u,v)=\int_{-H'}^{H'}\chi(\max(u,v+c))\,dc .
$$
Then $|B|\le2(H')^2$. Take $j$ at the right end of $I$ and $i$ in the middle third. Supply the lag to $j$. With probability at least $0.85$ both totals have absolute value at most $H'/4$ and there is a common end optimal for $i$ and within one for $j$. For every lag satisfying
$$
 V_i(a')-V_j(a')-2<c<V_i(a')-V_j(a')-1
$$
the first family wins and the second path, chosen optimal among paths from $j$ to this common end, starts strictly in the second family and reaches a station of strict first type by the terminal time. It is within three of the winning total. The initial separation exceeds the requirement of the outward comparison since $w\to\infty$. The interval is inside $[-H',H']$ and the winner is away from the upper cutoff by more than one. The outward translation by $m$ gives first total distributed jointly with the second as $V_{i-m}(a'-m),V_j(a')$, since both first-family affine terms have been translated along with the penalty. On success the clipped maximum increases by at least one, and elsewhere it cannot decrease under the coupling. Integrating and subtracting the exceptional mass gives
$$
 E[B(V_{i-m}(a'-m),V_j(a'))-B(V_i(a'),V_j(a'))]\ge p_*/2 .
 \tag{5}
$$

To replace $a'-m$ by $a'$ in the first entry put $k=i-m$. For any common realization the change with the sign of the original minus the replacement is
$$
 \Lambda_{a'}(\chi(V_k(a'-m))-\chi(V_k(a')))+O(2\lambda^2m^2),\quad
 \Lambda_{a'}=\int_{-H'}^{H'}{\bf1}_{V_k(a')\ge V_j(a')+c}\,dc .
$$
The absolute error is at most $2\lambda^2m^2$ since $|V_k(a'-m)-V_k(a')|\le\lambda m$. The function $V_k-V_j$ is nonincreasing in the pin by the planar exchange inequality and the same ordered inequality for $-\lambda|y-a'|$. Indeed for two reversed pins, either the chosen endpoints are reversed and one exchanges paths, or the endpoints are ordered and one exchanges the pin assignments. Thus $\Lambda_{a'}$ is monotone in $[0,2H']$. Partial sums of the clipped differences over consecutive pins are bounded by $2m H'$ by cancellation. Summation by parts bounds the absolute average of the first term by $C m(H')^2/w$. Now average (5) also over the consecutive $i$ in the middle third. The remaining difference telescopes, costing at most $C m(H')^2/w$ by the bound on $B$. Hence
$$
 p_*/2\le C m(H')^2/w+2\lambda^2m^2 .
$$
Choose $\lambda$ below the allowed terminal Lipschitz bound so that $2\lambda^2m^2\le p_*/4$. With this fixed choice $R$ is also fixed, and $H'\le C H$. This proves (3).

### 3. Consequences for the scope of earlier notes

For the extreme lateral rewards $a=0,1$ and slopes possibly including zero, apply part 1 of [the shape note](shape.md) directly with $M_l=1$ and $L$ a sufficiently large constant. The improved rate gives all the required contact, inward and point estimates on compact slope sets. Every displacement used inside the rectangle test has $|f'-q|\le e^{-l}$, so (1) holds. Take $H$ in that argument large enough for probability $0.95$ by the first-moment estimate. The contradiction follows from (3) here after choosing $\epsilon$ small and then $L$ large. In particular the test term $w e^{-l}$ there is $O(e^{-L/2}\sqrt w)$ with fixed $L$ and is included in the second error term. Thus the power bound on strict concavity and the other conclusions of the shape note hold on the entire interior.

In [the activity note](activity.md) the rectangles in the only use of (5) have displacement velocities $v+O(W/n)$ and target slope $p+O(1/Q)$, satisfying (1) by the power just proved and continuity of $f'$. This verifies (5) in full as used. Thus the conclusions in that note, and the proofs from there through [the field note](field.md), now apply at zero slope as well as at the other interior slopes. This extension concerns the author's proofs, still pending a whole-proof check.

