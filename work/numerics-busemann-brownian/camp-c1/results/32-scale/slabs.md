# Ordinary costs and widths for the sum of exponentials

Let each vertex weight $\omega$ be a sum of two independent exponentials of rates $0<a<b$, independently over vertices. Assume $\varepsilon=a/b<1/2$. Write $m_0=1/a+1/b$. For $p>m_0$ put
$$
 G(x)=g(x,1),\qquad q(p)=\max_{x\ge0}(G(x)-p x),\qquad
 \psi_p(x)=p x+q(p)-G(x).
$$
Here $q(p)$ is a supporting coefficient, distinct from the spatial sequence in [30](../30-stations/criterion.md). We work uniformly for $p$ in a fixed compact interval $I\subset(m_0,\infty)$. Let $\rho$ be any contact ratio, meaning $\psi_p(\rho)=0$. All contacts on $I$ lie in a common compact subinterval of $(0,\infty)$. Indeed $G(x)/x\to m_0$ at infinity by continuity of the shape up to the axes, and the two extreme paths of [29, input check](../29-clock/check-input.md) show $q(p)>m_0$ uniformly on $I$. The function $q$ is continuous by compactness. The term exposed label means a $p$ having a unique contact. Such labels are dense since the open interiors of the nonsingleton contact intervals are disjoint. For exposed labels the point-to-point Busemann cocycle $B$ in that direction has mean $(p,q(p))$. On an axis, its centered increments of length $k$ have absolute first moment between $c\sqrt k$ and $C\sqrt k$ and have $u$-norm at most $C_u\sqrt k$ for each $u\in[1,\infty)$. Indeed use (L1), (T3) as checked in 29, and interpolation between first and fourth moments. The constants are uniform on $I$.

Use slabs of $m$ successive rows. For any nonempty up-right path $P$ from $(x,r)$ to $(y,s-1)$ define the score
$$
 R(P)=\sum_{z\in P}\omega_z-p(y-x)-q(p)(s-r).
$$
This counts **both** ends, charging the final vertical step to row $s$. For starts $(i,0)$ take
$$
 R_i^m(y)=\max_{P:(i,0)\to(y,m-1)} R(P),\qquad
 U_i^m=\max_{y\ge i} R_i^m(y).
$$
Suppressing the label, put
$$
 a_m(d)=-E R_0^m(d),\quad e_m=\min_{d\ge0}a_m(d),\quad j_m=\min\arg\min a_m,\quad
 D_m=E|U_0^m|,\quad A_m=e_m+D_m,\quad
 w_m=\#\{d\ge0:a_m(d)\le2A_m\}.
$$
The arguments of $a_m$ are integers. For $V\ge A_m$ use $w_m(V)$ with $2V$ in place of $2A_m$. This is the notation of [19, basic](../19-tilts/basic.md) with the horizontal label changed to $p$.

**Proposition 1.** Uniformly on $I$, for $m\ge1$, $1\le l\le m$,
$$
 c m^{1/4}\le A_m\le C m,\qquad A_l\le C A_m,\qquad
 c A_m\le w_m\le\min(C A_m^2,Cm),\qquad D_m^2 w_m\ge c m.
 \tag{SW1}
$$
Also for every $z,L\ge1$, $V\ge A_m$ and $W=w_m(V)$,
$$
 P\{\exists y\ge0,\ |y-j_m|\ge L W,\ R_0^m(y)\ge -z V\}
 \le C(z/L+L^{-1/2}).
 \tag{SW2}
$$
At each fixed height the functions $a_m,e_m,D_m,A_m$ are continuous in $p$.

The proof adapts the crossing, terminal and connection estimates of [15, Steps 1–2](../15-all-lengths/proof.md) and [19, Steps 1–2](../19-tilts/basic.md). The lower cost power here uses the new two-rate axis lower bound at a dense set of labels.

## Expectations and lower tails

For $d\ge C m$ the event $R_0^m(d)>-c(d+m)$ has probability at most $C e^{-c'(d+m)}$. Indeed the number of paths is $\binom{d+m-1}{m-1}$ whose logarithm divided by $d+m$ becomes uniformly small as $d/m$ grows, and the score subtracts at least $(m_0+c_1)(d+m)$ with $c_1>0$. Use the exponential moment bound with a fixed small positive parameter. The same calculation with an additional threshold $t\ge0$ gives the extra factor $e^{-c't}$ after adjusting constants. Thus the maximum is attained and integrable and its maximizing displacement has exponential tails beyond $C m$, uniformly even over labels using the smallest coefficients on $I$ for the upper estimates. For the displacement compare to the vertical path with score at least $-C m$. Distinct finite paths from a fixed start have distinct vertex sets, hence unique maximizers almost surely for each deterministic label. The tail bound and finite maxima give continuity by dominated convergence and local truncation. For the minimizing mean use also $a_m(0)=O(m)$ and the linear lower bound on $a_m$ at large $d$.

