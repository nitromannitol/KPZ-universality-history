# A sum over changes of the two continuation slacks

## 1. Geometry and definitions

Use [107](../107-age/proof.md), with its notation $n,k,N,t_*,\chi,\zeta$ and hypotheses (bounded laws below critical top mass, compact difference labels avoiding zero). Take the levels of (N3) on a progression of dyadic exponents, in decreasing order, with step $L$ a fixed sufficiently large integer. Index them by $i=1,\ldots,m$ from largest to smallest duration. Write $T_i,W_i,A_i$ for the three scales. Take $L$ so the time and width ratios between successive levels are at least eight by (G2) of [96](../96-geometry/proof.md). In particular there are constants $0<c_0<C_0$ such that
$$
                  c_0(j-i)\le\log(A_i/A_j)\le C_0(j-i)
                   \qquad(1\le i<j\le m). \tag{S8}
$$
Here $\log$ without subscript is natural. Use the full progression within (N3), so $cN\le m\le CN$ for large $n$.

For the present proof take the time cells of length $T_i/8$ with grid origin zero, half open, with their true center times $t_{c_i}$. These times are integers. We can use the moving-coordinate space cells for $j-vt$ of lengths $2^{\lfloor\log_2 W_i\rfloor}/64$ with the same grid origin, rounding the center station for the boxes. The cells are nested and those of level $j$ in a cell of level $i$ number at most $\exp(C_{\rm grid}(j-i))$ by (G2), with a constant depending only on the growth constants and $L$. The conclusions about slacks themselves only use the time grid. All centers below are taken in the level-one cells meeting (N2) of 107. Denote the probability or mass of the two experiments on this union of cells by $\mathbb P$ or $\nu$ as appropriate, without renormalizing. The omitted terms are $O(n^{-\alpha})$ there for some $\alpha>0$. When summing probabilities at individual cell exteriors we can work in the original full ordinary law.

For each center follow the selected paths at the times
$$
                        t_i=t_{c_i}+2T_i .
$$
These times run from later to earlier, all between the center and the terminals. For $Y=F,G$ let $l_Y(t)$ be the selected station there at time $t$, and let $L_Y(t,l)$ be the raw passage to terminal $Y$ from $(l,t)$ omitting that station. Write
$$
       Z=\text{raw height at }F-\text{raw height at }G,\qquad
                 \Delta(t,l)=L_F(t,l)-L_G(t,l).
$$
This reverses the sign of the difference in [104](../104-reports/proof.md). Put
$$
 \ell_i=\Delta(t_i,l_F(t_i))-Z,\quad
 r_i=Z-\Delta(t_i,l_G(t_i)),\quad
 g_i=\ell_i+r_i,\qquad
 y_i=\min\{aN,(\log(A_i/g_i))^+\} . \tag{S9}
$$
Here $a>0$ is a fixed small cap parameter and $g_i$ is in raw units. This symbol is different from the normalized window oscillation $g(h)$ of 104. Put a slack at $+\infty$ for an impossible crossed continuation, use $y_i=0$ if $g_i=\infty$ and $y_i=aN$ if $g_i=0$. Both slacks are nonnegative and nonincreasing in $i$. In fact $\ell_i$ is precisely the loss from the optimal raw height of $G$ when following the selected path to $F$ up to $t_i$ and then continuing optimally to $G$. The assertion follows by dropping part of this prescribed prefix as $i$ increases. The same applies to $r_i$ and between the indicated cuts. These comparisons do not require strict inequalities.

Select as good any subsequence of levels such that the following tests hold on each of them.
1. On $[t_i,t_i+T_i]$ both selected paths lie in a fixed window $|X|\le B$ in the moving coordinates of that cell. The two continuation values are finite at both selected stations at $t_i$.
2. On this same strip the test of [106, Lemma 1](../106-connections/proof.md) holds for the window $B$. Thus every pair of disjoint geodesics there within this window uses one of a bounded family of pairs of tubes with the specified station windows and $C_{\rm tube}$.

