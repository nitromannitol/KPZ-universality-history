# Anti-concentration for an independent clock interval

Use the [extended kernel](extended.md). For fixed $B\ge1$ let $\mathcal I,\mathcal J$ be arbitrary finite nonempty lists of input sites with $|j(l)|\le Bw$ and terminal sites with $|j(k)-vt|\le Bw$, respectively, allowing a simultaneous translation. Give the lists arbitrary real offsets $a_l,b_k$ and form
$$
 V=\min_{l\in\mathcal I,k\in\mathcal J}
         \{a_l+C_t(l,k)+b_k\},\qquad
 m_0^*=rt+\min_l(a_l+\lambda j(l))+\min_k(b_k-\lambda j(k)).
$$
For large $t$, all the costs are finite. In particular $|V-m_0^*|$ is bounded by the largest absolute value of (KE1) in the two windows.

**Theorem 4.** For each fixed $R\ge1$, $0<d\le1$,
$$
 \limsup_{t\to\infty}\ 
 \sup_{\mathcal I,\mathcal J,a,b,\,x\le m_0^*+R\sqrt w}
 P\{|V-x|\le d\sqrt w\}\le C_{R,B} d .
 \tag{KE5}
$$
The supremum is over deterministic data. Thus the estimate applies conditionally on independent choices including $x$. In particular, for $x$ without the displayed restriction one can apply it to
$$
 \{|V-x|\le d\sqrt w,\quad
      \max_{\mathcal I,\mathcal J}|E_t(l,k)|\le R\sqrt w\}
 \tag{KE6}
$$
with $R+1$ in (KE5).

## 1. A log concave probability in elapsed time

It suffices to take integer offsets, since rounding them changes $V$ and $m_0^*$ by at most two each, and $d$ stays fixed in the limit. The proof below also allows $d\le 2$, by enlarging constants. Write
$$
 H_i(0)=\min_{l\in\mathcal I}\{a_l+J(l,i)\}
$$
and let $H_i(u)$ be its forward propagation. Then $V(u)=\min_{k\in\mathcal J}(H_k(u)+b_k)$ gives $V$ at time $t$. At every fixed integer $m$ the probability
$$
 F_m(u)=P\{V(u)\ge m\}
$$
is nondecreasing and log concave in $u>0$.

In fact the feasibility closure is infinite strictly upstream of the first source. On all stations needed up to the last terminal the required labels for this event involve a finite acyclic graph. All labels at or below either initial height of a phase at its station are complete for that phase at time zero. A first phase for label $d'$ beyond these requires the preceding departure at the same station and the departure of label $d'$ at the preceding station. The second phase needs the corresponding first phase. Each unfinished phase takes a fresh independent exponential time of its specified rate once enabled. This construction gives the same clock law since enabling persists until the designated opportunity, and unfinished exponential timers have independent fresh residuals. A service initially in its second phase only uses that one waiting time. There are finitely many relevant stations and labels, and no action from downstream affects them. Thus all required completion times are maxima of finitely many sums of independent exponential variables over directed paths, including the deterministic time zero when already done. Their simultaneous upper bound $u$ is a convex constraint in the variables and $u$. The Brunn–Minkowski argument of [32, § on the distribution of a maximum](../32-scale/slabs.md) applies. Explicitly one can approximate any finite list of unit exponential variables by the first coordinates of a uniform point on the positive simplex of dimension $K$ and total at most $K$. The joint survival function at fixed nonnegative levels $s_i$ is $(1-\sum s_i/K)_+^K$. Scale the coordinates by inverse rates. Volumes of the constrained subsets are log concave in $u$ by interpolation and Brunn–Minkowski. Their probabilities converge for $u>0$, since no nonempty sum has an atom there. This proves the log concavity assertion.

## 2. Lower bound at an earlier time

Take $m=\lfloor x+d\sqrt w\rfloor+1$ and $u=t-\sqrt w$. Then for all large $t$
$$
 F_m(u)\ge c_{R,B}>0 .
 \tag{KE7}
