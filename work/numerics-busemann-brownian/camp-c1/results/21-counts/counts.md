# Counts and separation at one slope

Use [Proposition 1](growth.md), including (WC1). Let $K_T(i)$ denote the first entrance column on row $T$ of the recovering path from $(i,0)$. The path is unique almost surely by [09, Step 1](../09-labels/proof.md). Put $W=w_T$ and $I_i=B_a(ie_1,(i+1)e_1)$. Let $I_i'$ be computed on the same first $T$ rows with an independent upper field starting on row $T$. A horizontal interval of length $n$ has $n$ increments. Its centered sum is denoted by $S(J)$.

**Proposition 2. Conditional author claim.** Under (WC1), for every fixed $D>0$ and finite $q\ge1$,
$$
 \begin{aligned}
 &\big\|\#\{K_T(i):0\le i\le D W\}\big\|_q\le C_{D,q},\\
 &c\min(1,n/W)\le\mathbb P(K_T(0)\ne K_T(n))\le C\min(1,n/W),\\
 &\mathbb E|I_0-I'_0|\le C W^{\alpha-1}.
 \end{aligned}
 \tag{WC7}
$$
For two intervals $J_1,J_2$ each of length at most $n$, with distance between their closest endpoints at least $d\ge n$, and every $\epsilon>0$,
$$
 |\operatorname{Cov}(S(J_1),S(J_2))|
 \le C_\epsilon n^{2\alpha}(n/d)^{1-\alpha-\epsilon}.
 \tag{WC8}
$$
The last bound also holds for one-Lipschitz real functions of the respective sums. In particular it tends to zero after normalization by $n^{2\alpha}$ as $d/n\to\infty$, choosing $\epsilon<1-\alpha$. No gain for adjacent intervals is inferred.

