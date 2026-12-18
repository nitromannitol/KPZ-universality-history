# From one stationary profile to the four-parameter field

Write $(i,\ell)$ in station and layer coordinates for $(i,\ell-i)\in\mathbb Z^2$. Let $L(a,b)$ be the maximum sum of weights on an up-right lattice path from $a$ to $b$, excluding the final vertex. An arrival sum instead excludes the initial vertex. Let $L_{\ell,k}(i,j)$ be the maximum arrival sum on paths from station $i$ at layer $\ell$ to station $j$ at layer $k$, with steps zero and one in the station coordinate. Put $f(v)=g(v,1-v)$ where $g(z)=\lim_n n^{-1}\mathbb E L(0,nz)$ on nonnegative lattice vectors, extended continuously and homogeneously to the quadrant, and $b(d)=\max_{0\le u\le 1}(f(u)-du)$. Fix $0<v<1$, let $d=f'(v)$ and $\lambda=-f''(v)$, and write $D$ for the variance rate along a layer. Use
$$
 \beta=(2D/\lambda^2)^{1/3},\qquad
 \alpha=(D^2/(2\lambda))^{1/3},\qquad
 M_N\left(\frac\ell N,\frac{i-v\ell}{\beta N^{2/3}},
          \frac kN,\frac{j-vk}{\beta N^{2/3}}\right)
 =\frac{L_{\ell,k}(i,j)-d(j-i)-b(d)(k-\ell)}{\alpha N^{1/3}}\,.
$$
As in the released LPP text, Theorem 1.1, use this value only for $k>\ell$ and $0\le j-i\le k-\ell$, give the other grid points value zero, and interpolate multilinearly in the four indices.

**Conclusion for LPP, conditional on the inputs below.** Suppose the weights are independent with common distribution function $F$, support $[0,1]$, log-concave $F$, and density in $L^{1+\eta}$ for some $\eta>0$. Then $f\in C^2(0,1)$ and on each compact interior interval $f''$ is Hölder of some positive order and $-f''$ is bounded below by a positive constant. For each fixed $v\in(0,1)$, on one event of probability one, for all lattice points $a,b$ and all lattice sequences $|z_n|_1\to\infty$ with $z_n/|z_n|_1\to(v,1-v)$, the limit
$$
 B^v(a,b)=\lim_n[L(a,z_n)-L(b,z_n)]
$$
of differences of departure sums exists and is independent of the sequence. The rate $D=\lim_m m^{-1}\operatorname{Var} B^v(0,(m,-m))$ satisfies $d^2<D<\infty$. In the topology of locally uniform convergence on $s<t$, the fields $M_N$ converge in law to $(s,x,t,y)\mapsto\mathcal L(x,s;y,t)$ with the normalization of the released Section 1.2. For $v=1/2$ the limit law of $[L_{0,2n}(0,n)-2nf(1/2)]/[\alpha(2n)^{1/3}]$ is GUE Tracy–Widom in the convention of Section 1.3.

**Inputs and attribution.** All numbered LPP inputs below are conditional imports from the released sections in the sibling repository KPZ-universality, directory `lpp/sections/` at `da25e8f`. The argument uses the following consequences only.

1. Use the existence of $g$ and its extension from Section 3.1, including the identification of supporting labels $p=d+b(d)$, and the directed stationary profile of Lemma 3.1 in the layer coordinates of Section 4. Proposition 4.1 gives the directional limits and (4.3) gives the stationary profile moment bound. Use the stationary evolution with an independent future, in the paragraph after (12.1). Use (4.7), (5.1), and Proposition 11.1 tested at one for the variance rate. Use Proposition 11.2, equation (11.4), for maxima with offsets.
2. Proposition 12.1 gives curvature and the characteristic scales $W_T\asymp T^{2/3}$ and $A_T^d\asymp T^{1/3}$. Use (11.9) for the centered one-point bound, with constants uniform on compact slope intervals. Use the conclusion in Section 11.4 that every height is a record and Proposition 7.1, equations (7.1) and (7.2), for tightness.
3. The three reference inputs are the parts of `Lean/LPP/Paper.lean` at `fbcb42f` specified here. Use DOV22, Definition 10.1, Lemma 10.2, Corollary 10.7 and Theorem 10.9 for the continuous landscape, its symmetries, composition, independent slabs and single-point tails. Use DV26, Section 16, Corollary 16.1 and Lemma 16.2(i) with Proposition 6.7 and Lemma 7.2 for exponential LPP on compact subsets of $s<t$, and Theorem 6.8 for the one-point law. Use DZ25, Theorem 1.3 and (6), for the joint conclusion from individual transition laws. We take these as hypotheses in the conventions of the released Sections 14.1, 14.2 and 14.7.

**Method.** If an optimizer starts far away, moving its terminal one unit forces a large increment of the output. This transfers stationarity without a bound on the height itself. To compare the transition laws, move a time cut one short step at a time. When the two barriers are separated, observing a single profile at a time suffices. The key calculation is that the increments at both ends of an observed interval are determined to high precision by the Brownian mean current.

The proof adapts the moving cut, boundary moments and additional spike of `unified/kpz-unified-short.tex` at `fbcb42f`, labels `prop:barrier`, `lem:outer`, `lem:alternate` and `sec:recover`. The drift argument and extra random height are from `agents/astra-universality/results/universality.tex`, labels `drift` and `exchange`. We prove the implications used here. Two simplifications are the test at a second terminal for both stationary evolutions and the use of a random height with two reflection estimates in place of the three-particle bound. We also specialize the exterior connections of `prop:strip` in the unified text to obtain confinement at half the strip radius using only positive-duration comparisons.

## 1. The two fields

**Step 1, conditional on inputs 1 and 2.** We verify the scaling and tightness. Write $q_k$ for the masses in (5.1). By Proposition 4.1 at $p=d+b(d)$ the variance in the statement is the stationary variance $V(m)$, by translation of the reversed coordinates as in Section 14.8. Equations (4.7), (5.1) and (11.1) give, for some $\rho>0$,
$$
 \frac{V(m)}m=d^2+\frac2m\sum_{k=1}^m q_k,\qquad
 c\log^{-18}(2+k)\le q_k=\delta(d)+O(k^{-\rho})\,.
