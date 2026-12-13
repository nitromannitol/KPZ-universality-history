# Differentiating the drift comparison with finite moments

Use the hypotheses of [204](../204-conditional-brownian/proof.md), including **(CB1)** on an open set of labels. Use its notation and the arriving convention of [96](../96-geometry/proof.md) for the centered passage kernel $K_{0,T}(i,j)$. For large $T$ use (G1)–(G2) from [139](../139-one-moment/proof.md), in particular $T=A^2/m(d,1/A)$ and $W=A^2$ for $A=A_T,W=W_T$. Let $D=D(d)$ be the variance rate from 204. All constants are uniform on compact subsets of the open set with the usual slight enlargements.

**Theorem.** On the given open set $b$ is locally $C^{2,\theta}$ with $b''>0$. At the corresponding fractions $f$ is locally $C^{2,\theta}$ with $f''(v(d))=-1/b''(d)$. In particular
$$
         c h\le m(d,h)\le C h,\qquad
                    A_T\asymp T^{1/3},\quad W_T\asymp T^{2/3}            \tag{LD1}
$$
locally uniformly for small $h$ and large $T$. This is a consequence of (CB1), not a removal of either hypothesis.

We adapt [116](../116-drift/proof.md). For finite moments, simply combining the growth of the third derivative bound on a large window in (F9) with a polynomial bound on the error from truncating the input in (F8) can leave no usable differentiation scale. We work with derivatives of the changes between successive windows.

## 1. Brownian replacement for maxima

Let $B$ be a two-sided standard Brownian motion, pinned at zero with independent halves and independent of all weights. For real $n\ge2$, $R\ge2$, arbitrary nonempty finite $I\subset[-Rn,Rn]\cap\mathbb Z$ and real offsets $a_i$,
$$
  \left|\mathbb E\max_{i\in I}(a_i+Z_i/\sqrt n)
     -\mathbb E\max_{i\in I}(a_i+\sqrt D B(i/n))\right|
                             \le P(R)n^{-\alpha}             \tag{LD2}
$$
for some $\alpha>0$, with $P(R)$ denoting any required fixed polynomial bound. It holds after fixing the data of $I,a_i$ if independent of these profiles.

Here are the details using (CB9). Choose $\gamma>0$ small and partition the integer interval into consecutive blocks of length $l=\lceil n^{1-\gamma}\rceil$, allowing a shorter end block. In each occupied block use a station $i$ with largest offset. Replace the random value there by the average
$$
                 (l\sqrt n)^{-1}\sum_{u=0}^{l-1}(Z_{i+u}-Z_u)
$$
and use the corresponding Brownian average. The two changes, reducing to one station per block and averaging, cost at most $C(R n^\gamma)^{1/4}\sqrt{l/n}$ in expected maximum on each side. Indeed the errors are bounded by a fixed multiple of the largest normalized oscillation on the enlarged blocks of length at most $3l$ and the block at zero. Each oscillation has fourth norm bounded by $C\sqrt{l/n}$ by stationarity and (CB6) or Brownian scaling and the maximal inequality. Sum fourth powers over the blocks.

