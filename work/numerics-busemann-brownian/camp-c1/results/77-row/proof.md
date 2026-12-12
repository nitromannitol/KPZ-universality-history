# Translation along a row and comparison with gamma sums

Take independent uniform weights on $[0,1]$ and a horizontal mean $a>1/2$. Use the stationary cocycle $B$ at the corresponding shape contact as in [20](../20-profile/proof.md). In the coordinates of this note
$$
 H_i(t)=B((-i,-t),0),\qquad
 W_i(t)=\omega_{(-i,-t)},\qquad
 H_i(t)=W_i(t)+\max(H_i(t-1),H_{i-1}(t)).
 \tag{R1}
$$
Profiles are taken modulo common additive constants. The $W(t)$ are independent of the preceding profiles modulo constants. A row map $y=\Psi_W h$ is given by
$$
 y_i=\max_{l\le i}\left(h_l+\sum_{r=l}^i W_r\right).
 \tag{R2}
$$
For $H$ write simply $H=H(0)$ within a single row. In addition we use the finite evolution $H^{[m]}$ after $m\ge0$ independent row maps from $H^{[0]}_i=a i$. For a profile $h$ write $T_i(h)=h_{i+1}-h_i$.

Let $m(h)$ be the ordered path to the shift $h_{i+1}$ as in [63, (S3)](../63-shift/proof.md), in increasing index order. In the segment at $j$, the arguments of a function of the profile are $h_{l+1}$ at $l<j$, $h_l$ at $l>j$, and $h_j+s$ at $j$ for $0\le s\le T_j(h)$. Denote this profile by $h^{j,s}$. Write
$$
 M_j(h;f)=\mathbb E\int_0^{T_j(h)} f(h^{j,s})\,ds .
$$
Here $h$ can be a random profile and the expectation includes it. All these profiles are nondecreasing.

**Theorem 1.** For every $h$ with the law of $H$ or of $H^{[m]}$ and every integer $j$, consider a bounded coordinatewise nondecreasing Borel function $F$ of a finite list of distances from station $j$. These distances are $h_j-h_i$ for $i<j$ and $h_i-h_j$ for $i>j$. Write $f(h)$ for its evaluation. Then
$$
 M_j(h;f)\le a\,\mathbb E f(h).
 \tag{R3}
$$
For integers $n\ge1$ let $G_n$ be a sum of $n$ independent exponentials with mean $a$. For every real convex $\phi$ on $\mathbb R$,
$$
 \mathbb E\phi(h_n-h_0)\le\mathbb E\phi(G_n).
 \tag{R4}
$$
Both random variables have mean $an$. There are numerical constants $c,C>0$ such that
$$
 \mathbb P\{|h_n-h_0-an|\ge a u\}
   \le C\exp(-c\min\{u,u^2/n\})\qquad(u\ge0).
 \tag{R5}
$$
Writing $v_h(n)=\operatorname{Var}(h_n-h_0)$, for every $k\ge1$,
$$
 v_h(k)-v_h(k-1)\le a^2 .
 \tag{R6}
$$

For the stationary law there is an exact positive measure for the deficit in (R6), given in §3. The reflected analogues apply to the vertical process. These are estimates at all interior slopes, including a zero mean difference across the antidiagonal. The finite evolution proof needs only (R2) and the law of the weights. For the stationary case we use [the checked inputs of 20](../20-profile/whole-proof-check.md) for the moment and shape estimates before using the translation method. The point-to-point conclusion for that law has the external dependencies in 01.

The order in (R3) compares the distances to all the neighboring points from a point sampled uniformly in a length-biased gap with the corresponding distances from an ordinary point. The idea of comparing an ordinary and a typical event law also appears for the different clock process in [60, §2](../60-brownian/tex/sweep.tex), building on [the outgoing clock proof](../../checks/c2-0411/counts.md). The argument here uses a continuous path through the gaps. A correction at the first site still using the old weights compares two row updates. The resulting two-dimensional integral has the sign needed in (R3).

## 1. Row maps and integrals at a finite depth

