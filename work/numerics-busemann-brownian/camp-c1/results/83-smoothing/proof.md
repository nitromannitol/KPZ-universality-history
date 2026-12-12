# Total variation for all the heights after a fresh strip

Use independent uniform $[0,1]$ weights on the layers of [78, Section 10](../78-uniform/tex/kernel.tex). A path in the coordinates $(j,t)$ steps by $(0,1)$ or $(1,1)$. Fix $d$ in a compact interval of real slopes. Use $v=v(d), b=b(d)$ from [81](../81-diagonal/proof.md). Write $K_{s,t}(i,j)$ for the ordinary maximum from $(i,s)$ to $(j,t)$ with score equal to the sum of the weights on layers $(s,t]$ less $d(j-i)+b(t-s)$. For an integer $T\ge1$ use the scales $W=w_T$, $A=A_T$ at the horizontal mean $p=b+d$ and the moving coordinate $x=(j-vt-c_*)/W$, with arbitrary $c_*\in\mathbb R$. These are the scales of 78 §§3,10, with $A\asymp\sqrt W$ and $c\sqrt T\le W\le C T^{1-\lambda}$ by 81, for some $\lambda>0$.

For $R\ge2$ choose a nonempty set $S$ of stations in $|x|\le R$ on layer zero and a vector $h\in[-RA,RA]^S$. At each later vertex define
$$
 Y_h(j,t)=\max_{i\in S}\{h_i+K_{0,t}(i,j)\}.
$$
Let $P_h$ be the joint law of all $Y_h(j,t)$ with $3T/4\le t\le T$, $|x|\le R$, **together with** the fresh weights on layers later than $T/3$ through $T$. Total variation of probabilities is the supremum of differences on events.

