# Survival of adjacent low-priority customers at product equilibrium

Use the infinite right-moving tandem of [Theorem 21](aggregation.md), now on $\mathbb Z$. The ordinary counts at time zero are independent geometric of parameter $0<z<1$, and the potential services are independent rate-one Poisson clocks. Let $Z_j(t)$ be the position at time $t$ of the tag started at $j$, moving right on unused services. All tags use the same clocks and coalesce upon meeting. Write $T_j$ for the first meeting time of $Z_j,Z_{j+1}$.

**Theorem 26. Author proof.** For all $t\ge1$,
$$
 \mathbb P(T_j>t)\le C_z t^{-1/2}\sqrt{\log(2+t)} .
\tag{NYA1}
$$
The same estimate holds for left-moving queues by reflection.

The proof uses the two-class coupling of [Lemma 25](two.md) in a reversed field of potential service clocks. Its independence across a spatial cut allows multiplication of two one-sided random-walk bounds.

## Step 1. Integrated departures and reversal of the variational problem

Write $S_i$ for the service clocks and $X_i$ for the initial counts. Define initial heights by $H_0(0)=0$, $H_{i-1}(0)-H_i(0)=X_i$. Let $H_i(t)-H_i(0)$ count the ordinary transfers from $i$ to $i+1$. The updated height difference is the current occupation. At each service attempt at site $i$ the update is
$$
 H_i\longmapsto\min(H_i+1,H_{i-1}).
$$
For fixed $t$ and $a\le k$, let $L_{a,k}$ be the minimum over subdivisions $0=t_a\le t_{a+1}\le\cdots\le t_{k+1}=t$ of the sum of the counts on the successive intervals $(t_i,t_{i+1}]$ on clocks $i=a,\ldots,k$. One may restrict all subdivision points to avoid service marks on the relevant sites without changing the minimum. Indeed every subdivision can be moved by pushing internal points equal to a mark a sufficiently small amount to the right, moving coincident points together and preserving every interval count. There are almost surely no marks at $0,t$.

Then
$$
 H_k(t)=\min_{a\le k}\{H_a(0)+L_{a,k}\}.
\tag{NYA2}
$$
For the single-site recursion at $i$, $H_i(t)$ is the minimum of $H_i(0)+S_i(0,t]$ and the values $H_{i-1}(s)+S_i(s,t]$ for $0\le s\le t$. This follows by expansion over the potential services at $i$. Additional choices of $s$ between marks cannot reduce the minimum since $H_{i-1}$ is nondecreasing in time, and the starting value $H_{i-1}(0)$ is at least $H_i(0)$. Iterating gives (NYA2), since $H_a(0)\to+\infty$ as $a\to-\infty$, the costs are nonnegative, and heights at every site are nondecreasing in time. The formula holds simultaneously at all integer sites for this fixed $t$.

Let $I(k)$ be the greatest minimizing $a$ in (NYA2). An extra ordinary unit initially at $j$ can be implemented by lowering all initial heights at $a\ge j$ by one. Under common clocks the single discrepancy travels as $Z_j$. If $k\ge j$, the minimum at $k$ decreases by one precisely when $I(k)\ge j$, since all terms are integral. That event means the extra unit has not yet crossed $k$. Thus
$$
 I(k)\ge j\quad\Longleftrightarrow\quad Z_j(t)\le k .
\tag{NYA3}
$$
For $k<j$ both sides are false. In particular $I(k)$ is nondecreasing in $k$, and $T_0>t$ means there exists an integer $k$ with $I(k)=0$. Also $k-I(k)$ has the law of $Z_0(t)$ by spatial stationarity.

Reverse each clock in the interval $[0,t]$ and reflect the labels $i\mapsto-i$. The resulting independent Poisson clocks have costs $L'_{-k,-a}=L_{a,k}$ by reversing subdivisions. They are independent of all the original initial counts. The costs on either field satisfy
$$
 L_{a,p}+L_{b,r}\le L_{a,r}+L_{b,p}\qquad(a\le b\le p\le r).
\tag{NYA4}
$$
For the terms on the right, an optimal path from $a$ to $r$ and one from $b$ to $p$ must meet. Each path moves across its sites in increasing order at its subdivision times, counting service marks on its current site between moves. The first path begins weakly to the left and ends weakly to the right of the second. One can separate tied subdivision times away from marks, or allow instantaneous traversals through every intermediate site at that time. Exchange the continuations at a meeting, preserving the total count. This proves (NYA4).

## Step 2. Two comparisons using common reversed clocks

In this step constants in the localization bound (NX3) can be taken uniformly for parameter in a fixed compact interval around $z$, by the Taylor and exponential moment bounds in its proof. On the whole line $Z_0(t)$ has the law of the tag in (NX3) minus one, since the restriction to the sites at or to the right of 0 receives independent Poisson input. Thus with $c=(1-z)^2$ and
$$
 w=B t^{3/4}(\log(2+t))^{1/4},
$$
one has $Z_0(t),Z_1(t)\in[ct-w,ct+w]$ outside an event of probability at most $C t^{-3}$ for large fixed $B$ and large $t$. We will also use this localization with the same $B$ for the reflected and reversed clock field, allowing an additive constant by increasing $B$.

