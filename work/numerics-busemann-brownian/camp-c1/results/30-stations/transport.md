# The process at one time across stations

Use the setting and the checked inputs of [29](../29-clock/check-input.md), with $0<a<b$, $\varepsilon=a/b$, $r=1/\mu_1$, the direction (T1) for this law, and the ordinary stationary clock process on the line. All estimates below are for this fixed law and direction. Put
$$
 \rho=\xi_1/\xi_2,\qquad \lambda=\mu_2/\mu_1,\qquad
 v=(\rho\mu_1+\mu_2)^{-1}=r/(\rho+\lambda).
$$
Here $v$ measures stations per unit of physical time. Index stations **upstream** by $i$ and set
$$
 Z_i(t)=D_{-i}(t),\qquad c_i(t)=b(P_{-i}(t)-D_{-i}(t)).
$$
This reverses the spatial index in [29, (MC2)](../29-clock/mixed.md). We only evaluate heights in combinations invariant under a common shift. Let
$$
 X_n(i/n)=n^{-1/2}[Z_i(0)-Z_0(0)-\lambda i]
$$
with linear interpolation on the line. Write $B$ for the point-to-point Busemann limit.

**Theorem 1.** For any $1\le p<\infty$ and $3/8<\theta<1/2$ there is a constant $C=C(p,\theta)$ such that for $t\ge0$ and $i,j\in\mathbb Z$,
$$
\begin{aligned}
 \|Z_i(t)-Z_j(t)-\lambda(i-j)\|_p
       &\le C \sqrt{|i-j|},\\
 \|Z_i(t)-Z_{i+\lfloor vt\rfloor}(0)-rt+\lambda\lfloor vt\rfloor\|_p
       &\le C (1+t)^\theta .
\end{aligned}\tag{ST1}
$$
The functions $X_n$ are tight in the topology of locally uniform convergence with stationary-increment limits. The functional Brownian limit in the project with variance $\sigma_B^2$ holds if and only if $X_n$ converges on the line to a two-sided Brownian motion of variance rate
$$
 \chi=r^3\sigma_B^2/v .
 \tag{ST2}
$$

The key input besides 29 is a short argument with two disjoint strips in the original vertex model. It uses the positive quadratic gap of (T4) and the upper moment bound from the clocks. No rate of convergence to the shape is needed.

## Characteristic increments

For every lattice vector $z\ge0$ put $S(z)=B(0,z)-\mu\cdot z$. Denote by $|z|$ the number of steps. First we show
$$
 \|S(z)\|_p\le C (1+|z|)^\theta
 \quad\text{if }\big|z_1-\xi_1(z_1+z_2)\big|\le 3 .
 \tag{ST3}
$$
For general $z\in\mathbb Z^2$ use $|z|=|z_1|+|z_2|$. We have $\|S(z)\|_q\le C_q\sqrt{|z|}$ for all fixed $q$ by splitting at an axis and using (T3) of [transfer](../../checks/c2-0411/transfer.md) with the new rates. This last bound holds for any sign of the coordinates.

Take $N=|z|$ large and fix $0<d<2\theta-3/4$. With probability $1-O_A(N^{-A})$ for every fixed $A$, all $x\ge0$ with $1\le |x|\le N$ satisfy
$$
 L(0,x)\le g(x)+N^{1/2+d},\qquad S(x)\ge -N^{1/2+d}.
 \tag{ST4}
$$
The second inequality follows from the moment bound and a union bound. For the first cap all vertex weights in this triangle at $N^{d/2}$. A change of all capped weights on a single level $x_1+x_2=j$ changes the passage value by at most $N^{d/2}$ since each path visits the level once. Revealing levels and using the bounded-difference martingale inequality gives an upper deviation of $N^{1/2+d}$ with probability at most $e^{-c N^d}$. The capped mean is bounded by the uncapped mean and hence by $g(x)$ by superadditivity in expectation. The probability of any capping is smaller than every power by the exponential tail. Sum over the endpoints.

Starting at zero take an up-right recovering path which chooses an outgoing edge with Busemann increment equal to the current weight at each step. Recovery and additivity imply $B(0,x)=L(0,x)$ at each of its vertices. Since (T4) gives
$$
 \mu\cdot x-g(x)\ge (x_1-\xi_1 |x|)^2/|x|,
$$
(ST4) implies that up to level $N$ the path stays within $W=\lceil 3N^{3/4+d}\rceil$ of the line measured in the first coordinate at each level.

Write $M$ for the maximum, over all paths restricted to that strip up to level $N$, of the passage value minus $\mu\cdot x$ at the endpoint $x$. The endpoint weight is omitted. On (ST4),
$$
 |S(z)-M|\le \max_{\substack{|x|=N,\ x\ge0\\ |x_1-\xi_1 N|\le W}}
       |B(z,x)-\mu\cdot(x-z)| .
$$
Indeed the restricted score is bounded above by $S(x)$ at each endpoint and attains $S(x)$ for the recovering endpoint. By stationarity, the axis moments and a dyadic sum the maximum has $p$-norm $O_p(\sqrt W)$. For detail the successive increments along an antidiagonal satisfy the same square-root moment bounds on sums by the two-axis estimate. At dyadic length $2^j$ the maximum over aligned blocks within $O(W)$ sites has $q$-norm at most $C_q(W/2^j)^{1/q} 2^{j/2}$ for $q>\max(2,p)$, and the sum over lengths is $O_q(\sqrt W)$. Off (ST4) use Hölder and the polynomial $2p$ moment bounds for $M$ and $S(z)$, obtained for $M$ by the sum of all weights in the triangle and the linear centering. Hence $\|S(z)-M\|_p\le C_p\sqrt W$.

