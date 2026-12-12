# Variance in a fixed noncharacteristic direction

Let the vertex weights on $\mathbb Z^2$ be independent uniforms on $[0,1]$, let $g$ be the shape with $f(s)=g(s,1-s)$ and let $t\in(0,1)$ satisfy
$$
 f(t)+f'(t)(s-t)-f(s)\ge \kappa(s-t)^2\quad(0\leq s\leq1)
 \tag{MT1}
$$
for a fixed $\kappa>0$. Let $\rho=t/(1-t)$, $\mu=\nabla g(t,1-t)$ and write $B$ for the point-to-point cocycle at that direction, $\overline B(x,y)=B(x,y)-\mu\cdot(y-x)$. Use [01, Theorem 1](../../results/01-moments/proof.md) for existence, recovery, stationarity, moments and the ordinary estimate (M3), with the differentiability input from [JRS, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf). Use [09, Theorem 1](../../results/09-labels/proof.md) for (L1), with the singleton supporting set in (MT1). The notation $O_A(m^{-A})$ for every $A>0$ below permits dependence on $A$ and on fixed parameters.

**Theorem 8.** Author proof pending the lead's check. For every fixed $c>0$ with $c\ne\rho$,
$$
 \limsup_{n\to\infty} n^{-2/3}\operatorname{Var} B(0,(\lfloor cn\rfloor,n))=\infty\,.
 \tag{MT2}
$$
This is the noncharacteristic analogue of [10, (CR2)](../../results/10-endpoint/critical.md). It includes the two secant directions for each of the three labels in [Theorem 4](meeting.md) when these labels satisfy (MT1) and the secant is different from the label's characteristic. The proof uses [the maximum argument of 10](../../results/10-endpoint/endpoint.md) and [the environment seen from an entrance and the change of measure in 10](../../results/10-endpoint/critical.md). Below are the details of transferring them to a tilted line. A tilted line can be crossed many times, and the environment on its two sides does not give the independence available for a horizontal row.

By interchanging axes it is enough to prove this for $c>\rho$. Indeed an upper bound $C n^{2/3}$ at $c<\rho$ gives the analogous bound after swapping axes at $1/c$ by choosing $n=\lfloor m/c\rfloor$ for height $m$ and using the bounded $L^2$ cost of bounded rounding displacements. The swapped direction $1-t$ satisfies (MT1) by symmetry. From now on $c>\rho$, $r=1/(c-\rho)$ and
$$
 h(i,j)=cj-i,\qquad p_j=(\lfloor cj\rfloor,j),\qquad
 M_l=\max_{|j|\le l}(-\overline B(0,p_j))\,.
$$
Suppose for a contradiction that
$$
 \mathbb E\overline B(0,p_n)^2\le C_0 n^{2/3}\qquad(n\ge1)\,.
 \tag{MT3}
$$
The same bound with a different constant holds for differences $p_{n+k}-p_k$, their negatives, and any fixed bounded changes in the coordinates, using (M1) and stationarity. Constants below can depend on $t,c,\kappa,C_0$ and the fixed parameters in the argument. The symbols $C$ and $c_1,c_2,\ldots$ denote positive constants that can change between estimates.

## 1. The tilted strip and a terminal profile independent of its weights

**Author proof under (MT3).** For a large integer $m$ set $b=\lceil m^{1/20}\rceil$, $j_0=\lfloor r m\rfloor$, $z_0=(\lfloor\rho j_0\rfloor,j_0)$. For each $0\le\alpha<1$ use paths from zero staying in
$$
 -b-\alpha\le h<m-\alpha
$$
until first hitting $h\ge m-\alpha$. The terminal site $z=(i,j)$ has $m-\alpha\le h(z)<m-\alpha+c$ since the last step is vertical. Let $R(z)$ be the maximum weight omitting $z$, minus $\mu\cdot z$, for allowed paths to $z$. Maximization over sites always omits inaccessible sites. Write $U=\max_z R(z)$ with maximizer $J$, and put
$$
 H=\overline B(0,z_0),\qquad F(z)=\overline B(z_0,z)\,.
$$
For the recovering path from zero let $K$ be its first hit of the terminal band if its prefix is allowed. Otherwise set $K=J$. Use $j(Z)$ for the second coordinate of a site $Z$.