Take $h=C_0 w/t$, $u=z-h$, $v=z+h$ with $C_0$ fixed sufficiently large in terms of $z$, always taking $t$ large enough that the parameters remain in the compact interval. On the reversed clocks run two auxiliary profiles $G^-,G^+$ with initial counts drawn from Lemma 25 independently of the original counts and all clocks, of parameters $u,v$ respectively. Write $I^-(p),I^+(p)$ for their greatest minimizing initial indices at site $p$. Put $m=\lfloor\epsilon h^{-2}\rfloor$ for a fixed small $\epsilon>0$ to be chosen. In particular $m=o(w)$. By (NYA3) and localization applied to the auxiliary systems, outside an additional event of probability at most $C t^{-3}$,
$$
 I^+(-m)\ge -ct+ w,\qquad I^-(m)\le -ct-w .
\tag{NYA5}
$$
Indeed $I^+(-m)$ is localized about $-m-(1-v)^2t$ and $I^-(m)$ about $m-(1-u)^2t$ within $w$. The change between these speeds and $c$ has magnitude at least $(1-z)h$ for small $h$. Taking $(1-z)C_0>4$ gives (NYA5).

Assume now $T_0>t$ on the common good event. There is $k$ with $I(k)=0$ and $Z_0(t)\le k<Z_1(t)$. For large $t$ one has $k\ge m$. Put $a=-k$. By (NYA5) and monotonicity, for $1\le l\le m$ the minimizing source for $G^+_{-l}(t)$ is at or to the right of $a$, and the one for $G^-_l(t)$ at or to the left of $a$. In (NYA4) use the first source as $b$ and $p=-l,r=0$ in the reversed field. This gives
$$
 L'_{a,-l}-L'_{a,0}\le L'_{b,-l}-L'_{b,0}\le G^+_{-l}(t)-G^+_0(t).
$$
The second inequality uses optimality at $-l$ and the competitor from $b$ at 0. Similarly, with the second source at or to the left of $a$ and terminal points $0,l$,
$$
 L'_{a,l}-L'_{a,0}\le G^-_l(t)-G^-_0(t).
$$

By $I(k)=0$, using each of $l,-l$ as competitors in (NYA2), reversing the costs and applying these inequalities, we obtain simultaneously
$$
 \begin{aligned}
 \sum_{i=1}^l X_i
 &\le L_{l,k}-L_{0,k}
 \le G^+_{-l}(t)-G^+_0(t)
 =\sum_{i=-l+1}^0 X_i^+(t),\\
 \sum_{i=-l+1}^0 X_i
 &\ge L_{0,k}-L_{-l,k}
 \ge G^-_0(t)-G^-_l(t)
 =\sum_{i=1}^l X_i^-(t),
 \end{aligned}\tag{NYA6}
$$
where $X_i^\pm(t)$ are the auxiliary counts at time $t$. By Lemma 25 the higher counts on $(-\infty,0]$ and the lower counts on $[1,\infty)$ are independent, with product laws on each side. They are also independent of the original counts. Hence the two sets of partial-sum inequalities in (NYA6) are independent events under the unconditioned construction. No conditioning on localization is used for this conclusion.

## Step 3. A one-sided random-walk bound

Consider the walk $S_l$ started at zero with independent steps equal to a geometric variable of parameter $v_1$ minus an independent geometric variable of parameter $u_1\le v_1$, both in the compact interval and $v_1-u_1\le h$. Its drift $d$ is nonnegative and at most $C h$. Write $\tau$ for the first time it becomes strictly negative and $p_l=\mathbb P(\tau>l)$. Uniformly for $l\le\epsilon h^{-2}$ and a sufficiently small fixed $\epsilon$,
$$
 p_l\le C/\sqrt l\qquad(l\ge1).
\tag{NYA7}
$$

On the crossing, the mean negative overshoot is bounded by a fixed constant, by memorylessness of the subtracted geometric variable conditional on the past and the positive part of the step. Stopping the centered walk at $\tau\wedge l$ therefore gives
$$
 \mathbb E[S_l \mathbf1_{\{\tau>l\}}]\le C+d\sum_{k=0}^{l-1}p_k.
$$
The left side equals $\mathbb E[S_l^+\mathbf1_{\{\tau>l\}}]$ and is at least $p_l\mathbb E S_l^+$. This uses positive correlation of increasing functions of independent steps, by the scalar rearrangement inequality and induction. One has $\mathbb E S_l^+\ge c_1\sqrt l$ uniformly: decrease the first parameter to $u_1$, obtaining a symmetric walk with variance at least $c_2 l$ and fourth moment at most $C_2 l^2$. Cauchy–Schwarz, or Paley–Zygmund on the square, gives the bound on its expected positive part. It follows that
$$
 p_l\sqrt l\le C_3+C_4 h\sum_{k=0}^{l-1}p_k .
$$
Induct with $p_k\le C_5/\sqrt k$ for $k\ge1$. The sum is at most $1+2C_5\sqrt l$, and choosing $2C_4\sqrt\epsilon<1/2$ and $C_5$ sufficiently large closes the induction.

Each set of inequalities in (NYA6) now has probability at most $C/\sqrt m$. Their joint probability is at most $C/m\le C'h^2$. Adding the localization errors $O(t^{-3})$, using the choice of $h$, and enlarging constants on bounded time intervals proves (NYA1). $\square$

