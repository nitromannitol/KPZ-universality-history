# Counting the middle segments of optimizing paths

Consider planar directed vertex LPP with arrival weights, under condition (B) of the released text. Write $T$ for a record height, $W=w_T$, $A=A_T$, $x=(i-c_*-vt)/W$ and $e$ for the score minus $d$ times the station displacement and $b(d)$ times the duration, divided by $A$. The center $c_*$ is arbitrary. A cut is a fixed layer. An interval $[s,t]$ counts weights on layers $(s,t]$. Numbered references are to the released LPP sections at da25e8f unless stated otherwise. Constants are uniform on a fixed compact interval of interior labels and for fixed record parameters.

**Result 1, conditional on the scale and one-path estimates below.** For every $B\ge 1$ there are $c,C,\delta_0>0$ such that at every sufficiently large record and every $0<\delta\leq\delta_0$,
$$
\mathbb P\left\{\begin{array}{l}
\text{two vertex-disjoint geodesics across }[0,T]\text{ stay in }|x|\leq B\\
\text{and have distance at most }\delta W\text{ in stations at every layer}
\end{array}\right\}\leq C\exp(-c\delta^{-c}).
\tag{MA1}
$$
Consequently Corollary 7.9 holds. This replaces Lemmas 7.6, 7.7 and 7.8 in the proof of Theorem 1.1. Those lemmas also concern paths with errors in their scores. The conclusion used in §10.4 concerns only exact geodesics. Fix a particular middle segment. The event that some geodesic uses it is decreasing in the other weights on its layers. A second disjoint path of high score gives an increasing event in just those weights. Planarity bounds the expected number of segments over which we must sum.

The estimates used are the scale bounds (5.4) and (6.24), the path bounds (7.1) and (7.2), the count of high disjoint paths in the proof of Lemma 7.4 and the small-window deficit in Lemma 7.5. We give a form that allows shorter intervals for a direct density estimate below.

## A deterministic count and an inequality for product measures

**Lemma 1, proved.** In a finite planar directed strip with unique geodesics, take an interval with three consecutive subintervals of positive integer lengths. Let $\mathcal P$ be a collection of geodesics across the interval. Suppose on subinterval $j$ at most $N_j$ restrictions of members of $\mathcal P$ can be pairwise vertex-disjoint. Then the number of distinct restrictions to the middle subinterval is at most $N_1N_2^2N_3$.

**Proof, proved.** At the first interior cut take one path through each occupied site. Order the representatives by that site. Give each representative two ranks. Its left rank is the maximum length of an increasing chain ending at that representative whose members are disjoint on the first interval. Its right rank uses the second interval. Disjointness in this order is transitive on each side, since two disjoint paths retain strict order. Two representatives cannot meet on both sides, since otherwise uniqueness between the two meetings forces agreement at the cut. In at least one coordinate the later representative therefore has larger rank, by appending it to a longest chain. There are at most $N_1N_2$ representatives. The next cut has at most $N_2N_3$ occupied sites by the same argument. The two cut sites determine the entire intervening geodesic. $\square$

**Lemma 2, proved.** In the independent vertex model, let $\mathcal P$ consist of all geodesics across the interval staying in a deterministic strip and scoring at least $-U$ on each third, in units of $A$. For a deterministic middle segment $p$ let $E_p$ be the event that $p$ occurs as such a restriction. Let $F_p$ be the event that a path disjoint from $p$ on the middle third stays within prescribed deterministic windows about $p$ at specified cuts and scores at least $-U$ on this third. Then
$$
\mathbb P\big(\bigcup_p(E_p\cap F_p)\big)
\leq \mathbb E[N_1N_2^2N_3]\sup_p\mathbb P(F_p),
\tag{MA2}
$$
where $N_j$ may count all disjoint paths with the corresponding score and strip constraints.