We record the following bounds and their justifications.

* The maximum $U$ is attained uniquely almost surely. For $j>C_1m$ with $C_1$ large, the mean-plane deficit $\mu\cdot z-g(z)$ exceeds $c_1 j$ at every terminal site at height $j$ by (MT1), since $i/j$ is bounded apart from $\rho$. At most a bounded number of sites are possible at each $j$. Thus (M3) bounds the probability that any of these $R(z)$ exceeds $-c_1j/2$ by $C e^{-c_2 j}$. A vertical path gives $U\ge-Cm$, so $j(J)$ has an exponential tail above $C_2 m$, also after adding a sufficiently small penalty of either sign linear in $j-rm$. Two different allowed paths have different counted vertex sets, since the final step is vertical. The same uniqueness holds for every possible suffix from a site inside the strip. The additive first weight makes the distribution of $U$ continuous.
* The recovering path has $h$-displacement at least $\gamma l$ after $l$ steps except with probability $O_A(l^{-A})$ for each $A$, for some $\gamma>0$ by (L1). Consequently failure of the restriction at $-b-\alpha$ has probability $O_A(m^{-A})$ for every $A$, and the first hit has step count with a tail $O_A(l^{-A})$ for $l\ge C_3 m$. For any polynomial number of deterministic starts in a polynomial box, every recovering segment from one of them of length at least $b$ has this displacement bound simultaneously with the same exceptional probability, by increasing the exponent. In such a segment the vertical displacement is also at least a fixed positive fraction of its length by (L1). In particular these statements apply to all long enough subpaths of the recovering path before its first hit, except on the same kind of exceptional set. When the restriction is respected, recovery gives $R(K)=H+F(K)$, and in all cases domination gives $R(z)\le H+F(z)$.
* For each fixed sufficiently large constant $C_4$ we may replace the terminal profile $F$ by a profile $\widetilde F$ having its law and independent of all weights on $h\le m+C_4 b$. Redraw these weights in the field defining $B$, leaving the others fixed. For all sites within any fixed constant distance in $h$ from $m$ and in a box of any fixed polynomial size,
$$
 |F(z)-\widetilde F(z)|\le C_5 b
 \tag{MT4}
$$
simultaneously outside probability $O_A(m^{-A})$ for every $A$. Indeed at each start $z$ or $z_0$ in this list a recovering path visits the changed region only within its first $C_6 b$ steps outside that probability by (L1). For finite redraws the variational formula up to a level above the changed sites with a common boundary, as in [02, (V9)](../../results/02-variance/proof.md), bounds the change at a start by this number of visits for the old and new paths. For an infinite redraw exhaust the changed set by finite sets. The cocycle differences converge in probability by approximation by functions of finitely many coordinates in $L^2$. The bound passes by a subsequence for the finite list of starts at each $m$. This also works for any fixed additive increase of $C_4$.

All these statements are uniform in $\alpha$. Errors in expectations on the exceptional sets can be made $O_A(m^{-A})$ for all $A$ in the applications to a fixed number of factors below. Indeed fixed moments of maxima of cocycle values in polynomial boxes grow at most polynomially by (M1) and a union bound. For random displacements outside those boxes use the displayed tails on dyadic annuli and Hölder. Path weights up to an endpoint are bounded by the length.

## 2. The cost of a choice of terminal site

**Author proof.** For every integrable random allowed terminal site $Q$,
$$
 \mathbb E R(Q)\le C b - c_1\frac{(\mathbb E j(Q)-rm)^2}{\mathbb E j(Q)+m}\,.
 \tag{MT5}
$$
The claim also holds with conditional expectations given any auxiliary randomness independent of the strip, for almost every value of that randomness. One can take any initial allowance $b\ge1$ with $b=o(m)$ in (MT5).

