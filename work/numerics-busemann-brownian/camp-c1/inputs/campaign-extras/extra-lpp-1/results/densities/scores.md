# The signed correction to two adjacent sums at one vertex

Use the independent reference pair of [Theorem 1](ladder.md) for any $a>0$. For a function $q$ of two real variables write
$$
 \Delta q=\mathbb E q(\widehat X,\widehat Y)-\mathbb E q(X,Y),\qquad
 K=K_\Delta,\qquad \lambda=\lambda_\Delta
$$
as in (LD1) and (LD4). We retain the signed difference of laws for the subscript. In particular $K\geq0$ and $(\partial_x+\partial_y)K=\lambda$.

Consider three ordered starts $i<j<k$. A down-right terminal boundary with a single corner $z$ between $z+e_2$ and $z+e_1$ carries two varying terminal increments $x,y$, horizontal and vertical respectively. Set the height at $z$ to zero. The boundary to its left then has height shift $-y$, and that to its right has shift $-x$. The best score from a start $b$ takes the form
$$
 H_b(x,y)=\max\{L_b-y,M_b,R_b-x\}\,.
$$
Here $L_b,M_b,R_b$ are the best scores through the three portions after removing the two shifts. They can include arbitrary fixed terminal data on the outer portions. For the moment take all coefficients real. Set
$$
 r_b=R_b-M_b,\quad l_b=L_b-M_b,\quad K_b=K(r_b,l_b),\qquad
 r_i\leq r_j\leq r_k,\quad l_i\geq l_j\geq l_k\,.
 \tag{LS1}
$$
For real $d,e$ write
$$
 f=H_i-H_j-d,\qquad g=H_j-H_k-e,\qquad
 F=L_i-L_j-d,\qquad G=R_j-R_k-e\,.
$$

**Theorem 2. Author proof, pending review.** Under (LS1) the following identities hold,
$$
 \Delta H_b=-K_b,\qquad \Delta f=K_j-K_i,\qquad
 \Delta g=K_k-K_j\,,
 \tag{LS2}
$$
$$
 \Delta(fg)=(K_j-K_i)G+(K_k-K_j)F
 -\int_{r_j}^{r_k}\int_{l_j}^{l_i}\lambda(x,y)\,dy\,dx\,.
 \tag{LS3}
$$
The last term, with its minus sign, is
$$
 \int_{l_j}^{l_i}\big[K(r_j,y)-K(r_k,y)\big]dy+
 \int_{r_j}^{r_k}\big[K(x,l_j)-K(x,l_i)\big]dx\,.
 \tag{LS4}
$$
For a single block set $G_0=R_i-R_j-d$. For any twice continuously differentiable function $\Phi$ with $\Phi,\Phi',\Phi''$ of at most polynomial growth,
$$
\begin{aligned}
 \Delta\Phi(f)
 &=K_j\Phi'(F)-K_i\Phi'(G_0)\\
 &\quad -\int_{r_i}^{r_j} K(x,l_i)\Phi''(M_i-R_j+x-d)\,dx\\
 &\quad -\int_{l_j}^{l_i} K(r_j,y)\Phi''(L_i-M_j-y-d)\,dy\,.
\end{aligned}
 \tag{LS5}
$$
The last two contributions are nonpositive for convex $\Phi$. In particular
$$
 \tfrac12\Delta(f^2)=K_jF-K_iG_0
 -\int_{r_i}^{r_j} K(x,l_i)\,dx
 -\int_{l_j}^{l_i} K(r_j,y)\,dy\,.
 \tag{LS6}
$$
The formulas also hold for first-hit scores in a finite rectangle with inaccessible terminal portions, under the precise conventions of Step 4.

The ordered inequalities in (LS1) are the tail exchange of [07, Step 1](../../main/results/07-variation/proof.md). The reference law and positivity of the third primitive are proved in [Theorem 1](ladder.md). The formulas below concern expectations at a single update with the other data fixed. In a telescoping application $d,e$ must be the same deterministic centerings in the two expectations. The local change in a covariance with changing means requires the corresponding correction to the product of the means.

## Proof