**Proof, proved.** Condition on all weights except the counted vertices off $p$ on the middle third. Lowering an unconditioned weight keeps every witness to $E_p$ optimal, with its score on all three pieces unchanged. The event $F_p$ is increasing and depends only on the unconditioned variables, including when the lower cut of this third is prescribed, since its weight is omitted. The product inequality for one decreasing and one increasing event follows by conditioning successively on coordinates, using the independent-copy covariance formula in §7.3. Thus $\mathbb P(E_p\cap F_p)\leq\mathbb P(E_p)\mathbb P(F_p)$. Sum over $p$ and use Lemma 1. For monotonicity one may require existence of a maximizing path even in a tie. Almost sure uniqueness holds for the count by atomlessness and a finite union over pairs. $\square$

## A quantitative separation bound

**Proposition 2, conditional on (5.4), (6.24), Lemmas 7.4 and 7.5.** Fix $a\geq1$, $B\geq1$. For $r$ sufficiently large let $I\subset [0,4T]$ be a deterministic interval of length at least $Tr^{-a}$, divided into thirds up to integer rounding. There are $P=P(a,B)$ and $c,C>0$ such that, if $T\geq Cr^P$, then with probability at least $1-Ce^{-cr}$ there is no pair as in Lemma 2 with $U=r^a$ and mutual distance at most $Wr^{-P}$ throughout the middle third. The second path need only be defined on the middle third. The first can be optimal among paths confined to the strip, provided all competitors in that strip between the prescribed ends are allowed.

**Proof, conditional on the stated inputs.** Use (6.24) with $L=r^b$ and $b$ fixed so large that $b\eta>2a+3$, where $\eta$ is the positive height exponent in (5.4). The resulting record $H$ satisfies $r^b\leq M:=T/H\leq Cr^{bP_0}$. Take $P$ large enough that $H$ exceeds all fixed thresholds. Each third can be partitioned into $m\geq cMr^{-a}$ intervals of integer lengths $h$ between $H$ and $2H$. They are records with uniformly enlarged parameters by §7.2. By (5.4), uniformly over these lengths,
$$
A_h\asymp A_H,\qquad W/w_h\leq CM,\qquad
r^a A/A_H\leq Cr^a M^{1-\eta}=o(m).
$$

**Counting, conditional on Lemma 7.4.** Each path counted by $N_j$ scores at least $-A_h$ in raw centered units on some short interval, by the last display. Cover the output cut there by $O_B(M)$ intervals of width $w_h$. The proof of Lemma 7.4, paragraph “Paths with a high score on a shorter interval”, gives $\mathbb P(N\geq l)\leq(1-c_0)^l$ for the maximum number $N$ of disjoint paths scoring at least $-A_h$ to one such interval with unrestricted starts. Thus $\|N_j\|_4\leq C_BM^2$ by summing over all intervals and windows. Hölder's inequality gives $\mathbb E[N_1N_2^2N_3]\leq C_B M^8$.

**A second path, conditional on Lemma 7.5.** For fixed $p$ use windows of radius $Wr^{-P}$ at the short cuts on the middle third. Increase $P$ so that this radius is at most $\varepsilon_0 w_h$ for each adjoining length. Drop disjointness to bound $\mathbb P(F_p)$. The clipped maxima $Y_h$ of Lemma 7.5, with a separate variable for each short interval, are independent. Their negative mean and exponential moment in (7.14), together with comparability of $A_h$ and $A_H$, give $\mathbb E\exp(t A_hY_h/A_H)\leq1-c_1$ at one fixed $t>0$. Indeed the linear term is at most $-ct$ and the remainder is at most $Ct^2$. Hence
$$
\mathbb P(F_p)\leq e^{t r^a A/A_H}(1-c_1)^m\leq e^{-c_2m}.
$$
The polynomial $C_BM^8$ in (MA2) is absorbed since $m\geq cr^{b-a}$. The proof works for restricted geodesics since replacing a segment between two meetings stays in the strip. $\square$

