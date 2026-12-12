# A finite calculation for either natural predictor

Let $B$ be the Busemann cocycle of independent uniform $[0,1]$ vertex weights in direction $\xi(t)=(t,1-t)$ at the smallest maximizer $t=t_*$ of $f(t)+(t-1/2)^2$, where $f(t)=g(t,1-t)$ and $g$ is the last-passage shape. We use the moments, differentiability, recovery, additivity, point-to-point identification and the explicit ordinary bias bound (M3) from [01](../../main/results/01-moments/proof.md), including its version 1 preprint input. For the final truncation of histories we use the adjacent coalescence bound as recorded in [07, Step 2](../../main/results/07-variation/proof.md), through [the square information bound (FE5)](entropy.md). A separate construction below shows how to use finite quantities without access to digits of $t_*$ if one allows a limit at each fixed history length.

Write $x_i=(i,0)$ and $I_i=B(x_i,x_{i+1})$. For $n,m\ge1$ the target index set $A$ and the observed index set $D$ are
$$
 \begin{array}{c|cc}
 & A & D\\ \hline
 - &[-n,-1]&[0,m-1]\\
 + &[0,n-1]&[-m,-1]
 \end{array}
$$
using integer intervals. Define
$$
 b_n^\pm(m)=\left\|\mathbb E\left[\sum_{i\in A}(I_i-\mathbb E I_i)\,\middle|\,(I_i)_{i\in D}\right]\right\|_2,\qquad
 b_n^\pm=\lim_{m\to\infty} b_n^\pm(m) .
$$
These are precisely the two orientations in [the projective criterion](../../main/notes/projective/REPORT.md).

**Theorem 1.** Author proof. Given $n,m$ and integer approximations $a_N$ to $Nt_*$ within one for successively larger dyadic $N$, the finite construction below terminates with a nonnegative rational number $R_n^\pm(m)$ satisfying
$$
 |b_n^\pm(m)-\sqrt{R_n^\pm(m)}|\le C
 \tag{FR1}
$$
for a constant independent of $n,m$. In particular, setting $R_n^\pm=R_n^\pm(n^{13})$ gives
$$
 |b_n^\pm-\sqrt{R_n^\pm}|\le C' .
 \tag{FR2}
$$
Thus in either fixed orientation the desired (J1) with exponent $0\le a<1/3$ is equivalent to $R_{2^j}^\pm=O(2^{2ja})$. The Maxwell–Woodroofe summability is equivalent to $\sum_{n\ge1}n^{-3/2}\sqrt{R_n^\pm}<\infty$. The remaining estimates are on finite rational averages over colorings of a rectangle. The procedure does not give their required growth and need not be computationally practical.

## 1. A coupling for one target and a bound on the chance of disagreement

Choose a uniform $\theta$ independent of the vertex weights and put $U_x=\{B(x,0)+\theta\}$, where $\{\cdot\}$ is fractional part. These are iid uniforms by [the phase construction, Step 1](coupling.md). To see this directly, take a rectangle containing a given finite list strictly below its top and left of its right side. With $w$ the northeast corner, $\{B(w,0)+\theta\}$ remains uniform independent of all weights. The heights $B(x,w)$ are fixed on the top and right given the weights off the smaller rectangle omitting those sides. At the other sites the height is the maximum of the two successor heights plus a fresh uniform, by recovery. Taking fractional parts in decreasing order of coordinate sum gives the assertion.

For $x\le z$ define
$$
 C_U(x,z)=\max_{\pi:x\to z}\sum_{(v,w)\in\pi}\mathbf1_{\{U_v<U_w\}},
 \qquad G(x,z)=C_U(x,z)+U_x-U_z ,
$$
where the sum is on successive directed edges of an up-right path. Thus $G$ maximizes the edge scores $\{U_v-U_w\}$. Each $B(v,w)$ dominates the edge score, with equality at every step recovering the original weight because it lies in $[0,1)$ almost surely. Also $G(x,z)$ has the ordinary passage law from $x$ to $z$. Indeed, $G(z,z)=0$ and $G(x,z)$ is the least real number with fractional part $\{U_x-U_z\}$ at least as large as the maximum of the feasible successor heights. This follows by rounding each successor height to this phase and taking the maximum. The excess over the maximum is uniform independent of all later levels, in decreasing order of coordinate sum, so the ordinary recursion applies with independent uniforms. The expected value
$$
 P(x,z)=\mathbb E G(x,z)=\mathbb E C_U(x,z)
