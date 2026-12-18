# A test by interchanging two equal spatial blocks

At slope $d$ write $X$ for the centered spatial equilibrium profile pinned at zero as in Section 18 of the [local growth draft](../../manuscript/unified/unified.tex). For a continuous path $f$ on $[0,2m]$ pinned at zero, define $C_m f$ by interchanging its two consecutive increments of length $m$, as paths. Thus
$$
 (C_m f)(x)=
 \begin{cases}
 f(x+m)-f(m),& 0\leq x\leq m,\\
 f(2m)-f(m)+f(x-m),&m\leq x\leq2m .
 \end{cases}
$$
Use linear interpolation in lattice space. Measure the cost of this change by
$$
 e_m=m^{-1/2}\inf E\|X'-C_m X\|_{\infty,[0,2m]},
$$
where the infimum is over couplings of the two paths $X',X$ with the law of $X$ on that interval. The comparison is in distribution. The distance between a Brownian path and its own rotation is substantial.

**Theorem, conditional on the indicated parts of the local growth draft.** Assume the hypotheses of Theorem 1.1 there except for the Brownian limit. In the regular profiles one may use $W_0=S^2$. Assume $\liminf_{m\to\infty} E X(m)^2/m>0$. If $e_m\to0$ along positive integers, then the spatial Brownian limit with slowly varying variance holds and Theorem 20.1 gives the joint evolution. If
$$
 e_m=O((\log m)^{-2-\epsilon})\qquad(\epsilon>0),
 \tag{PC1}
$$
then one may weaken the lower variance hypothesis to a positive upper limit. In this case the variance rate converges to a finite positive constant and Theorem 18.1 gives finite positive curvature.

The first part uses the two-copy comparison in Sections 20–22 after deriving prediction. The quantitative part uses the common-noise slope comparison of [the stationary row argument, Sections 4 and 5](../../manuscript/rows/rows.tex), made uniform on intervals below, and the independent splitting theorem in Section 18. No rate of independence between successive spatial increments is assumed.

**Proved sufficient condition.** One can compare the open row with any rotationally invariant row on a ring of circumference $2m$. Its total increment may be random. Suppose the ring path $Y$ on one circuit, lifted to the line, centered by slope $d$ and pinned at zero, has the same law as $C_m Y$. Then
$$
 e_m\leq 4m^{-1/2}\inf E\|X-Y\|_{\infty,[0,2m]} .
$$
Indeed $\|C_m f-C_m g\|_\infty\leq3\|f-g\|_\infty$ and the triangle inequality gives the claim. An equilibrium on a ring obtained by averaging over the choice of spatial origin has this symmetry. A fixed total equal to $2md$ cannot give an error $o(\sqrt m)$ when the normalized variance of the open row has positive lower limit. Its endpoint after centering is zero, while interpolation with the fourth moment gives $E|X(2m)|\geq c\sqrt m$.

**Proved step 1. Inserting a gap.** For fixed integral $N\geq m$ consider the two intervals $[0,m]$ and $[2N-m,2N]$. In the path $C_N X$ they come from two adjacent intervals of $X$, the right interval of the new path preceding the left interval of the new path in the old order. Hence the law of two adjacent increments as paths, in their spatial order, can be coupled to that of the right and left distant increments, in this order. The summed expected uniform distance after repinning each at either specified end is at most $4\sqrt N e_N$ up to arbitrary slack.

**Proved step 2. Prediction.** Pass to a subsequential local uniform limit $Y$ of $X(mx)/\sqrt m$, using the spatial moments for tightness and uniform integrability. Step 1 and $e_N\to0$ with $N/m$ tending to a fixed ratio extend to arbitrary fixed physical lengths by using integer multiples of $m$ up to rounding. Thus for every $a>0$, every bounded measurable test $F$ on increments within $[-a,0]$, and every $s\geq a$,
$$
 E[F\cdot(Y(a)-Y(0))]=E[F\cdot(Y(-s)-Y(-s-a))].
$$
Indeed translate the right distant interval to $[-a,0]$ and take the limiting half-length $(s+a)/2$. Equality of laws first holds on bounded continuous tests, so all bounded measurable tests are allowed. The expectation on the right averaged over $s=a,2a,\ldots,ka$ has absolute value at most $C\|F\|_\infty\sqrt{a/k}$ by telescoping and the spatial bound. This gives zero. A shorter future interval $[0,u]$ and a longer past $[-a,0]$ are treated by the same insertion with lengths $u,a$, using limiting half-length $(s+u)/2\geq\max(u,a)$. Average over successive $s$ spaced by $u$ starting at $2\max(u,a)$. This proves (20.1) by subsequences and uniform integrability, so Theorem 20.1 applies.

