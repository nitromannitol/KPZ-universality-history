# Comparing two evolutions at one point

This is a conditional version of Theorem 1.1 of [the common manuscript](../manuscript/unified/unified.pdf). The reduction below is proved under the stated assumptions. Both it and the common proof are unrefereed. We combine an argument for ordered increments with the construction in Section 12 of the manuscript. Here the stationary rows can have spatial dependence. Only the row at the specified slope needs a Brownian limit.

## The test

Use lattice space and keep the hypotheses of Theorem 1.1 except for (1.6) and its list of tests. Keep the existence of the deterministic regular inputs (1.5). Heights are real or integer. Write $\nabla F(i)=F(i+1)-F(i)$. Require the following.

* The evolution in common noise preserves order of increments. At any two slopes in the test interval the stationary rows can be coupled with increments in the order of their slopes.
* Profiles of at most linear growth with increments between those of two admissible rows are admissible, in the same height group. For example the allowed increments can form an interval of reals or of integers.
* Take four initial rows $P,A,B,Q$ independent of the future. Allow any joint law for which $P,Q$ have the stationary increment laws at two slopes in the test interval and
$$
 \nabla P\le \nabla A\le\nabla B\le\nabla Q.
$$
For each deterministic terminal $i$ and duration $H\ge1$, require
$$
 \left\| K_H(A\vee B)(i)-\max\{K_H A(i),K_H B(i)\}\right\|_k
 \le C_k H^{1/(p+1)},\qquad 1\le k<\infty.
 \tag{OPX1}
$$
Here $K_H=K_{0,H}$ and the constants are uniform in the laws and shifts just allowed. In continuous time assume in addition uniformly bounded moments of each order for the oscillation at one site over a unit interval for an evolution starting between such rows in increment order. A bound by counts of local rings suffices.

**Conditional conclusion.** All conclusions of Theorem 1.1 follow. Under $c r^2\le G(r)\le C r^2$ for small positive $r$ one can instead use $p=2$ and require the left side of (OPX1) to be $o(H^{1/3})$ uniformly, with bounded norms for bounded durations. We use the other hypotheses and Sections 2–11 and 14 as specified below.

## Stationary estimates

**Proved reduction.** Couple any finite ordered list of stationary rows by disintegrating the consecutive pair couplings, with the rows pinned. To include a prescribed central row, start there and extend outwards. Countably many slopes can be included by taking a limit of finite couplings. Indeed the separate laws give joint tightness on a countable product and the increment inequalities are closed. One can take all these initial samples independently of the future.

For a finite list with increments ordered throughout space, form its maximum by merging consecutive groups. Each group maximum has increments between the two extreme increments of its group, by applying both bounds on each bond. Thus every merge satisfies (OPX1) with the same two exterior rows. At a given terminal the total error is bounded by the sum of the errors of the merges. This uses order and the scalar Lipschitz bound for maximum. It involves no supremum over terminals.

In Section 2 couple the two slanted rows in increment order with the central row in each experiment. The estimates for the three rows use only the separate laws. The two independent copies remain independent since auxiliary rows are sampled conditionally on their own central rows. The comparison in a cylinder uses exactly one terminal. So does the convexity argument. The errors have the required moments there, including for the initial bound of order $\sqrt H$. This proves the estimates of Section 2 with the same choices of parameters and the modification of Section 14 in the quadratic case.

## Tightness for intermediate rows

**Proved.** Use the selected scales $S_n,W_n,T_n$ of Section 2. Write $U,V$ for stationary rows with slopes $q_-,q_+$ satisfying $|q_\pm-d|\le C_0/S_n$. Let $M$ have increments between theirs at the initial time. Evolve the three together from inputs independent of the future. At any deterministic age $a$, repin them at $i$ and work with the fresh noise over the next duration $1\le H\le T_n$. In these repinned coordinates set $j=i+vH+O(1)$ with rounding error at most two and
$$
 s=(D^2\lambda_n H)^{1/(p+1)}\le S_n,\qquad
 \mu=d(j-i)+b(d)H.
$$
Then, for all sufficiently large $n$,
$$
 \|K_H M(j)-\mu\|_k\le C_{k,C_0}s .
 \tag{OPX2}
$$
The constants here and below may depend on the fixed hypotheses.

Indeed both stationary rows have this bound by (2.2)–(2.4), including the deterministic shifts, since $H\lambda_n/s^p=s/D^2$. The upper estimate follows from $M\le U\vee V$ on the repinned base and (OPX1). For the lower estimate adjoin a stationary row $Z$ at slope $q_- -c_0/s$, ordered below $U$ in increments, conditionally on the present $U$. Choose $c_0>0$ small so the slopes remain in the interval, using the uniform lower bound on $s$. The same terminal estimate holds for $Z$.

For large $u$, with failure probability at most $C_{k,C_0}u^{-k}$ at every order, one has on the entire base
$$
 U\le (M+us)\vee(Z-\eta us).
 \tag{OPX3}
