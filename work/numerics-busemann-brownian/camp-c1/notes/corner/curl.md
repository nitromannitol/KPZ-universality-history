# A common conditioning for the strictly supported directions

Use the common independent uniforms $U_x$ of [the integer coupling, Proposition 3](../idle/stabilization.md). For any countable set of strictly supported directions $t\in(0,1)$ let $Z_t$ and $\widetilde B_t$ have the meanings there. On the up-right edges $e=(x,y)$ write
$$
 c_e=\mathbf1_{\{U_x<U_y\}},\qquad
 a_e=\{U_x-U_y\}=U_x-U_y+c_e,\qquad
 K^t_e=\lfloor \widetilde B_t(x,y)\rfloor .
$$
Define the curl of an edge field to be its signed sum on the counterclockwise boundary of a unit square, with a minus sign on a traversal against the edge orientation. For each square with lower left corner $x$ put
$$
 s_x=(\operatorname{curl} c)_x=(\operatorname{curl} a)_x,\qquad
 \mathcal S=\sigma(s_x:x\in\mathbb Z^2).
$$
In particular $s$ is a field in $\{-1,0,1\}$, since each $a_e$ is in $(0,1)$ almost surely and the curl is integer. Its values in two sets of squares with disjoint vertex sets are independent. The following statements are author claims.

**Proposition 1.** For every such $t$, modulo null sets,
$$
 \sigma(K^t_e:e\text{ an up-right edge})=\mathcal S.
 \tag{CR1}
$$
There is a common real cocycle $R$ such that simultaneously
$$
 \widetilde B_t(x,y)=
   \mathbb E[\widetilde B_t(x,y)\mid\mathcal S]+R(x,y).
 \tag{CR2}
$$
For every zero-sum finitely supported contrast, $\sum_x c'_x R(x,0)$ satisfies the variance and tail bounds for the residual in [Theorem 1 of floors.md](floors.md). The ordinary edge floors $K^t$ here concern the **real** cocycles. They are not the integer cocycles $Z_t$.

Proof. From (IS2),
$$
 K^t_e=Z_t(x,y)-c_e,\qquad \widetilde B_t(x,y)=K^t_e+a_e .
$$
Thus $s=-\operatorname{curl}K^t$, proving one inclusion. In a finite rectangle fix the curls of $c$. Any other edge field with these curls differs from $c$ by a vertex gradient, by path independence on a rectangular grid. For example a representative is constructed on a spanning tree with zero values there and then by the elementary square equations, or by setting all vertical edges and the bottom row of horizontal edges to zero and solving the horizontal values row by row. If a vertex gradient is added to all costs, the change of a maximum path cost from $x$ to a given target $v$ is exactly the corresponding difference of potentials. Thus the difference between the maximum costs from $x$ and $y$ to $v$, minus $c_e$, depends only on the curls within any rectangle containing the paths. It is computed by that fixed finite representative. Taking a deterministic sequence of targets in direction $t$ and applying (IS1) proves the reverse inclusion. The edge residual in (CR2) is therefore $a_e-\mathbb E[a_e\mid\mathcal S]$, independent of which $t$ was used. Additivity gives the result on all pairs. The bounds follow by (FL1) and (FL2) for the observation of integer edge floors alone.

## Conditional association

**Theorem 2.** For each reference vertex $o$, the conditional law given $\mathcal S$ of the heights $R(x,o)$ is associated on all finite sets of sites. In particular, simultaneously for all $x,y,o$,
$$
 \mathbb E[R(x,o)R(o,y)\mid\mathcal S]\le0.
 \tag{CR3}
$$

Proof. Take a finite square box containing $o$ and the test vertices. First condition on the curls in the box only. For each choice of these curls fix any representative $b$ with the given curls on the box edges. For instance use the row-by-row construction in Proposition 1. There exist unique heights $h_x$ with $h_o=0$ and
$$
 a_e=b_e+h_x-h_y\qquad(e=(x,y)).
$$
The conditional law of the other heights is uniform on
$$
 0\le b_e+h_x-h_y\le1\qquad(e\text{ in the box}).
 \tag{CR4}
$$
Indeed on a fixed spanning tree of the box the $a_e$ are independent uniforms by exposing the independent phases from the root outward. All other $a_e$ are fixed by them modulo one. The change from tree values to the $h_x$ has absolute determinant one by triangular order. Given the tree values, the formula with $b$ on every edge gives values congruent modulo one to the actual ones, because all the curls of $b$ are integers. Therefore the event of the specified curls is exactly the restriction to (CR4), up to the null endpoints of the unit intervals. This proves the claim for each positive-probability choice.