For every $p$,
$$
 a_m(d)\ge m\psi_p(d/m)\ge0,\qquad E U_0^m\le0.
 \tag{SW3}
$$
In the first comparison append the charged vertical step, use the endpoint-omitting convention and superadditivity in expectation to compare to $g(d,m)$. For the second concatenate free maxima in successive independent slabs, translating each next start to the preceding entrance. The displacement and reward pairs are i.i.d. and integrable. The strong law and the uniform shape theorem from [29](../29-clock/check-input.md) bound the long-run score per slab by zero. This gives $A_m\le C m$ by the vertical path and $D_m\le2 E(U_0^m)^-$.

The function $a_m$ is convex on the integers. Indeed paths from $0$ to $d+1$ and from $1$ to $d$ meet and exchanging tails gives $R_0^m(d)+R_1^m(d+1)\ge R_0^m(d+1)+R_1^m(d)$ for $d\ge1$. Hence each width counts a consecutive interval. Extension by one horizontal step costs at most $p$ so $w_m\ge c A_m$. The linear bound gives $w_m\le C m$ and $j_m\le C m$.

For $X=U_0^m$ or $R_0^m(d)$ its cdf $F$ is continuous and log concave. For a finite maximum the sublevel sets are convex in the underlying exponential variables and their thresholds interpolate by convex combinations. Here is a direct reduction to Brunn–Minkowski. For any fixed finite number of unit exponentials, approximate their joint law by the first coordinates of the uniform law on
$$
 \{u\in\mathbb R^K:u_i\ge0,\ \sum_i u_i\le K\}
$$
as $K\to\infty$, rescaling individual coordinates by inverse rates. The joint upper survival probabilities at nonnegative levels $b_i$ before rescaling are $(1-\sum b_i/K)_+^K$, so this gives the stated convergence. Brunn–Minkowski and weighted arithmetic-geometric mean give log concavity of the finite-dimensional cdf. Pass to the limit by continuity of the target cdf, then exhaust the columns by decreasing cdfs. Continuity and $E|X|\ge c$ follow by the independent additive initial weight with nonconstant density, since $\inf_t E|\omega-t|>0$.

Writing $D=E|X|$, Markov at $\pm4D$ and concavity of $\log F$ to the left of these points give $P(X<-uD)\le C e^{-cu}$ for $u\ge0$. In particular $P(U_0^m\le-cD_m)\ge c$ by $E(U_0^m)^-\ge D_m/2$ and this tail. For $h\ge0$ we also have
$$
 P(R_0^m(y)\ge-h)\ge\eta>0
 \quad\Longrightarrow\quad a_m(y)\le C(h/\eta+D_m/\eta^2).
 \tag{SW4}
$$
Indeed $F(-h)\le1-\eta$ while $F(2D_m/\eta)\ge1-\eta/2$ by domination by $U_0^m$. The logarithmic secant has slope at least $\eta/(2h+4D_m/\eta)$ if the first value is positive. Integrate the implied exponential bound on the lower tail. The case of zero first value follows immediately.

## Crossing, width and the random terminal

For the right-hand event in (SW2) put $y=j_m+\lceil L W\rceil$, and for the left use the negative sign, skipping $y<0$. Convexity from $j_m$ to the first point of cost above $2V$ on this side gives $a_m(y)\ge L V$. If the relevant event has probability $\eta>0$, combine it with the increasing event of a path from $y-j_m$ to $y$ of reward at least $-4V$. The latter has probability at least $1/2$, since its expected negative part is at most $e_m+D_m=A_m$. Harris's inequality gives probability at least $\eta/2$ for both. Here and below this product bound follows by conditioning one coordinate at a time on finite product spaces, or finite lists of independent real variables by the one-variable monotone covariance inequality, and then exhausting the endpoint sets. The paths intersect by the order of starts and ends, so
$$
 R_0^m(y)+U_{y-j_m}^m\ge -(z+4)V .
