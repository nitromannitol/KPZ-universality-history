# What to assume about curvature

Conditional argument for comparison and further development. I want a model theorem in which quadratic curvature and the power of the scaling are deduced. This extends B's local barrier approach to a general growth rule. The limits will satisfy the 11-page theorem.

## Hypotheses for this proposal

Consider a spatially and temporally homogeneous evolution from heights on the real line, with lattice rounding also permitted. Work in the characteristic frame at slope $d$. Let $b(q)$ be the mean growth per unit time at slope $q$ in the original frame, $v=-b'(d)$ and $\Delta(u)=b(d+u)-b(d)+vu$. On a neighborhood of zero suppose
$$
 G(r)=\max\{|\Delta(r)|,|\Delta(-r)|\}>0,\qquad
 c (r/s)^{p_-}\le G(r)/G(s)\le C (r/s)^{p_+}
 \qquad (0<s\le r\le r_0)
 \tag{SC1}
$$
for some $1<p_-\le p_+<3$. Assume $b$ continuous. One can first assume $G$ is increasing and $G(r)/r$ increasing, e.g. convex $b$. The inequalities alone allow the use of generalized inverses of continuous functions with these bounds.

1. The height evolution commutes with additive shifts, preserves order and composes. The noise in disjoint spatial strips and on successive time intervals is independent. There is comparison in moving spatial cylinders for solutions driven by the same marks there, given order on the base and in a fixed-width collar on the sides. One can replace the full space by a strip when comparing two different environments by this property. Allow bounded enlargement of the spatial strips to accommodate local interactions.
2. Starting with a fresh equilibrium input of each slope $q$ near $d$, the centered increments have mean zero, are stationary in space and time and have every fixed finite moment on a unit space-time box. Uniformly in those slopes the $L^k$ norm of a centered spatial increment is bounded by $C_k\sqrt{1+\text{distance}}$. Need a two-sided Brownian limit of positive variance rate $D$ on the initial row only for $q=d$. Need neither independence of its individual increments nor Brownian convergence uniform in $q$.
3. On input maxima of two or three profiles, the output exceeds the maximum of their separate outputs by a negligible error with the same noise. For the time estimate it suffices to control this error at one terminal for the maximum of two independent equilibrium profiles at specified slopes and deterministic levels. Assume for these tests a bound $C T^{a_0}$ on the error outside probability $C_k T^{-k}$ for every $k$, with $a_0<1/(p_++1)$. For the stability proof use convergence of the error to zero on the height scale uniformly on compact rescaled boxes for each fixed finite list of deterministic profiles and equilibrium inputs used in the comparison. Make admissibility, shift rounding and interpolation precise for each state space. In particular maxima and shifts of the test profiles should be allowed.

## Scales

Choose $S=S(T)$ and $W=W(T)$ by
$$
 T=\frac{S}{D^2G(1/S)},\qquad W=2S^2/D.
 \tag{SC2}
$$
For each large real duration take a continuous inverse when available, or a crossing giving this equality. In discrete time one may round durations with bounded error. For $T\ge H\ge T_0$, (SC1) gives
$$
 c(T/H)^{1/(1+p_+)}\le S(T)/S(H)\le C(T/H)^{1/(1+p_-)}\,.
$$
Define
$$
 R_q(T)=1+T\,G(|q-d|)/(|q-d|W(T)),\qquad R_d(T)=1.
$$
It is comparable to one for $|q-d|\le C/S$ and comparable to $T/W$ at fixed nonzero $q-d$. For $H\le T$ we have $R_q(H)\le C R_q(T)$ since $p_->1$. Extend the scales by constants at bounded durations.

## The time estimate

**Coarse estimate, proposed proof.** Write $Z_q$ for the height after subtracting $qi+b(q)t$, pinned at the initial site on the moving line. The change there over duration $T$ has $\|Z_q\|_k\le C_k\sqrt T$, uniformly for slopes in a smaller neighborhood. Indeed take separated terminals at distance $4L$ with $L=C_0 uT$, $1\le u\le T$. On each strip of radius $L$ redraw the exterior marks independently and run a fresh stationary input independent of the old one. The redraws are mutually independent. Keep every input pinned at its own center, including the original one when comparing at that terminal.

