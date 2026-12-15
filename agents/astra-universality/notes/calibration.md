# A Brownian row and the time unit for deposition

**Proved on the compact velocity sets of [the geometry note](geometry.md).** Use $v,p=f'(v),Q_n,W_n$ there, with a larger compact interval available. In particular the present proof for each of $a=0,1$ still requires $p\ne0$. The gap and second difference arguments are from [Armstrong's planar manuscript, sections $\texttt{h:exchange}$ and $\texttt{j:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). We use the positive coefficient and the exact time composition available for deposition.

Let $B$ denote two-sided standard Brownian motion pinned at zero. Write $F_{T,q}(i)$ for the maximum of $S-q(y-i)$ over broadcast paths from $i$ to a free terminal station $y$ at time $T$. Additive constants in the definition of the profile in [the response note](response.md) do not affect any difference. The following hold with uniform constants.
1. There is a continuous function $\Gamma(v)$ bounded above and away from zero. With the exponents $\zeta,b$ of the response note, for any $n^{1+\zeta}\le N\le 3n^{1+\zeta}$ and $|q-p|\le1/Q_n$,
$$
 \left(\frac{F_{N,q}(W_n x)-F_{N,q}(0)}{Q_n}\right)_x
 \ \Longrightarrow\ \left(\sqrt{2\Gamma(v)} B(x)\right)_x .
 \tag{1}
$$
Use linear interpolation and local uniform convergence. More precisely this is true for any sequence of velocities in the given compact set tending to $v$, with the moving center and units on the left. For maxima with offsets on polynomially growing lists there is a power error given below.
2. The free speed $b(p)$ is $C^{2,\delta}$ with $0<c\le b''(p)\le C$ for some $\delta>0$, and $f''(v)=-1/b''(p)$. Hence
$$
 Q_n=(2b''(p)n)^{1/3}(1+O(n^{-\delta/3})),\qquad W_n=Q_n^2.
 \tag{2}
$$
3. For the score from the origin to $z$ in a broadcast slab, let
$$
 \mathcal K_n(z)=K_n^{\rm br}(0,z)-n b(p)-p z,\qquad z_0=\lfloor nv\rceil.
$$
For $|x|\le1$,
$$
 \frac1{Q_n}E\max_{z\in\mathbb Z}\big\{\mathcal K_n(z)
         -x(z-z_0)/Q_n+\sqrt{2\Gamma(v)}\,B(z-z_0)\big\}
 =\frac{n}{Q_n}\big(b(p+x/Q_n)-b(p)+v x/Q_n\big)+O(n^{-\chi})
 \tag{3}
$$
with some $\chi>0$. The Brownian data are independent of the slab.

## 1. From one column to all the gaps

By the [exchange proof](exchange.md), (1) of the response note holds with $0\le\Gamma_{n,v}$ and error $O(n^{-\theta})$. For two singleton starts of equal prices at distance $k$, take the constant test. Integrating the difference of the two calls after the affine subtraction gives
$$
 G(k+1)-G(k)=\Gamma_{n,v}+O(n^{-\theta}),\qquad
 G(k)=\tfrac12 E (F_{N,q}(k)-F_{N,q}(0))^2 .
$$
This uses the identity of (2) of the initial shift calculation with the common-mean subtraction. Write $Q=Q_n,W=W_n,\ a_0=\min(\theta,b,1/200)$ and $s=\lceil W n^{-a_0}\rceil$. We have $G(k)\le C k$ by (3) of the geometry note at the contact of slope $q$. The response applies from $s$ through $\lfloor W\rfloor$ and $W\ge c n^{2\rho}$. Summing proves
$$
 0\le\Gamma_{n,v}\le C,\qquad |G(k)/k-\Gamma_{n,v}|\le C_{c_0} n^{-a_0}
 \quad(c_0 W\le k\le W)
 \tag{4}
$$
for each fixed $0<c_0<1$. For $n\le t\le2n$ take $q=p$, $N=t^{1+\zeta}$ and $k=\lfloor W_n\rfloor$. This same experiment is allowed at both scales and $W_t\le 2 W_n$. Thus $|\Gamma_{n,v}-\Gamma_{t,v}|\le C n^{-a_0}$, and summing dyadically gives a limit $\Gamma(v)$ at this rate. The convergence holds uniformly. To see continuity, at fixed large $n$ take a finite mesh of velocities or use linear interpolation of $G$ at the real value $W_n$. This interpolated ratio is continuous in the velocity, since $Q_n$ is continuous by the defining equation, $p$ is continuous, and free values at fixed stations are continuous under bounded changes of tilt by the word bound and dominated convergence. Equation (4) holds also within one unit of $W$, so the interpolated ratios converge uniformly to $\Gamma(v)$. In the response comparison we may now use this limit, with error $O(n^{-a_0})$.

