# Two models with memory

The space and time coordinates below are integers. In both models let $K_{s,t}f$ denote the score at time $t>s$ with an initial contribution $f(i)$ at $(i,s)$. Use $K_{s,s}f=f$. Write $P(i,s;j,t)$ for the response from the value zero at $(i,s)$ and $-\infty$ elsewhere on that cut.

**Result, conditional.** For each model below suppose there are stationary heights as specified, with (CI1) of [the independence note](independence.md), and (CT1) and (CT2) of [the trajectory theorem](comparison-theorem.md). The conclusions of that theorem hold for the physical $K$. In addition, subtract $d(j-i)+b(d)(t-s)$ from $P(i,s;j,t)$ and divide by $S$. In coordinates
$$
 \left(\frac{i-vs}{W},\frac{s}{T},\frac{j-vt}{W},\frac{t}{T}\right)
$$
the four-variable field converges locally uniformly in law away from the time diagonal to the same directed landscape. Use multilinear interpolation of lattice samples. The continuous input conclusion extends at positive durations to upper semicontinuous inputs finite somewhere, with a common linear upper bound on the centered scaled profiles and convergence of their hypographs on the grid. This means the sequential upper bound and existence of a recovery sequence at every finite value. Here every site has unit mass at positive temperature.

We prove the dynamical assumptions of the trajectory theorem directly. The point-source argument uses its stationary estimates and the interval enlargement of [Section 17 of the unified draft](../../manuscript/unified/unified.tex), with the following changes for noncomposing scores. All constants below may depend on fixed compact ranges of slopes, the velocity, a fixed polynomial box exponent and the moment orders.

## 1. Undirected nearest-neighbor passage

Use $P=-D_\omega$, with $D_\omega$ the unrestricted least cost between the endpoints on $\mathbb Z^2$, for nonnegative almost surely finite i.i.d. edge costs. Set $K_{s,t}f(j)=\sup_i(f(i)+P(i,s;j,t))$. The same results hold for a stationary finite range dependent edge field with a strictly positive deterministic lower bound and all finite upper moments. Assign the edges going up and to the right from a site to the noise there.

For each slope $q$ in the given interval, require a jointly stationary coupling of the height increments with the noise such that
$$
 |H_q(P_1)-H_q(P_2)|\le D_\omega(P_1,P_2)
 \tag{CM1}
$$
for all vertices $P_1,P_2$. From every terminal require a finite path back to each earlier row such that $H_q$ increases by the cost of each edge along the backwards traversal. Call such paths **calibrated**. For each specified slope these statements hold simultaneously at all vertices and integer cuts. Comparison with the two slopes $d\pm e$ for fixed small $e>0$ and (CI1) ensure finiteness of $K$ for the required inputs. Indeed the supporting inequalities bound an offer from a far start above by a constant minus $e|i|/2$ once $S$ is large, by the sublinear centered increments. The same reasoning works for stationary inputs using slopes around the input slope. For every intermediate cut exact composition holds because every finite path crosses the cut and arbitrary concatenations are allowed. The determining edges need not lie in the time interval.

**Step 1, proved. Cheap excursions.** In the independent case the minimum of the four incident costs at a vertex has every finite moment because a calibrated edge attains an increment there. Independence then gives every finite moment for a single cost, since its tail is the fourth root of the minimum's tail. Also there is $c>0$ such that for every $k\ge1$ and any pair of vertices at maximum norm distance $m\ge1$,
$$
 \mathbb P\{D_\omega(P_1,P_2)\le c m\}\le C_k m^{-k}.
 \tag{CM2}
$$
In fact choose a fixed nonzero slope $q_*$ in the interval. For two vertices at horizontal distance $2m$ on a common row the probability of cost at most $|q_*|m$ has the stated decay by (CM1) and (CI1). Rotate and reflect an arbitrary pair to $0,(m,j)$. The events of cost at most $|q_*|m/2$ on this pair and on $(m,j),(2m,0)$ have equal probability and are positively correlated. For finite boxes this follows by conditioning successively on coordinates and using nonnegative covariance of two monotone functions of one variable, by independent duplication. Take increasing boxes and use thresholds from above if necessary. Concatenation and the horizontal bound with doubled moment exponent prove (CM2). In the dependent case (CM2) follows from the lower bound. Summation over the $O(m)$ vertices on the sphere gives, for either model, a bound $C_k m^{-k}$ on the probability that a path from a fixed vertex reaches distance $m$ at cost at most $cm$. This also implies attainment of the minimum by restricting to a finite box and removing loops.

