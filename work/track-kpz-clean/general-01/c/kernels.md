# From stationary rows to a spatially continuous polymer kernel

Let $Q_{s,t}(x,y)\geq0$ be a random kernel on the line for $s<t$, composing by integration in space. The score is $G=\tau\log Q$ for fixed $\tau>0$, with $\log0=-\infty$. This note replaces the path arguments in [growth.tex, Sections 3 to 5](../../manuscript/common/growth.tex) by inequalities for integrals. In particular, the score of a continuous polymer at a specified intermediate point need not be bounded by the total score.

## Assumptions

Use Lebesgue measure in space. Counting measure on the integers and integer time work as well. Require jointly measurable kernels, continuous in the continuous setting, stationary under space and time translations, independent on disjoint open time intervals, with composition and nonnegative ordered two-by-two minors simultaneously. Require the following.

1. For each $q$ in a neighborhood of $d$, let $H_q^-,H_q^+$ have stationary increments jointly with the environment, of mean $q(y-x)+b(q)(t-s)$. The heights are continuous in continuous coordinates. For every $s<t$ the same expression
$$
 Q_{s,t}(x,y)\exp\{(H_q^\pm(x,s)-H_q^\pm(y,t))/\tau\}
 \tag{KC1}
$$
integrates to one in $x$ for the minus height, and in $y$ for the plus height. Take these identities simultaneously. Each fixed pinned minus row is independent of the future kernels. Write $Z_q^\pm=H_q^\pm-qx-b(q)t$. For simplicity assume for every finite $p\geq2$, uniformly on a fixed neighborhood of $d$,
$$
 \|Z_q^\pm(x,t)-Z_q^\pm(y,t)\|_p\leq C_p\sqrt{1+|x-y|},\qquad
 \|\operatorname{osc}_{[0,1]^2}Z_q^\pm\|_p\leq C_p\,.
$$
The expansion is $b(d+u)=b(d)-vu+\Lambda u^2/2+o(u^2)$, $\Lambda>0$. At $d$ the pinned centered minus row on spatial scale $m$, divided by $\sqrt m$, converges locally uniformly in law to Brownian motion of variance rate $D>0$.
2. For some $C_0$ and all $h\geq C_0T$, $T\geq1$, assume
$$
 \mathbb P\{|Z_q^\pm(vT,T)-Z_q^\pm(0,0)|>h\}\leq C_p h^{-p}\qquad(p\geq2)\,.
 \tag{KC2}
$$
Round to a nearest station in lattice formulas. This is a large deviation bound at linear distances only.
3. In a strip of radius $r\geq1$ about a line of speed $v$, restrict all intermediate positions to the strip on successively finer dyadic time subdivisions, including both ends. For a fixed end and initial profile $\exp(qx/\tau)$ integrate the initial position too. Use also the reversed version starting from a fixed point with terminal multiplier $\exp(-qy/\tau)$. Require that the decreasing limits thus obtained in strips with disjoint radius-$2r$ enlargements are independent. On the lattice use every time. The strips can include all intermediate path information when available.

Take the stationary constructions together for every countable list of slopes, using conditional sampling as necessary. A moment bound at a single sufficiently large exponent suffices for the proof below, for instance $p=40$ in all three displayed bounds in assumptions 1 and 2.

**Theorem 5, proved up to identification.** Put $S=N^{1/3}$, $W=N^{2/3}$, $\alpha=(D^2\Lambda/2)^{1/3}$, $\gamma=(2D\Lambda^2)^{1/3}$. Use space coordinate $(i-vs)/(\gamma W)$ and time $s/N$. Define
$$
 K_N=\frac{G((i,s),(j,t))-d(j-i)-b(d)(t-s)}{\alpha S}\,.
$$
The rescaled kernels are tight locally uniformly for positive elapsed times, with continuous subsequential limits. Each limit is stationary, ordered, has independent increments in disjoint time intervals, composes by an attained maximum and preserves independent pinned Brownian input of variance rate two. Every fixed slope index admits calibrated limiting heights with the moment estimates of [growth.tex, Section 6, equation labelled limitmom](../../manuscript/common/growth.tex). If some entries can vanish, this means that on each compact the values are finite with probability tending to one and tight after any continuous replacement on the exceptional event. Use spatial and temporal interpolation on the lattice.

