# A coupling in direction with integer differences

Let $U=(U_x)_{x\in\mathbb Z^2}$ be i.i.d. uniform on $[0,1)$. Set $c_{xy}=\mathbf1_{\{U_x<U_y\}}$ for an up-right edge. For each comparable pair $x\leq z$ let $G(x,z)$ be the maximum sum of the $c$ costs on a directed path from $x$ to $z$. Let $g$ be the ordinary uniform vertex LPP shape, $f(t)=g(t,1-t)$ and $\mu(t)=\nabla g(t,1-t)$ on $(0,1)$. As in [01](../../results/01-moments/proof.md), existence of this derivative uses [Janjigian, Rassoul-Agha and Seppäläinen, v1, Theorem 2.1](../../sources/2611.33433v1.pdf). Call a deterministic $t\in(0,1)$ strictly supported if
$$
 f(u)<f(t)+f'(t)(u-t)\quad\text{for all }u\in[0,1]\setminus\{t\}\,.
$$
The direction $t_*$ of [01, (M2)](../../results/01-moments/proof.md) satisfies this condition.

**Proposition 3.** Proved at author level. For each strictly supported $t$, almost surely for every ordered pair $x,y$ there exist a random $\epsilon>0$, a random $R<\infty$ and an integer $Z_t(x,y)$ such that
$$
 G(x,z)-G(y,z)=Z_t(x,y)
 \quad\text{if }z\geq x,y,\quad z_1+z_2\geq R,\quad
 \left|\frac{z_1}{z_1+z_2}-t\right|<\epsilon\,.
 \tag{IS1}
$$
The cocycle $Z_t$ can be chosen as a measurable function of $U$. Its value on each outgoing edge is a function of labels in the quadrant of its initial vertex. The cocycle
$$
 \widetilde B_t(x,y)=Z_t(x,y)+U_x-U_y\tag{IS2}
$$
has the law of the ordinary Busemann field for uniform weights at $t$. In particular $W_x^t=\min_{j=1,2}\widetilde B_t(x,x+e_j)$ are i.i.d. uniform for each fixed $t$. For any countable collection of such labels the horizontal increments of $Z_t$ and $\widetilde B_t$ are nonincreasing in $t$, and the vertical ones are nondecreasing.

The difference between two fields in (IS2) is integer on every edge. The weights $W^t$ in the coupling can differ with $t$. This is a coupling of the same one-direction laws used in [06](../../results/06-idle/proof.md), with a common label field for the integer path problem. It differs from coupling directions in a common field of real vertex weights.

## Proof of Proposition 3

**Step 1. Shape and margins, proved.** At a fixed terminal $z$, the heights $G(x,z)+U_x-U_z$ jointly over $x\leq z$ have the law of ordinary passage values to $z$ omitting the last vertex. In fact the least lift of $U_x$ above the larger successor height gives [the integer recursion (IP2)](labels.md), and the resulting real weights are independent uniforms by descending antidiagonal order. The argument can be applied on any finite union of rectangles to $z$. Consequently for each fixed $x$,
$$
 \sup_{z\geq x,\ |z-x|_1=n}|G(x,z)-g(z-x)|/n\longrightarrow 0
 \quad\text{almost surely.}
 \tag{IS3}
$$
Indeed the error from $U_x-U_z$ is at most one and [01, (M3)](../../results/01-moments/proof.md) gives summable probabilities after a union over $n+1$ terminals for each fixed positive relative threshold. Also $U_z$ is independent of all these real passage values, by the same conditional construction. In particular the integer differences at a distant deterministic terminal in any strictly supported direction $r$ converge in law to
$$
 \lfloor B_r(x,0)+\Theta\rfloor-\lfloor B_r(y,0)+\Theta\rfloor\,,
 \tag{IS4}
$$
where $B_r$ denotes the ordinary real cocycle, and $\Theta$ is an independent uniform phase. To see this, replace the uniform in rounding by the fractional part of the reference passage value from zero plus $U_z$. This is still independent of all the real differences. The ordinary point-to-point limits used here follow from differentiability and strict support by [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf), as in [01, Corollary 2](../../results/01-moments/proof.md). Eventual comparability with zero holds.

**Step 2. Calibration, proved.** In the joint realization in (IS4) let $h_x=B_t(x,0)+\Theta$, $U_x=\{h_x\}$ and $\ell_x=\lfloor h_x\rfloor$. These labels $U$ have the specified product law. On every finite set, choose a common reference point $z$ on a strictly later antidiagonal. Replace $\Theta$ by $\{\Theta+B_t(z,0)\}$ and use heights relative to $z$. This phase is uniform independently of the real field. Successor differences relative to $z$ use only the weights on later antidiagonals by the ordinary point-to-point limit. The independent fresh uniform translation at each site therefore gives the product law by descending antidiagonal order. Recovery gives (IP2) at every vertex. Infinite paths along edges attaining that maximum exist, and for each prefix from $x$ to $z$ on such a path, $G(x,z)=\ell_x-\ell_z$ by domination and equality.