Use any finite number $s$ of subsequent fresh rows and let $Q$ be their product, with $Q$ the identity at $s=0$. We integrate the form $f(Q)\,dQ_j$ over paths of input profiles. Initially $f$ is continuously differentiable, invariant under adding a constant, with bounded first derivatives, and depends on finitely many coordinates. Let
$$
 M_{j,s}(h;f)=\mathbb E\int_{m(h)} f(Q)\,dQ_j .
$$
Thus $M_{j,0}=M_j$. The expectation includes the random rows. Values of $f$ may grow linearly in the coordinate differences.

Here are details on finiteness and localization. For fixed $s$ every output at column $j$ is a maximum over $l\le j$ of an input value at $l$ plus a path score with $s$ counted rows and horizontal displacement $j-l$. Each input has at most $\binom{j-l+s}{s}$ such paths, each with $j-l+s$ weights, for $s\ge1$. For $s=0$ take just $l=j$. For $h_i=ai$ the location of the winning input has an exponential tail in $j-l$ at fixed $s$, by the gap $a-1/2>0$, the path count and the exponential bound for a sum of uniforms. Testing the path with no horizontal displacement gives value at least $h_j$. The same argument gives an exponential upper tail for the excess over $h_j$ at fixed $s$. In particular the finite evolutions have all fixed moments of local differences, and a horizontal block of length $n$ differs from its deterministic value by two such excesses. Horizontal translation preserves the law of the differences, and each increment has mean $a$.

For a stationary input the corresponding bound for $h_j-h_l-a(j-l)$ at a fixed fraction of $j-l$ decays faster than every inverse power by (PF2) of 20. The path count gives the same localization with superpolynomial tail for fixed $s$. The formula (R2) gives the stationary update since the path following the row backwards eventually steps off it by recovery and this linear gap. Indeed the term following the row back $L$ steps has value at most $H_{j-L}(t)+\sum_{r=j-L+1}^j W_r(t)$, strictly below $H_j(t)$ eventually by the axis estimates and the strong law. These arguments give the required stationarity and independence also after pinning at the input. Independence follows by taking the point-to-point limits using the preceding rows alone for the input differences.

On $m(h)$ the input values lie between $h_l$ and $h_{l+1}$. Hence the estimates just given, replacing $l$ by $l+1$ in the upper bound, localize all maximizing inputs uniformly along the path. The path has nondecreasing coordinates, as does its image. Its variation at every fixed output is the finite increase of that output, of all finite moments at fixed depth. These bounds justify the integrals. In particular their absolute expectations over the successive edges are summable.

## 2. One fresh row

Take $y=\Psi_W h$ with independent fresh weights $W_i$. We compare $M_{j,s}(y;f)$ with $M_{j,s+1}(h;f)$, using the same last $s$ rows in the two expressions. For clarity, a profile after this one fresh row but before the $s$ later ones will have lower-case coordinates. All row maps act in increasing station order.

Fix a station $r\le j$. Given $h$, the first-row weights through $r$, those strictly beyond $r+1$, and the $s$ later rows, write
$$
 c=y_r,\quad H'=h_{r+1},\quad q=\max(c,H'),\qquad
 w=W_{r+1},\quad U\ \text{an independent uniform}.
$$
Thus $w,U$ are independent of the data fixed here. In the row at issue set the sites $l<r$ to $y_{l+1}$, the site $r$ to $x$, the site $r+1$ to $z$, and generate all $l>r+1$ as in (R1) using $h_l,W_l$ and the new left neighbor. Call this the profile $Y(x,z)$. Write $Q_i=Q_i(Y(x,z))$ and use $\Omega=f(Q)\,dQ_j$ for the induced form in the plane. The following line integrals refer to this same form.

The edge at $r$ of $m(y)$ follows
$$
 c\le x\le q+w,\qquad z=q+w .
 \tag{R7}
