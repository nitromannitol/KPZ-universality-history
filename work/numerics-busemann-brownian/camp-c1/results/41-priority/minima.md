# Common earlier ancestors of all minimizing inputs

Use the two-clock system as in [39](../39-words/rank.md), with upslope index $i$ for station $-i$, so $Z_i=D_{-i}$. Take $s,t\ge1$ and $n=W(s)$, $m=W(t)$. Run a stationary sweep. At time zero observe $D_0$. At time $-s$ let $\mathcal L$ be the set of all input coordinates attaining the minimum for this observation under the ordinary integer clock word,
$$
 D_0(0)=\min_l\{H_l(-s)+K^0(l,D_0)\}.
 \tag{PR1}
$$
Here $K^0$ uses the substitutions in the word alone, without any extra initial walks. Write $i(l)$ for the upstream index of $l$ and $A_t(l)$ for its sweep ancestor a further $t$ units back from $-s$. The function $W$ uses the fixed label $p$ unless a label is displayed.

**Theorem 1.** With constants at a fixed label,
$$
 E\left(\#\{A_t(l):l\in\mathcal L\}-1\right)
       \le C(1+n/m)^2 \exp(-c\sqrt{\log(2+n)}).
 \tag{PR2}
$$
The same bound applies to a terminal departure at any fixed station by translation. Thus for comparable widths, ambiguity between the ancestors of different winning inputs is summably small in dyadic widths.

## 1. Control of all the inputs

Put $k_0=\lfloor vs\rfloor$. Then for each fixed $u\ge1$,
$$
 \left\|\max_{l\in\mathcal L}|i(l)-k_0|\right\|_u\le C_u n .
 \tag{PR3}
$$
We check both sides using stationary comparisons. Take $s$ large and use the same word with independent initial stationary profiles at the labels $\tilde p=p\pm n^{-1/2}$. Denote the corresponding parameters by tildes and pin each initial $Z_{k_0}$ to zero, including for the original input. We have
$$
 |\tilde\lambda-\lambda|\asymp n^{-1/2},\quad
 |\tilde v-v|s\le C n,\quad \tilde n=W(s;\tilde p)\le Cn,\quad
 |(\tilde r-r)s-(\tilde\lambda-\lambda)k_0|\le C\sqrt n.
 \tag{PR4}
$$
Indeed $\lambda'$ is strictly negative and locally bounded away from zero. By (SG11) of [33](../33-growth/shape.md), $L_p(n^{-1/2})\asymp n/s$, with $L_p$ the inverse derivative length there. This bounds the speed difference. By (SG6) the corresponding length at $\tilde p$ is comparable. If $\tilde n\ge n$, compare to $L_{\tilde p}(\tilde n^{-1/2})\le L_{\tilde p}(n^{-1/2})$ and use (SG11) again to bound $\tilde n$. Finally $r'=v\lambda'$ as in [WO6](../39-words/cost.md), proving the last bound.

Let $D,\tilde D$ be the two terminal departure heights at station zero from the respective pins. Then $\|\tilde D-D\|_q\le C_q\sqrt n$ for every fixed $q$. Indeed $D-rs+\lambda k_0$ has this bound by the characteristic estimate used in (WO7). At the tilted label use the corresponding nearest characteristic and the first estimate of (ST1) over the extra $O(n)$ stations, then (PR4). For **every** minimizing $l$ in (PR1),
$$
 \tilde D-D\le\tilde H_l(-s)-H_l(-s).
$$
The term on the right differs from $(\tilde\lambda-\lambda)(i(l)-k_0)$ by a centered spatial difference up to at most one for phases. Over stations within $2An$ of $k_0$ that error has absolute maximum of $q$-norm $C_q\sqrt{An}$ by (ST1) and dyadic summation. Use the tilt with negative slope difference on the right of the pin and positive on the left. A minimizing position at distance in $[An,2An]$, $A\ge1$, would require one of the errors to exceed $c A\sqrt n$, by (PR4). Its probability is thus at most $C_q A^{-q/2}$. Summing over dyadic $A$ proves (PR3). For bounded $s$ the word cone itself has factorial tails by [35](../35-order/ancestors.md).

There is also a fixed $\alpha>0$ such that
$$
 P\{\operatorname{diam} i(\mathcal L)>n^{1-\alpha}\}\le C n^{-\alpha}.
 \tag{PR5}
$$
Indeed use (PR3) to restrict to a window of radius $n^{1+\alpha}$ about the pin outside a probability costing at most $C n^{-\alpha}$. As in the proof of (SP5), partition by a regular mesh at most $n^{1-\alpha}/8$. The candidate separated pairs of intervals number at most $C n^{4\alpha}$. Condition on the word and apply [SP2](../36-separation/ties.md) with $D=C n^\alpha$, gap at least $n^{1-\alpha}/2$ and tolerance zero for each finite pair of offset lists. Choose $15\alpha<\eta/4$ with $\eta$ in (SP2). This gives (PR5).

## 2. Counting older changes

Let $M=\#\{A_t(l):l\in\mathcal L\}$. By (PR3), [CE4](../38-cells/count.md) and Hölder on dyadic ranges,
$$
 \|M\|_2\le C(1+n/m).
 \tag{PR6}
$$
Indeed in a deterministic window of radius $An$, the count has fourth norm at most $C(1+An/m)$ by covering with windows of width $m$. Sum the second norms restricted to dyadic ranges for the maximal distance using (PR3) with arbitrarily high moments.

Let $X_s$ be the upstream index of the sweep ancestor of $D_0$ at age $s$. This site attains (PR1) by (WO1). On the complement of the event in (PR5), $M>1$ can hold only if the position $X_s$ is within $n^{1-\alpha}+2$ stations of an age-$t$ boundary of the sweep at time $-s$. Indeed the departure ancestors on both sides of each first phase bound its ancestor. These boundaries are measurable in the history through $-s$. In a window of radius $An$ about the pin their number has second norm at most $C(1+An/m)$ as just proved for deterministic windows.

Choose $A=\exp(b_0\sqrt{\log n})$ with small $b_0>0$ for large $n$. The loss for a minimizing position outside a window of half this radius is bounded by $C/A$ by (PR3). For the boundaries inside, take their count times the conditional supremum of the probability of a hit within $n^{1-\alpha}+2$. By [RA5](../40-rates/position.md) this supremum has expectation at most $C\exp(-c_0\sqrt{\log n})$. It is in $[0,1]$. Thus Cauchy–Schwarz bounds the hit probability by $C(1+An/m)\exp(-c_0\sqrt{\log n}/2)$. Choosing $b_0<c_0/4$ gives
$$
 P(M>1)\le C(1+n/m)\exp(-c\sqrt{\log n}).
$$
Use (PR6) and Cauchy–Schwarz once more to prove (PR2), adjusting constants for bounded widths. $\square$

