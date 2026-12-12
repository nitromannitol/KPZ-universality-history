# An antidiagonal identity for bounded weights, including atoms

Take the i.i.d. law and labels of [93, Theorem 1](../93-bounded/proof.md). Write $B=B^p$, $d=p-q(p)$ and put
$$
 H_j(t)=B((-j,j-t),0),\qquad
 J_j=H_{j+1}(0)-H_j(0),\quad
 Z_j=H_j(0)-H_0(0)-jd,\qquad V(k)=\mathbb E Z_k^2.
$$
We write $H$ for $H(0)$. Let $F_\omega$ be the distribution function of $\omega_0$ and set
$$
 K(u,v)=F_\omega(\min(u,v))\big(1-F_\omega(\max(u,v))\big).
 \tag{AR1}
$$
The following measure uses area even for a discrete law. In particular, $K$ is integrated with respect to Lebesgue measure in each variable.

Let $W_j(t)=\omega_{(-j,j-t)}$. At each integer age $s\ge0$ take $h=H(-s-1)$ and $A_l=\max(h_{l-1},h_l)$. For $x\in\mathbb Z$ use the altered layer in [92, (6.1)](../92-full/tex/shift.tex) given by
$$
 L_l=
 \begin{cases}
 A_{l+1}+W_l(-s)&l<x,\\
 A_{x+1}+u&l=x,\\
 A_{x+1}+v&l=x+1,\\
 A_l+W_l(-s)&l>x+1 .
 \end{cases}
$$
Use the ordinary updates $h'_l=\max(h_{l-1},h_l)+W_l(t)$ on the next $s$ layers to obtain $Q$. For $i<j$, let $E_{ij}$ be the event that every maximizing ancestry at $i$ uses $x$ on the altered layer, and every one at $j$ uses $x+1$. For a nonnegative test on profiles modulo constants define
$$
 \mathcal D_{ij}(F)=\sum_{s\ge0}\sum_{x\in\mathbb Z}
    \int_{\mathbb R^2} K(u,v)
     \mathbb E[\mathbf1_{E_{ij}} F(Q)]\,du\,dv,
 \qquad q_k=\mathcal D_{0k}(1). \tag{AR2}
$$
Write $M_j(F)$ for the expected line integral of $F(h)\,dh_j$ on the path shifting $H_l$ to $H_{l+1}$ in order of increasing index, with signed motion. For a test of finitely many coordinates only the segment changing $j$ contributes, with the coordinates on its left already shifted.

**Theorem 1.** For every compact interval $I\subset(m_0,\infty)$ there are $C,\alpha>0$ depending only on $I$ and the weight law such that the following conclusions hold for $p\in I$. For $i<j$, $k=j-i$,
$$
 V(k)-V(k-1)=d^2+2q_k,\qquad
 0\le q_k\le C,\qquad q_k/k\text{ is nonincreasing in }k .
 \tag{AR3}
$$
The mass of (AR2) at ages $s\ge T$ is at most $C k T^{-\alpha}$ for integers $T\ge8k$. Every continuously differentiable function $F$ of finitely many coordinates with bounded partial derivatives and invariant under common translations of heights satisfies
$$
 M_j(F)-d\,\mathbb E F(H)
 =\sum_{l>j}\mathcal D_{jl}(\partial_l F)
       -\sum_{l<j}\mathcal D_{lj}(\partial_l F).
 \tag{AR4}
$$

For a label with one contact $\rho$, set $v=\rho/(1+\rho)$, $a_1=1-v$ and $a_2=v$. Then the axis variances in (BL1) of 93 satisfy
$$
 \liminf_{n\to\infty}\frac{V_j(n)}{n}\ \ge\ a_j d^2\qquad(j=1,2).
 \tag{AR5}
$$
For every such label with $d\ne0$, the centered axis processes divided by $\sqrt n$ are jointly tight on $[0,1]$ with continuous subsequential limits, and at every fixed $t>0$ every limiting marginal has variance at least $t a_j d^2$. Every law under consideration has uncountably many such labels, with directions outside all linear pieces.

The transport calculation is [92, §6](../92-full/tex/shift.tex) with a square of random side length in place of the integration against the uniform law. The interval count is adapted from [89, §2](../89-split/proof.md). For the projection in [92, (13.4)](../92-full/tex/criterion.tex) we now use the qualitative consequence of (BL2) and tightness, dropping the rate and retaining the one-contact hypothesis.

## 1. The area from two copies

