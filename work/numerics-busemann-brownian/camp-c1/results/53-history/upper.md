# An upper bound on the history probability

Use [the filtration and disintegration of 50](../50-conditional/history.md). For a single experiment write $p_i=p_h$ at the observed history $h=(c_i,Z^\#,\omega_{\rm out})$. This is the probability with a fresh box interior that the recorded cell and the adjusted integer both occur, conditional on just the exterior for the specified cell. This definition is important since the true conditional law under the history is already restricted to their occurrence.

**Theorem 2.** Fix any small $\varepsilon>0$. The box parameters can be chosen as in [the certificates](interval.md), with $l=\lceil L\log\log n\rceil$, so that for some fixed $C$,
$$
 P\{\#\{0\le i\le K-l:p_i>C/\sqrt{w_i}\}>\varepsilon K\}
     \le C n^{-1}+ C l\exp(-cK/l).
 \tag{HP3}
$$
This bound is uniform over distances $k\in[n,n^2]$.

In particular in two independent samples, taking $\varepsilon$ small and requiring this upper bound on both $p_i$ at an index gives events in $\mathcal F_i$ satisfying (CT7), the prescribed upper bound on both probabilities and the duration restriction on $l$ for any fixed $0<\alpha<1$ in [50, Theorem 3](../50-conditional/criterion.md). These conditions do not yet include (CT8).

## 1. A bound conditional on the exterior of two tubes

For each fixed history at level $i$ consider a pair of the listed tubes on a subinterval ending before time zero, both inside $\mathcal B_{c_i}$. The clocks elsewhere inside the current box are sampled afresh for the calculation of $p_i$. Condition additionally on them outside the two tubes. At the start of their common interval the ordinary input heights are now known, up to a common translation. This follows by causality, since the stationary construction can start at a deterministic earlier time from data measurable in the preceding clocks. At their end the two suffix costs to $F,G$ are also known functions of the exit sites. Use all sites in the respective tube windows as entrance and exit lists. Omit infinite suffix costs for the corresponding tested terminal. Such a list cannot be empty if the indicated path is present. Let $U_L$ use the earlier heights as entrance offsets in the physical left tube and the extended costs to $F$ at the exits. Let $V_R$ use the right tube and suffix costs to $G$.

If the actual path for $F$ uses the smaller left tube throughout that subinterval, then $H_F=U_L$ with an interior minimum. Indeed the selected path attains the value by the potential comparison for each earlier portion and the full word, and every extended competitor through that tube bounds the terminal height from above. This includes minimizing over the remaining suffix. The analogous identity holds on the right path event. Thus the requirement $Z^\#=z$ forces
$$
 U_L-V_R\ \in\ \{z,z+1\}.
$$
The value of $\chi$ is not conditioned upon. Holding fixed the right tube as well and applying [AR1](../49-arms/tube.md) to the left gives an upper bound $C/\sqrt{w_i}$, since the tested duration is a fixed fraction of $t_i$. The radius in units of the tested width can vary in a fixed compact subset of $(0,\infty)$ and the margin is half the radius. The upper bound in (AR1) is uniform there, as its proof uses only an upper bound on the radius factor and a positive lower bound for the margin factor.

This argument is under the fresh product law, prior to restriction on the cell or integer. The list of tubes is fixed by the cell, and its length is bounded independently of $n$. Summing and then restricting to the specified cell gives, at almost every observed history,
$$
 p_i\,P(\mathcal D_i\setminus\mathcal E\mid\mathcal H_i)
       \le C'/\sqrt{w_i}.
 \tag{HP4}
$$
Here $\mathcal D_i$ and $\mathcal E$ are as in (HP2). Although the certificate implies actual use of the smaller tubes only up to the exceptional event, this implication is simultaneous under the original law and therefore holds under the actual conditional laws at almost every history. Formula (CT6) justifies the prefactor $p_i$.

## 2. Passing to the earlier history

Set $J_i=\mathbf1_{\mathcal D_i^c}$ and $q_i=E[J_i\mid\mathcal H_i]$ in this proof only. In a residue class of indices modulo $l$, $J_i-q_i$ are martingale differences bounded by one, by (HP2). Consequently, for every fixed $\gamma>0$,
$$
 P\left\{\left|\sum_{0\le i\le K-l}(J_i-q_i)\right|>\gamma K\right\}
       \le 2 l\exp(-c_\gamma K/l).
 \tag{HP5}
$$
Indeed a class has at most $2K/l$ terms for large $n$ and the probability its sum exceeds $\gamma K/l$ in absolute value is at most $2\exp(-c_\gamma K/l)$ by the bounded-difference martingale inequality.

Take $\varepsilon_0,\gamma<\varepsilon/16$ in (HP2) and (HP5). Thus except with the right side of (HP3), $\sum q_i\le\varepsilon K/8$. At most $\varepsilon K/2$ indices can have $q_i>1/4$. Also
$$
 E\sum_i P(\mathcal E\mid\mathcal H_i)
       \le (K+1)P(\mathcal E)\le C K n^{-1},
$$
so except with probability $O(n^{-1})$ at most $\varepsilon K/2$ indices have this last conditional probability greater than $1/4$. At every other index the conditional probability in (HP4) is at least $1/2$, so $p_i\le2C'/\sqrt{w_i}$. This proves (HP3). Use a union bound for the two samples and take, for instance, $\varepsilon<1/8$. Since $l=O(\log\log n)$ and $K\asymp\log n$, the asserted (CT7) follows. $\square$

**Refinement.** One can intersect the good indices with any further conditions in the coarser histories which, except with probability $O(K^{-\alpha})$, discard in total at most a fixed sufficiently small fraction of the indices. In particular if a condition on an exterior is verified by showing that the actual realization supplies a witness at most scales, the condition itself must still be measurable in $\mathcal H_i$. No use of the unrevealed path can be made in choosing the stopping index in 50.

