# A spatial test at one finite time from a plane

Use the notation of the [local growth draft](../../manuscript/unified/unified.tex) and let $G$ be the symmetric growth difference at slope $d$. Suppose that for some $1<\beta_1\leq\beta_2<\min(3,p)$ and $0<c\leq C$, $G$ is positive on $(0,r_0]$ and
$$
 c(r/u)^{\beta_1}\leq G(r)/G(u)\leq C(r/u)^{\beta_2}
 \qquad(0<u\leq r\leq r_0).
 \tag{FH1}
$$
Here $p>2$ is the power used in the maximum estimate of Theorem 1.1. These bounds allow a slowly varying factor and unknown power. Since we will use convexity from Section 2, $G(r)=o(r)$ gives differentiability at $d$ and we set $v=-b'(d)$.

Start at a deterministic admissible approximation to the plane $dx$ within the allowed bounded rounding error, and write $F(z,t)$ for the output at $z+vt$ minus $d(z+vt)+tb(d)$, evaluating on actual sites. For integer $m$ take $\beta_2<\beta_3<p$ and $H_m$ nearest $m^{(1+\beta_3)/2}$. Let $j$ be nearest $vH_m$ and define on $[0,2m]$
$$
 X_m^{\rm flat}(x)=F(j-vH_m+x,H_m)-F(j-vH_m,H_m).
$$
For a path law on this interval let $e_m$ be the normalized expected uniform cost of interchanging the two halves, as in [the cut test](periodic.md). Use interpolation in lattice space.

**Theorem, proved conditional on Section 2, the cut test and the hypotheses below.** Assume Theorem 1.1 except for the Brownian limit. In the regular profiles use $W_0=S^2$. Assume (FH1) and either of the following conditions.
* On the space and time lattice each update is a monotone function of two neighboring parents $i-1,i$, commuting with constants, with the same noise used for all the input profiles.
* For every $K<\infty$, at every fixed moment order the oscillation of $F$ on each unit box up to $H_m$ in $|z|\leq m^K$ has norm at most $m^{o(1)}$ uniformly in the box.

Then one may test both nondegeneracy and interchange on $X_m^{\rm flat}$ alone. More precisely, if
$$
 \liminf_{m\to\infty}\frac{E|X_m^{\rm flat}(m)|}{\sqrt m}>0,\qquad
 e_m(X_m^{\rm flat})\longrightarrow 0,
 \tag{FH2}
$$
then the Brownian limit with slowly varying variance and Theorem 20.1 hold. If $e_m(X_m^{\rm flat})=O((\log m)^{-2-\epsilon})$ for some $\epsilon>0$, one may weaken the lower limit to an upper limit, and the variance rate and curvature are both finite and strictly positive as in Theorem 18.1.

This concerns the spatial statistics of the dynamically generated finite row. Under the hypotheses no equilibrium likelihood, first moment prediction, or comparison with an explicit equilibrium distribution is required. Existence and the stated spatial upper moments of stationary rows at nearby slopes are still assumed. The finite time has been chosen sufficiently long to eliminate the influence of the plane and sufficiently short that the maximum error is negligible compared with $\sqrt m$.

## Proof

**Proved step 1. Scales.** Write $H=H_m$. Take $S$ solving $H=S/G(1/S)$ and $W=S^2$. Monotonicity and continuity of $G$ give such a choice for large $m$, and (FH1) gives
$$
 c' m^{1/2+\gamma}\leq S\leq C' m^{(1+\beta_3)/(2(1+\beta_1))},
 \qquad
 \gamma=\frac{\beta_3-\beta_2}{2(1+\beta_2)}>0.
$$
Fix $\tau>0$ smaller than $\gamma/4$ and $(p-\beta_3)/(4(p+1))$. Put $a=m^\tau/S$. Reflect the spatial coordinate if needed so $\Delta(a)\geq G(a)$, and set
$$
 P=H\Delta(a),\qquad L=P/a,\qquad \sigma=\sqrt m\,m^{-\tau}.
