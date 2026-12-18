# An invariant row for the Gaussian stochastic heat kernel

Use the kernel of [Theorem 3](heat.md) with $\nu=0$, $\beta>0$ and score $\log Q$. The spatial variable is real and the heat generator is $\tfrac12\partial_{xx}$. Let $B$ be standard two-sided Brownian motion independent of the future noise. For $q\in\mathbb R$ set
$$
 F_q(y,t)=\log\int_{\mathbb R}e^{qx+\beta B(x)}Q_{0,t}(x,y)\,dx\,.
$$

**Theorem 4, proved.** For every fixed $t>0$ the pinned function $F_q(\cdot,t)-F_q(0,t)$ has law $qy+\beta B(y)$. The stationary height $H_q$ obtained from this transition has mean differences $q(y-x)+b(q)(t-s)$, where $b(q)=b(0)+q^2/2$. It has all finite moments of oscillation on unit space-time squares, uniformly for $q$ in compact sets. Increments at each fixed time have the exact Brownian law. The row is independent of the future noise. The same assertions hold in the reverse orientation using the reflected transposed kernel and the negative reflected height.

The proof uses the elementary beta-gamma calculation for the log-gamma polymer. We give the approximation because the assertion needed here concerns the continuum row together with the actual heat kernel. We do not assume a convergence theorem for an integrable polymer.

## A weak-noise lattice approximation

**Proof of the invariant law, proved.** Fix $t>0$, let $h=\sqrt{t/n}$ and use positions $jh$ with $j$ of the parity of the layer number. The time mesh is $h^2$. From two parental values $L,R$ produce
$$
 Z_{\mathrm{child}}=\frac{L+R}{2}D,\qquad
 D=\frac{\theta-1}{G_\theta},\qquad
 \theta=2+\frac{2}{\beta^2 h}\,,
$$
where $G_c$ denotes a gamma variable of shape $c$ and rate one. Use independent multipliers. For sufficiently small $h$, put $a=\theta/2+q/\beta^2$, $b=\theta/2-q/\beta^2$. On the initial row take independent adjacent ratios $R/L$ distributed as $G_a/G_b$ with independent gammas and pin the value at zero to one. The quantities
$$
 G_\theta R/(L+R),\qquad G_\theta L/(L+R)
$$
are independent gammas of shapes $a,b$ by change of variables to sum and proportion. Over children these pairs are independent since each uses one old ratio and one fresh multiplier. A new right-to-left adjacent ratio is the first component at the left child divided by the second at the right child. This proves preservation of the entire ratio law.

For each fixed real $z$ in a bounded interval, the log moment generating function of the log ratio is
$$
 \log\frac{\Gamma(a+z)\Gamma(b-z)}{\Gamma(a)\Gamma(b)}
 =2hqz+h\beta^2z^2+O_{q,\beta,z}(h^2)\,.
$$
Stirling's formula gives the expansion locally uniformly, also for bounded complex $z$, hence for the first four derivatives at zero. In particular the fourth centered moment is $O(h^2)$. By independence and the triangular array invariance principle on the spatial mesh $2h$, each pinned log row converges locally uniformly in law after linear interpolation to $qx+\beta B(x)$. Also the expected initial mass at $x$ is at most $C e^{C|x|}$ with $C=C(q,\beta)$ by the two exponential moments at $z=\pm1$.

**Proof of the kernel limit, proved.** Divide point masses at the terminal face by $2h$. Write $p^h_{kh^2}(z)$ for the probability that the simple symmetric walk with steps $\pm h$ is at $z$ at step $k$, divided by $2h$ on its parity class. Stirling's formula for the binomial coefficient gives convergence to $p_r(w)$ whenever $kh^2\to r>0$, $z\to w$ along the available sites, and $\sup_z p^h_{kh^2}(z)\leq C/(h\sqrt k)$.

