# Counting distinct exits on events of small probability

Use independent uniform $[0,1]$ vertex weights, shape $g$, the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$, the point-to-point Busemann limit $B$ in direction $(t,1-t)$, $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. Write
$$
 \ell(x)=x_1+x_2,\quad d(x)=x_1-t\ell(x),\quad
 C(x,y)=B(x,y)-\mu\cdot(y-x),\quad v_i(r)=(i,r-i).
$$
A path collects the weights at all its vertices except the terminal one. Its score is the sum collected minus $\mu$ times its displacement in the dot product. A recovering path takes the step recovering the vertex weight at every step. Such paths are unique almost surely since the heights at the two successors have independent continuous initial weights conditional on the later levels.

Use the author inputs [01](../../main/results/01-moments/proof.md), [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md) and [the uniform path estimate, Theorem 1](../../results/paths/proof.md) under
$$
 \mathbb E C(0,ne_1)^2\leq C_0 n\qquad(n\geq1). \tag{WX1}
$$
In addition suppose that for some fixed $\beta\geq0$,
$$
 \left\|\max_{|j|\leq l}|C(v_0(0),v_j(0))|\right\|_{8/3}
 \leq C_0\sqrt l\log^\beta(2l)\qquad(l\geq1). \tag{WX2}
$$
All constants below may depend on the law, direction and those in (WX1)–(WX2). We write $L=\log(2T)$ and $L^{C}$ for unspecified fixed powers of that logarithm, possibly different at different occurrences. The powers depend on $\beta$ and the fixed exponents in the input estimates.

For $s,T\geq1$ let $K(s,T)$ be the number of distinct columns where the recovering paths from $(j,0)$ for $0\leq j\leq s$ first enter row $T$. Let $M(T)$ be the maximum of $|x-\rho y|$ along the recovering path from zero before first entrance to row $T$.

**Theorem 1.** Author proof under (WX1), (WX2) and the preceding inputs. For $s\geq T^{2/3}$, every event $E$ of probability $p$, and integer $s,T\geq1$,
$$
 \begin{aligned}
 \mathbb E[K(s,T)\mathbf1_E]
 &\leq C L^C s T^{-4/9}\left(p^{1/4}+T^{2/3}/s\right),\
 \mathbb P(M(T)\geq s)&\leq C L^C (T^{2/3}/s)^4 .
 \end{aligned} \tag{WX3}
$$
The event may depend on all weights and on additional independent randomness. The first inequality is unchanged by translating the starts together, without translating $E$. For $s\geq T$ the second inequality has the stronger bound $C_A s^{-A}$ for each fixed $A>0$ by (DC12). In particular, the probability that the paths from $0,e_1$ have distinct first entrances to row $T$ is at most $C T^{-4/9}\log^C(2T)$.