$$
To see this let $A=\min_l(a_l+\lambda j(l))$. The initial profile dominates the feasible flat profile with both heights $\lfloor A-\lambda j\rfloor$ at station $j$, since the latter is bounded by all prescribed inputs and $J$ gives the greatest feasible minorant. We have $W(u)\asymp w$ by (SG1). By (CE1) of [38](../38-cells/flat.md), the flat output at every departure in the terminal window is simultaneously at least
$$
 A+ru-\lambda j+(R+r+4)\sqrt w
$$
with probability bounded below by a positive constant depending only on $B,R$ and the model. Indeed cover the window by a bounded number of translates of intervals of length $W(u)$. The noninteger shifts in the flat heights cost at most one per comparison. The events are increasing in the clocks by monotonicity on feasible heights, so the intersection probability is at least the product by Harris's inequality. One can first use the independent finite time bins and finite interval truncation of Lemma 2 in 38 and then take limits. Since $P_j\ge D_j$, the same lower bound applies to the other output at that station. Adding the offsets proves (KE7).

## 3. Completing a short list of additional labels

Set $b_0=d\sqrt w$ and $L=\lceil 10 b_0/\lambda\rceil$. Then, uniformly over the two lists and offsets, with probability tending to one as $t\to\infty$,
$$
 D_{j-L}(t)-D_j(t)\ge 4 b_0
 \quad\text{for every terminal station }j .
 \tag{KE8}
$$
Here $D_j(t)=H_{D_j}(t)$ in the experiment of §1. Indeed $L=o(w)$ and the upper gradient comparison of Lemma 2 in [the kernel proof](extended.md) applies throughout the window enlarged by $w$. It holds also for the minimum over input sites with offsets. For each $j$ use a minimizing input for $D_{j-L}(t)$ as candidate for $D_j(t)$. With $Y^+$ the plus-tilt stationary comparison, this gives
$$
 D_j(t)-D_{j-L}(t)\le Y^+_j-Y^+_{j-L}.
$$
At fixed tilt multiplier $K$ the slope parameter $\widetilde\lambda$ tends to $\lambda$. The centered increments on the right have $q$-norm at most $C_q\sqrt L$ by (ST1). For $d$ fixed, $w L^{-q/2}\to0$ for $q>4$, so the union bound over the $O_B(w)$ stations works. Finally take $K$ large to make the bracketing failure arbitrarily small. This proves (KE8).

On (KE8), within an additional time $C b_0$ every terminal departure increases by at least $\lceil 3 b_0\rceil$ except for an error tending to zero, with $C$ independent of $d$. For each station separately the preceding $L$ stations beginning just after $j-L$ have already completed departures through label $D_j(t)$, including station $j$. The required labels have all arrived at their upstream boundary. It is enough to complete the rectangle of $L$ stations by $\lceil3 b_0\rceil$ labels with fresh full services. This dominates the required times, since any initial progress can only help and each unfinished phase has a fresh exponential residual. The number of directed paths is at most exponential in $b_0$, each with at most $C' b_0$ independent two-rate services. Exponential Markov and the union bound give probability at most $\exp(-c b_0)$ of exceeding $C b_0$ for sufficiently large $C$. One more union over the terminal stations costs $O_B(w)$, allowable for fixed $d$. This argument only uses the marginal conditional estimate at each station. There is no need to make the dominating rectangles independent.

Since $P_j$ lies between $D_j$ and $D_j+1$, whenever $|V(t)-x|\le b_0$ we have $V(t)<m$ and $V(t+C b_0)\ge m$ apart from these errors, for large $t$. Therefore the probability in (KE5) is bounded by
$$
 F_m(t+C b_0)-F_m(t)+o(1)
 \le \frac{C b_0}{\sqrt w}(-\log c_{R,B})+o(1).
$$
For the last inequality bound the increase by that of the logarithm, then use concavity and (KE7) for the previous secant of length $\sqrt w$. All errors are uniform over the data as asserted. This proves (KE5) and (KE6). $\square$

