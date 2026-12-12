# Growth and simultaneous low scores

Use the model and notation of [32](../32-scale/slabs.md), with $0<a/b<1/2$. Thus $p$ is a horizontal supporting coefficient in a fixed compact interval $I\subset(m_0,\infty)$, and $A_m=e_m+D_m$ and $w_m$ are the two ordinary scales.

**Theorem 1.** There are $c,C,\eta>0$ uniform on $I$ such that for $N\ge m\ge1$,
$$
 c(N/m)^\eta\le w_N/w_m\le C N/m,\qquad
 A_N/A_m\asymp (w_N/w_m)^{1/2}.
 \tag{SG1}
$$
For each fixed $R,F>0$ there is $\beta>0$ such that for all sufficiently large $m$ and every interval $J$ of at most $R w_m$ consecutive columns,
$$
 P\{\max_{i\in J}U_i^m\le -F A_m\}\ge\beta .
 \tag{SG2}
$$
In particular $D_m\asymp A_m$ at all heights.

Here we apply the argument of [21, Proposition 1](../21-counts/growth.md) to the two-rate model. The matching scale and path inputs needed for that argument are [SW1–10](../32-scale/slabs.md), [SW11–16](../32-scale/paths.md), [SW17–23](../32-scale/match.md). The conclusions hold without first assuming strict concavity or uniqueness of every contact.

## 1. Preliminary comparisons

By (SW17) the last comparison in (SG1) holds. By (SW1),(SW5), for $N\ge m$, $c A_m\le A_N\le C(N/m) A_m$, the latter by rounding $N$ up to a multiple of $m$. Hence by (SW11), monotonicity of $\ell_p$ and $\ell_p(Hu)\le H\ell_p(u)$ for $H\ge1$ by convexity towards any contact,
$$
 c w_m\le w_N\le C(N/m) w_m,\qquad
 A_N\le C\sqrt{N/m}\, A_m .
 \tag{SG3}
$$
In particular $w_m\to\infty$ uniformly by (SW1) and (SW17). For any sufficiently small fixed $\delta>0$ at all sufficiently large $m$ we can choose a dyadic $s\le m/2$ with
$$
 \delta A_m\le A_s\le4\delta A_m,\qquad
 w_s\asymp\delta^2 w_m,\qquad s\ge c\delta^2 m .
 \tag{SG4}
$$
Indeed take the first dyadic index reaching the lower threshold. The largest dyadic height at most $m/2$ reaches it by (SG3), and at height one the threshold has not yet been reached for large $m$. Use doubling in (SW5) and then (SG3).

## 2. A low event at a selectable earlier height

