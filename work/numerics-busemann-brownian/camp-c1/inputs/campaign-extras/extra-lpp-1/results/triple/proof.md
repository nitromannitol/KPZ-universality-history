# Three paths, a finite mean and the negative overlap of adjacent increments

Use independent uniform vertex weights on $[0,1]$ on $\mathbb Z^2$. The passage value $L(x,y)$ omits the terminal weight. Write $g$ for the shape, $f(t)=g(t,1-t)$ and $t_*$ for the smallest maximizer of $f(t)+(t-1/2)^2$ on $[0,1]$. Let $B$ be the point-to-point Busemann limit in direction $(t_*,1-t_*)$. A **recovering path** follows an edge whose increment equals the current weight at every step. For a vertex $x$ let $|x|=x_1+x_2$ denote its level, which can be negative. Put $v(l,j)=(j,l-j)$. Write $P_l^x$ for the vertex visited by the recovering path from $x$ at level $l\geq |x|$.

A fixed target can be reached by paths from an interval of starts on a lower level. We call this interval its **basin** on that level. Let
$$
 W_s=\#\{j\in\mathbb Z:P^{v(-s,j)}_0=0\},\qquad s\geq0\,.
$$
For integers $m,n\geq1$ let $\tau(m,n)$ be the first absolute level at which the path from the origin has met at least one of the paths from $-me_1$ and $ne_1$. The pair with $ne_1$ can only meet from level $n$ on. All derivatives below are taken for the single-coordinate Lipschitz versions furnished by the finite maxima in (TR5). Let $\mu=\mathbb E B(0,e_1)$ and set
$$
 X=B(-me_1,0)-m\mu,\qquad Y=B(0,ne_1)-n\mu\,.
$$

**Theorem 1. Author proof under the recorded inputs.** For each $0\leq a<1/4$ there is a finite $C_a$, depending only on $a$, the law and direction, such that for every integer $k\geq1$,
$$
 \sum_{s\geq0}(1+s)^a\mathbb P(1\leq W_s\leq k)
 \leq C_a\exp(C_a k)\,.
 \tag{TR1}
$$
For every $m,n\geq1$,
$$
 \mathbb E[\tau(m,n)^{1+a}]\leq C_a\exp(C_a(m+n))\,.
 \tag{TR2}
$$
The same bound holds for the first meeting time from $v(0,-m),0,v(0,n)$ on one level. Almost surely,
$$
 \sum_{z\in\mathbb Z^2}\partial_{\omega_z}X\,\partial_{\omega_z}Y
 =-\tau(m,n)\,.
 \tag{TR3}
$$
Let $r_z=\operatorname{Cov}(X,Y\mid \sigma(\omega_u:u\ne z))$ and $b^-=\max(0,-b)$. Then
$$
 \sum_z\mathbb E r_z^-\leq \tfrac14\mathbb E\tau(m,n)<\infty\,.
 \tag{TR4}
$$

The existence and moment inputs are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), including (M3), (M4) and the use of [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1) for differentiability. The only rate on two paths is the recorded R31, Theorem 3 (CE16), as used in [07, Theorem 1, Step 2](../../main/results/07-variation/proof.md). This uses the [registry](../../inputs/RESULTS.md), [I2, claims 1 and 4](../../inputs/checks/2026-12-06-coalescence-exit-part-2-referee.md) and [delta check, claim 4](../../inputs/checks/2026-12-06-coalescence-exit-delta-check.md). The underlying full R31 report is absent from this snapshot. Only the summation in Step 5 uses its rate. The ordered-path comparison is as in [07, (O7)](../../main/results/07-variation/proof.md), and Step 2 below uses a version of the fixed-cone argument in [the corner note, (DC12)–(DC16)](../../main/notes/corner/REPORT.md).

