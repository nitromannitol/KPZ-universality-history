# The response of a stationary row to a change of slope

Let $P_q^m$ be the law of the spatial increments of the initial row of slope $q$ on $[0,m]$, for integral $m\geq 1$. On a lattice record the $m$ consecutive increments. In continuous space record the whole continuous path pinned at zero. Write $X_m$ for the displacement between the two ends minus $dm$, $V_m(q)$ for its variance at slope $q$, $D_m=V_m(d)/m$ and $E_d$ for expectation at slope $d$. For $0<r$ sufficiently small write
$$
 R_{m,r}=\frac{1}{r^2}\left(\frac{d(P_{d+r}^m+P_{d-r}^m)}{dP_d^m}-2\right).
$$
Use infinite second norm if the density does not exist. This is a symmetric change of slope. It is enough to know its squared norm, four times the chi-squared divergence of the equal mixture from the center law divided by $r^4$.

**Theorem 1, conditional on the hypotheses below and the indicated parts of the [local growth draft](../../manuscript/unified/unified.tex).** Assume the hypotheses of Theorem 1.1 there except for the Brownian limit. In the regular profiles use $W_0=S^2$. Assume $\liminf_m D_m>0$ and
$$
\begin{aligned}
 &\limsup_{m\to\infty}\frac{E_d X_m^4}{m^2 D_m^2}\leq 3,\\
 &\liminf_{m\to\infty}\liminf_{r\downarrow0}
 \frac{V_m(d+r)+V_m(d-r)-2V_m(d)}{m^2 r^2}\geq 0,\\
 &\limsup_{m\to\infty}\limsup_{r\downarrow0}
 \frac{D_m^2 E_d R_{m,r}^2}{m^2}\leq 2.
\end{aligned}
\tag{LSR1}
$$
Then $D_m$ is slowly varying, the initial profile centered at $d$ on scale $m$, divided by $\sqrt{mD_m}$, converges locally uniformly in law to standard two-sided Brownian motion, and Theorem 20.1 of that draft applies without the prediction assumption.

In addition,
$$
 b(d+r)=b(d)+b'(d)r+l r^2+o(r^2),\qquad 0<l<\infty,
 \tag{LSR2}
$$
under either of the following extra conditions.

1. A terminal at duration $T\geq1$ and displacement nearest $vT$ from its pin uses only initial data within distance $C T$ of the pin, where $v=-b'(d)$. The local comparison principle holds also with a convex combination of two trajectories on the upper side of the comparison.
2. For the stationary tests the evolution preserves maxima exactly or is the logarithm, times a fixed temperature $\tau>0$, of a positive linear map applied to the exponential of the input divided by $\tau$. Also $\|R_{m,r}\|_2\leq C m$ for large $m$ and $0<r\leq m^{-\nu}$, for some finite $\nu>0$. For finite propagation as in part 1 one can omit this last bound.

In particular $S(T)^3\sim l D(S(T))^2 T$ in the units of Theorem 20.1. For $D_m\to D$ this gives $S(T)\sim(lD^2T)^{1/3}$.

The convergence in Theorem 1 uses the moment and comparison estimates of Sections 2 and 20–21 of the draft, then its passage from the chosen radii to all scales. The comparison with the reference evolution for curvature uses Sections 6–7 and 18. The proof below supplies the spatial limit on the chosen radii, and gives an argument for curvature without a rate of spatial convergence. No estimate of the law after cutting a row into independent halves is assumed. For a first-order alternative requiring only two scalar inequalities see Theorem 2 below.

The quantity in the second line of (LSR1) is the symmetric second difference of the variance rate divided by $m r^2$. For example it tends to zero if $q\mapsto V_m(q)/m$ has bounded second derivatives near $d$ uniformly in $m$. The two other bounds are attained in the limit for a row of independent identically distributed increments in a smooth one-parameter exponential family parametrized by its mean. The last bound requires asymptotic efficiency for estimating a second-order change of slope. This is a real restriction on the unknown laws. The theorem does not derive it from the spatial moment estimates.

The proof uses two facts. First, two independent initial profiles run in the same noise determine the same small spatial oscillations at a fixed positive time, up to a difference of locally bounded variation. Localizing the noise at two separated terminals now gives deterministic quadratic variation for every limiting row, before any martingale assertion. Second, the response on an interval projects to the response on each subinterval. The constants in (LSR1) turn this consistency into a conditional identity for squares. It gives orthogonality of two increments even after testing against the entire intervening row. To turn that identity into prediction we weight the law by the last increment and read the earlier row backwards.

## 1. Deterministic quadratic variation before prediction

**Lemma 1, proved conditional on Section 2 and the comparison in Sections 20–21.** In this section assume only the hypotheses of Theorem 1 before (LSR1), including the positive lower bound on $D_m$. At the chosen radii of Section 2 use the auxiliary normalization of Section 20, so $S_n=1/r_n$, $W_n=S_n^2$, $T_n=S_n/(4G(r_n))$. Let $Y$ be a subsequential limit of the centered row divided by $S_n$ on spatial scale $W_n$. Write $V(s)=E Y(s)^2$ for $s\geq0$, pinning $Y(0)=0$. For every sequence $\delta\downarrow0$ along which $V(\delta)/\delta\to D_0$, the measures
$$
 \sum_{j\in\mathbb Z} [Y((j+1)\delta)-Y(j\delta)]^2\,\delta_{j\delta}
 \tag{LSR3}
