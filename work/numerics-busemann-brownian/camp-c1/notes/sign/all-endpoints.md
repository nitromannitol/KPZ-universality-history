# The mean cost at every terminal column

Take independent uniform $[0,1]$ weights, $t$ with the quadratic supporting inequality [15, (AT1)](../../results/15-all-lengths/proof.md) and $\mu=\nabla g(t,1-t)$. Use $\psi(x)=\mu_1 x+\mu_2-g(x,1)$ for $x\geq0$. For a nonempty finite up-right path $P$ from $(i,r)$ to $(j,s-1)$ write
$$
 R(P)=\sum_{z\in P}\omega_z-\mu_1(j-i)-\mu_2(s-r).
$$
Let $R_{m,i}(d)$ be the maximum of this score over paths from $(i,0)$ to $(i+d,m-1)$, $d\geq0$. Put
$$
 U_{m,i}=\max_{d\geq0}R_{m,i}(d),\qquad
 D_m=\mathbb E|U_{m,0}|,\qquad
 a_m(d)=-\mathbb E R_{m,0}(d).
$$
Write $j_m$ for the least minimizing displacement of $a_m$, and set
$$
 C_m=\max_{1\leq h\leq m}\{D_h+a_h(j_h)\},\qquad
 w_m=|\{d\geq0:a_m(d)\leq2 C_m\}|.
$$

**Theorem 1.** Proved at author level, pending check. There is a finite $C$ depending only on the law, direction and contact coefficient such that for every integer $m\geq1$ and every integer $d\geq0$,
$$
 m\psi(d/m)\leq a_m(d)\leq C\{C_m+m\psi(d/m)\}.
\tag{AE1}
$$
In particular for $\rho=t/(1-t)$ one has $a_m(\lfloor\rho m\rfloor)\leq C' C_m$ for every $m\geq1$. Equivalently this last bound holds with $d$ the nearest integer to $\rho m$.

The lower bound is the independent-slab comparison [03, (E5)](../../results/03-exits/proof.md). For the upper bound the inputs are the path supremum estimate [in (AB4)](../nondegeneracy/boxes.md), the shape bound [in (CT1)](contact.md), the crossings and log-concavity in [15, (AT3) and (AT28)](../../results/15-all-lengths/proof.md) and the disjoint occurrence inequality [04, Step 2](../../results/04-spread/proof.md). We use the two connections of [the path estimate, Step 2](boxes.md) and a sum over sublists as in [the simultaneous path estimate, (OP12)](ordinary-power.md). No stationary variance bound is used.

Suppose the mean cost at the chosen slope is large compared with both the ordinary cost scale and the shape deficit there. We pass to a height at which the mean cost on this line exceeds all previous ones. In units given by the cost and its slope as a function of displacement, a path keeping up with the line in one slab of this height must pay a large cost with high probability. To bound much larger displacements, first treat one crossing between two fixed lines parallel to the chosen slope. We can connect a path making such a crossing to a deterministic pair of endpoints, by paths of smaller heights which follow the chosen slope. The record bound controls the cost of the connections. Disjoint occurrence controls successive crossings.

The final estimate uses a partition into cells. There might be many paths that always move toward the less expensive side relative to the chosen slope. A path keeping up with the line has to compensate for these moves. Only its moves toward the expensive side need the rare-event estimate. The number of possible lists of cells at those moves is controlled by their total displacement, which also controls the total displacement of the other moves.

## Proof

**Step 1. Choosing the line and the units, proved under the contrary assumption.** For $\alpha$ outside some compact subinterval of $(0,\infty)$, $\psi(\alpha)\geq c(1+\alpha)$ since the supporting plane is strictly above the shape on both axes. This follows from the strict support in (AT1) and continuity. The estimate $a_m(d)\leq C(m+d)$ from nonnegative weights suffices there.

If (AE1) fails, choose heights $n$ and slopes $\alpha=d/n$ in the compact interval so that $a_n(d)/(C_n+n\psi(\alpha))\to\infty$. For each take a height $1\leq m\leq n$ maximizing $a_m(\lfloor\alpha m\rfloor)$. Write
$$
 j=\lfloor\alpha m\rfloor,\qquad B=a_m(j),\qquad V=C_m+m\psi(\alpha).
$$
Thus $B/V\to\infty$, $B\to\infty$ since $C_m\geq1/4$ and $m\to\infty$ by the elementary linear bound. For all $1\leq h\leq m$,
$$
 a_h(\lfloor\alpha h\rfloor)\leq B .
