# Exterior barriers under changes inside a reported box

Use the hypotheses of [193](../193-change-layer/proof.md), including (UM1) and (VS1). Fix its small $\chi>0$ and $\eta_1\in(0,\chi/10)$ as its $\eta$. Use $b,g,N,Q$ of [192](../192-near-age-arms/proof.md). Take $\eta_0$ as small as needed for $\eta$ in 192, and so $4\eta_0<\eta_1$. Choose $\eta_0<\gamma<\eta_1/8$ by decreasing $\eta_0$ first. Take
$$
    M=k^{1+\eta_0},\qquad S=\lceil 2t_* k^{\rho\eta_0}\rceil
$$
with $\rho$ as in [191](../191-through-source/proof.md). Write $y=i-vt$ at station $i$ and time $t=-s$, and set $U=k^{1/2-\chi}$. Ages in $\mathcal S$ below are from 193 with this $\gamma$.

There are two uses of the next result.

* For the ordinary meeting law consider the original ordinary array or a placeholder option. Such an option changes a single transition as in [94, (AR2)](../94-rectangles/proof.md), using zero at the two marks, at any age
$$
           t_* k^{-\rho\eta_0/2}\le s\le t_* k^{\rho\eta_0/2}          \tag{BA1}
$$
with both marks in $|y|\le M$. Allow actual new values at those marks when we refill the box containing them.
* In the successful-source measure consider the **ordinary** array with the two background weights retained and no altered transition. Use the actual displaced experiment to select the center and compare the old heights.

In both cases call the arrays thus considered the comparison arrays. The original base heights at time zero are $V=H$ or $Q$ in these respective measures. Arrays can use a common pin before the earliest time in question.

**Theorem 1.** Except on probability and mass at most $C k^{-c}$, for every comparison array the terminal heights at $j=0,k$ differ from $V_j$ by at most $k^{1/2-\chi/4}$. For each of $a=\pm\lfloor 5M\rfloor$, all maximizing ancestries to $a$ in each comparison array satisfy
$$
                    |y-a|\le M\quad(0\le s\le S).             \tag{BA2}
$$
Consequently, after **arbitrary** real changes of weights in $|y|\le 2M$, $0\le s\le S$, keeping the same graph, a maximizing segment between sites in $|y|\le 3M$ over any interval within these ages stays inside $|y|\le 7M$. This applies to subpaths of optimizers whose endpoints or initial heights may be specified outside this interval. The statement about maximizing segments requires their two indicated sites to be in the stated region.

For cells of 192 on (CS1) with parameter $\eta_0$, all the fresh boxes of any fixed radii for the center lie in the region $|y|\le 2M$ and inside the time range in (BA1) for large $k$. In particular the conclusion applies to any changes inside them in an ordinary resampling and to **all** choices of the two new marks within the cell when using a placeholder option in the first case. Zero as a placeholder is used only to compare exterior paths and need not belong to the support.

## 1. Auxiliary terminals and trial paths

By (CS1) the actual center has age between $t_* k^{-\rho\eta_0/4}$ and $t_* k^{\rho\eta_0/4}$. Its position has $|y|\le M$, using the ancestry to zero. At scale $T\le t_* k^{-b}$ the cell and fresh box change these time bounds additively by $O(T)$ and the position by $O(W_T)=o(k)$ by (G2). The statements about boxes follow, also for an $o(1)$ shear error in units of $W_T$ over time $T$. At a source in such a cell other than the actual vertex itself, the bound $|y|\le M$ on both marks follows with room to spare from (NP2) of 184 with $\chi$ there equal to $\rho\eta_0$ and the same estimates on cell errors. Impose that event as well. Actual ages are in $\mathcal S$, as is all of (BA1).

Use (CH1) in the appropriate measure at $0,k$ and at $a$ as in (BA2) and
$$
                a'=a+\sigma\lfloor M/2\rfloor,\qquad \sigma=\pm1 .
$$
These are a fixed number of stations, all within the range of 193. This proves the first terminal assertion and also compares the two heights at $a,a'$ to $V$ in every comparison array.

Write $W=W_S$, $A=\sqrt W$, $L=M/W\ge c k^{3\eta_0/4}$. We argue as in 191 but the trials to $a'$ never approach a possible location of the marks. Use (BT3) of [190](../190-both-tails/proof.md) with the stated $\chi$ in the whole strip $|y|\le 10 M$, $0\le s\le S$. As in (CS2), for some $c_0>0$ and any small fixed $\epsilon>0$, at the same type of cost in both measures we have
$$
      R(\pi)\le\epsilon L A-c_0 A\,\operatorname{diam}_y\pi/W     \tag{BA3}
