# Near-characteristic fixed endpoints

Use the setting and constants of [Theorems 1](growth.md) and [2](shape.md). Recall $\rho(p)$ is the contact ratio for horizontal mean $p$. Here $L$ denotes the ordinary passage value omitting the last weight.

**Corollary 3.** Uniformly in $p$ in a compact subinterval of $(m_0,\infty)$, for each fixed $C_0<\infty$, all sufficiently large $m$ and all integers $j$ with $|j-m\rho(p)|\le C_0 w_m(p)$,
$$
 a_m(j;p)\le C A_m(p),\qquad
 \operatorname{Var} L(0,(j,m))\asymp A_m(p)^2,\qquad
 0\le g(j,m)-E L(0,(j,m))\le C A_m(p).
 \tag{SG13}
$$
In particular at a point chosen by (SG8) the variance here is comparable to $m^{2/3}$.

The argument for the mean uses the supporting-slope comparison in [the direction report, balanced, Corollary 23](../../notes/direction/balanced.md), now with (SG1),(SG6)–(SG7) at the two-rate law.

**Proof.** First, for two labels in a common compact interval and $R_m=w_m/m$, $d_m=A_m/w_m$, the implication
$$
 |\rho(p)-\rho(p')|\le C_1\max(R_m(p),R_m(p'))
 \quad\Longrightarrow\quad
 R_m(p)\asymp R_m(p'),\quad |p-p'|\le C_2 d_m(p)
 \tag{SG14}
$$
holds with constants depending on $C_1$ and the interval. At the label $p_0$ with the larger width, use $l=\lfloor m/K\rfloor$ for a large fixed $K$. By (SG6),(SG11) the two one-sided changes of $\rho$ at $p_0$ over $d_l(p_0)$ are each at least $c R_l(p_0)\ge c' K^\zeta R_m(p_0)$ by (SG7). Hence $|p-p'|\le d_l(p_0)\le C_K d_m(p_0)$ by monotonicity and (SG1). The interval around $p_0$ of radius $d_m(p_0)$ lies in an interval about the other label of radius a fixed multiple of that label's $d_m$, since $d_m\asymp w_m^{-1/2}$. Comparing their masses by (SG11) proves (SG14).

Interpolate the means $M_m(j)=E[L(0,(j,m-1))+\omega_{(j,m-1)}]$ linearly between integer arguments. These functions are concave by crossing as in Proposition 1 of [32](../32-scale/slabs.md). The functions $M_m(mx)/m$ converge locally uniformly to $G(x)$ on $x>0$ by the shape theorem in mean. For clarity, the almost sure uniform shape approximation includes endpoints with last ordinate $m-1$. On compact ratio intervals the maximum absolute value divided by $m$ is uniformly integrable by the path count with a fixed exponential moment, including all the $O(m)$ possible endpoints. The extra endpoint weights have maximum of mean $O(\log m)$. The same conclusion follows for the interpolants by continuity. Thus all supporting slopes of $M_m$ at the tested $j$ lie in a fixed larger compact interval of $(m_0,\infty)$ for large $m$. Indeed $j/m-\rho(p)\to0$ uniformly by (SG7), and fixed short secants at these points bound the slopes on both sides, using continuity of $G'$.

Choose such a slope $p'$. The displacement $j$ minimizes $a_m(\cdot;p')$. It lies within $C w_m(p')$ of $m\rho(p')$ by (SW11), since it is in the same interval of affordable displacements as $j_m(p')$. Thus (SG14) applies to $p,p'$. The two support relations give
$$
 |q(p)-q(p')+(p-p')\rho(p)|\le |p-p'|\ |\rho(p)-\rho(p')|.
$$
Consequently changing the centering at $j$ from $p'$ to $p$ costs at most $C m d_m(p)R_m(p)=C A_m(p)$. The original cost is at most $A_m(p')\asymp A_m(p)$, proving the first assertion.

The positive part of $R_0^m(j)$ has bounded second norm after division by $A_m$ by (SW12), and the negative part has the same bound by its first moment and the log concave cdf estimate of 32. Its mean is at least $-C A_m$. On the event of (SG2) at a single start with $F=C+1$, this reward is at most $-(C+1)A_m$. This proves a variance lower bound $c A_m^2$ as well. Apply these bounds with $m+1$ rows and the same $j$, allowed by (SG1) and boundedness of the contact ratios. After restoring the deterministic centering this gives the estimates for $L(0,(j,m))+\omega_{(j,m)}$. The last weight has bounded second norm while $A_m\to\infty$ uniformly. Finally the uncentered reward with $m$ rows is at most $L(0,(j,m))$ by appending the final vertical step. Compare to the supporting plane and use superadditivity in mean to get the last assertion. $\square$

