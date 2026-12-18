# The field and the limit theorem

Write $(i,\ell)$ in station and layer coordinates for $(i,\ell-i)\in\mathbb Z^2$. Let $L(a,b)$ be the maximum sum of weights on an up-right lattice path from $a$ to $b$, excluding the final vertex. An arrival sum instead excludes the initial vertex. Let $L_{\ell,k}(i,j)$ be the maximum arrival sum on paths from station $i$ at layer $\ell$ to station $j$ at layer $k$, with steps zero and one in the station coordinate. Put $f(v)=g(v,1-v)$ where $g(z)=\lim_n n^{-1}\mathbb E L(0,nz)$ on nonnegative lattice vectors, extended continuously and homogeneously to the quadrant, and $b(d)=\max_{0\le u\le 1}(f(u)-du)$. Fix $0<v<1$, let $d=f'(v)$ and $\lambda=-f''(v)$, and write $D$ for the variance rate along a layer. Use
$$
 \beta=(2D/\lambda^2)^{1/3},\qquad
 \alpha=(D^2/(2\lambda))^{1/3},\qquad
 M_N\left(\frac\ell N,\frac{i-v\ell}{\beta N^{2/3}},
          \frac kN,\frac{j-vk}{\beta N^{2/3}}\right)
 =\frac{L_{\ell,k}(i,j)-d(j-i)-b(d)(k-\ell)}{\alpha N^{1/3}}\,.
$$
As in the released LPP text, Theorem 1.1, use this value only for $k>\ell$ and $0\le j-i\le k-\ell$, give the other grid points value zero, and interpolate multilinearly in the four indices.

**Theorem, conditional on the lattice arguments and the identification below.** Suppose the weights are independent with common distribution function $F$, support $[0,1]$, and continuous log-concave $F$. Then $f\in C^2(0,1)$ and on each compact interior interval $f''$ is Hölder of some positive order and $-f''$ is bounded below by a positive constant. For each fixed $v\in(0,1)$, on one event of probability one, for all lattice points $a,b$ and all lattice sequences $|z_n|_1\to\infty$ with $z_n/|z_n|_1\to(v,1-v)$, the limit
$$
 B^v(a,b)=\lim_n[L(a,z_n)-L(b,z_n)]
$$
of differences of departure sums exists and is independent of the sequence. The rate $D=\lim_m m^{-1}\operatorname{Var} B^v(0,(m,-m))$ satisfies $d^2<D<\infty$. In the topology of locally uniform convergence on $s<t$, the fields $M_N$ converge in law to $(s,x,t,y)\mapsto\mathcal L(x,s;y,t)$ in the Brownian last-passage normalization in the identification theorem below. For $v=1/2$ the limit law of $[L_{0,2n}(0,n)-2nf(1/2)]/[\alpha(2n)^{1/3}]$ is GUE Tracy–Widom in the GUE convention specified below.


**Distribution.** On the interior of its support the logarithm of $F$ is strictly increasing by concavity and locally Lipschitz. Continuity at the endpoints gives absolute continuity of the distribution. The only use of its density in the strict inequality below is a restriction to a set of arbitrarily high probability on which the density is bounded. For example on $(0,1]$ the function $F(x)=1/(1-\log x)$ satisfies the hypotheses after extension by zero and one. The second derivative of its logarithm is $\log x/[x^2(1-\log x)^2]\leq0$ and the derivative drops at one. Substituting $x=e^{-s}$ shows that the density $1/[x(1-\log x)^2]$ belongs to no $L^{1+\eta}$ for $\eta>0$.

**Proof plan.** We translate a profile through one layer and estimate how much the position of a maximizing path can change the answer. A stationary input supplies one scale. Two-site measures estimate the effect of separating two observations. Their mass fixes the Brownian variance. The response to a Brownian drift gives the curvature of the shape and the exponents. Finally we identify the transition laws and their joint law.

**Numbering.** The labels with letters belong to this proof. Decimal labels refer to the corresponding statements of the released LPP manuscript at da25e8f. We give the corresponding estimates in the units of this text. The subdivisions within each argument have local numbering. Coefficients denoted by $c,C$ may change between displays and are uniform on fixed compact intervals of slopes.

# Translating through one update

Let $m_a(h)$ change the entries of a height profile $h$ from $h_r$ to $h_{r+1}+a$ in increasing order of $r\in\mathbb Z$. Each segment has its indicated orientation, including a decrease. At a fixed edge, all earlier entries have changed and all later ones are unchanged. For a map $Q$ of further updates and a test $T$ invariant under addition of constants, use
$$
 M^a_j(h,Q,T):=\mathbb E\int_{m_a(h)}T(Q)\,dQ_j .
$$
In a finite cone this is a finite sum. The horizontal row below uses a convergent sum on a half-line.

**Results.** For i.i.d. weights $0\le\omega\le1$, the finite affine launch estimate (LC2) in [the layer argument](02-layers.md) is proved here for every $p>\mathbb E\omega$. For the stationary layer recursion the conclusions (4.7)–(4.9) of [Proposition 4.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L210-L224) are conditional only on the stationary means, independence, moments and second difference estimate in §4 below. One may use $\gamma_4=1/8$. The constants are uniform on compact slope intervals and for $a$ in each bounded subinterval of $[0,\infty)$.

