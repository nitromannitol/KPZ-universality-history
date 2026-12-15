# A lower bound on the size of a rectangle of deposition scores

## Proved. Statement

Use the Poisson model from [the spatial shift calculation](deposition-shift.md) with vertical reward one and lateral reward $a\in[0,1]$. Let $S,I,J$ be bounded closed intervals of positive length with $\max I<\min J$. Assume both $I-S$ and $J-S$ lie in a compact subset of $(-1,1)$. In this note the letter for an interval also denotes the integer points in its dilate by $n$. Let $b,d$ be fixed real numbers. Put
$$
 R_n=\max_{s\in S,\ j\in I\cup J}
 \big|\max(K_n(s,j),-n^2)-bn-d(j-s)\big|.
$$
One may enlarge the discrete intervals by one lattice step at either end. We prove
$$
 E R_n^2\ \ge c n/\log^2 n,\qquad
 E R_n^2\ \ge c n\quad\text{if }d\ne0\text{ or }0<a<1.
 \tag{1}
$$
Here $c>0$ and the lower threshold on $n$ can depend on the intervals and the parameters. In the proof use slightly smaller intervals for averaging, so that any enlarged sets needed in the computation are inside the original intervals.

### 1. Transport of a line integral

Start with a deterministic height input $h$ of at most linear growth in absolute value and evolve to time $n$. We will only use bounded inputs, integer at $a=0,1$. Write $Q$ for the remaining evolution at a cut $t$, up to two terminal stations $x<y$, and $\mathcal H$ for the heights at the cut. The two outputs are denoted $Q_x,Q_y$. Take $0\le\lambda\le1/16$. At the cut change the coordinates of $\mathcal H$ from left to right, changing coordinate $j$ from $\mathcal H_j$ to $\mathcal H_{j+1}+\lambda$ along a straight segment. Denote this oriented path of profiles by $P(\mathcal H)$. Let $M(t)$ be the line integral on its image under $Q$ of
$$
  (Q_x-Q_y+d(y-x))\,dQ_y .
 \tag{2}
$$
There are only finitely many relevant coordinates almost surely by the word estimate. All maps on the segments are continuous piecewise affine. The integral is an ordinary line integral on these pieces, even when there are ties.

For $0<a<1$ use $\lambda\le\min(a,1-a)$. For $a=0,1$ use either $\lambda=0$ or $\lambda=1/\log n$ for sufficiently large $n$. Then for every fixed $p>0$
$$
 E M(n)\le E M(0)+O_p(n^{-p}).
 \tag{3}
$$
The error is zero when $\lambda=0$ or $0<a<1$. For the nonzero error case assume the inputs are bounded by $n^C$ and $|x|+|y|\le n^C$ for fixed $C$.

**The loops.** In the following computation $h$ temporarily denotes the heights before an inserted event, $F_i$ the update at $i$. By summing changes as the cut passes marks and using Poisson insertion, $E M(n)-E M(0)$ is the time integral of the expected sum over $i$ of the integral (2), after applying $Q$, on
$$
 P(F_i h)-F_i P(h).
 \tag{4}
$$
These are formal sums of oriented paths, with reversal represented by a minus. All cancellations below can be made after subtracting the unchanged path from each of the two terms. The possible affected indices lie in the finite suffix dependency graph enlarged by two sites. Integrability follows from the factorial tail and the argument of the shift note.

At each elementary segment $l$ of the sweep, the terms $P_l(F_i h)$ for $i\ge l+2$ equal $F_iP_l(h)$, and those for $i\le l-1$ equal $F_{i-1}P_l(h)$. Thus what remains in the sum for this $l$ is
$$
 P_l(F_l h)+P_l(F_{l+1}h)-F_{l-1}P_l(h)-F_lP_l(h)-F_{l+1}P_l(h)+P_l(h).
