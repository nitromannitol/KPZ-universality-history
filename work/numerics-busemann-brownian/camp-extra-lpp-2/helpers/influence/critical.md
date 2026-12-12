# Entropy of the natural increments under a linear variance upper bound

Use independent uniform $[0,1]$ vertex weights, shape $g$, the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$, the point-to-point Busemann limit $B$ in direction $(t,1-t)$, $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. Write
$$
 \ell(x)=x_1+x_2,\quad d(x)=x_1-t\ell(x),\quad
 C(x,y)=B(x,y)-\mu\cdot(y-x),\quad v_i(r)=(i,r-i).
$$
A path collects all its weights except the terminal one. Its score is the sum collected minus $\mu$ times its displacement in the dot product. A recovering path takes the step recovering the vertex weight at every step. Such paths are unique almost surely since the heights at the two successors have independent continuous initial weights conditional on the later levels. Write $I_i=B(ie_1,(i+1)e_1)$ and $v(n)=\mathbb E C(0,ne_1)^2$.

Use the author inputs [01](../../main/results/01-moments/proof.md), [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md), and [the uniform path estimate, Theorem 1 and (UR5)](../../results/paths/proof.md) under
$$
 v(n)\leq C_0 n\qquad(n\geq1). \tag{IC1}
$$
In particular at each deterministic level the maximum of absolute centered cocycle sums from a fixed vertex to vertices at first-coordinate distance at most $l$ has second norm at most $C\sqrt l\log^2(2l)$ by (UR5). All constants may depend on the selected law, direction and $C_0$. Powers written $\log^C$ have finite fixed exponents, possibly different at different occurrences.

Use natural logarithms, differential entropy $h$, discrete entropy $\mathrm H$ and mutual information $\mathsf I$. Put $h_*=h(I_0\mid I_i:i\geq1)$ and $e(k)=h(I_0,\ldots,I_{k-1})-k h_*$. Choose either $Z_i=I_{i-1}$ or $Z_i=I_{-i}$ throughout and put
$$
 \mathcal P_m=\sigma(Z_i:1-m\leq i\leq0),\qquad
 \mathcal P=\sigma(Z_i:i\leq0),\qquad
 U_n=\sum_{i=1}^n(Z_i-\mu_1).
$$

**Theorem 1.** Author proof under (IC1) and the preceding inputs. For all positive integers $k,n,m$,
$$
 \begin{aligned}
 e(k)&\leq C k^{1/3}\log^C(2k),\\
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
       &\leq C n m^{-2/3}\log^C(2m).
 \end{aligned} \tag{IC2}
$$
For $p>2$ this implies
$$
 \|\mathbb E[U_n\mid\mathcal P]-\mathbb E[U_n\mid\mathcal P_m]\|_2
 \leq C_p\|U_n\|_p
        \big(n m^{-2/3}\log^C(2m)\big)^{1/2-1/p}. \tag{IC3}
$$
The probability that recovering paths from $0,e_1$ have distinct first entrance columns in row $T$ is at most $C T^{-4/9}\log^C(2T)$. The probability of distinct positions through $T$ steps for adjacent starts on the same level satisfies the same bound.

The proof relies on a weighted count. For $s,T\geq1$ let $K(s,T)$ be the number of distinct columns where the recovering paths from $(j,0)$ for $0\leq j\leq s$ first enter row $T$. Let $M(T)$ be the maximum of $|x-\rho y|$ on the path from zero before first entrance to row $T$. These entrances are finite since the initial run estimate of 01 excludes infinite horizontal runs at all starts. For $s\geq T^{2/3}$ we will prove
$$
 \mathbb P(M(T)\geq s)\leq C(T^{2/3}/s)^3\log^C(2T). \tag{IC4}
$$
For every event $E$ and fixed $A\geq1$ we will prove
$$
 s\geq T^{2/3},\quad
 \mathbb P(E)\leq A(T^{2/3}/s)^3\log^A(eT)
 \quad\Longrightarrow\quad
 \mathbb E[K(s,T)\mathbf1_E]\leq C_A s^{1/3}\log^{C_A}(2T). \tag{IC5}
$$
Here $E$ can use the entire environment. Translating the starts preserves the estimate, with no restriction on the translated event beyond the displayed probability.

