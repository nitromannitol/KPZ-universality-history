# A one-column comparison at the Poisson clocks

**Proved on the ranges in [the geometry note](geometry.md), through the reduction (9) below.** This is a continuous-time version of the two experiments in [Armstrong's planar paper, sections $\texttt{h:sec}$ and $\texttt{i:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). In this model one can use a single-column move. The comparison weights are nonnegative. Their **total**, before expectation, has moments bounded by powers of a logarithm. We use the clock identity from [the initial shift calculation](deposition-shift.md). In particular, no approximation of the original metric by a layered one is needed.

Work in the broadcast convention. Thus at a clock at $i$ the state $i$ has a choice to stay and earn one or jump to either neighbor for reward $a$. Any clock can be ignored. Work with the reduced scores $A$ of the geometry note throughout. For a large real $n$ write $Q=Q_n$, $W=W_n$, and use
$$
 n^{1+\zeta}\le N\le 3 n^{1+\zeta},\qquad q=p+\delta,\quad
 |\delta|\le 1/Q .
$$
We will fix small $\zeta>0$ and $b>0$ in this order. Initial groups $I_A,I_B\subset\mathbb Z$ are nonempty in $[-n^bW,n^bW]$ with $\min I_B-\max I_A\ge n^{-b}W$. Prices $f_J$ on each group are arbitrary deterministic finite numbers, added to the score. Normalize $\max f_A=\max f_B=0$ by translating the lag and the test function, undoing this change at the end.

Define
$$
 F(x)=\max_{\pi:x\to y}\{S(\pi)-Nb(p)-q(y-x)\},\quad
 M_J=\max_{x\in I_J}\{f_J(x)+F(x)\},\quad
 M_B^+=\max_{x\in I_B}\{f_B(x)+F(x+1)\}.
$$
The duration is $N$ and the maximum in $F$ is over all ends $y$. As a function of $x$ the profile $F$ is stationary by translation and has the ordinary affine height law at slope $q$, up to the affine subtraction and reflection convention. More precisely reversal transposes the broadcast kernel into the ordinary one, and reflection maps the terminal offer $-q y$ to input $q y$. Put $\Delta=M_A-M_B$. The desired comparison is that for $|\phi|\le1$, $\operatorname{Lip}\phi\le1$,
$$
 \mathcal R(\phi):=\int_{\mathbb R}\phi(c/Q)\,
 E\big[\max(M_A,M_B^++c)-\max(M_A,M_B+c)\big]\,dc
 =\Gamma_{n,v} E\phi(\Delta/Q)+O(n^{-\theta})
 \tag{1}
$$
for some uniform $\theta>0$ and one coefficient independent of $N,q$, the prices, sites and test. The statement of (1) is **conditional here on (9)**, a comparison on two independent samples. Translating $B$ to the right has the same effect in this formula as translating $A$ to the left by stationarity. All expectations and integrals exist. For fixed $N,n$ every route in question is in a finite word diagram and the normalized maxima have moments of every order bounded polynomially in $n$, by staying from a zero price offer and by the word bound. The integrated difference is absolutely integrable by subtracting the equal expected linear parts at positive lags, leaving two integrable call remainders as in the shift calculation.

## 1. Two numbers at one site

At each cut take $D^J(x)$ to be the best prefix value in class $J$ including initial offer $f_J(y)+\delta y$ at $y$ and reduced scores on path pieces. Use $-\infty$ for a missing prefix. The terminal value is $-\delta y$ at final station $y$ and $H(x)$ is the best continuation including this value and the reduced scores on its pieces. Then $M_J=\max_x(D^J(x)+H(x))$ at any cut. Use lag $l$ on $B$, and let $D$ be the greater prefix including lag. A reachable station has the label attaining $D$. As before omit the finitely many lags of ties in the reachable diagram. Strict labels before a clock are ordered and all prefixes attaining them have that same strict label along their entire length.

At a clock of column $i$, write $D^J$ before and $H$ after. For a possible step $x\to y$, let $a_{xy}$ be its reduced instantaneous score, i.e. reward minus $p(y-x)$. Waiting at a column different from $i$ has zero instantaneous score. Write $\alpha(x)$ for the label before and $\beta(y)$ for that after the clock. For displacements $e_B=e_A+1$ and lag $l$ let
$$
 \begin{split}
 P_J(e)&=\max_{x\to y:\alpha(x)=J}
       (D(x)+a_{xy}+H(y+e_J)),\\
 T(e)&=\max_{x\to y:\alpha(x)=\beta(y)}
       (D(x)+a_{xy}+H(y+e_{\alpha(x)})).
 \end{split}
 \tag{2}
$$
In the second line this is the maximum using the best post-clock prefix and then the continuation displaced according to its label. At each destination the choice of best prefix within that label is allowed. Unreachable states are omitted. Use the contributions
$$
 R_i^A(l)=(P_A(0,1)-T(0,1))^+,\qquad
 R_i^B(l)=(P_B(-1,0)-T(-1,0))^+ .
 \tag{3}
$$
The notation suppresses clock time. If $P_J=-\infty$ set its contribution to zero.

For $o=(j,i)$ index the marks in $[j,j+1)$ at $i$, with $j$ a nonnegative integer before $N$, clipping the last interval. Take $L_n=(\log n)^{C_0}$ for a sufficiently large fixed $C_0$. At the site define
$$
 X_o=\sum_{\text{its clocks}}\int_{\Delta-L_n}^{\Delta+L_n}
     (R_i^A(l)+R_i^B(l))\,dl .
$$
Choose two maximizing routes for $M_A,M_B$ with common secondary weights as in part 1 of [the packing proof](packing.md). Include an independent continuous secondary reward at each starting station, used only at the initial face, to break ties also between different empty lists. From any common state they continue identically. Define $Y_o$ to be one if the first common state occurs at one of the site's clocks, zero otherwise. Here the column is the ringing column, even if the meeting state is at its neighbor. Indeed the first common state must follow such a mark, since starting stations differ. Thus $\sum_o Y_o\le1$. Include only marks within the slab. Uniqueness and consistency hold also after any of the finitely many fixed coordinate exchanges used below.

## 2. Telescoping and total mass

At a cut consider the maximum over reachable stations of
$$
 D(x)+H(x+e_{\alpha(x)}),\qquad e=(0,1).
$$
At the initial cut this is $\max(M_A,M_B^++l-\delta)$. At the last cut it is at most $\max(M_A,M_B+l-\delta)$, with loss at most $|\delta|$ since labels are calculated with lag $l$. The loss is zero if $|l-\delta-\Delta|>|\delta|$ as the winning group then also wins at its optimizing station at lag $l$.

Follow the cuts forward. The expected change from the initial to the last cut, with reversed sign, equals the expected sum over actual clocks of
$$
 \max_J P_J(0,1)-T(0,1).
$$
To verify this pass the clock at $i$ by Poisson insertion using the prefix before and continuation after. The post value is $T$. In the pre value the clock acts on the continuation at a single source $i$. Subtract the unchanged maximum separately before summing either difference. Only one of the pre stations $x$ can have $x+e_{\alpha(x)}=i$ by the strict order of the labels. Reindexing $i=x+e_{\alpha(x)}$ in the pre sum thus gives the same sum with the clock acting before the displacement, retaining the old label for every option. This is precisely $\max_J P_J$. The post sum is unchanged. Only the finite forward diagram and its neighbors are needed, with integrability as in the shift note. Undo the insertion at the common index. At most one destination can have incoming steps of two strict labels, since only the ringing source can move. Therefore at most one class can give a positive excess. Splitting the positive parts, translate the whole suffix by one in the $B$ term. Its law changes by an additive constant $-\delta$ which cancels. This gives (3) in expectation by insertion, for almost every lag. All quantities are jointly measurable by the finite word descriptions. We conclude that with $l=c+\delta$,
$$
 \left|\mathcal R(\phi)-E\sum_{\rm clocks}\int_{\mathbb R}
           \phi((l-\delta)/Q)(R_i^A(l)+R_i^B(l))\,dl\right|\le2\delta^2 .
 \tag{4}
$$

For clarity a single weight bound holds in the underlying ordinary sample *after* the reindexing in (3). Let $G$ be the supremum of $|H(y\pm1)-H(y)|$ on the post-clock cuts at all stations reachable just after the clock. Take the supremum only at clocks in the reachable diagram, setting the empty supremum to zero. For every fixed $k$,
$$
 \|G\|_k\le C_k(\log n)^C,\qquad
 P(G>L_n)=O_D(n^{-D})\quad\text{for every fixed }D.
$$
Indeed outside a word exception of exponentially small probability only polynomially many stations need testing. At each inserted clock the suffix is independent, and (3) of the geometry note at $q$ bounds the fixed difference with stretched exponential tails. The centering at $p$ adds just $|\delta|$. Sum by insertion over the prescribed polynomial box. On the word exception use the polynomial bounds on all moments by the word bound, also for the extra neighboring pasts or futures by the deterministic radius argument of the shift note. The assertions follow with a fixed large logarithmic exponent. Bounds below in which a fixed multiple of $G$ is required smaller than $L_n$ follow the same way.

At each cut let $B_J$ be the best *ordinary* total with lag among stations with label $J$ there. It decreases as time increases, since a maximizing prefix of this label at the later cut has the same label earlier. Its maximum with the other restricted value is always $M=\max(M_A,M_B+l)$. At a clock the pre value $B_J$ is exactly $P_J(e)$ with $e_J=0$. The corresponding $T(e)$ is at least the post value of $B_J$ and at least $M-G$. Consequently a positive contribution in (3) requires a drop in $B_J$, hence this group has the lower individual total, and $|l-\Delta|\le G$. For each fixed lag summing the contributions over clocks charges disjoint losses in $[M-G,M]$. Thus
$$
 \sum_o(X_o+Y_o)\le 1+2G^2 .
 \tag{5}
$$
The same bound holds with the integral untruncated. In particular replacing the test by $\phi(\Delta/Q)$ and truncating in (4) costs $O(n^{-c})$ by $Q\ge c n^\rho$, (5), and the bound on $G$. No factor equal to the number of possible contributing clocks is used here.

Whenever $R_i^J(l)>0$, the winning option in $P_J$ must go to a destination of the other post label, with the two possible predecessors at distance one. One option is the step from $i$, the other waiting at the destination. The two pre prefixes are strict and disjoint. Continuing by the ordinary best suffix at that destination gives for each class a route with slack at most $G$ from its *own* best total: the lower lagged route has value at least $M-G$ and the other prefix is better after including the step. For $Y_o=1$ the two selected routes supply such paths with zero slack. Thus positive weights at an actual clock always give two routes meeting there, disjoint before it. We only assert disjointness of their prefixes. They can choose a common best continuation.


## 3. Exact agreement for a fixed site

For class $J$ at $o$ allow the ordinary problem and the following additional alternatives. Choose any actual clock of the site and, immediately after that clock, allow a prescribed displacement $e\in\{-1,0,1\}$, with zero reduced score on the displacement itself. Use the ordinary earlier and later diagram, retaining prices $f_J(x)+\delta x$ and $-\delta y$. The choices do not depend on the label. Call a route in one such problem relevant if its total without lag is at least $M_J-4L_n$. It can also exceed $M_J$.

Compare two problems with a common $n,v$ but arbitrary other data of (1). Identify two sites by integer translation of their station and time coordinates. Take two cuts bracketing their full time cells, at identical relative times, with corresponding finite nonempty windows of stations. Suppose the following are true in both problems.
1. All relevant routes cross both windows and stay between the cuts in a common region of identified states and clocks, including the states on both sides of any displacement.
2. All primary and secondary data in that region agree, and the sites' clocks agree.
3. In the earlier windows the best prefixes of each class agree up to additive constants $a_J$, and in the later windows the best continuations agree up to one common additive constant $a_H$. The same holds in the secondary coordinates with their own constants among primary maxima. The windows used have finite values.

Then in the second problem
$$
 \bar M_J=M_J+a_J+a_H,\qquad
 (\bar X_{\bar o},\bar Y_{\bar o})=(X_o,Y_o).
 \tag{6}
$$
For a fixed intervening piece with ends in the windows, adding the two best exterior pieces gives totals differing by $a_J+a_H$, because the reduced score of that piece excludes the displacement and uses the same $p$ throughout. For ordinary paths this proves the assertion on $M_J$ and identifies the selected intervening pieces, by repeating in secondary coordinates. Agreement of the two paths at a given state implies agreement from there on, so the first meeting test inside the site is determined by those pieces. This gives the assertion on $Y_o$. For any option and any fixed constraint on the intervening part, if its maximal total without lag is at least $M_J-4L_n$ on either side, then its difference from $M_J$ is identical. Indeed restricting to the windows and common region proves at least the same relative value on the other side, then the reverse comparison applies there.

Take $l=\Delta+w$, $\bar l=\bar\Delta+w$ for $|w|\le L_n$. Charged totals of corresponding options differ by the common $a_A+a_H$. In (2) a candidate for $P_J$ through $x\to y$ with total at least $M-L_n$ must have total before lag at least $M_J-L_n$. It therefore transfers in both directions. Its pre label is tested by allowing the rival at $x$ to use exactly that same step and displacement. If the rival ties or beats the candidate, it too transfers, so eligibility is identical up to null lags. For $T$ use the best incoming step of a given class at $y$ and test against any rival with the same post-clock displacement there. This tests the post label alone, because a prefix giving that label must already have had it before the clock. Thus the two maxima truncated from below at $M-L_n$ agree up to the same constants. A $T$ below that level can be avoided in the definition as follows. In defining $X_o$ take both maxima in (3) truncated from below at $M-L_n$ for each lag and each clock, throughout the rest of this argument. This modifies the preceding expectations by $O_D(n^{-D})$ for every $D$ since $T\ge M-G$ on relevant clocks, the truncated positive part is no larger, and the omitted mass satisfies (5). At a clock with no reachable ringing source the two excesses vanish and truncating preserves this. Thus the convention applies even in samples outside the bound on $G$. Corresponding truncated integrands agree by the preceding argument, giving (6) with this convention. The implications for paths from positive mass still hold.

## 4. Removing the two ends

An estimate holds with overwhelming probability if its failure probability is $O_D(n^{-D})$ for every fixed $D$. Write $\mathcal L_n$ for a power of $\log n$ times a constant, whose fixed exponents may increase between inequalities. Put $v'=v_q$ for the velocity with $f'(v')=q$, and use primes for quantities at $v'$. Uniformly,
$$
 |v'-v|\le C u_n,\quad Q_s'\asymp Q_s\ (1\le s\le n),\quad
 c (N/n)^\rho\le Q_N'/Q\le C\sqrt{N/n}.
 \tag{7}
$$
The first statement follows from (1) of the geometry note since the derivative measure of either interval of length $u_n$ at $v$ is comparable with $1/Q$, and at each doubling gains a factor bounded away from one. At $s\le n$ sufficiently large the symmetric measures at radius $u_s$ are comparable by the same adjacent comparisons, since the change of center is at most $C u_s$. Thus $s g_{v'}(u_s)\asymp Q_s$ and the ratio test proves the second assertion. The last statement follows by the scale bounds.

Here are useful simultaneous consequences. Fix $0<a<1/2$. With overwhelming probability, for every path of slack at most $\mathcal L_n Q_{s_0}'$ for its own start and free endpoint at tilt $q$, from a polynomial box of starts to time $N$, with $s_0\ge n^a$, every subinterval of duration $s\ge s_0$ has transverse change $\le\mathcal L_n W_s'$ and absolute reduced score $\le\mathcal L_n Q_s'$ in primed units. This holds for any prescribed fixed input exponent of the logarithm, with larger deterministic output exponents. It holds in unprimed units as well at $s\le n$. The same assertion holds for a fixed power of $\log n$ as absolute slack, and escape during the first $n^a$ of any suffix is at most $\mathcal L_n W_{n^a}'$ in transverse position for this last slack.

Indeed every suffix has slack at most the original slack for the free end, by substitution. Use the proof of (7) in the geometry note at its starting point, relaxing optimality on portions of duration $s$ by $\mathcal L_n Q_s'$. For clarity, the orientation proof at angular tolerance still applies uniformly for all durations $\ge n^a$ under consideration: the extra error in every parent test for length $l\ge s$ is at most $\mathcal L_n Q_s'/l$ and the sum of the one-fifth powers tends uniformly to zero. For the last-violation proof take $B=(\log n)^{C_1}$ with sufficiently large exponent. The terminal displacement estimate by (2) there absorbs the slack. At length $l\ge s$ the extra slack is at most $\mathcal L_n Q_l'$ and is absorbed by the Jensen cost $c b^{\alpha_-}Q_l'$ there, since $b\ge c_0 B$. It suffices to use these estimates for the dyadic ranges of $s\ge n^a/2$ at twice the slack in the corresponding units. At each range the controls and fixed-accuracy angular tests can be imposed with overwhelming probability. For the short initial part of a suffix extend it to $n^a$ if possible and use (2) and (6) of the geometry note on the longer segment with substitution. If the time remaining is shorter, the entire suffix has reduced score at least $-\mathcal L_n Q_{n^a}'$ by the free lower bound and slack. The all-pieces estimate (2) then gives the same control. On the longer segments the absolute score bound follows from (6), the displacement bound, (1) there and substitution. All these tests may be imposed simultaneously at deterministic polynomially many starts and time meshes. For arbitrary suffix beginnings inside the slab, one may instead test all immediate post-clock suffixes at the source and its neighbors, by insertion with independent future, and the deterministic integer times. From any other beginning, taking the previous such time for that path, including the initial time, adds at most one unit of waiting with no used marks. The waiting segment has bounded reduced score and displacement, and increases the total duration of the tested portion by at most one. Union bounds suffice since the full diagrams are polynomially bounded with overwhelming probability. The change back to unprimed coordinates costs at most $Cs u_n\le C W_s$ in space and
$$
 s e(v'-v)+|\delta|\,|\Delta P'|\le\mathcal L_n Q_s
$$
in the plane by (1) of the geometry note and (7), for $s\le n$.

We will also use a version uniform for all initial times and all terminal times for point-to-point comparisons on polynomial boxes. The estimates (2), (5), (6) of the geometry note on dyadic scales $\ge n^a$ hold with logarithmic parameters by the same union bound on dyadic windows and cells. For all-pieces estimates use overlapping slabs, and for (6) use the moving-end version already proved. All relevant pairs of interior velocities in the chosen compact enlargements are connected with overwhelming probability by inward unit time rounding. These are statements on fixed model data, uniform in the probabilities, not intersections over all choices of slope and prices.

For any of the options with a jump, a relevant path can be repaired to an ordinary one with the same prefix up to its post-clock position before the jump, losing at most $\mathcal L_n$ in score, by optimizing the continuation without the jump. Indeed the two optimal suffix values are within $G$, simultaneously. To bound the original suffix motion separately, from its starting position use the free end estimates just given: it has slack at most $4L_n+G$, because replacing by a best shifted continuation and removing the jump costs at most $G$. For the prefix use the repaired path which also has slack at most $4L_n+G$ in its own class, hence for its own start. In particular the near positions of the repaired paths at the time of the site control both sides of the jump there. For a clock away from the reachable diagram the corresponding suffix difference still satisfies the same bound if the jump is from any reachable station at the clock time. In these uses enlarge $G$ to include *all* clock times and all sites in a fixed polynomial box containing the tested sites and the reachable diagram with overwhelming probability. The same proof of its moment and tail bounds applies after adjoining those tests.

For the full duration, fix $\vartheta>0$. With probability $\ge1-C n^{-h_\vartheta}$ all ordinary paths of slack at most $n^{-\vartheta}Q_N'$ for the specified class have diameter at most $n^{-h_\vartheta}W_N'$ in every time slice at distance at least $N n^{-h_\vartheta}$ from the ends. Each pair uses a common clock between $N/4$ and $N/3$. This holds also with both classes combined with their normalized prices. Here $h_\vartheta>0$ can be chosen independently of $\zeta\in(0,1/100)$ and $b<\rho\zeta$.

For the verification, the starts are within $W_N'$ of the reference line by (7), and the free score at a highest-price start gives with overwhelming probability the lower bound $-\mathcal L_n Q_N'$ for the primed reduced score of every such path. By (2) of the geometry note each stays within $\mathcal L_n W_N'$. Use part 4 of [the packing note](packing.md) in primed units with $H=n^\kappa$, $\kappa>0$ sufficiently small. For the moving margins the proof is unchanged: its $M=\lceil H^{40}\rceil$ bands covering the interval $[N/H,N-N/H]$ lie in the original independent slab, and there are still $O(M)$ bands and $O(H^2)$ centers per band. Take $\kappa$ small for $n^\vartheta\ge H^L$, $N\ge H^L$ and use part 5 on the fixed middle interval stated here. The control and conditioning in this use are unconditional on the slab. Decrease $\kappa$ to a smaller exponent $h_\vartheta$ for the assertion.


Take $h_0<\min(10^{-4},h_{1/1000})$, $\zeta=h_0/100$ and $b=\zeta/200$. Retain the set of sites
$$
 \mathcal O=\{o=(j,i): n^{1-h_0/16}\le j<N/2,\ |i|\le n^3\}.
$$
With overwhelming probability $|\Delta|\le\mathcal L_n n^{b/2}Q$ by (3) of the geometry note on the common initial window at the slope $q$, testing the price-zero starts. At any positive weight the two supplied paths are within $G+|\Delta|<n^{-\zeta/40} Q_N'$ of the joint maximum, by (7). For $j\ge N/2$ this contradicts the preceding common mark assertion except on an event of probability $C n^{-h_{\zeta/40}}$, since the prefixes are disjoint before the clock. For $j<n^{1-h_0/16}$ the prefix displacements in transverse coordinates from their starts are at most $\mathcal L_n W_{2 n^{1-h_0/16}}\le C\mathcal L_n n^{-h_0/80}W$ by the simultaneous estimates (using $a=1/4$). Thus their positions cannot be adjacent, by initial spacing. For the selected optimizers the joint common mark gives a meeting before $N/2$ on the same event, since in the broadcast convention a used clock has a common source state. The word bound excludes remote columns. Equations (4)--(5) and Cauchy--Schwarz now show for some $c>0$
$$
 \mathcal R(\phi)=\sum_{o\in\mathcal O}E[X_o\phi(\Delta/Q)]+O(n^{-c}),\qquad
 E\phi(\Delta/Q)=\sum_{o\in\mathcal O} E[Y_o\phi(\Delta/Q)]+O(n^{-c}).
 \tag{8}
$$

One further conclusion will be used for all radii
$$
 n^{1-h_0/4}\le r\le n^{1-h_0/8}.
$$
Outside probability $C n^{-c}$, at all positive sites retained in (8), every relevant path has positions within $n^{-h_0/2}W_r$ of the column at the clock of its displacement, and similarly at any clock of the site for ordinary relevant paths. Here one may measure positions relative to the line through $o$, the clock being at most one time unit away. In fact the repaired ordinary routes have slack $<n^{-1/1000}Q_N'$ in their own class. Use the whole-duration assertion for this class separately and compare with the supplied witnesses, allowing the change of time of at most one. The latter costs at most $\mathcal L_n$ columns uniformly by the word bound. The diameter in unprimed units is bounded using $W_N'/W_r\le C n^{\zeta+h_0/4}$. The possible jump of one station is negligible as well. The time margins include every site. All the stated polynomial exceptional probabilities still give a polynomial bound in (5)-weighted expectation by Cauchy--Schwarz.

## 5. What remains for (1)

Use a barred independent problem with $q=p$, $N=n^{1+\zeta}$, initial stations $0,\lfloor W\rfloor$ and prices zero. By (5), (8) and independence, (1) holds with $\Gamma_{n,v}=\sum_{\bar o\in\bar{\mathcal O}} E\bar X_{\bar o}\ge0$ once one proves
$$
 \left|\sum_{o\in\mathcal O,\ \bar o\in\bar{\mathcal O}}
 E\left[\phi(\Delta/Q)
           \big(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}\big)\right]\right|
   \le C n^{-\theta_1} .
 \tag{9}
$$
This follows by multiplying out the two independent sums and decreasing the exponent to absorb the logarithmic powers. The local identity for comparing sites is (6). Neither the mass bound nor mere confinement of the original paths gives (9).