$$
Hence $D=d^2+2\delta(d)>d^2$, with error $O(m^{-\rho})$ taking $\rho<1/4$. Proposition 12.1 gives the asserted shape regularity. The constants satisfy $\lambda\beta^2=2\alpha$ and $\beta D=2\alpha^2$.

Fix an integer $R\ge2$ and work on $|s|,|t|,|x|,|y|\le R$, $t-s\ge1/R$. In this paragraph all tight random multipliers and positive constants may depend on $R,v,F$. Apply Proposition 7.1 on a window of $\lceil4RN\rceil$ steps, using fixed enlargements when needed. Values are bounded and spatially Hölder at common time cuts, with tight multipliers. For a path of $H>0$ steps with one endpoint in the spatial window the centered score in our units is at most
$$
 X(H/N)^\theta-c(N/H)^\theta\,\operatorname{diam}_x\pi
$$
for $X$ tight and some $\theta>0$, by (7.1). Short connections of $H$ steps with the free endpoint rounded along speed $v$ have optimal scores at least $-Y(H/N)^{1/4}$ with $Y$ tight. Indeed, for dyadic $a\le H<2a$, cover the window by $C_R(N/a)^{5/3}$ overlapping boxes of time length $4a$ and width $C_Ra^{2/3}$ in stations relative to speed $v$. Time origins spaced $a$ steps and spatial origins spaced $a^{2/3}$ suffice. The fixed-radius version of (7.2) costs $C_R\exp[-c_R(z(N/a)^{1/12})^\gamma]$ per box at threshold $C_Rz(a/N)^{1/4}$ in our units, for some $\gamma>0$ and $z\ge1$. The sum tends to zero uniformly in $N$ as $z\to\infty$ by geometric growth of $N/a$. Bounded $a$ use bounded weights.

Shorten a long pair by $H=o(N)$ steps at one end following speed $v$ up to rounding. Concatenation gives one comparison by the short connection. For the converse, remove these steps from an optimizer. Its remainder has bounded upper score by the path bound, so the removed piece has bounded lower score in probability uniformly in the pairs. The same path bound makes its diameter $O_{\mathbb P}((H/N)^\theta)$ and its score at most $X(H/N)^\theta$. Its cut thus differs from the rounded position by at most that diameter plus $O(N^{-2/3})$. Spatial Hölder continuity on a fixed enlargement gives an error tending to zero in probability, uniformly for $H\le o(N)$. Shortening two nearby pairs to their common time interval now gives equicontinuity in probability. Interpolation preserves it by convexity since cells have diameter $O(N^{-2/3})$ and all relevant corners are eventually feasible. The compact exhaustion gives tightness.

**Step 2, conditional on inputs 2 and 3.** Let $P$ be any subsequential limit and $Q$ the landscape in time-first order. For either field $K$, translations in time and space and simultaneous space-time reversal exchanging the endpoints preserve its law. Slab kernels on disjoint open time intervals are independent. For $P$, round common times consistently, use disjoint arrival layers, approximate common shifts by lattice translations, and note that reversal changes the unscaled score by at most one. The superadditive inequality through each intermediate site passes on a countable dense set and then simultaneously by continuity.

For $K=P,Q$, with constants depending only on the fixed law and direction, for all $s<t$, $x,y\in\mathbb R$, $a\ge1$,
$$
 \mathbb P\left(\left|K(s,x;t,y)+(x-y)^2/(t-s)\right|>a(t-s)^{1/3}\right)\le Ce^{-ca}.\tag{C1}
$$
For $Q$ use scaling and skew stationarity to reduce to the unit-duration diagonal in DOV22. For $P$ let $T$ be the rounded number of steps and $w=(j-i)/T$ the grid velocity. Center at slope $f'(w)$, which tends to $d$. The displacement from the new characteristic is zero because strict concavity gives $v(f'(w))=w$. The score then has the bound (11.9) in units $\alpha T^{1/3}$. Restoring the original centering adds
$$
 \frac{T^{2/3}}{\alpha}\big[f(w)-f(v)-d(w-v)\big]\longrightarrow
 -\frac{(y-x)^2}{(t-s)^{4/3}}\,,
$$
by $\lambda\beta^2=2\alpha$. The same compact slope interval works eventually for every fixed pair. Passage to the limit gives (C1).

**Step 3, proved under (C1), continuity and superadditivity.** At each duration $t>0$ use coordinates divided by $t,t^{2/3},t^{1/3}$ for time, space and score. In these coordinates the parabolically corrected score from time zero to one has an exponential tail in supremum norm on every product of unit intervals, with uniform constants. Also the vertical scores from $(-1,z)$ to $(u,z)$ and from $(u,z)$ to $(2,z)$, $0\le u\le1$, are bounded below by $-Ca$ except with probability $Ce^{-ca}$, uniformly in prescribed $z$.

For the first assertion translate and shear the two intervals onto $[0,1]$. A shear of speed $b$ evaluates both positions shifted by $b$ times their respective times and adds $2b(y-x)+b^2(t-s)$, preserving the inequality and (C1). For bounded endpoint boxes with times separated by at least one, a simultaneous lower bound follows by dyadic approximation. At mesh $d_j=2^{-j-4}$ round each starting time up and each ending time down, moving one more mesh inward, and round space down. From one level to the next the time gaps are between $d_j/2$ and $d_j$ and spatial moves at most $d_j$. Among $O(4^j)$ possible links at each end, all scores exceed $-C[d_j+(a+j)d_j^{1/3}]$ except with total probability $Ce^{-ca}$ over all levels, by (C1) with a sufficiently large multiplier. Include the finitely many coarse pairs at threshold $-Ca$. Sum the bounds and use continuity. This also gives the vertical assertion after translating $z$ to zero. For the upper bound on the unit square subtract the two exterior lower bounds from the score $K(-1,0;2,0)$ by superadditivity. The parabolic correction on the square is bounded.