The path comparison uses [the tilt helper's coalescence proof, Sections 1–4](../tilt/coalescence.md), inspired by R31. The entropy argument uses the prefix rounding of [(EN2)–(EN3)](../../results/information/proof.md). No coalescence theorem is used as input. For (IC5) we vary both the width of a corridor and the length of the segments on which paths are compared. The width depends on the score of the path and on the rarity of $E$. In the entropy argument, each group of vertices uses the greatest height up to the characteristic scale at which its paths stay on their assigned side of a deterministic line. Earlier crossings give larger counts, and (IC5) bounds their weighted costs.

## 1. Localization and a lower bound on the path score

**Step 1, proved.** First use common-level starts $v_x(0)$, times $0,\ldots,T$ equal to levels, and $L=\log(2T)$. Denote the path by $P_x$ with position $P_x(r)$ at level $r$, and let $z_x=v_{x+\lfloor tT\rfloor}(T)$. Work at sufficiently large $T$. For dyadic $a\in[1,T^2]$ put
$$
 D_a=a T^{1/3} L^{100},\qquad
 V_a=\lceil\sqrt a\,T^{2/3} L^{53}\rceil .
$$
Call a start $x$ regular at $a$ if, for every integer $j$,
$$
 |C(z_x,v_{x+\lfloor tT\rfloor+j}(T))|\leq D_a(1+j^2/V_a^2). \tag{IC6}
$$
For every interval of starts of length at most $10V_a$ the probability some start in it fails (IC6) is at most $C a^{-3/2}$. Indeed take an anchor corresponding to one of them on the terminal level. A failure for $|j|\leq V_a$ forces a centered maximum within $12V_a$ of this anchor greater than $D_a/2$. For $2^i V_a<|j|\leq2^{i+1}V_a$, $i\geq0$, the maximum within $12\cdot2^i V_a$ must exceed $2^{2i}D_a/2$. By (UR5) and Markov's inequality the total cost is bounded by
$$
 C\sum_{i\geq0}
 \left(\frac{\sqrt{2^i V_a}\log^2(24\cdot2^i V_a)}
 {2^{2i}D_a}\right)^2\leq C a^{-3/2}.
$$
The ratio at $i=0$ is bounded by $C a^{-3/4}$ since $V_a$ is polynomial in $T$, and the remaining factors are geometrically summable times a polynomial in $i$.

Outside an event of probability at most $C T^{-20}$, simultaneously for starts $|x|\leq3T$ and all these parameters, (IC6) implies
$$
 |d(P_x(r))-x|\leq V_a\quad(0\leq r\leq T),\qquad
 C(P_x(0),P_x(T))\geq-5D_a. \tag{IC7}
$$
Indeed (UR3) and the following existence statement of [the uniform path estimate](../../results/paths/proof.md) give a competitor of length $T$ with score at least $-C T^{1/3} L^{10}$ ending within $C T^{2/3}L^{10}$ of the characteristic. By (IC6) its score corrected by subtracting the terminal centered cocycle from $z_x$ to its endpoint is at least $-2D_a$. The recovering prefix maximizes this corrected score by additivity and domination. At terminal displacement $j$ from $z_x$, its uncorrected score is bounded above by
$$
 C T^{1/3}L^{31}-c (|j|-1)_+^2/(T L^2)
$$
by (UR3). This forces $|j|\leq V_a$ because $V_a^2/(T L^2)\geq D_a L^4$ and the possible correction is bounded by (IC6). Its uncorrected score is consequently at least $-4D_a$. If some intermediate vertex had $|d(P_x(r))-x|>V_a$, apply (UR3) to the two subpaths bounding the score of the suffix just by the positive term. This contradicts the lower bound for large $T$. The estimates all hold in a box of side a fixed multiple of $T$, as permitted by the cited theorem.

For (IC4) first take $T^{2/3}\leq s\leq T$. The path reaches row $T$ by level $U=\lceil 2T/(1-t)\rceil$ outside a probability $O(T^{-20})$ by (DC12). Apply the preceding proof at length $U$ to the start zero. If possible take the greatest dyadic $a\in[1,U^2]$ with $V_a<(1-t)s$. Otherwise the asserted bound is trivial after increasing the logarithmic power and constant. In the former case $a\geq c s^2 U^{-4/3}\log^{-106}(2U)$ for large $U$. By (IC7) and $d((x,y))=(1-t)(x-\rho y)$, the probability of a violation is at most $C a^{-3/2}+C U^{-20}$. This yields (IC4). For $s\geq T$ any offending vertex before entrance has level at least $c s$. Up to level $2s/(1-t)$ it has horizontal fraction deviating from $t$ by a fixed positive amount since $|d|\geq(1-t)s$. After that level this follows from $y<T\leq s$. Summing (DC12) proves a bound $C_A s^{-A}$ for every fixed $A>0$ in this range.

## 2. Comparing disjoint paths on successive segments

**Step 2, proved.** Work on level zero with $s\geq T^{2/3}$ adjacent pairs. Put
$$
 R=s/T^{2/3},\qquad W=T^{4/9}L^{-200}.
$$
If $R>W^{3/7}$, a count of at most $s+1$ on an event of probability at most $A R^{-3}L^A$ already has expectation at most $C_A s^{1/3} L^{C_A}$, because $s^{2/3}R^{-3}=T^{4/9}R^{-7/3}\leq L^{200}$. Thus take $1\leq R\leq W^{3/7}$, so $s\leq T$ at large $T$.

For each dyadic $1\leq a\leq W^{6/7}$ put
$$
 f=\min(R^{-1/3},a^{-1/6}),\qquad
 w=\lceil W f/a\rceil,\qquad
 m=\lceil W^2 L^{12}/(a f)\rceil,\qquad
 \Delta=\sqrt{m/w},\qquad N=\lfloor T/m\rfloor. \tag{IC8}
$$
Here $f\geq W^{-1/7}$ and $W f/a\geq1$. In particular
$$
 \Delta\asymp \sqrt W L^6/f,\qquad
 N\Delta\geq c a T/(W^{3/2} L^6)\geq 5D_a.
$$
Indeed $W^{8/7}\leq m\leq 2 W^{15/7}L^{12}=o(T)$, so $N\geq T/(2m)$ asymptotically. These estimates also give $m\geq T^{1/3}$ for large $T$. Divide $[0,T]$ into $N$ successive intervals with integer endpoints $0=r_0<\cdots<r_N=T$, lengths differing by at most one and belonging to $[m,2m]$.

Fix a proposed path $P$ from one of the starts $v_x(0)$ through time $T$. Write $d_i$ for its centered score on $[r_i,r_{i+1}]$. Require
$$
 \sum_i d_i\geq-N\Delta,\qquad
 d_i\leq C_1 m^{1/3} L^{31}\quad(0\leq i<N). \tag{IC9}
$$
The first is implied by (IC7) for regular starts on its good event. The second holds for all the recovering paths of the starts $|x|\leq3T$ and all these widths outside an event of probability $O(T^{-20})$. Indeed apply (UR3) with scale $2m$ and box of polynomial side containing all these paths. Since $m\geq T^{1/3}$, its power error can be taken sufficiently small to allow the union over the $O(L)$ choices. Fix $C_1$ accordingly.

For the indices $i$ with $d_i\geq-2\Delta$ put
$$
 b_i=2\Delta+(d_i)^+,\qquad R_i=\lceil w b_i/\Delta\rceil .
$$
Their total weight $\sum_i b_i$ is at least $N\Delta$ by (IC9), adding $2\Delta$ before dropping the remaining indices. On such an interval consider all paths $Q$ avoiding the collected vertices of $P$, whose first-coordinate distances from $P$ at both endpoints and whose mean first-coordinate distance over collected levels are at most $R_i$. Let $G_i$ be their largest centered score, with value $-\infty$ for an empty family.

We claim that with independent fresh uniform weights off $P$ and all the proposed path data fixed,
$$
 \mathbb P(G_i\leq d_i-b_i/4)\geq c>0. \tag{IC10}
$$
One may assume the family nonempty. To bound its expected score, use fresh independent weights on the entire lattice, since the candidates avoid $P$. By domination and additivity, the score of each candidate is at most the centered cocycle between the deterministic endpoints of $P$ on that interval plus the two maximal absolute centered differences over distances $R_i$ on the respective endpoint levels. The first term has mean zero. By (UR5), and the polynomial bound on $R_i$ from (IC9),
$$
 \mathbb E G_i\leq C\sqrt{R_i} L^2\leq b_i/16
$$
at large $T$ since $R_i\leq 2wb_i/\Delta$, $w\leq 2W$, $b_i\geq2\Delta$ and $\Delta\geq\sqrt{W/2} L^6$.

Here $F(u)=\mathbb P(G_i\leq u)$ is log-concave, so $\mathbb P(G_i\leq\mathbb E G_i)\geq e^{-1}$. To justify this, the indicator of the sublevel set of this convex maximum of affine functions, restricted to the unit cube in the weights, is log-concave jointly in $u$ and the weights. Integrating out each weight preserves log-concavity. For the latter fact, take two sections $f_0,f_1$ in the integration variable with positive integrals $c_0,c_1$. Map the quantiles of $f_0/c_0$ to the equal quantiles of $f_1/c_1$ by the increasing function $S$. The densities are positive and continuous in the interiors of their interval supports, so $S'=f_0 c_1/(c_0 f_1(S))$ there. At interpolation parameter $0<\theta<1$ the middle section evaluated at $(1-\theta)x+\theta S(x)$ is at least $f_0(x)^{1-\theta}f_1(S(x))^\theta$. The derivative of the change of variable is at least $(S')^\theta$ by the arithmetic-geometric mean inequality. Integration gives a middle integral at least $c_0^{1-\theta}c_1^\theta$, with the claim trivial for a zero integral. This proves log-concavity by iteration. There are no atoms because the candidate family is finite and each path has a continuous score. Thus $F(G_i)$ is uniform and Jensen's inequality for $\log F$ gives $\log F(\mathbb E G_i)\geq-1$.

