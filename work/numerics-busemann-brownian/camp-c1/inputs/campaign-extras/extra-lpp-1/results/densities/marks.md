# An exact mark on each selected terminal vertex

This note uses [Theorem 1](ladder.md) at any fixed $a>0$. Write $p_X,p_Y$ for the densities of $X,Y$, and $p_0(x,y)=p_X(x)p_Y(y)$ and $p_1(x,y)$ for the independent and updated pair densities. Extend them by zero outside the positive quadrant. For $0\leq\theta<1$ set $p_\theta=(1-\theta)p_0+\theta p_1$ and
$$
 D(x,y)=\int_0^\infty (p_1-p_0)(x-s,y-s)\,ds\,,\qquad
 m_\theta(x,y)=\frac{D(x,y)}{p_\theta(x,y)}\,.
 \tag{LM1}
$$
Use zero for the ratio where the denominator is zero. We will use $m_\theta$ as a mark of the pair at a terminal vertex. The pair difference has the same law for every $\theta$.

**Proposition 4. Author proof, pending review.** The mark satisfies the following bounds and identities. Constants may depend on $a$.
$$
 -C\leq m_\theta(x,y)\leq C/(1-\theta)\,,\qquad
 \mathbb E_\theta[m_\theta\mid x]=\mathbb E_\theta[m_\theta\mid y]=0\,.
 \tag{LM2}
$$
Here $(x,y)$ has law $p_\theta$ and bounds on densities hold almost everywhere. For every real $r,l$,
$$
 \mathbb E_\theta\big[m_\theta(x,y)\mathbf1_{\{x\geq r,\ y\geq l\}}\big]
 =K(r,l)\geq0\,.
 \tag{LM3}
$$
For any locally Lipschitz $Q$ with polynomial growth of both the function and its local Lipschitz bounds,
$$
 \int Q\,(p_1-p_0)\,dx\,dy
 =-\mathbb E_\theta\big[m_\theta(x,y)(\partial_x+\partial_y)Q(x,y)\big]\,.
 \tag{LM4}
$$
In particular, $D$ is an integrable density for $\partial_x\partial_y K$.

**Proposition 5. Author proof, pending review.** Take finitely many independent pairs $(x_z,y_z)$ of law $p_\theta$, indexed by consecutive integers $z$ from $u$ to $v$. Write
$$
 P_u=0,\qquad P_{z+1}=P_z+y_z-x_z\,,\qquad
 H_b=\max_{u\leq z\leq v}\big(M_{bz}+P_z+y_z\big)\,,\qquad
 Z_b=\operatorname{argmax}_{u\leq z\leq v}\big(M_{bz}+P_z+y_z\big)
 \tag{LM5}
$$
for a finite family of starts $b$. The coefficients are fixed and at least one is finite for each start, with $-\infty$ allowed for missing options. The same statements hold conditionally on any independent array of coefficients. For unconditional statements involving second moments we assume the maximum absolute finite coefficient is square integrable. Set $m_b=m_\theta(x_{Z_b},y_{Z_b})$. Then
$$
 \frac{d}{d\theta}\mathbb E_\theta H_b=-\mathbb E_\theta m_b\leq0\,.
 \tag{LM6}
$$
For starts $i,j,k$, write $f=H_i-H_j-\mathbb E_\theta(H_i-H_j)$ and $g=H_j-H_k-\mathbb E_\theta(H_j-H_k)$. Then
$$
 \frac{d}{d\theta}\operatorname{Cov}_\theta(H_i-H_j,H_j-H_k)
 =\mathbb E_\theta\big[(m_j-m_i)g+(m_k-m_j)f\big]\,.
 \tag{LM7}
$$
Each mark difference vanishes identically on the event of equality of the corresponding exits. In addition,
$$
 \int_0^1\mathbb E_\theta|m_b|\,d\theta
 \leq 2C+\mathbb E_0 H_b-\mathbb E_1 H_b\,.
 \tag{LM8}
$$
For antidiagonal applications, $P_z$ are the heights of consecutive upper vertices on a down-right staircase. The height of the lower vertex between $P_z$ and $P_{z+1}$ is $P_z+y_z=P_{z+1}+x_z$. Taking $M_{bz}$ to be the point-to-point scores omitting that lower vertex gives exactly (LM5). This is a representation of each derivative using the selected terminal vertices. No assumption of independence among the selected marks is made.

## Proof of Proposition 4

**Step 1. Density comparisons.** For $s\geq0$ set $T_A(s)=\mathbb P(A>s)$ and define $T_B$ in the same way. For $s,t\geq0$ the geometric number of steps gives
$$
 T_A(s)T_A(t)\leq T_A(s+t)\leq T_A(s)\mathbb P(A>t-1)\,.
 \tag{LM9}
$$
Indeed on crossing $s$ by a sum before or at the final step, the overshoot belongs to $(0,1)$ and the remaining sum is independent with law $A$. This follows by conditioning on the number of steps at the crossing and using the geometric lack of memory. The crossing may occur at the final step, corresponding to a remaining sum zero. All positive levels have positive crossing probability by strictly positive steps and unbounded counts. Also $T_A(t)\leq C e^{-ct}$ since every step is at most one. The same assertions hold for $B$.

