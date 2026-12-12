# Brownian limits for bounded weights at all nonzero slopes

## 1. Theorem

Let $\omega_x$, $x\in\mathbb Z^2$, be i.i.d. real bounded weights with mass at their essential supremum strictly below the directed site percolation threshold $p_c$. Use up-right paths and denote by $L(x,y)$ the maximal weight from $x$ to $y$ omitting the terminal vertex. Let $g$ be the shape and $f(v)=g(v,1-v)$.

**Theorem 1.** The function $f$ is $C^{1,1/2}_{\rm loc}$ on $(0,1)$. Every supporting line of nonzero slope $d$ touches at a single point $v=v(d)\in(0,1)$. In particular every nontrivial affine interval of $f$, if one exists, is contained in the interval where $f'=0$.

For every fixed interior direction $\xi=(v,1-v)$ with $d=f'(v)\ne0$, almost surely simultaneously for all pairs $x,y$ and all $z_n$ with $|z_n|_1\to\infty$, $z_n/|z_n|_1\to\xi$, the limit
$$
                 B(x,y)=\lim_{n\to\infty}\big(L(x,z_n)-L(y,z_n)\big)
$$
exists and has mean $\mu\cdot(y-x)$, with $\mu=\nabla g(\xi)$. Write
$$
     S(x,y)=B(x,y)-\mu\cdot(y-x),\qquad
     S_j(k)=S(0,k e_j),\quad V_j(k)=\mathbb E S_j(k)^2 .
$$
There is a finite $D(d)\ge d^2>0$ such that with $\sigma_1^2=(1-v)D(d)$ and $\sigma_2^2=vD(d)$ we have
$$
    \left(n^{-1/2}\big(S_1(\lfloor nt\rfloor),S_2(\lfloor nt\rfloor)\big)
                             \right)_{0\le t\le1}
                \ \Longrightarrow\ (\sigma_1 W_1,\sigma_2 W_2) \tag{B5}
$$
in $D([0,1],\mathbb R^2)$ with the $J_1$ topology, for independent standard Brownian motions $W_1,W_2$. On each compact set of such nonzero slopes the functions $v,D$ are Hölder continuous and there are uniform constants $C,\eta>0$ such that
$$
 \begin{split}
   |V_j(k)-\sigma_j^2 k|&\le C k^{1-\eta},\\
   |\operatorname{Cov}(S_j(m),S_j(m+k)-S_j(m))|
                             &\le C (m+k)^{1-\eta}
 \end{split} \tag{B6}
$$
for $j=1,2$ and integers $k,m\ge1$.

The point-to-point existence and mean conclusion alone holds also at zero slope, by [93](../93-bounded/proof.md). The assertions here neither exclude a horizontal piece of $f$ nor treat unbounded weights. We use [94](../94-rectangles/proof.md), [95](../95-doubling/proof.md), [96](../96-geometry/proof.md) and the comparison (C4) proved in [113](../113-comparison/proof.md). The argument for the normal limit follows [92, §13](../92-full/tex/criterion.tex), with the moment and displacement bounds of the present papers.

## 2. Variance, projection and continuity

The law is nonconstant, so 93 applies, giving the derivative estimate and the limit with its means. For any support at fraction $v$, maximizing $f(u)-du$ gives the supporting means $\mu=(b(d)+d,b(d))$ of 95, by homogeneity. The contact set is a singleton by (D1) for $d\ne0$, and (D2) implies Hölder continuity of $v$ there because a change in contact over a short label interval is bounded by its mass. Each compact set of $d$ gives mean labels $p=b(d)+d$ in a compact subset of $(\mathbb E\omega_0,\infty)$ by the strict boundary inequalities of 93 and continuity of $b$.

Use $H_j=B((-j,j),0)$, $J_j=H_{j+1}-H_j$, $Z_j=H_j-H_0-jd$ and $V(k)=\mathbb E Z_k^2$ of 94. In particular $Z_j=S((-j,j),0)$. Write $\delta(d)$ for the limit in (C4) and $D(d)=d^2+2\delta(d)$. The finite nonnegative mass limit and (AR3) give
$$
   |V(k)-V(k-1)-D(d)|\le C k^{-\alpha},\qquad
                  |V(k)-D(d)k|\le C k^{1-\alpha}. \tag{B7}
$$
Also $\|Z_i-Z_j\|_l\le C_l\sqrt{|i-j|}$ for every fixed $l\ge1$ by (BL1)–(BL3) of 93 on the two axes. These bounds are uniform on each specified compact set of $d$.

