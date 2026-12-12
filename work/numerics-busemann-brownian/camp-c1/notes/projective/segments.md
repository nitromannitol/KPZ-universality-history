# Transverse moments by splitting a slab

Take the selected uniform model with $t=t_*$, $\rho=t/(1-t)$, $\mu=\nabla g(t,1-t)$, $B^c(x,y)=B(x,y)-\mu\cdot(y-x)$. This note uses [01](../../results/01-moments/proof.md), [09](../../results/09-labels/proof.md), [the checked (AD4) and (AD5)](../../checks/helper-01/diffusivity.md) and [the author estimate (HM1)](../sign/higher.md). Write
$$
 S(x,y)=B^c((x,0),(y,0)),\qquad
 M_d=\max_{|i|\leq d}|S(0,i)|,\qquad
 \ell_x=\log(2+x)\quad(x\geq0).
$$
Use the horizontal slab conventions of [03](../../results/03-exits/proof.md). For $m\geq1$ and $j\geq x$, let
$$
 R_x^m(j)=L((x,0),(j,m-1))+\omega_{(j,m-1)}
             -\mu_1(j-x)-\mu_2m,\qquad U_x^m=\max_{j\geq x}R_x^m(j).
$$
Thus the maximum omits the final weight on row $m$ and the step into that row is vertical. Let $J_m$ be an ordinary maximizing column for $U_0^m$, $K_m^x$ the first column of the recovering path from $(x,0)$ on row $m$, $K_m=K_m^0$, $z_m=\lfloor\rho m\rfloor$ and
$$
 F_m(j)=B^c((z_m,m),(j,m)),\qquad
 H_m=B^c((0,0),(z_m,m))=\max_{j\geq0}\{R_0^m(j)-F_m(j)\}.
$$
In particular $K_m$ attains the last maximum. The top profile $F_m$ is independent of the weights on rows zero through $m-1$.

## Theorem 27. A conditional moment estimate

Author claim. Use either one of the following assumptions.

1. Put $p=2$ and assume $\mathbb E S(0,n)^2\leq C n$ for all positive integers $n$. Set $s_m=m^{2/3}\ell_m^6$ and $a_m=\ell_m\sqrt{s_m}$.
2. Fix $2<p\leq3$ and assume $\|M_n\|_p\leq C\sqrt n$ for all positive integers $n$. Set $s_m=m^{2/3}$ and $a_m=\sqrt{s_m}$.

Then for $1\leq b<3p/2$ and $1\leq q<3p/4$,
$$
 \begin{aligned}
 \|K_m-\rho m\|_b+\|J_m-\rho m\|_b&\leq C_b s_m,\\
 \|H_m\|_q+\|F_m(K_m)\|_q&\leq C_q a_m .
 \end{aligned}
 \tag{T1}
$$
In particular the second estimate is an $L^2$ estimate with cost $C m^{1/3}$ if $p>8/3$. These bounds are conditional. A linear upper bound is open for this model.

For $1<\theta<3/2$ define the cost
$$
 u_m(d)=a_m(d/s_m)^{1/2+\theta}.
$$
For every $3/2<\beta<3p/2$ there is such a $\theta$ for which the following also holds, with any integer $a$ and any $s_m\leq d\leq m$.
$$
 \mathbb P\left\{\begin{array}{c}
 \exists x\in[a,a+d]\cap\mathbb Z,\ j\geq x:\\
 |j-x-\rho m|\geq d,\quad R_x^m(j)\geq-u_m(d)
 \end{array}\right\}\leq C_\beta (d/s_m)^{-\beta}.
 \tag{T2}
$$
The event in (T2) uses only the slab. In particular it does not involve the boundary $F_m$ used below in its probability estimate.

### Step 1. Estimates for single starts, proved conditionally

Put
$$
 Z_m=\mathbb E|F_m(K_m)|,\qquad
 D_m=1+Z_m+\mathbb E|U_0^m|,\qquad
 Y_m=1+\mathbb E|K_m-\rho m|+\mathbb E|J_m-\rho m|.