**Step 4, proved under Steps 2 and 3 and the lattice approximations.** Both fields have composition at every fixed triple of times simultaneously in the spatial coordinates, and satisfy T4 of the released Theorem 13.1. Here the approximants to $Q$ are rate-one exponential LPP with coordinates $(\ell/n,(i-\ell/2)/n^{2/3})$ and scores $(L_{\ell,k}-2(k-\ell))/(2n^{1/3})$, by input 3. The rotated metric at feasible endpoints agrees with arrival sums since jumps between lattice points can be refined to unit steps with nonnegative added rewards.

Use the preceding normalized units. If an optimizer from $(0,x)$ to $(1,0)$ with $|x|\le r/2$ exits the strip $[-r,r]$, cut at its first exit $(u,z)$. Concatenating two exterior connections gives the inequality
$$
 K(0,x;1,0)+K(-1,z;u,z)+K(u,z;2,z)
 \le K(0,x;2,z)+K(-1,z;1,0).\tag{C2}
$$
Here (C2) is the necessary limiting inequality if exits occur along a subsequence. In the lattice inequality use the actual exit vertex and round the exterior vertices to its spatial coordinate. The same test covers all neighboring grid points for interpolation. Indeed, under a locally uniform coupling of the fields with their limit, any such subsequence has a further one with convergent $x,u,z$ and $|z|=r$ by vanishing spatial mesh. Only passage values enter the limiting test. For a coupling of fields alone one can test for a lattice vertex near the boundary satisfying the finite-grid inequality, an event containing every exit. All five durations in (C2) are at least one.

```text
time        -1            0             u            1             2
z            o--------------------------*--------------------------o
                                       / \
x                         o-----------/   \
0                                          ----------o
```
The two vertical connections extend the two pieces cut at the exit. The diagram uses space as the vertical coordinate.

The left side of (C2) is at least $-r^2/4-3a$ and the right side at most $-r^2/2+2a$ outside probability $C(1+r)e^{-ca}$ by Step 3, covering the starts by unit intervals. Durations two use fixed rescaling. Taking $a=r^2/40$ proves a limiting upper bound $Ce^{-cr^2}$ on the exit probability, with constants enlarged for bounded $r$. This localizes maximizing cuts for fixed endpoints after translating the terminal to zero. More precisely, for each fixed triple of times the difference between the full score and the compact maximum over cut positions within radius $r$ in the normalized units converges in law by compact convergence and vanishing mesh. It is zero in the limit with probability at least $1-Ce^{-cr^2}$ by closedness of equality. Let $r\to\infty$ and use superadditivity. For simultaneous spatial equality at a fixed triple use a countable dense set and continuity of the composed maximum. Step 3 and summation over integer rectangles bound the corrected kernels at these durations by a random constant times $\log(2+|x|+|y|)$, so the maximum is attained in a common compact set on compact endpoint sets.

For any finite list of centers keep the weights within each translated strip and independently refresh the exterior for each center. We use convergence in the normalized units for each fixed duration, so the rescaled limit has the corresponding rescaled field law. The resulting sections $x\mapsto K(0,y+x;1,y)$ on $|x|\le r/2$ agree with the originals except for an exit in one of the two arrays. Families with disjoint unions of strips are independent. Take a joint subsequential limit using marginal tightness. Product laws pass to the limit, and equality on the interval is closed, giving error at most $Ce^{-cr^2}$ per center. This is T4. The same proof works after any fixed spatial translation.

## 2. A test at a second terminal

Let $K_{s,t}f(y)=\sup_x\{f(x)+K(s,x;t,y)\}$ and abbreviate $K_t=K_{0,t}$. Denote interchange of the spatial variables in this formula by $K_t^\top$. Use the identity at duration zero. For inputs of at most linear growth, the logarithmic error bound from Step 4 gives attainment on common compact sets for bounded output windows whenever the inputs share a linear upper bound and a lower bound at one site. Thus outputs are continuous, measurable by rational evaluations, and depend locally uniformly on locally uniformly convergent inputs in such a family.

**Step 5, proved under Steps 2 to 4 and the stated stationary input.** In either approximating lattice let a pinned random input, independent of the slab, and the output repinned at the central terminal both converge marginally to a two-sided Brownian motion $B$ of variance rate two, pinned at zero. Then for every fixed $t>0$,
$$
 K_tB-K_tB(0)\ \overset{\rm law}=B\,,
 \qquad B\text{ independent of }K\,.
$$
In fact, write $Y_N$ for the unpinned output and $K_N$ for the normalized grid kernel on the slab. If an optimizer ending at a prescribed $y$ starts at $i\ge R$ in scaled coordinates, then
$$
 Y_N(y+1)-Y_N(y)\ \ge\
 K_N(i,y+1)-K_N(i,y)\ \ge\
 K_N(R,y+1)-K_N(R,y).\tag{C3}
$$
Use consistent rounding throughout. For large $N$ the pairs from $R$ are feasible, and paths from $R$ to $y+1$ and $i$ to $y$ intersect. Swapping their tails proves feasibility and the second inequality. The left side is tight. For each fixed $R$ the right side converges in law, with limit $(2(R-y)-1)/t+O_{\mathbb P}(1)$ as $R\to\infty$ by (C1). The probability of such a start therefore vanishes in the iterated upper limit. Use $-R$ and $y-1$ at the other end. On every finite list of terminals, compact restriction, joint convergence by independence and the continuum localization now give convergence of the unpinned outputs. Repinning proves the claim.

**Verification for $P$, conditional on input 1.** At site $x=i/(\beta N^{2/3})$ use $Z_i^d/(\alpha N^{1/3})$ in the notation of Section 12. By stationary evolution the repinned output has the same increment law. Equation (4.3) gives fourth moments of interpolated increments at most $C|x-y|^2$ by splitting at mesh points, hence tightness. Along any weakly convergent subsequence, (11.4) with radius $\lceil C\beta N^{2/3}\rceil$ gives for each finite list $x_i$ in $[-C,C]$ and real $u,a_i$,
$$
 \mathbb E\max\{u,\max_i(Z(x_i)-a_i)\}
 =\mathbb E\max\{u,\max_i(B(x_i)-a_i)\},