For $d_i\geq2\Delta$ the desired threshold $d_i-b_i/4$ is at least $b_i/4$, proving (IC10) in that case. Otherwise $R_i\leq4w$ and $d_i-b_i/4\geq-3\Delta$. At all collected levels change the weights off $P$ within first-coordinate distance $16w$ from $P$ by
$$
 u\longmapsto u-\delta u(1-u),\qquad \delta=C_2'\Delta/m,
$$
with a fixed large numerical constant $C_2'$. Each candidate uses at least three quarters of its sites in the indicated band by the mean distance condition. For a segment of length $l\in[m,2m]$ the probability that some candidate has over a quarter of its weights outside $[2^{-18},1-2^{-18}]$ is at most $(8w+1)4^l (2^{-17})^{l/4}$ by a union bound over paths and subsets. This tends to zero uniformly since $m\geq W$. Consequently, except on that event, every score falls by at least $m\delta 2^{-20}$, which we make at least $5\Delta$. Under the changed law $G_i\leq-3\Delta$ therefore has probability at least $1/(2e)$ for large $T$. Here $\delta\leq1/2$ for large $T$ and at most $66mw$ sites are used. The single-site density has second moment $\int_0^1 (1-\delta(1-2u))^{-1}du\leq1+2\delta^2$ by subtracting the linear term. The product second moment is bounded since $mw\delta^2=(C_2')^2$. Cauchy–Schwarz transfers the probability lower bound to the original law, proving (IC10).