The ordinary update is recovery, and the profile differences at time $t$ are independent of the weights at later times by the point-to-point representation. For fixed $T$ let $M_{j,T}$ be the same integral along the image of the ordered shift of $H(-T)$ through $T$ layers. Only finite dependence cones matter. Let $\mathcal D_{ij}^{<T}$ restrict (AR2) to $s<T$.

At a single update the two maxima that can vary while the coordinate $r$ moves from $h_r$ to $h_{r+1}$ are $\max(h_r,z)$ and $\max(z,h_{r+1})$ with $z$ the current value. Only one can change. Thus each new coordinate $l$ moves from $A_l+W_l$ through $h_l+W_l$ to $A_{l+1}+W_l$ with every other coordinate fixed over the two moves. Opposite motions cancel. The path shifting the updated profile has a different feature. The initial and final endpoint weights on the changing coordinate are repeated on its left and right neighbors respectively. In the image of the input shift the corresponding weights are independent of those neighbors. As in [92, §6.2](../92-full/tex/shift.tex), break each segment at the two unweighted maxima $A_l,A_{l+1}$, cancelling the identical middle expectations. This also works with negative weights since all segments are signed.

Hold the other data fixed in the $x,x+1$ comparison and use the form $\Omega=F(Q)\,dQ_j=P_1\,du+P_2\,dv$. Write $w,w'$ for two independent weights. The last piece at $x$ in the updated shift uses $w'$ as the terminal weight and $w'$ at $x+1$. Subtract the piece terminating at $w$ with $w'$ at $x+1$. The first piece at $x+1$ starts with the same weight $w$ as at $x$. Subtract the piece starting with $w'$ there, retaining $w$ at $x$. The sum in expectation is thus the expectation of
$$
 \int_{w}^{w'}P_1(u,w')\,du+\int_{w}^{w'}P_2(w,v)\,dv .
$$
The coordinate origins in this plane use the common value $A_{x+1}$. The other coordinates have exactly the indicated law of $L$ in all four integrals. The expectation is unaltered by averaging this expression with its version under interchange of $w$ and $w'$. The result for a fixed pair is half the clockwise integral around the square with opposite vertices $(w,w)$ and $(w',w')$. A zero-length side gives zero.

![The two orders on opposite edges](square.svg)

For $w<w'$ the first order supplies the top and left edges. Interchanging the two weights supplies the other two.

The maps to the finitely many tested outputs are maxima of finite affine lists in $(u,v)$, with gradients belonging to $\{0,(1,0),(0,1)\}$. Apply the plane integration formula to each polygonal piece. On a common boundary the restrictions of $F(Q)$ and the tangential derivative of $Q_j$ agree. On the square boundary the integral always denotes the derivative along the edge, even for a weight atom. Thus the average difference is
$$
 -\int_{\mathbb R^2} K(u,v)\,
 \sum_l\partial_l F(Q)
 \big(\partial_u Q_l\,\partial_v Q_j-\partial_v Q_l\,\partial_u Q_j\big)\,du\,dv .
 \tag{AR6}
$$
Indeed for Lebesgue almost every pair of coordinates the probability of inclusion in the random square is twice (AR1), including for purely atomic and singular continuous laws. The integration is bounded to the square of the weight support interval.

At almost every $(u,v)$ the gradient $(1,0)$ means precisely that every winner uses $x$, since use of a different station gives a different derivative. The corresponding assertion holds for $(0,1)$. The unmarked class may contain several stations. For $l<j$ the determinant in (AR6) equals $\mathbf1_{E_{lj}}$. Reversed marked origins would force intersection and allow exchange to obtain two different winning gradients at an output. For $l>j$ it is $-\mathbf1_{E_{jl}}$. There are finitely many contributing $x$ at each age by the finite cones. The finite-depth line integrals have finite expectation by (BL1), bounded weights and the derivative bound. Summing (AR6) over the updates gives (AR4) with $M_{j,T}(F)$ instead of $d\,\mathbb E F(H)$ and $\mathcal D^{<T}$ instead of $\mathcal D$.

## 2. The initial profile and the mass

We check the use of [92, §§6.3–6.4](../92-full/tex/shift.tex) for the new laws. A bounded interval of slopes $e$ gives compact interior labels $p(e)$ and $b(e)$, where $b(e)=\max_{0\le u\le1}(f(u)-eu)$ and $p(e)=b(e)+e$. The axis gain in [93, §1](../93-bounded/proof.md) excludes the endpoints uniformly. By the Hölder bound in [93, Theorem 1](../93-bounded/proof.md), maximizing fractions at labels $e$ and $e+h$ are separated by at least $c h^2$ for small $h>0$, even when either is an interval. By integrating derivatives of $b$, which at differentiability points equal minus a maximizing fraction, we get
$$
 b(e+2h)-2b(e+h)+b(e)\ge c h^3.
$$

Use $h=T^{-1/12}$ and slopes $d,d\pm h,d\pm 2h$ with common weights, each pinned at zero at time $-T$. At times $-T,0$ and $|l|\le2T$, (BL1) puts the heights within $T^{2/3}$ of $el$ and $el+Tb(e)$ respectively, outside probability $O_N(T^{-N})$ for each $N$. Each difference uses at most two axis blocks. For $|i|\le T/2$ the same approximation within a fixed factor holds for the output at $d$ throughout the ordered input shift and for the affine input $l\mapsto dl$, by nonexpansion on the cone. For a maximizing input $l$ at station $i$ and slope $e$, testing it also at slope $e'$ gives
$$
 (e'-e)(l-i)\le T(b(e')-b(e))+C T^{2/3}.
