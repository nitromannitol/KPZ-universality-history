# Absolute prediction of the centered characteristic current

Use independent uniform $[0,1]$ vertex weights, the smallest maximizer $t=t_*$ of $g(t,1-t)+(t-1/2)^2$, $\theta=1-t$, and the point-to-point Busemann cocycle $B$ at the scope of [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md). Let $\mu=(\mu_1,\mu_2)=\nabla g(t,\theta)$, $z_i=(-i,i)$, and write
$$
 D_i=B(z_{i+1},z_i),\qquad D_i^v=B(z_{i+1}+v,z_i+v),\qquad
 \Phi(d)=t d^++\theta(-d)^+ .
$$
Put $I(x)=B(x,x+e_1)$, $J(x)=B(x,x+e_2)$ and
$$
 \mathcal E_m=\sigma(\omega_x:x_1\geq m\text{ or }x_2\geq m\text{ or }x_1+x_2\geq m).
$$

**Theorem 1. Author proof at the scope of 01 and the recorded R31 coalescence bound.** For every real $p\geq1$, every integer $m\geq2$, and any real one-Lipschitz function $F$ on the line,
$$
 \mathbb E\left|\mathbb E[F(D_0)-F(D_0^v)\mid\mathcal E_m]\right|^p
 \leq C_p |v|_1 m^{-1/4}\log^{4p+1}(2m)
 \qquad(v\in\mathbb Z^2,\ |v|_1\leq m/4) .\tag{AC1}
$$
For the characteristic current there is an absolute estimate
$$
 \mathbb E\left|\mathbb E[\Phi(D_0)-\mathbb E\Phi(D_0)\mid\mathcal E_m]\right|^p
 \leq C_p m^{-1/12}\log^{4p-2}(2m).\tag{AC2}
$$
The same bound holds for the centered observable $t I(0)+\theta J(0)-g(t,\theta)$ given $\mathcal E_m$. In the notation of [the current note](current.md) this implies
$$
 \mathbb E |r_m|^p\leq C_p m^{-1/12}\log^{4p-2}(2m),\qquad
 r_m=\mathbb E[\Phi(D_m)-\mathbb E\Phi(D_m)\mid\sigma(I(ie_1):i\geq0)].\tag{AC3}
$$
No variance power hypothesis or quantitative upper contact of the shape at $t$ is assumed.

The argument extends [07, (O7)–(O10)](../../main/results/07-variation/proof.md) to profile translates between different antidiagonal levels. Then a deterministic path to a rounded point on the characteristic compares the two signs of the slope with exactly the coefficients in $\Phi$. The common slab is needed only for comparing marginal conditional expectations. The two coupled output slopes in the proof need not have the true joint law.

## Proof

**Step 1. Common slab.** Take $m\geq8$, $T=\lfloor m/2\rfloor$, and $b_j=(T-j,j)$ for all integer $j$. Let the two terminal profiles be
$$
 A_j=B(b_j,b_0),\qquad A'_j=B(b_j+v,b_0+v) .
$$
Each uses only the levels at or above its terminal level by the point-to-point representation of 01. Introduce independent fresh weights on levels $0$ through $T-1$, independent of everything else, and let $G(i,j)$ be the maximal reward in this fresh slab from $z_i$ to $b_j$, omitting $b_j$, for $i\leq j\leq i+T$. Define
$$
 U_i=\max_{i\leq j\leq i+T}\{G(i,j)+A_j\},\qquad
 U'_i=\max_{i\leq j\leq i+T}\{G(i,j)+A'_j\},
 \qquad V_i=U_{i+1}-U_i,\qquad V'_i=U'_{i+1}-U'_i.
