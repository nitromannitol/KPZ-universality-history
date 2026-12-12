# Propagation of closed martingale pairs on linear scales

Keep the notation of [Theorem 25](angular.md), in particular the innovation space $\mathcal K$, ray space $\mathcal H$, and the closed subspace $\mathcal M$ of pairs satisfying (Z2). All claims in this note are author claims. The assumptions concern a hypothetical pair. The existence of a nonzero such pair at the selected uniform direction remains open.

## Theorem 36. Speeds and large rectangles

Let $\mathcal K_0$ be the closed linear span in $\mathcal K$ of the horizontal components of $\mathcal M$. On $\mathcal K_0$ there is a nonnegative self-adjoint operator $D$ with spectral projections $E$, supported on $[\rho,\infty)$, such that
$$
 \{d:(d,K)\in\mathcal M\text{ for some }K\}
 =\operatorname{Dom}(D^{1/2}),\qquad
 \|K\|^2=\|D^{1/2}d\|^2.
 \tag{T36.1}
$$
Given $(d,K)\in\mathcal M$, write $B_d$ for the centered stationary cocycle with increments $d,K$, which exists by (Z2). Then at $x,t\ge0$
$$
 \lim_{N\to\infty}N^{-1}\operatorname{Var}
 B_d\big(0,(\lfloor N x\rfloor,\lfloor N t\rfloor)\big)
 =\int |x-tv|\,d\mu_d(v),
 \qquad \mu_d(A)=\|E(A)d\|^2.
 \tag{T36.2}
$$
The rescaled cocycle $N^{-1/2}B_d$ converges in finite-dimensional distributions on the plane to a centered Gaussian process with stationary increments, anchored at zero. For all signed displacements $(x,t)$ the limiting increment variance is given by the same integral.

### Step 1. Identifying the form

Let $J:\mathcal M\to\mathcal K_0$ denote the first coordinate, with $\mathcal M$ carrying the Hilbert direct sum norm. Ergodicity in $e_1$ and (Z2) give injectivity of $J$, and its range is dense. By (Z3) we have $J J^*=M$ on $\mathcal K_0$. Thus $M$ has zero kernel there and $0\le M\le(1+\rho)^{-1}$ by (Z4) and the preceding bound. Define $D=M^{-1}-1$ by the spectral calculus on this space. To see (T36.1), the map $M^{1/2}d\mapsto J^*d$ is an isometry with dense domain and range, so extends to a unitary $U:\mathcal K_0\to\mathcal M$. Then $JU=M^{1/2}$ and the second assertion follows from $\|M^{-1/2}d\|^2=\|d\|^2+\|K\|^2$.

### Step 2. A semigroup on evaluation vectors

Fix $a>0$, set $r_N=e^{-a/N}$ and $C_N=\Phi(r_N)^*$. For each $d\in\mathcal K_0$ and each $t\ge0$ we have
$$
 C_N^{\lfloor N t\rfloor}d\longrightarrow e^{-atD}d\qquad\text{in }\mathcal K .
 \tag{T36.3}
$$
First take $d$ of bounded spectral support for $D$, put $y(s)=e^{-asD}d$ and $y_N(s)=M_{r_N}^*(1+D)y(s)$. By (Z3) both $y_N$ and its derivative converge in norm to $y$ and its derivative, uniformly on $[0,t+1]$. Indeed strong convergence of uniformly bounded operators is uniform on any norm-compact set. The defining resolvent identity gives
$$
 N(C_N-1)y_N(s)
 =-N\frac{1-r_N}{r_N}\big((1+D)y(s)-y_N(s)\big)
 \longrightarrow -aD y(s)=y'(s)
$$
uniformly there. Hence $\|C_N y_N(s)-y_N(s+1/N)\|=o(1/N)$ uniformly on $[0,t]$. Iteration using contractivity proves (T36.3) for bounded spectral support. Contractivity and density give the assertion.

### Step 3. The map on a horizontal profile

For $f\in L^2(\mathbb R_+;\mathcal K)$ use the cell averages
$$
 W_N f=N^{-1/2}\sum_{i\ge0}S^i f_{N,i},
 \qquad f_{N,i}=N\int_{i/N}^{(i+1)/N} f(s)\,ds .
$$
Then $\|W_N\|\le1$ and $\langle W_N f,W_N g\rangle\to\langle f,g\rangle$, by orthogonality of different positions and approximation by continuous functions of compact support. Let $T_t$ be the isometry on $L^2(\mathbb R_+;\mathcal K_0)$ which in a spectral representation of $D$ shifts the $v$ component to the right by $vt$, extending it by zero. Its adjoint shifts it left. For $T=\lfloor N t\rfloor$,
$$
 \|R^T W_N f-W_N T_t^* f\|\to0,\qquad
 \|Q^T W_N f-W_N T_t f\|\to0
 \quad (f\in L^2(\mathbb R_+;\mathcal K_0)).
 \tag{T36.4}
