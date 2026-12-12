# Conditional density of the maximum over an inner interval

Use independent uniform weights on $[0,1]$, a fixed horizontal mean $a>1/2$ and a contact ratio $\rho$. Set $S_i=B_a(0,i e_1)-ai$. Assume [21, (WC1)](../../results/21-counts/growth.md) at this mean, namely
$$
 c_0 n^\alpha\le \mathbb E|S_n|\le C_0 n^\alpha,\qquad n\ge1,\quad 0<\alpha<1 .
 \tag{NX4}
$$
Put $\mathcal O_N=\sigma(S_i-S_N:|i|\ge N)$ and $J_N=[-N/8,N/8]\cap\mathbb Z$. The field $\mathcal O_N$ observes the entire horizontal profile outside $(-N,N)$ up to a common additive constant.

**Theorem 1. Conditional author claim pending checks.** For each fixed $1\le p<\infty$ and $N\ge N_p$ there is a nonnegative $\mathcal O_N$-measurable $K_N$ with $\mathbb E K_N^p\le C_p$ such that conditionally on $\mathcal O_N$, every nonempty subset $J\subset J_N$ and every $f\in\mathbb R^J$ satisfy
$$
 \mathbb P\left\{\max_{i\in J}(S_N-S_i+f_i)\in D\mid\mathcal O_N\right\}
 \le K_N |D|/N^\alpha
 \tag{NX5}
$$
for every Borel $D\subset\mathbb R$ of Lebesgue measure $|D|$. The bound holds simultaneously for all choices under the conditional law of the inner heights. In particular the offsets and subset can be chosen from the exterior and additional independent data. All constants can be chosen uniformly over compact intervals of means for fixed constants in (NX4).

The proof uses [19, (TU1)–(TU4)](../../results/19-tilts/basic.md) and [20, (PF16)–(PF17)](../../results/20-profile/exits.md) for the tails of passage times and path displacements. The low event for confined paths follows from [21, (WC2)–(WC3)](../../results/21-counts/growth.md) as in [the disjoint comparison, (MV125)](../moments/disjoint.md). We use decreasing convex constraints from that comparison to condition on avoiding a tube. A sequence of tube heights removes the loss that comes from replacing the exterior by restricted paths at a single height. The previous failure, on success at the present height, is certified by data outside the tube. On the remaining rare event [the row-zero estimate (NX1)](smoothing.md) controls the density for all interval sizes.

## Proof

**Step 1. Density inside one tube.** For a height $H\ge1$ write $W=w_H$, $A=A_H$ as in 19, so $A\asymp W^\alpha$ by (WC2). Fix $R\ge R_0$ and a tube $|x-\rho r|\le RW$, $0\le r\le H$, including the first entrance into row $H$. Use the weights in the tube in rows below $H$ as variables. In their unit cube let $G$ be a decreasing convex event of positive volume $u$. We condition the uniform law on $G$. Let $J$ be a nonempty set of integer starts with $|i|\le RW/4$. Give the starts deterministic offsets $f_i$ and the terminal columns deterministic offsets $P(y)$ with $\max|P(y)|\le ZA$ over columns in the tube. Take $i_*$ attaining $\max f_i$, and put $y_*=i_*+j_H$ with $j_H$ from (TU1). For large $R_0$ this is a terminal column in the tube. Let
$$
 T=\max_{i\in J,\,y,\,\pi}\{f_i+R(\pi)+P(y)\}-f_{i_*}-P(y_*) ,
$$
where the paths $\pi$ stay in the tube from $(i,0)$ to first entrance at $(y,H)$. The score $R(\pi)$ counts all weights before entrance and subtracts $a(y-i)+\mathfrak b(a)H$.

There exist $C,b$ independent of the offsets and tube such that the conditional density $g$ of $T$ given $G$ satisfies
$$
 g(x)\le C A^{-1}(1+R+Z+|\log u|)^b
 \quad\text{for almost every }x\text{ with }
 H\ge C(1+R+Z+x^-/A)^b .
 \tag{NX6}
$$
Here $x^-=\max(0,-x)$. Each path uses an initial uniform and the family is finite, so its maximum has a density also under the restriction to $G$. Its distribution function $F$ is log concave by Brunn–Minkowski on the intersection of $G$ and the affine sublevel sets, as in [15, (AT5)](../../results/15-all-lengths/proof.md).