$$
where $Z$ is the limit. Include the origin at price $u$, approximate the other sites by grid sites, combine repeated sites by the largest price, and send unused offsets to $-\infty$. The rescaled error is $O_C(N^{-2\gamma'/3})$, fourth moments give uniform integrability, and $\beta D/\alpha^2=2$. Right differentiation in $u$ at zero recovers each joint distribution function by bounded difference quotients.

**Verification for $Q$, conditional on input 3.** In raw units use independent walk increments $X_i=E_i-F_i$ with $E_i,F_i$ independent exponential variables of rate $1/2$. For an independent rate-one layer $\omega_i$, the update $g_i=\max(f_{i-1},f_i)+\omega_i$ gives
$$
 (g_i-f_{i-1},g_i-f_i)=(\omega_i+X_i^+,\omega_i+X_i^-)
 \ \overset{\rm law}=(E_i,F_i).
$$
Indeed the minimum of $E_i,F_i$ has rate one and is independent of their difference by the memoryless property. The pairs are independent over sites, so regrouping the first entry at $i+1$ and the second at $i$ gives the same independent increment law for $g$. Iterate. The variance is eight per site before division by $2n^{1/3}$ at spacing $n^{-2/3}$. The functional central limit theorem gives the two marginal convergences required in Step 5.

**Step 6, proved under Steps 2 to 5.** For $K=P,Q$ or their transposes, $t>0$ and $m\in\mathbb R$, write $B_m(x)=B(x)+mx$. Then
$$
 K_tB_m-K_tB_m(0)\ \overset{\rm law}=B_m,
 \qquad \mathbb E(K_tB_m)(0)=tm^2/4.\tag{C4}
$$
The transpose has the spatially reflected law, so it suffices to treat the forward maps.

We record the tail estimates used below. For independent input $f=B+\phi$ with $\phi$ deterministic of Lipschitz constant at most $b$, uniformly in $0<t\le T$ and on each fixed interval of length $t^{2/3}$, the change $K_tf-f$ exceeds $t^{1/3}z$ in absolute supremum with probability at most $Ce^{-cz}$ for $z\ge1$. The event that some maximizing start is farther than $Dt^{2/3}$ from its terminal has probability at most $Ce^{-cD^2}$ for $D\ge1$, also taking the union over this interval. Constants depend on $b,T$ and (C1). Indeed the normalized drift is at most $bT^{1/3}$. At integer distance $j$ in normalized units the penalty is at least $(|j|-1)_+^2$. Apply Step 3 and Brownian reflection at a small multiple of $z+j^2$, including the diagonal trial, then sum $Ce^{-c(z+j^2)}$ over $j$, using $(z+j^2)^2/(1+|j|)\ge c(z+j^2)$. Increase constants for bounded $j,z$. The same sum over $|j|\ge D-1$ gives the exit estimate. A length-two interval costs a factor $C(1+t^{-2/3})$, absorbed in the exponential at physical thresholds at least one.

Set $Y=K_tB$, fix a block length $l>0$ and let $L=nl$. Tilt the probability law in two ways by
$$
 Z_{\rm in}=\exp(mB(L)/2-m^2L/4),
 \qquad Z_{\rm out}=\exp(m[Y(L)-Y(0)]/2-m^2L/4).
$$
By Step 5 both integrate to one. Completing the square adds drift $m$ to the respective increments on $[0,L]$. Under $Z_{\rm in}$ the expected absolute log ratio is bounded independently of $n$ by the change estimates at $0,L$. Hence each event of probability $p$ under $Z_{\rm out}$ has probability at most $e^A p+C_{m,t}/A$ under $Z_{\rm in}$ for $A>0$. Empirical averages of each bounded continuous test of the $n$ output increment paths converge in probability under $Z_{\rm out}$ to their drifted Brownian expectation by independence. The same holds under $Z_{\rm in}$ by sending $n$ then $A$ to infinity. Uniform boundedness gives convergence of the expectations. Extending the input drift to the line changes the average in expectation by $o(1)$ by the exit estimates for both inputs, summed by distance from the ends. Each full-drift block has the same law by spatial stationarity. Varying $l$ proves the first identity.

The mean at zero is additive in time by composition, independence and repinning. Completing the square and subtracting $B(mt/2)$ shows that its difference from $tm^2/4$ is $O(t^{1/3})$, with constant independent of $t$. Indeed the normalized parabolic errors have uniform unit-box bounds even after shifting only the start by $mt/2$, so the preceding zero-drift sum applies around this new center. Apply the estimate at $nt$ and divide by $n$.

## 3. What can be observed across a short interval

**Step 7, proved under Steps 3, 4 and 6.** Use $h\downarrow0$ and put
$$
 g=h^{3/5},\qquad l=h^{19/30},\qquad \rho=h^{13/20}.
$$
Write $O(h^\infty)$ for a quantity bounded by $C_Ah^A$ for every fixed $A>0$. Constants may depend on $A$, a fixed polynomial bound on the number of observations and the constants in Steps 3 and 4. For each $K$ among $P,Q,Q^\top$ put $Y=K_hB$. For a nonempty finite set $I$ of polynomial size with extremes $p,q$, define
$$
 Z=(Y(x)-Y(p))_{x\in I},\qquad U_a=Y(p)-B(p-a),\qquad V_a=B(q+a)-Y(q).
$$
The triple $(U_g,Z,V_g)$ has, up to $O(h^\infty)$ in total variation, the product of its marginal laws. For every two choices $K,K'$ the laws of $U_g^K$ and $-V_g^{K'}$ agree to that accuracy.

At a deterministic cut, groups of changes $Y(x)-B(x)$ on opposite sides and at distance at least $2\rho$ from the cut can be separated into independent groups, together with input increments internal to each side, at cost $O(h^\infty)$ in total variation. Indeed apply T4 from Step 4 with normalized radius $\rho/h^{2/3}$ and restrict the starts to half that radius. For $Q^\top$ reflect the copies. The ratio grows as a power, so the coupling and exit errors remain $O(h^\infty)$ after a polynomial sum. Replace in the joint law and each marginal. Fixed moments on discrepancy events obey the same bound by Cauchy–Schwarz.

For $|\phi|\le1$ measurable, use formal moment series, writing $\simeq$ for equality of each fixed coefficient up to $O(h^\infty)$. Put
$$
 F_\phi(u,v)=\mathbb E\big[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}\big],\qquad
 L(u)=F_1(u,0),\quad M(v)=F_1(0,v).
