# Identifying the limit of a lattice field

Write $[i,l]=(i,l-i)$ for station $i$ on time layer $l$. Write $L_{l,k}(i,j)$ for the maximum sum over paths with station increments zero or one, counting arrival weights on layers $l+1,\ldots,k$. Suppose the vertex weights are independent with the same law. Let $f$ be the limiting mean per step at station velocity $v$ and set
$$
 d=f'(v),\qquad b(d)=f(v)-vd,\qquad
 \lambda=-f''(v),\qquad
 \alpha=(D^2/(2\lambda))^{1/3},\quad
 \beta=(2D/\lambda^2)^{1/3}.
$$
Here $0<v<1$ and $\lambda,D>0$. Scale layer $l$ to time $l/N$ and station $i$ there to $(i-vl)/(\beta N^{2/3})$. On feasible lattice pairs of positive duration set
$$
 M_N=\frac{L_{l,k}(i,j)-d(j-i)-b(d)(k-l)}{\alpha N^{1/3}} .
$$
Use zero on the remaining grid points and multilinear interpolation in the four original indices. The domain of convergence is all $s<t$, with local uniform convergence in all four coordinates.

**Theorem, proved under the following lattice hypotheses.** Assume the following.

1. These fields are tight. The law of each subsequential limit is invariant under simultaneous space-time reversal with endpoints interchanged.
2. For each fixed pair of rescaled endpoints with $s<t$, take the nearest lattice endpoints and put $m=k-l$, $w=(j-i)/m$. The centered value $m^{-1/3}(L_{l,k}(i,j)-mf(w))$ has exponential tails at fixed thresholds in the limit, uniformly in the chosen endpoints. More precisely for $a\geq1$ the limiting upper probability of absolute value above $a$ is at most $Ce^{-ca}$ with fixed $c,C>0$. The function $f$ has the stated second derivative at $v$.
3. At every fixed duration there are input profiles pinned by subtracting their height at zero and independent of that slab. In rescaled coordinates these inputs and the corresponding outputs pinned in the same way both converge marginally on compact sets to a two-sided Brownian motion of variance rate two. The output is the maximum of input plus the normalized arrival kernel over feasible starts.

Then $M_N$ converges to the directed landscape in the following convention. For independent standard two-sided Brownian rows let $L_m^{\rm Br}(u,v)$ be the maximum sum of their increments on a subdivision of $[u,v]$ into $m$ consecutive intervals, allowing zero lengths. The Airy sheet $S$ is the limit in law on compact spatial sets of
$$
 S_m(x,y)=m^{-1/3}\{L_m^{\rm Br}(2m^{2/3}x,m+2m^{2/3}y)-2m-2m^{2/3}(y-x)\}.
$$
The directed landscape is a continuous random field. Over an interval of length $h$ its kernel has the law of $h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$. The kernels are independent over disjoint open time intervals and almost surely compose by maximization simultaneously at all cuts. These properties determine the law. The limits defining the sheet and the [GUE edge law](04-gue.md) both exist as part of the conclusion. The latter is the one-point law at unit duration and zero spatial displacement.

The proof below uses the [single-input comparison](04-transition.md), the [comparison for a family of inputs](04-pair.md) and the [Brownian construction](04-brownian.md). These are proved separately. It needs no identification theorem from integrable probability. This convention agrees by Brownian scaling with the definition of the limit in [the released §§1.2–1.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L48-L90). For the identity of this sheet with the alternative construction by Airy lines see [Dauvergne, Ortmann and Virág, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7).

## 1. The limiting kernels

**Single pairs, proved.** Let $P$ be a subsequential limit, in time-first order. Space-time translation invariance follows by approximating translations by lattice translations. Independent kernels over consecutive intervals follow by using the same rounded boundary for adjacent intervals. Superadditivity at an intermediate site passes on a countable dense set and then everywhere by continuity. For $x,y\in\mathbb R$, $s<t$ and $a\geq1$, we have
$$
 \mathbb P\left(\left|P(s,x;t,y)+(y-x)^2/(t-s)\right|>
       a(t-s)^{1/3}\right)\leq Ce^{-ca}.
 \tag{CL1}
$$
Indeed the deterministic term $m(f(w)-f(v)-d(w-v))/(\alpha N^{1/3})$ tends to $-(y-x)^2/(t-s)$ by the quadratic expansion and $\lambda\beta^2=2\alpha$. Tightness and convergence to a continuous field justify all rounding and interpolation here and below.

