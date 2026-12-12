# Selecting a two-sided quadratic contact from stationary first moment bounds

Use the independent uniform model and a compact interval $I$ of slope labels $a=f'(t)$ with nonempty interior. Suppose for fixed $c_0,C_0>0$ and $0<\beta<1$,
$$
 c_0 n^\beta\leq\mathbb E|S_n^a|\leq C_0 n^\beta
 \qquad(a\in I,\ n\geq1).
 \tag{DL1}
$$
For this proof parametrize the labels instead by the horizontal mean $p=\mu_1(a)$. It is continuous and strictly increasing on $I$ by [the tangent comparisons (DA14)](windows.md), and its range $J$ is a compact interval of positive length. Put $G(r)=g(r,1)$, so that $G'(r)=\mu_1(f'(r/(1+r)))$ at all $r>0$. Use the cost $A_m$, width $w_m$ and least minimizing displacement $j_m$ of [the growth proof](growth.md) at the indicated label. They depend on $p$. Define
$$
 R_m=w_m/m,\qquad d_m=A_m/w_m,\qquad \lambda_m=A_m/m=R_m d_m.
$$

**Theorem 21. Author proof conditional on (DL1), pending check.** Every $p\in J$ has a unique positive ratio $\rho(p)$ with $G'(\rho(p))=p$. The map $\rho$ is strictly decreasing, continuous in the interior of $J$, and locally quasisymmetric there. More precisely, for any compact subinterval of that interior there are $C<\infty$ and $d_0>0$ such that
$$
 C^{-1}\leq
 \frac{\rho(p-d)-\rho(p)}{\rho(p)-\rho(p+d)}
 \leq C
 \qquad(0<d\leq d_0)
 \tag{DL2}
$$
uniformly in its points $p$.

Every open subinterval of the interior of $J$ contains a point $p_*$ such that, writing $t_\circ=\rho(p_*)/(1+\rho(p_*))$ and $a_*=f'(t_\circ)$, there exist $0<c<C<\infty$ with
$$
 c(u-t_\circ)^2
 \leq f(t_\circ)+a_*(u-t_\circ)-f(u)
 \leq C(u-t_\circ)^2
 \qquad(0\leq u\leq1).
 \tag{DL3}
$$
The direction here need not be the earlier prescribed direction $t_*$. At the selected point,
$$
 w_m\asymp m^{1/(2-\beta)},\qquad A_m\asymp m^{\beta/(2-\beta)} .
 \tag{DL4}
$$
The constants in (DL3)–(DL4) may depend on the selected point.

For $\beta=1/2$ this gives the width exponent $2/3$ and ordinary score exponent $1/3$ without logarithmic factors, conditionally. In particular, either there is a negative direction as in [Corollary 10](flat.md), or such points exist in every open slope interval. We have not selected between those possibilities or shown the Brownian convergence in the second.

## Proof

**Step 1. Two parameters of the slope interval, author proof under (DL1).** For each $p\in J$ write $q(p)=\mu_2(a)$ and
$$
 \Delta_p(r)=p r+q(p)-G(r).
$$
We use [the relative growth estimates (DJ2)](energy.md), [(DK2)–(DK3)](barriers.md) and the all-height version of [(DH7)](width.md) supplied by [the all-height tube estimate](../moments/allscales.md). In detail the proof of (DH7) only uses (DH8) at height $m$ with a prescribed number of full slabs of that height and the point-to-point shape limit. The proof of (DH8) uses (BX3) at that height, now available without a record condition.

There exists $0<\eta<1/2$ such that uniformly for $n\geq m\geq1$ and all $p\in J$,
$$
 \begin{aligned}
 A_m&\asymp w_m^\beta,\qquad d_m\asymp w_m^{-(1-\beta)},\\
 c(n/m)^\eta&\leq w_n/w_m\leq C(n/m)^{1-\eta},\\
 c(n/m)^{-1+\eta}&\leq R_n/R_m\leq C(n/m)^{-\eta},\\
 c(n/m)^{-(1-\beta)(1-\eta)}&\leq d_n/d_m
                              \leq C(n/m)^{-(1-\beta)\eta}.
 \end{aligned}
 \tag{DL5}
$$
In particular $R_m,d_m$ tend uniformly to zero and $w_m$ tends uniformly to infinity. By (DH7)
$$
 \Delta_p(r)\leq\lambda_m
    \quad\Longrightarrow\quad
 |r-j_m/m|\leq C_1 R_m
 \tag{DL6}
$$
for all $r\geq0$. Since the zero set of the continuous convex function $\Delta_p$ is the set of ratios with derivative $p$, this proves uniqueness. The ratios lie in a fixed compact positive interval by compactness of the slope labels and the endpoint limits of $f'$. The corresponding inverse $\rho$ is continuous on the interior by continuity of the derivative and uniqueness, and is strictly decreasing by concavity. We have $|\rho(p)-j_m/m|\leq C_1 R_m$.