**Theorem 1.** There are $C,P<\infty$, depending only on the compact slope interval, such that if $T\ge C R^P$ and $h,h'$ on the same $S$ satisfy the above bounds and $\|h-h'\|_\infty\le A R^{-P}$, then
$$
                 \|P_h-P_{h'}\|_{\rm TV}\le C/R . \tag{TS1}
$$
In particular this estimate concerns exact real coordinates, in a dimension that can grow with $T$.

We use the disjoint-path estimate and the negative event of 78 §§11–12 and the ideas of [the conditional maximum and middle-site estimates](../../notes/projective/hidden.md). We give the estimates here with the required uniformity. A path to each output goes through one of a short list of sites on an intermediate layer. We smooth their heights one group at a time, using common shifts within a group of paths that have met. The difficulty is that selection of the group depends on the heights being smoothed. We round competitor constraints to fixed levels and bound the change by testing disjoint competitors in each of three successive time intervals.

## 1. Three preliminary estimates

Constants and positive exponents may vary. A polynomial bound in a parameter $r\ge2$ means $C r^P$. When a finite sequence of constructions requires larger polynomial lower bounds on $T$, we impose their maximum. We use the uniform conclusions of 81, in particular the final paragraph there allowing the estimates of 78 §§7–12 throughout the compact interval.

**Ordinary scores.** If $T\ge C r^P$, outside probability $C\exp(-c r^\theta)$, all ordinary kernels between vertices in $|x|\le r$ at times in $[0,T]$ at least $T/r$ apart are finite and bounded in magnitude by $C r^P A$. Also every path piece of positive duration with either endpoint $x$ has score at most
$$
 A\big(r\log(2+|x|)-c\,\operatorname{diam}_x\pi\big)
 \tag{TS2}
$$
on the same event, upon changing the constants. These are the regularity and piece estimates of [78, Proposition 10.1](../78-uniform/tex/kernel.tex). In particular paths with one endpoint bounded and score bounded below in these units are confined to a window whose radius is polynomial in the bounds and $r$. When the initial rewards are bounded in the same units this applies to all paths scoring within $A$ of an optimum over the allowed starts, for the indicated endpoint windows and time separations. Scores on all parts of a confined path are bounded above by (TS2). A lower bound on the whole then bounds them below by subtracting the two complementary pieces.

**Lists of ordinary middle sites.** Fix three cuts $a<l<b_1$ in $[0,T]$ with spacings at least $T/r$. List the stations at $l$ used by ordinary geodesics between any endpoints at $a,b_1$ confined to $|x|\le r$ with each of the two scores at least $-rA$. We require confinement of the whole geodesic, choose endpoints freely inside the window, and compute geodesics in the full graph. The list uses only weights on $(a,b_1]$. Except on probability $C\exp(-c r^\theta)$ its size is at most $C r^P$ when $T\ge C r^P$.

Here are details for growing $r$. For either part the count of vertex-disjoint paths under these restrictions is at most polynomial in $r$ with the same type of error. To see this divide the part into $L=\lceil C_1 r^{8}\rceil$ intervals of nearly equal lengths $H$. For each of the possible lengths,
$$
 W/w_H\le C r L,\qquad A/A_H\le C\sqrt{r L}
$$
by the scale bounds of 78, (10.1). All lengths can be taken sufficiently large. Each path has score at least $-A_H$ in at least one interval since $L>C r\sqrt{r L}$ with $C_1$ sufficiently large. At each interval end cover the possible sites by $C r^2 L$ intervals of at most $w_H+1$ stations. The probability of $q$ disjoint paths scoring at least $-A_H$ from arbitrary inputs into any one such interval is at most $(1-c)^q$ by the first estimate in the proof of [78, Proposition 12.1](../78-uniform/tex/counts.tex). Taking $q=\lceil r\rceil$ and a union bound proves the disjoint count. For the list, take one witness for each distinct site and partially order the witnesses by disjointness on $[a,l]$ with the first lying strictly to the left. A chain has disjoint first parts. Two incomparable witnesses intersect in the first part, so their second parts must be disjoint by uniqueness of an ordinary optimizer between any two meetings. Grouping by the longest chain ending at each witness bounds the list size by the product of the two disjoint counts. This is the order argument in [the entrance estimate, Step 2](../../notes/moments/angles.md).

**Conditional density and variation.** Fix a slab $(a,b_1]$ of length at least $T/r$ and a nonempty finite family of paths across it, with both endpoints in $|x|\le r$. Only the variables on their counted vertices and possibly other independent uniforms are left free. Give the paths deterministic offsets at most $r A$ and write $Z$ for the maximum score with these offsets. Condition the free coordinates to a convex coordinatewise decreasing subset of their cube of positive volume. For $T\ge C r^P$ the conditional density on $[-r A,\infty)$ has both supremum and total variation as a function bounded by $C r^P/A$. This remains true upon restricting the density to an interval in that range, extending by zero.

Indeed by [78, (11.5), the negative event](../78-uniform/tex/density.tex) with parameter $2r+1$ the unconditioned probability that all the path scores before offsets are at most $-(2r+1)A$ is at least $\exp(-C r^P)$. One may fill any unused sites by independent uniforms for this estimate. The event for the chosen family and the conditioning event are both decreasing, so the same lower bound holds after conditioning by product positive association. The conditional distribution function $F$ of $Z$ is log concave by the section-volume argument in 78 §3, since the extra restrictions are convex and $Z$ is a maximum of affine functions. It has a density since every path uses a nonempty set of free variables. On the indicated range a nonincreasing version of $(\log F)'$ lies in $[0,C r^P/A]$ by the secant from $-(r+1)A$. Multiplying by the increasing function $F$ proves the bound on the density and its variation. Truncation adds at most twice its supremum. The estimate is independent of the conditioning probability.

## 2. Sites determining the output and their paths

Round the cuts at fixed fractions of $T$ to nearest integers. Let $s=T/2$. Form the middle list for $7T/16,s,9T/16$, with parameter a sufficiently large fixed polynomial in $R$. Call its ordered sites at $s$ the anchors. By (TS2) and the simultaneous ordinary lower bounds there is such a parameter for which, outside probability $C\exp(-c R^\theta)$, every winning path for the specified outputs, under either input, passes through an anchor. Indeed each of its two parts about $s$ is ordinary optimal, and the path confinement and the two lower bounds follow from the full value bound and the upper bounds on the other pieces. The maximum over starts has a lower bound by using one start in $S$. We may cap the anchor list at
$$
                         M=\lceil C R^{P_0}\rceil
$$
by making it empty on overflow, with an error of the same type. Here $P_0$ is fixed before choosing the shorter time intervals below.

Write $Y_i$ for the value at anchor $i$ under one input $h$, using indices $1,\ldots,m$, $m\le M$, in increasing order. These values and the weights after $T/3$ determine the output up to the stated error by taking maxima from the list, using any fixed default if needed. Heights with a missing path can temporarily be assigned a default. For the anchor list the ordinary lower bound makes all paths feasible at large $T$ by the deterministic geometry $W/T\le C T^{-\lambda}$. The same holds for the outputs.

Fix the winning paths to the anchors. For deterministic inputs, paths distinguished by any counted vertex have distinct scores almost surely by the independent continuous weights. In case of multiple input parents for the same vertex at time one use the least maximizing parent. These rules apply simultaneously at the finitely many endpoints and make the backward paths coalesce at a meeting. At every cut they partition the ordered anchors into consecutive groups with the same ancestor there.

Choose $L=\lceil R^3(M+1)^4\rceil$ disjoint bands in $[T/8,T/4]$, each made of three successive slabs of a common integer length at least $c T/L$. They can have disjoint closed intervals by taking length $\lfloor T/(64L)\rfloor$ per slab and leaving spaces. Select one band uniformly and independently of the weights. Write its cuts and slabs as
$$
 t_0<t_1<t_2<t_3,\quad
 U=(t_0,t_1],\quad V=(t_1,t_2],\quad V'=(t_2,t_3].
$$
The probability of a change of the anchor partition in the closed band is at most $M/L$ since among all the cuts in backward time there are at most $m-1$ changes when $m\ge1$. Use $\pi$ for the partition at $t_2$. Write $\mathcal E$ for the selected band and all weights outside $U$. We can restrict all weight observations to a deterministic finite box containing the path cones in use, since unused independent variables may be restored. In particular the anchor list is known even outside the whole band.

![Three intervals used in the comparison](band.svg)

*Figure 1. Paths run from left to right. The common station at $t_2$ is determined by two meetings in $V,V'$. Only the weights in $U$ off the frozen paths supply the random score for the group.*

In what follows we use deterministic polynomial bounds in $R$ on windows, absolute scores in $A$ units and list sizes, outside errors $C\exp(-c R^\theta)$, with $T\ge C R^P$. We specify their order. First use the ordinary estimates at the anchor window and the allowed inputs. For all anchors, the absolute value of $Y_i$ is bounded by $B A$ with $B$ polynomial, and every path scoring within $A$ of $Y_i$, with its initial reward included, stays in $|x|\le D_0$ for a polynomial $D_0$. Its partial scores in $A$ units are bounded in absolute value by another polynomial. These assertions also hold for $h'$. Use the middle list at $t_2$ for endpoints at $t_1,t_3$, with parameter polynomial in $R$ large enough to cover these bounds and the ratio $T/(t_2-t_1)$. Write $\mathcal C$ for the list, capped at a polynomial $M_1$ as above. It is $\mathcal E$-measurable. In particular every winning path to an anchor uses one of these sites at $t_2$ on the stated event. Finally all score portions outside any one of the three slabs on paths to anchors with slab endpoints in $|x|\le D_0$ are bounded **above** in sum including the initial reward by $B_1 A$, for some polynomial $B_1$, by (TS2). This last estimate uses the endpoints of the two portions and needs no condition on the interior of the slab. Denote simultaneous success of these controls, including the earlier lists and coverage, by $\mathcal G$. These choices and the error bound
$$
                         \mathbb P(\mathcal G^c)\le C\exp(-c R^\theta)
 \tag{TS3}
$$
do not involve the small score parameters about to be chosen.

### Near competitors

For $0<\epsilon\le1$ let $\mathcal N$ be the event that for some anchor $i$ a path scoring at least $Y_i-\epsilon A$ shares no counted vertex with its true winner on one of the three slabs. We have
$$
                    \mathbb P(\mathcal N\cap\mathcal G)\le C R^P\epsilon .
 \tag{TS4}
$$
Fix a slab and an anchor. The list selecting the anchors is independent of the weights in that slab. Given the exterior of the slab, partition by the maximizing path to this anchor, freeze its counted weights in the slab and integrate them back at the end. Thus $Y_i$ is fixed. Maximality of the path imposes a convex decreasing condition on the remaining coordinates by upper bounds for affine competing scores with nonnegative coefficients. Ties can be handled by the fixed order, with strict inequalities when needed. We do not condition on $\mathcal G$.

Consider all competing paths avoiding the frozen vertices on the counted layers there, with slab endpoints in $|x|\le D_0$ and with exterior score including the initial reward at most $B_1 A$. This choice uses no remaining weight. If the event in (TS4) occurs for these indices, the family is nonempty, $Y_i\ge -BA$, and its maximum is in $[Y_i-\epsilon A,Y_i]$. The conditional density estimate of Section 1 with a polynomial parameter gives an upper bound $C R^P\epsilon$ for this probability. This estimate is conditional under the maximality restrictions and so sums over all choices of true path without a factor from their number. Sum over the three slabs and at most $M$ anchors. This proves (TS4).

In particular on $\mathcal G\setminus\mathcal N$ every path within $\epsilon A$ of the optimum for an anchor that is ordinary optimal from $t_1$ to the anchor uses the **true** vertex at $t_2$. It meets the true path at a counted vertex of $V$ and another of $V'$, and between those meetings ordinary uniqueness applies. If the first meeting is at $t_2$ the assertion is immediate. When $\|h-h'\|_\infty\le\epsilon A/2$, apply this observation to the winners under $h'$, since each loses at most $2\|h-h'\|_\infty$ under $h$. Hence with the same fresh weights the partitions agree, and the changes of the $Y_i$ are constant within each group, of magnitude at most $\|h-h'\|_\infty$. Indeed a common ancestor at $t_2$ contributes its height plus the ordinary score from there to each anchor.

## 3. Translation of a group

Take any interval $G$ of labels in $\{1,\ldots,M\}$. In this section $\mu_G$ is the subprobability law of $(\mathcal E,\pi,Y)$ restricted to $G$ being a whole group in $\pi$, where $Y$ is the ordered vector of anchor heights. Let $\tau_u$ translate all heights in $G$ by $u$, keeping the rest and the two other observations fixed. We will prove, for $0<r_0\le1$,
$$
 \sup_{|u|\le r_0 A}\|\mu_G-(\tau_u)_*\mu_G\|_{\rm TV}
 \le C\left(\frac M L + e^{-c R^\theta}
                 + R^P(\epsilon+r_0/\epsilon)\right).
 \tag{TS5}
$$
For intermediate finite measures we can use the norm given by the supremum over tests bounded by one, allowing a factor two. The coefficient of $M/L$ in (TS5) is absolute. In particular there is no factor $M_1$ on that term.

### 3.1. An auxiliary measure with fixed constraints

If $G$ is not contained in the anchor list, set the auxiliary contribution equal to zero. Otherwise condition on $\mathcal E$ and partition by the true winning paths of **all anchors outside $G$**. Freeze their weights in $U$. The associated convex decreasing constraints for their maximality are retained, and these paths determine the heights and partition of the exterior anchors. Use the conditional distribution of the remaining coordinates on this set. For no exterior anchors the set is the full cube. The probabilities of the exterior path choices, integrated over their frozen weights, sum to one. All assignments on the null sets of ties may use the same order as before.

For each $c\in\mathcal C$ use the following construction. Let $a$ be the first label in $G$, and $j_i$ the station of anchor $i$ at $s$. Discard $c$ if some $K_{t_2,s}(c,j_i)$, $i\in G$, is not finite. Put
$$
 \alpha_i=K_{t_2,s}(c,j_i)-K_{t_2,s}(c,j_a),\qquad i\in G .
$$
A station $z$ at $t_1$ is eligible if, for every $i\in G$, the ordinary optimum from $z$ to $j_i$ at $s$ exists and uses $c$ at $t_2$. This is determined by $\mathcal E$. For an eligible station the differences of these scores from the one to $a$ are precisely $\alpha_i$.

Take the following family of paths to $a$.
* At $t_0,t_1$ the two endpoints lie in $|x|\le D_0$, with the station $z$ at $t_1$ eligible.
* On the counted layers of $U$ the path avoids all frozen paths of the exterior anchors.
* From $z$ to $a$ it follows the ordinary optimum. Its score outside $U$, including the input reward, is at most $B_1 A$.

These conditions define a family without using the remaining uniforms. If empty, skip $c$. Otherwise let $Z$ be its maximum full score. Concatenating the same path up to $z$ with the corresponding optimal suffix to each $i\in G$ proves
$$
                          Y_i\ge Z+\alpha_i . \tag{TS6}
$$

Partition $[-BA,BA]$ into at most $2+2B/\epsilon$ bins of length at most $\epsilon A$, with endpoints assigned uniquely. For each bin $I$ with upper endpoint $t_I$ impose
$$
                 Z\in I,\qquad Y_i\le t_I+\alpha_i\quad(i\in G).
 \tag{TS7}
$$
For each $c,I$ satisfying these conditions contribute a copy of the vector with exterior heights unchanged, group heights $Z+\alpha_i$, and partition formed by adding $G$ as a distinct group to the partition of the exterior anchors. If that partition is inconsistent with consecutive groups one may use partitions of arbitrary subsets as the ambient finite state space. Keep the same $\mathcal E$. Sum these contributions in the underlying probability law to obtain a measure $\bar\mu_G$. We allow multiplicity when making this definition.

### 3.2. Comparison with the original measure

We claim
$$
 \|\bar\mu_G-\mu_G\|_{\rm TV}
      \le C\left(\frac M L + e^{-c R^\theta}+R^P\epsilon\right).
 \tag{TS8}
$$
Compare contributions on the same array. On $\mathcal G\setminus\mathcal N$, (TS6)–(TS7) show that a path attaining $Z$ with each of the suffixes to $i\in G$ is within $\epsilon A$ of the corresponding true value. All these paths are ordinary optimal from $t_1$ onwards. They must therefore use the true $t_2$ sites by the two meetings proved in Section 2. Thus the whole group has the same true station $c$. There is **at most one** contributing $c$, with one bin. Moreover no exterior anchor has this true station. Otherwise its path would agree with the true path to $a$ throughout $U$ by backward coalescence. The candidate to $a$ avoids that exterior path throughout $U$, contradicting $\mathcal N^c$. This proves that a contribution requires $G$ to be a whole group at $t_2$, even if the partition changes elsewhere in the band.

Now assume in addition there is no change of partition in the band and $G$ is a whole group. All its true paths agree at $t_1$ and are disjoint from exterior paths throughout $U$. The common true station at $t_2$ lies in $\mathcal C$. The true station $z$ at $t_1$ is eligible for it, since all the true suffixes are ordinary optimal. The true path to $a$ meets all family restrictions by $\mathcal G$, so $Z=Y_a$ and $Y_i=Z+\alpha_i$ for the other members. The bin containing $Y_a$ gives exactly the required contribution. This proves equality on the indicated event. On a change of partition inside $\mathcal G\setminus\mathcal N$ the two masses per array are still at most one each, giving a cost at most $2M/L$. On the remaining arrays use the cap $M_1$ for the number of contributions and (TS3)–(TS4). The cap is a polynomial fixed independently of $\epsilon$. This proves (TS8).

### 3.3. Variation within a bin

For one $c,I$, after conditioning on $\mathcal E$, the exterior paths and their frozen weights, impose the upper bounds in (TS7) before testing $Z\in I$. They are fixed convex decreasing constraints on the free uniforms, since each $Y_i$ is a maximum of affine functions with nonnegative weight coefficients. The constrained measure has mass at most one in the current conditional probability. At positive mass its normalized law gives $Z$ a density on the bin whose zero extension has variation at most $C R^P/A$ by Section 1. In fact every path in the family uses only free uniforms inside $U$, and the chosen endpoints, offsets and bin satisfy the polynomial bounds required there. Multiplying by the constraint probability can only reduce the estimate.

The $L^1$ distance of a density of bounded variation from its translate by $u$ is at most $|u|$ times the variation, by integrating its variation measure on the intervals between the two arguments. The vector appearing in the auxiliary contribution depends only on $Z$ after fixing the data, and translating $Z$ translates the group with all offsets fixed. Consequently the cost per bin and station is at most $C R^P r_0$. Sum over the bins and $\mathcal C$ and integrate over the original conditional choices. The resulting bound for translating $\bar\mu_G$ is $C R^P r_0/\epsilon$. The two comparison errors (TS8) give (TS5). This is where using the rounded upper endpoint in (TS7) is essential. A bound on the density alone for a constraint moving with $Z$ would not give this translation estimate.

## 4. Coupling the smoothed observations

Add one independent variable uniform on $[-r_0 A,r_0 A]$ to all heights of each group, independently across groups. The cost in total variation for the joint law of $(\mathcal E,\pi,Y)$ is at most $M^2$ times the bound in (TS5) for this input. Indeed take the operators averaging each interval shift on the event that the interval is a whole group and acting as the identity otherwise. These are probability kernels. Their composition performs precisely the indicated independent shifts. Telescope by applying all preceding or remaining operators to the difference between the original law and its image by a single operator, and use total variation contraction. Each single difference is bounded by (TS5). The same estimate holds for $h'$ with its own winners.

Write $\Delta=\|h-h'\|_\infty/A$ and assume $2\Delta\le\epsilon$. Compare the two smoothed laws using common fresh weights and the same band. On $\mathcal G\setminus\mathcal N$ the partitions coincide and the shifts needed in each group are constant by Section 2. The independent uniforms can therefore absorb these changes with failure probability at most $M\Delta/(2r_0)$ by the common lengths of their translated intervals. Adding the error probabilities (TS3)–(TS4), the two smoothing costs and the two coverage errors gives
$$
 \|P_h-P_{h'}\|_{\rm TV}
 \le C\left( M^3/L + e^{-c R^\theta}
             + R^{P_1}(\epsilon+r_0/\epsilon+\Delta/r_0)\right).
 \tag{TS9}
$$
We used that the output and all the requested weights are functions of the displayed unsmoothed data except on coverage failures. The constants and $P_1$ were chosen before the small parameters. Now $M^3/L\le R^{-3}$. Choose $\epsilon=R^{-(P_1+3)}$, $r_0=\epsilon^2$, and require $\Delta\le\epsilon^3$. Increasing $P$ in the hypotheses to include this last exponent and all lower bounds for $T$ proves (TS1). $\square$

**Scope.** The estimate compares exact output laws for two deterministic close input profiles. Applying it to a stationary field requires a coupling of the inputs and localization of paths when separate windows use independent fresh weights.
