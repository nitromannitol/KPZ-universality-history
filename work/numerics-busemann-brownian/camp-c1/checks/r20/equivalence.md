# The ordinary cost and the expected maximum of a horizontal sum

Use the independent uniform weights on $[0,1]$, the direction $t$ satisfying [the contact condition (AB1)](boxes.md) and the notation of [the estimates at all heights, (AB2)–(AB5)](boxes.md). In particular $A_m$ is the first absolute moment of the ordinary maximum at height $m$ plus the minimum mean cost, $C_m=\max_{1\leq l\leq m}A_l$ and $w_m$ is the number of deterministic displacements of mean cost at most $2C_m$. Let $B$ be the point-to-point Busemann limit in this direction and $\mu=\nabla g(t,1-t)$. For $i\in\mathbb Z$ and $n\geq1$ put
$$
 S_i=B(0,ie_1)-i\mu_1,\qquad v(n)=\mathbb E S_n^2,
 \qquad h(n)=\mathbb E\max_{0\leq i\leq n}(-S_i).
\tag{AV1}
$$
The maximum includes both endpoints. The stationary input is [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md) at the scope recorded in [the proof of (AB1)](boxes.md), and the finite-slab representation is [05, (B9)](../../results/05-slab/proof.md). These include the selected $t_*$, by [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf).

**Theorem 1.** Proved at author level, pending checks. For some constants $c,C>0$ and every $m\geq1$,
$$
 c C_m\leq h(w_m)\leq C C_m .
\tag{AV2}
$$
For every fixed $0<\alpha<1$ there is a constant $C_\alpha<\infty$ such that for $n\geq1$,
$$
 \frac{h(n)}{n^\alpha}\leq C_\alpha\max_{1\leq i\leq 2n}
                      \frac{\sqrt{v(i)}}{i^\alpha}.
\tag{AV3}
$$
In particular $v(n)\leq C_0 n$ at all lengths implies $h(n)\leq C'\sqrt n$, $C_m\leq C'\sqrt{w_m}$, $C_m\leq C' m^{1/3}$ and $w_m\leq C' m^{2/3}$ at every height. The constants in this implication may depend on $C_0$.

For the lower bound on $h(w_m)$, if the expected maximum were too small, stationary and ordinary heights from a fixed start would be close in probability. The ordinary heights at many distant starts would then be close as well. Disjoint occurrence forces the ordinary maximum to concentrate around one negative value. To exclude this, group a fixed large number of slabs together and bound the exponential moment of the best reward over all choices of intermediate cells. The grouping makes the number of relevant final cells only linear in the group size, while the expected exponential of the reward decreases exponentially. This would force negative mean reward proportional to height, contradicting the shape.

## Proof

**Step 1. Mean heights and costs, proved.** On row $m$ write
$$
 H(y)=-B((j_m,m),(y,m))+\mu_1(y-j_m),\qquad
 F_i=\max_{y\geq i}\{R_i^m(y)+H(y)\}.
\tag{AV4}
$$
The upper profile is independent of rows $0,\ldots,m-1$. By stationarity and (B9), $\mathbb E F_i=0$, and $F_i-F_0=-S_i$ for all integers $i$. The same representation holds with the upper heights anchored at any other deterministic column. A translation of any interval of columns changes none of the mean maxima of centered heights, since the increments are stationary and the change of anchor has zero mean. Thus $h$ is nondecreasing and subadditive. For any displacement $i$, $\mathbb E |S_i|\leq2 h(|i|)$, with $h(0)=0$.

Testing in $F_0$ the column of largest upper height among the $w_m$ consecutive displacements of cost at most $2C_m$ gives $h(w_m-1)\leq2 C_m$. This uses independence and convexity of $a_m$ from [the mean costs, Step 1](../sign/intrinsic.md). The upper bound of (AV2) follows by subadditivity and $C_m\geq1/4$.

We also use
$$
 A_m\leq C\{D_m+h(w_m)\},\qquad
 w_l/C_l\leq C w_m/C_m\quad(1\leq l\leq m).
\tag{AV5}
$$
These are the unconditional bounds [in Step 1 of the critical estimate, (EX4) and (EX5)](exact.md) with subadditivity to absorb the constant factor in the length. To recall the first bound, reversing and crossing two ordinary paths as in [the mean costs, (IN12)](../sign/intrinsic.md) gives an integer displacement $y$ at which
$$
 \mathbb P\{R_0^m(y)+\max_{0\leq i\leq C w_m} U_i^m\geq-C D_m\}\geq c .