On the time-space cell ending at layer $i$ of dimensions $h^2$ by $2h$ centered spatially at the site, put $X=\beta W(\mathrm{cell})/(2h)$. Couple $D-1$ increasingly by quantiles to $X$. Then
$$
 \mathbb E(D-1)=0,\qquad
 \operatorname{Var}(D)=1/(\theta-2)=\mathbb E X^2=\beta^2h/2,\qquad
 \mathbb E|D-1-X|^2=o(h)\,.
$$
Indeed the standardized gamma tends to a standard normal by its moment generating function. Inversion preserves this limit up to sign after standardization. Quantile convergence to a continuous normal and convergence of second moments give convergence in squared mean of the normalized quantiles.

Initially omit the last multiplier. The same expansion as in [the proof of Theorem 3](heat.md) now has deterministic coefficients $\prod p^h_{d_jh^2}$ in place of the Gaussian convolutions, since the lattice heat kernels compose exactly. Replacing centered multipliers by $X$ gives the ordered Gaussian integrals of these step functions. The squares of the coefficients integrated over the spatial cells are bounded by
$$
 C^{k+1}p^h_t(y_h-x_h)\prod_{j=0}^k(d_j h^2)^{-1/2}
$$
by the supremum estimate and convolution. Thus (HK4) proves summability over $k$ and makes the small time gaps negligible at fixed $k$. With the gaps bounded below, restrict positions to a compact set and use the local limit just proved. To remove this restriction, bound one copy of each density in the squared product by its supremum, then the terminal density by its supremum and apply the simple walk second moment bound to the remaining probability of a large intermediate displacement. This proves convergence in the ordered $L^2$ norm. Returning to $D-1$ leaves the degree variances unchanged and multiplies the covariance with the replaced term by $(1-o(1))^k$ relative to that variance. The omitted last multiplier is independent with squared deviation $O(h)$. Hence the normalized kernel converges in $L^2$ jointly on finite lists of endpoint sequences tending to fixed points.

Couple the independent initial log rows to converge locally uniformly almost surely. On each bounded spatial interval the normalized lattice kernels, extended constantly on the initial cells, converge in $L^2$ over space and noise for fixed terminal sequences by the preceding uniform second moment bound. The contribution outside the interval tends to zero in first mean uniformly as its radius increases. Indeed the bound $C e^{C|x|}$ on the expected initial profile multiplies the simple walk terminal density, and the walk has uniformly bounded exponential moments at every fixed parameter by $\cosh z\leq e^{z^2/2}$. The same argument works for the continuum integral. Taking logarithms and pinning is legitimate by positivity. This proves the finite-dimensional assertion of Theorem 4.

## Continuous versions and moments

**Regularity, proved.** We give details for using continuous time including the starting row of a stationary realization. For every fixed $p\geq2$ and each finite $T$, iterating the martingale moment inequality on a degree $k$ integral in (HK1) bounds its $L^p$ norm by $C_p^k$ times its $L^2$ norm. Indeed apply the inequality to the last stochastic integral and Minkowski to the squared integrand, then iterate. Thus for $0<t\leq T$,
$$
 \|Q_{0,t}(x,y)\|_p\leq C(p,\beta,T)p_t(y-x)
$$
by (HK3). For the unlogged solution $Z=e^{F_q}$, Minkowski and the Brownian exponential moments give $\|Z(y,t)\|_p\leq C e^{C|y|}$ throughout this time interval. Jensen under the deterministic starting density $p_t(y-x)\,dx$, (HK2) and independence give the same form of bound on $\|1/Z(y,t)\|_p$.

On $1\leq t\leq3$, $|y|\leq2$, the mild equation yields
$$
 \|Z(y,t)-Z(y',t')\|_p\leq C(p,\beta,q)
 (|y-y'|^{1/2}+|t-t'|^{1/4})
