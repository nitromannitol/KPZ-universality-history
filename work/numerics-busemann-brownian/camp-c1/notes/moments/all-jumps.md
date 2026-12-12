# All moments of the number of angular jumps

Use [the real-weight coupling and hypotheses of Theorem 37](finite-angles.md), in particular the two-sided stationary first moment hypothesis (MV76) on a compact interval $J$ with nonempty interior. Continue to work on a compact subinterval $I$ in that interior and to permit a small fixed enlargement within the interior. Put
$$
 s=\frac1{1-\beta}>1 .
$$
In the notation of Theorem 37, $N_k(Q)$ counts the jumps of $p\mapsto B^p(0,k e_1)$ in the interval $Q$.

**Theorem 38. Conditional author proof pending check.** Uniformly in $k\ge1$, intervals $Q\subset I$ and each fixed finite $r\ge1$,
$$
 \|N_k(Q)\|_r\le C_r\left(1+|Q|\, k^{1-\beta}\right).
 \tag{MV105}
$$
The result strengthens (MV99), which by itself requires $r<s$. The proof combines the averaging over starts in (MV103) with approximate independence of paths in separated angular intervals by [Theorem 29](separation.md). The latter will be used above a deterministic intermediate row depending on the gap between two groups of means. The input (MV76) is still unproved at the selected law and direction.

## Setup

Use the cells and heights in [Theorem 37](finite-angles.md), including the same fixed large branching integer $M$. On $Q_0$ of length $\eta k^{-1/s}$ fix an arbitrary finite test partition. Fix a positive level $j$, and put
$$
 B=M^j,\qquad W=k B^s,\qquad \Delta=\eta W^{-1/s}.
$$
There are $B$ cells at this level, of length $\Delta$. Number them in order of increasing means. Cell $i$ has center $a_i$, contact ratio $\rho_i=\rho(a_i)$, height $h_i$ and parent height $h_i^-$. Its count of assigned changes with starting column zero in Theorem 37 is denoted by $Z_i$. Then $Z_i$ has all finite moments uniformly by (MV102) and (MV100). We will prove for each positive integer $r$ that
$$
 \mathbb E\left(\sum_{i=1}^B Z_i\right)^r\le C_r B^{-(s-1)/2}.
 \tag{MV106}
$$
Only sufficiently large $B$ need to be considered. Constants below may depend on $r$ and the fixed data of Theorem 37, in particular on $M$.

For $0\le t\le h_i^-/2$ an integer and $L$ an interval of columns, let $E_i(t,L)$ be the following event. At some test mean in the closure of cell $i$, two paths from columns in $L$ on row $t$ have different first entrances on row $h_i^-$ and the same first entrance on row $h_i$. In particular
$$
 Z_i>0\quad\Longrightarrow\quad E_i(0,[0,k]).
 \tag{MV107}
$$

## Counting possible locations

**Step 1. An estimate uniform in the earlier row.** For a deterministic interval $L$ of length at most $C_0 W$ define
$$
 A_i(t,L)=\#\{y\in L\cap\mathbb Z:E_i(t,[y,y+1])\}.
$$
For $0\le t\le h_i^-/2$ we have
$$
 \| A_i(t,L)\|_u\le C_{u,C_0}\qquad(1\le u<\infty).
 \tag{MV108}
$$
To check this, the widths at the remaining heights $h_i-t$ and $h_i^--t$ are comparable to $W$ for every mean in the cell. This follows from [(MV80)](angles.md) at the two full heights, using the fixed ratio $W/W_{j-1}=M^s$, and [(DL5)](../direction/balanced.md) for the remaining heights. The entrance count proof of [(MV77)](angles.md) applies at any height $h$ with $w_h(a)\asymp W$, for starts in an interval of at most $C_0 W+2$ columns and means in an interval of length $c W^{-1/s}$ about $a$, with $c$ sufficiently small. Indeed the proof there uses only $w_h,w_{2h}\asymp W$, $A_h,A_{2h}\asymp W^\beta$, and smallness of the coefficient $\eta$ in (MV79). Cover the starts and means by a bounded number of such intervals, using the width comparability at every center. Thus the sets of possible entrances at each of the two specified rows have all moments for starts in $L$ or an adjacent column. As in (MV103) at most one $y$ can realize given distinct columns $u<v$ at $h_i^-$ and a common column $z$ at $h_i$, using ordinary geodesics to $z$. This proves (MV108).