**Static control, proved.** The interchange test alone holds exactly for a random constant multiple of Brownian motion independent of the motion, by conditioning on the multiplier. Taking a random multiplier equal to one or two with equal probability gives a non-Gaussian limit, detected by the fourth moment.

**Proved step 3. The rate of the variance under (PC1).** Let $D_m=E X(m)^2/m$. In the following argument assume initially only the positive upper limit in the second assertion. We show that the lower limit is positive, without using any time estimate. For $k$ consecutive normalized increments $Z_i=(X(im)-X((i-1)m))/\sqrt m$, let $c_j=E Z_1 Z_{1+j}$. Step 1 at half-length $(j+1)m/2$ gives
$$
 |c_j-c_1|\leq C (\log m)^{-2-\epsilon/2}\qquad(j=2,3)
$$
for all large $m$. Round half-lengths and endpoints to integers at cost $O(1/\sqrt m)$ in every fixed norm for normalized increments. Interpolate the first-norm error in step 1 with the bounded higher moments to a norm slightly above one, then use Hölder on the product. Since $D_{2m}=D_m+c_1$ and $D_{4m}=D_m+(3c_1+2c_2+c_3)/2$, this yields
$$
 |(D_{4m}-D_{2m})-2(D_{2m}-D_m)|
 \leq C(\log m)^{-2-\epsilon/2}.
$$
Solve for $D_{2m}-D_m$ and iterate towards larger scales with weights $2^{-j-1}$. Boundedness removes the final term, giving $|D_{2m}-D_m|\leq C(\log m)^{-2-\epsilon/2}$. Dyadic variances converge by summation. The prediction argument in step 2 gives orthogonal increments in every scaling limit by translation and truncation, hence a linear variance function. Comparing a general sequence to its preceding dyadic scales gives the same limit by uniform integrability. This proves the positivity needed in step 2 and gives a constant variance rate $D$.

**Proved step 4. Localizing two distant rows.** Fix $a_*>2$ with $1+a_*/2<2+\epsilon$, and take $0<\tau<1/4$ sufficiently small that $a_*(1/2-3\tau/2)>1$. Put
$$
 R=(\log m)^{a_*},\quad N=\lceil mR\rceil,\quad
 W=mR^{1-\tau},\quad S=\sqrt{DW/2}.
$$
Use $T$ nearest $S/(D^2G(1/S))$ and $j$ nearest $vT$. We claim that the increments of $X$ on the two distant intervals of step 1 admit a coupling to two independent copies with normalized expected uniform error at most
$$
 C R^{-1/2+3\tau/2}.
 \tag{PC2}
$$

Observe the row at time $T$, translating the two intervals by $j$. Use independent inputs of slope $d$ for two further trajectories in the original noise. For each of these two redraw the exterior noise independently outside a cylinder of radius $N/4$ centered at the moving left endpoint of its interval, retaining the original noise inside and the original input of the respective copy. The two resulting rows are independent. Each differs in expected uniform increments on its interval from the row before redrawing by $O_k(\sqrt m R^{-k})$ for every $k$.

Indeed use the cylinder comparison with slopes $d\pm1/S$, lowered at the pin by $N/(8S)$. Centered oscillations have norm $O_k(S R^{\tau/2})$ by Section 2. The growth corrections cost $O(S)$ by the shape ratios. The base agreement and the margin $c N/S\asymp S R^\tau$ at the collars and throughout the terminal interval give the comparison in both directions outside probability $O_k(R^{-k})$ at every order. Use collars slightly inside the shared regions. The maximum errors on these intervals have first norm $O(T^\alpha)$ by (1.6) since $m<T^2$, negligible compared with $\sqrt m R^{-k}$ for each fixed $k$ because $T=m^{3/2+o(1)}$ and $\alpha<1/3$. On failure use the spatial supremum moment for increments. It remains to compare each of the two fresh inputs to the original input in the same noise.

**Proved step 5. Uniform comparison in common noise.** Translate to one moving interval and denote two central trajectories by $U,\widetilde U$, after subtracting the plane $dx+b(d)t$, with pins at zero. Add two independently started trajectories $V,Y$ of slopes $d+a,d+a/2$ in the same noise. Use
$$
 a=R^\tau/S,\qquad P=T\Delta(a),\qquad L=P/a,\qquad
 \sigma=\sqrt m/R.
$$
By the shape ratios and doubling with powers $3/2$ and $5/2$ we have
$$
 c S R^{3\tau/2}\leq P\leq C S R^{5\tau/2},\quad
 c W R^{\tau/2}\leq L\leq C W R^{3\tau/2},\quad
 T\Delta(a/2)=(1/4+o(1))P .