For any fixed positive loss fraction these two tests can hold simultaneously on the selected experiments at all but this fraction of levels, outside an exceptional probability or mass $O(n^{-D'})$ on the indicated cells for any prescribed $D'>0$. Indeed take $B$ large for the location estimate of [107, §3](../107-age/proof.md), including positions at local time $4T_i$ to guarantee crossed communication. Then take the error of Lemma 1 sufficiently small for the deterministic strips as there. Further restrictions on the subsequence are allowed.

Write the good subsequence as $i_1<\cdots<i_J$. A change is an index $h<J$ with $g_{i_h}>g_{i_{h+1}}$. Let $\mathcal C$ be the set of changes. The main estimate is simultaneous over all such subsequences.

**Theorem 1.** For every $D'>0$ and sufficiently small fixed $a>0$, there is a finite constant $C_*$ such that outside probability and mass $O(n^{-D'})$ on the indicated cells,
$$
          \sum_{h\in\mathcal C}
             (1+y_{i_h}+y_{i_{h+1}})\le C_*N. \tag{S10}
$$
The permissible upper bound on $a$ can be taken to be $c\zeta$ with $c>0$ independent of $\chi$, the window and all test errors. The constant $C_*$ may depend on the window and tests, as well as the band parameters and desired error power. This is useful even when that constant is large. The estimate does not count an unchanged pair of raw slacks as new information.

## 2. A path differing after a change

Suppose $h\in\mathcal C$, $h>1$, and abbreviate $p=i_{h-1},i=i_h,j=i_{h+1}$. First let $\ell_i>\ell_j$. Take an optimizing path $C$ from $l_F(t_j)$ at time $t_j$ to $G$. It can be chosen weakly to the left of the selected path to $G$ from this cut on. They start in that order, and at their first meeting one may switch onto the selected path without changing the optimal continuation value. At every time from $t_i$ onward it is **strictly to the right** of the selected path to $F$. To see this, if its position at $t$ were at or left of $l_F(t)$, the crossed continuation to $F$ from this position is feasible by order and the two known continuations (the feasible station intervals have ordered endpoints). Using this candidate along $C$ and then monotonicity of the continuation difference gives
$$
  \Delta(t_j,l_F(t_j))\ge\Delta(t,C(t))
                \ge\Delta(t,l_F(t))\ge Z+\ell_i .
$$
The monotonicity in the station follows by exchanging the two crossed paths, and the final comparison is by monotonicity of slack in time. This contradicts $\ell_j<\ell_i$. The same argument only needs times on $[t_i,t_i+T_i]$. Hence $C$ and the selected left path give disjoint geodesics on that strip in the required window. For $r_i>r_j$ take instead the path from $l_G(t_j)$ to $F$, choosing it weakly to the right of the selected left path. It is strictly left of the right path throughout the strip, by the reversed inequalities.

For the left case take the fixed starting vertex $O'$ to be the meeting in the ordinary experiment or the left child at the source time in the displaced experiment. Consider the following two candidates from $O'$ to $G$ with the starting weight omitted.
* Follow the selected left path through $t_p$, then continue optimally to $G$.
* Follow the selected left path through $t_j$, then continue along $C$.

Both are within $g_p$ of the optimal score from $O'$ to $G$. With the original accumulated height at $O'$ they attain the full height of $G$ minus $\ell_p,\ell_j$ respectively, and even the optimum from $O'$ with that height cannot exceed the full height. The first candidate follows the selected left path throughout the strip of $i$, since $t_i+T_i<t_p$. Call the tube for this path the reference tube, and the tube for $C$ the alternate tube. The two candidates follow the same reference path **before** $t_j$. In the right case use the ordinary meeting or right child, terminal $F$, and the right selected reference path instead. All these candidate scores use ordinary weights strictly after the starting vertex even for a displaced source.

## 3. Product bound on a collection of changes

Fix a possible center and a subsequence of levels, a set of changes among $h>1$ all of the same parity in $h$, and for these changes fix the same side of the strict decrease, either left or right. Keep only tests with $y_{i_{h-1}}\ge1$, and prescribe the respective integers $m_h=\lfloor y_{i_{h-1}}\rfloor\ge1$. Choose one tube pair and assignment for each of the indicated tests. For a change with indices $p,i,j$ as above the allowed score difference for that test will be
$$
                         a_h=A_p e^{-m_h}\ge g_p . \tag{S11}
