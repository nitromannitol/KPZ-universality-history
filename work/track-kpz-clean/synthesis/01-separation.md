# Counting the middle segments of optimizing paths

Use the arrival convention under Condition B of the released LPP paper. For large $T$ write $W=w_T$, $A=A_T$, $x=(i-c_*-vt)/W$ and $e$ for the centered score divided by $A$, with arbitrary spatial center $c_*$. A cut means a fixed layer. An interval $[s,t]$ counts arrivals on $(s,t]$. All constants are uniform on fixed compact intervals of labels.

**Conditional result.** Given [the estimates at every height](01-scales.md), Proposition 7.1, Lemma 7.4(ii) and Lemma 7.5 of the released text, for every $B\geq1$ and $\varepsilon>0$ there is a $\delta>0$ such that for all large $T$ with probability at least $1-\varepsilon$, every pair of disjoint geodesics across $[0,T]$ staying in $|x|\leq B$ separates by at least $\delta W$ stations at some layer. This gives Corollary 7.9 for the use in §10.4.

Fix a particular middle segment. The event that some geodesic uses it is decreasing in the other weights on its layers. A second disjoint path of high score gives an increasing event in just those weights. Planarity bounds the expected number of segments over which we must sum.

## A deterministic count and an inequality for product measures

**Lemma 1, proved.** In a finite planar directed strip with unique geodesics, take an interval with three consecutive subintervals of positive integer lengths. Let $\mathcal P$ be a collection of geodesics across the interval. Suppose on subinterval $j$ at most $N_j$ restrictions of members of $\mathcal P$ can be pairwise vertex-disjoint. Then the number of distinct restrictions to the middle subinterval is at most $N_1N_2^2N_3$.

**Proof, proved.** At the first interior cut take one path through each occupied site. Order the representatives by that site. Give each representative two ranks. Its left rank is the maximum length of an increasing chain ending at that representative whose members are disjoint on the first interval. Its right rank uses the second interval. Disjointness in this order is transitive on each side, since two disjoint paths retain strict order. Two representatives cannot meet on both sides, since otherwise uniqueness between the two meetings forces agreement at the cut. In at least one coordinate the later representative therefore has larger rank, by appending it to a longest chain. There are at most $N_1N_2$ representatives. The next cut has at most $N_2N_3$ occupied sites by the same argument. The two cut sites determine the entire intervening geodesic. $\square$

**Lemma 2, proved.** In the independent vertex model, let $\mathcal P$ consist of all geodesics across the interval staying in a deterministic strip and scoring at least $-U$ on each third, in units of $A$. For a deterministic middle segment $p$ let $E_p$ be the event that $p$ occurs as such a restriction. Let $F_p$ be the event that a path disjoint from $p$ on the middle third stays within prescribed deterministic windows about $p$ at specified cuts and scores at least $-U$ on this third. Then
$$
\mathbb P\big(\bigcup_p(E_p\cap F_p)\big)
\leq \mathbb E[N_1N_2^2N_3]\sup_p\mathbb P(F_p),
\tag{MA2}
$$
where $N_j$ may count all vertex-disjoint geodesics between the corresponding cuts with endpoints in the strip.

**Proof, proved.** Condition on all weights except the counted vertices off $p$ on the middle third. Lowering an unconditioned weight keeps every witness to $E_p$ optimal, with its score on all three pieces unchanged. The event $F_p$ is increasing and depends only on the unconditioned variables, including when the lower cut of this third is prescribed, since its weight is omitted. The product inequality for one decreasing and one increasing event follows by conditioning successively on coordinates, using the independent-copy covariance formula in §7.3. Thus $\mathbb P(E_p\cap F_p)\leq\mathbb P(E_p)\mathbb P(F_p)$. Sum over $p$ and use Lemma 1. For monotonicity one may require existence of a maximizing path even in a tie. Almost sure uniqueness holds for the count by atomlessness and a finite union over pairs. $\square$

## Separation at a fixed accuracy

**Proved under the stated inputs.** Split into thirds up to rounding. By (7.2) with fixed windows choose $U$ such that, with failure probability below $\varepsilon/2$, every geodesic as above has score at least $-U$ on every third in $A$ units. Each restriction is itself an exact geodesic. By (S1) each third has scales comparable to those of the full interval. Lemma 7.4(ii) therefore bounds all three fourth moments $\mathbb E N_j^4$ by $C_B$. The prefactor in (MA2) is at most $C_B$ by Hölder's inequality.

