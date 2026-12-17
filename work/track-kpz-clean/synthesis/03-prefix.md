# A common calculation between two paths

Use the arrival kernel $K^d$, cell and report of [the comparison](02-comparison.md), with no terminal observation. Take i.i.d. weights with continuous distribution function and closed support $[0,1]$. The layer slope $d$ ranges over a fixed compact interval. In a box of height $4T$ write $e$ for the arrival sum minus the increment of $dj+b(d)t$, divided by $A=A_T$, and $X=(j-j_c-vs)/W_T$ at time $s=t-t_c$. A time interval counts arrivals after its first cut through its last. The closed box adds its bottom face to the fresh sites $-2T<s\leq2T$, $|X|\leq D$. The ordinary option and each source option of [(4.5)](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L176-L200) share one array. A source at station $x$ uses the ranks $u,w$ of the arrivals at $x,x+1$. These are independent uniforms. On that layer arrivals at $j\leq x$ choose between parents $j,j+1$, and those at $j>x$ between $j-1,j$. Success means the two paths to the ordered terminals $F,G$ use the respective marked arrivals. The additional experiment in [the excess argument](02-excess.md) marks those two original weights increased by fixed $0\leq\beta\leq\alpha\leq1/8$.

**Proposition, conditional on the inputs below.** For all sufficiently large band parameters $P$, at every passing level and each separation $k\in[P,P^2]$ the ordinary report density satisfies $a\geq cg$, where $\Delta(j)$ is the raw difference of continuation scores from the top station $j$ towards $F,G$ and $Ag=\Delta(l_-)-\Delta(l_+)>0$ is the exterior interval length in the comparison. For each pair of passing principal reports at the same level and slope, at least a fixed lag $l$ before the end of the band, there is one number $q\geq0$ such that each report satisfies
$$
 \int |b'-d_0a'|\,dM_{\mathfrak h}\geq c_*g|q-d_0|\qquad(d_0\geq0).
 \tag{PX1}
$$
Here $a',b'$ are the ordinary and displaced densities at lag $l$ with reference measure as in (9.8). The constants depend on the law, compact interval and prescribed frequency errors, with principal constants independent of the fine band. For the shifted experiment only the first conclusion at fine levels is used.

The deterministic part replaces the two pairs of lines in [§10.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L161-L198) by two paths. Each supplies connections and rules out long excursions. The tests use only visible weights, without a qualifying completion. A free maximum across a fixed slab carries the dependence of the score bounds on the hidden sites. It cancels from all comparisons.

## 1. The old array and the exterior

**Proved under the frequency and moment inputs.** Use (10.1) only for ordinary paths, with upper bound
$$
 e\leq C-2b\operatorname{diam}X+\tfrac12\gamma|X_{\rm start}|,
 \qquad 0<b\leq 1/2,\quad 0<\gamma\leq b/100 .
$$
Here $b$ without an argument denotes a diameter coefficient. All lower tests below prescribe both sites in fixed windows separated in time by at least a fixed fraction of $T$. Splitting before and after one changed step gives, for every option, the upper bound
$$
 e\leq C'-b\operatorname{diam}X+\gamma|X_{\rm start}|.
 \tag{PX2}
$$
Indeed the step costs at most $C_d/A$ in absolute value, including increased arrivals up to $9/8$, and moves at most $2/W_T$ in $X$. The second starting modulus is at most the first plus the first diameter plus $2/W_T$. The spare diameter coefficient absorbs the first diameter error.

For the original upper estimate and the earlier scale used to bound continuation prices, use a fixed window in (FC1) and constants chosen before $D$. Only after fixing $D$ use (FC1) again for lower bounds on the full boundary window. The upper constant of the first application is the one in the exit estimate. Require a successful old realization in the positive integral sense of [§10.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L91-L137). Allow an ordinary meeting, a successful rank source with weight $K_F(u,w)$, or on the fine band a successful shifted pair at the specified shifts with weight one. Positivity of the sum of the restricted integrals is a measurable test. Under each law, actual success of the requirements implies this test almost surely by integrating over its complement. No witness is selected measurably. Estimates use the original product array and a union over polynomially many candidate sources before selection. For each fixed pair of shifts the same bounds suffice for Tonelli in (4.9).