$$
These are the parameters of (AD4) and (AD5). We first show
$$
 Y_m\leq C s_m,\quad D_m\leq C a_m,\quad
 \|U_0^m\|_r\leq C_r a_m\quad(1\leq r<3),\quad
 \mathbb E|H_m|\leq C a_m.
 \tag{T3}
$$
Indeed under the linear variance bound, (AD4) and (AD5) give $Y_m\leq C m^{2/3}\ell_m^{5/3}$ and $D_m\leq C m^{1/3}\ell_m^{10/3}$ as detailed in [the slab comparison, Step 1](../sign/conditional.md). The ordinary moments at this latter scale are [(HM3)](../sign/higher.md). Also $H_m^+\leq (U_0^m)^++|F_m(K_m)|$, and $\mathbb E H_m=0$. This proves (T3) in case 1.

In case 2 the same initial bounds hold. To remove their logarithms first use
$$
 Z_m\leq C\sqrt{Y_m}.
$$
Indeed take the central interval of radius $\lceil Y_m\rceil$ and dyadic annuli of radii $d\geq\lceil Y_m\rceil$ about $\rho m$. The central cost is at most $C\sqrt{Y_m}$ by the profile assumption. An annulus costs at most $C\sqrt d\,(Y_m/d)^{1-1/p}$ by Hölder and Markov, summable since $p>2$.

Write $b_m=-\mathbb E U_0^m$, $B_m=\sup_{i\geq0}2^{-\alpha i} b_{2^i m}$ for any fixed $1/3<\alpha<1/2$. We have $0\leq b_m\leq Z_m$ by the optimizing rule bound and $\mathbb E H_m=0$, so $B_m<\infty$ by the initial bounds. By (HM1), $\mathbb E|U_0^m|\leq C_\alpha B_m$. The quadratic bound following (AD4) gives $Y_m\leq C\sqrt{m D_m}$, initially for large $m$ and then at all $m$ by enlarging the constant. Consequently
$$
 Z_m^4\leq C m(1+Z_m+B_m),\qquad
 b_m\leq Z_m\leq C\big\{m^{1/3}+(m B_m)^{1/4}\big\}.
$$
Since $B_{2^i m}\leq2^{\alpha i}B_m$ and $(1+\alpha)/4<\alpha$, taking the weighted supremum in the last inequality gives $B_m\leq C m^{1/3}$. Thus $Z_m,D_m\leq C m^{1/3}$, $Y_m\leq C m^{2/3}$ and the $H_m$ bound follows as before. For each $r<3$ choose $\alpha>1/3$ also satisfying $\alpha r<1$ and apply (HM1). This proves (T3).

Put $g_m=\ell_m$ in case 1 and $g_m=1$ in case 2. In both cases $a_m=g_m\sqrt{s_m}$ and for $1\leq d\leq C_0 m$,
$$
 \|M_d\|_p\leq C(C_0)g_m\sqrt d .
 \tag{T4}
$$
For case 1 use the dyadic maximal bound in the proof of (AD5).

### Step 2. A preliminary bound for one slab, proved conditionally

Fix constants $C_0>1$, $0<c_0<1$, and $1<\theta<3/2$. For $s_m\leq d\leq C_0 m$ put $X=d/s_m$ and $u=u_m(d)=g_m\sqrt d\,X^\theta$. For a slab of height $l\in[c_0m,m]$, any deterministic interval $I$ of width at most $C_0d$, and fixed constants $A>0$, $c_1>0$, one has
$$
 \mathbb P\left\{\begin{array}{c}
 \exists x\in I\cap\mathbb Z,\ j\geq x:\\
 |j-x-\rho l|\geq c_1 d,\quad R_x^l(j)\geq-Au
 \end{array}\right\}
 \leq C X^{-\eta},\qquad \eta=\frac34-\frac{\theta}{2}>0 .
 \tag{T5}
