# Number of stationary rays at the ordinary transverse scale

Take the independent uniform model under [(DL1)](balanced.md) on a compact interval of slope labels. We use the horizontal mean $p=\mu_1$ in a compact subinterval of the interior of the corresponding range. There are constants $c,C>0$ and $0<\beta<1$ with
$$
 c n^\beta\leq\mathbb E|S_n|\leq C n^\beta\qquad(n\geq1)
$$
at every label in the original interval. Write $A_m,w_m,j_m,R_i^m(y),U_i^m$ for the ordinary costs, width, minimizing displacement and centered rewards of [the growth argument](growth.md). Let $\gamma_x(T)$ be the recovering path position after $T$ steps from $x$, $K_m(i)$ the first entrance column on row $m$ of the path from $(i,0)$, and $b=(1,-1)$.

**Theorem 25. Author proof under (DL1), pending check.** For each $D>0$ and finite $q\geq1$ both counts
$$
 \begin{aligned}
 Y_T(D)&=\#\{K_T(i): 0\leq i\leq D w_T,\ i\in\mathbb Z\},\\
 Z_T(D)&=\#\{\gamma_{i b}(T): 0\leq i\leq D w_T,\ i\in\mathbb Z\}
 \end{aligned}
$$
are bounded in $L^q$ uniformly over all integers $T\geq1$ and the specified compact set of horizontal means. For every integer $n\geq1$,
$$
 \begin{aligned}
 \mathbb P\{K_T(0)\ne K_T(n)\}&\asymp\min(1,n/w_T),\\
 \mathbb P\{\gamma_0(T)\ne\gamma_{n b}(T)\}&\asymp\min(1,n/w_T).
 \end{aligned}
 \tag{DN10}
$$
The constants are independent of $T,n$. For $\beta=1/2$ at the two-sided quadratic point selected in [Theorem 21](balanced.md), $w_T\asymp T^{2/3}$. Thus the adjacent probability has order $T^{-2/3}$ there, conditionally.

The inputs are [(DL5)](balanced.md), [the all-height tube estimate](../moments/allscales.md) from (BX3), [the uniform stationary moments (MV38)](../moments/linear.md), and [the simultaneous negative event (DK7)](barriers.md). The last input bounds the chance of any path with relatively high score in a small slab strictly away from one. Disjoint paths of sufficient total score yield many disjoint high segments in one slab, allowing disjoint occurrence to give the count bound directly.


## Proof

**Step 1. The relevant stationary segments, author proof under (DL1).** Use height $m$ and abbreviate $w=w_m,A=A_m$. For any $R\geq1$, except for probability $C_s R^{-s}$ for every fixed $s>0$, simultaneously for all integer starts $0\leq i\leq D w$ the following holds.
$$
 R_i^m(K_m(i))\geq-C_1 R A,\qquad
 |x-r j_m/m|\leq C_1 R w
 \quad\text{at every visited }(x,r),\ 0\leq r\leq m,
 \tag{DN11}
$$
where on row $m$ only the first entrance is considered.

Indeed put
$$
 H(y)=-B((j_m,m),(y,m))+\mu_1(y-j_m),\qquad
 F_i=\max_{y\geq i}\{R_i^m(y)+H(y)\}.
$$
By [15, (AT12)](../../results/15-all-lengths/proof.md) the maximizing terminal is $K_m(i)$ and $F_i-F_0=-S_i$. Since $F_0\geq R_0^m(j_m)$, (AT5) and (MV38) give $\min_i F_i\geq-C R A$ up to the indicated error, using $A\asymp w^\beta$. For any fixed $a>0$ we have, with the same kind of error,
$$
 |H(y)|\leq A(R+a|y-j_m|/w)\qquad(y\in\mathbb Z).