**Conditional conclusion.** Identification beyond tightness requires the four limiting properties in Section 8 of that draft. In particular one needs reversal symmetry or an appropriate replacement and a quantitative estimate on observations in separated half-lines. These do not follow here from assumptions 1 through 3 alone. In particular this gives a route to a landscape limit for the Gaussian kernel in [Theorem 4](gaussian.md) conditional on that identification argument. The hypotheses for this model are proved below. The proof up to identification does not require the displacement comparison, exchange of paths, Busemann uniqueness or a rate of convergence of the stationary row.

### Time estimates

**Proof, stationary comparison at a random cut, proved.** Multiplying (KC1) on a finite time grid gives a probability measure on grid positions from a fixed end, read backwards in the minus case. In the other case read forwards from a fixed start. Composition gives consistency. For the minus case the log likelihood ratio of slope $q'$ to $q$ up to any first hit $(x,s)$, given terminal $(y,t)$, is
$$
 \tau^{-1}\{(H_{q'}^--H_q^-)(x,s)-(H_{q'}^--H_q^-)(y,t)\}\,.
 \tag{KC3}
$$
For the plus case exchange the signs and use the corresponding start and hit. Indeed the factors telescope on every stopped history, and the remaining probabilities integrate to one. If on a class of hits the right side is at least $a$, their total mass under $q$ is at most $e^{-a}$. This estimate has no factor for the number of times in the grid. Zero kernels cause no difficulty since both measures vanish on the same transitions.

**Proof, time bound, proved.** We give the details to specify what is uniform as the grids become dense. Take $\sigma=6$, $\theta=3/4$ and $p=40$. For durations $1\leq T\leq n$ write $s_*=T^{1/3}$, $w=T^{2/3}$ and $R_q=1+|q-d|s_*$. Let $M$ be one plus the supremum of
$$
 \|Z_q^\pm(vT,T)-Z_q^\pm(0,0)\|_6/(s_*\sqrt{R_q})
$$
over both signs and $|q-d|\leq q_0$, with $q_0$ specified below. The unit oscillation gives finiteness. In the coordinate $z=x-vt$, on a box of duration $T$ and width $r w$, $r\geq1$, one has
$$
 \|\operatorname{osc}Z_q^\pm\|_6\leq C s_*(M\sqrt{R_q}+\sqrt r)\,.
 \tag{KC4}
$$
Indeed at depth $j$ of a grid with $2^{3j}$ time intervals and $2^{2j}$ spatial intervals the maximum of neighboring and parent differences costs at most $C2^{5j/6-j}s_*(M\sqrt{R_q}+\sqrt r)$ by stationarity and the triangle inequality. Stop at unit time mesh. For one last rectangle of spatial width $O(r)$ use the dyadic subdivision on a single spatial row, costing $C\sqrt r$, and the maximum over $O(r)$ unit space-time boxes, costing $C r^{1/6}$. Summing the geometric series proves the bound. Its tail gives uniform tightness on fixed boxes after rescaling once $M$ is bounded.

