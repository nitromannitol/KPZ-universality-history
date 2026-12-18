# From continuous initial profiles to point sources

Use the moving coordinates and units of [Theorem 1.1 of *Stationary heights and the scale of KPZ growth*](../../manuscript/scale/scale.tex), abbreviated below to the theorem. Write $n$ for the raw time scale, $S_n$ and $W_n$ for the height and space scales, $v=-b'(d)$ and $\Pi(i,r)=di+b(d)r$. In Sections 1 and 2 compare heights after subtracting $\Pi$. In the particle argument of Section 3 we specify the raw heights. The centered evolution from raw time $a$ to $b$ is denoted by $K_{a,b}$. Thus an initial centered zero is the raw plane. Allow bounded rounding errors as in the theorem. Use sites before interpolation. Take integer time samples for processes with jumps. A location $(j,r)$ has scaled coordinates $(x,s)=((j-vr)/W_n,r/n)$.

A source at $(j,r)$ has centered height zero at its pin up to rounding. Write $X_{j,r}(i,t)$ for its centered evolution in raw units. A point mass for a logarithmic integral is normalized by its mass as specified in Section 4. Define
$$
 G_n(x,s;y,t)=S_n^{-1}X_{j,r}(i,nt),\qquad i=vnt+W_n y,\qquad t>s.
$$
For sources on the integer grid extend by interpolation in the original coordinates before changing variables. The grid can be restricted to positions where the model is defined. If some scores equal $-\infty$, convergence on a compact means also that with probability tending to one all its sampled values are finite. Locally uniform convergence includes uniform approximation of the sampled values. All laws below use the given common randomness.

**Theorem A, conditional on the theorem and its stationary bounds.** In the hypotheses of Theorem 1.1, or for the varying rates of Section 13 with the uniform estimates there, the following conclusions hold.

1. For every sufficiently small fixed $\eta>0$ take the centered initial profile $-\eta|i-j|$ with regular rounding. Then $G_n$ converges in law locally uniformly on $s<t$ to the directed landscape $\mathcal L$, jointly with all finite lists of trajectories in the theorem. The statement holds for each fixed finite list of such slopes, with the same $\mathcal L$. It holds also for all raw starts simultaneously when the maps satisfy the pathwise rules simultaneously and suprema are measurable. For the other sources of Section 1 the field conclusion holds on the sampled grid, or on all starts under the simultaneous bounds specified there.
2. In the exclusion models of Sections 12 and 13 of the manuscript take the raw initial profile $\lfloor\Pi(j,r)\rfloor+\min(i-j,0)$. In the zero range model of Section 12 take $\lfloor\Pi(j,r)\rfloor+k\min(i-j,0)$ with fixed integer $k>d$, or use the same value at and to the right of $j$, with an infinite pile at $j$ and no incoming particles. In each case the same field convergence holds, including arbitrary raw start and end times.
3. In these particle models let finitely many admissible initial profiles at fixed scaled times $s$ have rescaled heights $f_{n,s}$ converging in hypographs to upper semicontinuous $f_s:\mathbb R\to[-\infty,\infty)$, finite somewhere, with a subquadratic upper bound. Precisely, assume $\limsup_{|x|\to\infty} f_s(x)/x^2\leq0$ and
$$
 \lim_{R\to\infty}\limsup_{n\to\infty}\sup_{|x|\geq R}f_{n,s}(x)/x^2\leq0.
 \tag{FS1}
$$
No additional restriction on the zero range occupations is needed. Jointly with the fields the outputs converge locally uniformly for $t>s$ to
$$
 \sup_x\{f_s(x)+\mathcal L(x,s;y,t)\}.
 \tag{FS2}
$$
For random inputs allow joint convergence in law with the fields, with (FS1) in probability as specified in Section 4. In particular independent inputs converging jointly in law give a landscape independent of those inputs. The statement for exact maxima and logarithms of integrals is given in Section 4.

The continuous trajectory theorem, including identification by DOV and DZ, is used provisionally. The argument below also uses the full parabolic estimate of [DOV, Corollary 10.7](../../verification/papers/1812.00309v7.pdf). The proof of the extra conclusions uses no other specialized theorem. The common idea is to enlarge an interval on which the height is bounded below by testing stationary profiles of three slopes. We apply the maximum assumption at the original start, even in the last comparison with a continuous profile. In zero range the infinite pile needs a separate comparison with individual discrepancies.

## 1. Assumptions on the source

**Conditional criterion.** Write $H_0=\lceil n^{1/8}\rceil$, $\beta=1/100$ and, for $H_0\leq H\leq n$,
$$
 U=(n/H)^\beta,\qquad R(H)=U W_H.
$$
For each sample $(j,r)$ allow a delay to a time $\sigma\in[r,r+H_0]$. From $\sigma$ on require composition and order for $X$. Put $z=i-j-v(t-r)$ at raw time $t$. Use the following two assumptions uniformly over the starts in each fixed scaled compact.

1. With a common random $\delta_n=o_{\mathbb P}(1)$ and fixed $c>0$, at $\sigma$ we have
$$
 X_{j,r}(i,\sigma)\geq-\delta_n S_n\quad (|z|\leq 2R(H_0)),\qquad
 X_{j,r}(i,\sigma)\leq\delta_n S_n-c|z|\quad\text{everywhere}.
 \tag{FS3}
$$
For the upper bound it suffices to have it on a box where order at $\sigma$ implies order at the given terminals with probability tending to one.
2. The maximum estimate (1.6) of the manuscript applies to the input at $\sigma$ together with one or two deterministic regular profiles, with arbitrary deterministic shifts, uniformly per test. It suffices that, up to time $CH$ after $\sigma$ in a moving box of scaled width bounded in the $n$ units, the failure probability at tolerance $\varepsilon S_H$ be $O_{C,\varepsilon,k}(n^{-k})$ for every $k>0$, every fixed $C,\varepsilon>0$ and $H_0\leq H\leq n$. Use deterministic delays in this version. A simultaneous pathwise estimate with error $o(S_H)$ suffices also for unsampled starts, provided the bounds and comparisons hold simultaneously and suprema are measurable.

Throughout, constants may depend on the fixed model bounds, the compact, the stated moment orders and fixed tolerances. We use (1.6) also for two independent stationary inputs. The small fixed cone in part 1 is a regular test, since its raw slopes lie strictly inside the interval of tests. Here and below we use the stated uniformity over regular profiles whenever the slopes lie in that interval. With $\sigma=r$, (FS3) follows from $R(H_0)=n^{1/12+7\beta/8+o(1)}=o(S_n)$. The probability assertion follows by covering the raw box by polynomially many boxes in (1.6) and using $\alpha<1/3$, $S_H=H^{1/3+o(1)}$ and $H\geq n^{1/8}$. Thus this version only requires the original hypotheses. The second assumption is an unconditional error estimate for each source.