$$
In fact by (MV38) and stationarity the $q$th norm of the maximum on either side out to distance $2^j w$ is at most $C_q 2^{j\beta} A$. For the negative indices translate to the left endpoint and subtract a final value. At radius $w$ use the threshold $R A$, then on annuli $2^j w\leq|y-j_m|\leq2^{j+1}w$ sum the bounds $C_q(2^{j\beta}/(R+a2^j))^q$ for $j\geq0$. The result is $C_{q,a} R^{-q(1-\beta)}$, sufficient with $q$ large.

Cover the starts by a bounded number of intervals of length $w$ and use (BX3) at height $m$. Up to an exponentially small probability in $R$, every path from these starts through the first $m$ rows has score divided by $A$ at most
$$
 C R-c\max_{(x,r)} |x-rj_m/m|/w .
$$
The final vertical step can be included in the last maximum by boundedness of $j_m/m$, increasing $C$. Take $a<c/2$ in the preceding profile estimate. On each recovering path the score plus the upper height equals $F_i$. Combining the estimates gives the displacement bound and then the score bound in (DN11).


**Step 2. A disjoint occurrence bound, author proof under (DL1).** Suppose $Y_m(D)\geq k$. Necessarily $k\leq D w+1$. Select one start for each of $k$ different first entrances on row $m$. The corresponding paths through rows $[0,m)$ are vertex-disjoint. Otherwise two paths from a common vertex before reaching row $m$ would continue identically by uniqueness of recovery. This uniqueness holds almost surely by [09, Step 1](../../results/09-labels/proof.md).

It suffices to consider large integers $k$. Set
$$
 0<\epsilon<\min(1/16,(1-\beta)/8),\qquad
 R=k^\epsilon,\qquad L=\lceil k^{1/4}\rceil .
$$
Work on (DN11). Divide the $m$ rows into $L$ consecutive slabs of sizes $h_i$ equal to $h=\lfloor m/L\rfloor$ or $h+1$. The smallest height tends to infinity uniformly as $k\to\infty$ since $w\leq C m$ by (DH4). At the first row of each slab, the allowed interval of columns in (DN11) can be covered by at most $C R L$ deterministic intervals of length at most $w_{h_i}$, called cells here. Indeed (DL5) gives $w/w_{h_i}\leq C L$, and also
$$
 c A_h\leq A_{h_i}\leq C A_h,\qquad A/A_h\leq C L^\beta .
$$
By (BX3), except for probability $C R L^2 e^{-c k^{1/8}}$ all path segments beginning in these cells and continuing through their respective slabs have score at most $k^{1/8} A_{h_i}$. Use first entrances at each boundary, omitting the next slab's initial vertex from the preceding segment.

For each of the $k$ selected paths let $l$ count the slabs where its score exceeds $-A_{h_i}$. On the event of all these bounds, (DN11) gives
$$
 -C R L^\beta A_h\leq C l k^{1/8} A_h-c(L-l)A_h .
$$
Since $R L^\beta=o(L)$, this implies $l\geq c' L k^{-1/8}$ for sufficiently large $k$. Hence there is one slab with at least $c' k^{7/8}$ such high segments. Within one cell of that slab there are at least
$$
 c'' k^{7/8}/(R L)\geq k^{1/2}
$$
of these segments, by the choice of $\epsilon$. Assign a segment to the first cell containing its starting vertex if needed.

In any specified cell the event of one path through the slab from that cell with score strictly greater than $-A_{h_i}$ is increasing. Its probability is at most $1-p_*$ for some uniform $p_*>0$ by (DK7) with both parameters one. The probability of at least $j$ vertex-disjoint such paths is therefore at most $(1-p_*)^j$ by the increasing-event disjoint occurrence inequality, as in [17, the box estimates, Step 2](../../results/17-variance-power/boxes.md). For finite column cutoffs one can truncate the independent uniforms from below in binary digits. Each path of sufficient score witnesses the truncated event using only its vertices. Apply the inequality to the finite disjoint witnesses, let the number of digits tend to infinity using the strict threshold and exhaust the finite columns. Summing over cells yields
$$
 \mathbb P\{Y_m(D)\geq k\}\leq
 C_s k^{-\epsilon s}+ C R L^2
 \left(e^{-c k^{1/8}}+(1-p_*)^{\lfloor k^{1/2}\rfloor}\right).
 \tag{DN12}