The proof uses the comparison with a downward perturbation away from a fixed path and the disjoint endpoint charges in [the tilt helper's coalescence argument, Sections 1–4](../tilt/coalescence.md), which was inspired by R31. We give the details for the present parameters. The change in parameters matters for conditioning on a rare event. On paths requiring a larger score allowance, the corridor width and the time between comparisons are reduced by the same factor, keeping the size of a score perturbation fixed. We count starts in blocks whose lengths grow with the possible displacement.

## 1. A deterministic criterion at the terminal level

**Step 1, proved.** First work from starts $v_x(0)$ on a common level and use times $0,\ldots,T$ equal to levels. Let $P_x$ be the recovering path, $P_x(r)$ its position on level $r$, and let $z_x=v_{x+\lfloor tT\rfloor}(T)$. Fix $b=100(1+\beta)$ and for a dyadic $a\geq1$ put
$$
 D_a=a T^{1/3} L^b,\qquad
 V_a=\lceil\sqrt a\,T^{2/3} L^{b/2+3}\rceil .
$$
Call a start $x$ regular at $a$ if, for every integer $j$,
$$
 |C(z_x,v_{x+\lfloor tT\rfloor+j}(T))|\leq D_a(1+j^2/V_a^2). \tag{WX4}
$$
For every interval of starts of length at most $10V_a$, the probability some start in it fails (WX4) is at most $C a^{-2}$. To see this, take an anchor on the terminal level corresponding to one of the starts. A failure for $|j|\leq V_a$ forces a centered maximum within distance $12V_a$ of the anchor greater than $D_a/2$. For $2^i V_a<|j|\leq2^{i+1}V_a$, $i\geq0$, the corresponding maximum within distance $12\cdot2^i V_a$ must exceed $2^{2i}D_a/2$. By translation, (WX2) and Markov's inequality the total cost is bounded by
$$
 C\sum_{i\geq0}
 \left(\frac{\sqrt{2^i V_a}\log^\beta(24\cdot2^i V_a)}
 {2^{2i}D_a}\right)^{8/3}\leq C a^{-2}
$$
when $1\leq a\leq T^2$. This is the only range used. Indeed the ratio at $i=0$ is at most $C a^{-3/4}L^{3/2+\beta-3b/4}$ and the remaining factors sum geometrically with polynomial factors in $i$.

Outside an event of probability at most $C T^{-20}$, simultaneously for starts $|x|\leq 3T$ and all these parameters, (WX4) implies
$$
 |d(P_x(r))-x|\leq V_a\quad(0\leq r\leq T),\qquad
 C(P_x(0),P_x(T))\geq -5D_a. \tag{WX5}
$$
We work at sufficiently large $T$. Indeed (UR3) and the following existence statement of [the uniform path estimate](../../results/paths/proof.md) give a competitor of length $T$ with score at least $-C T^{1/3} L^{10}$ ending within $C T^{2/3}L^{10}$ of the characteristic. By (WX4) its score corrected by subtracting the terminal centered cocycle from $z_x$ to its endpoint is at least $-2D_a$. The recovering prefix maximizes this corrected score by additivity and domination. At terminal displacement $j$ from $z_x$, its uncorrected score is bounded above by
$$
 C T^{1/3}L^{31}-c (|j|-1)_+^2/(T L^2)
$$
by (UR3). This forces $|j|\leq V_a$ because $V_a^2/(T L^2)\geq D_a L^4$ and the possible correction is bounded by (WX4). Its uncorrected score is consequently at least $-4D_a$. If any intermediate vertex had $|d(P_x(r))-x|>V_a$, apply (UR3) to the two subpaths bounding the score of the suffix just by the positive term. This contradicts the lower bound for large $T$. The estimates hold in a box of side a fixed multiple of $T$, covered by the cited theorem. This proves (WX5).

**Step 2, proved.** For the second bound of (WX3) first take $T^{2/3}\leq s\leq C_1 T$ for a fixed constant $C_1\geq1$. The path reaches row $T$ by level $U=\lceil 2T/(1-t)\rceil$ outside a probability $O_A(T^{-A})$ by (DC12). Apply Step 1 at length $U$ to the start zero. If possible take the greatest dyadic $a\in[1,U^2]$ with $V_a<(1-t)s$. Otherwise the asserted bound is trivial after increasing the logarithmic power and constant. In the former case $a\geq c s^2 U^{-4/3}\log^{-b-6}(2U)$ for large $U$, with constants depending on $C_1$. By (WX5) and $d((x,y))=(1-t)(x-\rho y)$, the probability of a violation is at most $C a^{-2}+C U^{-20}$. This yields the desired bound. For $s\geq T$ any offending vertex before entrance has level at least $c s$. Up to level $2s/(1-t)$ it has horizontal fraction deviating from $t$ by a fixed positive amount since $|d|\geq(1-t)s$. After that level this follows from $y<T\leq s$. Summing (DC12) proves the asserted stronger bound in this range.

## 2. A comparison at many times

**Step 3, proved.** Put $B_0=2b$, $B_1=\beta+4$, and take $W$ to be the largest dyadic integer no larger than $T^{4/9}L^{-B_0}$, for large $T$. For dyadic $1\leq a\leq W$ choose
$$
 w=W/a,\qquad m=\lceil w W L^{2B_1}\rceil,\qquad
 \Delta=\sqrt{m/w},\qquad N=\lfloor T/m\rfloor. \tag{WX6}
$$
Divide $[0,T]$ into $N$ consecutive intervals with integer endpoints $0=r_0<\cdots<r_N=T$, lengths differing by at most one. These lengths belong to $[m,2m]$ for all large $T$. Note
$$
 \Delta\asymp\sqrt W L^{B_1},\quad
 N\Delta\geq c T/(w\sqrt W L^{B_1})\geq 5D_a
$$
by $3B_0/2-B_1>b$. Also $m\geq W$ and $m\leq2 W^2 L^{2B_1}$.

Fix a proposed path $P$ from one of the starts $v_x(0)$ through time $T$. Put $d_i$ equal to its uncorrected centered score on $[r_i,r_{i+1}]$. Use the following requirements on the score vector:
$$
 \sum_i d_i\geq-N\Delta,\qquad
 d_i\leq C_1' m^{1/3}L^{31}\quad(0\leq i<N). \tag{WX7}
$$
The first is implied by (WX5) for regular starts on its good event. The second holds for all the recovering paths of the starts under consideration and all widths outside an event of probability $O(T^{-20})$. Indeed apply (UR3) with scale $2m$ and box of polynomial side containing all these paths. Since $m\geq T^{1/3}$ for large $T$, its power error may be taken sufficiently small to allow the union over the $O(L)$ choices. Fix $C_1'$ accordingly.

For the indices $i$ with $d_i\geq-2\Delta$ put
$$
 b_i=2\Delta+(d_i)^+,\qquad R_i=\lceil w b_i/\Delta\rceil .
$$
Their total weight $\sum_i b_i$ is at least $N\Delta$ by (WX7), adding $2\Delta$ before dropping the remaining indices. On such an interval consider all paths $Q$ avoiding the collected vertices of $P$, whose first-coordinate distances from $P$ at both endpoints and whose mean first-coordinate distance over collected levels are at most $R_i$. Let $G_i$ be their largest centered score, with value $-\infty$ for an empty family.

We claim that with independent fresh uniform weights off $P$ and all the proposed path data fixed,
$$
 \mathbb P(G_i\leq d_i-b_i/4)\geq c>0. \tag{WX8}
$$
One may assume the family nonempty. To bound its expected score, use fresh independent weights on the entire lattice, since the candidates avoid $P$. By domination and additivity, the score of each candidate is at most the centered cocycle between the deterministic endpoints of $P$ on that interval plus the two maximal absolute centered differences over distances $R_i$ on the respective endpoint levels. The first term has mean zero. By (WX2), and the polynomial bound on $R_i$ from (WX7),
$$
 \mathbb E G_i\leq C\sqrt{R_i} L^\beta\leq b_i/16
$$
at large $T$ since $R_i\leq 2wb_i/\Delta$, $w\leq W$, $b_i\geq2\Delta$ and $\Delta\geq\sqrt W L^{B_1}$.

Here $F(u)=\mathbb P(G_i\leq u)$ is log-concave, so $\mathbb P(G_i\leq\mathbb E G_i)\geq e^{-1}$. To justify this, the indicator of the sublevel set of this convex maximum of affine functions, restricted to the unit cube in the weights, is log-concave jointly in $u$ and the weights. Integrating out each weight preserves log-concavity. For the latter fact, take two sections $f_0,f_1$ in the integration variable with positive integrals $c_0,c_1$. Map the quantiles of $f_0/c_0$ to the equal quantiles of $f_1/c_1$ by the increasing function $S$. The densities are positive and continuous in the interiors of their interval supports, so $S'=f_0 c_1/(c_0 f_1(S))$ there. At interpolation parameter $0<\theta<1$ the middle section evaluated at $(1-\theta)x+\theta S(x)$ is at least $f_0(x)^{1-\theta}f_1(S(x))^\theta$. The derivative of the change of variable is at least $(S')^\theta$ by the arithmetic-geometric mean inequality. Integration gives a middle integral at least $c_0^{1-\theta}c_1^\theta$, with the claim trivial for a zero integral. This proves log-concavity by iteration. There are no atoms because the candidate family is finite and each path has a continuous score. Thus $F(G_i)$ is uniform and Jensen's inequality for $\log F$ gives $\log F(\mathbb E G_i)\geq-1$.