$$
All constants may depend on the fixed parameters. The variables here may be translated to any initial row.

First take a deterministic start $b$. The tilted maxima
$$
 A_\pm=\sup_{j\geq b}\{R_b^l(j)\pm\lambda(j-b-\rho l)\}
$$
satisfy $\mathbb E|A_\pm|\leq C(D_l+\lambda^2 l)$ for $\lambda$ sufficiently small, by the Harris inequality argument in the proof of (AD4). This uses the quadratic lower bound on the tangent cost for bounded slopes and a linear cost for larger slopes. Choose $\lambda=\sqrt{u/m}$, admissible for all large $m$ since $u_m(C_0 m)=o(m)$ by $\theta<3/2$. If a displacement from $b$ is at least $c_1d/2$ in absolute value at reward at least $-(A+1)u$, then $\max(A_+^+,A_-^+)+(A+1)u\geq\lambda c_1d/2$. Its probability is at most
$$
 C\frac{\sqrt{m u}}{d}\leq C X^{-\eta},
$$
by (T3), $u\geq a_m$ and $g_m^{1/2}m^{1/2}s_m^{-3/4}\leq C$.

For a positive displacement and an arbitrary start, cover the integer starts in $I$ by a bounded number of cells with integer right endpoints $b$ and width at most $c_1d/4$. Bounded $m$ or $d$ can be absorbed into the constant. Except with probability at most $C X^{-1}$ the stationary exit from each $b$ is at most $b+\rho l+c_1d/2$ by (T3). Thus for an exceptional path from $x$ in this cell its terminal column $j$ satisfies $j\geq K_l^b$. Crossing a path from $x$ to $j$ with the stationary path from $b$ gives
$$
 R_x^l(j)-R_b^l(j)
 \leq R_x^l(K_l^b)-R_b^l(K_l^b)
 \leq S(x,b).
$$
The last inequality compares stationary maxima from $x,b$ with the same terminal profile. By (T4), the probability of $\max_x|S(x,b)|>u$ in the cell is at most $C X^{-\theta p}$. On the complement, $R_b^l(j)\geq-(A+1)u$ at displacement at least $c_1d/2$. Apply the fixed-start estimate. For negative displacements use cells with left endpoints $b$, exclude $K_l^b<b+\rho l-c_1 d/2$ and exchange the ordering in the crossing argument. This proves (T5).

### Step 3. A bound for positive slab rewards, proved conditionally

Suppose for some $1\leq q<3$, $q\leq p$, we have
$$
 \|H_l\|_q\leq C_q a_l\qquad(l\geq1).
 \tag{T6}
$$
This holds for $q=1$ by (T3). In the setup of Step 2, for each fixed $c>0$,
$$
 \mathbb P\{\sup_{x\in I\cap\mathbb Z}U_x^l>c u\}
 \leq C\left\{X^{-(1/2+\theta)q}+X^{-\theta p}\right\}.
 \tag{T7}
$$
Indeed anchor the top profile at the characteristic column for one fixed integer start $b\in I$, and use the *same* anchor for all starts in $I$. Let $\mathcal W$ consist of the weights in the slab. The stationary maximum for any $x$ with this anchor is $(H_l)_{(b,0)}+S(x,b)$. It bounds from below the ordinary value $U_x^l$ minus a top profile increment with terminal column chosen using $\mathcal W$ only. This increment has zero conditional mean given $\mathcal W$, by independence and the exponential ordinary exit tail beyond $C l$ in [03](../../results/03-exits/proof.md). Hence
$$
 \sup_{x\in I\cap\mathbb Z} U_x^l
 \leq \mathbb E[(H_l)_{(b,0)}\mid\mathcal W]
 +\mathbb E[\max_{x\in I\cap\mathbb Z}|S(x,b)|\mid\mathcal W].
$$
Apply conditional contraction with (T6) and (T4), then Markov's inequality. The empty interval is immediate. This proves (T7).

