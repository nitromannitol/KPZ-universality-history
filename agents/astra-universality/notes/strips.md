# What a linear part of the deposition shape would imply

## Proved implications from the clock estimates

Use [the hitting-time bounds](hitting.md) for deposition, $0\le a\le1$. All constants in this note may depend on the model, on the spatial slope $d$ and on the compact subintervals specified below. Write $b=b(d)$. Suppose that for this slope the contact interval $[\alpha,\beta]$ has $\alpha<\beta$. We prove
$$
 \sup_{(y-x)/n\in I}
 E\left|\max\{-C_0n,K_n(x,y)-bn-d(y-x)\}\right|^2=o(n)
 \tag{1}
$$
for each compact $I\subset(\alpha,\beta)$ and every fixed $C_0>0$. We also prove the same bound with a supremum inside the expectation over suitable rectangles. If $\alpha=-1,\ \beta=1$ the bounds save a power of $n$. In particular this case needs no hypothesis on the rate at which the support function approaches an asymptote.

Here and below $n$ can be real, the stations are integers, and a path's centered score is its score minus $b$ times duration minus $d$ times displacement. All maxima of centered scores include the option of the value $-\infty$ if no path exists.

### 1. The score in strips along an extreme speed

Let $\gamma=\alpha$ or $\beta$. Use an integer $w\ge 16$. Define $L=L(n,w,\gamma)$ to be the greatest centered score over all paths in duration $n$ staying within distance $w$ of $s\mapsto\gamma s$. Either spatial endpoint is free within that strip. Define $B$ as the maximum of zero and the greatest centered score on all paths of duration $n$ starting within $2w$ of zero, with unrestricted end. When $w\le n$,
$$
 \|B\|_{\exp}\le C\sqrt{n\log(2+n)},\qquad
 \|X\|_{\exp}=\inf\{r>0:E\exp(|X|/r)\le2\},
 \tag{2}
$$
by (5) of the hitting note and a union bound. Let $A\ge\|B\|_{\exp}+\sqrt n$. For each $M\ge0$,
$$
 E\max(L,-M)\ge -e_n(M+A).
 \tag{3}
$$
At $w=\lfloor\delta n\rfloor$ with fixed $0<\delta<1$, one can take $e_n=o_\delta(1)$. At $\gamma=1$ or $-1$ one can also take $e_n=C n^{-1/10}$ for $c n^{15/16}\le w\le n$, with $C$ allowed to depend on $c>0$.

**Proof.** Reflect if necessary so $\gamma=\beta$. Fix $n$ large, then use $p$ consecutive intervals of length $n$, taking $p\to\infty$. By the extremal contact assertion in the hitting note, for any $\zeta>0$ with probability tending to one there is a path from zero of centered score at least $-\zeta pn$ with displacement within $\zeta pn$ of $\beta pn$. One can make $\zeta$ tend to zero with $p$ by a diagonal choice at each $n$. We bound the possible motion of all such paths.

In a block let $X(s)$ be the path position at elapsed time $s$ relative to the common time origin, and put $Z(s)=X(s)-\beta s$. Let $D_j$ be the oscillation of $Z$ on block $j$ and $P_j$ its largest increase over an ordered pair of times in the block. Values just before jumps can be included. If $\Delta_j$ is its net change, then $D_j\le 2P_j-\Delta_j$. A decrease is bounded by summing the increases before and after it and subtracting the net change. The net increase itself is at most $P_j$.

We claim that with probability tending to one as $p\to\infty$
$$
 \sum_{j=0}^{p-1}D_j\le p\,r_n,\qquad
 r_n=o(n),\qquad r_n=C\sqrt{n\log(2+n)}\ \text{if }\beta=1.
 \tag{4}
$$
For a fixed $\rho>0$ use the slopes $d$ and $d-\rho$. The centered score in a block starting at a station in $[kn,(k+1)n)$ is at most
$$
 -\rho P_j + n(b(d-\rho)-b-\rho\beta)+3W_{j,k}.