Require the common earlier station $p_-$ at $-4T$ and both selected arms at $2T,4T$ to lie in $|X|\leq L_0$. Write $q_Y$ for the selected site at $4T$ towards $Y=F,G$. Write $Z$ for old heights with the plane removed, using a superscript $*$ for other options and $o$ for the ordinary one. Put $P_0=Z(p_-)$. At all relevant sites, require
$$
 |Z^*-Z^o|\leq C\log P=o(A)
$$
for all old options, including the selected one. If the union of the cones has at most $P^m$ sites, then use (LC3) at moment $p=(m+K+2)\log P$ and Markov at $\exp(1)$ times the norm, for failure $O(P^{-K})$ at every prescribed $K>0$. Indeed a changed update costs at most two plus the largest absolute adjacent height increment on the preceding layer, and subsequent ordinary maxima preserve this bound. The scale estimate $A\geq cT^{1/4}$ absorbs the logarithm.

Include ordinary (10.1) on $[-4T,4T]$ for the upper test and for lower tests with duration at least $2T$ and window radius $D+L_0+2$. In the selected option $Z(q_Y)-P_0\leq CA$ by (PX2) from $p_-$. For $|s|\leq2T$, $|X|\leq D+2$, testing ordinary paths from $p_-$ to $p$ and from $p$ to $q_Y$ gives
$$
 P_0-CA\leq Z^o(p)\leq Z^o(q_Y)+CA .
$$
All durations here are at least $2T$. Define $P^*(p)=(Z^*(p)-P_0)/A$ and $R_Y^*(p)=(K^*(p,Y)+P_0-Z(Y))/A$ using old centered kernels. For some $B_0=B_0(D,L_0)$ we thus have $|P^*|\leq B_0$ and $R_Y^*\leq B_0$, the latter by $P^*+R_Y^*\leq o(1)$. At the top, testing through $q_Y$ and following the selected continuation gives $R_Y^*\geq-B_0$ with feasibility for both terminals. The same lower bound holds throughout the window for an ordinary selected option with ordinary continuation. At the top the selected stations $l_F<l_G$ are distinct by uniqueness and ordered by planarity above the cell. The actual raw difference lies strictly between $\Delta(l_G)$ and $\Delta(l_F)$ by testing the opposite continuations. Thus every enclosing bracket in this window gives $0<g\leq4B_0$ by exchange at a crossing.

After changing the box in option $*$, normalize a candidate terminal height by subtracting the plane and $Z(Y)$ and dividing by $A$. A path missing the closed box has value at most one. For other paths take $p_1$ one step before first contact, using the contact itself on the bottom, and $p_2$ at last contact. Their value is at most
$$
 P^*(p_1)+e(p_1\text{ to }p_2)+R_Y^*(p_2).
 \tag{PX3}
$$
Both exterior pieces are available in the old array in the same option. The changed rule to the left of a source extends outside the box, but its transitions there agree in that comparison. Both new marks lie strictly inside. Thus first changed arrivals are counted in the middle, and lateral cuts are within $2/W_T$ of the side. For an interior target retain only the first two terms, centering at $P_0$. At the bottom and top the exterior optima are attainable by concatenation.

## 2. Two paths suffice for every filling

**Geometry, proved.** Write $h=T/8$ and fix a small dyadic $\delta<1/64$. Put $a_*=h/2+\delta T$, $r=h/2+\delta T/2$, $I=[-a_*,a_*]$ and
$$
 H=\{|s|\leq h/2+\delta T/4,\ |X|\leq\Lambda_x+1\}.
