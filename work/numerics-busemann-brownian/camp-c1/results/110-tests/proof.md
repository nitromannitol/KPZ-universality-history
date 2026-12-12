# Upper tests visible after refinement

## 1. Reports and tests

Use [108](../108-slacks/proof.md) and the observations of [109](../109-brackets/proof.md) with exact shear. Here cells and boxes are nested, with a fixed radius $D$ chosen sufficiently large. At the coarsest level retain each cell meeting (N2) of [107](../107-age/proof.md) and use all its descendants. Write $h_i$ for the report at level $i$, consisting of the cell $c_i$ of the ordinary meeting or displaced source, the pinned initial profile and the weights outside $\mathcal B_{c_i}$. No terminal information is otherwise reported. On the ordinary outcomes with no retained cell use a flag with full data. Use the difference $Z$ and the capped logarithmic depths $y_i$ in (S9). All ordinary events below are off the flag.

At a fixed report $h_i=h$ let $\mathcal L_h(E)$ be the fresh ordinary probability in that box of meeting in $c_i$ with condition $E$. For example $\mathcal L_h(Z\in I)=a(h;I)$ of 109. Write $\mathcal D_h(E)$ for the corresponding displaced integral on success summing sources in that cell. We use the same background weights at the two marked stations as in [104](../104-reports/proof.md), unused by the experiment. In both cases the unconditioned report density is the corresponding integral with $E$ empty of restrictions, relative to counting measure on cells times the original exterior law for each cell. If $j>i$, extending a report to level $j$ uses the measure
$$
        M_{h,j}=\sum_{c'\subset c_i}\delta_{c'}\otimes
                  \mathbb P_{\mathcal B_{c_i}\setminus\mathcal B_{c'}}
 \tag{U1}
$$
on additional data, with the sum over level-$j$ subcells. The law on the additional weights is product. The mass of $M_{h,j}$ is at most $\exp(C_{\rm grid}(j-i))$ by 108. For either integral, with any further condition on its experiment, integration of the corresponding finer integrals against $M_{h,j}$ gives the original one. Indeed fix the finer cell first and partition the meeting event or mark sum by this choice, then integrate first in the smaller box. The earlier reports are determined by later reports. In particular these identities do not require any absolute continuity between the two laws.

**Theorem 1.** Fix a desired loss of at most $\epsilon_0 N$ indices, $\epsilon_0>0$. All tests in 108 and 109 can be combined with the following tests within this loss. For any prescribed $D'>0$ the exceptional probability or mass within the retained cells is $O(n^{-D'})$. Use $a>0$ in (S9) sufficiently small, with an allowed upper bound $c\zeta$ for a constant $c>0$ independent of $\chi,\epsilon_0$ and the geometric choices. The estimates below are uniform for $n$ large. The tests do not depend on any $0<\epsilon<1$ used in the exponents.

* At each passing index $i$ with $y_i\ge1$, both experiments satisfy
$$
            Z\in I_i(h_{i+1},b_i,d_i),\qquad
            b_i=\lfloor y_i\rfloor ,
 \tag{U2}
$$
for some $d_i$ in a fixed finite list of labels. Here $I_i$ is a closed interval of radius $A_i e^{-b_i}$ with center specified by the finer exterior and the label. A multiple of an interval below denotes the interval with the same center and multiplied radius. At any fixed $h_{i+1}$,
$$
 \mathcal L_{h_{i+1}}(Z\in 4I_i,\ i\text{ passes})
     +\mathcal D_{h_{i+1}}(Z\in 4I_i,\ i\text{ passes})
                      \le C e^{-b_i} . \tag{U3}
$$
This holds also with $b_i,d_i$ arbitrary fixed labels, $1\le b_i\le aN$, independently of how the interval is used on a particular realization.
* There is an integer $l\ge2$ and an event $\mathcal U_i$ measurable in $h_{i+l}$ containing the ordinary passing event at $i$ up to null sets. For the same fixed labels, at almost every $h_{i+1}$,
$$
       \mathcal L_{h_{i+1}}(Z\in 4 I_i,\ \mathcal U_i)
                       \le C_\epsilon e^{-(1-\epsilon)b_i}.
 \tag{U4}
$$
Here there are **no further conditions on the realized array** on the left. In particular the condition $\mathcal U_i$ can be retained when the interior of a still smaller box is resampled subject to the finer report.
* At any passing index in either experiment with $y_i<aN$, the ordinary lower bound at its report is
$$
       \mathcal L_{h_i}\{|Z_{\rm new}-Z|\le A_i e^{-y_i}\}
                   \ge c_\epsilon e^{-(1+\epsilon)y_i}.
 \tag{U5}