To prove it, use the conditional law of $Q$ given the strip weights to simulate $Q$ from the strip and an independent uniform, retaining the joint law. Such a rule is obtained by the cumulative probabilities of the countable list of sites. Follow a maximizing path to $Q$ and take $s=\lceil (b+2)/c\rceil$ further vertical steps. The new starting point $Q'=Q+se_2$ has its entire translated strip above the upper end $m-\alpha$ of the old strip, since $h(Q')-b-\alpha\ge m-\alpha$. By independence one may repeat with fresh weights in the translated strip. For a random translated strip this follows by conditioning on the countably many possible current starting points, the past determined by the earlier disjoint strips and auxiliary uniforms. Repetition gives independent and identically distributed displacements $Q'$ and corresponding strip rewards. The concatenated path's weight is at least the sum of strip weights, since bridge weights are nonnegative. The strong law and the last-passage shape theorem yield
$$
 \mu\cdot\mathbb E Q+\mathbb E R(Q)\le g(\mathbb E Q')\,.
$$
For $x\ge0$ the cost $\mu\cdot x-g(x)$ is at least $c_2(x_1-\rho x_2)^2/(x_1+x_2)$ by (MT1). Here $\mathbb E Q'_1-\rho\mathbb E Q'_2=(c-\rho)(\mathbb E j(Q)-rm)+O(b)$ and $\mathbb E|Q'|_1$ is between $c_3 m$ and $C(m+\mathbb E j(Q))$. The bridge changes the linear term by $O(b)$. This gives (MT5), including the conditional statement by applying the proof at each fixed auxiliary value.

Define the following suprema over the possible strip offsets at a fixed $m$,
$$
 \begin{aligned}
 Y&=1+\sup_\alpha\mathbb E\left(|j(J)-rm|+|j(K)-rm|\right),\\
 D&=b+\sup_\alpha\mathbb E\left(|U|+|R(K)|+|H|\right),\qquad W=\sqrt{mD}\,.
 \end{aligned}
$$
These are finite deterministic numbers. For $a_0=7/16$,
$$
 \left\|\max_{|j|\le l}|\overline B(0,p_j)|\right\|_2\le C l^{a_0}\quad(l\ge1)\,.
 \tag{MT6}
$$
This is the dyadic bound [03, (E13)](../../results/03-exits/proof.md). Explicitly, up to radius $l$ rounded to the next power of two, split a prefix into aligned dyadic intervals, at most one per length. At length $a$ the expected squared maximum is bounded by $C l a^{-1/3}$ by (MT3). For $a\le l^{3/7}$ use instead $C_p l^{2/p}a^2$ by the $p$th unit moments. Summing the resulting norms over lengths gives (MT6) for sufficiently large $p$, also at negative indices. Any bounded coordinate changes at these endpoints cost $O_p(l^{1/p})$ in this bound by (M1).

The maximum of $|F|$ at allowed sites with $j\le C_3m$ has norm at most $C m^{a_0}$ by (MT6) because $z-z_0$ is a bounded perturbation of $p_{j-j_0}$. Thus $\mathbb E|U-H|\le C m^{a_0}$ by the two comparisons in Section 1 and the tail bounds. The positive part of $U$ has expectation at most $C\sqrt{m\log(2m)}$ by (M3) and the nonnegativity of the deficit, using the exponential tail above $C_2 m$. Since $\mathbb E H=0$ and $R(K)=H+F(K)$ except for the exceptional event, these bounds give $D=o(m)$.

For small $\tau>0$ set $A_\pm=\sup_z(R(z)\pm\tau(j(z)-rm))$. By (MT5), completing the square for $\mathbb E j(Q)\le C_7m$ and using the linear cost beyond this range,
$$
 \mathbb E A_\pm\le C(m\tau^2+b),\qquad
 \mathbb E|A_+|+\mathbb E|A_-|\le C(m\tau^2+D)\,.
 \tag{MT7}
$$
For the second inequality use $A_++A_-\ge2U$ and the positive association of the two increasing functions of independent strip weights as in [10, Step 2 of the endpoint argument](../../results/10-endpoint/endpoint.md). In detail, the mean absolute value of their sum is at most $C(m\tau^2+D)$, and the centered absolute moment of $A_+$ is at most that of the sum by testing against $\operatorname{sgn}(A_+-\mathbb E A_+)$. The same holds with signs interchanged, and each mean is bounded in absolute value by the same order using the other mean's upper bound. The second bound in (MT7) holds with $C(m\tau^2+D+b')$ for maxima using any larger starting allowance $b'\ge b$ with $b'=o(m)$, since their sum still dominates $2U$. Using $\tau=\sqrt{D/m}$ and $\tau|j(Q)-rm|\le\max(A_+,A_-)-R(Q)$ for $Q=J,K$ gives
$$
 Y\le C W\,.
 \tag{MT8}