$$
Reflection changes the terminal interval to one lying within $|z|\leq 2m+2$ and may reverse the parent order, which is immaterial. The bounds are
$$
 c S m^{\tau\beta_1}\leq P\leq C S m^{\tau\beta_2},\qquad
 c W m^{\tau(\beta_1-1)}\leq L\leq C W m^{\tau(\beta_2-1)} .
$$
In particular $m/L\to0$ and $\sigma/H^\alpha$ grows by a positive power.

Take a power $p_0\in(\max(2,\beta_2),\min(3,p))$. In Section 2 use the upper slope bound with coefficient $C G(1/S) S^{p_0}$, which diverges by (FH1). That bound for $|u|\geq1/S$ follows from (FH1) since $p_0>\beta_2$, and for smaller $|u|$ from monotonicity of $G$. The auxiliary height scale at duration $H$ is comparable to $S$. Consequently for a stationary profile of slope $d+\theta$ with $|\theta|\leq a$, pinned at zero, the supremum of its centered deviations from its mean plane on $|z|\leq B L$, $0\leq t\leq H$ has each fixed norm at most
$$
 C_{k,B} S(1+m^{\tau(p_0-1)/2}+\sqrt{L/W}).
 \tag{FH3}
$$
This is smaller than $P$ by a positive power since $(p_0-1)/2<1<\beta_1$. Thus for every fixed $\epsilon_0>0$ and $B<\infty$, the deviations exceed $\epsilon_0 P$ with probability $O_k(m^{-k})$ for every $k$. All widths and durations are polynomial in $m$.

**Proved step 2. The plane remains between the required margins.** In the moving coordinates with the common plane subtracted, we claim for every fixed $0<\epsilon_0<1$ that
$$
 \Pr\left(\sup_{0\leq t\leq H,\ |z|\leq 6L}|F(z,t)|>\epsilon_0 P\right)
 =O_k(m^{-k})
 \tag{FH4}
$$
at every fixed power. Run a central stationary trajectory $U$ and two more of slopes $d\pm a$ in the same noise. Lower the latter by $12P$ up to rounding. On the base they dominate both the original plane and $U$ outside $|z|\leq 20L$ except on an event of the stated probability. Indeed the excess of the appropriate line on doubled intervals at distance $R\geq20L$ is at least $c aR$, and the spatial centered suprema cost $C_k\sqrt R$. The ratio at $20L$ grows by a positive power since $a^2L=aP\geq c m^{\tau(1+\beta_1)}$. Sum over the doubled distances. Inside $|z|\leq20L$, a shift of $\epsilon_0 P/4$ in either direction suffices to order the central and plane bases by (FH3). Throughout the smaller box the two lowered trajectories lie below $-2P$ since $H\Delta(\pm a)\leq2P$, with the same failure estimate. Compare the plane with the maximum of the shifted central and lowered rows, then the central row with the analogous maximum using the plane. The errors for the two lists are at most $\epsilon_0 P/4$ outside the stated failure probability by (1.6), covering with polynomially many translated boxes and using arbitrarily high moments. Bound the central deviations by $\epsilon_0 P/4$ once more and absorb rounding. This gives (FH4).

**Proved step 3. Comparing the terminal increments.** Use independent initial rows with common future noise, retaining $U$ and adding trajectories $V,Y$ at slopes $d+a,d+\lambda a$. Take $0<\lambda<1/4$ small enough that
$$
 H\Delta(\lambda a)\leq 2c^{-1}\lambda^{\beta_1}P\leq \lambda P/20 .
$$
Use (FH3) and (FH4) with $\epsilon_0=\lambda/1000$ on the moving box of radius $6L$. Require the maximum errors for $V,Y$ at the terminal interval for all integer shifts through $20P+2$ in absolute value to be at most $\sigma$. The failure probability is $O_k(m^{-k})$ at all orders by (1.6) and the polynomial gap for $\sigma/H^\alpha$. For the second update condition of the theorem require also oscillations of $V-U$ and $V-F$ on all fixed enlarged unit neighborhoods to be at most $\sigma$, possible to the same accuracy by the unit hypothesis and a polynomial covering.