$$
The last two are independent of position. We have
$$
 F_\phi(u,v)M(u)L(v)\simeq\mathbb E\phi(Z).\tag{C5}
$$
Add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the respective outer variables. The sums are independent output increments of variance $4l$, independent of $Z$ by (C4). Cutting at $p-l,q+l$ separates the additions with laws $V_l,U_l$ from each other and the original triple, proving (C5) after Gaussian normalization.

At a single point $p=q$, $F_1(z,z)=1$ by cancellation. Thus $LM\simeq1$. Differentiate (C5) in $u$ before setting $u=v=z$. With $\Delta=Y(p)-B(p)$ this gives
$$
 L'/L\simeq -M'/M\simeq \partial_uF_1(z,z)
 =\mathbb E[\Delta e^{z(B(p+l)-B(p-l))-2lz^2}]\simeq hz^2.
$$
Indeed the remaining term $B(p)-B(p-l)-2lz$ has zero tilted mean. For real $|z|\le1$ the density adds drift $2z$ on the interval. Extending the drift costs $O(h^\infty)$ by Step 6, which gives the full mean $hz^2$. This estimate holds coefficientwise since all fixed derivatives are uniformly bounded on this interval by Gaussian moments and Cauchy–Schwarz. For derivative order $j$ use forward differences of step $h^A$ with Taylor error $O_j(h^A)$ for arbitrarily large $A$.

Consequently $L(z)\simeq M(-z)\simeq\exp(hz^3/3)$, and (C5) gives product moments uniformly in the middle test. To increase $l$ to $g$, refresh Brownian increments outside $[p-l,q+l]$. The shorter triple is preserved except with probability $O(h^\infty)$ and is now independent of the original two exterior increments. Thus the longer law is obtained to this accuracy by convolution at both ends with independent centered normals of variance $2(g-l)$. This also holds for the outer marginals. Every unit bounded test after convolution has derivatives of order $k$ in the two outer arguments bounded by $C_k g^{-k/2}$ by Gaussian scaling. Expand at zero through order $k-1$. The polynomials match by the moment identities, and each expected remainder is $O_k((l/g)^{k/2})$ since $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$. Arbitrary $k$ proves the assertions.

**Step 8, proved under Step 7 and its separation estimate.** For $S=P,Q$ compare two pairs
$$
 (+)\quad (X,Y)=(B,S_h B),\qquad
 (-)\quad (X,Y)=(-Q_h^\top(-B),B).
$$
Partition a deterministic interval into consecutive cells of length $2g$ with finite grids including both endpoints, polynomially many points overall. Observe a prescribed one of $X,Y$ on the first cell, subtracting its starting value from both profiles. After each observed cell continue with the same process or skip one cell and switch by any common measurable rule depending on the record so far. Stop at the end. The record laws agree up to $O(h^\infty)$ in total variation uniformly in the rule.

For a run of consecutive observed cells of one process $C$ from $p$ to $q$, record its internal increments from $p$ and the two increments $C(p)-B(p-g)$ and $B(q+g)-C(q)$, the latter two used only for jumps. The jump across a skipped cell is the outgoing increment plus the next incoming one. For each deterministic candidate run these three parts are independent to the stated accuracy by Step 7 or independent increments. The internal law is Brownian. The outer laws are $(N,N)$ for $C=B$, $(U_g^S,V_g^S)$ for $C=S_hB$, and $(-U_g^{Q^\top},-V_g^{Q^\top})$ for $C=-Q_h^\top(-B)$, with $N$ the centered normal law of variance $2g$.

Replace runs by independent products in descending order of possible starts. For a fixed start $p$ the event of starting and past data, including the previous outgoing increment, use only changes through $p-2g$ and Brownian increments through $p-g$. A prescribed run starting at $p$ uses changes from $p$ onward and increments from $p-g$ onward. Absolute levels cancel. Separation there gives independence to $O(h^\infty)$. For each candidate end $q$, test the past and this triple with the indicator of this start and end, averaging the already simulated future. The decision to end does not use the outgoing increment. Replace by the product and sum over $q$ without conditioning on selection. This gives exactly the simulation drawing one independent Brownian path until the run stops and then drawing the outgoing increment. The first run omits the incoming increment. There are only polynomially many start and end pairs. In the simulation the only visible outer data are sums at switches. They have matching laws by Step 7 convolved with $N$ in each case. Successive replacement therefore costs $O(h^\infty)$.

## 4. Comparison between two barriers

**Step 9, proved under Steps 3 to 8.** Fix $T>0$. Let $L=L_0+c_1$ and $V=V_0+c_2$. Each of $L_0,V_0$ has a law of bounded density relative to $B(x)-|x|$, the variable $c_1$ has a bounded compactly supported density, and $c_2$ is deterministic. Sample these independently and use independent profiles and kernels for all distinct factors below. Constants may depend on $T$, these bounds and shifts, and the two field laws. For $S=P,Q$, write
$$
 H_{A,U}(X,Y)=\big[\inf(U-Y)-\sup(A-X)\big]_+,\quad
 J_S(s)=\mathbb E H_{Q_{T-s}L,-S_s^\top V}(B,B),\qquad 0\le s\le T.
$$
Here $H$ is the Lebesgue length of the interval of shifts $c$ satisfying $A\le X+c$ and $Y+c\le U$ everywhere. For $0<h\le T-s$ set $A=Q_{T-s-h}L=A_0+c_1$ and $U=-S_s^\top V$. Composition and $\sup(K_t f+g)=\sup(f+K_t^\top g)$ give
$$
 J_S(s+h)-J_S(s)=\mathbb E_+ H_{A,U}(X,Y)-\mathbb E_- H_{A,U}(X,Y).\tag{C6}