**Step 3, proved.** For every eligible interval call the event in (IC10) a low score. Simultaneously for all starts $|x|\leq 3T$ and all the widths of (IC8), outside an event of probability $O(T^{-20})$, whenever (IC9) holds for $P=P_x$,
$$
 \sum_{i\text{ eligible}} b_i\mathbf1_{\{G_i\leq d_i-b_i/4\}}\geq c' N\Delta. \tag{IC11}
$$
Indeed first fix a deterministic $P$, condition on its collected weights and all weights on levels at least $T$, and suppose (IC9) holds. The indicators before imposing optimality are independent because the disjoint time intervals omit their last vertices. Their weighted sum has mean at least $cN\Delta$. If independent nonnegative summands bounded by $B$ have sum of means $\nu$, the probability of a sum below $\nu/2$ is at most $\exp(-\nu/(8B))$ by applying Markov's inequality to the exponential of minus the sum divided by $B$ and using $1-e^{-u}\geq(1-e^{-1})u$ on $[0,1]$. In our case $B\leq C(\Delta+m^{1/3}L^{31})$ and
$$
 \frac{N\Delta}{\Delta+m^{1/3}L^{31}}\geq c T^{1/63}L^{-C}
$$
by (IC8), using $m\leq C T^{20/21}L^C$ and $N\Delta\geq cT^{1/3}L^{-C}$. The probability of failure is thus smaller than any power of $T^{-1}$ before imposing optimality.

The event that $P$ is maximizing with the terminal cocycle is decreasing in the remaining weights, since the proposed score is fixed and competing scores are increasing. The failure of (IC11) is increasing. By Harris's inequality their intersection has conditional probability at most the product of their probabilities, which also follows by conditioning one coordinate at a time and using the opposite signs of the single-coordinate differences. The terminal cocycle uses only levels at least $T$ by the point-to-point representation. Integrate and sum over all proposed paths for this start. Almost surely exactly one maximizes, by additivity, domination and uniqueness of recovery, so their maximizing probabilities sum to one. A union over the starts and widths proves (IC11).

