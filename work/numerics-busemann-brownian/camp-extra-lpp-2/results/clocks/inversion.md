# Inversion and the law of a consecutive pair

Use [Theorem 4](transfer.md) and [Theorem 6](intervals.md), with rate $r=1/\mu_1$ and $V(t)=\operatorname{Var}N(t)$. Use the ordinary and event laws of the infinite process throughout. Write
$$
 T_0=0,\qquad T_m=\inf\{t:N^\circ(t)\ge m\},\qquad
 S_m=T_m-m/r,\qquad v(m)=\mathbb E S_m^2 .
$$
In this notation $v(m)$ equals the variance in the LPP question. The process $S_m$ itself reads the horizontal increments in reverse order.

**Theorem 7.** For the intervals of (I1) one has
$$
 \sum_{l\ge0}\mathbb P(x_l y_l>0)=r^2 .
 \tag{A1}
$$
Define $(X,Y)$ on $(0,\infty)^2$ by summing their restricted joint laws and dividing by $r^2$. For $t\ge0$,
$$
 \begin{aligned}
 d(t)&=r\mathbb E K_t(X,Y),\\
 d'(t)&=r[\mathbb P(X>t)+\mathbb P(Y>t)-\mathbb P(X+Y>t)],\\
 \lambda^\circ(t)&=r[\mathbb P(X\le t)+\mathbb P(Y\le t)-\mathbb P(X+Y\le t)].
 \end{aligned}
 \tag{A2}
$$
Here $\lambda^\circ$ is the continuous intensity of the mean future counting measure at a typical departure. The derivative at zero is from the right. In particular $\lambda^\circ(t)\to r$ and its total variation on the half line is at most $3r$. Also
$$
 \begin{aligned}
 \|S_m+r^{-1}(N^\circ(m/r)-m)\|_q &\le C_q m^{1/4} \qquad (1\le q<\infty),\\
 \frac{v(m)}{m}
 &= \frac{1}{r^2}\left[1-\frac{2}{m/r}
              \int_0^{m/r}d(t)\,dt\right]+O(m^{-1/4}).
 \end{aligned}
 \tag{A3}
$$
All constants may depend on the fixed direction. A Brownian limit for $[N(Lt)-rLt]/\sqrt L$ with parameter $\sigma_N$ is equivalent to the Brownian limit in the question with parameter $\sigma_B=\sigma_N/r^{3/2}$, including zero as a possible parameter.

## Proof

**1. The pair law.** Immediately after a departure the two-stage queue needs both a new first phase and a second phase before the next departure. Thus the mean departure intensity up to time $t$ in the sense of the instantaneous rate at $s\in(0,t]$ is bounded by $1-e^{-s}$. Indeed the indicator that a second phase is available requires a first-phase clock opportunity since time zero. This also follows by integrating over a singled out second-phase opportunity as in (N3). Consequently $\mathbb E N^\circ(t)=O(t^2)$ at zero. For every $x,y>0$, $K_t(x,y)/t$ increases to one as $t\downarrow0$, by its expression as the minimum of $1,x/t,y/t,((x+y)/t-1)^+$. If either length vanishes the ratio is zero. Monotone convergence in (I2) proves (A1).

When both lengths are positive, each of the three interval endpoints is either the initial zero or the time of a departure clock opportunity at the given station, and the endpoints are distinct. Thus each length and their sum have atomless laws on the positive axis, since the indexed Poisson times and their positive differences have densities and one can take a countable union over the possible indices. In fact the joint law of the positive lengths is absolutely continuous by the same argument. For fixed positive $x,y$ use
$$
 K_t(x,y)=t-(t-x)^+-(t-y)^++(t-x-y)^+.
$$
Its derivative away from the three break points is bounded by one in absolute value. Differentiating the expectation gives (A2) and the variation bound, since $\mathbb E N^\circ(t)=rt-d(t)$. No finite first moment of $X$ or $Y$ is assumed. In particular bounded variation of the intensity does not by itself imply integrability of its difference from $r$.

**2. Inverse at one time.** For $t=m/r$ put $K=N^\circ(t)$. For $1\le q<\infty$ and every integer $h\ge1$, by stationarity of the increments of $S$, (T3) and the dyadic maximal estimate in Section 5 of Theorem 4,
$$
 \left\|\max_{j\ge0,\ |j-m|\le h}|S_j-S_m|\right\|_{2q}
      \le C_q\sqrt h .
 \tag{A4}