Let $r_1(k)=\lfloor(1-v)k\rfloor$ and $r_2(k)=\lfloor vk\rfloor$. Additivity gives
$$
 \begin{split}
       S_1(k)+Z_{-r_1(k)} &= S((r_1(k),-r_1(k)),(k,0)),\\
       S_2(k)+Z_{ r_2(k)} &= S((-r_2(k), r_2(k)),(0,k)).
 \end{split}
$$
The two displacements have coordinate sum $k$ and horizontal coordinate within one of $kv$. By (G8) and (G2) of 96, writing $\xi_0$ for the growth exponent there, both right sides have $l$-norm at most
$$
                       C_l A_k\le C'_l k^{(1-\xi_0)/2}. \tag{B8}
$$
Indeed the centered profile difference from $(i,t)$ to $(i+a,t+k)$ in (G8) is $S((-i-a,i+a-t-k),(-i,i-t))$. Its physical displacement is $(a,k-a)$. The possible change of one in $a$ has bounded norm by (BL3) on the two axes. The variance comparison costs $O(k^{1-\xi_0/2})$ by Cauchy–Schwarz, since the other two terms have norms $O(\sqrt k)$. By stationarity $V(-r)=V(r)$. Using (B7) proves the first estimate of (B6), with $\eta=\min(\alpha,\xi_0/2)$. Twice the adjacent covariance is $V_j(m+k)-V_j(m)-V_j(k)$ by stationarity, giving the second estimate.