$$
Indeed apply the second supporting plane to the subpath giving $P_j$, and the original one before and after. Here $W_{j,k}$ bounds the positive errors over the two planes for any subpath of any such path in the block. These variables can be chosen to satisfy $\sup_{j,k}\|W_{j,k}\|_{\exp}\le C_\rho\sqrt{n\log(2+n)}$. To verify this, first confine to the enlargement of the starting interval by $C n$ on either side. Use (5) of the hitting note at integer starting columns and a unit grid of times including the block ends. Extend by waiting to round subpaths outwards, which costs at most $2\max(b(d),b(d-\rho))$. This gives a polynomial number of applications of the tail bound. For paths leaving the enlargement add a constant times $n$ plus the maximal word length, on the event this length exceeds $C n$. The factorial bound gives an exponential tail there by taking $C$ large. At $\beta=1$ bound $P_j$ itself by a variable with the same exponential norm. Use the Poisson law of the largest rightward displacement on each grid interval and the identical enlargement argument.

With probability tending to one the maximum word length from the original start is at most $Cpn$. The sequence $k_j$ of starting interval indices has $k_0=0$ and sum of absolute differences at most $(C+1)p$. There are at most $e^{C' p}$ such sequences, by recording the signs and a weak composition of at most $(C+1)p$. For each fixed sequence the block variables are independent. Exponential Markov and a union bound give a simultaneous upper bound $C'_\rho p\sqrt{n\log(2+n)}$ for their sums. Summing the block estimates and using the total score and net displacement now proves (4). For the general case first take $\rho$ small, using $(b(d-\rho)-b)/\rho\to\beta$, then $n$ large. A diagonal choice gives deterministic $r_n$. For speed one use the direct bound on $P_j$.

Choose centers $c_j=\lfloor\beta jn\rfloor+u_j\lfloor w/8\rfloor$. Start with $u_0=0$. Retain the integer $u$ while $Z(jn)$ is within $w/3$ of $u\lfloor w/8\rfloor$. On exceeding this distance reset $u$ to the nearest index. Each reset costs at least $w/5$ of variation since the last reset and the size of the reset in index units is bounded by a constant times that variation divided by $w$. Thus $\sum |u_j-u_{j-1}|\le Cp r_n/w$. Mark at most $3pr_n/w$ blocks where $D_j>w/3$. On an unmarked block the path stays in the translate by $c_j$ of the strip for $L$. On a marked block it still starts within $2w$ of $c_j$.

Put $h=C r_n/w$, increasing the fixed $C$ if necessary. For $h<1/4$, the number of possible index sequences together with the marked sets is at most $\exp(Cph\log(2/h)+o(p))$ as $p\to\infty$. Indeed record the nonzero changes, their absolute sizes of total at most $ph$, their signs and the marked locations. For each fixed choice the centered score is bounded above by the sum of independent translates of $\max(L,-M)$ at unmarked blocks and of $B$ at marked ones. Each variable has exponential norm at most $C(A+M)$. For $0<q\le1$ a positive deviation above its sum of means by $qp(A+M)$ has probability at most $\exp(-c q^2 p)$. This follows by expanding the exponential moment of each centered variable for arguments bounded by $c/(A+M)$ and applying Markov. The change of means from the marked blocks is at most $Chp(A+M)$. Take $q=C'\sqrt{h\log(2/h)}$, with $C'$ large. The union bound, followed by $p\to\infty$, gives (3) with $e_n=C''\sqrt{h\log(2/h)}$. This tends to zero in the fixed width ratio case and is at most $C n^{-1/10}$ in the stated speed-one case. This proves (3).

### 2. Time to reach a prescribed level in the interior

Let $T(z,t)$ be the first time that the seed at zero reaches station $z$ with score at least $bt+dz$. Define $v_0=(\alpha+\beta)/2$. Choose a closed interval $I$ in the interior containing a neighborhood of $v_0$ and the desired compact set in its interior. For $R\ge1$ set
$$
 J(R)=\sup_{1\le t\le R,\ z/t\in I} (E T(z,t)-t),
$$
including zero in the supremum. Then $J(R)\le CR$ by a prescribed route, and the differences are nonnegative by (4) of the hitting note. We will show $J(R)\le C_I\sqrt R$.

First improve (2). For any $w\le n$ let $r=D w$, with a fixed $D$ so large that velocities within $5/D$ of $v_0$ lie in $I$. From $-\lfloor v_0r\rfloor$ connect to any one station $x$ within $2w$ of zero before time $s=r+J(r)+C\sqrt r$, earning at least $br+d(x+\lfloor v_0r\rfloor)$. The success probability is at least $3/4$, uniformly in $x$, by (3) of the hitting note. For the target $x$ choose the start of the best path for $B$ in the independent slab after $s$. On success its positive score, less $b(s-r)$, is a lower bound on the free centered score from the earlier point through $s+n$. By (5) there,
$$
 \|B\|_{\exp}\le C(\sqrt n+J(Dw)).
 \tag{5}
$$
Constants may depend on $D$ but are independent of $w,n$. The choice of the start using the later slab only costs a factor $4/3$ in the upper tail probability by independence.

Fix $0<\delta$ small. For each $t$ large and $z/t\in I$ let $r=D'\delta t$, with $D'$ fixed large enough that $D'\ge D$ and every velocity within $5/D'$ of $v_0$ lies in $I$. Take
$$
 n_1+n_2=t-3r,\qquad \alpha n_1+\beta n_2=z-3v_0r.
$$
Both $n_i$ are between $c_I t$ and $t$ for all sufficiently small $\delta$. Use two independent strips as in part 1, of lengths $n_i$ and widths $\lfloor\delta n_i\rfloor$, at the two extreme speeds in that order. Center their starts at the nearest integers to $v_0r$ and $2v_0 r+\alpha n_1$. By (3) and (5), each strip has probability at least $1/2$ to have centered score $\ge-C_1(\sqrt t+J(r))$ for a fixed $C_1$ independent of $\delta$, if $t$ is large enough depending on $\delta$. In detail take $M=C_1(\sqrt t+J(r))$ in (3) and use $E L^+\le C(\sqrt t+J(r))$ in $E\max(L,-M)\le E L^+-M P(L<-M)$. First choose $C_1$ large, then $t$ large.

Use three connecting intervals of fixed duration $r+J(r)+C_2\sqrt t$ before, between and after the strips. Conditional on the two strips, all three prescribed displacements divided by $r$ differ from $v_0$ by at most $(2\delta t+2)/r$. Each connection reaches the level for its displacement with time parameter $r$ with probability at least $3/4$. The displacements telescope. A final fixed time $C_3(\sqrt t+J(r))$ of stays at $z$ earns the missing score with probability at least $3/4$, by the Poisson law. It follows that $P(T(z,t)\le t+C_4(\sqrt t+J(r)))\ge c>0$, with constants independent of $\delta$. Since $E T(z,t)\le C t$, (3) of the hitting note yields
$$
 E T(z,t)-t\le C_5(\sqrt t+J(D'\delta t)).
$$
Fix $\delta$ with $C_5\sqrt{D'\delta}<1/2$. Iteration, using the elementary bound on bounded $t$, proves $J(R)\le C_I\sqrt R$.

In particular, for $z/t$ in any fixed compact subinterval of the interior and $0\le u\le c_I t$,
$$
 P\{K_t(0,z)-bt-dz<-u\}\le C_I e^{-c_Iu^2/t}.
 \tag{6}
$$
Apply the hitting estimate with time parameter $t-u/b$ in a slightly larger interval of velocities. A route may be missing, which costs at most $C_Ie^{-c_I t}$ by this bound at the largest specified $u$. At smaller deficits the constants absorb $u=O(\sqrt t)$. Bound (5) of the hitting note gives the corresponding positive tail.


### 3. Two independent strips

Let $w=\lfloor\delta n\rfloor$, or take $w$ comparable with $n^{15/16}$ at speed $\pm1$. Use $r=D''w$, with $D''$ fixed so large that velocities within $7/D''$ of $v_0$ lie in the interior. Fix $M$ with $\sqrt n\le M\le c n$. Put $X=\max(L,-M)$. In the slab $[r,r+n]$ use two parallel translates of the strip, one at zero and the other at $3w+2$. They are disjoint, hence give independent copies $X,X'$. All clocks needed by a path staying in a strip are in that strip because each move to a new site uses a mark there. One can couple to the free score $U$ from station $-\lfloor v_0r\rfloor$ in time $r+n$, centered by $b(r+n)$ and with spatial displacement measured from that station. We have
$$
 E\max(X,X')\le E U+C\sqrt w+C\sqrt n\,e^{-c M^2/n}
 \le C\sqrt w+C\sqrt n\,e^{-c M^2/n}.
 \tag{7}
$$
To see this, whenever the better untruncated strip score is at least $-M$, use its starting point as the target of a connection in $[0,r]$. Its expected centered deficit truncated at $C r$ is $O(\sqrt r)$ by (6). The chance that there is no route is exponentially small in $r$ independently of the later selection, in the sense that this upper bound holds conditionally on both strips. Here $U\ge-b(r+n)$ and the first absolute moment of the strip maximum on this event is bounded by the exponential probability times $C(n+M)$ by conditioning. These errors are absorbed by $C\sqrt w$ for $n$ sufficiently large in our ranges. If both strips are below $-M$, bound the discrepancy by $(-M-U)^+$. Apply (6) to a fixed point of velocity near $v_0$ in the full slab, together with $U\ge-b(r+n)$, and integrate. This proves (7), using $E U\le0$ by the definition of $b$.

For independent copies $E|X-X'|=2(E\max(X,X')-E X)$, which bounds $E|X-E X|$. Thus (3), (5), (7) and the estimate on $J$ give
$$
 E|X|\le C\sqrt w+C\sqrt n\,e^{-c M^2/n}+C e_n(M+\sqrt n).
 \tag{8}
$$
For fixed $\delta$, put $M=K\sqrt n$. Take $n\to\infty$ first, then $K\to\infty$ and $\delta\downarrow0$. The normalized first norm in (8) tends to zero in these successive limits, in the sense of upper limits. At speed $\pm1$ with $w\asymp n^{15/16}$ take $M=n^{1/2+1/32}$. The right side is $O(n^{1/2-1/32})$.

### 4. From the two extreme speeds to an interior speed

Use the two lengths, positions and connections from part 2 for a total time $t$, now with **exact** durations $r$ for the three connections and with no extra time at the end. For $z/t$ in a compact subinterval of $(\alpha,\beta)$ choose the enlarged $I$ as before. The three centered deficits capped at $C r$ have first moments $O(\sqrt r)$ conditionally on the chosen strip endpoints. For each of the two longer strips the failure probability at level $-M_i$ is at most $E|X_i|/M_i$. Off failure and missing connections the negative part of the total centered score is at most the sum of the three deficits and $|X_1|+|X_2|$ (choose the cap large enough for every existing route in the required displacements). On failure use Cauchy--Schwarz and the second moment $O(t)$ of the full deficit capped at $C_0t$ from (6). This proves
$$
 E\min\{C_0 t,(bt+dz-K_t(0,z))^+\}=o(\sqrt t).
$$
In the full interval case use $\delta=t^{-1/16}$ and the specified powers for $M_i$. The bound is $O(t^{1/2-1/32})$ since each failure probability is $O(t^{-1/16})$. For the positive part repeat a block strategy on the full time $t$. Use an optimal path to $z$ when present and stay at zero if absent. Its centered expected score is nonpositive by (4) of the hitting note. The absent event is exponentially rare and existing deficits are $\le C t$. Hence the positive part satisfies the same first moment estimates. The bounds on fourth moments from (5) of the hitting note and (6) give (1) by interpolation, with right side $O(t^{1-1/48})$ in the full interval case.

### 5. A uniform version

Take any fixed rectangle of initial and final stations scaled by $n$ with all displacement ratios in a compact subinterval of $(\alpha,\beta)$. In (1) the supremum over the rectangle can go inside the expectation. In the full interval case one may bound the resulting expectation by $O(n^{1-1/500})$ for large $n$.

Here are details. Divide both intervals into parts of length at most $\epsilon n$, using $O(1/\epsilon)$ parts each. Take $\epsilon$ sufficiently small, first fixed, or $\epsilon=n^{-1/200}$ in the power estimate. Use deterministic extra time at both ends of the slab to connect each part to a fixed station, once to bound the maximum from above and once to bound the minimum from below. For the upper bound connect from an earlier station to each possible initial station and from each final station to a later station. For the lower bound connect all initial stations to a common station inside the slab and connect a common station inside the slab to all final stations. In each case the common station is at displacement $v_0$ times the allotted duration in the direction of time relative to the center of the part, with a rounding error of at most one. All long connecting scores between the common stations, in the enlarged or shortened slabs, have displacement ratios in a fixed slightly larger compact subinterval by taking $\epsilon$ small. There are $O(\epsilon^{-2})$ pairs. The expected square of the maximum absolute centered score of these long connections with the negative parts capped is $o_\epsilon(n)$ for fixed $\epsilon$, or $O(\epsilon^{-2} n^{1-1/48})$ for variable $\epsilon$. Here $o_\epsilon$ denotes a little-oh as $n\to\infty$ with $\epsilon$ fixed. Missing long connections have probability at most $C\epsilon^{-2}e^{-cn}$.

We give the details for connecting the short parts. Enclose each in a dyadic interval of integer length $m\asymp\epsilon n$ (an arbitrary integer translate is allowed). Use the same length $m$ for all parts, and the centers of the enclosing intervals for the common stations. Bisect into dyadic children down to length $l_0$ between $C_1\log n$ and $2C_1\log n$. Connect each child center to its parent, giving an edge at child size $l$ time $D_1 l$. Also use time $D_1 l_0$ between actual stations and their bottom centers. The times are consecutive and total $D_1 m$ along each branch. Shift each center by $v_0$ times its signed time from the actual station level, then round. Each edge velocity lies within $3/D_1$ of $v_0$, hence in a fixed interior interval for large $D_1$. The construction applies in either direction of gathering, always using travel forward in time.

At size $l$ there are $O(n/l)$ edges across all parts and a fixed number of constructions, apart from the $O(n)$ bottom edges to actual stations. By (6), a union bound and tail integration, the maximum of the capped negative parts at size $l$ has second norm at most $C\sqrt{l\log(2+n/l)}$, with $C\log n$ sufficient at the bottom edges. For the bound beyond the range of (6) use $C n e^{-cl}$ and the deterministic cap $Cl$. Take $C_1$ large enough that the total probability of missing an edge is at most $n^{-20}$. The sum of the norms over the dyadic sizes is at most $C\sqrt{\epsilon n\log(2/\epsilon)}+C\log n$. Concatenating the short connections and the long one in the two comparisons bounds the rectangular supremum by their errors whenever all routes exist. On the exceptional event the capped negative parts are bounded by $C_0n$ and the supremum of the positive parts has fourth norm at most $C n$ by the word bound. This proves the assertion by sending $\epsilon$ to zero after the limit, or using the stated power. The same proof works with intervals translated by any deterministic integer.