Set $\beta=a_0/20$ and take $j\le n^\beta$ integer sites $y_1<\cdots<y_j$ in $[-n^\beta W,n^\beta W]$ with gaps at least $s$. For arbitrary real $u_i$, with $F=F_{N,q}$,
$$
 \left|E\max_i\{u_i+F(y_i)-F(0)\}
       -E\max_i\{u_i+\sqrt{2\Gamma(v)}B(y_i)\}\right|\le C n^{-\beta}Q .
 \tag{5}
$$
To prove it attach to each gap an independent Gaussian of standard deviation $\epsilon Q$, $\epsilon=n^{-3\beta}$, adding it to every price on the right. This changes either expected maximum by at most $C j\epsilon Q$. Shorten one gap by one column while keeping it at least $s$, moving the right sites left one. Give all sites on the right a fresh common Gaussian of variance $2\Gamma(v)$. Condition on the existing noises apart from the initial Gaussian on this gap, whose density is $\varphi$. With $\Delta$ the difference of maxima at the shorter configuration before this last smoothing, the expected maximum before shortening minus the one after shortening alone is
$$
 \Gamma(v) E\varphi(\Delta)+O(Q^{-1}\epsilon^{-2} n^{-a_0}).
$$
Indeed $Q\varphi(Q\,\cdot)$ has supremum and Lipschitz norms bounded by $C\epsilon^{-2}$, so use the response comparison. At the shorter configuration as a function of the lag, the expected maximum has distributional second derivative the law of $\Delta$. Convolution with $\varphi$ gives second derivative $E\varphi(\cdot-\Delta)$ and fourth derivative bounded by $\|\varphi''\|_\infty\le C(\epsilon Q)^{-3}$. The new Gaussian increases the smoothed expectation by $\Gamma(v) E\varphi(\Delta)+O((\epsilon Q)^{-3})$ by Taylor's formula to third order and symmetry. The two main terms cancel.

Use at most $2 n^\beta W$ moves to reduce all gaps to $s$. The total error divided by $Q$ is bounded by
$$
 C n^\beta(\epsilon^{-2}n^{-a_0}+\epsilon^{-3}/W)\le C n^{-\beta}.
$$
The remaining $F$ values may be replaced by the first one with expected error $C\sqrt{j s}$ by (3) of the geometry note. That common value minus $F(0)$ has mean zero. The fresh Gaussian increments between the sites now have the correct variances for the removed lengths. Completing the remaining gaps costs at most $C j\sqrt s$. One may change the pin for the Brownian increments without changing the expected maximum. These errors are $O(n^{-\beta}Q)$, proving (5).

At each fixed finite set of distinct scaled sites, including zero, (5) gives convergence of expected maxima with arbitrary deterministic prices in scaled units. The laws are tight on compact intervals by the modulus in (3) of the geometry note, with uniformly integrable suprema there. To identify any limit $X$ with $X(0)=0$, test the maximum of a constant $c$ at zero and $X(y_i)-a_i$ at the other sites. Its right derivative in $c$ is the probability that $X(y_i)\le c+a_i$ simultaneously. Thus the expectations determine the joint law. This proves (1) including the moving version.

## 2. The slab followed by a long continuation

We give the required tail and localization details because a point can be unreachable in this model. For $Y=(z-z_0)/W$ on the grid take either
$$
 B_q(Y)=(F_{N,q}(z)-F_{N,q}(z_0))/Q\quad\text{from an independent slab},
 \qquad B_\sigma(Y)=\sigma B(Y),\quad 0\le\sigma\le C_0 .
$$
For $|x|\le2$ let $V_R(x,B_*)$ be the maximum of $\mathcal K_n(z)/Q-xY+B_*(Y)$ on $|Y|\le R$, ignoring missing paths. For technical purposes include an additional constant candidate $-C_*n/Q$ at $Y=0$ for all $R$, independent of the Brownian variables. Denote by $J_R$ its expectation and suppress $R$ when infinite. For each fixed $k\ge1$ we have uniformly for $R\ge1$
$$
 \|V_R\|_k\le C_k,\qquad
 \|V-V_R\|_k+P(\text{some maximizer has } |Y|>R)
           \le C_k\exp(-c_k R^\omega)
 \tag{6}