$$
The two experiments are those of Step 8 with independent barriers.

Put $\Lambda=\log(1/h)$, $\eta=\sqrt g\,\Lambda^2$, $M=2g\lceil\Lambda^2/(2g)\rceil$, and $I=[-M,M]$. The variable $W=1+|A(0)|+|U(0)|+|X(0)|+|Y(0)|$ bounds the length and every admissible $|c|$ even for tests on a set containing just zero. It has uniform exponential tails by Step 6, so events of probability $O(h^\infty)$ contribute $O(h^\infty)$ in expected lengths. All the following estimates are uniform in $s$.

First, for an event of increments of $A_0,U$ on $[x-1,x+1]$ and independent auxiliary data, let $p$ be its probability on replacing these two increments by independent copies of Brownian increments. Its actual probability is at most
$$
 h^{-o(1)}p^{9/10}+O(h^\infty).\tag{C7}
$$
Dominate the two initial laws by their density bounds. Restrict their maximizations to $[x-D,x+D]$, $D=\Lambda^{2/3}$. The cost is $O(h^\infty)$ by the physical exit bounds in Step 6. After subtracting the two input levels at $x$, the changes of drift from zero have joint density of tenth norm at most $e^{CD}=h^{-o(1)}$ by completing the square on the intervals of constant slopes $\pm1$. Apply Hölder, undo the restrictions at zero drift and use (C4) in both orientations. This includes duration zero.

Except on an event of probability $O(h^\infty)$ all of the following hold in each experiment.

* For $|x|\ge M$, we have $A(x)\le-5|x|/8$, $U(x)\ge5|x|/8$ and $|X(x)|,|Y(x)|\le|x|/4$. Also $W\le M/8$.
* On $[-M-2,M+2]$, the difference $|X-Y|$ is at most $\eta$, and each of $A,U,X,Y$ oscillates by at most $\eta$ over distances $2g$ and by at most $h^3$ over distances $h^{10}$.

Indeed sum reflection and the change bounds over exterior integer intervals at a small multiple of the distance to zero. For the difference use $\eta/h^{1/3}=h^{-1/30}\Lambda^2$. For the oscillations cover by intervals twice the tested length spaced by that length. Reflection gives Gaussian exponents at least $c\Lambda^4$ and $ch^{-4}$ respectively. Use (C4) and (C7), which absorb polynomially many tests.

**The small gap estimate, proved.** On the good event, if $\inf_I(U-A)<40\eta$ and a shift is admissible, some endpoint $x$ of the $2g$ cells has
$$
 -\eta\le U(x)-A_0(x)-c_1\le42\eta,\qquad H_{A,U}(X,Y)\le43\eta .
$$
Moreover on $[x-1,x+1]$ both $B-A_0$ and $U-B$ have increments from $x$ bounded below by $-46\eta$. Indeed one of $X,Y$ equals $B$, so at an admissible shift both margins computed with $B$ are at least $-\eta$ throughout this interval and each is at most $43\eta$ at $x$. The increment tests are independent of $c_1$, whose displayed restriction costs $C\eta$.

Under Brownian replacement the two increment tests have joint probability at most $C\eta^4$. Each separately costs at most $C\eta^2$ by reflection on the two independent sides of a variance-four Brownian motion. They are negatively correlated. Condition on both replacement barriers and orient the independent increments of $B$ outward from $x$ on a finite grid. The first indicator is increasing and the second decreasing in all these increments, so their joint expectation is at most the product. This inequality follows in one coordinate by subtracting an independent copy and in several by conditioning successively, since conditional integration in one coordinate preserves monotonicity in the rest. The two conditional probabilities depend on independent barriers. Integrate and pass to dense grids by continuity.

Consequently (C7), the length bound, the random offset, and the number of cell endpoints give
$$
 \mathbb E_\pm[H_{A,U}(X,Y)\mathbf1_{\{\inf_I(U-A)<40\eta\}}]
 \le C(1+M/g)\eta^{2+18/5}h^{-o(1)}+O(h^\infty)
 =O(h^{27/25-o(1)}).\tag{C8}
$$
The exponent is $(3/10)(28/5)-3/5=27/25>1$.

**The separated barriers, proved.** Retain only $\inf_I(U-A)\ge40\eta$, an event of the barriers. Subdivide each cell into $\lceil 2g/h^{10}\rceil$ equal pieces and use their endpoints. On the good event the tests on $I$ suffice by the exterior bounds, and this mesh changes the length by at most $4h^3$. Put $p=-M$ and change variables to $z=c+X(p)$. Every admissible grid shift gives $|z|\le3M/8$. For $|z|\le M/2$ start with $X$ and apply Step 8 to $X_z=X-X(p)+z$, $Y_z=Y-X(p)+z$, testing $X_z\ge A$ on observed $X$ cells and $Y_z\le U$ on observed $Y$ cells. Continue unless the corresponding margin $U-X_z$ or $Y_z-A$ at the right endpoint is at most $10\eta$, in which case skip one cell and switch.

The first margin starts at least $M/8>10\eta$. Each margin oscillates by at most $2\eta$ per cell and their sum is at least $39\eta$. Thus the observed margin stays above $8\eta$, guaranteeing the omitted test. At a switch this margin ends at most $10\eta$ and stays between $6\eta$ and $12\eta$ through the skipped cell, where the other margin is at least $27\eta$. Both tests hold on the skip, and the induction resumes. Passing all observed tests therefore coincides with grid feasibility on the good event. For each fixed $z$ condition only on the barriers. Step 8 bounds the difference in acceptance probabilities by $O(h^\infty)$. Integration costs at most $M$, including on the exceptional event where acceptance and feasibility may differ. By (C6) and (C8), the uniform one-step error is $O(h^{27/25-o(1)})$. Summing $T/h$ steps with $h=T/n$ gives $J_S(T)=J_S(0)$. The latter is independent of $S$, so
$$
 \mathbb E H_{L,-V}(B,P_TB)=\mathbb E H_{L,-V}(B,Q_TB).\tag{C9}
