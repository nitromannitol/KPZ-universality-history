# From a split of two maximizing paths to the variance rate

Use integer station and time coordinates $(i,t)$, jumps zero and one, independent arrivals $\omega$ with continuous log-concave distribution function $F$ and support $[0,1]$. A path counts the arrivals strictly after its starting cut, through its ending cut. Subtract the increment of $\phi(i,t)=di+b(d)t$ to obtain its centered score. Write $K(p,q)$ for the largest centered score from $p$ to $q$, with value $-\infty$ for infeasible pairs. The slope $d$ varies over a fixed compact interval. Its characteristic velocity is $v=v(d)$. Let $H_i(t)$ be the stationary evolution from the preceding lemmas, defined up to a common constant, with mean increments given by $\phi$. In particular each pinned row is independent of all later arrivals. Write $V(k)=\operatorname{Var}(H_k(0)-H_0(0))$.

Fix two terminals $Y_-,Y_+$ at stations $i<j$ on layer zero. A **geodesic** is a maximizing path. Among ties we use the rightmost path. At each predecessor tie this rule chooses the larger station. The **ordinary meeting** is the first common vertex traced backwards. A **source** $O=(x,-s)$, $s\ge0$, changes only the transition onto its layer. The parents at station $l\le x$ become $l,l+1$ and those at $l>x$ are $l-1,l$. Replace the arrivals at $x,x+1$ by $u,w$. There is a **success** if the two terminals choose these sites, respectively, on this layer. The two sites have the same parent list and hence the same chosen parent. We call the ordinary evolution and each of these individual modifications the **options**. For the **two-site measure** $D_{ij}$ sum over all sources and integrate the law of the resulting last profile restricted to success against
$$
 K_F(u,w)\,du\,dw,\qquad K_F(u,w):=F(\min(u,w))-F(u)F(w),\qquad 0<u,w<1.
$$
The original arrivals are still sampled and are ignored at these two sites in this calculation. The **shifted experiment** uses $u=\omega_x(-s)+\alpha$, $w=\omega_{x+1}(-s)+\beta$ instead, for each fixed $0\le\beta\le\alpha\le1/8$. Write $P_{sx}(\alpha,\beta)$ for its probability of success when $i=0$, $j=k$.

**Theorem, conditional on the preceding lattice estimates stated below.** There exist $c,C,\rho>0$, with $\rho<1/4$, and a number $q(d)\in[c,C]$ for each slope, such that for $n\ge1$, $-n\le i<j\le n$, $k=j-i$, and every bounded Lipschitz function $G$ on $\mathbb R^{2n+1}$ in supremum norm, writing $\mathcal Z_n(h)_l=(h_l-h_0-dl)/\sqrt n$ for $|l|\le n$, one has
$$
 \left|D_{ij}(G\circ\mathcal Z_n)-q(d)\,\mathbb E G(\mathcal Z_n(H(0)))\right|
 \le C k^{-\rho}\|G\|_\infty+C n^{-7/16}\operatorname{Lip}_\infty G.
 \tag{B6.1}
$$
In particular $|V(k)/k-d^2-2q(d)|\le Ck^{-\rho}$. The constants may depend on $F$ and the compact slope interval.

The two-site and translation lemmas, (TR5) and (TR7), give the following three inputs for $n,k\ge1$, writing $q_k=D_{0k}(1)$.
$$
\begin{aligned}
 V(k)-V(k-1)&=d^2+2q_k, & D_{0k}^{\{s\ge n\}}(1)&\le C k n^{-1/8},\\
 q_k&\ge da+a^2/2-Ckn^{-1/8}
 -\int_0^a\int_0^\alpha\sum_{s<n}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)\,d\beta\,d\alpha
 &&(0\le a\le1/8).
\end{aligned}
\tag{B6.2}
$$
The insertion lemma (INS1) gives $V(k)-V(k-1)\ge c_{\rm ins}>0$ for $k\ge2$. We use the law of the reflected stationary increments at slope $-d$, in particular the equality of the variances. This follows by diagonal reflection of the directional limits. All constants include the reflected interval. For every $p\ge1$ the centered spatial increments over $l\ge1$ stations have $L^p$ norm at most $Cp\sqrt l$.

We use the following estimates from the layer and path lemmas, uniformly on a slightly larger compact slope interval. The scales $A_T,W_T$ at slope $d$ satisfy, for integers $1\le h\le T$ and some $0<\kappa<1/4$,
$$
 A_T^2\asymp W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{B6.3}
