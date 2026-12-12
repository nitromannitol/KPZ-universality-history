# A fixed number of levels in the comparison of two order indicators

All references by section, proposition or equation number without a letter are to [Brownian fluctuations of Busemann increments for sums of two exponentials](../60-brownian/brownian.pdf) in [the checked version](../60-brownian/whole-proof-check.md). We retain the definitions, including the time and space grids, the exact clock regions, the convention on paths at an opportunity, and the flag on a history. We work at one fixed $p>m_0$, with rates in the order $a,b$, where $0<a<b/2$. Constants may depend on this choice.

**Theorem A.** In Proposition 18.1 we can take $l=l_0$ a fixed positive integer, the bound in (18.12) equal to $C n^{-\alpha}$ for some $\alpha>0$, and the bound in (18.15) equal to zero. Consequently there are $C<\infty$ and $\alpha'>0$ such that, uniformly for $n\le k_1,k_2\le n^2$,
$$
 \operatorname{Var}(M^1_0)+\operatorname{Var}(M^2_0)+|q_{k_1}-q_{k_2}|^2
       \le C n^{-\alpha'} .\tag{A1}
$$
In particular $|q_k-\delta|\le C k^{-\alpha'/2}$ with $\delta$ from Theorem 1.1 and Section 9. The supremum in (9.4) is $O(n^{-\min(1/4,\alpha'/2)})$ for each fixed choice of the displayed parameters there.

The proof changes two estimates in the comparison. First a visible condition gives control of the positions of the actual two disjoint paths in (19.13), uniformly over all remaining words with the observed success. Second, in the construction of Section 23 we allow arbitrary common changes in a fixed central part of the shared word. The input and output costs of visiting this part are controlled with a margin. A common scalar accounting for the cost inside it drops out of every relative height calculation.

## 1. Geometry and regular words

Use the same $L_0,\epsilon_x,\epsilon_t$ and meeting constants as in Section 25. For a level-$i$ cell $c$, use $T=t_i$, $w=w_i$, $h=\epsilon_t T$, local times $s=u-u_c$ and the moving position $x=x(u,j)$ in (20.1). The full clock box is $|s|\le2T$, $|x|\le D$. Use $I=[-h,h]$. Put
$$
 H^-=\{|s|\le3h/4,\ |x|\le1\},\qquad
 H^+=\{|s|\le7h/8,\ |x|\le A\},\tag{A2}
$$
where $A>10$ is a fixed large constant and later $D>A+10$. For every sufficiently large **fixed** integer $l_0$ after these choices, all boxes of descendants at level $i+l_0$ are strictly inside $H^-$, uniformly in $0\le i\le K-l_0$ at large $n$. Indeed their centers are within $h/2$ in time and within $\epsilon_x/2+o(1)$ in moving position by (18.6). Their time half-lengths are $2^{1-L_0 l_0}T$ and their spatial half-widths are at most $C D2^{-\eta L_0l_0}$ in the units of $x$.

At the two time faces of $H^+$ allow all sites with $|x|\le A+1$ as contact points. At the lateral faces throughout the time range allow all sites with $|x-A|\le1$ or $|x+A|\le1$. An entry point is on the bottom or sides with these allowances, and an exit point on the top or sides. Include either compatible side of a test at the time in question. In particular a path crossing the larger box from outside has qualifying first and last contacts. One can cut just before and just after entering and leaving steps as in Section 20. The enlarged ranges contain the additional two stations for large $n$. An opportunity in the smaller box cannot affect these contact steps. This convention also works for voluntary walks, by splitting them at a vertex. Paths whose endpoints are outside $H^+$ and which never meet it see no change under replacement in $H^-$. These facts hold for any word on the full line, on the full probability event of locally finite clocks without simultaneous points or points at the deterministic cuts.

We recall the two parts of the test $\mathcal K(C)$ of Section 20. For every subpath in the time interval,
$$
 e(\pi)\ge c_*d(\pi)-C-\gamma|x_0(\pi)| ,\tag{A3}