$$
Remove the event $U_{y-j_m}^m>4D_m/\eta$ of probability at most $\eta/4$. Apply (SW4) at the remaining probability $\eta/4$ to get $L\le C(z/\eta+1/\eta^2)$. This proves (SW2).

For an exposed label, take two displacements $l\le h$ each of cost at most $3A_m$. Compare the two candidate paths to the cocycle value from zero to $(l,m)$ after centering. They give lower bounds
$$
 R_0^m(l),\qquad R_0^m(h)+B((h,m),(l,m))+p(h-l).
$$
The centered cocycle has mean zero. Taking the larger bound, its mean is at least the mean of the positive part of the centered horizontal term minus the two expected negative parts of the ordinary rewards. The latter are at most $4 A_m$ each, while the former is at least $c\sqrt{h-l}$ by the axis lower moment. Thus $h-l\le C A_m^2$. For an arbitrary label use the first and last columns at cost at most $2A_m$ and approximate the label by exposed ones in a slightly larger compact interval. The two columns have cost at most $3A_m$ in the corresponding parameters along this approximation by continuity and $A_m\ge c$. Passing to the limit proves $w_m\le C A_m^2$ since the additive one is absorbed by $A_m\ge c$.

To prove $D_m^2 w_m\ge cm$ use the terminal test of [15, (AT29)](../15-all-lengths/proof.md) with an exponential component. Let $J$ be the maximizing terminal of $U_0^m$ and $\kappa_z$ the maximizing terminal of the same free rule from $z$ through the remaining rows. Its value uses only weights on later antidiagonals since every path includes $z$. For an integer set $E$ of finite cardinality let $V_z$ be the first exponential at $z$, of rate $a$, and set
$$
 Z=\sum_{0\le z_2<m,\ 0\le z_1+z_2<m}
       \mathbf1_{\{\kappa_z\in E\}}(a V_z-1).
$$
Conditional centering over each antidiagonal gives orthogonal terms and $E_{\rm prob} Z^2\le m\#E$, since for each row the sum of the marking probabilities over all its columns is $\#E$ by translation. For a finite interval $J_0$ let $F_0(x)=\int_{-\infty}^x\mathbf1_{J_0}(y)\,dy$. Then for $\pi$ the maximizing path from zero,
$$
 E_{\rm prob}[F_0(U_0^m)Z]
 =E_{\rm prob}\left[\mathbf1_{\{U_0^m\in J_0,\ J\in E\}}
       \sum_{z\in\pi,\ 0\le z_1+z_2<m} V_z\right].
