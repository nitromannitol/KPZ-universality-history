# Stationary heights with memory

Let $H_q$ be a real height on $\mathbb Z^2$, defined up to a constant, with stationary increments of mean $qx+b(q)t$ at displacement $(x,t)$. The microscopic object need only be a family of these fields with the forcing $\omega$. In particular no map on scalar initial profiles is needed to state the hypotheses on equilibrium. We give a separate test for a physical preparation.

Fix $d$ in the interior of the interval of slopes and put
$$
 G(r)=\tfrac12\{b(d+r)+b(d-r)\}-b(d),\qquad
 X(x)=H_d(x,0)-H_d(0,0)-dx,\qquad
 D(S)=S^{-2}\operatorname{Var} X(S^2).
$$
Interpolate linearly. The structural assumption is [comparison in an enlarged cylinder](independence.md), (CI2). The height at the top can be compared when the forcing agrees near the cylinder and one orders the heights near the initial and lateral boundaries. Both the distance required and the error can grow as arbitrarily small powers of the size of the cylinder. One field can be compared with the maximum of at most four others. The following picture shows the comparison at velocity zero.

~~~text
    t+h+g    +---------------------------+
             |   |                   |   |
    t+h      |   |  terminal sites   |   |
             | : |                   | : |
             | : |                   | : |
    t        |===+===================+===|
    t-g      +---------------------------+
                left               right
~~~

Figure 1. The noise agrees throughout the outer rectangle. Order is imposed in the bottom strip and in strips on both sides of each vertical line, including above the terminals.

**Theorem, conditional.** Assume (CI1), (CI2) of [the independence note](independence.md), including stationarity of the noise jointly with each height's increments and finite range dependence of the noise. Finiteness of $b$ suffices in place of its local boundedness. Suppose
$$
 \limsup_{r\downarrow0}G(r)/r^p=\infty
 \quad\text{for some finite }p>2,\qquad
 \liminf_{S\to\infty}D(S)>0.
 \tag{CT1}
$$
Assume either the Brownian row limit of [Section 1](../../manuscript/unified/unified.tex) at $d$, or its first moment test (20.1), explicitly
$$
 \lim_{m\to\infty}\mathbb E\,\frac{X(mu)}{\sqrt m}
 \Phi\left(\frac{X(mx_1)}{\sqrt m},\ldots,\frac{X(mx_j)}{\sqrt m}\right)=0
 \tag{CT2}
$$
for every $u>0$, positive integer $j$, all $x_i\le0$ and every bounded continuous $\Phi$.

Then $b$ is convex near $d$, $v=-b'(d)$ exists, $D(S)$ is slowly varying, and
$$
 \frac{b(d+rz)-b(d)+vrz}{G(r)}\ \longrightarrow\ z^2
 \quad\text{locally uniformly in }z.
 \tag{CT3}
$$
Use units
$$
 T=\frac{S}{D(S)^2G(1/S)},\qquad W=\frac{2S^2}{D(S)},\qquad
 x=\frac{i-vt}{W},\qquad u=\frac{t}{T}.
 \tag{CT4}
$$
For each large $T$ use a solution with $S\to\infty$. If $D(S)\to D>0$ one can use $D$ throughout. Pin $H_d$ at the origin. Subtract $di+b(d)t$ and divide by $S$. The centered trajectory from time zero converges in law locally uniformly for $u\ge0$ to the evolution from two-sided Brownian motion of variance rate two by an independent directed landscape.

**Test for actual preparations, conditional.** Suppose further that a response $K_{s,t}$ is given for $t\ge s$, with identity at zero duration. It preserves order and commutes with constants. It takes the maximum of up to four inputs to within a fixed error of the maximum of the outputs. It suffices to require these properties for the inputs and comparisons used below. No composition or measurability in the intervening noise is assumed. Let $\beta$ be the exponent in (CI2), choose a sufficiently small $\eta>0$ with $\eta\beta<1/(p+1)$, and put $g=\lceil T^\eta\rceil$. Use time origins $s$ rounded from fixed scaled times. For each fixed scaled slope $\theta$, take $q=d+\theta S/W$. Given one noise, draw $H_q$ by conditioning its own noise to agree with this noise on
$$
 s+3g\le t\le s+T^4,\qquad |i-vs|\le T^4.
 \tag{CT5}
$$
The rest of the sample is conditionally independent of the original experiment given this restriction. The box can be enlarged by a fixed power. For (CI4) or its bounded loss variant it may be the full future half-plane starting at $s+3g$. Require on each compact set of scaled coordinates $u\ge s/T$,
$$
 \sup_{i,t} S^{-1}\big|K_{s,t}\big(H_q(\cdot,s)\big)(i)-H_q(i,t)\big|
 \ \longrightarrow\ 0\quad\text{in probability}.
 \tag{CT6}
$$
Use the response on the original noise. The test is made one profile at a time. In this formulation it suffices to check (CT6) at the units (CT4) after (CT3) has been obtained from equilibrium alone. If the response includes extra randomness, take it from the original experiment, conditionally independent of the added samples.

Under this test the trajectories from every finite list of deterministic initial profiles at fixed scaled times $a$ converge jointly to
$$
 K^{\infty}_{a,u}f(y)=\sup_x\{f(x)+\mathcal L(x,a;y,u)\}
 \qquad(u>a),
 \tag{CT7}