In each of the two comparisons, use two additional slopes $q\pm\delta$, with fixed small $\delta>0$, pinned below the central height by $\delta L/2$ at time zero. On the two sides of the cylinder their expected heights exceed the other central height by at least $\delta L/4$ throughout, whereas at the terminal they are below their own central height by at least $\delta L/4$, by taking $C_0$ large. For the local comparison one can instead redraw across a single cut between the two terminals and use just the one tilt towards that cut, with order initially on the half-line secured as described below. With the two-sided cylinder there is no need for an infinite initial comparison. Work with the three-input bound or obtain it by a balanced two-step comparison when available.

The norm of every relevant centered supremum in this box is at most $C_k(T+\sqrt L)$ by unit moments along the moving line and spatial bounds. To see the spatial supremum uniformly in time, subdivide the spatial and temporal ranges dyadically with mesh ratios $2^{-2j},2^{-j}$, use order $k>3$ and sum $C2^{3j/k}2^{-j}(T+\sqrt L)$. At the final unit-time cells, of spatial length $O(1+L/T^2)$, use spatial maximal bounds at the base and the maximum of the unit oscillations. If the spatial mesh reaches one first, continue with all stations and subdivide time. This gives a failure bound $C_k u^{-k/2}$ in the tilt comparisons.

The initial heights of original and copy differ inside a strip by $O_k(\sqrt L)$ in $L^k$ by spatial increments. Shift the original up by $u\sqrt T/10$ and use the maximum with both tilted inputs. This dominates the copy initially and on the sides outside error $C_k u^{-k/2}$. At the terminal the tilted offers are strictly below the original. Local comparison and approximate maximum give an upper bound on the copy by the shifted original plus a negligible error. Reverse the comparison. The original central changes at the two terminals differ in norm by $C_k\sqrt L$ from spatial increments on two rows. This bounds the difference of independent changes at level $u\sqrt T$. Above $u=T$ use the crude unit-moment bound $C_k T$, which also gives $C_k u^{-k/2}$ with the same threshold. Integration and centering give the claim at every fixed order.

**Refined estimate, proposed proof.** Take $k$ sufficiently large depending on $p_\pm$. With $M$ the largest ratio of the change norm to $S\sqrt{R_q(T)}$ up to a finite horizon and $q$ in a fixed small closed neighborhood of $d$, we claim $M\le C_k$. The norm of the oscillation on a moving box of duration $T$ and width $r W$, $r\ge1$, is at most
$$
 C_k S(M\sqrt{R_q(T)}+\sqrt r)\,.
 \tag{SC3}
$$
Use a dyadic subdivision with space and time both divided by $2^j$. There are $O(2^{2j})$ increments with norm at most the same bound times $C2^{-j/(p_++1)}$, as long as both dimensions stay above unit scale. Once a dimension reaches unit scale, hold its mesh at one and keep subdividing the other one. One may also use mesh ratios $2^{-2j},2^{-(p_++1)j}$ and finish in unit time cells as in the common growth proof. The all-order hypothesis permits extra powers in the final union bound. This argument also proves tightness of the scaled trajectories for bounded $R_q(T)$.

For a threshold $u S\sqrt{R_q}$ let $r=u R_q$ and $L=r W$. When $r\ge c_* T/W$, apply the coarse estimate of order $4k$ directly. The ratio of $\sqrt T$ to the threshold is at most $C/\sqrt u$. Otherwise choose $a>0$ with
$$
 G(a)/a=\beta L/T
$$
for a small fixed $\beta>0$. This is inside the interval for the refined estimate by choosing $c_*$ sufficiently small. Then $R_{d\pm a}=1+\beta r$, $aS\ge c r^{1/(p_+-1)}$, and for $u$ large, $|q-d|\le a/10$ and $|\Delta(q-d)|T\le a L/100$. Compare to slopes $d\pm a$, pinned below by $a L/2$. The margin at the sides and terminal is at least $a L/4$ up to bounded collar errors. By (SC3), the cost at each threshold is bounded by
$$
 C_k M^k r^{-k(1/2+1/(p_+-1))} + C_k u^{-2k}.
$$
The second term uses spatial moments of order $4k$ on the base and at the two terminals. For the random initial discrepancies use a deterministic shift by a small fraction of the threshold, as before. The maximum error is smaller than the threshold and its failure probability fits the second term because $u\le C T/W$. The exponent $1/2+1/(p_+-1)$ exceeds one. Integration above $u_0$ large and centering the independent difference gives an arbitrarily small multiple of $M^k$ on the right, which proves the claim.

