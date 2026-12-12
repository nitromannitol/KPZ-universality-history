# Diverging labels and prediction of the tilt excess

Use the uniform environment and notation $B_s$, $\mu(s)$, $a_s$, $[l_s,r_s]$ of [09, Theorems 1 and 2](../../results/09-labels/proof.md). For $0<p<t<1$ suppose $a_p>a_t$. Choose fixed countable label sets $P\subset(0,p]$, $T\subset[t,1)$ containing $p,t$ respectively. For a lattice vertex $u$ write $\ell(u)=u_1+u_2$, and let $\Gamma_u^s(h)$ be the first coordinate of the vertex at absolute level $h\geq\ell(u)$ on the recovering path from $u$ at label $s$. For $d\geq1$ define the following random subsets of the lattice.
$$
 \begin{aligned}
 L_d={}&\{u:\ell(u)<-d,\ u_2\geq0\}
       \ \cup\ \{u:\ell(u)\geq-d,\ u_1\leq\Gamma_{-de_1}^p(\ell(u))\},\\
 R={}&\{u:\ell(u)\geq0,\ u_1\geq\Gamma_0^t(\ell(u))\}.
 \end{aligned}
$$
For such a random set $D$ and countable label set $J$, let $\mathcal V(D,J)$ denote the countable tuple of all membership indicators, all $\mathbf1_{\{u\in D\}}\omega_u$, and all $\mathbf1_{\{u,v\in D\}} B_s(u,v)$ for $s\in J$ and lattice vertices $u,v$. Write $\mathcal L_d,\mathcal R$ for the sigma fields of
$$
 V_d=\mathcal V(L_d,P),\qquad U=\mathcal V(R,T)\,.
$$
In particular $\mathcal R$ contains all $I_i^s=B_s(ie_1,(i+1)e_1)$ for $i\geq0$ and $s\in T$. The field $\mathcal L_d$ contains all $I_i^s$ for $i<-d$ and $s\in P$.

## Theorem 9. Uniform prediction for the other labels

Author proof using [09, (L1)](../../results/09-labels/proof.md), including its inputs [01, Theorem 1](../../results/01-moments/proof.md), [GRS, Theorem 5.2](../../sources/1510.00859v2.pdf) and [JRS, Theorem 2.1, v1](../../sources/2611.33433v1.pdf).

1. For each $d\geq1$ there is a coupling of $(V_d,U)$ with a pair $(V_d',U')$ of independent tuples having the same two respective marginal laws such that for every $A>0$,
$$
 \mathbb P\{(V_d,U)\ne(V_d',U')\}\leq C(p,t,A)d^{-A}\,.\tag{C1}
$$
The constant does not depend on the chosen countable sets.
2. For any $1\leq q<b<\infty$, any $A>0$ and $Y\in L^b(\mathcal L_d)$,
$$
 \|\mathbb E[Y\mid\mathcal R]-\mathbb E Y\|_q
 \leq C(p,t,A,b,q)d^{-A}\|Y\|_b\,.\tag{C2}
$$
In particular for every fixed $s\in P$ the predictors
$$
 \mathbb E\left[\sum_{i=-n}^{-1}(I_i^s-\mu_1(s))\,\middle|\,\mathcal R\right]
$$
converge in $L^q$ for every finite $q\geq1$. The error after length $n$ is $O_{p,t,s,A,q}(n^{-A})$ for every $A>0$.

**Step 1. The two boundary paths, proved.** Since $r_p<l_t$ choose $r_p<\kappa<l_t$ and put $c=(1-\kappa)/2$. Split the lattice into deterministic wedges
$$
 D^-=\{u:u_1-\kappa\ell(u)\leq-cd\},\qquad D^+=\mathbb Z^2\setminus D^-\,.
$$
The probability that the path from $-de_1$ at $p$ ever leaves $D^-$ is bounded by $C_A d^{-A}$ for every $A>0$. Indeed after $j$ steps the quantity on the left of the defining inequality is $-2cd+X_j-\kappa j$, with $X_j$ its horizontal displacement. An exit requires $X_j>\kappa j+cd$, hence $j\geq cd$. Sum (L1) with aperture $\kappa-r_p$ and sufficiently large power. The path from $0$ at $t$ stays in $D^+$ with the same probability estimate for failure, since an exit requires displacement at most $\kappa j-cd$ and $j\geq cd$. Also every $u$ with $\ell(u)<-d$ and $u_2\geq0$ lies in $D^-$.

On the event the left boundary path stays in $D^-$, every path from $L_d$ at any $s\in P$ stays in $D^-$. Indeed a path from a vertex of negative level below $-d$ in $L_d$ has second coordinate nonnegative when it reaches level $-d$ and therefore first coordinate at most $-d$ there. From this level on, paths starting weakly to the left of the boundary stay weakly to its left. At a common vertex the path with smaller horizontal fraction takes a step no further right than the other path, by the horizontal and vertical monotonicity of the cocycles and uniqueness of the recovering step. From different ordered vertices on one level order is preserved by unit steps. The same conclusion holds for all the paths starting at higher levels in $L_d$. In the right wedge the reverse inequalities give that all paths from $R$ at any $s\in T$ stay in $D^+$ when the right boundary path does. These arguments use only countably many labels, so the common probability-one event follows from the fixed-label and pairwise statements.