For $d_i\geq2\Delta$ the desired threshold $d_i-b_i/4$ is at least $b_i/4$, proving (WX8) in that case. Otherwise $R_i\leq4w$ and $d_i-b_i/4\geq-3\Delta$. At all collected levels change the weights off $P$ within first-coordinate distance $16w$ from $P$ by
$$
 u\longmapsto u-\delta u(1-u),\qquad \delta=C_2'\Delta/m,
$$
with a fixed large numerical constant $C_2'$. Each candidate uses at least three quarters of its sites in the indicated band by the mean distance condition. For a segment of length $l\in[m,2m]$ the probability that some candidate has over a quarter of its weights outside $[2^{-18},1-2^{-18}]$ is at most $(8w+1)4^l (2^{-17})^{l/4}$ by a union bound over paths and subsets. This tends to zero uniformly since $m\geq W$. Consequently, except on that event, every score falls by at least $m\delta 2^{-20}$, which we make at least $5\Delta$. Under the changed law $G_i\leq-3\Delta$ therefore has probability at least $1/(2e)$ for large $T$. Here $\delta\leq1/2$ for large $T$ and at most $66mw$ sites are used. The single-site density has second moment $\int_0^1 (1-\delta(1-2u))^{-1}du\leq1+2\delta^2$ by subtracting the linear term. The product second moment is bounded since $mw\delta^2=(C_2')^2$. Cauchy–Schwarz transfers the probability lower bound to the original law, proving (WX8).

