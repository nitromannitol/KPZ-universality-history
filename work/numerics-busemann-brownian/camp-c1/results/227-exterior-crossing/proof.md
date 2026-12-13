# An exterior crossing test for arbitrary changes in the ordinary experiment

Assume **(UM1)** and the full laws on the open label interval of [226](../226-free-geometry/proof.md). Use its ordinary retained meeting, levels and exact cells. At level $j$ use $T=2^j$, $W=W_T(d)$, $A=\sqrt W$, and put $s=t-t_c$, $y=i-vt-y_c$ in cell coordinates. The ordinary lattice does not change in this result. The weights in
$$
                         -2T<s\le2T,\qquad |y|\le D W        \tag{EC1}
$$
can be changed arbitrarily to real values. All times below expressed by $s$ are relative to the cell, not to an unknown point within it. We charge arrivals, omitting the weight at the initial station.

**Theorem.** There exists a fixed $C_*>4$, depending only on the scale estimates on the compact, with the following property. For every prescribed small loss $\eta N$ we may take the fixed parameters of 226 sufficiently large, then $D$ sufficiently large with $B=C_*D$. Except with probability $O(k^{-c})$, at all free levels apart from the allowed loss, for every change in (EC1) both assertions below hold.

1. Any geodesic between endpoints in $|y|\le (D+2)W$ at any two cuts of $[-2T,2T]$ stays inside $|y|<BW$.
2. For either original terminal, every geodesic to it starting in this smaller spatial window at any cut of $[-2T,2T]$ stays inside $|y|<BW$ up to and including the cut $2T$.

Any fixed finite list of such large $D$ is allowed by taking a union with a partition of the loss budget. In particular the second assertion includes geodesics starting from a new meeting in a smaller cell. We use the freedom in 226 only to obtain bounded old positions and scores. There is no test on the new values of weights in (EC1).

## 1. Two speeds for a crossing

Use $\sigma=\pm1$. For fixed $b>0$ large, choose the tilted label $e$ by
$$
      v(e)=v+\sigma bW/(6T),\qquad e=d-\sigma P/A,\qquad
      a=b(e)-b(d)+v(e-d).
$$
In this proof $b$ as a positive number denotes distance in units of $W$, and $b(\cdot)$ with an argument always denotes the intercept function. There is no change in the parameters of the near-age band. The label exists uniquely for large $k$ by strict monotonicity and continuity, since $W/T\to0$ uniformly. For centered scores,
$$
               R_d=R_e-\sigma(P/A)\Delta y+a\Delta t .       \tag{EC2}
$$
By (UM2) in [139](../139-one-moment/proof.md), for fixed positive constants $c_0,C,\alpha_1,\beta_1$,
$$
     c_0 Pb A/(6T)\le a\le Pb A/(6T),\qquad
            c b^{\alpha_1}\le P\le C b^{\beta_1}.              \tag{EC3}
$$
For the same $b$ the values of $P$ at the two signs have bounded ratio. Indeed the velocity difference at tilt $P/A$ on either side is comparable to $m(d,P/A)$ by (UM2) centered at the midpoint of that half-interval. The integral giving $a$ includes at least half the tilt times the velocity difference at its half, comparable to the full difference. Comparison to $m(d,1/A)=W/T$ gives the two powers, and the upper ratio power at a contraction implies comparability of radii giving comparable mass. All these constants are independent of $b$ once $k$ is large for the fixed choice.

Put $w=W_{6T}(e)$, $F'=\sqrt w$. The time for height $A/P$ at $e$ is comparable to $T/(P^2 b)$ again by (UM2), so
$$
       cP^{-2} W\le w\le C P^{-2\xi}b^{1-\xi} W,\qquad
           w/(b W)\longrightarrow 0\quad(b\to\infty) .       \tag{EC4}
$$
The limit is uniform for sufficiently large $k$ after fixing $b$. These bounds follow directly by (G2). The maximum transverse displacement of a path of this velocity over $6T$ in the original moving frame is $bW$.

Take a fixed $\kappa\in(0,1/16)$ sufficiently small in terms of (EC3), chosen below. Set $C_*=100/\kappa$ and use both tilts of $b=B$ and $b=\kappa B$. The constants on bounded windows about the original center in 226 will be fixed before $B$ increases.

## 2. Tilted lower connections at variable times

