# Failure probabilities on a finite list of scales

Use the setting of [37](../37-avoidance/excursions.md) with labels $p$ in a compact subinterval of $(m_0,\infty)$. Put $d_j=\lfloor n2^{-j}\rfloor$, $1\le j\le M$ with $n\ge 2^{4M}$, and as there use
$$
 A_{k,j}=\frac{Z_{k+d_j}-Z_k-\lambda d_j}{\sqrt{d_j}},
 \qquad
 B_{k,j}=\frac{D_{k+d_j}-D_k+\lambda d_j}{\sqrt{d_j}} .
$$
Here $Z_i=D_{-i}$ and the heights are at ordinary time. Use either of the two orders of the exponential phases. The distributions of the departure heights up to translation agree by [Lemma 3 of 37](../37-avoidance/excursions.md).

**Lemma 1.** There are $c,C>0$ and a fixed $K_0$ such that
$$
 P\{\exists |k|\le 2^M n:\ \#\{j\le M:A_{k,j}>K_0\}>M/4\}
        \le C e^{-c M}.
 \tag{RA1}
$$
For each fixed $K>0$, for any prescribed $k$ and $J\subseteq\{1,\ldots,M\}$ with $|J|\ge M/4$,
$$
 P\{ B_{k,j}\ge-K\text{ for every }j\in J\}
      \le C_K e^{-c_K\sqrt M}.
 \tag{RA2}
$$
The center of the window in (RA1) can be translated deterministically.

## 1. Upper excursions

Use the original phase order by the identity of departure laws. At any fixed origin translate to zero. Jointly with counts $N$ at that station, compare $A_{0,j}$ with $(N(t_j)-rt_j)/\sqrt{d_j}$ at $t_j=d_j/v$. By (ST1) with (SW18) and (SG7) as in (AV5), each error has norm of every fixed order $u$ bounded by $C_u d_j^{-\gamma}$ for a uniform $\gamma>0$. Since $d_M\ge 2^{3M}$, the probability that any such error exceeds one is at most $C_H e^{-H M}$ for any fixed $H$ by a high moment.

For $J\subseteq\{1,\dots,M\}$ take weights $h/\sqrt{d_j}$ on $J$ in (AV6). At fixed $h>0$ their sum is less than one for all large $M$. Then $\exp(x)-1-x\le Cx^2$ on this range bounds the exponent on the right of (AV6) by $C h^2 |J|$, using the geometric sum in (AV5). For large $K_0$ this bounds the probability that the normalized counts on all of $J$ exceed $K_0/3$ by $\exp(-c K_0^2 |J|)$, taking $h$ a sufficiently small constant times $K_0$. Thus at a prescribed origin the event that all the $A$ on $J$ exceed $K_0/2$ obeys this bound plus the approximation error.

Use a grid of spacing $\lceil n2^{-2M}\rceil$ over the stated window, including an extra step at the ends. Its size is $O(2^{3M})$. Take the union bound over this grid and $2^M$ subsets of size at least $M/4$, choosing $K_0$ and $H$ large constants. On one grid interval and its translate by each $d_j$ the maximum centered changes have $u$-norm at most $C_u\sqrt{n2^{-2M}}$ by (ST1) and dyadic summation. Dividing by $\sqrt{d_M}$ and taking a union bound over $O((1+M)2^{3M})$ intervals costs at most $C e^{-cM}$ for a fixed positive tolerance by a high moment. This proves (RA1), with bounded $M$ absorbed into the constant.

## 2. A set of independent approximations

Let $U_l=S(0,le_1)/\sqrt l$ in the event law. For any $l$ and integers $0<m_1<m_2$ with $w_{m_1}\le l\le w_{m_2-m_1}$ there is an approximation $V_l$ measurable in just the rows $[m_1,m_2)$ satisfying
$$
 E|U_l-V_l|\le C\sqrt{w_{m_1}/l}
                          +C\sqrt{l/w_{m_2-m_1}} .
 \tag{RA3}
$$
Indeed translate the increment to the row $m_1$ by adding $(j_{m_1},m_1)$ at both ends. The cost is the first term by (SW18), (SW11), (SW17). Take the conditional expectation of this translated variable on the indicated rows. Replacing rows at and above $m_2$ by independent copies costs at most the second term in first norm by summing (AV4) on the translated interval and dividing by $\sqrt l$. The translated increment depends only on rows at and above $m_1$ by the point-to-point limit. Conditional Jensen gives (RA3).

Put $l_j=\lceil(\rho+\lambda)d_j\rceil$ and $b=\lceil\sqrt M\rceil$ in this paragraph, with $b$ denoting a spacing. Retain a subset of $J$ of size at least $c\sqrt M$ with mutual index distances at least $b$, by taking the largest residue class modulo $b$. For each retained $j$ take $m_{1,j},m_{2,j}$ the first dyadic heights at which the width reaches $l_j2^{-b/4},l_j2^{b/4}$ respectively. These thresholds grow uniformly at large $M$ and the widths are comparable to their thresholds by (SG1). Their ratio tends to infinity, so $m_{2,j}\ge2m_{1,j}$ and $w_{m_{2,j}-m_{1,j}}\asymp w_{m_{2,j}}$. Similarly the chosen row bands are disjoint because successive retained lengths have ratio at least $c 2^b$, giving strictly separated dyadic first crossings for large $M$. In particular all hypotheses of (RA3) hold. The variables $V_{l_j}$ are independent and their errors are at most $C2^{-b/8}$ in first norm. By (AV1), for each fixed $K'$ the probability $P(V_{l_j}<-K'-1)$ is bounded below by a positive constant for large $M$, applying (AV1) at $K'+2$ and Markov to the approximation error. The independence bound and the union bound on errors exceeding one show
$$
 P_\circ\{U_{l_j}\ge-K'\text{ for all }j\in J\}
       \le C_{K'} e^{-c_{K'}\sqrt M}.
 \tag{RA4}
$$

At a prescribed station translate to zero and use the ordinary gap weighting of (AG4). By the argument for (SP4) of [36](../36-separation/ties.md), at each $j$ the error in
$$
 B_{0,j}=\frac{\sqrt{l_j}}{p\sqrt{d_j}}\,U_{l_j}+\text{error}
$$
has every fixed norm bounded by $C_u d_j^{-\kappa}$ under the weighted law, with $\kappa>0$ uniform on the label interval. Use (SP4) at size $d_j$ and the downstream index $i=-d_j$. Thus any error exceeding one has probability at most $C e^{-cM}$ after union over $M$ sites. Apply (RA4) at a fixed sufficiently large $K'$ since the coefficients are bounded away from zero. The passage from the event law costs a square root in probability as in (AV7), proving (RA2). $\square$