**Proof of Result 1, conditional on Proposition 2 and Proposition 7.1.** For fixed $B$ all third scores of such geodesics exceed $-r$ except with probability $Ce^{-cr^\theta}$ by (7.2) on the three thirds. Use Proposition 2 at $a=1$ with $r=\delta^{-1/(2P)}$. If the event is possible, then $\delta W\geq1$ and $W\leq CT$ by (5.4), so $T\geq Cr^P$ for small enough $\delta$. This proves (MA1). For Corollary 7.9, fix a small $\delta$ so the exceptional probability is below half the desired error. On the complementary event every disjoint pair separates by more than $\delta W$ at some layer. By the full lower bound (7.2) and (7.1) on the two complementary pieces, each subpath has score at least $-C_B$ with arbitrarily high simultaneous probability. Inserting this into (7.1) bounds its diameter by $C_B(h/T)^\theta$. Subdivide into a fixed number of equal pieces up to rounding so every diameter is below $\delta/100$. A grid of spacing $\delta/100$ and tubes of radius $\delta/8$ give precisely the required finite list. $\square$

## From two densities to one number

Here is a second replacement that is independent of the path count. Its variance argument specializes the comparison before division in the unified draft at fbcb42f, §“One martingale bound”, (9.M). The common lower bound below is weaker than equality in a coupling. It needs only one real number at each pair of passing reports. The reduction is useful if path modifications in other models only match the total mass of the two experiments.

**Lemma 3, proved.** Consider two independent ordinary experiments with nested reports at levels $0,\dots,J$. Let $\mathbb P_j$ be their laws and $\nu_j$ be finite nonnegative measures on the same spaces. At level $J$ suppose
$$
\nu_j(E)\leq L\mathbb P_j(E)+\epsilon,\qquad L\geq1,
\tag{MA3}
$$
for every observable event $E$. Write $a_j,b_j$ for the ordinary and second densities of a refinement to level $i+l$ relative to a common reference $N_j$ given the parent at level $i$. Thus they integrate to the parent densities $a_j^0,b_j^0$ as in (9.8). At a joint pass, measurable at level $i\leq J-l$, suppose $0<a_j^0\leq C_a s_j$, where $s_j>0$, and for some common number $q$ and fixed $c_*>0$ both experiments satisfy
$$
\int |b_j-d a_j|\,dN_j\geq c_*s_j|q-d|\quad(0\leq d\leq L).
\tag{MA4}
$$
Suppose at least $m$ indices pass except with ordinary product probability $\tau$. Then, with $\Lambda=1+c_*^2/(4C_a^2)$,
$$
\|\nu_1|_0-\nu_2(1)\mathbb P_1|_0\|_{\rm TV}
\leq 2\epsilon+\left[L^2(\tau+\Lambda^{-m/l})+CJL\epsilon\right]^{1/2}.
\tag{MA5}
$$
Here the subscript zero means projection onto the initial report. Total variation tests have absolute value at most one, and $C$ depends only on $c_*/C_a$.

**Proof, proved.** On the last reports retain the common part of $\nu_j$ and $L\mathbb P_j$ by taking the smaller density relative to their sum. By (MA3) the discarded mass is at most $\epsilon$, using the set where the first density exceeds the second. The retained ratios $M_i^j$ at the successive reports are martingales in $[0,L]$. Write $D_i=M_i^1-M_i^2$. Let $e_j$ be the density of the absolutely continuous part of the discarded projection relative to the ordinary parent law. It has expectation at most $\epsilon$ and equals the total loss of refinement density divided by $a_j^0$ almost surely, since the parent is obtained by integration. This includes loss on refinements of zero ordinary density.