$$
for both points in this box. Here are the estimates. In the stochastic integral use the last-integral moment inequality with the preceding growth bound. Squared $L^2(e^{C|z|}dz)$ norms of $p_r(y-z)$, $\partial_y p_r(y-z)$ and $\partial_r p_r(y-z)$ are bounded by $C' r^{-1/2},C' r^{-3/2},C' r^{-5/2}$ respectively for $r\leq3$, by Gaussian integration. For a spatial difference $a$ integrate the lesser of $C'r^{-1/2}$ and $C'a^2r^{-3/2}$ in $r$. For a time difference $d$ integrate the lesser of $C'r^{-1/2}$ and $C'd^2r^{-5/2}$, adding $C'\sqrt d$ for the new interval. The initial heat convolution is Lipschitz in these norms on the indicated box. The same estimates give continuity of the unlogged kernel away from zero time. For fixed initial point split the stochastic convolution at half the minimum duration, bounding the early squared integrand by $C p_r(z-x)^2$ with spatial integral $C'r^{-1/2}$ and using bounded heat derivatives there. Reverse space and time in (HK1) to handle the initial variables. The estimates are uniform on compact sets of endpoints off the diagonal.

The inequality $|\log z-\log w|\leq |z-w|(1/z+1/w)$ for positive $z,w$, Hölder and (HK2) give the same exponents in the log estimates. The continuity criterion with arbitrarily high moments now gives continuous versions and every finite moment of the oscillation on these boxes. For the raw kernel use (HK2) locally away from zero duration. These continuous log versions agree on a prescribed countable dense set with the original values, hence their exponentials are everywhere positive.

**Stationarity, proved.** The invariant law just shown and composition give consistent stationary laws of height differences on successive finite time windows, starting at the left edge with the independent pinned Brownian profile of drift $q$. Consistency follows by repinning at the start of a smaller window and using independence of future noise. Use growing windows, with one extra time unit at the left for the preceding oscillation proof. Space translation preserves this joint increment law by stationarity of Brownian increments. The continuous calibration identity holds simultaneously. To see this on compact time ranges away from the diagonal, first use countably many points. For the tails of the spatial integral the deterministic Gaussian in $Q$ beats the linear growth of the heights and the fluctuations of $\log(Q/p)$. More explicitly, on a unit box of start positions at distance $j$ and compact terminal and time ranges of gaps bounded below, the normalized log kernel has unit-box moment bounds on at most $C(1+j)^4$ subboxes after shearing. Subdivide the time coordinates to mesh $(1+j)^{-1}$ and choose on each subbox the shear joining the box centers. The normalized kernel law is preserved by this shear, and the transformed endpoints lie in a fixed compact set after translation. A summable union bound with arbitrarily high moments gives normalized log fluctuations $O(1+j)$ almost surely. The same linear bound for the heights follows from Brownian spatial moments at a fixed time and unit oscillations. Thus the tails vanish uniformly and continuity extends calibration. This reasoning also extends composition on compact sets of triples of times with positive gaps.

Mean vertical increments are additive and locally bounded, hence linear. To compute their change with $q$, use $p_t(x)e^{qx}=e^{q^2t/2}p_t(x-qt)$ and shear in (HK1). Shifting $B(x)$ to $B(x+qt)-B(qt)$ preserves its law and the omitted common term has mean zero. This gives $b(q)-b(0)=q^2/2$. Reversing the ordered Gaussian noises in (HK1) gives the asserted symmetry. The constructions at finitely or countably many slopes may be coupled by conditional sampling given the noise.

**Scope, proved.** The proof used no landscape scaling limit or integrable kernel asymptotics. Proposition 7 below computes the mean stationary increment. The [direct kernel argument](kernels.md) uses precisely this centering. For the jump-noise model the invariant law and the regularity assertions of this note are unproved here.

## Explicit centering

**Proposition 7, proved.** In Theorem 4 one has $b(0)=-\beta^4/24$.