Translate the whole construction by $(3W,-3W)$. The two restricted maxima $M,M'$ are independent with the same distribution because their weight sets are disjoint. The two characteristic increments $S(z),S'(z)$ differ in $p$-norm by at most $C_p\sqrt W$ by additivity at the two short ends. Thus $\|M-M'\|_p\le C_p\sqrt W$, whence $\|M-EM\|_p\le C_p\sqrt W$ by conditional Jensen. The difference from the centered $S(z)$ bounds $|EM|$ by the same order. This proves (ST3) since $3/8+d/2<\theta$.

## Inverting at one station

Use the event array $T(k,h)$ in [29](../29-clock/mixed.md) and $K_h(t)=D_h(t)-D_0(0)$ in the event law. Then for $t>0$
$$
 P(K_h(t)<k)=P(T(k,h)>t),\qquad
 E T(k,h)=\mu_1 k+\mu_2 h .
$$
For a fixed $h$ set $k_0$ equal to the nearest integer to $rt-\lambda h$. In general $\|T(k_0,h)-t\|_q\le C_q(1+|h|+t)^{1/2}$. For $h=\lfloor vt\rfloor$ this improves to $C_q(1+t)^\theta$ by (ST3) since $k_0-\rho h$ is bounded. A bounded displacement is absorbed using one more axis increment. In both cases write $A$ for the displayed power. For every integer $l\ge2$, comparison at $k_0+l$ and $k_0-l+1$ gives
$$
 P(|K_h(t)-k_0|\ge l)\le C_q l^{-q}(A^q+l^{q/2}).
$$
Here the centered differences in $T$ over $l$ or $l-1$ labels have $q$-norm $O_q(\sqrt l)$ by (T3), and the means differ from $t$ by at least $\mu_1 l/4$ in the appropriate directions. Integrating from $l\ge A$ with $q>2p+2$ gives a bound $C_p A$ on the centered $p$-norm about $rt-\lambda h$. The same bound holds in the ordinary law since for each station and time the event count is stochastically below the ordinary one and the ordinary count is stochastically below the event count plus one. For $t=0$ take $t\downarrow0$ with $h$ fixed using right continuity and Fatou. The case of equal sites in the first bound is exact. Space and time stationarity of differences now give (ST1). For the second estimate in particular reset the station origin at $-i-\lfloor vt\rfloor$.

## Limit on the line

The first estimate of (ST1) gives uniform bounds $C_p|x-y|^{1/2}$ on the $p$-norms of increments of $X_n$ including between mesh points by linear interpolation. This gives the claimed tightness by the continuity criterion and stationary increments of every limit by mesh translation. With $N(t)=D_0(t)-D_0(0)$ in the ordinary sample, the second estimate yields
$$
 n^{-1/2}(N(nt)-rnt)-X_n(vt)\longrightarrow0
 \quad\text{in }L^p\text{ for every fixed }t\ge0 .
 \tag{ST5}
$$
The floor correction costs $O_p(n^{-1/2})$ by the first bound. The count paths are tight with continuous limits by [counts, (N4)](../../checks/c2-0411/counts.md) and its interpolation argument with rate $b$ at departures.

Here are the details linking these processes to label increments, as in [inversion, Sections 2–3](../../checks/c2-0411/inversion.md). At $m=\lfloor nu\rfloor$ for a fixed $u>0$, consider $t=m/r$ and $K=K_0(t)$. The random variable $(K-m)/\sqrt n$ is tight by the count orders and (N4). We may take jointly $K$ and the future $T(k,0)$ as its inverse event list, as justified in the [transfer check](../29-clock/check-input.md). Since $T(K,0)\le t<T(K+1,0)$, the variable
$$
 \frac{T(m,0)-m/r}{\sqrt n}+\frac{K-m}{r\sqrt n}
$$
tends to zero in probability. In fact on $|K-m|\le A\sqrt n$ the absolute value is bounded by $1/(r\sqrt n)$ plus the maximum of the absolute changes of $T(j,0)-j/r$ from $j=m$ over that window enlarged by one, divided by $\sqrt n$. The dyadic bound in the proof of (ST3) using (T3) gives expectation $O_A(n^{-1/4})$ for the latter. First take $n\to\infty$, then $A\to\infty$. This argument works simultaneously for any fixed finite list of $u$, including zero by equality there. At such a list the ordinary and event vector laws have identical subsequential limits after scaling, by the joint stochastic orders within one unit on cumulative counts applied to orthants at continuity points. A bounded change of each time from $m/r$ to $nu/r$ costs $o(1)$ after scaling by the rate bound.

Consequently if $X_n$ converges along any subsequence to $X$ on the line, the centered label process at scale $n$ on that subsequence has limit $-X(vu/r)/r$ for $u\ge0$. The forward Busemann sums on $[0,1]$ have the law given by reversal of the increments of the label process on that interval. After linear interpolation the map is $x(u)\mapsto x(1)-x(1-u)$, a continuous involution. Interpolation costs $o(1)$ in probability by a union bound from (T3). Tightness on each compact interval is given by (T3) and the dyadic or moment criterion. The forward functional limit on $[0,1]$ implies the corresponding one on every fixed $[0,k]$, $k$ a positive integer, by using sample sizes $kn$ with linear time change. A limit on the whole line with stationary increments pinned at zero is determined by its law on the positive half-line, by translating finite lists together with the origin. The reversal and the minus sign preserve Brownian laws. Reading the variance coefficient in the last formula gives (ST2). $\square$