**Proved extensions of the tests.** For an exact maximum or $\vartheta\log\int e^{f/\vartheta}\,d\mu$ with fixed $\vartheta>0$ the maximum error is at most $\vartheta\log 3$, taking $\vartheta=0$ in the first case. For a lattice source taking value $-\infty$ off the pin it suffices to have the lower bound of (FS3) at some deterministic delay and the upper bound at the original start. Indeed Section 2 uses the upper bound only to compare a source from above. For a directed lattice path model with bounded step size, if every target in the indicated interval at delay $H_0$ is reachable by a path of at most $C H_0$ steps, then bounded lower step scores give this lower bound. The same holds for finite lower-tail moment $p>5$ in a space-time tube of volume $O(n^{5/3+o(1)})$ with uniformly bounded such moments, on replacing $1/8$ by sufficiently small $\gamma>0$ and $\beta$ by $\gamma/20$. Choose $\gamma+5/(3p)<1/3$. A union bound makes the largest negative part $o_{\mathbb P}(n^{1/3-\gamma-\varepsilon})$ for some $\varepsilon>0$. Sum along a prescribed path, including deterministic transition costs in the step scores. This only verifies the source tests, conditional on the continuous theorem.

**A sharp check for independent scores, proved.** For fixed-range dependent lower tails in this lattice example one may keep $H_0=\lceil n^{1/8}\rceil$ and use only
$$
 nW_n\sup_e\mathbb P(\omega_e^- >\varepsilon S_n)\longrightarrow0
 \qquad(\varepsilon>0),
 \tag{FS4}
$$
where $e$ ranges over the bounded number of elementary scores per site with a common law, or over a fixed finite list of laws. Indeed (FS4) implies $\sup_e\mathbb P(\omega_e^->x)\leq x^{-5+o(1)}$ by monotonicity and the scale asymptotics, taking $n=\lfloor x^{3-\delta}\rfloor$ and then $\delta\downarrow0$. All the short paths lie in a common tube containing $O(nW_n)$ scores. Its largest negative part is $o_{\mathbb P}(S_n)$ by the union bound. Put $a_n=n^{1/3-1/8-1/120}$. The probability of a pair of negative parts above $a_n$, separated by more than the dependence range but at most $C H_0$, is bounded by
$$
 C nW_n H_0^2 a_n^{-10+o(1)}=n^{-1/12+o(1)}.
$$
Off this event each short path contains only boundedly many large negative parts, assuming it uses each score at most once. The others cost $O(H_0 a_n)=o(S_n)$ in total.

For a forced independent vertex payment at each terminal and bounded remaining edge costs this condition is necessary as well. In that case one update is the vertex payment plus a maximum or fixed-temperature log sum over a nonempty bounded number of neighbors with bounded added scores. Locally uniform convergence to a continuous limit on positive durations forces the maximum absolute difference between each output and all its parents in a fixed scaled rectangle to be $o_{\mathbb P}(S_n)$ in raw units, by the modulus of continuity and bounded plane changes. The log sum differs from the maximum by a bounded amount. Thus the largest absolute payment is $o_{\mathbb P}(S_n)$ on a rectangle with at least $c nW_n$ independent sites of the same law, which implies (FS4) by the product formula. For $S_n\asymp n^{1/3}$ this is $x^5\mathbb P(\omega^->x)\to0$. This necessity argument does not apply to bypassable payments.

For a continuous positive kernel it suffices, for example, to have two-sided bounds at raw duration one of the form
$$
 -A_n-Cz^2\leq X_{j,r}(i,r+1)\leq A_n-cz^2
$$
with $A_n=o_{\mathbb P}(S_n)$ uniformly for starts in a scaled compact and all $z$, since $R(H_0)^2=o(S_n)$. A weaker upper bound with $-c|z|$ suffices. A point mass on the real line cannot in general be compared at duration zero to a continuous density.

## 2. Proof of field convergence

**Step 1, proved under the stationary estimates.** On a scale $H$ with $U$ larger than a fixed constant choose $u>0$ by
$$
 H\Delta(u)=u R(H)=P,\qquad \Delta(u)=b(d+u)-b(d)+vu.
$$
In this step put $R=R(H)$ and $B=u S_H$. Uniformly for these scales,
$$
 C^{-1}\sqrt U\leq B\leq C U^2,\qquad
 P/S_n\leq C(H/n)^{1/4-3\beta},\qquad
 \sup_{|p|\leq 2}\left|\rho(p)-p^2\right|\longrightarrow0,\qquad
 \rho(p)=\Delta(pu)/\Delta(u).
 \tag{FS5}
$$
Indeed, $\Delta(u)/u$ is continuous and tends to zero at zero, and $R/H=o(1)$ uniformly. By (1.7) of the manuscript, iterating the ratios at a factor two and using bounded ratios between consecutive doublings gives
$$
 C^{-1}w^{3/2}\leq\Delta(w/S_H)/G(1/S_H)\leq Cw^{5/2}
 \qquad (1\leq w\leq c_0 S_H)
$$
for a sufficiently small $c_0>0$. The equation becomes $\Delta(B/S_H)/G(1/S_H)=2DUB$. This gives the asserted bounds and $u=o(1)$ uniformly. The same doubling argument for $S_H$ of index $1/3$ gives $S_H/S_n\leq C(H/n)^{1/4}$. The bound on $P$ follows from $P=2BUS_H/D$. Also $R(2H)/R(H)\to2^{2/3-\beta}<2$.

Use centered heights divided by $P$, moving space divided by $R$, and time divided by $H$. Fix an origin at a raw time $a$ and a spatial point on its row. At slope $d+pu$ the stationary row pinned there has mean plane $p\xi+\rho(p)\tau$ in these units. For every $\zeta>0$ the error from this plane is at most $\zeta(1+|\xi|)$ simultaneously over all $\xi$ and $0\leq\tau\leq 10$, except with probability $C_{\zeta,k} U^{-k}$ for every $k>0$.

To check this last assertion, take an exponent $p_0\in(2,5/2)$ smaller than the exponent in the hypotheses. The upper bound in Section 2 of the manuscript holds at every large $H$ with $\lambda=G(1/S_H)S_H^{p_0}$ and a fixed extra factor, by the same doubling argument with upper exponent $p_0$. Here $\lambda\to\infty$. The absorption proof there uses only this upper bound and a positive lower bound on $\lambda$, with the fixed factor absorbed in the small tilt constant. Its box estimate therefore bounds the raw centered oscillation over $|\xi|\leq2^l$ in $L^k$, for all sufficiently large $k$, by
$$
 C_k S_H\left(1+B^{(p_0-1)/2}+2^{l/2}\sqrt U\right).