**Step 1. Integration along rays, proved.** For any of the functions $q$ used below,
$$
 \Delta q=\int_{\mathbb R^2}\lambda(x,y)\,\partial_x\partial_y q(dx,dy)\,.
 \tag{LS7}
$$
The mixed derivatives are signed measures of at most polynomial variation on growing squares. This follows directly from the piecewise affine formulas for $H_b$ and the product and composition formulas below. To justify (LS7), one can first multiply $q$ by a smooth cutoff equal to one on $[-D,D]^2$, supported in $[-2D,2D]^2$, with derivatives of order one and two bounded by $C/D$ and $C/D^2$, and then mollify. For smooth compactly supported tests (LS7) is the distribution-function identity. At fixed $D$ the mollified tests converge uniformly and their mixed derivatives converge against the continuous function $\lambda$ on the compact support, since convolution approximates that function uniformly there. As $D\to\infty$, all extra terms from the cutoff vanish by the exponential bounds on $\lambda$ and the two laws in [Theorem 1](ladder.md). Only polynomial growth is needed.

For each $b$ one has
$$
 H_b=M_b+(l_b-y)^++(r_b-x)^+
       -\int_0^\infty\mathbf1_{\{x<r_b-v,\ y<l_b-v\}}\,dv\,.
$$
Thus $\partial_x\partial_y H_b$ is minus the measure parametrized by $(r_b-v,l_b-v)$ with $v\geq0$, using Lebesgue measure in $v$. Formula (LD4) gives (LS2).

**Step 2. The product, proved.** Off the ties, let $P_b,Q_b,C_b$ be the indicators of the left, right and middle alternatives in $H_b$, respectively. Then $\partial_x H_b=-Q_b$ and $\partial_y H_b=-P_b$. The indicators $P_b$ are nonincreasing in the start and $Q_b$ are nondecreasing by (LS1). The absolutely continuous cross terms in the product rule for $\partial_x\partial_y(fg)$ are therefore
$$
 (Q_j-Q_i)(P_k-P_j)+(P_j-P_i)(Q_k-Q_j)
 =-P_i C_j Q_k\,.
$$
Indeed the first term vanishes since $Q_j P_j=0$. The second term is $-1$ exactly for a left, middle, right selection in that order. As $C_j=1$ requires $x\geq r_j$ and $y\geq l_j$, this selection occurs exactly on the rectangle $[r_j,r_k]\times[l_j,l_i]$ up to null boundaries.

The other terms are $g\,\partial_x\partial_y H_i+(f-g)\,\partial_x\partial_y H_j-f\,\partial_x\partial_y H_k$. These identities with continuous coefficients on the rays follow by the product rule on the affine pieces and the jumps of the first derivatives at their boundaries. On the ray of $i$, both $j,k$ can take their right alternatives, so $g=G$. On the ray of $j$ one has $f=F$ and $g=G$, and on that of $k$ one has $f=F$. For example on the ray of $j$, $l_i-y=l_i-l_j+v\geq v\geq r_i-r_j+v=r_i-x$, so the left alternative is available at $i$. The other comparisons use the same inequalities. Ties leave all these function values unchanged. Inserting the ray terms into (LS7) gives (LS3). Formula (LS4) follows by integrating the directional derivative of $K$ over the rectangle. Formally, mollify $K$ and $\lambda$, apply the ordinary rectangular identity and use uniform convergence on compact sets.

**Step 3. A single block, proved.** The mixed derivative of $\Phi(f)$ is $\Phi'(f)\,\partial_x\partial_y f+\Phi''(f)(\partial_x f)(\partial_y f)\,dx\,dy$ by the same piecewise rule. The first term yields $K_j\Phi'(F)-K_i\Phi'(G_0)$ because $f$ equals $G_0$ on the ray of $i$ and $F$ on the ray of $j$. The product of first derivatives equals $-1$ for $P_i Q_j=1$ and zero elsewhere. The region where it is $-1$ is given up to boundaries by
$$
 x\leq r_j,\qquad y\leq l_i,\qquad r_i-l_i\leq x-y\leq r_j-l_j\,.