$$

## 3. An estimate retaining the dependence on a maximal bound

**Author proof under (MT3).** Put $p=4/3$, $\eta=1/8$. Assume for $A,L\ge1$ that
$$
 \|M_l\|_p\le A l^{1/3}\max(1,(l/L)^\eta)\qquad(l\ge1)\,.
 \tag{MT9}
$$
There is such a finite $A$ for every $L$ by (MT6). We claim that uniformly for these pairs and all large $m$,
$$
 D\le C A W^{1/3}\max(1,(W/L)^\eta)\,.
 \tag{MT10}
$$
The upper bounds in (MT9) also hold up to a fixed factor for maxima over points differing from $p_j$ by any fixed bounded perturbation, by (M1) and the bound on the $L^p$ norm of the largest of $O(l)$ such perturbations using a large moment.

Condition on the redrawn profile in (MT4). Write $\mathbb P_s,\mathbb E_s$ for conditional probability and expectation, $q_l=\mathbb P_s(|j(K)-rm|\ge l)$ and $z=\mathbb E_s[U-R(K)]\ge0$. For an endpoint choice that takes $K$ on one specified tail and $J$ elsewhere, the conditional mean reward is at least $-D-z$. The conditional mean displacement from $rm$ in the specified sign is at least $l$ times the conditional probability of that tail minus $Y$, since $J$ depends only on the original strip. By (MT5), (MT8) and $\mathbb E z\le 2D$ we obtain
$$
 l q_l\le C(Y+\sqrt{m(D+z)}+D+z),\qquad
 \|q_l\|_2\le C(C_8) W/l\qquad(1\le l\le C_8m)\,.
 \tag{MT11}
$$
For the latter bound the final $D+z$ can be dropped at a constant cost, using $q_l\le1$ if $D+z>m$.

Take $p_0=101/100$. Then
$$
 \sup_\alpha\|U-H\|_{p_0}
 \le C A W^{1/3}\max(1,(W/L)^\eta)=:B_0\,.
 \tag{MT12}
$$
Indeed the positive part of $U-H$ is bounded by $F(J)^+$ by domination. After (MT4) the conditional second moment at $J$ is bounded using (MT3) and independence of the redrawn profile from $J$. This costs at most $C(b+Y^{1/3})$ in norm. The positive part of $H-U$ is at most $(-F(K))^+$ outside the exceptional event. Replacing $F$ by $\widetilde F$ costs $O(b)$ in norm by (MT4) on $j\le C_8m$, with all other costs bounded by a constant by Section 1 for large fixed $C_8$. At distances at most $W$ use (MT9). On $l<|j(K)-rm|\le2l$ with $l=2^k W$, $l\le C_8m$, Hölder applied to the profile maximum to power $p_0$ and the conditional probability $q_l$ bounds the norm contribution by
$$
 C A l^{1/3}\max(1,(l/L)^\eta)(W/l)^{2(1/p_0-1/p)}\,.
$$
Indeed $1/(1-p_0/p)>2$, so (MT11) and $q_l\le1$ apply. The exponent $2(1/p_0-1/p)>1/3+\eta$ makes these norms summable and $b\le W^{1/3}$.

To estimate the width of $U$ without assuming identical laws at shifted starts, translate the start by $z_d=(\lfloor cd+\alpha\rfloor,d)$ for $d\ge1$. The new offset is $\alpha'=\{cd+\alpha\}$, so both paths use the same absolute strip and terminal band. Denote the translated quantities by $U',H'$. By suffix uniqueness, the ordinary maximizers are disjoint unless their terminal sites agree. This agreement has probability at most $2Y/d$. The disjoint occurrence bound of [04, Step 2](../../results/04-spread/proof.md), with different thresholds, gives
$$
 \mathbb P(U>s,U'>s')\le\mathbb P(U>s)\mathbb P(U'>s')+2Y/d\,.
