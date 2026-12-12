# Single integer probabilities for arbitrary offsets in a clock interval

Use [43, Theorem 4](../43-kernel/concentration.md) for a word of duration $t$, $w=W(t)$, with its two lists of sites in the characteristic windows of radius $B w$. Both lists must be nonempty. Translate to put the input window around station zero. Require **integer** offsets $a_l,b_k$. Recall
$$
 V=\min_{l,k}(a_l+C_t(l,k)+b_k),\quad
 A=\min_l (a_l+\lambda j(l)),\quad D=\min_k (b_k-\lambda j(k)),\quad
 m_*=rt+A+D .
$$
The indices $l,k$ range over the given lists. Here $D$ is an offset, distinct from the departure notation $D_j$.

**Theorem 2.** For every fixed $B,R<\infty$, all sufficiently large $t$ and every integer $m$ with $|m-m_*|\le R\sqrt w$,
$$
 \frac{c_{B,R}}{\sqrt w}\le P\{V=m\}\le
       \frac{C_{B,R}}{\sqrt w} .
 \tag{LM5}
$$
In fact the upper bound holds for all $m\le m_*+R\sqrt w$ after increasing the constant. All choices of lists and offsets are independent of the word. The bounds are uniform over them.

## 1. Preparation

For the upper bound far below $m_*$ it suffices to consider $m\ge m_*-\kappa t$, where $\kappa>0$ is a sufficiently small fixed constant. Indeed at smaller $m$ the event requires a charged cost below $-\kappa t$ in the two windows. This has probability at most $C_q t^{-q}$ for every fixed $q$ by (KE3), since $w\le Ct$ and boundedly many input intervals suffice. Choose $\kappa<(r-\lambda v)/20=\rho v/20$. Delete any input or output terms for which
$$
 a_l+\lambda j(l)>A+\kappa t
 \quad\text{or}\quad b_k-\lambda j(k)>D+\kappa t
$$
respectively. Both minima defining $A,D$ remain unchanged. With loss at most $C_q t^{-q}$, no deleted pair can have value at most $m$ since that would also require a charged cost below $-\kappa t/2$ for large $t$, by $m\le m_*+R\sqrt w$. Thus the mass at $m$ changes by at most $C_q t^{-q}$, by comparing the two evaluations in the same word. We prove (LM5) with these truncated lists, using the same notation. All constants below allow this operation.

Write $V(u)$ for the same cut at duration $u$, with the fixed data chosen at duration $t$. Let $S_s$ be the first time $V(u)\ge s$ for $s=m,m+1$, and $F_s(u)=P(S_s\le u)$. These are the completion times and log concave distribution functions of [43, §1](../43-kernel/concentration.md). The needed threshold labels are positive distances above the initial ones as verified below. We have
$$
 P\{V=m\}=F_m(t)-F_{m+1}(t).
 \tag{LM6}
$$
By (KE7), with the integer level there chosen to be $s$, we have $F_s(t-\sqrt w)\ge c_{B,R}$ for both levels, using only the upper bound on $m$. It follows for all $u_2\ge u_1\ge t$ that
$$
 F_s(u_2)-F_s(u_1)\le C_{B,R}(u_2-u_1)/\sqrt w
 \tag{LM7}
$$
by the previous logarithmic secant.

For the central range $|m-m_*|\le R\sqrt w$ we also have
$$
 F_m(t)-F_m(t-1)\ge c_{B,R}/\sqrt w .
 \tag{LM8}
$$
Indeed at the pair attaining $A,D$ the value of the corresponding term of $V$ is exactly $m_*+E_t(l,k)$. By [NG1](../46-negative/negative.md) with $F=R+1$, $F_m(t)\le 1-c_0$ for a uniform $c_0>0$. For fixed $L$ and sufficiently large $t$, at $t+L\sqrt w$ the windows are still within a fixed multiple of the new width, uniformly in the sense that this multiple can be chosen independently of $L$ by taking $t$ large after fixing $L$. This follows from (SG1), since the extra shift is $v L\sqrt w=o(w)$. The new central value for the same lists is $m_*+r L\sqrt w$. Thus by (KE3), choosing $L$ sufficiently large, $F_m(t+L\sqrt w)\ge1-c_0/2$. By concavity of $\log F_m$,
$$
 \log F_m(t)-\log F_m(t-1)\ge
  (L\sqrt w)^{-1}\log\frac{1-c_0/2}{1-c_0}.
$$
The positive lower bound on $F_m(t-1)$ then gives (LM8).

## 2. A whole range of available interior columns

We describe exactly the finite comparison of the two completion times. Use the service graph of 43 with initial heights
$$
 H_i(0)=\min_l(a_l+J(l,i)).
$$
Strictly before the leftmost input station in downstream order all these heights are infinite, representing completed labels. At every station from that station through the last output station, both initial heights are in
$$
 [A-\lambda B w,\ A+\kappa t+\lambda B w+1].
