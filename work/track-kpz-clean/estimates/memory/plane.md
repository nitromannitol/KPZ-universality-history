# A spatial test on a finite strip of undirected first passage

This is a version of [A's finite time test](../equilibrium/finite.md) using undirected distances. Time refers to the second coordinate. We allow paths to move backward and forward. The observation uses an extra short strip above the terminal line.

**Theorem, conditional.** Use the undirected model of [models.md](models.md), (CM1), calibration and (CI1). Assume at $d$ that $G$ is positive at small radii and for $1<\beta_1\le\beta_2<\infty$,
$$
 c(r/u)^{\beta_1}\le G(r)/G(u)\le C(r/u)^{\beta_2}
 \qquad(0<u\le r\le r_0).
 \tag{CP1}
$$
Use any fixed finite $\beta_3>\beta_2$ and duration $H$ nearest $m^{(1+\beta_3)/2}$ for integers $m\to\infty$. Let $g=\lceil m^{1/32}\rceil$. Write $D_*$ for the distance restricted to the closed strip $0\le t\le H+g$. Put
$$
 F(i,t)=\sup_{k\in\mathbb Z}\{dk-D_*((k,0),(i,t))\}.
$$
At observation time $H$ take the centered increment process
$$
 X_m^F(x)=F(x,H)-F(0,H)-dx,\qquad 0\le x\le 2m
$$
on integer sites, using linear interpolation. Let $X_m$ denote the centered equilibrium increments of slope $d$ on the same interval at one time. Then for some $\tau>0$ there is a coupling with
$$
 \mathbb E\|X_m^F-X_m\|_\infty\le C m^{1/2-\tau}.
 \tag{CP2}
$$
Only the stationary hypotheses stated above are used for this estimate. In particular no positive lower bound on equilibrium variance is assumed.

Consequently the stationary lower variance and prediction tests of [the trajectory theorem](comparison-theorem.md) may be replaced here by
$$
 \liminf_m \mathbb E|X_m^F(m)|/\sqrt m>0,\qquad e_m(X_m^F)\to0,
 \tag{CP3}
$$
where $e_m$ is the normalized expected uniform distance of laws under interchange of the two halves in [A's cut test](../equilibrium/periodic.md). If $e_m=O((\log m)^{-2-\epsilon})$ for some $\epsilon>0$, one may use a positive upper limit, and the variance rate and curvature conclusions of that test hold. These consequences use the transfers in [comparison.md](comparison.md) and the dependencies specified there. Stationary upper moments and (CP1) remain hypotheses.

**Step 1, proved.** The coarse estimates and convexity in the trajectory proof use any convenient finite power $p>2$. Now $v=-b'(d)$ exists since $G(r)=o(r)$. Take $S$ with $H=S/G(1/S)$, put $W=S^2$ and
$$
 \gamma=\frac{\beta_3-\beta_2}{2(1+\beta_2)},\qquad
 0<\tau<\min(1/16,\gamma/4),\qquad
 a=m^\tau/S,\qquad \sigma=\sqrt m\,m^{-\tau}.
$$
Continuity, monotonicity and (CP1) give $c m^{1/2+\gamma}\le S\le C m^{(1+\beta_3)/(2(1+\beta_1))}$. Write $\Delta(u)=b(d+u)-b(d)+vu$. Use reflected coordinates if necessary so that $\Delta(a)\ge G(a)$, always reflecting the interval under observation along with the process. With $P=H\Delta(a)$ and $L=P/a$,
$$
 c S m^{\tau\beta_1}\le P\le C S m^{\tau\beta_2},\qquad
 c W m^{\tau(\beta_1-1)}\le L\le C W m^{\tau(\beta_2-1)} .
$$
In particular $m/L\to0$. Choose a fixed $\lambda\in(0,1/4)$ so small that $2c^{-1}\lambda^{\beta_1}\le\lambda/20$. Then $H\Delta(\lambda a)\le\lambda P/20$.


**Step 2, proved.** For each stationary height of slope $q\in[d-a,d+a]$ the centered oscillation on $|z|\le30L$, $0\le t\le H+g$, where $z=i-vt$, has norm at most $C_k\sqrt L$ at each fixed order $k$. Take a fixed $p>\max(2,\beta_2)$ and coefficient $\lambda_0=C_*G(1/S) S^p$. For $|u|\le r_0$ convexity and (CP1) give $\Delta(u)\le\lambda_0\max(|u|,1/S)^p$ and $\lambda_0\to\infty$. Thus the proof of (CT8) applies up to duration $H$ with height units comparable to $S$, after a bounded number of time subdivisions to absorb $C_*$. To avoid a loss at the tilt $a$ use the bound
$$
 |\Delta(w+u)-\Delta(w)|\le C\left(G(a)|u|/a+\lambda_0 |u|^p\right)
 \quad (|w|\le a,\ |u|\le r_0/2).
 \tag{CP4}
$$
For $|u|\le a$ use the secants on $[-3a,3a]$ and (CP1). For $|u|\ge a$ use the bound at $2|u|$. Repeat the argument for (CT10) centered at $d+w$, with
$$
 R_*=1+H G(a)/(aS^2)\asymp L/W,\qquad
 R_{q'}=R_*+(S_h|q'-(d+w)|)^{p-1}
$$
for the duration $h\le H$ and $S_h\asymp S(h/H)^{1/(p+1)}$. Explicitly the extra deterministic margin in a comparison at offset $b_*$ is bounded by $C h G(a)b_*/a\le C b_* S_h^2 R_*$ since $h/H\le(h/H)^{2/(p+1)}$. The radius in that comparison is a sufficiently large multiple of $S_h^2 R_{q'}$ or larger. This absorbs the additional margin in the proof of (CT8) with uniform constants. In the coarse case $R_{q'}$ already large enough for Step 1 there, no speed estimate is used. The oscillation bound of that proof therefore gives the claimed norm $C_k S\sqrt{R_*}\le C'_k\sqrt L$. Since $P/\sqrt L=\sqrt{aP}\ge c m^{\tau(1+\beta_1)/2}$, the probability that any of finitely many such suprema exceeds $\epsilon_0 P$ is $O_k(m^{-k})$ for every fixed $\epsilon_0>0$ and every $k$.

**Step 3, proved.** Let $U,V,Y$ be stationary heights of slopes $d,d+a,d+\lambda a$ respectively on the same noise, pinned at zero. Use also two auxiliary heights of slopes $d\pm a$ pinned at zero. All can be drawn conditionally on the common environment. Work with centered values after subtracting $di+b(d)t$ from each height, including $F$. The centered $V,Y$ thus have means $az+t\Delta(a)$ and $\lambda az+t\Delta(\lambda a)$. On any fixed polynomial box of sites all edge costs are at most $g$ with failure $O_k(m^{-k})$ at every order by the moment estimate of Step 1 of [models.md](models.md).

The function $F$ is finite and attained, and before centering has differences bounded in absolute value by the edge costs inside the strip. For attainment, (CM1) at slopes $d\pm e$ for fixed $e>0$ and sublinear centered growth on the initial row exclude distant starts. Apply (CM2) to exclude paths leaving arbitrarily large boxes between fixed ends, and erase loops. For distances within the strip triangle inequalities apply. Along a maximizing path traversed backwards the uncentered $F$ increases exactly by the edge costs, for otherwise a better start or prefix improves the value at the terminal. At time zero the centered $F$ is nonnegative and at most $g^2$ throughout every fixed polynomial interval with failure $O_k(m^{-k})$. Indeed (CM1) at $d\pm e$ bounds an offer from $i+l$ to $i$ by $-e|l|$ plus a centered spatial difference of norm $C_j\sqrt{|l|}$ after subtracting $di$. Sum the resulting tail probabilities at threshold $g^2+e|l|$ over $l\ne0$ and the interval.

For every $\epsilon_0>0$, on $|z|\le 6L$ and $0\le t\le H+g$,
$$
 \sup |F|\le \epsilon_0 P
 \tag{CP5}
$$
for the centered field with failure $O_k(m^{-k})$. For $t\le H$, lower both auxiliary profiles by $12P$. Their maximum at the base dominates both the starting plane and $U$ on $|i|\ge20 L$, with the required probability. On successive doubled ranges of size $R\ge20L$ the mean margin is at least $c aR$ and spatial oscillations cost $C_j\sqrt R$ in norm. Sum using $a\sqrt L=\sqrt{aP}$. On the observed box the lowered profiles are below $-2P$ by Step 2 and $H\Delta(\pm a)\le 2P$. On the central base a shift of $\epsilon_0 P/4$ suffices to compare $U$ to the plane in either order by Step 2. Every offer for $F$ is bounded by the largest of the two lowered heights and $U+\epsilon_0 P/4$ at the terminal by (CM1). Conversely a calibrated path for $U$ stopped at time zero remains within the strip by the overshoot estimate of [models.md](models.md), simultaneously at all relevant terminals outside the stated failure. A lowered auxiliary height dominating $U$ at its start would dominate $U$ at the terminal by (CM1), a contradiction. Therefore the starting plane plus $\epsilon_0 P/4$ dominates that base value, giving $F\ge U-\epsilon_0 P/4$. Reducing $\epsilon_0$ to at most $1/10$, the bounds for $U$ prove (CP5) through $H$. For the last $g$ rows extend each site vertically at cost $O(g^2)$ by the edge bound, increasing the intermediate width to $7L$ if needed.


**Step 4, proved.** By translation use the observation interval of length $2m$ beginning at $j$ nearest $vH$, or its reflection if used in Step 1. Its points have $|z|\le2m+2$. In (CP5) and Step 2 take $\epsilon_0=\lambda/1000$. Impose also the stationary overshoot estimate at every terminal of this interval for $V,U$, with allowance $g$, and the edge bound in the enlarged moving box. All failures cost $O_k(m^{-k})$ for every $k$.

For $A=F$ or $U$, the difference $V-A$ cannot decrease by more than $12\sigma$ between two ordered terminal sites $x<y$. Suppose otherwise. Shift $V$ so that $V-A=5\sigma$ at $x$, and lower $Y$ by $\lambda P/2$. The shift on $V$ is $-P+o(P)+O(\lambda P/500)$ by the centered bounds and $m/L\to0$. With these shifts,
* $V>A$ at $x$, and $A>\max(V,Y)$ at $y$, both with margin $4\sigma$ or greater.
* On the base inside the box, $V<A$ if $z\le 3L/4$ and $Y>A$ if $z\ge 3L/4$.
* For every $0\le t\le H+g$, $V<A$ on $-6L\le z\le-4L$ and $V>A$ on $4L\le z\le6L$.

These follow by substitution, using $\lambda P/20$ for the smaller slope correction, $g/H\to0$ and $\sigma=o(P)$. Extend the two strict terminal inequalities vertically to the ceiling $H+g$. They retain strict signs since uncentered differences of any two profiles cost at most $2g^2=o(\sigma)$ along these extensions.

From $x$ follow a calibrated $V$ path backwards, and from $y$ a calibrated $A$ path. For $F$ use its maximizing path, for $U,V$ use the stationary paths. Both stay below or on the ceiling by construction and the overshoot test. Stop each on the base or on the first side of the rectangle $|z|\le5L$ it reaches. Interpolate the last edge to its intersection with the side. The uncentered $V$ increases by each cost along its own path while $A$ increases by at most that cost, and likewise for $A$ against both upper heights on the other path. Hence the first path lies in $V>A$ and the second in $A>\max(V,Y)$, including their vertical extensions. They are disjoint, since the original edges meet only at vertices and the inequalities are strict. The same holds in moving coordinates by the linear shear.

~~~text
     H+g   +------x'-----y'------+
           |      |      |       |
       H   |      x      y       |
           |                     |
           |                     |
  A exits  |                     |  V exits
           |                     |
       0   +--------------+------+
              A exits    3L/4  V exits
~~~

Figure 1. The vertical pieces are drawn in the original coordinates. The sides become vertical after the shear. The two allowed exit arcs have the reverse order from their starting points.

The first path must end on the right side or the base strictly to the right of $3L/4$. The second must end on the left side or the base strictly to the left of $3L/4$. Together with their ceiling points these are alternating pairs on the rectangle boundary, impossible for disjoint planar paths. For example erase loops, then perturb any additional boundary contacts into the interior before applying polygonal separation. The two finite compact paths have positive distance if disjoint, so these perturbations can preserve disjointness. This proves the bound on decreases. In particular no bound is required on how far an optimizer from the plane might go beyond its terminal in an unrestricted model.

**Step 5, proved.** Remove the shifts. On the good event the oscillation of $V-A$ on the observation interval is at most its signed endpoint increment plus $24\sigma$. Indeed every intermediate value lies between the left value minus $12\sigma$ and the right value plus $12\sigma$. The unconditional mean signed increment is $2ma$ since spatial translations of the uncentered plane add only constants. This assertion uses integrability, which follows for increments immediately from the horizontal edge costs along the row. Their sum bounds the oscillation of each uncentered profile in norm by $C m$. Thus Cauchy–Schwarz controls the contribution of the bad event by $O_k(m^{-k})$. Adding the bounds for $A=F,U$ after repinning at the chosen observation endpoint yields
$$
 \mathbb E\|X_m^F-X_m\|_\infty\le4ma+48\sigma+O(m^{-1})\le C m^{1/2-\tau}
$$
since $2\tau<\gamma$. Reflection and spatial translation preserve this coupling bound.

**Step 6, proved conditional on the cited transfers.** The absolute moment test now implies the corresponding lower or upper variance test by Cauchy–Schwarz. The map interchanging the two halves is 3-Lipschitz for uniform distance, so $|e_m(X_m^F)-e_m(X_m)|\le4C m^{-\tau}$ by the triangle inequality. Apply [comparison.md](comparison.md) to these stationary tests. Condition (CP1) implies the nonflat hypothesis at every $p>\max(2,\beta_2)$.


## A later observation with two one-scale bounds

**Proved variant following [A's lattice corollary](../equilibrium/lattice.md).** Instead of (CP1) suppose
$$
 c r^{p_*}\le G(r)\le C r^{1+\alpha_*},
 \qquad p_*\ge1+\alpha_*>1
$$
for all sufficiently small $r>0$. Take $\eta>(p_*-1)/\alpha_*$ and $\nu>2(p_*+\eta-1)$ and use $H=\lceil m^\nu\rceil$ and the same extra width $g=\lceil m^{1/32}\rceil$. Then (CP2) holds with right side $C m^{1/4}$, and the same consequences follow under the stated plane tests. In the undirected settings of [A's forcing argument](../equilibrium/forcing.md) one can take any $p_*>3$ for the lower estimate, conditional on that proof. The upper estimate remains an extra hypothesis.

To verify this take $a=m^{-1}$ after choosing the sign as in Step 1. Use $\theta=m^{1-\eta}$ in place of $\lambda$ and $\sigma=m^{1/4}$. With $P=H\Delta(a)$ and $L=P/a$,
$$
 L\le C H,\qquad
 H\Delta(\theta a)/(\theta P)\le C m^{p_*-1-\eta\alpha_*}\to0,\qquad
 \theta P\ge c Hm^{1-\eta-p_*}\gg\sqrt H
$$
where the last ratio grows by a power of $m$. Also $m/L=1/P=o(\theta)$ and $a^2 L=P/m$ grows by a power. Step 1 of [proposal.md](comparison-theorem.md) and spatial moments give centered deviations of norm $C_j\sqrt H$ at each fixed site in the box. A polynomial union at sufficiently high order puts every deviation below $\theta P/10^5$ with failure $O_k(m^{-k})$ at each order. Thus (CP5) with tolerance $\theta P/1000$ follows as before. Its exterior spatial estimate uses $a^2L$ growing by a power, and the extra strip costs only $O(g^2)=o(\sigma)$. All sign margins in Step 4 hold with $\theta$ in place of $\lambda$, since $m/L=o(\theta)$ and $\sigma=o(\theta P)$. Step 5 then costs $O(ma+\sigma)=O(m^{1/4})$. By (CA3) in [averaging.md](averaging.md), whenever its construction applies the assumed speed bounds may be checked on the physical growth rate from planes.