$$
and every pair of sites with $|x|\le B$ separated in forward time by at least $\rho_0 T$ has an extended connection of charge $e\le C$. Here $e$ is the charge divided by $\sqrt w$, $d$ is the diameter in $x$ and the coefficient $c_*>0$ is fixed as there. Use $0<\rho_0<\epsilon_t/32$ and $0<\gamma<\min(1,c_*)/100$. The following variation of Proposition 20.1 will be used several times.

**Observation.** All its conclusions hold with $x$ in the test replaced by $x-z_c$ where $z_c$ is the position of a line of speed $v$ whose station at $u_c$ is translated by a deterministic integer depending on the cell. The constant in the test is independent of the translation. The clocks replaced for the fresh conditional probability are still those of the original box.

Indeed on each deterministic sequence in the proof there, use the translated line for the grids and the lower comparisons on each enlarged time interval. The probabilities of the tests for the original clocks are unchanged by translation, as are those after averaging the fresh completion over the original exterior. The exterior test still uses just the corresponding enlarged time intervals. Independence in residue classes for that sequence, the sums of the bounds and (19.1) are unchanged. This proves the observation. Restricting any one of these tests to a deterministic subinterval preserves its two conclusions on that subinterval.

We will use the following joint requirements on a word in $I$.
1. Require the translated tests with $B=3$ on the two lines through the stations nearest $x=A,-A$ at time $s=0$. Use a fixed constant $C_0$ independent of $A$ by the observation. Choose $A$ so large that
$$
 3+(2C_0+3)/c_*< A/2 .
$$
2. Require the original test at $B=A+3$ with fixed constant $C_A$, which can be chosen after $A$. When indicated we impose this test on $[-2T,2T]$ instead.

All these constants can meet both a prescribed loss fraction of levels in Proposition 20.1 and an arbitrarily small fixed conditional failure probability. We choose them before $D$. Each use may take a larger constant than needed for another condition with the same $B,\gamma,\rho_0$. In particular the two choices for $C_0$ are combined before fixing $A$.

The following connections in such a word avoid $H^-$ even if its clocks are replaced.

* From any site with $|x|\le2$ at $-h$ one can reach any entry point with charge at most $C_A+C_0$. For a bottom point use the original test directly. For a side point first go to the departure nearest the corresponding side at $-15h/16$, then use the translated test for the rest. The latter connection has diameter at most $(2C_0+3)/c_*$ in the translated coordinate by (A3). Hence it stays outside $H^-$, including in its walks. All the subintervals used for connections have lengths at least $h/16$. The target may be at an update, with the required side specified.
* From any exit point one can reach any site with $|x|\le2$ at $h$ with the same bound. Use the original test for a top point and the departure nearest that side at $15h/16$ for a side point, using the translated comparison up to this intermediate cut. The first part from a side point starts within two units of the translated line and satisfies the same diameter estimate. The original test applies on the remaining interval, after the end of $H^-$. For both directions the direct time-face connections and the outer parts of the side connections lie outside $H^-$ in time.

Here and throughout, when we argue by existence of a word satisfying the tests and agreeing on the exterior of $H^-$, both conclusions hold for the actual word outside that smaller rectangle. A subpath avoiding $H^-$ also satisfies (A3) from the agreeing word. No bounds on costs inside $H^-$ are included in these assertions.


## 2. Bounding the success probability at a fixed lag