$$
For velocities $v'$ within $a_0W_T/T$ of $v$, at the slope $f'(v')$ one has comparable width at $T$, for a fixed $a_0>0$ and large $T$. This is the local comparison after (LC10). At duration $T$ we write $X$ for position relative to an arbitrary line of speed $v$, in units $W_T$, and $e$ for a centered score divided by $A_T$. A **multiplier** below is a nonnegative random variable with tail at most $Ce^{-cz^\theta}$ at $z\ge1$ for some fixed $\theta>0$, with changed constants on fixed windows.

* Throughout an interval of $T$ steps every path of length $t>0$ satisfies
$$
 e\le Z(t/T)^\theta\log(2+|X_{\rm start}|)-c(T/t)^\theta\operatorname{diam}X
 \tag{B6.4}
$$
with one multiplier $Z$. On an interval of fixed multiple of $T$ this still holds by (B6.3). At one prescribed cut and one prescribed interval of width $W_T$, the score of every full path starting there, or ending there in the reversed estimate, is bounded by $Z-c\operatorname{diam}X$ with an exponential tail for $Z$.
* For pairs in a fixed moving window at durations bounded below by a fixed positive fraction of $T$, the normalized kernels are bounded in modulus by one multiplier and their spatial changes on fixed cuts are bounded by that multiplier times the sum of the two endpoint displacements in $X$ raised to a fixed positive power. The pairs are feasible for all sufficiently large $T$. Centered stationary differences along a rounded characteristic at duration $T$ have tail $Ce^{-c\sqrt z}$ at $zA_T$.
* For fixed $B,L\ge1$ there is positive probability bounded away from zero that every path of duration $T$ starting in $|X|\le B$ scores at most $-L$. Each prescribed pair in the window has probability bounded away from zero of a score above $L$ attained in a fixed larger window. These are the low and high score estimates.
* The probability of no ordinary meeting by age $T$ is at most $Ck/W_T$. Between two intervals of at most $m$ sites in a fixed window the probability that the kernel cannot be written as a row term plus a column term is at most $C m/W_T$. At every fixed accuracy and on each fixed window, with probability at least one minus that accuracy every pair of disjoint chosen geodesics staying in the window separates by a fixed positive distance in $X$ somewhere in the time interval.

These hypotheses suffice for the proof below. The geometry uses the two routes of the [released proof, §§10.5–10.6](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec10.tex#L249-L391), with the terminal choices compared directly. The [dependency list](audit.md) gives precise locators for the lattice estimates. We use just the exterior and the location of the split. The exterior gives an interval of possible terminal differences. Its length pays for both the upper bound on one observed probability and the lower bound when comparing two observations. A product martingale uses the lower bound before division by the ordinary probability. We keep the latter proof separate to indicate which estimates require the specific vertex law.

## 1. Two finite probability estimates

**Prices, proved under the stated hypotheses.** At duration $T$ assign two nonempty finite lists of real prices to sites in a fixed window, one list at each end. Omit other endpoints. Add the two prices to the centered kernel and maximize. Subtract the sum of the two maximal prices and divide by $A_T$. For each fixed $C_0\ge1$ the resulting variable has density bounded above on $[-C_0,\infty)$ and bounded below by a positive constant on $[-C_0,C_0]$, uniformly in the prices for large $T$. The upper bound holds also for a restriction to paths inside a deterministic tube, with possible mass at $-\infty$. It is conditional on the weights outside the counted sites of the tube, which may determine the prices.

Indeed write the counted weights as $F^{-1}(e^z)$ for independent variables of density $e^z$ on the negative half-line. This inverse of $\log F$ is convex. The epigraph of the normalized maximum is an intersection of convex epigraphs, since the path sums use nonnegative coefficients. Marginalizing the product density times its indicator as in the log-concavity lemma gives a log-concave distribution function $U$. When there is no feasible path the upper assertion is immediate. The low event gives $U(-C_0-1)\ge p>0$, by independent extension in the restricted case. The upper bound follows from the secant from $-C_0-1$ since $(\log U)'(y)\le-\log p$ almost everywhere for $y\ge-C_0$. For the lower bound use the pair with both prices maximal. The high score gives $U(C_0)\le1-p'$ for some $p'>0$, and (B6.4) gives $U(D)\ge1-p'/2$ for fixed $D>C_0$ large. The secant to $D$ bounds the density below by
$$
 \frac{p}{D+C_0}\log\frac{1-p'/2}{1-p'}.
$$
Here the logarithm of $U$ is finite and locally Lipschitz on $(-C_0-1,\infty)$. The lower bound applies to the restricted law whenever the high trial at the two maximizing sites has the same positive probability inside the tube.

**High scores in tubes, proved under the stated hypotheses.** Fix one or two centers in $|X|\le B$, rounding them to sites at the first cut with ties to the left. Use the corresponding constant moving coordinates. Let their tubes have radius $0<\alpha_0<1/8$ and, if paired, center separation greater than $4\alpha_0$. Fix a desired gain $F_0\ge2$, penalty $R\ge2$ and $0<\gamma_0,\epsilon\le1$. On an interval of duration $\tau$ with $\tau/T$ as small as desired but bounded below by a positive constant, the following simultaneous requirements have uniformly positive probability for all large $T$.

1. The free maximum $f$ in each tube, over full paths with both ends free, lies in $[F_0,C]$. The two maxima in a pair differ by at most $\epsilon$.
2. For a deterministic common core radius at most $\alpha_0/4$ chosen below, every segment avoiding the concentric cores satisfies $e\le\gamma_0(1+|X_{\rm start}|)-R\operatorname{diam}X$.
3. Every segment visiting a core and also leaving its tube, in either order, satisfies $e\le-R(1+\operatorname{diam}X)$.

For every prescribed exterior error $\chi>0$ this conclusion holds after fixing the exterior of a deterministic fresh set containing the counted sites of the tubes, off a set of exteriors of probability at most $\chi$. For two passing exteriors with the same fresh set it holds simultaneously for one product draw.

To prove it take $s=\lfloor T/M\rfloor$ for large fixed $M$, write $F_s=A_s$ and put $J=\lceil F_0 A_T/F_s\rceil$, $\tau=Js$. In each of the $J$ slices of length $s$ and on each side, require a path between the sites nearest the center at both cuts, scoring at least $F_s$ in raw centered units and confined within radius $C_1 W_s/W_T$ of the line. This defines the core. With $C_1$ large the high-score assertion gives success probability at least $p>0$ for each trial. The cores fit by (B6.3), and the joint event uses independent sets of fresh arrivals. It enforces the lower bound on the maxima.

On each slice impose (B6.4) in its own units, and over the full short interval impose (B6.4) in $T$ units only for segments avoiding the cores. Use multipliers $(2+\log M)^b$ with $b$ large, giving failure at most $M^{-20}$ per test. Exclude exteriors where a conditional failure exceeds $M^{-8}$, at cost $(J+1)M^{-12}$ by Markov. Given all the high trials, each slice failure increases by a factor at most $p^{-2}$ since other slices are independent. The test avoiding the cores uses none of their arrivals. Thus for two passing exteriors the conditional probability of at least one failure is at most $a_M=2(J+1)p^{-2}M^{-8}$. Now $J\le C_{F_0}\sqrt M$, so $\tau/T\le C_{F_0}/\sqrt M$ and the bound for avoiding segments follows. For a segment visiting a core, of diameter $a$, sum its slice estimates. Each piece starts in $|X|\le B+1+a$ and the piece diameters sum to at least $a$. Thus
$$
 e\le J(F_s/A_T)(2+\log M)^b\log(2+(W_T/W_s)(B+1+a))
 -c(F_s/A_T)(W_T/W_s)a.
$$
The constant part is bounded by $C_M=C(2+\log M)^{b+1}$ since $J F_s/A_T\le F_0+C$ and $W_T/W_s\le CM$. The negative coefficient is at least $c M^{\kappa/2}$ in modulus and absorbs the remaining logarithmic growth. This gives the excursion bound for $a\ge\alpha_0/2$ and the upper bound on $f$ after increasing $C_M$.

Given just the high trials the paired free maxima are independent with identical laws by integer translation. They are common to both exteriors. Partition $[F_0,C_M]$ into at most $1+C_M/\epsilon$ equal intervals of length at most $\epsilon$. Summing squares shows that the chance of agreeing intervals is at least $(1-a_M)^2/(1+C_M/\epsilon)$, which exceeds $a_M$ for large $M$. Subtract $a_M$ and multiply by $p^{2J}$. For one tube omit the partition step.

## 2. Reports and comparison of measures

**Nested reports, proved.** Put the terminals at $0,k$, take $P\le k\le P^2$ for a large integer $P$ and use $K_0=112$. Start with a pinned stationary row on layer $-P^{K_0+4}$ and ordinary later arrivals. For a meeting record its vertex. For a source record its left child. Ages are at least $k$ and $k-1$, respectively, by the step bound. The ordinary probability and two-site mass past age $P^{K_0}$ are $O(P^{-10})$ by (B6.2), (B6.3) and the meeting bound.

Put $N_0=\lfloor\log_2 P\rfloor$, $\gamma=\kappa/16$. For a small $0<\zeta<\gamma/16$ to be chosen use two bands of exponents $r$,
$$
 [\gamma N_0/4,9\gamma N_0/20],\qquad [\zeta N_0,9\zeta N_0/5].
$$
In each band take every $L$th integer down from its largest one, where $L\ge3$ is large enough by (B6.3) to decrease both $T=2^r$ and $W=W_T$ by factors at least eight. Number the levels from zero, with $J$ the final principal index. Each band has at least $c_{\rm band}\log P$ indices with a positive constant for that band. Use $h=T/8$, $u=2^{\lfloor\log_2 W\rfloor}$ and write $\bar v$ for the nearest multiple of $2/h_J$ to $v$, ties down. Then
$$
 |v-\bar v|T/W\le C2^{r/2-r_J}\le C2^{-\gamma N_0/40}.
$$
At each level partition the plane in coordinates $(t,j-\bar vt)$ into half-open cells on the grid through zero of mesh $(h,\Lambda u)$, for a large fixed power of two $\Lambda$. Both meshes divide their predecessors. Write $(t_c,j_c)$ for the center in the original coordinates, rounding its station to the nearest integer with ties down on the fine band. The principal centers are integral, since $t_c$ is a multiple of $h_J/2$. Principal cells at a given level and all their principal subdivisions agree under translation by the vector of their centers.

In local coordinates $s=t-t_c$, $X=(j-j_c-vs)/W$, the **box** of the cell is
$$
 B_c=\{-2T<s\le2T,\ |X|\le D\},
$$
where $D>4\Lambda+10$ is fixed on each band. At level $i$ write $T_i,W_i,A_i$ for the corresponding time, spatial and height scales. Its closure in the following proof adds the bottom cut. Each cell lies in $|s|\le T/16$, $|X|\le\Lambda/2+o(1)$ and contains $|s|<T/16$, $|X|\le\Lambda/4-o(1)$. The errors are bounded by $2/W+2|v-\bar v|T/W$. The child center is within its parent cell up to rounding, and both box dimensions decrease by factors at least four, including at the change of bands for large $P$. Thus the boxes are nested.

Keep the level-zero cells intersecting $P/4\le-t\le P^{K_0}$, $|j|\le P^{K_0+1}$, and all their descendants. Every retained box is strictly between the initial and terminal cuts. The step bound places all meetings and successful sources up to the cutoff in the retained region. For a meeting outside the retained cells, or no meeting by the initial cut, give a flag and the entire array at every level. Omit sources outside the retained cells. For each unflagged outcome the **report** $\mathfrak h$ gives the cell of its recorded vertex, the pinned initial row and the weights outside $B_c$. Use the reference measure counting the cells and taking the ordinary product law of the input and exterior in each. The reports are nested since each finer report identifies its parent cell and supplies its exterior. The ordinary and two-site densities on unflagged reports are
$$
 a=\mathbb P_c(\text{meeting in }c),\qquad
 b=\sum_{O\in c}\int K_F(u,w)\,\mathbb P_c(\text{success at }O\text{ with marks }u,w)\,du\,dw .
 \tag{B6.5}
$$
Here $\mathbb P_c$ means an independent product draw in $B_c$ before imposing the recorded event. The two marked sites are strictly inside the box. The second measure gives no mass to flags. For each refinement, count the descendant cells $c'$ and sample ordinary weights on $B_c\setminus B_{c'}$ to obtain a reference measure $M_{\mathfrak h}$. Fubini gives
$$
 (a,b)=\int(a',b')\,dM_{\mathfrak h}.
 \tag{B6.6}
$$
The primed pair are the densities at the finer report. This identity uses a partition of the ordinary event and of the summation over sources. No event is imposed on ordinary arrivals at a marked site in the marked integral.

**Martingale lemma, proved.** Take two independent ordinary observations of this form, with possibly different separations, and write $\mathbb P_j,\nu_j$ for their ordinary and second measures, $j=1,2$. Suppose at the final principal report
$$
 \nu_j(E)\le L_1\mathbb P_j(E)+\varepsilon,\qquad L_1\ge1,
 \tag{B6.7}
$$
for every event there. Assume that for some fixed lag $l$ there are tests on pairs of current reports at levels $i\le J-l$ such that on a pass, for positive numbers $g_j$, common $Q$ and all $0\le z\le L_1$,
$$
 0<a_j\le C_a g_j,\qquad
 \int |b'_j-z a'_j|\,dM_{\mathfrak h_j}\ge c_*g_j|Q-z|,
 \tag{B6.8}
$$
where the primes denote refinement by $l$ levels. Suppose at least $m$ indices pass outside ordinary product probability $\tau_0$. Then, for $\lambda=1+c_*^2/(4C_a^2)$ and $C$ depending only on $c_*/C_a$,
$$
 \|\nu_1|_0-\nu_2(1)\mathbb P_1|_0\|_{\rm TV}
 \le 2\varepsilon+
 \big[L_1^2(\tau_0+\lambda^{-m/l})+C J L_1\varepsilon\big]^{1/2}.
 \tag{B6.9}
$$
The subscript zero denotes projection onto the coarsest report, and total variation uses tests bounded by one in modulus.

On the last report retain the smaller density of $\nu_j,L_1\mathbb P_j$ relative to their sum. The discarded mass is at most $\varepsilon$ by (B6.7) on the set of excess. The retained ratios $U_i^j$ relative to the ordinary measures are martingales in $[0,L_1]$. Let $e_i^j$ be the density of the absolutely continuous part of the discarded projection relative to the ordinary report, of expectation at most $\varepsilon$. At a parent with positive ordinary density the discarded density integrated at refinement equals $a_j e_i^j$ almost surely by (B6.6). This includes losses on refinements of zero ordinary density.

Write $D_i=U_i^1-U_i^2$ and condition on the two reports at $i$. On a pass use $z=U_i^j$ and replace each primed second density by its retained part. Divide by $a_j$ and add to obtain
$$
 (c_*/C_a)|D_i|\le\sum_{j=1}^2\mathbb E_i|U_{i+l}^j-U_i^j|+e_i^1+e_i^2.
$$
The square of the sum of conditional absolute moments is at most $2\mathbb E_i(D_{i+l}-D_i)^2$ by conditional independence and centering. Using $(x-y)_+^2\ge x^2-2xy$ for $x,y\ge0$ gives
$$
 \mathbb E_i D_{i+l}^2\ge\lambda D_i^2-C L_1(e_i^1+e_i^2).
$$
Advance $l$ indices on a pass and one otherwise, using conditional Jensen in the latter case. Divide by $\lambda$ per pass and iterate to $J$. Each index is charged at most once and every advance on a pass covers at most $l$ passing indices. Thus off the exceptional event the final discount is at most $\lambda^{-m/l}$. This proves the bound inside the square root for $\mathbb E D_0^2$. By independence and Jensen, $\mathbb E|U_0^1-\mathbb E U_0^2|\le(\mathbb E D_0^2)^{1/2}$. Restore the two discarded parts.

## 3. Estimates at most levels

We say that tests hold on **most levels** of a band if for every fixed loss fraction and error exponent $E>0$ their constants can be fixed so that the tests fail on at most that fraction, outside probability or mass $C P^{-E}$ within the truncation. We use this assertion under the ordinary and two-site measures, and, on the fine band, under the sum of shifted successes up to age $P^{K_0}$. Constants are uniform for each fixed shift pair. No assertion simultaneous over a continuum of shifts is needed. Parameters on the principal band are fixed independently of $\zeta$. Losses outside the truncation are added separately.

**Counting independent layers, proved.** Fix a deterministic candidate for the recorded vertex. Consider failures indexed by a layer group $p$ and a tested exponent $r$, with $O(\log P)$ groups independent within each residue class modulo a fixed $m_0$. Put $J_p=\max(1+|p-r|)$ over failures in the group, zero for no failure. If $\sup_p\mathbb E e^{u J_p}$ can be made arbitrarily close to one at each fixed $u>0$, then more than $\delta c_{\rm band}\log P$ failed levels has probability $O(P^{-D_1})$ for every specified $D_1>0$. Indeed there are at most $2\sum_p J_p$ failed levels. Apply exponential Markov in each class with $u=4m_0(D_1+1)/(\delta c_{\rm band})$, making the product of moments at most $P$. For the moment condition it suffices that the failure at $(p,r)$ be bounded by
$$
 C(1+|p-r|)^C\exp[-c Z^\theta 2^{\theta|p-r|}]
 \tag{B6.10}
$$
for some $\theta>0$ and arbitrarily large fixed $Z$, by summing over $r$. At bounded $|p-r|$ one may simply make the failure arbitrarily small. In particular tests using only layers at distances in $[aT,bT]$ from the candidate time, $0<a<b$ fixed, may be combined into one test at each level with sufficiently small product error. Use $p=r$ and $2^{m_0}>b/a$. A conditional failure probability above $\eta$ under a fresh box draw given the exterior costs at most the product error divided by $\eta$. The corresponding test uses exterior weights in just the same layers.

**Ordinary score tests, proved.** For fixed $0<\rho_0,\xi,\eta\le1$, $B\ge1$, on most levels the following estimates hold on the old ordinary array and with fresh conditional probability at least $1-\eta$. They hold simultaneously on all subintervals of $[-8T,8T]$, for every path in the first inequality and all indicated endpoint pairs in the second. One may translate the origin in $X$ by a deterministic constant, with the same bounds. For a fixed $b_0>0$ independent of the parameters,
$$
 e\le C-2b_0\operatorname{diam}X+\xi|X_{\rm start}|,\qquad
 K(p,q)/A_T\ge-C\quad(t_q-t_p\ge\rho_0 T,\ |X(p)|,|X(q)|\le B).
 \tag{B6.11}
$$
Only the ordinary array is needed here.

For the proof split about the deterministic candidate time $t_*$ at distances $1,2,4,\ldots$ on both sides. Group the intervals of length $2^p$ at distances $[2^p,2^{p+1}]$ together, adding the two innermost unit intervals at $p=0$. Count each shared cut in the interval ending there. For level $r$ test all such intervals meeting the time window in positive length, so $p\le r+4$, and all their dyadic subdivisions. For a piece of length $s$ put $w=\min(1,s/T)$ and $a=\kappa/4$. Impose
$$
 e\le CZ w^a\log(2+|X_{\rm start}|)-4b_0\operatorname{diam}X .
$$
Cover each strip $j\le X<j+1$ of starts by $C/w$ intervals of width $W_s$ and use the full-length upper estimate in units $A_s$ at threshold $CZ w^{-a}\log(2+|j|)$. This works because $A_s/A_T\le C w^{2a}$ and $(A_s/A_T)(W_T/W_s)\ge c$. Sum over the strips. Also require the lower bound $-CZ w^a$ for every feasible pair starting in $|X|\le B+2$ within one station of characteristic displacement. For $s\ge\rho_0 T/100$ impose it for all pairs within the enlarged window, including feasibility. Use the same cover in that window and the fixed-window lower estimate at length $s$ with multiplier $Zw^{-a}$. For bounded $s$ the deterministic step bound suffices. For the long pieces the windows are bounded in $W_s$ units and feasible for large $P$.

There are at most $C/w$ pieces of this length per group. Their joint failure is at most $C w^{-2}\exp[-c(Zw^{-a})^\theta]$. Summing over $s$ gives (B6.10) after decreasing its exponent. Also test that the conditional failure in each group is at most $c\eta(1+|p-r|)^{-2}$, with $c$ small enough to sum to $\eta$. Markov costs only a polynomial factor in $|p-r|$. The counting lemma applies with $m_0=1$.

An arbitrary subinterval is a union of whole pieces with at most eight of each length. Indeed only its two ends can cut the original intervals partially, and a maximal dyadic partition at either end uses at most two pieces of each length. Hence $\sum w^a\le C_\kappa$. If $D'$ is the sum of the diameters then the sum of upper bounds is at most $C_Z[1+\log(2+|X_{\rm start}|)+\log(2+D')]-4b_0D'$, which gives (B6.11). For the lower bound reserve a piece of length at least $\rho_0 T/100$, since shorter pieces together have length at most $16\rho_0 T/100$. Approach it from each prescribed endpoint by sites nearest the corresponding characteristic at all cuts. Consistent rounding gives feasible jumps and displacement error at most one on each piece. Join across the reserved piece and add the lower bounds. Restrictions of (B6.11) to a smaller interval use only that interval's counted layers, even if more layers entered the proof.