$$
converge on bounded intervals to $D_0\,dx$ in probability. Their masses on fixed bounded intervals converge in every finite norm. The same holds on shifted grids and after reflection.

**Proved step 1. Common noise.** We have
$$
 c s\leq V(s)\leq C s,\qquad
 \|Y(x+s)-Y(x)\|_k\leq C_k\sqrt{s}\qquad(s>0,\ x\in\mathbb R,\ k\geq1).
$$
These follow from the assumed spatial moments and lower variance, with uniform integrability. Rounding sites costs $O_k(1/S_n)$ in norm. The increments are stationary. We may adjoin the joint trajectories on $[0,1]$ from Sections 20–21 by further extraction. With independent central initial rows in common future noise denote two such trajectories by $U,\widetilde U$. At each fixed positive time $h\leq1$ their row marginals have law $Y$ modulo constants. The joint increments in space are stationary, by translation, repinning and commutation with constants before taking limits.

Here are details on the use of Section 20 without prediction. Its estimate for $L_M$ at large tilts uses the spatial moments and convexity, with no spatial martingale. In the comparison of three stationary rows it excludes simultaneous bounded deficits at the two ends by
$$
 0\geq \tfrac12 E|Y(h a_+)-Y(h a_-)|-h\max(b_+,b_-).
$$
The first term is bounded below by $c'\sqrt h$ since $a_+>a_-$ and the variance lower bound above interpolates with the fourth moment. This is the only use there of the linear variance formula after extracting the rows. The two alternatives and the ordered comparison of Section 21 therefore still apply. In particular $L=U(\cdot,h)-\widetilde U(\cdot,h)$ has bounded variation on a neighborhood of almost every point almost surely. By differentiability almost everywhere of functions of bounded variation and Fubini, $L$ is differentiable almost surely at almost every deterministic point. Stationarity of its increments extends this to each fixed point. Thus
$$
 \sup_x\left\|\frac{L(x+\delta)-L(x)}{\sqrt\delta}\right\|_k\longrightarrow0
 \qquad(1\leq k<\infty).
 \tag{LSR4}
$$
Indeed all norms in this supremum coincide, and the increment bound at order $2k$ gives uniform integrability.

**Proved step 2. Two separated observations.** Fix $a>0$ and $\epsilon>0$. For every pair $x,y$ at distance at least $a$, we can use one time $h>0$ depending only on $a,\epsilon$ and couple $U$ with two further independent central inputs. Denote their trajectories in the original noise by $U^x,U^y$. At time $h$ these last rows agree, modulo constants on the respective intervals of radius $a/40$ about $x,y$, with two independent copies of $Y$ except on an event of probability at most $\epsilon$.

To see this, use two disjoint moving cylinders of radii $a/5$ in scaled space about the two observations. Redraw the two exteriors independently, retaining the initial copies and the noises in the respective cylinders with their fixed microscopic collars. The resulting complete copies are independent. Compare each to the run of its own input in the original noise. The bases agree. At each center use auxiliary stationary rows of scaled slopes $\pm M$ with $M$ integral, lowered by $Ma/10$ there, in each of the two noises. On the collars they exceed the central trajectory and on the smaller terminal interval they lie below it with probability as close to one as desired. Indeed their mean corrections over time $h$ are at most $C h(1+M)^p$, and Section 2 bounds centered oscillations in the box at every high fixed order by
$$
 C_k\left[\sqrt a+h^{1/(p+1)}\sqrt{1+(M h^{1/(p+1)})^{p-1}}\right]
$$
in the limit, after enlarging $C_k$ for the fixed box proportions. First take $M$ large compared with $(1+\sqrt a)/a$ and the desired probability constant, then $h$ small for this $M$. Use the margin $Ma/40$ in the comparisons. Order on the base and collars and the maximum estimate give the two inequalities on the smaller terminal interval up to an error tending to zero in probability. Indeed $T_n^\alpha/S_n\to0$ and $W_n/T_n^2\to0$. Passing to the limit gives the claimed coupling by closedness of agreement. This construction only needs finitely many trajectories for each pair. The marginal pairs $(U,U^x),(U,U^y)$ can be kept equal in law to $(U,\widetilde U)$ by taking the same extracted sequence and adding the localized copies thereafter.

**Proved step 3. The sums.** Let $A_\delta(x)=(Y(x+\delta)-Y(x))^2/\delta$. Its fixed moments are uniformly bounded. On the time $h$ row use (LSR4) at the two sites to replace both normalized squares in a covariance by the corresponding squares from $U^x,U^y$ at cost $o_{\delta\downarrow0}(1)$ uniformly in the sites. By step 2 replacing those by independent copies costs at most $C\sqrt\epsilon$ by Cauchy–Schwarz. Let $\delta\downarrow0$, then $\epsilon\downarrow0$. This proves
$$
 \lim_{\delta\downarrow0}\ \sup_{|x-y|\geq a}
 |\operatorname{Cov}(A_\delta(x),A_\delta(y))|=0 .