$$
for some $\omega>0$. For $V$ the extra candidate has effect exponentially small in a power of $n$ in every fixed norm, for sufficiently large fixed $C_*$.

Indeed on the central station use the capped two-sided point bound in the geometry note. For any shell $D\le |Y|\le2D$, $D$ large, the uniform upper estimate by the tangent cost in that note and the fixed-angle support tests of part 1 of the independent interval note give
$$
 \mathcal K_n(z)/Q
 \le -cD\min(D^{\alpha_--1},Q)+C(Z+\log(2+D))^C
$$
with $Z$ of uniform stretched exponential tail. Use the estimates in a single interval with $h_I=n$, linear extension of $e$ by tangents at the fixed angular cutoff and the lower growth in (1) of the geometry note. No connectivity is needed for this bound. The deterministic negative term absorbs $4D$ and the logarithm for large $D,n$. The supremum of $|B_*|/\sqrt D$ there has a uniform stretched exponential tail by (3) of the geometry note and the Brownian reflection bound. Compare with the central value to get the probability estimate by summing over dyadic $D$. The upper positive parts on each shell have all moments bounded polynomially in $D$ even when dropping the deterministic cost. Use Cauchy--Schwarz on those exceptions with these bounds and the central negative bound to obtain the norm estimates. For the full maximum use staying at zero with score $-n b(p)$ or better and input at $Y=-z_0/W$. The latter has moments with stretched exponential tails in units $1+\sqrt{n/W}$. This and the $xY$ term imply the assertion about the extra candidate. The cap also lets one use (5) on a random nonempty set of stations by including the pin.

Write $m_s(q)=E F_{s,q}(0)$. By the free bounds of the geometry note,
$$
 |m_s(q)-s b(q)|\le C Q_s(v_q),\qquad f'(v_q)=q .
$$
Take $N$ uniform on $[n^{1+\zeta},2n^{1+\zeta}]$ independently. Comparing the overlapping integrals of $m_{N+n}-m_N$, and using (7) of the response note, gives
$$
 E_N[m_{N+n}(q)-m_N(q)]=n b(q)+O(n^{-\zeta/2} Q).
$$
Only intervals of total length $2n$ at the ends remain in the centered mean comparison. Exact composition at time $n$ gives, with $q=p+x/Q$ and $|x|\le1$,
$$
 E_N[m_{N+n}(q)-m_N(q)]
 =n b(p)-x z_0/Q+Q E_N J(x,B_q)+O_D(n^{-D}).
$$
Use the independent continuation on the right and subtract its value at $z_0$. Combining gives (3) with $E_N J(x,B_q)$ in place of the Brownian expression on its left, up to $O(n^{-\zeta/2}+1/Q^2)$.

To make the replacement use (6) at $R=(\log n)^C$ large enough for expected cost $O(n^{-1})$. Round $z-z_0$ down to a grid based at zero of spacing $\lceil W n^{-\beta/2}\rceil$. Keep only the largest deterministic price $\mathcal K_n(z)/Q-xY$ in each group, conditionally on the first slab. Only the random input is moved. The expected error on either side is at most $C(1+R)^{1/4} n^{-\beta/8}$ by the modulus at exponent $1/4$ for the free field, and the identical dyadic calculation for Brownian motion. There are at most $n^\beta$ sites at separations at least $s$, and (5) applies after restoring physical score units. Brownian scaling turns the resulting comparison into (3), with the extra candidate removed by (6).

The limit $\Gamma$ in (4) is bounded below by a positive constant. At $x=0$ the right side of (3) is $o(1)$, whereas the left side without Brownian input is $\le -c$ by (4) of the geometry note. Truncating both comparisons by (6) at a sufficiently large fixed $R_0$ costs at most $c/4$ together. On that compact interval adding the Brownian input costs at most $C\sqrt{\Gamma R_0}$ in expectation. This proves the assertion.

## 3. Time calibration