Put $D_0=1+R+Z+x^-/A$ and $k=\lceil C' D_0^{1/(1-\alpha)}\rceil$. Divide the $H$ rows into $k$ consecutive groups of heights $h$ differing by at most one. Under the height hypothesis in (NX6), increasing $C,b$ if needed, they are large enough for (WC3) with both parameters one. By (WC2) we have $W/w_h\le C k$ and $A_h\ge c k^{-\alpha} A$. The starts at the first row of each group are covered by $C R k$ intervals of at most $w_h$ sites. Require the free maximum from every such start to be at most $-A_h$. By (WC3) and Harris's inequality for the decreasing events the probability is at least $\exp(-C R k^2)$. One can fill in all weights outside the tube independently for this test. The resulting low event for all confined paths is decreasing in the tube variables, so conditioning on $G$ preserves the lower bound by Harris's inequality. Scores add at first entrances, hence every confined path scores at most $-c k^{1-\alpha} A$ on the low event. Taking $C'$ large enough to absorb $2ZA+x^-+A$ proves $F(x-A)\ge\exp(-C D_0^b)$.

For the other tail, without conditioning on $G$, the confined score from $i_*$ to $y_*$ has probability at least $3/4$ of lying in $[-C_1 A,C_1 A]$ for fixed large $C_1,R_0$. Indeed the unrestricted score is in this interval with probability at least $7/8$ by (TU2), (TU4) and $\mathbb E|R_0^H(j_H)|\le2A$. Outside probability at most $1/8$, paths straying more than $RW/2$ from this start's characteristic line score below $-C_1 A$ by (TU2). The endpoint also satisfies the tube constraint. In particular the confined family is nonempty. Its maximum score has log concave distribution function under the original law. The secant between $\pm C_1 A$ gives an upper bound $C e^{-c s}$ on the probability of a score below $-sA$, $s\ge0$. Since $T$ is at least this score,
$$
 F(x)\le\min(1,C u^{-1}e^{-c x^-/A}).
$$
Log concavity of $F$ and the lower bound at $x-A$ give
$$
 g(x)\le A^{-1} F(x)[\log F(x)-\log F(x-A)]
       \le C A^{-1} D_0^b F(x)
$$
at points of differentiability in the stated range. For $x^-/A\ge C_2(1+|\log u|)$ the exponential bound absorbs $(x^-/A)^b$ by increasing $C_2$. This proves (NX6).

**Step 2. Computing the exterior and certifying the previous failure.** Use small $\epsilon>0$ with $b\epsilon<1/3$ and put $\kappa=\epsilon/2$, reducing $\epsilon$ to be below $1/4$. Let $l_0$ be a sufficiently large fixed positive integer and $M=\lfloor\kappa\log_2 N\rfloor$. Use $l_0\le l\le M$ with $N$ sufficiently large. Let $H_l$ be the first dyadic height with $w_{H_l}\ge\lceil N 2^{-l}\rceil$. Put $W_l=w_{H_l}$, $A_l'=A_{H_l}$, $R_l=N/(2W_l)$. By (TU1), (TU6), (WC2),
$$
 H_l\ge c W_l,\qquad W_l\asymp N2^{-l},\qquad A_l'\asymp (N2^{-l})^\alpha,\qquad R_l\asymp 2^l .
 \tag{NX7}
$$
The heights are nonincreasing. Take $l_0$ large enough that $R_l\ge R_0$ always.

Let $\mathcal A_l$ be generated by all weights except those with $0\le r<H_l$ and $|x-\rho r|\le N/2$. Write
$$
 v_l=(j_{H_l},H_l),\qquad \mu=(a,\mathfrak b(a)),\qquad
 P_l(y)=B_a((y,H_l),v_l)+a(y-j_{H_l}),\qquad
 V_l(i)=B_a((i,0),v_l)-\mu\cdot(v_l-(i,0)).
$$
Then $V_l(i)-V_l(N)=S_N-S_i$ and $V_l(i)$ is a maximum of ordinary scores plus $P_l(y)$ by [20, (PF8)](../../results/20-profile/proof.md). The upper data are $\mathcal A_l$-measurable.