$$
This is (R1) with old and new experiments distinguished.

Constants can depend on the common parameters, choices of tests and loss, and in (U4)–(U5) on $\epsilon$. The fixed number of levels at the ends where a required earlier or later index is unavailable are included in the allowed loss.

## 2. Exterior intervals

Require at $i$ the arm bounds of 107 on $[T_i,3T_i/2]$ in local time, and the list conclusion of [106, Lemma 1](../106-connections/proof.md) there. This strip precedes $t_i$. The selected paths are disjoint, so on at least one listed cut they are in the two respective separated windows. Between the windows take the nearest station to the midpoint of the gap. For the corresponding label $d_i$ the center of $I_i$ is $\Delta$ at this station on that cut. Take a default center zero for infeasible data. The required continuations are finite at the selected stations and between them, since the two crossed continuations are finite at $t_i$ and optimization can follow the selected paths to that cut. Along each of the selected paths at the listed cut, the corresponding slack is no larger than at $t_i$ by prefix comparison. Monotonicity in the station thus places this $\Delta$ within $g_i$ of $Z$. Since $y_i\ge1$ implies $g_i\le A_i e^{-b_i}$ this proves (U2).

Every listed cut is after the top of the entire box at $i+1$ by time separation and nesting. Thus both the choice of list available from the geometry of $c_i$ and the interval center for **each fixed label** are determined at $h_{i+1}$. We do not assert that the correct label is known there. Include at $i$ the passing tests for (E2) of 104 at $i+1$. At that finer report take its interval center as just specified and radius $4A_i e^{-b_i}$. The total bound in (E2) covers a radius exceeding $A_{i+1}$. The one-step cost ratio is bounded, $d^2$ is bounded below on the compact, and $W_{i+1}^{-\kappa}\le C e^{-aN}$ with $\kappa$ as in (E2) on taking $a$ small. In fact (A2) of [102](../102-seeds/proof.md) permits any fixed $\kappa<1/6$ independently of the windows and $W_{i+1}\ge c n^{\zeta/2}$. Thus (U3) holds for these passing parts. Similarly $e^{-aN}\ge T_i^{-\lambda_0}$ in 109 after reducing the upper bound on $a$. This proves (U5) when below the cap.

## 3. Occupation forced by finer data

We give the proof of (U4) since the earlier tests in (U3) may concern the actual realization of still finer weights. We adapt [92, §25](../92-full/tex/upper.tex) to a finite list with the conditional completion test. Work for now at level $r=i+1$ and use $T,W,A,s,X$ locally there. We construct ordinary tests $\mathcal T_r$ at the original realization. These tests will be required for $i$ to pass in the ordinary law.

### Bounds from an earlier level

Choose a fixed large integer $j_0$ and, for $r>j_0$, define
$$
                  D_r'=W_{r-j_0}/W_r .
$$
The ratio is bounded below by $8^{j_0}$ and above by a fixed constant depending on $j_0$ by (G2). Use a temporary box $|s|\le2T,\ |X|\le D'_r$ for the following comparisons. Fix the final observation radius $D$ larger than all these $D_r'+3$ and sufficiently large also for the tests in 109, in the order specified below.

As part of $\mathcal T_r$ require such a bound on the **ordinary** continuations to each terminal from every point of the temporary box,
$$
                      |R_Y(p)|\le C_* \sqrt{D_r'} . \tag{U6}
$$
Here $R_Y(p)$ has the definition in 109 §2 for the original ordinary array with a common pin. To obtain this bound use the proof of (R3) there at level $r-j_0$ in the fixed range $|X_{\rm earlier}|\le4,\ |s_{\rm earlier}|\le2T_{r-j_0}$. The entire temporary box lies inside that range by nesting, the time ratio and the center error, since a transverse distance of $D_r' W_r$ equals $W_{r-j_0}$. At that earlier level the actual option is ordinary, so the lower as well as upper price comparison holds throughout the specified range, by using $q_Y$ at local time $4T_{r-j_0}$ as in §2 of 109. Change the units back by $A_{r-j_0}/A_r=\sqrt{D'_r}$, keeping its pin. The constant $C_*$ is fixed independently of $j_0,D$. Skipping the first $j_0$ levels costs only a fixed number and any earlier level supplying a bound is used once.

### Escape from a smaller box