Use a prescribed end nearest $(vT,T)$ and the minus orientation. For $u\geq U$ take $r=u^\theta R_q$. For $r\leq C_1 s_*$ take $q'=d\pm c r/s_*$ according to the side of the strip first hit in (KC3). Choose the large constant $C_1$ first as below and $c$ small enough that $c C_1\leq q_0$ and the quadratic remainder satisfies $|b(q')-b(d)+v(q'-d)|\leq C c^2r^2/s_*^2$. Since $|q-d|\leq r/(U^\theta s_*)$, choosing $U$ large gives deterministic gain at least $c r^2 s_*/3$ in the numerator of (KC3) at distance $r w$ or more. On the annulus of distances $[2^j r w,2^{j+1}r w]$ the gain is at least $c 2^j r^2 s_*/3$ with $U$ increased for rounding. By (KC4), the probability that the centered terms consume half this gain anywhere in these annuli is at most
$$
 C M^6\sum_{j\geq0}(2^j r)^{3}/(2^j r^2)^6
 \leq C M^6 r^{-9}\,.
$$
Thus on the complementary event the mass staying inside on every fixed grid is at least $1-2e^{-c r^2 s_*/(6\tau)}\geq1/2$.

For $r>C_1 s_*$ use slopes $d\pm c_2$ with $c_2$ fixed inside the available neighborhood, taking $q_0<c_2/2$. This comparison does not use $M$ for those slopes. The gain at distance $l\geq C_1T$ is at least $c_2 l/4$ by taking $C_1$ large compared with the fixed bounds for the flux remainder, $C_0$ and $1/c_2$. At each of $O(T+1)$ integer times the vertical centered displacement along the moving line exceeds a sufficiently small fixed multiple of $l$ with probability at most $C l^{-40}$ by (KC2). The row oscillations over length $O(l)$ cost at most $C l^{-20}$ in probability at this threshold, by the same spatial subdivision now in norm $40$. The maximum over $O((T+1)(l+1))$ unit boxes costs at most $C(T+1)l^{-39}$. Sum on dyadic $l$ beginning at $rw$. By (KC3), except on probability $C T^{-18}$ the retained mass is again at least half. These choices of constants are consistent by first choosing $c_2,q_0,C_1$, then $c$, then $U$. The argument from a fixed start uses $q'=d\mp c r/s_*$ on the corresponding sides and otherwise the same estimates.

Let $Y$ be the centered height increment under test. Let $V$ be the log of the restricted plane integral from assumption 3 times $\tau$, centered at the corresponding endpoint by the plane and flux. On the preceding successful event
$$
 |Y-V|\leq \operatorname{osc}_{|i|\leq 2rw+2} Z_q^-(i,0)+\tau\log2\,,
$$
since replacing the random initial profile by the plane costs at most its oscillation on the strip and at least half its original mass remains in the decreasing limit. For the plus orientation take a prescribed start at zero, let $V$ be $\tau$ times the log of the restricted terminal integral with multiplier $e^{-qy/\tau}$ minus $b(q)T$, and use the oscillation on the terminal row about $vT$. Translate the entire experiment by $6rw+6$ rounded up. The two $V$ values are independent. The two $Y$ values on this single environment differ by the two spatial increments at the time faces, of norm $40$ at most $C s_*\sqrt r$. Consequently for independent copies $Y,\widetilde Y$,
$$
 \mathbb P\{|Y-\widetilde Y|>u s_*\sqrt{R_q}\}
 \leq C u^{-40(1-\theta/2)}+C M^6 u^{-9\theta}+C u^{-20}\,.
$$
Indeed compare both independent copies with their own $V$ and compare the pair of independent $V$ values by the preceding translated experiment. If $u s_*\sqrt{R_q}\leq 2 C_0 T$ then $T^{-18}\leq C u^{-27}$. Above this threshold (KC2) suffices by itself. These comparisons can discard every failed restriction before subtracting, even if a restricted log is infinite. Since $Y$ is centered, Jensen and integration over $u$ give
$$
 M^6\leq C(1+U^6)+C' M^6 U^{6-9\theta}\,.
$$
Absorb the last term. In particular $M$ is bounded independently of $n$.

### Direct inequalities for the kernel

**Proof, notation and localization, proved.** In scaled coordinates let $\epsilon=\tau/(\alpha S)$ and write $k(x,y)=e^{K_N(x,s;y,t)/\epsilon}$ with the time cuts implicit. Write $\mu_s$ for original spatial measure in the scaled coordinate. It is $\gamma W\,dx$ in the continuous case, and counting measure on a grid of comparable density otherwise. Define $h^\pm_\ell$ by subtracting the reference plane at $d$ from $H^\pm_q$, pinning and dividing by $\alpha S$, where $q=d+\alpha\ell/(\gamma S)$. Then
$$
 h^\pm_\ell(x,s)=\ell x+c_N(\ell)s+U_\ell^\pm(x,s),\qquad
 c_N(\ell)\longrightarrow \ell^2/4\,.
$$
For every fixed $\ell$ the centered parts are tight and on a box of bounded time and spatial length $R\geq1$ the oscillation norm of order six is at most $C(\sqrt{1+|\ell|}+\sqrt R)$ by (KC4). We only need finitely many $\ell$ at a time before passing to a subsequence. Denote by $\pi_{x,\ell}^+$ and $\pi_{y,\ell}^-$ the probabilities (KC1) of the opposite point. For example
$$
 \pi_{x,\ell}^+(dy)=k(x,y)e^{(h_\ell^+(x,s)-h_\ell^+(y,t))/\epsilon}\mu_t(dy)\,.
$$

Two consequences of (KC3) will be used uniformly over bounded time ranges and prescribed points on compact sets.

* For fixed $L$ large, the opposite point is within $\delta L$ of the displacement $-\ell(t-s)/2$ from the start, or $+\ell(t-s)/2$ from the end, for $\ell=\pm L$, with mass at least $1-2e^{-c_\delta L^2/\epsilon}$. This holds simultaneously except with limiting upper probability $C_\delta L^{-9}$. Indeed compare with $\ell\pm a$ where $a=c_\delta' L$. At deviation $b\geq\delta L$ the deterministic gain in scaled height is $ab-a^2(t-s)/4+o(1)\geq ab/2$ for small $c_\delta'$. The oscillation bound on successive doubled shells of $b$ gives the stated summable probabilities.
* For $\ell=0$, any $\delta>0$, any desired exponent $A>0$ and arbitrarily small failure probability, every sufficiently short duration gives mass at least $1-2e^{-A/\epsilon}$ within distance $\delta$ of the prescribed point. Use $a$ large and fixed, then duration smaller than $\delta/a$, in the same estimate. The error probability is bounded by the sum over $b=2^j\delta$ of $C(1+a+b)^3/(ab)^6$, which tends to zero. Rounding is unnecessary for the displayed formulas since all comparisons are at available coordinates.

**Proof, lower bound, proved.** Fix a compact endpoint window and durations $\eta\leq t-s\leq C$. Taking $\delta<\eta/8$ and then $L$ large, we may choose a deterministic compact interval $I$ of size $O(L)$ strictly to the right of the entire endpoint window, carrying at least half the mass of $\pi^+_{x,-L}$ and $\pi^-_{y,L}$ respectively on their opposite faces. Indeed both opposite points lie to the right by at least $\eta L/2-\delta L$ except for the preceding small mass. Put $u=h^-_L$ and $w=h^+_{-L}$. Integrate
$$
 k(x,y)k(x',y')\geq k(x,y')k(x',y)
$$
over $x',y'\in I$ against $e^{(u(x',s)-w(y',t))/\epsilon}\mu_s(dx')\mu_t(dy')$. The right side is at least $\tfrac14 e^{(u(y,t)-w(x,s))/\epsilon}$. Evaluate the $x'$ integral on the left over the whole line by calibration. It follows that
$$
 k(x,y)\int_I e^{(u(y',t)-w(y',t))/\epsilon}\mu_t(dy')
 \geq \tfrac14 e^{(u(y,t)-w(x,s))/\epsilon}\,.
 \tag{KC5}
$$
This proves uniform boundedness below of $K_N$ in probability, since the heights are tight on the enlarged compact and $\epsilon\log\mu_t(I)\to0$. The argument gives positivity there even when individual entries can vanish.

**Proof, spatial comparison, proved.** For $x<x'$ both in the enlarged endpoint window use $w=h_L^+$. The law $\pi^+_{x',L}$ puts at least half its mass below $y$. Integrate $k(x,y)k(x',z)\leq k(x',y)k(x,z)$ over $z\leq y$ against $e^{-w(z,t)/\epsilon}\mu_t(dz)$. Interchanging the two starts and using the opposite extreme tilt for the other inequality gives
$$
 h^+_{-L}(x',s)-h^+_{-L}(x,s)-\epsilon\log 2
 \leq K_N(x,s;y,t)-K_N(x',s;y,t)
 \leq h^+_L(x',s)-h^+_L(x,s)+\epsilon\log 2\,.
 \tag{KC6}
$$
The reflected proof works for the terminals. Together with tightness of these heights this proves spatial equicontinuity without a separation requirement on $x,x'$. To bound $K_N$ above on the window integrate in $x'$ over $[x,x+1]$ against $e^{h^-_0(x',s)/\epsilon}\mu_s(dx')$, using (KC6) and the normalization at $y$. This proves boundedness in probability.

**Proof, upper tails in the opposite spatial point, proved.** With arbitrarily high probability the following estimates hold uniformly over the given compact start window and durations in $[\eta,C]$. For every fixed $a>0$ there is a deterministic $C_a$ depending also on the desired failure probability and window such that
$$
 K_N(x,s;z,t)\leq C_a-a|z|\,.
 \tag{KC7}
$$
For $z$ large and positive the upper comparison in (KC6) still works against $x'\in[x,x+1]$, since the required exit mass is to the left of $z$. Integrate in $x'$ as above using $h^-_{-2a}$ to obtain $K_N(x,s;z,t)\leq C'_a+h^-_{-2a}(z,t)$. For $z$ large and negative use $[x-1,x]$ and $h^-_{2a}$. The centered parts on spatial shells $R\leq|z|\leq2R$ exceed $aR$ in absolute value with probability at most $C_a R^{-3}$ for $R$ large by (KC4) and pinning. This proves (KC7) by summation and compact boundedness. It applies also to a free start with fixed terminal by reflection.

**Proof, time continuity and composition, proved.** For a nearby later start time $s'$ use exact composition to write
$$
 k_{s,t}(x,y)=e^{-h^+_0(x,s)/\epsilon}
 \int e^{(h^+_0(z,s')+K_N(z,s';y,t))/\epsilon}
       \pi^+_{x,0;s,s'}(dz)\,.
$$
By (KC7) the integrand exponent before division by $\epsilon$ is bounded above uniformly in $z$ by a constant with arbitrarily high probability. On the compact where $|z-x|\leq1$ it is also bounded below. Take $A$ larger than twice these absolute bounds plus two. Outside $|z-x|\leq\delta$ the preceding short-duration estimate now gives a negligible integral relative to the interior. Inside, use spatial equicontinuity and continuity in probability of the heights uniformly on compacts. Let $\delta$ decrease. The reverse orientation treats the terminal time. These estimates prove tightness and the interpolation assertion.

For two positive durations bounded below, (KC7) on both kernels makes the tail of the composition integral exponentially smaller than the contribution of a fixed compact interval, with arbitrarily high probability. On a compact interval the logarithmic integral times $\epsilon$ differs from the maximum by a quantity tending to zero in probability, since a fixed neighborhood of a maximizer has mass with $\epsilon$ times its absolute log tending to zero, and the spatial moduli are tight. This holds uniformly on compact sets of triples of times and paired endpoints. The identical argument with a stationary height in one factor uses the same summable shell estimate on its centered part, allowing its fixed linear drift by taking $a$ large. Passing to a joint subsequential limit gives attained maximum composition and calibration simultaneously by compact exhaustion. More explicitly the tail bound (KC7) passes on every bounded enlarged window with the same constants by closedness and then on all windows by monotone limits. Let the failure probability decrease to zero. Stationarity, independence on disjoint time intervals and order pass by finite-dimensional convergence and continuity. The time and row estimates pass by lower semicontinuity. In the chosen units $D\gamma/\alpha^2=2$ and the hypothesized independence at $d$ passes jointly with the future kernels.

## Verification for Gaussian white noise

**Proved.** Take $\tau=1$ and $Q$ as in [Theorem 4](gaussian.md). Here $b(d)=d^2/2-\beta^4/24$ by Proposition 7 in [gaussian.md](gaussian.md). Theorem 3 in [heat.md](heat.md) and continuity give order, composition, independent intervals and translation invariance. The stationary hypotheses hold with $D=\beta^2$, $\Lambda=1$, $v=-d$. For (KC2), the stationary input on the first row is independent of the later noise. The first moment of the integral defining $e^{F_q}$ is at most $e^{C(1+T)}$ at $vT$ by the annealed heat kernel and the Brownian exponential moment. Its inverse first moment has the same bound by Jensen with the deterministic heat probability density as in Theorem 4, using (HK2). Hence the tail beyond $C_0 T$ is exponentially small. The reverse orientation has the same bound.

For locality paste a second noise agreeing on the enlarged strip and independent outside. In the integral restricted on a dyadic grid of $m$ pieces, every straight segment between successive retained positions stays at distance at least $r$ from the outside of the enlargement. By (HK5) in [heat.md](heat.md), telescoping the product of the kernels and using independence on successive time intervals bounds the expected absolute change by $4m e^{-2r^2m/T}$ times the deterministic unrestricted plane integral with heat kernels. The decreasing limits therefore agree almost surely. They are measurable with respect to the enlarged strip noise since two conditionally independent copies agree. This proves assumption 3. Reversal symmetry follows directly from (HK1).

**What remains, conditional.** The following section supplies the estimates at the limit for Gaussian noise. The specialized input still required for the Gaussian landscape claim is identification of the limiting law. Uniform integrability of squared point scores is proved below for Gaussian noise only.

## Identification hypotheses for Gaussian noise

**Proved, using only the stationary estimates above.** In the Gaussian model every limit from Theorem 5 satisfies all four properties of [growth.tex, Section 8](../../manuscript/common/growth.tex). We include this verification because Sections 7 and 8 of that draft use the microscopic strip argument twice after proving tightness. For this model one only needs the identification by Propositions 9.1 and 10.1 and the reference process verification in Sections 2 and 12 of that draft. The invocation of those arguments for the final conclusion remains conditional.

**Proof, strong time estimates, proved.** Simultaneous time-space reversal and Brownian preservation are already verified. For Gaussian forcing the shear identity in (HK1), Brownian stationary inputs, the exact quadratic flux and the independent future give the following additional simplification. For either orientation and every $q$, the centered stationary increment along velocity $-q$ has the same law as the centered increment at slope zero along zero velocity for the same duration. Indeed the deterministic heat density ratio contributes exactly the increment of the tilted plane after shifting the Brownian input and completing the square. The stationary initial row may be pinned at the spatial point of the prescribed start since only differences matter. The reflected argument applies for a prescribed end. All the limiting rows at the indices $\ell$ have variance rate two by Theorem 4.

Write $X_{\ell,t}$ for the limiting centered height increment along velocity $-\ell/2$ divided by $t^{1/3}$. Let $M_p$ be the supremum of its norm of order $p$ over limits, both orientations, $\ell\in\mathbb R$ and $t>0$. The time estimate and the shear identity give $M_6<\infty$. For $p\geq6$ with $M_p<\infty$, take coordinates
$$
 (x,s)=(x_0-\ell t u/2+t^{2/3}z,s_0+tu)
$$
and use height unit $t^{1/3}$. On a box of bounded time in $u$ and width $R\geq1$ in $z$, the centered fields at indices $\ell+a/t^{1/3}$, $|a|\leq C R$, have oscillation bounded in norm of order $p$ by
$$
 C'(M_p+\sqrt{p R})\,.
 \tag{KC8}
$$
Indeed for a time displacement $h\leq1$ use the characteristic bound $M_p h^{1/3}$ and a Brownian spatial displacement of norm at most $C\sqrt{pR h}$. The dyadic proof of (KC4) now applies at every depth and the geometric ratio is bounded by $2^{-1/6}$. Constants are uniform in $p$. After subtracting the increment of the plane of index $\ell$, the deterministic part at index $\ell+a/t^{1/3}$ becomes $az+a^2 u/4$.

For independent copies $X,\widetilde X$ of any one $X_{\ell,t}$ and every $b,r\geq1$ one has
$$
 \mathbb P\{|X-\widetilde X|>b\}
 \leq C e^{-c b^2/r}
 + C\left(\frac{C(M_p+\sqrt{pr})}{r^2}\right)^p\,.
 \tag{KC9}
$$
Use the two independently restricted plane integrals from the proof of the time estimate on the approximants, now centered around the characteristic in this frame with radius $r$ and translated by $6r$ in the same units. Locality holds also at this velocity by (HK5). The row errors have Gaussian tails by reflection. In (KC3) use relative indices $a=\pm c_1r$ with $c_1$ small. For a hit at distance $[2^j r,2^{j+1}r]$ the deterministic gain is at least $c_2 2^j r^2$. The oscillation error passes on each fixed shell to the limiting upper probability of the closed event with threshold half this gain. By (KC8) this costs at most
$$
 \left(\frac{C(M_p+\sqrt{p2^j r})}{2^j r^2}\right)^p\,.
$$
The infinite sum can be passed through the upper limit by first discarding the tail using (KC4) in norm six, with $\ell,t,r$ fixed. That tail is bounded by $C_{\ell,t,r}\sum_{j\geq J}2^{-3j}$ uniformly in the approximants. On success the lost mass tends to zero by (KC3). Sum the displayed bound and compare independent copies as before. This proves (KC9).

Taking $r=b$ gives $M_{5p/4}<\infty$ whenever $M_p<\infty$. For the quantitative bound put $r=b/p^{1/3}$ when $b\geq A p^{2/3}$ with $A$ a sufficiently large absolute constant. The last term is bounded by $(CM_p p^{2/3}/b^2)^p+(Cp/b^{3/2})^p$. Integrating with weight $p b^{p-1}$ above the threshold gives
$$
 M_p^p\leq (C_A p^{2/3})^p+(C M_p/A)^p
$$
by centering and Jensen. Thus $M_p\leq C p^{2/3}$. This is the estimate labelled sharp in Section 7 of the draft.

**Proof, rectangles, proved.** After the same shear and centering, consider endpoints at times zero and one and $|z|\leq1$. The upper bound for the limiting score follows from calibration at zero relative tilt. For the lower bound use (KC5) at relative tilts $\pm R$ for $R$ large, in this frame. Require the two extreme exits to lie to the right in an interval of size $O(R)$. The localization argument for (KC5) and (KC8) show that the limiting upper probability of failure is at most $Ce^{-c R^3}$. Indeed use $p$ of order a sufficiently small constant times $R^3$ to bound oscillations at threshold $c_3 R^2$, summing the doubled shells as in (KC9). The same bound controls the heights in (KC5) at scale $C R^2$, using only increments because additive constants cancel. In these units the scaled log of the volume factor still vanishes. Thus the score is bounded below by $-C R^2$ except at that cost. Changing the center and $\ell$ places any two unit intervals in this frame. Completing the square adds the parabolic term up to a bounded remainder. This proves the rectangle estimate of Section 8, even with exponent $3/2$ in the height tail for large thresholds.

**Proof, independence across a cut, proved.** In a duration-one normalized slab split the microscopic noise along the moving line corresponding to spatial zero. Make two independent full noises, each retaining its own half of the original and using an independent copy on the other half. Use one common initial stationary row of slope $d$, independent of all three future noises. In each experiment one may attach the other slopes by conditional sampling. For Gaussian white noise the joint law on the slab is obtained directly by taking the independent Brownian initial condition of the required slope and running the kernel evolution.

For all terminals in a unit interval at distance $j\geq r-1$ on either side of the cut, use (KC3) at relative slopes $\pm c_1j$ to confine at least half the mass in a strip of radius $j/3$ about that interval's center. Enlarge the radius by one for rounding. For large $j$ even its doubled strip lies on the same side. The limiting upper probability of failure for the original or refreshed experiment is $Ce^{-cj^3}$ by the shell calculation for (KC9) with $p$ of order a small multiple of $j^3$. This is uniform over all terminals of the interval by the same oscillation test. The restricted integral with the common random initial profile agrees almost surely in both fields for each prescribed terminal. Indeed the proof using (HK5) works after conditioning on the initial profile, or averaging its finite exponential moments. For a slab of scaled duration $t$, the normalized changes of height therefore differ by at most $2\tau\log 2/(\alpha S t^{1/3})$, tending to zero for fixed $t>0$.

Pass on a finite list of terminals to a joint limit of the three fields and the common initial row. The two refreshed kernels are independent of each other and of the Brownian input. The calibrations pass by (KC7), so the original change agrees with its corresponding refreshed change except on total probability $Ce^{-cr^3}$ by summing over the represented intervals. For each refreshed output discard starts on the other half-line. The cost is at most $Ce^{-cr^2}$, by the rectangle estimate just proved, a diagonal trial and the Brownian reflection bound. Explicitly, on a start interval at distance $l$ from the terminal interval, the deterministic penalty is at least $(l-1)^2$, while the two score errors exceed $l^2/8$ with probability $Ce^{-cl^2}$ and the Brownian oscillation over length $l+2$ does so with probability $Ce^{-cl^3}$. Sum over $l\geq j-2$ and then over $j$. The restricted changes on each side use only increments of the Brownian input on that side. Thus the restricted observations are independent, including the within-side input increments. The coupling bound and the triangle inequality for the two marginals give total variation distance to the product at most $Ce^{-cr^2}$, with larger $C$ for bounded $r$. Countably many dense terminals generate the observations by continuity. The bound passes from finite lists by martingale approximation of indicators. This is property 4 of Section 8.

**Conditional extension beyond Gaussian noise.** The same check works with the two extra assumptions that restrictions inside disjoint doubled strips about the relevant tilted lines are independent and permit the half-plane resampling just used, and that the limiting rows in both orientations have Brownian laws at all slopes. For the latter one may use Section 6 of the draft under its hypotheses. If the exact shear symmetry is absent, the initial moment bound enters instead through $M_p(L)$ of Section 7. The proof of (KC9) then has precisely its weighted version there, since the same shell sum is geometric. No assumption that every positive semigroup has these properties is made here.

## Point scores and other initial profiles

**Gaussian squared scores, proved.** At a fixed pair of scaled endpoints a positive time apart the squared scores $K_N^2$ for Gaussian noise are uniformly integrable along $N\to\infty$. Indeed for $L_0\leq L\leq c S$ the two localization estimates at extreme tilts in (KC5) and (KC6) hold with failure at most $C L^{-9}$ uniformly in $N$ large. The deterministic scaled flux is exactly quadratic and the slopes in (KC4) stay inside the required neighborhood by taking $c$ small. The log of the interval measure times $\epsilon$ is bounded uniformly, since its length is $O(L)$. Except at the same cost, all needed height increments on that strip are at most $C L^2$ in magnitude by (KC4), the sixth moment bound, and the deterministic part of each tilt. Equations (KC5) and (KC6) with the spatial integration at zero slope thus give
$$
 \mathbb P\{|K_N|>C L^2\}\leq C L^{-9}\,.
$$
This suffices up through $L=c S$. For the remaining event the expectation of $Q$ and (HK2) give fourth norm of the raw log score $O(N)$ by integrating exponential tails above $C N$. Hence the scaled fourth norm is at most $C S^2$. The contribution to its second moment above the last threshold is at most $C S^4 S^{-9/2}=o(1)$ by Cauchy–Schwarz. The same argument holds for every compact set of pairs with positive minimum duration as a bound uniform over deterministic pairs, without a supremum inside the expectation.

**Transfer to initial profiles, proved.** For a fixed starting time, let $f_N$ be initial heights in the scaled moving coordinates after the same plane subtraction. Assume joint locally uniform convergence in law along the subsequence with $K_N$ to a continuous finite $f$ and $K$, and that $\sup_x f_N(x)/(1+|x|)$ is bounded above in probability. Then the rescaled log integrals converge jointly and locally uniformly for positive elapsed time to
$$
 \sup_x\{f(x)+K(x,s;y,t)\}\,.
$$
Indeed first bound the positive growth coefficient by a fixed constant with arbitrarily high probability. Apply (KC7) at a larger constant to remove the tails, using a compact interval about zero as a lower trial. On the remaining compact set use the compact log-integral argument following (KC7). In the Gaussian case this applies to flat data in the moving coordinates, deterministic linear tilts and independent Brownian inputs. Convergence of spatial derivatives in the sense of distributions follows by integration against the derivatives of compactly supported smooth tests. No pointwise convergence of derivatives is asserted.