$$
Let $Q$ be the quantile of $U$ and $q'$ a median of $U'$. For $0<x\le1/2$ take $d=\lceil 16Y/x\rceil$. Each event $\{U>Q(1-x),U'\le q'\}$ and $\{U\le Q(x),U'>q'\}$ has probability between $x/4$ and $x$. On them integrate the positive parts of $Q(1-x)-q'$ and $q'-Q(x)$, respectively. By (MT12) and $\|H-H'\|_2\le C d^{1/3}$ from (MT3) and additivity,
$$
 Q(1-x)-Q(x)\le C\left(B_0 x^{-1/p_0}+Y^{1/3}x^{-5/6}\right).
$$
Integrate from $0$ to $1/2$ to get $\mathbb E|U-Q(1/2)|\le C B_0$. Together with $|\mathbb E U|\le B_0$ this bounds $\mathbb E|U|$ and $\mathbb E|H|$. For $R(K)$ use $R(K)\le U$ and its negative part bounded by $|H|+(-F(K))^+$ outside the exceptional event, controlled as in (MT12). This proves (MT10).

## 4. A crossing level with spread

**Author proof under (MT3).** Write $J_m^*$ for the vertical coordinate of the first hit of $h\ge m$ by the recovering path, without the initial restriction. At some integer $m\in[T,2T]$ there are integers $a_-<a_+$ such that
$$
 a_+-a_-\ge c_1 T^{3/5},\qquad
 \mathbb P(J_m^*\le a_-)\ge1/16,\qquad
 \mathbb P(J_m^*\ge a_+)\ge1/16
 \tag{MT13}
$$
for every sufficiently large integer $T$.

Here are details of the derivative test, allowing irrational $c$. Set $N=\lfloor c_2 T^{3/5}\rfloor$ with $c_2>0$ fixed small. Suppose for contradiction that each $J_m^*$ for the tested integers is within $N/20$ of an integer median $d_m$ with probability at least $7/8$. For consecutive tested levels the two first hits differ in step count by at most $C T^{1/20}$ except with probability $O_A(T^{-A})$ for every $A$. Indeed both are within $C T$ steps from the origin except on such a set by (L1), and from the first hit the path gains more than one unit in $h$ within $\lceil T^{1/20}\rceil$ steps except with the same type of error by a union bound over starts. Therefore $|d_{m+1}-d_m|\le N/8$ for large $T$ by intersecting the two concentration events.

Let $\psi$ be the identity on $[-2,2]$, extended continuously with slope $-\sigma$ until reaching zero on both sides and then zero, with small fixed $\sigma>0$. Define
$$
 f_z=\mathbf1_{\{T\le\lfloor h(z)\rfloor\le2T\}}
        \psi\left(\frac{j(z)-d_{\lfloor h(z)\rfloor}}{N}\right),\qquad
 X=\sum_{z\in\mathbb Z^2} f_z(2\omega_z-1)\,,
$$
where $f_z=0$ outside the indicator. There are $O_\sigma(TN)$ sites with nonzero coefficients because each unit band of $h$ has at most one site at a given integer height. Thus $\mathbb E X^2\le C_\sigma TN$. The derivative identity [02, (V10)](../../results/02-variance/proof.md), or [09, (L8)](../../results/09-labels/proof.md) before the normal change of variables, gives for the recovering path $P$ from zero
$$
 \mathbb E[\overline B(0,p_N) X]
 =\mathbb E\sum_{z\in P}\omega_z(1-\omega_z)(f_z-f_{z+p_N})\,.
 \tag{MT14}
$$
The two indices of the bands differ by at most one and by a nonnegative amount. When both are in the test range the two arguments of $\psi$ differ by a number in $[7/8,9/8]$, so the difference of coefficients is at most $9\sigma/8$. When only one is in range, the total expected number of such visits is $O(T^{1/20})$. Indeed they are in two fixed boundary bands. After first hitting the lower edge of one such band, all visits occur in the next $C T^{1/20}$ steps outside an event of probability $O_A(T^{-A})$ for every $A$, by the suffix estimate of Section 1. The expected number of visits to the whole range is $O(T)$, and the total number has $L^2$ norm $O(T)$ by (L1) applied beyond $CT$ steps, so the exceptional event does not affect the bound.

