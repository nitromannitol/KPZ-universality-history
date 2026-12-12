# Common rotations at a boundary

Let $U$ and $B=\widetilde B_{t_*}$ be the iid labels and the real cocycle of [Proposition 3](stabilization.md), on the product label space. All statements are at author level. A **lower set** $S\subset\mathbb Z^2$ contains every $w\leq x$ for each $x\in S$, with coordinatewise order. Take $S\ne\mathbb Z^2$. Write $R_{S,\lambda}$ for the operation of adding $\lambda$ modulo one to every $U_w$ with $w\in S$. On the Hilbert space of square-integrable functions of $U$, put
$$
 P_S h=\int_0^1 h(R_{S,\lambda} U)\,d\lambda,\qquad Q_S=1-P_S\,.
$$
These are commuting orthogonal projections, by invariance of the product measure and of uniform measure modulo one under translations.

**Proposition 4.** Proved. For each $x\in S$ there is a uniform $T_{x,S}\in[0,1)$ such that for every $y\notin S$,
$$
 B(x,y)(R_{S,\lambda} U)-B(x,y)(U)
 =\lambda-\mathbf1_{\{T_{x,S}+\lambda\geq1\}},
 \qquad Q_S B(x,y)=T_{x,S}-1/2\,.
 \tag{IC1}
$$
The first equality is almost sure for each deterministic $\lambda\in[0,1)$ and holds jointly for almost every $(U,\lambda)$. For two lower sets $S,D$ containing $x$ and a point $y$ outside both,
$$
 \operatorname{Cov}(T_{x,S},T_{x,D})=\|Q_S Q_D B(x,y)\|_2^2\geq 0\,.
 \tag{IC2}
$$
For all $a,b,c\in S$,
$$
 -\tfrac14\leq \langle Q_S B(a,b),Q_S B(b,c)\rangle\leq0\,.
 \tag{IC3}
$$
The sign in (IC3) also holds after conditioning on the sigma field invariant under the rotation.

**Proposition 5.** Proved. For a finite $A\subset\mathbb Z^2$ let $\mathcal H_{A^c}$ be the sigma field of all labels outside $A$. If $S$ is disjoint from $A$ and for every $C\subseteq A$ the set $S\cup C$ is lower and contains $x$ but excludes $y$, then
$$
 \mathbb E\operatorname{Var}(B(x,y)\mid\mathcal H_{A^c})\leq\tfrac16\,.
 \tag{IC4}
$$
If the same condition is used with all these lower sets proper and containing both $x$ and $y$, the bound is $1/2$. The hypothesis allows an arbitrarily large antichain $A$ along a boundary.

## Proof of Proposition 4

**Step 1. The threshold, proved.** First take a finite terminal $z$ northeast of both $x$ and $y$, outside $S$. Every directed path from $x$ to $z$ leaves $S$ once. Give the path its sum of ascending edge indicators plus $U_x-U_z$. This equals the sum over its edges $(v,w)$ of $\{U_v-U_w\}$, outside ties. Under $R_{S,\lambda}$ all summands remain fixed except the crossing edge, whose change is $\lambda-\mathbf1_{\{\{U_v-U_w\}+\lambda\geq1\}}$. All path sums before perturbation differ by integers. Therefore the change of the maximum is $\lambda-\mathbf1_{\{t+\lambda\geq1\}}$ with
$$
 t=\min\{\{U_v-U_w\}:(v,w)\text{ leaves }S\text{ on some original maximizing path}\}\,.
 \tag{IC5}
$$
Every path from $y$ is outside $S$ and sees no change.

Take deterministic $z$ tending to infinity in direction $t_*$, outside $S$ eventually because its complement contains a northeast quadrant. Apply [the stabilization (IS1)](stabilization.md) both before and after rotation, almost surely in $U$ for every fixed $\lambda$, and jointly for almost every pair $(U,\lambda)$ by Fubini. The difference of the two finite height differences tends to the left side of (IC1). For fixed $U$ in a full-measure event the preceding indicators therefore converge for almost every $\lambda$. Their integrals $t$ converge by bounded convergence. Let $T_{x,S}$ be this limit, initially in $[0,1]$. For almost every pair, the limiting difference has the claimed form. By invariance of the product measure the left side has zero expectation, so $\mathbb P(T_{x,S}\geq1-\lambda)=\lambda$ for almost every $\lambda$. This proves uniformity, in particular absence of atoms, and allows the same limit at every fixed $\lambda$ outside a null set depending on $\lambda$. The construction is independent of $y$ and integrating gives the second formula of (IC1).