On a pass apply (MA4) with $d=M_i^j$. Replace $b_j$ by its retained density at cost $a_j^0e_j$, then divide by $a_j^0$. Addition and the triangle inequality give
$$
(c_*/C_a)|D_i|\leq \sum_{j=1}^2\mathbb E_i|M_{i+l}^j-M_i^j|+e_1+e_2 .
$$
The square of the sum of conditional first moments is at most $2\mathbb E_i(D_{i+l}-D_i)^2$ by conditional independence and centering. Using $(u-v)_+^2\geq u^2-2uv$ gives
$$
\mathbb E_i D_{i+l}^2\geq \Lambda D_i^2-CL(e_1+e_2).
$$
Advance $l$ indices at every pass and one otherwise. In the latter case the ordinary martingale inequality gives nondecrease of the conditional second moment. Divide by $\Lambda$ per pass and iterate. Each visited index is charged at most once, and at least $m/l$ passes are visited off the exceptional event. The right side under the square root in (MA5) therefore bounds $\mathbb E D_0^2$. Independence and Jensen give $\mathbb E|M_0^1-\mathbb E M_0^2|\leq\sqrt{\mathbb E D_0^2}$. Restoring the two discarded masses proves the estimate. $\square$

**Application, conditional on §§9.2, 10.1–10.7 through “Positive probability of an ordinary meeting”.** With the notation there let $s_j=\delta_i=\ell/A_i$. Use the prefix event $\mathcal E$, the suffix event $\mathcal S$, and the scalar threshold $q'$ of (10.5) with density lower bound (10.6). On these events the inner integrands for every option are the same functions of the common prefix and $q'$ in both experiments, by the reference paths of §10.5. The threshold uses only visible data for each descendant as in §10.6. For each refinement, restrict the visible data to these events and thin the law of $q'$ to $c\,dq'$ on $\mathcal I$ by (10.6). For a nonnegative integrand this gives a lower bound, so apply it to the absolute difference in (MA4). After thinning move the absolute value outside the entire integral, including the sum over descendants. Recombine each hidden prefix with its visible part before summing. For each option the set of thresholds satisfying (10.5) has length exactly $\delta_i$ in $\mathcal I$ since $|m^*|\leq2B$. Each meeting or successful source in the parent cell belongs to exactly one descendant. The resulting lower bound is
$$
c\delta_i|B_*-dA_*|,
$$
where $A_*$ is the common prefix probability of $\mathcal E$ and an ordinary reference meeting in the parent, and $B_*$ is the corresponding sum of the masses of successful reference sources with kernel weights $K_F$. The full prefix event of §10.7 gives $A_*\geq p_*>0$. This proves (MA4) with $q=B_*/A_*$ and $c_*$ equal to $cp_*$. For the thinning argument one can equivalently integrate the nonnegative function of the visible prefix and threshold against the dominated Lebesgue measure directly. No measurable choice of the old realizations or common number is used in Lemma 3. The requirement on every hidden filling in §10.3 is retained.

**Rate, conditional on the frequency and age estimates.** Put $P\leq k_j\leq P^2$ as in §11.1. At the first passing fine report, (9.7) and Lemma 10.1(i) give $b/a\leq CT_i^2 A_i\leq P^{6\zeta}$. The disjoint stopping events and the $O(P^{-10})$ displaced mass of no pass give (MA3) on the last principal report with $L=P^{6\zeta}$ and $\epsilon=CP^{-10}$. Lemma 10.1(i),(ii) give $J\geq c_J\log P$, $m=J/2$, $\tau\leq CP^{-\eta_1}$ for large $P$ upon taking failure fraction $1/16$. With $\eta_*=\min(1,\eta_1,c_J\log\Lambda/(2l))$ choose $0<\zeta<\min(\gamma/16,\eta_*/48)$. Then (MA5) is $O(P^{-\eta_*/4})$. This replaces the overlap of the joint laws of two densities in Lemma 10.1(iii) and the coupling in §11.1. Taking the constant test and restoring the age errors in Proposition 4.2 gives $|q_{k_1}-q_{k_2}|\leq CP^{-\eta_*/4}$. Telescoping on $P,P^2,P^4,\ldots$ gives the same rate of convergence to a common $\delta(d)$. The conclusion (11.1) now uses exactly the final reconstruction in Proposition 11.1, with (MA5) testing the initial report directly. Here (5.1) forces $\delta(d)>0$ by contradiction with polynomial decay.


## A uniform density estimate on passing exteriors

