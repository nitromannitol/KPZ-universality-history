# Horizontal covariance as a count of first meetings

In the setting of [Proposition 1](REPORT.md), choose three fixed strict supporting directions $1>t_0>t_1>t_2>0$ with $t_1=t_*$. Strict supporting means that the tangent at the chosen point meets $f$ only there. The supporting parabola argument of [R19, Theorem 1(1)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md) gives choices to both sides. Write $B^j$ for the point-to-point cocycle at $t_j$ on the common field and set
$$
 I_z^j=B^j(z,z+e_1),\qquad J_z^j=B^j(z,z+e_2),\qquad
 U_z=I_z^1-I_z^0,\quad V_z=I_z^2-I_z^1,\quad
 A_z=J_z^0-J_z^1,\quad B_z=J_z^1-J_z^2\,.
$$
These four differences are nonnegative by the ordering in [GRS, Theorem 5.2(iv)](../../sources/1510.00859v2.pdf). Denote their means by $d_U,d_V,d_A,d_B$ and set
$$
 \lambda=\frac{d_A}{d_U}-\frac{d_B}{d_V},\qquad
 F=d_Ud_V\lambda\,.
$$
Write $z=(i,j)$ and $z_{11}=z+e_1+e_2$. Introduce the functions
$$
 u(z)=B^0(z,0)-B^1(z,0),\qquad v(z)=B^1(z,0)-B^2(z,0)\,.
$$
The first increases by $U_z$ to the right and decreases by $A_z$ upwards. The second has corresponding changes $V_z,-B_z$. For any real ranks $s,r$, let $X_j(s)$ and $Y_j(r)$ be the indices of the half-open intervals containing them,
$$
 u(X_j,j)\leq s<u(X_j+1,j),\qquad v(Y_j,j)\leq r<v(Y_j+1,j)\,.
$$
These partitions of the real line exist almost surely, as proved below.

At each cell with lower left corner $z$ let
$$
 \mathcal R_z=[u(z_{11}),u(z+e_1))\times[v(z+e_2),v(z_{11}))\,.
 \tag{MC6}
$$
After verifying $F>0$ and $\mathbb E|\mathcal R_0|=F$, use the probability law
$$
 \Pi(d\omega\,ds\,dr)=F^{-1}\mathbb P(d\omega)\mathbf1_{\mathcal R_0}(s,r)\,ds\,dr\,,
 \qquad G_j=X_j(s)-Y_j(r)\,.
$$

**Theorem 4.** Author proof pending the lead's check. Under $\Pi$ one has $G_j\geq1$ for all integers $j\geq1$, $G_j\leq0$ for all $j\leq0$, and $G_j/j\to\lambda$ as $j\to+\infty$. For every integer $k\geq1$,
$$
 \mathbb E[V_0 U_{ke_1}]=F\sum_{j\geq1}\Pi(G_j=k)\,.
 \tag{MC7}
$$
For $m,n\geq1$ let $w_{m,n}(x)=\max(0,\min(x,m,n,m+n-x))$ on the real line. The corresponding adjacent sums satisfy
$$
 \operatorname{Cov}\left(\sum_{i=-m}^{-1}V_{ie_1},\sum_{i=0}^{n-1}U_{ie_1}\right)
 =F\sum_{j\geq1}\mathbb E_\Pi w_{m,n}(G_j)-d_Ud_Vmn\,.
 \tag{MC8}
$$
With the fixed-direction cone estimate [DC12](../corner/REPORT.md), uniformly in $m,n\geq1$,
$$
 \operatorname{Cov}(S_m,S_{m+n}-S_m)
 =-F\sum_{j\geq1}\big\{\mathbb E_\Pi w_{m,n}(G_j)-w_{m,n}(\lambda j)\big\}+O(1)\,.
 \tag{MC9}
$$
Here $S_m=B^1(0,me_1)-m\mathbb E I_0^1$ and the error constant depends on the fixed directions. The identity isolates the required excess over the deterministic count. No bound on this excess with exponent below one has been established.