**Positions of the three paths, proved.** At an ordinary meeting use its two forward arms and the common backward path. At a successful source start the arms at the two children and the backward path at their common parent. Thus all three paths omit the changed transition. On most levels each stays within $C W_T$ of the line through its start for its first $8T$ steps. In particular the common site at $-4T$ and the two selected sites at $2T,4T$ belong to $|X|\le L_0$ for fixed $L_0$.

Here are details of the selection estimate. At all relevant sites the heights in each option in the old array differ from the ordinary heights by at most $C_D\log P$, off probability $O(P^{-D})$ for each fixed $D$. Indeed the change on the exceptional layer costs at most two plus the largest neighboring height increment on the preceding layer. Subsequent maxima preserve this bound. Use exponential tails by the stated spatial moment estimate followed by a polynomial union. For the two marks this estimate is uniform over $[0,9/8]^2$.

For every segment of one of the three arms of length $t\ge1$, put $U$ equal to its maximum distance from the line through its later endpoint divided by $W_t$. With the same probability convention its chronological centered score $S$ satisfies
$$
 -C_D\big[(\log P)^2+(\log P)\sqrt{1+U}\big]\le S/A_t\le C_D\log P-cU .
 \tag{B6.12}
$$
The upper bound is the full-length path estimate at its later endpoint. For the lower bound the score differs from the ordinary stationary height increment, after centering, by at most $2C_D\log P$. Split at the rounded characteristic on the earlier cut, using the stationary characteristic and spatial bounds there. The added height error divided by $A_t$ is at most $C_D\log P$ even at the shortest lengths, by (B6.3). Both estimates are imposed for all deterministic sites, pairs and lengths on the list, before path selection. Thus $U\le C'_D(\log P)^2$ and the same holds with twice this constant about the line through the other endpoint.

Fix a deterministic starting point $(i_*,t_*)$, a time direction $e_0=\pm1$ and sign $\sigma=\pm1$. For an arm $\pi$ write
$$
 Y(t)=\sigma\{e_0(\pi(t_*+e_0t)-i_*)-vt\},\qquad
 B_T(t)=W_T\big[(t/T)^{\kappa/2}+(t/T)^{1-\kappa/2}\big].
$$
Take the full forward durations and $P$ steps on the common backward path. Each duration $\tau$ lies between $P/4$ and $P^{K_0+1}$. We claim $Y(t)\le Z B_T(t)$ throughout these durations on most levels, simultaneously for all arms satisfying (B6.12).

