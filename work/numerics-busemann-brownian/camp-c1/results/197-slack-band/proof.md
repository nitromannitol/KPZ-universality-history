# Continuation slacks on a band under the natural age

Assume (UM1) and (VS1) with the parameters and hypotheses of [196](../196-slab-tests/proof.md). Take a full progression of integer levels $r$ in (NA1) of [192](../192-near-age-arms/proof.md) in decreasing order, with one fixed residue modulo a fixed $L$ sufficiently large for adjacent duration and width ratios at least eight. Use $T_i,W_i,A_i$ at its $i$th level, $1\le i\le m$, and $N=\log_2 k$. Then $c_g N\le m\le C N$ at large $k$, with bounds independent of $b<g/2$, and
$$
                 c_0(j-i)\le\log(A_i/A_j)\le C_0(j-i)
                                      \quad(i<j) .              \tag{SB1}
$$
These follow from (G2). The exact-shear time and position grids are those of [108 §1](../108-slacks/proof.md), with lengths $T_i/8$ and $2^{\lfloor\log_2 W_i\rfloor}/64$ for $t$ and $y=i_{\rm station}-vt$, with half-open cells. We may use any aligned grids with these time cuts as in [109](../109-brackets/proof.md) and a shear error $o(1)$ in the specified units. Whenever retaining cells to sum over possible histories, take the cells at the first level meeting
$$
 t_* k^{-\rho\eta_0/4}\le -t\le t_* k^{\rho\eta_0/4},
                          \qquad |y|\le M=k^{1+\eta_0}        \tag{SB2}
$$
and all their descendants. At each cell consider the entire cell. Here $\eta_0$ can be as small as desired in 194, in particular smaller than $b$. The omitted mass and probability are polynomially small by (CS1). The tested cells for a fixed upper level are in a polynomial box by (G2) and (SB2), and all needed time windows occur before the terminals.

The definitions of $Z,\Delta,\ell_i,r_i,g_i,y_i$ are exactly (S9) in 108 with this $N$ and a sufficiently small fixed cap parameter $a>0$. Thus $Z$ is the raw height at station zero minus that at $k$, and $\Delta$ is the difference of raw continuations to these two terminals. At time $t_i=t_{c_i}+2T_i$ the left slack is $\Delta$ at the selected left station minus $Z$ and the right slack is $Z$ minus $\Delta$ at the selected right station. Their sum is $g_i$, and $y_i=\min(aN,(\log(A_i/g_i))^+)$. Use the conventions on impossible continuations and zero gaps in 108. Histories $h_i$ contain cell, earlier pinned profile and exterior of the fresh box of fixed radius $D$ as in [110 §1](../110-tests/proof.md), with no terminal difference. Take the initial cut at a deterministic age larger than all the tested ages and windows, for instance $\lceil k^6\rceil$. The two fixed-exterior integrals are denoted by $\mathcal L_h,\mathcal D_h$ as there. The product refinement identity (U1) and its cost bound hold by the same disintegration, since the fresh sets are nested for sufficiently large $k$ by the cell errors and the ratio eight. The grid cost constant in that bound uses only $L$ and the scale constants.

**Theorem.** The good levels of 108, using the pair selection of [170 §4](../170-intervals/proof.md), can be required together with (EU1) and the tests of (EU2) in [188](../188-exterior-upper/proof.md). There are further tests giving (U2),(U3) in 110 with the following conclusions.
* Both experiments pass all but any prescribed positive fraction of the levels, apart from a probability and mass $C k^{-c}$ for some $c>0$. This includes the cost of the omitted cells. The assertions at a single passing level are deterministic or fixed-exterior estimates with no further exceptions other than null sets.
* For **every** subsequence $i_1<\dots<i_J$ passing the good-level requirements of 108, put $\mathcal C=\{h<J:g_{i_h}>g_{i_{h+1}}\}$. Simultaneously, except for probability and mass $C_{D'} k^{-D'}$ in the retained cells for any fixed $D'>0$,
$$
               \sum_{h\in\mathcal C}
                   (1+y_{i_h}+y_{i_{h+1}})\le C_* N.        \tag{SB3}
$$
* At a passing level $i<m$ with $y_i\ge1$ put $b_i=\lfloor y_i\rfloor$. For some label in a bounded list the interval $I_i$ of radius $A_i e^{-b_i}$ with the center specified by $h_{i+1}$ and that label contains $Z$. At fixed $h_{i+1}$, for any one label and any allowed integer $1\le b_i\le aN$,
$$
      \mathcal L_{h_{i+1}}(Z\in4I_i,\ i\text{ passes})
      +\mathcal D_{h_{i+1}}(Z\in4I_i,\ i\text{ passes})
                                        \le C e^{-b_i}.      \tag{SB4}
$$
The upper bound on $a$ can be fixed independently of the loss, the geometric constants and $b,g$ in the given range. The constant in (SB3) may depend on all the fixed choices including the desired power. No assertion of ordinary visibility as in (U4) or a lower bound (U5) is part of this theorem.

## 1. Tests and product estimate