There are constants $0<c_0<C_0<\infty$ such that almost everywhere for $x>0$,
$$
 c_0 T_A(x)\leq p_X(x)\leq C_0T_A(x)\,.
 \tag{LM10}
$$
For $0<x<1$, $p_X(x)=\mathbb P(A\leq x)$ lies between $\mathbb P(A=0)>0$ and one, while $T_A(x)\geq T_A(1)$. For $x>1$, $p_X(x)=\mathbb P(x-1<A\leq x)$ because $A$ has no atoms on $(0,\infty)$ by [Theorem 1](ladder.md). This is at most $T_A(x-1)\leq T_A(x)/T_A(1)$ by (LM9), and at least $T_A(x-1)\mathbb P(A=0)$ by stopping at the crossing of $x-1$. The proof for $p_Y$ is identical.

Let $p_*(d)$ denote the density of the difference $X-Y$. For $x,y>0$ with $x\geq y$ set $d=x-y$. The update (LD1) gives
$$
 p_*(d)=\int_0^\infty p_X(d+w)p_Y(w)\,dw\,,\qquad
 p_1(x,y)=\mathbf1_{\{y<1\}}p_*(d)\,.
$$
By (LM9) and (LM10), $c T_A(d)\leq p_*(d)\leq C T_A(d)$, taking $0<w<1$ for the lower bound. If $0<y<1$, the product $p_X(x)p_Y(y)$ is also between constant positive multiples of $T_A(d)$. For $x<y$ interchange the coordinates and the roles of $A,B$. Consequently $p_1$ and $p_0$ lie between constant multiples of one another on $0<\min(x,y)<1$.

**Step 2. Bounds and integrations by parts.** The defining integral for $D$ along each line of constant difference has total signed mass zero over the whole line, by the equality of the difference densities. Hence it can equally be written
$$
 D(x,y)=\int_0^\infty(p_0-p_1)(x+s,y+s)\,ds\,.
 \tag{LM11}
$$
On $0<\min(x,y)<1$, (LM1) and Step 1 give $|D|\leq C p_0$. On $\min(x,y)\geq1$, (LM11) gives $0\leq D\leq C p_0$ by (LM9) and (LM10). It vanishes outside the positive quadrant. Thus it is integrable with exponential tails, and the pointwise comparisons prove the bounds in (LM2) since $p_\theta\geq c p_0$ on $0<\min(x,y)<1$ and $p_\theta\geq(1-\theta)p_0$ everywhere. Integrating (LM1) in either coordinate at fixed value of the other gives zero, using the corresponding marginal identity in (LD2). Fubini holds here since the shift $s$ can be restricted by the fixed coordinate and the marginal densities are bounded. This proves the conditional mean assertions in (LM2).

For fixed $r,l$ integrate (LM1) over $x\leq r,y\leq l$. By Fubini and (LD4) the result is $K(r,l)$. Both one-coordinate integrals vanish, giving the same result over $x\geq r,y\geq l$ and hence (LM3). This also proves the asserted identity $D=\partial_x\partial_y K$ in distributions. Finally integrate the absolutely continuous primitive in (LM1) by parts on each line of constant difference, using coordinates $x-y$ and $y$ of unit Jacobian. The boundary terms vanish by the bounds just proved. Polynomial growth allows integration in the remaining coordinate. This gives (LM4).

## Proof of Proposition 5

Every expectation of a fixed integrable test is a polynomial in $\theta$, obtained by expanding the finitely many mixture densities. Its derivative is a sum with one density replaced in turn by $p_1-p_0$. The choices (LM5) are unique almost surely because differences of distinct scores contain a nonzero linear term in a pair with a density. For a fixed pair $z$, varying $x_z,y_z$ equally leaves all $P$ fixed and changes only the score at $z$. Thus
$$
 (\partial_{x_z}+\partial_{y_z})H_b=\mathbf1_{\{Z_b=z\}}
$$
off ties. Apply (LM4) term by term to get the equality in (LM6). For the sign, condition on all other data. Relative to $P_z+y_z$, scores to the left have shift $-y_z$ and scores to the right have shift $-x_z$. If $M_{bz}$ is finite, $Z_b=z$ is therefore an event $x_z\geq r, y_z\geq l$ up to null ties, with thresholds fixed by the other data. Missing outer portions have threshold $-\infty$. Formula (LM3) gives nonnegativity of the conditional marked expectation, also when a portion is missing by (LM2). For $M_{bz}=-\infty$ the indicator vanishes.

Apply the same differentiation rule to the product of the two block differences and to each mean. Subtracting the derivative of the product of the means centers the factors multiplying the mark differences, giving (LM7). Equivalently one may apply (LM4) to $fg$ holding the centerings fixed at the differentiation point. Derivatives of the centerings give zero in expectation since both factors are centered there. The lower bound $m_b\geq-C$ gives $|m_b|\leq m_b+2C$. Integration and (LM6) prove (LM8), using the polynomial expectation through both endpoints.

## Scope

The derivative in (LM7) need not have a pointwise sign. Its sum over many antidiagonals would have to be estimated with the centerings appropriate on each antidiagonal. In particular (LM8) gives no small bound for the marked covariance at large block lengths by itself. No claim about a stationary product law follows from these formulas.
