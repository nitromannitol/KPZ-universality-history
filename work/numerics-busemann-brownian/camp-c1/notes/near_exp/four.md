# Failure of absolute summability at four customers

For $N\ge2$ let $L_{q,N}$ be the generator of the $N-1$ gaps in [the model with an atom at zero](three.md). Write $u$ for the absolutely summable correction of [Theorem 2](finite.md) at the source $S=\delta_{(0,1)}-\delta_{(1,0)}$. Put
$$
r_q=\frac{1+q}{1-q},\qquad
\Pi_{q,N}(y)=r_q^{\#\{j:y_j=0\}} .
$$
At two customers this is the exact stationary weight of Proposition 3. At three it agrees with $\pi_3$ there up to a pointwise error $O(q^3)$ supported at the origin. A proposed four-customer approximation adds the two corrections on consecutive triples. The next assertion concerns only this expansion.

**Theorem 5. Author proof.** There is no absolutely summable $v$ on $\mathbb Z_+^3$ independent of $q$ for which
$$
L_{q,4}^*\left(\Pi_{q,4}(x,y,z)+q^2\,[u(x,y)+u(y,z)+v(x,y,z)]\right)=o(q^2)
\tag{NU1}
$$
at every $(x,y,z)$ as $q\downarrow0$. The same conclusion holds if the left side is allowed an additional term $q^2 S_0(x,y,z)$ for a fixed finitely supported function $S_0$.

This does not exclude a stationary four-customer weight. It rules out an absolutely summable correction after subtracting the two consecutive triple terms. There is no conflict with [Theorem 4](resolvent.md), which needs a weighted moment for general sources and uses the three-customer system only for its stationary weight assertion.

## Proof

**Step 1. Source on consecutive triples.** For every fixed $N$, uniformly in the $N-1$ gaps,
$$
L_{q,N}^*\Pi_{q,N}=q^2\sum_{i=1}^{N-2}S(y_i,y_{i+1})+O_N(q^3).
\tag{NU2}
$$
To check this use (NT3) with $g_0=1$ and $g_n=(1+q)^{n-1}$ for $n\ge1$. These factors give $\Pi_{q,N}$ because a site of occupancy $n\ge1$ contributes $n-1$ zero gaps. At a single target site of mass $B$ the isolated contribution to the incoming rate divided by $\Pi_{q,N}$ is
$$
\frac{1-q}{q g_B}\sum_{m=1}^B\frac{q^m g_m g_{B-m}}{1-q^m}=1+O_N(q^3).
$$
For $B=1,2$ it equals one. For $B\ge3$ the first three terms before division by $g_B$ sum to $g_{B-1}+q g_{B-2}+q^2 g_{B-3}+O_N(q^3)$, which agrees with $g_B$ through degree two.

Now add earlier occupied sites, starting with the nearest. At a distance $d$ the correction from a stack of mass $A$ has the form of (NT4) divided by the proposed weight for these two stacks. Its bracket is
$$
\frac{g_{A+m}}{1-q^{A+m}}-\frac{g_Ag_m}{1-q^m}.
$$
At $m=1$ this is zero for $A=1$ and equals $-q^2+O_N(q^3)$ for $A\ge2$. At $m=2$ it equals $q+O_N(q^2)$, and for $m\ge3$ it is $O_N(q)$. The leading factor for this bracket is $q^{dm-1}(1+O_N(q))$. Thus only $d=1$ contributes through degree two, giving $q^2(\mathbf1_{B\ge2}-\mathbf1_{A\ge2})$.

When inserting any earlier stack, the same geometric summation compares origins before and after the insertion. In the bracket, $m$ is now the amount to be sent across the gap immediately after the inserted stack, including the whole mass of the intervening stacks. The factor $q^{dm-1}$ is replaced by $q^{D-1}$, where $D$ is the sum over the crossed gaps of their lengths times the corresponding transferred amounts. Indeed the factor in (NT3) for each extra empty site before the insertion changes from $q^m$ to $q^{A+m}$. All other $g$ factors are bounded for fixed $N$. With at least one intervening stack one has $D\ge1+2=3$, so the bracket of order $O_N(q)$ gives $O_N(q^3)$. Summing over at most $N$ endpoints, $N$ transferred amounts and $N$ insertions, and using $\Pi_{q,N}=1+O_N(q)$, proves (NU2). At a gap of size one the indicators above record exactly a zero gap immediately before or immediately after it in front-to-rear order.

**Step 2. Projection to two gap variables.** The reverse of (NF1) with respect to counting measure moves mass in the opposite direction, with incoming rate one to the last gap. This follows by writing the incoming transitions and observing that the incoming and outgoing rates both equal one plus the number of nonempty gaps. Consequently
$$
\begin{aligned}
L_{0,4}^*u(x,y)&=-S(x,y)-\mathbf1_{z=0}(u(x,y+1)-u(x,y)),\\
L_{0,4}^*u(y,z)&=-S(y,z).
\end{aligned}
$$
These formulas apply to the indicated functions on three gaps. The error from replacing $L_{q,4}^*$ by $L_{0,4}^*$ on bounded functions is $O(q)$ in supremum norm. For instance reverse the jumps as in Step 1 of Proposition 3. There are at most four choices for the endpoint and four for the last transferred amount. For distance $d\ge2$ the rate is at most $q^{d-1}$, and the finitely many distance-one terms differ from their values at zero by $O(q)$. Outgoing rates count occupied sites.

Thus (NU1) and (NU2) would give
$$
L_{0,4}^*v=\mathbf1_{z=0}(u(x,y+1)-u(x,y))
$$
up to a finitely supported function. The first three customers evolve independently of the fourth in (NF1). Summing over $z$ is justified by absolute summability and the bounded rates, so $b(x,y)=\sum_{z\ge0}v(x,y,z)$ would be in $\ell^1$ and satisfy
$$
L^* b=u(x,y+1)-u(x,y)+s(x,y),\qquad L=L_{0,3},
\tag{NU3}
$$
with a finitely supported $s$.

**Step 3. An integrated test.** We construct bounded functions $\Phi_R$ for all sufficiently large $R$, each zero on any fixed finite set once $R$ is large, such that
$$
\sup_R\|L\Phi_R\|_\infty<\infty,\qquad
\sum_{x,y\ge0}\Phi_R(x,y)\big(u(x,y+1)-u(x,y)\big)=6.
\tag{NU4}
$$
Then pairing (NU3) with $\Phi_R$ contradicts dominated convergence on its left side.

Start with the harmonic polynomial $\psi(x,y)=-x^3+x+3xy(y+1)+y(y+1)(y+2)$ from Theorem 2. Put
$$
d(x,y)=x(x+1)(x+2)+3xy(y+1)+y(y+1)(y+2).
$$
Both polynomials have equal values at $(-1,y+1),(0,y)$ and at $(x,-1),(x,0)$. Denote their homogeneous cubic parts by $\psi_3,d_3$. Choose smooth functions $h,\tau$ on the real line equal to one on $(-\infty,1]$ and zero on $[8,\infty)$. Use capital letters $X,Y$ for the scaled variables. Define
$$
f_0(X,Y)=\psi_3(X,Y)h(d_3(X,Y)),\qquad
\mathcal A=\partial_{XX}-\partial_{XY}+\partial_{YY},\qquad J_0=\mathcal A f_0 .
$$
Since $\mathcal A\psi_3=0$, the traces of $J_0$ and its derivatives on the nonnegative axes vanish near zero and outside a compact set. On the nonnegative real line define
$$
a(X)=-\tfrac12 J_0(X,0),\qquad
c(Y)=\tfrac16\big(\partial_Y J_0(0,Y)-\partial_X J_0(0,Y)\big),
$$
extending both by zero to negative arguments. Then
$$
f=f_0+Y^2 a(X)\tau(Y)+X^3 c(Y)\tau(X),\qquad J=\mathcal A f
$$
obeys $J(X,0)=0$ and $\partial_X J(0,Y)=\partial_Y J(0,Y)$. Indeed the first added term changes $J(X,0)$ by $2a(X)$ without changing the traces near $X=0$. The second changes $\partial_X J(0,Y)$ by $6c(Y)$, while its trace and tangential derivative there are zero.

Use the lattice function
$$
\begin{aligned}
f_R(x,y)={}&\psi(x,y) h(d(x,y)/R^3)\\
&+R y(y+1)a(x/R)\tau(y/R)\\
&+x(x+1)(x+2)c(y/R)\tau(x/R),\\
G_R(x,y)={}& L f_R(x,y),\qquad \Phi_R(x,y)=\sum_{k=0}^y G_R(x,k).
\end{aligned}
$$
The equalities of the two omitted-step values hold also for $f_R$, by the vanishing polynomial factors and the supports of $a,c$. Thus $G_R$ is the restriction of the sum of the three unrestricted finite differences in directions $(1,0),(-1,1),(0,-1)$. It vanishes except when $c_1R\le x+y\le C_1R$ for some $c_1>0$, $C_1<\infty$, since $f_R$ agrees with $\psi$ near the origin and vanishes past this annulus. Consequently $\Phi_R$ is bounded for each $R$ and zero on fixed finite sets for large $R$.

The same unrestricted sum defines a smooth extension of $G_R$ on the nonnegative quadrant. Taylor expansion gives
$$
G_R(x,y)=R J(x/R,y/R)+O(1),\qquad
\partial_x G_R(x,y)=\partial_X J(x/R,y/R)+O(R^{-1}),
\tag{NU5}
$$
with all first derivatives bounded and all second derivatives $O(R^{-1})$. For detail, $R^{-3}f_R(RX,RY)=f(X,Y)+O(R^{-1})$ through four derivatives on every fixed compact set. The linear terms of the three free differences sum to zero and the quadratic terms give $\mathcal A$. The supports in the quadrant are contained in a fixed compact set after scaling, including a fixed-width extension for the differences. This proves the bounds.

At $x,y>0$ one has
$$
L\Phi_R(x,y)=\sum_{k=0}^y\big(G_R(x+1,k)+G_R(x-1,k)-2G_R(x,k)\big)+G_R(x-1,y+1)-G_R(x,y).
$$
There are $O(R)$ nonzero terms in the sum and each is $O(1/R)$. The remaining difference is $O(1)$. At $x>0,y=0$ the same formula lacks the term $-G_R(x,0)$, which is bounded by (NU5) and $J(X,0)=0$. At $x=0,y>0$ the expression becomes
$$
\sum_{k=0}^y(G_R(1,k)-G_R(0,k))-G_R(0,y).
$$
By (NU5) the sum is $R\int_0^{y/R}\partial_X J(0,Y)\,dY+O(1)$, uniformly even past the support. Since $\partial_X J(0,Y)=\partial_Y J(0,Y)$ and $J(0,0)=0$, it equals $R J(0,y/R)+O(1)$. This gives the uniform bound on $L\Phi_R$ on the last axis too. The origin is zero for large $R$.

Finally, because $u$ is absolutely summable and $\Phi_R$ is bounded for fixed $R$, summation in $y$ gives
$$
\sum_{x,y}\Phi_R(x,y)\big(u(x,y+1)-u(x,y)\big)
=-\sum_{x,y} u(x,y) L f_R(x,y)=\langle S,f_R\rangle=6.
$$
This proves (NU4).

## Scope

The argument only treats the ordered additive extension in (NU1). There may be other useful decompositions with nonconsecutive interactions or cancellation after summing over a boundary gap. This obstruction gives no conclusion about the Brownian limit.
