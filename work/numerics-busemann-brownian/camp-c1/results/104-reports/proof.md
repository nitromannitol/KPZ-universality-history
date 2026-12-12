# Concentration with the exterior fixed at selected meetings and sources

## 1. The levels and the claim

Use the bounded nonconstant law below critical top mass and compact sets of difference labels $d$ avoiding zero, as in [96](../96-geometry/proof.md). Use $n\le k\le n^2$ and terminal sites $F=(0,0)$, $G=(k,0)$ in station and time coordinates. Take two experiments.
* Under the ordinary stationary law use the first backward meeting of the paths to the two terminals as center, and put $Z=H_G-H_F$ for the raw height difference.
* In the displaced experiment sum over successful sources of [94, (AR2)](../94-rectangles/proof.md), with the integration weights there and a background ordinary array including the unused two weights. The center is the source, and $Z=Q_G-Q_F$. Success requires **all** maximizers at the two terminals to use the respective marks. Write $\nu$ for this measure on the experiments.

In both experiments use the lower indexed maximizing parent on ties. The two paths from a successful source have the same selected parent before the mark, since the candidates there are identical. Use the ordinary paths after the meeting or source, and the common ordinary path before it. Arm segments in the following proof always have ordinary transitions on the specified segment.

Fix an error exponent $D_0>0$. Restrict to ages at most $n^{K_0}$ with $K_0$ sufficiently large. The omitted probability and mass are $O(n^{-D_0})$ by (G5) and (AR3) with its age bound. For a center in these experiments its age is at least $k-1$ by the speed bound. All sources under consideration are in a polynomial box, by the cones to the terminals. In particular a failure of probability $n^{-D'}$ under the background law can pay for summing over all such sources if $D'$ is taken large enough. The integral of the area factor is finite.

Put $N=\lfloor\log_2 n\rfloor$ and use any deterministic set of at least $c_* N$ distinct integer levels $r$ in
$$
                   \zeta N\le r\le\gamma N/2,
             \qquad 0<\zeta<\gamma/2,\quad 0<\gamma<\xi/4 ,
 \tag{E1}
$$
where $\xi$ is as in (G2), decreased if necessary. Write $T=2^r$, $W=W_T$, $A=A_T$ at each level. Tile station and time coordinates by deterministic cells $c$ with centers $(j_c,t_c)$ at integer stations and times (rounding the centers is allowed) and with local coordinates
$$
        s=t-t_c,\qquad X=(j-j_c-vs)/W.
$$
Require that every vertex in $c$ has $|s|\le T/12$, $|X|\le1/32$. It suffices that each vertex belongs to exactly one cell and that these inclusions hold. For example use [92, §22](../92-full/tex/reports.tex) with the present scales on any one band for which its shear error tends to zero, or the exact shear with rounded centers. We do not require nesting in this result. Retain the cells meeting the range of centers above. Set
$$
          \mathcal B_c=\{-2T<s\le2T,\ |X|\le D_c\}
$$
with deterministic radii sufficiently large as specified below.

The exterior $h$ consists of a stationary profile pinned at a fixed earlier cut, say time $-\lceil n^{K_0+4}\rceil$, and all weights after that cut through time zero outside $\mathcal B_c$, with the cell itself specified. There is **no** terminal bin. At fixed $h$ let $a_*(h;E)$ be the probability over fresh independent weights in $\mathcal B_c$ of a meeting in $c$, within the age bound, passing the tests below, with $Z\in E$. Define $b_*(h;E)$ by summing over sources in $c$ within the age bound, integrating (AR1) and using the fresh weights, requiring success, passage of the tests and $Z\in E$. The same tests will be used irrespective of $E$.

**Theorem 1.** For each $\epsilon_0>0$ there are $B,D_*,C<\infty$ and $\kappa>0$ such that for $D_c\ge D_*$ there are measurable tests on the realizations with the following properties for large $n$.
1. In each experiment the probability or mass of losing more than $\epsilon_0$ of the fraction of levels is $O(n^{-D_0})$, including the age exception. In particular, at a passing level both selected stations on $s=2T$ are in $|X|\le B$, and the two continuations to $F,G$ are finite there and throughout this window.
2. For every such cell, almost every exterior and **every** $0<\epsilon\le1$, $z\in\mathbb R$,
$$
 \begin{split}
 b_*(h;\mathbb R)+d^2 a_*(h;\mathbb R)&\le C,\\
 b_*(h;[z-\epsilon A,z+\epsilon A])
             +d^2 a_*(h;[z-\epsilon A,z+\epsilon A])
       &\le C(\epsilon+W^{-\kappa}).
 \end{split}\tag{E2}
$$
Write $L_Y(j)$ for the raw continuation from station $j$ at $2T$ to $Y=F,G$, omitting that starting weight. Set
$$
  g(h)=\min\{1,A^{-1}\operatorname{osc}_{|X|\le B}(L_G-L_F)\}
$$
when the continuations are finite on this window, and put $g(h)=1$ otherwise. Then
$$
             b_*(h;\mathbb R)+d^2 a_*(h;\mathbb R)
                  \le C(g(h)+W^{-\kappa}). \tag{E3}
$$
The constants may depend on the model and compact, $c_*,D_0,K_0,\epsilon_0$ and the band parameters. The asterisks are important. These are upper bounds for the passing parts of the densities per cell, against counting measure on cells times the ordinary law of each exterior. They are not upper bounds on the conditional chance of passing given that the center is in this cell.

## 2. Location of the three paths

We detail the adaptation of [92, §21](../92-full/tex/arms.tex) since that section uses uniqueness in one crossing test. Each selected ordinary segment is the leftmost maximizing path between its endpoints. Indeed if another maximizing path is to its left somewhere, the first return from a strictly left position to the selected path gives a lower maximizing parent at that meeting. This contradicts the choice, since splicing any tied maximizing segment into a selected maximizing path preserves its value. The same argument works for the ordinary subsegments of selected displaced paths. Any two such leftmost segments agree between two meetings. In particular we can test existence of **leftmost** comparison paths confined to a strip, using only the layers of the comparison interval. Tracing ordinary stationary ancestors from a specified final point supplies such paths. Reversing the order of reading the path changes neither its vertices nor the leftmost choice between the endpoints.

Here is the location estimate used below. For any fixed polynomial box and any $\epsilon_1,D'>0$, except on probability $O(n^{-D'})$, simultaneously for all its vertices $O$ and the following selected segments from $O$ in either time direction, all but $\epsilon_1 N$ of the levels in (E1) have deviations at most $C W$ up to distance $8T$ in time. We take segments of length $n/4\le\tau\le n^{K_1}$ with $K_1$ fixed such that their signed deviations
$$
          Y(s)=e(\pi(t_O+es)-j_O)-vs,\qquad e\in\{-1,1\},
