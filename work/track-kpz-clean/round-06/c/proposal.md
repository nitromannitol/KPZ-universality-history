# From a row of stationary heights to the directed landscape

Let the vertex weights be independent with common law. Use station $i$ at layer $l$ for $(i,l-i)$. A path advances one layer per step and increases its station by zero or one. Let $L_{l,k}(i,j)$ denote its maximal arrival sum, counting layers $(l,k]$. Write $f(w)$ for the mean shape per step at station velocity $w$ and $b(d)=\max_{0\le w\le1}(f(w)-dw)$. Put
$$
 K^d_{l,k}(i,j)=L_{l,k}(i,j)-d(j-i)-b(d)(k-l).
$$
The following proof starts with estimates on the lattice. The results after rescaling concern random kernels and do not use a lattice.

**Theorem 1, conditional on the lattice hypotheses in §§1–3.** On each compact velocity interval in $(0,1)$, the shape has a Hölder continuous second derivative bounded above by a strictly negative constant. Put $d=f'(v)$, $\lambda=-f''(v)$ and let $D$ be the limiting variance per station of the row of slope $d$. With
$$
 \beta=(2D/\lambda^2)^{1/3},\qquad \alpha=(D^2/(2\lambda))^{1/3},
$$
the field $K^d/(\alpha N^{1/3})$ at times $l/N$ and positions $(i-vl)/(\beta N^{2/3})$ converges in law, locally uniformly on $s<t$, to the directed landscape of §4. At $v=1/2$ the normalized central value over $2n$ steps converges to the GUE Tracy–Widom distribution of §8.

The row argument uses the translation formula with two observed sites. Comparing two changes of slope at the same height gives the curvature. After rescaling, the expected height under a Brownian input with drift determines the time unit. Localization and independence identify the entire evolution. The proof of Theorem 2 below only needs a linear upper penalty, a lower tail at a single site, a Brownian stationary input and independence estimates.

## 1. Moving one endpoint of a stationary row

Fix one slope $d$. Let $H$ have stationary spatial increments $J_j=H_{j+1}-H_j$ of mean $d$. Write $Y_i=H_i-H_0-di$ and $P(h)_i=(h_i-h_0-di)/\sqrt n$ on $[-n,n]$. Let $Q^{j,t}$ have entries $H_{i+1}$ at $i<j$, $H_j+tJ_j$ at $i=j$, and $H_i$ otherwise. The inputs to this section are as follows.

* The increment $J_0$ has bounded second moment and $\|\max_{|i|\le l}|Y_i|\|_8\le C\sqrt l$ for $l\ge1$.
* There are finite measures $A_{ij}$ on profiles for $i<j$ such that
$$
 \mathbb E\left[J_j\int_0^1 T(Q^{j,t})\,dt\right]
 =d\mathbb E T(H)-\sum_{i<j} A_{ij}(\partial_iT).
 \tag{C1}
$$
Use $C^1$ tests on finitely many sites at or left of $j$, invariant under addition of constants and with bounded first derivatives.
* There are $q>0$ and $0<\rho<1/4$ such that for $-n\le i<j\le n$ and all bounded Lipschitz $g$,
$$
 \left|A_{ij}(g\circ P)-q\mathbb Eg(P(H))\right|
 \le C\big((j-i)^{-\rho}+n^{-7/16}\big)
       (\|g\|_\infty+\operatorname{Lip}_\infty g).
 \tag{C2}
$$

The intended inputs from [the preceding text, §§3, 5, 14–15](../../manuscript/round-05/candidate.md) are (LC3), the limit of (TR5) by (TR7), and the reconstruction estimate (R3) with strict excess. Assume their constants and $q$ are bounded uniformly on each compact interval of slopes. For the local continuity assertion use also the ordering of the uncentered spatial increments for each two slopes under a common coupling.

**Proposition 1, proved under these hypotheses.** Put $D=d^2+2q$. Then $|\mathbb E Y_l^2/l-D|\le Cl^{-\rho}$ for $l\ge1$. The function $D$ is locally Hölder and strictly positive. For every $N\ge1$, standard two-sided Brownian motion $W$, and every one-Lipschitz function $G$ in the supremum norm on vectors indexed by $[-N,N]\cap\mathbb Z$,
$$
 \left|\mathbb E G((Y_i/\sqrt N)_i)
    -\mathbb E G((\sqrt D\,W(i/N))_i)\right|
 \le C N^{-3\rho/25}.
 \tag{C3}
$$

**Endpoint identity, proved.** Let $-n<a_0<\cdots<a_{k-1}\le j<n$, $u$ the last coordinate vector and $X_j=(Y_{a_0},\ldots,Y_{a_{k-1}},Y_j)/\sqrt n$. For a $C^2$ test $F$ invariant under common translations with bounded second derivatives, number the coordinates from $0$ to $k$. Put $h=d/\sqrt n$ and
$$
 Z(Q)=(P(Q)_{a_0-1}-h,\ldots,P(Q)_{a_{k-1}-1}-h,P(Q)_j).
$$
Apply (C1) with $T=F_k\circ Z$. The pin in $P$ cancels by translation invariance, even for $j<0$. On the moving edge the arguments equal $X_j+tJ_j u/\sqrt n$ modulo constants. Before the move $Z(H)$ has the law of $X_{j+1}+hu$ modulo constants by shifting all indices up by one. Thus integration of the derivative and the identity $w'(1)-w(1)+w(0)=\int_0^1t w''(t)\,dt$ for $w(t)=F(X_{j+1}+thu)$ give
$$
 \mathbb E[F(X_{j+1})-F(X_j)]
 =\frac{d^2}{n}\int_0^1 t\,\mathbb E F_{kk}(X_{j+1}+thu)\,dt
   -\frac1n\sum_{i<k} A_{a_i-1,j}(F_{ik}\circ Z).
 \tag{C4}
$$
Taking $a_0=0$, $k=1$, $F=(x_1-x_0)^2$ gives the variance difference $d^2+2A_{-1,j}(1)$ before division by $n$. Sum in $j$ and use (C2) at $n=l$. For slopes $d,e$ the ordered coupling gives $\|Y_l^d-Y_l^e\|_1\le2l|d-e|$. Interpolation with the fourth moment bound gives a second norm at most $C\sqrt l\,(\sqrt l|d-e|)^{1/3}$. Factor the variance difference and take $l\asymp |d-e|^{-1}$ for nearby slopes. The exponent $\min(\rho,1/6)$ works. Positivity follows from $q>0$, so $D$ is bounded away from zero on compact intervals.

**One Gaussian step, proved.** Suppose the second derivatives of $F$ have supremum norms at most $M_2$ and Lipschitz constants at most $M_3$ in the maximum norm. Use (C2) and sum the main terms before changing arguments. Since $\sum_{i<k}F_{ik}=-F_{kk}$, changing the arguments to $X_j$ costs at most $CM_3n^{-3/2}$ by the first moment of $J_j$. The functions on $P(H)$ in (C2) have Lipschitz constant at most $M_3$. For an independent $\zeta\sim N(0,D/n)$ Taylor expansion to second order now gives
$$
 \left|\mathbb E[F(X_{j+1})-F(X_j+\zeta u)]\right|
 \le C\left(\frac{M_3}{n^{3/2}}+
 \frac{M_2+M_3}{n}\sum_{i<k}
 [(j+1-a_i)^{-\rho}+n^{-7/16}]\right).
 \tag{C5}
$$

**The grid, proved.** Take $n=2N$ and an even number $m\asymp n^{8\rho/25}$ of rounded equal gaps on $[-N,N]$, including both endpoints and zero. It suffices to treat the grid values with the value at zero subtracted and to extend by holding constant up to the next grid point. Indeed the $L^8$ norm of the largest error over the gaps is bounded by $C m^{1/8}/\sqrt m$ under either law by the increment bound and Brownian reflection. The change of normalization between $\sqrt n$ and $\sqrt N$ costs a constant.

Write the grid test in terms of its consecutive differences. Add independent $N(0,\sigma^2)$ noises to these differences. The expected error is at most $C\sigma\sqrt m$ by the maximal inequality for partial sums. For each gap $[a_{k-1},a_k]$, keep all earlier actual observations, take the moving last value at $j$, complete the gap to $a_k$ by independent Gaussian steps of variance $D/n$, and use Gaussian steps in every later gap. At $j=a_{k-1}$ the current endpoint duplicates the preceding observation, so the sums join exactly. For the comparison from $j$ to $j+1$ integrate the common Gaussian future after $j+1$ into the test $F$ in (C5).

Changing a single site value changes at most two gaps with coefficients of modulus one, including the moving coordinate since it translates the entire future. A change of all site values of maximum norm $r$ changes the unsmoothed test by at most $Cr$, by subtracting the pinned value. Thus $M_2\le C/\sigma$ and $M_3\le C/\sigma^2$ independently of $m$. Indeed take one or two derivatives on the Gaussian gap density. Their first norms along these directions are bounded by $C/\sigma,C/\sigma^2$ by the Gaussian integrals, and a remaining finite difference uses the unsmoothed Lipschitz bound. Integration over the future preserves these estimates.

Each earlier site contributes at most $Cn^{1-\rho}$ inside the sum over all later $j$ in (C5). Over at most $2n$ steps the total error, with smoothing and extension, is bounded by
$$
 C\left(m^{-3/8}+\sigma\sqrt m+n^{-\rho}m\sigma^{-2}\right).
$$
Take $\sigma=m^{-7/8}$. This proves (C3), in particular for the maximum against arbitrary fixed offsets on every nonempty subset.

## 2. Two tilts at one height

In addition to §1 assume that each slope $d$ has an interior contact $v=v(d)$ and the stationary row evolves by the arrival recursion independently of future weights, with mean change $d(j-i)+Tb(d)$ from station $i$ to station $j$ over time $T$. Assume $f$ is concave and continuous and every interior velocity has a supporting slope. For $j$ nearest $vT$ take scales $A=A_T(d),W=W_T(d)$ such that
$$
 c T^{1/4}\le A,\qquad W\asymp A^2,\qquad W=o(T),\qquad A_{2T}\le C A_T.
$$
Uniformly on compact intervals of slopes, suppose
$$
 \frac{K^d_{0,T}(i,j)}{A}\le X-c|i|/W
$$
for every feasible $i$, and that $X$ and the absolute normalized scores at $0,\pm\lfloor W\rfloor$ have tails $Ce^{-cx^\theta}$ at $x\ge1$ for some $\theta>0$. Assume similarly for the maxima of $|Y_i|/\sqrt l$ over $|i|\le l$ at every slope. These inputs are (LC1), (LC3), (LC5) in the contact frame and the fixed-window lower estimate. No estimate for paths at a perturbed slope enters the localization.

**Proposition 2, proved under these hypotheses.** The function $b$ and the negative of $f$ are locally $C^{2,\gamma}$ with strictly positive second derivatives, for some $\gamma>0$ on each compact interior interval. Uniformly there $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$.

