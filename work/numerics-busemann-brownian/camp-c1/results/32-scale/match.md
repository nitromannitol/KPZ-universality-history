# Matching the stationary and ordinary scales

Keep the setting of [Proposition 1](slabs.md) and [Proposition 2](paths.md). For each exposed label $p$ let $K_m(i)$ be the first entrance column on row $m$ of the recovering path from $(i,0)$. Let $S(x,y)=B(x,y)-(p,q(p))\cdot(y-x)$.

**Theorem 3.** Uniformly over $p\in I$, including labels without a unique contact,
$$
 c\sqrt{w_m}\le A_m\le C\sqrt{w_m}.
 \tag{SW17}
$$
For exposed labels and any fixed $1\le u<\infty$,
$$
 \left\|S(0,(\lfloor\rho m\rfloor,m))\right\|_u\le C_u A_m,\qquad
 \left\|\max_{(x,r)\in\pi_m(0)}|x-\rho r|\right\|_u\le C_u w_m,
 \tag{SW18}
$$
where $\pi_m(0)$ includes the recovering segment through its first entrance on row $m$. The width in this result depends on the slope. The proof does not require a uniform quadratic shape gap.

The lower comparison in (SW17) is (SW1). For the other comparison use the profile both to compare $U_0^m$ to a translate and to control the maximum over starts in the crossing proof. The first comparison uses disjoint ordinary paths as in [04, (P10)](../04-spread/proof.md).

## 1. Comparison to a stationary profile

Take an exposed label. A recovering path exists and has the contact direction. In fact on each level the cocycle is almost surely uniformly sublinear after centering by (KW3) of [31](../31-width/proof.md) or directly by the two axis moment bounds, a union bound and Borel–Cantelli. The uniform shape theorem and equality along the path give the assertion by uniqueness of the contact. In particular every finite row is reached. The path is almost surely unique. Indeed to compare the two neighboring future heights at a vertex, their difference is the difference of the outgoing increments at that vertex. In the point-to-point approximation from the two successors, the weight at the first successor enters only the value from that successor, additively. The remaining difference has a limit after subtracting this weight and is measurable off that site. Continuity and independence of the weight exclude equality. Use countability of vertices. Thus paths that meet have identical subsequent steps.

Write $A=A_m,w=w_m,j=j_m$ and use the top height $H(y)=S((y,m),(j,m))$ and the centered value $F_i=S((i,0),(j,m))$. Then
$$
 F_i=\max_{y\ge i}\{R_i^m(y)+H(y)\}=R_i^m(K_m(i))+H(K_m(i)).
 \tag{SW19}
$$
This follows by domination on paths with a final vertical step and by recovery, with the sign from the chosen order of endpoints.

The axis upper moments give, for every $u\ge1$ and real $L\ge1$,
$$
 \left\|\max_{|y-j|\le L}|H(y)|\right\|_u+
 \left\|\max_{|i|\le L}|F_i-F_0|\right\|_u\le C_u\sqrt L .
 \tag{SW20}
$$
Use the dyadic aligned-block argument of [30, (ST3)](../30-stations/transport.md). By (SW1), $\sqrt w\le C A$. Hence for any fixed $\beta>0$ the variable
$$
 V=\sup_{y\in\mathbb Z}\big\{|H(y)|/A-\beta |y-j|/w\big\}
$$
has bounded moments of every fixed order uniformly. Indeed for a tail threshold $z\ge1$, use (SW20) on the central interval of radius $w$ and then bound the sum over shells of radii $2^l w$ by $\sum_{l\ge0}C_u 2^{lu/2}/(z+\beta 2^l)^u$. Choose $u$ arbitrarily large.