$$
The image of the $r$ edge of $m(h)$ in a fresh row can use weights $W_{l+1}$ at $l<r$, then $U$ at $r$, and $W_l$ at $l>r$. This is a product row independent of $h$. For $l<r$ the output is $y_{l+1}$, by (R2) and translation, and the rest evolves by the local recursion. Thus the image edge follows
$$
 c+U\le x\le q+U,\qquad z=\max(H',x)+w .
 \tag{R8}
$$
Constant parts of the parametrization do not contribute. Different edges may use different choices of joint coupling, since we compare their expected integrals separately.

Insert a path $C_r$ before (R8), from $x=c$ to $c+U$ on the same graph $z=\max(H',x)+w$. It changes site $r$ and propagates to its right with unchanged weights. It begins at the initial profile of (R7). At the end of (R7) the next such correction $C_{r+1}$ moves $z$ from $q+w$ to $q+w+U$ at $x=q+w$. For this assertion we use $y_{r+1}=q+w\ge h_{r+1}$, and $U$ has the right fresh law for $C_{r+1}$ too.

The expected integrals on the $C_r$ are absolutely summable over $r\le j+1$. To see this at fixed $j,s$, all profiles on $C_r$ lie between $y_l$ and $y_{l+1}+1$ at site $l$. For $l\ge r$ this holds because at $r$ the change from $y_r$ is at most one and propagation costs no more than one. For $l<r$ it is immediate. Therefore the maximizing inputs for later products at every tested output are localized with the tail bounds of §1, and the output differences have bounded moments uniformly in $r$. With $L=j-r$ large, except for superpolynomially small probability, the correction stops before $r+\lfloor L/2\rfloor$. Otherwise
$$
 y_{r+\lfloor L/2\rfloor}\le y_r+1+\sum_{l=r+1}^{r+\lfloor L/2\rfloor} W_l .
$$
Indeed a strict effect at the last site requires the changed value at $r$ to propagate through the entire interval. The displayed bound has superpolynomially small probability by the gap and the estimates for $y$, using the finite evolution case at one further row when applicable. The subsequent ancestors for output $j$ avoid these affected sites outside another such error. The variation of $Q_j$ on $C_r$ is at most one by monotonicity and nonexpansion, so Cauchy–Schwarz proves the summability. The contribution for $r>j$ vanishes by direction of propagation.

Upon summing over $r$ we may thus compare (R7) followed by $C_{r+1}$ with $C_r$ followed by (R8), cancelling all the inserted corrections. In the latter path exchange $U,w$ in law to obtain
$$
 c\le x\le q+w,\qquad z=\max(H',x)+U .
 \tag{R9}
$$
Both paths now end at the same point. We may insert the initial vertical from $q+U$ to $q+w$ at $x=c$ for the first path since its expected integral is zero by exchange. This gives a closed curve by reversing (R9).

Let
$$
 L_{lj}(x,z)=\partial_x Q_l\,\partial_z Q_j-\partial_z Q_l\,\partial_x Q_j .
$$
The expected integral of the closed curve, conditional on the fixed data, is
$$
 \int_c^\infty\int_\mathbb R
 \mathbb E_{w,U}\left[
 \mathbf1_{\{x\le q+w\}}
 \left(\mathbf1_{\{z\le\max(H',x)+U\}}-\mathbf1_{\{z\le q+w\}}\right)\right]
 \sum_l \partial_l f(Q)L_{lj}(x,z)\,dz\,dx .
 \tag{R10}
$$
This is integration over the signed region between the curves, positive where (R9) lies higher since the segment (R7) goes to the right. All the maps are piecewise affine on the bounded region for fixed data, with locally finitely many pieces almost surely. Inputs arbitrarily far to the left cannot win by the localization in §1 since their values are fixed and a competitor has a fixed lower bound over the region. Integrate on the affine pieces. The contributions on a common side cancel since $f(Q)$ and the tangential derivative of $Q_j$ agree there. This verifies (R10) also when the curves cross. For fixed $r$ the finite signed area integral has bounded absolute value by the derivative bounds times a constant multiple of $1+q-c$, which is integrable.

For $c\le x\le q$ the expectation in (R10) vanishes since $\max(H',x)=q$ except possibly at the endpoint and there is no restriction on $w$. At $x=q+u$ with $0<u<1$ and $z=x+v$ the expectation vanishes for $v\notin[0,1]$, and otherwise equals
$$
 (1-u)(1-v)-(1-u-v)^+
       =\min\{uv,(1-u)(1-v)\}=:K_+(u,v).
 \tag{R11}
$$
There is no contribution for $x>q+1$.

The derivatives in $x,z$ are zero or one almost everywhere, and $L_{lj}$ is nonnegative for $l<j$ and nonpositive for $l>j$. Indeed at the row of $Y$, dependence on $x$ is confined to site $r$, and that on $z$ to sites at $r+1$ or farther to the right. In later rows the winning row indices are ordered by path crossing. Two strictly reversed origins on an open affine region would force a tie by exchanging the two tails, while the origins in the two derivative classes have different slopes. Thus the claim holds regardless of ties within one class. In particular for $l<j$, $L_{lj}$ is the indicator that $Q_l$ uses $x$ and $Q_j$ uses $z$ at points of differentiability.

## 3. The exact integral and decay of the initial term

For $i<j$ and input law $h$ use the data of §2 and define
$$
 \mathcal R^{h,s}_{ij}(g)=\sum_{r\le i}\mathbb E
 \int_0^1\int_0^1 K_+(u,v)\,
    L_{ij}(q+u,q+u+v)\,g(Q(Y(q+u,q+u+v)))\,du\,dv .
 \tag{R12}
$$
These are nonnegative measures, defined first for $g\ge0$. At $g=1$ the sum is finite. Indeed apply (R10) to $f(Q)=Q_i-Q_j$, where all terms from the individual signed areas after integrating $w,U$ have one sign and the three series of expected path integrals converge absolutely. Thus (R10) gives
$$
 M_{j,s}(y;f)-M_{j,s+1}(h;f)
 =\sum_{l<j}\mathcal R^{h,s}_{lj}(\partial_l f)
   -\sum_{l>j}\mathcal R^{h,s}_{jl}(\partial_l f).
 \tag{R13}
$$
In the second sum sites $r>j$ cannot contribute as the determinant then vanishes. This accounts for the common upper cutoff in the cancellation of corrections. Only the finitely many tested sites matter. All formulas also hold for nonstationary row number $m$ in the finite evolution since the input law is then fixed before the fresh rows are drawn.

**Deterministic initial row.** Take $h_l=a l$ and $s=m$. For a profile along $m(h)$ the change of values is nonincreasing in the site index, lying in $[0,a]$. The change in the image by $Q$ is also nonincreasing. In fact for two output stations take a maximizing path to the left one before the change and one to the right one after the change. If their starting indices are ordered then the gain at the left station is at least that at the right one by testing the two paths. In the reversed case the paths meet, and the same conclusion follows by exchanging the portions after the meeting. This includes the identity map. Thus all distances from the output station $j$ are no larger on the image path than at the initial point of that path. Since the path is coordinatewise nondecreasing and its output endpoint is the original output plus $a$ everywhere, for the tests in (R3)
$$
 M_{j,m}(H^{[0]};f)\le a\,\mathbb E f(H^{[m]}).
 \tag{R14}
$$
For smooth such tests the first partials at $l<j$ are nonpositive and those at $l>j$ nonnegative. Telescope (R13) with $h=H^{[m-s-1]}$ for $0\le s<m$ to obtain (R3) at the finite evolutions.

**Stationary initial row.** We prove for fixed $f,j$ as in §1 and stationary input $h=H$ that
$$
 \lim_{T\to\infty}M_{j,T}(H;f)=a\mathbb E f(H).
 \tag{R15}
$$
We give details also to control the tail in the positive series. Write $\mathfrak b(p)=\max_{x\ge0}(G(x)-p x)$ for $G(x)=g(x,1)$. On a compact interval of means the contact ratios are bounded and bounded away from zero. By the Hölder estimate for $G'$ in 20, the contacts of any two labels $p<p'$ are ordered with separation at least $c|p'-p|^P$ for some fixed $P\ge1$. As in [63, (S10)](../63-shift/proof.md), convexity then gives
$$
 \mathfrak b(p+2u)-2\mathfrak b(p+u)+\mathfrak b(p)
   \ge c u^{P+1}
$$
for $u>0$ small. For example integrate the difference of two slopes of $\mathfrak b$ at distance $u$, each the negative of a contact at points of differentiability.

Use the five stationary rows at $a,a\pm u,a\pm2u$ with common weights, where $u=T^{-\tau}$ with $\tau>0$ small, and pin the inputs at station zero. Include the deterministic linear input of slope $a$ and all intermediate inputs along $m(H)$. For all stations $|i|\le T$, all relevant winning input indices lie in $[-C T,T]$ except for probability $O_D(T^{-D})$ at every $D$. To see this let $l=i-L$ and $L\ge C_0 T$. For the intermediate inputs the best possible value there is bounded above using $H_{l+1}$ and the baseline competitor is at least $H_i$ at station $i$. By (PF2) the needed lower bounds on $H_i-H_{l+1}$ at a slope strictly between $1/2$ and $a$ fail with probability decreasing faster than every inverse power of $L$, uniformly on compact mean intervals. The path count is now $\binom{L+T}{T}=\exp(o_{C_0}(1)L)$ with $o_{C_0}(1)\to0$ uniformly as $C_0\to\infty$. The probability of a path closing the gap is exponentially small in $L$ by the uniform law. Sum over $L$ and $i$, and use the same argument for the other profiles.

In this window all five inputs at label $p$ are within $T^{\beta'}$ of $p l$, and their outputs are within $T^{\beta'}$ of $p i+T\mathfrak b(p)$ except for another such error, taking $\beta<\beta'<1$ from (PF3) of 20 and using both axes. Thus the intermediate and linear profiles have those approximations at label $a$ up to a constant by nonexpansion on the localized range. For a maximizing input $l$ at station $i$ in a profile approximating $p$, comparison of its path with a stationary field at $p'$ gives
$$
 (p'-p)(l-i)\le T(\mathfrak b(p')-\mathfrak b(p))+C T^{\beta'} .
$$
Apply this at $p=a,p'=a+u$ and $p=a+2u,p'=a+u$. The winning origin at $a+2u$ is to the right of each one at $a$ by at least $cT u^P-C T^{\beta'}/u$, also at neighboring stations up to a unit loss. Choose $\beta'+\tau(P+1)<1$. The other two labels give the reverse ordering. Crossing and exchanging the tails of the paths to neighboring stations therefore bracket each intermediate or linear output increment by the two stationary increments at $a\pm2u$. This applies uniformly over the entire path.

Write $Q(0)$ for the initial point of the output path, $Q(\lambda)$ for a variable point, and $Q^{\rm lin}$ for the linear-input output. For $D_i q=q_{i+1}-q_i$ it follows that
$$
 \left\|\sup_\lambda |D_i Q(\lambda)-D_i Q(0)|
             +|D_i Q^{\rm lin}-D_i Q(0)|\right\|_2\le C T^{-\tau'}
 \quad(-T\le i<T)
 \tag{R16}
$$
for some $\tau'>0$. Indeed the expected difference of the two bracketing increments is $4u$. Exceptional probabilities cost less than every power, since the increments in question have at most polynomial growth in every fixed moment. To verify this and the interpolation in (R16), the whole change at station $i$ is bounded on localization by the largest unit input gap on $[-CT,T+1]$, with $q$-norm $O_{q,\epsilon}(T^\epsilon)$ for every $\epsilon>0$ by the unit tails. On larger ranges the preceding localization tail for the winning displacement is $O_D(L^{-D})$ for $L\ge C_0 T$, by the same summation. Enlarging the range dyadically and using Hölder thus gives that same moment bound for the full change. The linear-input excess has polynomial moments by the same displacement bound and bounded weights. For its gradient on the good event use the sandwich itself for uniform moments. The stationary gradients have all fixed moments uniformly. Interpolate the resulting first norm estimate with fourth norms, using $\epsilon$ sufficiently small.

Let $B_i$ be the total change at station $i$. This equals the variation by monotonicity and has expectation $a$ since shifting the stationary input preserves its law modulo translation and changes the expected pin by $a$. By (R16) and Cauchy–Schwarz,
$$
 M_{j,T}(H;f)=\mathbb E[f(Q(0)) B_j]+o(1),\qquad
 \|B_{j+r}-B_j\|_2\le C r T^{-\tau'}
$$
for $0\le r\le T/2$ and fixed $j$, absorbing a fixed number of gradients for $f$ by its derivative bound. Average the product over $m=\lfloor T^{\tau''}\rfloor$ simultaneous translates with $0<\tau''<\min(1,\tau')/2$. Replacing all second factors by $B_j$ costs $O_f(m T^{-\tau'})$. The first-factor average differs in second norm from $\mathbb E f(H)$ by at most $C_f m^{-\eta}$ for some $\eta>0$. Indeed at depth $\lfloor\sqrt m\rfloor$ use (R16) with a linear initial input and truncate the winning displacements for the tested outputs at $C_0\lfloor\sqrt m\rfloor$. This truncation changes the second norms by less than every inverse power of $m$ by localization and the polynomial moment estimates, using the no-horizontal-step path also in the truncated test. The new tests have bounded second norms by these approximations and are independent beyond distance $O_f(\sqrt m)$ by disjointness of the truncated arrays. Their average has variance $O_f(m^{-1/2})$. Stationarity permits these approximations separately for every translated test. Multiplying the resulting norm error by $\|B_j\|_2=O_\epsilon(T^\epsilon)$ with $\epsilon$ small proves (R15).

**The measure.** With $H$ as the input in (R12) put $\mathcal R_{ij}=\sum_{s\ge0}\mathcal R^{H,s}_{ij}$, $i<j$. Telescope (R13) to depth $T$ using stationarity. At $f(h)=h_i-h_j+a(j-i)$, $k=j-i>0$, the left integral is
$$
 M_j(H;f)=\mathbb E\left[
 \left(a-\sum_{l=i+1}^{j-1}(T_l(H)-a)\right)T_j(H)-\frac12 T_j(H)^2\right]
 =\frac12(a^2-v_H(k)+v_H(k-1)).
$$
The terminal contribution tends to zero by (R15). Monotone convergence proves
$$
 v_H(k)-v_H(k-1)=a^2-2\mathcal R_{ij}(1).
 \tag{R17}
$$
In particular all the measures are finite. The same telescoping now gives for every $f$ as in §1
$$
 M_j(H;f)-a\mathbb E f(H)=
 \sum_{l<j}\mathcal R_{lj}(\partial_l f)
   -\sum_{l>j}\mathcal R_{jl}(\partial_l f).
 \tag{R18}
$$
This proves (R3) for smooth tests with bounded derivatives by their derivative signs.

## 4. Order and gamma bounds

Both laws compared in (R3), after dividing $M$ by $a$, have unit mass. To pass from smooth tests to bounded coordinatewise nondecreasing Borel tests, first test a closed upper set $A$ in the finite vector space. The functions $(1-m\,\operatorname{dist}(\cdot,A))^+$ for nonempty $A$ are nondecreasing in each coordinate, as seen by translating a comparison point upwards. They are bounded and Lipschitz. Smooth by convolution with a nonnegative smooth compactly supported probability density at radius tending to zero and then let $m\to\infty$. Every Borel upper set can be approximated from inside in the first law by compact subsets, each of whose coordinatewise upward closure is closed and still contained in the set. The inequality for upper sets thus follows. Integrate upper-level indicators to obtain (R3). The argument also applies to the deterministic input at zero rows. The linear integral just used for (R17) applies to the finite rows too, with their own variances. Its sign follows by (R3) using the negative of the test, first clipped and then by integrability. This proves (R6).

For (R4) test a convex Lipschitz function $\phi$. If $E$ is an independent exponential of mean $a$, set $\psi(x)=\mathbb E\phi(x+E)$. This is convex, continuously differentiable, and $\psi-a\psi'=\phi$ by differentiating the integral with moving lower limit. Its derivative is bounded and nondecreasing. Write $X_m=h_m-h_0$, $X_0=0$. In (R3) at $j=m$ use $f(h)=\psi'(h_m-h_{-1})$. The earlier station $-1$ has been shifted to station zero on this edge. Thus
$$
 \mathbb E\psi(X_{m+1})-\mathbb E\psi(X_m)
 = M_m(h;f)\le a\,\mathbb E\psi'(X_{m+1})\qquad(m\ge0),
$$
by stationarity of spacings. Consequently $\mathbb E\phi(X_{m+1})\le\mathbb E\psi(X_m)$. Induction from zero gives (R4) for such tests. For an arbitrary real convex function take increasing finite maxima of affine supports at a countable dense set and pass to the limit after subtracting one integrable supporting line. The equality of means was verified in §1.

In particular for $|\theta|\le1/2$,
$$
 \mathbb E\exp(\theta(X_n/a-n))\le
 \exp\{n(-\theta-\log(1-\theta))\}\le e^{2 n\theta^2}.
$$
Taking both signs with $|\theta|=\min(1/2,u/(4n))$ gives (R5). This completes Theorem 1.

## 5. Consequences for the original program

For the stationary law write $q_k=\mathcal R_{0k}(1)$. At $k=1$ the $s=0,r=0$ contribution equals $\int_0^1\int_0^1 K_+(u,v)\,du\,dv=1/12$, since the two outputs are exactly $x,z$. Hence $\operatorname{Var}(H_1-H_0)\le a^2-1/6$. By (R5), $\|H_k-H_0-ak\|_p\le C p a\sqrt k$ for $p\ge1$. Aligned dyadic decompositions as in [20, Step 4](../20-profile/proof.md) give the same estimate for the maximum over partial sums, using $p\ge4$ and then the fourth norm for smaller orders.

For the ordinary scales in 19, use (PF14) of 20 to obtain $\Lambda_a(k)\le C\sqrt k$ and $A_T\le C\sqrt{w_T}$ by (PF4), uniformly on compact horizontal mean intervals. This removes the logarithmic losses of (L1) on both axes, for $\Lambda$ and for the antidiagonal moments. In (PF15) the proof with the bound $A_T\le C\sqrt{w_T}$ gives
$$
 \ell_a(s)\ge c s^{2/3},\qquad
 |G'(x)-G'(y)|\le C |x-y|^{1/2}
 \tag{R19}
$$
for small $s$ and on compact intervals of ratios, including contacts of zero antidiagonal mean. Indeed $s_T=A_T/T$ satisfies $s_T^{-1}\le C A_T w_T\le C w_T^{3/2}$ and $\ell_a(s_T)\ge c s_T\sqrt{w_T}$. At the first dyadic crossing below $s$, $s_T\asymp s$ by (E1) of 65, giving the length assertion. At $x<y$ with derivative gap $u>0$ the midpoint slope has sublevel length at most $y-x+4s/u$ by the two tangent bounds. Choose $c s^{2/3}=2(y-x)$ for small differences, proving the derivative assertion. The change to the simplex gives the same exponent for $f'$ of the shape there, using $f'(v)=G'(v/(1-v))-\mathfrak b(G'(v/(1-v)))$ with $\mathfrak b$ Lipschitz on the compact range. Here $f$ denotes the shape on the simplex, distinct from the test in the proof.

At the selected $t_*$, by (P1) of [75](../75-correlations/proof.md) the unit covariances on the horizontal axis are $O(k^{-1-\theta})$. Hence $v_H(k)-v_H(k-1)$ converges at rate $O(k^{-\theta})$ to the variance rate $\sigma_1^2$ in [74](../74-uniform/proof.md) by summing covariances and then using the Cesàro limit. It follows that
$$
 q_k=(a^2-\sigma_1^2)/2+O(k^{-\theta}).
$$
But (B4) for $m,n$ asks precisely for
$$
 \sum_{k=1}^m(q_{n+k}-q_k)\le A(m+n)^\gamma
 \qquad(m,n\ge1)
 \tag{R20}
$$
for one fixed $\gamma<1/4$. This is (R17) and the adjacent variance identity, with the increments in the original axis order having the same block variances by stationarity. The positivity of the $q_k$ and the power rate just obtained do not settle (R20).