$$
The expected maximum of those $U_i^m$ is at most $h(\lfloor C w_m\rfloor)$ by choosing its maximizing path in (AV4) before seeing the upper profile. Its negative part has mean at most $D_m$. Markov's inequality and the mean bound (IN9) at this $y$ give the first assertion. The second follows by concatenating $\lfloor m/l\rfloor$ intervals of cheap displacements at height $l$ and a single minimizing displacement for any remaining height, then using convexity at $m$.

If the lower bound in (AV2) fails, there is a sequence with $h(w_m)/C_m\to0$. Take $l\leq m$ attaining $C_m=A_l=C_l$ and replace $m$ by $l$. Then $w_l\leq C w_m$ by (AV5), so $h(w_l)/C_l\to0$ by subadditivity. These heights tend to infinity since $h(1)>0$ by [02, the initial weight in the proof of Theorem 1](../../results/02-variance/proof.md). Thus it suffices to treat a sequence $m\to\infty$ with
$$
 A=A_m=C_m,\qquad w=w_m,\qquad h(w)=o(A).
\tag{AV6}
$$
In particular $D_m\geq c A$ by (AV5).

**Step 2. Comparison with the ordinary maximum, proved under (AV6).** We claim that for every fixed $L\geq1$, for each deterministic integer $i=i_m$ satisfying $|i|\leq L w$,
$$
 (F_i-U_i^m)/A\longrightarrow0\quad\text{in probability}.
\tag{AV7}
$$
In addition,
$$
 A^{-1}(\max_{|i|\leq L w} U_i^m-F_0)^+\longrightarrow0
       \quad\text{in probability}.
\tag{AV8}
$$

First there exist nonnegative random variables $Z=Z_m$ with $Z/A\to0$ in probability and
$$
 H(y)\leq Z(1+|y-j_m|/w)\qquad(y\in\mathbb Z).
\tag{AV9}
$$
For the positive half-line take the maximum of the heights relative to the left endpoint on each consecutive interval of length $w$, starting at $j_m$. These form a stationary sequence of nonnegative variables of mean $h(w)$. The supremum of the averages over the first $k$ intervals, $k\geq1$, exceeds any $z>0$ with probability at most $h(w)/z$ by the stationary maximal inequality. For the negative half-line use the maximum relative to the right endpoint on each such interval to the left, again of mean $h(w)$. Take $Z$ to be the larger of the two suprema. Summing over the intervals up to a given $y$ proves (AV9).

By (AB4) and a covering by $O_L(1)$ intervals of starts, for some fixed $c>0$ the variables
$$
 X_m=\sup_{|i|\leq Lw,\ y\geq i}
 \left( R_i^m(y)/A+c |y-j_m|/w\right)
$$
have positive parts with uniformly exponential tails. Indeed the terminal vertex is on row $m-1$ and $j_m/m$ is bounded, so the different centers and the final vertical step cost at most a fixed constant depending on $L$. Fix any $i$ as in (AV7). Its ordinary maximizing column $J_i$ satisfies $|J_i-j_m|/w$ tight by this estimate and (AB5). Since $J_i$ is determined by the slab and $\mathbb E|H(y)|\leq 2h(|y-j_m|)$ at deterministic $y$, we have $H(J_i)/A\to0$ in probability, by first restricting to $|J_i-j_m|\leq D w$ with $D$ fixed. Thus $F_i\geq U_i^m+H(J_i)$ proves one side of (AV7).

On $Z/A<c/2$, (AV9) gives
$$
 (R_i^m(y)+H(y))/A\leq X_m+Z/A-(c/2)|y-j_m|/w .
$$
Since $F_i/A$ is bounded below in probability by the preceding paragraph, the maximizing column in $F_i$ also has tight normalized displacement. The upper bound in (AV9) at this column now proves the other side of (AV7).

Finally choose an ordinary maximizing start in $|i|\leq Lw$ and its maximizing column $J$, using only the slab. The maximum is at least $U_0^m$, so the same estimate with $X_m$ proves tightness of $|J-j_m|/w$. Again $H(J)/A\to0$ in probability. Since the expected maximum of $F_i-F_0$ over these starts is $h(2\lfloor Lw\rfloor)=o(A)$ and the maximum is nonnegative, testing this ordinary path in (AV4) proves (AV8).