The averages have coefficient sequences on the increments given by averaging signed interval indicators from $u$ to $i+u$. Their first differences are differences of uniform masses on $l$ consecutive indices. Thus all conditions in 204 §2 hold at $L=C R n^\gamma$ for large fixed $C$. The Brownian averages have exactly covariance $\Sigma$ there by the independent increments and grid mesh. For $m$ retained stations take the smooth maximum of the $m$ coordinates plus their offsets given by $\lambda^{-1}\log\sum_i\exp(\lambda(a_i+y_i))$ at $\lambda=n^\gamma$. Its error is at most $\log(m)/\lambda$ and derivatives of orders one through three are at most $C(1+\lambda)^2$ by differentiating the normalized exponential weights. Apply (CB9) and choose $\gamma$ small enough that the polynomial loss in $n^\gamma$ is below $n^{\alpha'/2}$ at the exponent $\alpha'$ of (CB9). The oscillation cost is $O(R^{1/4}n^{-\gamma/4})$. Decreasing the exponent proves (LD2).

## 2. Full expectation with a changed slope

Fix a large integer $T$, $j$ nearest $v(d)T$ and $K_i=K_{0,T}(i,j)$ at slope $d$ on the entire feasible list $j-T\le i\le j$. For $z$ in a fixed small neighborhood of zero set
$$
 \begin{split}
 C_T(z)&=\frac T A\left[b(d+z/A)-b(d)+\frac jT\,\frac zA\right],\\
 G_T(z)&=\mathbb E\max_i\{K_i/A+\sqrt D B(i/W)+z i/W\}.
 \end{split}
$$
For $G_{T,R}$ restrict the maximum to $|i|\le RW$. The sites $0,\pm\lfloor W\rfloor$ are feasible for all sufficiently large $T$ by (G2) and interiority. Evolve the stationary input of label $d+z/A$ independently of the kernel. With $Z'_i$ the centered input at that label the expected output minus the expected plane at $d$ gives exactly
$$
              C_T(z)=\mathbb E\max_i\{K_i/A+Z'_i/A+z i/W\}.    \tag{LD3}
$$
Indeed the input is pinned at zero, its extra slope contributes $zi/W$ after normalization, and the expected height at $j$ is $j(d+z/A)+T b(d+z/A)$.

By [145, (PP2)](../145-power-passage/proof.md) and [146, (CL1)](../146-confined-lower/proof.md) there is $X\ge1$ with bounded third moment such that
$$
 K_i/A\le X-c|i|/W\quad\text{for all }i,\qquad
        \min_{i=0,\pm\lfloor W\rfloor} K_i/A\ge-X .          \tag{LD4}
$$
Use a tail exponent strictly above three in (PP2) at the terminal window and absorb the rounding of $j$. Fix $z_0<c/4$. For $|z|\le z_0$ the expected increase of the maximum on removing a restriction $|i|\le R W$ in (LD3) is at most $C/R$. In each shell $lW\le |i|\le2lW$, $l=R,2R,\ldots$, its gain over the value at zero is bounded above by the positive part of
$$
                2X+\max_{|i|\le 2lW}|Z'_i|/A-cl/2 .
$$
The excess of $2X$ above $cl/4$ has mean $O(l^{-2})$. For the other term use (CB6) in fourth norm to obtain $O(l^{-1})$. Sum the dyadic bounds. The same cost applies to $G_T$ by Brownian scaling. In the restricted expectation apply (LD2) at $n=W$ after fixing $K$. Changing the Brownian coefficient from $\sqrt{D(d+z/A)}$ to $\sqrt{D(d)}$ costs $O(\sqrt R A^{-\theta_1})$ for some $\theta_1>0$ by (CB3) and the Hölder bound in 204. This proves uniformly
$$
            \sup_{|z|\le z_0}|C_T(z)-G_T(z)|\le C A^{-\alpha_1}
                                                               \tag{LD5}
$$
by taking $R=A^\beta$ for sufficiently small fixed $\beta>0$ and some $\alpha_1>0$.

## 3. Uniform derivatives

We show at large $T$ that
$$
      G_T''(0)\ge c_0>0,\qquad
      \sup_{|z|\le z_0}(|G_T''(z)|+|G_T'''(z)|)\le C.        \tag{LD6}
$$
Write $X_R(z)$ for the largest maximizing location $x=i/W$ in $G_{T,R}$ on a realization. At fixed $z$ the optimizer is almost surely unique because every Brownian difference at distinct sites has a continuous law given the kernel. Hence $G_{T,R}'(z)=\mathbb E X_R(z)$ by dominated convergence. For $R\ge2$ compare the two radii $R,2R$. By (LD4) and the available value at zero, uniformly for $|z|\le z_0$,
$$
     \mathbb P\{X_{2R}(z)\ne X_R(z)\}\le C R^{-3}.            \tag{LD7}
$$
Indeed a different optimizer requires $2X+\sqrt D\sup_{|x|\le2R}|B(x)|\ge c R/2$. Use the third moment of $X$ and sixth moment of the Brownian maximum.

On $[-2R,2R]$ write
$$
    \sqrt D\,B(x)=U(x)+x Z,\qquad
        Z=\frac{\sqrt D}{4R}(B(2R)-B(-2R)),\qquad
                         \sigma^2=\operatorname{Var}Z=\frac D{4R}.
$$
By Gaussian covariance $Z$ is independent of the process $U$ on this interval, and both are independent of $K$. Conditional on $K,U$ each location depends on $z$ only via $Z+z$. These functions are bounded. Differentiating the normal density, for $a=1,2$ we obtain
$$
   (G_{T,2R}'-G_{T,R}')^{(a)}(z)
       =\sigma^{-a}\mathbb E\big[(X_{2R}(z)-X_R(z))H_a(Z/\sigma)\big],
$$
where $H_1(t)=t,H_2(t)=t^2-1$. The normal density derivatives are integrable, so these derivatives are continuous. By Hölder with exponent six on $H_a$ and (LD7), the right side in absolute value is bounded by
$$
                C R^{1+a/2}(R^{-3})^{5/6}\le C R^{-1/2}.
$$
Sum over $R=2,4,8,\ldots$ until the finite list is exhausted. At radius two the same projection on a fixed interval bounds both derivatives by constants. This gives the upper estimate in (LD6) uniformly, including for the full objective.

For the lower estimate project instead on $[-2,2]$, even outside this interval. In new notation put
$$
  a(x)=\max(-2,\min(x,2)),\qquad
  Z=\frac{\sqrt D}{4}(B(2)-B(-2)),\qquad
                 U(x)=\sqrt D B(x)-a(x)Z .
$$
The same covariance check gives independence of the full $U$ and $Z$, with $\operatorname{Var}Z=D/4$. Write $Y(z,t)$ for the largest maximizing location on the full feasible list with Brownian term $U(x)+a(x)t$ and extra drift $zx$. By the nondecreasing functions $x-a(x)$ and $a(x)$, for $h>0$ we have
$$
                   Y(h,t)\ge Y(0,t+h)\ge Y(0,t).
$$
Indeed adding a nondecreasing function cannot decrease the largest maximizing argument on a finite ordered set. With probability at least $1/2$ over $K,U$,
$$
                    Y(0,M)\ge1/2,\qquad Y(0,-M)\le-1/2
$$
for a fixed sufficiently large $M$. To see this, (LD4) and the almost surely finite supremum of $U(x)-c|x|$ over the real line give a uniformly tight upper bound on the maximum at $z=t=0$. Tightness for this supremum follows from $|a|\le2$, bounded $D$ and the Brownian maximal inequality on dyadic intervals. The values at $x=\pm\lfloor W\rfloor/W$ have uniformly tight lower tails by (LD4) and the Gaussian bound. On an event of probability at least $1/2$ all three bounds thus hold with a fixed constant. At these two sites $a$ is at least $3/4$ and at most $-3/4$, respectively, whereas on the undesired regions $x<1/2$ and $x>-1/2$ the respective slopes are at most $1/2$ and at least $-1/2$. This proves the assertion.

For $0<h<1$ condition on $K,U$ and integrate $Y(0,t+h)-Y(0,t)$ against the density of $Z$. This density is bounded below by a positive uniform constant on $[-M-1,M+1]$ by (CB3) and boundedness of $D$. The Lebesgue integral there of the nonnegative difference is at least $h(Y(0,M)-Y(0,-M))$, by subtraction of the two boundary integrals. Taking expectations now bounds $G_T'(h)-G_T'(0)$ below by $c_0 h$ for fixed $c_0>0$. This proves (LD6).

## 4. Recovering the curvature

For $h>0$ put $L(d,h)=(b(d+h)+b(d-h)-2b(d))/h^2$. Take $0<\lambda<\alpha_1/4$ and $\tfrac14 A^{-1-\lambda}\le h\le4 A^{-1-\lambda}$. In (LD5) use $z=0,\pm Ah$, cancel the linear term in $C_T$, and divide by $(Ah)^2$. By Taylor's formula and (LD6),
$$
        \frac T{A^3} L(d,h)= G_T''(0)+O(A^{-\lambda}) .       \tag{LD8}
$$
The error from (LD5) is $O(A^{2\lambda-\alpha_1})$. Every sufficiently small $h$ lies in this range together with $[h/2,h]$ at one common integer $T$. Indeed set $A_*=h^{-1/(1+\lambda)}$, $T_*=A_*^2/m(d,1/A_*)$, $T=\lceil T_*\rceil$. Then $1\le A/A_*\le(T/T_*)^{1/2}$ by monotonicity of $m$, tending uniformly to one. Thus (LD8) and the positive lower bound in (LD6) give
$$
       \sup_{h/2\le h'\le h}|L(d,h')/L(d,h)-1|
                 \le C h^\kappa,\qquad \kappa=\lambda/(1+\lambda).
$$
For fixed small $h_0>0$, $L(d,h_0)$ is continuous and strictly positive on the compact by strict increase of $b'=-v$. Decrease $h_0$ so the relative errors are below $1/2$. Taking logs along successive dyadic scales gives a uniformly convergent sum, with tail $O(h^\kappa)$ starting at $h$. Using the intermediate-ratio bound between scales gives $L(d,h)=l(d)+O(h^\kappa)$, with $l$ bounded above and bounded away from zero. Since $b$ is Lipschitz, $L(\cdot,h)$ is $4h^{-2}$-Lipschitz. Use $h=|d-d'|^{1/(2+\kappa)}$ for nearby labels to obtain local Hölder continuity of $l$. Testing against compactly supported smooth functions and moving the symmetric differences onto the test gives $b''=l$ in distributions. Integrating the continuous function $l$ twice leaves an affine remainder on every interval, proving the classical assertion. Inversion of $v=-b'$ gives the asserted regularity of $f$ and the formula for $f''$. Integrating $l$ over $[d-h,d+h]$ and using (G1) now gives (LD1). $\square$