The finite set of $w_m$ displacements with mean cost at most $2 A_m$ forms an interval by crossing, and every such displacement $j$ satisfies $\Delta_p(j/m)\leq2\lambda_m$ by the mean bound for the ordinary reward. Thus for some $r'$ on one side of $\rho(p)$ at distance at least $R_m/4$,
$$
 \Delta_p(r')\leq2\lambda_m.
 \tag{DL7}
$$
This holds at every sufficiently large $m$ since $w_m\geq2$.


**Step 2. Doubling of the inverse increments, author proof under (DL1).** For $p$ in a fixed compact subinterval of the interior and $d>0$ small, write
$$
 L_p(d)=\rho(p-d)-\rho(p+d).
$$
There exist fixed $b>0,B<\infty$ and $C_2<\infty$ such that uniformly at every sufficiently large height,
$$
 L_p(b d_m)\leq C_2 R_m,\qquad
 L_p(B d_m)\geq R_m/8 .
 \tag{DL8}
$$
For the upper bound choose either sign. If the distance from $\rho(p)$ to $\rho(p\pm b d_m)$ were at least $(2 C_1+1) R_m$, at the point between them at that distance the deficit would be at most $b(2 C_1+1)\lambda_m$ by integrating $|p-G'|$ over the intervening interval. Choose $b<(2C_1+1)^{-1}$. This contradicts (DL6) at that point and at $\rho(p)$. Summing the two bounds gives the upper estimate. For the lower one use the side supplied by (DL7). Halfway between $\rho(p)$ and $r'$, the deviation of the derivative from $p$ is at most $16d_m$, since on the half closer to $r'$ the absolute deviation is at least that at the midpoint and the total integral is at most $2\lambda_m$. This proves the second assertion with $B>16$.

More generally for any two fixed positive factors $b_1\leq b_2$ we have
$$
 L_p(d)\asymp R_m\qquad (b_1 d_m\leq d\leq b_2 d_m)
 \tag{DL9}
$$
uniformly at all sufficiently large $m$. For the lower bound take an integer $K$ large enough for $B d_{K m}\leq b_1 d_m$ by (DL5). Then $L_p(d)\geq R_{Km}/8\geq c_K R_m$. For the upper bound choose a sufficiently large integer $K'$ and use $m'=\lfloor m/K'\rfloor$, so $b d_{m'}\geq b_2 d_m$ and $R_{m'}\leq C(K')R_m$ by (DL5). Apply (DL8) at $m'$. No monotonicity of the sequence $d_m$ is needed.

For any sufficiently small $d$ take the first dyadic $m$ with $d_m\leq d$. It exists uniformly, and tends uniformly to infinity as $d\to0$ since (DH4) gives a positive uniform lower bound on $d_m$ at each bounded height. The ratio $d_{m/2}/d_m$ is bounded by (DL5). Thus (DL9) gives
$$
 L_p(2d)\leq C_3 L_p(d)
 \tag{DL10}
$$
on compact subintervals of the interior. Apply (DL10) twice centered at $p+d/2$, now in a slightly larger compact subinterval, beginning with radius $d/2$. This bounds $\rho(p-d)-\rho(p)$ by a constant times $\rho(p)-\rho(p+d)$. Centering instead at $p-d/2$ proves (DL2).

**Step 3. A point with proportional changes of the inverse, author proof under (DL1).** Choose a closed interval $J_0$ of positive length strictly inside the given open subinterval, small enough for (DL2) and (DL10) on a neighborhood. For subintervals $U=[x,y]\subset J_0$ put $m(U)=\rho(x)-\rho(y)$. By (DL2) each half has mass at least $\tau m(U)$ for a fixed $\tau>0$. Write $a(U)=m(U)/|U|$. Construct nested intervals by choosing a half with smaller $a$ when $a(U)\geq a(J_0)$ and a half with larger $a$ otherwise. Choose the left half at ties. The parent ratio is the mean of the two child ratios, each between $2\tau$ and $2$ times the parent. Consequently
$$
 2\tau a(J_0)\leq a(U)\leq 2 a(J_0)
$$
throughout this sequence. Let $p_*$ be its unique intersection point.

For $d>0$ small use the first selected interval $U$ with length at most $d$ and hence greater than $d/2$. It contains $p_*$, so $L_{p_*}(d)\geq m(U)\geq c d$. On the other hand the centered interval of radius $d$ is contained in the interval centered at the midpoint of $U$ with radius $4|U|$. Three applications of (DL10) at that midpoint give $L_{p_*}(d)\leq C m(U)\leq C' d$. By (DL2) each of the two one-sided increments of $\rho$ at $p_*$ is comparable to $d$.