At least $c_3 T$ visits in expectation have both arguments in $[-2,2]$ and $\omega_z(1-\omega_z)\ge\eta_0$ for a small fixed $\eta_0>0$. To see this, use first hits of levels $m$ in $[T+2,2T-\lceil c\rceil-3]$ spaced by the integer $\lceil c\rceil+1$, which give distinct sites. At each such hit the band index can differ from $m$ by up to $\lceil c\rceil$. In fact for any two tested levels within $\lceil c\rceil+2$ the same joint concentration and suffix argument as for consecutive levels gives a median difference of at most $N/8$. Hence on $|J_m^*-d_m|\le N/20$ both arguments are in the linear range. All the tested hits lie within $C T$ steps except for a probability tending to zero. For any fixed $\epsilon>0$ the probability that some path of $\lceil CT\rceil$ vertices from zero contains $\epsilon T$ sites with $\omega_z(1-\omega_z)<\eta_0$ is bounded by
$$
 4^{\lceil CT\rceil}\,\mathbb P\{\omega_0(1-\omega_0)<\eta_0\}^{\lfloor\epsilon T\rfloor}\,.
$$
This tends to zero on first fixing $\epsilon$ small compared with the reciprocal spacing and then $\eta_0$ small enough. The expected count follows.

Consequently (MT14) is at most $-c_4 T$ when $\sigma$ is sufficiently small. Cauchy–Schwarz gives variance at least $c_5 T/N$, contradicting (MT3) for small enough $c_2$. One median therefore has a tail beyond $N/20$ of probability at least $1/16$ in one of the signs. This proves (MT13).

## 5. Crossing inside a tilted strip

**Author proof under (MT3).** Suppose that $\|M_l\|_p/l^{1/3}$ is unbounded. As in [10, Step 4 of the endpoint argument](../../results/10-endpoint/endpoint.md), there are integers $L\to\infty$ satisfying (MT9) with $A=\|M_L\|_p/L^{1/3}\to\infty$. Indeed first take record indices $n$ for the ratios, then maximize the ratio divided by $l^\eta$ over $l\ge n$. The maximum exists by (MT6) and $a_0<1/3+\eta$, and comparing with $n$ gives (MT9) also below $n$.

Fix a small $0<a<1/8$ and put $R=aL$. For a fixed large constant $K_0$ to be chosen independently of $a$, take
$$
 u_0=K_0 A R^{1/3}\le u\le R/2,\qquad T=\lfloor R^2/u\rfloor\,.
$$
This interval is nonempty for all sufficiently large $L$ at fixed $a$ by (MT6). For each $m\in[T,2T]$, $R^2/2\le mu\le2R^2$. Since $W^2=mD$, (MT10) gives
$$
 (W/R)^{5/3}\le (2C/K_0)\max(1,(W/R)^\eta).
$$
In particular, (MT8) implies
$$
 (W+Y)/R+D/u\le C K_0^{-3/5}\,.
 \tag{MT15}
$$
Use the integer $m$ and the two ranges of (MT13) at this $T$. All displacements and the quantities $W,Y,D,b,j_0,z_0$ below are for this $m$.

Fix a sufficiently large constant $D_0$ depending only on $c,\rho$, large enough to include all bounded coordinate roundings below. We claim that there are an interval $I$ of integers of length at least $c_6 T^{3/5}$ inside $[a_-,a_+]$ and a fixed $c_7>0$ such that for each lattice site $y$ with $j(y)\in I$ and $|h(y)-m|\le D_0$,
$$
 \mathbb P\{\text{there is a path from }0\text{ to }y\text{ of centered reward at least }-u/8
             \text{ contained in }|h-m/2|\le m/2+2b+D_0+c\}\ge c_7\,.
 \tag{MT16}
$$
Here the centered reward subtracts $\mu\cdot y$ from the weight omitting $y$. The constant $c_7$ is independent of $a,K_0$ for large enough $K_0$.

In fact take $w=C_9W$ and $d_0=C_9D$ for a sufficiently large fixed $C_9$. By (MT8), (MT13) and Section 1, each of the two ranges
$$
 [rm-w,rm+w]\cap(-\infty,a_-],\qquad
 [rm-w,rm+w]\cap[a_+,\infty)