## 3. Weighted counting

**Step 4, proved.** Let $Z(s,T)$ count the indices $1\leq x\leq s$ with $P_{x-1}(T)\ne P_x(T)$, called surviving pairs. We prove
$$
 \mathbb E[Z(s,T)\mathbf1_E]\leq C_A s^{1/3}L^{C_A}
 \quad\text{under the hypotheses of (IC5)}. \tag{IC12}
$$
Take $R\leq W^{3/7}$ by Step 2. For each pair mark it by the first dyadic $a\leq W^{6/7}$ for which both starts are regular in (IC6). The probability of receiving no mark is at most $C W^{-9/7}$ by Step 1, applying it at the largest available $a$. The rule marking pairs and the survival events are stationary under translation along level zero. In particular this marking does not include any of the exceptional events in Steps 1–3. Write $\mathcal G$ for the simultaneous good event there over $|x|\leq3T$, so $\mathbb P(\mathcal G^c)\leq C T^{-20}$.

Fix a mark $a$. Take an interval of at most $V_a$ indices in $[1,T]$ and let $\mathcal S$ be its surviving pairs marked $a$ on $\mathcal G$, possibly restricted to $E$ as well. Put
$$
 q=V_a^{-1}\mathbb E|\mathcal S|,\qquad
 P_* =\mathbb P(\mathcal S\ne\varnothing).
$$
We have $P_*\leq C a^{-3/2}$, since for $a>1$ at least one start of such a pair failed (IC6) at $a/2$. The enlarged interval of starts fits in length $10 V_{a/2}$, so Step 1 applies. If we restrict to $E$, we also have $P_*\leq\mathbb P(E)$. At each intermediate level the positions of these selected pairs are in a deterministic interval of length at most $5 V_a$ by (IC7). The intervals between adjacent paths have disjoint interiors by planarity and coalescence.

Write $g_x(r)$ for the first-coordinate distance between the adjacent paths at level $r$, and $e_x(r)=|C(P_{x-1}(r),P_x(r))|$. For a surviving pair $x\in\mathcal S$ let $U_{x,i}$ be the sum of $g_x(r_i)$, $g_x(r_{i+1})$ and the average of $g_x(r)$ over $r_i\leq r<r_{i+1}$. By (IC7), (IC8) and (IC9) the path $P=P_x$ qualifies for (IC11), which implies
$$
 c'N\Delta\leq\frac{\Delta}{w}\sum_i U_{x,i}
       +4\sum_i(e_x(r_i)+e_x(r_{i+1})). \tag{IC13}
$$
Indeed, consider a low score for this $P$. Its neighbor $P_{x-1}$ is disjoint through time $T$. If it is outside the candidate family, $U_{x,i}>R_i$ and $b_i\leq(\Delta/w)U_{x,i}$. Otherwise the neighbor's score is at most $d_i-b_i/4$. Both paths recover, so their score difference is bounded above by the two endpoint cocycle differences by additivity. Sum over the low scores.

At each deterministic level $r$,
$$
 \mathbb E\sum_{x\in\mathcal S}g_x(r)\leq C V_a P_*,
 \qquad
 \mathbb E\sum_{x\in\mathcal S}e_x(r)\leq C L^C V_a\sqrt q.
$$
The first inequality follows by disjointness. For the second, group the nonempty intervals by lengths in $[l,2l)$ for dyadic $l\leq5V_a$. Partition the deterministic interval into cells of $l$ consecutive integer positions. At most one interval of the indicated size starts in each cell. Its cost is bounded by twice the maximum absolute centered prefix sum over $3l$ positions from the left end of that cell. This has second norm at most $C\sqrt l L^2$ by (UR5) and the polynomial bound on $V_a$. There are at most $C V_a/l$ cells, and the expected number in use is at most $V_a q$. By Cauchy–Schwarz over the cells and sample points the expected cost at this length scale is at most $C ((V_a/l) l L^4)^{1/2}(V_a q)^{1/2}$. Sum over the $O(L)$ lengths.

Taking expectations of (IC13) summed over $\mathcal S$ and dividing by $V_a N\Delta$ yields
$$
 q\leq C P_*/w+C L^C\sqrt q/\Delta
 \leq \tfrac12 q+C L^C W^{-1}(a P_*/f+f^2). \tag{IC14}
$$