Put $h=T/8$ in local time formulas. Require the actual upper and lower tests (R2) of 109 with fixed windows and constants on $[-2T,2T]$. In particular impose the translated and original tests on $[-h,h]$ giving the connections from exits of $H^+$ to every central station within 2 at $h$, with $H^-,H^+$ as in 109 §4. Include the lower connection at $|X|\le2$ from $h$ to $2T$. The constants here are fixed before $j_0,D$. Let $l$ be sufficiently large after $D$ is fixed that the closed box of every descendant at $i+l$ lies strictly inside $H^-$ by the width and time ratios and the cell-center bounds. In particular a change in this descendant leaves all these **avoiding** connections available.

Suppose $\mathcal T_r$ holds for one array with the reported cells. Make any change to the weights in that descendant box, retaining the ordinary rule and requiring a meeting in that same descendant cell. From this new meeting to either terminal, take the last contact $p'$ with $H^+$ and then the last contact $p''$ with the temporary box. The new meeting is in $H^-$, and outside the descendant box all weights are the old ones. The site $p'$ is an exit as in 109. From it we can go to the station $q_+$ nearest $X=0$ at $2T$ and continue optimally to the terminal, using the indicated avoiding connections and then the old data. This gives by optimality
$$
               e(\pi|_{[p',p'']})+R_Y(p'')\ge -C'+R_Y(q_+)
$$
for a fixed $C'$. Both the path portion and its continuation after $p''$ use only unchanged weights, including when a portion leaves the box and returns. Apply (R2) to this entire old portion starting at $|X|\le R_0+1$ and use (U6). Its diameter is at most $C''\sqrt{D'_r}$, with $C''$ independent of $j_0,D$. Choose $j_0$ sufficiently large, after the constants just used. Then this portion stays strictly inside the lateral faces with a margin at least three, so $p''$ must be on the top cut. The entire strip $[T,3T/2]$ of each path therefore lies in $|X|\le D'_r-2$.

### Visibility and the probability bound

Finally include in $\mathcal T_r$ the conclusion of 106 Lemma 1 for disjoint geodesics on this strip in the last fixed window, including its completion tests. The pair on any such new draw is disjoint since their first backward meeting is in the descendant cell and predecessors are selected consistently. Thus there is occupation of a listed pair, including its two window restrictions, and the completion tests hold. All counted weights of these tubes are inside the fresh observation box at $r$ and outside the descendant. Their list depends only on the geometry and the chosen constants, and can be taken uniformly bounded since $D'_r$ has a common fixed upper bound (use the same mesh construction restricted to the needed range). All the actual tests can be required with the claimed frequency by 107, choosing the strip failure probability after the other constants. The prior frequency results on the fixed window in (U6) and the middle estimates do not depend on $j_0$ chosen after them. Now take $D$ as specified and then $l$. The one-step shifts and the fixed end losses can be accommodated within the prescribed $\epsilon_0 N$.

Define
$$
            \mathcal U_i=\{\mathbb P(\mathcal T_{i+1}\mid h_{i+l})>0\}
$$
off the flag. This contains $\mathcal T_{i+1}$ almost surely there. By the conditional ordinary law at $h_{i+l}$ there exists such a completion on almost every indicated report. Every other filling giving the same report changes only the descendant box and has its meeting in that descendant. Consequently the occupation conclusion holds for almost every ordinary array on $\mathcal U_i$.

At fixed $h_{i+1}$ use the ordinary product law before imposing the meeting in that cell. For a given tube pair condition on all weights except the counted left tube. On the indicated occupation the two terminal heights are the maxima with paths required through the respective tubes with the specified window constraints. The right one is therefore given by a function of the conditioning data, and the left one by the left tube kernel with offsets determined by prefix heights and continuations. Indeed all the constrained paths are candidates for the original maxima and both actual selected paths meet their constraints. The prefix, suffix and right tube use none of the counted left-tube weights. The event $Z\in 4 I_i$ then places the left maximum in a fixed interval of radius $4 A_i e^{-b_i}$. The completion test of Lemma 1 is required. Apply (T1) for $T=T_{i+1}$ and use (S8). The radius in normalized units is at least $T_{i+1}^{-\lambda}$ for sufficiently small $a$ and when it exceeds one the trivial bound is enough. Sum over the bounded list of pairs. This proves (U4) by disintegration. There are only finitely many possible integer labels for fixed $n$; if $b_i$ is allowed to be a real fixed value, the same implication of occupation works uniformly before the interval test. We will need only integer labels.

This completes Theorem 1. In particular the upper event for ordinary experiments is visible after $l$ levels and can be used in a product of estimates at sufficiently separated changes without revealing the entire terminal difference.