$$
satisfy $|Y(s)|\le\tau n^{-\gamma}$ for $\tau/16\le s\le\tau$. It suffices to consider leftmost geodesics with this property.

Write $T_m=2^m$, $W_m=W_{T_m}$ and $R_m=W_m/T_m$ in this section. For $j\ge j_0$ large use labels
$$
      e_l=d-\sigma(1+2^{-a l})/A_{T_j}
        \qquad(l\ge1,\ \sigma=\pm1).
$$
Choose $a>0$ small. The velocities are $v+\sigma q_l$ with
$$
 c_1 R_j\le q_l\le C_1 R_j,\qquad
 q_l-q_{l+1}\ge c_1 2^{-\beta a l}R_j .
$$
Indeed by [95, (D2)](../95-doubling/proof.md) intervals of radius $1/A_{T_j}$ within this distance up to a factor two of $d$ have comparable masses. The intervening velocity mass between adjacent labels contains the interval of half their distance about their midpoint, so the lower power there gives the gap, with $c_1$ depending on $a$. The same comparison and (G1)–(G2) give
$$
             W_{4T_m}(e_l)\le C2^{(1-\xi)l}W_j
                     = C2^{-\xi l} T_m R_j\qquad(m=j+l),
$$
since at $e_l$ the time with cost $A_{T_j}$ is comparable to $T_j$. Choose $\lambda=\beta a<\xi/4$, $d_l=c_2 2^{-\lambda l}R_j$ with $c_2<c_1/10$. Then $q_l-d_l>q_{l+1}+d_{l+1}$.