**Step 5, proved.** First take $a\leq R^2$. In the definition of $\mathcal S$ restrict to $E$. Then $P_*\leq A R^{-3} L^A$, $f=R^{-1/3}$, and
$$
 aP_*/f+f^2\leq C_A L^A R^{-2/3}.
$$
Partition $[1,s]$ into at most $1+s/V_a$ such intervals. Here $V_a\leq C s L^{53}$ by $a\leq R^2$. Thus by (IC14) these pairs contribute at most $C_A s L^{C_A} W^{-1} R^{-2/3}$ to the expected count for this mark.

Next take $a>R^2$. Omit $E$, so $P_*\leq C a^{-3/2}$ and $f=a^{-1/6}$. Hence $aP_*/f+f^2\leq C a^{-1/3}$. Count over $[1,T]$ instead of $[1,s]$. This is important because $V_a$ can exceed $s$, but
$$
 V_a\leq C T^{2/3} W^{3/7}L^{53}< T
$$
for large $T$. The partition into at most $1+T/V_a$ groups and (IC14) bound the expected number on $\mathcal G$ by $C T L^C W^{-1} a^{-1/3}$. Add $C T\cdot T^{-20}$ to remove $\mathcal G$. The resulting unrestricted count is stationary in its starting index, so the expected number in $[1,s]$ is $s/T$ times the expectation in $[1,T]$. This bounds the contribution to (IC12) even after dropping the restriction to $E$, since $a^{-1/3}\leq R^{-2/3}$.

The exceptional terms and missing marks cost at most $C s(T^{-20}+W^{-9/7})$, itself bounded by $C s W^{-1}R^{-2/3}$ since $R\leq W^{3/7}$. Summing over $O(L)$ marks proves (IC12), using
$$
 s W^{-1}R^{-2/3}=s^{1/3}L^{200}.
$$

**Step 6, proved.** For the return to horizontal starts, the case $s>T/4$ at large $T$ is already bounded in (IC5) by $(s+1)\mathbb P(E)$ since $R>W^{3/7}$. Otherwise use level $s$. Every path from $(j,0)$, $0\leq j\leq s$, reaches that level within $s$ steps and its first coordinate there lies in $[0,s]$. Distinct first entrance columns in row $T$ require distinct positions at level $s+\lfloor T/2\rfloor$, since both paths are still below row $T$ then and a meeting forces common continuation. Thus $K(s,T)$ is bounded by one plus the number of surviving adjacent pairs on level $s$ over first coordinates $[0,s]$, at duration $\lfloor T/2\rfloor$. Apply (IC12) there by translation. Its event condition holds with a larger constant since $\lfloor T/2\rfloor$ is comparable to $T$ and $s\geq T^{2/3}$. This proves (IC5) after increasing constants for bounded $T$. In both (IC5) and (IC12) take $s=\lceil T^{2/3}\rceil$ and $E$ the sure event. By order and stationarity $\mathbb E K(s,T)=1+s\mathbb P(K(1,T)=2)$ and $\mathbb E Z(s,T)=s\mathbb P(P_0(T)\ne P_1(T))$. This proves both coalescence assertions.

## 4. Coding two adjacent blocks

**Step 7. Rounding, proved.** Take $k$ a power of two. Put $A=(I_i:-k\leq i<0)$, $D=(I_i:0\leq i<k)$, $\delta=k^{-2}$. For either list of length $k$ form the integer vector $Q$ of the floors of its successive uncentered prefix sums divided by $\delta$, including the empty prefix. Denote the two vectors by $Q_A,Q_D$. The nonempty prefixes are a volume-preserving triangular change of variables. We claim
$$
 \mathsf I(A;D)\leq \mathsf I(Q_A;Q_D)+2k\log(1+8\delta). \tag{IC15}
$$
Indeed, condition on $\mathcal D$ consisting of all weights except $\omega_{(i,0)}$, $-k\leq i<k$. This fixes the upper row $A_i^1=B((i,1),(i+1,1))$ and $J_k=B((k,0),(k,1))$ by the point-to-point representation. Write $J_i=B((i,0),(i,1))$. By additivity and recovery,
$$
 I_i=\omega_{(i,0)}+(A_i^1-J_{i+1})^+,\quad
 J_i=J_k+\sum_{j=i}^{k-1}(I_j-A_j^1),\quad
 \omega_{(i,0)}=\min(I_i,J_i).