$$
is rational. Average the integer count over the permutations of a finite rectangle containing the paths.

Fix $z=(a_N,N-a_N)$ with $|a_N-Nt|\le1$, taking $N$ a power of two at least $2$. Set $M=\lfloor N^{3/4}\rfloor$, $d=\min(z_1,z_2)$ and $l=\max(n,m)$. Use only $N$ with $M>l$, $d>M$. Let
$$
 \begin{aligned}
 T_N&=104\left\lceil\sqrt{N\log_2(2N)}\right\rceil+1+\left\lceil N/(d+1)\right\rceil,\\
 F_N&= 2P(0,z)-P(x_{-M},z)-P(x_M,z)+2T_N .
 \end{aligned} \tag{FR3}
$$
Then
$$
 \mathbb P\left(\exists i\in[-l,l-1]\ :\ I_i\ne G(x_i,z)-G(x_{i+1},z)\right)
 \le \frac{2l F_N}{M-l},\qquad \frac{F_N}{M}\longrightarrow0 .
 \tag{FR4}
$$

**Proof of (FR4).** Let $H_i=B(x_i,z)-G(x_i,z)$ for $-M\le i\le M$. They are nonnegative integers. Put $d_i(z)=G(x_i,z)-G(x_{i+1},z)$. For each $i$, this difference is nonincreasing in the first target coordinate at fixed second coordinate and nonincreasing in the first coordinate at fixed target level $N$. For the latter case compare a path from $x_i$ to the more easterly target with one from $x_{i+1}$ to the more westerly one. The two paths meet by their order on common levels. Swapping tails of maximizing paths gives the inequality. When the first target coordinate alone increases by one, the path to the longer target is weakly farther east on the last common level, so the same proof applies. Iteration covers every increase.

Write $K_i$ for the first coordinate on level $N$ of the original recovering path from $x_i$. The $K_i$ are nondecreasing. On their first common level the paths from consecutive starts are in weak horizontal order, and they agree after a meeting by using a common rule at ties. If $K_{i+1}\le z_1$, equality with the phase sum from $x_{i+1}$ at its recovering endpoint, domination from $x_i$, and target-level monotonicity give $I_i\ge d_i(z)$. If $K_i\ge z_1$ the opposite argument gives $I_i\le d_i(z)$. The compared targets are feasible from both starts in either case. Since $H_i-H_{i+1}=I_i-d_i(z)$, the $H_i$ decrease and then increase, with at most one undetermined transition where $K_i<z_1<K_{i+1}$. Its sign merely places the minimum on one of the two sides. Thus
$$
 \sum_{i=-M}^{M-1}|I_i-d_i(z)|\le H_{-M}+H_M .
$$

By stationarity $\mathbb E(I_i-d_i(z))^+=\mathbb E(I_0-d_0(z-x_i))^+$ is nonincreasing in $i$, using the first target monotonicity. Similarly $\mathbb E(d_i(z)-I_i)^+$ is nondecreasing. For each $-l\le i<l$ the first expectation is bounded by averaging over $[-M,-l-1]$, the second by averaging over $[l,M-1]$. Hence
$$
 (M-l)\mathbb E|I_i-d_i(z)|\le \mathbb E(H_{-M}+H_M)
 =2\mu\cdot z-P(x_{-M},z)-P(x_M,z)
$$
where $\mu=\nabla g(\xi(t))$. Here the stationarity of the joint phase construction follows from stationarity of $B$ and the independent uniform offset, which remains uniform after any translation conditional on $B$.