$$
All cuts are integral for sufficiently large $T$. The grid inclusions after (9.4) put the cell and both children in the interior of $H$. Taking $2\cdot8^{-l}<\delta/8$ and $D8^{-l}<1/4$ puts the closed boxes of all principal descendants at lag $l$ there too, with a lattice step to spare.

~~~
      a*                    paired windows
                    /                         \
       r      wall +---------------------------+ wall
                   |      +-------------+      |
                   |      |      H      |      |
                   |      +-------------+      |
      -r           +---------------------------+
                    \                         /
     -a*                    input window
~~~

Figure 1. The two paths run across all of $I$. The middle slab between them contains the hidden sites. The slanted lines indicate connections available to every site between the walls on the two cuts.

**Lemma, proved under ordinary regularity.** Suppose the visible data outside $H$ satisfy the ordinary tests specified below. For every filling of $H$ in $[0,1]$ and every option there is a common nonnegative $\mathcal B^*$ depending only on the box and option. For fixed constants $C_I,D_0$ independent of $D\geq D_0$, the following hold.

* Every pair in $|X|\leq2$ across $I$ has a connection of score at least $\mathcal B^*-C_I$. Every optimizer for such a pair stays inside the box.
* Every piece in $I$ whose endpoints are at the cuts of $I$ or within $2/W_T$ of the lateral faces of the box satisfies
$$
 e\leq \mathcal B^*+C_I-b|X_{\rm end}-X_{\rm start}|+\gamma|X_{\rm start}|.
 \tag{PX4}
$$

**Proof, proved.** Test the ordinary upper bound of §1 only on paths in $I$ avoiding $H$. The one-step argument still gives (PX2) for every option on these paths. For each line $X=\pm R$ require ordinary connections of score at least $-C_0$ confined within $R/4$ of that line, for every pair within distance two of it and every subinterval of $I$ of length at least $\delta T/2$. Fix $C_0$ before $R$ as justified below, with $R>4(\Lambda_x+3)$ and $D>2R$. These tubes are inside the box and disjoint from $H$.