$$
For this estimate use any exponent $p>\max(2,2q)$ in the dyadic sum. At block length $2^i$ out of $2^k$ the maximum over those aligned blocks has $p$-norm at most $C_p2^{(k-i)/p}2^{i/2}$. This sums to $O(2^{k/2})$. The same proof applies on the left, truncating at zero.

Since $T_K\le t<T_{K+1}$,
$$
 -S_{K+1}-1/r < (K-m)/r \le -S_K.
$$
The absolute value in the first line of (A3) is therefore at most $1/r$ plus the maximum in (A4) for $h=|K-m|+1$. The count orders (N1) and (N4) on the line imply, for $h_a=\lceil 2^{a+2}\sqrt m\rceil$ and $a\ge0$,
$$
 \mathbb P(|K-m|+1>h_a)\le C\exp(-c\,2^a).
$$
For example the left deviation can use $N(t)\preceq N^\circ(t)+1$, losing only one. Apply (A4) at $h_0$, then on the event $h_a<|K-m|+1\le h_{a+1}$ use Hölder with (A4) at $h_{a+1}$ and the square root of the probability in the $q$th moment. Summing gives the stated $L^q$ error.

At each fixed $t$ the scalar stochastic orders allow a coupling of $N^\circ(t)$ and $N(t)$ within one unit by common quantiles. Thus $|\sqrt{v(m)}-\sqrt{V(m/r)}/r|\le C m^{1/4}$ by the triangle inequality and the equality $\mathbb E N(m/r)=m$. Both square roots are $O(\sqrt m)$, proving (A3) by (I2).

**3. Processes.** For any fixed list of times in $[0,1]$, use the first line of (A3) at each $m=\lfloor nt\rfloor$. Moving the corresponding count time by at most $1/r$ to $nt/r$ costs a tight error by domination by the rate-one departure opportunities. At $m=0$ the estimate starts with equality at time zero. The joint vectors of ordinary and typical future counts, after subtracting the same means and dividing by $\sqrt n$, have the same subsequential limits. Indeed the orders (N1) squeeze every joint lower orthant probability between translations by $1/\sqrt n$, and the vectors are tight. Thus along any subsequence the finite-dimensional limits of $S_{\lfloor nt\rfloor}/\sqrt n$ agree with those of
$$
 -\frac1{r^{3/2}}\frac{N((n/r)t)-nt}{\sqrt{n/r}}
$$
whenever either exists. Tightness with continuous limits holds on both sides by (T3) and Theorem 2. Arbitrary real $L\to\infty$ can use $n=\lfloor rL\rfloor$ by the same bounded-time argument at fixed observation times, the ratio of normalizations and tightness. Finally on the mesh $j/n$ the centered forward Busemann process has the law of $S_n-S_{n-j}$ by stationarity. After interpolation this is the continuous involution $f(t)\mapsto f(1)-f(1-t)$ on paths starting at zero. It preserves the law of scaled Brownian motion, and the interpolation error is negligible by (T3). The overall minus sign also preserves this law. This proves the equivalence. $\square$

## Consequences and author check

The limit of $v(m)/m$ exists exactly when $T^{-1}\int_0^T d(t)dt$ converges. Mesh values $T=m/r$ suffice since $0\le d\le1$. A subsequence of the averages tending to $1/2$ would settle the negative alternative. A limit strictly below $1/2$ would yield a positive limiting variance, leaving Gaussianity to prove. Equivalently the average is $r\mathbb E[\int_0^T K_t(X,Y)dt]/T$. For example, if $\mathbb E\min(X,Y)<\infty$, the average would tend to zero by dominated convergence. That hypothesis has not been established.

I checked that sampling $X,Y$ uses a sum of restricted measures before normalization, with a single factor $r^2$ and no weighting by duration. The zero initial intensity requires the two positive phases. The error estimate (A4) is for a deterministic range and Hölder is applied before using the random count, avoiding an independence assumption about the inverse. The scalar quantile coupling is used only for the norm comparison. The process argument uses the joint orders, and the inverse coefficient is $r^{-1}$ at fixed customer scale and $r^{-3/2}$ after changing to unit time scale. None of these estimates supplies convergence of the averages or a Gaussian limit by itself.