Since $|f'(t)|=|1-2t|\le1$ by 01, $\mu\cdot z\le Nf(t)+1$. Coordinatewise $z\ge d N\xi(t)/(d+1)$, hence $g(z)\ge dN f(t)/(d+1)$ by monotonicity and homogeneity. Using $f(t)\le1$ and (M3) from 01 shows $\mu\cdot z\le P(0,z)+T_N$. Thus the endpoint cost is at most $F_N$. The errors $I_i-d_i(z)$ are integers by the phase identity, so summing the expectation bounds proves the probability bound. Finally the ordinary bias for displacements $z-x_{\pm M}$ is $O(\sqrt{N\log N})$. Differentiability at $\xi(t)$ gives $\mu\cdot(z-x_{\pm M})-g(z-x_{\pm M})=o(M)$ since $M=o(N)$ and $|a_N-Nt|\le1$. Thus $0\le F_N\le\mathbb E(H_{-M}+H_M)+2T_N=o(M)$. This proves (FR4). $\square$

## 2. Finite rational construction

Choose the first eligible dyadic $N$ with $2l F_N/(M-l)\le n^{-4}$. This exists by (FR4) and is determined from (FR3) by rational operations and integer comparisons. Let $\Lambda=[-M,z_1]\times[0,z_2]$, $s=|\Lambda|$ and $K=s^2 n^4$. On each site in $\Lambda$ choose a color $Q_x$ independently and uniformly from $\{0,\ldots,K-1\}$. Compute $C_Q(x,z)$ by the same ascent formula as above, using any fixed deterministic tie rule such as counting a tied edge as zero. For $i\in A\cup D$ write
$$
 D_i^Q=C_Q(x_i,z)-C_Q(x_{i+1},z).
$$
Each difference is nonnegative by prepending the first horizontal edge. Define
$$
 T^Q=\min\left(n^2,\sum_{i\in A} D_i^Q\right),
 \qquad O^Q=\left((Q_{x_i})_{i\in D\cup(D+1)},(D_i^Q)_{i\in D}\right),
$$
where $D+1=\{i+1:i\in D\}$. The stated rational number is
$$
 R_n^\pm(m)=\sum_o\frac{\mathbb E[T^Q\mathbf1_{\{O^Q=o\}}]^2}{\mathbb P(O^Q=o)}
 - (\mathbb E T^Q)^2,
 \tag{FR5}
$$
summing over positive-probability outcomes in the finite coloring model. All averages use equal probabilities on colorings.

**Proof of (FR1).** For a bounded real target $X$ and an observation $O$ write $b(X,O)=\|\mathbb E[X\mid O]-\mathbb E X\|_2$. If two pairs $(X,O),(X',O')$ are coupled and both targets take values in $[0,L]$, then
$$
 |b(X,O)^2-b(X',O')^2|
 \le 6 L^2\mathbb P((X,O)\ne(X',O')) .
 \tag{FR6}
$$
Indeed the uncentered second moment of the predictor is the supremum of $\mathbb E[2Xr(O)-r(O)^2]$ over measurable $0\le r\le L$. Bound the difference for each $r$ on the disagreement event and then bound the difference of the squared means. Also $|b(X,O)-b(Y,O)|\le\|X-Y\|_2$ for square integrable targets on one space by orthogonal projection.

For the stationary law put $D_i^B=I_i-U_{x_i}+U_{x_{i+1}}$, a nonnegative integer since $I_i\ge0$ and the fractional parts agree. Adjoin to the original observations the independent uniform $U_0=\theta$. Since $D$ is contiguous and contains index zero as an endpoint of its vertex interval, these observations now generate exactly
$$
 O^B=\left((U_{x_i})_{i\in D\cup(D+1)},(D_i^B)_{i\in D}\right).
$$
Indeed the phases along the observed interval are recovered from the edge differences modulo one starting at zero. The added uniform is independent of the original target and observations. The uncentered sum of the $I_i$ on $A$ differs by less than one from the sum of the $D_i^B$ by telescoping. Clip the latter sum at $n^2$ and call it $T^B$. This clipping costs bounded $L^2$ norm uniformly in $n$ because the sum before clipping has fourth moment $O(n^4)$ by 01 and the endpoint error. It follows that $|b_n^\pm(m)-b(T^B,O^B)|\le C$.