$$
On the right of the pin $U\le M$. On the left $V\le M$, and over distance $\rho us^2$ the mean difference of $U,V$ is at most $2C_0\rho us$. Choose $\rho$ so this is at most $us/4$. Farther left the mean of $Z-U$ is $c_0|i-l|/s$ at site $l$. Take $\eta=c_0\rho/4$. Over distance $R\ge1$ a centered spatial maximum has norm at most $C_k\sqrt R$ by Section 2. At the first distance this gives a tail of order $u^{-k}$ using moment $2k$, and each doubling beyond it gains a factor $2^{-k}$. This proves (OPX3), rounding both shifts upwards if necessary.

Apply (OPX1) to the two shifted rows $Z,M$ bounded in increments by $Z,V$. At the terminal the second term in (OPX3) loses to the evolved $U$ by at least $\eta us/2$ outside the same order of failure probability. The error exceeds $\eta us/4$ with probability at most $C_k u^{-k}$ since $H^{1/(p+1)}\le C s$. Thus the evolved $M$ is at least the evolved $U$ minus $C us$ there except with that tail. Integration at higher orders proves (OPX2).

Spatial changes at any age, centered at slope $d$, have norm at most $C_{k,C_0}(\sqrt l+l/S_n)$ over $l\ge1$ bonds by increment order. In particular this is $O(\sqrt l)$ on boxes of width $O(W_n)$. Together with (OPX2) this gives tightness on every compact moving box after scaling and pinning at the start. In detail use the grids in (2.5) at duration $T_n$. The maximum over the edges at level $j$ costs $C_k 2^{-j(1-(p+3)/k)}$ in scaled norm until unit time. Use the spatial estimate and, in continuous time, the unit oscillation bound in the final cells. Split longer horizons into boundedly many parts. The global linear bound through each such horizon is tight by the bound at the moving origin and spatial comparison with $U,V$ using (2.8). An initial constant tight in scaled units is harmless.

For every fixed ordered list with these bounds the error of evolving its maximum tends to zero in probability uniformly on compact boxes after scaling. Indeed the trajectories of all group maxima are tight. At each fixed positive scaled duration the scaled errors vanish by (OPX1), since $T_n/S_n^{p+1}\to0$ or by the little $o$ assumption. Use a countable dense set of terminals and continuity of all subsequential limits, including at time zero.

## Removing the order of the list

**Proved.** At each deterministic start use the common family of rows at slopes $d+\theta S_n/W_n$ for integral $\theta$ in the allowed range. Write $U,V$ for the rows at $\theta=-A,A$ for a fixed positive integer $A$. Suppose finitely many profiles $M_b$ have increments between these two rows and tight scaled initial constants. Include the rows and all inputs in a single initial sample independent of future noise. We claim the same vanishing error for their maximum $F$ even if their increments are unordered.

For any lattice point $j$ take the input
$$
 L_j(i)=F(j)+
 \begin{cases}
 V(i)-V(j),&i\le j,\\
 U(i)-U(j),&i>j.
 \end{cases}
 \tag{OPX4}
$$
Every $L_j$ lies below a whole profile $M_b$, namely one attaining $F(j)$. For $j<k$ we have $\nabla L_j\le\nabla L_k$. At the start take a finite mesh of scaled spacing at most $\delta$ on $[-J,J]$, rounded to sites. The maximum of (OPX4) is within any fixed scaled tolerance $\epsilon$ of $F$ there with arbitrarily high probability by taking $\delta$ small at fixed $J$. Indeed it suffices to bound the spatial moduli of $F,U,V$, tight by the spatial estimates. Endpoints can be rounded outwards.

For precision first fix a compact output box and a probability tolerance. Choose $L$ so that the scaled $F$ has absolute value at most $L(1+|x|)$ initially outside this tolerance. Take an integer $B>10(L+A+1)$. Include the rows of scaled slopes $\pm B$ in the common family. Pin these at zero in scaled coordinates and lower both by $BJ/2$. With arbitrarily high probability, for sufficiently large fixed $J$, their maximum dominates $F$ outside $[-J,J]$ and both their outputs stay below the maximum of the outputs from the $M_b$ in the specified box. This follows from (2.8) with error $m+|x|$ and tightness of the latter outputs. All shifts here may incur bounded raw rounding.

The two slanted profiles go first and last in the ordered list of (OPX4). Add $\epsilon$ in scaled height to the whole list and apply order and the compact maximum estimate for this fixed list. We get an upper bound for the evolution of $F$ by the maximum of the evolved $M_b$ plus $\epsilon+o_{\mathbb P}(1)$ in scaled units on the good events. The lower bound is order. Let the probability tolerance and $\epsilon$ tend to zero. In particular no mesh has to be refined at a rate depending on $n$.

## Approximating a regular input

**Proved.** Fix a regular test (1.5) with piecewise linear $f$ of Lipschitz constant $K$. Write $g(i)$ for its rounded raw height, using scale $S_n$. With the same $U,V$ and $A>K+1$ take
$$
 g_A^+(i)=\sup_{j\in\mathbb Z}
 \left\{g(j)+
 \begin{cases}
 V(i)-V(j),&i\le j,\\
 U(i)-U(j),&i>j
 \end{cases}\right\}.
 \tag{OPX5}