The mean-area computation is [AD7](../diffusivity/REPORT.md). The pairing in AD8 counts meetings over an antidiagonal slab. Here one follows real ranks so that a pair from two horizontal increments changes order exactly once. The strict initial ordering in the second product below is the one identified in [the lead's log, Dec 11 at 22:41 UTC](../../log.md). The separation in (MC9) uses fixed angles only, as in [the cone coupling in the corner report](../corner/REPORT.md).

## Proof of Theorem 4

**Step 1. Mean area and limiting positions, author proof.** The gradients of the two support lines for $t_0,t_1$ differ by $(-d_U,d_A)$ in that order. Evaluating them at $\xi(t_0)$ and $\xi(t_1)$ and using strictness gives $d_U,d_A>0$ and
$$
 \frac{t_1}{1-t_1}<\frac{d_A}{d_U}<\frac{t_0}{1-t_0}\,.
$$
Likewise $d_V,d_B>0$ and $d_B/d_V<t_1/(1-t_1)$, proving $\lambda>0$. Recovery implies $U_z B_z=0$. Indeed $U_z>0$ forces $I_z^1>\omega_z$ and hence $J_z^1=J_z^2=\omega_z$. The area in (MC6) is $A_{z+e_1}V_{z+e_2}$. By [AD7](../diffusivity/REPORT.md), its expected value is
$$
 (d_U+d_A)(d_V+d_B)
 \left(\frac{d_A}{d_U+d_A}-\frac{d_B}{d_V+d_B}\right)=F\,.
$$
For the translation of AD7, the antidiagonal slope at index $i$ there is $B^j((i,-i),(i+1,-1-i))=I^j_{(i,-1-i)}-J^j_{(i,-1-i)}$. Its positive part is $I^j_{(i,-1-i)}-\omega_{(i,-1-i)}$ and its negative part is $J^j_{(i,-1-i)}-\omega_{(i,-1-i)}$. Thus the adjacent product of the negative-part difference on the right and the positive-part difference on the left is precisely the translated cell area. All terms have finite moments by [01, (M1)](../../results/01-moments/proof.md).

For each fixed row, horizontal ergodicity gives divergence of both partitions to $\pm\infty$ at the two ends. For each fixed rational $a$, the cocycle shape theorem [JRS, (2.21) to (2.22)](../../sources/2507.08757v2.pdf) gives
$$
 u(\lfloor aj\rfloor,j)=j(d_U a-d_A)+o(|j|),\qquad
 v(\lfloor aj\rfloor,j)=j(d_V a-d_B)+o(|j|)
$$
as $j\to\pm\infty$. Alternatively, this follows for rational rays by the ergodic theorem for the relevant nonzero integer shift and a bounded rounding displacement, with the moment bound (M1) for the rounding error. Comparing with rational $a$ on either side of each ratio gives $X_j(s)/j\to d_A/d_U$ and $Y_j(r)/j\to d_B/d_V$ on a common event for all finite $s,r$. This proves the gap limit also under $\Pi$ by absolute continuity of its environment marginal.

**Step 2. A pair changes order exactly once, author proof.** A rank moves weakly left as the row index decreases. Suppose that $X_{j+1}(s)\leq Y_{j+1}(r)$ but $X_j(s)>Y_j(r)$. At $z=(X_j(s),j)$, the inequality $Y_j(r)<X_j(s)$ forces $r<v(z)$ while $r\geq v(z+e_2)$ by the ordering in the upper row and $X_{j+1}(s)\geq X_j(s)$. This requires $B_z>0$ while $U_z>0$, a contradiction.

Conversely, suppose that $X_{j+1}(s)>Y_{j+1}(r)$ and $X_j(s)\leq Y_j(r)$. At $z=(Y_{j+1}(r),j)$ these conditions give exactly $(s,r)\in\mathcal R_z$. Indeed the upper row conditions give the lower bound $u(z_{11})\leq s$ and the stated interval for $r$, and the lower row conditions imply $s<u(z+e_1)$. Membership in this rectangle forces the strict upper order, $X_j(s)\leq Y_{j+1}(r)$ and $Y_j(r)\leq Y_{j+1}(r)$. It also forces $X_j(s)\leq Y_j(r)$, for otherwise at $z'=(X_j(s),j)$ we would have $U_{z'}>0$ and $r\in[v(z'+e_2),v(z'))$, contrary to $U_{z'}B_{z'}=0$.