$$
Indeed integrating in $V_z$ replaces the factor $aV_z-1$ by $V_z$ times differentiation of the test, with zero boundary term. The maximum as a function of $V_z$ is the maximum of a line of slope one and a constant, a missing alternative being allowed. Its derivative is the visit indicator almost everywhere. On a visit the optimal suffix gives $\kappa_z=J$. These observations justify the identity by conditioning, including unbounded column range since the maxima are finite almost surely. Outside probability $C e^{-cm}$ the sum is at least $cm$ on every path from zero. For instance apply the exponential Markov bound with a large negative parameter to each of the at most $2^m$ initial path words and then take the threshold constant small. Cauchy–Schwarz now bounds the event probability by $C |J_0|\sqrt{\#E/m}+Ce^{-cm}$. Choose $J_0=[-4D_m,4D_m]$ and $E$ the columns within $C w_m$ of $j_m$. By Markov and (SW2) the probability is at least $1/2$ for a fixed large $C$. The asserted bound follows, using $D_m\ge c$ for bounded $m$. Together with $w_m\le C A_m^2$ it gives $A_m\ge c m^{1/4}$.

## Connections at shorter heights

Here are the remaining details for transferring the connection argument of [19](../19-tilts/basic.md). We will also use the resulting estimates later. Concatenation and splitting give, for integers $k\ge1$,
$$
 A_{km}\le 2k A_m,\qquad
 w_{2m}(V')\le C_H w_m(V)\quad(V\ge A_m,\ A_{2m}\le V'\le HV).
 \tag{SW5}
$$
The first follows from concatenating fixed minimizing displacements for $e_{km}$ and ordinary maximizing paths for $D_{km}$, bounding the latter by twice the expected negative part. For the second take any column of mean cost at most $2V'$ at height $2m$. With probability at least $3/4$ its reward is above $-16 V'$ by the expected negative part bound. Split the path at first entrance in row $m$. The two parts are bounded above by ordinary maxima at opposite ends, the second after rotation by a half turn. Both ends of each part are counted. With probability at least $1/2$ both scores are at least $-C_H V$ by Markov on the two positive parts. By (SW2), with positive probability both displacements are within $C'_H w_m(V)$ of $j_m$. This bounds the whole set of possible columns as asserted.

For $r<m$ split a maximizing path for $R_0^m(j_m)$ at row $r$. The two ordinary maxima from opposite ends are independent. With probability bounded below the first is at most $-cD_r$ and the second nonpositive by the lower-tail argument. This forces $D_r\le C A_m$ by the expected negative part of $R_0^m(j_m)$. Applying this at $4m$ gives
$$
 \sup_{1\le r\le4m}D_r\le C A_m .
 \tag{SW6}
$$

Fix $m$ and abbreviate $A=A_m,w=w_m$. Let $z_s$ be an integer median of the maximizing displacement of $U_0^s$ for $1\le s<m$ and $z_0=0$. Set $c_r=j_m-z_{m-r}$ for $1\le r\le m$. For fixed $H,\eta>0$ we have
$$
 P\{\exists y:\ |y-c_r|>C(H,\eta)w,\ R_0^r(y)\ge-H A\}\le\eta .
 \tag{SW7}
$$
At $r=m$ this is (SW2). Otherwise select a qualifying $y$ on the right using only the first $r$ rows. Append the free optimum from there through $m-r$ independent rows. Given the earlier slab, with probability at least $1/4$ it moves at least $z_{m-r}$ at reward at least $-C A$, by (SW6). This gives an endpoint on the right in (SW2) at height $m$ and cost parameter $z=H+C$. For a left exit require displacement at most the median in the additional rows. Increasing the distance constant proves (SW7).

Take $k_r=z_r$ for $0<r<m$, $k_m=j_m$ and $k_0=0$. We claim
$$
 |k_r-c_r|\le Cw,\qquad a_r(k_r)\le C A\quad(1\le r\le m).
 \tag{SW8}
$$
For $r<m$ take $H$ large in (SW6) and use (SW7) to put the optimizing endpoint within $C_1 w$ of $c_r$, at reward at least $-HA$, with probability at least $7/8$. The median lies in this interval. On each side of $k_r$, including $k_r$, such a path exists with probability at least $1/4$. Use the right event and rotate the left event by a half turn about the midpoint of $(0,0)$ and $(k_r,r-1)$. Harris's inequality and crossing as in (SW2) give with probability at least $1/16$
$$
 R_0^r(k_r)+\max_{0\le i\le2 C_1w} U_i^r\ge-2 H A.
 \tag{SW9}
$$
Cover this range of starts by boundedly many intervals of at most $w$ consecutive integers. Prepend $m$ independent rows to one interval, from a fixed starting point so the displacement to each of its columns has cost at most $2A$. Select the maximizing start in that interval using the old rows. With conditional probability at least $1/2$ the connection scores at least $-6 A$. Hence the probability the interval maximum exceeds $(6+T)A$ is at most $2D_{m+r}/(TA)$. Use (SW6) to make the combined error below $1/32$. Then (SW4) gives the second assertion of (SW8). This proves $A_r\le C A_m$ and completes (SW1).

For $r+s\le m$ concatenate the displacements $k_r,k_s$. The resulting displacement has expected cost at most $C A$ and the expected negative part of its optimum is bounded by $C' A$ by (SW6). By (SW7) it lies within $Cw$ of $c_{r+s}$ when $r+s>0$. Thus $|k_r+k_s-k_{r+s}|\le C w$. Write $\nu=j_m/m$, $b_r=k_r-\nu r$. Since $b_0=b_m=0$, for $r,s<m$ with $r+s\ge m$ the same bound up to a factor two holds for $b_r+b_s-b_{r+s-m}$ by using $(r+s-m,m-s)$ and $(m-s,s)$. Average the modular identity over $s=0,\ldots,m-1$ to get $|b_r|\le C w$. For $m<r\le 2m$ take $k_r=j_m+k_{r-m}$. We have proved
$$
 |k_r-\nu r|\le C w,\qquad E |R_0^r(k_r)|\le C A
                       \quad(1\le r\le2m).
 \tag{SW10}
$$
Here the expected absolute reward is bounded by the cost plus twice the expected positive part. $\square$

