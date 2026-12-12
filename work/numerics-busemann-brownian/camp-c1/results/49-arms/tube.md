# A single value attained inside a tube

Fix the model and the [extended costs](../43-kernel/extended.md) of 43. In a time interval of length $T$ set $n=W(T)$, and let $c$ be a real number. For $D>0$ use the tube of stations
$$
 |j-c-vs|\le D n\qquad(0\le s\le T).
$$
With both phases available, restrict the paths to this tube, including all voluntary walks. Denote the resulting uncharged kernel by $C^{[D]}$. The restriction is measurable using just the opportunities at stations in the tube, with the limiting sites allowed at the finitely many changes of the station set as in Lemma 3 of 43. Indeed a path stays only through an opportunity away from its current site, or by following the required substitution at that site. No outside condition is needed. Given any nonempty finite lists of sites at the two cuts and integer offsets independent of the clocks in the tube, write
$$
 V_D=\min_{l,k}(a_l+C^{[D]}(l,k)+b_k).
$$
An *interior minimum* at margin $\eta$, $0<\eta<D$, means this finite value is attained by some path staying in the tube of radius $(D-\eta)n$ about the same center line throughout. Terms outside the allowed endpoint sets have infinite cost.

**Theorem 1.** For fixed $D,\eta$ there is a constant $C_{D,\eta}$ such that uniformly for all sufficiently large $T$ and every integer $m$,
$$
 P\{V_D=m,\ \text{interior minimum at margin }\eta\}
       \le C_{D,\eta}/\sqrt n .
 \tag{AR1}
$$
Conversely, suppose the lists are in the corresponding endpoint windows of radius $Bn$, $B\ge1$, and $|m-m_*|\le R\sqrt n$ with $m_*=rT+\min_l(a_l+\lambda j(l))+\min_k(b_k-\lambda j(k))$. Then there are constants $D_0(B,R)$ and $c_{B,R}>0$ such that for $D\ge D_0$, all sufficiently large $T$ and $0<\eta\le D/2$,
$$
 P\{V_D=m,\ \text{interior minimum at margin }\eta\}
       \ge c_{B,R}/\sqrt n .
 \tag{AR2}
$$
These estimates condition on the data independent of the tube when appropriate. They do not assert that every optimum stays in the smaller tube.

## 1. Replacing the exterior of successive short intervals

Use a sequence of disjoint consecutive time intervals of lengths $T2^{-i}$ for $i=1,2,\ldots,J$, where $J=\lfloor(\log_2 T)/2\rfloor$. On interval $i$ take the original clocks in the tube and supply independent fresh clocks outside so as to give a full word there. Work first with deterministic data. Let $w_i=W(T2^{-i})$. By (SG1) and (SG7),
$$
 c 2^{\eta_0 i}\le n/w_i\le C2^i
 \tag{AR3}
$$
for a fixed $\eta_0>0$.

On this interval call the comparison successful if **every** extended full-word kernel value between the two windows of radius $(D-\eta)n$ at the respective cuts agrees with the restriction to the original tube on that interval. With the infinite-entry convention, the failure event has probability at most
$$
 C_{D,\eta,q}\,2^{-qi}
 \tag{AR4}
$$
for every fixed $q$. To verify this when the two endpoint windows occupy most of the tube, use two stationary bounding paths as follows.

In the full word use stationary sweep paths from the departures nearest the lines at offsets $\pm(D-\eta/2)n$ from the moving center at the end of the interval. Except with probability $C_p(\eta n/w_i)^{-p}$, both lie within $\eta n/4$ of their respective lines throughout, by [39, Lemma 5](../39-words/blocks.md) with a rounding adjustment. They therefore strictly enclose the tested endpoint windows and stay inside the tube, for large $T$. The confinement argument of [43, Lemma 3](../43-kernel/extended.md) retains an optimum between them whenever the full value is finite. The argument allows the ratio of the lengths of the endpoint windows to $w_i$ to be large. A missing path in the full word is also missing in the tube. This proves (AR4) by (AR3), taking $p$ sufficiently large. Success can be defined from just the interval's full word by comparison of its values. The stationary paths are only for estimating its probability.

For each $i$ further restrict the calculation of $V_D$ to paths in the two smaller windows **at the ends of interval $i$**. The original interior event implies the value of this calculation is $m$. Condition on all the data outside this interval and its added clocks, leaving the entire fresh full word on interval $i$ independent. The portions of the restricted tube calculation up to the earlier cut and from the later cut give input and output offsets. They are arbitrary now-fixed integers, omitting infinite terms. On success, the calculation is thus a minimum using the full word with these offsets. By [UN2](../48-uniform/mass.md) its probability at $m$, without imposing success in that bound, is at most
$$
 C_{D,\eta} (1+n/w_i)^{H_0}/\sqrt{w_i}
       \le C_{D,\eta} 2^{(H_0+1)i}/\sqrt n .
$$
If an offset list is empty the required event is impossible. The calculation uses the **separate** restriction to the original tube on all portions, so the offsets can be taken using only that tube elsewhere.

Sum on the first successful comparison. For $i\ge2$ multiply the last bound by (AR4) at $i-1$, since failure there is measurable in the conditioned data. For $i=1$ no such factor is needed. For no success use (AR4) at $J$. Taking $q>H_0+3$ makes the sum $O_{D,\eta}(1/\sqrt n)$, since $n\le CT$. This proves (AR1). The same argument conditional on random independent lists uses fresh exterior clocks independent of those lists, even when they come from the actual exterior of the tube.

## 2. Retaining paths on the event of a central value

For (AR2) again supply fresh independent clocks to the exterior. Denote the unrestricted value by $V$. By (LM5), $P(V=m)\ge c/\sqrt n$. Conditional on this event, by [48, Corollary 3](../48-uniform/conditional.md) we can choose $L$ so that with probability at least $7/8$ **all** minimizing midpoint stations are within $Ln$ of $c+vT/2$. For each of the two half intervals every pair of endpoints in the respective windows of radii $B n,Ln$ has its value unchanged on confinement to the tube of radius $Dn/2$, except with unconditional probability at most $C_p D^{-p}$ for all sufficiently large $D$. This is Lemma 3 of 43 and $W(T/2)\asymp n$, allowing a common translation for the origin. Each failure concerns only one half, so by (UN6) the sum of their conditional probabilities is at most $1/4$ for all sufficiently large $D$. Thus with conditional probability at least $1/2$ one can concatenate two retained paths at the same selected midpoint to attain $V=m$ throughout the smaller tube. In particular the larger tube has this same minimum, since restriction cannot lower the cost. This proves (AR2). $\square$