For sufficiently small **fixed** $\delta$ one of $s,m$ satisfies $D_l\ge c A_m$, with $s$ as in (SG4) and $l$ denoting the chosen height. In detail let $y$ be an integer median of the maximizing column at height $m$. By (SW12) and the free lower tail in Proposition 1 of 32, the optimizing column is within $Cw_m$ of $j_m$ with probability at least $7/8$. On both sides of $y$, including $y$, there is probability at least $1/4$ of a path to that side within $C' w_m$ of the median with score at least $-8D_m$. Rotate the left event about the midpoint of the origin and $(y,m-1)$, and use Harris and exchange of tails. Thus
$$
 P\{R_0^m(y)+\max_{0\le i\le C' w_m} U_i^m\ge-16D_m\}\ge1/16 .
$$
This repeats (SW23) without using a cocycle at this label. Cover the starts by $C_\delta$ intervals of at most $w_s$ columns. To each fixed interval prepend $s$ independent rows from a point chosen so every displacement in that interval has cost at most $2 A_s$. Given the original rows choose the maximizing start and connect to it with expected negative part at most $3 A_s$. Thus for each interval the probability its maximum exceeds $8 A_s+u$ is bounded by $2D_{m+s}/u$. Take $u=C'_\delta D_{m+s}$ so the union has probability at most $1/32$. From (SW4) it follows that
$$
 A_m\le C(D_m+A_s)+C''_\delta D_{m+s}
      \le C(D_m+A_s)+2C''_\delta (D_m+D_s).
$$
The last step uses free concatenation and (SW3). The coefficient of $A_s$ is independent of $\delta$. Absorb that term by (SG4). This proves the assertion.

In particular $l\ge c m$, $A_l\asymp A_m$ and $w_l\asymp w_m$. The lower-tail argument of Proposition 1 in 32 gives constants $\gamma,\tau>0$ such that
$$
 P\{U_0^l\le-2\gamma A_m\}\ge2\tau .
$$
Apply (SG4) again at $l$ with a small enough fixed parameter to find $u\le l/2$ with $w_u\ge c w_m$ and $3A_u\le\tau\gamma A_m$. Put $h=l-u$. For any interval of at most $w_u$ columns, prepend $u$ rows as above to the maximizing start at height $h$. The probability the connection falls below $-\gamma A_m$ is at most $\tau$. Intersect the complementary event with the low event at height $l$ from the earlier fixed start. This shows that at height $h$ the whole interval has maximum at most $-\gamma A_m$ with probability at least $\tau$. Covering and Harris for decreasing events now give
$$
 c m\le h\le m,\qquad
 P\{\max_{i\in J}U_i^h\le-\gamma A_m\}\ge \tau_R
       \quad(\#J\le R w_m).
 \tag{SG5}
$$
Here $h,\gamma$ do not depend on the cover size $R$, and $\tau_R>0$ is uniform for each fixed $R$. An interval of arbitrary location is permitted by translation. The decreasing events on infinitely many columns can be taken as decreasing limits of finite ones.

## 3. Growth

If $N/m\to\infty$ but $A_N/A_m\le H$ for a fixed finite $H$, necessarily $m\to\infty$ by (SW1) and $w_N\le C_H w_m$ by (SW17). By (SW12) and the free lower tail, with probability at least $3/4$ the maximizing path from zero through $N$ rows scores at least $-R A_N$ and stays within $R w_N$ of $x=\rho r$, with $R$ large and fixed. Increase the tube by a constant number of widths to include the next entrance.

Use successive disjoint groups of $B$ complete slabs of height $h$ from (SG5) in these $N$ rows, $B$ a fixed integer to be chosen. Mark a group when in all its slabs every path beginning in the tube scores at most $-\gamma A_m$. This has probability bounded below uniformly for this $H,R,B$ by (SG5) and independence, since at each entrance row the tube allows only $C_{H,R} w_m$ starts. Marks are independent across groups. On the stated event for the maximizing path, outside each marked group this path must score at least $z A_N$ with $z=B\gamma/H-R$. Bound that score above by the free maximum from zero in all earlier rows plus the maximum over the tube starts in all later rows, using zero for an empty part. This bound is independent of the group's mark. By (SW12) with parameter height $N$ and a bounded cover of the tube at the two relevant starting rows, its probability of reaching $z A_N$ is at most $C_R e^{-c z}$ for $z>0$. Take $B$ large to make this at most $1/16$. The number of groups tends to infinity and the mean count of marks tends to infinity. The variance of this count is at most its mean. Thus with probability tending to one the count is at least half its mean, but the expected number of marks also satisfying the exterior test is at most $1/16$ of that mean. This contradicts the event of probability at least $3/4$.

There is therefore an integer $K>1$ uniform in the labels with $A_{Km}\ge2 A_m$ for every $m$. Iteration and (SG3) give a positive lower power for $A_N/A_m$ and then for $w_N/w_m$ by (SW17). This proves (SG1).

## 4. A prescribed height

Fix $R,F>0$. Choose a larger constant $R'$ so that paths through the $m$ rows from $J$ leaving the tube of radius $R'w_m$ about the line of slope $\rho$ from the first column of $J$ all have score at most $-F A_m$ with probability at least $1/2$. This follows from (SW12) and a bounded cover. Here the tube condition refers to the counted vertices. It is a decreasing event of the weights. Take $s=\lfloor m/K\rfloor$ with a large **fixed** $K$, and use (SG5) at $s$ to select $h$. In each of the $\lfloor m/h\rfloor$ complete slabs of height $h$, impose the low event of (SG5) for starts in the tube at the first row of the slab. The tube there has at most $C(K,R')w_s$ columns by (SG3), so these events each have probability bounded below by a positive constant. There are between $K$ and $C K$ of them. On the remaining rows impose an upper score bound $C_{R'} A_m$ for starts in the tube, which has probability at least $1/2$ by (SW12) at $m$. A confined path then has total score at most
$$
 -K\gamma A_s+C_{R'} A_m\le(-c\sqrt K+C_{R'}) A_m
$$
by (SG3), which is at most $-F A_m$ for sufficiently large $K$. All these decreasing events including the event on paths leaving the tube can be imposed together by Harris's inequality with a uniformly positive probability. This gives (SG2). Taking a single column with $F=1$ gives $D_m\ge c A_m$ at large heights. At the remaining bounded heights use $D_m\ge c$ and $A_m\le C m$. $\square$