$$
In the variance of a mass in (LSR3) on an interval of length $J$, pairs closer than $a$ contribute at most $C(J+\delta)(a+\delta)$ by the fourth moment. All other pairs give a vanishing contribution for fixed $a$. Send $a\downarrow0$. The expectation tends to $J D_0$, and uniform higher moments give convergence in every finite norm. Step-function approximation now also gives convergence against random continuous weights with bounded moments of the supremum of all fixed orders, in first mean. Indeed approximate by a deterministic partition with random sampled values, and bound the error by the modulus of the weight times the total mass. The increment estimates imply these supremum moments for $Y$ on bounded intervals by dyadic chaining.


## 2. Projecting the symmetric response

**Proved step 1. A square.** The mean of $R_{m,r}$ is zero. Pairing it with the square of $X_m$ gives exactly
$$
 E_d R_{m,r}X_m^2=2m^2+
 \frac{V_m(d+r)+V_m(d-r)-2V_m(d)}{r^2}.
$$
By Cauchy–Schwarz and (LSR1) the normalized fourth moment converges to three. Indeed $E_d[(X_m^2-mD_m)^2]/(m^2 D_m^2)$ is at most $2+o(1)$ and its product with $D_m^2 E_d R_{m,r}^2/m^2$ is at least $4-o(1)$ in the iterated limits. Expanding the square gives
$$
 \lim_{m\to\infty}\limsup_{r\downarrow0}
 \frac1m\left\|R_{m,r}-\frac{X_m^2-mD_m}{D_m^2}\right\|_2=0.
 \tag{LSR5}
$$

Let $A$ be a bounded interval of positive length. Write $X(A)$ for the increment of $Y$ across $A$ and $\mathcal F_A$ for its internal increments. Define
$$
 Q_A=\frac{X(A)^2-V(|A|)}{[V(|A|)/|A|]^2}.
$$
For each pair of such intervals $A\subset B$ we obtain
$$
 E[Q_B\mid\mathcal F_A]=Q_A,\qquad E X(A)^4=3V(|A|)^2 .
 \tag{LSR6}
$$
Indeed before scaling, the density difference on $B$ projects to that on $A$ because at every slope both come from the same stationary increment law. Round scaled endpoints to nearest sites consistently. Test by a bounded continuous function of finitely many scaled increments within $A$. For each $n$ take $r\downarrow0$ first and use (LSR5) on both intervals after dividing by $W_n$. Then send $n\to\infty$. The moments pass by uniform integrability. The squared increments have coefficients converging by the same argument. Exhaust cylinder tests to obtain (LSR6).

**Proved step 2. The variance is linear.** For $x>0$ set $B=Y(x)$ and $C=Y(x+\delta)-Y(x)$, and write $\Delta F(x)=F(x+\delta)-F(x)$. Test (LSR6) on the prefix $[0,x]$ by $B^2$. It gives
$$
 2 E[B^3 C]+ E[B^2 C^2]=V(x)\Delta V(x)+2x^2\Delta[(V(x)/x)^2].
$$
Subtract twice this identity from the fourth moment difference in (LSR6) to obtain
$$
 4E[B^2 C^2]=2\Delta(V^2)(x)+(\Delta V(x))^2
 -4x^2\Delta[(V(x)/x)^2]-4E[BC^3]-E[C^4].
 \tag{LSR7}
$$
On each bounded interval $|\Delta V(x)|\leq C\delta(1+|\log\delta|)$ for $0<\delta<1/2$. Indeed
$$
 V(x+2\delta)-2V(x+\delta)+V(x)
 =2E[(Y(x+2\delta)-Y(x+\delta))Y(\delta)]
$$
has absolute value at most $C\delta$. Use $\Delta_\delta V=\tfrac12\Delta_{2\delta}V+O(\delta)$ successively to unit scale.

Sum (LSR7) on a grid between fixed $0<a<b$ along a sequence from Lemma 1, ignoring a final remainder of length less than $\delta$. The squared differences sum to $O_{a,b}(\delta(1+|\log\delta|)^2)$ and the final two terms to $O_{a,b}(\sqrt\delta)$ by spatial moments. The left side converges by the weighted version of Lemma 1. Summation by parts therefore gives
$$
 4D_0\int_a^b V(x)\,dx
 =-2[V(b)^2-V(a)^2]+8\int_a^b\frac{V(x)^2}{x}\,dx.
$$
The positive continuous function $V$ is differentiable on $(0,\infty)$ by this identity and $V'=2V/x-D_0$. Thus $V(x)=D_0x+c x^2$. The two linear bounds of Lemma 1 give $c=0$.

**Proved step 3. A conditional product.** For three successive intervals $A,B,C$, with $B$ of positive length, we have
$$
 E[X(A)X(C)\mid\mathcal F_B]=0 .
 \tag{LSR8}
$$
Indeed by linearity of $V$ the difference
$$
 D_0^2(Q_{A\cup B\cup C}-Q_{A\cup B}-Q_{B\cup C}+Q_B)
$$
equals $2X(A)X(C)$. Project each term onto $\mathcal F_B$ by (LSR6). If $B$ is empty use the variance formula for adjacent increments.

**Proved step 4. A signed measure.** Fix $u>0$, let $Z=Y(u)$ and read the earlier row backwards as $M(t)=Y(-t)$ for $t\geq0$. For $0\leq s<t$ and every bounded measurable function $F$ of $M$ through $s$, (LSR8) gives
$$
 E[Z F (M(t)-M(s))]=0.