The ordered paths and the correction on a horizontal row come from [Lemma 3.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec03.tex#L107-L175). The two-site modification and the triangle are those of [§4.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L178-L300). A single exchange of two weights gives both signs. For the term at large age we condition on the intervening layers. The mean change of the height given these layers is exact.

## 1. A comparison of two graphs

**Exchange formula, proved.** For two independent bounded nonnegative variables $w,U$ of the same law put $S(t)=\mathbb P(w>t)$. Choose $e\in\{0,1\}$ and set $R=e(w+U)$. In two coordinates $(u,v)$ use the oriented polygonal paths
$$
\begin{aligned}
 G&:\quad (0,w)\longrightarrow(w,w)\longrightarrow(w,R),\\
 G'&:\quad (0,U)\longrightarrow(w,U+ew)\longrightarrow(w,R).
\end{aligned}
$$
Let $Q$ be a finite vector of continuous piecewise affine functions on the containing rectangle, with finitely many pieces, independent of $w,U$. Let $T$ be continuously differentiable with bounded first derivatives. Write
$$
 \Omega=T(Q)\,dQ_j,\qquad
 C(u,v)=\sum_l\partial_lT(Q)\det\frac{\partial(Q_l,Q_j)}{\partial(u,v)}.
$$
Conditional on $Q$,
$$
 \mathbb E\left[\int_G\Omega-\int_{G'}\Omega\right]
 =\int_0^\infty\!\int_0^\infty
 \big[S(u)S(v-eu)-S(\max(u,v))\big]C(u,v)\,dv\,du .
 \tag{TR1}
$$
The integrand is taken as zero outside a rectangle containing the paths and the regions between them.

Indeed, close the difference by going from $(0,U)$ to $(0,w)$. This last integral has mean zero by exchangeability. The positively oriented boundary traverses the lower graph to the right. Thus the signed integral is $\int_0^w\int_w^{U+eu} C(u,v)\,dv\,du$, also when the graphs cross. Apply Green's formula separately on each polygon, cutting at the crossing and all changes of affine formulas. Internal edges cancel since the restrictions of $T(Q)$ and the tangential derivatives of $Q_j$ agree. Taking expectations gives (TR1) by independence. Endpoints of the random intervals have zero area even for laws with atoms.

~~~
      e = 0                               e = 1
  v                                   v
  U +----------+                  w+U             +
    |          |                                / |
  w +----------+                      w +-----/---+
    |          |                        |   /     |
  0 +----------+ u                    U + /       |
    0          w                        0         w   u
~~~

The two graphs in (TR1) are drawn with $U>w$ on the left and $U<w$ on the right. The vertical sides close the difference of the paths.

For $e=0$ and distribution function $F$ the coefficient is $-K_F(u,v)$, where $K_F(u,v)=F(\min(u,v))(1-F(\max(u,v)))$. For $e=1$ it vanishes at $v<u$ and equals $S(u)S(v-u)-S(v)$ at $v\ge u$. This is nonnegative for $1\le w\le2$. If both arguments of the product are at least one then $S(v)=0$, and otherwise one factor is one.

**Order, proved.** In the two uses below, every output is a maximum of three offers, a constant and translates of $u$ and $v$, with absent offers allowed. The first variable enters at origins strictly left of those of the second. Paths joining two horizontal rows or two time layers in reversed order meet, since their left-to-right order cannot change without a common site. Exchanging tails gives two new maximizers since neither can improve. Thus a pair of outputs $l<j$ cannot choose the second variable and the first variable respectively at a differentiability point. Their determinant is one if they choose the first and second variables respectively, and zero otherwise. For $l>j$ the signs reverse. Ties within a class do not affect the determinant. Between classes the exceptional lines have zero area.

## 2. A horizontal row

**Launch bound, proved.** Let $p>\mathbb E\omega$, $P=p+1$, $h^{[0]}_i=Pi$ and $h^{[t+1]}=\Psi_W h^{[t]}$ with an independent row of weights $W_i=1+\omega_i$ at each step, where
$$
 y_i=(\Psi_W h)_i=\max_{l\le i}\Big(h_l+\sum_{r=l}^iW_r\Big)=W_i+\max(h_i,y_{i-1}).
$$
For every integer $t\ge0$, $k\ge1$ and $|\theta|\le1/2$,
$$
 \mathbb E e^{\theta(h^{[t]}_k-h^{[t]}_0-Pk)/P}
 \le (e^{-\theta}/(1-\theta))^k\le e^{2k\theta^2}.
 \tag{TR2}
$$
Subtracting $i+t$ at site $i$ on row $t$ restores the unshifted affine launch. Spatial stationarity and replacing $\theta$ by $-\theta$ give (LC2).

**Finiteness, proved.** At fixed depth $t$ and displacement $L$ there are at most $\binom{L+t}t$ paths, each collecting $L+t$ independent terms. Since $P>\mathbb EW_i$, Hoeffding's bound gives probability at most $C_t e^{-c_t(L+z)}$ that some such score exceeds $Pi+z$ at site $i$, for $z\ge0$. The constants depend also on $p$ and the law. Thus all maxima are attained and the excesses over $Pi$ are stationary in $i$, nonnegative and have exponential tails. The rows are increasing. For fixed finitely many outputs after finitely many future rows, only finitely many origins matter simultaneously on $m_0(h^{[t]})$. Indeed the final profile has the law of $h^{[t]}+P$ independently of future rows. At this profile scores through remote origins tend to $-\infty$ by the same summable estimate with each fixed integer threshold applied at the total depth. The initial profile gives a finite lower trial. Each output increases, with expected total change $P$ by the endpoint laws.

**One update, proved.** Let $Q$ apply $s\ge0$ more independent rows and let $T(h)=\phi(h_j-h_i)$ for $i<j$ and bounded nondecreasing $C^1$ function $\phi$ with bounded derivative. For $h=h^{[t]}$ and $y=\Psi_W h$,
$$
 M^0_j(y,Q,T)\le M^0_j(h,Q\circ\Psi_W,T).
 \tag{TR3}
$$
Subtract $\sup\phi$ from $\phi$. This leaves (TR3) unchanged since both expected total changes are $P$. Fix edge $r\le j$. Write $c=y_r$, $H=h_{r+1}$, $b=\max(c,H)$ and $w=W_{r+1}$. Add an independent copy $U$. In the input to $Q$ put $y_{l+1}$ at $l<r$, variables $x,z$ at $r,r+1$, and propagate to the right by the row recursion from $z$ with the original $h_l,W_l$. This map is independent of $w,U$. On compact $(x,z)$ rectangles each tested output is a finite maximum since the origins to the left are fixed and a vertical trial has a uniform lower bound.

The edge of $m_0(y)$ is $c\le x\le b+w$ at $z=b+w$. For the image of the edge of $m_0(h)$ use the first row $W_{l+1},U,W_l$ on $l<r,l=r,l>r$ respectively. It has the required product law separately at each edge. Since $c\ge h_r$, that image traces
$$
 c+U\le x\le b+U,\qquad z=\max(H,x)+w .
$$

Prepend to the image the same graph from $c$ to $c+U$. Append to the direct edge the next such correction, which raises $z$ from $b+w$ by $U$ with $x=b+w$. The appended and prepended corrections coincide in the full profile at successive edges. Exchange $U,w$ on the extended image. Its graph now goes from $c$ to $b+w$ at $z=\max(H,x)+U$. On $[c,b]$ the direct and image integrals have equal expectations. With $x=b+u,z=b+v$, the remaining paths are exactly $G,G'$ with $e=1$. The determinant rule applies because $x$ enters only at $r$ and $z$ at sites $r+1$ and farther right. Thus $C=-\phi'\det\partial(Q_i,Q_j)/\partial(u,v)\le0$. The sign in (TR1) proves the comparison for the extended edges.

Sum from $r=-N$ to $j$. The last appended edge does not change $Q_j$. The first prepended edge, on the right of (TR3), only increases $Q_j$ and therefore has nonpositive integral since $\phi\le0$. Drop it and take $N\to\infty$ by the integrable variations.

**The exponential test, proved.** Iterate (TR3) back to the affine input. Each intermediate profile on its translation differs from the affine input by a nonincreasing sequence. Interpolating linearly to this profile, the derivative of $Q_j-Q_i$ is nonpositive by ordered maximizing origins. Only finitely many origins are used on this interpolation, since the change is bounded by $P$. The total increase of $Q_j$ on the translation is $P$. Thus, for $h=h^{[t]}$,
$$
 M^0_j(h,\mathrm{Id},T)\le P\mathbb E T(h).
$$
This holds for continuous bounded nondecreasing $\phi$ by convolution. Let $f_M$ equal $e^{\theta x/P}$ on $[0,\infty)$, replacing the part above $M>0$ by the tangent line at $M$ if $\theta>0$. Extend to $x<0$ by the tangent at zero. Apply the inequality with $i=-1,j\ge0$ and $\phi=f_M'$. Site $-1$ has moved to $h_0$ when site $j$ moves. Writing $X_j=h_j-h_0$, stationarity gives
$$
 \mathbb E[f_M(X_{j+1})-P f_M'(X_{j+1})]\le\mathbb E f_M(X_j).
$$
On $x\ge0$ one has $f_M(x)-P f_M'(x)\ge(1-\theta)f_M(x)$, also on the linear part since $\theta f_M'(M)\ge0$. Iterate from $X_0=0$ and take $M\to\infty$ by monotone convergence. The power series of $-\log(1-\theta)$ gives the second inequality in (TR2).

# Time layers from the first stationary estimate

Write $[i,t]=(i,t-i)$, and use steps zero and one in the station $i$. Assume the independent weights have a continuous log-concave distribution function $F$ with support $[0,1]$. Let $L_{s,t}(i,j)$ maximize the sum on arrival, counting layers $(s,t]$. Write $f(v)=g(v,1-v)$ for the homogeneous mean shape, $b(d)=\max_{[0,1]}(f(v)-dv)$, $p=d+b(d)$ and $\psi_d(v)=b(d)+dv-f(v)$. A **contact** is a zero of $\psi_d$. At fixed $d$ use
$$
 K_{s,t}(i,j)=L_{s,t}(i,j)-d(j-i)-b(d)(t-s),\qquad K_h(y)=K_{0,h}(0,y).
$$
The empty score is zero and an impossible score is $-\infty$. The centered score of an individual path is $R(\pi)$. Set $a_h(y)=-\mathbb E K_h(y)$ and choose $c_h$ leftmost minimizing $\mathbb E K_h(y)^-$ over $0\le y\le h$. For integers $T\ge1$ use
$$
 A_T=1+\max_{0\le h\le T}\mathbb E K_h(c_h)^-,\qquad
 I_T=\{0\le y\le T:a_T(y)\le MA_T\},\qquad W_T=\# I_T
$$
with integer displacements and one sufficiently large fixed $M$.

## Estimates proved from the launch and insertion estimates

Assume the finite affine launch moment estimate in the proof of released [Lemma 3.1, line 191](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec03.tex#L191) and the insertion inequality [C24, eq:insertion-variance](../../../unified/kpz-unified-short.tex#L3874-L4129) under its stated hypotheses. Uniformly for $d$ in each compact interval there exist $c,C>0$ and $0<\kappa<1/4$ such that for all integers $1\le h\le T$,
$$
 A_T^2\asymp W_T,\qquad W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{LC1}
$$
The function $f$ is locally $C^{1,1/2}$ in $(0,1)$. Every $d$ has a unique contact $v(d)$, locally Hölder with exponent $\kappa$. At each fixed $d$, almost surely the departure Busemann limits exist simultaneously for every lattice pair and every sequence tending in direction to this contact. The fields have the means, recovery and moment bounds of released Proposition 4.1. The layer kernels satisfy Proposition 7.1, (7.8) and (11.9)–(11.10) with these scales.

All constants may depend on the law and on a fixed larger compact interval. We use the following proof of marginalization for log-concave functions. Integrate one variable at a time. For two positive finite slices with integrals $A,B$, let $x(p),y(p)$ be their quantiles after normalization. At fraction $t\in(0,1)$ integrate the intermediate slice along $(1-t)x(p)+ty(p)$ for $0<p<1$. Its value is at least $(A/x'(p))^{1-t}(B/y'(p))^t$ almost everywhere, and the derivative of the argument is at least $x'(p)^{1-t}y'(p)^t$. The change of variables on closed interior probability intervals and exhaustion give the bound $A^{1-t}B^t$. The quantiles there are absolutely continuous since positive log-concave densities are continuous in the interiors of their interval supports. Zero integrals need no argument. The conditional conclusions involve no stationary Brownian estimate, translation identity for the stationary limit, or log-loss variance estimate. The launch inequality (TR2) and the insertion inequality (INS1) are proved in this note. The remaining uses of the release below refer to applications or to arguments supplied here.

The proof takes a stopping argument on time intervals and the fixed-endpoint low event from the [common polymer proof](../../../unified/kpz-unified-short.tex#L11429-L11455). One low event suffices both before and after insertion. Before insertion we apply it only at a maximum of $A_T^2/W_T$ over shorter times. After insertion it holds at every time, and the [projection and two tangents](01-scales.md) give both exponents. Comparing stationary paths to one preferred geodesic removes the preliminary bound on the mean cost of displaced endpoints.

## 1. Stationary differences before shape regularity

**Shape, proved.** Superadditivity along multiples gives the homogeneous concave rational shape and bounds every point mean by its shape. On the simplex it lies between $m_0=\mathbb E\omega$ and one. It is continuous in the interior by concavity, and at the endpoints by the upper bound $m_0+\sqrt{[-v\log v-(1-v)\log(1-v)]/2}$ from the binomial count and Hoeffding's exponential estimate. The two boundary paths to $(n,1)$ give independent sums of $n$ weights after the common endpoint is removed. Their expected absolute difference is at least $c\sqrt n$ for large $n$ by the central limit theorem. Thus $g(n,1)\ge(n+1)m_0+c\sqrt n$ and likewise at $(1,n)$. Both $p,b(d)$ exceed $m_0$ by a uniform margin on compact label intervals and all contacts stay in a compact interior interval. Also $b(d)=\sup_{z\ge0}(g(z,1)-pz)$ by homogeneity. Resampling one counted layer changes a passage value by at most one. Bounded differences and summability give almost sure shape convergence on all rational rays from every site. Rounding the two nonnegative displacement coordinates up and down to multiples of $\lfloor n/K\rfloor$ for length $n$ sandwiches values by monotonicity between finitely many rays at fixed $K$. Letting $K$ increase proves uniform convergence on the simplex, also in mean by boundedness.

**From one spatial estimate to every displacement, proved given the launch estimate.** The only use of a horizontal cut is the following construction. In the same coordinates start with $H_i(i)=p i$ and iterate
$$
 H_i(t)=\omega_{[i,t]}+\max\{H_i(t-1),H_{i-1}(t-1)\}\qquad(t-i>0).
$$
Equivalently take the maximum over starts $[j,j]$ below the target with first step vertical. At each fixed depth $r=t-i$ the maximum exists, since for horizontal displacement $l$ the polynomial path count at fixed $r$ and the gap $p-m_0>0$ give summable probabilities of beating the vertical trial as $l\to\infty$. This is the unshifted affine launch of Lemma 3.1. Its imported estimate for
$B_l=H_{i-l}(t-l)-H_i(t)+pl$ is
$$
 \mathbb E e^{\theta B_l/(p+1)}\le e^{2l\theta^2}\qquad (l\ge1,\ |\theta|\le1/2)
 \tag{LC2}
$$
at every depth. The subtraction of the deterministic shift in the release leaves this centered difference unchanged.

Fix a vertical displacement $k\ge1$, and by horizontal translation take the starting station zero. At depth $r\ge1$ we have
$$
 H_0(r+k)-H_0(r)=
 \max_{l\ge0}\{B_l+L_{r-l,r+k}(-l,0)-pl\}.
$$
Here both cuts have depth at least one, so horizontal steps at the lower depth may be allowed by the recursion. Take $B_l$ here at $(i,t)=(0,r)$, with $B_0=0$. For $l>Dk$ with $D$ sufficiently large, the path count $\binom{k+l}k\le \exp(\epsilon l)$ with $\epsilon$ arbitrarily small as $D$ increases. For $a=(p-m_0)/4$, Hoeffding and this count give $\mathbb P(L_{r-l,r+k}(-l,0)-pl>-al)\le Ce^{-cl}$. The same bound holds for $\mathbb P(B_l>al)$ by (LC2). Each full summand is at most $k+l$ since heights increase along horizontal steps. The trial $l=0$ is nonnegative. The truncation to $l\le Dk$ therefore costs at most $Cu$ in $L^u$, $u\ge1$, by summing the resulting exponential tail.

Replace the input on this truncated interval by its affine mean difference. By (LC2) a horizontal centered difference of length $l$ has norm at most $Cu\sqrt l$. The same holds for the maximum up to $l$, by embedding in a dyadic interval of length below $2l$ and summing the norms of the largest increments at subdivision depth $j$, at most $Cu\sqrt l\,2^{-j(1/2-1/u)}$ for $u\ge4$. Use order four below four. Thus the replacement costs $Cu\sqrt k$. The new maximum has centered norm at most $C\sqrt{uk}$ by bounded differences in at most $(D+1)k+1$ independent time layers. Its mean $m_k$ is independent of $r$, and $m_k/k\to b(d)$ by uniform shape convergence and the support formula above, taking $D$ large enough to contain all maximizing ratios. Consequently
$$
 \|H_0(r+k)-H_0(r)-m_k\|_u\le Cu\sqrt k .
$$

Translate the depth origin to an independent uniform depth among $1,\ldots,N$, extend by the affine launch at negative depths, pin at the new origin and take a joint subsequential weak limit with the array. Tightness follows by the bounds for unit increments in the countable product. Horizontal stationarity and telescoping of depth averages give joint translation invariance of differences. The recursion passes by continuity. For each fixed pair the moment bounds pass by truncation. When a site would be at depth less than one before shifting, omit those finitely many translates, of total mass tending to zero. The horizontal mean is $p$ by uniform integrability. If the vertical mean is $b_*$, then $|kb_*-m_k|\le C\sqrt k$ for every $k$, hence $b_*=b(d)$. Each layer of differences is independent of strictly later weights by the finite construction and passage to the limit on finite sets. Splitting a same-layer displacement into one horizontal and one reversed vertical displacement, and repeating the dyadic estimate, gives
$$
 \left\|\max_{|i|\le l}|H_i(t)-H_0(t)-di|\right\|_u\le Cu\sqrt l .
 \tag{LC3}
$$
These estimates also give sublinear error about the plane simultaneously over every backward cone at every lattice site by a union bound and summability. Reversing both axes gives an additive departure field $C(x,y)=H(-x)-H(-y)$ in the reversed weights, where $H([i,t])=H_i(t)$. Its increments dominate departure sums, with equality along paths taking recovering edges. Shape convergence forces every accumulation direction of every such path to be a contact.

## 2. A bound uniform over all time intervals

**Elementary bounds, proved.** Let $U_h(i)$ and $V_h(j)$ denote the maxima of $K$ from a fixed start and to a fixed terminal respectively, with the opposite end free. Both means are nonpositive. Indeed concatenate independent slabs moving to the maximizing endpoint of the last slab, forward for $U$ and backward for $V$. The mean free maximum is superadditive and has rate zero by uniform shape convergence, using a half-turn for $V$ with endpoint error at most one. Hence for every $h\le T$ the positive parts have means at most $A=A_T$ by testing $c_h$. Concatenation of prescribed displacements gives $A_{T+S}\le A_T+A_S$. Switching paths whose endpoint orders are reversed proves increasing differences of the kernel. With starts $0,1$ and ends $y,y+1$, expectation proves convexity of $a_h$. Write **preferred displacement** for $c_h$ and **preferred path** for a maximizing path at that displacement. Hence $I_T$ is an interval.

Each feasible $K_h(y)$ for $h>0$ has a continuous log-concave distribution function. Indeed write each weight as $F^{-1}(e^z)$ in independent variables of density $e^z$ on the negative half-line. The inverse is increasing convex. The epigraph of the maximum is convex, so Prékopa applies, and the common terminal weight excludes atoms. For $X=K_h(y)$ with $\mathbb EX^+\le A$, $u\ge0$ and $\mathbb P(X\ge-u)\ge r>0$, the log distribution function has secant slope from $-u$ to $2A/r$ at least $r/(2u+4A/r)$ if finite. Integrating towards the left gives
$$
 \mathbb EX^-\le C(u/r+A/r^2).
 \tag{LC4}
$$
In particular if $\mathbb E|X|\le B$ then $\mathbb P(X<-zB)\le Ce^{-cz}$ by taking $u=2B$, $A=B$, $r=1/2$.

Write $W=W_T$ and $q=c_T/T$. Sums of at most three preferred displacements of combined duration $T$ belong to $I_T$, since their negative costs add to at most $3A$. Comparing two sums with a common remainder gives $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. On residues modulo $T$, $c_r-qr$ is additive to error $2W$ since a wrap splits at $T$. Averaging over the second residue gives $|c_r-qr|\le2W$.

**Path bound, proved.** In a deterministic interval of $T$ steps and a deterministic interval of width $W$ in $i-qt$, with $\operatorname{diam}_q$ denoting diameter in this coordinate,
$$
 \mathbb P\left(\sup_\pi\{R(\pi)/A+c\,\operatorname{diam}_q(\pi)/W\}>z\right)
 \le Ce^{-cz}\quad(z\ge1),
 \tag{LC5}
$$
where the supremum runs over all segments in the time interval having either endpoint in the spatial interval.

For $W$ consecutive starts on the first cut the probability of some $U_T(i)>zA$ is at most $8/z$ for $z\ge8(M+1)$. Prepend a slab of length $T$ from a fixed start whose translate of $I_T$ covers these starts. Conditional on the best start the incoming score has negative part of mean at most $(M+1)A$. Markov's inequality gives probability at least $1/2$ to lose at most $2(M+1)A$, and $\mathbb EU_{2T}^+\le2A$.

Fix a cell of width $DW$ in $i-qt$ and write $H=\epsilon DM$, with $D$ a large integer. Test for a segment starting in this cell at some time with either score at least $HA$, or absolute moving displacement at least $DW$ and score at least $-HA$. We claim that its probability can be made at most $10^{-12}$ by fixing $\epsilon$ small, then $D$ large, then $M$ large.

Stop at the earliest end of such a segment and append the preferred displacement for the remaining duration. This loses at most $2A$ with conditional probability at least $1/2$ and changes the moving displacement by at most $2W$. For this relaxed test ending at the last cut, stop backward at the latest possible start and prepend the preferred displacement for the missing duration. The layers up to and including the selected start are fresh by the arrival convention. Thus at a factor four in probability it suffices to test full paths, enlarging the starting cell by $2W$ on either side and relaxing both thresholds by $4A$ and $4W$.

The probability of some free score exceeding $HA/2$ there is at most $CD/H$ once $\epsilon D$ is large. In the right displacement test round the start $i$ up to a grid point $i'$ of mesh $\lfloor DW/8\rfloor$. All the boundedly many preferred grid scores are at least $-HA$ except with probability $C/H$. A terminal $j$ in this test satisfies $j\ge i'+c_T+DW/2$. Switch with the preferred path from $i'$ and subtract the free bound from $i$. This gives $K_{0,T}(i',j)\ge-4HA$.

For each grid start put $y=c_T+\lfloor DW/2\rfloor$, discarding $y>T$. Let $r$ be the probability of a score at least $-4HA$ from $i'$ to some end at or beyond $i'+y$. The preferred path ending at $i'+y$ scores at least $-2A$ with probability at least $1/2$. Association of increasing events gives intersection probability at least $r/2$. For $r>0$ exclude a free score above $4A/r$ from this second start, costing probability at most $r/4$. Switching now gives $\mathbb P(K_T(y)\ge-(4H+2+4/r)A)\ge r/4$. By (LC4), $a_T(y)\le C(H/r+1/r^2)A$. Convexity from $c_T$ through the first index outside $I_T$ gives $a_T(y)\ge cDMA$. Hence $r\le C(\epsilon+(DM)^{-1/2})$. The same estimate holds for left displacement by rounding down and using $c_T-\lfloor DW/2\rfloor$. This proves the claim with absolute comparison constants. Require also that $H$ exceed the absolute centered step bound.

Cut a path whenever its score since the last cut first reaches $HA$ or its absolute moving displacement first reaches $DW$. A completed piece scores at most $2HA$, and scores below $-HA$ unless it realizes the preceding test. The final incomplete piece scores at most $HA$. For $l$ completed pieces there are at most $2\cdot5^l$ lists of their starting cells, using a partition into cells of width $DW$. For a fixed list the probability of $m$ specified tests in order with disjoint counted layers is at most $10^{-12m}$. Stop at the earliest end of the first possible test in its specified cell. Subsequent tests must still be possible afterwards, and each uses fresh layers in a subinterval of the original interval. Iteration gives the bound.

Thus the event that at least $l/4$ tests succeed for some path costs at most $2\cdot10^l10^{-3l}$. Otherwise its score is at most $(1-l/4)HA$. Its diameter is at most $2(l+1)(DW+1)$. Taking $c\le H/[16(D+1)]$ makes the expression in (LC5) at most $2H$ off this event and at most $4H(l+1)$ on it. Summing proves the estimate from a starting window. A half-turn exchanges the two ends, changing the score by at most one, and proves the terminal estimate.

**Change to the true velocity, proved.** Write $\ell_d(s)=|\{x\in[0,1]:\psi_d(x)\le s\}|$. Then
$$
 |Tx-c_T|\le CW(1+T\psi_d(x)/A),\qquad W\asymp T\ell_d(A/T).
 \tag{LC6}
$$
At times $rT$ partition stations into cells of width $W$ translated by $rc_T$. For the maximum score $Y_{ij}$ between cells $i,j$ of consecutive cuts, (LC5) gives $\mathbb E e^{\theta Y_{ij}/A}\le C e^{-2\delta|i-j|}$ for small fixed $\theta,\delta>0$. Over $m$ independent slabs sum the products over cell sequences starting in the cell of zero and ending in the cell of $y$. Keeping half the decay for the net displacement and summing the rest gives
$\mathbb E e^{\theta K_{mT}(y)/A}\le C^m e^{-\delta|y-mc_T|/W}$ after adjusting $C$. Jensen with $y=\lfloor mTx\rfloor$ and the mean shape limit prove the displacement bound. This gives $T\ell_d(A/T)\le CW$. Conversely $a_T(y)\ge T\psi_d(y/T)$ and convexity gives $\ell_d(Ms)\le M\ell_d(s)$ by dilation towards a contact. The extra lattice unit is absorbed by $T\ell_d(A/T)\ge c$ from $A\ge1$ and local Lipschitz continuity near contacts. Since $|vT-c_T|\le CW$ for every contact $v$, (LC5) holds also in $i-vt$ by a bounded cover and a bounded change of normalized diameter.

## 3. The low event and both scale inequalities

**Low connections, proved.** Fix $a>0$. Suppose $A=A_T$ is large and
$$
 W_h/W_T\ge a(A_h/A_T)^2\qquad(1\le h\le T).
 \tag{LC7}
$$
There is a deterministic $b_T\in[1,T]$ such that on every time interval of $b_T$ steps and for each prescribed pair of station intervals of lengths at most $RW_T$, $R\ge1$, all connections between them score at most $-A/8$ with probability at least $\exp(-C_a(1+R)^2)$.

Let $t$ attain the maximum defining $A_T$. Every feasible $K_t(y)$ has negative part of mean at least $A-1$, positive part of mean at most $A$, and probability at least $1/16$ of being below $-A/4$ for $A\ge2$. Indeed zero probability already contradicts the mean bound. If the last probability were positive and smaller, the secant to $2A$ of its log distribution function would have slope at least $\log(8)/(9A/4)$. Integration gives mean negative part at most $A/4+9A/(64\log 8)<A/2$.

Choose the first integer $u$ with $A_u\ge\epsilon A$. By subadditivity $A_u\le2\epsilon A$ for large $A$ and $t>4u$ for $\epsilon<1/8$, since otherwise $A\le4A_u$. On the middle $b_T=t-2u$ steps select the best connection between two intervals of $W_u$ sites. Fix the outer endpoints so that displacements to and from these intervals belong to $I_u$. The conditional mean loss attaching both ends is at most $2(M+1)A_u$. Choose $\epsilon$ with $32(M+1)\epsilon<1/32$. For a feasible middle connection the outer endpoints communicate. If the best score exceeds $-A/8$ then the full score exceeds $-A/4$ unless the loss exceeds $A/8$, which has probability below $1/32$ by Markov. This gives probability at least $1/32$ for the asserted upper bound on the middle scores, including the case of no connection. Cover the two windows using $W_u\ge a\epsilon^2 W_T$ and intersect the decreasing events by positive association.

~~~
       fixed terminal                  translated terminal
              *                               *
             / \                             / \
            [---]   upper interval           /   \
            |   |   middle layers           |   |
            [---]   lower interval          |   |
             \ /
              *
          fixed start
~~~

The first diagram shows the two attachments used to test the best middle connection. The second indicates a disjoint tube for a translate of the terminal in the argument below.

**Upper bound on $A$, proved given (LC2).** Suppose $A_T^2/W_T$ is unbounded. At each selected slope replace $T$ by a maximizing index up to $T$ for this ratio. Then (LC7) holds with $a=1$ and along the sequence $\sqrt W=o(A)$. On an interval of $h=b_T$ layers let $V=V_h(j)$ for a fixed terminal $j$. Let $J$ be the stationary value pinned at $i_0=j-c_h$,
$$
 J=H_j(h)-H_{i_0}(0)-dc_h-hb(d)
 =\max_i\{K_{0,h}(i,j)+Z_i-Z_{i_0}\},\qquad
 Z_i=H_i(0)-H_0(0)-di .
$$
Use $h$ layers of the $T$-interval and the line of speed $q=c_T/T$ through $j$. The preferred trial has exponential lower tail in units $A$ by (LC4). By (LC3), for each fixed $\delta>0$,
$$
 \mathbb P\left(\sup_i\left\{|Z_i-Z_{i_0}|/A-\delta |i-i_0|/W\right\}>z\right)
 \le C_\delta e^{-c_\delta\sqrt z},\qquad z\ge1 .
$$
Indeed on doubled shells of radii $lW$ the tail is bounded by $C e^{-c(z+\delta l)/\sqrt l}$ for $l=1,2,4,\ldots$, with $C e^{-cz}$ in the center, since $\sqrt W\le A$. Taking $\delta$ smaller than half the diameter coefficient of (LC5) and using $|qh-c_h|\le2W$ gives $\|J\|_2+\|V\|_2\le CA$. All maximizing paths stay in the tube of radius $LW$ about the line except with probability $Ce^{-c\sqrt L}$, and $Ce^{-cL}$ for $V$ alone.

By the low connection estimate at a sufficiently large fixed $R$ all paths to $j$ starting within $RW/2$ of this line score at most $-A/8$ with probability bounded below. Paths starting farther away obey this bound with probability at least $1/2$ by (LC5). Both events decrease, so $\mathbb P(V\le-A/8)\ge c_0>0$.

On the localization event the two maxima differ by at most the profile oscillation over radius $(L+2)W$, of mean $O_L(\sqrt W)$. Cauchy–Schwarz on its complement, then taking the sequence limit before $L\to\infty$, gives $\mathbb E|V-J|=o(A)$. Since $\mathbb EJ=0$ and $\mathbb EV^-\ge c_0 A/8$, the second moment bound gives $\mathbb P(V>0)\ge c_1>0$ eventually. Translate the terminal by $\lceil 3LW\rceil+1$. The two values restricted to their tubes are independent copies and each agrees with the corresponding free value except with probability $Ce^{-cL}$. Choose $L$ large enough so the unrestricted values differ by at least $A/8$ with probability at least $c_0 c_1/4$. But the two stationary values differ in first norm by $O_L(\sqrt W)$ by (LC3) on the two cuts. This contradicts the approximation to $V$.

**Width and shape, proved given (LC2).** In fact $T\le CA^2W$. For $V=V_T(0)$ the preferred trial and (LC5) give $\|V\|_2\le CA$ and confine its maximizing path to a deterministic tube of radius $CW$ with probability at least $3/4$. Let $S$ sum the centered weights in the tube. Choose $\delta>0$ so $4\mathbb P(\omega>1-2\delta)^{1/2}<1$. With exponentially small failure every path to the terminal has at least $T/2$ counted sites of weight at most $1-2\delta$, by the union bound over $2^T$ paths and $2^T$ subsets. In the two-copy formula for covariance with a site weight, the product of differences is nonnegative and at least $\delta^2$ if this low site is visited by the actual optimum and the fresh draw exceeds $1-\delta$. Summing gives $cT\le\operatorname{Cov}(V,S)\le CA\sqrt{TW}$ for large $T$.

Hence $W\ge c\sqrt T$ and $W^3\ge cTA^2$ by the upper bound on $A$. With $s_T=A_T/T$ we have $\ell_d(s_T)\ge c s_T^{2/3}$ by (LC6). The first dyadic $T$ with $s_T\le s$ exists since $A_T\le C\sqrt T$ and gives $s_T>s/2$ at small $s$ by monotonicity of $A_T$. Thus $\ell_d(s)\ge c s^{2/3}$. For supports at $x\le y$ in a compact interior interval with slope difference $u>0$, their middle slope has $\ell(s)\le y-x+4s/u$ by the two tangents. The slopes stay bounded by compactness. At $x=y$ this excludes distinct slopes. At nearby distinct points choose $c s^{2/3}=2(y-x)$ to get $u\le C\sqrt{y-x}$.

**Directional limits and the reverse scale bound, proved given the two inputs.** For fixed $d$ realize the stationary fields also at $d\pm1/n$, $n\ge1$, on the same weights by conditional sampling. Contact intervals at distinct slopes are strictly ordered in reverse order, since concavity orders them and differentiability excludes equality. For $y=x+e_1$ the departure difference $L(x,z)-L(y,z)$ decreases in terminal station on a common distant layer by switching. At a target reached by a recovering path from $x$ it dominates the field difference, and at one from $y$ it is bounded above by the field difference. Thus the paths from $x$ at $d-1/n$ and from $y$ at $d+1/n$ give a bracket on a neighborhood of the entire middle contact interval on all sufficiently late layers. The same bracket contains the middle field difference by testing its two recovering paths. For $y=x+e_2$ the monotonicity reverses and the two slopes exchange roles. The nonnegative bracket widths have means tending to zero by continuity of $p,b$. Their infimum is zero almost surely, simultaneously over countably many edges. Telescoping gives the asserted limits even before uniqueness of the contact. The event of vanishing oscillation as the target layer tends to infinity and distance to the interval tends to zero uses countably many targets. A fixed sequence gives the weight-measurable version.

Differentiability of the homogeneous shape follows from that of $f$, with gradient $(p,b(d))$ at each contact. These are the hypotheses of C24. The preceding low-site count also gives $vp+(1-v)b=f(v)\le1-\delta$ at every contact. Thus C24 gives $\mathbb EZ_l^2\ge c(l-1)$ with $c\ge\mathbb E(\omega-1+\delta)_+^2>0$. By (LC3) and fourth-moment interpolation, $\mathbb E(Z_l)^+\ge c'\sqrt l$ for $l\ge2$. Take two trials to a common terminal with the extreme displacements in $I_T$ and pin the initial row at one trial. Their stationary maximum has mean at most zero. Subtracting the two negative parts bounds this mean below by $\mathbb E(Z_{W-1})^+-2(M+1)A$. This proves $W\le CA^2$. In particular (LC7) now holds at every height with one $a>0$, and $A_T\ge cT^{1/4}$.

## 4. The two exponents

**Quantitative low scores, proved given the preceding estimates.** For $T\ge h$ write $X=W_T/W_h$ and $r=T/h$. Monotonicity of $A$ gives $X\ge c$. By (LC6) and dilation,
$$
 X\le Cr\max(1,A_T/(rA_h))\le C(r+\sqrt X),\qquad X\le C'r.
 \tag{LC8}
$$
For $R\ge2$, $T\ge CR^4$, a deterministic start interval of length at most $RW_T$ and duration $t\in[T/R,T]$, the probability that all paths from that interval score at most $-RA_T$ is at least
$$
 \exp(-CR^{13}).
 \tag{LC9}
$$
Use (LC5) in the contact frame. With probability at least $1/2$ every path from the interval leaving a wider moving window of radius $C_1 RW_T$ scores at most $-RA_T$, by a cover of $O(R)$ cells. With probability at least $1/2$ every segment starting in this wider window scores at most $C_2RA_T$ by the same bound. Both constants are fixed before the next choice.

Take $m=\lfloor T/(K R^4)\rfloor$ with $K$ a large fixed integer and increase the height threshold so the low connection estimate at $m$ applies. Require it across $B=\lfloor T/(Rm)\rfloor$ successive blocks of duration $b_m\le m$ between the wider windows. These fit since $Bb_m\le T/R\le t$, and $cKR^3\le B\le CKR^3$. The joint probability, including the first two conditions, is at least $\tfrac14\exp(-CB(1+RW_T/W_m)^2)$ by association. By (LC8) the width ratio is at most $CKR^4$, and $A_m/A_T\ge c/(\sqrt K R^2)$. Confined paths score at most $C_2RA_T-BA_m/8$ after adding the remainder. Choosing $K$ large proves (LC9), which includes released (7.8) after doubling $R$.

**Lower exponent, proved.** Suppose $W_T\le2W_h$. Put $Y=U_T(0)/A_T$, so $\mathbb EY\ge-1$ and $\mathbb EY^2\le C$ by (LC4) and (LC5). Partition the first $\lfloor T/h\rfloor h$ steps into slabs of length $h$. On slab $i$ let $E_i$ require all paths starting within $R W_T$ of the line of contact velocity through zero to score at most $-FA_h$. For fixed $R,F$ their probabilities have a common positive lower bound for large $h$ by (LC9) at radius $\max(4R+2,F,2)$. These events are independent.

Let $Z$ be the positive part of the penalized supremum in (LC5) at time scale $T$ from the central cell and $Z_R$ the maximum of zero and the scores in units $A_T$ of segments starting in the wider window. These increasing variables have means at most $C$ and $C\log(2+R)$ by covering. Paths exiting the window pay the diameter penalty. The remaining paths pay the loss on the $h$-slab, with $A_h/A_T\ge c$ by $W_T\le2W_h$. Thus on $E_i$,
$$
 Y\le Z+2Z_R-\min(cR,c'F).
$$
Conditioning on $E_i$ can only decrease the two means by association. Choose $R$ large and then $F$ large so $\mathbb E[Y\mid E_i]\le-2$. Projecting onto the orthogonal centered indicators gives
$$
 C\ge\operatorname{Var}Y\ge
 \sum_i\frac{\operatorname{Cov}(Y,\mathbf1_{E_i})^2}{\operatorname{Var}(\mathbf1_{E_i})}
 \ge\sum_i\mathbb P(E_i).
$$
Consequently $T/h$ is bounded, also for bounded $h$ since $W_T\ge c\sqrt T$. For an integer $B$ larger than this bound, $W_{Bh}>2W_h$. Iteration with (LC8) on the last factor gives lower exponent $\log_B 2$.

**Upper exponent, proved.** Write $A=A_T$, $W=W_T$, $s=A/T$. We show
$$
 \psi_d(x)\le 2s\quad\Longrightarrow\quad |f'(x)-d|\le C A/W
 \tag{LC10}
$$
for large $T$. These sublevels stay in a compact interior interval and the derivatives approach $d$ uniformly on them by compactness and differentiability. Let $e=(d+f'(x))/2$, $\delta=|e-d|$ and $z$ a contact of $e$. For $\delta>0$ this contact lies between a contact of $d$ and $x$. The tangents at $z$ and $x$ give
$$
 \psi_d(z)+\delta|x-z|\le2s,\qquad
 \psi_e(y)\ge\delta|y-z|-6s.
$$
For the second bound use $\psi_d\ge0$ opposite $x$ and the tangent of slope $2(d-e)$ at $x$ on its side, subtracting the tangent at $z$. Put $V=A_T(e)$. By (LC6), $V^2\le C(V+6A)/\delta$. If $\delta W/A$ diverges then $V=o(A)$. At $y=c_T(e)/T$ we have $T\psi_e(y)\le V$ and the score at label $e$ has first norm at most $2V$. Changing back to $d$ loses at most $T(\psi_d(z)+\delta |y-z|)\le V+8A$. This contradicts (LC9) at $R=10$ for one start.

Both ends of $\{\psi_d\le s\}$ must travel at least $cW/T$ as the level doubles by (LC10). Hence $\ell_d(2s)\ge(1+c_0)\ell_d(s)$ by (LC6). Choose a fixed integer $B'$ such that $s_{B'h}\le s_h/2$ by (LC8) and $A^2\asymp W$. Multiply the gains for lengths $\ell_d$ along powers of $B'$, using (LC6) only at the two ends. With (LC8) on the remaining factor this gives upper exponent $1-\log_{B'}(1+c_0)$ for widths. Small heights change only the constants. Take $\kappa$ to be half the minimum of $1/4,\log_B 2,\log_{B'}(1+c_0)$.

In particular $\ell_d(s_T)\le CT^{-\kappa}$, so each contact is unique. At the first dyadic height with $s_T\le s$, we have $s_T>s/2$ and $T\ge1/s$. Thus $\ell_d(s)\le C s^\kappa$. The two support inequalities give $\psi_d(v(e))\le |e-d|\,|v(e)-v(d)|$, proving the stated Hölder estimate. They also squeeze $b'(d)$ to $-v(d)$.

**Changing the slope, proved.** Put $\Delta=A/W$ and $R_T=W/T$. For $|e-d|\le\epsilon\Delta$ the same support inequality and (LC6) give $|v(e)-v(d)|\le C R_T$, absorbing the distance term for small fixed $\epsilon$. The affine difference of the two losses vanishes between the contacts, so $|\psi_e-\psi_d|\le C\epsilon(s+\psi_d)$ by (LC6). Thus $\ell_e(s)\asymp\ell_d(s)$ by dilation. For $Y=A_T(e)/A$, (LC6) gives
$$
 Y^2\asymp\ell_e(Ys)/\ell_e(s)\in[\min(1,Y),\max(1,Y)],
$$
so $Y\asymp1$. This extends to $|e-d|\le L\Delta$ for each fixed $L$, applying the small comparison at $\lfloor T/K\rfloor$ where $\Delta/\Delta_{\lfloor T/K\rfloor}\le CK^{-\kappa/2}$ by (LC1), and returning via (LC1). Constants may depend on $L$.

By (LC10) the velocity interval of radius $2aR_T$ about $v(d)$ lies in the sublevel $\{\psi_d\le A/T\}$ for small fixed $a>0$. For the two signs prescribe
$$
 v_l=v(d)+\sigma a R_T(1+2^{-\epsilon l}),\qquad
 e_l=f'(v_l),\qquad \epsilon=\kappa/8,\quad l\ge1 .
$$
Then $|e_l-d|\le C\Delta$ and $W_T(e_l)\asymp W$. The signed speed gaps decrease by $a(1-2^{-\epsilon})2^{-\epsilon l}R_T$, and $W_{2^lT}(e_l)/(2^lT)\le C2^{-\kappa l}R_T$. These are (6.27)–(6.28). Also $v(d-u/\sqrt W)-v(d+u/\sqrt W)\asymp W/T$ uniformly on compact $u$-intervals in $(0,\infty)$. The upper bound just follows from slope comparison. For the lower bound prescribe both signs at height $KT$ with $K$ large, so $C\Delta_{KT}\le u/\sqrt W$ by (LC1), and use monotonicity. This gives the velocity comparison in (11.7) and all of (11.8). The equivalent row expression in (11.7) follows since $p'(d)=1-v(d)$ and the derivative of $v/(1-v)$ are bounded above and away from zero on the compact intervals.

## 5. Uniform spatial estimates without a mean-cost lemma

**Changing time, proved given the preceding estimates.** In an interval of $T$ steps put $x=(i-vt-c_*)/W$ for a fixed intercept, and $a=\operatorname{diam}_v(\pi)/W$. For each dyadic $u\le T$ cover segments of duration $h\in[u,2u)$ by $O(T/u)$ intervals of length $3u$. Divide each strip $l\le x<l+1$ into $O(T/u)$ cells of width at most $W_{3u}$ by (LC8). Apply (LC5) at threshold $Cz\log((2+|l|)^2 T/u)$, $z\ge1$. For $C$ large the sum of failure probabilities over the cells, $l$ and dyadic $u$ is at most $C'e^{-c'z}$, since the exponent may be taken $5z$ against the counting factor $(T/u)^2$. By (LC1), $A_{3u}/A\le C(u/T)^{\kappa/2}$ and $(A_{3u}/A)(W/W_{3u})\ge c(T/u)^{\kappa/2}$. Absorb $\log(T/u)$ in the first power to obtain, for either endpoint and simultaneously for all segments,
$$
 R(\pi)/A\le X(h/T)^{\kappa/4}\log(2+|x|)-c(T/h)^{\kappa/4}a,
 \qquad \mathbb P(X>z)\le Ce^{-cz}.
 \tag{LC11}
$$
The comparison for $J$ in §3 now holds for $h=T$ at all slopes with $\sqrt W\le CA$. Thus every stationary path from a prescribed terminal traced back $T$ steps remains within $zW$ of its characteristic except with probability $Ce^{-c\sqrt z}$. The centered height difference to the nearest characteristic start has the same tail in units $A$, since moving the pin from $c_T$ to the nearest contact displacement costs a spatial increment of length at most $CW$ by (LC6). These give (6.6) and (11.10) in layers.

**A path on either side, proved.** Fix $R\ge2$, $P=\lceil 10/\kappa\rceil$ and $T\ge CR^P$. All pairs at distance at least $T/R$ in time and in $|x|\le R$ communicate since $R^2W/T\le CR^2 T^{-\kappa}$ and contacts stay away from the endpoints. Choose $U=\lfloor T/(C_0R)^{3/\kappa}\rfloor$, $N=T/U$, and prescribe velocities $v'=v\pm q$ with $q=a_0 W_U/U$ at $U$ for the small fixed $a_0$ allowed in §4. For either label $e=f'(v')$,
$$
 qT\ge cN^\kappa\max(W,W_{2T}(e)),\qquad
 qT/W+|e-d|W/A+A_T(e)/A\le CN .
$$
Indeed $W_U(e)\asymp W_U$, $|e-d|\le C A_U/W_U$ and (LC1) applies at both slopes. Choose $C_0$ so $qT\ge 100R^2\max(W,W_{2T}(e))$, then the threshold constant in $T$ sufficiently large.

Write $Z'(i,t)=(H_i^e(t)-ei-b(e)t)/A$ and $\Delta=|t-s|/T+|x(i,s)-x(j,t)|$. For a prescribed pair in this window, split the difference at the station nearest the $v'$ characteristic through the later site on the earlier layer. The time part in units $A$ has scale $CN(|t-s|/T)^{\kappa/2}$ by (LC1) and the preceding path estimate. The spatial part has scale $C\sqrt{N\Delta+\sqrt\Delta}$ by (LC3), since for distinct times $1/W\le C\sqrt\Delta$. Both tails at $z$ times their scales are at most $Ce^{-c\sqrt z}$ for $z\ge1$. Thus the difference has scale $CN R^{1/2}\Delta^{\kappa/2}$ for $\Delta\le1+2R$.

In the $(t/T,x)$ plane take deterministic representatives of occupied dyadic squares of side $2^{-j}$, $j\ge0$. Compare neighboring representatives including corners, each to its parent, and all pairs at level zero. There are at most $CR^24^j$ such links. Use threshold $CzR(1+j)^4$ times each scale. Their total failure probability is at most $Ce^{-c\sqrt z}$. Summing from the first mesh just larger than the separation down to singletons, the factor $(1+j)^4$ is absorbed by reducing the exponent to $\kappa/4$. This proves
$$
 |Z'(i,s)-Z'(j,t)|\le C z N R^2 \Delta^{\kappa/4}
$$
simultaneously, including the level-zero links of length $O(R)$.

For the sign $\sigma$ of $v'-v$, use mesh times spaced $\lfloor T/(16R)\rfloor$ apart including a time beyond the interval. Trace backward from each station nearest $\sigma Wx=qT/(4R)$ for $2T$ steps. Except with probability $C R e^{-c\sqrt R}$ each path is within $qT/(32R)$ of its own line by the stationary path estimate. For each ending cut $t$ take the next mesh time $m\ge t$. The signed moving station at cut $u$ differs from $qT/(4R)-q(m-u)$ by at most $1+qT/(32R)$. This lies strictly beyond the window on side $\sigma$ at $u=t$ and on the opposite side at $u=s\le t-T/R$, including the error. The stationary predecessor is unique almost surely since the heights at neighboring stations include independent continuous arrival noises conditional on earlier differences. Thus stationary paths preserve order, and all stationary paths of this label from the terminal window reach the opposite side of the starting window.

For $j_1<j_2$ in the terminal window the positive-sign path from $j_2$ crosses the geodesic from $i$ to $j_1$. Switch there and use domination by stationary height differences and equality along the stationary path. This yields
$$
 K_{s,t}(i,j_2)-K_{s,t}(i,j_1)
 \ge H^e_{j_2}(t)-H^e_{j_1}(t)-d(j_2-j_1).
$$
The negative-sign path from $j_1$ gives the upper bound with the other label. Apply the simultaneous estimate at $z=R$ and the bound on $|e-d|$. A half-turn gives the starting comparison since for a nonzero change $A W^{-\kappa/4}\ge c$ absorbs the bounded endpoint error. Together these bounds give the second estimate of (7.2) with exponent $\kappa/4$ and power $P$.

**Uniform lower estimate, proved.** Choose the full-interval geodesic starting nearest $x=0$ and having displacement $c_T$. Its endpoints have bounded $x$ by (LC6). Its score is at least $-RA$ except with probability $Ce^{-cR}$ by (LC4). By (LC5) from its start and to its terminal, its whole diameter is at most $CRW$ in stations and all prefixes and suffixes score at most $CRA$ with the same error. Consequently every segment scores at least $-C'RA$. Apply the spatial comparison in an enlarged window $|x|\le C''R$ at the same two cuts and use (LC11) for the upper bound. This proves both estimates of (7.2) with power $P$ and failure at most $Ce^{-c\sqrt R}$ after increasing the threshold constant. The diameter bound for all paths with prescribed lower score follows from (LC11).

At fixed $R$, replace $R$ by $R+z$ for the simultaneous estimate when $T\ge C(R+z)^P$. Otherwise the deterministic score bound $CT$ and the minimum positive spatial distance $1/W$ bound both required multipliers by $C_R z^{2P}$ for $z\ge1$. This gives a common tail exponent $1/(4P)$ and confinement for geodesics by (LC11). For each prescribed feasible pair already the probability of a lower bound $-CR^PA$ is at least $1/2$ by increasing the fixed radius by a constant factor and adjusting the time threshold. For smaller $T$ use $CT$. Since the expected positive part is at most $A$, (LC4) upgrades the negative tail to exponential in units $CR^PA$. Together with (LC5) this gives (11.9) and the prescribed-pair bound in Proposition 7.1. One may use the common exponent $1/(8P)$ in (7.1)–(7.2). No estimate of a mean at a displaced endpoint entered the proof.

# The variance increment from one inserted vertex

Use departure sums $L(U,Z)$ with source included and terminal omitted. Assume the differentiable shape, the stationary additive field $B$ of mean gradient $(p,q)$ at a fixed interior direction and the almost sure directional limits established in §3 of [the layer proof](02-layers.md) before its use of insertion. In particular the field has finite second moments. The argument below is the variance part of [the two-source insertion in the history manuscript](../../../unified/kpz-unified-short.tex#L3874-L4129).

**Proposition, proved under these assumptions.** For $V(r)=\operatorname{Var}B(0,(r,-r))$ and $r\geq1$,
$$
 V(r+1)-V(r)\geq\mathbb E(\omega-p)_+^2+\mathbb E(\omega-q)_+^2\geq c>0 .
 \tag{INS1}
$$
The lower bound is uniform over the direction. The last inequality follows from $\min(p,q)\leq f(v)\leq1-\delta$ by the low-site count in §3 of the layer proof and the essential supremum one of $\omega$.

**Decoupling the terminal, proved.** For a deterministic target sequence $Z$ tending in the fixed direction, the starting differences converge in first mean. Indeed $D_i(Z)=L(U,Z)-L(U+e_i,Z)$ is nonnegative and nonincreasing along $e_i$ by switching paths. For $l=\lfloor\epsilon |Z|_1\rfloor$,
$$
 \mathbb E D_i(Z)
 \leq l^{-1}\mathbb E[L(U,Z)-L(U,Z-le_i)]
$$
by averaging earlier increments and translation. Uniform convergence of means and then differentiability bound the upper limit by the mean of the almost sure limit. This gives first mean convergence by nonnegativity, and telescoping gives the general case.

Let $M(Z)$ be the maximum from finitely many fixed sources with fixed prices. In the weights $\widehat\omega_x=\omega_{Z-x}$, reversal and the first mean convergence just proved give
$$
 M(Z)-M(Z-e_2)=\widehat B(0,e_2)+\widehat\omega_{e_2}-\widehat\omega_0+o_{L^1}(1).
$$
Indeed each source has this same approximation, so taking the maximum preserves it. The main term has fixed integrable law of mean $q$. Its centered expectation against a uniformly bounded test converging in probability to a variable measurable in the original weights tends to zero. Truncate the main term, replace the test by its limit and approximate both functions in first mean by functions of finitely many weights. The two windows are eventually disjoint.

**Moving one source, proved.** Put $A=0$, $C=(r,-u)$ for $r,u\geq1$, $m=-pr+qu$, $X_{r,u}=-B(A,C)-m$ and $H_{r,u}(s)=\mathbb E(s+X_{r,u})_+$. Write $\Psi(z)=\mathbb E(\omega-z)_+$. We claim
$$
 H_{r,u+1}(s)-H_{r,u}(s)\geq
 \mathbb E[\mathbf1_{\{s+X_{r,u}\leq0\}}\Psi(q-s-X_{r,u})].
 \tag{INS2}
$$

In environment zero price the two sources at $0,\lambda$, where $\lambda=s-m$. Label a reachable site left when the offer from $A$ is at least the other offer and right otherwise. The labels on a layer are decided before exposing its departure weights. At the first layer reached by both sets of paths the two reachable intervals are disjoint with the second beginning at station $r$. Thereafter the right sites form a final interval and their first station stays fixed or increases by one at each step. Only this station can receive competing labels from the two incoming edges.

Construct environment zero from a fresh product environment one. Map each left site to itself and each right site to the site one vertical step below, in direction $-e_2$, and use the weight at the image. This map is injective. A collision would require a left site and a right site one layer later at the same station, excluded by the motion of the boundary. Before both sources are present, the last earlier layer either ends before station $r$ or has only right sites. At each step the indices to reveal are determined by earlier observations, so unused weights remain independent with their original law. This proves the product law on the reachable set.

For a distant common target write $Y=\lambda+L^0(C,Z)-L^0(A,Z)$ and $G=L^0(A,Z)+Y_+$. In environment one let $M$ use $A,C-e_2$ at prices $0,\lambda-q$. On $Y\leq0$ a maximizing path from $A$ stays left and keeps its score. One from $C$ changes once from right to left, since the weak preference for $A$ persists along such a path by continuation. The switch is vertical from the first right site of its layer. In the image insert the missing vertex at the same station between the last shifted and first unshifted sites. Its weight $\omega'$ is fresh since its two possible preimages are respectively right at the earlier site and left at the later one. The choice and the event use only the images through the preceding departure layer, so
$$
 M(Z)-G\geq(\omega'-q+Y)_+\qquad\text{on } Y\leq0 .
$$
On $Y>0$ a maximizing path from $C$ stays right and ends in the image at $Z-e_2$. Thus $M(Z)-G\geq M(Z)-M(Z-e_2)-q$ there.

Take expectations. The two terms from $A$ cancel in mean. For $\mathbb P(s+X_{r,u}=0)=0$, the indicator of $Y>0$ converges in probability in the same coupling to a variable measurable in environment one. The terminal estimate makes its contribution tend to zero. Conditional averaging of $\omega'$ in the other term proves (INS2). Approximate exceptional $s$ from below by continuity of the left side and bounded convergence on the right.

**Integration, proved.** For a centered finite-variance $X$, integrating $\mathbb E(s+X)_+-s_+$ over the real line gives $\mathbb E X^2/2$. Inside the expectation subtract $X\mathbf1_{\{s>0\}}$ to obtain a nonnegative triangle of this area. The integral in (INS2) on the right is $\int_0^\infty\Psi(q+y)\,dy=\mathbb E(\omega-q)_+^2/2$. Reflect the axes and interchange the sources to get the same variance bound for increasing $r$ with $p$ in place of $q$. Add the two bounds along $(r,r),(r,r+1),(r+1,r+1)$.

# Two-site measures and their age

## 3. Time layers and the two weights

Let $H(t)$ have stationary differences in space and time, mean spatial increment $d$ and integrable squared unit increments. Suppose
$$
 H_i(t)=\max(H_{i-1}(t-1),H_i(t-1))+W_i(t)
$$
with i.i.d. weights of distribution function $F$ on $[0,1]$. At every time the profile pinned at station zero is independent of strictly later weights. Write $H=H(0)$, $V(k)=\operatorname{Var}(H_k-H_0)$, and use $Q_s$ for the last $s$ updates up to time zero. For a $C^1$ test $T$ on finitely many sites with bounded first derivatives, invariant under adding constants, set $M^a_{j,s}(T)=M^a_j(H(-s),Q_s,T)$. Pinning has no effect on the integrals. All integrals at finite $s$ have finite expectation by the finite cones, the second moments and linear growth of $T$ in the differences.

**Observation edge, proved.** At $s=0$ only edge $j$ contributes. Let $H^{j,t}$ be the profile a fraction $t$ of the way along that edge of $m_0(H)$. The expression needed in [(E1) of the endpoint argument](02-endpoint.md) is precisely
$$
 M^0_{j,0}(T)=\mathbb E\Big[(H_{j+1}-H_j)\int_0^1 T(H^{j,t})\,dt\Big].
$$

At $s\ge0$ let $h$ be the pinned profile on layer $-s-1$ and $A_l=\max(h_{l-1},h_l)$. For $x\in\mathbb Z$ and real $u,v$ use the altered input to $Q_s$ given by
$$
 L_l^a(u,v)=
 \begin{cases}
 A_{l+1}+a+W_l(-s)& l<x,\\
 A_{x+1}+a+u&l=x,\\
 A_{x+1}+v&l=x+1,\\
 A_l+W_l(-s)&l>x+1.
 \end{cases}
 \tag{TR4}
$$
Let $P(i)$ denote the maximizing origin on this cut for terminal $i$, taking the rightmost in a tie. For $a=0$ write $Q=Q_s(L^0(u,v))$ and, for $i<j$, integers $n\ge1$ and nonnegative measurable $g$, define
$$
 D^{<n}_{ij}(g)=
 \sum_{s=0}^{n-1}\sum_x\int_{(0,1)^2} K_F(u,v)
 \mathbb E[g(Q)\mathbf1_{\{P(i)=x,\ P(j)=x+1\}}]\,du\,dv .
$$
Write $D_{ij}$ for the sum over all ages and $D_{ij}^{\ge n}$ for its restriction to $s\ge n$. Use the same notation for integrable signed tests. Let $P_{sx}(\alpha,\beta)$ be the probability of the corresponding event for $0,k$ with $u=W_x(-s)+\alpha$, $v=W_{x+1}(-s)+\beta$. In particular this experiment uses $L^0$ even when the two values exceed one.

**Finite identities, proved under these assumptions.** For integers $n,k\ge1$, real $a\ge0$ and $T_k(Q)=Q_0-Q_k+dk$,
$$
\begin{aligned}
 M^0_{j,0}(T)-M^0_{j,n}(T)
 &=\sum_{l>j}D^{<n}_{jl}(\partial_lT)-\sum_{l<j}D^{<n}_{lj}(\partial_lT),\\
 M^a_{k,0}(T_k)-M^a_{k,n}(T_k)
 &\le\sum_{s<n}\sum_{x=-s}^0\int_0^a\int_0^\alpha
 P_{sx}(\alpha,\beta)\,d\beta\,d\alpha,\\
 2M^a_{k,0}(T_k)&=(d+a)^2+V(k-1)-V(k).
\end{aligned}
\tag{TR5}
$$
Here and below ages start at zero.

**Changing the two maxima, proved.** Compare the translation after layer $-s$ with its image from the preceding layer. On image edge $x$ write $p=h_x,q=h_{x+1}$. Before adding the two weights the varying entries are
$$
 (\max(p+a,z),\max(z,q)),\qquad z:p\longrightarrow q+a .
$$
Replace this path by changing the first coordinate fully before the second. When $q\le p$ the first coordinate is constant, even for a decreasing edge. When $q>p$ the replacement followed by the reversed original traces the positive boundary, apart from retracing, of
$$
 (q+\alpha,q+\beta),\qquad
 \max(0,p+a-q)<\alpha<a,\qquad 0<\beta<\alpha .
$$
Indeed at height $q+\beta$ the original abscissa is $\max(p+a,q+\beta)$ and the replacement abscissa is $q+a$. There is no area at $a=0$. For $T_k\,dQ_k$ the curl is exactly the indicator of the ordered wins. Here $q=A_{x+1}$, so after adding the two weights the marks are the ones in $P_{sx}(\alpha,\beta)$. All other entries agree with $L^0$ except for the added $a$ strictly to the left of $x$. Removing this addition lowers only competitors. Both wins persist off the area-null tie lines. Dropping the restriction on $p,q$ and integrating over the full triangle bounds the replacement minus image by the corresponding summand of (TR5). The first mark must satisfy $-s\le x\le0$.

**Changing the noises, proved.** In the replacement the two successive motions at station $r$ go from $A_r+W_r$ through $h_r+a+W_r$ to $A_{r+1}+a+W_r$ with all other entries fixed. In the direct translation after the update the final noise is $W_{r+1}$ instead. Here the weights are on layer $-s$. In each case split the oriented segment at $A_r$ and $A_{r+1}+a$, canceling retracing. The middle segments have equal expected integrals since all other noises are distinct independent samples in either calculation.

Pair the last segment at $x$ with the first at $x+1$. Relabel the outside noises, which in both cases have their product law independent of the two marked sites. In the coordinates of (TR4), the direct translation repeats the same noise $w$ on the two sites at their joining point. The replacement takes independent noises $w,U$. Thus the direct path goes from $(0,w)$ through $(w,w)$ to $(w,0)$, and the replacement from $(0,U)$ through $(w,U)$ to $(w,0)$. These are $G,G'$ for $e=0$. Formula (TR1) gives minus the $K_F$ integral of the curl. For $T_k$ this is nonpositive for every $a$. For $a=0$ the determinant rule gives exactly the signs and measures in the first line of (TR5). Summing over the ages telescopes.

**The last edge, proved.** On edge $k$, $T_k\,dQ_k=-\mathrm d(T_k^2)/2$. At its endpoints the test has values $H_1+a-H_k+dk$ and $H_1-H_{k+1}+dk$. Their means are $d+a$ and zero, and their variances are $V(k-1)$ and $V(k)$. This proves the last line of (TR5).

## 4. Conditioning on the last layers

**Hypotheses.** Identify station $i$ on layer $t$ with $(i,t-i)$. On a neighborhood of the compact slope interval assume the stationary inputs just specified at every slope $r$, with time mean $b(r)$ per step at a fixed station. For every displacement by $l\ge1$ steps along either lattice axis assume the centered stationary difference has $L^p$ norm at most $C p\sqrt l$ for $p\ge1$. Assume for all small $h>0$ and admissible $r$,
$$
 b(r+2h)-2b(r+h)+b(r)\ge c h^3 .
 \tag{TR6}
$$
These assumptions are supplied by [the layer argument](02-layers.md), §1 and §3 through “Width and shape”, given (TR2). To see (TR6), write $b(r)=\max_v(f(v)-rv)$. Take contacts $v_1,v_2$ at $r+h/2,r+3h/2$. They lie in a compact interior interval and $v_1-v_2\ge c h^2$ by concavity and the $1/2$-Hölder bound for $f'$. Convexity gives $2b(r+h)\le b(r+h/2)+b(r+3h/2)$. Testing the two outer slopes at these contacts bounds the second difference below by $h(v_1-v_2)/2$.

**Age estimate, proved under these hypotheses.** For all integers $n\ge1$, $j\in\mathbb Z$, tests as in §3 and $0\le a\le A$ with fixed $A<\infty$,
$$
 |M^a_{j,n}(T)-(d+a)\mathbb E T(H)|
 \le C n^{-1/8}\sum_l |l-j|\|\partial_lT\|_\infty .
 \tag{TR7}
$$
The constant depends only on $A$ and the uniform data in the hypotheses.

**The conditional mean, proved.** Sample the pinned input $h$ at slope $d$ and an independent copy $\hat h$, independently of the last $n$ layers $\mathcal S$. Through these same layers take all the outputs $Q$ of $m_a(h)$, its initial output $Q^0$ and $\hat Q=Q_n(\hat h)$. For the net change $D_j=Q_n((h_{l+1}+a)_l)_j-Q^0_j$, spatial stationarity after pinning gives
$$
 \mathbb E[D_j\mid\mathcal S,\hat h]=d+a.
$$
Indeed $h_{l+1}-h_1$ has the pinned law and the removed constant has mean $d+a$ after adding $a$. It suffices to replace the test along the path by $T(\hat Q)$.

**A bracket at two neighbors, proved.** Write $\Delta_i Q=Q_{i+1}-Q_i$. For each fixed $i$ consider the cones ending at $i,i+1$, pinning each input anew at $i$. Put $\tau=n^{-1/7}$ and use independent stationary inputs on the same slab at slopes $r=d\pm\tau,d\pm2\tau$. Include the two unmodified inputs at slope $d$. For sufficiently large $n$, except with probability $C n^{-12}$, every input and both outputs of each such profile differ from their planes
$$
 r(l-i),\qquad r(m-i)+n b(r)\quad (m=i,i+1)
$$
by at most $E=C_0\sqrt n\log(2+n)$ on the required cones including one extra input neighbor. Indeed the axis bounds give exponential tails on scale $\sqrt n$ by splitting displacements and choosing moment order proportional to $\log(2+n)$. Take a union bound over $O(n)$ sites. Use the same removed constant $h_i$ on the whole path $m_a(h)$. These translated inputs and their outputs then satisfy the same estimates with $4E$ by nonexpansion in the supremum norm.

For a maximizing origin $l$ at terminal $m$ of a slope $r$ profile, testing its path at slope $r'$ gives
$$
 (r'-r)(l-m)\le n[b(r')-b(r)]+16E .
$$
Use $r'=d+\tau$ first with a middle profile at $r=d$ and then with the upper profile $r=d+2\tau$. Every upper origin lies to the right of every middle origin, since their separation is at least
$$
 c n\tau^2-32E/\tau-1>0
$$
by (TR6) and $n\tau^3=n^{4/7}\gg E$. Using $d-\tau$ gives the lower comparison. Switching at an intersection of the upper path to $i$ and the middle path to $i+1$ bounds the middle increment above by the upper increment. Switching with the lower path to $i+1$ gives the other inequality. Thus all increments along the translation and that of $\hat Q$ lie in $[\Delta_i Q^-,\Delta_i Q^+]$ where $Q^\pm$ use $d\pm2\tau$. The expected width on this good event is at most $4\tau+Cn^{-6}$ by the two means and Cauchy–Schwarz on its complement.

**Cost of replacement, proved.** Put $U_i=A+\max_{i-n\le l\le i+1}|h_{l+1}-h_l|$. Its fixed moments in norm are $O(\log(2+n))$ by the exponential tails. Along the translation $Q_j$ has total variation at most $4U_j$. Indeed move all decreases first, preserving the order of increases. Each positive increment of the maximum can only increase under this rearrangement since all competing terms can only decrease. The positive increments now telescope to at most $2U_j$, since by nonexpansion every value stays within $U_j$ of its initial value. Apply the same argument to the reversed path for the negative increments.

Restricting also to $U_j\le C_1\log(2+n)$ costs probability at most $C n^{-12}$ for large enough $C_1$. On the excluded events use
$$
 \sup_Q|\Delta_i Q-\Delta_i\hat Q|\le2U_i+|\Delta_i Q^0|+|\Delta_i\hat Q|
$$
and fourth moments. Together the estimates give, uniformly for all $i,j$,
$$
 \mathbb E\big[4U_j\sup_Q|\Delta_i Q-\Delta_i\hat Q|\big]
 \le C\big(\tau\log(2+n)+n^{-6}\log^2(2+n)\big)\le C'n^{-1/8}.
$$
For bounded $n$ use the same moment bound without the bracket. Subtract the value at $j$ in each profile and telescope each coordinate to $j$. The last display proves (TR7) by bounded first derivatives and the conditional mean.

**Conclusion, proved conditional on the hypotheses of §4.** Apply (TR7) to $T_k$ at $j=k$, whose expectation is zero. In (TR5) at $a=0$ the right side of the identity is $-D^{<n}_{0k}(1)$. Monotone convergence gives
$$
 V(k)-V(k-1)=d^2+2D_{0k}(1),\qquad
 D_{0k}^{\ge n}(1)=-M^0_{k,n}(T_k)\le C k n^{-1/8}.
$$
Stationarity gives the same result at every pair separated by $k$. The measures are finite, so bounded derivatives and (TR7) give (4.8) by passage to the limit in (TR5). For $a>0$ insert (TR7) and the last line of (TR5) in its inequality. This gives (4.9) with $C k n^{-1/8}$ and the original triangular integral, for all $n,k\ge1$.

# High scores from the cost of a long path

Write $K_{s,t}(i,j)$ for the centered arrival kernel at label $d$ in [the layer proof](02-layers.md). Work uniformly on compact intervals of labels, with velocity $v=v(d)$. Use the scales $A_T,W_T$ of that proof. At layer $t$ measure space in coordinates $(i-vt)/W_T$. A score on a path is centered by the same affine plane as the kernel.

**Theorem, proved under the layer estimates through §5.** For every $D,L\geq1$ there are $p>0$ and $T_0<\infty$ depending on the law, the compact interval, $D,L$ such that
$$
 \inf_{T\geq T_0}\ \inf_{|j-i-vT|\leq D W_T}
 \mathbb P\{K_{0,T}(i,j)>L A_T\}\geq p .
 \tag{H1}
$$
Moreover the path achieving this score can be required to stay within a fixed multiple of $W_T$ of the characteristic $i+vt$, with a smaller $p$.

We use (LC1), (LC5), (LC9), the spatial estimates of §5, log-concavity of the distribution function of a maximum and independence of disjoint time intervals. The proof replaces the reflection and entropy argument in §6. A centered maximum between two unit windows has bounded density near zero. If positive scores in all nearby windows were rare, the exponential moment of the score clipped above at zero would be small. Multiplication of these moments across independent intervals would force a loss linear in the number of intervals. One preferred trial loses only the square root of this number.

## 1. A positive score between two windows

**Proved under the stated assumptions.** Fix a large height $H$, write $F=A_H$, $u=W_H$, and put
$$
 I_{r,a}=\{i\in\mathbb Z: au\leq i-rb<(a+1)u\},
 \qquad b=\lfloor vH\rfloor,
$$
at layer $rH$, with $r\geq0$, $a\in\mathbb Z$. Let $Y_{r,a,c}$ be the maximum kernel entry between $I_{r,a}$ and $I_{r+1,c}$ in units of $F$, using $-\infty$ if there is no connection. Its law depends only on $c-a$ and is denoted by the law of $Y_{c-a}$. All matrices for distinct $r$ are independent, with no required independence inside a matrix.

For constants $t_0,c,C>0$, (LC5) gives
$$
 \mathbb E\exp(t_0Y_j)\leq C e^{-c|j|}.
 \tag{H2}
$$
Indeed the starting interval has width $u$ and every connection has diameter at least $(|j|-2)_+u$ in the frame of speed $v$. The low event (LC9) with a fixed radius gives $\mathbb P(Y_j\leq-2)\geq c_0>0$ for every $j$. For a nonempty path family the distribution function $G_j$ is log-concave by the convex maximum argument preceding (LC4). Hence $\log G_j$ has right derivative at most $-\log c_0$ on $[-1,\infty)$, by the secant from $-2$. Thus
$$
 \mathbb P(-a\leq Y_j\leq a)\leq C a\qquad(0<a\leq1).
 \tag{H3}
$$
This last bound alone is needed from log-concavity in this step. The same bound is immediate for empty families.

There are fixed $J_0$, $t\geq t_0$, $\delta>0$ and $\eta>0$ with $t\eta\leq(\log 2)/4$ such that
$$
 \max_{|j|\leq J_0}\mathbb P(Y_j>\eta)\leq\delta
 \quad\Longrightarrow\quad
 S:=\sum_{j\in\mathbb Z}\mathbb E e^{t\min(Y_j,0)}\leq\tfrac12 .
 \tag{H4}
$$
For the tail take $J_0$ so the bound in (H2) sums to at most $1/4$ outside it, using $e^{t\min(y,0)}\leq e^{t_0y}$. For each remaining term the bound is $e^{-ta}+Ca+\mathbb P(Y_j>\eta)$ for $0<\eta\leq a\leq1$, by (H3). Choose $a,\delta$ small, then $t$ large and finally $\eta$ as above.

Let $m$ be a large fixed integer. In $mH$ steps the preferred kernel entry from zero has expected negative part at most $A_{mH}\leq C_1\sqrt m F$ by (LC1). Its score is at least $-4C_1\sqrt m F$ with probability at least $3/4$. By (LC5) at height $mH$ the probability that a path attaining this bound leaves a fixed multiple of $W_{mH}$ around the characteristic can be made at most $1/4$. Here $m$ is fixed, so the multiple may depend on $m$. Since $W_{mH}\leq Cm u$ and $|rb-vrH|\leq m$, there is a fixed integer $B_m\geq J_0$ such that with probability at least $1/2$ some such path uses only cells $|a|\leq B_m$ at the cuts.

Assume first the premise of (H4). The probability that any sequence of $m$ transitions from the initial cell has clipped sum at least $-4C_1\sqrt m-m\eta$ is at most
$$
 e^{t(4C_1\sqrt m+m\eta)}
 \sum_{a_1,\ldots,a_m}\mathbb E
     \prod_{r=0}^{m-1} e^{t\min(Y_{r,a_r,a_{r+1}},0)}
 =e^{t(4C_1\sqrt m+m\eta)} S^m,\qquad a_0=0 .
$$
Fix $m$ so this is below $1/4$, using (H4). If a path has the preceding score lower bound, all its cut cells are in $[-B_m,B_m]$, and all its transitions have $Y_{r,a_r,a_{r+1}}\leq\eta$, its clipped sum meets the threshold. Therefore with probability at least $1/4$ some transition between the indicated cells exceeds $\eta$. The union bound gives
$$
 \max_{|j|\leq 2B_m}\mathbb P(Y_j>\eta)
 \ \geq\ \min\{\delta,\ 1/[4m(2B_m+1)^2]\}.
 \tag{H5}
$$
If the premise of (H4) fails, (H5) already holds. All constants were chosen before $H$ goes to infinity.

## 2. A prescribed pair and an arbitrary threshold

**Proved under the stated assumptions.** In the windows furnished by (H5), use the simultaneous spatial estimate at a fixed radius covering them. Choose its random multiplier bounded by a fixed constant outside probability less than half the lower bound in (H5). Take a deterministic mesh of width at most $\epsilon u$ in each window, including the boundary stations. With $\epsilon$ sufficiently small the spatial estimate gives oscillation below $\eta F/2$ on every mesh rectangle. The number of mesh pairs is uniformly bounded. Thus at each sufficiently large $H$ there is a deterministic displacement $y_H$ with
$$
 |y_H-vH|\leq C_2 W_H,\qquad
 \mathbb P(K_{0,H}(0,y_H)>c_2 A_H)\geq c_2
 \tag{H6}
$$
for some uniform $c_2>0$. The displacement may depend on $H$ and $d$.

Fix $D,L$ in (H1). Choose $C_D$ so that a prescribed connection of duration between $T/2$ and $T$ and displacement within $(D+1)W_T$ of its characteristic scores at least $-C_D A_T$ with probability at least $1/2$. This follows from §5 of the layer proof. Put $H=\lfloor T/M\rfloor$ and
$$
 J=\left\lceil\frac{(L+C_D+1)A_T}{c_2A_H}\right\rceil .
$$
By (LC1), $J\leq C_{D,L}\sqrt M$ and
$$
 JH/T\leq C_{D,L}/\sqrt M,\qquad
 J|y_H-vH|/W_T\leq C_{D,L}\sqrt{W_H/W_T}\leq C'_{D,L} M^{-\kappa/2}.
$$
Fix $M$ large enough for these two bounds to be at most $1/2$ and $1$, respectively. Concatenate $J$ translated copies of the event in (H6) with successive displacements $y_H$, then the last prescribed connection to $j$. The duration and displacement estimates make the stated lower bound for that connection applicable. Independence gives probability at least $c_2^J/2$, uniformly positive since $M$ is fixed. This proves (H1). Finally (LC5) at height $T$ makes the probability of any path from $i$ with such a high score leaving a sufficiently large fixed window less than half this bound.

# A two-trial bound and the geometry of maximizing paths

Use the scales $A=A_T$, $W=W_T$ of [the layer estimates](02-layers.md). Work uniformly on a compact interval of labels. Coordinates $x=(i-vt-c_*)/W$ have arbitrary intercept $c_*$. A path from $(i,s)$ to $(j,t)$ has centered score equal to its arrival sum minus $d(j-i)+b(d)(t-s)$. In units $A$ denote that score by $e$, and write $K$ for the maximum centered score in the original units.

**Proposition, conditional on the layer estimates through §5.** The following consequences hold for sufficiently large $T$.

1. For every feasible displacement $y$, the mean satisfies $\mathbb E K_{0,T}(0,y)\leq-cA$. The clipped maximum between any two sufficiently short windows has a strictly negative mean in units of $A$, as in (7.14).
2. For each fixed $B\geq1$ the three path counts of released Lemma 7.4 have tails at most $C_B\exp(-c_B k^\theta)$ at $k\geq1$ for some $\theta>0$. In particular the bounds on coalescence and additive rectangles (7.10)–(7.12) hold.
3. The fixed-accuracy separation assertion of Corollary 7.9 follows from these two claims and [the counting argument](01-separation.md).

The first assertion follows from one layer of stationary heights and two competing starts. The expected loss of moving away from the best start is at most linear in the relative distance by convexity. The positive part of the stationary increment is at least a constant times the square root of that distance. This proof does not require an upper support estimate or a density.

## 1. A strict loss at every displacement

**Lemma, proved.** Consider an interval of feasible displacements ending at one output. Write $K_y$ for a random score from the start $i_y$ at displacement $y$ and $a(y)=-\mathbb E K_y$. Let $Z$ be an independent row, integrable with mean-zero increments. Suppose a variable $J$ of mean at most $r$ dominates $Z_{i_y}-Z_{i_*}+K_y$ for every $y$, for a fixed pin $i_*$. Then
$$
 a(y)+r\ \geq\
 \mathbb E\big(Z_{i_{y'}}-Z_{i_y}-a(y')+a(y)\big)_+
 \qquad\text{for all }y,y'.
 \tag{P1}
$$
Indeed condition the larger of the two offers on $Z$ and use convexity of the maximum. Only the conditional means of the scores enter the estimate. The same conclusion holds if a nonnegative error of mean at most $r$ is added to a dominating variable of mean zero.

**Application, proved under (LC1), (LC3) and the insertion bound.** The stationary recursion gives (P1) with $r=0$ and $i_y=-y$ at output zero. In either orientation,
$$
 \mathbb E(Z_{i+h}-Z_i)_+\geq c_1\sqrt{|h|}\qquad (|h|\geq2)
$$
by the second moment lower bound, fourth moment upper bound and centering. Let $y$ minimize $a_T$ and let $u$ be a farthest endpoint of $I_T=\{a_T\leq MA\}$. Then $|u-y|\geq(W-1)/2$ and $a_T(y)\geq0$ by the shape bound. For $m=\lfloor\epsilon W\rfloor$ and $y'$ at distance $m$ towards $u$, convexity gives
$$
 a_T(y')-a_T(y)\leq 3M\epsilon A.
$$
Use (P1) and $(x-z)_+\geq x_+-z$ for $z\geq0$. Since $A\leq C_0\sqrt W$, for $0<\epsilon<1/4$ and large enough $T$ we have
$$
 a_T(y)\ \geq\ c_1\sqrt m-3M\epsilon A
 \ \geq\ (c_1\sqrt{\epsilon/2}/C_0-3M\epsilon) A.
$$
Fix $\epsilon$ so the last coefficient is positive. This proves the claim for the best pair and hence for every pair. In particular $A_T\asymp\min_y a_T(y)$ because the preferred trial has mean loss at most $A_T$. The lower bound survives an error $r=o(A)$ in (P1) under the same other inputs.

**Small windows, proved under (LC5) and the spatial estimates.** For windows at the initial and final cuts of radii at most $\epsilon_0 W$, define
$$
 Y=\max\{-a_0,\max_{i,j\ {\rm in\ the\ windows}}K_{0,T}(i,j)/A\}.
$$
For some fixed $a_0\geq1$ and sufficiently small fixed $\epsilon_0>0$,
$$
 \mathbb E Y\leq-c,\qquad \mathbb E e^{c|Y|}\leq C .
 \tag{P2}
$$
First take $\epsilon_0\leq1$. If the moving centers are distance $D$ apart in units of $W$, each connection has diameter at least $(D-2)_+$. Clipping at $-1$ and integrating (LC5) gives an upper mean of $-1+C\exp(-cD)$ for large $D$, uniformly in $a_0\geq1$. For bounded $D$ fix one pair in the windows. Its second moment in normalized units is bounded uniformly by §5 of the layer estimates, so clipping increases its expected score by at most $C/a_0$. By the spatial bound in the same section the expected oscillation over the window pair is at most $C\epsilon_0^\theta$. Choose $a_0$ large and then $\epsilon_0$ small. The first claim follows from the single-pair deficit and the second follows by (LC5) and clipping. Empty families give $Y=-a_0$.

## 2. Counting paths by splitting one weight at a time

**Product inequality, proved.** In a finite graph with independent weights, consider a fixed finite list of admissible ordered $k$-tuples of paths. Within each tuple the counted vertex sets are disjoint. For each tuple require a separate increasing test of the weights of each of its paths. The probability that some tuple passes cannot decrease if each of the $k$ positions uses an independent copy of the array. In particular it is at most the product of the probabilities of an individual success at each position, allowing all its candidate paths.

To prove this, split one weight at a time into independent copies indexed by position. Condition on every other variable. Each potential success is impossible, automatic, or imposes an upper set condition on that one weight at a single position. Unless success is automatic, the union probability with a shared weight equals the largest of the position probabilities because upper sets of the real line are nested. With separate weights the union probability is at least that large. Iterate. This gives the path case of the disjoint occurrence inequality in released Lemma 3.4. The same proof works for edge weights and for decreasing tests by reversing the order.

**Counting, proved under the layer estimates.** On $[0,T]$ consider the following three numbers.

* The largest size of a vertex-disjoint family of paths with both endpoints in $|x|\leq B$ and $e\geq-B$ for each path.
* The largest size of a vertex-disjoint family of geodesics with both endpoints in $|x|\leq B$.
* The number of distinct ancestors on layer zero of the stationary geodesics traced back from $|x|\leq B$ at time $T$.

For each number one can take a realizing family with all paths in $|x|\leq X$, full scores at least $-X$ and every segment score at most $X$ in normalized units. Here and below $X$ can be increased by a fixed polynomial with coefficients depending on $B$, retaining a stretched exponential tail. For the first two counts use (LC11) and the fixed-window estimates of §5 of the layer proof. For the third count select one path per ancestor. The paths are disjoint by uniqueness of the stationary predecessor. They are confined between the two extreme stationary paths by order, with the same type of tail by the fixed-terminal bound there. To bound their full scores, use the stationary height difference from one characteristic starting site to one fixed output, then (LC3) on the two cuts. On a deterministic window of radius $zW$ the latter norms of order $p\geq4$ are at most $C p\sqrt{zW}$. On the event of confinement with radius $z$, this bounds all full scores by $C z^2 A$ except for probability $Ce^{-c\sqrt z}$ by taking $p$ of order $\sqrt z$. Bounds on segments from above follow from (LC11).

For one interval of length $H$ with $H$ large, consider all paths from a prescribed interval of $W_H+1$ starts. By (LC9) at a fixed radius the probability of any such path scoring at least $-A_H$ is at most $1-c$. Thus the probability of $j$ disjoint such paths is at most $(1-c)^j$ by the product inequality.

If any count is at least $k$, then $T\geq c_B k$ by the number of possible outputs. For $k$ large put $m=\lfloor k^{1/5}\rfloor$, $H=\lfloor T/m\rfloor$, $u=W_H$, $F=A_H$. Work on $X\leq k^{1/20}$. On the $m$ successive intervals of $H$ steps every selected path has at least one interval of score at least $-F$. Otherwise the full score is below $-mF+XA<-XA$ for large $k$, since $A/F\leq C\sqrt m$ by (LC1). For all intervals the possible starting positions can be covered by
$$
 C m(1+k^{1/20}W/u)\leq C k^{1/20}m^2
$$
windows of $u+1$ sites in total. This is less than $\sqrt k$ for large $k$. Thus at least $\lfloor\sqrt k\rfloor$ disjoint paths pass a common test. Sum the last product bound over the deterministic list of windows and include the tail of $X$. This proves the stated tails for the three counts.
## 3. Consequences for a split

**Coalescence, proved under the preceding estimates.** Let $\tau_k$ be the first meeting time going backwards from two stations $k$ apart on one layer. The expected number of changes of ancestor at depth $T$ across $W+1$ consecutive outputs is $W\mathbb P(\tau_1>T)$. By order this is bounded by the expected third count translated to that interval. For a meeting at depth at most $T$, at least one path deviates by $k/2$ from its characteristic. Thus
$$
 \mathbb P(\tau_k>T)\leq Ck/W,\qquad
 \mathbb P(\tau_k\leq T)\leq C\exp[-c(k/W)^\theta].
 \tag{P3}
$$
Rounding changes only constants. In (7.11) it suffices to take $K\geq2(D+3)$ for the cutoff $n^K$ by $W_T\geq c\sqrt T$.

**Additive rectangles, proved under the preceding estimates.** In two windows $I,J$ of consecutive stations in $|x|\leq B$ at times $0,T$, set $m=\max(\# I,\# J)$. The probability that $K$ fails to be of the form $a(i)+b(j)$ throughout $I\times J$ is at most $C_Bm/W$. For $m>W$ this follows directly. Otherwise translate the two windows together by $0,m,\ldots,\lfloor W/m\rfloor m$. A failure of additivity supplies an ordered rectangle on which
$$
 K(i,j)+K(i',j')-K(i,j')-K(i',j)>0,\qquad i<i',\quad j<j'.
$$
Indeed all rectangular differences are nonnegative by crossing, and their vanishing gives the representation by one row and column. Take a geodesic from $i$ to $j$ for each failure. Any two selected pairs span a rectangle containing the earlier strict rectangle, so its difference is also positive by subdivision. Their geodesics are disjoint since a meeting gives equality by switching. The expected number of failures is at most the expected second count at $B+2$. Translation invariance proves the claim, which is (7.12).

# Counting the middle segments of optimizing paths

Use the arrival convention under the distribution assumption above. For large $T$ write $W=W_T$, $A=A_T$, $x=(i-c_*-vt)/W$ and $e$ for the centered score divided by $A$, with arbitrary spatial center $c_*$. A cut means a fixed layer. An interval $[s,t]$ counts arrivals on $(s,t]$. All constants are uniform on fixed compact intervals of labels.

**Conditional result.** Given the uniform estimates of the layer argument, the moment bound for disjoint paths and the two-trial bound above, for every $B\geq1$ and $\varepsilon>0$ there is a $\delta>0$ such that for all large $T$ with probability at least $1-\varepsilon$, every pair of disjoint geodesics across $[0,T]$ staying in $|x|\leq B$ separates by at least $\delta W$ stations at some layer. This gives Corollary 7.9 for the use in §10.4.

Fix a particular middle segment. The event that some geodesic uses it is decreasing in the other weights on its layers. A second disjoint path of high score gives an increasing event in just those weights. Planarity bounds the expected number of segments over which we must sum.

## A deterministic count and an inequality for product measures

**Lemma 1, proved.** In a finite planar directed strip with unique geodesics, take an interval with three consecutive subintervals of positive integer lengths. Let $\mathcal P$ be a collection of geodesics across the interval. Suppose on subinterval $j$ at most $N_j$ restrictions of members of $\mathcal P$ can be pairwise vertex-disjoint. Then the number of distinct restrictions to the middle subinterval is at most $N_1N_2^2N_3$.

**Proof, proved.** At the first interior cut take one path through each occupied site. Order the representatives by that site. Give each representative two ranks. Its left rank is the maximum length of an increasing chain ending at that representative whose members are disjoint on the first interval. Its right rank uses the second interval. Disjointness in this order is transitive on each side, since two disjoint paths retain strict order. Two representatives cannot meet on both sides, since otherwise uniqueness between the two meetings forces agreement at the cut. In at least one coordinate the later representative therefore has larger rank, by appending it to a longest chain. There are at most $N_1N_2$ representatives. The next cut has at most $N_2N_3$ occupied sites by the same argument. The two cut sites determine the entire intervening geodesic. $\square$

**Lemma 2, proved.** In the independent vertex model, let $\mathcal P$ consist of all geodesics across the interval staying in a deterministic strip and scoring at least $-U$ on each third, in units of $A$. For a deterministic middle segment $p$ let $E_p$ be the event that $p$ occurs as such a restriction. Let $F_p$ be the event that a path disjoint from $p$ on the middle third stays within prescribed deterministic windows about $p$ at specified cuts and scores at least $-U$ on this third. Then
$$
\mathbb P\big(\bigcup_p(E_p\cap F_p)\big)
\leq \mathbb E[N_1N_2^2N_3]\sup_p\mathbb P(F_p),
\tag{MA2}
$$
where $N_j$ may count all vertex-disjoint geodesics between the corresponding cuts with endpoints in the strip.

**Proof, proved.** Condition on all weights except the counted vertices off $p$ on the middle third. Lowering an unconditioned weight keeps every witness to $E_p$ optimal, with its score on all three pieces unchanged. The event $F_p$ is increasing and depends only on the unconditioned variables, including when the lower cut of this third is prescribed, since its weight is omitted. The product inequality for one decreasing and one increasing event follows by conditioning successively on coordinates, using the independent-copy covariance formula in §7.3. Thus $\mathbb P(E_p\cap F_p)\leq\mathbb P(E_p)\mathbb P(F_p)$. Sum over $p$ and use Lemma 1. For monotonicity one may require existence of a maximizing path even in a tie. Almost sure uniqueness holds for the count by atomlessness and a finite union over pairs. $\square$

## Separation at a fixed accuracy

**Proved under the stated inputs.** Split into thirds up to rounding. By (7.2) with fixed windows choose $U$ such that, with failure probability below $\varepsilon/2$, every geodesic as above has score at least $-U$ on every third in $A$ units. Each restriction is itself an exact geodesic. By (LC1) each third has scales comparable to those of the full interval. Lemma 7.4(ii) therefore bounds all three fourth moments $\mathbb E N_j^4$ by $C_B$. The prefactor in (MA2) is at most $C_B$ by Hölder's inequality.

Split the middle third into $m$ almost equal subintervals, with $m$ fixed large before taking $T$ large. Let $h$ denote the shortest length. For each segment $p$ prescribe windows of radius $\delta W$ centered on $p$ at these cuts. Choose $\delta$ small depending on $m$ so their radii satisfy Lemma 7.5 at each length. For an upper bound on $\mathbb P(F_p)$, now drop disjointness. The clipped maxima $Y_i$ of (7.14) on the subintervals are independent, each in units $A_{h_i}$ at its length $h_i$. Their means are at most $-c$ and their exponential moments at a fixed positive argument are uniformly bounded, including the bounded negative parts. Since $A_{h_i}/A_h\asymp1$, Taylor's formula gives $\mathbb E\exp(tA_{h_i}Y_i/A_h)\leq 1-c't$ for one small fixed $t>0$. Thus
$$
 \mathbb P(F_p)\leq \exp(tUA/A_h)(1-c't)^m\leq\exp(CtU\sqrt m-c'tm),
$$
where $A/A_h\leq C\sqrt m$ follows from (LC1). Take $m$ large enough to make the last expression below $\varepsilon/(2C_B)$. This proves separation by (MA2).

On the same bounded region, (7.2) for the endpoints of the whole paths bounds their scores below with arbitrarily high probability. Subtracting the upper bounds (7.1) for complementary pieces bounds the score of every subpath below. Then (7.1) bounds the diameter of each subpath by a constant times its relative duration to a positive power. With arbitrarily high probability we may use one deterministic constant for all these paths. Subdivide finely enough that every diameter is below $\delta/100$. A grid of spacing $\delta/100$ and tubes of radius $\delta/8$ on these intervals yield Corollary 7.9, decreasing $\delta$ to at most one if necessary. This argument applies to exact geodesics.

# A short interval with high scores in prescribed tubes

Use the moving coordinate $x=(i-vt-c_*)/W$ and centered scores $e$ in units of $A$ at height $T$ from [the layer proof](02-layers.md). Write $a$ for the diameter of a path segment in this coordinate and $x_0$ for its first position. Take one or two centers in a fixed bounded window. Round them to the nearest stations at the initial cut, breaking ties to the left, and use the resulting constant moving coordinates. Use tubes of radius $0<\alpha<1/8$, with center separation greater than $4\alpha$ when paired.

**Lemma, proved under (LC1), (LC11) and (H1).** Given $F_0,R\geq2$, $0<\gamma,\epsilon\leq1$ and any error tolerance $\chi>0$, there are short intervals of duration $\tau$ with $\tau/T$ as small as desired and bounded below by a positive constant, and concentric cores of radius at most $\alpha/4$. For large $T$ the following can be imposed with positive probability, uniformly in $T$ and the slope in a fixed compact interval.

* Each maximum $f_z$ over full paths inside its tube, with both endpoints free, lies in $[F_0,C]$. Paired maxima differ by at most $\epsilon$.
* Any segment avoiding all cores has $e\leq\gamma(1+|x_0|)-Ra$.
* Any segment that visits a core and also leaves its tube has $e\leq -R(1+a)$, in either temporal order.

The assertion also holds after fixing the exterior of any deterministic fresh set containing the counted sites of the tubes, outside an exterior test of failure probability at most $\chi$. For two passing exteriors with the same fresh region, the same fresh weights work in both experiments with uniformly positive probability. All constants may depend on the stated fixed parameters.

**Proof.** Put $s=\lfloor T/M\rfloor$ for a large fixed integer $M$, $u=W_s$, $F=A_s$, $J=\lceil F_0A/F\rceil$ and $\tau=Js$. By (LC1),
$$
 J\leq C_{F_0}\sqrt M,\qquad
 c/M\leq \tau/T\leq C_{F_0}M^{-1/2},\qquad
 (F/A)(W/u)\geq c M^{\kappa/2}.
$$
In each of $J$ successive slices of $s$ layers require a path from and to the station nearest the center line, rounding ties to the left on every cut, scoring at least $F$ in original units and staying within radius $C_0 u/W$ about that center. This radius defines the core. By [the high score estimate](03-high.md), for fixed sufficiently large $C_0$ each requirement has probability at least $p>0$. The cores fit inside radius $\alpha/4$ for large $M$. Call the intersection $E$. It uses disjoint sets of arrivals over the slices and the tubes, so has conditional probability at least $p^{2J}$ for each exterior. The paths concatenate and ensure $f_z\geq F_0$.

Impose two further kinds of bounds, first under the product law. On each slice use (LC11) at height $s$ with the original intercept. In the entire short interval use (LC11) at height $T$ **only for segments avoiding the cores**. In each bound take the multiplier $L=(2+\log M)^b$ with $b$ sufficiently large, to make each failure probability at most $M^{-20}$. These are tests of the indicated segments only. In particular the second test does not use a counted core weight. Exclude exteriors for which any of the conditional failure probabilities exceeds $M^{-8}$. The excluded probability is at most $(J+1)M^{-12}$ by Markov's inequality. Given $E$, each single-slice failure probability increases by at most $p^{-2}$ since all other slices are independent. The test avoiding the cores is independent of $E$ given the exterior. Thus the chance of any failure, even for two passing exteriors together, is at most $2(J+1)p^{-2}M^{-8}$.

In the second test the positive term is at most $L(\tau/T)^\theta\log(2+|x_0|)$ and the diameter penalty is at least $c(T/\tau)^\theta a$ for some $\theta>0$. This gives the required bound for segments avoiding all cores. For a segment visiting a core at a bounded position $|x|\leq B$, split it at the slice boundaries. Every initial position of its pieces is at most $B+a$ in absolute value. By (LC11) at height $s$, after summing,
$$
 e\leq J(F/A)L\log(2+(W/u)(B+a))-c(F/A)(W/u)a .
$$
The sum of the piece diameters dominates $a$. Since $JF/A\leq F_0+1$, $W/u\leq CM$, and $\log(2+B+a)\leq C_B+a$, the right side is at most $C L\log(2+M)-c' M^{\kappa/2}a$ for large $M$. This gives the excursion bound whenever $a\geq\alpha/2$ and the upper bound $C_M=C L\log(2+M)$ for each $f_z$, also using the avoidance bound.

Given $E$ and the exteriors, the two free maxima are independent and identically distributed by integer translation of the tubes and the separate conditions on their weights. They are the same in both experiments with the common draw. The chance that they belong to the same subinterval of length at most $\epsilon$ in a partition of $[F_0,C_M]$ is at least
$$
 \frac{(1-2(J+1)p^{-2}M^{-8})^2}{1+C_M/\epsilon}
$$
by summing squares. For large fixed $M$ this exceeds the total conditional failure bound. Subtract that bound and multiply by $p^{2J}$. For a single tube omit the partition step. This proves the assertion.

The lower density used later comes from the connections between the intervals, as in [the comparison](02-comparison.md). This lemma only supplies high and nearly equal maxima and a penalty for excursions.

# What to observe around a meeting

Let $P\leq k\leq P^2$ with $P$ a large integer. Observe two terminals at stations $0,k$ on layer zero. Use the stationary evolution with the arrival convention. Under the ordinary law we locate the first meeting of their paths traced backwards. Under the two-site measure we locate its marked source. This note specifies the observation and proves how to recover the leading measure on the final profile. It uses the nested cells and the coarsest observation in [the released LPP paper, §§9.2 and 11.1](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections).

## A nested grid

**Proved under (LC1).** Put $N=\lfloor\log_2 P\rfloor$, $\gamma=\kappa/16$, $0<\zeta<\gamma/16$. Use dyadic exponents from the principal and fine bands respectively,
$$
 [\gamma N/4,9\gamma N/20],\qquad
 [\zeta N,9\zeta N/5].
$$
Start with the largest integer in each band and take every $L$th exponent downwards. Take $L$ fixed so that both $T_i=2^{r_i}$ and $W_i=W_{T_i}$ decrease by factors at least eight by (LC1). Number the levels consecutively from zero, with $J$ the last principal index. Write $A_i=A_{T_i}$. Let $h_i=T_i/8$ and $u_i=2^{\lfloor\log_2 W_i\rfloor}$. Use the nearest multiple $\bar v$ of $2/h_J$ to $v$ throughout, with ties down. Since $W_i\geq c\sqrt{T_i}$, the error $|v-\bar v|T_i/W_i$ is at most $C2^{r_i/2-r_J}\leq C2^{-\gamma N/40}$.

In coordinates $(t,j-\bar v t)$ take half-open rectangular cells on the grid through zero of mesh $h_i,\Lambda_x u_i$, where $\Lambda_x$ is a fixed large power of two. Both mesh lengths divide those on the preceding level. Write $(t_c,j_c)$ for the center in the original coordinates, rounding the station to the nearest integer on the fine band only. On the principal band the center already has integer station because $t_c$ is a multiple of $h_J/2$. Two principal parent cells at the same level are exact translates, including their lattice points.

Let $s=t-t_c$ and $X=(j-j_c-vs)/W_i$. The fresh box $B_c$ is given by
$$
 -2T_i<s\leq2T_i,\qquad |X|\leq D_i .
$$
The cell is in $|s|\leq h_i/2$, $|X|\leq\Lambda_x/2+o(1)$ and contains $|s|<h_i/2$, $|X|\leq\Lambda_x/4-o(1)$, where the position errors can be taken as $2/W_i+2|v-\bar v|T_i/W_i$. Take $D_i\geq4\Lambda_x+10$ constant on each band. Successive radii in stations decrease by factors at least four for large $P$, also across the gap. A child's center lies inside its parent cell up to rounding. The preceding estimates therefore put the entire child box in the parent box.

## The two densities

**Proved under the age bounds in (P3) and (TR7).** Use a fixed $K_0$ large enough that both tails beyond $P^{K_0}$ cost at most $CP^{-10}$. Keep all level-zero cells intersecting $P/4\leq-t\leq P^{K_0}$ and $|j|\leq P^{K_0+1}$ and keep their descendants. The step bound gives meeting age at least $k$ and success age at least $k-1$, and the spatial cutoff contains all possible sources and meetings at the indicated ages. Sample a pinned stationary profile at layer $-\lceil P^{K_0+4}\rceil$ and independent subsequent weights. Outside the retained cells flag the ordinary experiment and report its entire data. The same rule applies if there is no meeting by the initial layer. Omit marked sources outside the cells. Every retained box lies strictly between the initial and final cuts.

For an unflagged sample the **report** at level $i$ is the cell, the pinned initial profile and all sampled weights outside $B_c$. The reference measure counts the cells and uses the ordinary input and exterior laws for each. Write $\mathbb P_c$ for fresh product sampling inside $B_c$. The two densities are
$$
 a(h)=\mathbb P_c(\text{ordinary meeting in }c),\qquad
 b(h)=\sum_{O\in c}\mathbb E_c\big[K_F(u_O,w_O)\mathbf1_{\{\text{success at }O\}}\big].
 \tag{R1}
$$
For each source separately use the ranks $F(\omega)$ of its two arrivals as marks, which are independent uniforms by continuity. Both sites are strictly inside the fresh region. These equations follow by integration over a deterministic box before imposing the selected event. The two-site law has zero density on flags. At refinement to cells $c'$ inside $c$, let $M_h$ count these cells and use the product law on the additionally seen weights in $B_c\setminus B_{c'}$. Then
$$
 (a(h),b(h))=\int(a(h,y),b(h,y))\,dM_h(y)
 \tag{R2}
$$
by splitting the sum and the ordinary event according to their unique descendant and applying Fubini. This gives the conditional densities used in (MA4). In particular all observable levels have nested sigma-fields.

# Frequency of the tests around the separation

Use the arrival kernels, slope $d$, velocity $v=v(d)$ and scales $W_T,A_T$ of [the layer estimates](02-layers.md). Write $X$ for station minus a line of velocity $v$, divided by $W_T$, and $e$ for the arrival score minus the plane increment, divided by $A_T$. At a source use the update (4.5) of the [release](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L182-L197). The two marked arrivals are either the two uniform ranks or the two original weights increased by fixed $0\leq\beta\leq\alpha\leq1/8$.

Use the nested cells (9.3)–(9.4) in [§9.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec09.tex#L131-L174), without bins. Let $P$ replace $n$, $P\leq k\leq P^2$, $N=\lfloor\log_2 P\rfloor$, $\gamma=\kappa/16$ for the exponent in (LC1), and $0<\zeta<\gamma/16$. From each band take every $L$th integer $r$ backwards, starting at its largest integer, with $L\geq3$ large enough that the widths decrease by factors of at least eight. Write $T=2^r$. The band sizes are at least $c_b\log P$ for large $P$, where one can take $c_b=\gamma/(20L)$ on the principal band and $c_b=\zeta/(5L)$ on the fine band. Take $K_0>4$ and use the retained cells and pinned initial layer of §9.2.

**Frequency theorem, conditional on the layer inputs listed below.** Fix a compact slope interval, $E>0$ and $0<\epsilon<1$. For sufficiently large $P$, in each band the following tests hold together on at least a fraction $1-\epsilon$ of its indices. Exceptions within the truncation have ordinary probability, displaced mass and shifted mass at most $C P^{-E}$. The displaced mass weights a success at each retained source by $K_F\leq1$. The shifted mass sums the probabilities of successes at $0\leq s<P^{K_0}$, $-s\leq x\leq0$. The constants are uniform in the fixed shifts. Only the fine band is needed for the shifted mass.

1. Each arm from the meeting or marked child, and the common backward path from the meeting or common parent, stays within $C W_T$ of the line through its starting vertex for its first $8T$ steps.
2. Fix $0<\rho,\lambda,\eta\leq1$ and $B\geq1$. The following bounds hold on all subintervals of $[-8T,8T]$ in local time, simultaneously for the ordinary option and every one-source option in the cell. The first bound holds for every path, and the second for the displayed endpoints. For some uniform $b_0>0$,
$$
 e(\pi)\leq C-b_0\operatorname{diam}X(\pi)+\lambda|X_{\rm start}|,
 \qquad \max_{p\to q} e\geq-C
 \quad\text{if } t_q-t_p\geq\rho T,\quad |X(p)|,|X(q)|\leq B.
 \tag{FC1}
$$
These bounds hold on the actual array and have probability at least $1-\eta$ under independent sampling inside the box given its exterior. One may use a fixed finite list of translations of the line and restrictions to smaller intervals. Constants are uniform in the translations and box radius.
3. Include any fixed finite list of actual or exterior tests using only layers at distances in $[aT,bT]$ from the candidate time, for fixed $0<a<b<\infty$, with sufficiently small product failure probability. This includes bounds on the failure probability under fresh product sampling at those layers.

Constants may depend on the law, compact interval, $K_0,E,\epsilon$, the indicated test parameters and $c_b$. No principal choice depends on $\zeta$. The age losses outside the truncation are separate.

The first assertion follows by testing a single tangent to a concave function at the largest normalized deviation. The second follows by joining rounded characteristics on deterministic time intervals. Both proofs use the same count of failures.

## Counting the layers

**Counting lemma, proved.** For each deterministic candidate, let failures indexed by $(p,r)$ use only layers in a group depending on $p$. Assume there are at most $C_0\log P$ groups and the groups are disjoint within each residue class modulo a fixed $m$. Let $J_p$ be the largest $1+|p-r|$ among failures in group $p$, or zero if none. Suppose that for each fixed $b'>0$ the test parameters can make $\sup_p\mathbb E\exp(b'J_p)$ arbitrarily close to one. The number of bad levels is at most $2\sum_p J_p$. For any $D>0$ and loss fraction $\delta>0$, take $b'=4m(D+1)/(\delta c_b)$ and $C_0\log\sup_p\mathbb E\exp(b'J_p)\leq1$. Exponential Markov in each residue class bounds the probability of more than $\delta c_b\log P$ bad levels by $m P^{-2D-1}$.

For the moment condition it suffices that the failure probability of a pair be at most
$$
 C(1+|p-r|)^C\exp\{-c Z^\theta 2^{\theta|p-r|}\}
 \tag{FC2}
$$
for some $\theta>0$ and an arbitrarily large fixed $Z$. Indeed sum these bounds times $\exp(b'(1+|p-r|))$ over $r$. At bounded $|p-r|$ an arbitrarily small constant suffices. In particular take $p=r$ for the separated tests in assertion 3 and choose $2^m>b/a$. A conditional failure probability above $\eta'$ costs at most the product error divided by $\eta'$ by Markov. This is a test of the exterior in the same layers, since the box is deterministic at the fixed candidate.

## One tangent at a maximum

**Change of velocity, proved under (LC1), (LC10) and the [slope comparison in §4](02-layers.md#L204-L210).** Write $R_h=W_h/h$. For either sign $\sigma$, let $v'=v+\sigma q$ lie in a fixed compact subinterval of $(0,1)$, with $q>0$, and put $d'=f'(v')$. Let $\kappa_1\leq\kappa$ be a common exponent from (LC1) for the original and these additional slopes. Whenever $q/R_h$ exceeds a fixed constant,
$$
 \frac{qh}{W_{4h}(d')}\geq c(q/R_h)^{\kappa_1}.
 \tag{FC3}
$$
Indeed for $q$ sufficiently small take the largest integer $u$ with $q\leq aR_u$, where $a>0$ is the small constant in the velocity prescription of §4. For $q$ small this set contains a fixed sufficiently large index for the sublevel inclusion of §4, since $W_u\geq1$, and it is finite since $R_u\leq C u^{-\kappa}$. By (LC1) the ratios at consecutive heights are bounded in both directions, so $q\asymp R_u$. Also $u<h$ since $R_s\leq C R_h$ for $s\geq h$. The sublevel inclusion from (LC10) gives $|d'-d|\leq C A_u/W_u$, hence $W_u(d')\asymp W_u$. Now (LC1) gives $qh/W_{4h}(d')\geq c(h/u)^{\kappa_1}$ and $q/R_h\leq C h/u$. For $q$ bounded below take $u=1$ and use the same two inequalities on the larger compact set of slopes.

**Path lemma, proved.** Assume disjoint time intervals of layers carry independent randomness. Suppose oriented paths have signed displacement
$$
 Y(t)=\sigma\{e_0(\pi(t_*+e_0t)-i_*)-vt\},\qquad e_0,\sigma\in\{-1,1\}.
$$
Here $e_0$ specifies the time direction, and $i_*$ is the station at $t_*$. Write $s_+=1-v$ and $s_-=v$. Assume $Y(t)\leq s_\sigma t$. Assume that on every interval $[h/2,4h]$ with dyadic $h\geq2$, a finite comparison geodesic can be tested against each such geodesic. Strict ordering at both ends precludes the opposite strict order inside. For each deterministic line $z+qt$ in the signed coordinates, $0<q\leq(1-\kappa/2)s_\sigma$, assume that a comparison geodesic stays within $\delta_0 qh$ of it except with probability at most $C_{\delta_0}\exp(-c_{\delta_0}(q/R_h)^\nu)$ for each fixed $\delta_0>0$, $q/R_h$ sufficiently large and some $\nu>0$. Require only the existence event, measurable on the closed interval of layers.

Fix $D>0$, a loss fraction $\delta_1>0$ and $C<\infty$. For each deterministic origin, outside probability $O(P^{-D})$, the following holds on all but a fraction $\delta_1$ of the levels, simultaneously for every such geodesic from this origin of duration $P/4\leq\tau\leq P^{K_0+1}$ satisfying
$$
 \max_{t\leq\tau}|Y(t)|\leq C W_\tau(\log P)^2.
 \tag{FC4}
$$
For sufficiently large fixed $Z$ depending on $D,\delta_1,C,c_b,K_0$ and the comparison parameters one has
$$
 Y(t)\leq Z B_T(t),\qquad
 B_T(t)=W_T\big[(t/T)^{\kappa/2}+(t/T)^{1-\kappa/2}\big],\qquad 0\leq t\leq\tau.
 \tag{FC5}
$$
This statement uses (LC1), the counting lemma and the stated order and localization assumptions only.

**Proof, proved.** Let $M$ be the maximum of $Y(t)/B_T(t)$ over positive integer times and suppose $M>Z$. The maximizing time $t$ exceeds one since $B_T(1)\geq cT^{(1-\kappa)/2}$. It is less than $\tau/4$, since for later times (FC4) bounds the ratio by $C(\log P)^2(T/\tau)^{\kappa/2}=o(1)$ by (LC1). Take the unique dyadic $h=2^p$ with $h\leq t<2h$.

Put $q=M B'_T(t)$. Each power has exponent at most $1-\kappa/2$, so
$$
 c_1 M B_T(h)/h\leq q\leq(1-\kappa/2)Y(t)/t\leq(1-\kappa/2)s_\sigma.
$$
One may take $c_1=\kappa/4$ by differentiating the powers. The tangent to $M B_T$ at $t$ exceeds that function at $h/2$ and $4h$ by at least $4c_2 M B_T(h)$. Take $4c_2$ to be the minimum of $x^a+ax^{a-1}(y-x)-y^a$ over $x\in[1,2]$, $y\in\{1/2,4\}$ and $a\in\{\kappa/2,1-\kappa/2\}$. Strict concavity makes this minimum positive. Lower the tangent by $2c_2 M B_T(h)$. The line is now below $Y$ at $t$ and above $Y$ at both ends by at least $2c_2 M B_T(h)$.

~~~
     h/2               t              4h
      •                ×               •
        \            /   \           /
          \        /       \       /
            \    /           \   /
              +                +
            /    \           /   \
          /        \       /       \
        /            \   /           \
      ×                •               ×
~~~

Figure 1. The dots represent the comparison geodesic and the crosses the tested path, ordered in signed coordinates at the three cuts. Reversal of their order forces a meeting on each side of the middle cut.

The tests are deterministic. For each $m=2^j Z$ with integer $j\geq0$, cover $m\leq M<2m$. Set $U=m B_T(h)$. The intercept and slope of each lowered line are bounded in absolute value by $C U$ and $C U/h$. Round both down to multiples of $\delta U$ and $\delta U/h$, with $\delta<\min(c_1/2,c_2/10)$. The error is at most $5\delta U$ throughout. Keep slopes $q'$ between $c_1U/(2h)$ and $(1-\kappa/2)s_\sigma$. There are boundedly many tests, and tolerance $c_2 U/2$ is at least a fixed multiple of $q'h$. For each test,
$$
 q'/R_h\geq c m B_T(h)/W_h\geq c' m 2^{\kappa|p-r|/2}
$$
by the lower power in (LC1) for $h\leq T$ and the upper power for $h\geq T$. The tests are empty for $c_1 U/(2h)>1$, so the list is finite even before exploiting the failure bound. If the matching test succeeds, then the two strict orders contradict the comparison hypothesis. Summing the failure probabilities over $j$ gives (FC2) with $\theta=\nu\kappa/2$, since the exponent is at least $c Z^\nu 2^{j\nu}2^{\nu\kappa|p-r|/2}$. Use the counting lemma with four residue classes for the closed annuli at this origin and orientation. $\square$

## Applying the path lemma to the three arms

**Comparison hypothesis, proved under (FC3) and the [stationary path bound following (LC11)](02-layers.md#L225).** In vertex LPP two geodesics in the same ordinary array with opposite strict orders must meet, since at each step their station difference changes by at most one. Between two meetings they agree by almost sure uniqueness. Reversing time or the sign reverses the corresponding order convention on both paths.

The cap on $q$ keeps $v+\sigma q$ at distance at least $(\kappa/2)\min(v,1-v)$ from either endpoint. Fix $\kappa$ on the original interval before taking $\kappa_1$ in (FC3). For $e_0=1$ trace a stationary path backwards from the station nearest
$$
 i_*+e_0\{4hv+\sigma(z+4hq)\}
$$
on the cut $t_*+4he_0$, rounding by $\lfloor x+1/2\rfloor$. For $e_0=-1$ first rotate both axes by a half-turn and use the transformed rounded site. The velocity in the oriented coordinates is $v+\sigma q$ in both cases. Rotation changes an arrival sum by the difference of the two endpoint weights, common for fixed ends. The $7h/2$ steps of this stationary path give an ordinary geodesic of the required kind. By (LC1), (FC3) and the stationary tail $C\exp(-c\sqrt z)$ in units of the width, the failure probability is at most $C_{\delta_0}\exp(-c_{\delta_0}(q/R_h)^{\nu})$ with $\nu=\kappa_1/2$. Thus $\theta=\kappa\kappa_1/4$ works in (FC2). The rounding error is at most $1/2$ and is absorbed by $\delta_0 qh/2$ for large $q/R_h$. We test only for existence of a finite geodesic on the specified layers. No stationary extension is observed.

**Full duration, proved under (LC1), (LC3), (LC5) and the stationary height bound following (LC11).** A meeting has age at least $k$ and a success age at least $k-1$. Take the full forward arms and $P$ steps on the common backward path. All have durations in the required range. In (4.5) both children use $\max(H_x,H_{x+1})$ on the preceding layer. Start the backward segment at this common maximizing parent, either $x$ or $x+1$. The forward segments start at the children. All three segments thus omit the exceptional transition.

With both evolutions using the same pin, at station $l$ the change in height at the modified update is at most
$$
 2+\max(|H_{l-1}-H_l|,|H_{l+1}-H_l|).
$$
This includes both forms of marks. At later ordinary updates take the maximum of this error on the corresponding backward cone. By (LC3) and a polynomial union it is at most $C_D\log P$ simultaneously, outside probability $O(P^{-D})$. Hence the chronological centered score $S$ of each chosen segment differs from its ordinary centered stationary height increment by at most $2C_D\log P$.

Let $U$ be the maximum distance from the characteristic through the chronologically later endpoint, divided by $W_\tau$. With the same probability estimate,
$$
 -C_D\big[(\log P)^2+(\log P)\sqrt{1+U}\big]\leq S/A_\tau\leq C_D\log P-cU .
$$
The right side follows from (LC5) at the later endpoint. For the left side split the height difference at the nearest station to its characteristic on the earlier cut. Use the stationary time bound with multiplier $C_D(\log P)^2$ and (LC3) at distances at most $1+U W_\tau$, with multiplier $C_D\log P$. All estimates are taken over the deterministic lists of sites, lengths and pairs before the paths are selected. Comparing the bounds gives $U\leq C'_D(\log P)^2$. Moving the line to the other endpoint costs at most a factor two. This proves (FC4). Use both signs in (FC5) and $B_T(8T)\leq16W_T$ to obtain assertion 1.

## Uniform score bounds by dyadic subdivision

**Deterministic intervals, proved under (LC1), (LC5) and the fixed-window lower estimate in §5 of the layer estimates.** Fix a candidate time $u$. Use the two intervals
$$
 [u+2^p,u+2^{p+1}],\qquad [u-2^{p+1},u-2^p],\qquad p\geq0,
$$
including $[u-1,u]$ and $[u,u+1]$ at $p=0$. Count each shared cut only in the interval ending there. For a level $r$ use every interval intersecting the local testing range in positive length, so $p\leq r+4$. Test the whole interval and every dyadic subinterval obtained by successive bisection down to unit length. Call these intervals **tiles**. They may extend beyond the testing range.

Let $\ell$ be a tile length, $w=\min(1,\ell/T)$ and $a=\kappa/4$. Require the following ordinary bounds on its two cuts, with a fixed large $Z$.
* Every path across it has $e\leq C Z w^a\log(2+|X_{\rm start}|)-2b_0\operatorname{diam}X$.
* Every feasible pair starting in $|X|\leq B+2$ and satisfying $|j-i-v\ell|\leq1$ has $e_{\max}\geq-C Z w^a$. For $\ell\geq\rho T/100$, require this also for all pairs with both $|X|$ coordinates at most $B+2$, including feasibility.

Here and below the constants in the second test may depend on $B,\rho$. To bound the first failure, cover each strip $l\leq X<l+1$, $l\in\mathbb Z$, by $C/w$ intervals of width $W_\ell$. Apply (LC5) in the contact frame at threshold $C Z w^{-a}\log(2+|l|)$. By (LC1),
$$
 A_\ell/A_T\leq C w^{2a},\qquad
 (A_\ell/A_T)(W_T/W_\ell)\geq c .
$$
Thus one can take $b_0>0$ uniform. Summing the exponential tails over strips costs at most $Cw^{-1}\exp(-cZw^{-a})$.

For the second test use the same cover in the fixed starting window. In units $W_\ell$ each starting interval and the corresponding terminal interval about its characteristic are in a bounded moving window. For $\ell\geq\rho T/100$ the entire prescribed window is bounded in those units. The fixed-window bound in [§5, last two paragraphs](02-layers.md#L251-L253) gives simultaneous lower bounds in units $A_\ell$ with a stretched exponential multiplier. For bounded $\ell$ the deterministic bounded step cost suffices on feasible pairs. For the macroscopic lengths all pairs communicate for large $P$ because $W_T/T\to0$ and $v$ stays in a compact interior interval. Use multiplier $Z w^{-a}$. The failure probability is at most $C w^{-1}\exp(-c(Zw^{-a})^{\theta_0})$ with $\theta_0=1/(8\lceil10/\kappa\rceil)$ by the common exponent at the end of §5.

At most $C/w$ tiles have this length in group $p$. Summing over dyadic $\ell\leq2^p$ gives (FC2) with $\theta=a\theta_0/2$ for that group and level, since $\log_2(1/w)\geq(r-p)_+$ and the exponential absorbs $w^{-2}$. Also require the fresh probability of a group failure to be at most $c\eta(1+|r-p|)^{-2}$, choosing $c$ so these sum to at most $\eta$. The Markov factor $1+C(1+|r-p|)^2/\eta$ preserves (FC2). Each conditional test uses only the exterior in the same group of counted layers. Thus the counting lemma applies with one residue class. Tests at different levels sharing a group need no independence.

**Concatenation, proved.** If the exceptional transition is present, separate that single step and split the remaining ordinary portions into tiles. Each ordinary interval meets at most two partially used original intervals. On each partial interval the maximal contained dyadic tiles partition it and give at most two tiles of each length, since each parent meets a boundary. Including the whole original intervals gives at most eight tiles of each length per ordinary portion, hence at most sixteen in all. In particular $\sum w^a\leq C_\kappa$.

For an upper bound let $D'$ be the sum of tile diameters and the exceptional step diameter, at most $2/W_T$ for that step. Each tile starts within $D'$ of the original start in moving coordinates. The score of the exceptional step has modulus at most $C/A_T$. Adding the upper bounds gives
$$
 e\leq C_Z\big[1+\log(2+|X_{\rm start}|)+\log(2+D')\big]-2b_0 D'.
$$
Absorb the logarithms into $\lambda|X_{\rm start}|+b_0 D'+C_{Z,\lambda}$ and use $D'\geq\operatorname{diam}X$.

For the lower bound on intervals of length at least $\rho T$, at least one ordinary tile has length $\ell\geq\rho T/100$, since the shorter tiles together have length below $32\rho T/100$ and the exceptional step costs at most one unit of time. Reserve this tile. From each endpoint towards it follow the stations nearest to the characteristic through that endpoint, rounding by $\lfloor x+1/2\rfloor$. Consecutive station increments in chronological order are zero or one, and the displacement on each tile differs from $v\ell$ by at most one. At an exceptional transition use a stay, allowed at every station by (4.5), and restart the rounded line there. The total station error relative to the original line is at most two. All sites needed on the cuts lie in $|X|\leq B+2$. Connect the two resulting stations across the reserved tile. Adding the optimal scores on the tiles gives the second bound in (FC1). The argument is simultaneous over the source locations and the two kinds of marks.

The resulting (FC1) on a prescribed subinterval is itself a test of only its counted layers. Extra tiles used to estimate its failure probability impose no constraint when integrating over that subinterval. In particular, the fresh probability of (FC1) there is the marginal of the full fresh product law.

## Selection and use in the comparison

**Completion of the theorem, proved under the preceding estimates.** Within the truncation the deterministic candidate sites have $|i|,|t|\leq 2P^{K_0+1}$ for large $P$, by the step constraint and the dimensions of the largest cells. Include both possible parents and both children as origins for the path tests, and take the source itself as the candidate for the cell tests. All sites, integer lengths and cone coordinates needed in the full-duration estimates lie in $[-3P^{K_0+4},3P^{K_0+4}]$ in each coordinate. For example every list of pairs of sites and a length has size at most $C P^{5(K_0+5)}$. The tail multipliers can be chosen for an arbitrary power $D$ after this union. The annuli and tiles have $O_{K_0}(\log P)$ groups. Test only annuli contained in the observed layers, which include every annulus used by a segment. The tiles at a retained cell all lie strictly after the initial layer and before layer zero for large $P$.

Allocate the desired loss fraction among the finitely many tests, origins per candidate and signs. In the counting lemma and the full-duration bound take $D=E+6(K_0+5)$, then sum over at most $C P^{2(K_0+2)}$ candidates. A second factor at most $C P^{2(K_0+2)}$ covers the sum over sources, since the density of success for each source is bounded by one in the underlying product experiment. This remains true for the shifted weights by using the original independent array before applying the two increases. Thus the claimed exceptional masses follow. For two independent ordinary experiments intersect the conclusions by a union bound. The local cut offsets in (9.4) are at most $\Lambda_x/2+o(1)$ in space and $T/16$ in time. Allowing two further station units and one time step for the starts, assertion 1 places the common site at $-4T$ and each forward arm at both $2T$ and $4T$ in a fixed window $|X|\leq L_0$. $\square$

# Comparing the two measures

## From two densities to one number

Here is a second replacement that is independent of the path count. Its variance argument specializes the comparison before division in the unified draft at fbcb42f, §“One martingale bound”, (9.M). The common lower bound below is weaker than equality in a coupling. It needs only one real number at each pair of passing reports. The reduction is useful if path modifications in other models only match the total mass of the two experiments.

**Lemma 3, proved.** Consider two independent ordinary experiments with nested reports at levels $0,\dots,J$. Let $\mathbb P_j$ be their laws and $\nu_j$ be finite nonnegative measures on the same spaces. At level $J$ suppose
$$
\nu_j(E)\leq L\mathbb P_j(E)+\epsilon,\qquad L\geq1,
\tag{MA3}
$$
for every observable event $E$. Write $a_j,b_j$ for the ordinary and second densities of a refinement to level $i+l$ relative to a common reference $N_j$ given the parent at level $i$. Thus they integrate to the parent densities $a_j^0,b_j^0$ as in (9.8). At a joint pass, measurable at level $i\leq J-l$, suppose $0<a_j^0\leq C_a s_j$, where $s_j>0$, and for some common number $q$ and fixed $c_*>0$ both experiments satisfy
$$
\int |b_j-d a_j|\,dN_j\geq c_*s_j|q-d|\quad(0\leq d\leq L).
\tag{MA4}
$$
Suppose at least $m$ indices pass except with ordinary product probability $\tau$. Then, with $\Lambda=1+c_*^2/(4C_a^2)$,
$$
\|\nu_1|_0-\nu_2(1)\mathbb P_1|_0\|_{\rm TV}
\leq 2\epsilon+\left[L^2(\tau+\Lambda^{-m/l})+CJL\epsilon\right]^{1/2}.
\tag{MA5}
$$
Here the subscript zero means projection onto the initial report. Total variation tests have absolute value at most one, and $C$ depends only on $c_*/C_a$.

**Proof, proved.** On the last reports retain the common part of $\nu_j$ and $L\mathbb P_j$ by taking the smaller density relative to their sum. By (MA3) the discarded mass is at most $\epsilon$, using the set where the first density exceeds the second. The retained ratios $M_i^j$ at the successive reports are martingales in $[0,L]$. Write $D_i=M_i^1-M_i^2$. Let $e_j$ be the density of the absolutely continuous part of the discarded projection relative to the ordinary parent law. It has expectation at most $\epsilon$ and equals the total loss of refinement density divided by $a_j^0$ almost surely, since the parent is obtained by integration. This includes loss on refinements of zero ordinary density.

On a pass apply (MA4) with $d=M_i^j$. Replace $b_j$ by its retained density at cost $a_j^0e_j$, then divide by $a_j^0$. Addition and the triangle inequality give
$$
(c_*/C_a)|D_i|\leq \sum_{j=1}^2\mathbb E_i|M_{i+l}^j-M_i^j|+e_1+e_2 .
$$
The square of the sum of conditional first moments is at most $2\mathbb E_i(D_{i+l}-D_i)^2$ by conditional independence and centering. Using $(u-v)_+^2\geq u^2-2uv$ gives
$$
\mathbb E_i D_{i+l}^2\geq \Lambda D_i^2-CL(e_1+e_2).
$$
Advance $l$ indices at every pass and one otherwise. In the latter case the ordinary martingale inequality gives nondecrease of the conditional second moment. Divide by $\Lambda$ per pass and iterate. Each visited index is charged at most once, and at least $m/l$ passes are visited off the exceptional event. The right side under the square root in (MA5) therefore bounds $\mathbb E D_0^2$. Independence and Jensen give $\mathbb E|M_0^1-\mathbb E M_0^2|\leq\sqrt{\mathbb E D_0^2}$. Restoring the two discarded masses proves the estimate. $\square$

Work in vertex LPP under the same hypothesis with the arrival convention of [the release](https://github.com/nitromannitol/KPZ-universality/tree/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections). Fix a compact interval of labels with layer slope $d$, centered stationary increments $Z_i=H_i-H_0-di$ and moving coordinates, cells and boxes of §§9–10. All constants may depend on the weight law and the compact interval. In each box write $T,W,A$ for the scales of [the layer estimates](02-layers.md) and use units $W$ for space and $A$ for centered scores. Write $F,G$ for the left and right terminals, and $\Delta(l)=L(l,F)-L(l,G)$ for the difference of their raw continuation scores from station $l$ at the top of the box. Choose two deterministic stations $l_-<l_+$ on this cut as specified below and put
$$
 g=\frac{\Delta(l_-)-\Delta(l_+)}{A}.
$$
Set $g=0$ if one of these continuations is infeasible. All four are feasible on the passing reports used below.
The **report** consists of the cell, the pinned initial profile and all weights outside the box. Keep the flag of §9.2. There is no observation of a terminal height.

**Proposition, conditional on the inputs listed below.** For every $P$ sufficiently large, every fixed slope in the compact set and any two separations in $[P,P^2]$, the reports satisfy (MA3) on the last principal level and (MA4) of [the first comparison](01-separation.md) with $s_j=g_j$ in (MA4), on a fraction at least $1/2$ of the principal levels outside probability $CP^{-\eta_1}$ under the ordinary product law. Here $\eta_1>0$ and the constants in (MA4) are independent of the fine band. Consequently (11.1) and the comparison (11.4) for all deterministic offsets hold with a positive power saving uniform on the compact set.

The ordinary upper bound and the resampling lower bound use the same length $g$ for different reasons. When the two old paths reach the top between the chosen stations, their height difference belongs to an interval of length $Ag$. When we force two new routes ending beyond the stations, the range of scores giving different choices at the terminals has length at least $g$ in normalized units. Additive kernels on alternate connections separate the weights that determine this interval from the weights used to vary the scores. Convolution of two independent variables gives a lower density even after excluding rare events on each interval.

## 1. Only bounded ranges of scores are needed

**Lemma 1, proved under (LC1), (LC9), (7.1), (7.2), (H1) and log-concavity of the distribution function.** On an interval of length $H$ with endpoints in fixed windows in units $W_H$, let $V$ be the maximum with arbitrary nonempty input and output price lists independent of the counted weights. Subtract the sum $m$ of the two largest prices, one on each cut. For each fixed $C\ge2$ the law of $(V-m)/A_H$ dominates $c_C\,dy$ on $[-C,C]$ for all large $H$. For a maximum restricted to a deterministic tube, its law on $[-C,\infty)$ is bounded above by $C'\,dy$ for all large $H$. Here the prices for a restricted maximum may be arbitrary functions of the exterior of the tube, with the assertion conditional on that exterior. Both constants depend also on the fixed windows, law and compact interval.

**Proof, proved under the stated inputs.** With fixed lists the CDF $U$ of the normalized variable is log-concave by the maximum-of-affine-functions argument preceding (LC4). This applies to the restricted path family as well. If it is empty, there is only mass at $-\infty$. We first prove $U(-C-1)\ge p>0$ in both cases, giving the fixed-radius part of (7.8).

Apply (LC9) with a fixed radius covering the starting interval and larger than $C+1$. This gives the claimed bound for the unrestricted maximum. For the restricted problem, extend the fresh weights outside the tube by independent copies. Every admissible restricted path has the same score in this array.

By concavity of $\log U$, for $y\ge-C$ its right derivative is at most $-\log p$, giving the upper bound. For the unrestricted lower bound the pair realizing $m$ has probability at least $p'>0$ of a centered score exceeding $CA_H$, by (H1), since the two extremal price indices are fixed on conditioning. By (7.1) choose a fixed $D>C$ with $U(D)\ge1-p'/2$. The secant towards $D$ gives the lower density $p\log((1-p'/2)/(1-p'))/(D+C)$ on $[-C,C]$. The density statements follow from local Lipschitz continuity of the finite concave logarithm there. $\square$

# A common calculation between two paths

Use the arrival kernel $K^d$, cell and report of [the comparison](02-comparison.md), with no terminal observation. Take i.i.d. weights with continuous distribution function and closed support $[0,1]$. The layer slope $d$ ranges over a fixed compact interval. In a box of height $4T$ write $e$ for the arrival sum minus the increment of $dj+b(d)t$, divided by $A=A_T$, and $X=(j-j_c-vs)/W_T$ at time $s=t-t_c$. A time interval counts arrivals after its first cut through its last. The closed box adds its bottom face to the fresh sites $-2T<s\leq2T$, $|X|\leq D$. The ordinary option and each source option of [(4.5)](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L176-L200) share one array. A source at station $x$ uses the ranks $u,w$ of the arrivals at $x,x+1$. These are independent uniforms. On that layer arrivals at $j\leq x$ choose between parents $j,j+1$, and those at $j>x$ between $j-1,j$. Success means the two paths to the ordered terminals $F,G$ use the respective marked arrivals. The additional experiment in [the excess argument](02-excess.md) marks those two original weights increased by fixed $0\leq\beta\leq\alpha\leq1/8$.

**Proposition, conditional on the inputs below.** For all sufficiently large band parameters $P$, at every passing level and each separation $k\in[P,P^2]$ the ordinary report density satisfies $a\geq cg$, where $\Delta(j)$ is the raw difference of continuation scores from the top station $j$ towards $F,G$ and $Ag=\Delta(l_-)-\Delta(l_+)>0$ is the exterior interval length in the comparison. For each pair of passing principal reports at the same level and slope, at least a fixed lag $l$ before the end of the band, there is one number $q\geq0$ such that each report satisfies
$$
 \int |b'-d_0a'|\,dM_{\mathfrak h}\geq c_*g|q-d_0|\qquad(d_0\geq0).
 \tag{PX1}
$$
Here $a',b'$ are the ordinary and displaced densities at lag $l$ with reference measure as in (9.8). The constants depend on the law, compact interval and prescribed frequency errors, with principal constants independent of the fine band. For the shifted experiment only the first conclusion at fine levels is used.

The deterministic part replaces the two pairs of lines in [§10.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L161-L198) by two paths. Each supplies connections and rules out long excursions. The tests use only visible weights, without a qualifying completion. A free maximum across a fixed slab carries the dependence of the score bounds on the hidden sites. It cancels from all comparisons.

## 1. The old array and the exterior

**Proved under the frequency and moment inputs.** Use (10.1) only for ordinary paths, with upper bound
$$
 e\leq C-2b\operatorname{diam}X+\tfrac12\gamma|X_{\rm start}|,
 \qquad 0<b\leq 1/2,\quad 0<\gamma\leq b/100 .
$$
Here $b$ without an argument denotes a diameter coefficient. All lower tests below prescribe both sites in fixed windows separated in time by at least a fixed fraction of $T$. Splitting before and after one changed step gives, for every option, the upper bound
$$
 e\leq C'-b\operatorname{diam}X+\gamma|X_{\rm start}|.
 \tag{PX2}
$$
Indeed the step costs at most $C_d/A$ in absolute value, including increased arrivals up to $9/8$, and moves at most $2/W_T$ in $X$. The second starting modulus is at most the first plus the first diameter plus $2/W_T$. The spare diameter coefficient absorbs the first diameter error.

For the original upper estimate and the earlier scale used to bound continuation prices, use a fixed window in (FC1) and constants chosen before $D$. Only after fixing $D$ use (FC1) again for lower bounds on the full boundary window. The upper constant of the first application is the one in the exit estimate. Require a successful old realization in the positive integral sense of [§10.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L91-L137). Allow an ordinary meeting, a successful rank source with weight $K_F(u,w)$, or on the fine band a successful shifted pair at the specified shifts with weight one. Positivity of the sum of the restricted integrals is a measurable test. Under each law, actual success of the requirements implies this test almost surely by integrating over its complement. No witness is selected measurably. Estimates use the original product array and a union over polynomially many candidate sources before selection. For each fixed pair of shifts the same bounds suffice for Tonelli in (4.9).

Require the common earlier station $p_-$ at $-4T$ and both selected arms at $2T,4T$ to lie in $|X|\leq L_0$. Write $q_Y$ for the selected site at $4T$ towards $Y=F,G$. Write $Z$ for old heights with the plane removed, using a superscript $*$ for other options and $o$ for the ordinary one. Put $P_0=Z(p_-)$. At all relevant sites, require
$$
 |Z^*-Z^o|\leq C\log P=o(A)
$$
for all old options, including the selected one. If the union of the cones has at most $P^m$ sites, then use (LC3) at moment $p=(m+K+2)\log P$ and Markov at $\exp(1)$ times the norm, for failure $O(P^{-K})$ at every prescribed $K>0$. Indeed a changed update costs at most two plus the largest absolute adjacent height increment on the preceding layer, and subsequent ordinary maxima preserve this bound. The scale estimate $A\geq cT^{1/4}$ absorbs the logarithm.

Include ordinary (10.1) on $[-4T,4T]$ for the upper test and for lower tests with duration at least $2T$ and window radius $D+L_0+2$. In the selected option $Z(q_Y)-P_0\leq CA$ by (PX2) from $p_-$. For $|s|\leq2T$, $|X|\leq D+2$, testing ordinary paths from $p_-$ to $p$ and from $p$ to $q_Y$ gives
$$
 P_0-CA\leq Z^o(p)\leq Z^o(q_Y)+CA .
$$
All durations here are at least $2T$. Define $P^*(p)=(Z^*(p)-P_0)/A$ and $R_Y^*(p)=(K^*(p,Y)+P_0-Z(Y))/A$ using old centered kernels. For some $B_0=B_0(D,L_0)$ we thus have $|P^*|\leq B_0$ and $R_Y^*\leq B_0$, the latter by $P^*+R_Y^*\leq o(1)$. At the top, testing through $q_Y$ and following the selected continuation gives $R_Y^*\geq-B_0$ with feasibility for both terminals. The same lower bound holds throughout the window for an ordinary selected option with ordinary continuation. At the top the selected stations $l_F<l_G$ are distinct by uniqueness and ordered by planarity above the cell. The actual raw difference lies strictly between $\Delta(l_G)$ and $\Delta(l_F)$ by testing the opposite continuations. Thus every enclosing bracket in this window gives $0<g\leq4B_0$ by exchange at a crossing.

After changing the box in option $*$, normalize a candidate terminal height by subtracting the plane and $Z(Y)$ and dividing by $A$. A path missing the closed box has value at most one. For other paths take $p_1$ one step before first contact, using the contact itself on the bottom, and $p_2$ at last contact. Their value is at most
$$
 P^*(p_1)+e(p_1\text{ to }p_2)+R_Y^*(p_2).
 \tag{PX3}
$$
Both exterior pieces are available in the old array in the same option. The changed rule to the left of a source extends outside the box, but its transitions there agree in that comparison. Both new marks lie strictly inside. Thus first changed arrivals are counted in the middle, and lateral cuts are within $2/W_T$ of the side. For an interior target retain only the first two terms, centering at $P_0$. At the bottom and top the exterior optima are attainable by concatenation.

## 2. Two paths suffice for every filling

**Geometry, proved.** Write $h=T/8$ and fix a small dyadic $\delta<1/64$. Put $a_*=h/2+\delta T$, $r=h/2+\delta T/2$, $I=[-a_*,a_*]$ and
$$
 H=\{|s|\leq h/2+\delta T/4,\ |X|\leq\Lambda_x+1\}.
$$
All cuts are integral for sufficiently large $T$. The grid inclusions after (9.4) put the cell and both children in the interior of $H$. Taking $2\cdot8^{-l}<\delta/8$ and $D8^{-l}<1/4$ puts the closed boxes of all principal descendants at lag $l$ there too, with a lattice step to spare.

~~~
      a*                    paired windows
                    /                         \
       r      wall +---------------------------+ wall
                   |      +-------------+      |
                   |      |      H      |      |
                   |      +-------------+      |
      -r           +---------------------------+
                    \                         /
     -a*                    input window
~~~

Figure 1. The two paths run across all of $I$. The middle slab between them contains the hidden sites. The slanted lines indicate connections available to every site between the walls on the two cuts.

**Lemma, proved under ordinary regularity.** Suppose the visible data outside $H$ satisfy the ordinary tests specified below. For every filling of $H$ in $[0,1]$ and every option there is a common nonnegative $\mathcal B^*$ depending only on the box and option. For fixed constants $C_I,D_0$ independent of $D\geq D_0$, the following hold.

* Every pair in $|X|\leq2$ across $I$ has a connection of score at least $\mathcal B^*-C_I$. Every optimizer for such a pair stays inside the box.
* Every piece in $I$ whose endpoints are at the cuts of $I$ or within $2/W_T$ of the lateral faces of the box satisfies
$$
 e\leq \mathcal B^*+C_I-b|X_{\rm end}-X_{\rm start}|+\gamma|X_{\rm start}|.
 \tag{PX4}
$$

**Proof, proved.** Test the ordinary upper bound of §1 only on paths in $I$ avoiding $H$. The one-step argument still gives (PX2) for every option on these paths. For each line $X=\pm R$ require ordinary connections of score at least $-C_0$ confined within $R/4$ of that line, for every pair within distance two of it and every subinterval of $I$ of length at least $\delta T/2$. Fix $C_0$ before $R$ as justified below, with $R>4(\Lambda_x+3)$ and $D>2R$. These tubes are inside the box and disjoint from $H$.

In every option join the stations nearest each line across $I$ at cost at most $2C_0+1$. If a modification intervenes, insert a stay at the station nearest the line just before the changed step. Both ordinary legs have length at least $\delta T-1$ and both sites of the stay are within distance two of the line. Call the resulting paths the walls. Every subpath of either wall scores at least $-C_w$ with $C_w=2C_0+1+2(C'+2\gamma R)$ by subtracting (PX2) on the complementary pieces.

A path cannot cross a wall without meeting it. At the changed step the only possible reversal without a meeting uses the two special children, far from the walls. Every outward excursion from a wall back to it that reaches $|X|>D$ avoids $H$. By (PX2) it scores at most $C'+2\gamma R-b(D-2R)<-C_w$ for $D$ sufficiently large. Replacing such excursions by the corresponding wall segments strictly improves the score. This proves confinement across $I$ for endpoints in $|X|\leq2$.

Define $\mathcal B^*$ as the maximum of zero and the best score across $[-r,r]$ inside the box with both endpoints in $|X|\leq2R$. It uses no choice of walls. If the maximum is zero, a wall supplies a crossing of score at least $-C_w$. Require ordinary lower bounds $-C_1$ inside the box on the two intervals of length $a_*-r$ connecting prescribed sites in $|X|\leq2$ to or from $|X|\leq2R$. These intervals avoid $H$ and the changed layer. Concatenation proves the first score bound.

For (PX4) cut at first and last visits to the closed region between the walls on $[-r,r]$. A first visit after $-r$ is on a wall, as is a last visit before $r$. Replace outward excursions reaching $|X|>D$ between visits and extend along the walls when needed to reach both cuts. The resulting crossing is admissible for $\mathcal B^*$, so the intervening score is at most $\mathcal B^*+2C_w$. The two remaining pieces avoid $H$ and obey (PX2), since the walls and both slab cuts are separated from $H$ by more than one step. The second starts in $|X|\leq2R$, and the omitted displacement is at most $4R$. Thus $C_I=2C_1+2C_w+2C'+2\gamma R+4bR+2$ suffices. If there is no visit, apply (PX2) directly. $\square$

**Visibility and probability, proved under (7.1), (7.2) and the ordinary frequency estimates.** The two tube tests and the two connector tests involve only fresh sites outside $H$. Their joint product probability exceeds $0.995$. Indeed, in an independent extension use (7.2) in coordinates centered at the two lines to fix $C_0$, then (7.1) at these lines to confine the trials by taking $R$ large. After $R$ use (7.2) at zero to fix $C_1$ and (7.1) to confine the connectors by taking $D$ large. Each of these finitely many errors may be taken below $10^{-4}$. Of the central fresh tests, only the upper test for paths avoiding $H$ needs an exterior condition. Require its conditional failure probability to be below $0.005$ under fresh sampling. This follows on most levels from the conditional ordinary upper test in §10.1 since the path family was reduced. No test here observes the filling of $H$.

**Exit bound for the principal upper estimate, proved.** In the original ordinary array take one path across $I$ between the stations nearest each of the two lines $\pm R$. For these walls only the two prescribed ordinary lower bounds $-C_0$ are needed. The upper test at zero confines them within $R/4$ of their lines if $1+(C\!+C_0+\gamma(R+1))/b<R/4$, achieved by increasing $R$ before $C_1,D$. Suppose an arbitrary descendant filling preserves the meeting in that descendant. From the last visit $p$ of either arm to the region just used, continue along its wall if needed to $r$, then to the station $q$ nearest zero at $2T$ by an ordinary lower test. Append an optimal continuation from $q$. Both this route from $p$ and the actual path after $p$ are available unchanged in the original array. With $p_2$ the last closed box contact, optimality gives
$$
 e(p\text{ to }p_2)\geq-C_w-C_1+R_Y(q)-R_Y(p_2),
$$
enlarging $C_1$ for the connection to $q$. Both continuation prices use the same pin. At the first earlier index of width at least $(D+3)W_T$ the ordinary bound of §1 in a fixed window covers the current box by nesting. Its width is at most $C_L(D+3)W_T$ by (LC1) and the fixed dyadic spacing $L$. Thus the price difference in current units costs at most $C\sqrt D$ by $A^2\asymp W$. This earlier index is used a bounded number of times independent of $D$, since possible current widths for it are within a factor $C_L$. Discard $O_D(1)$ initial indices. By (PX2) on the unchanged piece of the original array the arm up to $p_2$ from $p$ stays in $|X|\leq C_4\sqrt D$ with $C_4$ independent of $D$. Hence $p_2$ is on top for large $D$. Indeed a last contact below the top would be within $2/W_T$ of a lateral face. Take $L_*=\max(L_0+2,C_4\sqrt D+2)$ on the principal band, $L_*=L_0+2$ on the fine band and round $\pm L_*$ for the bracket, with $D>L_*+3$. This supplies the exit input for §2 of [the comparison](02-comparison.md).

## 3. The shared prefix

**Forcing the three rewards, proved under the indicated tests.** Use the following intervals in order from $-2T$. A window about a center has radius $2\alpha_0$, and a reward has radius $\alpha_0$. We distinguish this radius from a shift of a mark.

| Interval | Length | Centers |
|---|---|---|
| initial connection | $2T-a_*-2\tau-T/4$ | $0$ |
| reward | $\tau$ | $0$ |
| additive rectangle | $T/4$ | $0$ |
| reward | $\tau$ | $0$ |
| $I$ | $2a_*$ | |
| paired reward | $\tau$ | $\pm z_0$ |
| additive rectangles | $s_r$ | $\pm z_0$ |

Denote the output windows of the rectangles by $J_0$ at $s_0=-a_*-\tau$ and $J_L,J_R$ at $s_1=a_*+\tau+s_r$. Require (PX2) on the first two ordinary connections and lower bounds for every required pair. Let $C\geq2$ bound these constants and $C_I$. Take $D$ large enough for confinement by (PX2) on these connections, and put $B=100(1+C+B_0+D)$. On the last connection require (PX2) with constant one, lower bound $-1$ on each same-side rectangle and upper bound $<-200B$ for opposite crossings. Then all three additive kernels restricted to their indicated windows agree with their box kernels.

Use Lemma 8.1 with gains $F_0>100B$, mismatch at most one, penalty two and coefficient $\gamma$. Write $f_0,f_1,f_L,f_R$ for the free maxima and $P_\Sigma^*=f_0+f_1+f_L+\mathcal B^*$. A path uses a reward if it spans its interval, visits a core and stays in that tube. Its score there is at most $f+2\alpha_0 b-b|\Delta X|$, since its displacement is at most $2\alpha_0$. On every other reward piece use $1-b|\Delta X|+\gamma|X_{\rm start}|$ by (8.6)–(8.7). A partial cut in the interior of a reward is near a lateral face by (PX3), hence outside its tubes. A partial cut in $I$ likewise allows (PX4).

For the prefix portion in (PX3), including the case of an interior target in one of the three output windows, sum these bounds and the connection bounds. Each starting modulus is at most $D+1$ plus the preceding absolute displacements. Since $7\gamma<b/2$, we obtain
$$
 e_{\rm prefix}\leq\sum_{\rm used} f+\mathcal B^*\mathbf1_{\{I\text{ visited}\}}
 +4C+10+7\gamma(D+1)-\tfrac b2|\Delta X_{\rm prefix}|
 \leq P_\Sigma^*+B-\tfrac b2|\Delta X_{\rm prefix}|.
 \tag{PX5}
$$
Use zero for an empty portion. In $J_0$ a trial from the bottom center attaining the first free maximum scores at least $f_0-2C-B_0$ including the bottom height. At either final window a trial using all three free maxima on its side scores at least $P_\Sigma^*-3C-B_0-2$ by §2. The trials concatenate since the reward endpoints lie in the windows after rounding. Missing one required reward loses at least $F_0-1$ in the first bound of (PX5), even allowing the entrance price $B_0$. For an opposite crossing apply the first bound of (PX5) up to that connector and subtract $200B$. Hence all optimizers take their required rewards, and the terminal window heights are within $B$ of $P_\Sigma^*$.

**Common paths, proved.** For an additive kernel $a(i)+b_1(j)$ the optimized height is $b_1(j)+\max_i(h_i+a(i))$. Thus the differences on $J_0$ use only its box kernel. From $J_0$ to either final window every optimizer stays inside the box by the rewards, §2 and the last rectangles. Starting on $J_0$ with these common differences gives the same reference paths back to $s_0$ and the same difference $m^*=U^*-V^*$ of reference heights at sites nearest $-z_0,z_0$ in the two translated boxes. Each final window has one maximizing ancestor at its input cut by additivity and uniqueness. Its list $r_p$ of heights relative to the reference depends only on the last rectangle, hence is visible and independent of the option. Both $|m^*|$ and $|r_p|$ are at most $2B$. If both paths take one side, then their common ancestor is later than the cell. This excludes an ordinary meeting in the cell or two distinct marked ancestors. With opposite choices the paths coincide with their reference paths back to $s_0$. If the ordinary paths are still distinct at $s_0$, then they did not meet in the cell.

These assertions about uniqueness hold for almost every draw. For each deterministic cell and fixed shifts use atomless arrivals and the independent pinned stationary input to exclude predecessor ties, including at the initial cut by stationarity. Disintegrate over the exterior, visible prefix and hidden box in that order. There are finitely many options and descendants here. All report laws are absolutely continuous relative to the exterior reference measure. For each pair of nonexceptional exteriors the union of the exceptional fresh sets is still null. No uniqueness is imposed on an arbitrary replacement in the score estimates.

## 4. Positivity and integration

**Ordinary meeting, proved under (7.1), (7.2) and (7.12).** Use only fresh box weights for this test. Across $I$ and $I_{\rm in}=[-h/2+\delta T,h/2-\delta T]$ require all ordinary box geodesics with endpoints in $|X|\leq1$ to stay in $|X|\leq C_m$. Across $I$ require also diameter below $z_0/4$ on each of the two end pieces of length $2\delta T$. On $I_{\rm in}$ require box kernel additivity between both windows $|X|\leq3z_0$.

This event has probability at least $0.90$. To bound it extend by independent ordinary weights. For both lengths, comparable to $T$ uniformly in $\delta$, (7.1) and (7.2) give the confinement with failure below $0.04$ and imply diameter $\leq C'\delta^\theta$ on each end piece by subtracting the upper bound of its complement from the lower bound of the whole. Take $\Lambda_x$ a power of two greater than $10(C_m+1)$. Take $0<z_0<1/4$ small for (7.12), whose failure is at most $C(z_0+1/W_T)$, then take $\delta$ small for the end pieces. For $D>C_m+1$ the indicated full kernels and box kernels agree on this event.

With $2\alpha_0<z_0/8$ the reference paths across $I$ start near zero and finish near opposite centers. They are box geodesics between their own endpoints. On the two inner cuts they are in $|X|\leq3z_0$ and at the upper one they are distinct. At the lower one they must coincide. Otherwise the two heights there followed by the additive inner kernel would rank the two predecessors identically at both upper sites, contradicting strict choices. The connections used in this test are available in the shared box. Thus their first backward meeting is in $I_{\rm in}$ within $|X|\leq C_m$, strictly inside the cell by (9.4).

**Tests and probability, conditional on the frequency inputs.** Choose the preceding meeting parameters first. Next fix the upper constants and translated lower constants at the prescribed frequency accuracy, then $R$, $C_1,C,L_0$ and the exit constants, then $D$, $B_0$ and $B$. Take $s_r/T$ a small fixed dyadic fraction below $1/16$ for the final connections. In (7.1) a fixed large multiplier times $(s_r/T)^\theta\log(2+|X|)$ is at most $1+\gamma|X|$ for such a choice, while the opposite displacement at least $z_0$ costs more than $200B+2$ using the growing diameter coefficient. For same-side lower scores use (7.2) at $s_r$ with $A_{s_r}/A$ small by (LC1). Choose the suffix parameter $N$ as in Lemma 2 of the comparison, then $\alpha_0<z_0/16$ small enough that $2\alpha_0 W_T\leq W_{s_r}/4$ and all additivity failures are as small as required by (7.12). Finally choose the common gain to meet the suffix requirements and $M$ in Lemma 8.1 large enough that $\tau<T/256$ and the suffix duration condition holds.

Exclude flags and the null exterior sets for uniqueness specified in §3. Require the old witness, the reward and suffix exterior tests, and fresh conditional probability at least $0.99$ for the required tests on each ordinary connection and on $I$. On $I$ use the tests of §2 alone, without the meeting condition. For the original ordinary array, (10.1) supplies the upper bound on all pieces and the lower tests from $-4T$ and to $4T$ in §1, the two prescribed wall pairs and the connections from $r$ to $2T$ in the exit proof. The conditional central frequency requirement uses only the ordinary upper bound. The other interval tests use only layers at distances between $\delta T/2$ and $3T$ from the cell, so §10.1 applies with product errors chosen sufficiently small for the frequency target. All fresh tests precede selection of the cell.

For one or two passing exteriors identify the principal boxes by translation when there are two. Let $\mathcal E$ impose the prefix tests for all exteriors under consideration. The tests on $I$ avoid $H$, so this event is visible at every descendant at lag $l$. In a full prefix draw, joint central regularity and the fresh meeting test hold with probability at least $0.88$ by the union bound. The three other ordinary connection events have joint success per interval at least $0.98$ and each reward succeeds for both exteriors with probability at least $p_r>0$ by Lemma 8.1. Disjoint counted layers give
$$
 A_*:=\Pi(\mathcal E,\text{ ordinary reference meeting in the parent})
 \geq p_*:=0.88\cdot0.98^3p_r^3 .
$$
Here $\Pi$ is the common full prefix product law.

**Conclusion, proved under the suffix lemma.** Lemma 2 of [the comparison](02-comparison.md) uses (PX3) and (PX5) and the preceding reference heights. At fixed visible prefix and successful initial suffix draws, the remaining scalar dominates $c\,dx$ on $[-10B,10B]$ on its requirements. The distinct-choice interval for each option is $(c_F-m^*,c_G-m^*)$ in this range. Its length $c_G-c_F\geq g$ is independent of the option and filling. The initial suffix success probability is at least $c'>0$. This gives $a\geq cc'p_*g$ using the ordinary option alone.

For each descendant $c'$ fix its visible prefix on $\mathcal E$ and the initial suffix draws on their requirements. Write $\mathbb E_\xi$ for integration over the descendant box. Let $M$ indicate an ordinary reference meeting in $c'$, $S_O$ indicate reference success at $O$, and $I_*(x)$ indicate the option's distinct-choice interval. Write $o$ for the ordinary option. On the suffix requirements the refined difference equals
$$
 D(x)=\mathbb E_\xi\left[\sum_{O\in c'}K_F(u_O,w_O) S_O I_O(x)-d_0M I_o(x)\right].
$$
The initial suffix draws fix the interval length before the hidden integration. With $\mu$ the remaining restricted scalar measure, Fubini gives
$$
 \int |D(x)|\,d\mu(x)\geq c\left|\int_{-10B}^{10B}D(x)\,dx\right|
 =c(c_G-c_F)\left|\mathbb E_\xi\left[\sum_{O\in c'}K_F(u_O,w_O) S_O-d_0 M\right]\right|.
$$
No restriction on hidden variables was inserted. Lower bound the factor by $cg$, integrate over the initial suffix success and visible prefix, sum over descendants and move the absolute value outside again. By (9.8) each summand recombines to the same full prefix law, giving
$$
 \int|b'-d_0a'|\,dM_{\mathfrak h}\geq cc'g |B_*-d_0A_*|,\qquad
 B_*:=\int_{\mathcal E}\sum_{O\in c} K_F(u_O,w_O)
 \mathbf1_{\{\text{reference success at }O\}}\,d\Pi .
$$
The ranks are recomputed for each source. The half-open partition counts every meeting and each source once. For a fixed pair, both exteriors use exactly the same event $\mathcal E$, translated parent cell, product law and reference tests. Thus $A_*,B_*$ agree, although the joint event can depend on the pair. No agreement of suffix probabilities or interval lengths is needed. This proves (PX1) with $q=B_*/A_*$ and $c_*=cc'p_*$.

# Comparing the terminal choices

**Upper bound, proved under these tests and the fixed-accuracy separation of [the first synthesis](01-separation.md).** On the probes of §10.4, a finite deterministic list of pairs of disjoint tubes in $[T,3T/2]$, require also the lower bound $-CA$ of (7.2) for all pairs of endpoints in each tube on its two cuts, using unrestricted kernels. These are fixed windows and durations bounded below by a positive multiple of $T$ after the list is fixed. The added test has arbitrarily small failure probability for large $C$ and uses only layers separated from the cell, so §10.1 applies. Include it in the ordinary witness event $\mathcal T'_i$ in §10.4. Use the finer event $E_i=\{\mathbb P(\mathcal T'_i\mid\mathcal H_{i+l})>0\}$. Every actual realization there, up to null sets, satisfies the added test since its layers are outside the descendant box. Restrict the current report to the passing test of (10.2), so every continuation in the bracket is feasible. The witness in the same finer report ensures that the actual paths use one listed pair and reach the top inside $[l_-,l_+]$. Thus their raw difference lies in $[\Delta(l_+),\Delta(l_-)]$.

Fix the pair and assignment. Condition under the fresh product law on everything except one tube's counted sites. On occupation, the other terminal has its restricted optimal value through the other tube, now fixed. The first terminal has its restricted optimal value $V$ through the fresh tube. The input heights and continuation scores on the two cuts, with the plane removed, are fixed prices independent of that tube. They are evaluated directly using the pinned input and the exterior of the tube, without subtracting any random height from the old realization. Delete infeasible continuations. On this event $V$ equals the unrestricted terminal optimum in the same centering, so $V-m\ge-CA$ by testing the two maximal prices with their unrestricted connection. This test uses the actual full kernel, even if the connection would leave the tube. The constraint on the difference puts $V$ in a fixed interval of length $Ag$. We can now drop all conditions except this interval and $V-m\ge-CA$. Lemma 1 at the probe duration, with its cost comparable to $A$, gives a bound $C'g$. Summing the finite list gives
$$
 a_i\,\mathbb P(E_i\mid\mathcal H_i)\le C''g_i .
$$
As in the final paragraph of §10.4, the differences $\mathbf1_{E_i}-\mathbb P(E_i\mid\mathcal H_i)$ are bounded martingale differences within each residue class modulo $l$. Their sum exceeds any fixed positive fraction of the band size in absolute value with probability at most $C\exp(-cJ)$. The witnesses hold on all but an arbitrarily small fraction outside $O(P^{-10})$. Hence $a_i\le C_a g_i$ on all but a prescribed small fraction except with probability $CP^{-\eta_1}$, for $\eta_1>0$ independent of the fine band.

## 3. A scalar independent of the two terminal prices

**Prefix bounds, proved in (PX2)–(PX5) above.** Use the shared prefix through $s_1$ with the requirements there. Let $B=100(1+C+B_0+D)$ as in §10.5 with fixed radius $D$ on the band. On the common prefix event $\mathcal E$, for every option and every filling of $H^-$ the reference heights $U^*,V^*$ belong to $[P_\Sigma^*-B,P_\Sigma^*+B]$. Their difference $m^*=U^*-V^*$ and the two reference paths through the cell are common for corresponding options and fillings. All sites in a given output window use the same ancestor at the input of the last additive rectangle. Their relative heights $r_p$ from the reference on that side have modulus at most $2B$. The lists $r_p$ use only the two last additive rectangles. The event $\mathcal E$ uses the visible prefix outside $H^-$ and the fixed exteriors, requiring positive conditional probability of a qualifying completion as in §10.7. These are precisely the common-contribution estimate with $\beta^*$ of §10.3 and the additive rectangles in §10.5. We retain those arguments, including the barriers for arbitrary fillings. The full prefix has probability at least $p_*>0$ of $\mathcal E$ and an ordinary reference meeting in the parent cell by the auxiliary meeting event of §10.7. These bounds are for either one or two passing exteriors.

**Lemma 2, proved under these inputs, Lemma 1, Proposition 7.1, (7.12) and (LC1).** After the prefix there are requirements on fresh weights with the following properties for every passing exterior. Fix the visible prefix, then all suffix rewards and odd connections on their requirements. Those requirements have joint probability at least $c'>0$. There is a scalar $X_*$ whose law under fresh sampling of the even connections, restricted without normalization to their requirements, dominates $c\,dx$ on $[-10B,10B]$. There are two numbers $c_F<c_G$ depending only on the exterior, the visible prefix and those first intervals with
$$
 |c_Y|\le 7B,\qquad c_G-c_F\ge g .
$$
For every option and filling the score comparison gives strict distinct choices precisely when
$$
 c_F-m^*< X_*< c_G-m^* .
 \tag{RB1}
$$
Outside the null sets for uniqueness specified below, on this event the terminals follow the two reference paths through the time interval of the cell in the prescribed order. On its complement there is neither an ordinary meeting in the cell nor a success at a source there.

**Proof, proved under the stated inputs.** Set $K=100B$. Use a sufficiently large integer $N$. Place $2N+2$ paired reward intervals separated by $2N+1$ connections as in §8.3, with center distances interpolating linearly from $z_0$ to $L_*+1$. The connections have lengths $H\asymp T/N$ differing by at most one. Their tubes have fixed radius $r<\min(z_0/8,1/32)$ centered on the preceding pair. Keep the windows of radius $2\alpha$ about the corresponding centers at each cut.

~~~
reward   odd   reward   even   reward   odd   reward   even   reward   odd   reward
   R0  ── A1 ──  R1  ── T2  ──  R2  ── A3 ──  R3  ── T4  ──  R4  ── A5 ──  R5
~~~

Figure 1. Each route has this order of intervals for $N=2$. Odd connections are additive and the even connections are sampled last.

On rewards require Lemma 8.1 with mismatch at most $1/(2N+2)$, penalty two, coefficient $N^{-3}$ and gain $F_0\ge10^5 NK$. On every connection require the following.

* Every path segment satisfies $e\le1-|\Delta X|+N^{-3}|X_{\rm start}|$. Every opposite crossing or excursion outside the prescribed tube between same-side windows scores below $-100K$.
* Between the same-side windows on each side, full and restricted kernels agree. In normalized units their entries have modulus at most $K/N$ on even connections. On odd connections the entries have modulus at most $N^{-2}$ and are additive on that rectangle.

Choose $N$ first, then $\alpha$ small for these requirements and the prefix, then $F_0$ and finally the short duration in Lemma 8.1 so that all rewards together occupy less than a quarter of the suffix. All tests below are uniform over the resulting $H\asymp T/N$. For the prefix's last rectangle take a fixed sufficiently small fraction of $T$ before choosing $\alpha$, by (LC1) and (7.1)–(7.2) as in §10.7.

**Restriction to the two routes, proved.** Let $Q$ be the sum of the left free reward maxima in the suffix. Any choice of sides changes that sum by at most one. The total absolute cost of same-side connectors along a route is at most $K+2$. Thus a competitor on either route has value at least $P_\Sigma^*+Q-2K>1$, in the normalization of (10.3). Any optimizer therefore meets the closed box. Apply (10.3), (10.4) and the segment inequalities to that portion inside the time limits of (10.3), as follows. On a used reward take $f+2\alpha-|\Delta X|$ as upper bound. On other reward pieces use $1-|\Delta X|+N^{-3}|X_{\rm start}|$ by (8.6)–(8.7), since a partial reward cut at the side of the box is outside the tube. Bound starting positions by $D+1$ plus the absolute net prefix displacement and preceding absolute suffix displacements. With $(4N+3)N^{-3}\le\min(b_0/4,1/(D+1))$, (10.4) and the negative displacement terms absorb the displacements. This gives the upper bound
$$
 P_\Sigma^*+\sum_{\text{used suffix rewards}}f+B+2B_0+4N+4 .
$$
An omitted suffix reward costs at least $F_0-1$ relative to $Q$. Hence all suffix rewards are used. A side switch or an excursion then costs at least $100K$ while the other connectors contribute at most $K+2$. With the input heights bounded above by $P_\Sigma^*+B$ and terminal prices by $B_0$, this also contradicts the competitor. The exact two-route formula of §10.6 follows by concatenation.

**The probability estimates on a connection, proved under (LC1), (7.1), (7.2), (7.12) and Lemma 1.** By (LC1) the center shift per connection, at most $(L_*+1)/N$, is $o(W_H/W)$ as $N$ increases, and $A_H/A\ge c N^{-1/2}$. For small enough $\alpha$ both windows on each side lie within half its tube and in a bounded window at scale $H$. Every such pair communicates inside its tube for large $T$. In fact $W/H=o(1)$ at fixed $N$ by (LC1), so the straight segment in station coordinates has slope in $(0,1)$, and rounding down along it keeps the steps in $\{0,1\}$ and costs at most $1/W$ in moving position. Under the product law (7.1) at scale comparable to $T$ gives the stated path and excursion bounds with failure at most $N^{-40}$ for large $N$. Indeed the positive coefficient is $O(N^{-\theta}(1+\log N)^C)$ times $\log(2+|X_{\rm start}|)$ after the tail cutoff. For $x\ge0$, $\log(2+x)\le C\log N+N^{-3}x$, and the diameter coefficient grows as $cN^\theta$. A crossing or excursion has diameter at least $r/2$ with starting position bounded. In the same full array require oscillation at most $N^{-2}/4$ in $A$ units on both same-side rectangles, and additivity on odd connections. Each window has at most $4\alpha W+2$ stations. By (7.12) the additivity error is bounded by $C(4\alpha W+2)/W_H$ and by (7.2) the oscillation is at most $C_N(A_H/A)(4\alpha W/W_H)^\theta$ with arbitrarily high fixed probability. After taking $N$ large and fixed, take $\alpha$ small and $T$ large to make the total failure probability on each connection at most $3N^{-40}$. Require conditional failure probability at most $N^{-16}$ given the exterior. Markov's inequality gives total exterior error $O(N^{-23})$. These estimates precede all score prescriptions.

The **restricted** priced maxima on the two sides are independent given the exterior. On each side the lower density argument in Lemma 1 works on $[-1,1]$ in $A_H$ units. For the pair maximizing the two prices, the unrestricted kernel exceeds $2A_H$ with probability bounded away from zero, uniformly for large $N$ because the endpoints are in fixed windows in $W_H$ units. An excursion from the tube has negative score except with probability tending to zero as $N$ grows by (7.1), since $rW/W_H\geq c r N^\kappa$. Thus the same positive lower bound, decreased by half, applies to the restricted kernel. Both claims here are under fresh product sampling. The restricted law is unchanged by conditioning on the exterior. The low bound for its distribution function follows from (LC9). The two secant estimates now give the lower density, uniformly in the prices.

If a restricted priced maximum less the sum of maximal prices lies in $[-1,1]$ in $A$ units, some full entry is at least $-1$ in these units. On the oscillation event every full entry is above $-2$. The excursion penalty forces all these full optima to stay in the tube, so both matrices agree. Take $N>K$ sufficiently large for the estimates below.

On an odd connection prescribe one restricted entry on each side to have modulus at most $N^{-2}/2$. Each prescription has probability at least $cN^{-2}$ by Lemma 1 since $N^{-2}A/A_H$ is bounded and $A/A_H\ge c$. The product lower bound minus $N^{-16}$ is at least $c'N^{-4}$. Thus the odd requirements hold with probability bounded below at fixed $N$. Fix all rewards and odd connections on their requirements, of uniformly positive probability by independence of their counted layers and Lemma 8.1. Their exterior tests are independent of the prices. The even connections still have independent product laws in the box.

**Independence of the remaining variables, proved.** Write each odd same-side matrix as $a(i)+b(j)$ by using one row and column as references. It separates the optimization before it from the optimization after it, because the rectangular domain contains every pair of adjacent reward endpoints and each pair communicates inside the tube. More explicitly the contributions split at that matrix into the preceding maximum with outgoing price $a(i)$ and the following maximum with incoming price $b(j)$. Thus each even connection has on each side its own fixed lists of prices furnished by the neighboring rewards and adjacent halves of odd matrices. They are obtained by optimizing those rewards at each endpoint and omitting infeasible sites. They are nonempty since a maximizing free reward exists. No such list uses a terminal price or a weight in an even connection. Terminal prices enter only through the last reward, and $r_p$ only through the first.

Write $D_{\iota,Y}$ for the route value with every even matrix replaced by zeros, including $r_p$ and the top price $R_Y$ on side $\iota$. Let $Y_{j,\iota}$ be the optimized priced value on even connection $2j$ less the sum of its maximal prices, in $A$ units. Then the two route values excluding $U^*,V^*$ are exactly
$$
 D_{\iota,Y}+\sum_{j=1}^N Y_{j,\iota}.
$$
In particular, changing only even connection $2j$ from a zero matrix to its actual matrix changes the route value by $Y_{j,\iota}$ regardless of the other even matrices. The differences $X_j=Y_{j,L}-Y_{j,R}$ depend on separate intervals under the product law with odd connections and rewards fixed. We restrict these laws separately to the connection requirements, keeping the resulting measures unnormalized.

**The density on arbitrarily short intervals, proved under Lemma 1.** Let $h=K/(2N)$. On each even connection compute the two priced variables in the independent tubes using the fixed lists. Their laws on $[-h,h]$ each dominate $c\,dy$ by Lemma 1 since $h A/A_H\le C K/\sqrt N$, with $c$ independent of large $N$. There is no restriction here on how the prices vary from site to site. When both variables lie in this interval, the oscillation test implies every corresponding entry has modulus at most $h+N^{-2}/4\le K/N$, since a priced value less its maximal prices is between the smallest and largest entry. Therefore, except for mass $N^{-16}$, the tests hold and the restricted and full differences agree with $X_j$. Independence gives the unrestricted difference density lower bound $c^2h$ on $[-h,h]$ by convolution there. The restricted law of $X_j$ consequently dominates
$$
 \mu-\epsilon_j,\qquad
 \mu(dx)=c^2 h\mathbf1_{[-h,h]}(x)\,dx,\qquad
 0\le\epsilon_j\le\mu,\quad \epsilon_j(\mathbb R)\le N^{-16}.
$$
Indeed remove the positive part of the deficit relative to $\mu$. For two distinct indices the convolution now dominates $\mu*\mu-\epsilon_j*\mu-\mu*\epsilon_{j'}$, with density at least $c^4h^3-2c^2hN^{-16}\ge c^4h^3/2$ on $[-h,h]$. Use this convolution on the last two intervals. For a fixed $|x|\leq10B$ integrate each of the first $N-2$ differences on $|X_j-x/N|<h/(8N)$. Each interval lies in $[-h,h]$ and has restricted mass at least $c^2 h^2/(4N)-N^{-16}>0$. The residual $x-\sum_{j=1}^{N-2}X_j$ has modulus at most $2|x|/N+h/8<h$. By Fubini the law of $X_*=\sum_j X_j$ therefore dominates the product of these $N-2$ bounds times $(c^4 h^3/2)\,dx$ on $[-10B,10B]$. This holds on every Borel subset of the interval, however small.

**Signs and observability, proved.** Put $c_Y=D_{R,Y}-D_{L,Y}$. Each value differs from its side's sum of free maxima by at most $2B+B_0+(N+1)N^{-2}$. Hence $|c_Y|\le7B$. On the left, taking the maximizing path for $G$ as a trial for $F$ bounds $D_{L,F}-D_{L,G}$ below by the minimum of $R_F-R_G$ on the left outlet. On the right the analogous difference is bounded above by the maximum on that outlet. These prices differ by $\Delta(l)/A$ plus a common constant independent of $l$. The outlets are strictly outside $[l_-,l_+]$ on their respective sides. Monotonicity gives $c_G-c_F\ge g$. In computing $c_Y$ the common pin and the normalization at $Y$ cancel, so this is an observable quantity calculated with the exterior continuations. The difference of the two offers at $Y$, left minus right, equals $X_*+m^*-c_Y$. Thus (RB1) follows. With both paths on a single side their common ancestor at the last prefix rectangle excludes both a meeting in the cell and two distinct ancestors there. The endpoints in (RB1) lie in $[-9B,9B]$. The deterministic score bounds hold for every filling. We need uniqueness only for almost every actual draw and almost every filling, by the disintegration in §10.5, “Null sets in the path comparisons”. Given the rewards and the odd connections, the even restricted maxima on each side use disjoint tubes. Before imposing their requirements, each is a maximum of finitely many translates of sums with a density, so it has a density. Their difference and the sum $X_*$ therefore have densities, and further restriction preserves absolute continuity. This excludes both equality endpoints for each fixed filling. A tie-breaking rule for the reference paths can be fixed throughout. $\square$

**The fine band, proved under the frequency and age bounds.** At a fine level restrict the displaced measure to passing reports with both actual top stations in the bracket. On that event the actual raw difference lies in the interval of length $Ag$. For a fixed source and all weights except the two ranks, on success the difference equals $u_O-w_O$ plus a fixed continuation difference by (4.5). Thus the restricted displaced density is at most $CT^2 Ag$, by integration in the first uniform rank and $K_F\le1$. Since $a\ge c g$, it is at most $C T^2 A a$ even for arbitrarily small $g$. The discarded mass of outcomes with no such fine level is $O(P^{-10})$, using the actual top-position test and the report tests in both measures. For any last principal event sum this bound over all fine levels, without selecting a stopping time. The loss factor is at most $C\log P\cdot P^{27\zeta/5}\le P^{6\zeta}$ by $A\le CT$ and (9.3). This gives (MA3).

**Rate, proved from (MA5) and the reconstruction below.** Take failure fraction $1/16$ per test per experiment and drop the final $l$ indices. There are at least $J/2$ joint passes outside ordinary product probability $CP^{-\eta_1}$ with $J\ge c_J\log P$. For $\Lambda=1+c_*^2/(4C_a^2)$ put $\eta_*=\min(1,\eta_1,c_J\log\Lambda/(2l))$ and take $0<\zeta<\min(\gamma/16,\eta_*/48)$. Substitution in (MA5) gives $O(P^{-\eta_*/4})$ for the initial comparison, since the squared error terms are bounded by $C(P^{12\zeta-\eta_*}+(\log P)P^{6\zeta-10})$. The constant test and telescoping along $P,P^2,\ldots$ give convergence of the two-site masses to $\delta(d)$ at that power. The zero-filled initial box reconstruction in (R3) now gives (11.1) with $\rho=\eta_*/8$. By summing (4.7) the variance rate is $D(d)=d^2+2\delta(d)$ with $|k^{-1}\operatorname{Var} Z_k-D(d)|\le Ck^{-\rho}$. Apply [the endpoint calculation](02-endpoint.md) under (4.8) to obtain (11.4) at exponent $3\rho/32$ for arbitrary offsets. For the strict inequality above $d^2$, apply [the shifted-source argument](02-excess.md) to the same fine-level comparison.

## Recovering the profile

**Proved under the initial total variation comparison.** Suppose for every two separations $k_1,k_2$ in $[P,P^2]$ the ordinary and displaced reports at level zero satisfy (MA5) with right side $CP^{-r}$, $0<r<1/4$. The displaced masses $q_k$ then have $|q_{k_1}-q_{k_2}|\leq C'P^{-r}$ by testing at one and restoring the tails. Every $l\geq P$ belongs to some $[P^{2^a},P^{2^{a+1}}]$. Summing this sequence of errors gives a common limit $q$ and $|q_k-q|\leq C k^{-r}$. It is locally bounded since a fixed initial mass is bounded by the stationary second moments and (4.7).

Use $k_1=k_2=k$ and take $P=k$ for a pair at separation $k$ in $[-n,n]$, translating the grid with the left terminal. From the initial report fill the missing box by zeros and evolve the ordinary recursion to get $\widehat H$. For flags use the actual data. The ordinary error in absolute height is at most $4T_0$ throughout, by nonexpansion per layer and the bound one on each weight. In a marked experiment first compare with the ordinary array before zero filling. The modified step costs at most two plus the largest neighboring stationary increment in the relevant cones by (4.5). Its tail after summation over all sources and sites is at most $\min(C,Cn^C e^{-cu})$ at level $u$, by (LC3), the mass bound and the polynomial cutoff. Later updates preserve this error in the supremum norm. Its integral is $O(\log(2+n))$.

Pinning by subtraction at zero costs a factor two. With $\mathcal Z_n(h)_j=(h_j-h_0-dj)/\sqrt n$, apply the initial comparison to $G(\mathcal Z_n(\widehat H))$. Since $T_0\leq k^{9\gamma/20}$ and $9\gamma/20<1/16$, for the two-site measure $D_{ij}$ this yields
$$
 \big|D_{ij}(G\circ\mathcal Z_n)-q\,\mathbb E G(\mathcal Z_n(H))\big|
 \leq Ck^{-r}\|G\|_\infty+C n^{-7/16}\operatorname{Lip}_\infty G
 \tag{R3}
$$
for all bounded Lipschitz tests. For bounded $k$ the mass bound suffices. This is (11.1).

# The same observation gives strict excess

**Theorem, conditional on (4.7), (4.9), the insertion estimate, the fine-level tests below and (11.1).** For a compact interval of slopes take constants on the union with its reflection and its convex hull. Write $D(d)$ for the stationary variance rate, $V(k)$ for the variance of an increment over $k$ stations, and $q_k=D_{0k}(1)$ for the mass of the two-site measure. Then
$$
 D(d)\geq d^2+c
$$
uniformly on this interval. The proof uses (11.1) at the constant test. The scale estimates and proof of (11.1) must therefore precede this step. Their early lower bound is the one obtained by insertion, which has no dependence on the strict inequality.

## Shifted weights at a source

**Proved given the fine-level estimates.** Take $k$ large, $0\leq\beta\leq\alpha\leq1/8$. Use the experiment (4.5) of the release for terminals $0,k$, with two independent weights of the original law increased by $\alpha,\beta$. For each candidate $O=(x,-s)$, $0\leq s<T$, $-s\leq x\leq0$, retain the event that the two chosen ancestors are the prescribed marked sites, in order. Write $\nu$ for the sum of these restricted laws, retaining $O$. Thus $\nu(1)=\sum_{s<T}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)$ in (4.9). We use a polynomial time cutoff $T$ as specified below.

At fine level $i$, use the cells and observations of [the comparison](02-comparison.md). Let $a$ denote the probability, under fresh product sampling inside the box given the exterior and input, that the ordinary meeting belongs to that cell. Write $\Delta(l)$ for the raw difference of the two continuation scores from station $l$ on the upper cut, and let
$$
 I=[\Delta(l_+),\Delta(l_-)],\qquad g=|I|/A_i .
$$
The two bracketing stations are fixed before the interior is sampled. Use the following two consequences of the fine-level tests.

1. Except for $\nu$-mass $Ck^{-10}$, at least half the levels have $a\geq c_0g$, both arms meet the upper cut between the bracketing stations, and the two continuations from each bracketing station are feasible.
2. Each cell has at most $CT_i^2$ candidates, $A_i\leq CT_i$, $T_i\leq k^{9\zeta/5}$, and the forward cones of $O(\log k)$ steps from the two marks are inside the box for large $k$.

On these levels the actual raw difference lies in $I$ by switching paths at an intersection. There is a short way of estimating the probability of this constraint that requires only an absolutely continuous weight law.

**A bounded part of one density, proved.** Choose $M<\infty$ with $\mathbb P(f_0(\omega)>M)<1/4$. Take $m=\lceil (2K_0+12)\log_2 k\rceil$. For any fixed source the probability there is a path starting at its first mark and having all $m$ next arrival weights outside $\{f_0\leq M\}$ is at most $2^{-m}$ by the path count. All these arrivals are ordinary, and every success has $s\geq k-1$. Summing over $O(T^2)$ sources costs at most $C k^{-10}$ for the polynomial cutoff $T=\lfloor k^{K_0}\rfloor$. All possible arrivals lie inside the box by (9.4) since $m=o(\sqrt{T_i})$, $W_i\geq c\sqrt{T_i}$ and $T_i\geq c k^\zeta$.

On a remaining success the two arms are disjoint by exchange and uniqueness. Take the first vertex $z$ in the next $m$ steps of the first arm with $f_0(\omega_z)\leq M$. Fix a possible prefix ending there, of length $j$, and expose all variables except that arrival. On the event in question the first optimum equals the best value constrained to visit $z$, a fixed number plus $\omega_z$. The second equals the best value avoiding $z$, which is fixed. The conditional probability of the difference lying in $I$ together with these constraints is at most $M|I|$. This uses the fresh product law before imposing any requirement on the selected cell. The $j-1$ previous arrivals on the prescribed prefix must all have densities above $M$, at cost at most $4^{1-j}$ after integration. Sum $2^j4^{1-j} M|I|$ over $1\leq j\leq m$.

Hence the restricted density at that cell and exterior is at most $C T_i^2 A_i g\leq C' T_i^2 A_i a$. The estimate also holds for $g=0$. Integrate over the exterior and sum over cells. The integral of $a$ is at most one since the ordinary meeting can be in at most one cell. Average over the fine levels, so each nonexceptional outcome is counted with weight at least $1/2$. Consequently
$$
 \sum_{s<T}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)
 \leq C k^{27\zeta/5}+Ck^{-10}\leq C' k^{6\zeta}.
 \tag{EX1}
$$

**Fine levels, proved under the frequency and prefix estimates.** The original probability estimate for the marked measure uses the kernel $K_F$. For (EX1) include the shifted pair as an additional possible old realization for the ordinary probability test. Each fixed shifted experiment uses the ordinary product array before imposing the success event. Thus the polynomial union over the deterministic list of sources still applies. In Lemma 9.1 the single change is bounded by $2+\max(|H_l-H_{l-1}|,|H_{l+1}-H_l|)$, and the intervening geodesics off that step still use the ordinary array. In (10.1) the modified step costs at most $C/A_i$ and permits the same stay. Use the successful old realization for the normalization in (10.2). For the comparison in (10.3) evolve the old array in the same option as the fresh path under test. This distinction allows the maximizing paths of the two options to differ. The changes of the input heights cost $C\log k=o(A_i)$ on the stated tests. Interior resampling to force an ordinary meeting uses unshifted product sampling. The exterior interval is independent of the interior and no slack at a prescribed bin endpoint is needed. All estimates are for each fixed pair of shifts with common constants. They give the integrated bound by Tonelli. No simultaneous event over all shifts is required.

## Concluding the estimate

**Proved under the inputs of the theorem.** Use the choices $\rho=\eta_*/8$ and $0<\zeta<\eta_*/48$ at the end of [the comparison](02-comparison.md), so $|q_k-\delta(d)|\leq C k^{-\rho}$ by (11.1) and $6\zeta<\rho$. Use $T=\lfloor k^{K_0}\rfloor$ in (4.9), with $K_0$ sufficiently large for the original age estimates and larger than $12/\gamma_4+4$, where $\gamma_4$ is the exponent in (4.9). The same fine band serves for the displaced mass and for (EX1). The shifted experiment is used only for the latter, so it requires no new age estimate.

Reflect in the diagonal for a negative slope. This preserves the variance and hence $q_k$ by (4.7). Set $B=k^{-(\rho+6\zeta)/2}$, integrate (EX1) on the triangle $0\leq\beta\leq\alpha\leq B$ and use (4.9). Since $V(k)-V(k-1)=d^2+2q_k$,
$$
 q_k\geq |d|B+\tfrac12B^2-C kT^{-\gamma_4}-C k^{6\zeta}B^2.
$$
The two errors and $k^{-\rho}$ are $o(B)$. For every $d_*>0$ one sufficiently large fixed $k$ gives $\delta(d)\geq d_*B/2$ for $|d|\geq d_*$. Summing the variance identity gives $D(d)=d^2+2\delta(d)$. For $|d|\leq d_*$ use $V(k+1)-V(k)\geq c_{\rm ins}>0$ for $k\geq1$ by [insertion](../../../unified/kpz-unified-short.tex#L3874-L4129), with $d_*=\sqrt{c_{\rm ins}/2}$. This proves the assertion.

# Brownian comparison by moving the last endpoint

Let $H=(H_i)_{i\in\mathbb Z}$ be a random height profile, possibly depending on a large even integer $n$. Assume stationary increments $J_i=H_{i+1}-H_i$ of mean $e$ with $\|J_0\|_2\leq C$. Put $Y_i=H_i-H_0-ei$ and
$$
 P(h)_i=(h_i-h_0-ei)/\sqrt n\qquad (|i|\leq n).
$$
At the translation of site $j$, let $Q^{j,t}_l$ equal $H_{l+1}$ for $l<j$, $H_j+tJ_j$ for $l=j$, and $H_l$ for $l>j$. For finite signed measures $A_{lj}$ on profiles, with $l<j$, assume the translation identity
$$
 \mathbb E\left[J_j\int_0^1 T(Q^{j,t})\,dt\right]
 =e\mathbb E T(H)-\sum_{l<j} A_{lj}(\partial_l T)+r_j(T),
 \qquad |r_j(T)|\leq Cn^{-2}\operatorname{Lip}_\infty(T).
 \tag{E1}
$$
Only tests on $[-n,j]$ with $-n<j<n$ are required. They are $C^1$, invariant under constant additions and have bounded first partials. For $0<\delta<1/4$ assume there is a number $q_n$ and there are nonnegative errors $\eta_{lj}$ such that
$$
 \left|A_{lj}(g\circ P)-q_n\mathbb E g(P(H))\right|
 \leq\eta_{lj}(\|g\|_\infty+\operatorname{Lip}_\infty g),
 \qquad
 \max_{-n\leq l<n}\sum_{l<j<n}\eta_{lj}\leq Cn^{1-\delta}.
 \tag{E2}
$$
The test $g$ may vary with the pair. For signed measures this hypothesis controls the sum of errors before cancellation across pairs.

**Proposition, proved under (E1) and (E2).** Write $D_n=e^2+2q_n$. If $\sup_n|q_n|<\infty$, $D\geq0$ and $|D_n-D|\leq Cn^{-\delta}$, then on every grid of $m+1$ ordered sites of $[-n+1,n]$ the vector of consecutive increments of $Y/\sqrt n$ differs from that of $\sqrt{D/n}\,W$ by at most
$$
 C\left(\sigma\sqrt m+n^{-\delta}m\sigma^{-2}\right)
 \tag{E3}
$$
in expectations of all functions that are one-Lipschitz in the supremum norm of the partial sums, for $0<\sigma\leq1$. Here $W$ is standard two-sided Brownian motion pinned at zero. Constants depend only on the constants in the assumptions and the bound on $|q_n|$. The variance estimate below precedes any bound on $q_n$.

The lattice inputs are the ordered translation identities of released LPP (4.8) and FPP (10.10). In the test at $j$ put every earlier observation one station to its left. During the translation these observations are exactly at the desired sites. Before the translation stationarity shifts the whole vector one step, giving exactly the same earlier observations and the new last endpoint. Thus the mean slope contributes a scalar Taylor remainder. Only consecutive differences and their Gaussian counterparts are needed.

## The endpoint identity

**Proved under (E1).** Fix distinct $-n<a_0<\cdots<a_{k-1}\leq j<n$. Let $X_j=(Y_{a_0},\ldots,Y_{a_{k-1}},Y_j)/\sqrt n$ and write $u$ for the last unit vector. Let $f$ be invariant under adding a constant to all arguments, with bounded second and third partials. Number the arguments from $0$ to $k$ and put $h=e/\sqrt n$. Define
$$
 z(Q)=(P(Q)_{a_0-1}-h,\ldots,P(Q)_{a_{k-1}-1}-h,P(Q)_j).
$$
Then
$$
\begin{aligned}
 \mathbb E[f(X_{j+1})-f(X_j)]
  ={}&\frac{e^2}{n}\int_0^1 t\,\mathbb E f_{kk}(X_{j+1}+th u)\,dt\\
     &-\frac1n\sum_{i<k}A_{a_i-1,j}(f_{ik}\circ z)
     +\frac{r_j(f_k\circ z)}{\sqrt n}.
\end{aligned}
\tag{E4}
$$
For nonintegrable absolute levels the formula uses differences only. In applications all differences have second moments.

Indeed use $T=f_k\circ z$. The pin does not affect $T$ or its derivatives. Along the segment its arguments modulo constants are $X_j+tJ_j u/\sqrt n$. Divide (E1) by $\sqrt n$ and integrate this derivative, obtaining the difference between $f(X_{j+1}+hu)$ and $f(X_j)$. By stationarity $z(H)$ has the law of $X_{j+1}+hu$ modulo constants. To see this, use $H_{a_i-1}-ea_i$ and $H_j-ej$ as the unpinned numerators and shift all indices up one. Subtract the difference between $f(X_{j+1}+hu)$ and $f(X_{j+1})$. For $w(t)=f(X_{j+1}+th u)$ the scalar remainder is $w'(1)-w(1)+w(0)=\int_0^1t w''(t)\,dt$, for either sign of $e$.

**Variance, proved under (E1)–(E2) and finite second moments.** Take $k=1$, $a_0=0$ and $f(x)=(x_1-x_0)^2$. The two second derivatives are constant. Summing (E4) from $j=0$ to $b-1$ gives
$$
 \left|\frac{\mathbb E Y_b^2}{n}-\frac{b}{n}D_n\right|\leq Cn^{-\delta}
 \qquad(1\leq b\leq n).
 \tag{E5}
$$
There is no error term proportional to $|q_n|$.

## Comparison with one Gaussian step

**Proved under the hypotheses of the proposition.** Let $M_2$ bound the second partials, $M_3$ their Lipschitz constants in the supremum norm and $M_1$ the Lipschitz constants of the first partials. Replace the signed measures in (E4) using (E2). Their ordinary terms combine since $\sum_{i<k} f_{ik}=-f_{kk}$, and their arguments have the law of $X_{j+1}+hu$ modulo constants. Replacing this vector and the arguments of the scalar remainder by $X_j$ costs at most $CM_3 n^{-3/2}$ in total because only the final coordinate moves. The function of the normalized profile in (E2) has Lipschitz constant at most $M_3$. A centered Gaussian increment $\zeta$ of variance $D/n$, independent of the profile, gives the same second derivative term by Taylor expansion. Consequently
$$
\begin{aligned}
 &\left|\mathbb E f(X_{j+1})-\mathbb E f(X_j+\zeta u)\right|\\
 &\quad\leq C\left[M_3n^{-3/2}+M_2 n^{-1-\delta}
       +\frac{M_2+M_3}{n}\sum_{i<k}\eta_{a_i-1,j}
       +M_1 n^{-3}\right].
\end{aligned}
\tag{E6}
$$

To prove (E3), enumerate the sites $a_0<\cdots<a_m$. Smooth the given function of the $m$ successive differences by adding independent $N(0,\sigma^2)$ variables to these differences. In both laws the error is at most $2\sigma\sqrt m$ by the maximal inequality for Gaussian partial sums. The unsmoothed test is Lipschitz with constant two in the supremum norm of the site values, since partial sums subtract the first value. A change in any one observed site changes at most two differences with coefficients of modulus one. The same holds at an intermediate step, with all later completed sites moving by the same amount as the current endpoint. Move each derivative onto the Gaussian density of the differences. The first and second directional derivatives of that density along these vectors have first norms at most $C/\sigma$ and $C/\sigma^2$, respectively, by the one- and two-coordinate Gaussian integrals. Taking a finite difference in all the site values at once inside each integral uses the original Lipschitz bound two. This gives $M_1+M_2\leq C/\sigma$ and $M_3\leq C/\sigma^2$, independently of $m$. Averaging over independent future Gaussian gaps preserves the estimates.

For $a_{k-1}\leq j\leq a_k$ take the consecutive differences through $a_{k-1}$, use $Y_j/\sqrt n$ as the current last value and complete that gap with independent Gaussian increments over $a_k-j$ steps. All subsequent gaps are Gaussian and independent. Average the smoothed test over this remaining Gaussian randomness. Comparing $j$ to $j+1$ uses (E6) with the common future from $j+1$ onward. At the start of a new gap the moving coordinate duplicates the preceding one, so the two constructions agree exactly at the join. Over the entire telescoping sum there are at most $2n$ steps. For each earlier site the indices $j$ are distinct, so the sum of its errors is at most $Cn^{1-\delta}$ by (E2). Hence (E6) sums to at most $Cn^{-\delta}m\sigma^{-2}$. This proves (E3).
## The stationary row in LPP

**Proved under the preceding estimates.** Apply (E1) with $e=d$, $r_j=0$ and $A_{lj}=D_{lj}$ by (TR5) and (TR7). By (R3) use $\eta_{lj}=C((j-l)^{-\rho}+n^{-7/16})$ with $\delta=\rho$ in (E2) and $q_n=q$. The identity (4.7) is the variance identity at the end of the age argument. Thus $D=d^2+2q$ and $|V(k)/k-D|\leq C k^{-\rho}$. Positivity and strict excess follow from the preceding section.

For a profile of radius $N$, take $n=2N$ and a rounded uniform grid including both endpoints and zero with $m\asymp n^{\rho/4}$ gaps in (E3). Use $\sigma=1/m$. Subtracting the value at zero costs a factor two in the Lipschitz constant in partial sums. The normalized error on the grid is at most $C(m^{-1/2}+n^{-\rho}m^3)$. By (LC3) the eighth norm of the maximum displacement from the left endpoint on one gap is at most $C\sqrt{n/m}$ in original units. The Brownian law has the same bound by reflection. Summing eighth moments over the gaps gives normalized error $C m^{-3/8}$. This proves (11.4) at rate $3\rho/32$ for every supremum with fixed offsets, since it is one-Lipschitz in the full profile.

For two slopes $d<e$ take the same weights in the directional limits. The comparison by switching at adjacent sites used to prove those limits orders the uncentered spatial increments. Thus the first norm of the difference of the centered increments over $n$ sites is at most $2n|d-e|$. Interpolation with the fourth moment bound $C\sqrt n$ in (LC3) gives a second norm at most $C\sqrt n(\sqrt n|d-e|)^{1/3}$. Factor the squares in $V(n)$ and take $n$ comparable to $|d-e|^{-1}$ for small differences. This proves local Hölder continuity of $D$.

# Curvature by two tilts at the same height

For each interior label $d$, let $v=-b'(d)$, $p=d+b(d)$, $A=A_T(p)$ and $W=w_T(p)$. Take the terminal station $j$ nearest to $vT$. Use the arrival kernel $K^d$ defined in [the reduction](01-assembly.md). The centered stationary row $Z^e$ at slope $e$ is independent of the subsequent weights.

**Conditional proposition.** Assume (LC1) of [the scale bounds](01-scales.md), the stationary recursion with the means in released (12.1), (4.3), (7.2), (7.3) and the comparison (11.4) with rate $\xi>0$. Assume $D>0$ is locally Hölder with a positive lower bound on each compact label interval. Then $b''$ and $-f''$ are locally Hölder, bounded above and away from zero on compact interior intervals. Moreover $A\asymp T^{1/3}$ and $W\asymp T^{2/3}$ there. All constants below are uniform on a fixed compact interval of slopes with a fixed compact enlargement.

The clipped Brownian tilt is the one in the history paper on [universality](../../../agents/astra-universality/results/universality.tex), source label power. The second difference argument is adapted from released §12. Both tilt sizes below use the same path estimates at the original slope.

Let $G$ be independent Brownian motion of variance rate $D(d)$ on the real line and define
$$
F(z):=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+G(i/A^2)+zi/A^2\right\}.
$$
All maxima here range over feasible starts. For $e=d+z/A$ stationarity gives exactly
$$
P(z):=\frac{T}{A}[b(d+z/A)-b(d)]+\frac{jz}{A^2}
=\mathbb E\max_i\left\{K^d_{0,T}(i,j)/A+Z^e_i/A+zi/A^2\right\}.
\tag{B6}
$$
There are constants $z_0,\epsilon>0$ such that
$$
\sup_{|z|\le z_0}|P(z)-F(z)|\le C A^{-\epsilon},\qquad
\sup_{|z|\le z_0}\sum_{l=0}^3|F^{(l)}(z)|\le C,\qquad F''(0)\ge c.
\tag{B7}
$$

**Localization, proved under the stated inputs.** By (7.3), $K^d_{0,T}(i,j)/A\leq X-c|i|/W$ simultaneously in $i$, with $\mathbb P(X>x)\leq C e^{-cx}$ for $x\geq1$. Here and below the rounding of $j$ costs a bounded additive constant. The trial at zero has uniformly bounded moments of all orders by (7.2). By (LC1) we can absorb $|zi|/A^2$ in half the penalty for a sufficiently small fixed $z_0$. In the shell $lA^2\leq |i|\leq2lA^2$, (4.3) bounds the probability that the row divided by $A$ exceeds $c'l$ by $Ce^{-c''\sqrt l}$ for any fixed $c'>0$. The same estimate holds for Brownian motion. In fact the trial has a stretched exponential lower tail by (7.2). Summing the shell bounds over dyadic $l\geq L$ and integrating, the cost of restricting either maximum to $|i|\leq LA^2$ is at most $Ce^{-cL^\theta}$ in second norm for some $\theta>0$. To see the moment bound directly, the fourth norm of the excess on a shell before applying the tail estimate is at most $C(1+l)$, so Cauchy–Schwarz absorbs this factor. The same estimates bound all moments of the full maxima. Take $L=(\log(2+A))^{2/\theta}$. In (11.4) send all unused offsets to $-\infty$ by dominated convergence for each fixed lattice size. Apply the estimate at $e$ conditionally on the slab, then use the same Brownian sample with coefficient $\sqrt{D(d)}$ instead of $\sqrt{D(e)}$. With $\nu>0$ a Hölder exponent of $\sqrt D$, the errors are bounded by
$$
C\left(e^{-cL^\theta}+ A^{-2\xi}(1+L)^{1/2}+A^{-\nu}\sqrt L\right).
$$
One may reduce $\xi$ to at most $1/4$. Every $0<\epsilon<\min(2\xi,\nu)$ works in (B7).

**A positive second derivative, proved under the stated inputs.** Restricting to radius $L$ in Brownian coordinates gives an expectation $F_L$. On $[-2L,2L]$ addition of drift $z$ has density $\exp(z[G(2L)-G(-2L)]/D(d)-2Lz^2/D(d))$, by the normal increment densities. The $l$th derivative divided by the density has second norm at most $C_l L^{l/2}$ under this tilt. Apply this density to the difference of the two maxima underlying $F_{2L}-F_L$. The previous truncation estimate and Cauchy–Schwarz bound the differentiated difference by $C_l L^{l/2}e^{-cL^\theta}$. Sum on dyadic radii starting with the bounded derivatives at radius one. For every finite $T$ the sum stops once all starts are included.

Let $\psi(x)=(-R)\vee(x\wedge R)$ for a fixed $R$ large enough to include both starts $i=\pm\lfloor W\rfloor$ in units $A^2$. For all large $T$ these three trials including zero are feasible, since $W=o(T)$ and $v$ ranges over a compact interior interval. The normalized separation of the outer two is bounded below by (LC1), and their expected normalized scores are bounded below by (7.2). Replacing $zx$ by $z\psi(x)$ can only decrease the symmetric second difference of the maximum at zero. Indeed the sum at opposite signs optimizes over an unordered pair with added reward $|z|$ times its separation, and clipping contracts separations.

Write $G(x)=G^\perp(x)+N\psi(x)$ where $N=(G(R)-G(-R))/(2R)$ is centered normal of variance $D(d)/(2R)$ independent of the residual by zero covariance. Before averaging $N$, the expected clipped maximum as a function $u$ of its coefficient is convex and $R$-Lipschitz. Its distributional second derivative is a positive measure $\mu$ of mass at most $2R$. The clipped mean is $u$ convolved with the density $\phi$ of $N$. Its symmetric second difference at some fixed large radius $a$ is at least one by testing the two extreme starts in opposite directions and using $F(0)\le C$. Thus
$$
\int \big(\phi*(a-|\cdot|)_+\big)(w)\,\mu(dw)\ge1 .
$$
The integrand is bounded by $a$ and tends uniformly to zero at infinity as the variance ranges in a compact positive interval. Hence $\mu$ gives a fixed positive mass to a fixed compact interval. The clipped second derivative at zero is $\int\phi\,d\mu\ge c$. The contraction proves the last bound in (B7).

**Comparing the tilts, proved under the stated inputs.** Write $Q_d(x):=[b(d+x)+b(d-x)-2b(d)]/x^2$. For $0<u\le z_0$ equation (B7) gives
$$
\frac{T}{A^3}Q_d(u/A)= F''(0)+O(u+A^{-\epsilon}u^{-2}).
\tag{B8}
$$
For a given small $x>0$ choose the first dyadic $T$ with $A_T\ge x^{-1/(1+\epsilon/4)}$. By $A_T\geq cT^{1/4}$ from (4.1) and (LC1), and $A_{2T}\leq CA_T$ from (LC1), we have $u=xA\asymp A^{-\epsilon/4}$. Apply (B8) at $u$ and $u/2$ for this same $T$. With $\tau=\epsilon/(4+\epsilon)$ we obtain
$$
Q_d(x)>0,\qquad |Q_d(x/2)/Q_d(x)-1|\le Cx^\tau .
$$
This uses neither differentiability of $b$ nor a bound on variation of contact directions.

On a compact interval of slopes choose one sufficiently small $x_0$ so that $Cx_0^\tau<1/2$. Continuity gives positive upper and lower bounds on $Q_d(x_0)$. Sum logarithmic differences at $x_l=2^{-l}x_0$. The quotients converge uniformly at rate $Cx_l^\tau$ to a continuous positive function bounded away from zero. Moving second differences onto test functions shows this is $b''$ in distributions and hence classically, by integrating twice. Since $b$ is 1-Lipschitz, $|Q_d(x_l)-Q_e(x_l)|\le4|d-e|/x_l^2$. Taking $x_l\asymp |d-e|^{1/(2+\tau)}$ gives Hölder exponent $\tau/(2+\tau)$. Work on a larger interval to include the endpoints. Each contact is now uniquely $v(d)=-b'(d)$ by the supporting inequality. Each interior velocity has a supporting slope by concavity. Inverting $v(d)$ gives $f'(v(d))=d$ and $-f''(v(d))=1/b''(d)$ with the same local Hölder exponent, since the inverse of $v(d)$ is Lipschitz on each compact subinterval of its range.

Finally take $u=A^{-\epsilon/4}$ in (B8) at every large $T$. Since $Q_d(u/A)\asymp1$, this gives $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$.

# Verifying the three lattice estimates

**Correspondence of estimates.** In the lattice argument use (LC1), (LC3), (LC5), (LC11) and the uniform spatial and lower bounds in the layer proof for (4.3) and (7.1)–(7.3). Equations (4.5)–(4.9) are (TR4), the definition of the two-site measure and the limits of (TR5) under (TR7). For (7.10)–(7.12) use (P3) and the additive rectangles that follow it. The separation argument gives (7.14) and Corollary 7.9, and the short high intervals give Lemma 8.1. The grid and (R1)–(R2) give (9.3)–(9.8) without a terminal height test. Use (FC1) and (PX2)–(PX5) for the exterior and interior tests. The reconstruction (R3) and the stationary row estimate give (11.1) and (11.4). The fixed-pair exponential bound in the layer proof gives (11.9). The law of the stationary update gives (12.1) by taking means.


**Variance and normalization, proved under the lattice estimates above.** The departure limits have the law of the reversed stationary increments, by their construction in time layers. The strict excess argument and the stationary row estimate therefore give $D=d^2+2q>d^2$ and $|V(m)/m-D|\leq Cm^{-\rho}$. The definitions give $\lambda\beta^2=2\alpha$ and $\beta D=2\alpha^2$.

**Tightness, proved under the path estimates.** Fix an integer $R\ge2$ and work on $|s|,|t|,|x|,|y|\le R$, $t-s\ge1/R$. In this paragraph all tight random multipliers and positive constants may depend on $R,v,F$. Apply the simultaneous spatial and path estimates of the layer argument on a window of $\lceil4RN\rceil$ steps, using fixed enlargements when needed. Values are bounded and spatially Hölder at common time cuts, with tight multipliers. For a path of $H>0$ steps with one endpoint in the spatial window the centered score in our units is at most
$$
 X(H/N)^\theta-c(N/H)^\theta\,\operatorname{diam}_x\pi
$$
for $X$ tight and some $\theta>0$, by (7.1). Short connections of $H$ steps with the free endpoint rounded along speed $v$ have optimal scores at least $-Y(H/N)^{1/4}$ with $Y$ tight. Indeed, for dyadic $a\le H<2a$, cover the window by $C_R(N/a)^{5/3}$ overlapping boxes of time length $4a$ and width $C_Ra^{2/3}$ in stations relative to speed $v$. Time origins spaced $a$ steps and spatial origins spaced $a^{2/3}$ suffice. The fixed-radius version of (7.2) costs $C_R\exp[-c_R(z(N/a)^{1/12})^\gamma]$ per box at threshold $C_Rz(a/N)^{1/4}$ in our units, for some $\gamma>0$ and $z\ge1$. The sum tends to zero uniformly in $N$ as $z\to\infty$ by geometric growth of $N/a$. Bounded $a$ use bounded weights.

Shorten a long pair by $H=o(N)$ steps at one end following speed $v$ up to rounding. Concatenation gives one comparison by the short connection. For the converse, remove these steps from an optimizer. Its remainder has bounded upper score by the path bound, so the removed piece has bounded lower score in probability uniformly in the pairs. The same path bound makes its diameter $O_{\mathbb P}((H/N)^\theta)$ and its score at most $X(H/N)^\theta$. Its cut thus differs from the rounded position by at most that diameter plus $O(N^{-2/3})$. Spatial Hölder continuity on a fixed enlargement gives an error tending to zero in probability, uniformly for $H\le o(N)$. Shortening two nearby pairs to their common time interval now gives equicontinuity in probability. Interpolation preserves it by convexity since cells have diameter $O(N^{-2/3})$ and all relevant corners are eventually feasible. The compact exhaustion gives tightness.


For simultaneous reversal with the endpoints interchanged, arrival sums turn into departure sums. Their difference is at most one, which vanishes after rescaling.

**Single pairs, proved.** At fixed scaled endpoints of positive duration take the nearest lattice pair at duration $m$ and station velocity $w$. The latter tends to $v$. Use the supporting slope $f'(w)$, which belongs to a fixed compact interval. The centered score $L-mf(w)$ then has the fixed-pair exponential estimate in units $A_m(f'(w))\asymp m^{1/3}$ by the layer argument and the two tilts at a single height.

**One profile, proved.** On each starting cut use the stationary differences there with slope $d$ subtracted, independent of the later layers. Pin at the station nearest scaled position zero and divide by $\alpha N^{1/3}$. At every fixed spatial radius the last-coordinate comparison for Lipschitz functions gives convergence to Brownian increments. Indeed for a station interval of length $n$ the normalization by $\sqrt n$ has limiting variance rate $D$. In the new units the rate is $\beta D/\alpha^2=2$. The eighth moment estimate (LC3) gives tightness under linear interpolation by the continuity criterion. The pinned output has the same law up to a shift of the spatial mesh by at most one station. This proves the required marginal convergence on both cuts. The next theorem applies.

# Identifying the limit of a lattice field

Write $[i,l]=(i,l-i)$ for station $i$ on time layer $l$. Write $L_{l,k}(i,j)$ for the maximum sum over paths with station increments zero or one, counting arrival weights on layers $l+1,\ldots,k$. Suppose the vertex weights are independent with the same law. Let $f$ be the limiting mean per step at station velocity $v$ and set
$$
 d=f'(v),\qquad b(d)=f(v)-vd,\qquad
 \lambda=-f''(v),\qquad
 \alpha=(D^2/(2\lambda))^{1/3},\quad
 \beta=(2D/\lambda^2)^{1/3}.
$$
Here $0<v<1$ and $\lambda,D>0$. Scale layer $l$ to time $l/N$ and station $i$ there to $(i-vl)/(\beta N^{2/3})$. On feasible lattice pairs of positive duration set
$$
 M_N=\frac{L_{l,k}(i,j)-d(j-i)-b(d)(k-l)}{\alpha N^{1/3}} .
$$
Use zero on the remaining grid points and multilinear interpolation in the four original indices. The domain of convergence is all $s<t$, with local uniform convergence in all four coordinates.

**Identification theorem, proved under the three lattice estimates.** Assume the following.

1. These fields are tight. The law of each subsequential limit is invariant under simultaneous space-time reversal with endpoints interchanged.
2. For each fixed pair of rescaled endpoints with $s<t$, take the nearest lattice endpoints and put $m=k-l$, $w=(j-i)/m$. The centered value $m^{-1/3}(L_{l,k}(i,j)-mf(w))$ has exponential tails at fixed thresholds in the limit, uniformly in the chosen endpoints. More precisely for $a\geq1$ the limiting upper probability of absolute value above $a$ is at most $Ce^{-ca}$ with fixed $c,C>0$. The function $f$ has the stated second derivative at $v$.
3. At every fixed duration there are input profiles pinned by subtracting their height at zero and independent of that slab. In rescaled coordinates these inputs and the corresponding outputs pinned in the same way both converge marginally on compact sets to a two-sided Brownian motion of variance rate two. The output is the maximum of input plus the normalized arrival kernel over feasible starts.

Then $M_N$ converges to the directed landscape in the following convention. For independent standard two-sided Brownian rows let $L_m^{\rm Br}(u,v)$ be the maximum sum of their increments on a subdivision of $[u,v]$ into $m$ consecutive intervals, allowing zero lengths. The Airy sheet $S$ is the limit in law on compact spatial sets of
$$
 S_m(x,y)=m^{-1/3}\{L_m^{\rm Br}(2m^{2/3}x,m+2m^{2/3}y)-2m-2m^{2/3}(y-x)\}.
$$
The directed landscape is a continuous random field. Over an interval of length $h$ its kernel has the law of $h^{1/3}S(h^{-2/3}x,h^{-2/3}y)$. The kernels are independent over disjoint open time intervals and almost surely compose by maximization simultaneously at all cuts. These properties determine the law. The limits defining the sheet and the [GUE edge law](04-gue.md) both exist as part of the conclusion. The latter is the one-point law at unit duration and zero spatial displacement.

The proof below uses the [single-input comparison](04-transition.md), the [comparison for a family of inputs](04-pair.md) and the [Brownian construction](04-brownian.md). These are proved separately. All the arguments after the three lattice hypotheses are given here. For the identity of this sheet with the alternative construction by Airy lines see [Dauvergne, Ortmann and Virág, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7).

## 1. The limiting kernels

**Single pairs, proved.** Let $P$ be a subsequential limit, in time-first order. Space-time translation invariance follows by approximating translations by lattice translations. Independent kernels over consecutive intervals follow by using the same rounded boundary for adjacent intervals. Superadditivity at an intermediate site passes on a countable dense set and then everywhere by continuity. For $x,y\in\mathbb R$, $s<t$ and $a\geq1$, we have
$$
 \mathbb P\left(\left|P(s,x;t,y)+(y-x)^2/(t-s)\right|>
       a(t-s)^{1/3}\right)\leq Ce^{-ca}.
 \tag{CL1}
$$
Indeed the deterministic term $m(f(w)-f(v)-d(w-v))/(\alpha N^{1/3})$ tends to $-(y-x)^2/(t-s)$ by the quadratic expansion and $\lambda\beta^2=2\alpha$. Tightness and convergence to a continuous field justify all rounding and interpolation here and below.

**Bounds on rectangles, proved.** Normalize times by an arbitrary fixed duration $t$, space by $t^{2/3}$ and scores by $t^{1/3}$. The inequality (CL1) retains its form. In these units the supremum of the absolute parabolically corrected kernel on each product of two unit spatial intervals at times zero and one has an exponential tail with uniform constants. The two vertical scores from $(-1,z)$ to $(u,z)$ and from $(u,z)$ to $(2,z)$ have a common lower bound with exponential negative tail, uniformly in $0\leq u\leq1$ for every fixed $z$.

For the first assertion translate and shear the two intervals onto $[0,1]$. Evaluating at positions shifted by velocity $b$ and adding $2b(y-x)+b^2(t-s)$ preserves (CL1) and superadditivity. For bounded endpoint boxes with time gap at least one a simultaneous lower bound follows by dyadic approximation. At mesh $a_j=2^{-j-4}$ round starting times up and ending times down, move one more mesh inward and round positions down. Between levels the gaps in time are between $a_j/2$ and $a_j$ and the spatial moves are at most $a_j$. By (CL1), among the $O(4^j)$ possible links at each end, all scores exceed $-C[a_j+(a+j)a_j^{1/3}]$ except on a set of probability $Ce^{-ca}$ over all levels. Include the finitely many initial pairs at threshold $-Ca$. Sum and use continuity. This proves the lower and vertical assertions. For the upper bound on a unit square subtract the two exterior lower bounds from $P(-1,0;2,0)$ by superadditivity. The remaining parabolic correction is bounded.

**Exit estimate, proved.** For endpoints $(0,x),(1,0)$ with $|x|\leq r/2$ suppose a maximizing path exits the strip $[-r,r]$ in normalized coordinates. Cutting it at the first crossing and attaching exterior paths implies the limiting inequality at some $u\in[0,1]$ and $z=\pm r$
$$
 P(0,x;1,0)+P(-1,z;u,z)+P(u,z;2,z)
 \leq P(0,x;2,z)+P(-1,z;1,0).
 \tag{CL2}
$$
~~~
time         -1             0            u             1             2
z             o--------------------------o---------------------------o
                                        / \
x                            o---------/   \
0                                           -----------o
~~~
The extensions in (CL2) join the crossing to the two exterior times. All five durations are at least one.

More precisely apply the inequality at the first crossing vertex in the lattice, with $O(N^{-2/3})$ spatial rounding at the exterior sites. The event that such an inequality holds at some vertex contains the exit event. Along a locally uniform coupling any subsequence on which it holds has a further convergent subsequence of crossing positions, starting positions and times, giving (CL2). With probability at least $1-C(1+r)e^{-ca}$ the left side is at least $-r^2/4-3a$ and the right side at most $-r^2/2+2a$, by the rectangle bounds and a cover of starts by unit intervals. Take $a=r^2/40$ to get limiting upper probability $Ce^{-cr^2}$ for the exit. Increase $C$ for bounded $r$.

**All cuts, proved.** Fix rational endpoints in space and three rational times. Compact maxima at the middle time converge in law together with the full score by continuity and vanishing mesh. By the exit estimate, after translating and rescaling, their difference is zero in the limit with probability tending to one as the compact radius tends to infinity. Use monotonicity in the radius and superadditivity. For simultaneous cuts fix an integer $R\geq1$, bound all times and endpoint positions by $R$, and take $z\in[j,j+1]$. Put $a=-R-1$, $b=R+1$. For the first piece we have
$$
 P(s,x;u,z)\leq P(a,0;b,j)-P(a,0;s,x)-P(u,z;b,j).
$$
The second piece has the corresponding bound using $P(a,j;b,0)$. The lower rectangle estimates and (CL1) summed over integer $j$ bound each right side by $-j^2/(b-a)+C_R\log(2+|j|)$ with almost surely finite $C_R$. Thus the maximum over cuts is continuous on every compact subset of $s<u<t$ by uniform confinement. Equality on the countable set extends to all cuts.

## 2. The stationary input and independence across a spatial cut

**Second terminal, proved.** In the lattice let $Y_N$ be the unpinned output at the prescribed duration $t$ and $K_N$ its kernel. If an optimizer for terminal $y$ starts at $i\geq R$ in scaled coordinates, then
$$
 Y_N(y+1)-Y_N(y)\geq K_N(i,y+1)-K_N(i,y)
 \geq K_N(R,y+1)-K_N(R,y).
 \tag{CL3}
$$
Use consistent rounding. For large $N$ the two pairs from $R$ are feasible. The paths from $R$ to $y+1$ and $i$ to $y$ intersect. Swapping tails proves the second inequality and the remaining feasibility. The left side is tight by hypothesis. At fixed $R$ the right side converges to $(2(R-y)-1)/t+O_{\mathbb P}(1)$ as $R$ increases, by (CL1). Thus the iterated upper limit of the probability vanishes. Use $-R,y-1$ for the other side. On every finite set of terminals we can now restrict starts to a compact set, pass to the limit using independent inputs and let the compact set increase. The limiting maximum is attained by logarithmic growth of the corrected scores from the rectangle estimate. Repinning proves the stationary Brownian assertion for $P$.

**Separation, proved.** Use either $P$ or a rational-time Brownian limit $Q$ from (BL1). At duration one in normalized units let $B$ be the independent Brownian input and $\Delta=K_1B-B$, $K=P,Q$. At the cut zero consider the increments of $B$ internal to each closed half-line and the values of $\Delta$ at distance at least $r$ on that side. The total variation distance of the joint law from the product is at most $Ce^{-cr^2}$.

For any finite list of left terminals $y\leq-r$ restrict the starts to $x\leq-r/2$. The probability that this changes some answer is at most $Ce^{-cr^2}$, by the Brownian exit estimate in the next section summed over unit terminal intervals. Truncate also to a large compact, incurring vanishing additional error for this list. Use the reflected truncation on the right. In the approximations refresh independently the opposite side of the medium for each half-line. At the dividing line assign each lattice vertex to just one side. For Brownian rows use independent increments on disjoint horizontal intervals. The two new sets of restricted answers, after subtracting input heights at their terminals, are independent and have the original restricted marginal laws.

In each original or refreshed left experiment all maximizing paths with both endpoints left of $-r/2$ are bounded on the right by the rightmost maximizing path from $-r/2$ to $-r/2$. Indeed the coordinatewise maximum and minimum of two paths preserve the sum of scores. For Brownian paths use the two envelopes of the ordered lists of subdivision points, whose total score is unchanged by sorting at each row boundary. Thus, apart from vanishing mesh errors, a single fixed diagonal pair suffices to test for crossing zero. Its probability is bounded by $Ce^{-cr^2}$ by (CL2) or by the exterior connections proved for (BL1). Use consistent inward rounding of the truncation or a slightly smaller radius for the containing paths. Do the same on the right. Agreement of the truncated answers holds for both sides except for these four exit events. Pass to the limit in bounded continuous tests on finite lists, then let the compact truncation increase. Bounded continuous tests give the total variation bound by regularity of finite-dimensional laws. It extends to whole records by countable dense evaluations and continuity. Translation proves the assertion at every cut.

# From a stationary Brownian motion to the law of one evolution

Let $K$ stand for each of two continuous random kernels $P,Q$ on the set $s<t$. It suffices throughout to take rational time cuts, in which case continuity means continuity in the two spatial arguments. All durations and translations in time can likewise be taken rational. Write $K_t(x,y)=K(0,x;t,y)$, let $K_tf(y)=\sup_x(f(x)+K_t(x,y))$, and denote interchange of $x,y$ by $\top$. At time zero use the identity map. Let $B$ be an independent two-sided Brownian motion of variance rate two pinned at zero. A **finite input** takes prescribed real values on a nonempty finite set and equals $-\infty$ elsewhere. At repeated sites take the largest value.

**Theorem, proved under the following hypotheses.** Suppose that each kernel satisfies the following conditions.

1. Its law is invariant under time and space translations. On consecutive time intervals it has independent kernels and composes by taking the maximum over the common spatial coordinate. For each $t>0$ the transpose has the law of the spatial reflection.
2. In units $t,t^{2/3},t^{1/3}$ of time, space and height, on every product of unit spatial intervals the supremum of the absolute parabolically corrected kernel $|K_1(x,y)+(x-y)^2|$ has tail at most $Ce^{-ca}$ at $a\ge1$, with constants independent of $t>0$ and the intervals. Here and below $K_1$ in normalized units denotes the rescaled slab, with no assumption of scale invariance.
3. For every $t>0$, $K_tB-(K_tB)(0)$ has the law of $B$.
4. In the same normalized units let $\Delta=K_1B-B$. At each deterministic cut $b$ take the increments of $B$ internal to each closed half-line and the changes $\Delta$ on that side at distance at least $r\ge1$ from $b$. The joint law of the two records differs from the product of its marginals in total variation by at most $Ce^{-cr^2}$.

Then for every $T>0$,
$$
 (B,P_TB)\ \overset{\rm law}=\ (B,Q_TB),\qquad
 P_T f\ \overset{\rm law}=\ Q_T f .
 \tag{RC1}
$$
The first equality concerns the two paths including their absolute heights. The second holds for each finite input $f$ and for each continuous $f$ of at most linear growth, one at a time.

The input is a stationary Brownian motion. We compare how far it can be shifted vertically between two independent profiles, updating one of them for a short time. At a given location one only has to observe the Brownian input or its image, unless both constraints nearly bind. The relevant probability is controlled by three ordered Brownian motions.

## Compact localization

**Change and localization, proved under conditions 1 and 2.** On every prescribed normalized unit interval of terminals and for an input $B+\phi$ with $\phi$ deterministic and $b$-Lipschitz in normalized units, the absolute change has supremum tail $C_b e^{-c_b a}$ at $a\ge1$. The probability of some maximizing start at distance greater than $r\ge1$ from its terminal is at most $C_b e^{-c_b r^2}$. Indeed, in the start interval translated by the integer $j$ from the terminal interval, the penalty is at least $(|j|-1)_+^2$. Use condition 2 for that interval and the diagonal trial, and reflection for Brownian oscillation on their common span. Thresholds a small multiple of $a+j^2$ cost $C_b e^{-c_b(a+j^2)}$, since $(a+j^2)^2/(1+|j|)\ge c(a+j^2)$. Sum over $j$, using the diagonal trial at a small multiple of $r^2$ and $|j|\ge r-1$ for the exit bound. Enlarge constants for bounded thresholds. The same box bound summed over integer pairs gives a logarithmic envelope for the parabolic errors at each fixed duration, hence compact confinement for locally bounded sets of terminals with inputs bounded above by a common linear envelope and bounded below at one fixed site.

## Current and boundary increments

**Drift, proved under conditions 1 to 3.** Write $B_m(x)=B(x)+mx$ for real $m$. For every $t>0$,
$$
 K_t B_m-(K_t B_m)(0)\ \overset{\rm law}=\ B_m,\qquad
 \mathbb E (K_t B_m)(0)=tm^2/4 .
 \tag{RC3}
$$
Fix $l>0$, put $Y=K_t B$ and $D(f)=\exp(m(f(nl)-f(0))/2-m^2nl/4)$. Both $D(B),D(Y)$ have mean one. Under $D(B)$ the expectation of $|\log(D(B)/D(Y))|$ is bounded by $C_{m,t}$ by the change estimates at $0,nl$, since the tilt adds drift $m$ on $[0,nl]$. Under $D(Y)$ the $n$ output blocks of increments of length $l$ are independent Brownian blocks of drift $m$. For a bounded test, the event that the empirical mean deviates by more than $\epsilon>0$ from this expectation has probability $p_n\to0$. Under $D(B)$ its probability is at most $e^a p_n+C_{m,t}/a$ for every $a>0$. Send $n$, then $a$, to infinity. Boundedness transfers convergence of means. Extending the input drift to the line changes this average by $o(1)$ in expectation by summing the exit bounds for both inputs by distance to the ends. Spatial stationarity identifies every full-drift block with the same law. Varying $l$ proves the increment assertion.

The mean is additive in time by composition, repinning and independence of the next slab. Completing the square in the starting variable and subtracting $B(mt/2)$ gives an error of expected absolute value $O(t^{1/3})$ from $tm^2/4$. Indeed condition 2 is uniform after translating only the start box for the corrected score, so the zero-drift sum of the compact localization estimate applies. Divide the estimate at time $nt$ by $n$. No distributional shear symmetry is used.

**Observed intervals, proved under conditions 1 to 4.** Put $g=h^{3/5}$, $l=h^{19/30}$ and write $O(h^\infty)$ for $O_A(h^A)$ for every $A>0$ as $h\downarrow0$. Condition 4 separates records across a deterministic cut with clearance $l$ to this accuracy since $l/h^{2/3}=h^{-1/30}$. For $R=P,Q,Q^\top$, let $Y=R_hB$. On a deterministic interval $[p,q]$, possibly a singleton, put
$$
 U_a=Y(p)-B(p-a),\quad Z=(Y(x)-Y(p))_{p\le x\le q},\quad V_a=B(q+a)-Y(q).
$$
The triple at $a=g$ is within $O(h^\infty)$ in total variation of the product of its marginals. For every pair $R,R'$ the laws of $U_g^R$ and $-V_g^{R'}$ agree to that accuracy.

For a measurable test $|\phi|\le1$ write
$$
 F_\phi(u,v)=\mathbb E\left[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}\right],\quad
 L(u)=F_1(u,0),\quad N(v)=F_1(0,v).
$$
Use formal Taylor series, with $\simeq$ meaning that each fixed coefficient differs by $O(h^\infty)$ uniformly in the interval and test. We have
$$
 F_\phi(u,v)N(u)L(v)\simeq\mathbb E\phi(Z).
 \tag{RC4}
$$
Indeed add $B(p-l)-Y(p-2l)$ and $Y(q+2l)-B(q+l)$ to the two outer increments. The sums are independent exterior Brownian increments of variance $4l$, independent of $Z$. By cutting at $p-l,q+l$ the additions have laws $V_l,U_l$ independently of each other and of the triple to the required accuracy. Cauchy–Schwarz on a coupling gives the coefficient errors since $\|U_l\|_k+\|V_l\|_k\le C_k\sqrt l$ for every fixed $k\ge1$ by compact localization.

At $p=q$, the sum $U_l+V_l=B(p+l)-B(p-l)$ gives cancellation and $F_1(z,z)=1$, hence $LN\simeq1$. Differentiate (RC4) in $u$ and then set $u=v=z$. Gaussian centering gives
$$
 L'/L\simeq-N'/N\simeq\partial_u F_1(z,z)
 =\mathbb E\left[(Y(p)-B(p))e^{z(B(p+l)-B(p-l))-2lz^2}\right]\simeq hz^2 .
$$
For real $|z|\le1$ the exponential adds drift $2z$ on $[p-l,p+l]$. Extend to the line using compact localization for both inputs and then (RC3). Every fixed derivative of the expectation is uniformly bounded on this real interval by Gaussian moments and Cauchy–Schwarz. Order-$j$ forward differences at zero with step $h^A$ have error $O_j(h^A)$ after division by $h^{Aj}$, giving the coefficient assertion for arbitrary $A$.

Thus $L(z)\simeq N(-z)\simeq\exp(hz^3/3)$, and (RC4) gives $F_\phi(u,v)\simeq L(u)N(v)\mathbb E\phi(Z)$ at scale $l$. The same cuts at $p-l,q+l$ separate the triple at $l$ from the two exterior Brownian increments to accuracy $O(h^\infty)$ in total variation. Increasing $l$ to $g$ therefore convolves both outside coordinates with independent centered normals of variance $2(g-l)$ up to the stated error, also for the marginals. A unit bounded test after convolution has order-$k$ derivatives in those coordinates bounded by $C_k g^{-k/2}$. Its Taylor polynomial at zero through degree $k-1$ matches in expectation by the moment identities, and each expected remainder is $O_k((l/g)^{k/2})$. Arbitrarily large $k$ gives the two total variation assertions.

**Switching, proved.** Compare the pairs
$$
 (+)\quad(X,Y)=(B,S_hB),\qquad
 (-)\quad(X,Y)=(-Q_h^\top(-B),B),\qquad S=P,Q.
$$
Partition a deterministic interval into polynomially many consecutive closed cells of length $2g$. Start with $X$. Observe one path on a whole cell, then either continue on the next cell or skip one cell and switch. Decisions may use all past observations. Subtract the first observed height from both paths throughout. The two record laws agree to $O(h^\infty)$ in total variation uniformly in the rule.

For each possible run of one path $C$ from $p$ to $q$, consider its incoming, internal and outgoing increments
$$
 C(p)-B(p-g),\qquad (C(x)-C(p))_{p\le x\le q},\qquad B(q+g)-C(q).
$$
These have product law to the stated error, by the preceding result or independent increments. The interior is Brownian. A switch adds the outgoing increment and the next incoming one.

To justify this use for random runs, replace runs by independent triples in decreasing order of possible starts. At start $p$, the decision to start there and all earlier data including the previous outgoing increment use changes through $p-2g$ and Brownian increments through $p-g$. A fixed candidate triple uses changes from $p$ on and increments from $p-g$ on. Split at $p-g$. For each possible $q$ test the resulting law against the indicator of this start and end times a bounded record test, integrating the already replaced future. For the first run omit the past and the incoming increment. Summing over $q$ implements a single Brownian simulation until the rule ends the run, with an independent outgoing increment drawn then, since that increment is never used to decide the end. Only polynomially many pairs $p,q$ occur. In this simulation the visible jumps from $X$ to $Y$ have laws $U_g^S$ and $-V_g^{Q^\top}$ respectively convolved with a centered normal of variance $2g$. In the opposite direction use $V_g^S$ and $-U_g^{Q^\top}$. Each pair matches by the preceding result.

## A moving cut

**Comparison, proved under conditions 1 to 4.** Fix $T>0$. Let $L=L_0+c_1$ and $V=V_0+c_2$. Each of $L_0,V_0$ has a law of bounded density relative to $B(x)-|x|$, and the two shifts $c_1,c_2$ are deterministic. Sample these independently and use independent profiles and kernels for all distinct factors below. Constants may depend on $T$, these bounds and shifts, and the two field laws. For $S=P,Q$, write
$$
 H_{A,U}(X,Y)=\big[\inf(U-Y)-\sup(A-X)\big]_+,\quad
 J_S(s)=\mathbb E H_{Q_{T-s}L,-S_s^\top V}(B,B),\qquad 0\le s\le T.
$$
Here $H$ is the Lebesgue length of the interval of shifts $c$ satisfying $A\le X+c$ and $Y+c\le U$ everywhere. For $0<h\le T-s$ set $A=Q_{T-s-h}L=A_0+c_1$ and $U=-S_s^\top V$. Composition and $\sup(K_t f+g)=\sup(f+K_t^\top g)$ give
$$
 J_S(s+h)-J_S(s)=\mathbb E_+ H_{A,U}(X,Y)-\mathbb E_- H_{A,U}(X,Y).\tag{RC6}
$$
The two experiments are those of the switching estimate with independent barriers.

Put $\Lambda=\log(1/h)$, $\eta=\sqrt g\,\Lambda^2$, $M=2g\lceil\Lambda^2/(2g)\rceil$, and $I=[-M,M]$. The variable $W=1+|A(0)|+|U(0)|+|X(0)|+|Y(0)|$ bounds the length and every admissible $|c|$ even for tests on a set containing just zero. It has uniform exponential tails by the change estimate, so events of probability $O(h^\infty)$ contribute $O(h^\infty)$ in expected lengths. All the following estimates are uniform in $s$.

**Local comparison, proved.** For an event of increments of $A,U$ on $[x-1,x+1]$ and independent auxiliary variables, let $p$ be its probability with independent Brownian increments replacing both barriers. Uniformly in $x$ and durations in $[0,T]$ its actual probability is at most
$$
 h^{-o(1)}p^{9/10}+O(h^\infty).
 \tag{RC7}
$$
Bound the initial densities and restrict maximizing starts to $[x-D,x+D]$, $D=\Lambda^{2/3}$. By compact localization this costs $O(h^\infty)$ for both initial drifts and for zero drift, since the covering factor $C(1+t^{-2/3})$ is absorbed by $\exp(-cD^2/t^{4/3})$ for $0<t\le T$. Subtract input levels at $x$. On this interval the joint density for the piecewise linear drifts has tenth norm at most $e^{CD}$ by the Gaussian increment density, splitting at zero if necessary. Apply Hölder, undo the restriction at zero drift and use condition 3 in both orientations. At duration zero no exit estimate is needed. The same proof with one barrier gives the estimate used for $G_i$ in (QP4).

**Order of three motions, proved.** For three independent variance-two Brownian motions started in order with gaps at most $a\le1$ and with drifts bounded by $b$, the probability of keeping order over a unit interval is at most $C_b a^3$. Use $0<a\le1$, the zero case following by a limit. Subtract the middle initial position and increase both initial gaps to $2a$. In zero drift the density on ordered endpoints $z_1<z_2<z_3$ for paths with no collision is $\det[p(z_j-u_i)]$ with $u=(-2a,0,2a)$ and $p$ the variance-two normal density. Indeed in the signed sum over permutations, swapping the tails of the first colliding pair cancels all paths with a collision by the strong Markov property. Bounded drifts multiply by at most $C_b e^{C_b\sum |z_j|}$ by completing the square. Replace the third row by the sum of the outer rows minus twice the middle, then subtract the middle from the first. In the $L^1$ norm with weight $e^{C_b|z|}$ these rows cost $C_b a^2$ and $C_b a$ by the first two Gaussian derivatives, while the middle costs $C_b$. Expand and integrate. The same proof with two rows gives $C_b a$.

**Comparison, proved.** Outside probability $O(h^\infty)$, on $[-M-2,M+2]$ the four profiles oscillate by at most $\eta$ over distances $6g$ and $|X-Y|\le\eta$. Also for $|x|\ge M-6g$ we have $A(x)\le-5|x|/8$, $U(x)\ge5|x|/8$, $|X(x)|,|Y(x)|\le |x|/8$, and all feasible shifts on $[-M,M]$ have $|c|\le M/8$. For the oscillations use reflection and (RC7), since $\eta^2/g=\Lambda^4$ absorbs the polynomial cover. For exterior bounds sum Brownian and the tails for changes of height on physical unit intervals at a small multiple of $|x|$. Test at zero for the bound on shifts and the uniform second moment of the length.

Discard barriers for which $\inf_{[-M,M]}(U-A)<40\eta$. If a shift is feasible then at some cell endpoint $x$ the gap is at most $42\eta$ and the length is at most $43\eta$. On $[x-1,x+1]$ we have $A\le B+c+\eta$ and $U\ge B+c-\eta$. Consequently the increments of $A,B,U$ from $x$, lifted respectively by $-46\eta,0,46\eta$, stay ordered there. Under replacement the two independent sides each cost $C\eta^3$. By (RC7) the discarded expected length is at most
$$
 C(1+M/g)\eta^{1+54/10}h^{-o(1)}+O(h^\infty)
 =h^{33/25-o(1)} .
$$

For surviving barriers and $|z|\le M/2$ put $c=z-X(-M)$. Start with $X$. Test $X+c\ge A$ on observed $X$ cells and $Y+c\le U$ on observed $Y$ cells. At the right endpoint continue unless the corresponding margin $U-X-c$ or $Y+c-A$ is at most $10\eta$. In that case skip one cell and switch. The initial margin exceeds $10\eta$. Each oscillates by at most $2\eta$ per cell, and their sum is at least $39\eta$. The observed margin thus stays above $8\eta$ and implies the omitted test. At a switch it stays between $6\eta$ and $12\eta$ on the skipped cell, so the other is at least $27\eta$ there. This gives both tests on the skip and restarts the induction. Hence passing the tests implies feasibility on $[-M,M]$, giving $|c|\le M/8$ and thus feasibility outside as well. Conversely every feasible shift passes and has $|z|\le M/4$. Apply the switching estimate at fixed $z$ conditional only on the barriers, integrate and sum (RC6) over the successive intervals of length $T/n$. The choice $z=c+X(-M)$ has Jacobian one and the integration length $M$ preserves the $O(h^\infty)$ errors. The total discarded expectation tends to zero. Since $J_S(0)$ is independent of $S$, this gives

$$
 \mathbb E H_{L,-V}(B,P_TB)=\mathbb E H_{L,-V}(B,Q_TB).\tag{RC9}
$$

## Recovery of the law

**Conclusion, proved under (RC9) and the localization above.** Let $E$ be the continuous sublinear functions with norm $\sup_x|f(x)|/(1+|x|)$. Brownian motion is in $E$ almost surely by reflection on dyadic intervals. Its support is all of the pinned subspace. Indeed this space is separable by division by $1+|x|$. Two independent Brownian paths in a common small ball of positive mass show by their difference divided by $\sqrt2$ that every ball about zero has positive mass. Translation by a pinned compactly supported piecewise linear function preserves equivalence of laws by the Gaussian increment density, and these functions are dense.

Thus (RC9) holds for deterministic $L,V\in-|\cdot|+E$. Condition the two initial profiles on shrinking balls about the pinned targets, take $c_1=L(0)$ and $c_2=V(0)$. The extrema are confined to a common random compact by sublinearity of $B,S_TB$ from (RC3) and the linear terms. Testing at zero dominates lengths by an integrable variable. Now use for $n\ge2$ and nonempty finite lists of real sites and prices
$$
 L_n=\max(-n-|\cdot|,a-n|\cdot|,\max_i(l_i-n|\cdot-x_i|)),\qquad
 V_n=\max(-n-|\cdot|,\max_j(v_j-n|\cdot-y_j|)).
$$
The suprema decrease to the corresponding maxima over the prescribed sites since on the common compact the penalties diverge off these sites. By monotone convergence, for $S=P,Q$ the same function of $a$ is obtained,
$$
 \mathbb E\left[-\max_j(v_j+S_TB(y_j))-\max(a,\max_i(l_i-B(x_i)))\right]_+ .
$$
Its negative right derivative at zero is the probability of $B(x_i)\ge l_i$ for all $i$ and $S_TB(y_j)<-v_j$ for all $j$. Difference quotients are bounded by one. These events determine the joint law of $(B,S_TB)$ by continuity. Condition $B$ on shrinking balls and use independence and continuity of the action from $E$ to local uniform convergence to obtain equal output laws for every pinned input in $E$, hence all of $E$ by height translation. Clipping a continuous input of at most linear growth between $-n,n$ gives inputs in $E$ under a common linear upper bound. Compact confinement thus gives the claim for all such continuous inputs. Finally approximate an input taking values $a_i$ at finitely many sites $x_i$ and $-\infty$ elsewhere by $\max(-n,\max_i(a_i-n|\cdot-x_i|))$. Compact confinement and continuity give locally uniform convergence of the output to the finite maximum, since a maximizing start lies within $O(1/n)$ of a site on each compact output window.

# One pair of stationary inputs determines the joint law

Let $P,Q$ be continuous random kernels in space and time, with time-stationary laws, independent increments on disjoint time intervals and composition by maximization. A kernel acts on a profile by $Kf(y)=\sup_x(f(x)+K(x,y))$. The transpose $K^\top$ interchanges the spatial variables. Write $K_t$ for duration $t$ and use the identity at zero. We use the uniform parabolic and localization estimates in [the transition argument](04-transition.md), including the Brownian increment law and the local estimate (RC7). A Brownian motion here is two-sided, pinned at zero, with variance rate two. Repinning means subtracting the value at zero.

For continuous $b,a$ with limiting slopes at both infinities $b_0<a_0$, put
$$
 T_ba(x)=b(x)+\sup_{u\leq x}(a(u)-b(u)).
$$
Let $B,A$ be independent Brownian motions with drifts zero and one. Suppose the pair $(B,T_BA)$, repinned in each component, is stationary under simultaneous $Q_t$ evolution and repinning for every $t>0$.

**Proposition, proved under these hypotheses.** If $P_t f$ and $Q_t f$ have equal laws for every fixed continuous function $f$ of at most linear growth and every $t>0$, then $P$ and $Q$ have equal field laws. If the hypotheses hold at rational time cuts only, with continuity in both spatial coordinates, the conclusion holds on those cuts.

Dauvergne and Zhang, [§§3.2 and 4](https://arxiv.org/pdf/2412.13032v3), compare one short interval when several inputs are present. We use their comparison with a single common upper profile. Its image gives every required score when the relevant differences are locally constant. On the remaining event a Taylor expansion has zero mean linear term, since the law for each single input is already known. This permits an estimate using just three Brownian motions and one near maximum.

## The Brownian pair

**Reversibility, proved.** For independent Brownian $a,b$ with drifts $a_0>b_0$, define the unpinned functions by
$$
 c=T_ba,\qquad d=a+b-c\,.
 \tag{QP1}
$$
After subtracting their respective values at zero, these are independent Brownian motions with drifts $a_0,b_0$. Indeed $W=a-b$ and $a+b$ are independent. With $S(x)=\sup_{u\leq x}W(u)$, it suffices that $2S-W$ has the law of $W$ after repinning.

For a two-sided nearest-neighbor walk with up probability $p>1/2$, the process $S-W$ is stationary and reversible. Its transitions are up with probability $1-p$, down with probability $p$ and holding at zero in place of a down step. The geometric masses with ratio $(1-p)/p$ give detailed balance. The increments of $2S-W$ are $+1$ on up steps or holds of this process and $-1$ on down steps. Reading the transitions backwards therefore gives independent increments with the original walk law, since in reverse a down step or hold has conditional probability $p$ in every state.

Use time step $1/n$, spatial step $2/\sqrt n$ and $p=1/2+(a_0-b_0)/(4\sqrt n)$ for large $n$. The functional central limit theorem applies by the bounded vanishing steps and convergence of the means and variances. In passing the running maxima to the limit, the chance that the centered fluctuations exceed half the drift at some negative time with modulus at least $M$ is at most $C e^{-cM}$, by the exponential maximal inequality on successive intervals $[2^jM,2^{j+1}M]$ in reversed time. The same holds for the Brownian limit. Thus one can truncate the past on each compact window, since its first value is tight.

**Two identities, proved.** In (QP1),
$$
 b(x)=c(x)+\sup_{u\geq x}(d(u)-c(u)),\qquad
 T_bT_a f=T_cT_d f
 \tag{QP2}
$$
for $f$ with limiting slope greater than $a_0$. In the first identity the supremum is $-S(x)$, attained when $W$ next reaches $S(x)$. For the second expand both maxima. For fixed $u\leq x$ the equality reduces to
$$
 \max_{u\leq z\leq x} W(z)
 = S(u)+S(x)+\max_{u\leq z\leq x}\{W(z)-2S(z)\}.
$$
If $S$ is constant there this is immediate. Otherwise use the first visit to $S(u)$ in the interval.

In particular a common row of lower drift preserves the pair. For independent Brownian $a,b,e$ of strictly decreasing drifts, write $c=T_e b$, $d=b+e-c$. By (QP2) the row $T_e$ takes $(b,T_ba)$ to $(c,T_cT_da)$. By (QP1), after repinning, $c$ and $T_da$ are independent copies in law of $b$ and $a$. Repinning at intermediate stages does not affect the final repinned outputs.

## Brownian order and a family of inputs

For the following estimates we use the order bound for three Brownian motions proved in [the transition argument](04-transition.md).

Fix $k\geq1$. Let $R$ be Brownian of drift one and let $D_i,V_i+|\cdot|$, $1\leq i\leq k$, be Brownian of drift zero, all independent of each other and the kernels. Repin
$$
 R_i(x)= R(x)+\sup_{u\geq x}(D_i(u)-R(u)).
 \tag{QP3}
$$
By (QP1) and (QP2), each pair $(R_i,R)$ has the prescribed stationary law. Only the pair law is used. Subtracting a constant from a profile in what follows never changes its increments.

## Replacing one time interval

Fix $T>0$, $0<h\leq T$, $0\leq s\leq T-h$, and set
$$
 H_i=Q_s R_i,\qquad H=Q_s R,\qquad G_i=P_{T-s-h}^\top V_i,
 \qquad z_i=\max_x (H_i+G_i)(x).
$$
Here and below use independent kernels in successive intervals, common to all inputs on each one. For $K=P,Q$ use a fresh kernel of duration $h$ and write
$$
 Z_i^K=\max_y(K_hH_i(y)+G_i(y)).
$$
We test $Z^K$ by a bounded $C^2$ function $\Phi$ with bounded first and second derivatives. We may also multiply by any measurable function of $(R_i,V_i)_{i\leq k}$ bounded in modulus by one. Throughout put
$$
 \Lambda=\log(1/h),\qquad M=\Lambda^2,\qquad
 g=h^{3/5},\qquad \eta=\sqrt g\,\Lambda^2.
$$
An error $O(h^\infty)$ is bounded by $C_j h^j$ for every fixed $j>0$. All estimates are uniform in $s$.

**Localization, proved under the parabolic and Brownian bounds.** Up to probability $O(h^\infty)$ all maxima defining $z_i,Z_i^K$ lie in $[-M,M]$, and on this interval
$$
 |K_h H_i-H_i|,\ |K_h H-H|\leq\eta
$$
with every maximizing start within $g$ of its terminal. In fact $H_i$ after repinning is Brownian of drift zero, and $H$ has drift one. Their repinned laws persist under $Q$. For $K=P$ use the individual transition laws. The absolute levels at zero have exponential tails by the change bound for Brownian inputs. The profiles $G_i$ differ from $V_i$ on each unit interval by a quantity with uniformly exponential tail. Summing these bounds and Brownian reflection at a small multiple of the distance to zero gives the exterior claim, including the bound at zero. On the compact interval use the change and exit bounds on $O((1+M)h^{-2/3})$ windows. Both $\eta/h^{1/3}$ and $g/h^{2/3}$ grow as positive powers of $1/h$. 

**Probability of variation, proved.** Let
$$
 E_i=\{y\in[-M,M]:H_i(y)+G_i(y)\geq z_i-2\eta\}.
$$
Call the event that $H-H_i$ is nonconstant on $[y-g,y+g]$ for some $i$ and some $y\in E_i$ the event $F$. We claim
$$
 \mathbb P(F)\leq h^{12/25-o(1)} .
 \tag{QP4}
$$
Cover $[-M,M]$ by intervals of radius $g$ with $O(1+M/g)$ prescribed centers $x$. For a given $i$ use the pair law to represent the increments of $H_i,H$ by those of $B,T_BA$. Over $[x-2g,x+2g]$ the oscillations of $B,A,G_i$ are each at most $\eta$ except with probability $O(h^\infty)$ by reflection and (RC7). If the event occurs here, then $B+G_i$ is within $4\eta$ at $x$ of its maximum on $[x-1,x+1]$. Moreover the running maximum of $A-B$ increases somewhere within $2g$ of $x$. Consequently $A-B$ at $x$ is within $2\eta$ of its maximum on $[x-1,x]$.

Replace increments of $G_i$ by independent Brownian increments on this window as in (RC7). On the left half, reading backwards from $x$, the three motions $A,B,-G_i$ in increments stay in increasing order after adding $0,5\eta,10\eta$, respectively. This costs $C\eta^3$. On the independent right half $B+G_i$ stays below its initial value plus $4\eta$, at cost $C\eta$. Thus the original probability for this window is at most $h^{-o(1)}(C\eta^4)^{9/10}+O(h^\infty)$. The union bound gives (QP4), since $(3/10)(18/5)-3/5=12/25$.

**Cancellation, proved.** Condition on the initial profiles and the two exterior kernels. On $F^c$, up to the localization error,
$$
 Z_i^K=\sup_{y\in E_i}\{K_h H(y)+H_i(y)-H(y)+G_i(y)\}.
 \tag{QP5}
$$
Indeed every maximizer is in $E_i$, and the two inputs differ by a constant on the interval containing both optimizing starts. For empty $E_i$ assign value zero to the right side. This expression has the same conditional law as a vector for $P,Q$ by the single-input hypothesis. The localization errors cost $O(h^\infty)$ in bounded tests after averaging.

On $F$, first clip each $Z_i^K-z_i$ to $[-\eta,\eta]$. This costs $O(h^\infty)$ in the bounded test after averaging, by localization. Now expand $\Phi$ to first order at $z$. The conditional expectations of the linear terms agree exactly because each clipped coordinate has the same conditional law for the two choices of $K$. Each remainder is bounded by $C\eta^2$. Thus the total error is
$$
 C\eta^2\mathbb P(F)+O(h^\infty)\leq h^{27/25-o(1)}.
$$
Take $h=T/n$ and sum over $n$ successive replacements. Composition now gives equality in law of the two vectors
$$
 \left(\sup_{x,y} \{R_i(x)+K_T(x,y)+V_i(y)\}\right)_{i=1}^k,
 \qquad K=P,Q,
 \tag{QP6}
$$
jointly with all the initial profiles.

## Recovering the field

**Proved.** Fix real pairs $(x_i,y_i)$ and $m>1+\max_i|x_i|$. Let $p(x)=\max(-m,\min(m,x))$. For integers $n\geq2$, take targets for $R,D_i$ equal, up to pinning, to
$$
 x+n p(x),\qquad -n|p(x)-x_i|,
$$
and targets for $V_i$ equal to $\max(-n|y-y_i|,-n-|y|)$ up to pinning. Each target for $D_i$ minus the target for $R$ is decreasing, so (QP3) returns exactly the $D_i$ target after repinning.

These data belong to the joint support in the norm $\sup_x|f(x)|/(1+|x|)$ after subtracting deterministic drifts. This follows from independent Brownian support in the pinned sublinear space proved in [the support argument](04-transition.md) and continuity of (QP3). Indeed for perturbations of size $\delta<1/4$ of the displayed targets the maximizing $u\geq x$ satisfies $|u|\leq C_{n,m}(1+|x|)$ by comparison with $u=x$ and the linear drift gap. Thus the error after repinning is at most $C_{n,m}\delta(1+|x|)$. The suprema in (QP6) are continuous at these inputs in this norm by the quadratic penalty, logarithmic error and negative linear term in the last profile. Conditioning the initial profiles on shrinking balls, then restoring their known constants, gives (QP6) with these deterministic data. As $n$ tends to infinity the objectives decrease to the scores at $(x_i,y_i)$, because all maxima are confined to a common compact by the case $n=2$ and the penalties diverge off the given pairs. This determines every fixed-duration kernel law. Independence on adjacent intervals and composition give all joint laws on finitely many time cuts. Continuity determines the whole field.

# The diagonal in the GUE convention

Let $L_m(0,t)$ be Brownian last passage through $m$ standard Brownian rows as in [(BL1)](04-brownian.md). Let $H_m$ have density proportional to $\exp(-m\operatorname{Tr}(H_m^2)/2)$ on the real vector space of Hermitian $m$ by $m$ matrices. The unordered eigenvalues of $\sqrt m H_m$ have joint density
$$
 C_m \prod_{i<j}(u_i-u_j)^2 \prod_i e^{-u_i^2/2}
$$
on $\mathbb R^m$. Write $\lambda_m=\sqrt m\,\lambda_{\max}(H_m)$ for the largest coordinate. Indeed repeated eigenvalues lie in the zero set of the nonzero discriminant polynomial. At a simple diagonal matrix, unitary conjugation by a tangent skew-Hermitian matrix $A$ gives off-diagonal entries $(u_j-u_i)A_{ij}$ besides the diagonal variations $du_i$. Each complex off-diagonal coordinate contributes the square of the spacing to the real Jacobian. Unitary invariance of Euclidean volume gives the same factor at every eigenbasis. Integrating over the compact space of bases modulo coordinate phases contributes a constant, as does forgetting the ordering.

**Proposition, proved.** For $m\geq1$, $t>0$ the law of $L_m(0,t)$ is that of $\sqrt t\,\lambda_m$. Consequently, if the intrinsic comparison identifies all subsequential Brownian limits with the same unit-duration marginal, then this marginal is the weak limit of $m^{1/6}(\lambda_m-2\sqrt m)$. Equivalently this is the weak limit of $m^{2/3}(\lambda_{\max}(H_m)-2)$, the GUE Tracy–Widom law in the stated convention.

We give a one-variable distribution calculation with the heat kernels of [Warren, equations (36)–(37) and Proposition 8](https://arxiv.org/pdf/math/0509720). No asymptotics or transition-density theorem are needed for this statement.

**Reflection, proved.** For ordered initial points $x_1\leq\cdots\leq x_m$ set $X_1(t)=x_1+b_1(t)$ and for $2\leq i\leq m$ set
$$
 X_i(t)=x_i+b_i(t)+\max_{0\leq s\leq t}(X_{i-1}(s)-x_i-b_i(s))_+.
$$
The last term is continuous, nondecreasing and increases only when $X_i=X_{i-1}$. At the zero initial vector these recursions give $X_m(t)=L_m(0,t)$ by the last row decomposition.

Let $p_t$ be the centered Gaussian density of variance $t$. Put $F_0=p_t$ and obtain $F_j$ by $j$ integrations from $-\infty$ for positive $j$ or $-j$ differentiations for negative $j$. We claim
$$
 \mathbb P_x(X_m(t)\leq r)=
 D(t,x):=\det[F_{1+i-j}(r-x_i)]_{1\leq i,j\leq m}.
 \tag{GU1}
$$
Each entry solves the heat equation, so multilinearity in the rows gives $\partial_t D=\frac12\Delta_x D$. At $x_i=x_{i-1}$ one has $\partial_{x_i}D=0$ since the differentiated row is minus its predecessor.

The determinant is bounded by a constant depending only on $m$. Indeed scale to $t=1$ using $u_i=(r-x_i)/\sqrt t$, as all time factors cancel in each determinant term. For a permutation $\pi$, an entry with $i>\pi(i)$ is bounded by $C_m(1+u_i^+)^{i-\pi(i)}$. One with $i<\pi(i)$ is bounded by $C_m e^{-u_i^2/4}$. At each cut $l$ the numbers of indices with $\pi(i)\leq l<i$ and with $i\leq l<\pi(i)$ are equal. Pair them arbitrarily at that cut. Each power of $1+u_i^+$ can thus be assigned to a Gaussian factor at an earlier index, whose argument is at least $u_i$. Each Gaussian absorbs at most $m$ powers. The diagonal entries are bounded by one.

As $t$ decreases to zero and $x$ tends to an ordered vector with last component below $r$, the diagonal product tends to one and every other permutation has a Gaussian factor tending to zero exponentially in $1/t$, dominating the polynomial factors. If the last component exceeds $r$, the last row decays exponentially. The variable $X_m(t)$ has no atom at $r$, since splitting the driving motions into their common average and independent centered differences adds the independent normal average to the endpoint. Itô's formula and the boundary derivatives make $D(t-s,X(s))$ a bounded martingale for $s<t$. Bounded convergence at $t$ proves (GU1).

**The determinant at the origin, proved.** Each entry of (GU1) at zero equals
$$
 \int_{-\infty}^r \frac{(r-u)^{i-1}}{(i-1)!}\,p_t^{(j-1)}(u)\,du .
$$
Expand the determinant and symmetrize the integration variables. The result is $1/m!$ times the integral over $(-\infty,r]^m$ of the product of the two determinants formed by evaluating the two lists of functions at those variables. After factoring out the densities, both lists are polynomials of successive degrees zero through $m-1$. Their determinants are constants times the Vandermonde determinant. The product is thus a constant times $\prod_{i<j}(u_i-u_j)^2\prod_i p_t(u_i)$. Sending $r$ to infinity fixes the normalization. Now scale by $\sqrt t$. At $t=m$ the value in (BL1) at the two central endpoints is $m^{-1/3}(L_m(0,m)-2m)$, giving the claimed edge normalization.

# An intrinsic reference from Brownian last passage

On independent two-sided standard Brownian motions $b_j$, let $L_m(u,v)$ be the supremum of the sum of increments on rows $1,\ldots,m$ over subdivisions $u=x_0\leq\cdots\leq x_m=v$. Use the corresponding intervening rows for intervals with a different first row. At time $s$ take boundary $\lfloor ns\rfloor$, at which position $x$ has coordinate $\lfloor ns\rfloor+2n^{2/3}x$ on the horizontal axis. For two boundaries at times $s<t$ write $m=\lfloor nt\rfloor-\lfloor ns\rfloor$ and define
$$
 Q_n(s,x;t,y)=n^{-1/3}\{L_m(u,v)-2m-2n^{2/3}(y-x)\},
 \qquad X=v-u=m+2n^{2/3}(y-x).
 \tag{BL1}
$$
Each row belongs to just one of two adjacent intervals.

**Proposition, proved under elementary Brownian facts.** At all rational times $s<t$ these random kernels are jointly tight in uniform convergence on compact spatial rectangles, disregarding finitely many $n$ on each rectangle where some pairs are infeasible. Every simultaneous subsequential limit is stationary in space and time, invariant under reversing space and time together, and has independent increments and composition. It has the single-point estimate (CL1), separation in condition 4 of the transition comparison, and the stationary pair in [the joint-law argument](04-pair.md).

The variance calculation below is the exit-position argument for stationary last passage, in the form used for positive temperature by [Seppäläinen and Valkó, Theorem 3.6 and §4](https://alea.math.cnrs.fr/articles/v7/07-20.pdf). We give the zero-temperature argument.

## A stationary boundary

**Horizontal and vertical increments, proved.** Start with $F_0(x)=b_0(x)+a x$, $a>0$, and set $F_j=T_{b_j}F_{j-1}$, using (QP1) at variance rate one. At any fixed $X$,
$$
 Z_a=F_m(X)=\sup_{u\leq X}\{b_0(u)+a u+L_m(u,X)\}
 =b_0(X)+aX+\sum_{j=1}^m E_j,
 \qquad E_j=F_j(X)-F_{j-1}(X).
$$
The $E_j$ are independent exponentials of rate $a$. Each is the maximum over the backwards half-line of a variance-two Brownian motion with drift $-a$. The exponential law follows by stopping the exponential martingale between two levels and sending the lower level to $-\infty$. In the reversible-walk proof of (QP1) the earlier increments of $2S-W$ are independent of the present state $S-W$, since the reversed steps have the same conditional law at each state. This passes to Brownian motion. The independent sum of the two input motions therefore gives independence of the earlier increments of $F_j$ and $E_j$. Induction proves that the earlier increments are independent of the whole list through row $j$ and the $E_j$ are mutually independent. No independence from $b_0(X)$ is required.

**Variance, proved.** For $X>0$ denote the maximizing start by $U_a$. The maxima exist since the finitely many driving motions grow sublinearly. The leftmost and rightmost choices are the two derivatives in $a$ of $Z_a$, by compact localization for nearby slopes. The derivatives are bounded by difference quotients at $a/2$ and $3a/2$, which are integrable. Since $\mathbb E Z_a=aX+m/a$, the derivatives agree almost surely for each fixed slope and $\mathbb E U_a=X-m/a^2$. In particular $U_a$ is unique at fixed $m,X,a$.

Shifting the drift of $b_0$ on $[0,X]$ by $w$ multiplies its density by $\exp(w b_0(X)-w^2X/2)$. Differentiate the mean of $Z_a$ at $w=0$. The derivative of the maximizing value is $(U_a)_+$, bounded by $X$. Thus $\operatorname{Cov}(Z_a,b_0(X))=\mathbb E(U_a)_+$. Using $\operatorname{Var}(Z_a-b_0(X))=m/a^2$ gives
$$
 \operatorname{Var}Z_a=m/a^2-X+2\mathbb E(U_a)_+
 =X-m/a^2+2\mathbb E(U_a)_- .
 \tag{BL2}
$$

At $X=m/a^2$ write $A=\mathbb E(U_a)_+=\mathbb E(U_a)_-$. Uniformly on compact positive slope intervals, $A\leq C m^{2/3}$. In fact if $0<r\leq X$ and $w=cr/m$ for a sufficiently small fixed $c>0$, then $U_a\geq r$ implies $Z_{a+w}-Z_a\geq wr$. The mean of this difference is $mw^2/(a^2(a+w))\leq wr/2$. Ordered maximizers give $(U_{a+w})_-\leq(U_a)_-$, hence (BL2) bounds both variances by $C(A+r)$. Chebyshev gives
$$
 \mathbb P(U_a\geq r)\leq C m^2(A+r)r^{-4}.
$$
Integrate from $R m^{2/3}$ to $X$, bounding the earlier integral by $R m^{2/3}$. The coefficient of $A$ is at most $C/R^3$, which can be absorbed. At a general $X$, the start relative to $X-m/a^2$ has the characteristic law by translation. These statements are uniform also under reversing the row order and the horizontal coordinate.

## Compact spatial windows and fixed-pair tails

**Compactness, proved.** Fix a duration in a compact subset of $(0,\infty)$. On a bounded spatial rectangle bracket all horizontal terminal increments by the stationary output increments with $a=1\pm D n^{-1/3}$. For large fixed $D$, with probability $1-O(1/D)$ the optimizer of the larger slope at the leftmost terminal starts to the right of every starting site, and the optimizer of the smaller slope at the rightmost terminal starts to their left. This follows from the center $X-m/a^2$ and the first moment bound just proved. Switching paths gives increasing differences and monotone extreme maximizing origins. Thus, for all $y<y'$ in the window, the increments of $Q_n$ in $y$ lie between the two centered stationary increments. For example, testing at $y'$ the starting point that wins for the larger slope at $y$ gives the upper bound on the point-to-point increment. The normalized bounds are Brownian increments of variance rate two with drifts $\pm2D$. Reverse the rows and space for the start variable. Taking $D$ large and then a small mesh gives tight oscillations and equicontinuity in probability.

At $X=m$, (BL2) bounds $\|(Z_1-2m)/m^{1/3}\|_2$ uniformly. The optimizer has $|U_1|/m^{2/3}$ tight. On $|U_1|\leq Rm^{2/3}$ the difference between $Z_1$ and $L_m(0,m)$ is at most the oscillation of $b_0$ on that window plus the oscillation of $u\mapsto L_m(u,m)+u$, both tight in units $m^{1/3}$. This establishes tightness at one point, hence compact spatial tightness. Diagonal extraction gives joint convergence on all rational time intervals along a subsequence.

**Exponential tails, proved.** By [the matrix calculation](04-gue.md) the ordered values of the Gaussian unitary ensemble have a density proportional to a Gaussian times the squared product of their positive differences. This is log-concave on the ordered region. Integrating over the intersection with either half-space on the top value gives a log-concave function of its threshold. Each tail of $(L_m(0,m)-2m)/m^{1/3}$ therefore has log-concave dependence on its threshold. Tightness supplies two fixed levels at which the lower tail is at most $1/4$ and at least $3/4$ respectively, uniformly in $m$. Extending the secants for the two logarithms gives uniform exponential tails. Brownian scaling thus gives for $X>0$ and $z\geq1$
$$
 \mathbb P\left(|L_m(0,X)-2\sqrt{mX}|
       >z\,m^{1/3}\sqrt{X/m}\right)\leq Ce^{-cz}.
 \tag{BL3}
$$
Expanding $2\sqrt{mX}$ in (BL1) gives (CL1) for every fixed pair, with uniform constants after the stated parabolic correction. The centered one-point law at a displaced endpoint agrees with its centered diagonal law in the limit.

## Exit from a strip

**Uniform exterior connections, proved.** Use duration one and horizontal center $z$ in (BL1), taking the time cuts at $-1,0,1,2$. Consider positions $u_j=j+2n^{2/3}z$, $0\leq j\leq n$. From row boundary $-n$ at $u_{-n}$ to every boundary $j$ at $u_j$, the unnormalized scores after subtracting $2(n+j)$ are bounded below simultaneously by $-C a n^{1/3}$ except with probability $Ce^{-ca}$ for $a\geq1$. Indeed take the whole first interval of $n$ rows, then decompose $[0,j]$ into dyadic integer intervals, at most one per length. On each candidate interval of length $l$ use (BL3) with $C(a+\log(2n/l))$, summing over at most $2n/l$ choices at that length. The sum of losses is at most $C'a n^{1/3}$ by the geometric series. Use reversal for all connections from $j$ to $2n$. In row $j$ put the strip boundary at $u_j-1/2$. The exterior connections to a crossing there use the diagonal scores to boundary $j-1$ and from boundary $j$, filling the two halves in row $j$. The sum of the two extra increments is $b_j(u_j)-b_j(u_{j-1})$. Its minimum over all $n$ rows exceeds $-a n^{1/3}$ except with probability $Cn\exp(-c a^2 n^{2/3})\leq C'e^{-c'a}$.

**Confinement and separation, proved.** For an optimizer from spatial coordinate $x$, $|x|\leq r/2$, to zero, cut at the first crossing of a side of the moving strip of radius $r\geq1$. For an excursion to the right, the first row using horizontal increments to the right of its boundary passes exactly through the crossing $u_j-1/2$, with $z=r$. For the left side reverse row order and the horizontal coordinate, which preserves the half-unit convention with the reflected sign. The two exterior connections and splitting at the crossing imply
$$
 Q_n(0,x;1,0)-Ca\leq Q_n(0,x;2,z)+Q_n(-1,z;1,0)
$$
outside the exceptional event, since the linear centerings cancel. Thus for any fixed finite list of starts the limiting upper probability of an exit is at most the list size times $Ce^{-cr^2}$ by (CL1) and the uniform exterior estimate, using $a=c_0 r^2$ with small $c_0$. Indeed the parent costs at most $r^2/4$ in the parabolic term and the right term for the zero endpoint costs $r^2/2$. Under reversal the same two exterior costs just interchange. Bounded radii are covered by increasing $C$. For a continuum of starts take the extreme two and the leftmost and rightmost paths to the common terminal. Their order follows by sorting the two lists of subdivision points at every row boundary, which preserves the sum of scores. Compactness and closure under taking maxima and minima give the extreme paths. The same argument with extreme endpoints covers both endpoints in a fixed interval by translation and increasing the radius by an absolute constant. For other fixed rational intervals translate and use the number of rows in that interval in place of $n$, rescaling by the associated powers, which tend to the required duration factors.

Retain row increments inside a strip and refresh all exterior increments independently. Increments in disjoint intervals on each row are independent. The section to the center from the inner half agrees before and after refresh unless one of the two arrays has an exit. Marginal tightness gives joint subsequential limits preserving independence for disjoint strips and the probability of equality by closedness. This gives localized sections. The separation assertion for two entire half-lines follows by applying this same argument at a fixed dividing line to just the two extreme paths, as detailed in [the field argument](04-limits.md). The same confinement applied at a fixed intermediate boundary localizes composition. For fixed rational cuts and fixed endpoints first take compact maxima, then send the compact radius to infinity. The full score minus the compact maximum is zero with probability tending to one. In the limit superadditivity holds by continuity in space. The logarithmic upper bound on the corrected scores used to make the composed maximum continuous follows by the same exterior argument on unit boxes as below. Spatial translation, reversal and independent increments follow from the finite laws. Rounding times for translation or reversal can change the numbers of rows by a bounded amount. The next paragraph justifies this passage.

**Spatial upper bound and rounding, proved.** At rational time cuts in a subsequential limit, superadditivity and (CL1) already give exponential tails on unit products. Normalize time by the fixed duration and space by its two-thirds power, and remove the straight line of centers with its affine correction. In these units the bound (CL1) is unchanged. Approximate a start at time zero and an end at time one from inside, using times $2^{-j-3},1-2^{-j-3}$ and rounding space down on the mesh $2^{-j-3}$ for $j\geq0$. All these cuts correspond to rational times in the original units. The possible links between consecutive approximations have length in time $2^{-j-4}$ and spatial displacement at most $2^{-j-3}$. There are $O(2^j)$ such links. By (CL1), except with probability $Ce^{-ca}$ their scores all exceed $-C(a+j)2^{-j/3}$, and the finitely many initial connections exceed $-Ca$. For each fixed endpoint the extra link between it and its approximation tends to zero almost surely by (CL1) and summability. Apply this on a countable dense set of endpoints and sum the losses. Superadditivity and spatial continuity give a simultaneous lower bound $-C'a$. Extending the pair one duration at each end along the same line and subtracting the exterior lower bounds gives the upper tail. Summing over integer boxes gives the claimed logarithmic bound.

To compare $m$ rows with $m+1$ at a fixed endpoint pair use the same $m$ rows and an independent extra row. Put $f(w)=L_m(u,w)$ and let $Y$ be the output of the $m$ rows under a stationary input of slope $1/2$. By the start estimate the winning origin for $Y(v)$ lies to the left of $u$ with probability $1-O(m^{-1/3})$, since its center is $v-4m$. On this event $f(v)-f(w)\geq Y(v)-Y(w)$ for every $u\leq w\leq v$ by switching. Thus the increase in the score is between zero and
$$
 \sup_{w\leq v}\{Y(w)-Y(v)+b_{m+1}(v)-b_{m+1}(w)\},
$$
which has the unconditioned exponential law of rate $1/2$. Moving the raw endpoint by one changes the normalized score by $o_{\mathbb P}(1)$ by spatial equicontinuity. This proves that the rounding difference vanishes jointly at finitely many pairs, including bounded changes of the row count by iteration. Apply it to the laws of the independent adjacent kernels and use composition. This proves the asserted symmetries on rational time cuts.

**Stationary pair, proved.** In (BL1) the boundary functions in raw units have Brownian variance rate one and drifts $1,1+1/(2n^{1/3})$. Subtract the horizontal coordinate and scale to recover variance rate two and drifts zero and one. Transformation (QP1) commutes with this common affine change and the spatial rescaling. The pair after repinning has the required law at every boundary by (QP2) and stationarity under spatial translation. The normalized maximizing starts of either input at any fixed terminal are tight by (BL2) and the first moment estimate for $U_a$. Thus joint convergence with the independent inputs passes the repinned pair law to the limit on compact sets, first on finite lists of terminals and then by spatial continuity.

# Uniqueness and normalization

**Conclusion, proved.** For each subsequential $P$ and each rational-time Brownian limit $Q$, all four hypotheses of the transition comparison now hold on rational times. Thus the two kernels have equal single-input transition laws. The stationary pair for $Q$ from (BL1) and the joint comparison identify their laws on all rational cuts. Any two $P$ agree by comparison to the same $Q$, hence agree as continuous fields. Conversely the same $P$ identifies every $Q$. Tightness gives convergence of the entire lattice sequence.

At unit duration (BL1) is exactly $S_n$. Relative compactness and uniqueness therefore give the sheet limit along all integers. At rational duration $h$, put $h_n=m/n$ for the corresponding row count. Translation and Brownian scaling give the slab law
$$
 h_n^{1/3}S_m(h_n^{-2/3}x,h_n^{-2/3}y).
$$
This proves the asserted marginal at rational times and then at real times by continuity of $P$. We proved simultaneous composition above. Any continuous field with these marginals, independent increments and composition has this law, since adjacent slabs determine every finite collection of rational cuts. The matrix identity identifies the unit marginal with the GUE edge limit. For i.i.d. vertex weights, symmetry under interchange of axes and differentiability give $d=0$ at $v=1/2$, so the diagonal conclusion follows by taking $N=2n$.

# What is sharp for the full field

Use the time, spatial and height units $N,\beta N^{2/3},\alpha N^{1/3}$ of [the field theorem](04-limits.md). In this section all quantifiers refer to one fixed interior direction. The field includes its arrival weight. The same statements hold for departure weights by reversal.

**Necessary tail condition, proved.** For independent identically distributed real weights, tightness of the linearly centered field in the local uniform topology with continuous limits implies
$$
 \lim_{u\to\infty}u^5\mathbb P(|\omega|>u)=0.
 \tag{SH1}
$$
In fact fix a start at the origin and consider all terminals $(i,k)$ with $N\leq k\leq 2N$, $|i-vk|\leq N^{2/3}$. The endpoints and both predecessors are feasible for large $N$ and belong to a common compact window in scaled coordinates. At each terminal the weight equals the passage value minus the maximum of the two predecessor values. Centering changes the two differences by constants. The scaled distance to either predecessor tends uniformly to zero. By equicontinuity in probability the largest absolute weight in this window divided by $N^{1/3}$ tends to zero in probability. There are at least $cN^{5/3}$ independent weights, so $N^{5/3}\mathbb P(|\omega|>N^{1/3})\to0$. Take $N=\lfloor u^3\rfloor$ and use monotonicity. This argument is for the full field. It does not impose (SH1) on convergence at a single pair.

In particular every power-law upper bound of the form $O(u^{-q})$ with $q>5$ implies (SH1). At $q=5$ the bound alone is insufficient. A law with tail $u^{-5}/\log u$ for large $u$ satisfies (SH1) but has infinite fifth moment by the tail integral. Sufficiency of (SH1) for nonsaturated directions of general LPP is not proved by this test.

**Both exponents, proved under the field theorem.** Write $X=P(0,0;1,0)$. The tail bound gives finite second moment, and $\operatorname{Var}X>0$. Otherwise the one-point laws with their parabolic correction, first on a countable dense set and then by continuity, give $P(s,x;t,y)=c(t-s)^{1/3}-(y-x)^2/(t-s)$ for some constant $c$. Composition at the midpoint forces $c=0$. Yet the resulting maximum of $B(x)-x^2$ has strictly positive mean by using the two trials $0,1$. This contradicts the zero-drift mean in (RC3). Thus the passage fluctuations have order $N^{1/3}$ in distribution. Where the normalized second moments are uniformly integrable, their variances converge to this positive variance as well.

For the midpoint maximize
$$
 Z(z)=P(0,0;1/2,z)+P(1/2,z;1,0).
$$
If $Z(0)$ were almost surely maximal, then $X$ would have the law of $2^{-1/3}(X_1+X_2)$ for independent copies $X_1,X_2$. The variances would give $\operatorname{Var}X=2^{1/3}\operatorname{Var}X$, a contradiction. Hence there exist $\epsilon>0$ and $R<\infty$ such that
$$
 \mathbb P\left(\max_{|z|\leq\epsilon} Z(z)<\max_{|z|\leq R} Z(z)\right)>0 .
$$
The strict inequality persists with probability bounded away from zero for the corresponding lattice maxima, by locally uniform convergence, rounding the common cut and taking spatial meshes tending to zero. Thus with probability bounded below every maximizing path from the origin to the rounded central endpoint is farther than $cN^{2/3}$ from its characteristic at the middle layer. The exit estimate (CL2) gives tightness of the maximum deviation divided by $N^{2/3}$. This proves sharpness of the transverse scale without uniqueness of a limiting path.

**Which directions, proved.** If the weight has finite upper endpoint $b_*$ and $f(v)=b_*$, all centered scores at the rounded characteristic pair are bounded above by a deterministic constant in raw units. At a differentiability point the slope must be zero. The nondegenerate field limit in the theorem is impossible there. Indeed if $X\leq0$ almost surely, the common parabolically corrected laws would give $P(0,x;1,y)\leq-(y-x)^2$ simultaneously. The same upper bound would hold on each unit interval of time.


By nondegeneracy there is positive probability of strict negativity at the origin. Continuity gives $\delta,p>0$ such that with probability at least $p$ the one-step diagonal is strictly negative on $[-\delta,\delta]$. By translation this holds on each of a fixed number $J$ of translates covering $[0,1]$. For integer $m$ let $Y_j$ be the maximum over the product of $[0,1]$ and $[j,j+1]$ of the duration-$m$ kernel. The parabolic upper bound gives $Y_j\leq-(|j|-1)_+^2/m$. Equality to zero forces all $m$ unit steps of a maximizing path to be stationary in space and score zero, by composition. Thus $\mathbb P(Y_j=0)\leq J(1-p)^m$ by independence. Choose $m$ so that $3J(1-p)^m<1/2$. By dominated convergence for large $t$,
$$
 \sum_{j\in\mathbb Z}\mathbb E e^{tY_j}<1.
$$
Bound the total score to the origin at time $nm$ by splitting into $n$ intervals of length $m$ and summing the exponential over all sequences of integer cells. Independence in time and spatial translation give
$$
 \exp\{t(nm)^{1/3}\mathbb EX\}
 \leq \mathbb E e^{t P(0,0;nm,0)}
 \leq \left(\sum_j\mathbb E e^{tY_j}\right)^n.
$$
This fails for large $n$. Thus $\mathbb P(X>0)>0$, which excludes a saturated direction for this limit and centering.

# References

D. Dauvergne, J. Ortmann and B. Virág, The directed landscape, Acta Mathematica 229 (2022), 201–285. The numbering used here is that of arXiv 1812.00309v7.

D. Dauvergne and L. Zhang, Characterization of the directed landscape from the KPZ fixed point, arXiv 2412.13032v3 (2025).

T. Seppäläinen and B. Valkó, Bounds for scaling exponents for a 1+1 dimensional directed polymer in a Brownian environment, ALEA 7 (2010), 451–476.

J. Warren, Dyson's Brownian motions, intertwining and interlacing, Electronic Journal of Probability 12 (2007), 573–590. The numbering used here is that of arXiv math/0509720.