Also, if $E_i(t,L)$ holds, an adjacent pair of starts in $L$ witnesses it. All intermediate columns have the same later entrance and their earlier entrances are ordered, at the witnessing mean. Hence for $1\le R\le C_0 W$, an interval $L$ of radius $R$, and a positive integer $b\le C_0 W$,
$$
 \#\{0\le z<b:E_i(t,L+z)\}
 \le (2R+2) A_i(t,L+[0,b]).
 \tag{MV109}
$$
Each witnessing adjacent pair can belong to at most $2R+2$ translates. Taking $b=\lfloor W\rfloor$ and expectations gives
$$
 \mathbb P(E_i(t,L))\le C R/W
 \tag{MV110}
$$
by horizontal stationarity.

## Separating the angular intervals in a list

**Step 2. The scales for a split.** Fix a list of $m$ distinct indices $1\le i_1<\cdots<i_m\le B$, with $1\le m\le r$. We shall prove the following estimate, for any sufficiently small $\epsilon>0$ and any fixed large $A$,
$$
 \mathbb P\left(\bigcap_{l=1}^m E_{i_l}(0,[-k,k])\right)
 \le C_{\epsilon,A,r} B^{C_r\epsilon}
       \frac{k}{W}\prod_{l=1}^{m-1}(i_{l+1}-i_l)^{-s}
       + C_{\epsilon,A,r} B^{-A}.
 \tag{MV111}
$$
In exponents $C_r$ is independent of $\epsilon,A$. We give the details of the geometry needed to obtain the product.

Choose a large fixed $K$ as specified below. Start with the ordered list, and at each stage with a group of at least two indices split at its largest consecutive gap $L$ if $L\ge B^{K\epsilon}$, using the first such gap in case of ties. The two child groups consist of the indices on the two sides. A group not split is terminal. For a split group $G$ put
$$
 R_G=W (B^\epsilon/L)^s,\qquad t_G^*=M_{a_{i_*}}(R_G),
 \tag{MV112}
$$
where $i_*$ is its leftmost index in the list. Here $R_G\ge k B^{s\epsilon}$, and for successive split groups on a descending chain $R_G$ is nondecreasing, since the largest gap does not increase. The column variable $R_G$ is a comparison scale. Times at which groups split are integers and are denoted by $t_G$. Define $t_G$ to be the largest of $t_G^*$ and those of its ancestors. Write $t$ for the time at which a group is entered, that is the preceding split time, or zero at the root.

There exist constants $C_1,c_1>0$ independent of $\epsilon,K$ such that at every split, for every $i\in G$,
$$
 c B^{-C_1\epsilon} R_G\le w_{t_G}(a_i)\le C B^{C_1\epsilon} R_G,
 \qquad t_G<h_i^-/2,
 \tag{MV113}