For the shortest replacement one can keep §10.4 and apply Result 1. We give a second option which removes the varying radii, the use of Azuma's inequality for descendant reports and Corollary 7.3. It strengthens the conclusion since the length of the observed bin can now be arbitrary for this upper bound. The lower comparison in §10.6 still uses the original narrow bins.

**Result 3, conditional on the one-path and scale estimates in Result 1, (6.6), (6.20), Lemma 7.2 and the old boundary and frequency estimates of §§9.1 and 10.1–10.2.** Keep a fixed, sufficiently large radius $D$ in (9.4), with distance at least ten in moving coordinates from the cell to the lateral faces. Add a test of the box exterior to Lemma 10.1(i). It fails at most a prescribed positive fraction of levels with the same exceptional mass $O(n^{-10})$ in either measure. For every passing exterior which admits the old ordinary continuation bounds in (10.2), for every Borel set $E\subset\mathbb R$,
$$
\mathbb P_c\{\text{ordinary meeting in }c,\ H_F-H_G\in E\}\leq C|E|/A .
\tag{MA6}
$$
Here $\mathbb P_c$ redraws the box independently. The constant depends on the fixed boundary bound, radius, label compact set, record parameters and chosen failure fraction. In particular the upper test of Lemma 10.1(ii) follows on both bands.

**The extra test, conditional on (7.1), (7.2) and the short-interval estimate in §10.1.** In local coordinates $[-2T,2T]$, take every dyadic $r\geq r_0$ with $T\geq C r^{P_*}$, where the fixed exponent $P_*$ may be increased below. On a time interval $J$ ask for these three statements, using the actual exterior and redrawn ordinary interior.

1. Each piece of length $h$ in $J$ starting at $|x|\leq D+4$ has
$$
e\leq Cr^p-c(T/h)^\theta\operatorname{diam}x .
$$
2. Every pair in $J$, in $|x|\leq D+2$ and separated by at least $T$ in time, has a connection of score at least $-Cr^p$.
3. From each start in $|x|\leq D+2$ one can go forward over every subinterval in $J$ beginning there of length at most $Tr^{-p}$ with diameter at most one and score at least $-1$.

There are fixed $p\geq1$, $\theta>0$ for which the extra test requires failure probability at most $Ce^{-cr^\theta}$ on the full time range. At any deterministic split the same bound holds on either half, since all requirements concern subintervals and impose no extra restriction on the paths. The failure on one half depends only on its counted layers.

To check frequency, use the dyadic pieces about a deterministic candidate vertex in §10.1, intersected with the full time range. Put $j=\log_2 T-m$ on a piece of size at most $2^{m+1}$ as there, and $j_+=\max(j,0)$. For each piece apply (7.1) with multiplier $r2^{\theta_0 j_+/2}$, where $\theta_0$ is its exponent. The positive term is bounded by $Cr2^{-\theta_0 j_+/2}\log(2+|x_{\rm start}|)$, and failure has probability at most $C\exp(-c(r2^{j_+})^\sigma)$ for some $\sigma>0$. The sum of these coefficients is $O(r)$. For an entire subpath of length $h$, sum the diameters of its pieces to get $d_1$. The starting logarithms are at most $\log(6+D+d_1)$. Absorb $Cr\log(6+D+d_1)$ into $Cr^2+\tfrac c2(T/h)^{\theta_0}d_1$ to get assertion 1.

On each piece ask also for the one-end estimate of §10.1 at resolution $q=\max(\lceil4\log_2 r\rceil,j-2)$, enlarging its fixed spatial range to $D+5$. Use both orientations. On pieces with $j\leq \lceil4\log_2 r\rceil+2$ ask for (7.2) for both prescribed ends at time distance at least $T2^{-\lceil4\log_2 r\rceil}$, with $R= C_D 2^{\lceil4\log_2 r\rceil}$. These requirements have the same stretched exponential failure bound in $r2^{j_+}$ after decreasing $\sigma$. They use only the piece's counted layers, including when the uniform estimates were obtained using an independent extension. The total cost and drift on the short portions are bounded by $C\sum_{j\geq-4}2^{-\theta_1\max(\lceil4\log_2 r\rceil,j-2)}=o(1)$, using bounded multiplicity of $j$ and the exponent $\theta_1$ from §10.1. For an interval of length at least $T$, reserve a long portion for joining as in §10.1. The total length of short portions is $O(T r^{-4}\log r)$, and each of $O(\log r)$ long portions costs at most a fixed polynomial in $r$. Rounding the maintained moving coordinate costs $O((\log r)/W)$ in total. This proves 2 and 3 for large fixed $p\geq 6$.