$$
One can use the usual exponential test for a martingale here even though $Z$ has both signs. Fix a real step function $\theta$ on $[0,J]$ with finitely many pieces. Let $I(t)=\int_0^t\theta\,dM$ mean the finite sum of weighted increments and set
$$
 \mathcal E(t)=\exp\left(i I(t)+\tfrac12 D_0\int_0^t\theta^2\,ds\right).
$$
On a grid of mesh $\delta$ including the break points, expand $Z(\mathcal E(t+\delta)-\mathcal E(t))$ on each piece, shortening steps at the ends. The first-order term in $\Delta M$ has expectation zero. The remaining terms through second order have sum in expectation
$$
 \tfrac12 E\sum_t Z \mathcal E(t)\theta(t)^2[D_0\Delta t-(\Delta M)^2].
$$
This tends to zero by Lemma 1 applied piece by piece. The total remainder is $O_{J,\theta}(\sqrt\delta)$ by the spatial moment bounds, since each expected absolute remainder is at most $C_{J,\theta}(\Delta t)^{3/2}$. Hence $E[Z \mathcal E(J)]=E Z=0$. Uniqueness of Fourier transforms of finite signed measures shows $E[Z\mid M]=0$ on every finite interval, and then on the half-line.

By translation and repinning, $Y$ is a spatial martingale on every bounded interval when started from its left endpoint and using the past internal increments. Apply the same exponential argument with $Z=1$ to the forward row started at this endpoint. The joint characteristic functions of its successive increments are those of independent centered normals of variance $D_0$ times the lengths. Repinning gives the required two-sided Brownian law.

**Proved consequence, conditional on the rest of Theorem 20.1.** Every extracted law on the chosen radii is Brownian, with the rate determined by its variance at one. This is precisely the assertion used in the paragraph “All scales” of Section 22. The compactness and identification arguments in Sections 3–11 use this assertion on the chosen sequences, including after decreasing the power. The choice of $p>2$ in Lemma 1 was arbitrary subject to the hypotheses. Thus the proof there gives slow variation of $D_m$, the full row limit, the stated regular variation of $G$ and the limiting joint evolution.

**Proved variant.** One may instead assume (LSR8) directly for every limiting row on the chosen scales, with $B$ allowed to be empty. Even the fourth moment and response conditions in (LSR1) can then be omitted. The unconditional orthogonality gives linear variance by additivity and continuity. Lemma 1 and step 4 give the same conclusion. This variant uses a conditional product of two disjoint increments, with only the intervening increments observed. It does not by itself yield (LSR2).


## 3. Curvature without a rate in the row approximation

**Proved step 1. Localizing a current.** Take integer $T$ tending to infinity. Use the units of Theorem 20.1,
$$
 D(S)=\operatorname{Var}_d X_{S^2}/S^2,\quad
 W=2S^2/D(S),\quad T=S/(D(S)^2 G(1/S)),
$$
with spatial interpolation understood. Write $j$ for an integer nearest $vT$. As a function of the initial row and independent future noise, let
$$
 U=H(j,T)-H(0,0)-dj-Tb(d).
$$
For integer $L$ let $U_L$ be its conditional expectation at slope $d$ given the increments on $[-L,L]$ and all future noise. Under the second extra condition in Theorem 1 we have for $L=RW$, $R\geq R_0$,
$$
 \|U-U_L\|_2\leq C_k S R^{-k}
 \quad\text{for every fixed }k>0.
 \tag{LSR9}
$$
Under the first extra condition the bound is
$$
 \|U-U_L\|_2\leq C_k S R^{-k}+C T^\alpha R^{-\rho}
 \quad\text{for some }\rho>1 .
 \tag{LSR10}
$$
All constants here and below may depend on the hypotheses and on the chosen powers. Fixed rounding errors in $L$ can be absorbed by changing $R_0$.

For both bounds take two conditionally independent initial rows given the indicated increments, pinned at zero, and use the same noise throughout. Their marginal laws are unchanged. By conditional Jensen it suffices to estimate their current difference. Under the second extra condition use the cylinder comparison of Section 2 with auxiliary profiles at slopes $d\pm1/S$, lowered at the pin by $L/(2S)$. In their respective moving collars at radius $L$ the auxiliary profiles dominate the other trajectory, and at the terminal both lie below the central trajectory by at least $L/(5S)$, except with probability $C_k R^{-k}$ for every $k$. In detail, the deterministic growth corrections are $O(S)$ by the shape ratios. The centered oscillations in this cylinder are bounded in all fixed norms by $C_k S\sqrt R$ by Section 2. Use collars inside $[-L,L]$ at the base, moving their centers inward by a fixed width if needed. On the good event the base agreement gives the comparison at the terminal, in both directions, with zero error for maxima. For a positive linear map in exponential variables the excess over the central output is at most $2\tau\exp(-L/(5S\tau))$, by summing the three positive outputs before applying the logarithm. On the complement use the current moments $\|U\|_k\leq C_k S$ and Hölder. This proves (LSR9).

