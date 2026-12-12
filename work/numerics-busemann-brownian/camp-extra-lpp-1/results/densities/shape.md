# The mean correction on a rectangle

Use the independent reference pair of [Theorem 1](ladder.md) and the one-vertex formula (LS2) of [Theorem 2](scores.md). Write $m_X=1/2+a/\sqrt{12}$ and $m_Y=1/2+a^{-1}/\sqrt{12}$. For integers $p,q\geq1$, put independent weights with laws $X$ and $Y$ on the vertices of the top row and right column of $[0,p]\times[0,q]$, respectively, omitting $(p,q)$. Everywhere else put independent uniforms on $[0,1]$, independent of the boundary. Let $L_a$ denote the maximum of the path weights from $0$ to $(p,q)$, omitting $(p,q)$. Let $L$ be the same quantity in an all-uniform rectangle.

**Proposition 3. Author proof, pending review.** There are nonnegative numbers $c_z$ indexed by $z\in[0,p-1]\times[0,q-1]$ such that
$$
 \mathbb EL\leq\mathbb EL_a=p m_X+q m_Y-\sum_z c_z\,.
 \tag{LS7a}
$$
For each fixed order of corner moves below the numbers are explicit expectations of $K$. In particular the all-uniform shape satisfies
$$
 g(s,t)\leq \tfrac12(s+t)+2\sqrt{st/12}
 \qquad (s,t\geq0)\,.
 \tag{LS8}
$$

**Proof.** A boundary path goes from $(0,q)$ to $(p,0)$ by right and down steps. Give every right step an independent height change $-X$ and every down step an independent height change $Y$. Give the first point height zero. Let $J$ be the maximum from the origin of the sum of uniform weights strictly before the first hit of this boundary plus the height at that hit. All uniforms are independent of the boundary data. The mean of $J$ depends only on the path. For the path along the top and right sides, $\mathbb EJ=\mathbb EL_a-p m_X$. Indeed adding the top row sum to every boundary height gives exactly the remaining sum from that boundary point along the sides to $(p,q)$.

Move a corner $z+e_1+e_2$ of the path to $z$, keeping its two neighbors $z+e_2$ and $z+e_1$. Do this once for every $z$ in the indicated rectangle of indices in decreasing order of $z_1+z_2$, with ties arbitrary. Each move is available since the two cells immediately north and east, when present, have already been moved. In one move write $X,Y$ for the independent increments at the old corner and $W$ for the independent uniform at $z$. In computing the maximum one can stop instead on the new boundary using the old heights except for the new vertex $z$, whose height is $W$ plus the greater of the heights at its two neighbors. Indeed a path through $z$ must next hit one of those neighbors, and the old corner cannot be hit first because its predecessors are on the old boundary. The two new increments are exactly $\widehat X,\widehat Y$ of (LD1), with all other increments unchanged.

Condition on the remaining uniforms and all increments except this pair. Relative to the height at $z$ the maximum is a score $H_0$ of [Theorem 2](scores.md). The height at $z$ is that of $z+e_2$ plus the vertical increment. Its expectation is the same for the updated and independent pairs by (LD2). Replacing the updated pair by the independent reference pair thus increases the conditional mean of $J$ by $K(r_0,l_0)$ by (LS2), including the convention of zero when a portion is inaccessible. Define $c_z$ as the expectation of that quantity, using independent reference increments for all other edges of this boundary. The final path goes down the left side and then along the bottom. Its first hit is the origin, with mean height $q m_Y$. Summing proves the equality in (LS7a). For the inequality, both $X=U+A$ and $Y=V+B$ dominate the uniforms in their definitions, so all paths can be compared in one coupling.

Minimize $p m_X+q m_Y$ over $a>0$ using $a=\sqrt{q/p}$. After division by the scale, take the shape limit at integer approximants to $(s,t)$ as in [01, (M3)](../../main/results/01-moments/proof.md). The axes have shape equal to the sum of the coordinates times $1/2$ by the unique path there. This proves (LS8).

**Application at the specified direction.** Put $f(u)=g(u,1-u)$ as in [01, Corollary 2](../../main/results/01-moments/proof.md). For $v=\sqrt{u(1-u)}$ one gets
$$
 f(u)+(u-1/2)^2\leq 3/4+2v/\sqrt{12}-v^2\leq 5/6\,.
$$
If $a$ is chosen to match the difference $m_X-m_Y=\mu_1-\mu_2$, the two mean gaps are equal. Their common value at $u=t_*$ is
$$
 m_X-\mu_1=m_Y-\mu_2=u m_X+(1-u)m_Y-f(u)\geq0\,.
$$
Here we used homogeneity and differentiability from 01 to obtain $f(u)=u\mu_1+(1-u)\mu_2$. The sign of this common gap controls a first moment only.