We first record how to test a line $z+qt$ in these coordinates on $[h/2,4h]$, $h\ge2$ dyadic, for small $q>0$ and large $qh/W_h$. Put $d'=f'(v+\sigma q)$. Uniformly for $q$ sufficiently small and some $\kappa_1>0$,
$$
 qh/W_{4h}(d')\ge c(qh/W_h)^{\kappa_1}.
 \tag{B6.13}
$$
Take the largest $u$ with $q\le a_0 W_u/u$. It exists for small $q$ and is finite by (B6.3). Consecutive ratios are bounded, so $q\asymp W_u/u$. Since $W_s/s\le C W_h/h$ for $s\ge h$, one has $u<h$ when $qh/W_h$ is large. The local slope comparison gives $W_u(d')\asymp W_u$. Use (B6.3) at $d'$ for the lower bound $qh/W_{4h}(d')\ge c(h/u)^{\kappa_1}$, and at $d$ for $qh/W_h\le C h/u$. Only slopes of velocities in a fixed small neighborhood of the original set are used.

Take the ordinary rightmost geodesic, in chronological order, between the stations nearest the given line at the two cuts. Its displacement is $(7h/2)(v+\sigma q)+O(1)$. By the fixed-pair lower estimate and the path upper estimate at $d'$, the probability that it deviates from this line by more than $\delta_0 qh$ is at most $C_{\delta_0}\exp[-c_{\delta_0}(qh/W_h)^\nu]$ for some $\nu>0$ and every fixed $\delta_0>0$. This includes rounding by (B6.13). Only weights on the stated interval enter this test. The same argument works when tracing the arm backwards. Two chosen paths cannot have one strict order at the two extreme cuts and the opposite strict order inside, since they would meet twice and have to agree between meetings.

Suppose $M=\max_{1\le t\le\tau}Y(t)/B_T(t)>Z\ge1$. A maximizing time $t$ satisfies $t\ge Y(t)>B_T(t)\ge c T^{(1-\kappa)/2}$, so (B6.12) applies to the prefix to that time. Also $t<\tau/4$, since for later times (B6.12) on the whole arm bounds the ratio by $C_D(\log P)^2(T/\tau)^{\kappa/2}=o(1)$. Take $h=2^p\le t<2h$. The tangent to $M B_T$ at $t$ has slope $q$ satisfying
$$
 (\kappa/4)M B_T(h)/h\le q\le Y(t)/t\le C_D(\log P)^2t^{-\kappa}=o(1).
$$
At $h/2$ and $4h$ its gap above $M B_T$ is at least $4c_1 M B_T(h)$, where $4c_1$ is the positive minimum of $x^a+ax^{a-1}(y-x)-y^a$ over $x\in[1,2]$, $y\in\{1/2,4\}$ and the two exponents $a$ of $B_T$. Lower the tangent by $2c_1 M B_T(h)$.

~~~
    h/2                t                 4h
     o                 x                  o
        \            /   \              /
           \      /          \       /
              +                  +
           /      \          /       \
        /            \   /              \
     x                 o                  x
~~~

Figure 1. The circles show the comparison path near the lowered tangent. The crosses show the tested path. Reversal at the middle cut would force two meetings.

For $m=2^j Z$, $j\ge0$, $m\le M<2m$, put $U=m B_T(h)$. Round the lowered intercept and slope down to multiples of $\delta U$ and $\delta U/h$, with $\delta<\min(\kappa/32,c_1/10)$. The total error is at most $5\delta U$. The lists have bounded size per $j$ since the intercept and slope are bounded by $C U$ and $C U/h$. Keep slopes $q'$ between $\kappa U/(8h)$ and the small fixed upper threshold in (B6.13), testing at tolerance $c_1 U/2$, at least a fixed multiple of $q'h$. For large $P$ the matching line is on the list. A successful test would force the prohibited orders. Since by (B6.3)
$$
 q'h/W_h\ge c\,m B_T(h)/W_h\ge c' m\,2^{\kappa|p-r|/2},
$$
summing the error over $j$ gives (B6.10). Use four residue classes for the closed layer intervals indexed by $p$. Only test those lying in the observed time range. The needed ones all lie there by the choice of $t$. Both signs and $B_T(8T)\le16 W_T$ give the claimed positions, including the offsets of each starting site from the cell center.

**Quantifiers for all tests, proved.** There are $O(P^{2(K_0+2)})$ candidate sites and the same bound for the number of source summands. The sites in the deterministic lists needed for (B6.12) lie in the square of coordinate size $3P^{K_0+4}$, so pairs and a length number at most $C P^{5(K_0+5)}$. Take failure powers larger than $E+12(K_0+5)$ before these unions. In the counting argument use $O_{K_0}(\log P)$ groups. At a source use both possible parents and both children. Each success density on the underlying product experiment integrates in the marks to at most one before imposing success, for either kind of marks. Thus a further union over sources is permissible. Fresh conditional tests use deterministic cells before selection. This proves all assertions about most levels. The same proof works with nearby velocities confined to an open nonsaturated region, because the tangent slopes just used tend uniformly to zero on the arms satisfying (B6.12).

## 4. An exterior interval and two paths around the cell

**Choice rule, proved.** At every step the chosen predecessor is nondecreasing in the station. At the two special sites the same ordered parent list is used, including at equality. The selected path to a terminal is rightmost at every earlier cut among all its optimizers. Indeed, comparing one step at a time, a smaller child cannot choose a larger optimal parent than the selected predecessor of a larger child. The two special children have the same maximizing parent set. This proves the assertion by induction. Splicing shows that every subpath is the rightmost optimizer for its own endpoints. Across a rectangle with kernel $a(i)+b(j)$ the largest maximizing entrance at given input heights is therefore independent of the exit. These facts will also be used when some weights are atomic.

On the top cut let $\Delta(l)$ be the raw continuation score from $l$ to $Y_-$ minus the one to $Y_+$. It is nonincreasing by intersection and exchange of crossed paths. Take bracket sites $l_-,l_+$ nearest the positions $-L_*,L_*$ to be fixed below. Define
$$
 Ag=\Delta(l_-)-\Delta(l_+),\qquad A=A_T .
 \tag{B6.14}
$$
Use $g=0$ if one continuation is infeasible. On a meeting in the cell or a success there, the selected arms at the top are distinct and ordered, say at $p_-<p_+$. A meeting above the split would give equal ancestors at the split. Testing the opposite continuations shows that the actual raw terminal difference is in $(\Delta(p_+),\Delta(p_-)]$ whenever all are feasible. Equality at the lower end would give the left terminal an optimizer through $p_+$, contradicting its rightmost choice. In particular $g>0$ if the bracket is feasible and both sites lie in it, since the feasible continuations on that cut form intervals. Each bracket and $g$ are exterior data.

**The boundary prices, proved.** An **old realization** means a meeting or a successful source in the cell with the actual positions just estimated at $-4T,2T,4T$, (B6.11) on the old ordinary array, and the $C\log P$ bound comparing old options with the ordinary heights. Require that the integral in (B6.5) restricted to these conditions be positive for at least one of the two laws. On the fine band one may include the analogous shifted integral for the fixed shifts under consideration. This is a measurable test. On the set where all such integrals vanish the mass of actual outcomes meeting the requirements is zero, by Fubini. Thus it passes on most levels. In deriving deterministic conclusions fix one such realization. No measurable choice is needed.

Subtract the plane from old heights to obtain $Z^*$ in option $*$, ordinary or with one source. Write $Z$ for the selected option, $Z^o$ for the ordinary one, $p$ for the common site at $-4T$, $q_Y$ for the selected site at $4T$ on the way to $Y$, and $P_0=Z(p)$. We have $Z(q_Y)-P_0\le C A$. Indeed (B6.11) with $\xi$ replaced by $\xi/2$ implies for every old option
$$
 e\le C'-b_0\operatorname{diam}X+\xi |X_{\rm start}|,\qquad
 0<\xi\le b_0/100,\quad b_0\le1/2.
 \tag{B6.15}
$$
Split before and after a changed step of cost at most $C/A$ and diameter at most $2/W$. The second starting modulus is bounded by the initial one plus the first diameter and $2/W$. This gives (B6.15) by the spare diameter penalty.

For $|s|\le2T$, $|X|\le D+2$, test the ordinary kernels from $p$ to $z$ and from $z$ to $q_Y$. Both have duration at least $2T$, so (B6.11) with a fixed window containing these points yields
$$
 P_0-CA\le Z^o(z)\le Z^o(q_Y)+CA .
$$
The old height differences between options are $O(\log P)=o(A)$. With $K^*$ denoting the old centered kernel, put
$$
 P^*(z)=\frac{Z^*(z)-P_0}{A},\qquad
 R_Y^*(z)=\frac{K^*(z,Y)+P_0-Z(Y)}{A}.
$$
It follows that $|P^*(z)|\le B_0$, $R_Y^*(z)\le B_0$ and $|Z^*(Y)-Z(Y)|\le A$ for some $B_0$ depending on $D,L_0$. For the second bound use $P^*+R_Y^*\le(Z^*(Y)-Z(Y))/A$. At the top the continuations are independent of the option and the filling. Testing through $q_Y$ gives $R_Y^*\ge-B_0$ there, with feasibility. If the selected option is ordinary then the same argument gives this lower bound throughout the window for ordinary continuations. With $D>L_*+3$ and $L_*>L_0+1$ this proves $0<g\le4B_0$.

In a new filling of $B_c$ in option $*$ measure a terminal candidate's height by adding the initial height, subtracting the plane and $Z(Y)$ and dividing by $A$. A path missing the closed box scores at most one. Otherwise let $z_1$ be one step before first contact, using that contact itself if on the bottom, and $z_2$ the last contact. Its value is at most
$$
 P^*(z_1)+e(z_1\text{ to }z_2)+R_Y^*(z_2).
 \tag{B6.16}
$$
The two exterior pieces are available in the old array in the same option. This matters because the changed parent rule extends to the left beyond the box. The marked arrivals are inside, and every changed weight through first contact is counted in the middle. Lateral cuts are within $2/W$ of the corresponding face. At an interior target the corresponding bound for the centered height relative to $P_0$ uses only the first two terms, with $z_2$ the target. For a bottom-to-top path both exterior terms are attainable by concatenation. The same reasoning works after drawing the fresh marks separately, using the same source in the old comparison, since the exterior pieces use neither mark.

**Geometry, proved.** For a small fixed dyadic $\delta<1/64$ let
$$
 a_*=T/16+\delta T,\qquad r_*=T/16+\delta T/2,\qquad I=[-a_*,a_*],
 \qquad H=\{|s|\le T/16+\delta T/4,\ |X|\le\Lambda+1\}.
$$
All cuts are integral for large $P$. The cell and both marks of every source in it lie inside $H$. Choose the principal lag $l$ so $2\cdot8^{-l}<\delta/8$ and $D8^{-l}<1/4$. By nesting, the closed box of each descendant at this lag lies inside $H$ with a lattice step to spare.

~~~
                    two output windows
         a*    ·                     ·
                  \               /
         r*    |---------------------|
               |     +---------+     |
               |     |    H    |     |
               |     +---------+     |
        -r*    |---------------------|
                  /               \
        -a*              ·
                    input window
~~~

Figure 2. The two outer paths span $I$. They bound the region used at the middle cuts. The connections from and to the two end cuts avoid $H$.

On weights outside $H$ require the following tests. Impose the ordinary upper bound (B6.11) with coefficient $\xi/2$ on paths in $I$ avoiding $H$. The argument for (B6.15) gives that bound for each option on such paths, irrespective of the filling of $H$. For each line $X=\pm R$ require ordinary connections confined within $R/4$ of the line at cost at most $C_0$ for every two sites within distance two of it on cuts of $I$ at least $\delta T/2$ apart. Take $R>4(\Lambda+3)$ and $D>2R$. In every option form one path near each line across $I$ from and to the nearest stations. If a changed step intervenes, then insert a stay at the station nearest the line just before that step. The ordinary legs have length at least $\delta T-1$. Call these paths the **walls**. Every segment of a wall scores at least $-C_w$, where
$$
 C_w=2C_0+1+2(C'+2\xi R)
$$
by subtracting (B6.15) on the complementary pieces.

No path crosses a wall without meeting it. At the changed step the only reversal without a meeting is between the two special children, far from either wall. Any excursion outward from a wall back to it reaching $|X|>D$ avoids $H$ and scores at most $C'+2\xi R-b_0(D-2R)<-C_w$ for $D$ sufficiently large. Replacing that excursion by the wall improves the score. In particular every optimizer across $I$ with endpoints in $|X|\le2$ stays inside the box.

Let $\mathcal B^*$ be the larger of zero and the best score across $[-r_*,r_*]$ inside the box with both ends in $|X|\le2R$. It depends only on the box and the option, with no choice of walls. Require also ordinary connections in the box at cost at most $C_1$ from every prescribed site in $|X|\le2$ at $-a_*$ to each site in $|X|\le2R$ at $-r_*$, and likewise from $r_*$ to $a_*$ in the other order. These connections avoid $H$. Every pair in $|X|\le2$ across $I$ has a trial scoring at least $\mathcal B^*-2C_1-C_w$, since a wall supplies a trial if the free maximum is negative.

For a path portion in $I$ with each endpoint on an end cut or within $2/W$ of a lateral face, one has
$$
 e\le \mathcal B^*+C_I-b_0|X_{\rm end}-X_{\rm start}|+\xi|X_{\rm start}|,
 \quad C_I=2C_1+2C_w+2C'+2\xi R+4b_0R+2 .
 \tag{B6.17}
$$
Indeed cut at its first and last visits between the walls in $[-r_*,r_*]$. A first visit later than $-r_*$ must be on a wall, as must a last visit earlier than $r_*$. Replace excursions beyond the box between these visits, and extend along the walls where needed to the two cuts. This bounds the intervening score by $\mathcal B^*+2C_w$. Both remaining pieces avoid $H$, including their cut endpoints, by the margins of the walls and cuts. Apply (B6.15) to them, observing that the second begins at distance at most $2R$ from zero and the omitted displacement is at most $4R$. If there is no visit, then use (B6.15) alone. This proves the estimates for every filling of $H$.

The two wall tests and the connector tests concern only fresh sites outside $H$. Their joint product failure can be made below $0.005$. In an independent extension use the fixed-window lower bounds at the two translated lines to fix $C_0$ before $R$. By (B6.4) take $R$ large for confinement. Then fix $C_1$ from the lower bounds and take $D$ large for confinement of the connectors. Each error here can be made below $10^{-4}$. For the avoiding upper test require conditional failure below $0.005$, available on most levels by (B6.11) and restriction to fewer paths. Thus the joint requirements on $I$ have probability at least $0.99$ given a passing exterior. In particular no condition has been placed on a hidden descendant.

## 5. The ordinary upper bound

**Changes at a descendant, proved.** In this paragraph use an actual ordinary meeting and require ordinary versions of the previous wall bounds with positions near $\pm R$. To obtain them on most levels first fix $C_0$ for the prescribed wall endpoints by the translated lower test (B6.11). Use the ordinary upper test at zero with its constant fixed independently of the lower test window. This upper bound confines the paths within $R/4$ if $1+(C+C_0+\xi(R+1))/b_0<R/4$. Increase $R$ before fixing $C_1,D$. Include the ordinary lower bound from all sites in $|X|\le2R$ at $r_*$ to the station $q$ nearest zero at $2T$, increasing $C_1$ for this connection.

A bound independent of the large-window price constant $B_0$ is needed. At a principal level $i$ take the nearest earlier principal level $j$ with $W_j\ge(D+3)W_i$. Discard at most $O_D(1)$ initial levels with none. One has $W_j\le C_L(D+3)W_i$ by (B6.3). The region $|s|\le2T_i$, $|X|\le D+2$ lies in the earlier window of time radius $2T_j$ and fixed spatial radius $\Lambda+5$ by nesting and the slope rounding bound. Apply the two-sided ordinary continuation estimate of §4 in that fixed window with its own pin, using radius $\Lambda+5+L_0$ in (B6.11). Consequently differences of continuation prices at each pair of current points for the same terminal are at most $C\sqrt D$ in current units, by $A^2\asymp W$. The constant is independent of $D$. Each earlier index is used a bounded number of times independently of $D$, since possible current widths lie within a factor $C_L$ and decrease by factors at least eight. Choose the frequency loss for the earlier tests smaller by this multiplicity.

Consider an arbitrary change of the lag-$l$ descendant box preserving a first meeting in that descendant. From the last visit $p$ of each arm between the walls on $[-r_*,r_*]$, follow the wall if needed up to $r_*$ and connect to $q$, then to its terminal $Y$. After $p$ this trial and the actual arm use only unchanged arrivals. With $p_2$ the last closed-box contact, optimality gives
$$
 e(p\text{ to }p_2)\ge -C_w-C_1+R_Y(q)-R_Y(p_2)\ge-C_w-C_1-C\sqrt D.
$$
Apply the old ordinary upper bound to the unchanged segment. Since $|X(p)|\le2R$, this segment stays in $|X|\le C_4\sqrt D$ with $C_4$ independent of $D$. Hence $p_2$ is on the top for $D$ large, since a last contact below the top would be near a lateral face. Take $L_*=\max(L_0+2,C_4\sqrt D+2)$ on the principal band, $L_*=L_0+2$ on the fine band and $D>L_*+3$. The preceding applications need only a fixed interval of slopes. No earlier-scale bound is required for the fine band.

**Estimating a probability by the interval length, proved.** On $[T,3T/2]$ all these possible changed arms are disjoint ordinary chosen geodesics staying in $|X|\le C_4\sqrt D$. Require that each such pair lies in the inner halves of some member of a fixed finite list of pairs of disjoint tubes on a common subinterval of duration comparable with $T$. To see this, take a separation $\delta_1\in(0,1)$ supplied by the fixed-accuracy separation estimate. By the lower bound for full scores and (B6.4) on complementary pieces, all subpaths have a common lower bound on an event of arbitrarily high probability. Then (B6.4) confines all pieces of relative length at most $\epsilon_1$ to diameter below $\delta_1/100$ for small enough fixed $\epsilon_1$. Divide the time interval into such pieces of comparable lengths and use center mesh $\delta_1/100$ and radius $\delta_1/8$ on them. Keep only disjoint pairs. Their extent is at most $C_4\sqrt D+2<D$. Require also the unrestricted lower bound $-C A$ between every pair on the two cuts of each listed tube in the tube windows. After the list is fixed this has arbitrarily small failure by the lower estimate. These tests involve only layers at distances comparable to $T$ from the cell. They hold on most levels and survive every descendant change.

Let $\mathcal T_i$ be the combined ordinary test just used at $i\le J-l$, including the old positions, the earlier-scale test and all actual tests of this section, and excluding flags and discarded indices. With $\mathcal H_i$ the report sigma-field define
$$
 E_i=\{\mathbb P(\mathcal T_i\mid\mathcal H_{i+l})>0\}.
$$
This event contains $\mathcal T_i$ almost surely. By the finer conditional integral there is a witness with the same descendant, exterior and input. Apply the preceding change-of-filling argument to the witness with the actual descendant weights. On $E_i$ the actual pair therefore uses a listed tube pair and, when the bracket is feasible, its terminal difference lies in the interval in (B6.14). The unrestricted lower tests hold on the actual array as well. It is essential here that the witness has the same finer exterior.

On a passing parent report with feasible continuations, $a_i\mathbb P(E_i\mid\mathcal H_i)$ is the fresh product probability of the reported meeting and $E_i$. Fix a listed pair and assignment, and condition on all except one tube's counted sites. The other terminal optimum equals its restricted value on occupation, now fixed. The first terminal optimum equals the maximum through the remaining tube with entrance heights and exit prices evaluated directly using the pinned initial profile and the frozen layers. These are fixed prices after removing the plane, with no random normalization from the old realization. Omit infeasible continuations. If either list is empty then occupation is impossible. The first maximum $V$ is constrained to an interval of raw length $Ag$. Moreover $V$ minus the sum of its maximal prices is at least $-CA$ by testing those two sites with the unrestricted kernel. That trial is valid for the unrestricted optimum, which equals $V$ on occupation. Drop all conditions except these last two constraints. The upper density bound of §1 at the tube duration, with comparable scale, now gives probability at most $C'g$. Sum over the fixed list to obtain
$$
 a_i\mathbb P(E_i\mid\mathcal H_i)\le C''g .
 \tag{B6.18}
$$

The variables $\mathbf1_{E_i}-\mathbb P(E_i\mid\mathcal H_i)$ are bounded martingale differences within each residue class modulo $l$. Exponential Markov for their partial sums, or the conditional bounded differences inequality, bounds a deviation by a fixed positive fraction of $J$ by $C e^{-cJ}$. Since $\mathcal T_i$ holds on most levels, the sum of $1-\mathbb P(E_i\mid\mathcal H_i)$ is at most an arbitrarily small fixed fraction of $J$ off probability $C P^{-\eta_1}$ for some $\eta_1>0$. A conditional probability below $1/2$ costs more than $1/2$ in this sum. Thus on all but a prescribed small fraction of the principal levels, with the same error, unflagged passing reports satisfy $a_i\le C_a g_i$. The constants in this assertion do not involve $\zeta$.

## 6. Two common paths through the cell

For two principal reports at one level translate the boxes to agree. The initial heights and fixed exteriors may differ. Draw the same fresh sites in both boxes. A source option is matched by translation with identical mark values. We first describe an event on the lower part of this array. It depends only on the fixed exteriors and fresh arrivals outside $H$.

**A meeting inside the ordinary cell, proved.** First choose parameters for a separate high-probability test on the ordinary full filling of $I$, to be used only for positivity. Put $I_{\rm in}=[-T/16+\delta T,T/16-\delta T]$. Across $I$ and $I_{\rm in}$ require all ordinary box geodesics with endpoints in $|X|\le1$ to stay in $|X|\le C_m$. For paths across $I$ require also that each end piece of length $2\delta T$ have diameter below $z_0/4$, and for $I_{\rm in}$ require additivity of the box kernel between both windows $|X|\le3z_0$.

These events have joint probability at least $0.90$ under the fresh box law. Indeed, in an independent extension the two lengths are uniformly comparable to $T$. Take $C_m$ from the full-score lower bound and (B6.4) for failure below $0.02$. Choose $\Lambda>10(C_m+1)$ a power of two. Take $0<z_0<1/4$ small for additivity, whose failure probability is at most $C(z_0+W^{-1})<0.04$ for all large $P$. Finally decrease dyadic $\delta$ for the end pieces, using (B6.4) and the lower bound obtained by subtracting the complementary upper score. This gives both diameter bounds with failure below $0.03$. Take $D>C_m+1$. On these events the required box kernels equal the full kernels since all relevant optimizers stay in the box. In the presence of ties it suffices for confinement here to bound all full optimizers, as (B6.4) does.

**The lower part of the box, proved.** Use the following consecutive intervals starting at $-2T$. A **reward** means the short-interval test of §1 with tube radius $\alpha_0$. Use windows of radius $2\alpha_0$ about the indicated centers for price lists and additive rectangles. This contains the reward ends after rounding. Write $a_*=T/16+\delta T$ as before.

| Interval | Length | Centers |
|---|---|---|
| Initial connection | $2T-a_*-2\tau-T/4$ | $0$ |
| Reward | $\tau$ | $0$ |
| Additive rectangle | $T/4$ | $0$ |
| Reward | $\tau$ | $0$ |
| Central interval $I$ | $2a_*$ | |
| Paired reward | $\tau$ | $-z_0,z_0$ |
| Additive rectangles | $s_r$ | $-z_0,z_0$ |

Write $J_0$ for the output window at $s_0=-a_*-\tau$ of the first rectangle, $J_L,J_R$ for the two output windows at $s_1=a_*+\tau+s_r$ of the last rectangles. Take $s_r/T<1/16$, $\tau/T<1/256$ and $2\alpha_0<z_0/8$. Impose (B6.15) on each of the initial connection and the first rectangle, with lower bounds on all required pairs there including the bottom center. Let $C\ge2$ bound their constants, $C_I$ and the constants of (B6.15). Choose $D$ large enough to confine the relevant optimizers on both intervals by their upper and lower bounds. Set $B=100(1+C+B_0+D)$. On the last connection impose (B6.15) with constant one, lower bound $-1$ on every same-side pair and upper bound $<-200B$ for opposite-side connections. This also confines the same-side optimizers within the box. Require additivity on the three indicated rectangles. All these kernels between the required same-side windows therefore agree with the box kernels. On $I$ impose just the tests outside $H$ of §4.

Take gain $F_0>100B$, penalty two, coefficient $\xi$ and mismatch at most one on the rewards. Write $f_0,f_1,f_L,f_R$ for the respective free maxima, and
$$
 P_\Sigma^*=f_0+f_1+f_L+\mathcal B^* .
$$
A path uses a reward if it spans its interval, visits a core and stays in its tube. Its score there is at most $f+2b_0\alpha_0-b_0|\Delta X|$. Every other reward portion in the middle piece of (B6.16) has score at most $1-b_0|\Delta X|+\xi|X_{\rm start}|$. Indeed an endpoint cutting a reward strictly inside its interval is within $2/W$ of a lateral face, hence outside its tubes. Apply the avoidance or excursion estimate. Similarly a partial piece of $I$ is covered by (B6.17).

For the portion of (B6.16) through $s_1$, including the version ending in one of the three windows, each start has modulus at most $D+1$ plus preceding absolute displacements. Since $7\xi<b_0/2$, summation gives
$$
\begin{aligned}
 e_{\rm pre}&\le \sum_{\rm used}f+\mathcal B^*\mathbf1_{\{I\text{ visited}\}}
                 +4C+10+7\xi(D+1)-(b_0/2)|\Delta X_{\rm pre}|\\
 &\le P_\Sigma^*+B-(b_0/2)|\Delta X_{\rm pre}|.
\end{aligned}
\tag{B6.19}
$$
Use zero for the empty portion. A trial for each site of $J_0$ starts near zero at the bottom and takes the first free maximum. Including the entrance price it scores at least $f_0-2C-B_0$. For a site of either final window take the first two free maxima, the central trial from §4, and the corresponding last maximum. It scores at least $P_\Sigma^*-3C-B_0-2$. All these connections exist because the reward endpoints are in the corresponding windows. A candidate to $J_0$ missing the first reward gets no reward or central term in the first bound of (B6.19). For either final window a missing reward costs at least $F_0-1$ against the sum in $P_\Sigma^*$. Both losses exceed the remaining errors even allowing entrance price $B_0$. An opposite crossing on the last connection costs $200B$ after applying (B6.19) up to that connection. Consequently all optimizers take the specified rewards and sides. The heights in the final two windows, after subtracting the plane and $P_0$ and dividing by $A$, differ from $P_\Sigma^*$ by at most $B$.

The differences on $J_0$ are those of the column term of the first additive rectangle and are common to the two experiments. From $J_0$ onward the forced optimizers to both final windows stay in the shared box, by the rewards, the confinement in §4 and the confinement of the last rectangles. Hence from these common differences the reference paths from the sites nearest $-z_0,z_0$ at $s_1$ agree back to $s_0$ for both exteriors. Write $U^*,V^*$ for their normalized heights and $m^*=U^*-V^*$. The difference is common and has modulus at most $2B$, for each option and filling separately. On each final window all sites share the same selected ancestor at the input of the last rectangle. Their relative heights $r_p$ from the reference on their side have modulus at most $2B$ and depend only on that last additive matrix. In particular these lists use neither the hidden filling nor the option.

If the separate ordinary meeting test above holds, then the reference paths across $I$ begin near zero and end near opposite centers, by the rewards. On the inner cuts both are in $|X|\le3z_0$ and on the upper one they are distinct by the end-piece diameters. They coincide at the lower one. Indeed both chosen entrances lie in its window and all cross trials in the box are available. Additivity makes the largest maximizing entrance the same at both upper sites. Thus the first meeting backwards occurs within the two inner cuts and in $|X|\le C_m$, strictly inside the cell.

**Probability and order of choices, proved.** Choose the meeting constants first. For a prescribed frequency loss choose $L_0$ and the ordinary constants on fixed windows, then $R,C_1,C$ and the exit constants of §5, then $D$, then $B_0$ for the full boundary window, and $B$. The initial connection has length greater than $T$ regardless of $\tau$, so its constants can be fixed before $\tau$. At $s_r/T$ a sufficiently small fixed dyadic fraction, (B6.4) gives the last upper requirement and the opposite penalty with arbitrarily small product error. Indeed for a fixed large multiplier the positive term is at most $1+\xi |X|$, and the opposite displacement is at least $z_0$. The lower bound $-1$ on both same-side pairs follows from the fixed-window lower estimate at $s_r$ and $A_{s_r}/A\le C(s_r/T)^{\kappa/2}$ provided $2\alpha_0 W\le W_{s_r}/4$. Choose the suffix parameter $N$ in §7 next, then $\alpha_0$ small for all these conditions and for all additivity probabilities by the small-rectangle bound. Choose $F_0$ for both parts and then the duration $\tau$ from §1, small enough for the suffix. All estimates preceding the choice of $\tau$ are uniform over the stated duration ranges.

Require positive old mass with the stated old tests, the conditional tests on $I$ of §4, the reward exterior tests, the suffix exterior tests below and conditional probability at least $0.99$ on each of the other three ordinary intervals in the table. These define the **passing exterior tests**. The wall and connector tests in $I$ are entirely fresh and their failure probabilities have no exterior dependence. Apart from (B6.11) and the old-array tests, the remaining exterior conditions use layers at distances in $[\delta T/2,3T]$ from every possible recorded time in the cell. Fix the required product error for their union from the counting lemma before taking $s_r/T,N,\alpha_0,F_0,\tau/T$. The error for the three ordinary intervals is made arbitrarily small before conditioning, and Markov costs a fixed factor. For the suffix the total error over all connections tends to zero as $N$ increases. After fixing $N$, take the reward exterior errors sufficiently small for their finite union. Thus all assertions of most levels apply with principal constants independent of the fine-band exponent.

For one or two passing exteriors, let $\mathcal E$ be the event on the lower part requiring these interval tests in all the exteriors, using the same fresh draws. It avoids $H$ and is visible in every refinement at lag $l$. Write $\Pi$ for the common full product law up through $s_1$. In this full draw the two tests on $I$ outside $H$ jointly with the separate ordinary meeting test have probability at least $0.88$ by the union bound. Each other ordinary interval passes for both exteriors with probability at least $0.98$, and each reward interval does so with probability at least $p_r>0$ by §1. Independence of counted layers proves
$$
 A_*:=\Pi(\mathcal E,\ \text{ordinary reference meeting in the parent cell})
 \ge p_*:=0.88(0.98)^3 p_r^3>0.
 \tag{B6.20}
$$
The meeting test has served only to estimate this integral. It is never imposed on a hidden filling of a finer report.

## 7. Comparing the two choices at a terminal

**Lemma, proved under the preceding estimates.** For each passing exterior, after fixing the visible data through $s_1$ on $\mathcal E$, one can first impose requirements of probability at least $c'>0$ on part of the remaining fresh layers. For every such draw there are numbers $c_-<c_+$ with $|c_\pm|\le7B$ and $c_+-c_-\ge g$. On the rest of the fresh layers a restricted probability measure, without renormalization, gives a scalar $X_*$ whose law dominates $c\,dx$ on $[-10B,10B]$. All these choices are functions of the stated visible data and fresh suffix weights only. On the restriction the terminals choose opposite sides exactly if
$$
 c_--m^*<X_*\le c_+-m^*.
 \tag{B6.21}
$$
In this case they follow the two indicated reference paths back through the time range of the cell. Otherwise there is neither a meeting in the cell nor a success there.

**The intervals, proved.** Put $K_1=100B$ and take a sufficiently large integer $N$. Between $s_1$ and $2T$ use $2N+2$ paired rewards separated by $2N+1$ connections with lengths differing by at most one and comparable to $T/N$. The reward centers are $\pm z_j$, $0\le j\le2N+1$, where $z_j$ interpolates linearly from $z_0$ to $L_*+1$. Use radius $\alpha_0$ for the rewards and $2\alpha_0$ for their windows. On each connection use tubes of fixed radius $r_0<\min(z_0/8,1/32)$ centered at the preceding centers, inside the box. Each tube contains both adjacent same-side windows in its inner half for $N$ large, then $\alpha_0$ small. Integer rounding errors are $O(1/W)$.

~~~
   paired       paired       paired       paired       paired       paired
   reward       reward       reward       reward       reward       reward
      0 --- A1 --- 1 --- C2 --- 2 --- A3 --- 3 --- C4 --- 4 --- A5 --- 5
~~~

Figure 3. The sequence for $N=2$. The odd connections $A$ are additive on each side. The even connections $C$ are sampled last.

Require gain $F_0\ge10^5 N K_1$, mismatch at most $1/(2N+2)$, coefficient $N^{-3}$ and penalty two on each paired reward. The duration $\tau$ is chosen so that all suffix rewards together occupy less than a quarter of the suffix. On each connection require the following.

* Every portion satisfies $e\le1-|\Delta X|+N^{-3}|X_{\rm start}|$. Between the indicated windows, every opposite crossing or same-side excursion out of its tube scores below $-100K_1$.
* On each same-side pair of windows the restricted and unrestricted kernels agree. Their entries in $A$ units have modulus at most $K_1/N$ on even connections and at most $N^{-2}$ on odd ones. The latter matrices are additive.

Given these requirements a terminal optimizer uses all suffix rewards, staying on a single side with all its connections inside the corresponding tubes. To see this let $Q_0$ be the sum of the left free reward maxima in the suffix. On either side a trial through the free maxima, with the corresponding profile at $s_1$ and the final exterior price, has normalized value at least $P_\Sigma^*+Q_0-2K_1>1$. The total same-side connector cost is at most $K_1+2$ and the mismatch at most one. Thus an optimizer meets the box. On the portion in (B6.16) use (B6.19), the connection inequalities and the reward bounds as before, with penalty coefficient one on the displacement of each reward. In detail, a used reward contributes at most $f+2\alpha_0-|\Delta X|$ and every other portion at most $1-|\Delta X|+N^{-3}|X_{\rm start}|$. A partial cut inside a reward at a lateral face is outside both tubes. Each starting modulus is at most $D+1$ plus the net absolute prefix displacement and the preceding absolute suffix displacements. Taking $(4N+3)N^{-3}\le\min(b_0/4,1/(D+1))$ absorbs these terms and gives the upper bound
$$
 P_\Sigma^*+\sum_{\text{used suffix rewards}} f+B+2B_0+4N+4 .
$$
Missing a suffix reward loses at least $F_0-1$ relative to $Q_0$. Once all are used the path visits the first input window and the final top window. A switch or excursion loses at least $100K_1$ while all other connectors contribute at most $K_1+2$ and the two end corrections have modulus at most $B+B_0$. This proves the assertion. In optimizing on either side we may therefore take exactly the value obtained by concatenating paths confined to the stated tubes, with arbitrary feasible endpoints in their windows. Such paths are trials, and a true optimizer is among them.

**Probability of the tests, proved.** Write $h$ for one connection length. As $N$ increases, the center shift in local widths is at most $C(L_*+1)N^{-\kappa}$ and $A_h/A\ge cN^{-1/2}$ by (B6.3). Take $N$ large and then $\alpha_0$ small so that the pairs on each side are in fixed windows in local widths. Every pair communicates inside the tube for large $T$, since $W/h=o(1)$ at fixed $N$ and rounding down along the straight segment preserves legal steps. The failure of the first requirement is at most $N^{-40}$ under the product law by (B6.4) at scale $T$ with a sufficiently large logarithmic power multiplier. Indeed $N^{-\theta}(\log N)^C$ times $\log(2+y)$ is at most $1+N^{-3}y$ for large $N$, by $\log(2+y)\le C'\log N+N^{-3}y$. The diameter coefficient grows as $cN^\theta$ and every crossing or excursion has diameter at least $r_0/2$ with bounded starting position. Also require oscillation at most $N^{-2}/4$ in $A$ units on both full same-side rectangles and additivity on odd ones. For fixed $N$ the spatial estimate and the bound $C(4\alpha_0 W+2)/W_h$ on additivity failure make their joint failure below $2N^{-40}$ by decreasing $\alpha_0$ and increasing the threshold on $T$. Require conditional failure of these tests given the exterior to be at most $N^{-16}$ per connection, at total exterior cost $O(N^{-23})$. No magnitude or score prescription has yet been imposed.

Conditional on the exterior the two restricted priced maxima are independent, since the tubes are disjoint and contained in the fresh box. The lower density estimate of §1 applies on $[-1,1]$ in $A_h$ units with a constant independent of $N$ large. Indeed the pair maximizing the prices has a trial above $2 A_h$ with fixed positive probability confined in a fixed multiple of $W_h$ about its line. This fits within the tube for large $N$ by $W/W_h\ge cN^\kappa$. For the low event use independent extension.

If a restricted priced maximum minus its two largest prices belongs to $[-1,1]$ in $A$ units, then at least one full entry is at least $-1$. The oscillation test then makes every full entry greater than $-2$. The excursion penalty forces all their optima into the tube, hence equality of both matrices. The priced variable is now between the smallest and largest entries, so the oscillation bound controls all entries about it. At each odd connection take a single prescribed pair of sites on each side and require its restricted entry of modulus at most $N^{-2}/2$ in $A$ units. Each prescription has probability at least $cN^{-2}$ by the price estimate, since $N^{-2} A/A_h\le C N^{-3/2}$ and $A/A_h\ge c$. The product lower bound less $N^{-16}$ is at least $c'N^{-4}$. Together with the oscillation and additivity tests this gives all odd requirements. Now fix the odd connections and paired rewards on their requirements. Their joint probability is bounded below at fixed $N$ by independence of counted layers and §1.

**A scalar with a density lower bound, proved.** On either side split each odd matrix $a(i)+b(j)$ at its two ends. The maximum of $u(i)+a(i)+b(j)+v(j)$ over a rectangle is the sum of the two separate maxima. In particular each even connection has its own fixed lists of prices, obtained from the two adjacent rewards and the neighboring halves of odd matrices, by optimization at fixed endpoints. Delete infeasible sites. Each list is nonempty since its reward has a free crossing. No list uses a terminal continuation, an input height at $s_1$, a hidden filling or another even connection.

Let $D_{\iota,Y}$ be the optimized route value on side $\iota=L,R$ with the even matrices replaced by zero, using $r_p$ at the first window and $R_Y$ at the last and excluding the reference height. Let $Y_{j,\iota}$ be the restricted priced maximum on connection $2j$ minus its two largest prices, in $A$ units. The optimized value on that route excluding the reference height equals
$$
 D_{\iota,Y}+\sum_{j=1}^N Y_{j,\iota}.
$$
Write $X_j=Y_{j,L}-Y_{j,R}$ and $X_*=\sum_j X_j$. The $X_j$ use separate intervals. Restrict their laws separately to the even requirements, without normalization.

Set $h_0=K_1/(2N)$ and take $N$ large so $h_0 A/A_h\le1$. On each side the priced law dominates $c\,dy$ on $[-h_0,h_0]$ in $A$ units. If both variables are here, then under the tests their matrices agree with the full matrices and have entries bounded in modulus by $h_0+N^{-2}/4\le K_1/N$. Independence before the tests yields a difference density at least $c^2 h_0$ on $[-h_0,h_0]$ by convolution on these two intervals. Consequently the restricted difference law dominates
$$
 \mu-\epsilon_j,\qquad
 \mu(dx)=c^2h_0\mathbf1_{[-h_0,h_0]}(x)\,dx,\qquad
 0\le\epsilon_j\le\mu,\quad \epsilon_j(\mathbb R)\le N^{-16}.
$$
Take $\epsilon_j$ to be the positive part of the deficit against $\mu$. One cannot directly subtract a fixed error from an arbitrarily short interval probability. Convolving the last two differences instead gives a density bounded below on $[-h_0,h_0]$ by $c^4h_0^3-2c^2h_0N^{-16}\ge c^4h_0^3/2$, by keeping $\mu*\mu$ and subtracting the two convolutions of one loss with $\mu$. For each $|x|\le10B$ integrate the first $N-2$ variables on $|X_j-x/N|<h_0/(8N)$. Each has mass at least $c^2 h_0^2/(4N)-N^{-16}>0$ there. The remaining argument has modulus at most $2|x|/N+h_0/8<h_0$. Fubini therefore gives the required lower bound on every Borel subset of $[-10B,10B]$ for the same restricted law.

**Signs, proved.** Set $c_Y=D_{R,Y}-D_{L,Y}$. The common pin and $Z(Y)$ cancel, so $c_Y$ is computable from the visible lists, the fixed first draws and the exterior continuations. Each route value with zero even matrices differs from its side's sum of free maxima by at most $2B+B_0+(N+1)N^{-2}$. Thus $|c_Y|\le7B$. Testing the left-side maximizer for $Y_+$ as a trial to $Y_-$ bounds $D_{L,Y_-}-D_{L,Y_+}$ below by the minimum of $R_{Y_-}-R_{Y_+}$ on the left outlet. The opposite test on the right gives the corresponding upper bound. These price differences equal $\Delta(p)/A$ plus a common constant. Since the outlets lie strictly beyond the bracket on their respective sides, $c_+-c_-\ge g$ by order. At $Y$ the left offer minus the right offer equals $m^*+X_*-c_Y$. At equality the rightmost rule chooses the right outlet. This proves (B6.21). On opposite sides the two paths agree with their reference paths from the last prefix rectangles backwards through $s_0$. On one side the two share an ancestor above the cell. This excludes both a first meeting in the cell and a success there. These deterministic statements hold even at equality.

## 8. Integrating before taking density ratios

**Both lower bounds, proved.** For one passing report, use (B6.20), then the first suffix draws and (B6.21) with the ordinary option. The interval has length at least $g$ and lies in $[-9B,9B]$ since $|m^*|\le2B$. This gives $a\ge cc'p_*g$ on either band.

For two passing principal reports with enough levels remaining, fix a descendant $c'$. In the reference measure (B6.6) its visible weights consist of the part up to $s_1$ outside $B_{c'}$ and the entire suffix. Impose $\mathcal E$ for both exteriors and the successful first suffix draws for the current report. All these restrictions precede the hidden integration. Denote by $\mathbb E_{\rm hid}$ the full product integral in $B_{c'}$. Let $M$ indicate an ordinary reference meeting in $c'$, $S_O$ indicate a reference success in the option at $O\in c'$ and $I_*(x)$ indicate (B6.21) at $X_*=x$ in the corresponding option. For every $z\ge0$ on the restricted suffix, the refined density difference is
$$
 D(x)=\mathbb E_{\rm hid}\left[
 \sum_{O\in c'}\int K_F(u,w)S_O I_O(x)\,du\,dw-z M I_o(x)\right].
$$
The subscript $o$ denotes the ordinary option. These reference tests are functions of the paths down to $s_0$. Each pair of marks is integrated anew, inside the summand for its own source. Formula (B6.21) is valid for every hidden filling, so the entire finer density has been retained on these visible draws. With $\mu_*$ the restricted scalar law,
$$
\begin{aligned}
 \int |D(x)|\,d\mu_*(x)
 &\ge c\left|\int_{-10B}^{10B}D(x)\,dx\right|\\
 &=c(c_+-c_-)
 \left|\mathbb E_{\rm hid}\left[\sum_{O\in c'}\int K_F(u,w)S_O\,du\,dw-zM\right]\right|.
\end{aligned}
$$
The length is independent of the option and hidden array. Bound it below by $g$, integrate the first suffix draws and the visible part up to $s_1$, sum over descendants and then move the absolute value outside. Recombining the product laws by (B6.6) gives
$$
 \int|b'-za'|\,dM_{\mathfrak h}\ge cc'g\,|B_*-z A_*|,\qquad
 B_*=\int_{\mathcal E}\sum_{O\in c}\int K_F(u,w)S_O\,du\,dw\,d\Pi .
$$
Each meeting and each source belongs to exactly one descendant. The translated cell, marks, fresh law $\Pi$, event $\mathcal E$ and reference decisions on that event are identical for both exteriors. Hence both masses $A_*,B_*$ agree, even if the imposed event depends on the pair. By (B6.20) we may use the common number $Q=B_*/A_*$ in (B6.8), with $c_*=cc'p_*$. Positivity of the numerator is not needed.

**Domination on the last principal report, proved.** At each fine level restrict the two-site law to passing reports with both actual top sites inside the bracket. For each source and all other variables fixed, on success the raw terminal difference is $u-w$ plus a fixed continuation difference because the common parent cancels. It belongs to the interval in (B6.14) of length $Ag$. Integrating in $u$ costs at most $Ag$ since $K_F\le1$. The number of sources in the cell is at most $CT^2$ by (B6.3), so the restricted density is bounded by $CT^2 A g\le C'T^2 A a$. The mass with no such fine level is $O(P^{-10})$ by §3 and the passing tests. For each last principal event, sum over the fine levels without choosing a stopping time. Since $A\le CT$, $T\le P^{9\zeta/5}$, this proves (B6.7) with $L_1=P^{6\zeta}$ and $\varepsilon=C P^{-10}$ for large $P$, using $C(\log P)P^{27\zeta/5}\le P^{6\zeta}$.

**The rate, proved.** Allocate a total failure fraction below $1/8$ per ordinary experiment to the passing tests and (B6.18). Discard the last $l$ levels. Thus at least $J/2$ indices pass jointly except with probability $C P^{-\eta_1}$ for fixed $\eta_1>0$, after decreasing it if necessary. For $J\ge c_J\log P$ put
$$
 \eta_*=\min(1,\eta_1,c_J\log\lambda/(2l)),\qquad
 \rho=\eta_*/8,\qquad 0<\zeta<\min(\gamma/16,\eta_*/48).
$$
This choice is possible because the principal tests, lag and contraction constant were fixed independently of $\zeta$. In (B6.9) the squared terms are bounded by $C[P^{12\zeta-\eta_*}+(\log P)P^{6\zeta-10}]$. This gives an initial total variation error at most $C P^{-\rho}$. Test at one and restore the age tails to obtain $|q_{k_1}-q_{k_2}|\le C P^{-\rho}$ for all $k_1,k_2\in[P,P^2]$. Every larger integer is covered by the successive intervals with initial points $P,P^2,P^4,\ldots$. The sum of the corresponding errors is $O(P^{-\rho})$, so $q_k\to q(d)$ at the stated rate. The masses are uniformly bounded since each fixed initial mass is bounded by (B6.2) and the stationary second moments.

**Reconstruction, proved.** Translate the grid with the left terminal, use $k_1=k_2=k$ and set $P=k$. On the initial report fill the missing box with zeros and evolve ordinarily to obtain $\widehat H$. Keep the ordinary flagged data unchanged. In the ordinary array the height error is at most $4T_0$ by nonexpansion, charging one unit for each layer with changed weights. In the marked law first compare with the ordinary array before zero filling. The changed step costs at most two plus the largest absolute neighboring stationary increment on the relevant polynomial cones. Its tail under the summed marked law is bounded by $\min(C,C n^C e^{-cu})$ at $u$, by the mass bound and a union over sources and sites. Its integral is $O(\log(2+n))$. The later updates are nonexpansive. Pinning at zero costs a factor two. Apply (B6.9) to $G(\mathcal Z_n(\widehat H))$ and restore the age tails using $\|G\|_\infty$. Since $T_0\le k^{9\gamma/20}$ and $9\gamma/20<1/16$, the normalized integrated error is bounded by $C n^{-7/16}$. For bounded $k$ the first term of (B6.1) alone suffices. This proves (B6.1) and summing (B6.2) gives its variance assertion.

## 9. Strict excess over the squared slope

**Shifted marks, proved.** The previous tests at a fine level apply to each fixed pair of shifts. In particular under the sum of successes at $s<k^{K_0}$, $-s\le x\le0$, except for mass $C k^{-10}$, at least half the fine levels have both top sites in the bracket and $a\ge c g$. Here $P=k$. The test $a\ge c g$ is obtained by the ordinary fresh experiment, with the shifted success admitted as an old realization for its boundary estimates. Thus its use does not change the resampling law.

The hypothesis on $F$ implies absolute continuity by local Lipschitz continuity of $\log F$ in the interior and endpoint continuity. For a density $f_0$ choose $M$ so $p=\mathbb P(f_0(\omega)>M)<1/4$. Take $m=\lceil(2K_0+12)\log_2 k\rceil$. At each source the event that some forward path from the first mark has all its next $m$ arrivals outside $\{f_0\le M\}$ costs at most $(2p)^m$. All successful sources have age at least $k-1$. Summing over the polynomial list costs at most $C k^{-10}$. All these sites lie inside every corresponding fine box since $m=o(\sqrt{T})$ and $W\ge c\sqrt T$.

On a remaining success the arms are disjoint above the marks. On the first arm take its first arrival with $f_0\le M$, at step $j\le m$. Fix a possible prefix ending at that site $z$ and expose all variables except $\omega_z$ under the fresh law. On the event in question the first terminal value equals the best value constrained to visit $z$, a fixed number plus $\omega_z$. The second equals the best value avoiding $z$, which is fixed. The interval in (B6.14) is fixed as well. The conditional probability with these constraints and $f_0(\omega_z)\le M$ is at most $M A g$. The $j-1$ preceding arrivals on the prefix must be outside the set at cost $p^{j-1}$ after integration. Sum over the at most $2^j$ prefixes and over $1\le j\le m$. The geometric series converges. The density restricted to the indicated events is at most $C T^2 A g\le C'T^2 A a$ at this fine report, uniformly in the shifts. The integral of $a$ at each level is at most one. Average over levels, charging each retained outcome with weight at least $1/2$, to obtain
$$
 \sum_{s<k^{K_0}}\sum_{x=-s}^0 P_{sx}(\alpha,\beta)
 \le C k^{27\zeta/5}+C k^{-10}\le C'k^{6\zeta}.
 \tag{B6.22}
$$

**Conclusion, proved.** Reflect negative slopes using equality of the variances and (B6.2). Put $a=k^{-(\rho+6\zeta)/2}$ and use (B6.22) in the triangle of (B6.2) by Tonelli with $n=k^{K_0}$. Then
$$
 q(d)\ge |d|a+a^2/2-C\big(k^{-\rho}+k^{1-K_0/8}+k^{6\zeta}a^2\big).
$$
Since $6\zeta<\rho$, the errors are $o(a)$. For $d_*=\sqrt{c_{\rm ins}/2}$ choose one large fixed $k$ for a uniform lower bound $d_*a/2$ at $|d|\ge d_*$. At $|d|\le d_*$ the insertion bound and (B6.2) give $q(d)\ge c_{\rm ins}/4$ by passage to the limit.


## 10. Dependence of the proof on the lattice model

**Sufficient data, proved.** The calculation uses no bin for a terminal height, no lower bound on the positive width $Ag$, and no count of successful sources over the full age range. Indeed the suffix integral in §8 supplies a factor $g$ before absolute differences of density ratios are estimated. The same factor in (B6.18) cancels it, leaving a fixed contraction on the principal band. On the fine band the elementary count of sites in a single cell costs $CT^2$, with the remaining factor $A$ coming from the length of the raw interval. The moment estimate (B6.9) absorbs this loss by the choice of $\zeta$.

**Proved reduction.** The report identity (B6.6), the martingale implication (B6.7)–(B6.9), the conditional-probability argument after (B6.18), the convolution of restricted measures in §7 and the integration in §8 use only product sampling on the indicated independent pieces and the displayed bounds. In particular (B6.8) needs just the same number $Q$ for the two reports. The two interval widths and the remaining suffix laws need not agree. The estimates on a fixed tube require a centered maximum with the specified distribution function bounds, and the algebra of additive rectangles uses optimization on a full rectangle. The arguments using first and last contact, the two walls, agreement after a meeting and monotonicity of continuation differences require ordered paths and exchange at a common vertex. The earlier formulas (B6.2), the one changed step, the cancellation of the common parent in the marked density and the test at a single ordinary arrival in §9 use the vertex update itself. None of these latter properties is assumed for a positive-temperature kernel.

**Conditional variants.** For a law with an exponential moment and nonsaturated compact velocities, [the prescribed-arrival argument](prescribed-arrivals.md) gives changes to the probability estimates for lattice laws and for laws with a convolution power having an absolutely continuous component. Its inputs are the indicated uniform lattice estimates, including the stated count of disjoint geodesics. In those cases the proof still uses the second moment of the bounded density ratios in §2 and does not need a count of possible source locations beyond the elementary $CT^2$ in one cell. The separate [audit and dependency list](audit.md) gives the correspondences with the earlier arguments.