Every interval constraint on a difference in (CR4) is closed under coordinatewise minimum and maximum. The uniform density is consequently log-supermodular. The argument for increasing tests in [Theorem 3 of ceilings.md](ceilings.md) gives association. For each tested $x$ let $A_x$ be the signed sum of $a_e$ along a fixed finite lattice path from $x$ to $o$ in the box. This is $h_x$ plus a known constant given the curls. As the boxes increase with these paths fixed, the conditional expectation of a bounded increasing test of the $A_x$ and of any product of two such tests converges by martingale convergence to the conditional expectation given $\mathcal S$. Thus the association inequality passes to the full conditioning.

For precision concerning the conditional law, take countably many tests of finite sets by bounded increasing continuous functions, dense in the uniform norm on the bounded range of the corresponding $A_x$. The inequalities then hold simultaneously for all such continuous tests on every finite set outside one null set. They imply the inequalities for increasing Borel sets by inner regularity, taking the upward closure of compact subsets and using continuous increasing approximations to the indicators of those closed upward sets. For example use the positive part of one minus a large multiple of the distance to the closed upward set on the bounding box, which is increasing because the distance is nonincreasing. Integration of level sets then gives the bounded increasing test formulation. Finally replacing $A_x$ by $A_x-\mathbb E[A_x\mid\mathcal S]=R(x,o)$ is a translation under the conditional law. This proves the assertion. Since each $R(x,o)$ is bounded by the length of the chosen path, applying association to the two individual coordinates and reversing one sign proves (CR3).

## Adjacent blocks

Define
$$
 r(n)=\mathbb E R(0,ne_1)^2,\qquad
 b(m,n)=\tfrac12(r(m)+r(n)-r(m+n)).
$$
Stationarity and (CR3) give
$$
 b(m,n)=-\mathbb E[R(-me_1,0)R(0,ne_1)]\ge0 .
 \tag{CR5}
$$
By (FL1), (FL8) and Cauchy–Schwarz,
$$
 c\log(2+n)\le r(n)\le C\log(2+n),\qquad
 0\le b(m,n)\le C\sqrt{\log(2+m)\log(2+n)}
 \quad(m,n\ge1).
$$
Moreover a positive proportion of the dyadic exponents $j$ satisfy $b(2^j,2^j)\ge c' j$ for a constant $c'>0$. Indeed summing $r(2^j)-r(2^{j+1})/2$ for $1\le j\le J$ gives at least $c''J^2$ for large $J$ by the two bounds on $r$. The linear upper bound on each summand then implies the assertion, in the sense of positive lower density among these exponents.

For $L_t=\mathbb E[\widetilde B_t(-me_1,0)\mid\mathcal S]$ and $D_u=\mathbb E[\widetilde B_u(0,ne_1)\mid\mathcal S]$, the common error in (CR2) gives
$$
 \operatorname{Cov}(L_t,D_u)
   =\operatorname{Cov}(\widetilde B_t(-me_1,0),\widetilde B_u(0,ne_1))+b(m,n).
 \tag{CR6}
$$
For fixed $t<u$ the right side is $b(m,n)+O_{t,u}(1)$ by [(IM2)](../idle/mixed.md). Thus in this coupling the covariance of the predictors is bounded below uniformly for these two different directions, and grows at least logarithmically along the dyadic subsequence just obtained. This statement does not concern a common real-weight coupling.

For $t=u=t_*$ the estimate (DC1) at some exponent below $1/4$ is equivalent to the corresponding estimate for $\operatorname{Cov}(L_t,D_t)$ by (CR6), allowing the exponent to be positive to absorb a logarithm. The first gap is still a bound on that same-direction predictor covariance. The source $s$ is local in the independent phases, while solving for $K^t$ from it in Proposition 1 uses targets at arbitrarily large distances.

## The local source and the monotone recursion

The following facts concern the possible use of (CR1) for a covariance inequality. Write $P_x^t=K^t_{x,1}$ and $N_x^t=K^t_{x,2}$, with second subscript the step direction. Set $D^t_x=P_x^t-N_x^t$.

**Proposition 3.** Proved. The integer currents satisfy
$$
 D^t_x=(D^t_{x+e_2})^+-(D^t_{x+e_1})^- -s_x,
 \quad P_x^t=(D^t_x)^+,\quad N_x^t=(D^t_x)^- .
 \tag{CR7}
$$
Every horizontal block sum of $P^t$ is the almost sure limit of finite functions of $s$ that are nonincreasing in each source coordinate. Each finite function changes by at most one under a unit change in any one source coordinate, even with the others fixed to arbitrary integer values.

