# Information across the two sides of a square and unconditional finite prediction

Let the vertex weights on $\mathbb Z^2$ be independent uniform on $[0,1]$, let $g$ denote their last-passage shape, and use the point-to-point Busemann cocycle $B$ at direction $(t_*,1-t_*)$ for the smallest maximizer of $g(t,1-t)+(t-1/2)^2$. The inputs are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), including their stated version 1 preprint input. Within the proof we need only stationarity, recovery, additivity, finite second moments for both increments and the measurability of increments in the weights weakly northeast of their starts. In particular there is no coalescence or variance-growth hypothesis.

Write $D=[-n,-1]\times[0,n-1]$ in lattice coordinates for $n\ge1$. Let $\mathcal O$ be the weights outside $D$, set $Z_z=B(z,(0,0))$, and let
$$
 F=([-n,-1]\times\{0\})\cup(\{-n\}\times[1,n-1]),\qquad
 E=(\{0\}\times[0,n-1])\cup([-n,-1]\times\{n\}) .
$$
An interval whose lower endpoint is larger than the upper one is empty. Use $Z_F$ for the vector of all the heights on $F$, counting the shared corner once. Information uses natural logarithms.

**Theorem 1.** Author proof. There is a finite constant $C$ such that
$$
 \mathsf I(Z_F;\mathcal O)\le C n^{2/3}\qquad(n\ge1).
 \tag{FS1}
$$
The bound holds with the axes interchanged. We derive a finite observation version of the full projective question below.

The square argument was developed with the phases helper. The perturbation of the uniforms is based on [the terminal profile smoothing proof, ES6–9](adjacent.md). We use the distance to the two corners where an incoming side meets an outgoing side. The distance determines both the error allowed in the boundary data and the amount of correction available at each vertex. This allows all the outgoing heights to be handled together.

## Proof

Let $a=(0,0)$ and $b=(-n,n)$, and put
$$
 d(z)=1+\min(|z-a|_1,|z-b|_1).
$$
The boundary vector $Z_E$ is $\mathcal O$-measurable, as the reference paths can use only the right and top sides. Inside the square
$$
 Z_z=\omega_z+\max(Z_{z+e_1},Z_{z+e_2}).
 \tag{FS2}
$$
In particular the boundary and fresh uniforms in $D$ determine the heights. For an up-right path of length $l\ge1$ from $F$ ending at its first exit $y\in E$, one has
$$
 d(y)\le l+1,\qquad d(z)\le 2l+1\quad\text{at each site of the path}.
 \tag{FS3}
$$
Indeed a path from the bottom to the right has taken at least the exit height in steps, and one from the left to the top has taken at least the exit distance from the left side. A path to the opposite side has length at least $n$. The second bound follows from the triangle inequality.

**Step 1. A finite-entropy description of the two incoming profiles.** There is a countable $\mathcal O$-measurable variable $G$ specifying approximate heights $Z'_y$ on $E$ such that
$$
 |Z'_y-Z_y|\le C_0 d(y)^{1/3},\qquad H(G)\le C n^{2/3}.
 \tag{FS4}
$$
Here $H$ denotes discrete entropy. Along each side enumerate sites by their distance from the adjacent corner $a$ or $b$, starting at distance zero. The heights are monotone and an interval of $l$ sites has range of second norm at most $C l$ by the triangle inequality and stationarity.

Treat the sites of a side with $D_0\le d<2D_0$ as a list, for each dyadic $D_0\le n$. Let $L=2^{\lfloor(\log_2 D_0)/3\rfloor}$. Split each list into consecutive blocks of $L$ sites, padding a last short block with copies of its last value. Encode the integer floors of the initial heights divided by $L$ at the starts of these blocks. The first floor in a list has expected absolute value at most $C(1+n)$ by the edge moments, so its entropy is at most $C\log(2n)$ by comparison with a geometric law for the magnitude plus a sign bit. Encode later floors by differences, with bounded expected magnitude since the distance to the preceding start is at most $L$. This costs $O(1)$ entropy per block.