$$
with value $f$ at $a$ and one common landscape. The convergence is in law locally uniformly including $a$. The centered and scaled initial data must converge locally uniformly to continuous $f$ with a common absolute bound $L(1+|x|)$ for finite $L$. Independent random initial data with joint convergence and a tight common bound are allowed. The convergence can include the stationary trajectory at $d$ from zero, with its Brownian input independent of the maps after zero.

**Applications, conditional.** In [the model proofs](models.md) the only assumptions left for undirected nearest-neighbor first passage with i.i.d. nonnegative costs and for a class of directed polymers with internal states and jumps in time and space are the existence of the specified stationary fields, (CI1), (CT1) and (CT2). For both classes one also obtains the four-variable point field and singular initial profiles. The [undirected polymer proof](green.md) gives both conclusions for the log Green function of a killed walk and its first-hit kernel under the same stationary tests and a boundary equation. The [forcing proof](forcing.md) removes the speed assumption in (CT1) for first passage with essential infimum zero or mass below $1/3$ at the lower end, for the positive-temperature models with independent nonconstant additive rewards, and for the zero-temperature directed model when the independent additive reward has no top atom. In particular no curvature conclusion is inferred just from qualitative differentiability or strict convexity.

**Dependencies.** The new arguments are [independence from future noise](independence.md), replacing all prelimit operations on scalar maps by comparison of stationary fields and the model verifications. The conclusion concerning the directed landscape is conditional on the unrefereed continuum identification in [Sections 5–10 of the unified draft](../../manuscript/unified/unified.tex), including its use of [Dauvergne, Ortmann and Virág](https://arxiv.org/pdf/1812.00309v7) and [Dauvergne and Zhang](https://arxiv.org/pdf/2412.13032v3). Below we specify how to use the moment, first moment and scale arguments of Sections 2, 4, 11 and 20–22. The passage to maps in Section 3 is replaced. No point-to-point tightness theorem, shape theorem or differentiability of the original velocity is used as an input.

## 1. Oscillations of equilibrium in time

**Step 1, proved under (CI1) and (CI2).** The centered increment over duration $H\ge1$ in a frame moving at any fixed speed has norm at most $C_j\sqrt H$ at every finite order $j\ge1$ for each fixed interior slope. The bound is uniform for compact slope intervals once $b$ is known to be locally bounded.

Here and below use
$$
 g_H=\left\lceil H^{1/(10\beta(p+1))}\right\rceil.
$$
All comparison regions of duration $H$ will have polynomial size in $H$. Thus failures of (CI2) cost $O_k(H^{-k})$ for each $k$. On the base strip the extra time oscillation relative to the row at its end, also allowing motion at the fixed speed, has norm at most $C_l g_H$ at each fixed spatial position by (CI1) and the triangle inequality. On any fixed polynomial number of sites its maximum exceeds $H^{1/(p+1)}$ with probability $O_k(H^{-k})$ for every $k$, using the estimate at sufficiently high $l$. This cost also covers the comparison loss for large $H$, up to a fixed constant.

We detail the comparison giving the initial estimate, since it does not require fresh stationary inputs. In the moving frame take two cylinders of radius $L=C_*uH$, with $1\le u\le H$ and center separation $4L$ up to rounding. Use a common stationary trajectory of slope $q$ and its noise. In each enlarged cylinder retain this noise and draw a whole new stationary field of slope $q$ conditionally on it, using independent samples for the two cylinders. Their changes are independent, since the two retained noises are independent for large $H$. Repin at the respective base centers. On each of the noises draw heights at $q\pm e$ with fixed small $e>0$ and lower their pins by $eL/2$. At the two sides these heights dominate either central height and at the terminal center they lose to either one, with mean margins at least $eL/4$ for $C_*$ large. The norm of the oscillation of a centered field on this box is at most $C_l(H+\sqrt L)$. Indeed take spatial dyadic grids of $2^{2j}$ pieces and temporal grids of $2^j$ pieces down to unit time. The maximum of neighboring and parent differences costs $C_l(H+\sqrt L)2^{j(3/l-1)}$ up to bounded rounding. Finish within the last time cells by a spatial dyadic maximum of order $\sqrt{1+L/H^2}$ and unit oscillations. If space reaches unit mesh first, keep all spatial sites. These bounds are summable for $l>3$. Thus failed margins cost $C_l u^{-l/2}$.

At the base the discrepancies after pinning cost $C_l\sqrt L$ on the row by the spatial dyadic bound. The two original changes differ by two spatial increments, at the same cost. Use threshold $u\sqrt H$ and the preceding base strip estimate. Applying (CI2) in both orders, with the shifted comparison heights and the other central height among the three upper profiles, gives for independent changes $Y,Y'$ after centering
$$
 \mathbb P(|Y-Y'|>C u\sqrt H)\le C_l u^{-l/2}.
$$
For $u>H$ this follows from $\|Y\|_l\le C_l H$. Integrate at sufficiently large $l$ and use Jensen's inequality, since the changes are centered.

**Step 2, proved.** The speed is convex. To compare $q=(1-\rho_0)q_1+\rho_0q_2$ for $q_1<q<q_2$, take speed zero and shift the two other heights by $H(\bar b-b(q_i))$ with $\bar b=(1-\rho_0)b(q_1)+\rho_0 b(q_2)$. Use heights on the same noise. Their base mean lines meet on the middle line at $x_*=O(H)$ and in maximum exceed it by at least $c|x-x_*|$. Add $\varepsilon H$ to both outer heights. On the base strip of the interval $[-H^2,H^2]$ the order holds with probability tending to one by (CI1), using a spatial maximum of order $\sqrt H$ on $[-CH,CH]$, geometric summation outside and the base strip estimate. At the sides the order holds by the coarse oscillation bound in Step 1. Apply (CI2) at zero and divide by $H$, using Step 1 and then $\varepsilon\downarrow0$. Thus $b(q)\le\bar b$. Convexity and finiteness give local boundedness.

**Step 3, proved.** Fix a supporting slope $-v$ of $b$ at $d$ and let $\Delta(a)=b(d+a)-b(d)+va$. Choose radii $r_n\downarrow0$ on which $\lambda_n=G(r_n)/r_n^p$ is maximal on $[r_n,r_0]$, for a fixed small $r_0>0$. Then $\lambda_n\to\infty$ and $0\le\Delta(a)\le2\lambda_n\max(|a|,r_n)^p$ on $[-r_0,r_0]$. Use for now a numerical constant $D_0>0$ in place of $D(S)$ in (CT4), $S_n=1/r_n$ and the corresponding $T_n,W_n$. For $1\le H\le T_n$ put
$$
 S_H=(D_0^2\lambda_n H)^{1/(p+1)},\qquad W_H=2S_H^2/D_0,\qquad
 R_q=1+(S_H|q-d|)^{p-1}.
$$
Uniformly for $|q-d|\le q_0$ with $q_0$ small, the centered change $Y_q(H)$ along velocity $v$ satisfies
$$
 \|Y_q(H)\|_k\le C_k S_H\sqrt{R_q}.
 \tag{CT8}
$$

Here are the details needed for an enlarged comparison. For $k>p+3$ let $M$ be one plus the supremum of the ratios in (CT8) with $C_k$ omitted at fixed $n$. It is finite by (CI1). In a moving box of length $H$ and radius $rW_H$, $r\ge1$, the centered oscillation has norm at most $C_k S_H(M\sqrt{R_q}+\sqrt r)$. Indeed with $2^{\lfloor(p+1)j\rfloor}$ time divisions and $2^{2j}$ space divisions the maxima of neighboring and parent increments cost this bound times $2^{j((p+3)/k-1)}$ until unit time. At that level the space mesh is bounded below since $\lambda_n\ge1$. The spatial supremum on the first row and unit changes finish each last cell at cost bounded by the square root of its width up to a constant. This also proves the bound on the enlarged region by at most three successive boxes. The summable tails give tightness with continuous limits on the rescaled compact sets when $M$ and $R_q$ are bounded.

If $S_H\ge\sqrt H$ use Step 1 directly. Otherwise, for $U\le u\le H$ take
$$
 \nu=\tfrac12+\frac{1}{p-1},\qquad \frac1\nu<\tau<2,\qquad
 r=u^\tau R_q,\qquad L=rW_H,\qquad A=uS_H\sqrt{R_q}.
$$
If $r\ge c_* S_H^{p-1}$ then $\sqrt H/A\le C u^{\tau/2-1}$, so Step 1 gives failure probability $C_k u^{-2k}$ at threshold $A$ by increasing its order. In the other case the size of the cylinder is polynomial in $H$, since $S_H<\sqrt H$. Use slopes $d\pm a$ where $a=c_1 r^{1/(p-1)}/S_H$, with $c_1$ small and then $c_*$ small. These slopes are in the range defining $M$. For $U$ large one has $a\ge 1/S_n$, $|q-d|\le a/10$ and
$$
 H\Delta(\pm a),\ H\Delta(q-d)\le2H\lambda_n a^p\le aL/100.
$$
With pins lowered by $aL/2$ the margins at the sides and the terminal center are at least $aL/4$, including the extra strips for large $H$. Use the oscillation bound since $R_{d\pm a}\le C r$. The failure probability for these margins is at most $C_k M^k u^{-k\tau\nu}$. The cost at threshold $A$ for the base discrepancies and for comparing the two original changes is $C_k u^{-2k}$ since $\sqrt L/A\le C u^{\tau/2-1}$. The base thickness and comparison loss are absorbed by Step 1. For $u>H$ use the unit bound at order $2k(p+1)$, since $H/A\le C u^{-1/(p+1)}$.

Comparing independent copies as in Step 1 and integrating now gives
$$
 M^k\le C_k(1+U^k)+C'_k U^{-k(\tau\nu-1)}M^k.
$$
Fix $U$ large to absorb the last term. Smaller orders follow by monotonicity of norms.

**Step 4, proved.** For a bounded sequence $\theta_n\to\theta$ and $q=d+\theta_n S_n/W_n$ the scaled trajectories pinned at zero have continuous subsequential limits $U^\theta$ and means $\theta x+c(\theta)t$ after extracting
$$
 c_n(\theta)=T_n\Delta(\theta S_n/W_n)/S_n\longrightarrow c(\theta)
 \tag{CT9}
$$
locally uniformly by convexity and the power bound. On each fixed time horizon and for every $\varepsilon>0$ the positive part of $\sup_{x,t}(|U^\theta(x,t)-\theta x|-\varepsilon |x|)$ has all finite moments. This holds uniformly before the limit with $\theta_n$ in place of $\theta$. Indeed use (CT8) on boxes of fixed rescaled size, with finitely many subdivisions in time, and (CI1) to move the initial pin to a unit interval about $j$. The norm there grows at most as $C_k\sqrt{1+|j|}$. Sum the tail bounds at higher orders. The estimates apply jointly to any fixed finite family regardless of its coupling.
## 2. Coupling the limiting stationary trajectories

**Step 5, proved.** At each prescribed scaled time $a$ take countably many samples of stationary trajectories pinned at the moving origin there, with slopes as in Step 4. Include all integral tilts and arbitrarily many copies of tilt zero. For the radii of Step 3 use (CT5) with $T=T_n$, sampling independently given the common noise. On each fixed compact the box contains the needed region away from the initial cut for large $n$. Indeed $T_n\ge c S_n^2$ since $G(r)\le Cr$ by convexity, and $T_n\le C S_n^{p+1}$. Thus $g^\beta/S_n\to0$. Take joint subsequential limits by Step 4.

The limiting pinned initial row of each sample is independent of the entire trajectories of all the other samples. In fact a bounded function of those other trajectories, integrated over their independent conditional draws given the common noise, is a bounded function of that noise. Conditional on the portion used by the given sample, one can integrate out the remaining noise as well. The discrepancy in testing against a bounded Lipschitz function of finitely many scaled initial values tends to zero by (CI3), using $A>5/\eta$ enlarged as necessary. Thus independence holds in the joint limit. This argument works for any countable collection of sampling boxes, with different starts or restricted terminal times. It also works for one original stationary trajectory on its own noise, testing its initial row against auxiliary samples conditioned entirely on the future box in (CT5).

There is a second property in the limit. On every closed cylinder whose interior is in a region of shared forcing, order of one limiting trajectory below the maximum of up to four others on the base and sides implies this order at the top. To prove it, first use rational cylinders strictly inside the shared region with a strictly positive margin. The enlarged microscopic cylinder fits inside, since $g/T_n,g/W_n\to0$. Apply (CI2) with this $g$, using countably many rational shifts in the scaled units and convergence of continuous interpolations. For example, a violation with positive margins on the boundary and at the terminal is an open event of limiting probability zero. Then approximate the desired cylinder from inside using continuity and add and remove arbitrarily small slack in the upper profiles. This includes an initial cut with $3g$ omitted and a terminal cut with the forcing stopped there. In particular it gives the following implication on an entire shared time interval. If one initial row lies below the maximum of others and the outer slopes strictly bracket its slope, then the same holds for the trajectories. Use Step 4 to send the sides to infinity.

## 3. The first moment option

This section can be skipped under the Brownian row hypothesis. We check the steps of [Sections 20–22 of the unified draft](../../manuscript/unified/unified.tex) in the new setting.

**Step 6, proved.** Use $D_0=2$ for Step 3 and extract $D(S_n)\to D_*>0$. A limiting pinned row $Y$ at zero tilt is a continuous spatial martingale on each interval after subtracting its initial value, for the filtration of increments internal to the past half-line. Indeed translate the conditioning point to zero, use (CT2) and uniform integrability, and pass from finitely many past increments by a monotone class argument. Orthogonality and spatial stationarity give
$$
 \mathbb E(Y(x)-Y(y))^2=D_*|x-y|.
$$
Every tilted limiting row satisfies $\|U^\theta(x,t)-U^\theta(y,t)-\theta(x-y)\|_k\le C_k\sqrt{|x-y|}$ with constants independent of the tilt.

For $M\ge1$ put $L_M=1+\max(c(3M),c(-3M))/M$. Uniformly for $|\theta|\le M$ and $0\le t\le1$,
$$
 \|U^\theta(0,t)-tc(\theta)\|_k\le C_k\sqrt{L_M}.
 \tag{CT10}
$$
Indeed for fixed $M$ and large $n$, convexity on $[-3M,3M]$ in (CT9) gives
$$
 |\Delta(\theta/S_n+u)-\Delta(\theta/S_n)|
 \le C\lambda_n\big(L_M |u|/S_n^{p-1}+|u|^p\big)
 \qquad (|u|\le r_0/2).
$$
Use secants for $|u|S_n\le M$ and Step 3 for larger $|u|S_n$. Repeat Step 3 around $d'=d+\theta/S_n$ with $R_q=L_M+(S_H|q-d'|)^{p-1}$. The additional margin cost is at most $C a S_H^2 L_M\le aL/100$ for $U$ sufficiently large. All constants are uniform in $M$ since $r\ge U^\tau L_M$ and the comparison range $r<c_* S_H^{p-1}$ is unchanged. This gives (CT10).

**Step 7, proved.** After reflecting space when needed, either some positive integers $M_j\to\infty$ have $c(M_j)/M_j\to\infty$ and $L_{M_j}=O(c(M_j)/M_j)$, or the asymptotic slopes $a_\pm$ of $c$ at the two ends are finite and $B_m=a_+m-c(m)\to\infty$ as $m\to\infty$. For an infinite asymptotic slope take powers of three on which $\max c(\pm3M)\le3^{p+1}\max c(\pm M)$. Infinitely many exist by the polynomial bound and one sign attains the maximum infinitely often.

For two finite asymptotic slopes, $a_-<a_+$ since $c(0)=0$, $c\ge0$ and $c(1)+c(-1)=1/2$. Suppose both deficits are bounded with limits $b_\pm$. Fix $0<h\le1$ and $z=ha_+$. For $m=0,M,2M$ set $X_m(x)=U^m(x,0)-U^m(z,0)$ and $A_m=U^m(0,h)-U^m(z,0)$. The $A_m$ have bounded norms uniformly in $M$ by (CT10) and the bounded deficits. With $w=(A_{2M}-A_0)/2$,
$$
 X_M\le\max(X_0+w,X_{2M}-w)+e_M,\qquad e_M\ge0,\qquad\mathbb E e_M\to0 .
$$
Indeed at distance $l$ from $z$ the absolute centered fluctuations are bounded by random constants of uniformly bounded moments times $|l|^{1/4}+|l|^{3/4}$ by dyadic spatial maxima. The excess of the maximum of the two shifted mean lines over the middle line is $|Ml-w|$. Maximizing the resulting positive error gives convergence to zero on bounded sets of the constants and $w$, with bounded second moment by the same estimate for $M\ge1$.

Apply Step 5 to propagate the inequality. Since the upper outputs tie, $U^0(0,h)\ge U^0(z,0)+2A_M-A_{2M}-2e_M$. Use also the negative end, with $z=ha_-$ and negative tilts. In each bound the tilted terms are jointly independent of the central input by Step 5. Their means tend to $-h b_\pm$. Condition on the central input and take the larger bound to obtain
$$
 0\ge \tfrac12\mathbb E|Y(ha_+)-Y(ha_-)|-h\max(b_+,b_-).
$$
The absolute moment is bounded below by $c_*\sqrt h$ with $c_*>0$ by the second and fourth moment bounds of Step 6. Small $h$ gives a contradiction.

**Step 8, proved.** Take $U=U^0$, $V=U^M$ and $W'=U^m$ with $0<m<M$. Allow constant shifts of the tilted profiles. If at time zero $V<U$ on $x\le R$ and $W'>U$ on $x\ge R$, there cannot be $x<y$ at time $h$ with $V(x)>U(x)$ and $U(y)>\max(V(y),W'(y))$.

In fact choose a common strict threshold $\delta>0$ for both terminal differences and place far sides where $V-U$ is negative on the left and positive on the right throughout the interval. For a sufficiently fine finite time partition, trace the inequalities backwards. On each upper row a zero of $V-U$ separates the two sites. On the vertical segment below that zero throughout one time step, $|V-U|<\delta$ by uniform continuity. Apply the limiting cylinder comparison of Step 5 on the left to $V\le U+\delta$ and on the right to $U\le\max(V,W')+\delta$. Both fail at the top and hold on the sides, so both fail on the lower row, in the same order. The initial row precludes this. This argument uses exact comparison only in the limit.

Let $\widetilde U$ be a second central sample. With probability arbitrarily close to one we can choose the same $m,M,R$ for both samples so that at the terminal tie shifts at zero
$$
 \sup_{x\le R}(V-U)(x,0)<(V-U)(0,h),\qquad
 \inf_{x\ge R}(W'-U)(x,0)>(W'-U)(0,h)
$$
and the same inequalities hold with $\widetilde U$. Use here the original pins to express the shifts. For bounded $R$ the left sides are $MR+O_{\mathbb P}(1)$ and $mR+O_{\mathbb P}(1)$ by Step 6 and dyadic summation. In the first alternative of Step 7 choose $m=1$, then $R$ large and finally $M=M_j$ large, using (CT10). In the second alternative take $m$ large and $R=h a_+-h B_m/(2m)$. The mean margin in the second comparison grows as $hB_m/2$, and for fixed $m$ the first margin tends to infinity as $M\to\infty$. Here the centered errors remain bounded in norm.

Lower the shift of $W'$ slightly to lose throughout a neighborhood of the terminal point. The preceding prohibition for all nearby shifts of $V$ makes $V-U$ nondecreasing there, since a decrease would permit such a shift. Apply the argument also with $\widetilde U$. Therefore $U-\widetilde U$ at time $h$ is of bounded variation near zero almost surely. Translate to every fixed location and use Fubini to get the property near Lebesgue almost every point almost surely.

**Step 9, proved.** On a bounded interval $I$ the sum of squared increments of $Y$ on dyadic partitions converges in second norm to a variable $Q_I(Y)$. Indeed the change upon refinement on each small interval has conditional mean zero given its left past and second norm at most a constant times the length by the fourth moment estimate. Orthogonality gives the Cauchy property. The sum of squared increments of $U-\widetilde U$ on the time $h$ row tends to zero in first norm. On a fixed coarser partition, each interval where the difference has bounded variation contributes a vanishing amount by continuity and uniform integrability. Each remaining interval $J$ contributes at most $C|J|\mathbb P(J\text{ lacks this property})^{1/2}$ by Cauchy–Schwarz. The expected total length of those intervals tends to zero by Step 8.

Thus $Q_I(U_h)=Q_I(\widetilde U_h)$ almost surely. The latter is independent of $U_0$ by Step 5. As $h\downarrow0$ these quadratic variations converge in probability to the initial ones by trajectory continuity on a fixed partition and the common row law modulo constants. Consequently $Q_I(U_0)$ is independent of itself and equals its expectation $D_*|I|$. By martingale orthogonality the conditional second moment of the row increment given the left past is this same constant. For an increment of length $\delta$, Taylor expansion of the conditional characteristic function at argument $z$ now differs in first norm from $\exp(-D_*z^2\delta/2)$ by $O_z(\delta^{3/2})$. Refine each interval and condition from right to left. This proves the two-sided Brownian law.

Hence along every extraction with $D(S_n)\to D_*>0$ we may now use $D_0=D_*$ in (CT4) on the chosen radii. Rescaling the Brownian row gives variance rate two, and uniform integrability gives $D(l_nS_n)\to D_*$ whenever $l_n\to l>0$.

## 4. Maps from stationary trajectories

**Step 10, proved.** Use the samples in Step 5 with this normalization, for a countable dense set of starts including the desired times. There is a random map from continuous initial profiles $f$ of at most linear growth to continuous trajectories from each start. The maps agree with every sampled trajectory on its own initial profile. They are continuous from
$$
 \mathcal C_L=\{f\in C(\mathbb R): |f(x)|\le L(1+|x|)\}
$$
with the topology of local uniform convergence to locally uniform convergence of trajectories, for every fixed finite $L$. They preserve order, maxima and addition of constants.

Here are the extension details. At a fixed start take a central anchor $U^0$ and two auxiliary trajectories at slopes $\pm B_*$ with $B_*=100(L+1)$ for integral $L\ge1$. On a fixed time horizon let $m\ge1$ be a random bound for the three errors from their lines, up to an additive $|x|$. It has all moments by Step 4. Put $J=10(R+m+1)$ and $C_R=4(L+1)J$ for $R\ge1$. Lower both auxiliary trajectories by $B_*J/2$. On the base their maximum dominates the anchor and every input in $\mathcal C_L$ outside $[-J,J]$. On $[-R,R]$ through the horizon they lie below $U^0-2C_R$.

For each central sample with additive shift whose input $f$ lies in $\mathcal C_L$, write $U_f$ for its trajectory. Comparison with the anchor and the two auxiliary trajectories in both directions gives
$$
 |U_f-U^0|\le C_R,\qquad
 U_f\le U_g+\sup_{[-J,J]}(f-g)_+
 \quad\text{on }[-R,R]\text{ through the horizon}.
 \tag{CT11}
$$
For the second inequality compare with $U_g$ raised by its deficit and the two lowered profiles. The latter cannot attain the upper bound by the first inequality. These comparisons hold also for sampled trajectories of nonzero tilt with input in $\mathcal C_L$ by their linear envelopes and slope gaps. In particular each set of outputs has a common random linear bound. With two comparison inputs and the same two lowered profiles, the argument gives the second inequality with $g$ replaced by the maximum of the two inputs and $U_g$ by the maximum of their trajectories.

The central initial rows are independent Brownian motions by Step 5. Almost surely these rows plus rational constants are dense for local approximation of every $f\in\mathcal C_L$, using a bound $L+1$. Indeed make the target constant outside a larger interval, subtract its value at zero and use full support of Brownian motion on pinned sublinear functions in the norm with denominator $1+|x|$. Positivity of small balls follows by taking the difference of two independent paths in the same small ball of positive mass, and shifts by pinned compactly supported piecewise linear functions give equivalent laws by the Gaussian density. Use a countable base and then continuity. Thus (CT11) gives a unique measurable extension independent of approximating sequences with a common bound. The comparison with two upper inputs gives preservation of maxima. Its order and shift properties follow from (CT11). This procedure applies on every finite horizon consistently.

**Step 11, proved.** Two families sharing noise over an open time interval starting at the same cut give identical maps on that interval, by the cross comparisons in Step 5 and the construction of Step 10. More generally the limiting cylinder comparison holds between their maps on each shared region. Approximate each input by the sampled trajectories, insert a strict positive margin and pass by continuity. The same argument includes individual stationary trajectories on a shared region.

At a later cut, the remaining part of a sampled trajectory is therefore the image of its actual profile there by the map starting at the cut. Indeed use (CT11) between the continued trajectory and the later samples. Enlarge $L$ to a finite random integer to cover its initial and subsequent growth. This proves composition on the dense samples, then on all inputs by continuity and the common linear bounds on images. Every central or tilted initial sample is independent of the subsequent maps from its cut. For this use Step 5 and construct the maps from a disjoint family of samples. It gives the same maps almost surely. For an original stationary height the last assertion of Step 5 gives the same conclusion for maps built using a single future box from that cut. For a finite list including starts before zero, first pin the stationary field at the earliest cut and construct the later maps within a common polynomial future box from there. In the half-plane version use the same beginning and no upper end. Independence of the initial row then holds for the joint collection of future maps. Repin the stationary trajectory at time zero afterwards. Thus the coupling also identifies its dependence on maps before zero.

For independent increments on consecutive intervals sample additional families as in Step 5 with the common conditioning box stopped exactly at the upper endpoint of each interval. Their noises on the retained boxes are independent by the gap $3g$. Generate each family with separate randomization conditionally on its own box. These families are independent and their limiting maps coincide with the first maps on the respective intervals by the shared interior comparison. The same proof works with any finite list of real cuts.

The single-interval laws are invariant under simultaneous time translations and equivariant under space translations. To check this, translate the entire sampling experiment by the desired displacement rounded to lattice sites and times and repin the samples. A translated box can be used instead of the original one since their interiors cover each fixed compact away from the cuts for large $n$. Extract jointly and use the shared interior comparison. The $O(1)$ difference of raw durations and positions tends to zero in the scaled continuous trajectories. Thus the laws from time zero determine the single-interval laws at every duration. They form a measurable Markov semigroup by composition and independent increments. Arbitrary extra fixed cuts can be inserted on further extractions since the laws at time zero are fixed by continuity. The flat output at zero has every finite moment by (CT11).

## 5. Identification and scales

**Step 12, conditional on the continuum identification.** The limiting maps preserve Brownian increments at slope zero by Steps 5, 9–11. They preserve maxima, so their means satisfy the submodularity inequality of [Section 5](../../manuscript/unified/unified.tex). The following arguments check the power reduction and the spatial separation requirement.

First if necessary the exponent in (CT1) can be chosen below three. We give the argument from Section 4 to specify its inputs. For the time-one map $K$ let $B$ be independent Brownian motion of variance rate two, and let $B_m=B+mx$. The increments of $KB_m$ have the law of those of $B_m$. In fact compare reweighting the experiment by
$$
 \exp\{m(F(nl)-F(0))/2-m^2nl/4\}
$$
for $F=B$ and $F=KB$, for fixed $l>0$. Under the first reweighting the drift is added on $[0,nl]$. The expected absolute log ratio there stays bounded since the change at the two ends is bounded in first norm uniformly under deterministic Lipschitz drifts. To see the bound, translate each endpoint to zero, repin, and bracket the input by $\pm((|m|+1)|x|+C_B)$ where $C_B=\sup_x(|B(x)|-|x|)$ has every finite moment. Use (CT11) and shifts. Under the second reweighting the empirical mean of any bounded continuous test on successive repinned blocks of length $l$ converges in probability to its expectation under drift $m$. By splitting the log ratio at a large constant this holds under the first reweighting as well. For blocks far from both ends the expected test under that reweighting converges to its expectation on $KB_m$ by local continuity with a common linear bound. Average and vary $l$.

It follows that $c(\theta)=\mathbb E(KB_\theta)(0)$ in (CT9). Indeed compare the limiting tilted input $F$ with $B_\theta$ under the same maps up to integer time $t$. Each is dominated by the maximum of the other and $B_{\theta\pm1}-at$ plus the error $\sup_x(|F(x)-B_\theta(x)|-(|x|-at)_+)_+$. Its mean is $o(t)$ for fixed $a$ by the linear envelopes with every positive coefficient. At the terminal site the two main means are $tc(\theta)$ and $t\mathbb E(KB_\theta)(0)$ by stationarity, independence and composition. The second moments of all four outputs before subtracting $at$ are $O_\theta(t^2)$ by subdivision. The added profiles thus cost at most $C_\theta t/a$ in expected maximum. Use preservation of maxima and send $t$, then $a$, to infinity.

For the truncation $\phi_J(x)=(-J)\vee(x\wedge J)$ let $c_J(u)=\mathbb E K(B+u\phi_J)(0)$. The symmetric difference of $c_J$ at zero is nonnegative and bounded by that of $c$. For convexity translate two inputs to tie their outputs and use their maximum to dominate their convex combination. For the upper bound let $P_\pm=(KB_{\pm u})(0)$ and $z=(P_+-P_-)/(2u)$ for $u>0$. The maximum of $B_{\pm u}-P_\pm$ dominates both $B\pm u(\phi_J(x)-\phi_J(z))-(P_++P_-)/2$. Add the two output inequalities. Some $c_J$ is nonaffine by convergence to $c$ and the nonzero symmetric difference at $2/D_0$. Decomposing $B$ into the independent Gaussian coefficient $(B(J)-B(-J))/(2J)$ times $\phi_J$ and its remainder shows that $c_J$ is a Gaussian smoothing of a convex Lipschitz function. Its second derivative at zero is strictly positive since its nonnegative second derivative measure before smoothing is nonzero. Thus the symmetric difference of $c$ is at least a positive multiple of $u^2$ near zero.

If (CT1) failed for every $2<p<3$, then $G(s)/s^{5/2}\to0$. At each radius of Step 3 take a maximizer of this ratio over the smaller positive radii including that radius. The new radius still satisfies Step 3 at the original power, which favors smaller radii. For the new sequence $G(\delta r_n)/G(r_n)\le\delta^{5/2}$ for $0<\delta<1$, contradicting the lower bound just proved on taking a limit in (CT9). Repeat the extraction with a power $2<p<3$.

**Step 13, proved.** At duration $0<h\le1$ couple the limiting maps to two independent copies by keeping the noise on either side of the moving cut, leaving a fixed raw gap greater than the dependence range. Sample the complementary noise conditionally and the two families of stationary heights separately. The two copies are independent. By Step 11 the limiting maps have the cylinder comparison in each shared half-plane. Independently of all three maps take two independent Brownian inputs for the copies and splice their corresponding halves for the middle experiment. Each input now gives the stationary trajectory law and the initial discrepancies vanish on the respective half-lines.

Put $\ell=r h^{2/(p+1)}$ with $r$ large. On the right use a cylinder $[\ell/4,3\ell]$ and terminals in $[\ell,2\ell]$. In each family include the two auxiliary trajectories with raw slopes $d\pm a$ where $a=c_1 r^{1/(p-1)}/S_{hT_n}$ as in Step 3. Lower or raise them to have initial mean differences $a(L/2-z)$ and $a(z-5L/2)$ in the raw moving position $z$, with $L=rW_{hT_n}$. Their deterministic margin on the corresponding sides and in the opposite direction at all the terminals is at least $aL/8$ by the power bound. The centered oscillations there cost $C_k S_{hT_n}\sqrt r$ in norm by Step 3, including those of the Brownian experiments in the limit by their separate stationary laws. These bounds pass after division by $S_n$. Hence all margins hold outside probability $C_k r^{-k}$ at every order. Apply the limiting comparison in both directions. The two trajectories agree on the terminal interval outside this error. Use the left intervals as well and sum over doubled $r$. One can include all needed slopes on the same subsequence for each fixed $h,r$.

This couples the Brownian increments all the way to the cut and the changes beyond distance $\ell$ with the corresponding independent copies, outside probability $C_k r^{-k}$. It is precisely the total variation separation of Section 5 with exponent $2/(p+1)>1/2$.

**Step 14, conditional on Sections 5–10 of the unified draft.** Its Theorem 5.1 gives a translated and time-rescaled KPZ fixed point, with the option of deterministic translation. The single-interval formula extends from sublinear profiles to $\mathcal C_L$ by clipping and the parabolic bound on the reference landscape. Write its parameters as $m,w,\kappa$ in the form $mt+(S_{\kappa t}f)(\,\cdot+wt)$ of Section 11. Starting with $B_\theta$, the expectation at zero after division by $t$ tends to $m+w\theta+\kappa\theta^2/4$. This follows by bounding the input by the maximum of lines of slopes $\theta\pm\varepsilon$ plus an integrable constant, testing the point $wt+\kappa t\theta/2$ from below and then sending $\varepsilon$ to zero. For $\kappa=0$ evaluate the input directly. Thus $c(\theta)$ is this polynomial by Step 12. Since $c(0)=0$, $c\ge0$ and the average of $c(\pm 2/D_0)$ is $1/D_0^2$, the parameters are $m=w=0$ and $\kappa=1$. The common coupling is given by Corollary 10.1 there, since Step 11 supplies independent increments and composition. Its countable dense profiles suffice by (CT11).

This proves (CT3) uniformly on compact arguments along every sequence of radii of Step 3. Since $2^{p}G(r/2)/G(r)\to 2^{p-2}>1$ there, for each sufficiently small $\delta$ a maximizer over $[\delta,r_0]$ lies in $[\delta,2\delta)$. Taking ratios transfers (CT3) to every radius and excludes a corner at $d$. Step 9 similarly gives $D(lS)/D(S)\to1$ locally uniformly for $0<l<\infty$, by extraction at a neighboring maximizing radius. In (CT4) the right-hand side for $T$ is continuous and tends to infinity, so all large durations occur. The units for an arbitrary $\delta=1/S$ and the neighboring radius $r$ have ratios tending to $l^{-3},l^{-2},l^{-1}$ for time, space and height on each extraction with $\delta/r\to l$. Use landscape scaling. The same argument inserts finitely many translated starting times varying with these ratios since the shared interior comparisons hold at the limiting cuts and the continuous trajectories identify the interval laws there. This gives the claimed stationary convergence.

## 6. Physical preparations

**Step 15, proved conditional on (CT6) and the preceding conclusion.** For a finite list of deterministic inputs use the slope-zero samples and the two outer auxiliary samples of Step 10 at the actual units (CT4). The estimates there hold at these units by the neighboring radius argument. Use the gap power specified in (CT6) for these samples, since (CI3) holds on polynomial boxes of every fixed degree.

For convergence on a fixed compact, choose a deterministic high-probability bound on $m$ in Step 10 and then $J,C_R$. Compare the prepared input from above to the maximum of the anchor raised by $C_R$ and the two lowered profiles. Compare the anchor from above to the corresponding maximum using the prepared input raised by $C_R$. The comparisons on the whole base hold by the envelope estimates. Under the actual response the outputs of the stationary samples converge to the correct auxiliary trajectories by (CT6), for the fixed finite list. Order and the maximum estimate give the analogues of both bounds in (CT11) up to an error tending to zero in probability. For the second bound compare the prepared input and a central sample in both orders, with the deficit on $[-J,J]$ rounded upwards. Exterior order is ensured by the same two profiles. There is no maximum estimate on a random number of inputs in this argument.

By Brownian support, for each prescribed tolerance a sufficiently large fixed number of central samples gives with arbitrarily high probability a shifted row within this tolerance on the enlarged interval and with a common linear bound. Their joint limiting rows are independent. For the microscopic exterior bound use Step 4 and convergence in the norm with denominator $1+|x|$ for each centered initial row. This identifies the prepared outputs by (CT11) and continuity, jointly with the sampled trajectories. For a random independent initial list condition on the initial profiles, using almost sure convergence on a representation including their linear bounds on further subsequences. The conditional argument applies along every such deterministic convergent sequence.

**Remaining conditions.** The independence and extension arguments require neither an explicit stationary law nor a closed scalar equation. They do require joint space-time stationarity, local comparison in the enlarged cylinder and regularity of equilibrium. We have not derived (CT1), (CT2) or the diffusive upper moments from general forcing. These hypotheses are used quantitatively in Steps 3 and 6–13. The [model proofs](models.md) verify the dynamical requirements separately.