Proof. At least one of the outgoing ordinary floors is zero, since the minimum of the real increments is in $[0,1)$ almost surely. Combine this with $\operatorname{curl}K^t=-s$ to obtain (CR7). At a finite terminal $v$, form the maximum path scores with costs $c$. Subtracting $c$ from the two corresponding outgoing gradients again gives nonnegative integers with minimum zero at a site with both steps available. On the two straight sides through $v$ there is only one available step, so the excess over its cost is zero. Hence the finite calculation is exactly the recursion (CR7) in the rectangle with $P$ on its upper side and $N$ on its right side set to zero. Its coordinate monotonicity follows by backward induction. A unit change gives a unit change of $D$ at its own vertex. At every affected vertex, since $D$ is integer, exactly one of the positive and negative parts changes, and that by one. The change thus travels to just one of the two predecessors before leaving the rectangle. A changed $P$ contributes at most once to any horizontal row, because it causes the travel to the strictly lower row. This proves the bound. Take a target sequence as in (IS1) to obtain convergence.

**Proposition 4.** Proved. The local field $s$ has mean zero and covariance
$$
 \mathbb E[s_xs_y]=\tfrac1{12}
 \big(4\mathbf1_{\{x=y\}}-\mathbf1_{\{\|x-y\|_1=1\}}\big).
 \tag{CR8}
$$
On any antidiagonal its values are independent. On the four squares immediately north, east, south and west of a fixed square, denoting their values in this order by $S_1,\ldots,S_4$, every proper subcollection is independent and
$$
 \mathbb E[S_1 S_2 S_3 S_4]=1/720 .
 \tag{CR9}
$$
Even on a single checkerboard class this field is neither positively associated nor negatively associated.

Proof. Each curl is the signed sum of four centered fractional errors from Step 1 of floors.md. Their pairwise independence proves (CR8). Squares adjacent along an antidiagonal meet in a single vertex. The law of one curl given the phase at a single vertex does not depend on that phase, by rotation invariance of the other three phases. Removing the first square from any finite chain and using this observation proves the antidiagonal assertion. The same reasoning applies to a proper subset of the four squares in (CR9), whose intersection graph has no cycle.

In the product of the four curls, use the centered fractional error on each oriented edge. It has conditional mean zero given either endpoint phase. Any chosen edge meeting a vertex belonging to no other square therefore gives zero. Each of the four squares must use its one edge in common with the central square. The four signs relative to a traversal of the central square are all negative, so the remaining expectation is the cyclic product of $g(u-v)=\{u-v\}-1/2$ around four independent phases. It equals
$$
 \int_0^1\left(\tfrac12(v^2-v+1/6)\right)^2\,dv=1/720 .
$$
Indeed integrating at opposite phase vertices gives two factors of the circular convolution $g*g$, which on $[0,1]$ equals $-(v^2-v+1/6)/2$ by splitting the integral at $v$. For either sign the function
$$
 S_2+S_3+S_4\ \pm\ S_2S_3S_4
$$
is coordinatewise nondecreasing on $[-1,1]^3$. Its covariance with $S_1$ has that sign and magnitude $1/720$, proving both failures of association.

**Proposition 5.** Proved. Fix a vertical column with coordinate $i$, and condition on all phases in columns $i+1$ and farther east. Put $d_j=a_{(i+1,j),2}$. The conditional law of the sources with lower left corners $(i,j)$ is
$$
 s_{(i,j)}=\lfloor d_j+v_j-v_{j+1}\rfloor,
 \qquad (v_j)_j\text{ i.i.d. uniform on }[0,1).
 \tag{CR10}
$$
These source variables are negatively associated conditionally on the east phases. Their conditional means are $d_j-1/2$, their conditional variances are $1/4$, and the conditional covariance of neighbors is $-1/12$. Variables two or more sites apart in the column are conditionally independent.

Proof. Take $v_j=a_{(i,j),1}$. These are fresh independent uniforms, and the remaining vertical edge has fractional value $\{d_j+v_j-v_{j+1}\}$. This proves (CR10). For disjoint finite sets of tested indices, two nondecreasing functions of the respective source vectors can share a variable $v_l$ only when one tests $l$ and the other $l-1$. Their dependences on each shared variable are then of opposite monotonicity. Integrate out the unshared variables first, which are disjoint between the two functions. For the shared independent variables reverse the sign of a variable if necessary to make the first function increasing. The second is then decreasing. The product inequality by one-coordinate conditioning proves the assertion.

For a fixed $d=d_j$, the probabilities of values $-1,1$ are $(1-d)^2/2,d^2/2$, respectively, by integration on the unit square. This gives the stated mean and variance. Given $v_{j+1}=v$, the conditional expectations of the neighboring variables become $d_j-v$ and $d_{j+1}+v-1$, respectively. They are independent given that variable and the east phases, giving the covariance. The last assertion follows from disjoint arguments.

The conditional sign of Proposition 5 is within a fresh column. Even within it, the two responses of distant horizontal blocks can use overlapping source coordinates, since (CR7) routes according to the sign of $D$. No unconditional covariance lower bound for the blocks follows from this sign.