For $A=U,F$ separately, $V-A$ cannot decrease by more than $12\sigma$ between ordered points of the terminal interval on this event. Indeed shift $V$ up or down to make it exceed $A$ by $5\sigma$ at the first point and lower $Y$ by $\lambda P/2$, rounding within one. The first shift is $-P$ up to at most $\lambda P/100$ for all large $m$. At the base the shifted $V$ lies below $A$ for $z\leq3L/4$ in the box and the shifted $Y$ lies above $A$ for $z\geq 3L/4$. At the terminal interval the shifted $Y$ lies below $A$ by at least $\lambda P/4$. The shifted $V-A$ has strictly negative and positive signs respectively in the strips $[-6L,-4L]$ and $[4L,6L]$ throughout. If the claimed decrease occurred, one would have $V-A>3\sigma$ and $A-M>3\sigma$ at the ordered terminal points, where $M$ evolves from the maximum of the shifted $V,Y$. Round the threshold down once for integer heights.

Under the unit oscillation hypothesis, trace the two violations to the base by the dividing collar in step 5 of [the cut test](periodic.md). Under the two-parent hypothesis each violation gives a violation of the same type at one of its parents by local monotonicity and constant shifts. The two parents cannot coincide since $M\geq V$. They preserve the same strict order since each parent pair consists of two neighboring sites. They stay in the box by the signs in the two strips and bounded one-step displacement. In both cases the base requirements exclude such an ordered pair. This proves the bound on decreases.

Let $D_U=V-U$ and $D_F=V-F$ before the constant shifts. The oscillation of each on the interval is at most its signed increment plus $24\sigma$. For $D_U$ the unconditional mean increment is $2ma$. For $D_F$ it is $2ma+O(1)$. Indeed translating the deterministic input by the length of the interval changes it only by a constant up to bounded rounding, so equivariance, order and commutation with constants give the same statement for the mean outputs. In continuous space use the allowed translations and in lattice space use integral displacement. All these variables have norms bounded by a polynomial on this box. For $F$ this follows as well from the envelope comparisons in step 2 by increasing the central shift and the magnitude of the auxiliary lowering with the size of the required error as detailed below. The exceptional events are therefore negligible by Hölder. Adding the two estimates yields
$$
 E\sup_{0\leq x\leq 2m}|X_m^{\rm flat}(x)-X^{\rm stat}(x)|
 \leq 4ma+48\sigma+O(1)\leq C\sqrt m\,m^{-\tau}
 \tag{FH5}
$$
where $X^{\rm stat}$ is the centered terminal increment row of $U$ in the same interval, repinned at the same endpoint.

Here are details for the moment controls used in this step. For $u\geq1$ in step 2 lower the auxiliary rows by $12uP$, use base radius $20uL$, shift the central row or plane by $uP$ in either comparison and allow errors $uP$. The spatial base deviations up to $20uL$ have norm $O_k(\sqrt{uL})$ and the exterior estimates acquire at least $u^{-1/2}$ per moment power. On the original box use (FH3) at threshold $uP$. The auxiliary outputs there are below $-2uP$ under these bounds. The maximum errors for these deterministic shifts have unchanged norm bounds. Thus $\Pr(\sup |F|>4uP)\leq C_k u^{-k}$ for every $k$, after increasing moment orders. This gives the polynomial bounds.

**Proved step 4. Using the first absolute moment.** By (FH5) the normalized first absolute moments of the two terminal displacements differ by $O(m^{-\tau})$. A positive lower or upper limit therefore also gives a positive corresponding limit for $E X(m)^2/m$ by Cauchy–Schwarz in the stationary row. The normalized interchange costs differ by at most $C m^{-\tau}$ as well, by the Lipschitz constant three of $C_m$ and the triangle inequality on couplings. Now apply [the cut test](periodic.md).