$$
and for $i$ in the left child and $i'$ in the right child,
$$
 (\rho_i-\rho_{i'})t_G
 \ge c B^{c_1\epsilon}
  \max\{R_G,w_{t_G}(a_i),w_{t_G}(a_{i'})\}.
 \tag{MV114}
$$
These statements are for all sufficiently large $B$ after fixing the parameters, with $K$ chosen sufficiently large.

To prove them use $L_a(d)=\rho(a-d)-\rho(a+d)$ from [the balanced point proof](../direction/balanced.md). By (DL2), (DL10), on a slightly enlarged compact interval there are fixed $c_2,C_2>0$ such that
$$
 c (e/d)^{c_2}\le L_a(e)/L_a(d)\le C (e/d)^{C_2},
 \qquad 0<d\le e\le e_0 .
 \tag{MV115}
$$
For the lower bound, on doubling the radius the two added intervals have mass bounded below by a constant times the corresponding old adjacent intervals by (DL2). Iterate the two doubling inequalities. The upper comparison also holds for bounded larger radii in the allowed interior by compactness, shrinking the length constant $\eta$ in Theorem 37 if necessary. The largest span $r L\Delta$ used for the comparisons can be replaced by the actual span of $G$, which is at most $\eta$ and at most $r L\Delta$. For bounds involving a constant multiple depending on $r$, one can compare intervals of radius $L\Delta$ by a chain of at most $2r+2$ overlapping intervals within this enlarged neighborhood, using (DL2).

At $R=R_G$ set $d=R^{-1/s}$. By (DL5) and (DL9),
$$
 L_a(d)\asymp R/M_a(R).
$$
The centers in $G$ are within $r L\Delta=r\eta B^\epsilon d$ of one another. Inclusion and (MV115), or the chain of intervals just described, bound the ratios of their $L_a(d)$ by $C B^{C\epsilon}$. Thus the ratios of the corresponding first heights are bounded by the same form. Applying (DL5) gives (MV113)'s two width bounds at $t_G^*$, without yet considering $h_i^-$. For an ancestor group the same width bounds at its own comparison time hold for all the indices of $G$, with scale at most $R_G$. Taking the maximum of the times thus preserves the upper bound, and preserves the lower bound by (DL5) since $t_G\ge t_G^*$. Now $R_G\le W B^{-(K-1)s\epsilon}$. Choose $K$ with $(K-1)s>C_1+3$. Then $w_{t_G}(a_i)\le C W B^{-3\epsilon}$, whereas $w_{h_i^-}(a_i)\ge c W$ by (MV80) and fixed $M$. If $t_G\ge h_i^-/2$, (DL5) would contradict these two estimates. This proves (MV113).

For (MV114), the interval of centers between the two children has a subinterval of length $L\Delta=\eta B^\epsilon d$. The mass for $\rho$ on this gap is at least $c_r L_{a_{i_*}}(L\Delta)$ by (DL2) and the comparison of adjacent intervals. By (MV115) this is at least $c_r B^{c_2\epsilon} R_G/t_G^*$. This proves the desired separation in units $R_G$ at time $t_G$. For either index $i$ whose width $u=w_{t_G}(a_i)$ exceeds $R_G$, use the same argument at that center, beginning with the radius $u^{-1/s}\le d$. By (DL5),(DL9), $L_{a_i}(u^{-1/s})\asymp u/t_G$. This proves the separation in units $u$ too. Decreasing the positive exponent if necessary gives (MV114).

**Step 3. Events for the individual groups.** Choose a fixed $0<\delta<\min(c_1/4,1)$. At a group entered at time $t$, use for its indices the deterministic start intervals
$$
 J_i(t)=\big[\rho_i t-u_i,\rho_i t+u_i\big],\qquad
 u_i=
 \begin{cases}
 k &\text{at the root},\\
 C_l B^{\delta\epsilon} w_t(a_i)&\text{at depth }l\ge1 .
 \end{cases}
 \tag{MV116}
$$
The constants $C_l$ depend only on the fixed data and $r$ and will increase with depth. Write $P_G$ for the probability that every $E_i(t,J_i(t))$, $i\in G$, holds. For purposes of estimates let $R_{\rm in}$ denote the preceding split scale $R_{\rm parent}$, or $k$ at the root. Then
$$
 1\le u_i\le C_r B^{(C_1+1)\epsilon} R_{\rm in},\qquad
 u_i\le C_r W .
$$
For the second bound use the sharper bound $w_t(a_i)\le C W B^{-3\epsilon}$ from Step 2 when $t>0$. For any terminal group (MV110) at just one of its indices gives
$$
 P_G\le C_r B^{(C_1+1)\epsilon} R_{\rm in}/W.
 \tag{MV117}
$$

Suppose next that $G$ splits at time $t'=t_G$ and into $G_1,G_2$. We claim, with any desired fixed error power $A'>0$,
$$
 P_G\le C_{\epsilon,A',r} B^{C_3\epsilon}
          (R_{\rm in}/R_G)\,P_{G_1}P_{G_2}
          + C_{\epsilon,A',r} B^{-A'},
 \tag{MV118}
$$
where $C_3$ is independent of $\epsilon,A'$. For this purpose put
$$
 b=\left\lfloor\min_{i\in G} w_{t'}(a_i)\right\rfloor .
$$
The widths are integers, so $1\le b\le C W$, with $b\ge c B^{-C_1\epsilon}R_G$. Translate all start intervals of $G$ by a common $z$, $0\le z<b$, and compare their entrances at time $t'$ to the intervals of the children. Outside probability $C_{\epsilon,H,r}B^{-H}$ for any $H>0$, every path from these translated intervals at the specified labels first enters row $t'$ in the corresponding child interval, using sufficiently large $C_{l+1}$ in (MV116).

Here are details of this comparison. For $t'=t$ it follows directly from (DL5) and the chosen intervals. Otherwise the extremal starts of $J_i(t)+[0,b]$ and the two extremal means of the cell suffice by order. For either of these means $a'$,
$$
 |\rho(a')-\rho_i|t'\le C w_{t'}(a_i),\qquad
 w_{t'-t}(a')\le C w_{t'}(a_i).
 \tag{MV119}
$$
Indeed $\Delta\le\eta w_{t'}(a_i)^{-1/s}$ for large $B$ by Step 2, so (DL9) at $a_i$ gives the first estimate. For the second, compare the two centered lengths at radius $w_{t'}(a_i)^{-1/s}$ by doubling, then compare first heights as in Step 2, observing that this first height at $a_i$ is comparable to $t'$ by (DL5), (DL9). Hence $w_{t'}(a')\asymp w_{t'}(a_i)$ and (DL5) gives the result. Also $u_i+b+1\le C(C_l+1)B^{\delta\epsilon} w_{t'}(a_i)$ by (DL5) away from the root, and by the refinement below at the root. Now apply [(DN11)](../direction/counts.md) or [(PF16)](../../results/20-profile/exits.md) to the finitely many extremes, with a power chosen for $H$. These estimates hold without independence and simultaneously for the translations.

We give a refinement to justify the root bound without any restriction on the relative exponents in (MV113). In the whole initial interval $Q_0$, $w_{t_0}(a_i)\asymp k$ at $t_0=M_{a_{Q_0}}(k)$ by (MV80). At the center $a_{i_*}$ used in (MV112) the width at $t_G^*$ is at least $R_G\ge k B^{s\epsilon}$, forcing $t_G^*>t_0$ by (DL5) for large $B$. Thus $w_{t'}(a_i)\ge c k$ throughout the group at the root by (DL5).

By (MV113), $t'<h_i^-$ for all $i$ in the group. Therefore if the parent event holds for one of the translates and the entrance comparison holds, both child events hold with their new intervals. Indeed different entrances at row $h_i^-$ imply different entrances also at row $t'$, and following paths from the latter entrances preserves both tested properties.

The child events agree with independent copies of those events except on probability $C_{\epsilon,H,r} B^{-H}$. In fact by (MV114) and the sizes in (MV116), **all** start columns of $G_2$, the group of larger means, are to the left of **all** start columns of $G_1$ by a distance at least $c B^{c_1\epsilon} R_G$ for sufficiently large $B$. The smallest mean in the left spatial group and largest in the other are separated by at least $(L-1)\Delta\ge L\Delta/2$. Their mean difference times the spatial distance to the power $1/s$ is at least $c B^\epsilon$ by (MV112). Apply [Theorem 29](separation.md), translated to row $t'$. The proof of (MV62) couples the path prefixes as well as their increments. For finite replacements on the other side of the separating curve the extremal paths and the intervening ones avoid replacements before and after, except on the specified error event. Their prefixes to a level beyond the changes then agree by uniqueness of the maximum with the common upper boundary. To exhaust the replaced sets, the finite list of path entrances converges in probability by cylinder approximation of the measurable integer-valued functions, just as in Step 3 of that theorem. Only finite lists are used here, with probability bounds uniform in their length. This proves the claimed coupling.

Finally, take a fixed representative $i\in G$. By (MV109), at most $(2u_i+2)A_i(t,J_i(t)+[0,b])$ of the translates can have the parent event. The count on the right is uniformly bounded in every fixed norm by (MV108) after dividing by $2u_i+2$. The expected number of successful translates is $b P_G$. The preceding comparisons and Hölder therefore give
$$
 P_G\le C_{q,r}(u_i/b)
    \left(P_{G_1}P_{G_2}+C_{\epsilon,H,r} B^{-H}\right)^{1-1/q}
$$
for every finite $q>1$. Since $u_i/b\le C B^{(2C_1+1)\epsilon} R_{\rm in}/R_G$ and $R_{\rm in}\le R_G$, we obtain (MV118). Explicitly choose $H$ larger than $2(A'+2C_1+4)$, then $q>2$ with $H/q\le\epsilon$. The argument of the power is bounded below by $B^{-H}$ after increasing the error constant, so its power costs at most another factor $B^\epsilon$. This completes the proof of (MV118).

**Step 4. The product and summation.** Apply (MV118) at the splits and (MV117) at the terminal groups. There are at most $r-1$ splits, and all scale ratios are at most one. Choose $A'$ large enough that all error terms after these finitely many multiplications are bounded by $C_{\epsilon,A,r}B^{-A}$. The product of the scale ratios is
$$
  \prod_{\rm splits} \frac{R_{\rm in}}{R_G}
  \prod_{\rm terminal}\frac{R_{\rm in}}W
  =\frac{k}W\prod_{\rm splits}\frac{R_G}W .
$$
Indeed each split scale enters twice as a numerator of the two children and once as a denominator. For a split at gap $L$ its final factor is $B^{s\epsilon}L^{-s}$. Every original consecutive gap is either used once for a split or is smaller than $B^{K\epsilon}$. Inserting the remaining inverse powers costs at most $B^{Krs\epsilon}$. All factors depending on $B$ other than the desired ratios are at most $B^{C_r\epsilon}$. This proves (MV111).

In expanding the $r$th power in (MV106) allow repeated indices. For each term with distinct ordered indices $i_1,\ldots,i_m$ and multiplicities summing to $r$, the product of the counts has every fixed finite norm uniformly bounded by (MV100), (MV102) and Hölder. The product vanishes unless all events of (MV107) occur. Use Hölder and the power adjustment of Step 3 once more, or truncate the product at $B^\epsilon$ and use its high moments above that level. Thus its expectation is bounded as in (MV111), with an adjusted $C_r$ and any fixed error power. The sum over distinct ordered indices of the inverse-gap product is at most
$$
 B \left(\sum_{u\ge1} u^{-s}\right)^{m-1}
$$
since the first index has at most $B$ choices. There are boundedly many multiplicity patterns and permutations depending only on $r$. The total is at most
$$
 C_{\epsilon,A,r}\big(B^{1-s+C_r\epsilon}+ B^{r-A}\big).
$$
Choose $\epsilon>0$ small after fixing $K,C_r$, and then $A$ large, to get (MV106).

By taking $r$th roots and summing over $j$ the series converges for every positive integer $r$. At $j=0$ use (MV100),(MV102). The resulting estimate is independent of the initial mesh, so the passage to the support and the countable versions in [Theorem 37, Step 4](finite-angles.md) give (MV105). Noninteger positive norms follow by taking a larger integer.

## Scope

The proof uses no estimate on the probability of a transition inside one individual small angular cell beyond the path and count estimates stated above. The hypothesis (MV76) has been used on a whole interval, through (DL5), (DL9), (MV77), (MV80), (DN10), and the stationary estimates. This is an angular jump count and does not establish a Brownian limit or a sublinear same-label covariance estimate.
