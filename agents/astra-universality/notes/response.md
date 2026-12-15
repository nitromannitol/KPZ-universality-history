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
Choose two maximizing routes for $M_A,M_B$ with common secondary weights as in part 1 of [the packing proof](packing.md). From any common state they continue identically. Define $Y_o$ to be one if the first common state occurs at one of the site's clocks, zero otherwise. Here the column is the ringing column, even if the meeting state is at its neighbor. Indeed the first common state must follow such a mark, since starting stations differ. Thus $\sum_o Y_o\le1$. Include only marks within the slab. Uniqueness and consistency hold also after any of the finitely many fixed coordinate exchanges used below.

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