$$

## 5. Recovery of the law

**Step 10, proved under (C9) and the localization above.** Let $E$ be the continuous sublinear functions with norm $\sup_x|f(x)|/(1+|x|)$. Brownian motion is in $E$ almost surely by reflection on dyadic intervals. Its support is all of the pinned subspace. Indeed this space is separable by division by $1+|x|$. Two independent Brownian paths in a common small ball of positive mass show by their difference divided by $\sqrt2$ that every ball about zero has positive mass. Translation by a pinned compactly supported piecewise linear function preserves equivalence of laws by the Gaussian increment density, and these functions are dense.

Thus (C9) holds for deterministic $L,V\in-|\cdot|+E$. Condition the two initial profiles on shrinking balls about the pinned targets, take $c_1$ uniform on shrinking intervals about $L(0)$ and $c_2=V(0)$. The extrema are confined to a common random compact by sublinearity of $B,S_TB$ from (C4) and the linear terms. Testing at zero dominates lengths by an integrable variable. Now use for $n\ge2$ and nonempty finite lists of real sites and prices
$$
 L_n=\max(-n-|\cdot|,a-n|\cdot|,\max_i(l_i-n|\cdot-x_i|)),\qquad
 V_n=\max(-n-|\cdot|,\max_j(v_j-n|\cdot-y_j|)).
$$
The suprema decrease to the corresponding maxima over the prescribed sites since on the common compact the penalties diverge off these sites. By monotone convergence, for $S=P,Q$ the same function of $a$ is obtained,
$$
 \mathbb E\left[-\max_j(v_j+S_TB(y_j))-\max(a,\max_i(l_i-B(x_i)))\right]_+ .
$$
Its negative right derivative at zero is the probability of $B(x_i)\ge l_i$ for all $i$ and $S_TB(y_j)<-v_j$ for all $j$. Difference quotients are bounded by one. These events determine the joint law of $(B,S_TB)$ by continuity. Condition $B$ on shrinking balls and use independence and continuity of the action from $E$ to local uniform convergence to obtain equal output laws for every pinned input in $E$, hence all of $E$ by height translation. Finally approximate an input taking values $a_i$ at finitely many sites $x_i$ and $-\infty$ elsewhere by $\max(-n,\max_i(a_i-n|\cdot-x_i|))$. Compact confinement and continuity give locally uniform convergence of the output to the finite maximum, since a maximizing start lies within $O(1/n)$ of a site on each compact output window.

**Step 11, conditional on input 3.** Apply DZ25, Theorem 1.3, to rational times, the identity for coincident times, and inputs with finite rational values on nonempty finite rational sets only. For positive duration the outputs are continuous and bounded above by the logarithmic error and quadratic penalty, hence belong to the space in (2) there. Their hypographs are measurable by rational tests. Each individual output law is the required one by (6) there and Step 10. The operators commute with rational height shifts and are independent over disjoint time intervals. For rational $s\le r<t$, $g\le P_{s,r}f$ implies $P_{r,t}g\le P_{s,t}f$ by order and composition, including the identity when $s=r$. These assertions hold simultaneously on countable data. Single-site inputs recover the entire rational kernel from the common landscape given by DZ25, and continuity determines the full law. Tightness now gives convergence of the original sequence. Axis symmetry gives $d=0$ at $v=1/2$, so evaluation at $(0,0,1,0)$ with $N=2n$ and DV26, Theorem 6.8 give the stated diagonal law.

## Scope

**Conditional dependencies.** This replaces Sections 13 and 14 given inputs 1 to 3. Neither the profile comparison nor curvature in Sections 11 and 12 is proved here. Step 5 uses only the equilibrium at the fixed slope $d$ in LPP and at the symmetric exponential parameter. It needs no stationary height estimate or rate of exit from equilibrium for either model. Step 4 needs no convergence at equal limiting times. The moving cut avoids the adjoint identity (14.1) and the moment argument avoids analytic continuation and Fourier inversion. The bound (C8) uses reflected transpose symmetry. Section 6 below supplies a one-sided replacement. The comparison of laws for individual inputs still requires DZ25 to identify all starting points in one environment.

## 6. Optional variant for a field without reversal

**Proved implication.** Steps 6 to 11 identify a continuous field $P$ without assuming its reflected reversal, provided (C1), the forward equilibrium of Step 5, stationarity, independent slabs, composition and T4 hold for $P$. Keep the reference inputs for $Q$. The proof of (C4) is used only for $P,Q,Q^\top$. The size and exit bounds of Step 6 work in both orientations by Step 3. Use (C7) for $A_0$ alone and omit $U$ from the oscillation tests. The following modification of (C8) uses the arbitrary upper barrier argument in the Astra paper, label `smallgap`. Taking the monotonicity inequality before changing drift avoids a loss in summing the upper tests.

Condition on $U$. Let $x_i$ be its leftmost minimizer on cell $i$, a measurable choice by compactness and continuity. If the small gap occurs with an admissible shift, some $x_i$ satisfies the bounds in Step 9 at $x$, by the oscillation of $A$ alone. For each such candidate let
$$
 E_i^-=\{\inf_{|y-x_i|\le1}(B-A_0)(y)\ge (B-A_0)(x_i)-46\eta\},
 \quad
 E_i^+=\{(B-U)(x_i)\ge\max_j(B-U)(x_j)-46\eta\}.
$$
Both are necessary, by the same margin bounds using all of $I$ for the upper test. Given $U,A_0$ they are oppositely monotone in the outward increments of $B$ as before. The upper test does not use $A_0$. Integrating the product bound in $A_0$, applying (C7) only to the lower test, and using reflection give, for $p_i=\mathbb P(E_i^+\mid U)$,
$$
 \mathbb P(E_i^-\cap E_i^+\mid U)
 \le \big[h^{-o(1)}C\eta^{9/5}+O(h^\infty)\big]p_i\,.