**Proved additional case.** If one assumes in addition that both $\Delta(a)$ and $\Delta(-a)$ are bounded below by $c_0 G(a)$ near zero for a fixed $c_0>0$, the use of the first absolute moment in (FH2) may be replaced by the second moment divided by $m$. Indeed apply step 3 in both directions with $P$ redefined respectively and constants adjusted by $c_0$. The one-sided drops give upper and lower bounds on each terminal increment of $F$ by the corresponding increments of two tilted profiles within $12\sigma$. The supremum of their increments has every fixed norm $O_k(\sqrt m)$ by the spatial estimates and $ma=O(\sqrt m)$. On the exceptional event use the polynomial bounds. Thus $X_m^{\rm flat}(m)/\sqrt m$ is bounded in fourth norm and interpolation proves the assertion.

**Open scope.** The proof tests on a deterministic plane do not derive the required interchange estimate from the local rule. For the second alternative of the theorem they additionally require control of microscopic oscillations of the plane output. These assumptions are separate from the moment and existence hypotheses for stationary rows.


## A qualitative version with no extra local assumption

For $K\geq1$ put $S=\sqrt{K m}$ and $H_{m,K}$ nearest $S/G(1/S)$. Let $X_{m,K}^{\rm flat}$ be defined as above at this duration. The following variant uses a family of durations and the growth function, but no separate bound on microscopic oscillations of the plane.

**Corollary, proved conditional on the same sections as the theorem.** Assume the hypotheses of the theorem through (FH1), omitting both alternative assumptions about the update or the plane output. If
$$
 \liminf_{K\to\infty}\liminf_{m\to\infty}
 \frac{E|X_{m,K}^{\rm flat}(m)|}{\sqrt m}>0,\qquad
 \limsup_{K\to\infty}\limsup_{m\to\infty} e_m(X_{m,K}^{\rm flat})=0 ,
$$
then the spatial Brownian limit with slowly varying rate holds and Theorem 20.1 applies.

**Proved step 1. Tightness of the plane without Brownian support.** Use the scales $S,W=S^2,H_{m,K}$ with $K$ fixed. This argument works also whenever the scaled stationary trajectories have the tightness, envelopes and negligible maximum errors in Sections 2–3. We prove tightness of the scaled plane trajectories $F$ on a fixed moving compact box of scaled radius $B$ up to a fixed scaled time, with continuous limits. Work along a subsequence on which the pinned scaled central input converges to $Y$. Tightness and continuity of stationary trajectories and the envelopes follow from (FH1) and Section 2 as in step 1 of the theorem.

Fix an error tolerance $\eta>0$ in probability and $0<\delta<1$ in scaled height. Use independent central and auxiliary rows, the latter at scaled slopes $\pm100$. With probability at least $1-\eta$ for all sufficiently large $m$, their scaled deviations from their initial mean lines have absolute values at most $M+|x|$ throughout the horizon, for some deterministic $M=M(\eta,B)$. Increase $M$ if necessary for bounded rounding. Take $J=10(M+B+1)$ and lower both auxiliary rows by $50J$. Their maximum on the base dominates the central input and the zero plane outside $[-J,J]$, and even dominates $1+|x|$ there. The two auxiliary trajectories are below $-30J$ in the target box. Inside the base interval the plane plus $3J$ dominates the central row. By order and the maximum estimate, the plane output in the target is therefore at least $-5J$ outside additional probability tending to zero. These comparisons use deterministic shifts and a finite list of tests, with scaled errors $o_{\Pr}(1)$ by $\beta_2<p$.

For every $\lambda>0$ we claim that
$$
 \Pr\left(\sup_x [Y(x)-\lambda|x|]<\delta\right)>0 .
 \tag{FH6}
$$
The supremum is attained almost surely by sublinear growth, which follows by the spatial supremum moments on doubled intervals. For each realization a rational point $q$ approximates the maximum within $\delta/2$. The triangle inequality gives
$$
 Y(q+x)-Y(q)\leq \delta/2+\lambda|x| \qquad(x\in\mathbb R).
$$
At least one rational $q$ works with positive probability. Stationary increments give (FH6). By continuity at zero there is a deterministic finite $A>1$ such that, with positive probability on the same event,
$$
 Y(x)>-\delta-A|x|\qquad (|x|\leq 2J+2).