For (LSR10) we can restrict to $L\leq C T$ by propagation. Fix $2<p_0<3$ larger than two and small enough that $\alpha\leq1/(p_0+1)$. Regular variation and monotonicity give, for $1/S\leq a$ sufficiently small,
$$
 \max(\Delta(a),\Delta(-a))\leq C G(1/S)(Sa)^{p_0}.
$$
Indeed use $G(2s)/G(s)\leq 2^{p_0}$ for all sufficiently small $s$ and round the ratio upwards to a power of two. Section 2 therefore applies at these scales with upper bound constant times $G(1/S) S^{p_0}$, which diverges. Enlarging this parameter by a constant changes its auxiliary height and width scales only by bounded factors for duration $T$. It gives the just-used central moment and box bounds also for slopes $d\pm a$, provided $(Sa)^{p_0-1}\leq C R$.

Take
$$
 a=\beta R^{1/(p_0-1)}/S,\qquad
 1<\rho<\tfrac12+\tfrac1{p_0-1},\qquad \theta=R^{-\rho}.
$$
Here $\beta>0$ is sufficiently small, then $R_0$ sufficiently large to have $a\geq1/S$. Since $R\leq CT/W=S^{1+o(1)}$, the tilt goes to zero uniformly. Both growth corrections over duration $T$ are at most $aL/100$ by the preceding bound and the choice of $\beta$. Let $A$ be one trajectory and $B$ the other. Use independent auxiliary stationary rows of slopes $d\pm a$ lowered by $aL/2$. Let $M$ evolve from their maximum with $A$ at the base. With probability at least $1-C_k R^{-k}$ for every $k$, the following hold.
* Both auxiliary rows lose to $A$ at the terminal.
* Throughout the collars $M-A\geq aL/4$ and $|B-A|\leq\theta aL/4$.

Indeed the ratio of the smaller margin $\theta aL$ to the centered fluctuation bound $C S\sqrt R$ is bounded below by a constant times $R^{1/2+1/(p_0-1)-\rho}$, a positive power. At the base $A=B$ and $M\geq A$. The convex upper comparison with $(1-\theta)A+\theta M$ now gives
$$
 B(j,T)-A(j,T)\leq\theta (M(j,T)-A(j,T))\leq\theta e_T(j)
$$
where $e_T$ is the maximum error. This upper comparison is understood literally, including for the real-valued convex combination. For a finite range convex monotone local update it follows by induction from convexity. Rounding the height used to lower each auxiliary row once does not affect the margins. Use the estimate on $e_T$ at the terminal and repeat with $A,B$ exchanged. Treat failure by the current moments as before. This proves (LSR10). The factor $\theta$ matters when the maximum error grows with duration.

**Proved step 2. Symmetric differentiation at a finite radius.** Abbreviate the symmetric density difference on $[-L,L]$ by $R(L,r)$, of length $2L$. For each fixed large $T$ and $L_0$ consider a dyadic list $L_i=2^i L_0$ up to $L_m$. With finite propagation take $L_m\geq CT$. Then
$$
 \frac{2T G(r)}{r^2}=E_d[U R(L_m,r)] .
 \tag{LSR11}
$$
Indeed under slope $d\pm r$ the expected current equals $\pm r j+T(b(d\pm r)-b(d))$. The location term cancels, and the current is measurable given the terminal noise interval and the prescribed initial block.

In the case without finite propagation take $L_m$ first exceeding $r^{-1/(2\nu)}$ for fixed $T,L_0$ and small $r$. The same equality holds up to $o_{r\downarrow0}(1)$ at fixed $T,L_0$. Here are the details. For $L=L_m$, the individual densities on $[-L,L]$ at $d\pm r$ have bounded second norms under $P_d^{2L}$ because each is at most $2+r^2|R(L,r)|$, and $r\leq(2L)^{-\nu}$ for sufficiently small $r$. In choosing $\nu$ one can increase it to at least one. Draw the increments on the block at slope $d+r$, extend them first by the conditional law at $d+r$ and then independently by that at $d$, and use the same future noise. The second complete row has density under the central law equal to the block density, so each fixed moment bound at $d$ transfers by Cauchy–Schwarz with at most doubled order. In this coupling the expected current of the second row equals $E_{d+r}U_L$.

The two currents have expected absolute difference $O_{T,k}(L^{-k})$ for every $k$. Compare the two processes as for (LSR9) but at fixed $T$ with two fixed small auxiliary tilts $d\pm a_0$. The $d+r$ row is between the corresponding mean slopes by margins at least $a_0/2$. Over fixed $T$ the changes of the means apart from the spatial slopes are bounded. The spatial supremum and coarse box estimates of Section 2 cost $C_{T,k}\sqrt L$ in norm. The margins on collars and at the terminal are order $L$, the base agreement is exact, and the allowed maximum formulas yield zero or exponentially small terminal error. The marginal moment estimates just given bound the exceptional contributions. Use the same construction for $d-r$. Taking $k>4\nu$ makes the error $o(r^2)$ before dividing. Since $U_L$ is the central conditional expectation, pairing either block density with $U_L$ or with $U$ gives the same expectation. This proves the approximate (LSR11).

**Proved step 3. Removing the exterior.** Consistency of the densities gives exactly
$$
 E_d[U(R(L_{i+1},r)-R(L_i,r))]
 =E_d[(U-U_{L_i})R(L_{i+1},r)] .
