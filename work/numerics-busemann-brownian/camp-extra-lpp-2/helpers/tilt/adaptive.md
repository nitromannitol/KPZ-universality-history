# Independent terminal profiles for the coalescence estimate

Use the independent uniform model, fixed direction $t_*$, levels $v_x(r)=(x,r-x)$ and path pair from [the coalescence note](coalescence.md). Thus $p_T$ is the probability of no meeting in the first $T$ steps of the two recovering paths from $v_0(0),v_1(0)$. Let $B$ denote the directional cocycle, $\mu$ its mean vector, $\bar B(x,y)=B(x,y)-\mu\cdot(y-x)$ and $v(n)=\mathbb E\bar B(0,ne_1)^2$. Write $s(x)=x_1-t_*(x_1+x_2)$ and $R(\pi)$ for the path weight omitting the last vertex minus $\mu$ applied to the displacement.

**Theorem 1.** Conditional on the variance bound
$$
 v(n)\leq C_0 n \quad(n\geq1)
\tag{TA1}
$$
and the uniform path estimate [(UR3)](../../results/paths/proof.md), together with its lower bound for free maxima. For every positive integer $T$,
$$
 p_T\leq C(C_0) T^{-4/9}\log^{24}(2T)\,.
\tag{TA2}
$$

The path input is the lead's author claim using (TA1), [01](../../main/results/01-moments/proof.md) and the fixed-cone estimate [corner, (DC12)](../../main/notes/corner/REPORT.md). It includes the antidiagonal estimate (UR5),
$$
 \left\|\max_{|i|\leq l}|\bar B(x,x+i(1,-1))|\right\|_2
 \leq C\sqrt l\log^2(2l)
\tag{TA3}
$$
for each deterministic $x$ and integer $l\geq1$. The proof uses the test of [Sections 1 and 2 of the coalescence note](coalescence.md). Here the cell of starts is shorter and the test has a larger width. A fresh copy of the terminal cocycle separates the choice of width from the estimates on each intermediate level. Replacing the cocycle in the comparisons costs its excess over the weight of a whole path only once, by nonnegativity and additivity.

## 1. A cell of starts and terminal oscillations

Let $T$ be sufficiently large. Set
$$
 H=\log(2T),\qquad D=T^{1/3}H^{32},\qquad
 L=\lceil T^{2/3}H^{17}\rceil,\qquad W_*=T^{4/9}H^{-24}\,.
$$
We have $D\leq L^2/(TH^2)\leq4D$ and $L\leq T$. Use the bounds of the path estimate with exponent $20$ and a polynomial box containing all segments from $v_x(0)$, $0\leq x\leq L$, through level $T$. Outside an event of probability $O(T^{-10})$, every segment in the box from $a$ to $b$ with at most $T$ steps has reward at most
$$
 C D - c\,\frac{(s(b)-s(a))^2}{TH^2}\,.
\tag{TA4}
$$
For each of the starts there is a path to level $T$ of reward at least $-CD$ with transverse displacement at most $CL$. Only the levels below $T$ are used in these requirements.

Let $z_j=v_j(T)$, $b_0=\lfloor t_* T\rfloor$ and $F(j)=\bar B(z_{b_0},z_j)$. For dyadic $u\geq1$ let $E(u)$ be the event
$$
 |F(j)|\leq uD+\frac c{16}\frac{(j-b_0)^2}{T H^2}\qquad(0\leq j\leq2T)\,.
\tag{TA5}
$$
This event uses only weights at levels at least $T$. By (TA3),
$$
 \mathbb P(E(u)^c)\leq C u^{-3/2}\,.
\tag{TA6}
$$
Indeed on $|j-b_0|\leq L\sqrt u$ the probability cost is at most $C L\sqrt u H^4/(uD)^2\leq C u^{-3/2}$. On dyadic annuli of inner radius $2^k L\sqrt u$ the numerator gains a factor $2^{k+1}$ while the squared threshold gains at least $c'2^{4k}$. Sum geometrically through the last nonempty annulus. The use of $H$ in the logarithm is justified by restricting intervals to radius at most $2T$.

Let $P_x$ denote the recovering path from $v_x(0)$. Put $K_x=P_x(T)_1$. For every start in the cell, on $E(u)$ and the path event of this section we have
$$
 \begin{aligned}
 \bar B(v_x(0),z_{b_0})&=\max_{\pi}\{R(\pi)-F(\pi(T)_1)\}
                   =R(P_x)-F(K_x),\\
 |\bar B(v_x(0),z_{b_0})|+|R(P_x)|&\leq C_1 uD,\qquad
 |s(P_x(r))|\leq C_1 L\sqrt u\quad(0\leq r\leq T)\,.
 \end{aligned}