For each fixed small $\epsilon>0$ we prove that, with all parameters suitably chosen,
$$
 \mathbb P\big\{\#\{0\le i\le K-l_0:p_i>C/\sqrt{w_i}\}>\epsilon K\big\}
 \le C n^{-\alpha} \tag{A4}
$$
for some $\alpha>0$, with $p_i$ as in (19.12). All sufficiently large fixed $D$ and then all sufficiently large fixed $l_0$ are allowed. The horizon for the original two terminals is time zero. We will only use the bounds (19.4)–(19.5) on the original sample, without their measurability conclusion. The omitted $O(\log\log n)$ indices in those bounds are $o(K)$.

### 2.1. Control on a larger box

By (7.8) and the choice of $L_0$ we have
$$
 4\le w_{r-1}/w_r\le U
$$
for a fixed $U<\infty$ in the level indexing, $1\le r\le K$. Take $D$ sufficiently large, with its full choice specified below. For each $i$ take the largest $j<i$ with $w_j\ge D w_i$. When no such $j$ exists discard $i$, at a cost of $O_D(1)$ indices. Then
$$
 D w_i\le w_j< U D w_i .
$$
At most $2+\lceil\log_4 U\rceil$ indices $i$ have the same $j$, since their widths are within factor $U$ of one another.

At level $j$ require the conclusions (19.5) and (18.5) on the original realization. With the loss fraction divided by the preceding multiplicity, we may do so at all but a prescribed small fraction of the $i$'s except with probability $O(n^{-1})$. Require also the first conclusion of Proposition 20.1 at level $j$ with a fixed spatial radius large enough for those three path pieces and for the region $|x_j|\le 5$, using a duration fraction less than one. Here $x_j$ refers to (20.1) about the level-$j$ cell. This again has the same count bound. All constants in these requirements are independent of $D$.

Use the proof of Proposition 20.2 at level $j$ on $|x_j|\le 4$ and $|u-u_{c_j}|\le 2t_j$. Use the old path at time $u_{c_j}-4t_j$ to pin the centered potential, and those at $u_{c_j}+4t_j$ for the continuation bounds. These cuts exist and are on the common path and the two separate paths respectively by (18.5), the closeness to the recorded time, and $t_0\le n^{1/8}$. The connections have length at least $2t_j$ and fit the required radius. The same inequalities preceding (20.12) give a bound on $R_F,R_G$ in those units by a constant independent of $D$. The entire level-$i$ box, enlarged by two stations, is inside this region by nesting of the cells, (18.6), the time ratio and $D w_i\le w_j$. Hence with the same pin the original word, viewed as a witness at level $i$, has
$$
 |R_F(p')|+|R_G(p')|\le C_*'\sqrt D\tag{A5}
$$
on that enlarged box, now in the units (20.9) at level $i$. Indeed $\sqrt{w_j/w_i}\le\sqrt{U D}$. The constant $C_*'$ is independent of $D$. No variables from this larger box have to be revealed to use the estimate.

### 2.2. After arbitrary changes in the smaller box

In addition to (A5), require that the original word satisfy the tests in Section 1 above, using the original-line test on $[-2T,2T]$. This has an arbitrarily small fixed loss fraction except with probability $O(n^{-1})$. Consider any new completion at the same level-$(i+l_0)$ history, so it agrees on the exterior of the descendant box, has first backward meeting in the recorded descendant and has the recorded adjusted height $z$. Changes are inside $H^-$. Fix either selected path going forward from the meeting to its terminal $Y$. Its sites at the meeting are strictly inside $H^+$ since the cell itself is inside there with a margin. Let $p'$ be its last contact with $H^+$ and $p''$ its last contact with the level-$i$ box. After $p'$ the path avoids the changed region. Use the same conventions on contacts as in Section 1.

From $p'$ there is a connection to the central departure nearest $x=0$ at $h$, avoiding $H^-$, and then one to the central departure $q_+$ at time $2T$, of combined charge at most $2C_A+C_0$. Continue by the old exterior minimum. Comparison with this candidate is legitimate for the suffix alone, since the selected path is calibrated on every portion. Its portion from $p'$ to $p''$ is available in the old word. So is its continuation after $p''$. By (20.9), cancellation of the centering, and (A5),
$$
 \begin{aligned}
 e(\pi|_{[p',p'']})+R_Y(p'')&\le 2C_A+C_0+R_Y(q_+),\\
 c_*d(\pi|_{[p',p'']})&\le 3C_A+C_0+\gamma(A+1)+2C_*'\sqrt D .
 \end{aligned}\tag{A6}
$$
For the second line use (A3) on the old word. Even a portion that crosses a lateral face of the level-$i$ box and returns is tested by (A3), which imposes no endpoint restrictions.

Thus the whole portion is in $|x|\le C_2\sqrt D$, with $C_2$ independent of $D$. Choose $D$ so large that this is strictly inside the lateral faces with a margin greater than two. It follows that $p''$ is at the top. In particular on $[T,3T/2]$ the two paths stay in that bounded window. On the scale of the interval of duration $T/2$, $w(T/2;p)$ is comparable to $w_i$. By increasing $D$ further we can apply Corollary 17.3 with a fixed bound $B\le C_3\sqrt D$ large enough for the window, including any rounding, such that the enlarged window for the list is inside the fresh box. The critical inequality is $C_3\sqrt D+2=o(D)$ as $D$ increases, with constants chosen before fixing it. The paths are disjoint on this interval, because their first meeting going backwards is earlier. They each minimize the extended cost for their endpoints.

Require the word success of Corollary 17.3 on this interval. Its loss count is controlled by (19.1)–(19.2) exactly as at (19.13), choosing the required product error sufficiently small after $D$. This is a test outside $H^-$. On it the two paths for **every** completion as above occupy a listed pair of disjoint tubes with half-radius margins.

### 2.3. The observable test and its count

Take the event of all the preceding requirements on the actual realization, including the ordinary flag, also discarding the indices omitted above. For a given $i$ let $\mathcal D_i$ be the event that the conditional probability of this event given $\mathcal H_{i+l_0}$ is positive. Then $\mathcal D_i$ contains the event up to a null set. It may be taken empty on the exceptional flag. With arbitrarily small $\epsilon_0>0$ the preceding count bounds, using appropriate smaller loss fractions and $n$ sufficiently large, give
$$
 \mathbb P\{\#\{i:\mathcal D_i^c\}>\epsilon_0 K\}\le C n^{-1} . \tag{A7}
$$
For almost every passing observation at level $i+l_0$, a qualifying old completion exists by positivity. It has the same exterior, including the clocks from the observed initial state outside the smaller box. Section 2.2 applies with this completion to almost every actual draw given the observation. This is the reason the larger-scale tests need no further measurability at the fixed lag.

Condition now on $\mathcal H_i$. As in (19.15), under its success law $\mathcal D_i$ implies occupation of some pair from the deterministic list at the recorded cell. Under the fresh product law before selection, fix a pair and condition outside the two tubes. The initial heights and the suffix costs at the cuts of this pair are known. For paths occupying it with the prescribed margins, the terminal heights equal the two respective restricted integer minima. Holding the right tube fixed reduces the two possible differences $z,z+1$ to two proposed integers in the left tube, each with interior attainment. Apply (15.9) there and sum over the bounded list. This gives
$$
 p_i\,\mathbb P(\mathcal D_i\mid\mathcal H_i)\le C/\sqrt{w_i}
$$
on the ordinary flag. The preceding inequality does not condition on either the path test or the terminal heights when applying (15.9).

In each residue class modulo the fixed $l_0$, the variables $\mathbf 1_{\mathcal D_i^c}-\mathbb P(\mathcal D_i^c\mid\mathcal H_i)$ are martingale differences bounded by one in absolute value. Use (19.16) at this fixed lag. For $\epsilon_0$ and the deviation fraction each at most $\epsilon/8$, (A7) gives $\sum_i\mathbb P(\mathcal D_i^c\mid\mathcal H_i)\le\epsilon K/4$ except with probability $C n^{-1}+2l_0\exp(-cK/l_0)$. Thus apart from at most $\epsilon K$ indices, conditional success of $\mathcal D_i$ is at least $1/2$. This proves (A4) for some $\alpha>0$ since $K\asymp\log n$.


## 3. The middle interval in the comparison measure

We prove the deterministic replacement needed for the common prefix. Fix two level-$i$ histories in the comparison and identify their clock boxes by translation. Share the clocks through $s_1$ as in Section 23. In $I$ require just the following on data **outside** $H^-$.

* In each experiment there is a completion inside $H^-$ for which the regularity requirements of Section 1 hold on $I$. Such a completion may be different in the two experiments. In particular (A3) for the original line with $C_A$ holds on subpaths avoiding $H^-$.
* In one auxiliary full word agreeing on the shared region outside $H^-$ in $I$, require two calibrated stationary raw paths with the following controls.

Choose a fixed $R>A+10$ so large that a full product word on $I$ with an independent stationary input has with probability at least $1-\delta_0$ two selected paths entirely in the bands
$$
 -2R\le x\le -R,\qquad R\le x\le 2R .
$$
Use the two terminal departures nearest the lines through $\pm3R/2$ in the units of $x$. This follows from (11.7) at duration $2h$ by translation and comparability of widths. Require also that the **absolute charges of every portion** of either path be at most a fixed $L_*$ in the units of $e$. This follows on increasing $L_*$ with total failure at most $2\delta_0$ by (11.2), calibration, and the same comparability. These are tests in an auxiliary full word agreeing on the shared part outside $H^-$, with both exterior portions, the hidden portion and the stationary input supplied independently of those shared clocks. Here $\delta_0$ is an arbitrarily small fixed error. The parameters $R,L_*$ are fixed before taking $D$.

These requirements can be imposed using positive conditional probabilities as detailed in Section 4. We now allow an arbitrary **common** actual fill in $H^-$, with the usual full measure qualifications on the words. The two outside completions beyond the shared region are the actual exteriors of the histories.

### 3.1. Confinement between the two paths

In either actual word, take an extended path in $I$ with endpoints in $|x|\le A+1$. It can be kept between the two auxiliary paths at no extra cost. Consider a portion that leaves one bounding path on the outward side and returns, cut at the two meetings. This portion stays outside $H^-$. If it stays inside $|x|\le D$, it and the bounding segment are available in the auxiliary word, where the latter minimizes the extended cost between the two meetings. If the portion travels outside $|x|\le D$, use (A3) from the corresponding individual completion. Its charge is at least
$$
 c_*(D-2R)-C_A-2\gamma R>L_*
$$
by fixing $D$ sufficiently large. Again the bounding segment costs at most the charge of the portion. This gives the replacements as in (11.8). At a crossing with a voluntary walk, perform its steps in order. All paths between two fixed endpoints stay in a finite station range, so the replacements take only finitely many steps.

For a vector-minimizing raw path with the same endpoint constraints, leaving either bounding path is impossible. In the case of a portion traveling outside $|x|\le D$ the comparison is strict at the integer component by the common endpoint centering. For an excursion inside $|x|\le D$, the portion is a different raw path between the meetings. It has strictly greater vector cost in the auxiliary word by uniqueness and minimality of the bounding segment. These two paths see only unchanged opportunities, so deleting or adding the components zero for both leaves the strict comparison unchanged. Replacing that portion would contradict raw vector minimality in the actual word. At a nearest-neighbor substitution order can change only through a meeting, allowing either side of the opportunity in the cuts.

### 3.2. The common scalar

In $I$ let $\beta$ be the minimum of zero and the infimum of the charges $e$ of extended paths inside the shared region $|x|\le D$ from an entry point to an exit point of $H^+$, with these two times in forward order. Use the allowances of Section 1 and include empty paths at a side point. This is finite since even the charge on any single path portion is bounded below by $-2rh/\sqrt w$ by (10.2). It is common to both experiments for a common fill. We use $\beta$ only in deterministic inequalities. No observation of it is needed.

For every $|x|\le2$ pair of endpoints at $-h,h$ there is a connection across $I$ of charge at most
$$
 \beta+1+2(C_A+C_0). \tag{A8}
$$
Use a restricted excursion approximating the infimum to within one, including the empty choice at $\beta=0$, and connect to its two ends by Section 1. Thus even if the inner changes make all costs through the center very high there is a bypass.

Conversely for a portion $\pi$ in $I$ with both endpoints outside $H^+$, having initial and final positions $x_0,x_1$,
$$
 e(\pi)\ge \beta+c_*|x_1-x_0|-C_4-\gamma|x_0|,\qquad
 C_4=2C_A+(2c_*+\gamma)(A+1)+1 .\tag{A9}
$$
If the path avoids $H^+$, use (A3) and $\beta\le0$. Otherwise take the part from first to last contact with $H^+$. By the confinement just proved, its charge is at least $\beta$, even if it traveled outside the shared region. The two remaining parts avoid $H^-$. Use (A3) on each of them. Their diameters sum to at least $|x_1-x_0|-2(A+1)$ and the second starts within $A+1$ of zero. This proves (A9). Empty portions obey the same lower bound with zero displacement. In particular the lower bound does not have to control the diameter of an arbitrary excursion through changed clocks.

## 4. Exact comparison

### 4.1. Deterministic use of the common scalar

Retain the layout of Sections 23–24. Choose $b_\circ\le\min(1,c_*/2)$ and $0<\gamma_0<b_\circ/40$ before choosing the regularity tests, using $\gamma\le\gamma_0$. Require the hypotheses in Section 23 outside $I$, with a witness as there. In $I$ use the conditions in Section 3 here, and take
$$
 B_{\rm reg}\ge \max(C_A,C_4,1+2(C_A+C_0),2).
$$
With
$$
 \bar P=P_*+\beta
$$
the following precise changes to the conclusions of Section 23 suffice.
1. Keep the assertion about $J_0$ as it stands, and keep all path, endpoint and common ancestor assertions about $J_L\cup J_R$ with no change.
2. In (23.4) use $\bar P$ in place of $P_*$. In (23.5) use $\bar P$ also, with the diameter replaced by the absolute difference of the moving coordinates at the endpoints of the prefix portion. In particular (23.9)–(23.10) are unchanged.

Here is the verification of these changes. In the proof of (23.6), for every portion on $I$ that occurs, the endpoints are outside $H^+$. Indeed such a cut is either an endpoint of $I$ or a lateral contact with the large box, far outside $H^+$. The intermediate terminals $J_0,J_L,J_R$ and the cut $s_1$ are all outside $I$ in time. Thus (A9) applies. On all pieces use endpoint displacement in place of diameter in the lower bounds. Inequality (20.3) is still valid for these replacements when the initial position is bounded, since successive starting positions vary by just the signed endpoint displacements. The sum of absolute displacements bounds the absolute displacement between the two ends. For a comparison making the middle interval available, include $\beta$ in the sum of the used prices, even when the path portion misses $I$, since $\beta\le0$. The constant $B_2$ in (23.6) is sufficient with the chosen $B_{\rm reg}$. This proves the stated version of (23.5).

For $J_0$ the argument precedes $I$ and uses just the original bounds. At $J_L,J_R$ the upper comparison (23.7) uses (A8) on $I$, so it holds with $\bar P$. A missing pulse still costs at least $\bar P+F_0-1-B_2-B_0$, and use of the wrong last side still gives a strict contradiction by the last rank comparison. Thus the selected paths use all three pulses and the correct side. They obey the modified (23.4). On the middle interval the selected endpoints are in $|x|\le2$, so the **raw** confinement of Section 3.1 puts their portions inside the shared clocks. Elsewhere the original diameter bounds still apply on every ordinary piece, proving confinement exactly as before. The proof of Corollary 23.2 now applies, since the change to the height estimate is common to all sites and both histories and the actual shared raw word on $I$ is the same. In particular all comparisons and the meeting test at each descendant agree. The within-window lists are still computed from the last restricted rank rectangles only.

In Proposition 24.1 change $P_*$ to $\bar P$ in (24.2)–(24.3) and use the absolute endpoint displacement of the prefix piece when applying (20.3) in the lower bound. The path starts within $D+1$ as before. The suffix uses its original lower bounds, and the sum of the position coefficients is still below the smallest retained displacement coefficient. The upper bound remains negative since $\bar P\le P_*$. The gain needed to exclude omitted pulses and switches is unchanged. This proves the same routing conclusion. The arguments from (24.4) through (24.6) now give the exact equivalence and mark agreement. Proposition 24.2 never uses the value of $P_*$ to prescribe the integer. It uses (23.10), the old witness and the suffix checks, with the required range for $m$ in (24.7) following from (23.9). All these are unchanged.

### 4.2. Probability of the visible tests

Choose a small $\delta_0<\min(p_*/40,1/200)$, where $p_*$ is from Proposition 22.2. For each history use the tests of Proposition 20.1 in Section 1 here so that the fresh conditional failure of the three regularity tests together on $I$ is at most $\delta_0$ at passing histories. Take the constants also sufficient for their use in (A4). Use the original-line regularity on the full time interval to cover the other ordinary portions specified in the proof of Proposition 23.3 with the same fixed probability guarantee. For those portions the requirements themselves are confined to their separate time intervals. In the common prefix choose the parameters of the bounding paths as above and the constant $B_{\rm reg}$ for Section 4.1. On increasing $D$ we can meet the conditions of (A4), Section 3.1, (23.2), the witness test in Section 20 and the first rank enclosure. The old witness bounds for the latter test may depend on this $D$. Choose $B_{\rm pre},\theta$ and the remaining parameters of Sections 23 and 24 in the same order as there. In particular the comparison with (A5) is needed only in (A4), independently of $B_{\rm pre}$. Choose $l_0$ last using (A2).

Fix a pair of passing histories and one descendant $d$. In the prefix observation through $s_1$ outside $\mathcal B_d$, use all the tests $E_d$ of Proposition 23.3 **except** the two events $Q_d(C)$ on $I$. In their place require that, given the shared prefix clocks on $I$ outside $H^-$, a product draw in $H^-$ and the auxiliary clocks and stationary input for the two bounding paths has positive conditional probability of the three regularity tests on $I$ in both experiments and the two indicated path tests. The exterior of each history is held fixed. For this test the auxiliary full word uses the actual shared clocks throughout $|x|\le D$ in $I$, including the trial draw inside $H^-$. Its other clocks are independent. The requirement is measurable outside $H^-$ and hence outside every $\mathcal B_d$. It implies existence as needed for Section 3, without imposing any condition on a subsequent actual fill inside $H^-$. The row and list tests of Proposition 23.3 are retained. Write $E_d'$ for this modified event. When it holds, for every common fill with the usual full measure qualifications the conclusions of Section 4.1 apply.

For the full-prefix lower bound, take the full event in the proof of Proposition 23.3 on the portions off $I$. On $I$ use both experiments' three regularity tests, the auxiliary meeting event as in Section 22, and the two bounding path tests. The last tests may use an additional independent exterior and stationary input, retaining the same common clocks in the fresh box. The probability on $I$ is at least $p_*-2\delta_0-2\delta_0>0$ by the union bound. All of these requirements use just $I$ and the indicated auxiliary randomness. Together with the other independent portions as in Section 23 this gives a full event of probability at least a fixed $p_{\rm pre}'>0$. It implies the modified visible tests almost surely by conditional positivity. The lists meet (23.10) by Section 4.1, and the reference meeting is inside $c$ by Proposition 22.2 and confinement of the selected paths to the common word. As before neither the reference meeting nor $m^\circ$ is required to be observable before filling a descendant.

### 4.3. The measure and the frequency of comparison

Use (A4) in place of (19.12). The prefix tests at the coarse histories needed in Section 4.2 and on the other intervals still discard at most any prescribed small fraction of indices except with probability $O(n^{-1})$. In detail, Proposition 20.1 and its translation above give the conditional regularity tests, and Proposition 20.2 gives the original witness. The latter uses (19.4)–(19.5) on the original sample, with at most $o(K)$ extra lost indices, independently of any subsequent choice of fixed lag. The away-from-center tests on the pulses, last rank interval and links use (19.1)–(19.2) unchanged. The hidden test of Lemma 20.3 is omitted. All new tests on the two bounding paths and positive conditional probability inside $H^-$ in the measure are prefix tests, with the probability just verified, and impose no additional loss of histories. Thus the events $\mathcal R_i$ as in Section 25 with these changes satisfy the bound in (18.12) with $C n^{-\alpha}$, by the same six loss fractions and fixed $l_0$. The history bound (18.13) holds.

Use (25.1) with $E'_d$ and the same $\nu_{j,m}$ as there. The proof of both marginal bounds is identical since the lists are computed from the visible word and the integer prescriptions have disjoint carriers. For almost every observation pair under this measure and common hidden draw, Section 4.1 makes each success test in the term at $m$ equivalent to the reference meeting in $d$ and $m^\circ=m$, with the same mark on success. No event on the inner word is excluded except null sets. Thus (18.15) holds with zero on the right. For (18.14) integrate first over the full prefix by the same Tonelli argument as in Section 25, and restrict to the new full event with the auxiliary clocks. Its probability is at least $p'_{\rm pre}$ and the contributing descendant and integer have the same lower mass $c_1^2/(C_1\sqrt w)$. This proves all the asserted changes to Proposition 18.1.


## 5. Iteration

Set $D_i=M_i^1-M_i^2$ in the product filtration of Section 18. The proof of (18.17) with exact agreement gives on $\mathcal R_i$
$$
 |D_i|^2\le C\sum_{j=1,2}
      \mathbb E[(M_{i+l_0}^j-M_i^j)^2\mid\mathcal F_i].
$$
The two increments are conditionally independent with conditional means zero given $\mathcal F_i$, because the two experiments are independent with their own filtrations. Thus the sum equals $\mathbb E[D_{i+l_0}^2\mid\mathcal F_i]-D_i^2$. For $\lambda_*=1+1/C>1$ we obtain
$$
 \mathbb E[D_{i+l_0}^2\mid\mathcal F_i]\ge\lambda_* D_i^2
       \qquad\text{on }\mathcal R_i .\tag{A10}
$$

Inspect the indices starting at zero. At an inspected index $i\le K-l_0$ with $\mathcal R_i$ true, count one success and next inspect $i+l_0$. At every other inspected index $i<K$ move by one with no success. Stop at $K$. The inspected times are bounded stopping times because each decision uses only $\mathcal F_i$. After $K$ keep the time and count fixed. At these times $D_i^2$ divided by $\lambda_*$ to the power of the number of successes so far is a submartingale, by (A10) and the ordinary submartingale inequality at a move of one. This also follows by partitioning on each current index and decision. In at most $K$ moves we are at $K$. If at least $K/2$ of the events in (18.12) hold, at least $K/(2l_0)$ successes have been counted since a success can account for at most $l_0$ passing indices. Using $|D_K|\le1$ gives
$$
 \mathbb E D_0^2\le C n^{-\alpha}+\lambda_*^{-K/(2l_0)} .
$$
Independence identifies the left side with (A1), and $K\asymp\log n$ gives a positive exponent $\alpha'$. Comparing $k,k^2,k^4,\ldots$ as in Section 18 sums a geometric upper bound for $|q_k-\delta|$. For (9.4) the observation error remains $O(n^{-1/4})$ and the first norm of the centered conditional expectation is at most $C n^{-\alpha'/2}$ by (A1). This completes the proof of Theorem A.