$$
Use ten adjacent time intervals if needed. Divide by $P2^l$ and sum the resulting bounds over $l\geq0$. This costs $O(U^{-1})$ in each such norm. For the varying rates in Section 13 the same argument uses their uniform estimate. Bounded rounding of spatial or temporal origins and constant shifts is absorbed by decreasing $\zeta$.

**Step 2, proved under the source tests.** Fix $H$ and take a starting time $r$, a delayed start $\sigma$ and raw times $r_1,r_2$ satisfying
$$
 r\leq\sigma\leq r_1\leq r+H,\qquad H\leq r_2-r_1\leq8H.
$$
For a deterministic deficit $A\geq0$, if the source is at least $-A$ at $r_1$ for $|z|\leq R$, then it is at least $-A-10P$ at $r_2$ for $|z|\leq2R$. In a given cell of starts of time length $H$ and moving spatial length $R/16$, this implication holds simultaneously for the sampled starts and the polynomially many choices used below, except with probability
$$
 C_k U^{-k}+O_k(n^{-k})\qquad(k>0).
 \tag{FS6}
$$
With simultaneous pathwise maximum estimates one may take all starts and observation times.

Take $a$ at the beginning of the cell and use its moving spatial center for the coordinates of Step 1, up to bounded rounding. Thus the input interval contains $|\xi|\leq3/4$ and the target is contained in $|\xi|\leq 9/4$. Write $\tau_j=(r_j-a)/H$, $\lambda=\tau_2-\tau_1$ and $\tau_0=(\sigma-a)/H$. Set $e=1/64$, $\kappa=e/10000$. Use a finite mesh of $p$ in $[-3/2,3/2]$ so that each target $\xi$ has $|\xi+2\lambda p|\leq 1/32$ for some $p$ on the mesh. The three mean planes are
$$
 Y^*(\xi,\tau)=p\xi+(\tau-\tau_1)\rho(p),\qquad
 V_\pm^*(\xi,\tau)=q_\pm\xi+(\tau-\tau_1)\rho(q_\pm)-e/2,\qquad q_\pm=p\pm e.
$$
At $\tau_1$ the two outer planes dominate the middle one by $e(|\xi|-1/2)$ in maximum. At $\tau_2$ both lie below the middle one by at least $e/4$ at the specified targets. Indeed the difference is
$$
 \pm e(\xi+2\lambda p)+\lambda e^2-e/2+o(1)
$$
by (FS5), uniformly, and $8e^2=e/8$.

Use the stationary trajectory $Y$ of slope parameter $p$ from $a$ with mean $Y^*$. For the two outer trajectories $V_\pm$ use deterministic regular inputs at $\sigma$,
$$
 V_\pm^*(\xi,\tau_0)+\kappa|\xi|.
$$
All these displays are in the units of Step 1. For each $q=q_\pm$ bound the corresponding trajectory below by a stationary trajectory started at $a$ with mean $V_\pm^*-2\kappa$. For the upper bound take the maximum of two independent initial rows at $a$ with slopes $q\pm2\kappa$ in the scaled units and the common intercept of $V_\pm^*(\cdot,0)+200\kappa$. Use (1.6) on this pair. These bounds hold from $\sigma$ onwards by comparison at $\sigma$. Indeed by Step 1 we may allow deviations of at most $\kappa(1+|\xi|)/2$ for every stationary trajectory. The two extra slopes cost at most $10\cdot 10\kappa$ in the time term by (FS5), for large $n$, and their maximum gains $2\kappa|\xi|$ in space. The common vertical shift at $a$ varies with $\tau_1$ but the random rows are reused, and a common shift does not change the maximum error. The lower and upper bounds therefore hold simultaneously, with at most $\kappa$ further error for the upper bound.

Consequently the evolved $V_\pm$ in maximum dominate $Y$ at $r_1$ for $|\xi|\geq 3/4$, and at the chosen targets at $r_2$ both are below $Y$ by at least $e/8$. On the remaining initial interval $Y\leq2$, and at those targets $Y\geq-4$ by nonnegativity of $\rho(p)$. In raw centered units we have at $r_1$
$$
 Y\leq (X+A+2P)\vee V_-\vee V_+.
$$
The right side is at most the evolution of that maximum formed at $\sigma$. By composition, order and the maximum estimate at $\sigma$ we obtain at $r_2$
$$
 Y\leq \big((X+A+2P)\vee V_-\vee V_+\big) + \kappa P,
$$
where the error is added to the entire maximum. Neither slant can realize this bound, proving the implication with room for rounding. Here $P\geq c S_H$. Use the finite list of shared stationary rows for all the starts in the cell and take a polynomial union bound only for the maximum errors. This gives (FS6). In particular no comparison conditions on the event in the premise.

**Step 3, proved under the source tests.** Fix $0<\varepsilon<1$ small. At the common grid time $b=\varepsilon\lceil s/\varepsilon\rceil+\varepsilon$, in scaled units, the source is at least $-\varepsilon^{1/8} S_n$ throughout the interval of scaled radius $4\varepsilon$ about $x$, simultaneously for all sampled starts in a compact, with probability tending to one as first $n\to\infty$ and then $\varepsilon\downarrow0$.

Choose a deterministic tolerance tending to zero for $\delta_n$ in (FS3) outside probability $o(1)$. Start with $H=H_0$, $r_1=\sigma$, $r_2=r+2H_0$. Use the implication for $H=2H_0,4H_0,\ldots$ with $r_1=r+H$ and $r_2=r+2H$. For the last scale take $H$ in $[\varepsilon n/4,\varepsilon n/2)$ and replace $r_2$ by $nb$. The gap then lies in $[H,7H]$. In discrete time use consistently rounded starts for the grid times and allow one extra raw unit at the endpoints of these inequalities, shrinking the errors in Step 2 if necessary. The interval lengths suffice by $R(2H)<2R(H)$ and regular variation, since the final $R(H)/W_n$ is at least $c\varepsilon^{2/3-\beta}$ for large $n$ at fixed $\varepsilon$.

There are at most $C(n/H)^2$ cells at scale $H$, by doubling for $W_H$ of index $2/3$. Thus the total failure probability is bounded by
$$
 o(1)+C_k\sum_H(H/n)^{\beta k-2}=o(1)+O_k(\varepsilon^{\beta k-2})
$$
for $k>2/\beta$. The accumulated loss divided by $S_n$ is at most $o(1)+C\varepsilon^{1/4-3\beta}$ by (FS5), proving the claim.

**Step 4, proved conditional on joint convergence for continuous inputs.** Work on a compact of quadruples of positive time gap. Fix a large integer $J$ and put $a_\varepsilon=\varepsilon^{1/8}$. Round $x$ to a grid point $w$ within $\varepsilon/2$. At time $a=\varepsilon\lfloor s/\varepsilon\rfloor$ use an upper input equal to $4a_\varepsilon$ for $|y-w|\leq2\varepsilon$, linearly falling to $-J$ at distance $3\varepsilon$ and constant thereafter. At $b$ use a lower input with value $-2a_\varepsilon$ at $w$, decreasing linearly on either side to $-2J-|y|$ at distance $2\varepsilon$, and equal to $-2J-|y|$ outside. Both lists are finite at fixed $\varepsilon,J$. All functions here are in the $n$ units.