**Step 2. Covariances, proved.** For $h=B(x,y)$, (IC2) follows from $\langle Q_Sh,Q_Dh\rangle=\|Q_S Q_D h\|_2^2$. For (IC3) choose a common $y$ outside $S$. The change in $B(a,b)$ under rotation is the difference of two negative indicators of terminal intervals in $\lambda$. For $B(b,c)$ the second indicator becomes the first. If the signs of the resulting signed interval indicators agree, their intervals are disjoint up to endpoints. Otherwise the intervals are nested. The covariance over $\lambda$ in either case is nonpositive and at least $-1/4$ by Cauchy–Schwarz. This covariance is precisely the conditional covariance given the invariant sigma field. In fact averaging over the group is the conditional expectation onto that field, since the result is invariant and the integral against any bounded invariant function is unchanged. Taking expectations proves (IC3).

**Step 3. Identification for a horizontal boundary, proved.** Let $S_d=\{w:w_2<d\}$, $d\geq1$ and $x=(0,0)$. Then $T_{x,S_d}$ is the minimum of $B(v,v+e_2)$ among edges crossing the boundary and reached by paths from $x$ consisting solely of steps of real increment less than one, including that last step. Indeed these are exactly the integer optimal paths to the top boundary in [labels.md, Proposition 1](labels.md), because the slack in (IP2) on each edge equals the nonnegative integer $\lfloor B(v,w)\rfloor$. The boundary maximum is attained at finitely many columns by Proposition 1, Step 2, also after a fixed rotation since the field remains a product. The upper boundary height differences are unchanged since they use only labels outside $S_d$. Apply the same crossing comparison as in Step 1 directly to this boundary maximum, adding the upper height difference to each score. For precision, use the reference $(0,d)$ and heights $h_v=B(v,(0,d))+U_{(0,d)}$. Their fractional parts are the $U_v$ by (IS2), and their integer parts are $Z_{t_*}(v,(0,d))$. Each maximizing path's crossing value in (IC5) equals the real increment since that increment is less than one. The preceding identification follows by integrating in $\lambda$.

## Proof of Proposition 5

**Proved.** Use the orthonormal basis of the product label space
$$
 \chi_k(U)=\exp\left(2\pi \mathrm i\sum_v k_v U_v\right)
$$
indexed by finitely supported integer arrays $k$. Completeness follows by finite torus Fourier expansion and density of cylinder functions. For each lower set $D$, $Q_D$ retains precisely the modes with $\sum_{v\in D}k_v\ne0$. In the first case, (IC1) gives
$$
 \sum_{k:\sum_{v\in S\cup C} k_v\ne0}|\widehat{B(x,y)}(k)|^2=1/12
 \quad\text{for each }C\subseteq A\,.
$$
Choose $C$ by independent fair inclusion of each element of $A$. For each mode nonzero at some $v\in A$, fixing all choices except that at $v$ leaves at least one branch with nonzero sum. Thus the probability of retaining this mode is at least $1/2$. Parseval's identity proves (IC4) since conditioning on the outside removes precisely the modes nonzero on $A$. In the second case $\|Q_{S\cup C}B(x,y)\|_2^2\leq1/4$ by the signed interval description in Step 2. The same averaging gives the bound $1/2$.

## What remains

For the vertical cuts $D_j=\{w:w_1<j\}$, $1\leq j\leq n$, let $T_j=T_{0,D_j}$. By (IC1) and (IC2),
$$
 \frac{n^2}{144}\leq v(n)\left(\frac n{12}+2\sum_{1\leq i<j\leq n}\operatorname{Cov}(T_i,T_j)\right).
$$
Indeed the mean-zero part of $B(0,ne_1)$ has scalar product $1/12$ with each $T_j-1/2$. An upper bound $O(n)$ on the sum on the right would give a linear variance lower bound. This sum is uncontrolled. The conditional signs in (IC3) do not directly sum over these cuts since $Q_{D_i} Q_{D_j}$ can be nonzero.