$$
has probability at least $1/32$ of containing the height of a terminal site reached by an allowed path of centered reward at least $-d_0$ in the strip with $\alpha=0$. We can require in the same event that each subpath of length $l\ge b$ gains at least $\gamma l$ in $h$ by Section 1, since the recovering path is a witness before this restriction except with the stated negligible probability. These existence events are increasing because the constraints on the paths are deterministic. In particular $|a_\pm-rm|\le w$. Remove $C_{10} b$ integers at each end of $[a_-,a_+]$, rounding up, to form $I$, with $C_{10}$ large and fixed.

Use a path from zero to $k$ in the higher range and the half turn and reversal about $y/2$ of a path ending at $l$ in the lower range. The reversed path goes from $y-l$ to $y$. The convention of omitting the last vertex changes its score by at most one under the reversal. By the product law and Harris's inequality both existence events hold with probability at least $1/1024$. The two paths meet. Indeed trim each polygonal path between its last visit to $h=2b+D_0+c$ before its first visit to $h=m-2b-D_0-c$ and that first visit. The cuts at either end are within $C_{11} b$ steps of the corresponding original ends by the lower bound on the $h$ gain for long subpaths. The lower endpoints of these two trimmed paths are strictly ordered by their vertical coordinates, with the first below the second because $j(y)-j(l)\ge C_{10}b$. The upper endpoints have opposite order because $j(k)-j(y)\ge C_{10}b$, taking $C_{10}>3C_{11}$. The trimmed paths are simple curves across the strip, so reversed order forces intersection by planar separation. An intersection of the original lattice paths includes a lattice vertex. Exchanging tails now gives a path from zero to $y$ and another from $y-l$ to $k$, with sum of centered rewards at least $-2d_0-1$. Both paths stay in the enlarged strip of (MT16).

For the second new path domination gives the upper bound
$$
 H+F(k)-\overline B(0,y-l)\,.
$$
Choose the two witnesses measurably using the enlarged strip alone. By (MT4) the integral of $|F(k)|$ on the joint event is at most $C(b+(w+1)^{1/3})$ by (MT3), since the redrawn profile is independent and the choice has $|j(k)-j_0|\le w+1$. The point $y-l$ has bounded $h$ and $|j(y-l)|\le2w+1$. By (MT9) the integral of the positive part of $-\overline B(0,y-l)$ is at most $C A W^{1/3}$, since $2w+1\le L$ for large $K_0$ by (MT15). The integral of $|H|$ is at most $D$. Now $A W^{1/3}/u\le K_0^{-1}(W/R)^{1/3}$ and $D/u$ is small by (MT15). Markov's inequality leaves probability at least $1/2048$ on which the first new path has centered reward at least $-u/8$, proving (MT16).

## 6. The maximal estimate