$$
Comparing $d,d+2h$ to $d+h$ separates their inputs by at least $c T h^2-C T^{2/3}/h$ with the higher label on the right. The lower pair gives the opposite bracketing. This separation tends to infinity and hence holds in order also for neighboring outputs. Crossing and exchanging continuations bound every intermediate output gradient between those at $d-2h$ and $d+2h$.

Let $Q(\tau)$ denote any output along this image path, $Q(0)$ its start, $Q(1)$ its end, and $Q^{\rm lin}$ the affine-input output. Write $\nabla_i Q=Q_{i+1}-Q_i$. The expected difference between the two outer gradients is $4h$. The largest initial absolute unit increment $U_T$ on $|l|\le2T$ has every fixed norm bounded by $C_l\log(2+T)$ by (BL1). Intermediate heights differ from $Q(0)$ by at most $U_T$ in the given range. The affine output gradients have deterministic bounds $O(T)$ since the weights are bounded. Thus the exceptional event costs less than any inverse power in each fixed moment. On the good event use the bracket for the first and fourth norms, then interpolate to obtain
$$
 \left\|\sup_\tau|\nabla_i Q(\tau)-\nabla_i Q(0)|
           +|\nabla_i Q^{\rm lin}-\nabla_i Q(0)|\right\|_2
       \le C T^{-\epsilon}\qquad(|i|\le T/2-1)
$$
with some $0<\epsilon<1$. Ties make no change to the exchange inequalities.