**Step 2, proved. Overshoot at a prescribed terminal.** Uniformly for $q$ in a compact subinterval, the probability that a calibrated path from $(x,t)$ to an earlier cut ever exceeds time $t+g$ before first hitting the cut is at most $C_k g^{-k}$ for every $k$. In fact on that event some calibrated segment from $(x,t)$ returns to $(x+l,t)$ after reaching distance $g$. Its cost is
$$
 H_q(x+l,t)-H_q(x,t)
 \ \ge\ H_{q+e\,\mathrm{sgn}(l)}(x+l,t)-H_{q+e\,\mathrm{sgn}(l)}(x,t)
$$
for $l\ne0$ by (CM1), taking the two additional fields conditionally on the same noise with a fixed small $e>0$. For $|l|\ge\delta g$ this forces a centered difference of size at least $e|l|/2$. Sum (CI1) over these $l$ at order greater than $2k+4$. For $|l|<\delta g$ choose $\delta>0$ such that $\sup_q |q|\delta<c/4$. Then (CI1) and a union bound give that the cost is below $cg$ except with probability $C_k g^{-k}$. This contradicts the distance bound of Step 1 outside the same error. The proof did not use any estimate on centered increments in the time direction at large scales.

**Step 3, proved. Local comparison and independence.** Follow a calibrated path from a terminal backwards until hitting the base row or a side of the cylinder. By Step 2 it stays below the enlarged top outside probability $C_k g^{-k}$, uniformly in the duration and width, for this terminal. For $g>|v|+3$ all used edges are in the enlarged region, since each step changes the moving position by at most $1+|v|$. At the stopping point take an upper height attaining the maximum. Its inequality (CM1) on the same segment gives order at the terminal. Hence (CI2) holds with zero loss and (CI4) yields
$$
 d_{\rm TV}\left(\mathcal L(X_J,\omega_{\ge g+\lceil\rho\rceil+1}),
 \mathcal L(X_J)\otimes\mathcal L(\omega_{\ge g+\lceil\rho\rceil+1})\right)
 \le C_k|J|g^{-k}
 \tag{CM3}
$$
for the increments $X_J$ of the unscaled row on any finite set $J$ pinned at one of its sites. In particular no measurability of the row in the past is required.

**Step 4, proved. Preparing a profile on a fresh past.** Take $g=\lceil T^\eta\rceil$ with $0<\eta<1/(10(p+1))$ and $a=s+3g$. Use (CM3) to take the full half-plane starting at $a$ as common noise. Let $H$ be one conditional stationary sample of slope $q=d+\theta S/W$ and put $f=H(\cdot,s)$. Constants below are uniform for bounded $\theta$. On each fixed polynomial set of sites, for $s\le r\le a$,
$$
 |K_{s,r}f(z)-H(z,r)|\le C g^2
 \tag{CM4}
$$
outside probability $O_k(T^{-k})$ for every $k$. For the lower bound use the vertical path, bounding all relevant costs and all unit time changes of $H$ by $g$ using high moments. For the upper bound take two heights on the original noise at slopes $q\pm e$. For a start $i$ use the sign of $i-z$ and (CM1). The offer minus $f(z)$ is at most
$$
 -e|i-z|+C g+
 |Z_q(i,s)-Z_q(z,s)|+
 |Z^{\rm orig}_{q\pm e}(i,s)-Z^{\rm orig}_{q\pm e}(z,s)|+
 |Z^{\rm orig}_{q\pm e}(z,r)-Z^{\rm orig}_{q\pm e}(z,s)|.
$$
The time term is at most $C g^2$ as before. For each spatial difference the probability of exceeding $e|i-z|/3+g^2$ is bounded by $C_l(g^2+|i-z|)^{-l/2}$ by (CI1). Sum over starts and the polynomial set at sufficiently high order.

Write $P_{\ge a}$ for minus the least cost using only vertices at times at least $a$. For each $t>a$,
$$
 K_{s,t}f(j)=\sup_z\{K_{s,a}f(z)+P_{\ge a}(z,a;j,t)\},\qquad
 H(j,t)=\sup_z\{H(z,a)+P_{\ge a}(z,a;j,t)\}.
 \tag{CM5}