**Step 3. Concentration at a negative value, proved under (AV6).** By (AB5), after a subsequence the laws of $U_0^m/A$ converge weakly to a law $\nu$, with convergence of first moments and absolute first moments. For fixed integer $L\geq1$ let $d=Lw$. By (AV7) and $\mathbb E|F_d-F_0|\leq2 h(d)=o(A)$, $(U_d^m-U_0^m)/A$ tends to zero in probability. By (AB4) and (AB5), the probability of an ordinary maximizing displacement differing from $j_m$ by at least $Lw/2$ at either deterministic start is at most $C e^{-cL}$. Outside this event the two terminal columns differ. The optimal paths to the free terminal row are then disjoint, since any common vertex would give the same unique maximizing continuation from that vertex. Uniqueness follows by the absence of ties among countably many finite paths in each maximization.

Fix a continuity point $a$ for $\nu$ and set $p=\nu((a,\infty))$. The probability that both ordinary maxima exceed $a A$ tends to $p$. Two disjoint paths exceeding this threshold supply disjoint witnesses for two increasing events, so by [04, Step 2](../../results/04-spread/proof.md), $p\leq p^2+C e^{-cL}$. This estimate uses first finite rectangles and then their exhaustion, since every witnessing path is finite. Let $L$ tend to infinity. Then $p\in\{0,1\}$ at every continuity point, proving that $\nu$ is a point mass. Its value is negative, say $-b$ with $b>0$, by $\mathbb E U_0^m\leq0$ from [04, (P6)](../../results/04-spread/proof.md) and $D_m\geq c A$. By (AV7) and (AV8), for each fixed $L$,
$$
 A^{-1}\max_{|i|\leq L w} U_i^m\longrightarrow -b
       \quad\text{in probability}.
\tag{AV10}
$$

**Step 4. Grouping consecutive slabs, proved under (AV6).** Use slabs of $m$ rows numbered $r=0,1,\ldots$ in increasing order. For $s\in\mathbb Z$ put
$$
 I_{r,s}=[r j_m+s w,\,r j_m+(s+1)w)\cap\mathbb Z.
$$
Let $Y^{(r)}_{s,t}$ be the largest centered ordinary reward in slab $r$ starting in $I_{r,s}$ and ending by first entrance on the next row at column in $I_{r+1,t}$, divided by $A$. Use $-\infty$ when there is no such path. The arrays for distinct $r$ are independent. Their laws are identical and invariant under common integer translation of $s,t$. For some fixed $\lambda,a>0$,
$$
 \mathbb E\exp(2\lambda Y^{(0)}_{s,t})\leq C e^{-a|t-s|}.
\tag{AV11}
$$
Indeed for every candidate the absolute displacement relative to the line from the left endpoint of the starting cell of slope $j_m/m$ is at least $(|t-s|-1)w-j_m/m$ on the final counted row. Apply (AB4) and integrate the upper tail. For every fixed $\epsilon>0$ and every fixed $s$,
$$
 \mathbb P\{\sup_t Y^{(0)}_{s,t}>-b+\epsilon\}\longrightarrow0
\tag{AV12}
$$
by (AV10) and translation invariance.

For $k\geq1$ define
$$
 Y_{k,t}=\sup_{s_0=0,s_k=t}\ \sum_{r=0}^{k-1} Y^{(r)}_{s_r,s_{r+1}},
$$
where the intermediate indices are arbitrary integers. This dominates the normalized reward of every path through the specified slab group from cell $0$ to cell $t$. For the supremum, the final column of one piece need not be the starting column of the next. Independence across slabs and (AV11) give
$$
 \sum_t e^{a|t|/2}\mathbb E e^{2\lambda Y_{k,t}}\leq C_3^k .
\tag{AV13}
$$
To see this bound the exponential of a supremum by the sum of exponentials. Use $|t|\leq\sum_r|s_{r+1}-s_r|$ and sum the product of the bounds in (AV11) over the independent integer differences.

For each fixed $k,t$,
$$
 \limsup_m \mathbb E e^{\lambda Y_{k,t}}\leq e^{-\lambda b k}.