**Author proof under (MT3).** Redraw the field on $h\le m+C_4 b$ as in (MT4), taking $C_4$ large enough for the enlarged strip in (MT16) and all translations below. For $l\ge1$ let $M_l'$ be the maximum of $-\widetilde F(z)$ over $|j(z)-j_0|\le l$ and $|h(z)-m|\le D_0$. Take $D_0$ large enough to include the sites $z_0+p_j$ for all $j$ and the original terminal band. In particular $M_L'$ dominates a variable with the law of $M_L$. For a small fixed $\delta>0$ exclude the event
$$
 \mathcal E_u=\bigcup_{d\ge0}\{M'_{2^{d+1} R}>\delta 2^d u\}\,.
$$
Outside this event, conditional on the redrawn profile,
$$
 \mathbb P_s\left(\sup_z\{R(z)-\widetilde F(z)\}>u/4\right)< c_7/2\,,
 \tag{MT17}
$$
with the supremum over the original allowed endpoints for $\alpha=0$. To see this, the probability of $U>u/8$ is at most $8D/u$. Otherwise any witnessing endpoint must have $|j-j_0|>R$ if $\delta<1/8$. On each annulus $l<|j-j_0|\le2l$, $l=2^d R$, and one chosen sign, select a witness whenever available on $U\le u/8$ and take $J$ elsewhere. Let $s$ be the conditional probability of selecting the witness. Its centered reward is at least $-\delta u l/R$, so the rule has conditional expected reward at least $-D-s\delta u l/R$. Its conditional mean vertical displacement from $rm$ in the prescribed sign is at least $s(l-1)-Y$. Inverting (MT5) gives
$$
 sl\le C(Y+W+D+\sqrt{ms\delta u l/R}+s\delta u l/R)\,.
$$
As $u/R\le1$, absorb the last term for small $\delta$. The term with the square root and its coefficient is bounded by $sl/4+C\delta m u/R\le sl/4+2C\delta R$. Sum over signs and dyadic $l$ to get a bound $8D/u+C((Y+W+D)/R+\delta)$ for the probability in (MT17). First choose $\delta$ small and then $K_0$ large by (MT15). Neither choice depends on $a$.

On $M_L'\ge u$ fix the first witness $z$ in a deterministic ordering. For each $x$ with $j(z)-x\in I$ use start $p_x$. There are at least $c_6 T^{3/5}$ such starts, all satisfying $|x|\le2L$ by (MT15). The displacement $z-p_x$ has $h$ differing from $m$ by at most $D_0+1$. In applying (MT16) increase its fixed allowance by one, and increase the redrawn strip accordingly. Conditionally on the redrawn profile there is probability at least $c_7$ of a centered path score at least $-u/8$ from that start to $z$, since the path event uses only the original weights of the enlarged strip. Put $V_x=\overline B(p_x,z_0)$. By domination and (MT4), on this path event
$$
 V_x\ge -u/8-F(z)\ge 7u/8-C_5 b
$$
outside an unconditional exceptional probability $O_A(m^{-A})$ for every $A$. Also $V_0=H\le u/4+C_5 b$ outside the event of (MT17) and such an exceptional set, by the actual recovering path and (MT4). These exceptional sets can be taken simultaneously over the starts and all target choices, since $L\le C(a)m$ and the number of starts and targets is polynomial in $m$. They are used after integration, without a conditional probability estimate. As $b=o(u)$ uniformly throughout the range of $u$, we obtain
$$
 c_8 T^{3/5}u^2\mathbb P\{M_L'\ge u,\ \mathcal E_u^c\}
 \le \sum_{|x|\le2L}\mathbb E(V_x-V_0)^2+O_A(m^{-A})
 \le C L^{5/3}+O_A(m^{-A})
$$
by (MT3), increasing the exponent on exceptional probabilities.

For the integration, the law of $M_l'$ can depend on $m$. It is dominated by the law of the maximum $M_l^+$ of $-\overline B(0,z)$ over $z=p_j+(k,0)$ with $|j|\le l$ and $|k|\le C_{12}$ for a fixed sufficiently large $C_{12}$. This follows by translation by $z_0$ and bounded rounding. The bound (MT9) holds with a fixed extra factor for $M_l^+$. Thus
$$
 \mathbb P(M_L\ge u)
 \le C L^{5/3}R^{-6/5}u^{-7/5}
 +\sum_{d\ge0}\mathbb P(M_{2^{d+1}R}^+>\delta 2^d u)+O_A(m^{-A})\,.
$$
Integrate against $p u^{p-1}$ as in [10, (EN16)](../../results/10-endpoint/endpoint.md). The first term contributes $O_a(L^{p/3})$ since $p<7/5$ and $u_0\ge R^{1/3}$. The sum contributes at most $C A^p R^{p/3}$ by (MT9) and $1/3+\eta<1$. The exceptional term costs a bounded amount. Below $u_0$ use the bound one, and above $R/2$ use (MT6) at cost $C(a)L^{2a_0+p-2}=o(L^{p/3})$. Dividing by $L^{p/3}$ gives $A^p\le C(a)+C' a^{p/3} A^p$ with $C'$ independent of $a$. Choosing $a$ small contradicts $A\to\infty$. Hence (MT9) holds with fixed $A$ for all $L$. Sending $L\to\infty$ in (MT10) and applying (MT8) gives
$$
 \|M_l\|_{4/3}\le C l^{1/3},\qquad D\le C m^{1/5},\qquad Y\le C m^{3/5}\,.
 \tag{MT18}
$$

The proof concludes in [the entrance argument](entrance.md).