$$
The first equality follows from using the last visit to $a$, and the reverse inequality by concatenation. The second follows by stopping backwards at the first visit to $a$ on a calibrated path. Thus only the common half-plane occurs after the cut.

For compact scaled terminals both suprema may be restricted to $|z|\le T^3$ with probability tending to one. To see this, bound offers for the first supremum even before taking the supremum over $i$. If $|i|\ge T^2$, use (CM1) on the full path at the appropriate neighboring slope as in Step 4's spatial comparison, now relative to the terminal. Time and pin errors at sites $|j|=O(T)$ have size $o(T^2)$ with high probability by (CI1) and the triangle inequality at high orders. The spatial domination by $e|i|/2$ holds simultaneously for $|i|\ge T^2$ by the same summation. A vertical trial at the terminal position costs $o(T^2)$ uniformly. If $|i|<T^2$ and the path visits $|z|>T^3$ at $a$, the distance bound of Step 1 forces cost at least $c T^3/2$ except with vanishing probability after a polynomial union from the terminals. The possible initial height gains are $O_{\mathbb P}(T^2)$ after pinning by (CI1). For the second supremum use (CM1) at the neighboring slopes directly from the row $a$ on the sample's own noise. Apply (CM4) to (CM5). Since $g^2=o(S)$, this proves (CT6). Order and preservation of maxima are exact.

## 2. Polymers with jumps in time and internal states

Fix a finite nonempty state set $E$, $\tau\ge0$, and a set $\mathcal D\subset\mathbb Z\times\{1,2,\ldots\}$ of allowed space and time displacements. Assume $(k,1)\in\mathcal D$ for every integer $k$, or at least for the integers of a contiguous interval containing zero with $v$ in its interior. A path arriving at $(x,t)$ in state $a$ from $(x-k,t-l)$ in state $b$ receives score
$$
 A_{ab}(x,t;k,l)=-\psi(k,l)+\xi_{ab}(x,t;k,l),\qquad
 \psi(k,l)\ge c(|k|+l)^{1+\delta}-C,\qquad \delta>0,
 \tag{CM6}
$$
with $\psi$ finite on $\mathcal D$. The array of marks at each destination is the noise. Require stationarity and finite dependence range in $(x,t)$ and bounded moments of each finite order uniformly in the labels. Dependence within one array is arbitrary. This includes noise averaged over finitely many earlier and later rows and transitions depending on an internal state.

For numbers $w_i$ let $\mathcal A(w_i)$ mean $\tau\log\sum_i \exp(w_i/\tau)$ at positive $\tau$ and the supremum at $\tau=0$. Aggregate the path scores including $f$ at the initial site over all paths, using all initial and terminal states. A path must start exactly on $s$ and end exactly on $t$. For the stationary fields require finite components $F_a$ obeying
$$
 F_a(x,t)=\mathcal A_{b,(k,l)\in\mathcal D}
 \{F_b(x-k,t-l)+A_{ab}(x,t;k,l)\},\qquad
 H_q(x,t)=\mathcal A_{a\in E}F_a(x,t).
 \tag{CM7}
$$
Use stationarity of increments jointly with the noise. The moment and row hypotheses are only on the scalar $H_q$. All recursions are simultaneous at the countably many sites for a fixed slope. No assumption on independence from later forcing is imposed.

**Obstruction to composition, proved.** With one state, zero marks, $\tau=0$, $s=0,t=2$, let $\psi(0,1)=1$, $\psi(0,2)=0$, and take $\psi(k,l)=10+(|k|+l)^2$ otherwise, allowing all displacements. From a point at zero to zero the score is zero, whereas composition through time one gives $-2$. This refutes exact scalar composition for the dynamics (CM6) alone. It makes no assertion about equilibrium in the example. The proof below can use paths that skip the intermediate cut.

**Step 5, proved. Comparing the scalar heights.** By the stay step with $(k,l)=(0,1)$,
$$
 F_a(x,t)\ge H_q(x,t-1)+\min_b A_{ab}(x,t;0,1).
$$
Consequently $0\le H_q-F_a$ has all finite moments uniformly on compact slope intervals. On any fixed polynomial box in $g$ all such differences are at most $g$ outside probability $C_k g^{-k}$ for every $k$. The same applies to polynomially many sampled fields, by choosing moment orders high enough.

