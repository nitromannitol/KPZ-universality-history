# Comparing two observations of the merger mark

Use the model of [43](../43-kernel/extended.md), a fixed stationary label, and the two independent experiments, histories $(\mathcal H_i)$ and product filtration $(\mathcal F_i)$ of [50](../50-conditional/history.md), with $n\le k_1,k_2\le n^2$. The unequal dyadic cell parameters allowed by [55](../55-center/uniform.md) are used as in [56](../56-merger/middle.md). Write $h_1,h_2$ for histories in this proof (not durations), and abbreviate $T=t_i$, $w=w_i$ for one level. The two marks $\chi_j$ indicate that the physically right terminal precedes the left in sweep order. Write $q(k)=E\chi$ at distance $k$.

**Theorem 1.** The comparison (CT7)–(CT10) of [50](../50-conditional/criterion.md) holds for each fixed $0<\alpha<1$, with $l=\lceil L\log\log n\rceil$ for a sufficiently large fixed $L$. In (CT10) one can take the right side of the second estimate at most $n^{-10}$, uniformly at the indicated passing histories. In particular
$$
 \operatorname{Var}(E[\chi_1\mid\mathcal H_0^1])+
 \operatorname{Var}(E[\chi_2\mid\mathcal H_0^2])+
 |q(k_1)-q(k_2)|^2
 \le C\,\frac{\log\log n}{\log n}
 \tag{CP1}
$$
for all sufficiently large $n$.

## 1. Coarse tests

Require at a level that each history satisfy the following.

* Its conditional experiment has $p_{h_j}\le C/\sqrt w$ as in [53, Theorem 2](../53-history/upper.md).
* It passes the exterior tests of [57, Theorem 3](../57-common/sampling.md) and [58, Theorem 2](../58-outgoing/assignment.md).

The intersection for the two histories defines $\mathcal R_i\in\mathcal F_i$. Take loss fractions sufficiently small, for instance less than $1/16$ per displayed condition per sample with the second subdivided as needed. All parameters are fixed uniformly. To detail their compatibility, fix the nesting parameter and space fraction in 50, use the middle event of 56 to fix the time fraction, and use the path bound of 52 as in 55 for the location of the old exits. Choose the regularity constants, box radius and exterior price bounds as in 57, including the first rank test, and the duration of its short last rank test. Now choose the number of outgoing links and all remaining tolerances, then the gain and short pulse durations as in 58. The small pulse durations can be chosen after the required displacement and price-error constants because the estimates on the ordinary intervals are uniform over the resulting length ranges. The choices for exterior exceptions supported on (CX5) involve fixed $b_1=\epsilon_t,B_1=2$ throughout. Finally increase $L$ to meet the requirements in 52–53 and 55. The power thresholds on duration of tests hold for all sufficiently large $n$. None of the number of links, pulse parameters, width fractions or exterior error thresholds is being taken to a limit with $n$.

With $K\asymp\log n$, $l=o(K)$, these estimates imply
$$
 P\Big\{\sum_{i=0}^{K-l}\mathbf 1_{\mathcal R_i}<K/2\Big\}
            \le C n^{-1}+C l\exp(-cK/l).
 \tag{CP2}
$$
In particular (CT7) holds. Any witnesses of 55 are now fixed at the individual passing histories. Their use below is pointwise. The good-history condition is the positive conditional probability of having qualifying witnesses, so does not expose the selected paths. Existence of the measure in (CT8) is needed only at each pair.

## 2. A measure on two collars

Fix passing histories, excluding the null sets of the conditional experiments in 50. Identify both boxes by translation. This identifies the descendants at level $i+l$ and aligns the moving coordinates, including station rounding and the true-speed boxes inside. At each descendant $d$, use a common fresh sample $u$ of the prefix clocks from the box bottom through $s_1$ of 57 **outside** the box $\mathcal B_d$. Denote this product law by $\Pi_d$. Both erased boxes lie in the corresponding middle intervals. The suffix clocks after $s_1$ in each box are still fresh, with ordinary law denoted $\Pi_j^+$ for sample $j$. Thus on this descendant the unnormalized measure $M_{h_j}$ of (CT6) is $\Pi_d\otimes\Pi_j^+$ in the two parts of sample $j$'s collar. Data outside the coarse boxes are already fixed.