$$
For the first claim take $f(s)=e^{-as}d$ and apply (Z1) to $W_N f=N^{-1/2}(N/a)(1-r_N)L_{r_N}d$. The required convergence is (T36.3). Linear combinations of these functions are dense, for example by polynomial approximation after the substitution $z=e^{-s}$, approximating the scalar continuous test of compact support divided by $z$. Contractivity gives the general assertion. The second claim follows by testing against $W_N T_t f$, since $T_t^*T_t=1$ and the norm of $Q^T W_N f$ is bounded by $\|f\|$.

In the actual product environment,
$$
 \|W_N f-(W_N T_t f)_{T e_2}\|\longrightarrow 0 .
 \tag{T36.5}
$$
Indeed the projection of $W_N f$ on the ray at height $T$ is $(Q^T W_N f)_{T e_2}$ by row independence and (J7) to (J8). Thus the square distance tends to zero by (T36.4) and equality of limiting norms.

### Step 4. The vertical segment

Fix $(d,K)\in\mathcal M$ and put $Y_T=\sum_{j<T}K_{j e_2}$ with indices starting at zero. Define $g_t(s)=E((s/t,\infty))d$ for $t>0$ and $g_0=0$. Its $L^2$ norm squared is $t\int v\,d\mu_d(v)=t\|K\|^2$ by Tonelli and (T36.1). We claim
$$
 \|N^{-1/2}Y_T+(W_N g_t)_{T e_2}\|\longrightarrow0 .
 \tag{T36.6}
$$
Indeed take $f$ with compact support in $[0,b)$ in $L^2(\mathbb R_+;\mathcal K_0)$, and let $m=\lceil b N\rceil$, $X_m=\sum_{0\le i<m} S^i d$. From closure,
$$
 Y_T=X_m-(X_m)_{T e_2}+(Y_T)_{m e_1}.
$$
The last term is orthogonal to $(W_N f)_{T e_2}$. It is measurable in the upper ray starting at column $m$ and independent strip weights to its right including that column, by (Z2), (J7) and (J8). Apply (T36.5) to $\mathbf1_{[0,b)}d$, incurring at most $O(N^{-1/2})$ for the last partial cell of $N^{-1/2}X_m$. The scalar product of $N^{-1/2}Y_T$ with $(W_N f)_{T e_2}$ tends to
$$
 \langle T_t(\mathbf1_{[0,b)}d)-\mathbf1_{[0,b)}d,f\rangle
 =-\langle g_t,f\rangle .
$$
The last equality follows by examining $s<b$ at each speed $v$. The norm squared of $N^{-1/2}Y_T$ tends to $t\|K\|^2$ by column orthogonality as in [Proposition 18](correctors.md), so density permits $f=g_t$ and proves (T36.6).

### Step 5. Rectangles and the Gaussian limit

The rescaled increment from zero to $(\lfloor Nx\rfloor,T)$ for $x,t\ge0$ differs in $L^2$ by $o(1)$ from $(W_N(\mathbf1_{[0,x)}d-g_t))_{T e_2}$. Squaring proves (T36.2). For several endpoints choose one common top height $\lfloor Nb\rfloor$ with $b$ at least the maximal time. Formula (T36.5) transports each difference to that top row, with a change of at most one microscopic step absorbed as follows. The proof of (T36.3) and (T36.4) also works for any integer $T_N\ge0$ with $T_N/N\to t$, so the exact remaining heights can be used. The translated functions on this row at speed $v$ are the signed indicators of intervals from $bv$ to $x+(b-t)v$ multiplied by the component of $d$. The difference of any two has squared norm $\int|(x-x')-(t-t')v|\,d\mu_d(v)$.

The vector of top-row variables converges to centered Gaussian with covariances the limiting scalar products. To check this first use simple interval step functions with finitely many vectors in $\mathcal K_0$. These reduce to a finite vector of partial sums of stationary ergodic reverse martingale differences along the row, whose conditional variance averages converge by the ergodic theorem and whose conditional Lindeberg tails vanish in probability by the square-integrability bound on their expectations. The martingale central limit theorem applied to each linear combination after reversing the finite range gives the assertion. The $L^2$ contraction of $W_N$ extends it to arbitrary profiles. Translating a finite set of signed endpoints into the first quadrant and subtracting the value at the translated origin gives the full assertion, by stationarity of increments and the $L^2$ cost of bounded rounding errors. $\square$

## Limitation

For a true Gordin corrector the spectral measure in this theorem is concentrated at $\rho$ by [Proposition 18](correctors.md). It remains possible that the full space $\mathcal K_0$ is trivial. In particular this calculation does not show that the sequence of radial vectors in (Z7) has a nonzero weak limit. Even the construction of a nonzero pair would leave the problem of comparing its horizontal sums to the Busemann sums in $L^2$ at scale $\sqrt N$.