$$
The right side is at most $C L_i\|U-U_{L_i}\|_2$ in absolute value, for large $L_0$ and all sufficiently small $r$. For a finite list this follows from (LSR1), and for the diverging list from the additional bound. Start at $L_0$ nearest $RW$ for fixed large $R$. Sum (LSR9) or (LSR10) and use $W\asymp S^2$. The two contributions divided by $S^3$ are bounded respectively by
$$
 C_k R^{1-k}\quad\text{and}\quad C(T^\alpha/S)R^{1-\rho},
$$
using $k>1$ and $\rho>1$. The latter tends to zero since $T=S^{3+o(1)}$ and $\alpha<1/3$. For the central term put $H_L=X([-L,L])$ in microscopic centered coordinates. Equation (LSR5) and the current second moment give
$$
 \limsup_{T\to\infty}\limsup_{r\downarrow0}
 \left|\frac{D(S)^2 T G(r)}{S^3 r^2}
       -\frac{E_d[U H_{L_0}^2]}{2S^3}\right|
 \leq C_k R^{1-k}.
 \tag{LSR12}
$$
Indeed the central score replacement costs $o_T(L_0) O(S)$ in the nested upper limits at fixed $R$. Its centering times $E_d U$ is zero and $D_{2L_0}/D(S)\to1$ by slow variation and the positive uniform bounds.

**Proved step 4. Positivity.** At fixed $R$ the last expectation in (LSR12), with the factor $1/(2S^3)$, converges to
$$
 \tfrac12 E[(S_1 B)(0)(B(R)-B(-R))^2]
$$
by Theorem 20.1 and the moment estimates. Here $B$ is Brownian motion of variance rate two independent of the reference transition $S_1$. This expression tends to one as $R\to\infty$ by the quadratic response calculation cited in Section 18 of the draft. Therefore
$$
 \lim_{T\to\infty}\limsup_{r\downarrow0}
 \left|\frac{D(S)^2 T G(r)}{S^3 r^2}-1\right|=0 .
$$
One sufficiently large $T$ puts both the lower and upper limits of $G(r)/r^2$ strictly between zero and infinity. Sending $T\to\infty$ makes their ratio one. The shape ratios of Theorem 20.1 give (LSR2), with the same coefficient on both sides.


## 4. A first-order test using only two scalar quantities

For probability measures $P,Q$ define $H(P,Q)^2=\int(\sqrt{dQ}-\sqrt{dP})^2$ using their sum as a dominating measure.

**Theorem 2, conditional on the local growth draft as in Theorem 1.** For the Brownian and evolution conclusions of Theorem 1 one may replace all three tests in (LSR1) by
$$
 \limsup_{m\to\infty}\limsup_{r\downarrow0}
 \frac{4 D_m H(P_{d+r}^m,P_d^m)^2}{m r^2}\leq 1.
 \tag{LSR13}
$$
The same holds if one uses twice the relative entropy of $P_{d+r}^m$ with respect to $P_d^m$ in place of $4H^2$. When the family is differentiable in quadratic mean, (LSR13) says $D_m I_m/m\to1$ for the Fisher information $I_m$ about slope. In particular it suffices that for some $D>0$ the variance rate has upper limit at most $D$ and the information per site has upper limit at most $1/D$. Under these last two upper bounds $D_m\to D$, including its positive lower bound.

**Proved step 1. The first-order response.** Write $P=P_d^m$, $Q=P_{d+r}^m$, $Z=X_m/\sqrt m$, $u=r\sqrt m$. We claim
$$
 \frac{E_Q F-E_P F}{u}=\frac{E_P[ZF]}{D_m}+o(1)
 \tag{LSR14}
$$
uniformly for all measurable $|F|\leq1$, in the order $r\downarrow0$ then $m\to\infty$. Here and below $o(1)$ in this order means that the outer upper limit of the inner upper limit of the absolute errors is zero. With densities $p,q$, let $a=(\sqrt q-\sqrt p)/u$. The bound in (LSR13) gives $\|a\|_2\leq1/(2\sqrt{D_m})+o(1)$. Since $E_Q Z-E_P Z=u$,
$$
 \int a Z(\sqrt q+\sqrt p)=1 .
$$
The norm $\|Z(\sqrt q-\sqrt p)\|_2$ tends to zero by truncation, the uniform fourth moments for $u\leq1$ and $H(P,Q)=O(u)$. Thus $\|a-Z\sqrt p/(2D_m)\|_2=o(1)$ by expanding the square. Pair with $F(\sqrt q+\sqrt p)$ to prove (LSR14). The same proof applies to $F$ of uniformly bounded fourth moment under both laws, by truncation and Cauchy–Schwarz. In particular we can use the charge of a subinterval divided by $\sqrt m$.

For the entropy version, Jensen for $\log$ under $Q$ gives the relative entropy bound from below by $-2\log \int\sqrt{pq}\geq H(P,Q)^2$. Thus $H(P,Q)=O(u)$, enough to truncate $Z$ in $(E_Q-E_P)/u$ at level $M$ with uniform error $O(1/M)$ by the fourth moments. For every bounded $f$, Jensen also gives
$$
 \frac{\operatorname{Ent}(Q\mid P)}{u^2}
 \geq \frac{(E_Q-E_P)f}{u}-\tfrac12\operatorname{Var}_P f-O_{\|f\|_\infty}(u)
