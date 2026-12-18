# A lower bound using an entire interval

**Proved for finite score matrices.** Use the notation of [Moving a set of starting points](../manuscript/moves/moves.pdf), pages 1–4. This observation uses the first probability comparison only. It needs neither the tolerance for the polymer nor any bound on the increments of the free continuation. It may help in proving that the limiting variance is positive.

## The conditional inequality

Let $Z_i(l)$ be the maximum when the group on the right is shifted at time cut $i$. Let $P_i$ redraw the single interval $i$ while holding everything else fixed. Use offsets $(0,\rho)$. Set

$$
 \eta_i(l,u)=
 \left(1-(1-P_i(E_A))(1-P_i(E_B))-P_i(Z_i(l)>u)\right)_+\,.
 \tag{CB1}
$$

The error is inside the expectation. A bound on the difference of unconditional probabilities in (2.1) alone would not suffice here. The independent searches of Section 3 give zero error for finite propagation at shift $\rho$, and otherwise an upper bound by the conditional costs of restricting the searches to disjoint translated regions.

Partition the fine intervals into consecutive blocks $[a,b)$. Write $P_{ab}$ for redrawing a block. For every nonnegative exterior-measurable test $0\leq\phi_{ab}(l,u)\leq1$, the sum over blocks satisfies

$$
 \begin{split}
 \tfrac12\mathbb E[(M_A-M_B^+)^2-(M_A-M_B)^2]
 &\geq\sum_{[a,b)}\int_{\mathcal D}\mathbb E\big[\phi_{ab}(l,u)
       \{P_{ab}(Z_a(l)>u)-P_{ab}(Z_b(l)>u)\}\big]\,dl\,du\\
 &\qquad -\sum_i\int_{\mathcal D}\mathbb E\eta_i(l,u)\,dl\,du-C\xi L^2\,.
 \end{split}
 \tag{CB2}
$$

Here $\mathcal D=[-L,L]\times[-3L,3L]$ and the last error is the tail truncation of the two initial maxima in Section 2. For bounded inputs one may take a large enough deterministic rectangle and omit this last error.

**Proof.** Fix $l,u$. Association of $E_A,E_B$ and the inclusions $F_J\subset E_J$ give

$$
 P_i(Z_i>u)-P_i(Z_{i+1}>u)\geq-\eta_i(l,u)\,.
$$

Condition on the exterior of a block and telescope. Multiply the resulting lower bound by $1-\phi_{ab}$ before taking expectations. Sum over blocks and integrate. Equation (1.7) and the initial truncation on page 3 give (CB2). The test may use the data of every other block, even when their own tests use the present block. The price and the level must be numerical values when doing the redraw.

## One rectangle of prices and levels

Write $B_b^\rho(l)$ for the largest shifted offer at cut $b$ through a station whose label is $B$. Then $Z_b(l)=\max(C_b^A(l),B_b^\rho(l))$. Fix positive $s$. For each block choose a price $l_0$ and level $u_0$ from its exterior, with the rectangle of side $s$ above them inside $\mathcal D$. Put

$$
 p_{ab}=P_{ab}\{C_a^A(l_0+s)>u_0+s,\ C_b^A(l_0)\leq u_0\},\qquad
 q_{ab}=P_{ab}\{B_b^\rho(l_0+s)>u_0\}\,.
 \tag{CB3}
$$

**Proved.** The first term on the right of (CB2) can be chosen to give at least

$$
 s^2\sum_{[a,b)}\mathbb E(p_{ab}-q_{ab})_+\,.
 \tag{CB4}
$$

Indeed $C_a^A,C_b^A$ decrease with the price, and $B_b^\rho$ increases. The first event in (CB3) gives an unshifted left offer above the level at $a$ and no such offer at $b$ throughout the rectangle. Moreover $C_b^A\leq C_a^A$ pointwise. Subtract the probability of a shifted right offer at $b$, and keep the rectangle only when the difference is positive.

The displacement need only separate the searches on the fine intervals. There is no corresponding separation condition on the whole block used to gain (CB4). The partition may be chosen differently for each displacement. A block may contain many fine intervals even for the polymer, where the passage from the exact partition function to the maximum over cuts incurs the cost on page 7.

## Consequence for the width

Let $S_t$ be a height scale and $W_t$ a spatial scale, both positive. Fix a single row $U$ at horizon $N$. Write $V(k)=\mathbb E(U(k)-U(0))^2$ for the second moment of a spatial difference. Use singleton groups $0,k$ with zero price. Fix an integer $m$ and take $k=k_0+j\rho$ for $0\leq j<m$, where $k_0>0$.

**Conditional on the following estimates.** Suppose the average over these $m$ gaps of the right side of (CB4) less the two error terms of (CB2) is at least $c S_r^2$, and $V(k_0+m\rho)\leq C S_N^2$. If $m\geq c'W_N/W_r$, then

$$
 \frac{S_N^2}{W_N}\geq\frac{2cc'}{C}\frac{S_r^2}{W_r}\,.
 \tag{CB5}
$$

This follows by adding the $m$ inequalities and using $V(k_0)\geq0$. An average over the gaps is enough. The same proof permits a sum of lower bounds at different displacements along a partition of the spatial interval.

**Remaining estimate.** A meeting of two high paths can supply the event defining $p_{ab}$. It alone does not bound $q_{ab}$. The shifted group may use a different station far from the meeting. To apply (CB5) one needs to control this alternative as well as the probability of having a strict margin on the incoming side. The positivity of a uniform constant in (CB5) is open here.

**Numerical checks.** [Exact enumeration](../verification/check_blocks.py) verifies 4,704 conditional exceedance inequalities on a two-step Bernoulli lattice for three success probabilities and both partitions of the time interval. Rectangles of side $1/4$ in the partition into two single steps give strictly positive lower bounds $1/1024$, $1/729$ and $1/15625$ at probabilities $1/2$, $1/3$ and $4/5$. The same search with the entire two-step block gives zero. This distinguishes the sufficient test (CB3) from the full comparison (CB2).