The upper trajectory dominates the source at $\sigma$. Indeed on the smaller interval $|y-x|\leq\varepsilon$ its value is at least $2a_\varepsilon$ there with high probability by trajectory convergence including duration zero. In the limit take identical spatial start and end and apply [DOV, Corollary 10.7](../../verification/papers/1812.00309v7.pdf), giving loss $O_{\rm a.s.}(\varepsilon^{1/3}\log^2(1/\varepsilon))$ uniformly. On the remaining sites use (FS3), $W_n/S_n\to\infty$ and the tight global linear bound on the finite list of regular trajectories from Section 3 of the manuscript. One may use the earlier comparison at $r$ instead in the point source case. Order gives the upper bound at all terminals.

For the lower bound take the additional regular input $F(y)=-J+|y|$ at each $\sigma$. Uniformly over starts, except with probability tending to zero as $J\to\infty$, its evolution at $b$ is above $-2J-|y|$ everywhere, and at the terminal compact it is below $-J/4$. To see both bounds use shared independent stationary rows of scaled slopes $0,\pm 3$ started before the compact of sources. Their centered heights in these units differ from the corresponding spatial lines by at most $J/8+|y|/2$ over the whole time window with high probability by the envelope at the end of Section 2 of the manuscript. Use the middle row shifted by $-3J/2$ below $F$ at $\sigma$ and the maximum of the other two shifted by $-J/2$ above $F$ there. The latter pair requires a single maximum estimate at its shared earlier start. Use the global lower bound from Section 3 of the manuscript for the upper trajectories.

By Step 3 the lower input at $b$ is below the maximum of the evolved $F$ and the source. As in Step 2, compare back at $\sigma$ and use the second test with $F$. Thus the lower trajectory at the terminal is at most the maximum of the true height and $-J/4$ up to $o_{\mathbb P}(1)$ uniformly. Under the common limiting coupling the active parts of the two inputs give scores converging uniformly to $\mathcal L(x,s;y,t)$ by continuity. The two floors are negligible as $J\to\infty$ by parabolic confinement, and the lower score exceeds $-J/4$ with probability tending to one. First choose $J$ large, then $\varepsilon$ small, then $n$ large. Couple the finite comparison lists and the other requested trajectories with their joint limits and retain the inequalities by conditional sampling. The supremum of the differences from this one landscape on the sampled compact is then arbitrarily small in probability. Continuity on a slightly larger compact gives the interpolation assertion.

**Step 5, proved under the original hypotheses.** For the cones of part 1 the upper comparison already works at every raw start. For the lower comparison take a slightly steeper cone of slope magnitude $\eta'>\eta$ in the centered coordinates at the preceding integer time and nearest integer position. Choose $\eta''>\eta'$ still within the allowed slope range on both sides. On each unit spatial interval at distance $l$ from this pin the centered height through the next unit of time is at most
$$
 -\eta' l+Z,\qquad \|Z_+\|_k\leq C_k
$$
for every $k\geq1$ uniformly in the pin and interval. Indeed use the maximum of two independent stationary rows of raw slopes $d\pm\eta''$ pinned at the interval to height $-\eta'l$ in centered coordinates. The upward shift needed for this maximum to dominate the initial cone has all moments by the excess slope and the spatial supremum bound on doubled intervals. The two rows have bounded oscillation in the unit box. Use order and (1.6) at duration one, since a common shift of the two rows only shifts their maximum and its output.