**Step 2. Resampling, proved.** Preserve the original weights on $D^-$ and replace those on $D^+$ with independent ones, producing a field $\omega^-$. Similarly preserve the original weights on $D^+$ and replace those on $D^-$ by a second independent field, producing $\omega^+$. Then $\omega^-,\omega^+$ are independent with the same product law. Take $V_d'$ from $\omega^-$ and $U'$ from $\omega^+$.

To justify preservation of the tuples first make only finitely many of the replacements. Consider the original field and its finite left-wedge copy, so they agree on $D^-$. If the two boundary paths at $p$ stay in $D^-$, they coincide. Indeed take a level $h$ above all changed vertices and the starting point. The terminal differences $B_p(v,w)$ for vertices $v,w$ on level $h$ agree by point-to-point limits. With any fixed such $w$ the value $B_p(-de_1,w)$ in either field is the maximum over paths to level $h$ of the reward omitting the endpoint plus $B_p(v,w)$ at the terminal vertex $v$. Each actual optimizing prefix stays within $D^-$ and has the same score in both problems. The two maxima therefore agree. Every optimizing prefix is recovering by additivity and domination, so uniqueness gives equality of the two paths up to $h$. Taking arbitrarily large $h$ proves the assertion.

Thus $L_d$ is identical in these fields on this event. For any $s\in P$ and any $u,v\in L_d$, choose $h$ above $u,v$ and all modified vertices. The maximizing prefixes from $u,v$ stay in $D^-$ in both fields by Step 1, so the same two inequalities against a common terminal reference give identical cocycle values from both starts to the reference. Subtracting gives agreement of the marked pair. The marked weights also agree. The same argument for the finite right-wedge copy applies to $R,T$. Consequently (C1) follows for the finite resamplings by a union bound on the four boundary-path events, using the product marginal laws alone.

Increase the finite sets of replacements to their respective full wedges. Any square-integrable function of a product field evaluated on these finite copies converges in $L^2$ to its value on the corresponding full copy. To see this, approximate it in $L^2$ by a cylinder on fixed finitely many coordinates, for which agreement is eventually exact. The approximation errors have the same norm at all stages by identical product laws. This applies to every coordinate of the marked tuples by (M1). A single subsequence therefore converges almost surely in every coordinate. On the limsup of the finite agreement events we obtain agreement of the full tuples. This proves (C1).

**Step 3. Nonlinear tests, proved.** For $Y=Y(V_d)$ centered and $\|F(U)\|_{q'}\leq1$ with $1/q+1/q'=1$, write $Y'=Y(V_d')$, $F'=F(U')$. The conditional expectation identity and independence in (C1) give
$$
 |\mathbb E[Y F]|=|\mathbb E[Y F-Y' F']|
 \leq 2\|Y\|_b\ \mathbb P\{(V_d,U)\ne(V_d',U')\}^{1/q-1/b}\,.
$$
This is Hölder on the disagreement event, also for $q=1$. Centering at most doubles the norm. Taking the dual supremum and changing the exponent in (C1) gives (C2). Apply it with $Y=I^s_{-d-1}$ and $b>q$ fixed, using (M1) at this label. Summing the resulting convergent series and treating $I^s_{-1}$ by its moment proves the last assertion. $\square$

## Corollary 10. An exact reformulation at the selected label

Proved at author level. Fix $t=t_*$ and $0<p<t$. Set $V_i=I_i^p-I_i^t\geq0$ and $\mathcal O=\sigma(I_i^t:i\geq0)$. Write
$$
 h_n=\mathbb E\left[\sum_{i=-n}^{-1}(I_i^t-\mu_1(t))\,\middle|\,\mathcal O\right],
 \qquad
 v_n=\mathbb E\left[\sum_{i=-n}^{-1}(V_i-\mathbb E V_i)\,\middle|\,\mathcal O\right].
$$
There is $h_\infty^{p,t}\in \bigcap_{1\leq q<\infty}L^q(\mathcal O)$ with
$$
 \|h_n+v_n-h_\infty^{p,t}\|_q=O_{p,t,A,q}(n^{-A})
 \quad\text{for every }A>0,\ 1\leq q<\infty\,.\tag{C3}
$$
In particular reversed Gordin convergence is equivalent to $L^2$ convergence of $v_n$, and for each $a\geq0$ the dyadic $O(n^a)$ bounds are equivalent. Indeed (M2) gives $a_p>a_t$, so the result follows by summing the identity defining $V_i$ and projecting the convergent series of Theorem 9 to $\mathcal O\subset\mathcal R$. This is the counterpart of [09, (L4)](../../results/09-labels/proof.md) for the entire natural predictor.

The unresolved estimate is still the centered prediction of the excess for the shared label. Nonnegativity alone permits a cost proportional to the block length. The constants in (C1) and (C2) need not be uniform when $p$ approaches $t$.