$$
The last term comes from the two subtractions of the unchanged path in the sums. For $F_lP_l(h)-P_l(h)$, only coordinate $l$ varies. Split its path into a segment from the updated initial value back to $h_l$ and a segment from $h_{l+1}+\lambda$ to the updated final value. This is valid by additivity of line integration on a line.

Group the resulting terms at pair $i-1,i$. Write $u,v$ for the two variable heights. To their left use $h_{j+1}+\lambda$ and to their right use $h_j$. Set
$$
 A=h_{i-1},\quad B=h_i,\quad C=h_{i+1},\quad
 L=\max(B+1,A+a),\quad R=\max(B+1,C+a),\quad F=\max(L,R),\quad U=B+\lambda.
$$
The positive path is
$$
 (A,F)\longrightarrow(F+\lambda,F)\longrightarrow(F+\lambda,C+\lambda).
$$
Subtract the following second path between the same ends.
* Vary $u$ from $A$ to $U$ with $v=\max(u+a,R)$.
* At $u=U$ go to $v=B$. At $v=B$ go to $u=L+\lambda$.
* Vary $v$ from $B$ to $C+\lambda$ with $u=\max(v+a,L+\lambda)$.

The positive segments are $P_{i-1}(F_i h)$ and $P_i(F_i h)$. The slanted pieces, including their possibly horizontal or vertical portions, are from $F_iP_{i-1}(h)$ and $F_{i-1}P_i(h)$. The intervening axis segments are the two splits above. Here $L+\lambda\ge B+a$. This verifies the grouping for either order of the limits of every coordinate.

**Sign by slices.** For almost every $(u,v)$ let $D_i(u,v)$ be the determinant of the derivative of $(Q_x,Q_y)$ in these coordinates on this plane. Each output is the maximum of $u+c_1,v+c_2,c_3$ for fixed constants including possible $-\infty$. Thus $D_i$ is either zero or one. Strict preference for $v$ by $x$ and for $u$ by $y$ is impossible by crossing and exchange of suffixes. Equal options yielding the same affine function give the same derivative. In particular $D_i=1$ precisely when $Q_x$ uses $u$ and $Q_y$ uses $v$ strictly against the other affine functions.

Write $f_s(z)=\int_B^z D_i(s,v)\,dv$. The negative of the loop integral is
$$
 \int_A^{U}[f_s(F)-f_s(\max(s+a,R))]\,ds
 +\int_U^{L+\lambda}[f_s(F)-f_s(B)]\,ds
 +\int_{L+\lambda}^{F+\lambda}[f_s(F)-f_s(s-a)]\,ds .
 \tag{5}
$$
Indeed (2) has exterior derivative $D_i(u,v)\,du\wedge dv$ and the form $-f_u(v)\,du$ has the same derivative. One may check the identity by partitioning into polygons of affinity and applying Green's formula there, or by vertical integration on the finitely many pieces of the loop. In the latter verification cut also at the vertical edges of the affine partition. Vertical edges give no contribution to $-f_u(v)\,du$, and the form (2) has matching tangential restrictions by continuity of the two outputs.

When $A\ge U$, the first term is reversed and combines on $[U,A]$ with the second term, giving integrand $f_s(\max(s+a,R))-f_s(B)\ge0$ there. When $A<U$ and $\lambda\le1-a$, the first term vanishes. In both cases the resulting second term, with the indicated modification if needed, includes all of
$$
 U<s<B+1,\qquad B<v<B+1.
 \tag{6}
$$
Indeed $L+\lambda\ge A$ and $R\ge B+1$. The last integral is nonnegative for $\lambda\le a$. This proves the exact sign assertion.

### 2. The two limiting lateral rewards

For $a=0,1$ the following computation uses integer $h_j$. If $a=0$ the last integral of (5) may be negative only over
$$
 F<s<F+\lambda,\qquad F<v<s.
 \tag{7}
