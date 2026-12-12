# Two independent words and the same approximate trajectory

Use the [extended costs in 43](../43-kernel/extended.md). The time duration is $T$, $n=W(T)$, and at time $sT$ we use centered station position $j-vsT$, $0\le s\le1$. The two copies in this note have the same parameters and independent Poisson words. For integer $J\ge1$ and $d>0$ call two paths close on the mesh if their station positions differ by at most $dn$ at all fractions $i2^{-J}$ of the duration, including both ends. Paths include their specified positions at all cuts. A voluntary walk at a cut can be broken there.

**Theorem 1.** For each fixed $B<\infty$, let $E_T(B,J,d)$ be the event of one extended path in each of the two independent words, each of total charged cost at most $B\sqrt n$, with both endpoints of each path within $Bn$ of their respective centers, and close on the mesh. Then
$$
 \lim_{J\to\infty}\limsup_{T\to\infty}
 P\{E_T(B,J,2^{-J})\}=0 .
 \tag{DS1}
$$

## 1. Paths close to optimality

First change the cost requirement to each path costing at most the minimum for **its own** prescribed endpoints plus $2^{-J}\sqrt n$, and keep the other requirements. The analogue of (DS1) holds for this event $E_T^*(B,J)$.

Suppose the analogue fails along $J_i,T_i\to\infty$ with probabilities bounded below by a positive number. Pass to subsequential joint limits of the scaled kernels as in [44, Proposition 1](../44-limits/compact.md). The two limiting kernels are independent with the same law. Include the event indicator and, on the event, one witnessing list of positions from each word at all the tested cuts, centered and divided by $n$. Use default zero positions on the complement and at untested dyadic times. These lists can be chosen measurably, since the stations between the ends form a finite range, the cuts are finite in number and one can minimize between consecutive cuts. For each fixed interior dyadic time the scaled positions are tight. Indeed the total charged costs have a tight upper bound in units of $\sqrt n$ by [43, Lemma 2](../43-kernel/extended.md) on the endpoint windows. A cut far from the characteristic forces a large sum by (KE3) applied over the first portion with its input bounded and the second with its output bounded. For these fixed durations the widths are comparable to $n$ and a bounded cover suffices. Thus there is a further subsequence with joint convergence including the countable lists and indicator.

On the limiting event of positive probability, the two lists coincide at every dyadic time. For every fixed subdivision of dyadic times, its sum of limiting kernel costs on the list is bounded by the endpoint cost in each sample. To see this, use an almost surely converging realization. Eventually all the subdivision times are included, and the discrete sum is bounded by the actual path cost. Replacing phase sites at the cuts and endpoints by departures costs at most two per summand in unscaled units. The remaining assertion follows from locally uniform convergence, vanishing tolerance and the countable choice of subdivisions. The common list extends to a continuous path by [44, Lemma 2](../44-limits/compact.md), applied on every refining mesh. Its two costs are the corresponding endpoint minima by (DL7). This contradicts [44, Theorem 7](../44-limits/independent.md). Thus for any fixed $B$ and any $\epsilon>0$ one can choose a fixed $J$ so $P(E_T^*(B,J))<\epsilon$ for all sufficiently large $T$.

## 2. A bound for lists of occupied spatial intervals

Take a dyadic integer $M$ large and $T$ sufficiently large for $h=T/M\ge1$. Let $w=W(h)$. For a path in the first word, write $j_i$ for its station at time $ih$ and
$$
 b_i=\left\lfloor (j_i-vih)/w\right\rfloor,\qquad 0\le i\le M.
$$
There is a constant $C_B$ such that except with probability tending to zero as $M\to\infty$ uniformly for these durations, **every** path of cost at most $B\sqrt n$ starting in the designated window satisfies
$$
 \sum_{i=0}^{M-1}|b_{i+1}-b_i|\le C_B M .
 \tag{DS2}
$$
For each $i$ and possible integer start bin $b$ let $L_{i,b}\ge0$ be the intercept from (KE3) for that step and that input interval. All their moments are bounded uniformly in $i,b,T,M$, and the rows indexed by $i$ are independent. The normalized cost of the step is at least
$$
 c(|b_{i+1}-b_i|-1)-L_{i,b_i},
$$
in units of $\sqrt w$. Since $n/w\le C M$ by (SG1), $|b_0|\le C'_B M$.