[Krishnan, Rassoul-Agha and Seppäläinen, Theorem 1.1](https://arxiv.org/pdf/2610.27433) treats the triple $0,-e_1,-e_2$. Their Theorem 1.2 allows arbitrary equal antidiagonal gaps in a graph with additional antidiagonal steps. Neither statement supplies (TR1)–(TR2) here. We use a high-weight path with one turn in the fresh levels behind the basin. One exterior endpoint can compete with the whole basin up to a loss at most the basin width. The turn pays this loss for every start away from the axes, with probability at least exponential in minus the width. Thus occupation of small widths can be charged to extinction over a slightly longer interval. Starts too close to an axis contribute a summable error.

## Proof of Theorem 1

**Step 1. Paths and the density of nonempty basins. Proved.** By additivity and recovery, for $b$ on any level strictly above $x$,
$$
 B(x,b)=\max_{u\geq x,\ |u|=|b|}\{L(x,u)+B(u,b)\}\,.
 \tag{TR5}
$$
Here $\geq$ between vertices denotes coordinatewise order. By the point-to-point limit all the boundary differences on a fixed level are measurable in weights on that level and above. A tie between successors of a vertex would require equality of their Busemann heights relative to a common higher target $b$. Each height is its own weight plus a maximum measurable in strictly higher levels. Conditional on these levels the two weights are independent continuous uniforms. Thus all paths are unique on a common event of probability one, and paths agree from any common vertex onward. The maps $j\mapsto (P_{l+s}^{v(l,j)})_1$ are nondecreasing by planarity. This gives the basin intervals.

Let $p_s=\mathbb P(W_s>0)$. The number of columns mapping to zero whose immediate left neighbor maps strictly to its left is exactly $\mathbf 1_{\{W_s>0\}}$. Indeed the basin is a finite interval in $[-s,0]$. Taking expectations, translating each possible leftmost column to column zero and summing the disjoint possible exit columns gives
$$
 p_s=\mathbb P(P_s^{v(0,-1)}\ne P_s^0)\,.
 \tag{TR6}
$$
In particular $p_0=1$, the sequence is nonincreasing and, by R31 (CE16) for this precise pair at the fixed differentiability direction,
$$
 p_s\leq C(1+s)^{-1/4}\log(2+s)\,.
 \tag{TR7}
$$
In the same environment $\{W_{s+u}>0\}\subseteq\{W_s>0\}$ for all $u\geq0$, since a path from the lower level must first join a path starting on the intermediate level.

**Step 2. Excluding nearly axial starts. Proved.** There exists $0<\epsilon<1/8$ such that for every $A>0$ and $l\geq1$,
$$
 \mathbb P\left(\min\{(P_l^0)_1,(P_l^0)_2\}\leq 2\epsilon l\right)
 \leq C_A l^{-A}\,.
 \tag{TR8}
$$
We include the argument to specify the required uniformity. For the first coordinate use [01, (M4)](../../main/results/01-moments/proof.md) on vertical sums, with its fixed $\eta>0$. By continuity at zero choose $0<\delta<1/4$ so that $\sup_{p\in[0,\delta]}f(p)\leq1/2+\eta/2$ and $(1/2+\eta)/(1-\delta)<1/2+2\eta$. Except on an event of probability $C\exp(-c l)$, (M3) bounds all passage values to such endpoints by $l(1/2+\eta)$. A recovering path ending there gives
$$
 B(0,\lfloor (1-\delta)l\rfloor e_2)\leq B(0,P_l^0)=L(0,P_l^0)
$$
by nonnegativity of increments. The strict choice of $\delta$ and (M4) imply
$$
 \mathbb P((P_l^0)_1\leq\delta l)\leq C l^{-1/3}\sqrt{\log(2l)}\,.
 \tag{TR9}
$$

Choose $0<u<v<\delta$ with $f'(u)>f'(v)$. This is possible by the square-root expansion at zero from [01, Step 2](../../main/results/01-moments/proof.md) and differentiability throughout the interior. Take $2\epsilon<u$. For every integer $M\geq1$ there are $u<s_1<\cdots<s_M<v$ and a common $\kappa>0$ with
$$
 \Delta_s(p)=f(s)+f'(s)(p-s)-f(p)\geq\kappa(p-s)^2
 \quad (0\leq p\leq1,\ s=s_i)\,.
$$
Indeed choose $0<2\kappa<f'(u)-f'(v)$. For every $\lambda\in(f'(v)+2\kappa,f'(u))$ the function $f(s)+\kappa s^2-\lambda s$ has its maxima in $(u,v)$ by the derivative signs outside, and distinct $\lambda$ have disjoint sets of maxima. Differentiating at a maximum gives the bound.

Put $J=\lceil3(A+2)\log_2 l\rceil$ and $l_j=2^j l$ for $j=0,\ldots,J$. Write $x_j=(P_{l_j}^0)_1/l_j$. The concentration and bias bounds (M3) give simultaneously for $j<J$,
$$
 D(x_j,x_{j+1}):=2f(x_{j+1})-f(x_j)-f(2x_{j+1}-x_j)\leq l^{-1/4}
 \tag{TR10}
$$
outside probability $C\exp(-c\sqrt l)$. In fact the three passages between the origin, a point at level $l_j$ and a comparable point at level $2l_j$ are each within $l_j^{3/4}/4$ of their shapes, by a union bound over $O(l_j^2)$ choices and all $j$. Use additivity of the passage values on the path and divide by $l_j$.

For fixed $p$ the function $D(p,q)$ is nondecreasing in $q\geq p$ in its domain, by concavity of $f$. If $p<s$ and $q\geq s-(s-p)/4$, then at $q'=s-(s-p)/4$ convexity gives $\Delta_s(q')\leq\Delta_s(p)/4$. Hence
$$
 D(p,q)\geq D(p,q')=\Delta_s(p)+\Delta_s(2q'-p)-2\Delta_s(q')
 \geq \kappa(s-p)^2/2\,.
$$
For large $l$ this contradicts (TR10) whenever $s-p\geq l^{-1/16}$. Thus on that event, while below $s$ at distance at least $l^{-1/16}$ the distance cannot decrease by more than a factor of four in one step.

Take $M>64(3(A+2)+1)$ and a fixed $b>0$ smaller than every gap in $2\epsilon,s_1,\ldots,s_M$. If $x_0\leq2\epsilon$ and $x_J\geq s_M$, each first visit to $[s_i-b,\infty)$ still lies below $s_i$ at distance greater than $b/4$. The first crossing of $s_i$ must take at least $(\log_2 l)/64$ further steps for large $l$. These ranges of steps are disjoint for different $i$, contradicting the size of $J$. Thus $x_J<s_M<\delta$. The bound (TR9) at $l_J$ now costs at most $C_A l^{-A}$. Repeat with the other coordinate, taking the smaller choice of $\epsilon$. Enlarging the constant covers bounded $l$. The choice of $\epsilon$ precedes that of $A$.

**Step 3. A deterministic bound on a local maximum. Proved.** On a given level write $h_j=B(v(l,j),b)$ for a common reference vertex $b$. Let $[i,i+w-1]$ be an interval with $1\leq w\leq k$. Then
$$
 \max_{i\leq j<i+w}h_j\leq k+\max(h_{i-1},h_{i+w})\,.
 \tag{TR11}
$$
To see this, follow the recovering path from one of the $w$ sites for $k$ steps. Its column lies in $[i,i+w-1+k]$. From the two exterior sites the reachable column intervals after $k$ steps are $[i-1,i-1+k]$ and $[i+w,i+w+k]$. Their union contains every such integer column because $w\leq k$. The path rewards are between zero and $k$. Comparing at a common endpoint by (TR5) or by additivity and domination proves (TR11).

**Step 4. A high turn in the fresh slab. Proved.** For every integer $k\geq1$ and every integer $T\geq D(k+1)$, with $D=D(\epsilon)$ sufficiently large, the following event has probability at least $c\exp(-Ck)$. Simultaneously for $1\leq j\leq k$, let $q_j=(j,-j)$ and take every $x$ at level $-T$ for which both components of $q_j-x$ are at least $2\epsilon T$. Then $x\leq0$ and
$$
 L(x,0)> L(x,q_j)+k\,.
 \tag{TR12}
$$
The event uses only weights on levels $-T,\ldots,-1$. Interchanging the two axes gives the statement when the other exterior site is used.

Put $d=\lceil\epsilon T\rceil$ and $p=(-d,d-T)$. We need only prove the inequalities for this one start $p$ and all $q_j$. Indeed, $x_1\leq j-2\epsilon T\leq-d$ by the choice of $D$, and $x_2\leq -j-2\epsilon T<0$. By path order a path from $x$ to $q_j$ and one from $p$ to $0$ must meet. Exchanging tails at a meeting gives
$$
 L(x,0)+L(p,q_j)\geq L(x,q_j)+L(p,0)\,.
$$

Take $\delta_0=1/32$, $H=\lceil4(k+1)/\delta_0\rceil$ and $R=\lceil 16(H+k+1)/(\epsilon\delta_0)\rceil$. Increase $D$ so that $\epsilon T\geq4R$ and all the indicated endpoints are reachable. At level $-R$ let $u_b=(b,-R-b)$, $-H\leq b\leq k$. With probability at least $1/2$,
$$
 \max_{-H\leq b\leq k}\big(L(p,u_b)-L(p,u_{-H})\big)\leq \delta_0 R/4\,.
 \tag{TR13}
$$
Here is the expectation estimate. For $m,n\geq0$ put $F(m,n)=\mathbb E L(0,(m,n))$. For $m\geq1$, paths from $0$ to $(m+1,n)$ and from $e_1$ to $(m,n)$ meet, by comparing their horizontal intervals in each successive row. Tail exchange and translation give $2F(m,n)\geq F(m+1,n)+F(m-1,n)$. Hence
$$
 0\leq F(m+1,n)-F(m,n)\leq F(m+1,n)/(m+1)\leq (m+n+1)/(m+1)\,.
$$
Nonnegativity follows by appending one step and using nonnegative weights. By the same monotonicity,
$$
 L(p,u_{b+1})-L(p,u_b)\leq L(p,u_b+e_1)-L(p,u_b)\,.
$$
The right side is nonnegative and has expectation at most $2/\epsilon$ since $d+b\geq\epsilon T/2$. Summing and using Markov's inequality proves (TR13).

Require all $R$ counted weights on the path from $u_{-H}$ vertically to $(-H,0)$ and then horizontally to $0$ to be at least $1-\delta_0/4$. This costs probability $(\delta_0/4)^R$. In the disjoint region of levels $-R,\ldots,-1$ with first coordinate $>-H$ and second coordinate $<0$, impose two further requirements.

1. Every path of $R$ steps starting at one of $u_b$ with $b>-H$ and with its counted vertices in the region has reward at most $(1-\delta_0)R$.
2. For each $H+1\leq l\leq R$, every path of $l-1$ steps starting at $(-H+1,H-l)$ with its counted vertices in the region has reward at most $(1-\delta_0)(l-1)$.

These requirements together have probability at least $1/2$. For a fixed path of $r$ counted vertices, applying Markov's inequality to the exponential of minus the sum of the deficits $1-\omega$ divided by $\delta_0$ gives failure probability at most $(e\delta_0)^r$. There are at most $2^r$ step sequences per start. The sum of the bounds is at most
$$
 (H+k)(2e\delta_0)^R+\sum_{l\geq H+1}(2e\delta_0)^{l-1}<1/2\,.
$$
These requirements, the high turn and (TR13) use disjoint sets of weights.

For a maximizing path from $p$ to $q_j$, first suppose its column at level $-R$ exceeds $-H$. Its last $R$ counted vertices are in the region of requirement 1. Comparing to a path using the high turn gives a gain at least $\delta_0 R/2>k$ by (TR13). Otherwise the path leaves column $-H$ by a horizontal step, at a vertex $(-H,H-l)$ with $H+1\leq l\leq R$, since the terminal second coordinate is negative. From this vertex follow the high turn instead. The vertex itself is counted by both paths, and the remaining gain is at least $3\delta_0(l-1)/4>k$ by requirement 2. These comparisons prove (TR12). The success probability is at least $(\delta_0/4)^R/4\geq c\exp(-Ck)$.

![A high turn and a competing path](turn.svg)

The bold path on the left and top uses the high weights. A competitor ending at $q_j$ has to leave the vertical column below the top or enter the region already to its right.

**Step 5. Charging small basins to extinction. Proved.** Condition on all weights on levels at least $-s$. The interval of the basin at level $-s$ and all the $h_j$ on that level relative to a common vertex there are measurable by (TR5) and the point-to-point limit. If $1\leq W_s\leq k$, choose the exterior site with the higher $h_j$ in (TR11). Use (TR12) relative to that site, reflecting the axes if needed. Its conditional probability is at least $c\exp(-Ck)$ since the slab is independent of the conditioning. For a start reaching the basin after $T$ steps with both step counts at least $2\epsilon T$, (TR12) and (TR11) give a strictly larger total score via that exterior site, impossible by (TR5). Any surviving path to the origin must therefore have at least one step count below $2\epsilon T$ on those first $T$ steps. There are only $s+T+1$ possible starts at level $-s-T$ reaching the origin. By (TR8) and a union bound in the original law,
$$
 c e^{-Ck}\mathbb P(1\leq W_s\leq k)
 \leq p_s-p_{s+T}+C_A(s+T+1)T^{-A}\,.
 \tag{TR14}
$$
The last term need not be bounded conditionally.

For $0\leq a<1/4$ let $0<\theta<1/4-a$ and $T_s=\lceil D(k+1)+(1+s)^\theta\rceil$. On summing (TR14) with weights $(1+s)^a$, the errors have total at most $C_{a,\theta}(1+k)$ by taking $A\theta>3+a$. Since $T_s$ is nondecreasing,
$$
 \sum_{s\geq0}(1+s)^a(p_s-p_{s+T_s})
 \leq \sum_{j\geq0}(1+j)^a T_j(p_j-p_{j+1})
 \leq C_{a,\theta}(1+k)\,.
$$
The first inequality counts the at most $T_j$ indices $s$ with $s\leq j<s+T_s$. The second follows by summation by parts and (TR7), since $a+\theta<1/4$. This proves (TR1) with constants enlarged.

**Step 6. First meeting. Proved.** On one level the paths from $v(0,-m),0,v(0,n)$ remain distinct after $s$ steps with probability
$$
 \mathbb E\big[\min(W_s,m)+\min(W_s,n)-\min(W_s,m+n)\big]\,.
 \tag{TR15}
$$
Indeed translate the three starts to level $-s$, sum over the exit column of the middle path and translate each such column to zero. For a basin of width $w$, the number of possible middle indices inside with both neighbors outside is the number of integers $0\leq i<w$ satisfying $i<m$ and $w-i\leq n$. This gives the displayed expression. It vanishes for $w=0$ and $w\geq m+n$, and is at most $m+n$. By (TR1), summing the probabilities against $(1+s)^a$ gives the claimed moment bound, using $(1+s)^{1+a}-s^{1+a}\leq(1+a)(1+s)^a$.

For the horizontal triple, by level $n$ all three starts have appeared. If the middle path has not met either other path by this level, then the three positions are strictly ordered with columns in $[-m,n]$, and the middle column $j$ belongs to $[0,n]$. For the first pair, the path from $-me_1$ at level zero has column at most zero, and for the second pair the path from zero at level $n$ has column at most $n$. This proves the ordering by planarity. Write $N=m+n$. If the paths are still distinct at level $n+s$, then the paths from columns $j-N,j,j+N$ at level $n$ are also distinct after $s$ steps. Take a union over $0\leq j\leq n$ and use (TR15) with gaps $N,N$. This gives (TR2) after enlarging $C_a$ to absorb polynomial factors in $N$.

**Step 7. The common middle path. Proved.** The derivative of $B(x,y)$ with respect to $\omega_z$ equals the incidence difference of $z$ in the paths from $x$ and $y$, by the finite maximum (TR5) at a level above $x,y,z$. The terminal differences are independent of the lower weights. Distinct paths with different counted sets tie with probability zero, by independence and continuity, and paths with the same counted set have the same derivative. This justifies all these derivatives simultaneously, as in [02, (V9)](../../main/results/02-variance/proof.md). At levels below zero the derivative of $Y$ vanishes. At each level from zero to $n-1$, the derivative of $Y$ is the indicator of the middle path. The product of the derivatives therefore sums to $-1$ at the level until a meeting, and zero after. At levels at least $n$ all three positions are ordered. The product sums to $-1$ while all three are distinct, and to zero once either pair meets. This gives (TR3).

Fix one site $z$ and condition on all other weights. For any one of the three starts the value in (TR5), as a function of the uniform weight $u$ there, is the maximum of a constant and an affine function of slope one. One term can be absent. Thus its derivative is a threshold indicator, and the derivative for each of $X,Y$ is a signed interval indicator. The two intervals have a common endpoint from the middle start. If their signs agree then the conditional covariance is nonnegative by monotonicity. If the signs are opposite, the intervals are nested and the smaller length equals $\int_0^1 -X'(u)Y'(u)\,du$. The oscillation of each function equals its interval length and is at most one. Consequently Cauchy–Schwarz and the bound of one quarter the squared oscillation on variance give
$$
 r_z^-\leq \tfrac14\int_0^1 -X'(u)Y'(u)\,du\,.
$$
For equal signs the signed intervals extend from the common endpoint in opposite directions, so the derivative product is zero almost everywhere. Taking expectations and summing gives (TR4) by (TR3).

## What remains

Open. The derivatives in (TR3) concern one field. Taking the covariance itself requires an average over coupled fields or an equivalent cancellation. The single-coordinate conditional covariances in (TR4) do not sum to the covariance in general. Already for two independent uniforms $u,v$, the variables $X=(u-1/2)(v-1/2)$ and $Y=-X$ have covariance $-1/144$, and the sum of the two mean conditional covariances is $-2/144$.

In the notation of [05, (B3)–(B4)](../../main/results/05-slab/proof.md), the missing estimate is still
$$
 \mathbb E[\mathbb E(X\mid\mathcal F_T)\mathbb E(Y\mid\mathcal F_T)]\geq -A(m+n)^\gamma,\qquad
 T=\lceil(m+n)^\gamma\rceil,\quad 0\leq\gamma<1/4
$$
with a fixed finite $A$ and all positive lengths. The averaged identity in [08, (S1)–(S3)](../../main/results/08-sign/proof.md) treats one row and does not resolve the shared upper profile.