**Localized tilt, proved.** For $e=d+z/A$ stationarity gives
$$
 \frac TA[b(d+z/A)-b(d)]+\frac{jz}{A^2}
 =\mathbb E\max_i\{K^d_{0,T}(i,j)/A+Y_i^e/A+zi/A^2\}.
 \tag{C6}
$$
Fix a small $z_0>0$ so that for $|z|\le z_0$ the tilt consumes at most half the linear penalty. For dyadic $r\ge1$, on $rA^2\le |i|\le2rA^2$ the row term has supremum of absolute values with tail $Ce^{-cx^\theta}$ at $x\sqrt r$ after reducing $\theta$ if needed. The same holds for $G(i/A^2)$ with $G$ an independent two-sided Brownian motion of variance rate $D(d)$. Comparison with the trial at zero and Cauchy–Schwarz therefore bound the expected gain from this shell by $C(1+r)e^{-cr^{\theta/2}}$ in either case. Only upper bounds on shell scores and a lower bound at zero are used.

Take $L=(\log(2+A))^{6/\theta}$, and let $F(z)$ be the right side of (C6) restricted to $|i|\le LA^2$, with the row replaced by $G(i/A^2)$. The shell sum costs less than every power of $A^{-1}$. Apply (C3) at slope $e$ conditionally on the slab with radius $\lceil LA^2\rceil$, using a fixed compact enlargement of the slopes. Couple the two Brownian motions by changing their amplitude. If $\nu$ is the Hölder exponent of $\sqrt D$ and $\xi=3\rho/25$, these errors are at most $C\sqrt L(A^{-2\xi}+A^{-\nu})$. Thus (C6) equals $F(z)+O(A^{-\epsilon})$ for each fixed $0<\epsilon<\min(2\xi,\nu)$, uniformly for $|z|\le z_0$.