## Identification of the scale

Take a subsequence of (SC2) and scale space, time, height by $W,T,S$. At bounded rescaled slopes $\theta$, take $q=d+\theta S/W$, with mean correction $T\Delta(q-d)/S$. These corrections are bounded. The equilibrium trajectories are tight on compacts by (SC3). Their fluctuations divided by $1+|x|$ vanish uniformly at infinity in probability on bounded time intervals by the all-order spatial bound and summation.

**Stability and limits.** Use B's Section 5 with $\theta$ fixed and these uniform tail bounds instead of a Brownian hypothesis at nearby slopes. To compare $f,g$ of common linear bound in a compact region, dominate $f$ by the maximum of $g$ shifted up by its deficit on a sufficiently large interval and two outer tilted profiles. Pin the outer inputs below the central one so they cover all admissible tails outside the large interval and stay below both outputs in the region. The output lower bound follows first by the same test with the central stationary profile. Thus continuity on bounded sets of linearly growing inputs, with a random larger interval which works for all comparisons in a countable family of limits. Tightness of deterministic outputs follows by conditioning the central stationary input to be close to the desired profile on that larger interval and to have a fixed linear envelope. Use the auxiliary three profiles for comparison independently of the conditioned row. Its conditioning probability is positive for fixed tolerance and interval by Brownian support. Pass composition as in B, or with rational tests from below. This step is to be combined with and checked against the detailed proof in B's proposal.

**Separation.** At a fixed pair of scaled times couple the two resampled systems to the original input on a finite compact base using the convergence at slope $d$ to Brownian increments, independent on the two sides of a cut. The coupling can be sampled independently of future marks. Redraw the marks across this cut. For the limiting tests on a finite set of sites use a second remote side to close each cylinder. At distance $r$ in units of the width for the short time, slopes $d\pm a$ in the proof above force equality in the limit except for error $C_k r^{-k}$ by (SC3). The remote side is handled by another slope on the opposite side and then sending that distance to infinity. Equivalently, proceed by cylinders covering dyadic shells of endpoints, with one edge at the common cut and the other at distance four times the shell width. The resampled systems agree in the initial heights on the appropriate half in the limit. Sum over shells. Since $W(hT)/W(T)\le C h^{2/(1+p_+)}$, this gives the 11-page separation hypothesis at exponent $\gamma=2/(1+p_+)>1/2$.

**Rigidity of the curvature, proposed proof.** The 11-page theorem gives a fixed point at some time multiplier $\kappa$ with no centering or horizontal speed if slope and height origins are correct. To include possible speed $w$ and mean $m$ at first, use the following check. Every limiting tilted input is a line of slope $\theta$ plus a sublinear random error independent of the future. Given such a profile the fixed point formula extends to it by clipping and the continuity on bounded sets of linearly growing inputs. Therefore the height at zero divided by duration $t$ tends in probability as $t\to\infty$ to
$$
 m+w\theta+\kappa\theta^2/4.
$$
Use the parabolic estimate for the reference after scaling and bound the sublinear error by $\epsilon |x|+C_\epsilon$. For the actual tilted trajectory, centered fluctuations at zero have norm at most $C_\theta (t^{1/(p_-+1)}+\sqrt t)$ for $t\ge1$ by the time bound at $tT$, so the same limit is the subsequential mean correction $c(\theta)=\lim T\Delta(\theta S/W)/S$. The bound (SC1) gives $|c(\theta)|\le C|\theta|^{p_-}$ near zero, forcing $m=w=0$. Taking both $\theta=\pm 2/D$ forces $\kappa=1$ by (SC2). It is enough to extract each additional tilt on a further subsequence.

Consequently $\Delta(r u)/G(r)\to u^2$ as $r\downarrow0$ for every fixed real $u$, by also considering sequences $S=1/r$. In particular $G$ varies regularly with index two at zero, and the two sides have the same positive leading term. No positive lower quadratic curvature, exact second derivative or predetermined time multiplier was assumed. Existence of a finite nonzero limit of $G(r)/r^2$ is a separate question. If a second derivative is available this recovers (GS1). The range of regular variation in the assumption can be tested for further weakening.