$$
by expanding $\log E_P e^{u f}$. Take $f$ equal to $Z$ clipped at $\pm M$ divided by $D_m$, plus $t F$ for $|F|\leq1$ and fixed $|t|\leq1$. The terms independent of $t$ give $1/(2D_m)$ up to $O(1/M)$, and the linear coefficient is the error in (LSR14) up to $O(1/M)$. Use $t$ and $-t$, let $M$ increase after the nested limits and then decrease $|t|$ to zero. This proves (LSR14).

For the Fisher interpretation, differentiability in quadratic mean means that $\sqrt q=\sqrt p+(r/2)S_m\sqrt p+o_{L^2}(r)$ with $I_m=E_P S_m^2$. The exact mean identity, using the same truncation at fixed $m$, gives $E_P S_m X_m=m$, so $D_m I_m\geq m$. This verifies the interpretation and the assertion concerning the two upper bounds.

**Proved step 2. Consistency on adjacent intervals.** Fix $n$ and form the successive centered charges $Z_j$ on intervals $[jn,(j+1)n]$, divided by $\sqrt n$. Along every subsequence take a further one on which the covariances $E_d Z_0 Z_j$ converge to $c_j$ for each $j\geq0$. For fixed $k\geq1$ apply (LSR14) to $k$ consecutive intervals and test with $Z_j$ for $0\leq j<k$. Its mean change is $r\sqrt n$, hence
$$
 E_d\left[ Z_j\sum_{i=0}^{k-1}Z_i\right]-D_{kn}\longrightarrow0 .
$$
The sums for $j=0,1$ therefore give $c_{k-1}=c_1$ when $k\geq3$. Now $D_{kn}\to c_0+(k-1)c_1$ is bounded independently of $k$, forcing $c_1=0$. This gives $D_{kn}-D_n\to0$ for every fixed integral $k$. Applying this at common subdivisions and using the spatial second moments for rounding gives the same result for every fixed positive rational ratio, and then locally uniformly at positive real ratios by the spatial second moments again.

Test (LSR14) on $k$ successive intervals by a bounded function of increments internal to the first $j$ intervals for $1\leq j<k$. Subtract (LSR14) on these first $j$ intervals after writing both left sides with denominator $r\sqrt n$. They then coincide exactly, since both are expectations of the same test at the same slopes. The variance ratios just proved give
$$
 E_d\left[F\sum_{i=j}^{k-1} Z_i\right]\longrightarrow0
$$
uniformly for $|F|\leq1$. For a fixed rational observation grid in units of a general diverging spatial scale, round one common subdivision to an integer $n$ and place its zero at the conditioning cut. The terminal rounding errors divided by $\sqrt n$ tend to zero in every fixed norm. Translation and continuity then give (20.1) on rational grids. Tightness and uniform integrability extend it to all fixed real grids. Theorem 20.1 now applies.