Sum these bounds at thresholds $\varepsilon S_n+(\eta'-\eta)l$ over all unit intervals and the polynomial list of earlier pins. The probability tends to zero by taking $k$ large. Thus this earlier cone at the later start lies below the desired one plus $o_{\mathbb P}(S_n)$ everywhere, allowing bounded changes of the position, plane and rounding. Order propagates this lower bound. The field convergence already proved for the earlier cones with all terminal sites and times, and continuity of the limit, give the assertion for the later starts.

## 3. Particle sources

**Step 1, proved under the hypotheses of Sections 12 and 13 of the manuscript.** For exclusion use all admissible deterministic inputs. For zero range allow every fixed list with gradients bounded by a common row with independent entries of uniformly bounded exponential moments, independent of future marks. In both cases the second source test holds for these inputs. At a fixed site and time for two inputs of ordered gradients, let $E$ denote the error in evolving their maximum and $D_0$ the absolute difference of their two outputs. For every fixed $\chi>0$ and $k>0$, in a polynomial box of size $O(n^C)$,
$$
 \mathbb P\{E>0,\ D_0\geq n^\chi\}\leq C_{C,\chi,k} n^{-k}.
 \tag{FS7}
$$
All initial data used in one test may be dependent within the list. Require the entire list together with its bounding row to be independent of future marks.

Here are details of the conditional argument in Section 12. First truncate the initial occupations outside the box enlarged by a buffer of order $C'(n^C+1)$. The probability of influence from beyond that buffer is at most $(C''n^C)^l/l!$ per site at distance $l$ by counting chronological chains of attempts. Condition on the initial data, including the bounding row. For the ordered outer processes an intermediate occupation can be represented at each site by a number $u_i$ of ones among the $d_i$ discrepancies of the outer pair. Sorted initially, with zeros first, the word has the two counts of ones through a cut and zeros beyond it equal to the two height gaps above the outer outputs. This follows by telescoping differences of occupations, using equality to the two outer heights at the respective infinities. If one profile dominates everywhere then there is no error. Otherwise on the event in (FS7) the smaller count is at least one and the larger at least $n^\chi$. Thus there are at least $n^\chi$ inversions, where a one before a zero is an inversion.

One can first evolve the two outer processes by themselves and then sample the intermediate labels as follows. In exclusion, attempts that change the outer pair just transport labels in order. Adjacent discrepancy sites have empty lower and occupied upper sites on both ends, and the attempts there exchange labels at the specified directional rates without changing the outer states. In zero range a jump of both outer processes carries no discrepancy. At a jump of just the upper one the probability to carry a one is
$$
 \frac{g(l+u_i)-g(l)}{g(l+d_i)-g(l)},\qquad l=\text{lower occupancy}.
$$
Indeed the rate mark is uniform in the intervening rate interval. These constructions give the joint law by equality of transition rates for the triple. This assertion can be checked with the finite initial particles before removing the buffer. Their total jump rates are bounded, also for deterministic measurable time dependence, so iteration of the integrated rate equations gives uniqueness. In particular the conditional law uses only the paths of this pair, without conditioning on a further process or the unused marks.

For clarity, condition on an outer path with occupations at most $M$. Compare the prefix counts of ones with those from a word of probability proportional to $\theta^I$, $I$ its number of inversions with the same totals. The comparison counts dominate initially. In exclusion choose $\theta\geq A/(A+b_*)$ strictly between zero and one. The available adjacent exchanges with unchanged right rate and left rate $\theta$ times the right rate preserve this law on each bond. Shared attempts and extra left attempts preserve prefix order by the height update. In zero range choose $\theta=1-cM^{-m}$. Given the counts in successive blocks of sizes $d_i$, the word law has independent blocks with the same inversion weights. A block of size $d'$ with $u$ ones ends in a one with probability
$$
 (1-\theta^u)/(1-\theta^{d'}).
$$
Indeed the normalizer is $\prod_{j=1}^u(1-\theta^{d'-u+j})/(1-\theta^j)$ by splitting on the last letter. This probability is at most the true one at the same count, since $a_{l+j}/\theta^{j-1}$ decreases weakly. At the outer jump, resampling the comparison word given the current counts and moving the cut one place to the left preserves its marginal distribution for the new block sizes. Only the prefix ending at $i$ changes. At equality of those prefixes the actual block has at least as many ones, so a common uniform preserves domination. One needs just the comparison marginal, without conditioning the comparison law on the history of the actual labels.

The comparison probability of $I\geq u$ is bounded by
$$
 \theta^{u/2}\prod_{j\geq1}(1-\theta^{j/2})^{-1}
 \leq \exp\{C/(1-\theta)-(1-\theta)u/2\}.
$$
The numbers of later zeros at successive ones give a partition and the sorted word has weight one. Expand the logarithm and use $1/(e^x-1)\leq1/x$. At a fixed cut both relevant counts increase with the prefix count of ones. This proves the required estimate on the good outer paths with $M=C_k\log(n+2)$. For exclusion take $M=1$. For zero range bound the complement by Section 12, “Bounding the occupancies.” In detail, let $G$ have the truncated bounding increments and take an independent stationary row $B$ of density larger than the supremum of their means by one. The profile
$$
 G^*(i)=B(i)+\sup_{j\geq i}(G(j)-B(j))
$$
has increments between zero and those of $B$ and lies between $G$ and $G+C_k\log(n+2)$ except with probability $O_k(n^{-k})$. This follows by a small positive exponential moment of the increment differences, uniformly less than one, summed over lengths and starting sites of the truncated interval. The exterior increments of $G$ vanish. Height and particle order now bound occupations by stationary ones plus the height error. Use equilibrium at integer times, Poisson counts in unit intervals and the buffer for escape of the finite support. This estimates the unconditional probability of a bad outer path, which is all that was needed.

The same argument bounds $\mathbb P(E>n^\chi)$ using $I\geq n^{2\chi}$, uniformly on a polynomial space-time grid, for ordered inputs. Use a finer polynomial time mesh so the probability of two attempts at a site in a mesh interval anywhere in the box is $O_k(n^{-k})$ by the Poisson estimate. For arbitrary inputs split each into the maximum of $f(j)-\sum_{i<l\leq j} W_l$ as functions of $i$, using the common bounding increments $W_l$ and zero for an empty sum. The maximum of one group of consecutive $j$ has gradients below those of the next group, since the first is eventually flat and the second has full increments up to its first site. Merge in a balanced tree. The polynomial number of nodes and logarithmic depth cost only a polynomial union bound and a factor $O(\log n)$ in the error. Apply this also to the maximum of the inputs, whose leaves use the largest constant at each $j$. This proves the test since $\chi$ can be arbitrarily small. No conditioning on all the trees at once is used.

**Step 2, proved conditional on the continuous theorem.** The finite particle wedges in part 2 satisfy (FS3) directly and the maximum test by Step 1. In zero range we also use the raw random source $B$ pinned at zero, with stationary occupations of density $K>d$ to the left, including site zero, and zero to the right. We give the proof for a pin at the origin and translate it for each start. For this source (FS3) follows by the exponential moments, summing the negative-drift estimate on the left over all lengths and all sampled starts. On the right the centered slope is $-d$. Step 1 applies as before.

We prove that, in the same noise, the output of this last source and that of the infinite pile differ by $o_{\mathbb P}(S_n)$ uniformly on each of the sampled compacts of positive durations. Write $J(q)=-b(q)$ and $v(q)=J'(q)$. On every compact interior density interval $v>0$ and $v'<0$ are bounded away from zero in absolute value by the product calculation of Section 12. All estimates below are uniform there. The one-site laws are increasing in density by the exponential tilt, so using the same independent uniform quantiles site by site gives ordered rows.

**Step 3, proved for the stationary estimates of the manuscript.** Start from a stationary row $C$ of density $q$ and add one particle at site $j$. In the basic coupling write $Q(t)$ for the site of the single discrepancy. Uniformly for $u\geq1$,
$$
 \mathbb P\left(\sup_{0\leq t\leq u}(Q(t)-j-v(q)t)>u^{7/8}/4\right)
 \leq C_k u^{-k}\qquad(k>0).
 \tag{FS8}
$$
Use the height $C^+=C-\mathbf1_{\{i<j\}}$ for the augmented initial row. At later times the indicator uses $Q(t)$ instead of $j$. Pin $C$ at $j$ and take a stationary row $V$ of density $q-\lambda u^{-1/8}$ pinned there with the same quantiles. Choose a small fixed $\lambda>0$ so its speed differs from $v(q)$ by at most $u^{-1/8}/32$. Initially $C\leq V\vee C^+$ and the latter pair has ordered gradients. At integer times $0\leq t\leq\lceil u\rceil$ take $i=\lceil j+v(q)t+u^{7/8}/8\rceil$. The mean of $C-V$ at $(i,t)$ is at least $c u^{3/4}$ by integrating the speeds. Each centered fluctuation has norm at most $C_k\sqrt u$ by the order $\sqrt H$ estimate of Section 2 at speed zero and the row bound. Thus the outputs of $C^+$ and $V$ have gap at least $c u^{3/4}/2$ in that order except with probability $O_k(u^{-k})$, since $C^+$ differs from $C$ by at most one. By (FS7) their maximum evolves exactly at this observation except with the same failure bound. Then $C_t(i)=C^+_t(i)$, so $Q(t)\leq i$. Union over the integer times and use that $Q$ moves only right. Increase constants for bounded $u$.

**Sharper consequence, proved.** In fact for one extra particle in either model,
$$
 \mathbb P(|Q(t)-j-v(q)t|>u t^{2/3})\leq C_k u^{-k}\qquad(t,u\geq1).
$$
For exclusion condition the equilibrium row to have an empty site at $j$, an event of probability bounded below on compact interior density intervals. All joint moment and failure estimates on the equilibrium rows retain fixed constant factors after conditioning, also with varying symmetric rates.

For $u\leq C_0 t^{1/3}$ put $L=u t^{2/3}$ and replace the lower tilt in Step 3 by $q-\lambda L/t$, where $\lambda>0$ is small depending on $C_0$ and the density interval. At $i=\lfloor j+v(q)t+L\rfloor$ the mean gap before conditioning is at least $cL^2/t$ up to bounded rounding. By Section 2 of the manuscript in the quadratic case each centered fluctuation has $k$-norm at most $C_k(t^{1/3}+\sqrt L)$, following its own characteristic and using a terminal spatial correction. The ratio to the gap is $O_k(u^{-3/2})$. Use (FS7) at scale $t$ with $\chi=1/4$ as before. For the other tail take the higher tilt $q+\lambda L/t$ with the same quantiles and pin. Initially $C^+\leq(C-1)\vee V$, with ordered gradients for the comparison pair. The same estimate at $\lceil j+v(q)t-L\rceil$ gives equality of the evolved $C^+$ and $C-1$ there, forcing the extra particle to be strictly to its right. Take $C_0$ larger than twice the largest speed in absolute value plus a sufficiently large constant. Beyond this range apply the chronological chain bound for displacement $L/2$. Bounded $t,u$ are absorbed in $C_k$.

**Step 4, proved for the same estimates.** Choose fixed speeds $v(K)<w_-<w_+<v(d)$. For $u$ large, $w\in[w_-,w_+]$ and $\delta=u^{-1/8}$ let
$$
 v(q)=w+\delta,\qquad v(q')=w+7\delta/8.
$$
In the quantile coupling use stationary rows of densities $q,q'$ pinned at zero, with the same initial uniforms as $B$ on the left and with common marks. Write $C$ for the first and $C'$ for the second. Except with probability $O_k(u^{-k})$,
$$
 \nabla B_t(i)\geq\nabla C_t(i)
 \quad\text{for }u\leq t\leq 2u,\quad 1\leq i\leq(w+3\delta/4)t+2.
 \tag{FS9}
$$
To prove this, first $B\leq C'$ in heights initially and hence at all later times. At every indicated site the mean of $C'_t(i)-C_t(i)$ is at most $-c u^{3/4}$ by the speed gap and $q'-q\geq c\delta$. Use the same $\sqrt u$ estimate as in Step 3. At $m=[v(q)t]$, on the other hand, we have
$$
 B_t(m)\geq qm+b(q)t-Cu^{1/3+3\beta}
$$
except with probability $O_k(u^{-k})$. To obtain this quantitative version of the lower bound apply Steps 1 and 2 of Section 2 of this note at density $q$, with $n=\lceil u^2\rceil$ and final $H\in[u/4,u/2)$ on the doubling sequence. The initial loss at $H_0$ is at most $C u^{1/4}$ by the product row. At all steps $U\geq c u^\beta$, so (FS6) sums to $O_k(u^{-k})$ by increasing the order. The costs sum to $O(u^{1/3+3\beta})$ by $P\leq C U^3 S_H$ and $S_H\asymp H^{1/3}$ uniformly for the compact densities by the smooth positive curvature. This uses no convergence rate in the continuous theorem.

Apply these bounds at integer times and the boundedly many neighboring sites for $m$, and enlarge the spatial inequalities by a fixed constant. Unit Poisson counts then give, uniformly through the interval, $B_t(m)-C_t(m)>B_t(i)-C_t(i)$ for every indicated $i$. Initially the signed differences of the occupations have no negative entry to the left of a positive one. This persists because a single unmatched jump moves one signed difference to the right and cancels it against an opposite one at the next site if present. The buffer justifies the assertion on the line. A negative entry at $i$ would therefore give $B_t(m)-C_t(m)\leq B_t(i)-C_t(i)$, proving (FS9).

**Step 5, proved with (FS8) and (FS9).** Let $A$ be the infinite source. Its height at zero decreases by one at every rate-$g(\infty)$ mark there. On the strictly positive sites use the original updates. Set $A_t(i)=-\infty$ at $i<0$. The occupations of $A$ strictly to the right of zero dominate those of $B$ by particle order and the maximal rate at zero. Give distinct labels to the excess particles as they arrive from zero, and at every excess jump choose uniformly among the excess labels at that site. Since the heights agree sufficiently far to the right on each finite time interval,
$$
 B_t(i)-A_t(i)=\#\{\text{excess labels strictly to the right of }i\}\qquad(i\geq0).
 \tag{FS10}
$$

Ignore the labels born by time $L=\lceil n^{1/8}\rceil$. There are $O(L)$ of these except with exponentially small probability. At dyadic times $u=2^jL$, begin with $w=w_-$ and replace it after each step by $w+3u^{-1/8}/4$. For large $n$ all the speeds stay below $w_+$ since the increments sum to $O(L^{-1/8})$. If the remaining labels at age $u$ are at or to the left of $wu$, then, except with probability $O_k(u^{-k})$, they and all later births up to age $2u$ stay at or to the left of $(w+3\delta/4)t$ for $u\leq t\leq2u$. The error is for failure of this implication, without conditioning on its premise.

For the proof use (FS9) and compare each such label with an extra particle over $C$ started at $\lfloor wu\rfloor$ at time $u$. Allocate a comparison to each birth number up to $C_0 u$ for a large fixed $C_0$. The probability that more labels are needed before $2u$ is exponentially small. At a site with $l$ particles of $B$ and $m>0$ excess labels, a specified present label moves at rate
$$
 \frac{g(l+m)-g(l)}m\leq a_{l+1}.
$$
At a tie of its position with that of the comparison particle where $l\geq\nabla C(i)$, this is at most $a_{\nabla C(i)+1}$. A move of the label there excludes a base jump of $C$. Make the comparison particle follow every such move at a tie. Fill the remaining rate by thinning attempts moving neither $C$ nor the label there. This is possible because the total rate of attempts not moving $C$ is $g(\infty)-g(\nabla C(i))\geq a_{\nabla C(i)+1}$. At all other times, including before the label's birth or if the occupancy comparison fails, use the usual coupling of the extra particle with $C$. This prescription depends on the state just before the mark and the fresh uniforms there. The projected transition rates of $C$ and the extra particle are exactly their original rates in every state, so the pair has that law, by finite restriction and the chronological chain bound. In particular (FS8) applies unconditionally since $C_u$ has the product law. This comparison can be made separately for each birth number. It does not condition (FS8) on (FS9).

The extra particle moves only right, so it is ahead when a later label is born at site one. Until a first violation of the proposed position bound it stays ahead at ties by (FS9) and the coupling. By (FS8) its position at $t$ is bounded above by
$$
 wu+(w+\delta)(t-u)+u^{7/8}/4\leq(w+3\delta/4)t,\qquad u\leq t\leq2u,
$$
except with the indicated small probability. Sum over the birth numbers and then over dyadic times, increasing the moment order. This proves the implication and its iteration.

On a fixed scaled compact of positive durations every terminal lies strictly beyond $w_+$ times the age for large $n$, because $v(d)>w_+$ and $W_n=o(n)$. By (FS10) the two heights differ there by at most $O(L)$, uniformly also over the polynomial number of sampled starts by a union bound. Use an auxiliary $B$ for each start with rows independent of future marks. The argument of Section 2 used only a polynomial union for individual maximum errors, so it applies to this list. This proves the assertion for $A$.

For arbitrary raw starting times compare to the preceding integer time at the same site. Over a polynomial box every unit count is $O(\log n)$ except with probability tending to zero. Thus at the later start the difference between the two heights is $O(\log n)$ there, including the effect of rounding their pins. Use the buffer, order and constant shifts for all later terminals. For the infinite source the argument is on the half-line including its boundary clock. The same Poisson counts compare the terminal times. The coordinate displacements are $O(1/W_n)$, so the convergence to a continuous limit on a slightly larger compact proves part 2.

## 4. Initial data

**Hypographs, proved conditional on the fields and the continuous theorem.** Convergence in hypographs means the upper bound $\limsup f_n(z_n)\leq f(z)$ whenever $z_n\to z$, and recovery $f_n(z_n)\to f(z)$ along some such sequence at each finite value. For interpolation one can recover at a grid point by taking the larger adjacent value. Suppose on the spatial grid every input dominates the source at each site shifted to its own value there, up to a uniform $o(S_n)$ in raw height. Then
$$
 h_n(y,t)\geq\sup_x\{f_n(x)+G_n(x,s;y,t)\}-o(1)
$$
for the rescaled output $h_n$. In exclusion the increment constraints give the required comparison with the unit wedge. In zero range monotonicity to the right of the pin and the maximal departure rate there give the comparison with $A$ for every initial row, regardless of the occupations on the left. Exact lattice maxima satisfy the same inequality with point sources.

For a deterministic input with a common linear upper bound $L(1+|x|)$ and on a coupling giving convergence of the fields, this lower bound gives (FS2) from below, uniformly on a terminal compact. Indeed use recovery at a countable dense set of the finite graph of $f$. The finite maxima of their limiting contributions increase uniformly to (FS2) by continuity, compactness and parabolic confinement. For the upper bound use a regular profile approximating from above
$$
 \frac1j+\max\left\{-j,\ 2(L+1)|x|-j,\ \sup_z(f(z)-j|x-z|)\right\},\qquad j>2(L+1).
$$
This dominates the inputs eventually by the exterior line and the upper hypograph bound on the remaining compact. The profiles decrease to $f$ with a common linear upper bound. Approximate the Lipschitz functions from above by continuous piecewise linear functions within $1/j$ on the whole line. This is possible since the exterior line eventually dominates the supremum. Their limiting outputs converge uniformly to (FS2) by confinement and monotone convergence for the displayed approximants. Joint convergence with the countable comparisons yields the squeeze. For independent random inputs take a representation of the inputs and their bounds converging almost surely along a further subsequence and integrate the deterministic conclusion, which holds along every such convergent sequence. This proves the common linear bound case.

**Subquadratic data, proved under the hypotheses of part 2.** More generally suppose that for each fixed horizon and terminal compact there is $C<\infty$ such that initial order on $|x|\leq Cn/W_n$ implies order throughout the terminal compact, simultaneously for all inputs except with probability tending to zero. The chronological chain bound proves this in both particle models. Assume $c r^2\leq G(r)\leq C' r^2$ near zero. For random inputs the meaning of (FS1) is that for each $\delta>0$ the probability of $\sup_{|x|\geq R} f_{n,s}(x)/x^2>\delta$ tends to zero as first $n\to\infty$, then $R\to\infty$, with a limsup in $n$. This is the upper control appropriate to the space in [DZ, equation (2)](../../verification/papers/2412.13032v3.pdf).

We give the proof also for a power $1<b<2$ in place of two in (FS1), in which case we require only the original scales of the theorem. For $b=2$ use the two quadratic bounds. Keep $b$ fixed in this paragraph and use $p=2$ for $b=2$. For $b<2$ choose $p>2$ as in Step 1 of Section 2, sufficiently close to two that $p(b-1)\leq b$. Cover $R\leq|x|\leq Cn/W_n$ by dyadic shells $r\leq|x|\leq 2r$ starting at $R\geq1$. Take the regular lines
$$
 \pm \theta_r x-\theta_r r/2,\qquad \theta_r=\lambda r^{b-1}.
$$
For fixed sufficiently small $\lambda>0$ their maximum dominates the initial inputs on each shell, except with probability tending to zero in the stated order, by the growth bound with $\delta<\lambda/2^{b+1}$. For $b=2$ the unscaled slope changes $\theta_r S_n/W_n$ are at most $C''\lambda$. For $b<2$ they tend uniformly to zero.

Except with probability at most $C_k R^{-k}+o_n(1)$ for every $k>0$ each line evolves to a value at most $-\theta_r r/16$ throughout the terminal compact. Indeed compare each line to the maximum of two independent stationary rows with slopes shifted by $\pm\theta_r/4$ from that line in the $n$ units and pinned at $-\theta_r r/4$ at zero. Their maximum dominates the line everywhere except with probability $C_k r^{-k}$ by the spatial maximal bound at tolerance $\theta_r(r+|x|)/4$ on doubled intervals. At the terminals both means are at most
$$
 -\theta_r r/4+C_1\big(1+\theta_r+\theta_r^p\big)\leq-\theta_r r/8
$$
for small $\lambda$ and large $R$, since the time correction is bounded using the upper power bound from Section 2. Their centered oscillations in the terminal box, measured from their pins, have norms at most $C_k(1+\theta_r^{(p-1)/2})$ by the same box estimate. This is smaller than $\theta_r r$ by a power of $r$. Use (1.6) and sum the error probabilities. The factor $O(\log n)$ from these tests is absorbed by $n^\alpha/S_n=n^{\alpha-1/3+o(1)}$.

For the interior approximate $f$ on $[-R,R]$ by the preceding upper profiles with the supremum restricted to that interval and the exterior line removed. These decrease to $f$ restricted to the interval with value $-\infty$ outside. Take rational piecewise linear upper approximations within $1/j$, constant at infinity. For each fixed one the maximum of its rounded version with all the exterior lines is bounded at the output by the largest individual output plus $o_{\mathbb P}(1)$. Merge the deterministic list successively at the input. Its partial maxima are still regular up to bounded rounding, and each merge uses (1.6) with polynomially vanishing error in the scaled units, absorbing even $O(\log n)$ additions. This application uses only the regular tests.

For random inputs take simultaneous almost sure convergence on a representation along a further subsequence of the initial data, the field and the countable regular comparisons. For the inputs use the local Hausdorff topology of closed hypographs as in [DZ, Section 2](../../verification/papers/2412.13032v3.pdf). This is possible by the hypothesized joint convergence with the field, since every comparison in every joint limit is the indicated function of that field. Keep also the comparison inequalities on this representation and pass to a further subsequence so the vanishing merge errors hold almost surely for the countable list. On each realization one can now select the rational upper approximations for each fixed integer $R$ and $j$. For fixed $R$, outside the shell and order exceptions the output is asymptotically bounded above by the larger of the comparison and $-\lambda R^b/16$. Let $j$ increase. The limiting comparison decreases up to the vanishing approximation error to the landscape supremum restricted to $[-R,R]$ by confinement. The lower argument with recovery points is pathwise on this same representation. Let $R$ increase. The limiting unrestricted supremum is finite and continuous on every terminal compact by the strictly subquadratic upper growth and DOV's parabolic estimate. It is bounded below there by the contribution from a single finite value. Thus the exterior bound is irrelevant with probability tending to one, and the stated upper and lower comparisons prove part 3. This argument also permits dependence on future noise if joint convergence with the field is supplied.

**Positive temperature, proved conditional on field convergence and a tail comparison.** In scaled variables suppose the rescaled output is
$$
 \tau_n\log\int_{\mathbb R}\exp\{G_n(x,s;y,t)/\tau_n\}\,\mu_n(dx),\qquad \tau_n\downarrow0,
$$
with positive locally finite initial measures and the convention $\log 0=-\infty$. For fixed raw temperature $\vartheta$, use $\tau_n=\vartheta/S_n$. If $\nu_n$ is the raw initial measure before centering, take $\mu_n$ to be the pushforward of $e^{-\Pi(j,ns)/\vartheta}\nu_n(dj)$ under $j\mapsto(j-vns)/W_n$. For a raw height $h$, use $\nu_n(dj)=e^{h(j)/\vartheta}m(dj)$ with counting or reference volume $m$ included once. The kernel in $G_n$ has the plane difference between the two endpoints subtracted. A point source has measure $\delta_x$ and price zero. For general data use the following conditions with the same class of upper semicontinuous $f$ as in part 3. For each compact $F$, open $O$ and integer $j$ require
$$
 \limsup_n\tau_n\log\mu_n(F)\leq\sup_F f,\qquad
 \liminf_n\tau_n\log\mu_n(O)\geq\sup_O f,\qquad
 \tau_n\log\mu_n([j,j+1])\leq L(1+|j|).
 \tag{FS11}
$$
For localization require for every finite $B>0$ on every compact of terminals of positive duration at the indicated initial time
$$
 G_n(x,s;y,t)\leq M_n-B|x|\quad\text{for all starts }x,\qquad M_n=O_{\mathbb P}(1).
 \tag{FS12}
$$
Then the joint conclusion (FS2) holds. On a compact spatial interval bound the integral by a finite sum over closed intervals, using the upper estimate and the uniform modulus of the kernel. For a lower bound restrict to a small open interval at each finite graph point. These comparisons hold for every converging sequence of terminal points on a coupling with locally uniform convergence. Take $B>L+1$ and sum over unit intervals to bound the logarithmic tail outside radius $R$ by $M_n+C(L,B)-R$, uniformly for $\tau_n\leq1$. This proves the assertion by sending $R$ to infinity. The same proof with suprema applies to continuous-space exact maxima.

For lattice point sources, (FS12) follows by comparing with the regular input $B|x|$ at $s$. For a continuous logarithmic kernel suppose the delayed upper bound in (FS3) holds for all starts with $\delta_n$ replaced by $C_n+C|x|$, $C_n=O_{\mathbb P}(1)$. Then at $\sigma$ the source plus $B|x|$ is bounded above everywhere by $C_n+(B+C)|y|$ in the $n$ units for large $n$. Use a regular input $(B+C+3)|y|$ at $s$. Its evolution is above $(B+C)|y|-O_{\mathbb P}(1)$ throughout the short delay by comparison with stationary slopes $\pm(B+C+1)$ in the $n$ units and their linear envelopes. Order and composition now give (FS12) by continuous-input tightness. For exact maxima the same argument permits localization without convergence rates.

**Proved positive-temperature extension under finite propagation.** Suppose the point kernel vanishes before the logarithm beyond $|x|>Cn/W_n$ with probability tending to one, for the terminal compact. In the preceding range of powers $b$ the same shell lines give, uniformly in $x$,
$$
 G_n(x,s;y,t)\leq M'_n-c|x|^b,\qquad M'_n=O_{\mathbb P}(1).
$$
Indeed their prices on the shell are at least $\lambda r^b/2$ while their outputs are at most $-\lambda r^b/16$, and a line dominates a unit lattice point with its price. Use field tightness on bounded shells. Thus for lattice kernels the last bound of (FS11) can be replaced by $\tau_n\log\mu_n([j,j+1])\leq o(|j|^b)$ as $|j|\to\infty$ uniformly in $n$, by summing the resulting tails. Here assume also the corresponding subquadratic upper bound on $f$ in place of a linear bound.

**Proved obstruction.** Hypographs alone cannot replace the local lower bound in (FS11) for densities. Against Lebesgue measure use a triangular peak of height zero at zero and base width $2e^{-1/\tau_n^2}$ over a floor $-n$. Its hypographs converge to a single spike. Against the continuous kernel $-x^2$ the integral is at most $2e^{-1/\tau_n^2}+\sqrt{\pi\tau_n}e^{-n/\tau_n}$. Its scaled logarithm tends to $-\infty$. This leaves the measure convention and actual point masses unaffected.

**Proved obstruction for unrestricted initial profiles.** The hypotheses of the continuous theorem alone do not imply the hypograph conclusion on every admissible domain, even for maps preserving all maxima. Take rate-one right attempts in exclusion and declare every integer-valued profile admissible. On this larger domain use exactly the same height update at each marked site $i$,
$$
 h(i)\longleftarrow\max\{h(i-1),h(i+1)-1\}.
$$
The chronological chain bound, local order, composition, translation symmetries and exact preservation of maxima are unchanged. All stationary rows in the hypotheses stay in the ordinary exclusion states and retain the product law. Thus every hypothesis still holds.

At time zero take the floor profile $\lfloor di\rfloor-n^2$, except for a single value zero at site zero. Its scaled hypographs converge to a narrow wedge, with a common linear upper bound. With probability tending to $1/3$ the first mark among $-1,0,1$ is at zero and occurs by time $n$. This erases the only difference from the floor before either neighbor can read it. Hence on this event the output at time $n$ is the ordinary exclusion floor output, whose raw heights never increase. After centering and scaling it goes to $-\infty$ at every fixed scaled terminal. This excludes convergence even at one terminal. It leaves the usual exclusion domain, the small fixed cones and the delayed source assumptions untouched.