Slacks are nonnegative and nonincreasing with $i$ as in 108. Prescribing the selected left path up through $t_i$ then using the other terminal loses exactly the left slack relative to the optimum for that terminal. Prescribing a shorter prefix only decreases the loss. Both comparisons are on the same graph even in a displaced experiment. (NA12) of 192 gives confinement in the moving frame throughout the strip $[2T_i,3T_i]$ in local time with the bounds at $4T_i$ used to ensure communication. In particular (EU1) suffices. The two selected paths are disjoint there by the tie rule and the first meeting or forced marks. Use the pair selection of 170 on this strip and on $[T_i,3T_i/2]$ in local time. Their failure probabilities in the ordinary product law can be arbitrarily small after the window has been fixed. For each of the two families the strips for a fixed center vertex are disjoint in charged layers, including with the time rounding since ratios are at least eight. Thus if a fixed positive fraction fails, summing over subsets gives the error at most $2^m\epsilon^{c m}$ for the respective failure threshold $\epsilon$. Take it small for the polynomial union over vertices and possible sources, with the area density integrated. These tests are entirely after the center, in ordinary weights. We may additionally require at $i$ the tests of 188 at $i+1$, charging the last index to the allowed loss.

We verify (SB3) using [108 §§2–4](../108-slacks/proof.md). At a strict left change with $h>1$, put $p=i_{h-1},\,i=i_h,\,j=i_{h+1}$. The path from the left station at $t_j$ continuing optimally to the right terminal can be chosen weakly to the left of the selected right path up to their first meeting and coincident afterwards. It lies strictly to the right of the selected left path throughout the strip at $i$. Indeed a violation would give a crossed continuation with
$$
      Z+\ell_j=\Delta(t_j,l_F(t_j))
          \ge\Delta(t,C(t))\ge\Delta(t,l_F(t))\ge Z+\ell_i ,
$$
where $C(t)$ is the station of this optimizing continuation, by exchange and slack monotonicity. Feasibility of the crossed continuation follows by order of the feasible intervals as in 108. In the right change use the reverse inequalities, interchanging the roles of the selected paths. Thus both disjoint paths in this comparison fit a listed pair in the strip. From the center (corresponding child for a displacement) to the opposite terminal, follow the selected path to $t_p$ before switching, or switch at $t_j$ instead. Both candidates are within $g_p$ of optimality, since their two losses including the original accumulated input are bounded by $g_p$. They share the prefix through $t_j$, and the first uses the reference tube at level $i$, the second the alternate tube.

Choose changes of a common parity in $h$ and a common side. For those with $y_p\ge1$ prescribe $m_h=\lfloor y_p\rfloor$, the center, subsequence, changes and tube assignments. The difference threshold is $A_p e^{-m_h}\ge g_p$. For each comparison restrict both competing maxima to use the reference tubes and specified windows at all earlier physical-time tests and one each of the current two tubes. By parity every such earlier strip ends before $t_j$. The candidates just constructed meet all these restrictions. Integrate out the alternate tubes in chronological order. The constrained reference maximum and every remaining later test avoid the current alternate tube, including its charged sites on its final cut. Conditional on all other sites the current alternate maximum uses independent fixed offsets at its endpoint lists. Empty lists cannot contribute. Its acceptance test is on the tube alone. Thus [170, (IB9)](../170-intervals/proof.md) with $\epsilon=1/2$ gives the conditional upper bound
$$
                  C\exp(-m_h/2+C_5(i-p)).
$$
Indeed $A_p e^{-m_h}/A_i$ is at least $e^{-a N}\ge T_i^{-\lambda'}$ when $a$ is small since $T_i\ge k^{1/2}$, and (SB1) bounds the ratio from above. A radius above one in scale units uses the trivial bound. This argument drops the selection and all other restrictions before integration, except for the deterministic comparison events and the acceptance tests. In particular, after the chosen starting site all weights are ordinary and no area variable occurs there.

The lengths $i-p$ have sum at most $m$ for the selected tests. All choices other than the integer depths cost $\exp(O(N))$ in a union bound, including the choice of centers and, in the displaced measure, integration against the finite area kernel. As in (S13), for $\sum m_h\ge H N$ use
$$
                   e^{-\sum m_h/2}\le e^{-H N/4}
                                            \prod_h e^{-m_h/4}.
$$
The remaining geometric sums cost at most another $\exp(O(N))$. Choose $H$ large for the desired power. Adding the four parity and side bounds and rounding gives $\sum_{h\in\mathcal C,\,h>1} y_{i_{h-1}}\le C N$. For the last transfer $y_i\le y_j+C_0(j-i)$ whenever $i<j$, by (SB1) and monotonicity of $g$. In the ordered list of changes, each change except the final two charges both of its depths to the predecessor index of the change two places later. The total charged length is at most twice the range of indices for either depth and the final two changes cost at most four caps. This proves (SB3).

## 2. Intervals determined after one refinement

In the strip $[T_i,3T_i/2]$ the selected paths use some listed pair. On its initial cut take a station in the gap nearest its midpoint. Its two continuations are feasible because the selected stations on both sides can continue to either terminal by way of $t_i$. At this intermediate station $\Delta$ differs from $Z$ by at most $g_i$, by monotonicity in the station and the two slack inequalities along the selected paths. Use this value of $\Delta$ as the interval center for that label, defaulting to zero on infeasible data for any unused label. The choices of cut and intermediate station are deterministic from the cell and label, and all continuations use weights beyond the finer box since the ratio of durations is at least eight. Thus the interval for a specified label is exterior data at $h_{i+1}$. For the used label the inclusion follows from $g_i\le A_i e^{-b_i}$.

At that fixed finer report, use (EU2) of 188 for the realizations passing the required tests there. The two measures enter with coefficients one, including when $d=0$. The radius ratio is $4(A_i/A_{i+1})e^{-b_i}$, with the prefactor bounded since $L$ is fixed. Use the constant total estimate if that ratio is above one. Since $W_{i+1}\ge c T_{i+1}^{1/2}\ge c k^{1/4}$, the error $W_{i+1}^{-\kappa}$ is at most $C e^{-aN}$ for $a$ sufficiently small independently of geometric choices by 188. This gives (SB4). $\square$