For the two recovering paths from $\pm N$, let $G_l$ require that the left one stays strictly to the left of the tube of radius $N/2$ about $\rho r$ and the right one strictly to the right, up to and including first entrance into row $H_l$. For the two paths from $\pm\lfloor N/8\rfloor$ let $L_l$ require that both stay within radius
$$
 r_l=N\left(\frac14+\frac1{16(l+1)}\right)
$$
about $\rho r$ through the same height. Put $E_l=G_l\cap L_l$. By planarity and uniqueness after meeting, on $G_l$ all paths from $|i|\ge N$ stay outside and on $L_l$ all paths from $i\in J_N$ stay in the inner tube. By (PF16),
$$
 \mathbb P(E_l^c)\le C\exp(-c\,2^{l\eta})
 \tag{NX8}
$$
for some $\eta>0$.

![Success at a lower height and the test for the previous failure](density.svg)

The central paths are confined up to $H_l$. If one of them leaves the wider inner tube before $H_{l-1}$, the continuation from an extreme allowable column on row $H_l$ must also leave it.

For fixed $\mathcal A_l$ the event $G_l$ is decreasing and convex in the remaining uniforms, up to null sets. Indeed for each of the two outer starts compare the maximum constrained to the indicated exterior region with every unrestricted candidate. The constrained score is fixed and all other scores are affine with nonnegative coefficients. Countably many comparisons suffice and optimal paths are unique almost surely. Use false for failed attainment of the constrained score. On $G_l$ every exterior value $V_l(i)$ can be computed by the restricted maximum, hence every $\mathcal O_N$-measurable variable has an $\mathcal A_l$-measurable version agreeing there. We can use arbitrary fixed values outside the domain of these formulas.

There exists $C_l\in\mathcal A_l$ with
$$
 E_l\cap E_{l-1}^c\subset C_l,\qquad
 \mathbb P(C_l)\le C\exp[-c(2^l/(l+1)^2)^\eta]\qquad(l>l_0).
 \tag{NX9}
$$
For $l=l_0$ take $C_l$ to be the whole space. To test $G_{l-1}^c$ compute the two restricted outer paths through $H_l$ and continue them from their first entrance points using the upper data. Include in $C_l$ failure of the test for height $H_{l-1}$ on these paths. They agree with the true paths on $G_l$, so the probability cost is at most $\mathbb P(G_l^c)+\mathbb P(G_{l-1}^c)$. For $L_{l-1}^c$ on $L_l$, use the two extreme columns in $|x-\rho H_l|\le r_l$ at row $H_l$. By planarity, one of their upper continuations must leave radius $r_{l-1}$ by first entrance into row $H_{l-1}$. Include this event in $C_l$. This requires a deviation of at least $r_{l-1}-r_l\ge c N/(l+1)^2$ from the corresponding start's line. For distinct heights, (WC2) gives $w_{H_{l-1}-H_l}\le C W_{l-1}$. For equal heights the second failure is impossible. Applying (PF16) and (NX8) proves (NX9).

**Step 3. Summing the conditional density bounds.** Put
$$
 Z_l=\max_{|y-\rho H_l|\le N/2}|P_l(y)|/A_l',\qquad
 X_l(i)=V_l(i)-P_l(i+j_{H_l}).
$$
The variable $X_l(i)$ is exactly $X_{H_l}(i)$ of (PF16). From (NX4), [20, (PF2)–(PF4)](../../results/20-profile/proof.md), and stationarity,
$$
 \|Z_l\|_s\le C_s 2^{l\alpha}\qquad(1\le s<\infty).
 \tag{NX10}