$$
Order the tests by increasing physical time. Every test strictly earlier than the one at $i$ ends before $t_j$ by the parity choice and the separation of levels, since its level index is at least $i_{h+2}$. The candidates of §2 use the reference tubes at all these earlier tests, with the prescribed positions in the cut windows.

For this deterministic choice of data take two maxima from $O'$ to the indicated opposite terminal. Require both paths through all earlier reference tubes and their specified cut windows. At the current interval require one through the current reference tube and windows, the other through the current alternate tube and windows. Impose no later constraints. All tube requirements here mean confinement throughout the specified time interval. The choices of stations at the cuts are free over the listed windows. If the prescribed changes and tube occupations occur, these two maxima are finite and their difference has absolute value at most $a_h$. Both are bounded above by the unrestricted maximum and admit the candidates of §2.

Integrate in the displayed chronological order, each time removing the counted variables of the current alternate tube. The reference maximum and all tests still to be integrated are measurable without these variables. Indeed the later tests use the current reference tube during the current interval, hence no weight of the alternate one. Their own conditional completion tests depend only on their respective tubes. For the alternate maximum at the current step the prefix and suffix give offsets independent of the removed variables. Infeasible sites can be omitted, with a failed comparison if the maximum is infeasible. Impose the completion test for this alternate tube, which is necessary for the event being bounded. Thus (T1) with $\epsilon=1/2$ bounds the conditional probability by
$$
               C\exp\big(-m_h/2+C_5(i-p)\big). \tag{S12}
$$
For $a_h/A_i\ge1$ use the trivial bound by one with (S8). Otherwise $a_h/A_i\ge e^{-aN}$, which is above the lower threshold $T_i^{-\lambda}$ of (T1) for $a<\lambda\zeta\log 2$ by (N3). Recall that the width exponent can be fixed independently of the finitely many tube geometries. The use of the conditional agreement test in (T1) is what allows the indicated path through a tube to be only approximately optimal. There is no conditioning on whether the center was chosen or whether a slack changed on this upper side of the estimate. At a displaced center the comparison does not involve the marked weights at all.

The product of (S12) over these changes has the sum of $i-p$ bounded by the total number of levels. All choices of subsequences, subsets of changes and bounded lists of discrete tube assignments cost at most $\exp(C_6 N)$ in the union. The number of centers costs at most another factor of this form by (N1)–(N2). In the displaced case integrate the finite area factor and sum over the centers. Sum the product over the positive integer labels with $\sum m_h\ge H N$, using
$$
 e^{-\sum m_h/2}\le e^{-H N/4}\prod_h e^{-m_h/4}.
$$
The product of summed geometric series also costs at most exponential in $N$ with fixed coefficient. Taking $H$ large proves that the total of these labels in any of the four side and parity choices is at most $H N$ outside the desired error. At a change with both slacks decreasing one may assign either side. Including the lost fractions of the labels and changes with small depths, we obtain
$$
                 \sum_{h\in\mathcal C,\ h>1} y_{i_{h-1}}\le C_7 N.
 \tag{S13}
$$

## 4. Moving the index by two places

By monotonicity of the raw gaps and (S8),
$$
                 y_i\le y_j+C_0(j-i)\qquad(i<j).
 \tag{S14}
$$
This holds also at the cap and at depth zero, including infinite and zero raw gaps. Enumerate $\mathcal C$ as $h_1<\cdots<h_b$. For $a'\le b-2$ we have
$h_{a'+2}-1\ge h_{a'}+1$. Bound both $y_{i_{h_{a'}}}$ and $y_{i_{h_{a'}+1}}$ by $y_{i_{h_{a'+2}-1}}$ plus $C_0(i_{h_{a'+2}}-i_{h_{a'}})$, using (S14). These depths are counted in (S13) and the lengths sum to at most twice the range in level indices. The final two changes need at most four copies of the cap $aN$. This proves (S10).