For the ordinary maximizing displacement $J$ from zero, (SW12) and the lower-tail bound of Proposition 1 on $U_0^m$ give all moment bounds on $|J-j|/w$. In particular $\|H(J)\|_u\le C_u\sqrt w$ by dyadic subdivision of the distance from $j$, (SW20) and Hölder, with distance tail power chosen larger than $2u$. The same argument will apply at $K_m(0)$. To bound the latter, first note $F_0\ge R_0^m(j)$ and the expected absolute value of that fixed-end score is at most $e_m+2D_m$. Its negative part therefore has $u$-norm at most $C_u A$ by the log concave cdf estimate. By (SW12) the score on the recovering path before the terminal step is at most $A(V'-c\max |x-\rho r|/w)$ with $V'$ bounded in all moments. Add a constant to $V'$ to include the entrance vertex in the displacement maximum. In (SW19), $H(K_m(0))/A$ is at most $V+\beta(|K_m(0)-\rho m|/w+C)$ by (SW11). Take $\beta<c/2$ to absorb this displacement. This proves the displacement estimate of (SW18), in particular $\|H(K_m(0))\|_u\le C_u\sqrt w$. From
$$
 U_0^m+H(J)\le F_0\le U_0^m+H(K_m(0))
$$
and (SW12) we get
$$
 \|U_0^m-F_0\|_u\le C_u\sqrt w,\qquad
 |E U_0^m|\le C\sqrt w,\qquad \|U_0^m\|_u\le C_u A .
 \tag{SW21}
$$
These and (SW11),(SW20) give the remaining assertion of (SW18).

## 2. Ruling out an excessive ordinary cost

Suppose (SW17) fails along exposed labels, so along a sequence $\sqrt w/A\to0$. For fixed $L\ge1$ let $l=\lceil L w\rceil$. By (SW21) on a translate and by the centered sums on the two horizontal ends,
$$
 \|U_l^m-U_0^m\|_2\le C\sqrt{L w}.
$$
Indeed compare the two $U$ values to the two centered cocycles with displacement $(j,m)$ and use (SW20) twice. For any real $x$,
$$
 P(U_0^m>Ax,\ U_l^m>Ax)\le P(U_0^m>Ax)^2+C/L .
 \tag{SW22}
$$
The two ordinary optimizers either have the same terminal, an event of probability at most $C/L$ by the first moment of their displacement from the translated $j$, or are disjoint by uniqueness of the ordinary optimal suffix from every site. Use the disjoint occurrence inequality of [Proposition 2](paths.md) in the latter case.

Pass to any subsequential limit $U$ of $U_0^m/A$, using the moment bounds of (SW21). At fixed $L$, the joint law in (SW22) after scaling tends to $(U,U)$. At continuity points of its marginal distribution, $P(U>x)\le P(U>x)^2+C/L$. Send $L$ to infinity. This forces $U$ to be deterministic, and it has mean zero by (SW21) and uniform integrability. Thus $D_m/A\to0$ along the original sequence.

It remains possible at this point that the free endpoint is important, with $e_m$ large compared to $D_m$. To exclude this, let $y$ be an integer median of the free maximizing column. By the displacement estimate for $J$ and the first moment of $U_0^m$, on each side of $y$ including $y$ there is with probability at least $1/4$ a path to that side within $Cw$ of $y$ with score at least $-8D_m$. Rotate the left event by a half turn about the midpoint of $(0,0)$ and $(y,m-1)$. As in (SW9), Harris and exchange of tails at an intersection give
$$
 P\{R_0^m(y)+\max_{0\le i\le C w}U_i^m\ge-16D_m\}\ge 1/16 .
 \tag{SW23}
$$
For all starts in this maximum the ordinary optimizing terminal $J_i$ lies between those from the two extreme starts. Indeed paths in reversed endpoint order would meet, and once they meet the free optima agree thereafter. Consequently $\|\max_i |J_i-j|\|_u\le C_u w$ by the bounds at just the two ends. Apply (SW20) on dyadic distance ranges to obtain $\|\max_i |H(J_i)|\|_1\le C\sqrt w$. By (SW19), $U_i^m\le F_i-H(J_i)$, and $E|F_0|\le D_m+C\sqrt w$. Thus the expected positive part of this maximum is at most $C(D_m+\sqrt w)$. By Markov and (SW23) the fixed-end score is at least $-C'(D_m+\sqrt w)$ with probability at least $1/32$. Estimate (SW4) gives
$$
 e_m\le a_m(y)\le C''(D_m+\sqrt w).
$$
Dividing by $A$ contradicts $A=e_m+D_m$. This proves (SW17) uniformly on the exposed labels.

Finally approximate any remaining label by exposed labels in a slightly larger compact interval. For fixed $m$ all columns counted by their widths belong to a common finite set by (SW1) and the bound on $j_m$. The upper limit of the widths is at most the width of the limiting label, since the defining sublevel inequality is closed. Continuity of $A_m$ now gives its upper bound in (SW17) at the remaining label. $\square$