For each piece and each $r$ require its failure probability given the exterior to obey the preceding stretched exponential bound with the exponent constant halved. Markov's inequality and summation over dyadic $r\geq r_0$ give unconditional failure probability at most $C\exp(-c(r_0 2^{j_+})^\sigma)$ for this requirement. Summation over pieces proves the claimed conditional test, since the event of failure of the three statements is intrinsic to the cell. For frequency use the independent variables $B_m$ in the last paragraph of §10.1, with failures of these requirements. Indeed $B_m$ is the maximum $1+|j|$ among failed levels for fixed $m$, or zero when none fail. There is at most one level for a given signed $j$. Thus $\sup_m\mathbb E\exp(bB_m)\to1$ as $r_0\to\infty$ for every fixed $b>0$. At most $2\sum_m B_m$ levels fail among $O(\log n)$ groups. Exponential Markov, first choosing $b$ large and then $r_0$ large, allows the polynomial union bound over vertices and marked sources of §10.1. The same argument applies for either band with constants chosen separately.

**Two independent time intervals, conditional on the extra test.** For each dyadic $r$ partition the time range of the cell by the deterministic mesh $h_r=\lfloor T r^{-b}\rfloor$ with a common integer origin. Choose $b>2p+10$ so that $b\theta>p+3$. If the meeting time $u$ is in $[z,z+h_r)$ put $m=z+4h_r$. Use the intervals
$$
I_-=[z+2h_r,z+3h_r],\qquad
I_+=[z+K h_r,z+(K+1)h_r],\qquad K=20\cdot2^b.
$$
Increase $r_0,P_*$ so all intervals are interior and $h_r$ tends to infinity uniformly. At the preceding scale $r/2$, for the same $u$, the cut $m_{\rm old}$ lies between these two intervals. Indeed $3h_{r/2}\leq m_{\rm old}-u\leq4h_{r/2}$ and $h_{r/2}/h_r$ is between $2^b$ and $2^{b+1}$.

$$
\underbrace{u\quad I_-\quad m}_{\text{current left test}}
\qquad m_{\rm old}\qquad I_+\qquad 2T .
$$

Figure 1. The two intervals lie on opposite sides of the current and preceding cuts. Failure at the preceding scale on either half leaves one present interval independent of that failure under fresh sampling.

Apply assertions 1–3 on the two sides of $m$ separately. From the meeting follow assertion 3 to $m$, then assertion 2 to the central station on the top face. By (10.2) its ordinary continuation price is bounded below. Therefore, on either actual optimizing branch, the score from the meeting to its last contact with the closed box is at least $-Cr^p$ by the upper continuation price there. The continuation strictly after the last contact is available unchanged on the old array. This argument allows paths to leave and return. Every subpiece up to that contact with endpoints in $|x|\leq D+2$ has the same lower bound with a larger constant, by subtracting upper bounds on the two complementary pieces. For a piece straddling $m$, assertion 1 as written requires a bound on the position at $m$. In the extra test one may, and we do, retain its version for arbitrary starts with additive term $Cr\log(2+|x_{\rm start}|)$ on the right. This follows from the same summation by $\log(2+|x|+d_1)\leq\log(2+|x|)+\log(2+d_1)$. The negative diameter term of the first piece absorbs this logarithm on the second piece, increasing $Cr^p$ and decreasing $c$. Thus the upper bound on a piece straddling $m$ holds with the same exponent.