### Step 4. Splitting into independent slabs, proved conditionally

Under (T6), we show (T2) whenever
$$
 \frac32<\beta<\min\{(1/2+\theta)q,\ \theta p\}.
 \tag{T8}
$$
Let $P_m(d)$ denote the probability in (T2), independent of the integer $a$. For $d<s_m$ allow the trivial estimate $P_m(d)\leq1$. First choose an integer $M$ so large that $M\eta>\beta$ in (T5). We will take a fixed integer $k$ sufficiently large depending on $M,\beta,\theta$ and split the $m$ rows into $k$ consecutive slabs of heights $l_1,\ldots,l_k$, each $\lfloor m/k\rfloor$ or $\lceil m/k\rceil$. We treat sufficiently large $m$, with a threshold allowed to depend on these parameters.

For a candidate path in (T2), let $x_0=x$ and $x_i$ be its first column in the terminal row of slab $i$. Define
$$
 e_i=x_i-x_{i-1}-\rho l_i,\qquad
 D_*=\max_{1\leq j\leq k}\left|\sum_{i=1}^j e_i\right|.
$$
The endpoint forces $D_*\geq d$. If $D_*>C_2m$ for $C_2$ sufficiently large, the last displacement $x_k-x_0$ exceeds $C_2m$ by monotonicity of the columns. The far linear tangent cost, (M3) and $u_m(d)\leq u_m(m)=o(m)$ give probability $O(e^{-c m})$ summed over the at most $m+1$ starts and all those endpoints, as in [03, Step 1](../../results/03-exits/proof.md).

Group the other possibilities by $D\leq D_*<2D$ for $D=d,2d,4d,\ldots$ up to $C_2m$. Fix one such $D$ and put $X_D=D/s_m$, $u_D=u_m(D)$. Each $x_{i-1}$ lies within $3D$ of the deterministic center $a+\rho(l_1+\dots+l_{i-1})$. In each slab use all integer starts in this interval. Except with probability at most $C_k X_D^{-\beta}$ by (T7) and (T8), every one of these ordinary slab maxima is at most $u_D/k$. Consequently every segment of the candidate path has reward at least $-2u_D$. Indeed their rewards add to at least $-u_m(d)\geq-u_D$, and each other segment has reward at most $u_D/k$.

If at least $M$ of the $k$ displacements have $|e_i|\geq D/(2k)$, there are at least $M$ slabs as in (T5), with $d$ there replaced by $D$. The event in each slab tests existence from a deterministic interval and is measurable in that slab alone. Independence, (T5) and a union over the subsets of size $M$ give probability at most $C_k X_D^{-M\eta}$. This uses no independence of the candidate paths.

