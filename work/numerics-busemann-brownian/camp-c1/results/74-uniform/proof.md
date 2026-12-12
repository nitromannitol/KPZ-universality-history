# The Brownian limit in the original bounded model

## Statement

Take independent uniform $[0,1]$ weights on the vertices of $\mathbb Z^2$. In up-right last passage $L(x,y)$ omit the terminal weight. Let $g$ be its shape, $f(t)=g(t,1-t)$ and
$$
 v=t_*=\min\operatorname*{arg\,max}_{0\le t\le1}
             \{f(t)+(t-1/2)^2\},\qquad \xi=(v,1-v).
$$
Write $B$ for the point-to-point limit of $L(x,z)-L(y,z)$ as $z$ tends to infinity in direction $\xi$, $\mu=(a,b)=\nabla g(\xi)$,
$$
 S^{(r)}_k=B(0,k e_r)-k\mu_r,\qquad d=a-b=1-2v,
 \qquad r=1,2.
$$
We keep the conventions in [01, Corollary 2](../01-moments/proof.md) and [63](../63-shift/proof.md), in particular the differentiability input in 01. The strict quadratic supporting gap there gives an interior direction outside every flat edge. The law has top mass zero and sixth moment $1/7$. It is outside the classical exponential and geometric models, and its outgoing increments are dependent as shown at the end of 01.

**Theorem 1.** Use the finite nonnegative number $\delta$ in [73, (M1)](../73-martingale/proof.md). Put
$$
 D=d^2+2\delta,\qquad \sigma_1^2=(1-v)D,\qquad \sigma_2^2=vD .
 \tag{U1}
$$
These numbers are strictly positive. In $D([0,1],\mathbb R^2)$ with the $J_1$ topology,
$$
 \left(\frac{S^{(1)}_{\lfloor nt\rfloor}}{\sqrt n},
       \frac{S^{(2)}_{\lfloor nt\rfloor}}{\sqrt n}\right)_{0\le t\le1}
   \ \Longrightarrow\ (\sigma_1 W_1(t),\sigma_2 W_2(t))_{0\le t\le1},
 \tag{U2}