If either branch moves one unit from the meeting by $z+(K+1)h_r$, stop at its first such step. This point lies in the closed box, since the step is at most $2/W$ and the lateral margin exceeds ten. Its initial piece has upper bound $Cr^p-c'(T/h_r)^\theta$, contradicting the lower bound. Hence both branches stay inside the fixed inner strip up to that time. In particular each third of each indicated interval has score at least $-Cr^p$ on each path. The paths are vertex-disjoint there by uniqueness.


**Finding a place to use the density, conditional on Proposition 2, (6.6), (6.20) and Lemma 7.2.** In each $I_\pm$ apply Proposition 2 to the strip of radius $D$, taking $a>\max(b,p)+3$ and writing $P$ for its exponent. Both actual paths are optimal among restricted paths since they stay inside on this interval. The test for restricted paths uses only the fresh variables in the strip and fails with probability at most $Ce^{-cr}$. On success, somewhere they are separated by more than $\delta=r^{-P}$ in moving coordinates. Subdivide $I_\pm$ into $\lceil r^d\rceil$ equal pieces up to rounding, with $d$ large enough that $(b+d)\min(\theta,\kappa)>P+p+4$, using $\kappa$ in (6.20). The lower bound on subpieces and assertion 1 force each branch's diameter on a piece below $\delta/100$. There is therefore a piece on which the paths lie within half the radii of disjoint tubes of radius $\delta/8$ centered on a grid of spacing $\delta/100$, both wholly inside the fresh region. The number of choices is a fixed polynomial in $r$.

On each candidate tube attach an independent ordinary array outside it on its counted layers. Ask that the full extended kernel between every two inner half-radius cut sites be attainable in the tube. This additional test fails with probability at most $Ce^{-cr^\sigma}$ for some $\sigma>0$. Indeed, stationary geodesics from the top cut at offsets $\pm3\delta/32$ from the tube center remain on their respective sides between the inner and outer boundaries with that probability of error by (6.6) and $w_h/W\leq C(h/T)^\kappa$ from (6.20), with $h$ the piece length. Rounding errors are absorbed by increasing $P_*$ so $\delta W$ is large. A geodesic leaving would meet a side geodesic twice and contradict uniqueness. As in §7.4, stationary data are used only to estimate this test on the counted layers. The polynomial number of tests is absorbed by the stretched exponential.