In every option join the stations nearest each line across $I$ at cost at most $2C_0+1$. If a modification intervenes, insert a stay at the station nearest the line just before the changed step. Both ordinary legs have length at least $\delta T-1$ and both sites of the stay are within distance two of the line. Call the resulting paths the walls. Every subpath of either wall scores at least $-C_w$ with $C_w=2C_0+1+2(C'+2\gamma R)$ by subtracting (PX2) on the complementary pieces.

A path cannot cross a wall without meeting it. At the changed step the only possible reversal without a meeting uses the two special children, far from the walls. Every outward excursion from a wall back to it that reaches $|X|>D$ avoids $H$. By (PX2) it scores at most $C'+2\gamma R-b(D-2R)<-C_w$ for $D$ sufficiently large. Replacing such excursions by the corresponding wall segments strictly improves the score. This proves confinement across $I$ for endpoints in $|X|\leq2$.

Define $\mathcal B^*$ as the maximum of zero and the best score across $[-r,r]$ inside the box with both endpoints in $|X|\leq2R$. It uses no choice of walls. If the maximum is zero, a wall supplies a crossing of score at least $-C_w$. Require ordinary lower bounds $-C_1$ inside the box on the two intervals of length $a_*-r$ connecting prescribed sites in $|X|\leq2$ to or from $|X|\leq2R$. These intervals avoid $H$ and the changed layer. Concatenation proves the first score bound.

For (PX4) cut at first and last visits to the closed region between the walls on $[-r,r]$. A first visit after $-r$ is on a wall, as is a last visit before $r$. Replace outward excursions reaching $|X|>D$ between visits and extend along the walls when needed to reach both cuts. The resulting crossing is admissible for $\mathcal B^*$, so the intervening score is at most $\mathcal B^*+2C_w$. The two remaining pieces avoid $H$ and obey (PX2), since the walls and both slab cuts are separated from $H$ by more than one step. The second starts in $|X|\leq2R$, and the omitted displacement is at most $4R$. Thus $C_I=2C_1+2C_w+2C'+2\gamma R+4bR+2$ suffices. If there is no visit, apply (PX2) directly. $\square$

**Visibility and probability, proved under (7.1), (7.2) and the ordinary frequency estimates.** The two tube tests and the two connector tests involve only fresh sites outside $H$. Their joint product probability exceeds $0.995$. Indeed, in an independent extension use (7.2) in coordinates centered at the two lines to fix $C_0$, then (7.1) at these lines to confine the trials by taking $R$ large. After $R$ use (7.2) at zero to fix $C_1$ and (7.1) to confine the connectors by taking $D$ large. Each of these finitely many errors may be taken below $10^{-4}$. Of the central fresh tests, only the upper test for paths avoiding $H$ needs an exterior condition. Require its conditional failure probability to be below $0.005$ under fresh sampling. This follows on most levels from the conditional ordinary upper test in §10.1 since the path family was reduced. No test here observes the filling of $H$.

**Exit bound for the principal upper estimate, proved.** In the original ordinary array take one path across $I$ between the stations nearest each of the two lines $\pm R$. For these walls only the two prescribed ordinary lower bounds $-C_0$ are needed. The upper test at zero confines them within $R/4$ of their lines if $1+(C\!+C_0+\gamma(R+1))/b<R/4$, achieved by increasing $R$ before $C_1,D$. Suppose an arbitrary descendant filling preserves the meeting in that descendant. From the last visit $p$ of either arm to the region just used, continue along its wall if needed to $r$, then to the station $q$ nearest zero at $2T$ by an ordinary lower test. Append an optimal continuation from $q$. Both this route from $p$ and the actual path after $p$ are available unchanged in the original array. With $p_2$ the last closed box contact, optimality gives
$$
 e(p\text{ to }p_2)\geq-C_w-C_1+R_Y(q)-R_Y(p_2),
$$
enlarging $C_1$ for the connection to $q$. Both continuation prices use the same pin. At the first earlier index of width at least $(D+3)W_T$ the ordinary bound of §1 in a fixed window covers the current box by nesting. Its width is at most $C_L(D+3)W_T$ by (LC1) and the fixed dyadic spacing $L$. Thus the price difference in current units costs at most $C\sqrt D$ by $A^2\asymp W$. This earlier index is used a bounded number of times independent of $D$, since possible current widths for it are within a factor $C_L$. Discard $O_D(1)$ initial indices. By (PX2) on the unchanged piece of the original array the arm up to $p_2$ from $p$ stays in $|X|\leq C_4\sqrt D$ with $C_4$ independent of $D$. Hence $p_2$ is on top for large $D$. Indeed a last contact below the top would be within $2/W_T$ of a lateral face. Take $L_*=\max(L_0+2,C_4\sqrt D+2)$ on the principal band, $L_*=L_0+2$ on the fine band and round $\pm L_*$ for the bracket, with $D>L_*+3$. This supplies the exit input for §2 of [the comparison](02-comparison.md).

## 3. The shared prefix

**Forcing the three rewards, proved under the indicated tests.** Use the following intervals in order from $-2T$. A window about a center has radius $2\alpha_0$, and a reward has radius $\alpha_0$. We distinguish this radius from a shift of a mark.

| Interval | Length | Centers |
|---|---|---|
| initial connection | $2T-a_*-2\tau-T/4$ | $0$ |
| reward | $\tau$ | $0$ |
| additive rectangle | $T/4$ | $0$ |
| reward | $\tau$ | $0$ |
| $I$ | $2a_*$ | |
| paired reward | $\tau$ | $\pm z_0$ |
| additive rectangles | $s_r$ | $\pm z_0$ |

Denote the output windows of the rectangles by $J_0$ at $s_0=-a_*-\tau$ and $J_L,J_R$ at $s_1=a_*+\tau+s_r$. Require (PX2) on the first two ordinary connections and lower bounds for every required pair. Let $C\geq2$ bound these constants and $C_I$. Take $D$ large enough for confinement by (PX2) on these connections, and put $B=100(1+C+B_0+D)$. On the last connection require (PX2) with constant one, lower bound $-1$ on each same-side rectangle and upper bound $<-200B$ for opposite crossings. Then all three additive kernels restricted to their indicated windows agree with their box kernels.

Use Lemma 8.1 with gains $F_0>100B$, mismatch at most one, penalty two and coefficient $\gamma$. Write $f_0,f_1,f_L,f_R$ for the free maxima and $P_\Sigma^*=f_0+f_1+f_L+\mathcal B^*$. A path uses a reward if it spans its interval, visits a core and stays in that tube. Its score there is at most $f+2\alpha_0 b-b|\Delta X|$, since its displacement is at most $2\alpha_0$. On every other reward piece use $1-b|\Delta X|+\gamma|X_{\rm start}|$ by (8.6)–(8.7). A partial cut in the interior of a reward is near a lateral face by (PX3), hence outside its tubes. A partial cut in $I$ likewise allows (PX4).

For the prefix portion in (PX3), including the case of an interior target in one of the three output windows, sum these bounds and the connection bounds. Each starting modulus is at most $D+1$ plus the preceding absolute displacements. Since $7\gamma<b/2$, we obtain
$$
 e_{\rm prefix}\leq\sum_{\rm used} f+\mathcal B^*\mathbf1_{\{I\text{ visited}\}}
 +4C+10+7\gamma(D+1)-\tfrac b2|\Delta X_{\rm prefix}|
 \leq P_\Sigma^*+B-\tfrac b2|\Delta X_{\rm prefix}|.
 \tag{PX5}
$$
Use zero for an empty portion. In $J_0$ a trial from the bottom center attaining the first free maximum scores at least $f_0-2C-B_0$ including the bottom height. At either final window a trial using all three free maxima on its side scores at least $P_\Sigma^*-3C-B_0-2$ by §2. The trials concatenate since the reward endpoints lie in the windows after rounding. Missing one required reward loses at least $F_0-1$ in the first bound of (PX5), even allowing the entrance price $B_0$. For an opposite crossing apply the first bound of (PX5) up to that connector and subtract $200B$. Hence all optimizers take their required rewards, and the terminal window heights are within $B$ of $P_\Sigma^*$.

**Common paths, proved.** For an additive kernel $a(i)+b_1(j)$ the optimized height is $b_1(j)+\max_i(h_i+a(i))$. Thus the differences on $J_0$ use only its box kernel. From $J_0$ to either final window every optimizer stays inside the box by the rewards, §2 and the last rectangles. Starting on $J_0$ with these common differences gives the same reference paths back to $s_0$ and the same difference $m^*=U^*-V^*$ of reference heights at sites nearest $-z_0,z_0$ in the two translated boxes. Each final window has one maximizing ancestor at its input cut by additivity and uniqueness. Its list $r_p$ of heights relative to the reference depends only on the last rectangle, hence is visible and independent of the option. Both $|m^*|$ and $|r_p|$ are at most $2B$. If both paths take one side, then their common ancestor is later than the cell. This excludes an ordinary meeting in the cell or two distinct marked ancestors. With opposite choices the paths coincide with their reference paths back to $s_0$. If the ordinary paths are still distinct at $s_0$, then they did not meet in the cell.

These assertions about uniqueness hold for almost every draw. For each deterministic cell and fixed shifts use atomless arrivals and the independent pinned stationary input to exclude predecessor ties, including at the initial cut by stationarity. Disintegrate over the exterior, visible prefix and hidden box in that order. There are finitely many options and descendants here. All report laws are absolutely continuous relative to the exterior reference measure. For each pair of nonexceptional exteriors the union of the exceptional fresh sets is still null. No uniqueness is imposed on an arbitrary replacement in the score estimates.

## 4. Positivity and integration

**Ordinary meeting, proved under (7.1), (7.2) and (7.12).** Use only fresh box weights for this test. Across $I$ and $I_{\rm in}=[-h/2+\delta T,h/2-\delta T]$ require all ordinary box geodesics with endpoints in $|X|\leq1$ to stay in $|X|\leq C_m$. Across $I$ require also diameter below $z_0/4$ on each of the two end pieces of length $2\delta T$. On $I_{\rm in}$ require box kernel additivity between both windows $|X|\leq3z_0$.

This event has probability at least $0.90$. To bound it extend by independent ordinary weights. For both lengths, comparable to $T$ uniformly in $\delta$, (7.1) and (7.2) give the confinement with failure below $0.04$ and imply diameter $\leq C'\delta^\theta$ on each end piece by subtracting the upper bound of its complement from the lower bound of the whole. Take $\Lambda_x$ a power of two greater than $10(C_m+1)$. Take $0<z_0<1/4$ small for (7.12), whose failure is at most $C(z_0+1/W_T)$, then take $\delta$ small for the end pieces. For $D>C_m+1$ the indicated full kernels and box kernels agree on this event.

With $2\alpha_0<z_0/8$ the reference paths across $I$ start near zero and finish near opposite centers. They are box geodesics between their own endpoints. On the two inner cuts they are in $|X|\leq3z_0$ and at the upper one they are distinct. At the lower one they must coincide. Otherwise the two heights there followed by the additive inner kernel would rank the two predecessors identically at both upper sites, contradicting strict choices. The connections used in this test are available in the shared box. Thus their first backward meeting is in $I_{\rm in}$ within $|X|\leq C_m$, strictly inside the cell by (9.4).

**Tests and probability, conditional on the frequency inputs.** Choose the preceding meeting parameters first. Next fix the upper constants and translated lower constants at the prescribed frequency accuracy, then $R$, $C_1,C,L_0$ and the exit constants, then $D$, $B_0$ and $B$. Take $s_r/T$ a small fixed dyadic fraction below $1/16$ for the final connections. In (7.1) a fixed large multiplier times $(s_r/T)^\theta\log(2+|X|)$ is at most $1+\gamma|X|$ for such a choice, while the opposite displacement at least $z_0$ costs more than $200B+2$ using the growing diameter coefficient. For same-side lower scores use (7.2) at $s_r$ with $A_{s_r}/A$ small by (LC1). Choose the suffix parameter $N$ as in Lemma 2 of the comparison, then $\alpha_0<z_0/16$ small enough that $2\alpha_0 W_T\leq W_{s_r}/4$ and all additivity failures are as small as required by (7.12). Finally choose the common gain to meet the suffix requirements and $M$ in Lemma 8.1 large enough that $\tau<T/256$ and the suffix duration condition holds.

Exclude flags and the null exterior sets for uniqueness specified in §3. Require the old witness, the reward and suffix exterior tests, and fresh conditional probability at least $0.99$ for the required tests on each ordinary connection and on $I$. On $I$ use the tests of §2 alone, without the meeting condition. For the original ordinary array, (10.1) supplies the upper bound on all pieces and the lower tests from $-4T$ and to $4T$ in §1, the two prescribed wall pairs and the connections from $r$ to $2T$ in the exit proof. The conditional central frequency requirement uses only the ordinary upper bound. The other interval tests use only layers at distances between $\delta T/2$ and $3T$ from the cell, so §10.1 applies with product errors chosen sufficiently small for the frequency target. All fresh tests precede selection of the cell.

For one or two passing exteriors identify the principal boxes by translation when there are two. Let $\mathcal E$ impose the prefix tests for all exteriors under consideration. The tests on $I$ avoid $H$, so this event is visible at every descendant at lag $l$. In a full prefix draw, joint central regularity and the fresh meeting test hold with probability at least $0.88$ by the union bound. The three other ordinary connection events have joint success per interval at least $0.98$ and each reward succeeds for both exteriors with probability at least $p_r>0$ by Lemma 8.1. Disjoint counted layers give
$$
 A_*:=\Pi(\mathcal E,\text{ ordinary reference meeting in the parent})
 \geq p_*:=0.88\cdot0.98^3p_r^3 .
$$
Here $\Pi$ is the common full prefix product law.

**Conclusion, proved under the suffix lemma.** Lemma 2 of [the comparison](02-comparison.md) uses (PX3) and (PX5) and the preceding reference heights. At fixed visible prefix and successful initial suffix draws, the remaining scalar dominates $c\,dx$ on $[-10B,10B]$ on its requirements. The distinct-choice interval for each option is $(c_F-m^*,c_G-m^*)$ in this range. Its length $c_G-c_F\geq g$ is independent of the option and filling. The initial suffix success probability is at least $c'>0$. This gives $a\geq cc'p_*g$ using the ordinary option alone.

For each descendant $c'$ fix its visible prefix on $\mathcal E$ and the initial suffix draws on their requirements. Write $\mathbb E_\xi$ for integration over the descendant box. Let $M$ indicate an ordinary reference meeting in $c'$, $S_O$ indicate reference success at $O$, and $I_*(x)$ indicate the option's distinct-choice interval. Write $o$ for the ordinary option. On the suffix requirements the refined difference equals
$$
 D(x)=\mathbb E_\xi\left[\sum_{O\in c'}K_F(u_O,w_O) S_O I_O(x)-d_0M I_o(x)\right].
$$
The initial suffix draws fix the interval length before the hidden integration. With $\mu$ the remaining restricted scalar measure, Fubini gives
$$
 \int |D(x)|\,d\mu(x)\geq c\left|\int_{-10B}^{10B}D(x)\,dx\right|
 =c(c_G-c_F)\left|\mathbb E_\xi\left[\sum_{O\in c'}K_F(u_O,w_O) S_O-d_0 M\right]\right|.
$$
No restriction on hidden variables was inserted. Lower bound the factor by $cg$, integrate over the initial suffix success and visible prefix, sum over descendants and move the absolute value outside again. By (9.8) each summand recombines to the same full prefix law, giving
$$
 \int|b'-d_0a'|\,dM_{\mathfrak h}\geq cc'g |B_*-d_0A_*|,\qquad
 B_*:=\int_{\mathcal E}\sum_{O\in c} K_F(u_O,w_O)
 \mathbf1_{\{\text{reference success at }O\}}\,d\Pi .
$$
The ranks are recomputed for each source. The half-open partition counts every meeting and each source once. For a fixed pair, both exteriors use exactly the same event $\mathcal E$, translated parent cell, product law and reference tests. Thus $A_*,B_*$ agree, although the joint event can depend on the pair. No agreement of suffix probabilities or interval lengths is needed. This proves (PX1) with $q=B_*/A_*$ and $c_*=cc'p_*$.

## Dependencies and scope

**Conditional.** Use [the layer estimates](02-layers.md) for (LC3), (LC1), (7.1) and (7.2), [§7.5](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec07.tex#L347-L369) for (7.12), and [Lemma 8.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec08.tex#L41-L66) for the rewards. Use [§§9.1–9.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec09.tex#L25-L190) with [the all-height changes](02-assembly.md) for selected stations, grids and disintegration, and [§10.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L20-L89) for frequency of ordinary tests, including translated lower bounds. Use Lemma 2 of the comparison for the suffix alone. The two walls remove the completion test, the second pair of translated lines and all lower tests for modified options. The upper report density still needs the probe and martingale argument there. The deterministic wall proof works for layered maxima with additive concatenation, order at the two walls, unchanged exterior subpaths and the indicated score bounds and connections. It gives no corresponding claim for sums over paths. Continuous distribution and closed support $[0,1]$ suffice for ranks and uniqueness. No higher density integrability enters. Extension of the imported results to that class with log-concave distribution function is conditional.