**Step 4, proved.** For every eligible interval call the event in (WX8) a low score. Simultaneously for all starts $|x|\leq 3T$ and all the widths of (WX6), outside an event of probability $O(T^{-20})$, whenever (WX7) holds for $P=P_x$,
$$
 \sum_{i\text{ eligible}} b_i\mathbf1_{\{G_i\leq d_i-b_i/4\}}\geq c' N\Delta. \tag{WX9}
$$
Indeed first fix a deterministic $P$, condition on its collected weights and all weights on levels at least $T$, and suppose (WX7) holds. The indicators before imposing optimality are independent because the disjoint time intervals omit their last vertices. Their weighted sum has mean at least $cN\Delta$. If independent nonnegative summands bounded by $B$ have sum of means $\nu$, the probability of a sum below $\nu/2$ is at most $\exp(-\nu/(8B))$ by applying Markov's inequality to the exponential of minus the sum divided by $B$ and using $1-e^{-u}\geq(1-e^{-1})u$ on $[0,1]$. In our case $B\leq C(\Delta+m^{1/3}L^{31})$ and
$$
 \frac{N\Delta}{\Delta+m^{1/3}L^{31}}\geq c T^{1/27}L^{-C}
$$
by (WX6), using $m\leq C T^{8/9}L^C$ and $N\Delta\geq cT^{1/3}L^{-C}$. The probability of failure is thus smaller than any power of $T^{-1}$ before imposing optimality.

The event that $P$ is maximizing with the terminal cocycle is decreasing in the remaining weights, since the proposed score is fixed and competing scores are increasing. The failure of (WX9) is increasing. By Harris's inequality their intersection has conditional probability at most the product of their probabilities, which also follows by conditioning one coordinate at a time and using the opposite signs of the single-coordinate differences. The terminal cocycle uses only levels at least $T$ by the point-to-point representation. Integrate and sum over all proposed paths for this start. Almost surely exactly one maximizes, by additivity, domination and uniqueness of recovery, so their maximizing probabilities sum to one. A union over the starts and widths proves (WX9).

## 3. Weighted counting

**Step 5, proved.** Count surviving adjacent pairs on level zero, meaning $P_{x-1}(T)\ne P_x(T)$, over $1\leq x\leq s$ where first $T^{2/3}\leq s\leq T$. Denote their number by $Z$. We prove
$$
 \mathbb E[Z\mathbf1_E]\leq C L^C s T^{-4/9}(p^{1/4}+T^{2/3}/s). \tag{WX10}
$$
Use the simultaneous good event of (WX5), (WX7) for the upper scores, and (WX9). For a surviving pair select the first dyadic $a\leq W$ for which both starts are regular in (WX4). If none exists, the probability for that pair is at most $C W^{-2}$ by Step 1. Thus the contribution of all unselected pairs and the global bad event after weighting by $\mathbf1_E$ is at most $C s\min(p,W^{-2}+T^{-20})\leq C s W^{-1}p^{1/4}$ for large $T$.

For a fixed selected $a$, divide the $s$ indices into consecutive groups of length at most $V_a$, with only the last possibly shortened. In each group let $\mathcal S$ be the selected surviving indices with this $a$ on the good event and on $E$. Put $P_a^*=\min(p,C a^{-2})$, taking $C\geq1$. The event $\mathcal S\ne\varnothing$ has probability at most $P_a^*$ since if $a>1$ at least one start in this group or its immediate left neighbor fails (WX4) at $a/2$. The enlarged group fits in an interval of length $10V_{a/2}$, so Step 1 applies. At every intermediate level, the positions of these selected pairs are in a deterministic interval of length at most $5V_a$ by (WX5). By planarity the intervals between adjacent paths there have disjoint interiors, including across pairs which were not selected.