Otherwise the total contribution of displacements smaller than $D/(2k)$ is at most $D/2$. Since $D_*\geq D$, at least one of the other displacements has magnitude at least $D'=D/(2M)$. For large enough $k$, uniformly for the indicated $l_i$ and sufficiently large $m$,
$$
 \frac{s_{l_i}}{s_m}\leq (2/k)^{2/3},\qquad
 u_{l_i}(D')\geq 2 u_D .
$$
For the second inequality use $g_{l_i}/g_m\geq1/2$ at large $m$, with ratio at least $\frac12(2M)^{-1/2-\theta}(k/2)^{2\theta/3}$. If $D'\leq l_i$, cover the interval of starts of width $6D$ by at most $C M$ intervals of width $D'$ with integer left endpoints. The required event in this slab has probability at most $CM P_{l_i}(D')$. If $D'>l_i$, the displacement is at least $l_i$ and the allowed cost $2u_D=o(m)=o(l_i)$. The quadratic and far linear tangent bounds and (M3) give probability $O_k(e^{-c_k m})$, summed over $O_k(m)$ starts and all endpoints. The absolute constant in the number $C M$ of intervals does not depend on $k$.

Induct on $m$ with target $P_m(d)\leq C_* (d/s_m)^{-\beta}$ for every $0<d\leq m$. In the sum over $D$, the terms from the smaller slabs are bounded by
$$
 C_*(d/s_m)^{-\beta}
 \frac{C M k\{2M(2/k)^{2/3}\}^{\beta}}{1-2^{-\beta}}.
$$
This coefficient is less than $1/2$ for large enough $k$ since $\beta>3/2$. Fix such a $k$. All other bounds have sum at most $C_k(d/s_m)^{-\beta}$, including exponentially small remainders. Taking $C_*$ sufficiently large for these bounds and the bounded initial $m$ completes the induction. This proves (T2) under (T8).

### Step 5. Improving the moment, proved conditionally

With (T6) and (T8) we have
$$
 \mathbb P(|K_m-\rho m|\geq d)+\mathbb P(|J_m-\rho m|\geq d)
 \leq C_\beta(d/s_m)^{-\beta}\qquad(s_m\leq d\leq m).
 \tag{T9}
$$
For $J_m$ apply (T2) and include the event $U_0^m<-u_m(d)$ controlled by (T3) and (T8). For $K_m$, use dyadic annuli $D\leq |K_m-\rho m|<2D$ for $D=d,2d,\ldots$ up to $m$. On each, either (T2) applies at $D$, $|H_m|\geq u_m(D)/2$, or the terminal maximum within distance $2D+1$ from the anchor exceeds $u_m(D)/2$ in absolute value. The two latter events cost at most $C X_D^{-\beta}$ by (T6), (T4) and (T8). Sum the geometric series.

Displacements larger than $m$ in either case have tails smaller than every power of the displacement. For $K_m$ sum (L1) of [09](../../results/09-labels/proof.md) over the possible first columns at distance larger than $m$. All corresponding path fractions are separated from $t$ by a fixed constant. For $J_m$ use the ordinary concentration and far cost as in Step 4, comparing with the fixed anchor reward, which is at least $-o(m)$ apart from any prescribed inverse power of $m$ by (M3). For distances larger than a sufficiently large multiple of $m$ the comparison with the deterministic lower bound $-C m$ on $U_0^m$ gives exponential decay in the distance. This justifies both (T9) and integration for all transverse moments below $\beta$.

For every $1\leq q'<3$ satisfying
$$
 \frac1{q'}>\frac1p+\frac1{2\beta},
 \tag{T10}
$$
(T9) gives $\|F_m(K_m)\|_{q'}+\|F_m(J_m)\|_{q'}\leq C_{q'} a_m$. Indeed the central interval has this cost by (T4), and the dyadic annulus of radius $D\geq s_m$ through $m$ costs at most
$$
 C g_m\sqrt D\,(D/s_m)^{-\beta(1/q'-1/p)}
$$
by Hölder, summable by (T10). The larger displacements cost a bounded amount by the preceding tails and all unit moments. From
$$
 U_0^m-F_m(J_m)\leq H_m\leq U_0^m-F_m(K_m)
$$
we obtain (T6) at $q'$ by (T3).

Start with $q=1$ and choose $\theta$ arbitrarily close to $3/2$. Whenever (T6) holds for $1\leq q<3p/4$, we may take $\beta$ arbitrarily close to $2q$ from below in (T8). Thus (T6) improves to every $q'$ strictly below $4p q/(4q+p)$. This function is increasing and strictly above $q$ on $[1,3p/4)$ and fixes $3p/4$. Iterating, for example by taking midpoints with the improved upper endpoint, reaches every $q<3p/4$ by monotonicity of norms. Taking $\beta$ arbitrarily close to $3p/2$ in (T8) proves (T1) and (T2). $\square$

## First open step

The estimates in (T1) start with a variance or higher moment assumption on the natural horizontal profile. The unconditional bounds of [01](../../results/01-moments/proof.md) and [09](../../results/09-labels/proof.md) do not give either assumption. In particular the first case does not give a second moment estimate for $H_m$ on the scale $m^{1/3}$.