All these paths have direction $t$ almost surely. Indeed, for each fixed $x$,
$$
 \sup_{z\geq x,\ |z-x|_1=n}|B_t(x,z)-\mu(t)\cdot(z-x)|/n\longrightarrow0
 \quad\text{almost surely.}
$$
For each nonzero nonnegative integer vector this follows on its ray from the ergodic theorem applied to the product shift and integrability of the real increment. Uniformity follows by monotonicity in both endpoint coordinates, since the real edge costs are nonnegative. Explicitly, for a fixed integer $M\geq1$, bound each coordinate of $z-x$ below by $\lfloor n/M\rfloor\lfloor M(z_j-x_j)/n\rfloor$ and above by $\lceil n/M\rceil\lceil M(z_j-x_j)/n\rceil$. This uses finitely many integer rays, and costs $O(|\mu(t)|/M)$ in normalized error as $n\to\infty$. Letting $M$ increase gives the assertion. Combine this with the bounded rounding error, (IS3), and strict support. In particular all calibrated prefixes are eventually within any fixed angular aperture around $t$.

**Step 3. Recovering the cocycle on the labels, proved.** Consider first $y=x+e_1$. On each common terminal antidiagonal the difference $D(z)=G(x,z)-G(y,z)$ is nonincreasing in the first coordinate of $z$. This follows from the path exchange of [the proof of (IP4)](labels.md). The corresponding vertical difference is nondecreasing by reflection. Strictly supported directions can be chosen arbitrarily close to $t$ on either side. Indeed $f'$ is continuous and nonincreasing, with $f'(a)>f'(t)>f'(b)$ for each $a<t<b$ by strict support. Pick intermediate derivative values avoiding the at most countably many values on nonempty intervals of constancy. A point with such a derivative has strict support.

Fix such $a<t<b$ and on each sufficiently late level $n$ take $z_n(u)=(\lfloor nu\rfloor,n-\lfloor nu\rfloor)$ for $u=a,t,b$. Both $D(z_n(t))$ and $\ell_x-\ell_y$ lie between $D(z_n(b))$ and $D(z_n(a))$ almost surely eventually. For the second assertion, a calibrated path from $x$ gives $\ell_x-\ell_y\leq D(z)$ at its visit to that level, since $G(y,z)\leq\ell_y-\ell_z$. A calibrated path from $y$ gives the opposite bound at its visit. Both visits are eventually between the two outer terminals by Step 2. Monotonicity in $z$ proves the two-sided bound.

For integers $k\geq1$ let $q_k(w)=\min(w,k)$ for $w\geq0$. The nonnegative integer endpoints of the sandwich can differ only if $D(z_n(a))\geq k$ or the clipped difference $q_k(D(z_n(a)))-q_k(D(z_n(b)))$ is at least one. By Step 1 the limiting upper bound on the disagreement probability is at most the first tail in (IS4) at $a$ plus the difference of its two clipped means at $a,b$. The tail is taken at threshold $k-1/2$ to avoid boundary atoms. Let $k$ increase. By integrability the upper bound becomes $\mu_1(a)-\mu_1(b)$, since independent uniform rounding preserves means. Letting $a,b\to t$ proves convergence of $D(z_n(t))$ in probability to $\ell_x-\ell_y$. Reflection gives the vertical assertion.

A subsequence therefore converges almost surely in this coupling, so $\ell_x-\ell_y$ on each edge equals a measurable function of labels in the stated quadrant. These functions satisfy the cocycle identities and (IS2) because the original coupled field does. Use additivity for general pairs. For any fixed countable collection of directions all these laws and identities hold on the same label space, and monotonicity follows by convergence in probability of the ordered finite differences. In particular this construction gives a stationary version using translated local coordinate systems, since convergence in probability for any deterministic sequence in the indicated direction follows from the same sandwich.

**Step 4. Exact stabilization, proved.** Choose sequences $a_j\uparrow t$ and $b_j\downarrow t$ of strictly supported directions. Apply the preceding construction simultaneously on these countably many labels and $t$. The calibrated paths for each $Z_{a_j},Z_{b_j}$ exist and have their stated directions by Step 2 and equality in law. For the horizontal edge in Step 3 the nonnegative integer gap between $Z_{a_j}(x,y)$ and $Z_{b_j}(x,y)$ decreases in $j$ and its expectation tends to zero by continuity of $\mu_1$. Hence it vanishes eventually almost surely. Fix a successful $j$. At every sufficiently large level, throughout the angular interval
$$
 [(a_j+t)/2,(b_j+t)/2]
$$
the finite difference $D(z)$ lies between these two limiting values. Indeed use the calibrated path from $y$ at direction $a_j$ to get $D(z)\leq Z_{a_j}(x,y)$ to the right of its visit, and the calibrated path from $x$ at direction $b_j$ for the lower bound to the left of its visit. This proves (IS1) for the horizontal edge. Reflection and summing along a fixed finite lattice path give (IS1) for all ordered pairs.

## What remains

The angular interval and stabilization level in (IS1) are random. Their joint tail has not been bounded here. A fixed positive deterministic separation of directions can use distinct cones, but this alone gives no estimate for the covariance at the same direction.