$$
For $g_A^-$ take the infimum and interchange $U,V$. These extrema are finite by the strict slope gaps and sublinear centered rows, which follow from summing spatial bounds over doubled intervals. The new inputs have increments between those of $U,V$ and at most linear growth. They bracket $g$ by $j=i$.

After scaling and subtracting the plane, both inputs approximate $f$ in the weighted uniform norm with weight $(1+|x|)^{-1}$ in probability as $n\to\infty$ followed by $A\to\infty$. Indeed with $x_i$ the scaled coordinate of site $i$, the error before weighting is bounded by a vanishing rounding term plus
$$
 \max_{Y}\ \sup_j\{|Y(x_i)-Y(x_j)|-(A-K)|x_i-x_j|\},
 \tag{OPX6}
$$
where $Y$ ranges over the centered and scaled $U,V$. These fields are uniformly tight on compacts and satisfy $|Y(x)|\le m+\epsilon|x|$ with high probability for $m$ large, uniformly over the slopes, by the initial spatial estimate of Section 2. Thus (OPX6) is bounded by $2m+2\epsilon|x_i|$ on this event. This suffices for large $|x_i|$. On the remaining compact it restricts the supremum to distances tending to zero as $A$ increases, so the common modulus bound applies. Interpolation has the same conclusion. For fixed $A$ this argument also gives tight linear bounds on the initial inputs and tight constants at zero.

## Passage to the common proof

**Proved reduction.** Take all the regular tests from the countable family of Section 3 and their two brackets for all large integral $A$. Include all pairwise maxima of brackets and the stationary family. Every finite sublist is covered by the preceding argument at some fixed $A$. Take joint limits on a subsequence, keeping the initial weighted errors in the coupling. For fixed $A$ the starting brackets converge also in the weighted norm along subsequences. Indeed outside large compacts (OPX6) divided by $1+|x_i|$ is small by the same argument with $\epsilon$ arbitrarily small. For the stationary rows use the centered spatial estimate.

Apply the exterior comparison (3.1)–(3.2) to this family using the three common rows of scaled slopes $0,\pm100(L+1)$ for each integer $L$. The maximum estimate just proved applies to the unordered lists including these three rows even when the brackets use a much larger $A$. All shifts on the base are independent of the future. The sole exceptional event remaining in the limit concerns the envelopes of the three common rows. More explicitly, impose the inequalities first for finite lists, with a strict margin for membership in the linear bound and with shifts rounded upwards. In an almost sure coupling pass along a further subsequence on which all countably many compact errors tend to zero. The envelope constants can be included in the coupling by (2.8). Increase $L$ by one for the strict margin. Thus for each $L$ the same finite random $m$ works simultaneously for every pair with that bound and every integral radius $R$. It has the moment bounds of (3.1). This gives the same continuity and common output bounds as in Section 3.

For each regular test let $A$ tend to infinity on a further sequence along which the two limiting brackets both converge almost surely to $f$ in weighted norm, using (OPX6) and a diagonal choice. Their bounds are eventually common. By (3.2) their limiting outputs approach the same trajectory locally uniformly, and bracketing by order identifies the trajectory from the microscopic deterministic test with that limit. To formalize this last step one can keep the conditional law of the microscopic deterministic outputs on the coupling. For each compact the upper and lower inequalities hold for all countably many fixed brackets, so their local distance to the specified trajectory tends to zero almost surely. The global linear bound for the microscopic output is tight already by any fixed pair of brackets. The maximum identity for the deterministic limiting family follows by taking maxima of two upper brackets, whose initial maxima converge to the maximum of the two tests, and using (3.2) with brackets of that test. Constants and order pass by microscopic comparison.

We now have precisely the deterministic family required in Section 3, including the moment bound for the flat output by comparison with the three rows. The limiting maps are measurable from the limits for deterministic inputs, so they retain independence on disjoint intervals and from inputs prepared independently of those intervals. The extension by continuity on common linear bounds, the bracketing of arbitrary converging data by deterministic tests and composition are as in Section 3. The argument for reducing $p$ in the manuscript uses only these properties and the stationary estimates, and (OPX1) remains true for a smaller $p$.

Finally, for separation in Section 11 first couple the three central initial rows there. Attach each pair of auxiliary slanted rows conditionally on its central row in increment order. The coupled copies and all marginal estimates are unchanged. For each fixed doubled interval the comparison uses a fixed list in increment order with slopes within $O(1/S_n)$ of $d$ at every fixed positive scaled duration. Its maximum error vanishes on that interval by (OPX2) and the ordered comparison. Sum the unchanged failure bounds, first over finitely many intervals and then by exhaustion. This gives the required separation after the reduction to $p<3$. The remainder of Section 11 gives the stated conclusion.

This argument reduces the extent of the comparison in space and the number of inputs. It requires order of increments and comparison for a class of random initial pairs. The original test (1.6) remains useful for models without those order properties.