**Bounds on rectangles, proved.** Normalize times by an arbitrary fixed duration $t$, space by $t^{2/3}$ and scores by $t^{1/3}$. The inequality (CL1) retains its form. In these units the supremum of the absolute parabolically corrected kernel on each product of two unit spatial intervals at times zero and one has an exponential tail with uniform constants. The two vertical scores from $(-1,z)$ to $(u,z)$ and from $(u,z)$ to $(2,z)$ have a common lower bound with exponential negative tail, uniformly in $0\leq u\leq1$ for every fixed $z$.

For the first assertion translate and shear the two intervals onto $[0,1]$. Evaluating at positions shifted by velocity $b$ and adding $2b(y-x)+b^2(t-s)$ preserves (CL1) and superadditivity. For bounded endpoint boxes with time gap at least one a simultaneous lower bound follows by dyadic approximation. At mesh $a_j=2^{-j-4}$ round starting times up and ending times down, move one more mesh inward and round positions down. Between levels the gaps in time are between $a_j/2$ and $a_j$ and the spatial moves are at most $a_j$. By (CL1), among the $O(4^j)$ possible links at each end, all scores exceed $-C[a_j+(a+j)a_j^{1/3}]$ except on a set of probability $Ce^{-ca}$ over all levels. Include the finitely many initial pairs at threshold $-Ca$. Sum and use continuity. This proves the lower and vertical assertions. For the upper bound on a unit square subtract the two exterior lower bounds from $P(-1,0;2,0)$ by superadditivity. The remaining parabolic correction is bounded.

**Exit estimate, proved.** For endpoints $(0,x),(1,0)$ with $|x|\leq r/2$ suppose a maximizing path exits the strip $[-r,r]$ in normalized coordinates. Cutting it at the first crossing and attaching exterior paths implies the limiting inequality at some $u\in[0,1]$ and $z=\pm r$
$$
 P(0,x;1,0)+P(-1,z;u,z)+P(u,z;2,z)
 \leq P(0,x;2,z)+P(-1,z;1,0).
 \tag{CL2}
$$
~~~
time         -1             0            u             1             2
z             o--------------------------o---------------------------o
                                        / \
x                            o---------/   \
0                                           -----------o
~~~
The extensions in (CL2) join the crossing to the two exterior times. All five durations are at least one.

More precisely apply the inequality at the first crossing vertex in the lattice, with $O(N^{-2/3})$ spatial rounding at the exterior sites. The event that such an inequality holds at some vertex contains the exit event. Along a locally uniform coupling any subsequence on which it holds has a further convergent subsequence of crossing positions, starting positions and times, giving (CL2). With probability at least $1-C(1+r)e^{-ca}$ the left side is at least $-r^2/4-3a$ and the right side at most $-r^2/2+2a$, by the rectangle bounds and a cover of starts by unit intervals. Take $a=r^2/40$ to get limiting upper probability $Ce^{-cr^2}$ for the exit. Increase $C$ for bounded $r$.

**All cuts, proved.** Fix rational endpoints in space and three rational times. Compact maxima at the middle time converge in law together with the full score by continuity and vanishing mesh. By the exit estimate, after translating and rescaling, their difference is zero in the limit with probability tending to one as the compact radius tends to infinity. Use monotonicity in the radius and superadditivity. For simultaneous cuts fix an integer $R\geq1$, bound all times and endpoint positions by $R$, and take $z\in[j,j+1]$. Put $a=-R-1$, $b=R+1$. For the first piece we have
$$
 P(s,x;u,z)\leq P(a,0;b,j)-P(a,0;s,x)-P(u,z;b,j).
$$
The second piece has the corresponding bound using $P(a,j;b,0)$. The lower rectangle estimates and (CL1) summed over integer $j$ bound each right side by $-j^2/(b-a)+C_R\log(2+|j|)$ with almost surely finite $C_R$. Thus the maximum over cuts is continuous on every compact subset of $s<u<t$ by uniform confinement. Equality on the countable set extends to all cuts.

## 2. The stationary input and independence across a spatial cut