$$
Take the moment estimates of Section 2 with a power between 2 and $5/2$ small enough to allow the given $\alpha$, valid by the shape ratios as in Section 3 of [the response proof](response.md). Up to time $T$ on the moving box of radius $6L$ all four centered deviations from their own mean planes have norm at most
$$
 C_k S(1+R^{3\tau/4}+\sqrt{L/W})\leq C'_k S R^{3\tau/4}
$$
for their suprema. Require these deviations to be at most $P/1000$, with failure probability $O_k(R^{-k})$ for every $k$. Also require the oscillation of $V-U$ and $V-\widetilde U$ on every fixed enlarged unit neighborhood in the box to be at most $\sigma$ and the maximum errors at the terminal interval for $V,Y$ under all integer shifts of absolute value at most $m^2$ to be at most $\sigma$. These further errors have failure probability $O_k(m^{-k})$ by a polynomial covering, unit moments and (1.6), since $\sigma/T^\alpha$ grows by a power of $m$.

On this event $V-U$ cannot decrease by more than $12\sigma$ between any ordered pair of terminal points of the interval. To see this, write $z=x-vt$, lower $Y$ by $11P/32$ and shift $V$ so that it is above $U$ by $5\sigma$ at the first point. Round the shifts within one. The shift of $V$ is $-P+O(P/200)$ since $m/L\to0$. On the base the shifted $V$ lies below $U$ for $z\leq4L/5$ and the shifted $Y$ is above $U$ for $z\geq4L/5$ within the box. At the terminal interval $Y$ after lowering is below $U$ by at least $P/20$. The shifted $V-U$ is negative on the left strip $[-6L,-4L]$ and positive on the right strip $[4L,6L]$ throughout.

If there were the claimed decrease, the evolution $M$ of the maximum of the shifted $V,Y$ would be below $U$ by more than $4\sigma$ at the second point. Trace the two strict inequalities $V-U>3\sigma$ and $U-M>3\sigma$ backwards as in Section 21, using shifted $V$ and rounding the threshold down once for integer heights. On each microscopic unit slab a zero between the two signs of $V-U$ supplies a dividing collar on which $|V-U|\leq 2\sigma$, by the oscillation bound. There $M\geq V$ also gives $U-M\leq2\sigma$. At the two fixed outer collars the respective inequalities with the threshold reversed hold by the signs just proved. Local comparison on each side forces both violations in the same order at the preceding time. At the base the first violation must be to the right of $4L/5$ and the second to its left, which is impossible. This uses no oscillation of $M$. A possible partial slab at the end is treated in the same way.

It follows that, on the event, the supremum of the absolute increments of $V-U$ from the left endpoint is at most its signed increment across the whole interval plus $24\sigma$. The unconditional mean of that signed increment is $am$. The spatial supremum bounds on the exceptional event and Cauchy–Schwarz therefore bound the expected supremum by $am+24\sigma+O_k(\sqrt m R^{-k})$. Use the same $V$ with $\widetilde U$ and add the bounds. Division by $\sqrt m$ proves (PC2) since $a\sqrt m=O(R^{-1/2+3\tau/2})$.

**Proved step 6. Curvature.** Combine the coupling in step 1 and (PC2) by conditioning on the common pair of distant increments. Repinning an interval costs at most a factor two. The normalized expected error for splitting the two adjacent intervals into independent copies is at most
$$
 C\big[\sqrt R(\log m)^{-2-\epsilon}+ R^{-1/2+3\tau/2}\big]
 \leq C'(\log m)^{-1-\delta}
$$
for some $\delta>0$ by the choices of $a_*,\tau$. Extend the independent pieces to independent full rows by conditional laws. This is the assumption of Section 18.

**Open scope.** These tests concern the effect of the position of a single cut on macroscopic heights. No convergence of the individual increment law on a ring to an infinite-volume law is asserted. The proof requires a comparison on intervals of length comparable to the circumference. **Control, proved.** Convergence on fixed microscopic intervals alone does not imply this macroscopic comparison. Take independent symmetric signs on the open row and a uniform arrangement of $m$ positive and $m$ negative signs on the ring. Each list of $k$ prescribed signs at distinct ring sites with $j$ positives occurs with probability $(m)_j(m)_{k-j}/(2m)_k$, using falling factorials. This tends to $2^{-k}$ for every fixed list. Yet the endpoint discrepancy has expectation at least $c\sqrt m$ by the second and fourth moments of the open row and the fixed ring total.