For $x\in\mathcal S$ let $g_x(r)$ be the first-coordinate distance from $P_{x-1}(r)$ to $P_x(r)$ and $e_x(r)=|C(P_{x-1}(r),P_x(r))|$. Let $U_{x,i}$ be the sum of the two distances at $r_i,r_{i+1}$ and their mean distance on the collected levels in the interval. Equation (WX9) implies
$$
 c' N\Delta\leq
 \frac{\Delta}{w}\sum_i U_{x,i}+
 4\sum_i (e_x(r_i)+e_x(r_{i+1})). \tag{WX11}
$$
Indeed consider a low score for $P=P_x$. The adjacent path $P_{x-1}$ is disjoint through time $T$, so if it is outside the candidate family, $U_{x,i}>R_i$ and $b_i\leq(\Delta/w)U_{x,i}$. If it is in the family, its score is at most $d_i-b_i/4$. Both paths recover, so their score difference is bounded above by the two endpoint cocycle differences by additivity. Sum over the low scores.

Set $q=V_a^{-1}\mathbb E|\mathcal S|$. At each deterministic level $r$ one has
$$
 \mathbb E\sum_{x\in\mathcal S}g_x(r)\leq C V_a P_a^*,\qquad
 \mathbb E\sum_{x\in\mathcal S}e_x(r)\leq C L^C V_a\sqrt q\,(P_a^*)^{1/8}. \tag{WX12}
$$
The first assertion follows from the deterministic interval and disjointness. For the second, sort the nonempty intervals by their lengths in $[l,2l)$ for dyadic $l\leq 5 V_a$. Partition the deterministic interval into cells of length $l$. At most one interval of the indicated size starts in each cell. Its cost is bounded by twice the maximum absolute centered prefix sum over $3l$ positions from that cell's left endpoint. This has $8/3$ norm at most $C\sqrt l L^C$ by (WX2). There are at most $C V_a/l$ cells, and the expected number in use is at most $C V_a\min(q,P_a^*/l)$. Hölder's inequality over the cells and the probability space gives the cost divided by $V_a$ at most
$$
 C L^C l^{1/8}\min(q,P_a^*/l)^{5/8}.
$$
Sum the first bound up to $l=P_a^*/q$ and the second above it, treating $q=0$ separately. This gives (WX12).

Sum (WX11) over $\mathcal S$, take expectations and divide by $V_a N\Delta$. Equations (WX12) and (WX6) give
$$
 q\leq C P_a^*/w+C L^C\sqrt q\,(P_a^*)^{1/8}/\Delta
 \leq \tfrac12 q+C L^C W^{-1}\big(a P_a^*+(P_a^*)^{1/4}\big).
$$
There are at most $1+s/V_a$ groups. Summing the resulting bound for $V_a q$ costs at most
$$
 C L^C W^{-1}\sum_{a\leq W,\ a\text{ dyadic}}
 (s+\sqrt a T^{2/3})\big(a P_a^*+(P_a^*)^{1/4}\big).
$$
The coefficient of $s$ inside the sum is at most $C p^{1/4}$ since $a P_a^*\leq C\sqrt p$ by taking the geometric mean of the two bounds. The coefficient of $T^{2/3}$ is bounded by a constant by $P_a^*\leq C a^{-2}$. There are $O(L)$ scales. As $W^{-1}\leq C T^{-4/9} L^{B_0}$, this proves (WX10).

**Step 6, proved.** Return to horizontal starts $0,\ldots,s$ for $s\geq T^{2/3}$. For large $T$ split the starts into groups of at most $h+1$ consecutive positions with $h=\min(s,\lfloor T/4\rfloor)$ and $O(1+s/h)$ groups, enlarging the last group to length $h+1$ if needed. Let $j$ be the greatest start in a group and use level $j$. Each path from this group reaches that level in at most $h$ steps, at a position with first coordinate in $[j-h,j]$. Distinct first entrance columns to row $T$ imply distinct positions at level $j+\lfloor T/2\rfloor$ because both paths are still below row $T$ and a meeting forces a common continuation. The number of such positions from the group is bounded by one plus the number of surviving adjacent pairs over the entire interval $[j-h,j]$ on level $j$, by order. Apply (WX10) to that interval with length $h$ and duration $\lfloor T/2\rfloor$. Its size is in the required range for large $T$. This yields the claimed estimate except that the second term in parentheses from this direct summation is $T^{2/3}/h$ when $s>h$.

