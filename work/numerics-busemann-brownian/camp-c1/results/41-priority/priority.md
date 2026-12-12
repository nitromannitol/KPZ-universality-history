# Disregarding priority at an old split

Use the stationary sweep and the chronological two-step construction of [35](../35-order/ancestors.md). At time zero keep the two discrepancy intervals of a split of age $u$. They are defined on **all** sites, including first phases. Discard splits with either empty. Write $H^0$ for the evolved bottom of its three profiles. Write $L,R$ for the two intervals in physical order, $L$ upstream and $R$ downstream. The mark $\chi$ is one if $R$ was the first of the two children in sweep order and zero if $L$ was first. Thus $\chi=1$ means backward. Use the integrated measure $\mathcal M_{\ge t}$ summing over all source positions and ages $u\ge t$ with the rate product divided by $r$, as in 30. Apply it only to integrable tests or nonnegative tests. On this measure use the state $(u,H^0,L,R)$, keeping $\chi$ separately. Heights are considered modulo translations.

For each input split add a fresh independent word $T$ of length $s$ from zero to $s$. At a terminal departure $F$ take the set of minimizing coordinates at time zero for $F(TH^0)$ under the ordinary clock costs of (PR1). Classify the output as follows.

* Give no child if some minimizer is outside $L\cup R$.
* Give $L$ or $R$ if all minimizers lie in that child.
* If all minimizers are in the union and both children have minimizers, use the second child in sweep order for the true assignment. For the alternative assignment use one fixed side, say $R$, regardless of $\chi$.

Indeed after the union rises by one, the terminal value rises by one exactly if every minimizer lies in the union. For the first child alone the same rule applies to that child. This proves the assignment rule including ties. We do not need the swapped order to be a feasible sweep. This alternative uses only the state without its mark and the word.

**Theorem 2.** For $t,s\ge1$ and any fixed terminal departure $F$,
$$
 (\mathcal M_{\ge t}\otimes P_T)
 \{F\text{ has minimizers in both children and none outside}\}
 \ \le\ C (1+W(s)/W(t))^2
                \exp(-c\sqrt{\log(2+W(s))}).
 \tag{PR7}
$$
For two distinct terminal departures $F,G$ let $\widehat E_{F,G}$ be the event that the alternative assignment places them in different children, neither unassigned. The same bound times two applies to the integrated absolute difference between its indicator and the true indicator. In particular for $F=Z_0,G=Z_k$, $k\ge1$, and any bounded test $f$ of the terminal profile,
$$
 \begin{split}
 \big|Q_{0k}(f)-
  (\mathcal M_{\ge t}\otimes P_T)
       [\chi\,\mathbf1_{\widehat E_{F,G}} f(TH^0)]\big|
 \le\|f\|_\infty\left[
    C_q\left(\frac{W(t+s)}k\right)^q
   +C(1+W(s)/W(t))^2
                   e^{-c\sqrt{\log(2+W(s))}}\right] .
 \end{split}
 \tag{PR8}
$$
Here $Q_{0k}(f)$ uses the bottom terminal profile in the definition of [30](../30-stations/pairs.md), with any bounded measurable height-shift invariant test $f$ in place of a smooth observation, and $q\ge1$ is fixed. The corresponding inequality without $\chi$ and with both orientations in $Q$ also holds. In particular these statements apply to the smooth tests of (ST16). The main integral on the left of (PR8) uses the old mark as a multiplier only. It still depends on its joint law with the old state.

## 1. The split as a node of the stationary sweep

In a realization of the sweep process consider every past opportunity splitting an edge into two child steps, keeping the descendants of the two steps present at time zero. The expected counting measure of all such nodes with age at least $t$ and both children still present is precisely the measure on marked states just described. To see this, insert a distinguished opportunity at each candidate time and site and use the edge input law (OR1) as in (OR7). Each split occurs at the one edge raising the bound of the tested site, with $l\to i$ for its two labels. At time zero the three images are obtained by concatenating their ordered step images from the split. This is the same insertion proof as (CE14) of [38](../38-cells/survival.md), retaining also nodes visible only at first phases. For countable coordinates and nonnegative tests use the insertion identity for one site and bounded time intervals, then sum and integrate by Tonelli. The indicators for each fixed terminal coordinate are obtained from finite cones. These determine the countable descendants and pre-step profiles.

Write $H$ for the actual stationary profile at zero. At every such node $H^0$ differs from $H$ by adding one on just the sites whose step in the current sweep precedes the node, thus
$$
 H\le H^0\le H+\mathbf1,\qquad H^0_l=H_l\quad(l\in L\cup R).
 \tag{PR9}
$$
This uses consistent lifts. More explicitly, the sites descending from a given step are consecutive in sweep order. The image of the state just before that step differs from the terminal bottom by one at exactly the descendants of earlier steps. This follows from concatenation or by testing the one raising step for each output. The statement applies to infinite predecessor sets by restricting to the finite dependencies at each output. Descendants are also consecutive in physical order by noncrossing. If the actual sweep is continued by $T$, its labels at the earlier cut give the true child assignments.


## 2. Ties separate ancestors

At a single terminal $F$, use the actual stationary profile $H$ and $T$ to form the set $\mathcal L$ in (PR1), translating the time interval by $s$. If a node contributes on the left of (PR7), there are minimizing inputs on the two children at $H^0$ and **all** inputs outside them have value at least one above that minimum. By (PR9) the two minimizing inputs are unchanged at $H$ and all outside terms decrease by at most one. Hence the same two inputs belong to $\mathcal L$. Their paths from time zero backward first meet at this very node, because they descend from different steps of its split.

Start from the distinct ancestors at age $t$ of the finite set $\mathcal L$. The number of subsequent mergers between groups of these ancestors going back is at most their initial number minus one. This is pathwise, since groups stay together after meeting. There is no need to count any mergers with groups lacking a tested input. Every node contributing to (PR7) is one of these mergers, apart from the null event of an opportunity at the fixed age. Thus the expected count is bounded by (PR2) of [Theorem 1](minima.md). This proves (PR7).

For two terminal sites, changing the assignment can change the tested indicator only at a tie of the kind just bounded at one of the sites. The union bound gives the second assertion. For the true assignment with $\chi=1$, the indicator of two assigned different children gives exactly the backward integral with ages at least $t+s$, by propagation over independent clocks from the source. Any child still visible at the terminal was present at the intermediate time. The omitted younger mass is bounded by (AG7) of [34](../34-ages/size.md), after multiplying by the sup norm of the test. This proves (PR8) and the assertion for both orders. $\square$

## Choice of scales

In (PR8) one can take $s=t$ a dyadic height with $W(t)\asymp k^{1/2}$. Thus the absolute error is at most $C\|f\|_\infty\exp(-c\sqrt{\log(2+k)})$ by (SG1). Taking $W(t)$ to be any fixed positive power $k^\alpha$ with $\alpha<1$ up to fixed factors works with constants depending on $\alpha$. This separates the mark from the rule of transition into the test. It does not make the earlier population typical under the later selection.