\tag{AE2}
$$
The column $j$ differs from $j_m$ for large $m$. Let $\sigma=\operatorname{sgn}(j-j_m)$ and
$$
 \lambda=a_m(j)-a_m(j-\sigma),\qquad D=B/\lambda,\qquad
 u(i,r)=\sigma(i-\alpha r).
$$
Convexity of $a_m$ gives $\lambda>0$ and
$$
 a_m(y)\geq B+\lambda\sigma(y-j)\quad(y\geq0),\qquad
 |j-j_m|\geq(1-C_m/B)D .
\tag{AE3}
$$
For $\sigma=1$ an extra horizontal step costs at most $\mu_1$, hence $\lambda\leq\mu_1$. For $\sigma=-1$ convexity gives $\lambda\leq a_m(0)/j\leq C$ since $\alpha$ is in the compact interval and $m$ is large. Consequently $D\to\infty$. By [the shape comparison (CT1)](contact.md),
$$
 |\alpha m-j_m|+D\leq C w_m V/C_m .
\tag{AE4}
$$

For the rest of the proof write $h_0=D/8$. In rows $0,\ldots,m-1$ consider all path pieces starting at a vertex with $u$ in a specified interval of length at most $2D$. For $Z$ the supremum of $R(P)/V$ over these pieces,
$$
 \mathbb P(Z>z)\leq C e^{-c z}\qquad(z\geq0).
\tag{AE5}
$$
Indeed the starting points satisfy a restriction on $i-r j_m/m$ to an interval of length at most $C w_m V/C_m$ by (AE4). Cover it with at most $C V/C_m$ intervals of radius $w_m$ and apply [the path estimate (AB4)](../nondegeneracy/boxes.md) on each. For $z\geq1$ absorb the factor $V/C_m$ in the exponential in $zV/C_m$. For smaller $z$ use the trivial bound one. All constants in (AE5) are uniform in the specified interval.