\tag{TA7}
$$
The maxima are over all length $T$ paths from $v_x(0)$. The first equality is by domination and recovery. The free path at that start has $|j-b_0|\leq C'L$ at its end, giving a lower bound $-C uD$ on the maximum by (TA5). For every candidate ending at $z_j$, (TA4) and $(j-b_0-(x+t_*T-b_0))^2\geq (j-b_0)^2/2-(L+1)^2$ give an upper bound
$$
 C uD-\frac{c}{4}\frac{(j-b_0)^2}{TH^2}
$$
on the candidate score including $-F(j)$. Thus $|K_x-b_0|\leq C L\sqrt u$. By (TA5) and the first line of (TA7) the reward lies between $-C uD$ and $CD$. Split this same path at level $r$, use (TA4) on both pieces and keep the quadratic penalty on the first piece. This gives the displacement bound in (TA7).

Let $E_u$ be the event that $u$ is the first dyadic number for which $E(u)$ holds, and let $\rho_u=\mathbb P(E_u)$. By (TA6), $\rho_u\leq C u^{-3/2}$. It suffices to use $u\leq T^{1/3}$, since failure of selection up to that cutoff has probability at most $C T^{-1/2}$.

## 2. Simultaneous tests

For each such $u$ take $w$ to be the largest dyadic integer at most $W_*u^{-2/3}$. These widths exist for large $T$. Put
$$
 m=\lceil w^2 H^6\rceil,\qquad
 N=\lfloor T/m\rfloor,\qquad \Delta=\sqrt{m/w}\,.
$$
Then $T^{1/3}\leq m\leq T$ for sufficiently large $T$, uniformly over the choices. In fact $w\geq T^{2/9}H^{-24}/2$. Also
$$
 N\Delta\geq c_2\,T/(w^{3/2}H^3)\geq c_2 uD H\,.
\tag{TA8}
$$
Use the deterministic partition of $[0,T]$ into $N$ nearly equal pieces as in Section 1 of the coalescence note and use $h_i=\mu$. The segment scores $d_i$ of the proposed path $P$ are its individual rewards $R$. The first bound in (TC5) is replaced by
$$
 d_i\leq C_2 m^{1/3}H^{31}\,.
\tag{TA9}
$$
This holds simultaneously for every path in the cell, every interval and every scale, outside an event of probability at most $C T^{-10}$. Indeed use (UR3) at length $2m$ in the box of radius $(2m)^4$ with probability exponent $60$, then sum over $O(H)$ choices. The lower bound in (TC5) holds for every recovering path from this cell on $E_u$ and the event of Section 1 by (TA7), (TA8).

For clarity, the modifications to (TC6) and (TC9) are as follows. Use the same active indices $J=\{i:d_i\geq-2\Delta\}$, weights $b_i=2\Delta+(d_i)^+$ and candidate radii $R_i=\lceil wb_i/\Delta\rceil$. For a fixed proposed path and interval, the family of allowed disjoint segments has centered maximum $G_i$. Both endpoints are within $R_i$ of the proposed ones and the mean distance is at most $R_i$. By (TA3), $\mathbb E G_i\leq C\sqrt{R_i} H^2\leq b_i/16$ for all sufficiently large $T$, since $\Delta\geq \sqrt w H^3$ and the radii are polynomial in $T$. The rest of Lemma 2 of the coalescence note uses only $m\geq w$, $\Delta^2=m/w$ and $m\to\infty$, giving (TC6) with a fixed success probability $c_3>0$.

For the weighted Chernoff argument we have $b_i\leq C m^{1/3}H^{31}$ by (TA9), using $\Delta\leq C m^{1/3}H^{31}$. The exponent is bounded below by a constant times
$$
 \frac{N\Delta}{m^{1/3}H^{31}}\geq c_4\,\frac{T}{w^{13/6} H^{36}}\geq c_4 T^{1/27}
$$
for large $T$ by the width bound. For each deterministic proposed path the upper and lower score requirements use only weights on that path. The Harris comparison and sum over paths in Lemma 3 of the coalescence note therefore apply. Thus except with probability at most $CT^{-10}$, whenever these score requirements hold,
$$
 \sum_{i\in J} b_i\mathbf1_{\{G_i\leq d_i-b_i/4\}}\geq c_5 N\Delta
\tag{TA10}
$$
simultaneously for all $u$ in the range and all recovering paths from the cell. The probability estimate is unconditional. In particular the selection event $E_u$ was never inserted into the off-path weight comparison.

## 3. Replacing the endpoint errors