We give the counting estimate needed for the intercepts. Let $D\ge M$ be dyadic. Consider all lists with $|b_0|\le C'_B M$ and variation at most $D$. For dyadic $U\ge1$ and $1\le l\le M$, the probability some such list sees $L_{i,b_i}\ge U$ at $l$ or more steps is at most
$$
 [C_{B,q}(D/l)^2 U^{-q}]^l .
 \tag{DS3}
$$
Indeed there are at most $(e M/l)^l$ choices of the distinct steps. The corresponding $l$ spatial bin indices, recorded in time order, have first absolute value plus successive absolute differences at most $(1+C'_B)D$. By counting the nonnegative sizes of the differences and their signs there are at most $2^l\binom{\lfloor (1+C'_B)D\rfloor+l}{l}$ choices. Multiply by the probability bound from independence and Markov at each of these specified steps. This proves (DS3).

Take $l=\lceil D/U^2\rceil$, interpreting $l>M$ as an impossible event. Fix $q>12$ and take a sufficiently large dyadic $U_0$. With probability tending to one, for all dyadic $D\ge M,U\ge U_0$ the number of such hits on **every** allowed list is at most $D/U^2$. In fact sum
$$
 (C_{B,q} U^{4-q})^{\lceil D/U^2\rceil}.
$$
For $U\le D^{1/4}$ the base can be taken at most $1/2$ and the exponent is at least $\sqrt D$. For $U>D^{1/4}$ summing the bases over the dyadic choices costs $O_{B,q}(D^{(4-q)/4})$. Both bounds sum to a vanishing error over dyadic $D\ge M$.

On this event the sum of intercepts along any allowed list is at most
$$
 U_0 M+\sum_{U\ge U_0,\ U\ \mathrm{dyadic}} 2U D/U^2
 \le U_0 M+4D/U_0.
$$
Take $D$ the first dyadic bound for $M$ plus the variation and choose $U_0$ also so large that $8/U_0<c/2$. Comparing the sum of the step lower bounds with $B\sqrt{n/w}\le C B\sqrt M$ proves (DS2).

## 3. Finding many short portions simultaneously

The number of bin lists satisfying (DS2) with the indicated initial bound is at most $\exp(C_1 M)$ for some fixed $C_1$ depending on $B$ and the model. Use the same count of signed differences as in (DS3). On any such list at most $M/8$ steps have $|b_{i+1}-b_i|>A_1$, where $A_1$ is a sufficiently large fixed integer. If the two paths are within $w$ of each other at the cuts, for all other steps both paths start and end within $(A_1+4)w$ of the line of slope $v$ through the nearest station to $vih+b_i w$ at time $ih$. These step windows are deterministic for each list.

Choose $\epsilon$ so small that $2e^{C_1}\sqrt\epsilon<1/2$. Use §1 to take $J_0$ with the probability of $E_h^*(A_1+4,J_0)$ at most $\epsilon$ for all large $h$. This applies for any common deterministic integer translation of the starting station, by stationarity. For each prescribed bin list the events on its specified steps are independent, as they use just the two words on the corresponding disjoint **time** intervals. Thus the probability of any list for which at least $M/2$ of its steps realize these events is at most
$$
 \exp(C_1 M)\,2^M\epsilon^{M/2}\le 2^{-M}.
 \tag{DS4}
$$

For both paths the total of the nonnegative excesses of their respective step costs over the separate step minima is at most $C_2\sqrt n$ outside an event of arbitrarily small probability by fixing $C_2$ large. This holds uniformly over paths of the required total costs. Indeed sum the minima on each path to get a lower bound by its total endpoint minimum by composition. The negative parts of the latter minima, normalized by $\sqrt n$, are tight uniformly over the endpoint windows by (KE3) on the whole word. Consequently at most
$$
 C_2 2^{J_0}\sqrt{n/w}\le C'_2 2^{J_0}\sqrt M
$$
steps have excess greater than $2^{-J_0}\sqrt w$ in at least one path. For $M$ large this is at most $M/8$.

First fix such an $M$, then choose $J\ge\log_2 M+J_0$ sufficiently large that $2^{-J}n\le2^{-J_0} w$ by (SG1). If $E_T(B,J,2^{-J})$ holds, the mesh includes every required cut on the short steps. Except for the stated exceptional events, at least $M/2$ steps realize the events in (DS4), since the same translated windows cover both sets of endpoints. This is ruled out up to $2^{-M}$ for large $T$. Take the limsup in $T$ and then let $J$ tend to infinity. The bound just obtained holds for arbitrarily large fixed $M$ and arbitrarily small failure probability in the choice of $C_2$. This proves (DS1). $\square$