Restrict $u$ to the event $E_d$ of 57, which uses only these visible data and the fixed exteriors. It supplies the two relative height lists in (CM8), identical for the two samples since their last rank rectangles are computed from the same clocks. The set $\mathcal I$ of integers in (OU7) is the same for both, since $j_R-j_L$ uses just the station difference of the reference sites. For $m\in\mathcal I$ take the two suffix subprobabilities $\nu_{j,m}(u)$ of 58, each using its own history. For each sample their total masses are in $[c_1/\sqrt w,C_1/\sqrt w]$, and at fixed $u$ they are dominated by the corresponding $\Pi_j^+$ with **disjoint** carrying events as $m$ varies.

On the two collars, with identical translated $d$ and shared $u$, take the measure
$$
 \Xi_d=\frac{\sqrt w}{C_1}\,\mathbf1_{E_d}(u)\,\Pi_d(du)
             \sum_{m\in\mathcal I}\nu_{1,m}(u)\otimes\nu_{2,m}(u).
 \tag{CP3}
$$
Here shared data are inserted by the diagonal map on the two prefix coordinates, and we can take $C_1\ge1$. The relative lists have finite lengths with integer values, so measurable choices follow from 58. For the first marginal, integrating out the second suffix cancels the prefactor at the cost of at most one in each term. Summing the first suffix measures gives at most $\Pi_1^+$ by disjointness. In particular the projection to $u$ is at most $\Pi_d$. The same argument gives domination on the second marginal. Consequently
$$
 \Xi=\sum_d\Xi_d
 \tag{CP4}
$$
has marginals bounded by $M_{h_1},M_{h_2}$ as required. There is no assertion of an independent draw of a shared prefix for all descendants at once. The measure is a sum over the discrete descendant coordinate.

## 3. The common hidden clocks

At a given pair of finer observations under $\Xi_d$, use **one** fresh product draw inside $\mathcal B_d$, translated into both experiments. Denote the two events of merger in the specified descendant and the corresponding recorded $Z^\#$ by $A_1,A_2$. For each experiment $S_{j,d}$ denotes the short-interval test of 55, Lemma 3, on the filled common prefix with that exterior. By the marginal bound on $u$ in (CP3), the integrated cost of failure of either short test in the $d$ summand is at most $2n^{-12}$ by 57. These tests involve no suffix data.

On the two short tests the conclusions of 57 hold. They give a common reference meeting-in-$d$ indicator, common reference order $\chi_0$ and a common adjusted reference integer $m^\circ$. On the summand at $m$, (OU8) of 58 holds for both suffixes. By [58, (OU6)](../58-outgoing/routes.md), either event $A_j$ is thus equivalent to
$$
 \{\text{reference meeting in }d,\quad m^\circ=m\}.
 \tag{CP5}
$$
On this event the two marks are both $\chi_0$. The exceptional sets in the original sweep constructions remain null since each experiment integrated over a descendant with fresh hidden clocks is dominated by its fresh full-box law. These assertions only require simultaneous agreement on the support of the comparison measure, not pointwise equality for arbitrary observations.

Since the number of descendants is at most $(\log n)^{C_L}$, the sum of the two error integrals in (CT10) (symmetric difference and disagreement on joint success) is at most $2(\log n)^{C_L} n^{-12}\le n^{-10}$. The two error events are disjoint.


## 4. Lower bound on the common success integral