At each output the maximum of the already shifted candidates is nondecreasing at successive completed moves, and the maximum of the rest is nonincreasing. Each individual move is monotone. Thus the variation at the output is at most $4U_T$. Let $D_i=Q_i(1)-Q_i(0)$, stationary with mean $d$ by independence of the later layers and stationarity of the initial profile modulo translation. Take the tested coordinate to be zero by translation. In the integral $M_{0,T}(F)$ replacing $F$ along the path by $F(Q(0))$ costs at most $C_F T^{-\epsilon}\log(2+T)$ by expressing $F$ in gradients. In the resulting product average $\mathbb E[F(Q(0))D_0]$ over simultaneous spatial translates $r$ with $0\le r<L=\lfloor T^{\epsilon/2}\rfloor$. Replacing every second factor by $D_0$ costs at most $C_F L T^{-\epsilon}$, since $\|D_r-D_0\|_2\le C r T^{-\epsilon}$. The first-factor average differs from $\mathbb E F(H)$ in second norm by at most $C_F L^{-\epsilon'}$ for some $\epsilon'>0$. Indeed apply the affine approximation at depth $\lfloor\sqrt L\rfloor$ separately at each translate. It has error at most $C_F L^{-\epsilon/2}$. The new tests have bounded second moments and are independent at separation greater than $\sqrt L$ plus the test diameter. Their average differs from its mean in second norm by at most $C_F L^{-1/4}$. Multiplying the first-factor error by $\|D_0\|_2$ costs only a logarithm.

For the linear test $F(h)=h_{-k}-h_0+kd$, $T\ge8k$, the first two errors allow $C_F=Ck$, by summing the gradient bounds and using (BL1). The first-factor average has second norm at most $C k/\sqrt L$ directly, since it is the sum of $k$ centered antidiagonal blocks of length $L$ divided by $L$. This proves
$$
 M_{j,T}(F)\longrightarrow d\,\mathbb E F(H),
 \qquad |M_{j,T}(h\mapsto h_{j-k}-h_j+kd)|\le C k T^{-\alpha}.
$$

For that linear test the exact signed integral at $j$ is
$$
 \mathbb E\left[\left(d-\sum_{r=j-k+1}^{j-1}(J_r-d)\right)J_j
                         -\tfrac12 J_j^2\right]
      =\tfrac12\big(d^2-V(k)+V(k-1)\big).
$$
The coordinate $j-k$ has already moved. The finite-depth right side is $-\mathcal D_{j-k,j}^{<T}(1)$. Monotone convergence proves finiteness, the identity in (AR3) and the age remainder. The bounded partial derivatives now allow passage to the limit in the other tests, proving (AR4).

## 3. The bound on the increments

At fixed age and almost every pair of integration coordinates choose the smallest winning origin at each output. These choices are ordered by crossing, since exchanging a reversed pair gives a smaller winner for the left output. Each marked class, if present, is its full preimage by the differentiability observation following (AR6). Both intervals are finite by the step bound and consecutive when both are nonempty. For marked stations $0,1$ let their lengths be $r,t$ and retain only $r,t>0$. Integrating against $K$, taking expectations and summing over ages defines a positive measure $\lambda$ on pairs of lengths. Translation of the altered site is equivalent to translation of both outputs. Counting pairs in these consecutive intervals at separation $k$ gives, by nonnegative summation,
$$
 q_k=\int \min(k,r,t,(r+t-k)^+)\,d\lambda(r,t).
$$
In particular $\lambda$ has finite mass $q_1$. The integrand divided by $k$ is nonincreasing. Thus
$$
 \tfrac12(k+1)q_k\le\sum_{i=1}^k q_i
       =\tfrac12(V(k)-k d^2)\le C k,
$$
where (BL1) bounds the variance of the two-block difference defining $Z_k$. This finishes (AR3).

## 4. The projection and its scope

Suppose $C_p=\{\rho\}$. Then $\Delta(p,h)\to0$ as $h\downarrow0$ by compactness and continuity of the maximized function. For $k\ge1$ put $r_j=\lfloor a_j k\rfloor$. By additivity
$$
 \begin{split}
 S^p(0,k e_1)+Z_{-r_1}&=S^p((r_1,-r_1),(k,0)),\\
 S^p(0,k e_2)+Z_{r_2}&=S^p((-r_2,r_2),(0,k)).
 \end{split} \tag{AR7}
$$
Each right side has a displacement differing by a bounded amount from $k(v,1-v)$. Its second norm divided by $\sqrt k$ tends to zero by (BL2), using first fixed $h$ then $h\downarrow0$, and (BL1) to cover bounded rounding errors. By stationarity $\mathbb E Z_{-r}^2=V(r)$. The difference of the two variances compared in each line is $o(k)$ by Cauchy–Schwarz. This gives (AR5) from (AR3).

In fact the errors in (AR7) divided by $\sqrt n$ vanish in probability uniformly on $0\le k\le n$. For each of the four processes on the left the linearly interpolated version on the unit time interval at this normalization has $l$-norm of increments at most $C_l|u-v'|^{1/2}$ between times $u,v'$, by (BL1), stationarity and the antidiagonal decomposition into two axis blocks. Each rounded time map advances by at most one index in a mesh step. On subintervals shorter than the mesh use the interpolation slopes, splitting at a mesh point if necessary. The dyadic tightness argument in [92, §13.3](../92-full/tex/criterion.tex) at $l>2$ gives joint tightness. The interpolation errors vanish in probability by a union bound on unit jumps. Thus the fixed-time errors just proved, on a fine fixed grid, suffice for the uniform assertion. Uniform integrability of second powers follows at fixed times by the fourth moment bound. This proves the lower bound for every subsequential marginal. Finally the nontrivial contact intervals are disjoint and each contains a rational number. All but countably many $p>m_0$ therefore have one contact, and $p-q(p)$ is strictly increasing, excluding at most one further label.

## What remains

For $d\ne0$ and a singleton contact the projection and tightness reduce the Brownian problem to identifying the limiting law of $Z$ on both sides of zero. In particular (AR3) bounds $q_k$ but does not establish convergence. Even convergence of $q_k$ alone would not give (13.1) of [92, Proposition 13.1](../92-full/tex/criterion.tex). At $d=0$ the displayed variance floor in (AR5) is zero.