Use a second environment with the same weights below level $T$ and independent fresh weights from level $T$ up. Denote its cocycle by $B'$ and the corresponding terminal event of (TA5) by $E'(u)$. Fix a dyadic $u_0$ with $\mathbb P(E'(u_0))\geq1/2$ by (TA6). This event is independent of the original environment. Moreover the entire second environment is independent of the original $E_u$.

For every original recovering path $Q=P_x$ from the cell, on $E_u\cap E'(u_0)$ and the good event of Section 1,
$$
 0\leq \bar B'(Q(0),Q(T))-R(Q)\leq C_3 uD\,.
\tag{TA11}
$$
Indeed the first inequality is domination since weights below level $T$ agree. For the upper bound, the maximum representation in (TA7) for the fresh profile has upper bound $C u_0D$ by the proof there. Its profile value $F'(Q(T)_1)$ has magnitude at most $C(u+u_0)D$ by (TA5) in the fresh field and the original endpoint displacement bound. Use additivity and the lower bound on $R(Q)$ in (TA7).

Consider a surviving pair $P=P_x$, $Q=P_{x-1}$, $1\leq x\leq L$. Write $g_x(r)=P(r)_1-Q(r)_1$, $e'_x(r)=|\bar B'(Q(r),P(r))|$ and let $U_{x,i}$ be the sum of the endpoint gaps and the mean gap in interval $i$ as in (TC13). For any index counted in (TA10) where $Q$ is a candidate, let $d_i^Q$ be its reward, and let $d_i^{P'},d_i^{Q'}$ be the fresh centered cocycle over the respective original endpoints of these segments. Then
$$
 b_i/4\leq d_i-d_i^Q
 \leq d_i^{P'}-d_i^{Q'}+(d_i^{Q'}-d_i^Q)
 \leq e'_x(a_i)+e'_x(a_{i+1})+(d_i^{Q'}-d_i^Q)\,.
$$
The second inequality uses domination of the original $P$ segment by the fresh cocycle, and the third uses additivity. Every excess $d_i^{Q'}-d_i^Q$ is nonnegative. Thus the sum of these excesses even over a selected subset of intervals is bounded by the full left side of (TA11) for $Q$. When $Q$ is not a candidate, charge $b_i\leq (\Delta/w) U_{x,i}$ as in (TC13). By (TA8) the term $4C_3 uD$ is at most $c_5N\Delta/2$ for all sufficiently large $T$. Summing shows
$$
 c_6 N\Delta
 \leq \frac{\Delta}{w}\sum_i U_{x,i}
      +4\sum_i \big(e'_x(a_i)+e'_x(a_{i+1})\big)\,.
\tag{TA12}
$$
This holds on $E_u\cap E'(u_0)$ and the simultaneous good events in Sections 1 and 2.

## 4. Averaging the fresh endpoint errors

Let $\mathcal S_u$ contain those $1\leq x\leq L$ whose pair survives, for which the original event $E_u$ and all the good events of Sections 1 and 2 hold. Put $q_u=L^{-1}\mathbb E|\mathcal S_u|$. At each deterministic level $r$ the intervals with endpoints $P_{x-1}(r),P_x(r)$ have disjoint interiors by order and coalescence. All selected intervals lie in a deterministic interval of horizontal length at most $C L\sqrt u$ by (TA7). In particular
$$
 \frac1L\mathbb E\sum_{x\in\mathcal S_u} U_{x,i}
 \leq C\sqrt u\,\rho_u\,.
\tag{TA13}
$$

We claim
$$
 \frac1L\mathbb E\sum_{x\in\mathcal S_u} e'_x(r)
 \leq C H^3 u^{1/4}\sqrt{\rho_u q_u}\,.
\tag{TA14}
$$
For dyadic $l\leq C L\sqrt u$ group the selected intervals with lengths in $[l,2l)$. At most one has its left end in each cell $[jl,(j+1)l)$. There are at most $C L\sqrt u/l$ relevant cells. For a cell with such an interval the cost is at most $Y_j$, twice the maximum absolute prefix of the fresh centered cocycle on this level starting at coordinate $jl$ over lengths up to $3l$. Its second moment is at most $C l H^4$ by (TA3). In addition $Y_j$ is independent of $E_u$, so
$$
 \mathbb E[Y_j^2\mathbf1_{E_u}]\leq C l H^4 \rho_u\,.
$$
Cauchy–Schwarz over the deterministic list of cells and expectation now bounds the normalized cost at this scale by
$$
 L^{-1}\big(C L\sqrt u H^4\rho_u\big)^{1/2}
                 (L q_u)^{1/2}\,.
$$
Indeed the sum of indicators of selected cells is bounded by $|\mathcal S_u|$, and every such indicator implies $E_u$. No conditional independence of the selection of the interval itself is needed. Sum over $O(H)$ lengths to prove (TA14).

Sum (TA12) over $\mathcal S_u$ on $E'(u_0)$, then take expectations. On the left use independence of this fresh event from the original field. On the right drop its indicator and apply (TA13), (TA14) at all deterministic partition points for this $u$. Divide by $L N\Delta$ and use $\Delta\geq\sqrt w H^3$ to get
$$
 q_u\leq C\frac{\sqrt u\,\rho_u}{w}
       + C\frac{u^{1/4}\sqrt{\rho_u q_u}}{\sqrt w}
 \leq \tfrac12 q_u+C'\frac{\sqrt u\,\rho_u}{w}\,.
$$
Since $w\geq W_*u^{-2/3}/2$, it follows that
$$
 \sum_{u\leq T^{1/3}\ {\rm dyadic}} q_u
 \leq \frac{C}{W_*}\sum_{u\geq1\ {\rm dyadic}}u^{7/6}\rho_u
 \leq \frac{C'}{W_*}
$$
by (TA6). The expected number of surviving adjacent pairs from the cell divided by $L$ is $p_T$ by stationarity. The omitted events cost at most $C T^{-1/2}+CT^{-10}$. This proves (TA2) after increasing the constant for bounded $T$. $\square$

## 5. The conditional finite-history criterion

Write $I_i=B(ie_1,(i+1)e_1)$. Fix either $Z_i=I_{i-1}$ or $Z_i=I_{-i}$ and put $U_n=\sum_{i=1}^n(Z_i-\mu_1)$, $\mathcal P_m=\sigma(Z_i:1-m\leq i\leq0)$, $\mathcal P=\sigma(Z_i:i\leq0)$.

**Corollary 2.** Conditional on the path input of Theorem 1 under (TA1). Suppose there are $0\leq a\leq1/3$, $K<\infty$ with
$$
 \|\mathbb E[U_n\mid\mathcal P_{m(n)}]\|_2\leq K n^a
 \quad\text{for every dyadic }n\geq1,\qquad
 m(n)=\max(n,\lceil n^{9/4}\log^{84}(2n)\rceil)\,.
\tag{TA15}
$$
Then the natural series $\sum_{n\geq1} n^{-3/2}\|\mathbb E[U_n\mid\mathcal P]\|_2$ converges. The horizontal process has a positive Brownian functional limit with [04, (P2)](../../main/results/04-spread/proof.md) for $a<1/3$, and additionally [the endpoint result, (CP1)](../../results/endpoint/proof.md) if $a=1/3$.

Proof. Since $m(n)\geq n$, the adjacent estimate (J2) in [the implication note](../../results/implication.md) bounds
$$
 \left|\sqrt{v(2n)/(2n)}-\sqrt{v(n)/n}\right|
 \leq K n^{a-1/2}
$$
on the dyadics. Thus $v(n)\leq C n$ there and hence at all lengths by binary decomposition. Apply Theorem 1. Step 2 of [the coalescence note, Corollary 4](coalescence.md) uses the probability estimate only in the run count and the conditional per-site information. With (TA2) the expected run count over $k$ sites at height $\lfloor k/4\rfloor$ is at most $C k^{5/9}\log^{24}(2k)$ and the conditional per-site cost at distance $d$ is at most $C d^{-4/9}\log^{25}(2d)$, using $\delta=T^{-4/9}$ in [(EN1)](../../results/information/proof.md). The same dyadic recursion and decreasing entropy differences give
$$
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
 \leq C n m^{-4/9}\log^{25}(2m)\,.
$$
At $m=m(n)$ this is $O(\log^{-37/3}(2n))$.

Repeat the moment estimate in Steps 1 and 3 of Corollary 4 there at $p'=21/8$. For $n=2^k$ use base block size $r_0=2^{\lceil 4k/9\rceil}$ so every $r\geq r_0$ has available history at least $n$, enlarging the constant at the first few lengths. The normalized recurrence is
$$
 D_k\leq \sqrt{13/8}\,D_{\lceil4k/9\rceil}+C,\qquad D_k=2^{-k/2}\|U_{2^k}\|_{p'}\,.
$$
It yields $\|U_n\|_{p'}\leq C\sqrt n\log^\lambda(2n)$ at dyadic lengths, where $\lambda=\log(13/8)/(2\log(9/4))<1/3$. Indeed iterating $k\mapsto\lceil4k/9\rceil$ enters a bounded set after at most $\lceil\log_{9/4} k\rceil$ iterations by summing the rounding errors geometrically. The information truncation of [the finite-history argument, Step 3](../../results/information/finite.md) therefore gives
$$
 \frac{\|\mathbb E[U_n\mid\mathcal P]\|_2}{\sqrt n}
 \leq K n^{a-1/2}+C \log^{\lambda-(37/3)(5/42)}(2n)\,.
$$
The logarithmic exponent is less than $-1$. Summability and the stated positive limit follow exactly as at the end of Corollary 4 in the coalescence note. $\square$

**Remaining estimate.** The finite-history bound (TA15) is open. Only its implication has been proved, and (TA2) itself uses the variance consequence of that bound.