$$
Indeed the interval is within distance $N$ of $j_{H_l}$ by (TU1) and the choice of $l_0$. The maximum of absolute increments over this interval with one endpoint fixed has $s$th norm at most $C_s N^\alpha$ by the maximum bound at this positive power, or by summing the dyadic mesh increments with moment order greater than $s+1/\alpha$. Define the exceptional event
$$
 D_* = E_M^c
       \ \cup\ \bigcup_{l=l_0}^M
       \left(\{Z_l>N^\epsilon\}\ \cup\
              \{\min_{i\in J_N} X_l(i)<-N^\epsilon A_l'\}\right).
 \tag{NX11}
$$

Fix a nonempty $J\subset J_N$ and offsets $f$. Let $D$ be an open interval and $F$ the event in (NX5). On $D_*^c$ there is a first $l$ with $E_l$ true. For that $l$, $C_l$ holds. On $L_l$ we can use the restricted inner paths of Step 1 for each $i\in J$. On $G_l$ use the exterior version of $V_l(N)$. Thus on $D_*^c$ with this $l$, $F$ requires that the restricted variable $T$ in Step 1 belong to an $\mathcal A_l$-measurable translate of $D$. Also $T\ge X_l(i_*)\ge-N^\epsilon A_l'$ there. Since $Z_l\le N^\epsilon$ and $R_l\le C N^\kappa$, (NX7) verifies the height restriction in (NX6) for every $x\ge-N^\epsilon A_l'$. These statements also hold for exterior-measurable offsets by substitution of their exterior versions.

Let $u_l=\mathbb P(G_l\mid\mathcal A_l)$ and define
$$
 B_l=C 2^{l\alpha}(1+R_l+Z_l+|\log u_l|)^b
$$
when $u_l>0$, and $B_l=0$ otherwise. For each exterior event $Q\in\mathcal O_N$ use its exterior version on $G_l$. Integrate the conditional bound (NX6) given $\mathcal A_l,G_l$, after dropping all additional inner constraints except the stated restriction on $T$. This gives
$$
 \mathbb P(Q\cap F\cap D_*^c)
 \le \frac{|D|}{N^\alpha}
       \mathbb E\left[{\bf1}_Q\sum_{l=l_0}^M{\bf1}_{G_l\cap C_l}B_l\right].
 \tag{NX12}
$$
The sum has bounded $p$th norm for every fixed $p\ge1$. In fact $\|{\bf1}_{G_l}B_l\|_{2p}\le C_p 2^{C l}$ by (NX10) and boundedness of $u|\log u|^{2pb}$ for $0<u\le1$. By Hölder's inequality the $p$th norm of each summand gains the factor $\mathbb P(C_l)^{1/(2p)}$. The stretched exponential in $2^l/(l+1)^2$ in (NX9) absorbs the exponential growth in $l$.

**Step 4. The density on the exceptional event.** Fix an integer $q\ge p$. For $j\in J_N$ let $\mathcal A^{(j)}$ omit exactly the $q+2$ row-zero weights of (NX1) for this $j$. Take $N$ large enough for $-N+q<j$ for all $j$. There exists an event $D_j\in\mathcal A^{(j)}$ containing $D_*$ with
$$
 \mathbb P(D_j)\le C_q \exp(-c_q N^\nu)
 \tag{NX13}
$$
for some $\nu>0$. To verify this, keep the tests on $Z_l$, which depend only on upper data. Their probabilities satisfy this bound by the stretched exponential tails in (PF2) at scales at most $C N^\alpha$, since $N^\epsilon A_l'/N^\alpha\ge c N^{\epsilon-\kappa\alpha}$ and there are at most $C N\log N$ columns to test in total.

For the lower tests on $X_l$, replace the omitted weights by zero in the slab scores. A maximum changes by at most $q+2$. The modified tests therefore contain the original lower tests and cost at most the probability of the original tests with threshold increased by $q+2$. Apply (PF16), again with a union bound over at most $C N\log N$ tests.

Finally, on $E_M^c$ one of the four starting columns has a maximizing path deviating from its own line by at least $N/8$. Test for such a path within $q+2$ of the maximum in the modified slab. This event belongs to $\mathcal A^{(j)}$, contains the original failure and requires a path within $2(q+2)$ of the original maximum with the same deviation. The argument of [20, Step 2 of Theorem 2](../../results/20-profile/exits.md) applies to all such paths. Explicitly, (TU2) bounds every lower score divided by $A_M'$ plus $c$ times its deviation divided by $W_M$ by $z$ except on probability $C e^{-c z}$. Including the last entrance changes the deviation by at most $\rho$. By (PF17), the centered upper reward pinned at the translated $j_{H_M}$ divided by $A_M'$ is at most $z+C$ plus half that deviation penalty outside probability $C e^{-c z^\eta}$. The full maximum in the same units is at least $-z$ except on the same type of error by (PF16). Taking $z$ a small fixed multiple of $N/W_M\asymp N^\kappa$, the loss $2(q+2)/A_M'$ is absorbed for large $N$. This proves (NX13).

On $F$ some $j\in J_N$ satisfies $S_N-S_j+f_j\in D$. Use (NX1) for each such $j$ and denote its bound by $K^{(j)}$. Then
$$
 \mathbb P(Q\cap F\cap D_*)\le
 |D|\ \mathbb E\left[{\bf1}_Q\sum_{j\in J_N}{\bf1}_{D_j} K^{(j)}\right].
$$
The $p$th norm of the sum multiplied by $N^\alpha$ is bounded uniformly by (NX13) and the conditional moment in (NX1), since $D_j\in\mathcal A^{(j)}$. Add this scaled sum to that of (NX12) and take conditional expectation given $\mathcal O_N$ to obtain $K_N$. Use the resulting conditional inequality first for rational endpoints of $D$, all sets $J$ and all rational vectors $f$. It holds outside one null set of exterior values. Approximation from larger intervals, continuity of the maximum in its offsets and outer regularity extend it simultaneously to all choices in (NX5). $\square$

## Scaling limits

Let $P$ be a subsequential limit in distribution, locally uniformly on the line, of the linear interpolation of the heights $-N^{-\alpha}S_i$ at $i/N$. For $t\ne0$ and $0<r\le|t|$, put $\mathcal O(t,r)=\sigma(P(x):|x-t|\ge r)$.

**Corollary 2. Conditional author claim under (NX4).** There is a nonnegative $\mathcal O(t,r)$-measurable $K$ with moments $\mathbb E K^p\le C_p$ for all $p\ge1$, uniformly in $t,r$ and the subsequence, such that
$$
 \mathbb P\left\{\sup_{x\in J}(P(x)+f(x))\in D\mid\mathcal O(t,r)\right\}
 \le K |D|/r^\alpha
 \tag{NX14}
$$
simultaneously for all nonempty compact $J\subset[t-r/16,t+r/16]$, continuous $f:J\to\mathbb R$ and Borel $D$. In particular for every fixed continuous function $f$ on a compact interval the maximum of $P+f$ there has almost surely a unique location.

**Proof.** Fix $p>1$. Translate (NX5) to center $\lfloor Nt\rfloor$ and radius $\lfloor 3Nr/4\rfloor$. Every fixed finite list of tested exterior points including the pin at zero has nearest mesh points exterior to the discrete interval for large $N$. The values there relative to the pin are measurable in the translated exterior field. All nearest mesh points to the allowed inner compact set belong to the inner set of (NX5) for large $N$. Translating by the pinned height and multiplying by $N^{-\alpha}$ gives the desired density bound on this mesh with random factor $C K_{\lfloor 3Nr/4\rfloor}$. Pass to a further subsequence of joint convergence of the profile and this factor by tightness. Test the inequality with a bounded continuous nonnegative function of finitely many exterior values and with $D$ an open interval. The lower limit inequality for the left side uses the openness of the test on a finite maximum. The right side converges by uniform integrability. Taking conditional expectation of the limiting factor given the exterior yields a bound of $p$th norm at most $C_p$ on the conditional interval probabilities divided by $|D|/r^\alpha$.

Use countable dense sets of exterior points and inner points. Bounded continuous exterior tests determine the inequality of finite measures on each finite list, hence on the full exterior field by continuity of $P$. The supremum of the ratios over finite sets of inner points in the dense set, rational offsets and rational open intervals has this same $p$th norm bound for each $p>1$. Use this supremum for $K$. Approximate compact sets with their continuous offsets by finite sets of pairs from the dense set times the rationals, in Hausdorff distance on the graph. For each continuous profile the finite maxima converge to the desired one. This proves (NX14) by the open interval inequality and outer regularity.

If there are two distinct maximizing points, choose one different from zero. For some rational $t,r$ as above, this point is strictly inside the inner interval while the other is in the exterior. The two respective maxima over the intersections with the given compact interval agree. The outer one is exterior-measurable and ties have probability zero by (NX14). Taking the countable union proves uniqueness. $\square$

The absolute continuity estimate is conditional on (NX4), which remains open at $\alpha=1/2$ at the selected uniform direction. The proof supplies no sign for the covariance of the two exterior predictions.