The counts follow from [the direction helper's argument](../../checks/r21/counts.md), with (WC2)–(WC3) and 20 replacing the assumptions on a whole interval in that proof. The replacement of an upper field uses the [ordered variation inequality (O7)](../07-variation/proof.md).

## Proof

**Step 1. Score and location of the stationary segments.** Write $A=A_T$ and $d_T=\lfloor\rho T\rfloor$. For $0\le i\le D W$, the maximum displacement from the slope $\rho$ up to the first entrance, divided by $W$, has all finite moments uniformly, including after maximizing over these $i$. Indeed paths are ordered until they meet and then agree. In each row the union lies between the leftmost visited column of the first path and the rightmost visited column of the last, so use (PF16) from [20](../20-profile/exits.md) and add $D W$ before division. Also
$$
 \left\|\max_{0\le i\le D W}|R_i^T(K_T(i))|\right\|_q\le C_{D,q} A .
 \tag{WC9}
$$
In fact using the reference $(d_T,T)$ and the centered profile $P(y)=B_a((y,T),(d_T,T))+a(y-d_T)$, we have
$$
 R_i^T(K_T(i))=B_a(0,(d_T,T))-a d_T-T\mathfrak b(a)-S_i-P(K_T(i)).
$$
The first centered variable has the required bound by (PF16). The second does by (PF3) at exponent $\alpha$ and (WC2). For the third, on each deterministic interval of radius $2^j W$ around $d_T$ the maximum absolute profile has $2q$ norm at most $C_q 2^{j\alpha} A$ by the same estimate and translation. Split by dyadic ranges of the maximum entrance distance and apply Cauchy–Schwarz with the preceding displacement bounds, taking a sufficiently large moment for summability.

**Step 2. Counting paths.** If there are at least $k$ entrances, choose $k$ paths with distinct entrance columns. They are disjoint through the first $T$ rows since their continuations are unique. It suffices to consider large $k$ with $k\le 1+D W$. Choose $0<\delta<\min(1/16,(1-\alpha)/8)$. Put $R=k^\delta$ and $L=\lceil k^{1/4}\rceil$. Except for probability $C_s R^{-s}$ for every fixed $s>0$, all these paths have scores at least $-R A$ and stay within distance $C_D R W$ of slope $\rho$ from zero by Step 1.

Use $L$ consecutive slabs of heights $h_j$ equal to $h=\lfloor T/L\rfloor$ or $h+1$. The smallest height tends to infinity with $k$ since $W\le C T$. By (WC2), $W/w_{h_j}\le C L$, $A_{h_j}\asymp A_h$ and $A/A_h\le C L^\alpha$. Cover the possible starts in the tube on each first row by at most $C_D R L$ intervals of size at most $w_{h_j}$. By (TU2), except for probability $C_D R L^2 e^{-c k^{1/8}}$, all path segments from these intervals through their respective slabs have score at most $k^{1/8} A_{h_j}$. For each of the chosen paths let $l$ count its segments with score strictly greater than $-A_{h_j}$. On the specified events, by additivity through first entrances,
$$
 -C R L^\alpha A_h\le C l k^{1/8} A_h-c(L-l) A_h .
$$
Thus $l\ge c' L k^{-1/8}$ as $R L^\alpha=o(L)$. Some slab has at least $c' k^{7/8}$ such segments and one of its intervals has at least $c'' k^{7/8}/(R L)\ge k^{1/2}$. They are disjoint. For each given interval (WC3) shows that the probability of one such segment is at most $1-p$ with fixed $p>0$. Existence is increasing. The probability of $j$ disjoint witnesses is at most $(1-p)^j$ by the increasing-event disjoint occurrence inequality, as in [17, (BX3) proof, Step 2](../17-variance-power/boxes.md). Indeed first impose a finite column limit and truncate the independent uniform binary expansions from below. Each witnessing path uses the digits of its own vertices only. Pass to the limit by the strict threshold, then exhaust columns. Summing the bound over the intervals proves that the count has tails smaller than any inverse power of $k$.

The entrance map is nondecreasing. Its count on starts $0,\ldots,W$ is one plus the number of changes on adjacent pairs. Translation thus gives the upper probability bound of (WC7) at length one, then take a union bound. At distances $\ge C W$ the probability of distinct entrances is at least $1/2$ by (PF16) with $C$ large. Subdivide a distance $n\lceil C W/n\rceil$ into equal parts of size $n$ and use translation and a union bound to get the lower estimate.

**Step 3. One upper replacement.** In (O7) take starts $0,\ldots,W$ and the two upper fields in (WC7), each profile pinned at $d_T$. In this inequality the difference of the two bottom heights is tested at alternating extrema. Its total variation on the starts is bounded by the sum of the absolute changes of the difference of the two upper profiles along a strictly increasing list of their selected entrance columns. The comparison at a maximum uses the first field, at a minimum the second. Reversed column order at consecutive extrema would force the optimizing paths to intersect and permit a tail exchange contradicting the strict change. This proves the needed form also for the centered height convention. The length of the list has bounded second moment by Step 2. The maximum over it of the absolute profile difference has second norm at most $C A$ by the two displacement estimates and the argument for the last term of (WC9), using a union for the two fields. Therefore
$$
 W\mathbb E|I_0-I'_0|=\mathbb E\sum_{i=0}^{W-1}|I_i-I'_i|\le C A
$$
by stationarity and Cauchy–Schwarz. Apply (WC2).

**Step 4. Separating two blocks.** Assume $0<\epsilon<1-\alpha$ and choose $0<\tau<1$ so small and $q$ so large that
$$
 (1-\alpha)(1-\tau)(1-2/q)>1-\alpha-\epsilon,\qquad q>2 .
$$
Put $T=m(\lceil n(d/n)^{1-\tau}\rceil,a)$ as in (PF1). Thus $W\asymp n(d/n)^{1-\tau}$. Make two modified environments. In rows below $T$ use the original weights within distance $d/3$ of the lines of slope $\rho$ from the start interval of the respective block, including both endpoints, and independent new weights elsewhere. At and above $T$ use wholly new fields. Take all new randomness independent between the two modifications and of the original field. The modified sums are independent since the two deterministic tubes are disjoint row by row.

For either sum first change the upper field alone. By Step 3 the first norm of the change is at most $C n W^{\alpha-1}$ and its second norm is bounded by $C n^\alpha$ by (PF3). Next change the weights outside the tube below $T$. If the paths from the two endpoints before and after that change all stay inside the tube until entrance then the sums agree by the maximum representation. The exceptional probability is at most $C e^{-c(d/W)^\nu}$ for some $\nu>0$ by (PF16), with a large constant for bounded $d/W$. The second norm of the change is again at most $C n^\alpha$. These bounds apply to one-Lipschitz functions of the sum. By Cauchy–Schwarz and interpolation between the first and second norms, the total change for each function has $q/(q-1)$ norm at most
$$
 C n^\alpha\left\{(n/W)^{(1-\alpha)(1-2/q)}
                 + C e^{-c'(d/W)^\nu}\right\}.
$$
Each function after centering has $q$ norm at most $C_q n^\alpha$ by (PF3). Subtract the covariance of the two independent sums with the respective functions applied. Hölder's inequality and the choice of $T$ prove (WC8). $\square$