For $s>h$ the group argument can be refined as follows. Apply Step 5 to each group but sum only over $a$ with $V_a\leq h$ first. This portion has bound $C L^C h T^{-4/9} p^{1/4}$ per group since $1+h/V_a\leq2h/V_a$. For all large $T$, every $V_a$ at the duration $\lfloor T/2\rfloor$ with $a\leq W$ satisfies $V_a\leq C T^{8/9}\log^C(2T)<\lfloor T/4\rfloor=h$. Thus this accounts for every selected pair, and the exceptional pairs were already bounded with the same factor $p^{1/4}$. The extra one per group costs at most $C(1+s/h)p$ and is absorbed. This proves (WX3), enlarging constants for bounded $T$ by the deterministic bound $K(s,T)\leq s+1$.

Finally, order and horizontal stationarity give $\mathbb E K(s,T)=1+s\,\mathbb P(K(1,T)=2)$. Taking $s=T$ and $E$ the sure event proves the last statement. $\square$

## 4. Unweighted coalescence requires only the variance bound

**Theorem 2.** Author proof under (WX1), with the same path inputs as Theorem 1. The additional higher-moment hypothesis (WX2) can be omitted for the following conclusions:
$$
 \begin{aligned}
 \mathbb P(P_0(T)\ne P_1(T))&\leq C T^{-4/9}\log^C(2T),\\
 \mathbb P(K(1,T)=2)&\leq C T^{-4/9}\log^C(2T).
 \end{aligned} \tag{WX13}
$$

**Step 1, proved.** Under (WX1), [the uniform path estimate, (UR5)](../../results/paths/proof.md) gives the maximal inequality of (WX2) with $2$ in place of $8/3$ and $\beta=2$. Fix these changes throughout Steps 1, 3 and 4 above. In Step 1 the failure bound for regularity on an interval of at most $10V_a$ starts becomes $C a^{-3/2}$ because the initial ratio is at most $C a^{-3/4}$ and the dyadic sum now takes its square. The deterministic conclusion (WX5) is unchanged. The expectation bound on $G_i$ in Step 3 needs only first moments of the maxima, hence is unchanged. All other parts of Steps 3 and 4 use no spatial moment assumption. In particular (WX9) holds simultaneously as before.

**Step 2, proved.** In Step 5 take $s=T$ and $E$ the sure event. The global bad event and unselected indices together cost at most $C T(T^{-20}+W^{-3/2})$ in the expected count. For each group with a fixed selected $a$, the nonempty-set probability is bounded by $P_a^*=\min(1,Ca^{-3/2})$. The first assertion of (WX12) holds as before. In its second assertion, by Cauchy–Schwarz in the cells and sample points, the cost normalized by $V_a$ at dyadic length $l$ is at most
$$
 \frac1{V_a}
 \big(C (V_a/l)\,l L^C\big)^{1/2}
 \big(C V_a\min(q,P_a^*/l)\big)^{1/2}
 \leq C L^C\sqrt q .
$$
There are at most $C L$ lengths since $V_a$ is polynomial in $T$. Thus the second assertion of (WX12) holds with the probability factor omitted. Sum (WX11) and divide as in Step 5 to obtain
$$
 q\leq C P_a^*/w+C L^C\sqrt q/\Delta
 \leq \tfrac12 q+C L^C W^{-1}(a P_a^*+1)
 \leq \tfrac12 q+C' L^C W^{-1}.
$$
Every $V_a$ is at most $C T^{8/9}\log^C(2T)<T$ at large $T$, so summing over the groups costs at most $C T L^C/W$ for this width. Summing over the $O(L)$ widths and including exceptional indices yields $\mathbb E Z\leq C T^{5/9}L^C$. Translation invariance gives $\mathbb E Z=T\mathbb P(P_0(T)\ne P_1(T))$, proving the first inequality of (WX13).

For the horizontal pair, the path from zero takes either a first horizontal step and meets the other path, or a first vertical step. In the latter case the two continuing starts are $(0,1),(1,0)$, a translate of the pair in the first inequality. If these continuing paths meet by time $T-1$, they meet strictly below row $T$ because the one from $(1,0)$ cannot yet have reached it. Use the unconditional probability that these two fixed paths have failed to meet by time $T-1$, bounding $T=1$ separately. This proves the second inequality. $\square$