For each $d$ the law $\Pi_d$ followed by a fresh fill of $\mathcal B_d$ gives exactly the full product prefix law $\Pi$ under the translation. Thus in the integral, after sampling the hidden word independently of the visible data and suffixes, the integration order may be changed to first draw a common **full** prefix with law $\Pi$, then conduct the $d$ calculation using its restriction to the visible part. This uses Tonelli's theorem. All the suffix measures, their lists and the factors $\mathbf1_{E_d}$ in (CP3) still depend only on the visible restriction for that $d$.

Use this representation for the sum, adjoining independently the auxiliary clocks of [57, Theorem 3](../57-common/sampling.md) when needed. Restrict **only this lower estimate** to $E_{\rm full}$. There all the $E_d$ hold, the conclusions of the prefix calculation hold on the actual full word, and the reference meeting occurs in a unique common descendant $d_0$. By (CM8) the associated common integer $m^\circ$ belongs to $\mathcal I$. For this full word the $(d_0,m^\circ)$ contribution to the joint success integral is at least
$$
 \frac{\sqrt w}{C_1}\,\frac{c_1}{\sqrt w}\,\frac{c_1}{\sqrt w}
        =\frac{c_1^2}{C_1\sqrt w}.
$$
Indeed (OU6) applies directly using the prefix conclusions on $E_{\rm full}$ and (OU8). For a null-set justification, the argument can first be made separately at each fixed $d,m$ and then on their finite union. The probability of $E_{\rm full}$ is at least $p_{\rm pre}>0$. Integrating proves the first bound of (CT10).

In particular the measure on collars in (CP3) was not chosen by looking at the hidden word's actual meeting or mark. The sum over all prescribed cells and levels supplies the successful term, observed only when estimating its integral. This distinction prevents a loss from a possibly very small conditional probability for one predetermined descendant.

## 5. The implication for the marks

We have verified (CT10) with the required upper probability bound at the good histories and with error parameter $e_i=C\sqrt{w_i} n^{-10}\le C n^{-9}$ up to a change of constants, since $w_i\le Cn^{1/8}$. The two inequalities of (CT8) and (CT9) follow as in [50](../50-conditional/criterion.md). For clarity, writing $a,a'$ for the two success probabilities and $b,b'$ for their marked success probabilities, one has
$$
 \min(a,a')|b/a-b'/a'|^2\le |b-b'|+|a-a'|.
$$
If a denominator is zero the weighted left side is zero. Otherwise use the bound one on each quotient and first take just the absolute difference. The right side is bounded by twice the total error probability in the common fill. The minimum of success probabilities bounds the common success probability from above.

The computation (CT11)–(CT13) of 50 with (CP2) therefore gives the bound
$$
 C[n^{-1}+l\exp(-cK/l)+n^{-9}+l/K]
$$
for the left side of (CP1). The term $l/K$ uses the sum over $i$ of squared martingale increments from $i$ to $i+l$, bounded by $l$ per martingale, and the independent uniform choice among the first $\lfloor K/2\rfloor$ good indices. The term from the other cases is just (CP2), since the two conditional means lie in $[0,1]$. The two original experiments are independent, giving the two variances and squared difference of means. This proves (CP1) and the theorem. $\square$

**Corollary 2.** There is a number $\delta=\lim_{k\to\infty} q(k)$, with
$$
 \sup_{k\ge n}|q(k)-\delta|\le C\sqrt{\log\log n/\log n}.
 \tag{CP6}
$$
Both (ST15) and the centered test (ST16) hold.

**Proof.** Apply (CP1) on the ranges $[n^{2^j},n^{2^{j+1}}]$. The sum of the absolute-difference bounds is at most a constant times
$$
 \sum_{j\ge0}\sqrt{\frac{\log\log n+j+1}{2^j\log n}}
       \le C\sqrt{\log\log n/\log n}.
$$
This gives the uniform Cauchy estimate and (CP6), including Cesàro convergence. For (ST16) apply Theorem 3, §3, of 50 with the verified hypotheses. Its approximation of terminal observations by the coarsest exterior uses only the upper duration bound, unchanged in 55. $\square$