When $m=|k|+l$ is large,
$$
 F_b(x-k,t-l)+A_{ab}(x,t;k,l)-F_a(x,t)
 \le -c m^{1+\delta}/2
 \tag{CM8}
$$
outside probability $C_j m^{-j\delta}$ at each given destination and label, uniformly in $q$ on compact intervals. Indeed $H_q(x-k,t-l)-H_q(x,t)$ costs at most $C_j m$ in norm by (CI1), and all remaining random terms have bounded $j$-norm. Sum over $O(m)$ labels at each $m$ and the polynomial box to obtain the bound simultaneously for $m>g/(2+2|v|)$ outside probability $C_k g^{-k}$ for every $k$. This also ensures attainment in (CM7) at zero temperature.

At positive temperature divide by the terminal partition function. The exponentials of the differences on the left of (CM8), divided by $\tau$ in the exponent, are the probabilities of the backward steps. Until leaving the interior or reaching time at most $s$, the total probability of a jump with $m>g/(2+2|v|)$ is at most $C h\exp(-c_v g^{1+\delta})$. For $h\le g^A$ this is at most one half for large $g$. At zero temperature take an optimal backward sequence, which uses no such jumps. The first exit or base hit lies in the prescribed strips. On them order below a maximum of scalar fields implies order of components below the corresponding maximum with loss at most $g$ by the component bound. For each stopped path the suffix uses identical scores in every field since its destinations are in the interior. Sum the suffix weights, bounding the maximum of the upper terms by their sum. For each upper field their contribution is at most its full weight, by stopping on first exit. Aggregate over terminal states. This gives loss at most $g+\tau\log 8$ for four upper fields, also valid at zero temperature by replacing the sums by maxima. Thus (CI2) holds with $\beta=1$.

**Step 6, proved. Polynomial confinement.** For subsequent steps write $n=T$ and take $g=\lceil n^\eta\rceil$ with
$$
 0<\eta<\min(\delta,1/(20(p+1)),1/200).
 \tag{CM9}
$$
We give uniform estimates for polynomially many prescribed samples, cuts and stationary inputs, at times and terminal positions of order $O(n)$. The same estimates hold for point inputs in that range and regular deterministic inputs with the common bound of the trajectory theorem. It suffices for the upper bounds that the initial profile satisfy $f(i)\le Cg(n+|i|)$ after choosing its pin. This holds for the stationary inputs pinned in the region by (CI1) and a summation at high orders. All failures below cost $O_k(n^{-k})$ for every $k$.