$$
Each family of slopes separately has the correct stationary distribution by recovery, domination and independence of the original slab from its own upper profile. In particular the two profiles need not be independent. The coupled sequence $(V_i,V'_i)_{i\in\mathbb Z}$ is stationary, since an antidiagonal translation of both profiles changes their references only by additive constants in addition to the translation.

For $i=0,1$, the weights used to compute $G(i,j)$ lie outside the set defining $\mathcal E_m$, both before and after translation by $v$. Indeed each coordinate and each level is at most $T+|v|_1+1<m$. In the original environment the corresponding finite slab weights are independent of the pair of their own terminal profile and $\mathcal E_m$. Thus $(V_0,\mathcal E_m)$ has the same joint law as $(D_0,\mathcal E_m)$, and $(V'_0,\mathcal E_m)$ the same joint law as $(D_0^v,\mathcal E_m)$, identifying the exterior with its list of weights. This gives
$$
 \mathbb E\left|\mathbb E[F(D_0)-F(D_0^v)\mid\mathcal E_m]\right|^p\leq\mathbb E|V_0-V'_0|^p .\tag{AC4}
$$

**Step 2. Spatial variation.** Write $p_T$ for the probability that the recovering paths from $z_0,z_1$ have not met through $T$ steps. The recorded R31 input is
$$
 p_T\leq C T^{-1/4}\log(2+T).
$$
This is exactly the translated pair and scope of [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md), using R31, Theorem 3, (CE16), as recorded in [the registry](../../inputs/RESULTS.md) and [the check](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). No rate is used at another direction or for a modified terminal law.

Let $K_i,K'_i$ be the maximizing exit indices in the two families. They are unique almost surely because ties between the two successors at each step have probability zero by their independent continuous weights conditional on the later levels. The two marginal laws agree with ordinary recovery, so each exit map is nondecreasing by planarity. Its expected number of distinct values on $0,\ldots,M$ is at most $1+Mp_T$.

Set $Z_i=U_i-U'_i$ and $W_j=B(b_j,b_j+v)$. Then $A_j-A'_j=W_j-W_0$. As in (O7), for some strictly increasing list $j_0<\cdots<j_s$ from the union of the two ranges of exits for $0\leq i\leq M$,
$$
 \sum_{i=0}^{M-1}|Z_{i+1}-Z_i|\leq\sum_{l=0}^{s-1}|W_{j_{l+1}}-W_{j_l}|.\tag{AC5}
$$
Indeed, if $Z$ is nonconstant retain its two endpoints and consecutive alternating local maxima and minima, deleting flat stretches. At a high point $i$ take $j=K_i$, giving $Z_i\leq W_j-W_0$. At a low point take $j=K'_i$, giving $Z_i\geq W_j-W_0$. If consecutive retained points $i<i'$ have $Z_i>Z_{i'}$ and $K_i\geq K'_{i'}$, the associated paths in the same fresh slab meet by the order of their initial and terminal coordinates. Swapping their tails gives feasible paths contributing to $U'_i+U_{i'}$ with combined value $U_i+U'_{i'}$, contradicting the strict inequality. The other ordering follows by exchanging the two profiles. This proves the claim, with a singleton list for constant $Z$.

Let $d=|v|_1$ and $H\geq1$. Along a fixed nearest-neighbor path of length $d$ from $b_j$ to $b_j+v$, the absolute cocycle is bounded by $dH+E_j$ with $E_j$ the sum of the excesses of the absolute edge increments over $H$. By (M1) of 01 with increment exponent $1/4$,
$$
 \mathbb E E_j\leq C d e^{-cH^{1/4}}.
$$
This uses the tail integral and nonnegativity of each positively oriented increment. Each selected index in (AC5) occurs in at most two differences and belongs to $[0,M+T]$. By stationarity,
$$
 M\mathbb E|V_0-V'_0|\leq 2dH(2+2Mp_T)+ C d(M+T+1)e^{-cH^{1/4}}.
$$
First divide by $M$ and send $M\to\infty$. Then take $H=C_1\log^4(2m)$ with $C_1$ sufficiently large to obtain $\mathbb E|V_0-V'_0|\leq C d m^{-1/4}\log^5(2m)$. Each of $V_0,V'_0$ is distributed as a difference of two outgoing increments at one site, by additivity. Hence (M1) gives stretched exponential tails for each. On $|V_0-V'_0|\leq C_p'\log^4(2m)$ bound the $p$th power by the first power times $(C_p'\log^4(2m))^{p-1}$, and integrate the tail on the complement at a cost $O_p(m^{-2})$ by increasing $C_p'$. If $d=0$ the difference vanishes. This and (AC4) prove (AC1), including bounded $m$ by increasing constants.

**Step 3. The characteristic cost.** Put $x=-e_1$. Then
$$
 I(x)=\omega_x+D_0^+,\qquad J(x)=\omega_x+(-D_0)^+ .
$$
For any vertex the corresponding translated identity holds by recovery. Choose an integer $1\leq N\leq m/4$, take $q=\lfloor tN\rfloor$, and choose any deterministic up-right path from $x$ to $x+w$ with $w=(q,N-q)$. Let
$$
 C_N=B(x,x+w)-\mu\cdot w,\qquad
 F_+=\mathbb E[D_0^+-\mathbb E D_0^+\mid\mathcal E_m],\qquad
 F_-=\mathbb E[(-D_0)^+-\mathbb E(-D_0)^+\mid\mathcal E_m] .
$$
At each site along the path before its final point the individual fresh vertex weight is independent of $\mathcal E_m$, so its centered projection is zero. Comparing the translated positive or negative part at this site to the corresponding one at $x$ by (AC1), and summing, gives
$$
 \left\|N^{-1}\mathbb E[C_N\mid\mathcal E_m]
        -\frac qN F_+-\left(1-\frac qN\right)F_-\right\|_1
 \leq C N m^{-1/4}\log^5(2m).\tag{AC6}
$$

The variable $C_N$ is centered. By domination, $C_N\geq L(x,x+w)-\mu\cdot w$, where $L$ omits the endpoint. We have $0\leq\mu\cdot w-g(w)\leq C$ uniformly in $N$. Indeed $g(p,1-p)$ is concave and hence locally Lipschitz at the interior $t$, $|q/N-t|\leq1/N$, and $g(t,\theta)=\mu\cdot(t,\theta)$ by homogeneity and the supporting plane. The finitely many small $N$ are harmless. The bias and deviation bounds (M3) of 01 now give
$$
 \mathbb E|C_N|=2\mathbb E(C_N)^-\leq C\sqrt{N\log(2N)} .
$$
Together with (AC6), $\|F_+\|_1+\|F_-\|_1\leq C$ and rounding this proves
$$
 \|t F_++\theta F_-\|_1
 \leq C\left(N^{-1/2}\sqrt{\log(2N)}+N m^{-1/4}\log^5(2m)\right).
$$
For large $m$ take $N=\lfloor m^{1/6}\log^{-3}(2m)\rfloor$. Both terms are $O(m^{-1/12}\log^2(2m))$. This proves (AC2) for $p=1$. To pass to finite $p\geq1$, truncate the centered conditional expectation at $C'_p\log^4(2m)$. The excess in $p$th moment is $O_p(m^{-2})$ by conditional Jensen applied to the convex function $(|x|-C'_p\log^4(2m))_+^p$ and (M1). The truncated part is bounded using the first norm as in Step 2. Use $(a+b)^p\leq 2^{p-1}(a^p+b^p)$ and increase constants for small $m$. This proves (AC2).

For the cost at zero use $I(0)=\omega_0+(D_0^{e_1})^+$ and $J(0)=\omega_0+(-D_0^{e_1})^+$. Its mean is $g(t,\theta)$ and its centered projection differs from the one in (AC2) by the translation in (AC1) with $v=e_1$ and $F=\Phi$, whose bound is absorbed in that of (AC2). For (AC3), translate the observation ray and $D_m$ by $(m,-m)$. This gives $D_0$ and a ray measurable in columns at least $m$. The tower property and (AC2) finish the proof. $\square$

## Scope

The exponent of (AC3) at $p=2$ is $1/24$ in norm, below the threshold of [the current note, Corollary 3](current.md). The proof estimates a weighted sum of the two outgoing increments. Controlling one centered coordinate separately by varying the proportions of the path would introduce a shape deficit away from the characteristic. No upper contact estimate at shrinking apertures was used or obtained.