$$
To sum $p_i$, raise $B$ by a triangular function of height $47\eta$ at $x_i$ and radius $\eta^2$, subtracting its value at zero. On $E_i^+$ the shifted score at $x_i$ strictly beats every score at distance at least $\eta^2$. Let $w_i$ be the probability of this strict comparison without the shift. All simultaneous winners have diameter at most $\eta^2$, so $\sum_i w_i\le 3+\eta^2/(2g)$ since there is one candidate per cell. The density of the shift has $L^b$ norm at most $e^{Cb}$ for $b\ge2$, by completing the square on the two linear pieces whose total squared derivative integral is $2\cdot47^2$. Thus $p_i\le e^{Cb}w_i^{1-1/b}$. Taking $b=\sqrt{\Lambda}$ and summing by Hölder over $M/g$ cells gives $\sum_i p_i\le h^{-o(1)}$. The random shift $c_1$ and the length each cost $C\eta$. This proves (C8) with error $h^{-o(1)}O(\eta^{2+9/5})=O(h^{57/50-o(1)})$.

Include a minimizer of $U$ on each fine subinterval of the grid. Testing $Y$ there costs only its own oscillation, so the same mesh error holds. Start Step 8 with $Y$, subtracting $Y(p)$ from both profiles. The proof of Step 8 permits either prescribed start since its incoming increment is unused. Use margins $Y_z-A$ on $Y$ cells and $A+40\eta-X_z$ on $X$ cells. They sum to at least $39\eta$ on the good event and have the same oscillation bounds. The first margin is at least $M/8$. The omitted test on an $X$ cell follows from $U\ge A+40\eta$. Thus the same switching proof gives (C9).

**Proved weakening for use with other models.** In this one-sided argument we may replace the right side of (C1) for $P$ by $C_m a^{-m}$ for every $m>0$, and the T4 discrepancy by $C_m r^{-m}$ for every $m>0$, retaining the other assumptions and the same reference. In Step 3 use thresholds $a2^{j/6}$ in units of each link, so the failure probabilities are summable at moment order larger than $12$. The heights still sum since $2^{j/6}d_j^{1/3}$ is summable. Summing the unit-box bounds gives a random error at most $C_t(2+|x|+|y|)^{1/2}$ in place of the logarithm, enough for confinement and bounded-above finite-site outputs. In Step 6 sum inverse powers of $z+j^2$ of arbitrarily high order. This gives all moments for the normalized changes and arbitrarily high polynomial decay for the normalized exits. At physical thresholds at least one, absorb $1+t^{-2/3}$ by increasing the moment order by three. The log density ratio and mean calculation there require only first moments. Step 7 uses only moments, since the differentiated density involves a Brownian increment and $l/h^{2/3},\rho/h^{2/3}$ diverge as powers.

In Step 9 replace $M$ by $2g\lceil h^{-1/8}/(2g)\rceil$. The exterior sums and the bound for $W$ now have errors $O(h^\infty)$ by arbitrary moment orders. The change threshold $\eta/h^{1/3}$ still grows as a power and the oscillations tested are only Brownian or those of the reference lower barrier. Thus (C7) for the lower barrier is unchanged. The number of cells remains polynomial, so the estimate on $\sum_i p_i$ and all remaining steps hold with the same powers.

## 7. Optional variant for sums of path weights

**Proved implication extending (C3).** At each fixed time slab let a lattice or continuum kernel have nonnegative weights $W_N(i,y)$ with
$$
 W_N(i,y')W_N(R,y)\ge W_N(i,y)W_N(R,y')
 \qquad (i\ge R,\ y'\ge y).
$$
For positive temperature $\tau_N\to0$ set $K_N=\tau_N\log W_N$ with $\log0=-\infty$ and
$$
 Y_N(y)=\tau_N\log\int e^{f_N(i)/\tau_N}W_N(i,y)\,\mu_N(di),
$$
where $\mu_N$ is a deterministic locally finite measure and these integrals are positive and finite. Assume the independent pinned inputs $f_N$, kernels on compacts and repinned outputs converge marginally as in Step 5. Require a continuous limiting field satisfying (C1) and superadditivity, so Steps 3 and 4 give continuum localization. On every compact interval $J$ of positive length assume the mass of $J$ and the mass of each fixed open subinterval are eventually positive with $\tau_N\log\mu_N$ of each such set tending to zero. Then the limiting kernel preserves Brownian increments, with no tightness assumption on the absolute height or on the initial site of a sampled path.

In fact, write $\pi_y$ for the normalized measure inside the integral. For $y'=y+1$ and fixed $R$ with positive test weights,
$$
 \pi_y([R,\infty))\le
 \exp\left(\frac{Y_N(y')-Y_N(y)-K_N(R,y')+K_N(R,y)}{\tau_N}\right).
$$
Multiply the ordering inequality by $e^{f_N(i)/\tau_N}$ and integrate over $i\ge R$. By the same tightness and parabolic estimate as in (C3) the exponent is at most $-1/\tau_N$ except on an event whose iterated upper probability tends to zero. Apply the analogous bound on the left using $-R$ and $y-1$. Restriction to $[-R,R]$ then changes the score by at most $-\tau_N\log(1-2e^{-1/\tau_N})$. On this compact interval the upper bound by its mass times the exponential of the maximum and the lower bound from each fixed subinterval give convergence to the compact maximum under locally uniform coupling. Use rational subintervals to approximate the maximizer. Step 5 now applies. For lattice sums use rounded test sites and intervals throughout.

For sums over directed nearest-neighbor lattice paths with product vertex weights, the ordering inequality holds by swapping tails from the first meeting of a pair with reversed endpoints. This maps such ordered pairs of paths injectively into pairs with aligned endpoints, preserves the product of their weights and has inverse on its image by the same first meeting. Additive tangent centering multiplies each kernel by row and column factors and hence preserves the inequality. This extends only the passage of equilibrium to the limit. Other hypotheses, including compact convergence along a subsequence and composition of the limiting field, remain necessary inputs for this application.

