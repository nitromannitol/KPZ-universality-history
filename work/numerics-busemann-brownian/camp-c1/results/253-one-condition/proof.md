# The Brownian theorem from the spatial estimate alone

Take i.i.d. real weights with $\mathbb E|\omega|^r<\infty$ for some $r>5$ and top atom mass below the directed site threshold $p_c$. Use the shape, labels, Busemann functions and subtracting planes of [204](../204-conditional-brownian/proof.md), with existence and strict concavity as in [117](../117-limits/proof.md) and [149](../149-strict/proof.md). In particular $b(d)=\max_v\{f(v)-dv\}$, $b'(d)=-v(d)$, $m(d,h)=v(d-h)-v(d+h)$.

**Theorem.** Suppose on an open set of labels we have locally uniformly, with $p>2$ allowed to depend on the compact,
$$
        \|B^d((-k,k),0)-dk\|_p\le C\sqrt k\quad (k\ge1).
                                                               \tag{UC1}
$$
This is (UM1), equivalently (VD1) of [215](../215-variance-doubling/proof.md). Then **all** conclusions of 204 and [205](../205-local-drift/proof.md) hold on the open set. In particular, at each fixed such $d$ with $v=v(d)$, $\mu=(b(d)+d,b(d))$,
$$
 \left(\frac{B^d(0,\lfloor nt\rfloor e_j)-\lfloor nt\rfloor\mu_j}
                       {\sqrt n}\right)_{j=1,2;\ 0\le t\le1}
      \ \Longrightarrow\
          \left(\sqrt{(1-v)D(d)}\,W_1(t),\sqrt{vD(d)}\,W_2(t)\right)_{0\le t\le1}
                                                               \tag{UC2}
$$
in $D([0,1],\mathbb R^2)$ with the $J_1$ topology, with independent standard Brownian motions and finite positive locally Hölder $D(d)=\lim_k V_d(k)/k$. Also $b''$ is positive and locally Hölder, and $f''(v(d))=-1/b''(d)$. No exceptional labels remain under (UC1).

The point is to show that the volume requirement in (CB1) follows throughout this open set even when $5<r<6$. Until that deduction only the indicated estimates using (UC1) are used.

## 1. Symmetric differences at one retained index

Work on a compact inside the open set, allowing small enlargements. Use (UM2), (G1) and (G2) of [139](../139-one-moment/proof.md). For a large integer $n$, take $l\in[n/2,n]$ retained in (ST3) of [232](../232-separate-tails/proof.md) at $d$. Write $H_*=2^l$, $h=1/H_*$ and
$$
           L(d,u)=\frac{b(d+u)+b(d-u)-2b(d)}{u^2}.
$$
We prove uniformly for all such indices that
$$
           \sup_{h/4\le u\le 4h}
                  |L(d,u)/L(d,h)-1|\le C n^{-\lambda}          \tag{UC3}
$$
for some $\lambda>0$.

Use [252](../252-selected-maxima/proof.md) with its $\rho,c_1,c_2,D_*$ and integer $T$ with
$$
             H_* n^{-\rho/16}\le A=A_T(d)\le H_* n^{\rho/16},
                                    \qquad W=A^2 .
$$
Take $j$ nearest $v(d)T$ and $K_i=K_{0,T}^d(i,j)$ the centered ordinary kernel with the arrival convention over the feasible list $j-T\le i\le j$. For a two-sided Brownian motion independent of the kernel put
$$
 \begin{split}
   C_T(z)&=\frac T A\left[b(d+z/A)-b(d)+\frac jT\,\frac zA\right],\\
   G_T(z)&=\mathbb E\max_i\{K_i/A+\sqrt{D_*(d)} B(i/W)+z i/W\}.
 \end{split}
$$
As in (LD3) of 205, for $e=d+z/A$ and stationary input $Z_i^e$ centered at $e$, independent of these ordinary kernel layers, we have
$$
                 C_T(z)=\mathbb E\max_i\{K_i/A+Z_i^e/A+z i/W\}.
$$
This follows from stationary evolution with the input pinned at zero and the expected output $ej+T b(e)$.

We check the ingredients of the drift comparison since there is as yet no variance limit. By (PP2) of [145](../145-power-passage/proof.md) with tail exponent above three and (CL1) of [146](../146-confined-lower/proof.md), for some $X\ge1$ with uniformly bounded third moment,
$$
       K_i/A\le X-c|i|/W,\qquad
               \min_{i=0,\pm\lfloor W\rfloor}K_i/A\ge-X.        \tag{UC4}
$$
Use the terminal window and the displacement penalty in the first bound and the fixed two-cut window in the second. These three sites are feasible at large sizes by sublinearity of $W$ in $T$ and interiority. Fix $z_0<c/4$ positive. For $|z|\le z_0$ and $R\ge2$ the effect on either expected maximum of restricting to $|i|\le RW$ is at most $C/R$. Indeed on a shell $uW\le|i|\le2uW$ the gain over zero is bounded by
$$
          (2X-cu/4)^+ + (\max_{|i|\le 2uW}|Z_i^e|/A-cu/4)^+
$$
or its Brownian counterpart. The expected terms cost $C u^{-2}$ and $C u^{-1}$ by (UC4) and the fourth maximal moment (FM2) of [160](../160-four-plus/proof.md) or the Brownian maximal inequality with (SM1). Sum dyadic $u\ge R$.

For $|z|\le z_0$, $|e-d|\le H_*^{-1} n^{\rho/8}$ at large $n$. Apply (SM2) at $s=W$, conditioning on $K_i$, then (SM1) to replace the variance at $e$ by that at $d$ at cost $C\sqrt R n^{-c_1}$. Take $R=n^{a_0}$ with $0<a_0\le\min(c_1,c_2)$. We obtain
$$
           \sup_{|z|\le z_0}|C_T(z)-G_T(z)|\le C n^{-a_0}.     \tag{UC5}
