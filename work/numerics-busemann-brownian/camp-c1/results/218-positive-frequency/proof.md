# A positive proportion of confined levels in both center experiments

Assume **(UM1)** of [139](../139-one-moment/proof.md) on an open set, with compact uniformity as in [217](../217-volume-count/proof.md) and the full weight hypotheses there. No (VS1) is assumed. Use the ordinary meeting and successful displaced source measures of [188](../188-exterior-upper/proof.md) at separation $k$, with the lower-index tie rule and all background weights retained. Write $T_j,W_j,A_j,R_j,V_j$ as in 216 and
$$
       N=\log_2 k,\qquad Q=\log_2 t_*,\qquad W_{t_*}(d)=k .
$$
In particular $N\le Q\le 2N+C$ by the scales of 139. Take exact-shear grid cells as in [197](../197-slack-band/proof.md), of time length $T_j/8$ and transverse length $2^{\lfloor\log_2 W_j\rfloor}/64$ with integer centers by rounding. A shear error of $o(W_j/T_j)$ per level is also allowed, using the true shear for local coordinates. The origin of each grid can be arbitrary and deterministic.

**Theorem.** There are constants $\delta_*,c_*>0$ such that for any fixed $0<g<1/2$, $0<b<\delta_*g$, at large $k$ at least $c_* g N$ of the integer levels in
$$
                   Q-gN\le j<Q-bN                         \tag{PF1}
$$
satisfy (EU1) of 188 with a fixed bound $B_0$. They can also be required to pass the additional tests in 188 for the estimates (EU2), with any sufficiently large fixed fresh radius. These assertions hold except on probability and mass $C k^{-c}$ in the two experiments for some $c>0$. One can add further tests with sufficiently small fractional losses on this band at such cost. The statement concerns a full interval of levels, and substantial losses within it are allowed.

## 1. Which levels are examined

Fix $g,b$ with $b$ sufficiently small compared with $g$. Take $0<\chi<\xi b/10$ sufficiently small. Keep the centers
$$
      t_* k^{-\chi/4}\le\tau\le t_* k^{\chi/4},\qquad
                     |i_O+v\tau|\le k^{1+\chi}.             \tag{PF2}
$$
This costs $O(k^{-c_\chi})$ by [184, (NP2)](../184-natural-position/proof.md) with its parameter $n=k$. Take
$$
          n=\lfloor Q-bN\rfloor,\quad u=\lceil Q-gN\rceil,
                      \quad s=\lceil\zeta N\rceil
$$
for sufficiently small fixed $\zeta>0$. We use all the indices $s\le j<n$, in particular $[u,n)$ in (PF1). The number of cells at $p\in[s,n)$ meeting (PF2) is at most
$$
            C\,2^{(2b+2\chi)N} V_n/V_p .                   \tag{PF3}
$$
Indeed there are at most $C t_* k^{\chi/4}/T_p$ time intervals and in each one at most $C k^{1+\chi}/W_p$ transverse intervals. The shear error over one such time interval is $o(W_p)$, irrespective of a larger accumulated shift up to that interval. Use $t_* k/V_n\le C k^{2b}$ by $R_n\ge k/t_*$. All the cells used are in a polynomial box. The required cuts $4T_j$ after their centers precede the terminals, and an initial cut at age $\lceil k^6\rceil$ is early enough.

For any one of these cells at $p$ take its center in the time and true transverse coordinates for the reference $(t_0,y_0)$ of 217, with $m=p$ initially. The center vertex of the experiment and the possible two marks and common parent all fit into (VC1), allowing the shifts by one step. The common path traced into the past starts at the ordinary meeting or the common parent. It is a stationary leftmost geodesic with limiting physical velocity $v$, by [117](../117-limits/proof.md) and strict concavity from [149](../149-strict/proof.md). This holds simultaneously for the countably many possible starts. It holds also under the source integrals since before alteration we have ordinary stationary paths. On the other side the two paths to the terminals from the meeting or marks are ordinary leftmost on all their subintervals. For $j<n$ the endpoint test of (VC4) is satisfied since
$$
           R_j \tau\ge R_n \tau
              \ge c k^{1+\xi b-\chi/4}\gg k^{1+\chi} .      \tag{PF4}