$$
In fact all contributing sources have heights in the same interval before the extra unit and from at least one such source the walk cost is at most one. The output labels $s-b_k$, $s=m,m+1$, lie between
$$
 A+(r-\lambda v)t-2\kappa t-\lambda B w
 \quad\text{and}\quad
 A+(r-\lambda v)t+ R\sqrt w+\lambda B w+1 .
$$
These bounds use the truncation and $j(k)=vt+O(Bw)$. Since $w=o(t)$, all labels in, for example,
$$
 \mathcal C=\big[\lceil A+(r-\lambda v)t/3\rceil,\
                 \lfloor A+2(r-\lambda v)t/3\rfloor\big]
 \tag{LM9}
$$
and their two immediate neighbors on each side are strictly between all the finite initial heights and all the target labels, separated from both ranges by at least $c t$ for large $t$. There are at least $c t$ such columns, and the relevant labels and stations fit a translated rectangle of side lengths $O(t)$.

Use integer label $i$ as horizontal coordinate, station $j$ as vertical coordinate. Assign independent first- and second-phase exponentials at each vertex in this rectangle, using their sum $\omega_{i,j}$ for a full service. A completion time is the maximum weight of a predecessor path to its target label and specified phase. In the initial boundary a partially completed service can contribute only its second phase. At a target first phase the last vertex only contributes its first phase. Between these endpoints the recurrence for a full departure is the maximum of the two predecessor departure times plus the full service time, since both phases then have to be completed.

In particular a maximizing path for either threshold traverses the **full** common range (LM9) in increasing label order. When tracing backwards in a column well above the greatest finite initial height, even at the first station the horizontal predecessor is unfinished initially and has strictly positive completion time. Thus the path cannot stop by choosing an upstream predecessor with time zero there. It must go left through all these columns before stopping. Its portion from its first vertex in column $\min\mathcal C-1$ to its last vertex in column $\max\mathcal C+1$ is an ordinary maximizing path between those two vertices, all using full weights. A better such path would improve the full time. No changes to its ends or the boundary are required. This portion has horizontal displacement at least $c t$.

## 3. Deleting and inserting one column

Start with the independent graph for $S_{m+1}$. Delete the whole column at $I\in\mathcal C$ and shift every larger label one to the left. The initial heights are unchanged, all target labels decrease by one, and each retained pair of phase weights is still independent with the prescribed rates. Thus the resulting time $S'_m(I)$ has law $S_m$ for each fixed $I$. Let $\pi$ be one maximizing path in the original graph, chosen before designating a column, and put
$$
 M_I=\sum_{(I,j)\in\pi}\omega_{I,j}.
$$
Then
$$
 0\le S_{m+1}-S'_m(I)\le M_I .
 \tag{LM10}
$$
For the nonnegativity take a maximizing path after deletion and restore the missing column by breaking its horizontal crossing into two horizontal steps with one extra weight. For the upper bound retain the portion of $\pi$ through column $I-1$ and its portion from column $I+1$ onwards in the shifted graph. If the entry and exit rows in column $I$ are $j_1\le j_2$, extend the retained prefix vertically along $I-1$ from $j_1$ to $j_2$, then join the shifted suffix by a horizontal step. This is allowed inside the full-service range. All added weights are nonnegative, so the new time is at least $S_{m+1}-M_I$. The construction keeps both initial and terminal phases fixed.

Choose $I$ uniformly in $\mathcal C$, independently of the graph. By [Lemma 1](columns.md) applied to the interior portion of $\pi$, except for an event of probability $O(t^{-2})$ in the graph alone,
$$
 E_I M_I^2\le C ,
$$
where $E_I$ takes only the uniform average. By (LM6) and (LM10) the mass at $m$ equals the probability that $S'_m(I)\le t<S_{m+1}$. Conditional on the graph outside the exceptional event this is at most
$$
 \mathbf1_{\{S_{m+1}>t\}}\min(1,C/(S_{m+1}-t)^2),
$$
understanding the product to be zero when the indicator vanishes. Partition the positive excess time into $(j,j+1]$, $j=0,1,\ldots$. By (LM7) each has probability at most $C_{B,R}/\sqrt w$. The displayed bound is summable over these intervals using the bound one at $j=0$. Adding the graph error proves the upper bound in (LM5).

For the lower bound fix one interior column to insert. Generate the graph for $S_m$ first and take a maximizing path. Insert a new independent column and use the horizontal crossing of that path to add one vertex of the new column. Its weight $\omega_*$ has the original full-service law independently of the smaller graph since the crossing station is chosen before the insertion. This gives a coupling with $S_{m+1}\ge S_m+\omega_*$. Hence by (LM8)
$$
 F_m(t)-F_{m+1}(t)
 \ge P\{\omega_*>1\}\, P\{t-1<S_m\le t\}
 \ge c_{B,R}/\sqrt w .
$$
Restoring the discarded offsets costs at most $C_q t^{-q}$ and thus preserves both bounds with adjusted constants. This proves (LM5). $\square$

The proof uses two different couplings of the **marginal** laws of the hitting times for (LM6). There is no assertion that deleting a service column acts on a fixed Poisson word, or that the construction gives a coupling of all output height differences. In particular the bounds are conditional on independent endpoint data and do not include arbitrary tests of the interior word.