For each pair of tubes use the extended kernel of the tube assigned to $F$. Condition on all original data except its fresh counted sites, leaving the independent extension for that tube unexposed as well. Optimize through the other tube for $G$, requiring its path there to stay in the tube. On occupation this gives the true height and is fixed by the conditioning. The analogous maximum for $F$ through inner cut sites, using the full extended kernel between them, gives its true height on occupation and success of the extension test. Before and after prices are fixed by the conditioning. Dropping the success and occupation requirements and applying Lemma 7.2 with $R=Cr^{b+d+1}$ gives probability at most $Cr^{C'}|E|/A$. The condition on $T$ ensures duration at least the fixed number of layers there. Any event depending on the other time half may be kept with its full probability as a factor.

**Summation, conditional on the preceding steps.** For a given time cell $[z,z+h_r)$ let the test at $r$ comprise assertions 1–3 on both sides of $m$ and the separation and extension tests in $I_\pm$. Allow one extra unit on the score bounds in assertions 1–3. Each half still has failure probability $Ce^{-cr^\sigma}$ under the fresh product, for some $\sigma>0$. Increase the fixed $P_*$ after all parameters so that every use of a polynomial lower bound on $T$ holds. The extra exterior test can be set at the end since increasing $P_*$ only removes requirements.

On the event of a meeting use the first successful dyadic $r$ in the cell containing $u$. At $r_0$ the cost just found is enough. At a larger $r$, on failure of either half at $r/2$ use the present interval disjoint from that half. The preceding failure is measurable off the tube variables left unconditioned. Sum over both choices of failed half, the polynomially many time cells at both scales and all tube pairs. The bound for this $r$ is $Cr^{C'}e^{-cr^\sigma}|E|/A$, which is summable. No conditioning on the random meeting time is used. All tests for a fixed time cell are finite or countable path comparisons in the indicated layers, and each extension is sampled separately using independent coordinates. The extra test itself is an integral over the fresh product measure of such measurable indicators.

Let $r_{\max}$ be the largest admissible dyadic value, so $r_{\max}\geq cT^{1/P_*}$. If all tests fail, keep only failure there. Fix a candidate meeting and the first $k$ steps towards $F$, where $k$ is the fixed convolution length of Lemma 7.2. Their $k$ arrival sites are inside the fresh box by the margins, and earlier than both probe intervals. Conditional on all data off those sites, the best score through this prescribed segment equals their sum plus a fixed quantity. The best path to $G$ avoiding them has fixed score and attains the true height on the specified meeting event. Thus the probability of the difference lying in $E$ with the event imposed is at most $C|E|$ by the $k$-fold convolution bound. One may retain a further factor $Ce^{-cr_{\max}^\sigma}$. Indeed, redraw the $k$ sites by independent copies. The separation and extension tests are unchanged. Failure of the relaxed assertions on the original array implies failure of the unrelaxed ones on the redraw, since no path score changes by more than $k/A<1$ and diameters are unchanged. This failure is now independent of the original $k$ weights. Here $A\to\infty$ follows from (6.20) with smaller height one. Summing over $O(TW2^k)$ choices costs at most $C|E|/A$ because $A,W\leq CT$. This proves (MA6). $\square$

## Dependencies and conclusion

**Conditional route to Theorem 1.1.** The shorter route keeps §§3–6, §7 through Lemma 7.5, §8, §9 and §10 through the positive meeting calculation of §10.7, using Result 1 for Corollary 7.9 and Lemma 3 in place of the coupling. It uses no assertion for two approximate optimizers. Result 3 is an optional stronger replacement of §10.4, allowing a fixed box radius. With that option Corollary 7.3 is unnecessary as well. Neither replacement proves the density lower bound of Lemma 7.2, the route construction in Proposition 8.2, the annular estimates in Lemma 9.1, or the comparison valid for every inner filling in §§10.3, 10.5 and 10.6. They remain unverified inputs. The path count uses the local score deficit (7.14) and the uniform count in Lemma 7.4. The argument gives no deficit for a general corridor graph or an arbitrary maximum of affine functions.

Conditional on those inputs and the remaining arguments of §§11.2–14, the directed conclusion is exactly the released Theorem 1.1. Under (B), (4.7) and (11.1) yield $D(d)=d^2+2\delta(d)>d^2$ and $\operatorname{Var}B(0,(m,-m))/m=D(d)+O(m^{-\rho})$ locally uniformly, with $0<\rho<1/4$ decreased if needed. Proposition 11.2 supplies the quantitative expected maximum comparison with arbitrary offsets, and Proposition 12.1 gives locally Hölder $f''$ with $-f''$ bounded below by a positive constant on each compact interior interval. Proposition 4.1 supplies the common event for all endpoint pairs and all sequences in each fixed interior direction. For each $v\in(0,1)$ put $d=f'(v)$, $\lambda=-f''(v)$, $\beta=(2D/\lambda^2)^{1/3}$ and $\alpha=(D^2/(2\lambda))^{1/3}$. Theorems 13.1 and 14.1 apply to the arrival field with the exact sheared coordinates, centering, zero extension and four-index multilinear interpolation of (1.2). Their conclusion is convergence locally uniformly in distribution on $s<t$ to $\mathcal L(x,s;y,t)$, including the GUE Tracy–Widom limit at the diagonal for $(L_{0,2n}(0,n)-2nf(1/2))/(\alpha(2n)^{1/3})$. The reference facts are those labeled DOV22, DV26 and DZ25 in Lean/LPP/Paper.lean at fbcb42f. This reduction does not verify that formalization or its external inputs.