$$
Take $\lambda=\delta/(4J)$. The two strict inequalities with slack $2\delta$ hold with probability bounded away from zero for the microscopic scaled profiles at all sufficiently large $m$. For the upper bound in (FH6) use convergence on compact sets and uniformly small probabilities of a violation farther out by summing the spatial supremum bounds on doubled intervals. The lower bound is an open condition on a compact interval.

Choose a finite grid of centers $x_i$ covering $[-J,J]$ within distance $\delta/A$. At each center use sufficiently many independent stationary rows, repinned there, to ensure, with failure probability at most $\eta$, that at least one row $Y_i$ has both bounds just obtained relative to this center. Translation and rounding to the nearest site do not change the uniform positive probability. For each choice the corresponding base profile lies below $4\delta$ on $[-J,J]$ and below $1+|x|+4\delta$ elsewhere. On the compact base it lies above $f_i-3\delta$, where $f_i(x)=-A|x-x_i|$. Allowing an additional $\delta$ for rounding for large $m$, all these are tests in the hypothesis on the evolution of a maximum. In particular the raw slopes of $f_i$ differ from $d$ by $O(A/S)$.

Write $K$ temporarily for the scaled evolution and $Z_\pm$ for the lowered slants. The base orders give in the target
$$
 K Y_i\leq \max(K0+5\delta,K Z_+,K Z_-)+o_{\Pr}(1),\qquad
 K f_i\leq \max(K Y_i+4\delta,K Z_+,K Z_-)+o_{\Pr}(1).
$$
The exterior in the first comparison is handled by the slants after increasing $J$ or directly by their base lower bound $50|x|-M-|x|$ for $|x|\geq J$. The maximum of the $f_i$ plus $2\delta$ dominates the zero plane on the compact base. Outside that base use the same slants. Thus
$$
 K0\leq\max\big(\max_i K f_i+2\delta,K Z_+,K Z_-\big)+o_{\Pr}(1).
$$
To justify the finite maximum here, take pairwise maxima of the deterministic tents, each intermediate maximum again a regular deterministic test, and apply (1.6) successively. Rounding changes such a maximum by only a bounded microscopic error, absorbed by order. In the comparisons involving rows one can take the estimates for every candidate before choosing a successful one, since their total number is fixed for given $\eta,\delta$.

The auxiliary outputs are strictly below $K0-10J$. The last three bounds put $K0$ within $7\delta+o_{\Pr}(1)$ in uniform norm of a maximum of a sublist of finitely many tight stationary trajectories outside failure probability $2\eta+o(1)$. Maxima do not increase the greatest modulus of continuity. Taking $\eta,\delta$ arbitrarily small proves the assertion, including vanishing microscopic unit oscillations in units of $S$.

**Proved step 2. A long but finite observation.** Use steps 1–3 of the theorem with $S=\sqrt{Km}$, $a=K^{1/4}/S$, $H=H_{m,K}$ and $\sigma=\sqrt m/K$. Take $K$ large and fixed first. The bounds for $P/S$ and $L/W$ and the estimates (FH3)–(FH4) hold with $m^\tau$ replaced by $K^{1/4}$. More precisely the probabilities for the mean margins have upper limits $O_k(K^{-k})$ at every order, since $\beta_1>1>(p_0-1)/2$ and $\beta_2<p$. For this fixed $K$ all maximum errors divided by $\sigma$ tend to zero in probability even after the polynomial union over integer shifts. By step 1 the unit oscillation test also succeeds with probability tending to one, since $\sigma/S=K^{-3/2}$ is fixed. The moment bounds used on the exceptional events after division by $\sqrt m$ are polynomial in $K$, as seen by increasing all margins by $u$ as in step 3 above. Consequently
$$
 \limsup_{m\to\infty} \frac1{\sqrt m}
 E\sup_{0\leq x\leq2m}|X_{m,K}^{\rm flat}(x)-X^{\rm stat}(x)|
 \leq C K^{-1/4}
$$
for large $K$. Apply the triangle inequalities of step 4 and let $K\to\infty$.