$$
The map from the fresh weights to the two lists is a succession of translations in order from right to left, invertible on all of $\mathbb R^{2k}$ using these formulas. It preserves volume, so $h(A,D\mid\mathcal D)=0$. In a common pair of prefix cells every $I_i$ changes by at most $2\delta$ and each $J_i$ by at most $4\delta$, using the two prefix lists to write the required suffix sum. Thus the union of cells meeting the conditional support is inside the image of $[-4\delta,1+4\delta]^{2k}$. Each pair of cells has volume $\delta^{2k}$, so
$$
 \mathrm H(Q_A,Q_D\mid\mathcal D)\leq2k\log((1+8\delta)/\delta).
$$
Consequently
$$
 h(A,D\mid Q_A,Q_D)\geq h(A,D\mid\mathcal D,Q_A,Q_D)
       =-\mathrm H(Q_A,Q_D\mid\mathcal D).
$$
On the other hand $h(A\mid Q_A),h(D\mid Q_D)\leq k\log\delta$ by the cell volume. This proves (IC15) by the entropy chain rule. The finite-block entropies are finite by the same triangular calculation and the second moment upper bound. All the discrete entropies here are finite by the first moments of the nonnegative integer coordinates.

**Step 8. A separate entrance height for each distance, proved.** Split all weights with $y\geq0$ into two independent sets
$$
 \mathcal W_- =\{\omega_{(x,y)}:x<\rho y,\ y\geq0\},\qquad
 \mathcal W_+ =\{\omega_{(x,y)}:x\geq\rho y,\ y\geq0\}.
$$
Give the first set to the left block and the second to the right. Partition the increment indices of $A$ into $\{-1\}$ and $[-2s,-s-1]$, and those of $D$ into $\{0\}$ and $[s,2s-1]$, for $s=1,2,4,\ldots,k/2$. All intervals are integer intervals.

For a group of length $s$ we need the heights at its $s+1$ consecutive vertices. Call a positive height $u$ safe if the recovering paths from all these vertices stay on their assigned side until first entrance into row $u$, without any restriction on the entrance vertex. It suffices to check the start nearest the line, namely $-s$ or $s$. Indeed the columns visited on each row form intervals ordered by the starting position, by planarity and uniqueness. Choose the largest safe dyadic $u\leq s^{3/2}$, or $u=0$ if none is safe. Let $K_u$ be the number of distinct first entrance columns from these $s+1$ starts when the height is fixed at $u$, with $K_0=s+1$.

The expected number of labels at the chosen height is at most $C s^{1/3}\log^C(2s)$. Indeed let $U$ be the largest dyadic integer not exceeding $s^{3/2}$. The sure event meets the hypotheses of (IC5) at $T=U$ for a fixed $A$ since $U>s^{3/2}/2$. For each smaller dyadic $u\geq1$, the choice of $u$ requires failure of safety at $2u$. This in turn requires maximum displacement at least $s$ for the nearest start. As $s\geq(2u)^{2/3}$, (IC4) bounds the failure probability by $C (u^{2/3}/s)^3\log^C(2u)$. Hence by (IC5)
$$
 \mathbb E[K_u\mathbf1_{\{u\text{ chosen}\}}]\leq C s^{1/3}\log^C(2u).
$$
There are at most $C\log(2s)$ such choices. The choice zero requires failure at height one, costing at most $C s^{-3}$ by (IC4). This proves the asserted bound.

**Step 9. Descriptions and their cost, proved.** For a block with leftmost vertex $i_0$, its prefix ending at vertex $i$ is $S_i=B((i_0,0),(i,0))$. For a group on its side with a chosen positive height $u$, the first entrance labels are nondecreasing, hence constant in consecutive runs. For each run give its initial index $i$, its common entrance column $j$, and $\lfloor S_i/\delta\rfloor$. Give also the chosen height and number of runs. For a vertex $i'$ in this run let $G(i',j)$ be the maximum score before entering $(j,u)$, using only the assigned side below $u$, with the original uncentered weights. By safety the recovering path is allowed, and domination gives
$$
 S_{i'}-S_i=G(i,j)-G(i',j).
$$
Indeed the heights relative to $(j,u)$ equal those scores. The right side is known from the assigned weights. As the fractional part of $S_i/\delta$ varies in $[0,1)$, a run of length $l$ thus has at most $l$ possible floor lists since each of the other $l-1$ entries changes at most once. Give the index of the actual list in this finite set, using lexicographic order. This specifies all floors. At $u=0$ encode the floors directly, one per vertex. Encode the two floors at the vertices of the central single increment directly on each side.