Within a block bisect a list $J$ when its range $V_J$ is larger than $L$. Stop otherwise, using $L$ times the initial floor on the whole unsplit piece. When bisecting, encode the difference of the right half's initial floor from the parent's initial floor. A singleton is never split. Every reconstructed height is within $2L$ of the original. The split decisions and the differences throughout the tree can be encoded by at most
$$
 C+C\sum_{J}\mathbf1_{\{V_J>L\}}(1+V_J/L)
$$
bits per block, summing over all dyadic subintervals. For instance, process in depth-first order with a split bit per visited node and write each difference by a sign and a unary code of its magnitude. This is prefix-free given the block length. At length $l$ there are $L/l$ intervals and the expected summand is at most $2\mathbb E V_J^2/L^2\le C(l/L)^2$. Summing the geometric series bounds the expected extra code length per block by a constant. Entropy is bounded by expected prefix length times $\log 2$, by nonnegativity of relative entropy and the prefix inequality. The total number of blocks on each side is at most $C\sum_{D_0\le n} D_0^{2/3}\le C' n^{2/3}$, summing over dyadic values. The list starts cost $O(\log^2(2n))$, which is absorbed in $C n^{2/3}$. This proves (FS4).

**Step 2. Changing the uniforms.** Process $z\in D$ in decreasing order of coordinate sum. Let $m_z,m'_z$ be the respective maxima of the two successors in (FS2) for the original and modified profiles. Fix a large constant $C_1$ below. Use
$$
 \begin{aligned}
 s_z&=\min(1/2,C_1 d(z)^{-2/3}),\qquad
 c_z=\max(-s_z,\min(s_z,m'_z-m_z)),\\
 \psi(w)&=w(1-w),\qquad
 W'_z=\omega_z-c_z\psi(\omega_z),\qquad Z'_z=m'_z+W'_z .
 \end{aligned}
 \tag{FS5}
$$
Given $\mathcal O$ and the earlier uniforms in this order, $c_z$ is determined. The corresponding one-variable map of $[0,1]$ fixes both endpoints and has derivative $1-c_z(1-2w)$ between $1/2$ and $3/2$. Thus given $\mathcal O$, earlier uniforms are also recovered from earlier transformed values. For $\lambda$ the product uniform law on $D$, conditional relative entropy satisfies
$$
 \begin{aligned}
 \mathbb E\operatorname{KL}(\mathcal L(W'\mid\mathcal O)\Vert\lambda)
 &=\sum_{z\in D}\mathbb E[-\log(1-c_z(1-2\omega_z))]\\
 &\le C\sum_{z\in D}s_z^2\le C' n^{2/3}.
 \end{aligned}
 \tag{FS6}
$$
Indeed the first-order term integrates to zero at each site by independence, and there are $O(r)$ vertices at distance $d(z)=r$ for $1\le r\le n+1$. Consequently
$$
 \mathsf I(G,W';\mathcal O)\le H(G)+\mathbb E\operatorname{KL}(\mathcal L(W'\mid\mathcal O)\Vert\lambda)\le C n^{2/3}.
 \tag{FS7}
$$
This follows by subtracting the nonnegative average divergence of the law of $W'$ given $G$ from the right side of the first inequality. The modified heights $Z'_F$ are functions of $G,W'$ alone.

**Step 3. Total expected error.** At each site choose a successor of larger absolute error, breaking ties deterministically. If that error is $u$, (FS5) bounds the site's error by
$$
 f_{w,s}(u)=u-\min(u,s)\psi(w),\qquad w=\omega_z,\ s=s_z.
$$
Indeed $|m'_z-m_z|\le u$ and $f_{w,s}$ is nonnegative and nondecreasing in its argument. From a fixed $x\in F$ this choice gives a path to some $y\in E$ of length $l$. By (FS3)–(FS4) the initial error for the composition along the path from top to bottom is at most $C_2 l^{1/3}$, where $C_2$ is independent of $C_1$. Every speed $s$ on the path is at least $s_l=\min(1/2,C_1(3l)^{-2/3})$. Replacing each speed by $s_l$ preserves the upper bound.

For a small constant $a_0>0$, the chance that any directed path of a given length $l$ from $x$ in this region has $\sum\psi(\omega_z)<a_0 l$ on its $l$ sites before exit is at most $2^{-l}$. Indeed choose $u_0$ large enough that $\mathbb E e^{-u_0\psi(\omega)}<1/8$, then $a_0$ small enough that $e^{u_0a_0}\le2$. Use independence on a deterministic path and a union bound over at most $2^l$ paths.

Choose $C_1\ge 2\cdot 3^{2/3} C_2/a_0$. For all sufficiently large $l$, the sum of $\psi$ on steps of the composition with input at least $s_l$ is at most $C_2 l^{1/3}/s_l\le a_0 l/2$. On the remaining steps the multiplier is $1-\psi(w)\le e^{-\psi(w)}$. Thus if the path sum is at least $a_0 l$, the error at $x$ is at most $C_2 l^{1/3}e^{-a_0 l/2}$. For every path the error is at most $C_2 l^{1/3}$.

The shortest path length from a site $x=(i,j)\in F$ to $E$ is $r_x=\min(-i,n-j)$. Summing both bounds over lengths $l\ge r_x$, increasing constants to include bounded $l$, yields
$$
 \mathbb E |Z_x-Z'_x|\le C e^{-c r_x},\qquad
 \sum_{x\in F}\mathbb E |Z_x-Z'_x|\le C .
 \tag{FS8}
$$
The last sum has at most two sites for each $r_x$. No independence is required after choosing the path.

**Step 4. Recovering information about unrounded heights.** Put $\delta=n^{-1/3}$, and let $\Theta_x$ be auxiliary iid uniforms independent of the whole field. For each $x\in F$ set
$$
 Q_x=\lfloor Z_x/\delta+\Theta_x\rfloor,\qquad
 Q'_x=\lfloor Z'_x/\delta+\Theta_x\rfloor .
$$
Averaging over the common shift yields $\mathbb E|Q_x-Q'_x|=\mathbb E|Z_x-Z'_x|/\delta$. Thus the sum of the expected magnitudes is at most $Cn^{1/3}$. A signed integer variable with expected magnitude $m$ has entropy at most
$$
 m\log2+(1+m)\log(1+m)-m\log m ,
$$
by coding the sign only at nonzero magnitude and comparing to the geometric law, with $0\log0=0$. This bound is increasing and concave. Applying it to the differences and using Jensen's inequality over $|F|=2n-1$ sites gives
$$
 H(Q\mid Q',\Theta)\le H(Q-Q')\le C n^{1/3}\log(2n).
$$
Therefore by (FS7) and independence of the shifts,
$$
 \mathsf I(Q;\mathcal O\mid\Theta)
 \le\mathsf I(Q';\mathcal O\mid\Theta)+H(Q\mid Q',\Theta)\le C n^{2/3}.
$$

Finally condition on all weights except those at $F$, denoting this larger field by $\mathcal D$. Every height on $D\setminus F$ is fixed. The map of the $|F|$ remaining uniforms to $Z_F$ is a composition of successive translations by (FS2) and preserves volume on $\mathbb R^{|F|}$. Thus $Z_F$ has density one on its feasible set given $\mathcal D$, with conditional differential entropy zero. Given any subfield of $\mathcal D$ its density is at most one and its averaged entropy finite by second moments. For fixed $\Theta$ the rounding cells have volume $\delta^{|F|}$. Inside a cell at fixed $\mathcal D$ each inferred weight varies by at most $2\delta$ by (FS2), so the union of cells meeting the support lies inside the image of $[-2\delta,1+2\delta]^{|F|}$. Hence
$$
 \begin{aligned}
 \mathsf I(Z_F;\mathcal O\mid Q,\Theta)
 &\le\mathsf I(Z_F;\mathcal D\mid Q,\Theta)\\
 &=h(Z_F\mid Q,\Theta)+H(Q\mid\mathcal D,\Theta)\\
 &\le |F|\log\delta+|F|\log((1+4\delta)/\delta)\le C n^{2/3}.
 \end{aligned}
$$
Here $h$ is differential entropy. All discrete rounding entropies are finite by first moments. Adding the rounded information proves (FS1). $\square$

## Finite prediction at the recorded scope of 01

**Theorem 2.** With $I_i=B(ie_1,(i+1)e_1)$, take one of $Z_i=I_{i-1}$ and $Z_i=I_{-i}$ throughout. Here $Z_i$ denotes an increment. Put $\mu=\mathbb E I_0$, $U_n=\sum_{i=1}^n(Z_i-\mu)$, $Y_n=(Z_1,\ldots,Z_n)$, $\mathcal P=\sigma(Z_j:j\leq0)$ and $\mathcal P_m=\sigma(Z_j:1-m\leq j\leq0)$. For all integers $n,m\geq1$,
$$
 \mathsf I(Y_n;\mathcal P\mid\mathcal P_m)\leq Cn m^{-1/3}.
 \tag{FS10}
$$
Using also [the fixed-cone result (DC12)](../../main/notes/corner/REPORT.md), for every $D>0$ we have
$$
 \|\mathbb E[U_n\mid\mathcal P]-\mathbb E[U_n\mid\mathcal P_m]\|_2
 \leq C n^{3/2}m^{-1/6}+C_D n^{-D}.
 \tag{FS11}
$$
In particular the following are equivalent tests at one fixed orientation.

* For each $0\leq a<1/2$, a dyadic bound $O(n^a)$ for the full predictor is equivalent to the same bound for the finite predictor from the preceding $\lceil n^{9-6a}\rceil$ increments.
* The full series $\sum n^{-3/2}\|\mathbb E[U_n\mid\mathcal P]\|_2$ is finite if and only if the corresponding series using $\mathcal P_{m(n)}$ is finite, for $m(n)=\lceil n^6\log^p(2n)\rceil$ with any $p>6$.

These are equivalences with the same predictor exponent or series. For implications allowing some loss of exponent see [the adjacent block criterion](adjacent.md).

**Proof.** The differential entropies $h_k=h(I_0,\ldots,I_{k-1})$ are finite and nonnegative. In fact the proof of Theorem 1 on the bottom row alone gives a density bounded by one. Given the weights outside that row segment, the map from the remaining uniforms to its heights relative to $(0,0)$ is triangular with translations by (FS2), and the change to consecutive differences has absolute determinant one. The $\mathbb E I_0^2$ bound gives the entropy upper bound. By stationarity these block entropies are unchanged under the choice of order. Put $h_0=0$. The successive differences $a_j=h_{j+1}-h_j$, $j\geq0$, decrease by conditioning and have limit $a_\infty\geq0$ by $h_k\geq0$. The chain rule and continuity of relative entropy on increasing sigma fields give
$$
 \mathsf I(Y_k;\mathcal P)
 =\lim_{l\to\infty}(h_k+h_l-h_{k+l})
 =h_k-k a_\infty.
$$
For the reversed orientation $Y_k$ is a function of the bottom heights in (FS1) with $n=k$ and $\mathcal P$ is measurable in $\mathcal O$. Therefore the last display is bounded by $Ck^{2/3}$. It is identical for the forward orientation. Thus $a_m-a_\infty\leq m^{-1}(h_m-m a_\infty)\leq C m^{-1/3}$. The chain rule gives (FS10) by summing $a_{m+j}-a_\infty$ over $0\leq j<n$.

By [the corner comparison, Lemma 2(a)](../corner.md), for a constant $C_1$ the events $|U_n|>C_1 n$ have probability smaller than every fixed negative power of $n$, with constants depending on that power. By the fourth norm $O(n)$ from 01, the remainder after clipping to $[-C_1 n,C_1 n]$ has second norm at most $C_D n^{-D}$. For the clipped sum use the two conditional laws of $Y_n$ given $\mathcal P$ and $\mathcal P_m$. The squared total variation distance, in the supremum-over-events convention, is at most half their relative entropy by projecting to any event and using second derivative at least four for the binary relative entropy in its first probability. The expectation of that relative entropy is (FS10). The difference of clipped means is at most $2 C_1 n$ times the total variation. This gives (FS11) by conditional contraction on the two remainders. The first equivalence follows by substitution. In the second, the total difference with weights $n^{-3/2}$ is bounded by a constant times $1+\sum_{n\geq1}n^{-1}\log^{-p/6}(2n)<\infty$. $\square$

**Status.** The finite predictors here are still under the actual stationary Busemann law. Their requisite sizes remain open.