Fix a large $J$. For a deterministic $O$ test on each annulus $[h/2,4h]$, $h=T_m$, in both time directions. For each $l=m-j\ge1$, $j\ge j_0$, require leftmost comparison paths within $d_l h/32$ of the lines $z+q_l s$ in the coordinate $\sigma Y$, with $z$ on a mesh of spacing $d_l h/32$ covering
$|z|\le 2^{Jl}W_m+5(C_1+c_1)hR_j$ and with one extra step at each end. Launch from the physically later cut at the nearest station, using label $e_l$. This line has the required physical velocity also for backwards reading. The ray estimate in [96, §3](../96-geometry/proof.md) and the last width bound give error $C\exp(-c2^{\theta' l})$ for some $\theta'>0$ at large $l$, even after paying for $C2^{C(J)l}$ lines by (G2). Rounding is absorbed since $hR_j=2^l W_j$. The tests use only the ordinary kernels and the leftmost paths of this annulus. Hence there are integers $U_m\ge1$ with
$$
       \mathbb P(U_m>L)\le C\exp(-c2^{\theta' L}),
$$
independent in each residue class modulo five, such that all tests at $m$ with $l\ge U_m$ pass (take one more than the largest failed $l$ and impose a fixed minimum). At $m=0$ take $U_0=1$.

For $h/2\le u<r'\le2h$, $r'\ge h$, $r'-u\ge h/2$, assume $|Y(r')|\le2^{Jl} W_m$. Then
$$
 \sigma\frac{Y(r')-Y(u)}{r'-u}\ge q_l+d_l
 \quad\Longrightarrow\quad
 \sigma\frac{Y(4h)-Y(r')}{4h-r'}>q_l-d_l.
 \tag{E4}
$$
Otherwise a tested line passing between $d_l h/8$ and $d_l h/4$ below $\sigma Y(r')$ lies at least $d_l h/4$ above the segment at both $u$ and $4h$. The comparison path and the segment must meet on either side of $r'$ by the unit steps. They disagree between these meetings, contradicting the leftmost property.

For clarity we give the summation removing the position restriction. Let
$$
 m_c=\lfloor\gamma N\rfloor,\quad m_*=\max\{m:4T_m\le\tau\},\quad
 b_m=\log_2(1+\max_{0\le s\le 2T_m}|Y(s)|/W_m)
     \quad(m\le m_*).
$$
Set $\vartheta=1/J$ and, for $m\le m_c$,
$$
 z_m=j_0+2+\left\lceil\max_{m\le p\le m_*}
          (U_p+\vartheta b_p-(p-m))\right\rceil,\qquad j=(m-z_m)^+.
$$
If $j\ge j_0$, then $p-j\ge U_p+\vartheta b_p$ all the way to $m_*$. A secant of absolute slope greater than $(C_1+c_1)R_j$ on $[T_m,2T_m]$ over at least $T_m/2$ steps would propagate by (E4), keeping $j$ fixed. Indeed the next secant starts at $r'$ and ends at $4h$, with the required length and positions, and exceeds $q_{l+1}+d_{l+1}$ in the chosen sign. This gives a secant of slope at least $c_1R_j$ on $[T_{m_*}/2,2T_{m_*}]$ of length at least $T_{m_*}/2$. Its slope is bounded by $32n^{-\gamma}$ by the distant constraint and $T_{m_*}>\tau/8$, impossible by $R_j\ge c2^{-j/2}\ge c n^{-\gamma/2}$. Comparing each time to a sufficiently distant endpoint of the interval and comparing the endpoints gives
$$
       \operatorname{osc}_{[T_m,2T_m]} Y\le C W_m2^{z_m}.
$$
This uses $T_mR_j\le C2^{m-j}W_m$ by (G2), and for $j< j_0$ follows by the unit step bound with an enlarged constant. Summing through $m=p\le m_c$ and using (G2) gives
$$
          b_p\le C+\max_{m\le p}(z_m-(\xi/2)(p-m)).
 \tag{E5}
$$
Here the initial step costs a constant and the omitted half exponent sums a geometric series.

Take $0<5\eta<\min(\xi/2,1/2)$ and $\vartheta<\eta/4$. At $r\le\gamma N/2$ put
$$
 U^*=\max_{p\le\lceil K_1\log_2 n\rceil}(U_p-\eta|p-r|)^+,\quad
 B^*=\max_{p\le m_c}(b_p-5\eta|p-r|)^+ .
$$
In the maximum defining $z_m$ use $U_p\le U^*+\eta|p-r|$ and for $p\le m_c$ use $b_p\le B^*+5\eta|p-r|$. For $p>m_c$ use $b_p\le p+C\le2|p-r|+C$. Since $2\eta<1$, this gives
$z_m\le C+U^*+\vartheta B^*+2\eta |m-r|$. In (E5) this yields $B^*\le C(1+U^*)$. The number of $r$ with $U^*>M$ is bounded by
$$
  \sum_{p\le\lceil K_1\log_2 n\rceil}
      \mathbf1_{\{U_p>M\}}\big(1+2(U_p-M)/\eta\big).
$$
Each summand has exponential moments tending uniformly to one as $M\to\infty$ for each fixed parameter. By exponential Markov on the five residue classes, choosing the parameter sufficiently large and then $M$, this sum exceeds $\epsilon_1 N$ with probability smaller than any prescribed inverse power of $n$, sufficient to sum over the possible $O$. At the remaining levels $b_{r+2}$ is bounded by a fixed constant, proving the location estimate.

### Applying the location estimate

Over all relevant sites in a fixed polynomial enlargement, the ordinary nearest height differences are $O(\log n)$ outside any prescribed inverse power error, by (BL1) of [93](../93-bounded/proof.md) on the two axis edges. Each altered unweighted maximum differs from the ordinary one by at most the largest neighboring difference. Replacing the two weights also costs a bounded amount. The subsequent updates are contractions in supremum norm on the dependence cones. Hence any selected arm from a child through $\tau$ steps to a terminal, in ordinary weights with ordinary starting height, is within $C\log n$ of the ordinary terminal height. For ordinary segments we have equality.

For these forward arms and for the common ordinary arm traced backwards $n$ steps from the meeting or preceding parent, let $Y_*$ be the largest distance from the line of speed $v$ through the physically later end. By (G3), the centered score is at most
$$
                A_\tau(C(\log n)^P-cY_*/W_\tau)
$$
on a simultaneous event of arbitrarily small inverse power error, using a polynomial union over possible ends and durations. It is at least
$$
                -C A_\tau(\log n)^P(1+Y_*/W_\tau)^{1/2}
$$
by comparing the two stationary heights with the earlier height nearest the same line using (G8), the logarithmic error just proved and another polynomial union. Thus $Y_*\le C W_\tau(\log n)^{P'}$, uniformly also over the integration variables. By (G2) and (E1), $2Y_*\le\tau n^{-\gamma}$, sufficient for either reading of the path. The preceding location estimate applies to all these arms. Use $\epsilon_1$ sufficiently small relative to $c_*\epsilon_0$ for the three paths, incorporating the one-step and cell errors. For all but the allocated fraction we obtain a fixed $B_1$ such that the common path on $[-2T,-T]$ and the two arms on $[T,4T]$ stay in $|X|\le B_1$.

## 3. Regularity at actual and newly completed arrays

Use the following test $\mathcal K$ on $[-8T,8T]$ with fixed $B_2\ge B_1+4$ and fixed $\rho_0\in(0,1/4)$. Scores are centered as in 96 and divided by $A$, using the total displacement including any one changed step. Require, simultaneously on ordinary paths and allowing any one displaced transition and any values of the two integration variables in the bounded support interval,
$$
 \begin{split}
  R(\pi)/A &\le C_3-b_0\operatorname{diam}_X\pi+|X_{\rm start}|,\\
  \max_{\pi}R(\pi)/A&\ge-C_3
     \quad\text{between every pair in } |X|\le B_2
        \text{ at duration at least }\rho_0 T .
 \end{split}\tag{E6}
$$
The first requirement is on all portions in the time range. We can take $b_0>0$ independent of $B_2,C_3$. We use this test on the actual array and require also
$$
          \mathbb P\{\mathcal K\mid\text{weights in }\mathcal B_c\}
                         \ge1/2 . \tag{E7}
$$
The probability in (E7) resamples the **exterior** independently under the product law. It is a test of the interior weights only. One can additionally require the analogous estimate with the interior resampled, with success probability $1-\delta_0$ for any fixed $\delta_0>0$.

We verify the frequency assertion for these tests, using the construction in [92, §23](../92-full/tex/intervals.tex). First, all portions of length $m$ in the range have simultaneous bounds
$$
 R(\pi)/A\le Y_0(m/T)^\theta\log(2+|X_{\rm start}|)
             -c(T/m)^\theta\operatorname{diam}_X\pi
 \tag{E8}
$$
with $Y_0$ of stretched exponential tail, also from the end. For ordinary paths this is (G3) on a fixed multiple of $T$. For the one altered step split at the step, with score cost $O(1/A)$ and diameter $O(1/W)$, absorbed after decreasing $\theta$ by (G2). In the second logarithm the change costs at most $C\sqrt{1+d_1}$ for preceding diameter $d_1$. Absorb it into half the preceding penalty and a constant times one plus the square of the multiplier in the positive term. At macroscopic lengths the second line in (E6) has arbitrarily high probability by (G4) and (E8). Indeed the ordinary connectors stay in a fixed enlarged window. To impose the changed step, use a stay. Preserve the old segment on the shorter side and rebuild the other side by (G4) on that enlarged window, of length at least one third of the original for large $T$. The preserved segment is bounded from below by subtracting upper bounds on the complement.

On every subinterval of length at most $2^{-q}T$ one can start from either end at any specified site in $|X|\le B_2+1$ with the opposite end free, at score at least $-2^{-\theta_2 q}$ in units of $A$ and diameter at most $2^{-\theta_2 q}$. The simultaneous failure probability at large $q$ is at most $C\exp(-c 2^{\theta_3 q})$. To see this trace ordinary stationary paths from the final sites. Use (G9) at $d$ on an enlarged window and (E8), with multipliers at most $C 2^{\sigma q}$, taking a common reduced exponent $\theta<1$ and $\sigma$ so small that $\sigma<\theta(\theta-\sigma)$. A first deviation of one unit contradicts the penalty in (E8) and stationary equality by (G9). In the enlarged window the same bounds therefore give diameter at most $C2^{-(\theta-\sigma)q}$ and then cost at most $C2^{-(\theta(\theta-\sigma)-\sigma)q}$. Reversing space and time gives the other direction at endpoint cost $O(1/A)$, absorbed since $T\ge 2^q$ for positive lengths. A required altered step uses a stay with the two estimates on the sides in the same order of construction, enlarging the window by two units before starting. Reduce $\theta_2$ to absorb all constants. The tests concern only existence in the counted layers.

For each deterministic center vertex in the polynomial box, partition time about its own time $t'$ into $[t'-1,t'+1]$, $[t'+2^m,t'+2^{m+1}]$ and the reflected intervals, $m\ge0$, grouping the central interval with $m=0$. For each cell of this vertex intersect with the range of (E6). Tests on the resulting pieces for different $m$ use disjoint counted layers, including across levels. Put $j=r-m\ge-4$ on the nonempty pieces. Take $J_0$ large.
* Require (E8) on each piece in the weakened form with penalty $-c_0\operatorname{diam}_X$ and logarithmic coefficient $C2^{-\theta' j}$ for $j>J_0+2$, using a smaller exponent, or $Z_0$ for the remaining $j$. This follows from the length bound $2^{1-j}T$ and (E8) with failure at most $C\exp(-c2^{\theta' j})$ in the first case after decreasing $\theta'$, and with arbitrarily small failure by choosing $Z_0$ in the second.
* Require the short construction with $q=\max(J_0,j-2)$, and for $j\le J_0+2$ the lower test of (E6) in $|X|\le B_2+1$ with threshold $2^{-J_0}T$ and constant $Z_0$.

If all tests pass, split a path by these pieces and sum. The logarithmic coefficients sum to a constant. Bound the logarithm at each new start by $\log(2+|X_{\rm start}|)+\log(2+\sum d_l)$ with $d_l$ the piece diameters. Absorb the second logarithm using half their penalty and the first into $|X_{\rm start}|$ plus a constant, giving (E6). For connecting two sites reserve one long piece of length at least $2^{-J_0}T$. This exists for $J_0$ large by the total length $O(2^{-J_0}T)$ of the pieces at $j>J_0+2$ and the count $O(1+J_0)$ of the others. Work from either end toward that piece, rounding to the nearest station at the previous moving position when using another long connection, and using the short construction otherwise. The sum of drifts is bounded by
$$
 C(1+J_0)(1/W+2^{-\theta_2 J_0})+
                 C\sum_{j>J_0+2} 2^{-\theta_2(j-2)}<1/2
$$
for large $J_0$ and then $n$. Join on the reserved piece. The short costs sum as for the drifts and there are only boundedly many long costs.

For each pair $(r,m)$ require the actual tests just described, also bounding their joint failure probability under resampling off $\mathcal B_c$ by $c'(1+|j|)^{-2}$. Choose $c'$ so the sum for each $r$ is below $1/2$. By conditioning and Markov the extra loss costs a factor at most $C(1+|j|)^2$. The same proof allows the optional interior resampling. Each pair of tests still uses only layers in this $m$ group. At each $m$ set $B_m=0$ if none fails and $B_m=1+\max |j|$ over failed pairs otherwise. At most $2B_m$ levels are lost. For any prescribed $a>0$ one can make $\sup_m\mathbb E e^{aB_m}$ arbitrarily close to one, taking first $J_0$ large to sum the tails at $j>J_0+2$ and the short-test failures at the remaining $j$, then $Z_0$ large for the other finitely many tests. There are $O(N)$ independent groups. Exponential Markov with sufficiently large $a$ and then sufficiently small excess in the moments proves that any prescribed fractional loss is exceeded with probability smaller than any prescribed inverse power. Sum over possible vertices. This proves the regularity assertion, with constants chosen independently of the radii.

## 4. Selecting two lists and a set of starts

Apply [100, Theorem 1](../100-separation/proof.md) on $[T,3T/2]$ at a fixed enlarged window including $|X|\le B_1$. Outside an arbitrarily small probability every disjoint pair of geodesics in this window uses one of a bounded list of separated tube pairs. At the initial cut of each listed pair use the two corresponding windows as lists, ordered from left to right. We may take their separation at least $cW$ with a fixed $c>0$, and use only stations in $|X|\le B_2$ by choosing windows within two units of the original window as in the proof of 100. There are only finitely many choices, with a common bound independent of $T$. This test uses only the layers of the specified strip. The paths on this strip are disjoint, since otherwise their selected parents would coincide thereafter in backward time, contradicting the location of the meeting or the use of two different marks. At least one pair of lists then contains both selected stations in order.

On each list assign to each station the continuation value to the corresponding terminal using the later weights, omitting that station's weight. Use raw units to score the total with incoming raw heights. All these continuations are finite on passing levels. Indeed at $4T$ the two selected stations are in $|X|\le B_1$ and accessible from every such site by the interior velocity and $W/T\to0$. This also proves the finiteness at $2T$ in $|X|\le B$ for $B=B_1+1$.

Use (E6) at $B_2$ and fix its constants. At each time on $[-2T,-T]$ and every station in $|X|\le B_1+1$, the optimizers to every station of any of the two lists just defined stay in $|X|\le B_3$ for a fixed $B_3$ under every option. Indeed their durations are at least $2T$ and their scores are bounded from below by (E6), so its diameter bound suffices. Choose $B_3>B_2+2$ large enough also to include the common path, and require $D_c\ge D_*:=B_3+3$.

On the interval $[-2T,-T]$ apply [103, Theorem 1](../103-starts/proof.md) with window $B_3$. For **each** choice of the two lists take the potentials at $-T$ given by optimum continuation to those lists, including their offsets, restricted at $-T$ to $|X|\le B_3$. In the centered kernel convention add the terminal plane at $-T$ to each corresponding raw continuation, so the maximizing paths are unaltered. Use the actual option on the way to the two lists. The potential uses only later weights, and for a displaced option its two integration variables and source are fixed for this test. Sites with impossible continuation may be omitted and the test skipped for an empty potential, since such a choice cannot give the required paths. The failure probability, **conditional on all layers after $-T$**, can be made arbitrarily small uniformly by choosing the tolerance of 103 for the bounded list of choices.

On a passing experiment take lists containing the two selected stations. A full maximizing path with earlier data to a winning member of either list extends to a terminal optimizer. In the displaced case it must therefore use the required mark, with no exception for ties. The common path before the center maximizes for both lists. Thus by §4 of 103, on at least one of its fixed initial time cuts $s_i\in[-2T,-T]$, every single station $r$ within $\delta W$ of $\gamma(s_i)$, where $\gamma$ is that common path, gives two-list success for the same displacement and the **same** difference $Z$ as in the original experiment. Use $\delta\le1/2$. All alternative maximizing paths on the needed interval are covered by the choice of $B_3$.

In the ordinary case the same starts give the same difference $Z$ too. Indeed every optimizer from such a start to the left list meets $\gamma$ before $-T$. At that meeting site the optimal value to the right list minus the value to the left one equals $Z$, because $\gamma$ is maximizing to both with the original data. Using the same initial portion up to the meeting for the right list gives a difference at least $Z$ for the new start. Applying the argument with a right optimizer gives at most $Z$. This argument does not require the new first meeting to be the old one.

### Frequency of these tests

For a fixed candidate center the strips $[T,3T/2]$ relative to the respective cell centers, which differ in time from it by at most $T/12$, are disjoint within any residue class of $r$ modulo four. The separation failure probabilities are arbitrarily small. The strips $[-2T,-T]$ are likewise disjoint within each such class. In applying 103 their **later conditioning** may include other strips closer to the center. Bound a joint failure probability for a prescribed subset by integrating from the earliest strip to the latest. The events still to be tested use only later layers. The bound is the prescribed small probability to the number of tests, also for each fixed displacement and integrating variables. A union over subsets costs at most $2^{N+1}$, while a fractional loss forces at least a fixed positive multiple of $N$ failures in some class. Choose the one-strip bounds small enough for any desired error power. We may sum over candidate ordinary centers, or integrate with (AR1) and sum over possible sources in the displaced case. This proves the desired frequency together with §§2–3 by allocating a sufficiently small fraction to each test. No simultaneous assertion over adversarial potentials is needed.

## 5. An estimate at fixed exterior

Use the tests of §§2–4 on the realization, including (E7). Fix $h$, and consider a fresh interior producing passage of the tests and the center in the given cell. For each possible pair of lists as in §4 and each of the fixed cuts $s_i$ let $P_i$ consist of the stations in $|X|\le B_1+1$ at that cut. One list pair and one cut give the conclusions above for at least a fixed fraction $c_4>0$ of $P_i$, since $\delta$ is fixed and positive. The cut and the list pair are allowed to depend on the realization.

Now complete the weights outside $\mathcal B_c$ independently with product weights on the time range of (E6). Retain the original interior, the two integration variables if present, and the **original offsets** on each pair of lists. By (E7) with probability at least $1/2$ the completed array satisfies (E6). For every start in $P_i$ and every member of the lists, all optimizing paths between them in both the original and the completed array are inside $\mathcal B_c$ by the same $B_3$ bound. This holds for the relevant option including the possible displacement, since the step and weights along any confined path agree. The optimal values and sets of optimizers between these cuts in the two arrays thus agree exactly. In particular the $c_4$ fraction retains the required single-seed conditions on this event. This comparison conditions on no event in the interior law used on the upper side of the estimate.

Consequently for $Z\in E$ the passing indicator times $c_4/2$ is bounded by the sum over the bounded list of choices of cuts and list pairs, of the expectation in this completion of the fraction of starts in $P_i$ with the following properties.
* In the displaced case the two lists have success for the same source and their raw difference belongs to $E$.
* In the ordinary case their raw difference belongs to $E$.

One may keep the original offsets even when resampling layers later than the chosen lists. For a fixed choice the original exterior is fixed, and the offsets on the lists use only original weights strictly later than their cut. Upon integrating the fresh interior and the completion, the weights in the completed slab from $s_i$ to that cut are independent product weights independent of the offsets. This remains valid with unused background weights at the two marks, taking the sum over possible displacements and the two-variable integral separately. No passing conditions remain on this upper side. For infeasible list members one may skip an entire pair if any member is infeasible, since all of them are feasible whenever the pair is needed.

In the displaced bound extend the sum over sources in $c$ to all sources of this slab, with the area measure (AR1). The offsets for the fixed choice are independent of that summation. The resulting bound uses precisely the average in [102](../102-seeds/proof.md) for the chosen slab, $P_i$ and the two lists. All constants in its assumptions can be enlarged by a fixed amount, since the time lengths are comparable to $T$, the lists are separated by $cW$ and all the positions are in a fixed window. Add the ordinary bound with factor $d^2$. Use (A1) for the total mass (and the trivial bound for ordinary probability) and (A2) for an interval. Summing the boundedly many choices proves (E2).

Finally the two original selected stations at $2T$ give comparisons of terminal values with the unused continuation at each. Thus $Z$ belongs to the range between the minimum and maximum of $L_G-L_F$ in the indicated window. These are exterior data, and equality at one end is allowed. For $g(h)<1$ use the midpoint in (E2), decreasing $\epsilon$ to zero if the range has length zero. Otherwise use the total bound. This proves (E3).

All tests here are measurable. In particular comparisons of all optimizing paths or kernels on bounded windows use finite searches, conditions over all integration variables in (E6) use continuous maxima or individual affine scores on a compact square for each fixed altered step, and the infinite spatial range of the upper path comparisons uses countable intersections. Conditional probabilities such as (E7) are ordinary product integrals. The fitted constants and the existence of passing tests do not depend on any particular center, exterior or interval.

## 6. A useful counting consequence and the remaining issue

In any measurable family of exteriors at this level suppose that the ordinary density $a(h)$ **without** passing tests satisfies $a(h)\ge\lambda>0$. Then the sum over all such cell exteriors of the integrals of $b_*(h;\mathbb R)+d^2a_*(h;\mathbb R)$ is bounded by
$$
            C\lambda^{-1}\,\mathbb E_{\rm ord}
             [\,\mathbf1_{\{\text{reported exterior in family}\}}
                 (g(h)+W^{-\kappa})\,] .
$$
Indeed insert $a(h)/\lambda$ on the right of (E3) and sum using the ordinary density identity. This observation by itself is insufficient when $\lambda$ is small. In particular, (E3) does not control the sum over selected cells where both $g$ and $a$ are small, or prove a positive frequency of levels with $g$ bounded away from zero.