**Step 2. Keeping up with the line for one slab, proved under the contrary assumption.** At the bottom and top of this slab give a column $i$ on row $r$ the cell index $\lfloor u(i,r)/h_0\rfloor$, using $r=0,m$. For a path across the slab count its first entrance to row $m$ at the column of its last vertex in row $m-1$. Denote by $Z_{s,t'}$ the largest $R(P)/V$ over paths from cell $s$ to cell $t'$, using $-\infty$ if there is no path. We claim for each fixed $M>0$,
$$
 \sup_{s\in\mathbb Z}\mathbb P\{\sup_{t'\geq s} Z_{s,t'}\geq-M\}\longrightarrow0 .
\tag{AE6}
$$
Take the start $x_*$ with largest $\sigma x_*$ in the bottom cell $s$. A path in this event starts at $x$ in that cell and ends at a column $y$ with
$$
 \sigma(y-x_*-j)\geq -h_0-1.
$$
By (AE3) the endpoint $y$ lies farther in the signed direction than $x_*+j_m$. The path crosses the optimizing path from $x_*$ to $x_*+j_m$. Exchanging tails and comparing with the ordinary maximum at $x$ gives
$$
 R_{m,x_*}(y-x_*)\geq R_{m,x_*}(j_m)-M V-U_{m,x}.
$$
In this comparison $y\geq x_*$, since this follows from $y\geq x$ for $\sigma=-1$ and from $y>x_*+j_m$ for $\sigma=1$. By (AE5) the positive part of the supremum of $U_{m,x}/V$ over this cell is tight, uniformly in $s$. The negative part of $R_{m,x_*}(j_m)/V$ has bounded mean since the cost is at most $C_m$ and the positive part is bounded by the ordinary maximum.

It thus suffices at a fixed start, translated to zero, to estimate the event of some displacement $l$ with $\sigma(l-j)\geq-h_0-1$ and $R_{m,0}(l)\geq-M'V$, for each fixed $M'>0$. Take the first integer $l_*$ in this range in the signed order, so that every such $l$ has $\sigma(l-l_*)\geq0$. By (AE3), $a_m(l_*)\geq B/2$ and $\sigma(l_*-j_m)>0$ for large $m$. For $\sigma=1$ this also gives $l_*\geq0$. For $\sigma=-1$ the first column is at least $j$.

If the event had probability at least $p>0$ along a subsequence, use a path from $l_*-j_m$ to $l_*$ with reward at least $-4 V$. Its probability is at least $1/2$ since its expected negative part is at most $2 C_m$. Harris's inequality and crossing, as in [the displacement bound, (IN3)](intrinsic.md), then give
$$
 \mathbb P\{R_{m,0}(l_*)+U_{m,l_*-j_m}\geq-(M'+4)V\}\geq p/2 .
$$
The ordinary maximum exceeds $4 V/p$ with probability at most $p/4$. The fixed-column cost bound [15, (AT28)](../../results/15-all-lengths/proof.md) now implies $a_m(l_*)\leq C(p,M') V$, which contradicts $B/V\to\infty$. This proves (AE6).

**Step 3. One long crossing, proved under the contrary assumption.** Fix $c_1>2+2\sup\alpha$ with the supremum over the compact interval. For $R\geq2$ and $b\in\mathbb R$ let $T_b$ denote the supremum of $R(P)$ over path pieces in rows $[0,m)$ with first vertex satisfying $|u-b|\leq c_1$ and last vertex satisfying $|u-b-RD|\leq c_1$, taking $-\infty$ for the empty family. Here $R$ is a distance parameter and $R(P)$ is the score. We claim that for large $m$,
$$
 \sup_b\mathbb P(T_b\geq-B)\leq C R^{-1/2}.
\tag{AE7}
$$
For a fixed $b$ the family is finite. Every nonempty path score has continuous law. Choose a threshold $z\geq-B$ such that $p=\mathbb P(T_b\geq z)=\min(1/2,\mathbb P(T_b\geq-B))$. Suppose $p>0$.

Choose integer columns
$$
 x_0=\lfloor \sigma b-2c_1\rfloor,\qquad
 y_0=\lceil\alpha m+\sigma(b+RD)+2c_1\rceil .
$$
For a possible initial vertex $(x,r)$, the displacement $x-x_0$ is $\lfloor\alpha r\rfloor$ plus a nonnegative bounded integer. For a possible last vertex $(y,s-1)$, the displacement $y_0-y$ is $\lfloor\alpha(m-s)\rfloor$ plus a nonnegative bounded integer. Both facts follow by the two bounds on $u$. Thus the earlier rows $[0,r)$ supply a connection from $x_0$ to $x$ and the later rows $[s,m)$ one from $y$ to $y_0$, with expected negative parts each at most $C B$ at prescribed endpoints. Indeed (AE2) bounds the mean costs, horizontal extension by the extra bounded number of steps costs $O(1)$, and the positive parts are bounded by ordinary maxima of first moments at most $C_m$. If $r=0$, prepend a bounded horizontal piece ending just before $(x,0)$, charging only its horizontal steps in addition to the tested score. This costs $O(1)$ deterministically. If $s=m$, append the horizontal steps after the last vertex on row $m-1$ with the same deterministic bound. These extensions require no independence.

On $T_b\geq z$ choose a witnessing path with latest first row, using only that row and the rows above it to resolve ties. Separately choose a witnessing path with earliest last row, using only that row and the rows below it. For the first selected path the event of choosing its first vertex $(x,r)$ is measurable in rows $[r,m)$. Thus the probability of this choice and failure to prepend at cost at most $C_2B$ is at most $1/8$ times the probability of this choice, for $C_2$ sufficiently large by Markov's inequality. Sum over choices. The same argument at the last vertex of the second path uses rows below $s$ in the choice and independent rows above for the connection.

Except on an event of probability at most $p^2$, the two witnesses intersect, by the disjoint occurrence inequality for increasing path events [04, Step 2](../../results/04-spread/proof.md). At a common vertex, exchange the two tails. One new path has the first selected start and the second selected end. The other path also satisfies the required two endpoint restrictions. On the event $T_b\leq z+C_3 B$ the first new score is therefore at least $z-C_3 B$.

We justify the probability cost of this last event uniformly even for small $p$. If $p\geq R^{-1/2}$, then (AE5) gives $\mathbb P(T_b>z+C_3 B)\leq C e^{-c (C_3-1)B/V}$, less than $p/8$ for each fixed $R$ once $m$ is sufficiently large. If $p<R^{-1/2}$ then we already have the desired estimate for $p$. Combining in the former case with the two connection bounds and $p\leq1/2$ gives
$$
 \mathbb P\{R_{m,x_0}(y_0-x_0)\geq-C_4 B\}\geq p/8
$$
for fixed constants $C_3>1$, $C_4$. Since $p>0$, the deterministic displacement here is nonnegative. It satisfies $\sigma(y_0-x_0-j)\geq RD-O(1)$, so its cost is at least $R B/2$ by (AE3). The fixed-column bound (AT28) implies $p\leq C R^{-1/2}$ using $D_m\leq C_m\leq B$. For all sufficiently large fixed $R$ this excludes $p=1/2$, yielding (AE7) with the same bound for the original threshold. We use (AE7) for one sufficiently large fixed $R$ only. The lower cutoff on $m$ may depend on $R$.

**Step 4. A summable bound for the moves toward the expensive side, proved under the contrary assumption.** Let $B_0>0$ be any fixed number, to be chosen in Step 5, and set
$$
 X_s=\max\left(0,\sup_{l\geq0}\{Z_{s,s+l}+B_0(1+l)\}\right).
$$
For some $\theta>0$ depending on $B_0$ we will prove
$$
 \sup_s\mathbb E[e^{\theta X_s}\mathbf1_{X_s>0}]\longrightarrow0 .
\tag{AE8}
$$
Let $C_5=1+|\mu_1-\mu_2|$. By (AE5), for sufficiently small $\gamma_0>0$,
$$
 \sup_{b,\ 0<\gamma\leq\gamma_0}\mathbb E\exp(2\gamma(T_b+C_5)/V)\leq C .
$$
Here $V\geq1/4$ and $D$ is large enough to cover the allowed starting interval in (AE5). Use Cauchy–Schwarz on $T_b\geq-B$ and (AE7) to choose $R$ a sufficiently large fixed integer. For every fixed $0<\gamma\leq\gamma_0$, once $m$ is sufficiently large depending on $\gamma$,
$$
 \sup_b \mathbb E\exp(\gamma (T_b+C_5)/V)\leq1/8 .
\tag{AE9}
$$
The contribution of $T_b<-B$ tends to zero for each such $\gamma$, uniformly in $b$.

Consider a path counted by $Z_{s,s+l}$, and put $k=\max(0,\lfloor(l-2)/(8R)\rfloor)$. For $k\geq1$ this path must reach the levels
$$
 b_j=(s+1)h_0+j R D,\qquad 0\leq j\leq k,
$$
in that order, in the sense of first attaining $u\geq b_j$. Indeed it starts with $u<(s+1)h_0$ and its last vertex has $u\geq(s+l)h_0-\alpha$. Each step changes $u$ by at most $1+\alpha$. Cut immediately before each such first attainment. The $k$ pieces between cuts are thus counted by $T_{b_j}$ for $0\leq j<k$. For the initial piece and the last piece use the unrestricted families from (AE5) for starting intervals $[s h_0,(s+1)h_0]$ and $[b_k-c_1,b_k+c_1]$. A split into two consecutive vertex-disjoint pieces changes the centering by at most $C_5$, since the omitted step is either vertical or horizontal.

Give a piece $P$ the weight $\exp(\gamma(R(P)+C_5)/V)$. For these deterministic families, the expected supremum of the product of the weights over vertex-disjoint choices is at most the product of the separate expected suprema. Indeed for any list of positive thresholds, the probability that disjoint pieces exceed their respective thresholds is at most the product of the separate probabilities by the disjoint occurrence inequality. For the unrestricted families exhaust by finite boxes first. Integrating over the thresholds proves the assertion since each disjoint choice contributes a rectangle of volume equal to its product of weights to the set of witnessed thresholds. The full score exponential is bounded by this product for the pieces of the path. Consequently (AE9) and (AE5) yield
$$
 \sup_s \mathbb E e^{\gamma Z_{s,s+l}}\leq C8^{-k}\leq C'e^{-\nu l},\qquad \nu=(\log 8)/(8R).
\tag{AE10}
$$
For $k=0$ use (AE5) directly.

Choose $\gamma\leq\gamma_0$ so small that $\gamma B_0<\nu/2$, and take $\theta=\gamma/2$. For each fixed $l$ the probability of $Z_{s,s+l}+B_0(1+l)>0$ tends to zero uniformly in $s$ by (AE6). By (AE10) and Cauchy–Schwarz the corresponding expectation of $\exp(\theta(Z_{s,s+l}+B_0(1+l)))$ on this event tends to zero and is bounded by $C e^{-\nu l/4}$. Summing over $l$ proves (AE8). The estimates hold uniformly also under an arbitrary real translation of the origin of $u$ because the crossing argument uses the translated values of $b$ and the cell argument uses only cell widths and endpoint inequalities.

**Step 5. Summation over successive slabs, proved under the contrary assumption.** Fix a positive integer $q$. Use $q$ independent slabs of height $m$, with cells defined by the same $u$ in global coordinates. On each slab this translates the origin considered in Steps 1–4. Write $Z^{(i)},X^{(i)}$ for the variables on slab $i$ with $0\leq i<q$ and put
$$
 Y^{(i)}_s=\max(0,\sup_{t'} Z^{(i)}_{s,t'}).
$$
For cell lists $s=(s_0=0,s_1,\ldots,s_q)$ let $L(s)=\sum_{i<q}|s_{i+1}-s_i|$. There is a fixed $C_6$, independent of $B_0$, such that
$$
 \begin{aligned}
 \mathbb E\sup_s\left\{\sum_{i<q}Y^{(i)}_{s_i}-L(s)\right\}&\leq C_6 q,\\
 \mathbb E\sup_s\left\{\sum_{i<q}X^{(i)}_{s_i}-L(s)\right\}&\leq o(1)q .
 \end{aligned}
\tag{AE11}
$$
The second bound has $o(1)\to0$ as $m\to\infty$ for fixed $B_0$, uniformly in $q$.

For the first bound, apply Jensen's inequality for the logarithm to the sum over lists of the exponentials at a fixed small positive parameter $\xi$. By independence, (AE5) bounds its mean by $(C\sum_{a\in\mathbb Z}e^{-\xi|a|})^q$. For the second, from each list retain only the indices $i_1<\dots<i_r$ with positive $X^{(i_j)}_{s_{i_j}}$, putting $a_j=s_{i_j}$ and $a_0=0$. The total variation of these retained cells from zero is at most $L(s)$. The exponential at parameter $\theta$ of the second supremum is bounded by the sum over all such indices and cells of
$$
 \prod_{j=1}^r
 \left(e^{\theta X^{(i_j)}_{a_j}}\mathbf1_{\{X^{(i_j)}_{a_j}>0\}} e^{-\theta|a_j-a_{j-1}|}\right),
$$
including the empty sublist of weight one. Its expectation is at most $(1+o(1)\sum_{a\in\mathbb Z}e^{-\theta|a|})^q$ by independence and (AE8). This proves (AE11).

Consider now the lists from paths that start at zero and end at column $\lfloor\alpha q m\rfloor$ on row $q m-1$. Then $s_q\in\{-1,0\}$ for large $m$. Write $L^+=\sum_{i<q}(s_{i+1}-s_i)^+$ and $n_+=|\{i<q:s_{i+1}\geq s_i\}|$. We have
$$
 L(s)\leq 2L^++1,\qquad n_++L^+\geq q-1,
$$
because every negative move has magnitude at least one. Between successive first entrances the full reward adds exactly, with the last slab ending at the prescribed column. From the definitions of $X,Y$,
$$
 R(P)/V\leq \sum_{i<q}(Y^{(i)}_{s_i}+X^{(i)}_{s_i})-B_0(n_++L^+).
$$
Since $2L(s)\leq4L^++2$, choosing $B_0=C_6+8$ and applying (AE11) gives, for all sufficiently large $m$,
$$
 \frac{\mathbb E R_{qm,0}(\lfloor\alpha q m\rfloor)}{V}
 \leq -2q+O(1).
$$
Fix one such $m$. Dividing by $q$ and sending $q$ to infinity, the shape theorem gives the left side after division tending to $-m\psi(\alpha)/V\geq-1$. This is impossible, proving (AE1). The final assertion follows since $\psi(\rho)=0$ and $\psi$ is locally Lipschitz on $(0,\infty)$, with the finitely many small heights absorbed using $C_m\geq1/4$.

**Corollary 2.** Proved at author level, pending check. For every integer $m\geq1$ and $d\geq0$ and every $z\geq0$,
$$
 \mathbb P\{|R_{m,0}(d)|>z(C_m+m\psi(d/m))\}\leq C e^{-c z}.
\tag{AE12}
$$
Indeed the positive part is bounded by the ordinary maximum, with the positive exponential tail from (AB4). Consequently (AE1) bounds $\mathbb E|R_{m,0}(d)|$ by $C(C_m+m\psi(d/m))$. Apply [15, (AT5)](../../results/15-all-lengths/proof.md) to the negative part.

## What remains

Open. The constants in (AE12) compare the reward itself with the sum of the central cost scale and the shape cost. This leaves open a bound on fluctuations around the shape or the actual mean at scale $C_m$ for endpoints satisfying $m\psi(d/m)\gg C_m$. In particular paths selected by optimization over a slab extending many rows beyond $m$ may use such displacements during the first $m$ rows. The estimates here do not control the high moments of the shape cost of those selected displacements.