**Second terminal, proved.** In the lattice let $Y_N$ be the unpinned output at the prescribed duration $t$ and $K_N$ its kernel. If an optimizer for terminal $y$ starts at $i\geq R$ in scaled coordinates, then
$$
 Y_N(y+1)-Y_N(y)\geq K_N(i,y+1)-K_N(i,y)
 \geq K_N(R,y+1)-K_N(R,y).
 \tag{CL3}
$$
Use consistent rounding. For large $N$ the two pairs from $R$ are feasible. The paths from $R$ to $y+1$ and $i$ to $y$ intersect. Swapping tails proves the second inequality and the remaining feasibility. The left side is tight by hypothesis. At fixed $R$ the right side converges to $(2(R-y)-1)/t+O_{\mathbb P}(1)$ as $R$ increases, by (CL1). Thus the iterated upper limit of the probability vanishes. Use $-R,y-1$ for the other side. On every finite set of terminals we can now restrict starts to a compact set, pass to the limit using independent inputs and let the compact set increase. The limiting maximum is attained by logarithmic growth of the corrected scores from the rectangle estimate. Repinning proves the stationary Brownian assertion for $P$.

**Separation, proved.** Use either $P$ or a rational-time Brownian limit $Q$ from (BL1). At duration one in normalized units let $B$ be the independent Brownian input and $\Delta=K_1B-B$, $K=P,Q$. At the cut zero consider the increments of $B$ internal to each closed half-line and the values of $\Delta$ at distance at least $r$ on that side. The total variation distance of the joint law from the product is at most $Ce^{-cr^2}$.

For any finite list of left terminals $y\leq-r$ restrict the starts to $x\leq-r/2$. The probability that this changes some answer is at most $Ce^{-cr^2}$, by the Brownian exit estimate in [§1 of the transition argument](04-transition.md) summed over unit terminal intervals. Truncate also to a large compact, incurring vanishing additional error for this list. Use the reflected truncation on the right. In the approximations refresh independently the opposite side of the medium for each half-line. At the dividing line assign each lattice vertex to just one side. For Brownian rows use independent increments on disjoint horizontal intervals. The two new sets of restricted answers, after subtracting input heights at their terminals, are independent and have the original restricted marginal laws.

In each original or refreshed left experiment all maximizing paths with both endpoints left of $-r/2$ are bounded on the right by the rightmost maximizing path from $-r/2$ to $-r/2$. Indeed the coordinatewise maximum and minimum of two paths preserve the sum of scores. For Brownian paths use the two envelopes of the ordered lists of subdivision points, whose total score is unchanged by sorting at each row boundary. Thus, apart from vanishing mesh errors, a single fixed diagonal pair suffices to test for crossing zero. Its probability is bounded by $Ce^{-cr^2}$ by (CL2) or by the exterior connections proved for (BL1). Use consistent inward rounding of the truncation or a slightly smaller radius for the containing paths. Do the same on the right. Agreement of the truncated answers holds for both sides except for these four exit events. Pass to the limit in bounded continuous tests on finite lists, then let the compact truncation increase. Bounded continuous tests give the total variation bound by regularity of finite-dimensional laws. It extends to whole records by countable dense evaluations and continuity. Translation proves the assertion at every cut.

## 3. Uniqueness and normalization

**Conclusion, proved.** For each subsequential $P$ and each rational-time Brownian limit $Q$, all four hypotheses of the transition comparison now hold on rational times. Thus the two kernels have equal single-input transition laws. The stationary pair for $Q$ from (BL1) and the joint comparison identify their laws on all rational cuts. Any two $P$ agree by comparison to the same $Q$, hence agree as continuous fields. Conversely the same $P$ identifies every $Q$. Tightness gives convergence of the entire lattice sequence.

At unit duration (BL1) is exactly $S_n$. Relative compactness and uniqueness therefore give the sheet limit along all integers. At rational duration $h$, put $h_n=m/n$ for the corresponding row count. Translation and Brownian scaling give the slab law
$$
 h_n^{1/3}S_m(h_n^{-2/3}x,h_n^{-2/3}y).
$$
This proves the asserted marginal at rational times and then at real times by continuity of $P$. We proved simultaneous composition above. Any continuous field with these marginals, independent increments and composition has this law, since adjacent slabs determine every finite collection of rational cuts. The matrix identity identifies the unit marginal with the GUE edge limit. For i.i.d. vertex weights, symmetry under interchange of axes and differentiability give $d=0$ at $v=1/2$, so the diagonal conclusion follows by taking $N=2n$.