Use $Q_x=\lfloor K U_x\rfloor$ on the same probability space, and extend $O^Q$ to $\widehat O^Q$ by replacing its first list by the unbinned phases at those sites. These continuous remainders are independent of all colors jointly. Thus $b(T^Q,\widehat O^Q)=b(T^Q,O^Q)=\sqrt{R_n^\pm(m)}$. The chance of any tie of colors in $\Lambda$ is at most $s^2/(2K)\le n^{-4}/2$. In its absence $C_Q=C_U$ everywhere on $\Lambda$. By the choice of $N$ and (FR4), $(T^Q,\widehat O^Q)$ and $(T^B,O^B)$ agree except with probability at most $2n^{-4}$. Apply (FR6) with $L=n^2$ and use $|\sqrt x-\sqrt y|\le\sqrt{|x-y|}$ for nonnegative numbers. This proves (FR1). $\square$

## 3. Infinite histories

The passage from (FR1) to (FR2) also follows directly from [the finite history result (EN9)](../../results/information/proof.md). Here is an argument using (FE5). In either orientation let $Y_i$ be the stationary sequence $I_i$ or $I_{-1-i}$ with the chosen observed past. Write $h_l$ for the differential entropy of $Y_0$ conditional on its $l$ immediate predecessors and $h_*$ for the corresponding infinite-past entropy. Finite blocks have density at most one by successive independent translations of their uniform starting weights from right to left. Their differential entropies are finite by second moments and nonnegative. Consequently the $h_l$ decrease to a nonnegative limit by the block chain rule, and this limit is $h_*$ by continuity of mutual information along increasing lists. Reading the block chain rule in either order shows that the two entropy rates $h_*$ agree. Thus
$$
 \sum_{j=0}^{m-1}(h_j-h_*)\le C m^{3/4}\log^2(2m)
$$
by (FE5) in horizontal coordinates, since the left side is the information between an $m$-block and its immediate infinite past, equal in both orientations. In particular $h_m-h_*\le C m^{-1/4}\log^2(2m)$. By the same chain rule the conditional information of the $n$-block and the remote past given the $m$ immediate observations is at most $Cn m^{-1/4}\log^2(2m)$.

Clip each target increment at $L=C_0\log^4(2n)$ for a fixed large $C_0$. By (M1) of 01 with exponent $1/4$, the $L^2$ clipping error for their sum is bounded by a constant. For this bounded sum the squared norm of the difference of the full and truncated conditional means is bounded by $2(nL)^2$ times the conditional information just obtained, by Pinsker's inequality on each pair of conditional laws. For $m=n^{13}$ this is bounded uniformly, since $n^3 m^{-1/4}=n^{-1/4}$. This proves (FR2). $\square$

## 4. A limit version without supplied direction digits

If only rational finite expressions as a sequence are desired, for each dyadic $N$ take the least $k\in[0,N]$ satisfying
$$
 \frac{P(0,(k,N-k))}{N}+(k/N-1/2)^2
 \ge \max_{0\le j\le N}\left[\frac{P(0,(j,N-j))}{N}+(j/N-1/2)^2\right]-N^{-1/4}.
$$
Then $k/N\to t_*$. Indeed the displayed functions on the grid converge uniformly to the objective restricted to that grid by (M3). Every limit point is therefore a maximizer, and an index nearest to $Nt_*$ qualifies for large $N$ by the bias and local Lipschitz continuity of $f$ in the interior. This forces the least possible maximizer in the limit.

For each fixed $n,m$ use these targets with $N\to\infty$, take $K=s^2 n^4 N$, and compute (FR5) without the stopping test. Ignore finitely many levels where the rectangles are too small. By (FC3) of [the phase construction](coupling.md), the full finite list of phase gradients agrees with the stationary list eventually almost surely. The chance of color ties tends to zero. The proof of (FR6) then gives convergence of (FR5) to $b(T^B,O^B)^2$ for fixed $n,m$. Thus (FR1) and (FR2) also hold for these limits. This last variant supplies no effective stopping rule without direction information.