Set $\sigma=\sqrt{2\Gamma(v)}$ and $J(x)=J(x,B_\sigma)$, again using the extra constant at zero. Then $J$ is three times continuously differentiable on $[-1,1]$ with
$$
 0<c\le J''(x)\le C,\qquad |J'''(x)|\le C .
 \tag{7}
$$
For $R\ge2$ put $Z_R=-(B(R)-B(-R))/\sigma$. Its variance is $2R/\sigma^2$ and covariance with $\sigma B(Y)$ is $-Y$. Translation of this one Gaussian coordinate, keeping the independent orthogonal coordinates fixed, gives
$$
 J_R(x+t)=E[V_R(x,B_\sigma)\exp(t Z_R-t^2 R/\sigma^2)].
$$
The constant added candidate at zero is unchanged. Differentiating at zero to order $j$ multiplies the integrand by a polynomial of second norm at most $C_j R^{j/2}$. One may use $Z_{2R}$ for both radii, so (6) bounds the first three derivatives of $J_{2R}-J_R$ by $C R^{3/2}\exp(-c R^\omega)$ uniformly on $[-2,2]$. This proves the upper bounds and regularity by dyadic summation.

For the lower bound take the position $Y_*$ of the maximizing candidate at fixed $x$ on this finite grid. The position is unique almost surely since distinct positions have nondegenerate Gaussian differences independent of the slab. Thus $J_R'(x)=-E Y_*$ by bounded convergence and $J_R''(x)=-E[Y_* Z_R]$ by the same normal translation. Split the interval into $I=[-1,1]$ and its complement. For either set $E$ take $G_E$ to be the sum of the ordinary Brownian increments on its components divided by $\sqrt{|E|}$. Then $-Z_R$ is their sum with coefficients $\sqrt{|E|}/\sigma$. Conditionally on orthogonal variables the coefficient of $G_E$ in the objective is $\sigma\int_0^Y \mathbf1_E(u)\,du/\sqrt{|E|}$, nondecreasing in $Y$. Hence $Y_*$ is nondecreasing in $G_E$ using the largest maximizer in ties. Its covariance with $G_E$ is nonnegative by writing twice the covariance as the expectation of the product of the two differences for independent copies.

For $I$ the coefficient equals $\sigma\max(-1,\min(1,Y))/\sqrt2$. With probability at least $1/2$ over the remaining coordinates, the remaining objective is bounded above by a fixed $C_1$, and at stations nearest to $Y=\pm1$ it is at least $-C_1$. This follows for the upper bound from (6) and the bounded coefficient times the standard normal, and for the two lower bounds by the point estimates of the geometry note with the exponentially small missing-route probabilities excluded. The two positions have absolute values at least $3/4$. On this event taking $G_I\ge M$ forces $Y_*>1/2$, and taking $G_I\le-M$ forces $Y_*<-1/2$, for a fixed sufficiently large $M$. The product of differences in the two-copy covariance lower bound is then at least $2M$ on a fixed positive probability event. This gives a uniform positive lower bound for $J_R''$, proving (7) in the limit.

For the symmetric second quotient
$$
 a_\lambda(p)=\lambda^{-2}(b(p+\lambda)+b(p-\lambda)-2b(p))
$$
choose $u=\lambda^\gamma$, $\gamma=\min(1/4,\chi/4)$ and the real $n$ with $Q_n=u/\lambda$. This exists for all small $\lambda$ by continuity and the growth inequalities, and $n\ge c (u/\lambda)^2$. If only integral scales are used take the first integer crossing, replacing $u$ in the derivative test by $Q_n\lambda\in[u,2u]$. Equations (3), (6) and (7) give at this single scale, for every $1\le z\le2$,
$$
 \frac n{Q_n^3} a_{z\lambda}(p)=J''(0)+O(u+n^{-\chi}u^{-2})
          =J''(0)+O(\lambda^\gamma).
$$
Thus $\left|\log(a_{z\lambda}/a_\lambda)\right|\le C\lambda^\gamma$. These quotients are positive since $b'=-v_p$ is strictly increasing on the chosen slope ranges, by the derivative and inverse facts of the shape note. On a fixed sufficiently small annulus of $\lambda$ they are bounded above and away from zero by compactness. Sum the logarithmic differences on dyadic intervals to get a uniform limit $a_*(p)$ bounded above and away from zero with $|a_*-a_\lambda|\le C\lambda^\gamma$. The Lipschitz bound $C\lambda^{-2}$ for $a_\lambda$ gives Hölder continuity of the limit at exponent $\delta=\gamma/(2+\gamma)$ by taking $\lambda=|p-p'|^{1/(2+\gamma)}$. Integrating against smooth compactly supported tests moves the second difference onto the test function, proving $b''=a_*$ in distributions, hence classically by integrating twice. Inversion yields the asserted second derivative of $f$. Taylor expansion gives $g_v(u)=u^2/(2b''(p))(1+O(u^\delta))$ uniformly. Substitute into $Q_n=n g_v(Q_n^2/n)$, first obtaining $Q_n\asymp n^{1/3}$ and then (2).

