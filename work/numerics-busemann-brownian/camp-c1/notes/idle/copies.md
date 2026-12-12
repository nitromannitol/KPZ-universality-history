# One-mean prediction by independent upper profiles

Use the selected uniform law and direction, or any fixed horizontal mean $a>1/2$ for which the inputs below hold. Use [19](../../results/19-tilts/STATUS.md), [20](../../results/20-profile/whole-proof-check.md) and [21](../../results/21-counts/STATUS.md) with their convention for first entrance to a row. Assume only the two-sided bound at this mean
$$
 c_0 n^\alpha\le\mathbb E|B_a(0,ne_1)-a n|\le C_0 n^\alpha,
 \qquad n\ge1,\qquad 0<\alpha<1 .
 \tag{ICR1}
$$
The assumption is (WC1) of 21. Write $W=w_T(a)$, $A=A_T(a)$, $\rho$ for the contact ratio and $\mathcal F_T$ for the weights on rows at least $T$. Use the original weights below row $T$ and $k\ge2$ independent copies on and above row $T$. Denote the horizontal unit increments at $(i,0)$ in the respective fields by $I_i^l$, $1\le l\le k$, taking the first copy as the original.

**Theorem 32. Author proof pending checks.** There are constants $C,c,\theta>0$ such that
$$
 \begin{split}
 \left\|\sum_{i=0}^{W-1}
   \left(\max_{l\le k}I_i^l-\min_{l\le k}I_i^l\right)\right\|_q
    &\le C A\{q+\log(2k)\}^C,\qquad q\ge1,\\
 \mathbb E\left[\max_{l\le k}I_0^l-\min_{l\le k}I_0^l\right]
    &\le C W^{\alpha-1}\log(2k)^C,\\
 \mathbb P\left\{\mathbb E[|I_0^1-I_0^2|\mid\mathcal F_T]
                    > z W^{\alpha-1}\right\}
    &\le C e^{-c z^\theta},\qquad z\ge1 .
 \end{split}\tag{ICR2}