$$
for all pieces in that strip in all comparison arrays. Indeed the estimates from (GT4) are on the common ordinary array, and splitting at any one altered step costs at most $A+C$ for that step and $2/W$ in the diameter units. The cone count in the displaced measure is polynomial because $\tau\le S$ is imposed. We use raw arrivals minus the plane in the graph considered.

For each $a'$ require a path to it from age $S$ in each comparison array with
$$
           |y-a'|\le M/10,\qquad R\ge-\epsilon L A .        \tag{BA4}
$$
In the ordinary law for the unaltered graph this follows from a single confined lower trial from the nearest station to the line of $a'$ at age $S$, by (CL1) of [146](../146-confined-lower/proof.md) and Markov. The same trial works in every option for $a>0$. For $a<0$ and altered options use the translated coordinates of 191 §2 on the entire interval, subtracting one at ages strictly larger than the age of the alteration. For each fixed alteration age the translated weights have the product law. To make this simultaneous we use the two parts of the trial construction there.

Specifically set $b_*=\lfloor t_* k^{-\rho\eta_0}\rfloor$ and use a fixed large $J$ stations at that cut at offsets $l C_* W$, $1\le l\le J$, from the line of $a'$, up to rounding. The trials to $a'$ from them are ordinary, since $b_*$ is below all ages in (BA1). By the exact estimate from (CL8) in 191 §2 at $H=2+2J C_* W/W_{b_*}$ they all cost at most $\epsilon L A/2$ and stay within $O_{J,C_*}(W)$ of the line, except on probability $O(k^{-c})$. On the older interval use the $J$ independent trials in disjoint strips from (CL1) in the translated coordinates. Each joins the nearest station on the appropriate line at age $S$ to its station at $b_*$, with score at least $-\epsilon L A/4$, except on probability $C L^{-r}$ where $r$ is the weight moment. Choose $C_*$ large for disjoint strips. The probability all fail is at most $(C L^{-r})^J$. Take $J$ large enough to sum this over all $O(S)$ possible alteration ages with polynomial saving. These trials apply on the left since the tested strips are at distance more than $M$ from all the marks. Translating back costs at most $|d|$ in centering. This proves (BA4) for the first use.

In the displaced measure the comparisons are ordinary with no graph change. We use the same two-part construction **without** the translation for either sign of $a$. For the first part the event is measurable on the layers strictly after age $b_*$, and the actual age is at least $2b_*$. Apply [178, (FDen2)](../178-future-density/proof.md) as in 191. For the older part the bound for failure of all $J$ trials can pay for the $C S^2$ count on the retained age range. This proves (BA4) also in this case.

## 2. The two exterior paths

Suppose an optimizing ancestry to $a$ in a comparison array exits the indicated region. Trace it backwards to the first such exit. Apply (BA3) and (BA4) exactly to the two pieces of the first-exit comparison in 191 §3. All the vertices used have $|y|\le10M$. At an altered step both paths are far from the marked sites and have identical allowed ordinary steps or identical translates of those steps. A reversal of order therefore forces a meeting. The trial suffix from the exit age scores at least $-2\epsilon L A$ and the exchanged path from its start to $a$ has score at most $(\epsilon-c_0/3)L A$. Thus with $\sigma$ chosen by the exit sign the difference at $a'$ minus that at $a$ in the comparison array, centered by $d(a'-a)$, is at least $(c_0/3-3\epsilon)L A$.

Take $\epsilon<c_0/18$. The error at the two stations from (CH1) is $o(L A)$, since $L A=\sqrt{LM}$. In the ordinary law use (FM2) of 160. In the displaced measure apply (TT1) of 183 twice based at zero, using spans at most $6M$. Either way this event for $V_{a'}-V_a-d(a'-a)$ costs at most $C\log(2+k)L^{-c'}$ for some $c'>0$, simultaneously covering all comparisons. This proves (BA2) for every optimizing path, without any tie restriction.

Fix one such exterior path for each sign and comparison. It lies entirely in unchanged weights in the assertion of the theorem. If a new maximizing segment between the indicated sites goes past $|y|=7M$, it must meet the corresponding exterior path before and after doing so. No crossing without meeting can occur near that exterior path even at the changed transition. Take the last meeting before the excursion and the first after. The entire intervening excursion is outside on that side, so its weights also are unchanged. Its score must be **strictly** lower than the old exterior path segment. Otherwise splice it into the old maximizing path to $a$, obtaining either a better value or another optimizing ancestry violating (BA2). In the new graph this strict comparison contradicts optimality on the portion between meetings. This argument permits the inside values, including both marks, to be arbitrary. $\square$