We record the frequency assertion used for the longer links. At the level being tested, for either tilt at $b=B$ or $\kappa B$ we require the following. For every pair of stations $p,q$ at distance $6T$ in time, with $|s|\le 9T$ and $|y|\le 3B W$ at both endpoints, such that
$$
             |i_q-i_p-6T v(e)|\le 4,
$$
there is a connection within transverse distance $C w$ of the line through $p$ of velocity $v(e)$, with score centered at $e$ omitting both endpoint weights and adding $-D_q$ as in [222](../222-paired-lower/proof.md), of value at least
$$
                       -C(\log(2+B))^{C'} F'.                 \tag{EC5}
$$
Here $D_q$ is the last penalty of 222 and is unrelated to the observation radius $D$. The constants may depend on the loss requirements but are independent of $B$. This can be imposed simultaneously apart from the indicated small loss, at probability cost $O(k^{-c})$.

We detail why the proof of (PL11) applies with this varying tilt and constant. At a proposed center vertex take the very same time groups about the vertex as in 222 §2. For the data of a fixed $j$, all the lower tests now use the single deterministic label $e=e(j)$, hence are in the same uniform compact for large $k$. At duration $u\le 32T$ the ratio $W_u(e)/W_u(d)$ and its reciprocal are at most $C(1+B)^C$. In fact $|e-d|\le C(1+B)^C/A_u(d)$ by (EC3) and (G2). Compare the two masses at that radius using (UM2) by enlarging at each center to include both intervals. Then convert the resulting time comparison to width at the given duration by (G2). This holds uniformly on the time range $n_0\le u\le32T$ with $n_0$ as in 222, as the radii including their fixed enlargements tend to zero. In particular $A_u(e)\ge c_B k^{(1-g')/2}$ with $g'<1/3$ as there, so the pair cutoff $k^{1/3}$ is still admissible in (PL9) at a fixed sufficiently small exponent.

Take origins for the motion at velocity $v(e)$ on a transverse grid of spacing $w/8$ covering all needed parallel lines. The number of choices is at most $C(1+B)^C$ by (EC3)–(EC4) since the tilt moves the center by at most $2bW$ on either side over the stated time range. At each origin use the link tests of 222 for endpoints within a bounded multiple of $w$, at comparable durations. In particular at the dyadic blocks use the ordinary grid of **short** windows of spacing $W_{2^l}(e)/4$ relative to that origin. The sum over the short-window indices and dyadic subblocks is bounded as in 222. The probability for a given group and level of a failure with its own pair exclusion is bounded by
$$
 C(1+B)^C\exp(-c(Z_0\,2^{\alpha' |j-p'|})^\theta),
$$
where $p'$ is the time group and $0<\alpha'<\xi/4$ is fixed. We only union over the finitely many tilted labels at each $j$. Thus a threshold multiplier $Z_0=C(\log(2+B))^{C'}$ suffices uniformly in $B$ to run the exponential Markov argument of 222 with any fixed rate and fractional loss. Independence is across time groups even when the tilt depends on the tested level. The terminal grid of short end intervals costs less than any power for each fixed $B$ as before. All strips used for the connections fit the large pair-exclusion region in 222 at large $k$ since $B$ is fixed. With the pair exclusion restored as there, interpolation in the tilted frame gives (EC5) by (G2) and summation as in 222. The confinement width is a fixed multiple of $w$, independent of $Z_0$ and $B$, since it comes from (PL9) strips about the interpolated line. We did not take a union over all time cuts in the large-scale probability estimate.

Also impose (PL11) at label $d$ for a fixed window as needed below, with separation at least $T/2$ and times in $[-10T,10T]$. It gives the same internal convention with costs bounded by $C A$. This window, specified below, is independent of $B$. At the final cut $9T$ require $\omega_q\ge-k^{1/3}$ in that window. This costs the same kind of exceptions as the fixed cuts in 226 §2.

## 3. Two tests in a spatial annulus

Require on each side an ordinary path $\pi_*$ from $-2T$ through $2T$, within $C_0 W$ of $y=\sigma\kappa B W$, with
$$
                     R_d(\pi_*|_{[a',b']})\ge-C_0 A
                    \qquad(-2T\le a'\le b'\le2T).           \tag{EC6}
$$
This is a test entirely in $\kappa B W/2\le \sigma y\le 2 B W$ once $B$ is large. It can have arbitrarily small probability of failure **before** fixing $B$, taking $C_0$ sufficiently large. Indeed use (CL1) of [146](../146-confined-lower/proof.md) in a confined strip between the two rounded stations and bound the two complementary subpieces from above by (PP2) of [145](../145-power-passage/proof.md) at the initial or final end. Test for existence of the path with (EC6) in the strip itself. This allows the smaller connection window in §2 to be fixed to contain all stations within $C_0+4$ width units of the original center, as well as all positions in (FG1) with an additional four units.

For both signs of tilt with $b=B$, require on every piece in this spatial annulus during $[-2T,2T]$
$$
                             R_e\le\epsilon_0 P B A           \tag{EC7}
$$
with $\epsilon_0>0$ small and fixed independently of $B$. By (PP2), the probability of a failure tends to zero with $B$. Indeed a translated grid of $C(1+BW/w)$ initial windows in tilted coordinates covers all possible starts since $|v(e)-v|4T\le BW$ and widths at $4T,6T$ are comparable. By (EC4), $P B A/F'=P\sqrt B\sqrt{B W/w}$. Use the third power in (PP2) and sum the window probabilities. The test itself involves only sites of the annulus.

At each proposed center the annuli for different levels are disjoint in each of a fixed number of residue classes by (G2). The ratio of outer and inner radii is $4/\kappa$, independent of $B$. Shifting the level centers from the vertex to its cell centers changes the transverse positions by at most one width unit, absorbed into this disjointness for large $B$. Consequently with sufficiently small product failures both types of tests have the required frequency by exponential Markov and the union over possible vertices as in 226. Here $\kappa$ and the loss can be fixed before $C_0$ and $B$.

## 4. Comparing the scores

At a level with all the tests, take $p_-$ and $q_Y$ on the old paths at $s=-9T,9T$ respectively, for $Y=F,G$. Let $Z(\cdot)$ denote old stationary heights centered by the plane at $d$, and $p_*=Z(p_-)$. Then
$$
             |Z(q_Y)-p_*|\le C A,\qquad
     E(q_Y,Y)=Z(Y)-Z(q_Y),                                  \tag{EC8}
$$
where $E$ omits the starting weight and is centered at $d$. Indeed (FG1) puts the entire selected segment inside the large region of §1 of 226 (the time shift is at most $T/12$). The upper bound follows from its second cap and (TU2) at $d$ there. The lower bound follows by the untilted connections and fixed-cut requirement of §2. The constant is fixed before $B$.

For a site $u$ at $|s_u|\le2T$ with $|\sigma y_u-BW|\le2$, let $P_\sigma,a_\sigma$ be the parameters of (EC2) for outward velocity at $b=B$, and $P_{-\sigma},a_{-\sigma}$ their inward counterparts. We can reach $u$ in the **old** environment from $p_-$ with centered internal score (both endpoint weights omitted)
$$
       \ge -P_\sigma B A + 6T a_\sigma-\epsilon_0 P_\sigma B A .
                                                               \tag{EC9}
$$
Indeed for the last $6T$ choose the corresponding tilted link from the better of two neighboring stations near the cell's central line at time $s_u-6T$. One can choose the pair about the exact reverse tilted line from $u$, so that the rounding error is at most two. The remaining duration from $p_-$ is at least $T$ in a bounded endpoint window, and its link has the last penalty available for the join, as in 222. Use (EC2) and (EC5), dropping the last penalty at $u$. The errors $C A+C(\log(2+B))^{C'} F'+O(1)$ are at most $\epsilon_0 P_\sigma B A$ for sufficiently large $B$ by (EC3)–(EC4). Similarly there is an old connection from any such $u$ to $q_Y$, now **charging arrivals**, with score
$$
       \ge -P_{-\sigma} B A+6T a_{-\sigma}
                                    -\epsilon_0 P_{-\sigma} B A .     \tag{EC10}
$$
Use the first $6T$ for the tilted part and count the final weight explicitly using the fixed-cut bound of §2. At an intermediate join the better station among the two neighbors may be selected in the old array, since the prescribed estimates are simultaneous.

For any site $z$ of the path (EC6), there is a path in the **changed** array from $z$ to $Y$ of centered score at least
$$
                  Z(Y)-p_* - C_7 \kappa P_\sigma B A,          \tag{EC11}
$$
where $C_7$ depends only on the scale estimates, after choosing $B$ sufficiently large. Use the inward tilt at $b=\kappa B$ from $z$ for $6T$, to within $C_0+2$ width units of the central line, retaining the initial transverse offset from the nominal line of (EC6) and rounding at the join as in (EC10). Up to $2T$ the nominal signed position is at least $\kappa BW/3-C_0 W$. By (EC4) the confined width in (EC5) is $o(\kappa B W)$, so the link cannot use any changed site. The remaining portion to $q_Y$ and continuation to $Y$ lie wholly later. The magnitude of the adverse linear displacement charge is at most $C\kappa P_\sigma B A$ by the sign comparison of §1 and monotonicity in the tilt radius. Drop the favorable intercept correction, then use (EC8). The other errors are $o(P_\sigma B A)$ for fixed $\kappa$, absorbed by increasing $B$. This proves (EC11), with no assumption on the weight at $z$.

Take $z$ on (EC6) and consider a rapid outward passage from $z$ to the first station $u$ at $\sigma y\ge B W$, staying on the outer side of the path (EC6) after $z$, with both times in $[-2T,2T]$. Let $u^-$ be the predecessor of $u$ in this passage. Up to $u^-$ it has centered score at most
$$
          -(1-2\kappa)P_\sigma B A+4T a_\sigma+
                                       \epsilon_0 P_\sigma B A.       \tag{EC12}
$$
Indeed the signed distance covered is at least $(1-2\kappa) B W$ for large $B$, and all these sites are in the unchanged annulus, so (EC2) and (EC7) apply. The same upper bound at the inward tilt holds for a last station $w'$ at $\sigma y\ge BW$ followed by a return to a site of (EC6) with no earlier meeting on that return, omitting $w'$ and charging the last site. All first and last hit positions are within one lattice step transversely of the stated outer line.

By (EC3) each rapid upper bound is below the corresponding slower lower bound (EC9) or (EC10) by at least
$$
               (c_0/3-2\kappa-2\epsilon_0)P_{\pm\sigma} B A .
$$
Choose $\kappa,\epsilon_0$ sufficiently small that this coefficient exceeds $c_0/5$ and $C_7\kappa<c_0/10$. This choice precedes fixing the window constants. We may absorb bounded one-step centering terms and fixed errors $C A$ in a further arbitrarily small fraction of the saving by increasing $B$.

## 5. Two meetings or a final departure

Suppose a path being tested in the theorem reaches $\sigma y\ge B W$ by time $2T$. Its starting station is strictly on the inner side of (EC6), so before its first such hit $u$ there is a last meeting $z$ with (EC6), by the step rule. If it meets (EC6) again after that hit by the end of the considered time interval, let $z'$ be the next such meeting and $w'$ the last station beyond or on the outer line before $z'$. The whole segment between $z,z'$ lies in the unchanged graph on the exterior side.

Use (EC9) in the old array up to $u$, include its actual weight, then follow the path through $w'$, and take (EC10) to $q_F$. The centered score of this comparison is at most $Z(q_F)-p_*$. In the score of the segment $z\to z'$ the portions through $u^-$ and after $w'$ obey (EC12) and its inward version. The middle contributions in both comparisons agree up to the **one-step plane** from $u^-$ to $u$. Indeed in the old lower comparison the whole displacement to $u$ is already centered and the still unpaid weight is added without any additional plane. In the rapid comparison the step into $u$ contributes the weight minus its plane. This also holds if $u=w'$. Thus by (EC8) and the strict savings of §4 the path scores strictly less on $z\to z'$ than the lower bound in (EC6) for large $B$. This contradicts optimality. The first assertion follows, since the endpoint would be strictly on the inner side as well.

For the terminal assertion, if there is no such return by $2T$, the path remains in the unchanged region after $z$ until $2T$ and there are no changes at later times. Compare the terminal value $Z(Y)$ in the old problem with the path from $p_-$ to $u$ in (EC9), its weight at $u$ and the entire remaining path to $Y$. As before use (EC12) for the actual segment up to $u^-$ and account for the bounded one-step plane. The actual score from $z$ to $Y$ is then at most
$$
                    Z(Y)-p_*-(c_0/5)P_\sigma B A+O(1).
$$
The changed comparison (EC11) strictly exceeds this for large $B$. This is again impossible for an optimizing path. The proof allows ties and uses only a strict loss on the excluded event. $\square$