**Proved checks and open scope.** Suppose the increments are independent with density $\exp(\lambda x-\psi(\lambda))$ with respect to a fixed positive measure on the line, for $\lambda$ in an open interval with finite $\psi$ and $\psi''>0$. Parameterize by $q=\psi'(\lambda)$. Then $D_m=D=\psi''(\lambda)$ at $d$ and the first score is $X_m/D$. The second density derivative is
$$
 \frac{X_m^2-mD}{D^2}-\frac{D'(d)}{D^2}X_m,\qquad
 D'(d)=\left.\frac{d}{dq}\psi''(\lambda(q))\right|_{q=d}.
$$
All differentiations in second norm at fixed $m$ follow by exponential integrability on a smaller interval. The fourth moment is $3m^2D^2+O(m)$ by independence, and the variance second derivative is $mD''(d)$. This verifies (LSR1) and (LSR13). The same finite differences for the second derivative are bounded in norm by $C m$ for $|r|\leq m^{-1}$ and large $m$. Indeed in the second derivative at an intermediate slope $q$ the density ratio from $d$ has bounded fourth norm by Taylor expansion of $\psi$ at displacement $O(1/m)$. The centered sum at $q$ has eighth norm $O(\sqrt m)$ under $d$ by expanding the eighth moment of independent centered terms and accounting for the bounded shift. Use Hölder and integrate the second derivative twice.

The first-order test is at a single slope and does not assert a second-order response bound. Neither theorem supplies the required information estimates from the microscopic update for general stationary rows. In particular the Fisher condition can fail even when Brownian convergence holds. For independent normal increments of mean $q$ and variance $e^q$, at $d=0$ the score of one increment is $x+(x^2-1)/2$ and has variance $3/2$. Thus $D_m I_m/m=3/2$ at every length although the centered row on the lattice is exactly sampled Brownian motion. This example concerns the spatial tests alone.


## 5. Testing the sharp constants on macroscopic blocks only

The sharp constants in the two response tests need only be checked after taking block sums. This permits microscopic structure to carry further information about the slope.

For fixed integer $k\geq1$ and $m=k n$, let $P_q^{m,k}$ denote the law of the $k$ successive height increments on blocks of length $n$. Let $R_{m,r}^{(k)}$ be the symmetric density difference formed from these laws on $\mathbb R^k$. Each limit in $m$ with $k$ fixed is along multiples of $k$.

**Corollary, proved conditional on the same parts of the local growth draft.**

1. In Theorem 2 it suffices to test (LSR13), or its entropy version, for $P_q^{m,k}$ for each fixed $k$. No condition on the full likelihood is needed.
2. In Theorem 1 the Brownian and evolution conclusions require the third line of (LSR1) only for $R_{m,r}^{(k)}$ for each fixed $k$. Keep the first two lines.
3. For (LSR2), retain the same additional hypotheses as in Theorem 1, with any extra bound there on the full likelihood unchanged. In addition to the assumptions of part 2, require only
$$
 \limsup_{m\to\infty}\limsup_{r\downarrow0}\frac{\|R_{m,r}\|_2}{m}<\infty .
 \tag{LSR15}
$$
In the absence of finite propagation the extra bound of Theorem 1 already implies (LSR15).

**Proved steps for the spatial limit.** In Theorem 2 apply (LSR14) for $k$ blocks and its restriction for $j$ blocks. Each test in step 2 there is a function of these block sums, when the grid is taken to include every observation. This proves part 1. For part 2 equation (LSR5) holds with $R_{m,r}^{(k)}$ at each fixed $k$. In obtaining (LSR6) first take all interval endpoints and observations on one rational grid. Multiply a common rational subdivision by $W_n$ and round that subdivision once to an integer. The two observed blocks each consist of a fixed number of such subintervals. Their density differences under these measurements are consistent by projection onto the inner block sums. The same limit therefore gives (LSR6) tested on each fixed rational grid. Continuity and uniform integrability extend to every finite list of observations in every interval, and a monotone class argument gives (LSR6). The rest of Section 2 applies verbatim.

**Proved step for the current.** By (LSR15) the exterior removal in Section 3 is unchanged. At fixed $R$ choose instead $L_0=k\lfloor RW/k\rfloor$ for fixed $k$, and divide $[-L_0,L_0]$ into $2k$ equal subintervals. Given the increment sums on this grid and all the future noise let $U^{(k)}$ be the conditional expectation of $U$ at the central slope. We claim, for $R$ sufficiently large and each $j>0$, that
$$
 \limsup_{k\to\infty}\limsup_{T\to\infty}
 S^{-1}\|U-U^{(k)}\|_2\leq C_j R^{-j}.
 \tag{LSR16}
$$
To see this, take two conditionally independent stationary inputs sharing the grid sums and pinned at zero. Their discrepancy $B$ in supremum norm on the block satisfies
$$
 \|B\|_p\leq C_p k^{1/p}\sqrt{1+L_0/k}\qquad (p>2)
$$
by summing the $p$th powers of the centered spatial suprema on the grid intervals of both profiles. They agree at the grid points since zero is a grid point. Use common future noise. Apply the cylinder comparison of (LSR9) with slopes $d\pm1/S$ and margins as there, shifting the central base upward by the discrepancy rounded up to a nearest integer. Failure of the collars or terminal margins costs $C_j S R^{-j}$ in second norm by the current moments. Restrict also to $B\leq S^2$ at a negligible additional cost for fixed $k,R$ as $T\to\infty$. The maximum error divided by $S$ tends to zero even after taking the maximum over the $O(S^2)$ possible integer shifts by (1.6) at a sufficiently high moment order. On the good event the two terminal currents therefore differ by at most $B+1$ plus this error. Conditional Jensen proves (LSR16), taking $T\to\infty$ first and then $k\to\infty$.

The full response on the central block projects to $R_{2L_0,r}^{(2k)}$ given the observed sums and future noise. Hence the error in using the projected response against $U$ is bounded by
$$
 \|U-U^{(k)}\|_2\,\|R_{2L_0,r}\|_2 .
$$
After division by $S^3$ the upper limit in order $r\downarrow0$, $T\to\infty$, $k\to\infty$ is at most $C_j R^{1-j}$ by (LSR15)–(LSR16). For each fixed $k,R$ use (LSR5) for the projected response in the intervening limits. The reference limit depends on $R$ alone since $L_0/W\to R$. This gives (LSR12) after the additional limit in $k$, proving part 3.

**Proved example of the distinction.** Return to independent normal increments of mean $q$ and variance $e^q$ at $d=0$. On $k$ blocks of length $n$ write $z_i$ for the observed increment divided by $\sqrt n$. The coordinates under $P_d^{m,k}$ are independent standard normals. The first score and the second derivative of the log density are respectively
$$
 A=\sqrt n\sum_i z_i+\tfrac12\sum_i(z_i^2-1),
 \qquad B=-m-2\sqrt n\sum_i z_i-\tfrac12\sum_i z_i^2 .
$$
Thus $E A^2=m+k/2$ and $A^2+B=X_m^2-m+O_{L^2,k}(\sqrt m)$ at fixed $k$. The density ratios admit these derivatives in second norm at every fixed $m$ by Gaussian integration for sufficiently small slope shifts. For $k=m$ the fourth norm of $A$ is $O(\sqrt m)$ by independence and the second norm of $B$ is $O(m)$. Therefore (LSR15) holds and all the sharp tests on projected laws hold even though the sharp full first-order test fails. The computations concern the spatial assumptions, independently of the construction of a growth rule.