$$
where $W_1,W_2$ are independent standard Brownian motions. For some $\eta'>0$, each axis $r=1,2$ and all positive integers $m,n$,
$$
 \begin{split}
 \left|\operatorname{Var}(S^{(r)}_n)-\sigma_r^2 n\right|&\le C n^{1-\eta'},\\
 \left|\operatorname{Cov}(S^{(r)}_m,S^{(r)}_{m+n}-S^{(r)}_m)\right|
    &\le C(m+n)^{1-\eta'} .
 \end{split}\tag{U3}
$$
For $1\le p<\infty$, $\|\max_{0\le j\le n}|S_j^{(r)}|\|_p\le C_p\sqrt n$.

Thus the two-sided estimate (AD1) holds at the selected law and direction. The proof of (U2) uses a comparison on the underlying measures beyond what is asserted in (U3). The exponent in (U3) does not give the one-sided exponent below $1/4$ of (B4).

## 1. Variance, projection and moments

Use the antidiagonal $H_j=B((-j,j),0)$ and put $J_j=H_{j+1}-H_j$, $Z_j=H_j-H_0-dj$ for $j\in\mathbb Z$. The $J_j$ form a stationary sequence with mean $d$. Set $V(k)=\mathbb E Z_k^2$ for $k\ge0$. By [25, (MS1)](../25-caps/slope.md) $v<1/3$, hence $d>1/3$. With $0<\eta<1/2$ decreased if necessary, (M1) gives
$$
 V(k)=D k+O(k^{1-\eta}),\qquad
 \|Z_i-Z_j\|_2\le C\sqrt{|i-j|}.
 \tag{U4}
$$
For the first line sum first differences from zero, and for the second use stationarity in either orientation.

Let $p_1(k)=\lfloor(1-v)k\rfloor$, $p_2(k)=\lfloor v k\rfloor$. In the **same** Busemann field,
$$
 \|S^{(1)}_k+Z_{-p_1(k)}\|_q+
 \|S^{(2)}_k+Z_{p_2(k)}\|_q
       \le C_q k^{1/3}\log^P(2+k),\qquad 1\le q<\infty .
 \tag{U5}
$$
Indeed insert $(p_1,-p_1)$ and $(-p_2,p_2)$ respectively in the cocycle differences. The two centered first legs are exactly $-Z_{-p_1}$ and $-Z_{p_2}$. With $\rho=v/(1-v)$ the second legs have displacements $(k-p_1,p_1)$ and $(p_2,k-p_2)$, each within a bounded distance of $(\lfloor\rho l\rfloor,l)$ with $l$ the corresponding second displacement coordinate. For large $k$ both $l$'s are comparable to $k$. Use stationarity, [20, (PF16)](../20-profile/exits.md) at the rounded contact and [64, (L7)](../64-lift/proof.md) on $A_l$, together with the unit moments in 01. This proves (U5), enlarging constants for bounded $k$.

In particular both axis second norms are bounded by $C\sqrt k$. The difference of the squared norms in the comparison of each axis with its projection is then at most $C k^{5/6}\log^P(2+k)$ by (U5). Thus (U4) and rounding give the first inequality in (U3), for example with $\eta'=\min(\eta,1/8)$. Twice the covariance is the variance at $m+n$ minus the variances at $m$ and at $n$, by stationarity. This gives the other inequality for **all** lengths. Taking first moments from the second norm bound, [20, Theorem 1 and (PF14)](../20-profile/proof.md) with $\alpha=1/2$ gives the asserted maximal moments on the first axis. The second uses reflection, with horizontal mean $b$ in that orientation. By inserting one more vertex to write an antidiagonal difference as the sum of two signed axis differences,
$$
 \|Z_i-Z_j\|_q\le C_q\sqrt{|i-j|},\qquad 1\le q<\infty .
 \tag{U6}
$$
No joint independence has been used in these estimates.

## 2. Testing the spatial translation identity

Fix a real $\psi\in C_c^2(\mathbb R)$, let $\psi_j=\psi(j/n)$ and set
$$
 c_j=\psi_{j-1}-\psi_j,\qquad
 Y(h)=\frac1{\sqrt n}\left(\sum_j c_j h_j-d\sum_j\psi_j\right),
 \qquad Y=Y(H)=\frac1{\sqrt n}\sum_j\psi_j(J_j-d).
$$
Use $\sum c_j=0$ and summation by parts. All sums involving the coefficients are finite, supported in $[-C n,C n]$. Their bounds include
$$
 \sum_j|c_j|\le C,\quad \sup_j|c_j|\le C/n,\qquad
 \sum_j|c_{j+1}-c_j|\le C/n.
 \tag{U7}
$$
Consider a twice continuously differentiable function $F$ on $\mathbb R$ with $F,F',F''$ bounded. A complex test is allowed by taking its parts. Use the function $h\mapsto F(Y(h))$ in [63, (S3),(S5)](../63-shift/proof.md). We show
$$
 \mathbb E[Y F(Y)]-D\left(\int_{\mathbb R}\psi^2\right)\mathbb E F'(Y)
           = O_{\psi,F}(n^{-\eta}),
 \tag{U8}
$$
with $\eta$ as in (U4) also decreased to be no greater than the exponent in (M2). The error is uniform under common bounds on the three test norms.

### The segment side

On segment $j$ of the path in (S3), with interpolation coordinate $s\in[0,1]$, the change in $Y$ from its initial value before *any* translations is
$$
 E_{j,s}=\frac1{\sqrt n}
         \left(\sum_{r<j}c_r J_r+s c_j J_j\right).
$$
Since $\sum_{r<j} c_r=-\psi_{j-1}$, we have
$$
 \sup_{j:\,\psi_j\ne0,\ s\in[0,1]}
   \left\|E_{j,s}+\frac{d\psi_{j-1}}{\sqrt n}\right\|_4
       \le C n^{-1}.
 \tag{U9}
$$
In fact $\sum_{r<j}c_r(J_r-d)$ is a sum of $c_r(Z_{r+1}-Z_r)$. Its fourth norm is at most $C/\sqrt n$ by (U6), the end coefficient and the total variation in (U7). The fractional term costs $C/n$ before division by $\sqrt n$. In particular $\|E_{j,s}\|_4\le C/\sqrt n$ on this range.

Multiply the identities (S5) by $\psi_j/\sqrt n$ and sum. The left side is
$$
 \begin{split}
 &\frac1{\sqrt n}\sum_j\psi_j
   \left(\mathbb E\int_0^1 J_j F(Y+E_{j,s})\,ds-d\,\mathbb E F(Y)\right)\\
 &\qquad=\mathbb E[Y F(Y)]
        -\frac d n\sum_j\psi_j\psi_{j-1}\,\mathbb E[J_j F'(Y)]
                   +O(n^{-1/2})\\
 &\qquad=\mathbb E[Y F(Y)]
        -\frac{d^2}n\sum_j\psi_j\psi_{j-1}\,\mathbb E F'(Y)
                   +O(n^{-1/2}).
 \end{split}\tag{U10}
$$
Here $J_j\,ds$ is the signed differential, including negative $J_j$. The Taylor remainder costs $C/n$ per integrand in expectation by Cauchy–Schwarz, using the second moment of $J_j$ and the fourth moment bound on $E_{j,s}$. The linear approximation in (U9) costs the same. For the last line, $\|\sum_j\psi_j\psi_{j-1}(J_j-d)\|_2\le C\sqrt n$ by summation by parts, the bounded total variation of these product coefficients and (U4). The two factors need not be independent.

### The measure side

The right side of the same sum is exactly
$$
 \frac1n\sum_{j<l}(\psi_j c_l-\psi_l c_j)
              \mathcal D_{jl}(F'(Y(Q))) .
 \tag{U11}
$$
Indeed the derivative with respect to $h_l$ is $c_l F'(Y(h))/\sqrt n$. For a nonzero summand, $k=l-j\le C n$ and $\sum |c_r|/\sqrt n\le C'/\sqrt k$. Apply [73, (M2)](../73-martingale/proof.md), including its provision on constants, to replace the measure term by $\delta\,\mathbb E F'(Y)$ with error at most $C k^{-\eta}$. The total error is bounded by $C n^{-2}\sum_{k\le C n}n k^{-\eta}\le C' n^{-\eta}$. Now
$$
 \sum_{j<l}(\psi_j c_l-\psi_l c_j)
    =\sum_j\psi_j(\psi_j+\psi_{j-1}),
$$
since the coefficient sums strictly above and strictly below $j$ are $\psi_j$ and $-\psi_{j-1}$. Thus (U11) equals $2\delta(\int\psi^2)\mathbb E F'(Y)+O(n^{-\eta})$. Comparing to (U10), using the Riemann sum errors $O(n^{-1})$, proves (U8). In particular the $d^2$ term comes from the signed integral along the partially translated layer.

## 3. From smooth tests to the processes

For $F(y)=\exp(iu y)$, the characteristic function $\chi_n(u)=\mathbb E e^{iuY}$ is differentiable by integrability. Equation (U8) gives
$$
 \chi_n'(u)=-u D\left(\int\psi^2\right)\chi_n(u)+O_{\psi,R}(n^{-\eta})
        \qquad(|u|\le R).
$$
Multiplication by $\exp(u^2 D\int\psi^2/2)$ and integration from zero give convergence to the characteristic function of $N(0,D\int\psi^2)$, uniformly on compact sets of $u$.

For a compactly supported step function $\psi$ with finitely many intervals, including finite real linear combinations of interval indicators, replace it by a smooth convolution supported within distance $\epsilon$ of its support using a nonnegative smooth probability kernel supported on $[-\epsilon,\epsilon]$. For small enough $\epsilon$ the difference is supported near finitely many separated jumps (we may take half-open intervals). On each such neighborhood its supremum and total variation are bounded independently of $\epsilon$. For coefficients $b_j$ supported on $r$ consecutive indices starting at $u$, summation by parts with the pin $Z_u$ and (U4) yield
$$
 \left\|\sum b_j(J_j-d)\right\|_2\le
        C\sqrt r \left(\sup_j |b_j|+\sum_j|b_{j+1}-b_j|\right).
$$
Consequently the change in the normalized statistic has second norm at most $C_\psi\sqrt{\epsilon+1/n}$. The integrals of the squares of the smooth approximations tend to $\int\psi^2$. The characteristic functions for the step tests therefore have the same claimed convergence, by taking $n\to\infty$ first. Shifting any of finitely many index endpoints by a bounded number of sites changes these tests by $O(n^{-1/2})$ in second norm. This proves the finite-dimensional convergence of $Z_{\lfloor ns\rfloor}/\sqrt n$, $-1\le s\le1$, to $\sqrt D$ times a two-sided Brownian motion pinned at zero. Indeed the coefficients for $s\ge0$ give the indicator of $[0,s)$ and for $s<0$ the negative indicator of $[s,0)$. Their real linear combinations have precisely the limiting variances just computed.

For completeness, all three processes (the antidiagonal and the two axes) are tight with continuous limits after interpolation on their respective compact intervals. The $q$-norm of each interpolated and rescaled increment is at most $C_q |s-t|^{1/2}$ for $q>2$, by (U6) or the axis moment bounds and stationarity. Within a mesh interval the estimate follows by multiplying the norm of the one-step increment by $n|s-t|$, and otherwise by using the two partial intervals and the integer increment. On dyadic grids of mesh $2^{-l}$ the probability of any adjacent increment exceeding $2^{-\gamma l}$ is thus at most $C_q2^{-l(q/2-q\gamma-1)}$ for $0<\gamma<1/2-1/q$. Summing from a large index and approximating pairs of times by their successive lower dyadic approximations gives a modulus tending to zero in probability uniformly in $n$. The common pin then gives tightness. Returning to the step versions costs at most the largest jump, which tends to zero in probability by the unit moments and the union bound.

Finally use (U5). For example, at any fixed $q>6$ the union bound over $1\le k\le n$ gives
$$
 \mathbb P\left\{\max_{k\le n}
  (|S^{(1)}_k+Z_{-p_1(k)}|+|S^{(2)}_k+Z_{p_2(k)}|)>\epsilon\sqrt n\right\}
       \le C_{\epsilon,q} n^{1-q/6}\log^{Pq}(2+n)\longrightarrow0 .
$$
The rounded indices at $k=\lfloor nt\rfloor$ differ by at most two from those obtained at fractions $-(1-v)t$ and $vt$. Such bounded shifts are negligible uniformly by the largest-jump estimate. Composing the antidiagonal interpolation with these two time maps and changing signs thus gives the joint limit. The two halves of the pinned two-sided Brownian motion are independent and give the time factors $1-v$ and $v$ in (U1). Uniformly negligible changes of the interpolations also vanish in the $J_1$ topology. This proves (U2) and completes the proof.