Split the middle third into $m$ almost equal subintervals, with $m$ fixed large before taking $T$ large. Let $h$ denote the shortest length. For each segment $p$ prescribe windows of radius $\delta W$ centered on $p$ at these cuts. Choose $\delta$ small depending on $m$ so their radii satisfy Lemma 7.5 at each length. For an upper bound on $\mathbb P(F_p)$, now drop disjointness. The clipped maxima $Y_i$ of (7.14) on the subintervals are independent, each in units $A_{h_i}$ at its length $h_i$. Their means are at most $-c$ and their exponential moments at a fixed positive argument are uniformly bounded, including the bounded negative parts. Since $A_{h_i}/A_h\asymp1$, Taylor's formula gives $\mathbb E\exp(tA_{h_i}Y_i/A_h)\leq 1-c't$ for one small fixed $t>0$. Thus
$$
 \mathbb P(F_p)\leq \exp(tUA/A_h)(1-c't)^m\leq\exp(CtU\sqrt m-c'tm),
$$
where $A/A_h\leq C\sqrt m$ follows from (S2). Take $m$ large enough to make the last expression below $\varepsilon/(2C_B)$. This proves separation by (MA2).

On the same bounded region, (7.2) for the endpoints of the whole paths bounds their scores below with arbitrarily high probability. Subtracting the upper bounds (7.1) for complementary pieces bounds the score of every subpath below. Then (7.1) bounds the diameter of each subpath by a constant times its relative duration to a positive power. With arbitrarily high probability we may use one deterministic constant for all these paths. Subdivide finely enough that every diameter is below $\delta/100$. A grid of spacing $\delta/100$ and tubes of radius $\delta/8$ on these intervals yield Corollary 7.9, decreasing $\delta$ to at most one if necessary. This argument applies to exact geodesics.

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

**Application, conditional on §§9.2, 10.1–10.7 through “Identifying both refined densities”.** Use the same slope, band parameter and scale sequence for both experiments, allowing different separations in the same band. With the notation there let $s_j=\delta_i=\ell/A_i$. Use the prefix event $\mathcal E$, the suffix event $\mathcal S$, and the scalar threshold $q'$ of (10.5) with density lower bound (10.6). On these events the inner integrands for every option are the same functions of the common prefix and $q'$ in both experiments, by the reference paths of §10.5. The threshold uses only visible data for each descendant as in §10.6. Apply the formula for the two refined densities after integrating the hidden variables, with the bin still scaled in parent units. For each refinement, restrict the visible data to these events and thin the law of $q'$ to $c\,dq'$ on $\mathcal I$ by (10.6). For a nonnegative integrand this gives a lower bound, so apply it to the absolute difference in (MA4). After thinning move the absolute value outside the entire integral, including the sum over descendants. Recombine each hidden prefix with its visible part before summing. For each option the set of thresholds satisfying (10.5) has length exactly $\delta_i$ in $\mathcal I$ since $|m^*|\leq2B$. Each meeting or successful source in the parent cell belongs to exactly one descendant. The resulting lower bound is
$$
c\delta_i|B_*-dA_*|,
$$
where $A_*$ is the common prefix probability of $\mathcal E$ and an ordinary reference meeting in the parent, and $B_*$ is the corresponding sum of the masses of successful reference sources with kernel weights $K_F$. The full prefix event of §10.7 gives $A_*\geq p_*>0$. This proves (MA4) with $q=B_*/A_*$ and $c_*$ equal to $cp_*$. For the thinning argument one can equivalently integrate the nonnegative function of the visible prefix and threshold against the dominated Lebesgue measure directly. No measurable choice of the old realizations or common number is used in Lemma 3. The requirement on every hidden filling in §10.3 is retained.

**Rate, conditional on the frequency and age estimates.** Put $P\leq k_j\leq P^2$ as in §11.1. At the first passing fine report, (9.7) and Lemma 10.1(i) give $b/a\leq CT_i^2 A_i\leq P^{6\zeta}$. The disjoint stopping events and the $O(P^{-10})$ displaced mass of no pass give (MA3) on the last principal report with $L=P^{6\zeta}$ and $\epsilon=CP^{-10}$. Lemma 10.1(i),(ii) give $J\geq c_J\log P$, $m=J/2$, $\tau\leq CP^{-\eta_1}$ for large $P$ upon taking failure fraction $1/16$. With $\eta_*=\min(1,\eta_1,c_J\log\Lambda/(2l))$ choose $0<\zeta<\min(\gamma/16,\eta_*/48)$. Then (MA5) is $O(P^{-\eta_*/4})$. This replaces the overlap of the joint laws of two densities in Lemma 10.1(iii) and the coupling in §11.1. Taking the constant test and restoring the age errors in Proposition 4.2 gives $|q_{k_1}-q_{k_2}|\leq CP^{-\eta_*/4}$. Telescoping on $P,P^2,P^4,\ldots$ gives the same rate of convergence to a common $\delta(d)$. The conclusion (11.1) now uses exactly the final reconstruction in Proposition 11.1, with (MA5) testing the initial report directly. Here (5.1) forces $\delta(d)>0$ by contradiction with polynomial decay.