$$
On that region $f=L_i-R_j+x-y-d$. For a fixed $x-y$ this value is constant. Integrating $\lambda$ in the direction $(1,1)$ up to the terminal point of the ray gives $K$ at that point. For $r_i-l_i\leq x-y\leq r_j-l_i$ the terminal points are $(x,l_i)$ with $r_i\leq x\leq r_j$. On the rest they are $(r_j,y)$ with $l_j\leq y\leq l_i$. Both ray parametrizations have absolute Jacobian one. This gives the two integrals in (LS5) and its stated special case.

**Step 4. Ordered paths with inaccessible portions, proved.** Consider a finite rectangular region bounded above and on the right by a down-right lattice path. For starts on the same row ordered from left to right, let every path to that boundary be stopped at its first hit, with the hit vertex omitted from its weight. Partition the boundary from left to right as an outer portion, a single vertex $z$, and the other outer portion. Take $z$ preceded by $z+e_2$ and followed by $z+e_1$. A maximum over an inaccessible portion is $-\infty$. All starts are assumed able to reach the boundary.

Every vertex in the left portion has first coordinate at most $z_1$ and second coordinate at least $z_2+1$. Every vertex in the right portion has first coordinate at least $z_1+1$ and second coordinate at most $z_2$. A start accessing both portions must therefore lie weakly southwest of $z$. From such a start any directed path to $z$ remains weakly southwest of $z$ and encounters no earlier boundary vertex. Thus a start unable to reach $z$ can use only one of the outer portions. This argument concerns the specified corner. For a different corner both its predecessors could be on the boundary.

For two starts in order and two terminal vertices in reverse order, paths making these connections must meet by planarity. Indeed, inspect the two vertical intervals visited in each common column. The first interval must be strictly above the second in the initial common column if disjoint, and this order persists since departure heights from one column are arrival heights in the next. At the left terminal column the second interval reaches the left terminal height, which is at least the right terminal height. Exchanging the tails of intersecting paths at a common point preserves the first-hit condition and the total reward. This proves the inequalities (LS1) for finite thresholds. It also proves that access to the left portion is an initial interval of the starts. Otherwise take a path from the earlier start to the center or right and a path from the later start to the left. The exchanged paths give access from the earlier start to the left. Likewise access to the right portion is a final interval.

At a left-only start put $(r_b,l_b)=(-\infty,+\infty)$ and at a right-only start put $(r_b,l_b)=(+\infty,-\infty)$. With finite $M_b$ give an absent left or right coefficient threshold $-\infty$ in its own coordinate. The ordered inequalities persist. Take $K_b=0$ at every infinite threshold, and evaluate $K$ on lines with an infinite coordinate as zero. Ignore any coefficient multiplied by a vanishing $K_b$. In (LS5) the first integral is zero when $l_i$ is infinite, and the second is zero when $r_j$ is infinite. If a coefficient needed in an integral is absent, the corresponding integral is empty or is supported on such a line.

These conventions follow by an ordered approximation. At finite $M_b$ replace missing left or right thresholds by $-D$ and keep the relation to $M_b$. At a left-only start keep $L_b$ fixed, set $(r_b,l_b)=(-D,D)$ and use $M_b=L_b-D$. At a right-only start keep $R_b$ fixed, set $(r_b,l_b)=(D,-D)$ and use $M_b=R_b-D$. For large $D$ this preserves the order. The scores converge pointwise and have a common bound $C+|x|+|y|$ with $C$ depending on the original finite data. A ray term at an infinite threshold tends to zero by the exponential decay or the support of $K$, even with polynomial factors. The line integrals in (LS5) converge by the same bounds. For instance a finite $l_i$ with missing $R_j$ forces $r_j=r_i=-\infty$, so that the first integral vanishes. This proves the extension.

## What remains

A nonnegative kernel in (LS2) does not force a sign in (LS3). The latter includes two products with the outer scores and a rectangle integral of a signed derivative. The target [05, (B4)](../../main/results/05-slab/proof.md) would require a bound on the sum of the signed corrections, with the same deterministic centerings throughout the sum, and a justified limiting identification with the fixed direction.