**Derivatives, proved.** The same shell estimates give a uniform second moment for the random maximum defining $F(z)$, by using fourth moments on each shell. Adding drift on $[-L,L]$ multiplies the Brownian law by $\exp\{z[G(L)-G(-L)]/D-Lz^2/D\}$. The third derivative of this density divided by the density has second norm $O(L^{3/2})$ under the tilted law by Gaussian integration. Consequently $\sup_{|z|\le z_0}|F'''(z)|\le CL^{3/2}$.

To bound $F''(0)$ below, fix $R$ large enough that the two outer trial stations in $A^2$ units lie in $[-R,R]$. Write $\psi(x)=\max(-R,\min(R,x))$. Replacing $zx$ by $z\psi(x)$ decreases the symmetric second difference at zero, since the sum of the two maxima at opposite signs optimizes over an unordered pair with reward $|z|$ times its separation. Decompose
$$
 G(x)=G^\perp(x)+Z\psi(x),\qquad
 Z=\frac{G(R)-G(-R)}{2R}.
$$
The residual is independent of $Z$ by zero covariance. Let $u(z)$ be the expected clipped maximum with the residual in place of $G$. This function is convex and $R$-Lipschitz. Jensen gives $u(0)\le F(0)\le C$. Testing the two outer stations on opposite sides gives $u(a)+u(-a)-2u(0)\ge1$ at a fixed $a>0$, since they have expected normalized scores bounded below and separation bounded away from zero. Hence the positive measure $u''$ has mass at least $1/a$ on $[-a,a]$ by integration against $(a-|x|)_+$. The original clipped mean is the convolution of $u$ with the density of $N(0,D/(2R))$. That density is bounded below on this compact interval. Therefore $F''(0)\ge c>0$.

**Comparison, proved.** For $Q_d(x)=[b(d+x)+b(d-x)-2b(d)]/x^2$, Taylor expansion gives for $0<t\le z_0$
$$
 \frac{T}{A^3}Q_d(t/A)= F''(0)+O(tL^{3/2}+A^{-\epsilon}t^{-2}).
 \tag{C7}
$$
For small $x>0$ choose the first dyadic $T$ with $A_T\ge x^{-1/(1+\epsilon/4)}$. Then $t=xA\asymp A^{-\epsilon/4}$ by doubling. Apply (C7) at $t$ and $t/2$ with this same $T$. The positive lower bound gives $Q_d(x)>0$ and
$$
 |Q_d(x/2)/Q_d(x)-1|\le C x^\tau,\qquad
 \tau=\epsilon/(8+2\epsilon).
$$
Here $L^{3/2}$ is absorbed by $A^{\epsilon/8}$. At one fixed sufficiently small $x_0$ the positive continuous functions $Q_d(x_0)$ have uniform upper and lower bounds on the compact slope interval. Summing logarithmic differences at $x_j=2^{-j}x_0$ gives uniform convergence at rate $Cx_j^\tau$ to a positive continuous function bounded away from zero. Moving the differences to smooth test functions identifies it with the distributional $b''$, hence with the classical derivative by integrating twice. Since $b$ is one-Lipschitz, $|Q_d(x_j)-Q_e(x_j)|\le4|d-e|/x_j^2$. Taking $x_j\asymp |d-e|^{1/(2+\tau)}$ gives exponent $\gamma=\tau/(2+\tau)$.

Every contact now equals $-b'(d)$ by the supporting inequalities. The map $d\mapsto -b'(d)$ has a Lipschitz inverse on compact subintervals of its range. Every interior velocity has a supporting slope and such slopes stay bounded on compact interior intervals by concavity. Inverting gives $f'(v)=d$ and $-f''(v)=1/b''(d)$. To recover the scale at every large $T$, take $t=A^{-\epsilon/4}$ in (C7). Since $Q_d(t/A)\asymp1$, the positive lower bound gives $T/A^3\ge c$. For the reverse bound take the symmetric second difference in (C6) at the fixed tilt $z_0$. The right side is uniformly bounded by the shell estimates. The left side is $(T/A^3)z_0^2 Q_d(z_0/A)\ge cT/A^3$. This gives the asserted powers.

## 3. Taking a lattice limit

For $N\ge1$ write $S_N=\alpha N^{1/3}$ and $W_N^\circ=\beta N^{2/3}$. Use the value $K^d/S_N$ at feasible pairs of positive duration and zero at other mesh points. Use multilinear interpolation in the four original indices. We give two ways to obtain the estimates needed below. The first uses the layer bounds of the lattice argument. The [second](weak-tails.md) starts from a weaker pair estimate, a Brownian input and two tail conditions. When the pointwise shape expansion has already been obtained, [four fixed displacements](weak-tails.md#8-four-fixed-displacements-suffice-when-the-curvature-is-given) suffice for the pair estimate.

**Assumptions for the first route.** In addition to §§1–2 assume the following estimates, uniform on compact interior slope intervals. In a time interval of length $T$, in units $T,W_T,A_T$ and in the frame moving with velocity $v$, the following holds for each fixed $R\ge2$.

1. For some $\theta>0$ all paths of duration $h\in(0,1]$ in scaled time with either endpoint in $[-R,R]$ have centered score at most $Xh^\theta-c h^{-\theta}\operatorname{diam}\pi$ in scaled units. Here $\operatorname{diam}$ is spatial diameter in this frame and $\mathbb P(X>z)\le C_R e^{-c_Rz}$ at $z\ge1$.
2. For feasible pairs within the window with duration at least $1/R$, the absolute score and its spatial Hölder constant at common time cuts are bounded by $Y$ with $\mathbb P(Y>z)\le C_R e^{-c_R z^\theta}$. A single characteristic pair over the whole interval, rounded by at most two stations, has an absolute score tail $Ce^{-cz}$ in these units.

These are (LC11) and the uniform spatial and prescribed-pair bounds at the end of the layer argument. Assume the largest absolute weight in each compact rescaled space-time box divided by $S_N$ tends to zero in probability, automatic for bounded laws. Proposition 2 makes $A_T,W_T$ comparable to $S_T,W_T^\circ$.

**Tightness, proved under these hypotheses.** Fix $R\ge2$, all times and positions in $[-R,R]$ and duration at least $1/R$. Use fixed enlargements of these windows. Short characteristic connections of $m$ steps obtained by rounding the site at one end have lower scores at least $-Z(m/N)^{1/4}$ in $S_N$ units, simultaneously for all $1\le m\le N$ with $Z$ tight. For dyadic $a\le m<2a$ cover the window by $C_R(N/a)^{5/3}$ boxes of duration $4a$ and width $C_Ra^{2/3}$ in stations, with time origins spaced $a$ and moving spatial origins spaced $a^{2/3}$. At threshold $C_R z(a/N)^{1/4}$ the failure per box is at most $C_R\exp[-c_R(z(N/a)^{1/12})^\theta]$. This sums uniformly to zero as $z\to\infty$. For bounded $a$ one may use the bound on the largest weight to obtain a uniform $o_{\mathbb P}(1)$ error instead.

Shorten a long pair at one end by $m\le\delta N$ steps along this rounded connection. Concatenation gives one inequality between the two scores. For the converse cut the optimizer of the longer pair. The remaining part has bounded upper score uniformly in probability by the first bound, since it keeps the far endpoint. Thus the removed piece has score bounded below uniformly in probability. The first bound now gives diameter $O_{\mathbb P}(\delta^\theta)$ and upper score $O_{\mathbb P}(\delta^\theta)$. Spatial Hölder control compares the cut to the rounded position on a fixed enlargement. Shorten both pairs to the intersection of their time intervals and use this argument at both ends. It gives equicontinuity in probability as $\delta\downarrow0$ after $N\to\infty$. Cell diameters are $O(N^{-2/3})$, and all corners in the fixed window are eventually feasible. Convexity of interpolation preserves the estimates. Compact exhaustion proves tightness.

**Properties of each limit, proved.** Write $P$ for a subsequential limit in time-first order. Translations follow by rounding to lattice translations. Adjacent slabs are independent by using the same rounded common cut and counting each layer once. Reversal of space and time with endpoints interchanged changes arrival sums to departure sums, with endpoint error vanishing on compacts. For a deterministic pair of rescaled duration tending to $h>0$ and displacement tending to $a$, let $m$ be its step count and $w$ the actual station velocity. At slope $f'(w)$ the prescribed-pair bound applies since $w\to v$ and that slope stays in a compact interval. The remaining deterministic term satisfies
$$
 \frac m{S_N}[f(w)-f(v)-d(w-v)]\longrightarrow -a^2/h
$$
by $\lambda\beta^2=2\alpha$. Consequently for all $h>0$ and $a\in\mathbb R$,
$$
 \mathbb P(|P(0,0;h,a)+a^2/h|>z h^{1/3})\le Ce^{-cz}
 \qquad(z\ge1).
 \tag{C8}
$$
The path bound at the actual duration gives a uniform exponential upper tail for the supremum of score plus a positive multiple of absolute displacement over starts in a unit interval and ends in a unit interval, in units $h,h^{2/3},h^{1/3}$. The constants are independent of the two intervals. Pass first on each fixed compact rectangle and then use continuity.

At each fixed starting cut take the centered stationary row independent of later weights, pinning at the station nearest scaled zero. By (C3) and $\beta D=2\alpha^2$ it converges on compact sets to variance-two two-sided Brownian motion pinned at zero. One can use (C3) on the interpolated tests on each compact interval since interpolation does not enlarge the Lipschitz constant and Brownian interpolation converges uniformly there. The pinned output has the same convergence by stationarity. The next lemma passes the maximum and establishes the required spatial independence.

### Passing composition and independence

The following argument applies also to the Brownian approximations in §9. For those approximations use the row count as time and the horizontal coordinate as position, with the centering specified there.

**Lemma 1, proved under the stated estimates.** Suppose kernels converge jointly on fixed time slabs, locally uniformly in the spatial variables, to continuous spatial kernels. The time cuts may be rational. For each approximation take a spatial mesh tending to zero or the full spatial line. Assume independent adjacent slabs and exact discrete composition, path switching for oppositely ordered endpoints, and that the sum of the scores of two paths is preserved by taking their two ordered envelopes. Assume the unit-rectangle upper bound just obtained and exponential lower tails at a single diagonal pair, uniformly in normalized units, in the limit. For each fixed pair of endpoints in normalized units, suppose the upper limiting probability that some optimizer leaves a strip of radius $r$ about zero tends to zero as $r\to\infty$. For a diagonal pair at the strip center assume this probability is at most $Ce^{-cr}$, uniformly in the duration and center. Include pairs rounded consistently at the two cuts. Suppose a vertical spatial cut separates independent pieces of the underlying medium in the moving frame, assigning boundary variables to just one side. For each fixed slab assume an independent input and its pinned output converge marginally to variance-two Brownian motions after pinning. Then the limits compose, preserve this pinned Brownian law and satisfy the independence estimate in Theorem 2.

**Proof of composition, proved.** For a fixed intermediate cut a compact maximum passes to the limit jointly with the parent score. It equals the parent with probability tending to one as the compact radius increases, by confinement. Superadditivity passes on a countable dense set. For a fixed duration the unit-rectangle bound summed over integer translates gives
$$
 K_t(x,y)\le C_t\log(2+|x|+|y|)-c_t|x-y|
 \tag{C9}
$$
with an almost surely finite multiplier and deterministic $c_t>0$. Thus compact confinement and continuity in the endpoints extend composition from countable dense spatial pairs to all pairs for every rational triple of times. For a continuous field the extension to simultaneous real cuts is proved below.

**Stationarity, proved.** Let $K_n$ be an approximating slab in normalized units, with output $Y_n$. If an optimizer at $y$ starts at $i\ge R$ for $R>|y|+1$, then
$$
 Y_n(R)-Y_n(y)\ge K_n(i,R)-K_n(i,y)
 \ge K_n(R,R)-K_n(R,y).
 \tag{C10}
$$
The path from $R$ to $R$ and the optimizer from $i$ to $y$ have oppositely ordered endpoints. Exchanging their tails gives the second inequality and the missing feasibility. On passing to the limit at each fixed $R$ the left side is Gaussian of size $O_{\mathbb P}(\sqrt R)$, while the right side is at least $cR-O_{\mathbb P}(1)$ by the assumptions. The event has vanishing iterated upper probability. Use $-R$ on the other side. Now restrict to compact starts for finitely many terminals, including the pin. The input is independent of the kernel, so the compact maxima converge jointly. Let the radius grow and use (C9) and Brownian sublinearity. The output is continuous by the same confinement. This proves the stationary law. The same reasoning works jointly for each finite list of input profiles if their optimizing starts are tight.

**Spatial independence, proved.** At unit duration in normalized units put $Y=KB$ and $\Delta=Y-B$ for the independent Brownian input. We first justify restricting starts. For terminals in a unit interval $I=[b,b+1]$, the minimum of $\Delta$ has negative tail $Ce^{-ca}$ at $a\ge1$. Indeed test the diagonal at $b$ and use reflection on both $B$ and the repinned output. Against this bound, a start in $I+j$ at integer distance $|j|\ge2$ must overcome a linear penalty $c|j|$ up to a constant by the rectangle bound. The Brownian oscillation on their common span exceeds a small multiple of $|j|$ with probability $Ce^{-c'|j|}$. Thus the probability of some optimizer at distance at least $r$ from its terminal on this window is at most $Ce^{-cr}$ by summation.

Cut at zero and take finitely many terminals on either side at distance at least $r$. For the left terminals restrict starts to $x\le-r/2$, and then to a large compact interval. Use the reflected restriction for the right. The error is at most $Ce^{-cr}$ plus a term vanishing as the compact grows, by summing the preceding estimate over terminal intervals starting at distance $r$ and going outwards. Approximate these restricted answers using the approximating kernels and the same independent Brownian input. Only increments of that input within the corresponding half-line are needed after subtracting its terminal values.

For the left experiment replace all medium on the right by a fresh independent copy and conversely for the other experiment. Use independent replacements. The restricted answers and the internal Brownian increments are now independent between sides and retain their respective marginal laws. All optimizers with both endpoints on the left of $-r/2$ are bounded on the right by a rightmost optimizer of the diagonal pair at $-r/2$, by ordering envelopes. For Brownian rows order the subdivision points at each row boundary, preserving the sum by permutation of endpoints on each row. Compactness and closure under taking maxima give a rightmost optimizer. Use the reverse order on the right. Rounding the diagonal slightly towards zero if necessary, it follows that all restricted answers agree between original and refreshed experiments except on four events with total upper limiting probability $Ce^{-cr}$. On each side one tests the original and refreshed diagonal paths only. Approximation on finite lists gives the same bound for bounded continuous tests in the limit. Regularity of finite-dimensional laws extends it to bounded measurable tests. Let the compact grow, and then use countable dense evaluations and continuity of paths to obtain the total variation bound for the full records.

~~~
      left endpoints      cut       right endpoints
end        o    •          |           •     o
            \   |          |           |    /
             \  |          |           |   /
start         o •          |           •  o
              -r/2         0          r/2
~~~

The two filled pairs bound entire families of paths. Only the two diagonal pairs on the two arrays require exit estimates.

For the vertex weights of §3, the full-interval diameter penalty and the lower tail at a fixed pair give both exit bounds directly. The diagonal case has uniform constants since its parabolic cost is zero. Lemma 4 gives a second proof from (C8) alone.

## 4. An identification theorem for continuous kernels

For a kernel $K$ write $K_t(x,y)=K(0,x;t,y)$, $K_tf(y)=\sup_x(f(x)+K_t(x,y))$ and $K_t^\top(x,y)=K_t(y,x)$. Use the identity at time zero. By **normalized units** at duration $t$ we mean time $t$, space $t^{2/3}$ and height $t^{1/3}$. Write $B$ for an independent two-sided Brownian motion, pinned at zero with variance rate two.

**Theorem 2, proved in §§4–10 under four hypotheses.** Let $P$ be continuous on $s<t$. Suppose the following hold.

1. The law is invariant under time and space translations and simultaneous reversal of both coordinates with endpoints interchanged. Adjacent time slabs are independent and compose by maximization for each fixed triple of times almost surely for all spatial pairs.
2. In normalized units uniformly over durations and unit intervals $I,J$, for some $c,C>0$ and every $a\ge1$,
$$
 \mathbb P\Big(\sup_{I\times J}\{P_1(x,y)+c|x-y|\}>a\Big)
 +\mathbb P(P_1(0,0)<-a)\le Ce^{-ca}.
 \tag{C11}
$$
3. The pinned output $P_tB-(P_tB)(0)$ has the law of $B$ for every $t>0$.
4. In normalized units put $\Delta=P_1B-B$. At every deterministic spatial cut, on each side observe the increments of $B$ internal to that closed half-line and $\Delta$ on that side at distance at least $r\ge1$ from the cut. The total variation distance of their joint law from the product of the two marginal laws is at most $Ce^{-cr}$ uniformly in duration.

Then there is $\chi>0$ such that for every $m\in\mathbb R$ and $t>0$,
$$
 \mathbb E [P_t(B+m\,\cdot)](0)=\chi t m^2,\qquad
 P(s,x;t,y)\ \overset{\rm law}=\ \mathcal L(x,4\chi s;y,4\chi t)
 \tag{C12}
$$
as fields. Here the **Airy sheet** $S$ is the locally uniform limit in law of
$$
 S_n(x,y)=n^{-1/3}
 [L_n^{\rm Br}(2n^{2/3}x,n+2n^{2/3}y)-2n-2n^{2/3}(y-x)],
$$
where $L_n^{\rm Br}$ maximizes the sum of independent standard Brownian increments on a subdivision into $n$ consecutive intervals, allowing zero lengths. The **directed landscape** $\mathcal L$ is the continuous field with slab law $h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$ at duration $h$, independent slabs on disjoint open time intervals, and simultaneous composition by maximization. Existence of both limits and uniqueness of this law are part of the conclusion. If (C8) holds, then $4\chi=1$.

We first derive the mean in (C12). Then rescale time in $P$ by $1/(4\chi)$, retaining properties 1–4 with changed constants. Compare the resulting field to a rational-time kernel $Q$ with mean $tm^2/4$ and a stationary pair of Brownian inputs. Sections 8–9 construct $Q$ independently of $P$. From now on the comparison requires only rational times and continuity in space. For the lattice application with (C8), the rectangle argument (C27) already supplies (C13) and direct completion of the square gives the mean. In that case the proof of the quadratic penalty and the short-time Taylor expansion below can both be omitted.

### Penalty, localization and drift

**Quadratic upper penalty, proved.** The first two assumptions give, in normalized units,
$$
 \mathbb P\big(\sup_{I\times J}(P_1(x,y)+c'|x-y|^2)>a\big)
 \le C'e^{-c'a},\qquad a\ge1 .
 \tag{C13}
$$
Let $r$ be the distance of the intervals. Divide time into $k$ equal pieces and use cells of width $k^{-2/3}$. For each successive pair of cells with indices $i,j$, let $Z_{ij}$ be its supremum score in the piece's own units. By (C11), $\mathbb E e^{\lambda Z_{ij}}\le C_0e^{-2\epsilon|i-j|}$ for fixed small $\lambda,\epsilon>0$. Independence and summation over sequences of cells give
$$
 \mathbb E\exp\{\lambda k^{1/3}\sup_{I\times J}P_1\}
 \le C(2+k^{2/3}) C_1^k e^{-\epsilon r k^{2/3}} .
$$
Indeed keep half the displacement penalty for the total displacement, sum the remaining geometric series at each step, and allow an error of two cells in the total. For large $r$ take $k=\lfloor\delta r^3\rfloor$ with $\delta$ fixed sufficiently small that $\delta\log C_1<\epsilon\delta^{2/3}/4$. The result is at most $Ce^{-c r^3}$. Markov's inequality gives (C13) for small $c'$, since $|x-y|\le r+2$ there. Bounded $r$ use (C11). At every fixed duration summing over integer pairs gives (C9) with a quadratic penalty.

**Change bound, proved.** For a deterministic $b$-Lipschitz function $\phi$ in normalized units, $P_1(B+\phi)-(B+\phi)$ has absolute supremum tail $C_b e^{-c_ba}$ on each unit interval. The probability of an optimizing start at distance greater than $r$ there is at most $C_be^{-c_b r^2}$. For the upper bound sum (C13) over $I+j$ relative to the terminal interval $I$. Compare the Brownian oscillation with a small multiple of $a+j^2$ by reflection, using $(a+j^2)^2/(1+|j|)\ge c(a+j^2)$. The linear term is absorbed by half the quadratic penalty and a constant depending on $b$. At zero drift the lower bound holds uniformly on $I$ by testing the diagonal at one point and using the Brownian input and output oscillations. This and the upper bounds with $|j|\ge r-1$ prove the zero-drift exit estimate. A zero-drift optimizer gives a lower trial at drift $\phi$ costing at most $b$ times its distance. This proves the remaining lower and exit estimates. The same results hold for the transpose by reversal.

**Stationary drift, proved.** Write $B_m=B+m\,\cdot$. For fixed $t>0$ set $Y=P_tB$ and $D(f)=\exp(m(f(nl)-f(0))/2-m^2nl/4)$ for a fixed $l>0$. Both $D(B)$ and $D(Y)$ have expectation one. Under $D(B)$ the input gains drift $m$ on $[0,nl]$. By the change bound at the two endpoints,
$$
 \mathbb E[D(B)|\log(D(B)/D(Y))|]\le C_{m,t}.
$$
Under $D(Y)$ the $n$ consecutive output blocks of length $l$, each repinned at its left endpoint, are independent Brownian paths with drift $m$. For a bounded measurable test the empirical mean converges in probability to its drifted expectation. If the exceptional probability is $p_n$ under $D(Y)$ it is at most $e^a p_n+C_{m,t}/a$ under $D(B)$ for every $a>0$. Send $n$, then $a$, to infinity. Thus the mean of the empirical average also converges under $D(B)$. Extend the input drift to the entire line. Summing the exit probabilities for both inputs by distance to the ends changes the expected average by $o(1)$. Every full-drift output block has the same increment law by translation, so this law is Brownian of drift $m$. Vary $l$ to obtain the repinned process on the line.

**Mean, proved.** By repinning, independence of the next slab and composition, $\mathbb E(P_t B_m)(0)$ is additive in $t$. The change estimate bounds it locally, so write it as $t\mu(m)$. For large $t$ a trial at zero gives a lower bound $-Ct^{1/3}$, and the proof of the upper change estimate absorbing the drift into half the penalty gives $Ct^{1/3}+Ctm^2$. Thus $0\le\mu(m)\le Cm^2$.

Put $l=h^{3/5}$ and $\Delta_h=(P_hB)(0)$. Adding the drift on $[-l,l]$ agrees at the terminal with the full tilt except with probability $O_m(h^j)$ for every $j>0$, by the normalized exit estimate. The change bound gives the same accuracy in expectation. Consequently
$$
 h\mu(m)=
 \mathbb E\left[\Delta_h
 e^{m(B(l)-B(-l))/2-m^2 l/2}\right]+O_m(h^2).
$$
Taylor expansion of the density to degree two in $m$ costs $O_m(l^{3/2})$ in second norm by the Gaussian integral. Since $\|\Delta_h\|_2\le Ch^{1/3}$, the error is $o(h)$ in this display. After division by $h$, $\mu$ is a pointwise limit of quadratics, hence quadratic by evaluating at $-1,0,1$. The two bounds force $\mu(m)=\chi m^2$. At duration one the trial at position one exceeds $m-C$ on a fixed event of probability at least $1/2$, for large enough $C$ by finiteness. The trial at zero has integrable negative part. Taking $m$ large proves $\chi>0$.

Under the stronger (C8) with the simultaneous rectangle bounds of §9, one can also complete the square in $mx-x^2/t$. Subtract $B(mt/2)$ from the maximum and center the start boxes at $mt/2$. The upper bound by reflection and the trial at $mt/2$ cost $O(t^{1/3})$ in first norm. Dividing by $t$ at large times gives $\chi=1/4$.


## 5. Boundary increments in a short time

In §§5–7 write $P$ for the time-rescaled field, and let $Q$ satisfy the same four assumptions at rational times and the same mean $tm^2/4$. Constants may depend on these two laws. For rational $h\downarrow0$ put
$$
 g=h^{3/5},\qquad l=h^{19/30},\qquad
 \Lambda=\log(1/h),\qquad \eta=\sqrt g\,\Lambda^2 .
$$
Write $O(h^\infty)$ for $O_j(h^j)$ for every fixed $j>0$. The separation error for changes at distance $l$ from a cut is of this order since $l/h^{2/3}=h^{-1/30}$.

**Lemma 2, proved under the four assumptions and the common mean.** Take $Y=R_hB$ with $R=P,Q$ or $Q^\top$. On a deterministic interval $[p,q]$, possibly a singleton, let
$$
 U_a=Y(p)-B(p-a),\quad Z=(Y(x)-Y(p))_{p\le x\le q},
 \quad V_a=B(q+a)-Y(q).
$$
The joint law of $(U_g,Z,V_g)$ differs from the product of the marginal laws by $O(h^\infty)$ in total variation. The laws of $U_g$ and $-V_g$ agree to the same accuracy even for two different choices of $R$. All errors are uniform in the interval.

**Proof of the moment identities, proved.** For every measurable $|\phi|\le1$ set
$$
 F_\phi(u,v)=\mathbb E[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}],
 \quad L(u)=F_1(u,0),\quad N(v)=F_1(0,v).
$$
By spatial translation the two marginal series $L,N$ are independent of $p,q$. For Taylor series at zero let $\simeq$ denote equality of each fixed coefficient to $O(h^\infty)$ uniformly in the interval and test. Then
$$
 F_\phi(u,v)N(u)L(v)\simeq\mathbb E\phi(Z).
 \tag{C14}
$$
Indeed add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the two outside increments. The sums are two independent Brownian increments of variance $4l$, independent of $Z$. The additions have the laws $V_l,U_l$ by translation, referring to the outside lengths $l$. The cuts at $p-l,q+l$ make the additions independent of each other and of the central triple to $O(h^\infty)$ in total variation. The increments of $B$ needed in the central triple are all internal to $[p-l,q+l]$. For every fixed $k$, $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$ by the change estimate. Cauchy–Schwarz on a coupling therefore gives the stated polynomial moment errors.

~~~
  Y      •                      •==========•                     •
       p−2l                     p          q                   q+2l
  B                  •                                •
                    p−l                              q+l
~~~

The outside additions and original increments telescope to the two outside increments of $Y$. The two bottom points are the independence cuts.

At $p=q$, $U_l+V_l=B(p+l)-B(p-l)$ gives $F_1(z,z)=1$ and $LN\simeq1$. Differentiating (C14) in $u$ and setting $u=v=z$ gives
$$
 \frac{L'}L\simeq-\frac{N'}N\simeq\partial_u F_1(z,z)
 =\mathbb E[(Y(p)-B(p))
        e^{z(B(p+l)-B(p-l))-2lz^2}]
 \simeq hz^2 .
$$
Indeed the tilted mean of $B(p)-B(p-l)$ is $2lz$. The exponential gives drift $2z$ on $[p-l,p+l]$. For $|z|\le1$ extend it to the line using the exit and change estimates. The full mean is $hz^2$. This real-variable estimate implies the coefficient estimate since every fixed derivative is bounded on the real interval by Gaussian moments and Cauchy–Schwarz. Use the $k$th forward difference at step $h^j$ for arbitrarily large fixed $j$. After normalization by $h^{kj}$ the approximation error is $O_k(h^j)$ and the errors $O(h^\infty)$ remain of that order. Hence
$$
 L(z)\simeq N(-z)\simeq e^{hz^3/3},\qquad
 F_\phi(u,v)\simeq L(u)N(v)\mathbb E\phi(Z).
$$

**Smoothing, proved.** The cuts at $p-l,q+l$ also separate the two additional Brownian increments from the central triple when increasing $l$ to $g$. Thus up to $O(h^\infty)$ in total variation, both outside coordinates are convolved with independent normals of variance $2(g-l)$. This is true also of the product law. A bounded test of norm one after this convolution has derivatives of order $k$ in those coordinates bounded by $C_k g^{-k/2}$. Taylor expand at zero through degree $k-1$. The moments just proved match all coefficients in expectation even when they depend measurably on $Z$. The expected absolute remainders are $O_k((l/g)^{k/2})$. Taking $k$ arbitrarily large gives the two assertions.

### Observing one path at a time

**Lemma 3, proved.** For $S=P,Q$ compare
$$
 (+)\quad (X,Y)=(B,S_hB),\qquad
 (-)\quad (X,Y)=(-Q_h^\top(-B),B).
$$
Divide a deterministic interval into at most polynomially many cells of length $2g$. Start with $X$. Observe one path on the whole cell. Either continue on the next cell or leave one cell unobserved and switch. Decisions may use all previous observations. Subtract the first observed height from both paths. The resulting record laws agree to $O(h^\infty)$ in total variation uniformly in the rule.

**Proof, proved.** For a run of path $C$ from $p$ to $q$ consider its incoming increment $C(p)-B(p-g)$, its increments internal to $[p,q]$ and its outgoing increment $B(q+g)-C(q)$. They have product law to $O(h^\infty)$ by Lemma 2, by sign reversal in the negative experiment or by independent Brownian increments. The internal law is Brownian. A switch adds the outgoing and next incoming increments.

Justify the use with random runs by replacing possible runs in decreasing order of their starting positions. For a start at $p$, the decision to start here and the earlier record including the preceding outgoing increment use changes at positions through $p-2g$ and Brownian increments through $p-g$. Each proposed triple for $[p,q]$ uses changes from $p$ on and increments from $p-g$ on. Cut at $p-g$ and then apply Lemma 2. For each possible $q$ include the indicator of this start and end in a bounded record test, integrating out the already replaced future. At the initial run omit the past and incoming increment. Summing over $q$ implements a Brownian run stopped by the rule, with an independent outgoing increment drawn at its end, since that increment is unused in deciding the end. The number of deterministic possibilities $(p,q)$ is polynomial, so the total error stays $O(h^\infty)$.

In this construction the visible jump from $X$ to $Y$ has the law of $U_g^S$ or $-V_g^{Q^\top}$ convolved with a centered normal of variance $2g$. For a switch in the other direction use $V_g^S$ or $-U_g^{Q^\top}$. The jumps agree to the required accuracy by Lemma 2.

## 6. One input determines one transition

**Proposition 3, proved under the assumptions of §5.** For every $T>0$ under consideration the pairs $(B,P_TB)$ and $(B,Q_TB)$, including the absolute output heights, have equal laws. The laws of $P_Tf$ and $Q_Tf$ coincide for every fixed continuous input of at most linear growth.

**Moving a time cut, proved.** Let $L=L_0+c_1,V=V_0+c_2$ where $L_0,V_0$ have bounded densities with respect to the law of $B(x)-|x|$ and $c_1,c_2$ are deterministic. Use independent factors throughout, with a common input only when specified. Write
$$
 H_{A,U}(X,Y)=[\inf(U-Y)-\sup(A-X)]_+,\qquad
 J_S(s)=\mathbb E H_{Q_{T-s}L,-S_s^\top V}(B,B).
$$
This length counts all shifts $c$ for which $A\le X+c$ and $Y+c\le U$ on the line. For $0<h\le T-s$, put $A=Q_{T-s-h}L,U=-S_s^\top V$. Moving a kernel across the supremum by transposition and using composition gives
$$
 J_S(s+h)-J_S(s)
 =\mathbb E_+H_{A,U}(X,Y)-\mathbb E_-H_{A,U}(X,Y).
 \tag{C15}
$$
Indeed the first term uses $S_h$ on the independent input as $S_s^\top$ accounts for the rest of that evolution. For the second use $\sup(Q_h A-B)=\sup(A+Q_h^\top(-B))$. The two experiments are those of Lemma 3 with the barriers independent of them.

**Local Brownian comparison, proved.** For an event involving increments of $A,U$ on $[x-1,x+1]$ together with independent auxiliary variables, let $p$ be the probability when both barriers have independent Brownian increments instead. Uniformly in $x$ and durations in $[0,T]$, the actual probability is bounded by
$$
 h^{-o(1)}p^{9/10}+O(h^\infty).
 \tag{C16}
$$
Bound the original input densities and restrict starts to $[x-D,x+D]$ for $D=\Lambda^{2/3}$. This costs $O(h^\infty)$ for both the original drifts and zero drift. Indeed at duration $t>0$ the factor $C(1+t^{-2/3})$ for the normalized unit cover is absorbed by $e^{-cD^2/t^{4/3}}$. At zero duration no restriction is needed. Subtract the input level at $x$. The Gaussian density for the piecewise linear drift on this interval has tenth norm at most $e^{CD}$ by the independent increment formula, splitting at the origin if necessary. Apply Hölder, undo the restriction at zero drift, and use the stationary Brownian law in either orientation. The same proof applies to a single barrier.

**Order estimate, proved.** Three independent variance-two Brownian motions with drifts bounded by $b$, started in order with gaps at most $a\le1$, stay ordered over a unit interval with probability at most $C_b a^3$. For $a>0$ increase both gaps to $2a$ and center at the middle point. With zero drift the density on ordered endpoints $z$ without collision is $\det[p(z_j-u_i)]$ at $u=(-2a,0,2a)$ for the variance-two Gaussian density $p$. Indeed swapping tails of the first colliding pair cancels the terms with collision in the alternating sum by the strong Markov property. Bounded drifts multiply this density by at most $C_b e^{C_b\sum|z_j|}$. In the determinant replace the third row by the sum of outer rows minus twice the middle, then subtract the middle from the first. Their weighted first norms against $e^{C_b|z|}$ are at most $C_ba^2,C_ba$ by the first two Gaussian derivatives. Expand and integrate. The zero case follows by a limit. The two-row bound is $C_ba$ by the first difference.

**Small gaps, proved.** Put $M=2g\lceil\Lambda^2/(2g)\rceil$ and $I=[-M,M]$. Except with probability $O(h^\infty)$ the four profiles oscillate by at most $\eta$ over distances $6g$ on $[-M-2,M+2]$ and $|X-Y|\le\eta$ there. Use reflection and (C16), since $\eta^2/g=\Lambda^4$ beats the polynomial cover, and use compact localization at duration $h$ for the difference. At all $|x|\ge M-6g$ we may also require
$$
 A(x)\le-5|x|/8,\quad U(x)\ge5|x|/8,\quad |X(x)|,|Y(x)|\le |x|/8 .
$$
Sum the Brownian and change tails at a small multiple of distance to zero over physical unit intervals. The change bound on a physical unit interval is uniform in $t\le T$ by the same cover as in (C16). Testing at zero bounds every feasible $|c|$ and the feasible length on $I$ by $W=1+|A(0)|+|U(0)|+|X(0)|+|Y(0)|$, with uniformly exponential tail. Thus $W\le M/8$ except with probability $O(h^\infty)$ and all exceptions cost $O(h^\infty)$ in expected length by Cauchy–Schwarz.

Discard barriers with $\inf_I(U-A)<40\eta$. If a shift is feasible, at some cell endpoint $x$ the gap is less than $42\eta$ and the length is at most $43\eta$. On $[x-1,x+1]$ we have $A\le B+c+\eta$ and $U\ge B+c-\eta$. Hence the increments of $A,B,U$ from $x$, shifted by $-46\eta,0,46\eta$ respectively, stay ordered there. Under replacement each of the two independent sides costs $C\eta^3$. By (C16) the discarded expected length is at most
$$
 C(1+M/g)\eta^{1+54/10}h^{-o(1)}+O(h^\infty)
 \le h^{33/25-o(1)} .
$$

**Wide gaps, proved.** For surviving barriers and $|z|\le M/2$ take $c=z-X(-M)$. Observe $X$ first and test $X+c\ge A$. On cells observing $Y$ test $Y+c\le U$. At the right endpoint continue unless the margin $U-X-c$ or $Y+c-A$ for the path observed is at most $10\eta$. In that case skip one cell and switch.

The first margin starts above $10\eta$. Each margin changes by at most $2\eta$ per cell and their sum is at least $39\eta$. Thus throughout an observed cell the margin stays above $8\eta$ and implies the unobserved test. At a switch it lies between $6\eta$ and $12\eta$ on the skipped cell, so the other margin is at least $27\eta$ there. This ensures both tests and restarts the induction. Passing the tests implies feasibility on $I$, hence $|c|\le M/8$ and feasibility outside as well. Conversely every feasible shift passes and has $|z|\le M/4$. The rule depends only on the observed paths relative to the initial height, the barriers and $z$. Apply Lemma 3 at fixed $z$ conditional only on the barriers. The change of variables in shifts has Jacobian one. The integration length $M$ preserves the $O(h^\infty)$ errors, including the exceptional events where the equivalences were not asserted.

Sum (C15) over $n$ equal time steps $h=T/n$. Since $n h^{33/25-o(1)}\to0$ and $J_S(0)$ is independent of $S$, transposition gives
$$
 \mathbb E H_{L,-V}(B,P_TB)=\mathbb E H_{L,-V}(B,Q_TB).
 \tag{C17}
$$

**Recovering a law, proved.** Let $E$ be the continuous functions $f=o(|x|)$ at both infinities, with norm $\sup |f(x)|/(1+|x|)$. Brownian motion lies there almost surely by reflection on dyadic intervals and has full support in the pinned subspace. Indeed division by $1+|x|$ gives separability. Two independent samples in a common small ball of positive measure show by their difference divided by $\sqrt2$ that every ball about zero has positive mass. Translation by a pinned compactly supported piecewise linear function preserves equivalence by the Gaussian increment formula, and these functions are dense.

Condition the two initial profiles on shrinking balls to obtain (C17) for all deterministic $L,V\in-|\cdot|+E$ by restoring the constants at zero. The extrema remain in a common random compact by the linear terms and sublinearity of both Brownian profiles. Testing at zero gives an integrable bound. For finite nonempty lists of positions and prices take
$$
 L_n=\max(-n-|\cdot|,a-n|\cdot|,\max_i(l_i-n|\cdot-x_i|)),\quad
 V_n=\max(-n-|\cdot|,\max_j(v_j-n|\cdot-y_j|))
$$
for integers $n\ge2$. The suprema decrease to the maxima over the specified sites by compactness and divergence of the penalties off those sites. Thus (C17) gives equality for $S=P,Q$ of
$$
 \mathbb E[-\max_j(v_j+S_TB(y_j))-\max(a,\max_i(l_i-B(x_i)))]_+ .
$$
The negative right derivative at $a=0$ is the probability of $B(x_i)\ge l_i$ and $S_TB(y_j)<-v_j$ for every $i,j$, by bounded difference quotients. These events determine the joint law. Condition $B$ on shrinking balls and use independence and the continuity of the kernel action on $E$ by the quadratic penalty to obtain equal laws for every pinned input, then all of $E$ by adding constants. Truncation to $[-n,n]$ in value approximates every continuous input of at most linear growth under a common linear upper bound. Compact confinement completes the proof.


## 7. Coupling several inputs by one Brownian pair

For continuous functions $b,a$ with limiting slopes at both infinities $b_0<a_0$, put
$$
 T_ba(x)=b(x)+\sup_{u\le x}(a(u)-b(u)).
$$
Let $B,A$ be independent variance-two Brownian motions with drifts zero and one. In addition to the assumptions of §5, assume the pair $(B,T_BA)$, each component repinned at zero, is preserved by a common $Q_t$ followed by repinning. Section 9 proves this for the reference kernels.

**Proposition 4, proved under these hypotheses.** The two kernels have equal laws jointly on all rational cuts.

### A Brownian identity

**Reversal, proved.** For independent Brownian motions $a,b$ of equal variance rate and respective drifts $a_0>b_0$, set
$$
 c=T_ba,\qquad d=a+b-c.
 \tag{C18}
$$
After repinning, $c,d$ are independent Brownian motions with the original respective drifts and variance rate. Moreover the increments of $c$ to the left of a fixed $x$ are independent of $c(x)-a(x)$.

Indeed $W=a-b$ and $a+b$ are independent. Write $S(x)=\sup_{u\le x}W(u)$. It suffices that $2S-W$ has the law of $W$ after repinning and its earlier increments are independent of $S(x)-W(x)$. For a two-sided nearest-neighbor walk with up probability $p>1/2$ the difference $S-W$ is stationary and reversible, with up probability $1-p$, down probability $p$ and a hold at zero in place of a down step. The geometric masses with ratio $(1-p)/p$ give detailed balance. The increments of $2S-W$ are positive on upward moves and holds of $S-W$, negative on downward moves. In reverse, a down step or hold has conditional probability $p$ at every state. Reading backwards from a fixed vertex proves both assertions.

For a Brownian difference with variance rate $\sigma^2$ use steps $\sigma/\sqrt n$ on a time mesh $1/n$ with $p=1/2+(a_0-b_0)/(2\sigma\sqrt n)$. The functional central limit theorem applies by the vanishing step bounds. The probability that the centered fluctuations exceed half the drift at some negative time of modulus at least $M$ is at most $Ce^{-cM}$ by the exponential maximal inequality on dyadic intervals of past lengths. The same holds in the Brownian limit. Since the value at the left endpoint of each compact window is tight, this permits truncation of the running supremum to a compact past. Pass joint laws, including the state at the specified point, to the limit.

**Two deterministic identities, proved.** In (C18),
$$
 b(x)=c(x)+\sup_{u\ge x}(d(u)-c(u)),\qquad
 T_bT_a f=T_cT_d f
 \tag{C19}
$$
when $f$ has limiting slope greater than $a_0$. The first supremum is $-S(x)$, attained when $W$ next reaches $S(x)$. For the second expand at fixed first site $u\le x$. The identity reduces to
$$
 \max_{u\le z\le x}W(z)=S(u)+S(x)+\max_{u\le z\le x}(W(z)-2S(z)).
$$
If $S$ is constant on the interval the formula follows by cancellation. Otherwise the left side is $S(x)$, and the last maximum equals $-S(u)$ by the first visit to $S(u)$.

Consequently an independent Brownian row of lower drift preserves the pair. In fact for three independent motions $a,b,e$ of strictly decreasing drifts, put $c=T_e b$, $d=b+e-c$. The row $T_e$ sends $(b,T_ba)$ to $(c,T_cT_da)$ by (C19). After repinning, $c,T_da$ are independent with the laws of $b,a$ by (C18). Heights subtracted in intermediate steps disappear in the final repinning.

### Comparing one slab

**Choice of inputs, proved.** Fix $k\ge1$. Take mutually independent variance-two Brownian motions $R$ of drift one and $D_i,V_i+|\cdot|$ of drift zero, $1\le i\le k$, independent of the kernels. Put
$$
 R_i(x)=R(x)+\sup_{u\ge x}(D_i(u)-R(u))
 \tag{C20}
$$
and repin each $R_i$. By (C18)–(C19) every pair $(R_i,R)$ has the stationary pair law. They share one upper profile. Only these pair laws are used.

For fixed $T>0$, $0<h\le T$ and $0\le s\le T-h$, write
$$
 H_i=Q_sR_i,\qquad H=Q_sR,\qquad G_i=P_{T-s-h}^\top V_i,\qquad
 z_i=\max_x(H_i+G_i)(x).
$$
Use independent kernels in successive intervals and a common kernel for every input on each interval. For a fresh $K_h$ with $K=P,Q$ set
$$
 Z_i^K=\max_y\{K_hH_i(y)+G_i(y)\}.
$$
Test the vector by a bounded $C^2$ function $\Phi$ with bounded derivatives, multiplied if desired by a measurable function of all $R_i,V_i$ bounded by one.

**Localization, proved.** Put $M=\Lambda^2$ with the short-time quantities in §5. All maxima defining $z_i,Z_i^K$ lie in $[-M,M]$ up to error probability $O(h^\infty)$, uniformly in $s$. Indeed after repinning the $H_i$ have Brownian law and $H$ has Brownian law with drift one. The absolute levels at zero have uniformly exponential tails by the change bound. The changes $G_i-V_i$ have uniformly exponential tails on each unit interval. Use the same bound on $K_hH_i-H_i$ and sum these estimates with Brownian reflection at a small multiple of distance to zero, using the drift $-|x|$ in $V_i$. Test at zero for a lower bound. On $[-M,M]$ the changes $K_hH_i-H_i$ and $K_h H-H$ have magnitude at most $\eta$, and their optimizing starts are within $g$ of the terminal, except with probability $O(h^\infty)$. Use $O((1+M)h^{-2/3})$ windows since both $\eta/h^{1/3}$ and $g/h^{2/3}$ grow as positive powers of $1/h$.

**Variation near a maximum, proved.** Put
$$
 E_i=\{y\in[-M,M]:H_i(y)+G_i(y)\ge z_i-2\eta\}.
$$
Let $F$ be the event that $H-H_i$ varies on $[y-g,y+g]$ for some $i$ and $y\in E_i$. Then
$$
 \mathbb P(F)\le h^{12/25-o(1)}.
 \tag{C21}
$$
Cover the interval by $O(1+M/g)$ windows of radius $g$ with centers $x$. For a given $i$ represent the increments of the pair $H_i,H$ by $B,T_BA$. On $[x-2g,x+2g]$ each of $B,A,G_i$ oscillates by at most $\eta$ except with probability $O(h^\infty)$ by reflection and (C16). If the event occurs in this window, then $B+G_i$ at $x$ is within $4\eta$ of its maximum on $[x-1,x+1]$. The running maximum of $A-B$ increases somewhere within $2g$ of $x$. Hence its value $A(x)-B(x)$ is within $2\eta$ of the maximum of $A-B$ on $[x-1,x]$.

Replace the increments of $G_i$ by Brownian increments in this window as in (C16). On the left half, reading backwards, the three increments of $A,B,-G_i$ stay in increasing order after adding $0,5\eta,10\eta$. This costs $C\eta^3$ by the order estimate. On the independent right half the increment of $B+G_i$ stays below $4\eta$, at cost $C\eta$ by reflection. Thus (C16) gives $h^{-o(1)}(C\eta^4)^{9/10}+O(h^\infty)$ per window. The sum has exponent $(3/10)(18/5)-3/5=12/25$.

**Cancellation, proved.** Condition on the initial data and the exterior kernels. On $F^c$, up to the localization error,
$$
 Z_i^K=\sup_{y\in E_i}\{K_h H(y)+H_i(y)-H(y)+G_i(y)\}.
$$
In fact all maximizers belong to $E_i$, and the two inputs differ by a constant on the interval containing both optimizing starts there. Assign zero to this expression for empty $E_i$. The vector on the right has the same conditional law for $P,Q$ by Proposition 3 with one common input. The localization errors in the bounded test cost $O(h^\infty)$ after averaging.

On $F$ clip each difference $Z_i^K-z_i$ to $[-\eta,\eta]$. This costs $O(h^\infty)$ after averaging. Expand $\Phi$ to first order at $z$. The linear terms have identical conditional expectations by Proposition 3 applied separately to the $H_i$. Each remainder is bounded by $C\eta^2$, so the total error is at most $C\eta^2\mathbb P(F)+O(h^\infty)\le h^{27/25-o(1)}$. Taking $h=T/n$ and summing over the replacements gives equality for $P,Q$ of the laws of
$$
 \left(\sup_{x,y}\{R_i(x)+K_T(x,y)+V_i(y)\}\right)_{i=1}^k
 \tag{C22}
$$
jointly with the initial profiles.

**Support and recovery, proved.** Fix pairs $(x_i,y_i)$ and $m>1+\max_i |x_i|$. Put $p(x)=\max(-m,\min(m,x))$. For integers $n\ge2$ prescribe, up to pinning, the targets
$$
 R(x)=x+n p(x),\qquad D_i(x)=-n|p(x)-x_i|,\qquad
 V_i(y)=\max(-n|y-y_i|,-n-|y|).
$$
Each $D_i-R$ is decreasing so (C20) returns $D_i$ after repinning. These targets lie in the support of the independent motions after subtracting their deterministic drifts in the norm of §6. The mapping (C20) is continuous there. Indeed under perturbations of size $\delta<1/4$ in this norm an optimizing $u\ge x$ has $|u|\le C_{n,m}(1+|x|)$ by comparison with $u=x$ and the drift gap. The repinned error is at most $C_{n,m}\delta(1+|x|)$. The suprema in (C22) are continuous at these data by the quadratic penalty, logarithmic upper error and the negative linear term in $V_i$.

Condition the initial profiles on shrinking balls, using independence of the kernels, and restore the known pinning constants. The objectives for the unpinned data decrease to the scores at $(x_i,y_i)$ since all maxima are confined to a common compact by the case $n=2$ and the penalties diverge off the prescribed pairs. This determines the kernel law at each fixed duration. Independence of adjacent kernels and composition give all joint laws on a finite set of time cuts.

## 8. The matrix convention

For independent standard Brownian rows $b_1,\ldots,b_m$, write $L_m(u,v)$ for the maximum of the sum of increments along a subdivision $u=x_0\le\cdots\le x_m=v$. Here and in §9 the symbol $L_m$ denotes Brownian last passage.

**Proposition 5, proved.** Let $H_m$ have density proportional to $\exp(-m\operatorname{Tr}(H_m^2)/2)$ on Hermitian matrices and let $\lambda_m=\sqrt m\,\lambda_{\max}(H_m)$. For $t>0$ the variable $L_m(0,t)$ has the law of $\sqrt t\,\lambda_m$.

**Reflection, proved.** Start at $x_1\le\cdots\le x_m$ and let $X_1=x_1+b_1$. For $i>1$ put
$$
 X_i(t)=x_i+b_i(t)+\max_{0\le s\le t}(X_{i-1}(s)-x_i-b_i(s))_+.
$$
The last term is continuous and nondecreasing and increases only when $X_i=X_{i-1}$. At the zero initial vector the last row recursion gives $X_m(t)=L_m(0,t)$.

Let $F_0=p_t$ be the centered normal density of variance $t$. Obtain $F_j$ by $j$ integrations from $-\infty$ if $j>0$ and $-j$ differentiations if $j<0$. Then
$$
 \mathbb P_x(X_m(t)\le r)=D(t,x):=\det[F_{1+i-j}(r-x_i)]_{1\le i,j\le m}.
 \tag{C23}
$$
Each entry solves the heat equation, so $\partial_tD=\Delta_xD/2$ by multilinearity in rows. At $x_i=x_{i-1}$ the derivative $\partial_{x_i}D$ vanishes since the differentiated row is minus its predecessor.

To bound the determinant uniformly for fixed $m$, rescale to $t=1$ with $u_i=(r-x_i)/\sqrt t$. All time factors cancel in each term. For a permutation $\pi$, entries at $i>\pi(i)$ have bounds $C_m(1+u_i^+)^{i-\pi(i)}$, while those at $i<\pi(i)$ have bounds $C_m e^{-u_i^2/4}$. At each cut $l$ the numbers of indices satisfying $\pi(i)\le l<i$ and $i\le l<\pi(i)$ are equal. Pair them at that cut, assigning one power from the first to a Gaussian at an earlier index whose argument is at least $u_i$. Each Gaussian absorbs at most $m$ powers. Diagonal entries are bounded by one.

As time decreases to zero and the initial point tends to an ordered vector with last component below $r$, the diagonal product tends to one. All other terms have exponentially small Gaussian factors against polynomial growth. If the last component exceeds $r$, the last row decays exponentially. The variable $X_m(t)$ is atomless since splitting the driving motions into their independent common average and centered differences adds a nondegenerate independent normal average to the endpoint. Itô's formula with the boundary derivatives makes $D(t-s,X(s))$ a bounded martingale for $s<t$. Bounded convergence proves (C23).

**Eigenvalue integral, proved.** At $x=0$ each entry is
$$
 \int_{-\infty}^r \frac{(r-u)^{i-1}}{(i-1)!}\,p_t^{(j-1)}(u)\,du.
$$
Expand the determinant and symmetrize the integration variables. This gives $1/m!$ times the integral over $(-\infty,r]^m$ of the two evaluation determinants multiplied together. After factoring out the densities, both lists are polynomials of successive degrees zero through $m-1$ with leading coefficients independent of $r$. Thus the integrand is a constant times $\prod_{i<j}(u_i-u_j)^2\prod_i p_t(u_i)$. Letting $r\to\infty$ determines the constant.

This is the unordered eigenvalue density of $\sqrt{tm}\,H_m$. Indeed repeated eigenvalues are null by the discriminant polynomial. At a diagonal matrix with distinct eigenvalues $u_i$, conjugation by a tangent skew-Hermitian matrix $A$ gives off-diagonal coordinates $(u_j-u_i)A_{ij}$ besides diagonal changes $du_i$. Each complex off-diagonal coordinate contributes the square of its spacing to the real Jacobian. Unitary invariance gives the same factor at all eigenbases, and integration over the compact space of bases modulo phases and forgetting the ordering only change the constant.


## 9. A reference from Brownian rows

At time $s$ take row boundary $\lfloor ns\rfloor$ with horizontal coordinate $\lfloor ns\rfloor+2n^{2/3}x$ at scaled position $x$. Write $u,v$ for the two horizontal endpoints and $m=\lfloor nt\rfloor-\lfloor ns\rfloor$. In this section use just the intervening $m$ Brownian rows and set
$$
 Q_n(s,x;t,y)=n^{-1/3}\{L_m(u,v)-m-(v-u)\}.
 \tag{C24}
$$
It suffices to use this formula on each fixed compact spatial set for all sufficiently large $n$.

**Proposition 6, proved.** On rational time pairs the laws of the $Q_n$ are jointly relatively compact in the topology of uniform convergence on compact spatial sets. Every subsequential limit satisfies the four assumptions at rational times, has mean $tm^2/4$ at Brownian drift $m$, and preserves the Brownian pair of §7.

**Stationary variance, proved.** Start with $F_0(x)=b_0(x)+a x$, $a>0$, for an independent standard two-sided Brownian motion $b_0$, and take $F_j=T_{b_j}F_{j-1}$. By (C18) every $F_j$ has Brownian increments with drift $a$. At a fixed $X$,
$$
 Z_a=F_m(X)=\sup_{u\le X}\{b_0(u)+au+L_m(u,X)\}
 =b_0(X)+aX+\sum_{j=1}^m E_j,\qquad
 E_j=F_j(X)-F_{j-1}(X).
$$
The $E_j$ are independent exponentials of rate $a$. Indeed each is the supremum on the backwards half-line of variance-two Brownian motion with drift $-a$, with this law by the exponential martingale stopped between two levels. The independence assertion in (C18) gives independence of $E_j$ and the earlier increments of $F_j$. Inductively these increments are independent of the whole list up to $j$, since the new pair of outputs uses just the previous earlier increments and the new row. No independence of $b_0(X)$ from the list is asserted.

For $X>0$ write $U_a$ for the optimizing origin. It exists by sublinearity of finitely many driving motions. The extremal optimizers are the one-sided derivatives in $a$ of $Z_a$ by compact confinement locally in $a$. They are bounded by integrable difference quotients to $a/2$ and $3a/2$. Since $\mathbb E Z_a=aX+m/a$, these derivatives agree almost surely at each fixed $a$ and $\mathbb E U_a=X-m/a^2$. Adding drift $w$ to $b_0$ on $[0,X]$ multiplies its law by $\exp(w b_0(X)-w^2X/2)$. Differentiation of the mean at zero yields $\operatorname{Cov}(Z_a,b_0(X))=\mathbb E(U_a)_+$ since the pathwise change has derivative $(U_a)_+$ bounded by $X$. With $\operatorname{Var}(Z_a-b_0(X))=m/a^2$ this gives
$$
 \operatorname{Var}Z_a=m/a^2-X+2\mathbb E(U_a)_+
   =X-m/a^2+2\mathbb E(U_a)_- .
 \tag{C25}
$$

At $X=m/a^2$ put $A=\mathbb E(U_a)_+=\mathbb E(U_a)_-$. Take $w=m^{-1/3}$. Convexity gives $w(U_a)_+\le (Z_{a+w}-Z_a)_+$. The mean difference is $mw^2/(a^2(a+w))$, and $U_{a+w}\ge U_a$ on the same rows. By (C25) both variances are at most $C(A+mw)$, uniformly for $a$ in compact positive intervals. Hence
$$
 A\le Cmw+Cw^{-1}\sqrt{A+mw}\le A/2+C'm^{2/3}.
$$
For every real $X$, the origin relative to $X-m/a^2$ has this characteristic law by horizontal translation.

**Spatial tightness, proved.** On a bounded rectangle at duration in a compact subset of $(0,\infty)$ take the stationary outputs at slopes $a=1\pm D n^{-1/3}$. For large fixed $D$ the higher slope at the leftmost terminal has winning origin to the right of all prescribed starting sites, except with probability $O(1/D)$. For the lower slope at the rightmost terminal it lies to their left with the same error. This follows from the center $X-m/a^2$ and the first moment estimate. Switching two Brownian paths with reversed endpoint order at a common point gives increasing differences, hence monotone rightmost origins. For $y<y'$ test at $y'$ the origin winning at $y$ for the higher slope. Increasing differences bound the increment in $y$ of every point-to-point score above by that of the higher stationary output. Use the lower slope winning at $y'$ for the reverse bound. After centering and rescaling these two comparison processes have Brownian increments of variance rate two and drifts $\pm 2D$. Reversing rows and the horizontal coordinate gives the starting estimate. Taking $D$ large and then the mesh small proves tight oscillations.

At $X=m$, equation (C25) gives a uniform second moment for $(Z_1-2m)/m^{1/3}$. On $|U_1|\le R m^{2/3}$ the difference $Z_1-L_m(0,m)$ lies between zero and the sum of the oscillations of $b_0$ and $u\mapsto L_m(u,m)+u$ on that interval. Both are tight in $m^{1/3}$ units. Let $R$ grow by the estimate on $U_1$. This proves tightness at a point and thus on compact spatial sets. Diagonal extraction gives joint subsequences on all rational slabs.

**One-point tails, proved.** On the ordered chamber the eigenvalue density in §8 is log-concave. Multiplying by the indicator of the half-space above or below a threshold on the top value preserves joint log-concavity in threshold and coordinates. Marginalization gives log-concave lower and upper tails for $(L_m(0,m)-2m)/m^{1/3}$. Tightness supplies two fixed levels where the distribution function is respectively at most $1/4$ and at least $3/4$. Extend the two logarithmic secants outwards to obtain exponential tails uniformly in $m$. Brownian scaling gives for $X>0$ and $z\ge1$
$$
 \mathbb P(|L_m(0,X)-2\sqrt{mX}|>z m^{1/3}\sqrt{X/m})\le Ce^{-cz}.
 \tag{C26}
$$
In (C24) the deterministic part is $-(\sqrt m-\sqrt{v-u})^2/n^{1/3}$. Thus (C8) holds for every limiting pair and also as an upper limiting bound along convergent deterministic endpoint sequences. After adding the parabola the limiting law at each displacement agrees with the limiting diagonal law at the same duration.

### Exit by two stopping times

**Lemma 4, proved.** For each fixed slab in either the lattice approximation of §3 with (C8) or the Brownian approximation (C24), use its own length as the time unit and the associated spatial and height units. For fixed endpoints $|x|,|y|\le r/8$ the upper limiting probability of some maximizing path going beyond spatial radius $r\ge1$ is at most $Ce^{-cr^2}$.

The only input is (C8) as an upper limiting tail bound along convergent deterministic pairs. At each fixed threshold, this also bounds the upper probability limit uniformly over the mesh in compact boxes of displacements and durations bounded away from zero, with a factor two in the threshold, by subsequence extraction. The starting size may depend on the compact box and threshold. In particular one may first let the mesh vanish at fixed $r$.

**Proof, proved.** The parent score exceeds $-r^2/5$ except with probability of upper limit $Ce^{-cr^2}$ since its parabolic cost is at most $r^2/16$. At a wall crossing at least one of the two pieces then scores at least $-r^2/10$. For a prefix, stop at the earliest layer with some such prefix from $x$ ending at the wall. Append from its endpoint to the same wall position at time two. The additional leg has duration between one and two and negligible limiting transverse displacement. Its fresh layers give a conditional probability at least $1/2$ of cost at most $r^2/10$ for large fixed $r$ and sufficiently fine mesh. The enlarged pair of duration two has parabolic cost at least $(7r/8)^2/2$, so a score at least $-r^2/5-o(1)$ has upper limiting probability $Ce^{-cr^2}$. For a suffix stop backwards at its latest qualifying start and prepend from the wall position at time $-1$. The unused layers are again fresh. Sum the four bounds and enlarge $C$ for bounded $r$.

~~~
      time       −1         0          u         1         2
      wall        o--------------------•-------------------o
                                      / \
      endpoints             x--------'   '-------y
~~~

A prefix reaching the wall receives the right extension. A suffix receives the left one.

For lattice paths the hit is a station within one mesh of the wall. Suffixes exclude the weight at their start. For Brownian paths use $m$ rows and put the wall in row $j$ at horizontal coordinate $j-1/2+2m^{2/3}z$ for $z=\pm r$. The first row with increments to the right of the right wall passes through its indicated point, since the wall increases with row number. Reverse the row order and horizontal coordinate for a left excursion. At the hit count $j-1/2$ rows in the prefix centering and $m-j+1/2$ in the suffix centering, and subtract the actual horizontal lengths. These scores add exactly. A prefix test uses the whole row $j$ at most. Append starting at its final boundary with the crossing coordinate. A suffix test leaves all rows through $j-1$ fresh, so prepend ending at that boundary with the same coordinate. The height centering error is at most $1/(2m^{1/3})$, and the new piece's raw length differs from its row count by at most $1/2$. This justifies the same stops in both models.

### Rectangles, rounding and the pair

**Bounds on rectangles, proved.** Every rational-time spatially continuous limit with superadditivity and (C8) satisfies
$$
 \mathbb P\Big(\sup_{I\times J}|K_1(x,y)+(x-y)^2|>a\Big)\le Ce^{-ca}
 \tag{C27}
$$
on each pair of unit intervals in normalized units, uniformly in their locations and the duration. Superadditivity already passes from the approximations on dense sets. Translate and shear the two intervals onto $[0,1]$. In coordinates shifted by speed $b$ add $2b(y-x)+b^2(t-s)$ to the score. This preserves (C8) and superadditivity with no invariance in law required.

For a lower bound on a square at times zero and one, approximate the endpoints by moving times inward by $a_j=2^{-j-3}$ and rounding both positions down to this mesh. All original time cuts used are rational. There are $O(2^j)$ possible links between successive approximations at each end. They have duration $a_j/2$ and spatial move at most $a_j$. By (C8) all scores are at least $-C(a+j)a_j^{1/3}$ except on a set of probability $Ce^{-ca}$ summed over $j$, including the finitely many first pairs at threshold $-Ca$. For each prescribed endpoint the link to its approximation tends to zero almost surely by (C8) and summability. Apply this to a countable dense set of endpoints, sum the losses by superadditivity and use spatial continuity. For the upper bound extend by one duration at either end to position zero in the sheared frame. Subtract the two exterior lower bounds from the resulting fixed score. This proves (C27).

**Translation of time cuts, proved.** Lemma 4 confines compact maxima at a fixed intermediate cut, so the composition proof in Lemma 1 applies by (C27). Spatial translation is exact. To justify rounding for time translation and reversal it suffices by independent adjacent slabs and composition to compare $m$ and $m+1$ rows at each fixed pair. Keep the same first $m$ rows and put $f(w)=L_m(u,w)$. Use a stationary output $Y$ of slope $1/2$ there. Its winning origin for $v$ lies to the left of $u$ except with probability $O(m^{-1/3})$, since its center is $v-4m$. On this event switching gives $f(v)-f(w)\ge Y(v)-Y(w)$ for $u\le w\le v$. Adding the independent last row increases the value by at most
$$
 \sup_{w\le v}\{Y(w)-Y(v)+b_{m+1}(v)-b_{m+1}(w)\},
$$
which has unconditional exponential law of rate $1/2$. The increase is nonnegative by taking a zero last interval. Moving the raw terminal by one costs $o_{\mathbb P}(1)$ after rescaling by spatial tightness, and the centering error vanishes. Iterate for bounded changes of row count. This proves the rounding assertion jointly for finitely many pairs. The stationary time and reversal laws follow, since reversal preserves the finite row law.

**Boundary data, proved.** Use as inputs in raw coordinates a pair as in §7 with variance rate one and drifts $1,1+1/(2n^{1/3})$. After subtracting the horizontal coordinate and rescaling by $n^{-1/3}$ at $2n^{2/3}x$, one obtains the variance-two pair of drifts zero and one up to repinning. Transformation (C18) commutes with these common changes. By (C19) the raw pair is preserved under each independent Brownian row. Horizontal translations preserve its repinned law. For either profile the centered winning origins at fixed scaled terminals are tight by the first moment estimate after (C25). Thus joint convergence with independent inputs passes the repinned pair law to every rational slab. Brownian increments on opposite sides of each row cut are independent. By Lemmas 1 and 4 the spatial independence property follows. Finally (C27) gives the drift mean $tm^2/4$ by completion of the square in §4, so all hypotheses of §§5–7 hold.

## 10. The law on all time intervals

**Uniqueness, proved.** Apply Propositions 3 and 4 to the time-rescaled $P$ in §4 and to each rational-time Brownian subsequential limit $Q$. Their laws coincide on all rational cuts. In particular the unit kernel in (C24), exactly $S_n$, has a unique limit along all integers. At each rational duration $h$ let $h_n=m/n$ for the actual row count. Translation gives the slab law $h_n^{1/3}S_m(h_n^{-2/3}x,h_n^{-2/3}y)$, which gives the asserted law at rational times, then at all times by continuity of the rescaled $P$. Independent adjacent increments likewise extend by continuity. The single-pair estimate (C8) now holds for this continuous field, with exact equality in law after adding the parabola to the value at each fixed duration and displacement.

**All cuts, proved.** For bounded endpoint boxes separated by a fixed positive time gap, a simultaneous lower bound with exponential negative tail holds. Use the dyadic argument of (C27) rounding starts up and ends down in time and going one additional mesh inward, beginning with a mesh smaller than one eighth of the gap. Consecutive time moves lie between half a mesh and one mesh. There are $O(4^j)$ choices per link, still absorbed by the threshold $C(a+j)$. Continuity passes the bound to the whole box. Its constants persist after spatial translation.

For $|s|,|u|,|t|,|x|,|y|\le R$ with $s<u<t$ put $a=-R-1,b=R+1$. For $z\in[j,j+1]$, $j\in\mathbb Z$, superadditivity gives
$$
 P(s,x;u,z)\le P(a,0;b,j)-P(a,0;s,x)-P(u,z;b,j).
$$
The corresponding bound for the other piece uses $P(a,j;b,0)$. The preceding lower bounds and (C8) summed over integers give both upper bounds $-j^2/(b-a)+C_R\log(2+|j|)$ with almost surely finite $C_R$. The maximum over intermediate positions is therefore continuous on compact subsets of $s<u<t$ by uniform confinement. Equality on a countable dense set extends simultaneously to all cuts. The three defining properties determine every finite family of rational cuts by composing independent adjacent slabs, hence the entire continuous field law. This proves (C12).

**Normalization, proved.** At time one the parabolically corrected unit-duration law of the rescaled field is constant in the spatial displacement by (C26). Thus the law of the original $P(0,0;1,y)$ is $(4\chi)^{1/3}X-y^2/(4\chi)$ with $X=\mathcal L(0,0;0,1)$. If (C8) holds, letting $|y|\to\infty$ gives $4\chi=1$. Every subsequential lattice limit is therefore the same, proving convergence under the hypotheses of Theorem 1.

Brownian scaling gives the sheet formula of the released theorem exactly, since scaling all horizontal coordinates by $1/n$ multiplies a Brownian score by $1/\sqrt n$. At the origin Proposition 5 identifies the unit value in (C24) with
$$
 n^{1/6}(\lambda_n-2\sqrt n)=
 n^{2/3}(\lambda_{\max}(H_n)-2).
$$
Its weak limit exists by the preceding proof. This is the GUE Tracy–Widom convention specified in the statement. For vertex weights axis interchange gives $f'(1/2)=0$, so $N=2n$ yields the asserted diagonal law.


## 11. Necessary conditions and sharp exponents

**Paid endpoint, proved.** Tightness in the locally uniform topology with continuous limits requires
$$
 \lim_{u\to\infty} u^5\mathbb P(|\omega|>u)=0.
 \tag{C28}
$$
Fix a start at zero and all lattice terminals $(i,k)$ with $N\le k\le 2N$ and $|i-vk|\le N^{2/3}$. For large $N$ both predecessors are reachable and the pairs belong to one compact scaled box. The arrival recursion gives each terminal weight by subtracting the larger predecessor value from the terminal score. The centering changes the differences by bounded constants, and the scaled distances vanish uniformly. Equicontinuity in probability gives $\max|\omega|/N^{1/3}\to0$ in probability there. Independence of at least $cN^{5/3}$ weights implies $N^{5/3}\mathbb P(|\omega|>N^{1/3})\to0$, and $N=\lfloor u^3\rfloor$ gives (C28). The same reasoning applies by reversal to departure weights. This concerns the full field at a fixed direction. A tail $u^{-5}/\log u$ for large $u$ meets (C28) with infinite fifth moment by integration.

**Nondegeneracy, proved.** The unit value $X=\mathcal L(0,0;0,1)$ has finite second moment and positive variance. If it were deterministic, the equality of the corrected one-point laws and continuity would give the field $c(t-s)^{1/3}-(y-x)^2/(t-s)$ everywhere. Composing two equal halves gives $c=0$. At zero drift the average change of the Brownian input at zero would then be strictly positive, by using the two trials $0,1$. This contradicts (C12). Hence fluctuations are of order $N^{1/3}$ in distribution. If the squares are uniformly integrable the normalized variances converge to $\operatorname{Var}X>0$.

For the midpoint let $Z(z)=\mathcal L(0,0;z,1/2)+\mathcal L(z,1/2;0,1)$. If zero always maximized it, then $X$ would have the law of $2^{-1/3}(X_1+X_2)$ for independent copies, contradicting the variance. Thus for some $\epsilon>0,R<\infty$ the maximum over $[-\epsilon,\epsilon]$ is strictly smaller than that over $[-R,R]$ with positive probability, by continuity. This strict inequality persists with probability bounded away from zero for the lattice maxima by local uniform convergence and the vanishing common cut mesh. Every optimizer then lies farther than $cN^{2/3}$ from the characteristic at the middle layer. The diameter estimate of §3 or (W4) gives tightness of the full maximal deviation in $N^{2/3}$ units.

**No saturation, proved.** If the weights have finite upper endpoint $b_*$ and $f(v)=b_*$ then the centered score at the rounded characteristic has a bounded deterministic upper bound before scaling. Thus the stated limit would require $X\le0$ almost surely. We show this cannot hold.

If $X\le0$, the one-point laws and continuity bound each unit-time score simultaneously above by minus the squared displacement, almost surely on every integer time slab. By nondegeneracy there are $\delta,p>0$ such that the diagonal scores are strictly negative throughout $[-\delta,\delta]$ with probability at least $p$. Use $J$ translates covering $[0,1]$. For integers $m\ge1$, let $Y_j$ be the supremum of the duration-$m$ kernel from $[0,1]$ to $[j,j+1]$. Then $Y_j\le-(|j|-1)_+^2/m$. Equality to zero requires $m$ unit steps stationary at one spatial point, all with score zero, by attainment and composition. Consequently $\mathbb P(Y_j=0)\le J(1-p)^m$ by independence. Fix $m$ large so $3J(1-p)^m<1/2$. By dominated convergence $\sum_j\mathbb E e^{aY_j}<1$ for some large $a$. Split the score to the origin at $nm$ into $n$ intervals and sum the exponential over sequences of integer cells. Independence and translation yield
$$
 e^{a(nm)^{1/3}\mathbb EX}
 \le \mathbb E e^{a\mathcal L(0,0;0,nm)}
 \le\left(\sum_j\mathbb E e^{aY_j}\right)^n,
$$
a contradiction for large $n$.

## 12. Scope and dependencies

**Conditional application.** All uses of the lattice proof in §§1–3 are explicit hypotheses. They refer to (LC1), (LC3), the limit of (TR5) by (TR7), (R3), the strict excess bound, the coupling by ordered directional limits, (LC5) in the true velocity frame and (LC11) with the fixed-window estimates at the end of the layer proof. If the departure Busemann differences are the reversals of the stationary differences, then the variance in Proposition 1 is the variance in the theorem for $B^v(0,(l,-l))$. This uses the fixed-velocity almost sure statement separately for each velocity. No simultaneous event over an uncountable parameter set is required. Section 1 applies unchanged to finite signed measures satisfying (C1)–(C2), since the error in (C2) is summed in absolute value. Theorem 2 applies to every model whose limiting kernels meet its four hypotheses. In particular it makes no use of vertex independence or of a variational representation before the limit. The argument for these four hypotheses on the lattice does use independent regions and exact maximization, and makes no such assertion for other models.

**References for the normalization and the comparison.** The Brownian sheet and matrix conventions are those of [the released theorem, §§1.2–1.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L48-L138). The proof identifies their defining limits directly. The alternative Airy-line construction is [Dauvergne, Ortmann and Virág, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7). The exchange of successive slabs in §7 follows the approach of [Dauvergne and Zhang, §§3–4](https://arxiv.org/pdf/2412.13032v3). The proof here gives the special case needed using one stationary pair. The reflection calculation uses the form of the heat kernel in [Warren, equations (36)–(37)](https://arxiv.org/pdf/math/0509720), with the single endpoint formula proved in §8. The stationary exit calculation is the zero-temperature version of the method in [Seppäläinen and Valkó, Theorem 3.6 and §4](https://alea.math.cnrs.fr/articles/v7/07-20.pdf). The short-interval comparison and the common-input argument adapt the proofs in §§20–21 of [the preceding manuscript](../../manuscript/round-05/candidate.md). No theorem of these sources is required for §§4–11. The [shorter alternative using two external papers](external.md) retains Proposition 3 and replaces the joint identification and reference compactness proofs.