$$
Here (G2) bounds $W_n/k$ from below by $c(T_n/t_*)^{1-\xi}$. The tested endpoint distance from $y_0$ is at most $3 k^{1+\chi}$ and $\tau\ge10 T_j$. The claim continues to hold for the same reference coordinates but the larger reference index $m\ge p$, $m\le j$. This changes the shifted reference vertices of the tests, retaining the path origins in (VC1).

Thus at every level $m\le j<n$ passing the comparisons of 217, (EU1) holds for the **actual cell of the center at $j$**, with a fixed $B_0$. The reference transverse coordinate differs from the actual vertex's by at most $W_p$, and that of the cell at $j$ by another at most $W_j/32$ from the vertex's. The time ranges needed in the cell, including the possible source step, fit inside the allowance $10T_j$. We may include the segment up to $4T_j$ on the earlier side as well.

## 2. Summation at a finer passing level

Let $c_0,c_1'>0$ be the constants $c,c'$ of (VC2). Fix the comparison parameters accordingly, including $L$, and hence $B_0$ as above. Choose $\eta>0$ with $2\eta<c_0/4$. Impose the additional tests in 188 for $s\le j<n$ with a loss of at most $\eta g N$ levels, by choosing their fractional allowance small enough and the fixed radius $D$ sufficiently large. This costs at most $C k^{-1}$ on the retained centers, for example, by that theorem. Call a level successful in this proof when it passes these additional tests and has (EU1) with $B_0$, including the possible extension just mentioned. By (EU2) its fixed-exterior integral, in either experiment, is at most $C$ at each cell. The bound still holds given all background data outside the fresh box, including the earlier weights generating the pinned profile, and with an independent product continuation past time zero. Indeed the integral in 188 uses only the pinned profile, the exterior through the terminals and the fresh weights. Any further restriction on the realizations, including on the earlier arm, can only reduce it.

Suppose there are fewer than $\eta g N$ successful levels in $[u,n)$. Take the largest successful $p$ in $[s,u)$ if there is one. In the absence of any use $p=s$ and distinguish this case. For the cell at $p$ use the preceding reference with
$$
                    m=p+H_0 ,
$$
where $H_0\ge1$ is a fixed integer large enough that (VC3) at $j\ge m$ is entirely outside the fresh box of radius $D$ at $p$, possible by (G2). In both cases $n-m\ge g N/2$ at large $k$ by making $b<g/4$. In $[m,n)$ at most $2\eta g N$ levels can pass the comparisons. Each such level has (EU1) by §1 and must either be successful or be lost to the additional tests. There are no successful indices between $p$ and $u$ exclusive.

We have obtained a necessary condition on the background array outside the fresh box at $p$. By (VC2) its **product probability** for that fixed reference is bounded by
$$
                   C\,2^{-c_1' g N/2}\, V_m/V_n .            \tag{PF5}
$$
All comparisons are ordinary, with weights at a possible mark supplied by the unused background there. The tests can use layers on either side of the terminal time or the initial cut because of the extension and full exterior just described.

If $p$ is successful, integrate first in its box with the center in this cell. Use the fixed-exterior bound $C$ there. In the absence case bound the same integral by $C V_s$, since a cell at $s$ contains $O(V_s)$ possible source sites, each with total mark density $\operatorname{Var}\omega$, and the ordinary integral is at most one. The two estimates need no conditional lower bound for a meeting or source in a cell. In each case the remaining exterior integral can be bounded by (PF5). Indeed if the necessary event fails, no retained outcomes in that case contribute. The exterior has its product law before inserting the fresh integral.

Now $V_m/V_p\le4^{H_0}$ and $V_s\le C 2^{2\zeta N}$. Multiply (PF5) by the bounds just obtained and sum over cells using (PF3), and over the $O(N)$ possible indices. The result is bounded by
$$
             C N\,2^{(2b+2\chi+2\zeta-c_1' g/2)N}.
$$
Take $b,\chi,\zeta$ sufficiently small in terms of $g$ to make this a decaying power of $k$, with the earlier conditions on their sizes. The constants $c_0,c_1'$ were fixed independently of these parameters. Adding the exceptions for the additional tests and the initial restriction proves the theorem, taking $c_*=\eta$ or any smaller fixed value. $\square$

The positive proportion does not depend on the number of possible source sites below a near-age cell. Simply counting all those sites on the band (PF1) would cost an additional large power. The use of a finer successful level avoids this cost, and the remaining case reaches the much shorter duration $2^s$.