$$
If $a=1$, the only new negative part is in the first integral when $A<U$. Then $A\le B$. A negative part requires $C\le B$, $F=B+1$ and
$$
 B<s<B+\lambda,\qquad B+1<v<s+1 .
 \tag{8}
$$
In either case (6) is still included in the positive part. Define $T_i(h,Q)$ to be the integral of $D_i$ in a subrectangle of (6). Use
$$
 \frac12<s-B<\frac34,\qquad \frac18<v-B<\frac14
$$
when $a=0$, and interchange these intervals when $a=1$. If $D_i=1$ at a differentiable point of (7) or (8), then $D_i=1$ on the entire rectangle defining $T_i(F_i h,Q)$. Indeed changing $h_i$ leaves all the fixed exterior coordinates unchanged on the plane. Both variable coordinates increase. In (7) their difference $s-v$ stays in $(0,1)$, in (8) it stays in $(-1,0)$. The constants from suffixes starting at the two marked columns are integers. Thus neither mutual preference changes, and the comparisons with the fixed exterior can only improve. It follows that (5) is at least
$$
 T_i(h,Q)-16\lambda^2 T_i(F_i h,Q).
 \tag{9}
$$

**Comparison of the two expected masses.** With $h=\mathcal H(t)$ and $Q$ the independent suffix we claim for every $p>0$ that
$$
 \int_0^n E\sum_i T_i(F_i h,Q)\,dt
 \le C_p\log n\int_0^n E\sum_i T_i(h,Q)\,dt+O_p(n^{-p}).
 \tag{10}
$$
This comparison takes account of possible bias in the choice of a mark. We give details because the two heights used to define the indicator can have arbitrarily large jumps.

For each $i$ separately use a coupled representation as the time of the cut varies. Use a two-sided spatial array of independent clocks and two extra independent clocks. Up to the cut, use the ordinary array unchanged. After the cut, send clock $j$ to column $j-1$ for $j\le i-1$, keep clock $j$ at column $j$ for $j\ge i+1$, discard clock $i$ and use the extra two clocks at $i-1,i$. At a deterministic cut this gives the required law. As the cut passes a mark of clock $i$, the value immediately after is $T_i(F_i h,Q)$ with the mark removed from the two data sets. Hence the left integral for this $i$ is the expected sum of the values immediately after the marks of clock $i$ by insertion. Write $T(t)$ for the coupled quantity without insertion. Passing a mark outside the five clocks $i-1,i,i+1$ and the extra two cannot change $T(t)$. On the plane of $(u,v)$ the update of these exterior heights commutes with translation there, so the entire output map as a function of the two coordinates remains the same and $B$ is unchanged.

Partition $[0,n]$ into deterministic intervals of lengths in $[1,2]$. In one such interval find the nearest ordinary column with no marks in that interval on each side, searching from $i-2$ to the left and from $i+2$ to the right. Include the intervening ordinary columns and the two extra clocks in a finite set. The total number $N$ of marks in this set has an exponential tail uniformly in the interval and $i$. The search radii have geometric tails because an empty column has probability at least $e^{-2}$. Conditional on the search, a nonempty column has a Poisson count conditioned positive with uniformly bounded exponential moments near zero. Equivalently, bound the probability of a search beyond $cN$ and apply a Poisson count bound in the resulting deterministic interval for sufficiently small $c$.

Condition on the search, on the ordered word of these $N$ marks, and on all clocks outside this part of the diagram. The ordered times are uniform order statistics on the interval. The value of $T(t)$ in each of the $N+1$ gaps is fixed under this conditioning. To verify this, the empty columns separate the inside updates from the exterior throughout the interval, both before the cut and after relabeling for the suffix. Updates on opposite sides of an empty column commute, since their indices differ by at least two. Moving a remote mark across the cut also preserves the map as checked above. Equivalently first move all remote marks to the same end of the interval, commuting past interior marks and passing the cut as needed, without altering $T(t)$. Thus moving the cut and the interior marks within their prescribed order has no effect on the value in a gap.