**Proof, uniform integrability, proved.** Fix a small $t>0$ and take even $n$ in the lattice approximation, with $q=0$. Write $A_y$ for the mass from $y$ on the starting row to zero on the last row, with no initial profile, including the final multiplier. The free sum $F=\sum_y A_y$ has mean one. In reverse order it is a symmetric walk average of the product of independent mean-one multipliers paid on departures. For every duration $m\leq n$ its variance is at most $C_\beta\sqrt t$ when $t$ is small enough depending on $\beta$, uniformly over the starting station and all sufficiently large $n$. Indeed the second moment is the expectation for two independent walks started together of
$$
 \prod_{i=0}^{m-1}\big(1+(\beta^2 h/2)\mathbf1_{\{X_i=X'_i\}}\big)\,.
$$
At $k$ prescribed successive contact times, the probability is at most $C^k\prod_{j=1}^k(1+d_j)^{-1/2}$ where $d_j$ are gaps from the preceding contact, the first from zero. This follows from the simple walk supremum bound for each gap. Summing each gap from zero to $m-1$ bounds the sum of all degree $k$ terms by $(C\beta^2 h\sqrt m)^k$. Choose $t$ small enough to sum the geometric series.

Reveal the reverse layers in order. The conditional mean $M_j$ of $F$ is the total mass through $j$ layers. Its conditional remaining variance is at most $C_\beta\sqrt t M_j^2$ since each fresh free terminal sum has the bound just proved, and the current mass gives nonnegative coefficients. This applies at stopping times. With probability at least $1-Cn^2e^{-c_\beta/h}$ every multiplier in the finite cone is at least $1/2$. Indeed use the gamma moment generating function at $1/4$ to bound $\mathbb P(G_\theta>2(\theta-1))$ and sum over sites. On this event $M_{j+1}\geq M_j/2$. After first crossing below $4^{-k}$, if the value at that step is at least $4^{-k}/2$, the conditional probability of crossing below $4^{-k-1}$ is at most $4C_\beta\sqrt t$ by the martingale maximal inequality. Require good multipliers only up through each stopping step before applying this conditional inequality. Starting at one, iteration bounds $\mathbb P(F<4^{-k},\ \text{all multipliers good})$ by $(4C_\beta\sqrt t)^k$. Take $t$ smaller so this ratio is less than $1/2$. On the bad event use one prescribed path, giving $\log F\geq -n\log 2+\sum_{i=1}^n\log D_i$. The fourth norms of the $\log D_i$ are bounded uniformly by the gamma moments of $D_i$ and $1/D_i$. Cauchy–Schwarz and the exponentially small bad probability therefore give a uniform second moment of $(\log F)^-$.

Write $H(y)$ for the pinned initial log profile. Its ratio moments show that for a fixed $c>0$ large enough the random variable $A=\sup_y\{-H(y)-c|y|\}$ has uniformly exponential tails. Indeed the exponential of each walk $-H(y)-c|y|$ on a half-line is a nonnegative supermartingale by the moment formula at $z=\pm1$. Thus
$$
 \log\sum_y A_y e^{H(y)}
 \geq -A+2\log F-\log\sum_y A_y e^{c|y|}\,,
$$
by Cauchy–Schwarz. The expectation of the last sum and of the original stationary sum is uniformly bounded by the annealed simple walk estimate. This proves uniform integrability of the stationary logarithm.

**Proof, evaluation, proved.** At $q=0$, the beta-gamma identity gives the log increment in going from either parent to a child mean $\log((\theta-1)/2)-\psi(\theta/2)$, where $\psi$ is the logarithmic derivative of the gamma function. Sum along one deterministic path from zero to zero. Writing $m=(\beta^2h)^{-1}$, differentiated Stirling expansion gives
$$
 \log(m+1/2)-\psi(m+1)=-\frac1{24m^2}+O(m^{-3})\,.
$$
Since $nh^2=t$, the expectation tends to $-\beta^4t/24$. Theorem 4 and uniform integrability identify this with $t b(0)$. Additivity extends the constant to all durations.