For completeness the descriptions can be taken to be countable lists of integers with finite entropy. Give the groups in fixed order. For each group the height and number of runs determine the number of records to read, and the records have fixed length. Use the initial index relative to the group and the entrance column relative to this starting column. All required integers are then nonnegative. An integer $j$ can be coded by giving the length of the binary expansion of $j+1$ in unary followed by those binary digits, costing at most $C\log(2+j)$ bits. This is a prefix code, so the entropy in natural units is bounded by a constant times the expected total bit length, by the elementary entropy inequality against the masses $2^{-\text{length}}$.

The cost per integer is $O(\log(2k))$ except for a tail contributing a bounded total amount in expectation. To verify this let $M_k$ bound all encoded integers, taking the sum of $10(k+1)^2$, the floors at the ends of the two lists, and the first entrance displacements at height $\lceil k^{3/2}\rceil$ from every starting vertex in the two blocks. Entrance displacements are nondecreasing in the height. Their means at height $T$ are bounded by $C(1+T)^2$ by [03 (E7)](../../main/results/03-exits/proof.md), summing the tail from $T^2$ and bounding by $T^2$ below this cutoff. Thus $\mathbb E M_k\leq C(2k)^4$. At most $C k$ integers are used even in the worst case. By Markov's inequality and integrating the exponential tail of $\log(2+M_k)$ beyond $10\log(2k)$,
$$
 k\,\mathbb E[(\log(2+M_k)-10\log(2k))^+]\leq C.
$$
Step 8 now bounds the entropies of the two descriptions $V_-,V_+$ by
$$
 \mathrm H(V_-)+\mathrm H(V_+)
 \leq C\log(2k)\left(1+\sum_{s=1,2,4,\ldots,k/2}s^{1/3}\log^C(2s)\right)
 \leq C k^{1/3}\log^C(2k).
$$
Here and below a sum with no groups is taken as zero.

The two descriptions may depend on the entire environment. By reconstruction, data processing, independence of the two initial sets of weights, and the chain rule,
$$
 \mathsf I(Q_A;Q_D)\leq
 \mathsf I((\mathcal W_-,V_-);(\mathcal W_+,V_+))
 \leq \mathrm H(V_-)+\mathrm H(V_+).
$$
Together with (IC15) this proves $\mathsf I(A;D)\leq C k^{1/3}\log^C(2k)$ for dyadic $k$.

**Step 10. Infinite past, proved.** The finite one-coordinate conditional entropies given the nearest $j$ observations in either direction decrease to their infinite-past values by continuity of mutual information for increasing sigma fields. The two limits equal the same $h_*$ since the arithmetic means of the finite conditional entropies are the same normalized block entropies by stationarity and the chain rule. Those means lie between zero and $h(I_0)$ by Step 7. In particular $e(l)/l\to0$ and $e(l)$ is nondecreasing.

For dyadic $k$, $2e(k)-e(2k)=\mathsf I(A;D)$. Writing $I(l)$ for the information between adjacent blocks of length $l$, iteration and the vanishing normalized limit give
$$
 e(k)=\sum_{j\geq0}2^{-j-1} I(2^j k)
 \leq C k^{1/3}\log^C(2k).
$$
Indeed the factor $2^{-2j/3}$ absorbs any fixed power of $j+1$. Monotonicity extends the bound to every positive integer $k$. Writing $u_j=h(Z_1\mid\mathcal P_j)-h_*$ with $\mathcal P_0$ trivial, we have $\sum_{j=0}^{m-1}u_j=e(m)$ and the $u_j$ are nonnegative nonincreasing. The information about the next $n$ entries provided by the remote past beyond $m$ is $\sum_{j=m}^{m+n-1}u_j\leq n e(m)/m$, proving (IC2).

To see (IC3), call the right side of the information estimate $L'$. The squared total variation between the two conditional laws, in the supremum-over-events convention, has expectation at most $L'/2$ by the Bernoulli entropy inequality. This follows by preserving total variation under the indicator of the positive set of the measure difference and then using the second derivative bound for binary relative entropy. For $0<L'<1$ clip $U_n$ at level $u=\|U_n\|_p(L')^{-1/p}$ when its norm is nonzero. The clipped conditional mean difference has second norm at most $2u\sqrt{L'}$. The combined tails cost at most $2\|U_n\mathbf1_{|U_n|>u}\|_2\leq 2\|U_n\|_p(L')^{1/2-1/p}$. The case $L'\geq1$ follows by contraction and the zero cases are immediate. This proves (IC3). $\square$