$$
Taking $s$ arbitrarily large proves the asserted horizontal count moments.


**Step 3. Transfer to the antidiagonal, author proof under (DL1).** Put $m=\lfloor \tau T/4\rfloor$, where the directions in use all have vertical fraction at least $\tau>0$. It suffices to work with large $T$. The estimate (DL5) gives $w_T=o(T)$ uniformly and $w_T\asymp w_m$. Except for probability $C_N w_T^{-N}$ for every fixed $N>0$, the paths from $(i,-i)$, $0\leq i\leq D w_T$, all reach row zero at columns at most $C w_T$ and all reach row $m$ by level $T$. For the first claim use a number of steps $\lceil C' w_T\rceil$ with $C'$ large enough that a vertical fraction of $\tau/2$ suffices to reach row zero. For the second, a vertical fraction of $\tau/2$ at step $T$ suffices. Apply [09, (L1)](../../results/09-labels/proof.md) and sum over starts. The fixed-aperture estimate near the horizontal axis is uniform by ordering the paths against the extreme fixed label as in the proof of [the estimate (DA10)](windows.md).

On this event, paths with the same entrance on row $m$ agree by level $T$ by uniqueness of continuation. Since their entrances on row zero are in the stated interval, the number of distinct positions at level $T$ is bounded by $Y_m(C'')$ for a fixed $C''$. On the exceptional event it is at most $1+D w_T$. This proves the moments for $Z_T(D)$.

**Step 4. The two-start probabilities, author proof under (DL1).** On each of the two starting lines the observed columns are nondecreasing in the starting index by planarity. Hence the number of distinct columns on $w_T+1$ consecutive starts is one plus the number of changes across the $w_T$ adjacent pairs. Translation invariance and the two count estimates give the upper bounds for adjacent pairs, and the union bound proves both upper bounds in (DN10).

For the first lower bound, (DN11) at one start and horizontal translation give
$$
 \mathbb P(|K_T(i)-i-j_T|>C w_T)<1/8
$$
for sufficiently large fixed $C$ at each fixed start uniformly. Thus starts at separation greater than $2C w_T$ have different entrances with probability at least $3/4$. For each $n$ partition the separation $n(1+\lfloor2C w_T/n\rfloor)$ into that many steps of size $n$. The union bound and stationarity give the first lower estimate.

For adjacent antidiagonal starts, translating the two horizontal starts to $0,e_1$ gives
$$
 \mathbb P\{K_{T+2}(0)\ne K_{T+2}(1)\}
 \leq\mathbb P\{\gamma_0(T)\ne\gamma_b(T)\}
$$
as in (DA9). Indeed the ray from zero continues from $e_1$ or $e_2$, and any meeting of the two rays from those sites by step $T$ precedes row $T+2$. To get the lower bound at larger distances we use the following direct analogue. At level $n$, the ray from zero lies between $n e_2,n e_1$. A meeting of the rays from these two sites within $T$ steps forces the ray from zero to have merged with them by that time. Their meeting has height at most $T$ since the rightmost path started on row zero. Hence
$$
 \mathbb P\{K_{T+1}(0)\ne K_{T+1}(n)\}
 \leq\mathbb P\{\gamma_0(T)\ne\gamma_{n b}(T)\}.
$$
Use the first lower bound and $w_{T+1}\asymp w_T$. This completes (DN10).

## Scope

The count estimate allows close distinct rays. It does not give independence of the boundary increments on opposite sides of any single path, and in particular it does not supply the signed covariance or the Brownian limit.

