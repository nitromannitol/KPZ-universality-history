# Separation of two low-cost paths in a single clock word

Use [Theorem 1](cost.md) with the notation there.

**Theorem 2.** For paths in the **same** word take the requirements in $E_T(B,J,d)$, with the additional requirement that the two raw paths are disjoint at all times. As in 38, paths occupy distinct sites both before and after each opportunity. Denote this event by $F_T(B,J,d)$. Then
$$
 \lim_{J\to\infty}\limsup_{T\to\infty}
 P\{F_T(B,J,2^{-J})\}=0 .
 \tag{DS5}
$$
One may also use extended paths when they have disjoint witnesses as in [43, Corollary 7](../43-kernel/paired.md). In particular one can take extended paths in disjoint tubes throughout.

**Proof.** For fixed $T,J,d$ there are only finitely many possible pairs of lists of sites at the cuts, since paths move weakly downstream between their bounded endpoints. Keep the joint lists satisfying the proximity relation. Each event on one path with a fixed list and a separate total upper cost bound is increasing in the absence indicators in the extended word. Apply the cited paired comparison to the union over the joint lists with disjoint path witnesses. The resulting probability in the independent words is at most $P(E_T(B,J,d))$. Now use (DS1). $\square$

## Two consequences

1. For every fixed $B$ and every small $\delta>0$, consider all the stationary sweep paths from time $T$ with terminal station within $Bn$ of $vT$ and with distinct ancestors for the two paths at zero. The probability that **any** such pair remains within $\delta n$ stations at every time during $[0,T]$ vanishes as first $T\to\infty$ in upper limit, then $\delta\downarrow0$. Indeed their input positions are tight in units of $n$ around zero by (OR5) for the two extreme departures and physical order. After fixing the input window, the absolute values of their charged costs divided by $\sqrt n$ are tight by the stationary potential estimates of [38, count](../38-cells/count.md), since these paths attain their output heights. They are raw paths and stay disjoint. Use (DS5) with the enlarged fixed windows and thresholds. This conclusion applies also to any translate of the time and space origins.
2. In two independent copies of **any one** of the limiting kernels in 44 there is almost surely no continuous path of finite cost in both on a positive-length interval with dyadic endpoints. To see this, fix such an interval $[a,b]$, and bound both endpoints and the two costs above in absolute value by an integer $B$. On each fixed dyadic mesh of this interval a common finite-cost path would have sums at most $B$ in both kernels. In coupled approximations of the independent fields by two independent words as in [44](../44-limits/compact.md), round the same positions to nearest departure sites and concatenate extended minimizers on the individual steps. The cost sums converge for each fixed mesh. In the new duration $S=(b-a)T$ the endpoint ranges in units of $W(S)$ and costs in units of $\sqrt{W(S)}$ are bounded by a fixed enlarged constant $B'$ by (DL2), after translating the common initial station to the nearest integer to $v a T$. The two lists at the cuts agree exactly. Thus the probability of the indicated limit event is bounded for each fixed $J$ by the upper limiting probability of $E_S(B',J,2^{-J})$. Measurability follows as in [44, Lemma 2](../44-limits/compact.md). Take $J\to\infty$ in (DS1), then the countable union over $B,a,b$.

(DS5) gives a gap **somewhere** in the interval. The conclusion allows two paths with a very close approach at some other time. It is an unconditional comparison without an extra weight for survival to a much later epoch.