Equivalently on either side of $\rho_*=\rho(p_*)$,
$$
 c |r-\rho_*|\leq |G'(r)-p_*|\leq C|r-\rho_*|
$$
for nearby $r$, by inversion. Integrating yields the two-sided quadratic estimate for $\Delta_{p_*}$. Multiplying by $1-u$ at $r=u/(1-u)$ gives (DL3) locally. The upper and lower estimates on the rest of the compact interval $[0,1]$ follow from continuity and strict support. Finally (DL9) and the proportional increment bounds give $R_m\asymp d_m$ at $p_*$, that is $w_m/m\asymp w_m^{-(1-\beta)}$ by (DL5). This proves (DL4).


## Ordinary variances near characteristic targets

**Corollary 23. Author proof under (DL1), pending check.** Uniformly in $p$ in a compact subinterval of the interior of $J$, for each fixed $D<\infty$, all sufficiently large $m$ and integers $j$ with
$$
 |j-\rho(p)m|\leq D w_m(p),
$$
one has
$$
 a_m(j;p)\leq C_D A_m(p),\qquad
 \operatorname{Var} L(0,(j,m))\asymp_D A_m(p)^2,\qquad
 g(j,m)-\mathbb E L(0,(j,m))\leq C_D A_m(p).
 \tag{DL11}
$$
In particular at $p_*$ with $\beta=1/2$ the variance is comparable to $m^{2/3}$ for targets at distance at most any fixed multiple of $m^{2/3}$. Here $a_m(j;p)$ is the deterministic cost $a_m(j)$ at horizontal mean $p$.

**Proof.** We first make explicit that if $p,p'$ are in a common compact subinterval and
$$
 |\rho(p')-\rho(p)|\leq C\max(R_m(p),R_m(p')),
 \tag{DL12}
$$
then
$$
 R_m(p')\asymp_C R_m(p),\qquad
 d_m(p')\asymp_C d_m(p),\qquad
 |p'-p|\leq C' d_m(p).
 \tag{DL13}
$$
Let $q$ be the point with larger $R_m$. At this point $d_m(q)$ is at most a fixed multiple of the other value by (DL5). For a large integer $K$ use $m'=\lfloor m/K\rfloor$. Each one-sided increment at $q$ of size $d_{m'}(q)$ is at least $c R_{m'}(q)\geq c' K^\eta R_m(q)$ by (DL2), (DL9), (DL5), with constants independent of $K$. Thus by choosing $K$ large, (DL12) implies $|p'-p|\leq d_{m'}(q)\leq C' d_m(q)$. The interval of radius $d_m(q)$ around $q$ is contained in the interval around the other point with radius a fixed multiple of its own $d_m$. Comparing inverse increments over these intervals by (DL9) shows that the larger $R_m$ is at most a fixed multiple of the smaller one. This proves (DL13) by (DL5).

Take the concave uncentered mean $M_m$ of [the dual comparison, Step 8](growth.md). A supporting slope $p'$ of this mean at $j$ lies in a slightly larger compact subinterval of the interior of $J$ for large $m$. This follows as in that step by the uniform convergence of the scaled concave means and continuity of $G'$, using also $R_m\to0$ uniformly. Thus $j$ is a minimizing displacement at $p'$ and $|j-j_m(p')|\leq w_m(p')$. Applying (DL6) at $p'$ and the assumed bound at $p$ gives (DL12). Since
$$
 |q(p)-q(p')+(p-p')\rho(p)|
       \leq |p-p'|\,|\rho(p)-\rho(p')|
$$
by the two supporting lines, changing the centering of the reward at $j$ from $p'$ to $p$ costs at most $C_D m d_m(p) R_m(p)=C_D A_m(p)$. The initial mean cost is $e_m(p')\leq A_m(p')\leq C_D A_m(p)$ by (DL13). This proves the first estimate in (DL11).

The variance estimate for the first-entrance reward now follows from [Corollary 22](barriers.md). For the ordinary passage time at $(j,m)$ use the first-entrance reward with $m+1$ rows and add back its centering. It equals $L(0,(j,m))+\omega_{(j,m)}$. The hypothesis on $j$ still holds at $m+1$ with a larger constant, since widths at consecutive heights are comparable by (DL5) and $\rho(p)$ is bounded. Costs at those heights are comparable too. Removing the final weight changes the standard deviation by at most one, negligible since $A_m\to\infty$. Finally the uncentered reward with $m$ rows is at most $L(0,(j,m))$, while the supporting line dominates the shape. This proves the last estimate in (DL11).

