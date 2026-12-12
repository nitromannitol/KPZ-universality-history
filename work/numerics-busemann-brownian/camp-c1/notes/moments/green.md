# A necessary estimate under an angular change of measure

Use [Theorem 15](path.md) at a strict supporting label $t$ and the forward martingale conditions (MP1). At each site $x$ put
$$
 F_x=\mathbb E[d_1(x)^2\mid\mathcal P_x],\qquad
 G_x=\mathbb E[d_2(x-e_2)^2\mid\mathcal P_x].
$$
These give the conditional variances for a right step and a down step out of $x$. Take any strict supporting label $s<t$ in the same environment. Write $V_x=I_x^s-I_x^t$, $B_x=J_x^t-J_x^s$ as in [Theorem 4](meeting.md) for the middle and lower labels. Abbreviate $d_V=\mathbb E V_0$, $d_B=\mathbb E B_0$. Put $V_i=V_{ie_1}$ and $B_i=B_{ie_1}$ at integer subscripts.

**Theorem 16.** Author proof pending the lead's check. With no moments of the martingale increments beyond square integrability, the following necessary estimate holds.
$$
 \mathbb E[V_{-1} G_0]\leq a(\rho d_V-d_B).
 \tag{MP7}
$$
It also holds for any nonnegative integrable state functions $F,G$ of means $a,b$ satisfying (MP9) below with $b=\rho a$. If $F_0,G_0\in L^p$ for some $p>1$, then (MP7) is an equality. Consequently the change of measure with density $V_{-1}/d_V$ gives
$$
 \frac{\mathbb E[V_{-1}d_2(-e_2)^2]}{d_V}
 \leq a\left(\rho-\frac{s}{1-s}\right).
 \tag{MP8}
$$
In particular the conditional cost $G_0$ cannot be bounded below by a positive constant. This alone does not exclude a nonzero martingale pair, since the changes of measure on $\mathcal P_0$ have no known uniform integrability as $s\uparrow t$.

## Proof

**Step 1. Two routes and the side of the lower label, author proof.** Consider the two routes from $0$ to $e_1-e_2$. The conditional second moment of the total increment given $\mathcal P_0$ is the same on both routes by closedness. On either route the cross term vanishes by (MP1) and [the corner report, (DC26)](../corner/REPORT.md). The conditional second moments of the second steps, before conditioning back on the initial state, are their respective state functions by the same conditional independence. Hence
$$
 F_0+\mathbb E[G_{e_1}\mid\mathcal P_0]
   =G_0+\mathbb E[F_{-e_2}\mid\mathcal P_0],\qquad F_0B_0=0.
 \tag{MP9}
$$
Indeed on the event of an initial step $e_1$ for the path from zero at $t$, the state at $e_1$ is already observable by the trace assertion [Proposition 11 of the corner report](../corner/REPORT.md), and $d_1(0)=0$ by its conditional mean. On the other event $J_0^t$ is the weight and $B_0=0$ by ordering and recovery. These arguments use that the step is measurable on $\mathcal P_0$.

Let $X_n=\sum_{i=-n}^{-1} V_i$ with $X_0=0$. For any bounded measurable function $f$ one can test (MP9) on $f(X_n)$ and remove the two conditional expectations,
$$
 \mathbb E[f(X_n)(G_0-G_{e_1})]=
 \mathbb E[f(X_n)(F_0-F_{-e_2})].
 \tag{MP10}
$$
Here is the conditional independence needed for this. Let $\pi$ be the path from zero at $t$. Its state and the weights to its left determine $X_n$. For the $t$ increments this follows by the left-side path description in the proof of (DC26). For the $s$ increments take terminal points tending to infinity along $s$ in the first quadrant. At their own levels they eventually lie to the left of $\pi$, since $s<t$. A maximizing path from $-ne_1$ or from $0$ to such a terminal cannot go strictly to the right of $\pi$. At level zero it begins weakly to the left, and passing to the right and returning would contradict uniqueness between its two visits to $\pi$. Before level zero it has negative horizontal coordinate. Thus all needed finite maxima can be taken using only the state and the left weights, and taking limits gives the claim. The state also supplies the weights directly on $\pi$.

For precision, conditional on $\mathcal P_0$ the left weights and the states at the two roots $e_1,-e_2$ on the right are independent. For a finite list of common targets this is the excursion factorization in the proof of (DC26), with left weights read outside the revealed intervals. One may take any finite collection of these weights, setting each to zero when not on the left. Before level zero the split is at column zero, with negative columns assigned to the left. On levels at least zero use columns strictly below the left end of the revealed interval in the horizontal coordinate. Exhaust the target list as there, with bounded tests, using the almost sure convergence of each such selected weight and martingale convergence of conditional expectations. Then let the target cutoff tend to infinity and use reverse martingale convergence as in (DC26). At each fixed level the revealed intervals eventually consist of the path site alone. This proves the claim first for finite collections and then for all the selected weights. Hence $X_n$ and the two indicated states jointly on the right are conditionally independent given $\mathcal P_0$, yielding (MP10) by truncation. The same argument applies to the pair of states observing $d_2(-e_2)$, giving $\mathbb E[V_{-1}d_2(-e_2)^2]=\mathbb E[V_{-1}G_0]$ for nonnegative products.

**Step 2. A bounded potential, author proof.** Fix $M>0$ and take $f(u)=\min(u,M)$ for $u\geq0$. Under translation of the $G_{e_1}$ term in (MP10), its factor changes to $f(X_{n+1}-V_{-1})$. Under translation of the $F_{-e_2}$ term, its factor changes to $f(X_n+B_{-n}-B_0)$ by additivity. The $B_0$ term can be omitted in this product by (MP9). Rearrangement gives
$$
 \begin{aligned}
 \mathbb E[(f(X_{n+1})-f(X_n)) G_0]
 ={}&\mathbb E[(f(X_{n+1})-f(X_{n+1}-V_{-1}))G_0]\\
 &+\mathbb E[(f(X_n+B_{-n})-f(X_n)) F_0].
 \end{aligned}
 \tag{MP11}
$$
This identity uses bounded factors against the two integrable conditional costs throughout.

Sum from $n=0$ to $N-1$, with $M=(1+\epsilon)d_V N$ for fixed $\epsilon>0$. Divide by $N$. The left side converges to $d_V b$ by horizontal ergodicity and dominated convergence. The two averaged factors on the right converge almost surely to $V_{-1}$ and $d_B$. Indeed $X_N/N\to d_V>0$ and $\max_{0\leq n<N} B_{-n}=o(N)$ almost surely, the latter by the summable tails of an integrable nonnegative variable at positive multiples of the index. Since $X_n$ increases, all truncations on the right agree with the untruncated arguments eventually. Apply Fatou's lemma on the two nonnegative terms. It gives
$$
 \mathbb E[V_{-1}G_0]+d_B a\leq d_V b .
$$
Use $b=\rho a$ from (MP2) to obtain (MP7). If $F_0,G_0\in L^p$ with $p>1$, the normalized factors on the right have uniformly bounded norms of every finite order by (M1) of 01 and the triangle inequality, so both products are uniformly integrable and equality follows.

By the supporting-line bounds in [Theorem 4, Step 1](meeting.md), $s/(1-s)<d_B/d_V<\rho$. This proves (MP8). There are strict supports approaching $t$ from the left by the construction in [09, Step 2](../../results/09-labels/proof.md), which proves the last assertion.