For two slopes $d<d'$ in a fixed compact away from zero, take both limits on the same environment. The second has smaller horizontal contact. The crossing inequality of 93 gives that the horizontal increments increase weakly and the vertical ones decrease weakly. Thus $J_j(d')\ge J_j(d)$ since each is a horizontal increment minus a vertical one. The $L^1$ distance is $d'-d$, and interpolation with the uniform fourth moments gives $L^2$ distance at most $C|d'-d|^{1/3}$. This bound holds after centering too. By summing the centered differences and using the $O(\sqrt k)$ norms in (B7),
$$
          |D(d')-D(d)|\le C k^{-\alpha}
                                +C\sqrt k\,|d'-d|^{1/3}.
$$
Taking $k=\lceil |d'-d|^{-1/3}\rceil$ proves Hölder continuity for small label differences, and boundedness handles the rest.

## 3. Smooth tests on the antidiagonal

For $\psi\in C_c^2(\mathbb R)$ real put $\psi_j=\psi(j/n)$, $c_j=\psi_{j-1}-\psi_j$ and
$$
       Y=Y(H)=n^{-1/2}\sum_j\psi_j(J_j-d)
             =n^{-1/2}\left(\sum_j c_j H_j-d\sum_j\psi_j\right).
$$
We have $\sum c_j=0$, $\sum|c_j|\le C_\psi$ and $\max|c_j|+\sum|c_{j+1}-c_j|\le C_\psi/n$ by the derivative bounds. For a bounded twice continuously differentiable $F$ with bounded first and second derivatives we claim
$$
      \mathbb E[YF(Y)]
       =D(d)\left(\int_{\mathbb R}\psi(x)^2\,dx\right)
                       \mathbb E F'(Y)+O(n^{-\alpha}). \tag{B9}
$$
Constants may depend on $\psi$ and the three function bounds.

Apply (AR4) of 94 to the height test $F(Y)$, multiply by $\psi_j/\sqrt n$ and sum. The left side uses an ordered path changing $H_j$ to $H_{j+1}$ at speed $J_j$ when all coordinates to its left have already shifted. On this segment the change in $Y$ is
$$
               e_{j,s}=n^{-1/2}\left(\sum_{r<j} c_r J_r+s c_j J_j\right),
                                  \qquad 0\le s\le1 .
$$
Uniformly in $j$ with $\psi_j\ne0$ and in $s$,
$$
                  \|e_{j,s}+d\psi_{j-1}/\sqrt n\|_4\le C/n .
$$
Indeed $\sum_{r<j}c_r=-\psi_{j-1}$. The partial sum of $c_r(J_r-d)=c_r(Z_{r+1}-Z_r)$ has fourth norm $O(n^{-1/2})$ by summation by parts using the variation and supremum bounds on $c_r$ and the $O(\sqrt n)$ norms over its support. The fractional term costs $O(n^{-1})$ before division by $\sqrt n$.

Consequently the summed signed integrals minus the mean terms yield
$$
 \begin{split}
   &\frac1{\sqrt n}\sum_j\psi_j
      \left(\mathbb E\int_0^1 J_jF(Y+e_{j,s})\,ds-d\mathbb E F(Y)\right)\\
   &\quad=\mathbb E[YF(Y)]
            -\frac d n\sum_j\psi_j\psi_{j-1}\mathbb E[J_j F'(Y)]
                 +O(n^{-1/2})\\
   &\quad=\mathbb E[YF(Y)]
            -\frac{d^2}n\sum_j\psi_j\psi_{j-1}\mathbb E F'(Y)
                 +O(n^{-1/2}).
 \end{split}
$$
Taylor's remainder and the linear approximation error cost $O(n^{-1})$ each per term before the exterior factor, by the fourth moment estimates and Cauchy–Schwarz. In the last line use $\|\sum_j\psi_j\psi_{j-1}(J_j-d)\|_2\le C\sqrt n$ by another summation by parts.

The right side of the summed identity is
$$
        \frac1n\sum_{j<l}(\psi_j c_l-\psi_l c_j)
                                   \mathcal D_{jl}(F'(Y(Q))).
$$
For a nonzero summand $k=l-j\le C_\psi n$, and $\sum |c_r|/\sqrt n\le C'_\psi/\sqrt k$. Hence (C4) applies with fixed rescaling of its function argument and bounds. It replaces the measure term by $\delta(d)\mathbb E F'(Y)$ at total error at most
$$
                   C n^{-2}\sum_{k\le C_\psi n} n k^{-\alpha}
                         \le C' n^{-\alpha}.
$$
Since $\sum_{l>j}c_l=\psi_j$ and $\sum_{j<l}c_j=-\psi_{l-1}$, the coefficient sum is $\sum_j\psi_j(\psi_j+\psi_{j-1})$. Using the Riemann sum error $O(n^{-1})$ after normalization and $\alpha<1/2$ proves (B9).

## 4. Processes

Apply (B9) to the real and imaginary parts of $F(y)=e^{iuy}$. The characteristic function $\chi_n(u)=\mathbb E e^{iuY}$ satisfies
$$
        \chi_n'(u)=-uD(d)\left(\int\psi^2\right)\chi_n(u)+O(n^{-\alpha})
$$
uniformly on each bounded $u$ interval. Multiplication by $\exp(u^2D(d)\int\psi^2/2)$ and integration from zero prove convergence to the characteristic function of a centered normal variable of variance $D(d)\int\psi^2$.

For a compactly supported step function with finitely many jumps, convolve with a smooth probability density supported within distance $\epsilon$ of zero. The difference is supported within $\epsilon$ of the jumps and has uniformly bounded size and variation on each such neighborhood. For a list $(a_j)$ on $r$ consecutive indices, summation by parts with a pin at the first index gives
$$
    \Big\|\sum_j a_j(J_j-d)\Big\|_2
        \le C\sqrt r\left(\max|a_j|+\sum|a_{j+1}-a_j|\right).
$$
Thus the change of the normalized variable has second norm at most $C_\psi\sqrt{\epsilon+1/n}$. Take $n\to\infty$ and then $\epsilon\to0$ to obtain the normal limit for these step functions. Changes of a bounded number of indices at the jumps cost $O(n^{-1/2})$ in second norm. Use arbitrary finite linear combinations of $\mathbf1_{[0,t)}$ for $t\ge0$ and $-\mathbf1_{[t,0)}$ for $t<0$, $|t|\le1$. This proves convergence of finite-dimensional laws of $n^{-1/2}Z_{\lfloor nt\rfloor}$ to those of two-sided Brownian motion pinned at zero with variance rate $D(d)$, in particular independent halves.

The linear interpolation divided by $\sqrt n$ has increment $l$-norm at most $C_l|s-t|^{1/2}$ for every fixed $l>2$, by the increment bounds in §2 and linearity within mesh intervals. For any $0<\theta<1/2-1/l$, on all dyadic intervals of length $2^{-u}$ in $[-1,1]$, an increment above $2^{-\theta u}$ in absolute value has union probability at most $C_l 2^{-u(l/2-l\theta-1)}$. Summing from large $u$ and bounding the difference to a dyadic approximation by the sum along successive finer grids proves tightness in continuous paths. The largest normalized jump tends to zero in probability by the fixed moment bound and union over $O(n)$ indices. Thus the same limit holds for the step processes in $J_1$.

In (B8) take $l>2/\xi_0$. By a union bound the maximum of both normalized projection errors over $k\le n$ tends to zero in probability, since the corresponding bound is $O(n^{1-l\xi_0/2})$ at any fixed positive threshold. The two rounded antidiagonal indices at $k=\lfloor nt\rfloor$ differ by bounded amounts from $-n(1-v)t$ and $nvt$. By the jump bound these errors are negligible uniformly. Compose the interpolated process with the two time maps $-(1-v)t,vt$ and change both signs. This operation is continuous on the space of continuous functions and the uniform approximation errors also tend to zero in the $J_1$ metric. Independence of the two halves and the time changes give exactly (B5), completing the proof.