Set $\delta'=\min(\delta/4,1/4)$. By moment bounds and summation over destinations and labels, all the marks at relevant times obey
$$
 |\xi_{ab}(x,t;k,l)|\le g(1+|x|+|k|+l)^{\delta'}.
$$
On $|x|,|k|+l\le n^4$ they also obey $|\xi|\le g$ by a polynomial union bound. A path has at most $C n$ steps. For total displacement sum $R=\sum(|k|+l)$ its score with input is at most
$$
 Cg(n+R)+C n g(1+n+R)^{\delta'}-c_1 R^{1+\delta}/n^\delta .
$$
The last bound uses convexity. For $R\ge n^3$ the two positive terms are at most half the magnitude of the negative term for large $n$, since $\eta<\delta$ and $\delta'\le\delta/4$. The number of paths given the terminal and $R$ is at most $\exp(CR)$ by encoding a composition of $R$ into positive pieces, then displacements, states and signs. The same bound holds with one marked cut and an extra state there. Thus the aggregate score for $R\ge n^3$ is at most $-n^{5/2}$, with a change of constant harmless in this estimate. The estimates also give finiteness at each fixed pair by summing the same bounds with almost surely finite random constants. In particular they apply to the infinite spatial input sums.

**Step 7, proved. Returning to a prescribed initial time.** On the same noise as a stationary height,
$$
 |K_{s,t}(H_q(\cdot,s))(j)-H_q(j,t)|\le C g^2
 \tag{CM10}
$$
in the boxes of Step 6 with its stated failure bounds. For the upper bound use Step 6. On the remaining paths every initial state differs from the stationary one by at most $g$ in score by Step 5. Paths starting exactly at $s$ are among the backward paths that hit that time, so their contribution with the stationary components is bounded by the full one. After pinning, the stationary values on the required compact region have size at most $n^2$ outside the same small probability by (CI1). This absorbs the discarded tails.

For the lower bound follow the stationary backwards decomposition, keeping jumps with $|k|+l\le g$. Stop on first reaching time at most $s+g$ or immediately if already there. The kept part has at least half of the full weight by (CM8), since all destinations visited before a discarded jump stay within $O(ng+n)$ of the origin. The stopping time $r$ is at least $s$. Connect the stop to the row $s$ by stay steps, ending in the specified state. Unit time changes of $H_q$ and the marks used on these paths are at most $g$ in absolute value on the polynomial set outside the stated failure bound. The cost in score is at most $C g^2$. At $r=s$ simply use the initial state. Distinct stopped sequences give distinct completed paths since the stopping rule reads backwards from the terminal. This proves (CM10) for both temperatures.

The same input can be used on a second noise agreeing only in (CT5). All paths kept by Step 6 stay within the spatial box in (CT5). Their scores can change at only the first $3g$ arrival times and by at most $2g$ per step. Apply the tail bound to both laws, without conditioning on the initial profile. This gives (CT6) with error $C g^2$ in raw units outside the same small probability. Order is exact. For a maximum of $m$ inputs the aggregate differs from the maximum of the individual aggregates by at most $\tau\log m$. This finishes the verification of the trajectory theorem.

**Step 8, proved. The one direction of composition used below.** For $s<r<t$ the inequality
$$
 K_{r,t}(K_{s,r}f)(j)
 \le \max\{K_{s,t}f(j)+C g,-n^2\}
 \tag{CM11}
$$
holds in the boxes of Step 6, with its probability bounds and bounded pins as there. Indeed apply Step 6 to the broken paths, keeping the extra state at the marked cut. For each retained concatenation replace the initial state of the second path by the final state of the first. Only one score changes, by at most $2g$, and the multiplicity is at most $|E|$ because the cut is visited exactly once. This costs at most $2g+\tau\log |E|$, before absorbing the discarded tails. The same proof works for a fixed intermediate position, or for a subset of positions, provided paths are counted once per cut. In first passage (CM11) holds with zero error by concatenation. When using centered profiles, subtract the common plane also at the intermediate cut. This changes the irrelevant floor by at most $O(n)$ on the compact region of terminals.
## 3. Point sources for both models

Use $n=T$, $S_n=S$ and $W_n=W$ in the notation of (CT4), choosing $g$ by (CM9), with the restriction involving $\delta$ omitted in first passage. Center profiles and responses by the plane $di+b(d)t$, so the centered point score is the raw point score minus the difference of planes. Fix a compact set of scaled starts and terminals with strictly positive time gaps. The following steps prove the remaining assertions conditional on [the trajectory theorem](comparison-theorem.md).

**Step 9, proved. Enlargement scales.** For $H_0=\lceil n^{1/8}\rceil\le H\le n$ define $S_H,W_H$ by (CT4) with time unit $H$. Use
$$
 U=(n/H)^{1/100},\qquad R=U W_H,\qquad
 H\Delta(u)=uR=:P_H,\quad u>0 .
$$
Since $S_H=H^{1/3+o(1)}$, $R/H\to0$ uniformly and $u$ exists tending uniformly to zero by (CT3) and convexity. On the range of large $U$,
$$
 c\sqrt U\le uS_H\le C U^2,\qquad
 \frac{P_H}{S_n}\le C(H/n)^{1/4-3/100},\qquad
 \frac{\Delta(au)}{\Delta(u)}=a^2+o(1)\quad (|a|\le2).
 \tag{CM12}
$$
Indeed iterating the doubling ratio in (CT3) gives upper and lower comparison powers $5/2$ and $3/2$ for $G$ at ratios at least one. With the bounds on $D(S)$ this gives $S_H/S_n\le C(H/n)^{1/4}$ and $W_n/W_H\le C(n/H)^{4/5}$. The equation is $\Delta(u)/G(1/S_H)=2D(S_H) U uS_H$. Convexity rules out $uS_H\le1$ for large $U$ and the comparison powers give the first bounds. The last assertion is (CT3). In particular $g^2=o(P_H)$ uniformly since $S_H\ge H^{2/7}$ for large $H$. Along doublings $R(2H)<2R(H)$ for all large $n$, by regular variation of the units.

For the estimates at time $H$ use Step 3 of the trajectory proof with exponent $p_0=9/4$ and $\lambda=G(1/S_H) S_H^{p_0}$. Its power upper bound at this radius holds up to a fixed factor by iterating $G(2r)/G(r)\le2^{p_0}$ at small $r$. The factor is absorbed in the choice of the comparison tilt in that proof. The constants are uniform since $D(S_H)$ is bounded above and away from zero. We can therefore use the oscillation bound of that step, subdividing any interval up to $10H$.

**Step 10, proved. Moving from one interval to twice its width.** Group the source starts into cells of time length $H$ and moving width $R/16$. Take the spatial center and earliest time of a cell as origin and use units $R,H,P_H$. A stationary height at raw slope $d+au$ pinned there, after centering, is within $\zeta(1+|x|)$ of $ax+a^2t$ through time ten, for each fixed $|a|\le2$ and $\zeta>0$, except with probability $C_{\zeta,k}U^{-k}$ for every $k$. Here $x,t$ are in the cell units. In fact on $|x|\le2^l$ the centered errors before division by $P_H$ have norm at most
$$
 C_k S_H\left(1+(uS_H)^{(p_0-1)/2}+2^{l/2}\sqrt U\right)
$$
by Step 9. Divide by $2^l P_H$ and sum, using (CM12) and $P_H/S_H=2UuS_H/D(S_H)$. Rounding a raw center by one site is absorbed by (CI1).

Suppose the source is above $-A$ on the interval of radius one about its moving position $x_*$ at a time $t_1$ of age one. We claim that it is above $-A-10$ on radius two at time $t_2=t_1+h$ for $1\le h\le8$ and $t_2\le10$. Here all heights are in cell units. For each target $|x-x_*|\le2$ choose $a$ from a fixed finite mesh in $[-3/2,3/2]$ with $|x+2ha|\le1/32$. This is possible since $|x_*|\le1/32$ up to vanishing rounding error. Write $e=1/64$. Use a stationary trajectory $Y$ shifted to have approximating plane $ax+a^2(t-t_1)$ and two more $V_\pm$ with planes $(a\pm e)x+(a\pm e)^2(t-t_1)-e/2$. Sample these on the actual noise, with $\zeta=e/1000$ above. The maximum of the outer two dominates $Y$ outside radius one at $t_1$ since the gain of the planes is $e(|x|-1/2)$. At the target both lose to $Y$ by at least $e/4$, since the plane differences are bounded above by
$$
 e/32+8e^2-e/2<-e/3 .
$$
At $t_1$ the trajectory $Y$ lies below the maximum of $V_\pm$ and the source raised by $A+2$. Apply $K_{t_1,t_2}$ in the corresponding raw coordinates. For all three stationary heights use equality in first passage by calibration, or (CM10) in the polymer. Use (CM11) for the source in the polymer and exact composition in first passage. The maximum costs at most $\tau\log 3$. All errors are $o(P_H)$ in raw units, so the two losing heights cannot account for the output of $Y$. Since $Y\ge -4$ at the target the claimed lower bound follows. The actual errors in (CM10) and (CM11) can be summed over the polynomial number of raw endpoints and prescribed stationary fields. The floor in (CM11) is immaterial since the raised source used in the iteration has raw offset $O(S_n)$ by (CM12) and the geometric sum below. The margin estimates for the stationary planes require only the fixed finite mesh for a cell, with arbitrary vertical shifts of each trajectory.

~~~text
   age 2H        |------------- target interval -------------|
                      \                                  /
   age  H                  |------ known interval ------|
                                moving source center
~~~

Figure 2. The target interval has twice the radius of the known interval in the same moving coordinates. The slopes are chosen separately for target sites from a fixed mesh.

**Step 11, proved. Starting from a point.** At age $H_0$ a path of $O(H_0)$ steps reaches every site within moving distance $R(H_0)$ from the source. Use a lattice staircase in first passage. In the polymer use steps of time one with the two adjacent integer displacements bracketing the required average, possible because $R(H_0)=o(H_0)$ and the assumed interval contains $v$ in its interior. Their scores after centering are at least $-C g H_0=-o(S_n)$ uniformly except with probability $O_k(n^{-k})$ for every $k$ by a polynomial union bound.

Iterate Step 10 at $H_0,2H_0,\ldots$ with the last $H\in[\varepsilon n/4,\varepsilon n/2)$ for a fixed small $\varepsilon>0$. At the last step use as terminal time the scaled grid time
$$
 b=\varepsilon\left\lceil (s/n)/\varepsilon\right\rceil+\varepsilon
$$
rounded to a raw site, where $s$ is the raw start. The duration is between $H$ and $8H$ up to rounding. One can use the same calculation with bounds $1-o(1)$ and $8+o(1)$ by the strict margins. At each scale the number of cells is at most $C(n/H)^2$ by Step 9. The total failure probability is bounded by $o(1)+C_k\varepsilon^{k/100-2}$ for $k>200$. The losses divided by $S_n$ sum to at most $o(1)+C\varepsilon^{1/4-3/100}$. The final radius in scaled spatial units exceeds $4\varepsilon$ for sufficiently small $\varepsilon$, since $W_H/W_n\ge c(H/n)^{4/5}$. Thus at $b$ the source profile is at least $-\alpha$, with $\alpha=\varepsilon^{1/8}$, on this smaller interval with the asserted high probability.

**Step 12, conditional on the ordinary trajectory limit.** Round each scaled source position to $w$ on the $\varepsilon$ grid within $\varepsilon/2$. At $b$ take a continuous input equal to $-2\alpha$ at $w$ and falling linearly to the constant floor $-J$ at distance $2\varepsilon$, with $J>1$ large. This input is below the maximum of the profile in Step 11 and the flat floor. At the final terminals (CM11) and the maximum bound therefore give the lower comparison by the output of the tent, up to $o(1)$, whenever the evolved floor loses. For each fixed mesh there are finitely many tests. In their common limiting landscape the floor loses uniformly with probability tending to one as $J$ increases, uniformly for small mesh sizes. Indeed the output of the zero profile is bounded on the compact of starts and terminals by the parabolic bound, and the tent can use its center.

For an upper bound at the preceding grid time $\varepsilon\lfloor(s/n)/\varepsilon\rfloor$ use the input equal to $4\alpha$ within $2\varepsilon$ of $w$ and falling linearly to $-J$ at distance $3\varepsilon$. Its output at the actual start is positive with arbitrarily high probability for small fixed $\varepsilon$ and large $n$. In the limiting landscape test the actual spatial position, using the uniform diagonal error $O_{\rm a.s.}(\varepsilon^{1/3}\log^2(1/\varepsilon))$ on bounded sets from [Dauvergne, Ortmann and Virág, Corollary 10.7](https://arxiv.org/pdf/1812.00309v7). This also covers duration zero by trajectory continuity. Concatenating through this particular start with (CM11) gives the desired upper bound. If the two times coincide use order directly.

In the limiting formula the two tent outputs converge uniformly to the landscape field as the floors are sent down and the active widths and time errors vanish, by the same parabolic bound and continuity away from the diagonal. More precisely first make the floor losses uniformly unlikely by choosing $J$, then take $\varepsilon$ small and finally $n$ large. For fixed $J,\varepsilon$ use joint uniform convergence in law of the finite collection of test trajectories, together with any ordinary trajectories already specified. On a representation with convergence of these finitely many trajectories the upper and lower bounds are uniformly close to the same continuous field at the lattice sites. Equivalently one may test by bounded Lipschitz functionals. Interpolation then gives the joint field limit.

**Step 13, conditional on the joint field limit.** For a singular input the lower bound follows by testing recovery sites for a countable dense subset of the finite graph. At positive temperature each such site contributes its whole exponential weight. Finite maxima converge increasingly to the landscape supremum uniformly on the terminal compact by continuity of the latter and compactness. For an upper bound on $[-R,R]$ use, for each integer $j$,
$$
 1/j+\max\{-j,\sup_{|z|\le R}(f(z)-j|x-z|)\}.
$$
This dominates the approximating inputs there eventually by the sequential upper bound. Outside add the two lines $\pm B x-BR/2$ to the maximum, with $B=4(L+1)$ and $R$ large. The maximum estimate and the ordinary trajectory theorem apply. For fixed $R$ the interior outputs decrease to the compactly restricted supremum by upper semicontinuity and parabolic confinement. As $R$ grows the outer outputs tend uniformly to $-\infty$ by constant shifts. The comparisons prove joint convergence on every compact of positive gaps.