Each gap has conditional expected length the interval length divided by $N+1$. Therefore the sum of the values just after the specified marks in this interval is bounded by $(N+1)$ times the conditional expectation of the time integral. On $N\le C'_p\log n$ this proves the desired comparison for the interval. On the other event bound the sum simply by $N$, using its exponential tail. Sum over the $O(n)$ intervals and the polynomially many columns within distance $C_2 n$ of either target. All other columns contribute negligibly to the inserted expectation by the factorial bound on suffix lengths from the targets, since nonzero determinant requires reachability and $T_i\le1$. Take $C_2$ large. This proves (10).

For $\lambda=1/\log n$, (9) and (10) prove (3) for all sufficiently large $n$. For zero price the sign already follows from part 1.


### 3. The two ends of the transport

For each start $s$ use height zero there and $-n^2$ elsewhere at time zero. Outside an event of probability $O(e^{-c n})$ every required endpoint pair with either of the neighboring starts and ends is connected, and every word ending at the targets has length at most $C n$. Indeed the earliest trip to a fixed site at distance at most $(1-\epsilon)n$ is a sum of that many independent rate-one exponentials, and the word bound applies to the other event. Use a union bound. Thus low initial heights have no effect on any of the endpoint calculations below. Contributions of the exceptional event to all averaged expressions are exponentially small by Cauchy--Schwarz and polynomial moment bounds from the word count. We work on the good event simultaneously for the whole rectangle. Write
$$
 D_{s,j}=K_n(s,j)-bn-d(j-s),\qquad
 z=d+\lambda,\qquad R_s=D_{s,x}-D_{s,y}.
$$
All $D$ in use have absolute value bounded by $R_n$, with the smaller intervals as in the statement.

At time $n$ the sweep changes output $x$ first, then $y$, by amounts $\Delta_x,\Delta_y$ with $\Delta_j=z+e_j$ and $e_j=D_{s,j+1}-D_{s,j}$. Hence
$$
 M(n)=R_s\Delta_y+\Delta_x\Delta_y-\tfrac12\Delta_y^2
 =z R_s+\tfrac12 z^2+\tfrac12\{R_s^2-(R_s-e_y)^2\}+ze_x+e_xe_y.
$$
Uniformly average over $s,x,y$ in the three smaller intervals. The square difference telescopes in $y$, and the last two terms telescope in $x$, or in $x$ and $y$ separately. Thus the average differs from the average of $zR_s+z^2/2$ by at most $C(R_n^2+|z|R_n)/n$.

At time zero the sweep opens the alternative seed at $s-1$ at height $\lambda$, then removes the one at $s$. Put $b_j=z+D_{s-1,j}-D_{s,j}$. Then $b_x-b_y=R_{s-1}-R_s\ge0$ by the ordered crossing inequality. During these two segments the output difference in (2) stays between $R_s$ and $R_{s-1}$, since each output takes the greater of the two available scores. The total variation of $Q_y$ is $|b_y|$, because only one segment changes its value. Consequently
$$
 |M(0)-R_s b_y|\le (R_{s-1}-R_s)(|z|+2R_n).
$$
For each $x,y$ this error sums in $s$ to at most $4R_n(|z|+2R_n)$. Moreover
$$
 \left|\sum_s R_s (D_{s-1,y}-D_{s,y})\right|\le 8 R_n^2
$$
by summation by parts and the same monotonicity. Thus the average of $M(0)$ differs from the average of $zR_s$ by at most $C(R_n^2+|z|R_n)/n$.

Taking expectations, (3) yields
$$
 z^2/2\le C(E R_n^2+|z| E R_n)/n+O(n^{-5}).
$$
Take $\lambda=0$ for $d\ne0$. If $d=0$ take a fixed positive $\lambda\le\min(1/16,a,1-a)$ when $0<a<1$, and $1/\log n$ at the two remaining rewards. This proves (1).