$$

We need (LD6) of 205 for $G_T$ with this **fixed** variance at $d$. Its proof uses exactly (UC4) and positive uniform bounds on that variance. Here is the verification. Write $X_R(z)$ for the largest maximizing $i/W$ at cutoff $R$. It is unique almost surely at a fixed $z$ by Brownian differences conditional on the kernel. The derivative of the restricted expectation is $\mathbb E X_R(z)$. By (UC4) and the sixth moment of the Brownian maximum, $\mathbb P(X_R(z)\ne X_{2R}(z))\le C R^{-3}$ for $R\ge2$. On $[-2R,2R]$ subtract the linear Gaussian component $xZ$ of the Brownian term with $Z=\sqrt{D_*(d)}(B(2R)-B(-2R))/(4R)$. The residual is independent of $Z$ by covariance, and $\operatorname{Var}Z=D_*(d)/(4R)$. Conditional on kernel and residual, the optimizer depends on drift only through $Z+z$. Differentiating this Gaussian density $a=1,2$ times and applying Hölder with sixth norm on its normalized Hermite factor bounds the corresponding derivative of $\mathbb E(X_{2R}-X_R)$ by
$$
            C R^{1+a/2}(R^{-3})^{5/6}\le C R^{-1/2}.
$$
At radius two the fixed-interval projection gives constant bounds. Sum over dyadic radii through the full finite list. This gives a uniform bound for the second and third derivatives of $G_T$.

For the lower bound on $G_T''(0)$ use $Z=\sqrt{D_*(d)}(B(2)-B(-2))/4$ and subtract $a(x)Z$ on the full list with $a(x)=\max(-2,\min(x,2))$. The residual $U$ is again independent of $Z$. Let $Y(z,t)$ be the largest maximizer with this component replaced by $a(x)t$ and drift $zx$. Both $a(x)$ and $x-a(x)$ are nondecreasing, so $Y(u,t)\ge Y(0,t+u)\ge Y(0,t)$ for $u>0$. With probability at least $1/2$ over kernel and residual, $Y(0,C_0)\ge1/2$ and $Y(0,-C_0)\le-1/2$ for fixed $C_0$ sufficiently large. Indeed the undrifted maximum with $t=0$ is uniformly tight above by (UC4) and the Brownian supremum with a linear penalty, using $|a|\le2$ and bounded variance. The values at $\pm\lfloor W\rfloor/W$ have tight lower tails and $a$ there differs by at least $1/4$ from its range on the undesired side of the corresponding cutoff. Integrating $Y(0,t+u)-Y(0,t)$ on $[-C_0-1,C_0+1]$ for $0<u<1$ gives at least $u(Y(0,C_0)-Y(0,-C_0))$ by the two boundary intervals. The Gaussian density is bounded below there by (SM1). Thus $G_T'(u)-G_T'(0)\ge c u$, proving $G_T''(0)\ge c>0$.

Now take $0<\lambda<\min(\rho/32,a_0/4)$,
$$
             A_*=H_* n^{-\lambda},\qquad
                T=\left\lceil A_*^2/m(d,1/A_*)\right\rceil .
$$
Monotonicity gives $1\le A/A_*\le(Tm(d,1/A_*)/A_*^2)^{1/2}=1+o(1)$, so this $T$ is in range. For $h/4\le u\le4h$ divide the symmetric second difference at $\pm Au$ in (UC5) by $(Au)^2$. The linear term cancels, and $Au\asymp n^{-\lambda}$, giving
$$
           \frac T{A^3}L(d,u)
                      =G_T''(0)+O(n^{2\lambda-a_0}+n^{-\lambda}).
$$
The positive main term is the same throughout the interval, proving (UC3).

## 2. All heights

For every sufficiently small radius, including the discarded ones, we have
$$
             c\,m(d,h)/h\le L(d,h)\le m(d,h)/h.              \tag{UC6}
$$
Indeed $h^2 L(d,h)=\int_0^h m(d,t)\,dt$ by $b'=-v$, and (UM2) compares $m(d,h/2)$ with $m(d,h)$. Thus $\log L(d,2^{-l-1})-\log L(d,2^{-l})$ is bounded uniformly, using (UM2) once more. For retained $l\in[n/2,n]$ its absolute value is $O(n^{-\lambda})$ by (UC3). There are only $o(n)$ other indices uniformly in $d$ by 232. Consequently
$$
    \sup_d|\log L(d,2^{-n})-\log L(d,2^{-\lceil n/2\rceil})|=o(n).
$$
Iterate halving the integer index with upward rounding. For any $\epsilon>0$ all errors starting at indices above a fixed threshold are at most $\epsilon$ times their starting index. These indices sum to at most $3n$ at large $n$, and the final fixed-range logarithms are bounded uniformly by positivity and continuity on the compact. This proves $\sup_d|\log L(d,2^{-n})|=o(n)$. Using (UC6) and monotonicity between adjacent dyadic radii yields
$$
                  m(d,h)=h^{1+o(1)}\qquad(h\downarrow0)        \tag{UC7}
$$
uniformly on the compact.

Choose $\delta=(r-5)/2>0$. Then $r-4-\delta=1+\delta$, and (UC7) gives $m(d,h)\ge h^{r-4-\delta}$ locally for all sufficiently small $h$. This proves the second condition of (CB1) in 204 everywhere that (UC1) holds on an open set. Applying 204 proves (UC2) and the variance assertions, and 205 then gives the curvature and its local regularity. This completes the conditional theorem. $\square$