\tag{AV14}
$$
For any $D>0$ the expected sum of exponentials at parameter $2\lambda$ over sequences with $\sum_r|s_{r+1}-s_r|>D$ is bounded by $C_3^k e^{-aD/2}$ as in (AV13). At fixed $k$ the probability of any such sequence of total reward greater than $-kb$ can therefore be made arbitrarily small by increasing $D$. The remaining sequences are finite in number, and (AV12) bounds each step above by $-b+\epsilon$ with probability tending to one. Hence for every $\epsilon>0$ the probability of $Y_{k,t}>-kb+k\epsilon$ tends to zero. Equation (AV13) gives uniform integrability of the exponentials at parameter $\lambda$, proving (AV14).

Fix $L$ sufficiently large that (AV13) and Cauchy–Schwarz give
$$
 \sum_{|t|>L k}\mathbb E e^{\lambda Y_{k,t}}
 \leq C_3^{k/2}\left(\sum_{|t|>L k} e^{-a|t|/2}\right)^{1/2}
 \leq C e^{-k}.
$$
On $|t|\leq Lk$ the limit superior of the sum at fixed $k$ is at most $(2Lk+1)e^{-\lambda b k}$ by (AV14). Choose one large $k$ to make the sum of the two bounds less than $1/2$. Take one sufficiently large $m$ on the sequence so that
$$
 q=\sum_t\mathbb E e^{\lambda Y_{k,t}}<1.
$$
Through $l$ successive groups of $k$ slabs, independence between groups and translation invariance give
$$
 \mathbb E e^{\lambda U_0^{lkm}/A}\leq q^l .
$$
Indeed sum over the sequence of $l$ terminal cells of these groups and use the group bound beginning at each prescribed cell. Jensen's inequality gives $\mathbb E U_0^{lkm}\leq l A(\log q)/\lambda$. At fixed $m,k$ this is impossible as $l\to\infty$, since [the ordinary bound (AT4)](two-thirds.md) gives $D_j\leq C\sqrt{j\log(2j)}$. This excludes (AV6) and completes the proof of (AV2).

**Step 5. Averaging over starting columns, proved.** In (AV4) let $q_i$ be $\mathbb E[F_i\mid H]$. For every $y$ and every displacement $j$ of cost at most $2C_m$ we have
$$
 H(y)\leq q_{y-j}+2 C_m.
$$
Average over these $w_m$ consecutive displacements. For $0\leq y\leq n$ all the starting columns in these averages belong to an interval $I$ of $n+w_m$ integers. Write $a=\min I$. Subtract $q_a$ in the averages, use Cauchy–Schwarz and bound the sum of squares by that over the entire interval. Since $\mathbb E q_a=0$ and $\mathbb E(q_i-q_a)^2\leq v(i-a)$ for $i>a$, we obtain
$$
 h(n)\leq 2 C_m+\left(\frac{n+w_m}{w_m}\right)^{1/2}
                  \max_{1\leq i\leq n+w_m}\sqrt{v(i)} .
\tag{AV15}
$$

There is a fixed $C_4$ with $w_{2m}\leq C_4 w_m$ by (IN4), since $C_{2m}\leq4 C_m$ by concatenating at most two heights through $m$. Also $w_m$ tends to infinity by [the mean costs (IN1) and (IN2)](../sign/intrinsic.md). Write $C_5$ for a constant such that $C_m\leq C_5 h(w_m)$ by (AV2). Fix $\tau\in(0,1)$ with $2 C_5\tau^\alpha\leq1/2$. When $\tau n\geq w_1$ choose the last dyadic $m$ with $w_m\leq\tau n$, so $w_m>\tau n/C_4$. Put $V_{2n}=\max_{1\leq i\leq 2n} i^{-\alpha}\sqrt{v(i)}$. Then (AV15) yields
$$
 n^{-\alpha} h(n)
 \leq \tfrac12 w_m^{-\alpha} h(w_m)+C_\tau V_{2n}.
$$
For bounded $n$ with $\tau n<w_1$ use $h(n)\leq n h(1)\leq n\sqrt{v(1)}$. Induction now gives (AV3).

With $v(i)\leq C_0 i$ use $\alpha=1/2$ and (AV2). Finally $w_m\leq C\sqrt{m C_m}$ by (IN2) and $C_m\leq C\sqrt{m\log(2m)}$. Substituting $C_m\leq C'\sqrt{w_m}$ gives the last two bounds of the theorem.

## What remains

The linear variance upper bound is a hypothesis in the final consequence. The comparison (AV2) uses the expected maximum on one interval, and (AV3) involves a maximum over lengths. The covariance estimate [05, (B4)](../../results/05-slab/proof.md) is open.