![An incoming pair at one dual cell and a possible pair of rank trajectories](meeting.svg)

The pair enters the cell from the north and east. The two rank positions above are in strict order, and below they have exchanged order or agree.

Step 1 gives positive gap at large positive rows and negative gap at large negative rows. Thus all rank pairs pass through exactly one rectangle. In particular under $\Pi$ the change occurs between rows one and zero.

**Step 3. Counting, author proof.** For a fixed $j\geq1$ partition the product of the two initial intervals on row zero, at sites $k,0$ respectively, by the rectangles at cells $(i,-j)$ for $i\in\mathbb Z$. Summing the areas over $i,j$ counts $U_{ke_1}V_0$ exactly once by Step 2. In each expectation translate the cell $(i,-j)$ to zero. Shift covariance adds a constant to each of $u,v$ independently of the rank, preserving area and translating the upper indices to $k-i,-i$ on row $j$. Summing over $i$ gives precisely $F\Pi(G_j=k)$. All summands are nonnegative so Tonelli applies. This proves (MC7). Counting pairs of indices at distance $k$ in the two adjacent blocks gives $w_{m,n}(k)$, proving (MC8).

**Step 4. The signed correction, author proof using (DC12).** For labels $t_a<t_b$ chosen among $t_0,t_1,t_2$, one has
$$
 |\operatorname{Cov}(I_0^a,I_{ke_1}^b)|\leq C_{a,b,M} k^{-M}
 \qquad(k\geq1,\ M>0)\,.
 \tag{MC10}
$$
To see this take a separating line of horizontal coordinate $k(1-t')/2+t' l$ on antidiagonal level $l$, where $t_a<t'<t_b$. For large $k$, the paths at label $t_a$ from $0,e_1$ and at label $t_b$ from $ke_1,(k+1)e_1$ remain on their respective sides except with probability $O_M(k^{-M})$. Indeed no path can reach the line before a fixed multiple of $k$ steps, and for later steps it must leave a fixed aperture about its direction. Apply (DC12) to each step and sum, increasing its exponent. Resample the weights on the opposite half plane for each increment using independent copies, obtaining independent variables. A finite replacement changes an increment only if one of the paths before or after replacement uses a changed vertex. For this assertion, use the finite variational formula up to a level above the changed sites with the same future boundary in both environments, as in [02, Step 2](../../results/02-variance/proof.md). For an infinite replacement exhaust the half plane by finite sets. The corresponding increments converge in probability by approximation by functions of finitely many coordinates in $L^2$, since each replaced field has the product law. The probability bound for a change passes to the limit by using an almost surely convergent subsequence. Now apply Hölder with the fourth moments from 01 and increase the exponent to obtain (MC10).

Expand
$$
 \operatorname{Cov}(I_0^1,I_{ke_1}^1)
 =\operatorname{Cov}(I_0^2,I_{ke_1}^1)
 +\operatorname{Cov}(I_0^1,I_{ke_1}^0)
 -\operatorname{Cov}(I_0^2,I_{ke_1}^0)
 -\operatorname{Cov}(V_0,U_{ke_1})\,.
$$
The first three terms sum to $O(1)$ across both blocks by (MC10), since $w_{m,n}(k)\leq k$. Finally the trapezoidal rule on $[0,\infty)$ with mesh $\lambda$ integrates $w_{m,n}$ exactly except on at most three mesh cells containing its positive breakpoints. The function is one-Lipschitz and vanishes at zero. Thus $\sum_{j\geq1}w_{m,n}(\lambda j)=mn/\lambda+O(\lambda)$. Combine with (MC8) and $F/\lambda=d_Ud_V$ to get (MC9).