$$
All bounds hold uniformly in integers $T\ge1$. Thus [the direction helper's (DO2)–(DO3)](../direction/predictors.md) hold under (ICR1) at one mean. In detail, for $Z=F((I_i^1)_{i\in J})$ where $J$ is finite and $|F(x)-F(y)|\le\sum_{i\in J}L_i|x_i-y_i|$, $L_i\ge0$, we have
$$
 \|\mathbb E[Z\mid\mathcal F_T]-\mathbb E Z\|_q
     \le C q^C W^{\alpha-1}\sum_{i\in J}L_i,\qquad q\ge1.
 \tag{ICR3}
$$

The ideas are to use the count of middle entrances from [the angular argument of the moments helper](../moments/angles.md) with many independent upper copies, and to clip an ordinary score difference at the range allowed by their middle profiles. Only the number of relevant middle sites enters with a power. The number of independent upper copies enters logarithmically.

![Middle entrances and two clipped score comparisons](copies.svg)

## Proof

**Step 1. A deterministic variation inequality.** Let $\mathcal J$ be a finite set of entrance columns at an intermediate height $h\ge1$. Write $R_i(j)=R_i^h(j;a)$ for the centered first-entrance scores in the common lower slab, taking $R_i(j)=-\infty$ for $j<i$. Let $P_l(j)$ be $k$ profiles with $|P_l(j)|\le B$ for $j\in\mathcal J$, and put
$$
 f_l(i)=\max_{j\in\mathcal J}\{R_i(j)+P_l(j)\},
 \qquad 0\le i\le W .
$$
Assume all these values are finite. Write $\delta_l(i)=f_l(i)-f_l(i+1)$. Then
$$
 \sum_{i=0}^{W-1}\big(\max_l\delta_l(i)-\min_l\delta_l(i)\big)
 \le4B\binom{\#\mathcal J}{2}.
 \tag{ICR4}
$$

Indeed at a given $i$ choose the maximizing and minimizing profiles $p,q$ for the differences and take maximizers $j$ for $f_p(i)$ and $j'$ for $f_q(i+1)$. Write $D_i=R_i(j)-R_i(j')$ and similarly $D_{i+1}$, allowing $D_{i+1}=-\infty$ when $j=i$. If $j\ge j'$, the exchange of crossing paths gives $D_i-D_{i+1}\le0$, so testing $j,j'$ at the other two starts shows the range is zero. If $j<j'$, testing both choices for both unknown maxima yields
$$
 \delta_p(i)-\delta_q(i)\le
 \min(D_i-D_{i+1},\ D_i+2B,\ 2B-D_{i+1},\ 4B).
$$
For example test $j'$ for both $f_p(i+1),f_q(i)$ to get the second bound, and $j$ for both to get the third when $j$ is available. Testing $j'$ for $f_p(i+1)$ and $j$ for $f_q(i)$ gives the fourth. The first uses the other pairing. Since the range is nonnegative and $D_i\ge D_{i+1}$ by the crossing inequality, the minimum equals
$$
 [D_i]_{-2B}^{2B}-[D_{i+1}]_{-2B}^{2B},
 \qquad [x]_{-2B}^{2B}=\max(-2B,\min(x,2B)).
$$
For each pair $j<j'$ extend $D_i=-\infty$ at all $i>j$. The clipped sequence is nonincreasing on the full interval. Sum its nonnegative drops for all pairs and telescope, proving (ICR4).

**Step 2. Scores and displacements for all copies.** It suffices first to consider $T\ge2$. Take $h=\lfloor T/2\rfloor$ and use the two slabs of heights $h$ and $T-h$. By [21, (WC2)](../../results/21-counts/growth.md), both widths are comparable to $W$, and both costs comparable to $A\asymp W^\alpha$. Consider all the recovering paths through these slabs for starts $0\le i\le W$ and all $l\le k$. Uniformly for $R\ge1$, except for probability at most $C k e^{-c R^\theta}$, each of these paths

* stays inside $|x-r\rho|\le R W$ at all visited sites $(x,r)$ up to first entrance to row $T$,
* has score at least $-R A$ in each of the two slabs separately, with the supporting plane subtracted.

Also, on an event with the same error bound, the centered profiles on row $h$ relative to column $d_h=\lfloor h\rho\rfloor$ have absolute value at most $R A$ at all used entrance columns.

Here and below decrease $\theta$ or adjust constants as necessary. For details, first at heights $v=h,T$ the tube bound follows from [20, (PF16)](../../results/20-profile/exits.md) at the two extreme starts, using ordering and continuation after meeting for the intermediate starts. The simultaneous scores to height $v$ satisfy
$$
 R_i^v(K_v^l(i);a)=X_v^l-S_i^l-P_v^l(K_v^l(i)),
$$
where $K_v^l(i)$ is the entrance column, $X_v^l=B_a^l(0,(d_v,v))-a d_v-\mathfrak b(a)v$, $S_i^l=B_a^l(0,(i,0))-a i$ and
$$
 P_v^l(j)=B_a^l((j,v),(d_v,v))+a(j-d_v).
$$
This identity is recovery and additivity as in [21, (WC9)](../../results/21-counts/counts.md). The quantity $X_v^l/A$ has a stretched exponential tail by (PF16), and $\max_{i\le W}|S_i^l|/A$ does by [Corollary 31](intrinsic.md) at this mean. To bound the last term restrict displacements to a tube of radius $\sqrt R W$, with a stretched exponential error. The maximum absolute centered profile on a deterministic interval of that radius divided by $A$ exceeds $R$ with at most a stretched exponential probability, by (IST7) and $A\asymp W^\alpha$. To handle both sides of the reference, start the interval at its left end and subtract the value at the reference. This proves a stretched exponential bound at each height. Subtract the two initial scores to cover the second slab, and use a union bound over the copies. Fixed changes of the constants in the thresholds are absorbed in $c,C$. These arguments also prove the indicated bound for the middle profiles.


**Step 3. The middle count.** Let $\mathcal J$ be the union over all copies and tested starts of the entrance columns at height $h$. We claim
$$
 \mathbb P\{\#\mathcal J\ge s\}\le C k e^{-c s^\theta}\qquad(s\ge1).
 \tag{ICR5}
$$
Take one representative path for each of any $s$ distinct integer entrances, with $s$ large. There are at most $W+h+1\le C T$ possible entrances, so we may assume $s\le C T$. On these paths order one before another when they are disjoint in rows $[0,h)$ and the former is to the left there. This is a strict partial order by planarity and the order of columns along disjoint paths. Incomparable paths meet in the first slab. Any such pair cannot meet in $[h,T)$, since the segments between the two meetings would be ordinary geodesics for the same weights with the same endpoints but distinct first entrances at height $h$. This is impossible by uniqueness of finite geodesics, simultaneously for all pairs of lattice sites. Thus a chain gives disjoint paths in the first slab and an antichain gives disjoint paths in the second. Grouping the paths by the lengths of the longest chains ending there, some slab has at least $l=\lfloor\sqrt s\rfloor$ disjoint segments.

For clarity, here is the disjoint count estimate with a stretched exponential error, using [21, Step 2](../../results/21-counts/counts.md). Fix $0<\delta<\min(1/16,(1-\alpha)/8)$, put $R=l^\delta$ and apply Step 2 above. Up to the indicated error it suffices to count disjoint paths of score at least $-R A$ in the deterministic tube. For either slab of height $m$ split into $L=\lceil l^{1/4}\rceil$ consecutive pieces of heights $m_j$ equal to $m_0=\lfloor m/L\rfloor$ or $m_0+1$. All heights go to infinity with $s$, since $s\le C T$. The widths $w_{m_j}$ satisfy $W/w_{m_j}\le C L$, and the corresponding costs are comparable to $A_{m_0}$, with $A/A_{m_0}\le C L^\alpha$ by (WC2). On each first row cover the tube by at most $C R L$ deterministic intervals of at most $w_{m_j}$ consecutive columns. By (TU2), except for probability $C R L^2 e^{-c l^{1/8}}$, every segment starting there has score at most $l^{1/8}A_{m_j}$ through its piece.

If a tested path in this slab has $d$ pieces of score strictly above $-A_{m_j}$ then
$$
 -C R L^\alpha A_{m_0}
 \le C d l^{1/8} A_{m_0}-c(L-d) A_{m_0}.
$$
This gives $d\ge c' L l^{-1/8}$ since $R L^\alpha=o(L)$. Among $l$ disjoint paths there is therefore a piece with at least $c' l^{7/8}$ such high segments. At least $l^{1/2}$ of them start from a single covering interval for large $l$. The probability of even one such high segment at a prescribed interval is at most $1-p$ for a uniform $p>0$ by [21, (WC3)](../../results/21-counts/growth.md). The existence of one is increasing. Disjoint segments have disjoint witnesses in the independent weight coordinates. Thus the probability of $\lceil l^{1/2}\rceil$ such disjoint segments is at most $(1-p)^{\lceil l^{1/2}\rceil}$ by the increasing-event disjoint occurrence bound used in 21. The same finite reduction works here, truncating columns, writing the uniforms in independent binary digits, truncating from below and using strict score inequalities before taking limits. Sum over at most $C R L^2$ intervals. Together with the failure probabilities from Step 2 and both slabs this proves (ICR5), reducing $\theta$ to a positive value.

**Step 4. Variation and maximal moments.** Use $\mathcal J$ from Step 3, and let $B$ be the maximum of $|P_h^l(j)|$ over $l\le k$ and $j\in\mathcal J$. The estimate in Step 2 for $B/A$ applies here even when a different copy uses column $j$, because the deterministic interval estimate there bounds the whole profile of every copy. Recovery gives the representation of Step 1 with $\delta_l(i)=I_i^l-a$. Indeed the actual maximizing column for each copy and start belongs to $\mathcal J$. Thus (ICR4) gives the pointwise bound $2 B(\#\mathcal J)^2$.

For a nonnegative $V$ with $\mathbb P(V>v)\le C k e^{-c v^\theta}$ for $v\ge1$ we have $\|V\|_q\le C'(q+\log(2k))^{1/\theta}$ for $q\ge1$. For instance take the tail above a threshold $C'\log(2k)^{1/\theta}$, after which the union factor is absorbed by halving $c$, then integrate or sum on doubled thresholds. Applying this to $B/A$ and $\#\mathcal J$ and using Hölder proves the first bound in (ICR2). Take $q=1$ and use joint horizontal stationarity and $A\asymp W^\alpha$ for the second. For $T=1$ the same two bounds follow from the uniform unit tails of [01](../../results/01-moments/proof.md), since $W$ is bounded above and $A$ bounded below.

**Step 5. Conditional estimates.** For an upper field $b$ let
$$
 Z(b)=\mathbb E_{\omega,b'}|I_0(\omega,b)-I_0(\omega,b')|,
$$
using an independent lower slab $\omega$ and an independent upper field $b'$. On $k$ independent upper fields $b_1,\ldots,b_k$ the $Z(b_l)$ are independent and identically distributed. Simultaneously testing them against the same $\omega,b'$ gives
$$
 \mathbb E\max_{l\le k} Z(b_l)
 \le \mathbb E\left[\max_{l\le k+1}I_0^l-\min_{l\le k+1}I_0^l\right]
 \le C W^{\alpha-1}\log(2k+2)^C .
$$
If $z$ is large, choose $k$ of order $\exp(c_1 z^{1/C})$ for $c_1$ small enough that the last bound is at most $z W^{\alpha-1}/2$. Markov's inequality for the maximum and independence give
$$
 (1-\mathbb P\{Z(b_1)>z W^{\alpha-1}\})^k\ge1/2 .
$$
This proves the last estimate of (ICR2) after changing constants. The second copy is independent of $\mathcal F_T$, so applying the Lipschitz bound, conditioning and using the triangle inequality in $L^q$ gives (ICR3).

## Scope

Only (ICR1) at the observed mean is imposed. The conditioning here is on a full upper half-plane of weights. A horizontal increment half-line is a different observation, and the dyadic condition (J1) remains open.

