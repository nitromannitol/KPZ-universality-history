# A choice of direction with relative power bounds at all scales

Use independent uniform vertex weights on $[0,1]$. Let $G(x)=g(x,1)$, and let $a>1/2$ be a horizontal mean. Put
$$
 \mathfrak b(a)=\sup_{x\ge0}(G(x)-a x),\qquad
 \psi_a(x)=a x+\mathfrak b(a)-G(x),\qquad
 \ell_a(s)=|\{x\ge0:\psi_a(x)\le s\}|.
$$
Use the [ordinary costs of 19](../19-tilts/basic.md). For a slab of $H$ rows let $R_0^H(d)$ be the maximum from $(0,0)$ to $(d,H-1)$ including both endpoints, less $ad+H\mathfrak b(a)$. Define
$$
 A_H=E|\max_{d\ge0} R_0^H(d)|+\min_{d\ge0}(-E R_0^H(d)),\qquad
 w_H=\#\{d\ge0:-E R_0^H(d)\le2A_H\}.
$$
The displacements $d$ are integers. Write $m(n,a)$ for the first dyadic height with $w_{m(n,a)}\ge n$, and $\Lambda(n)=A_{m(n,a)}$ as in [20, (PF1)](../20-profile/proof.md).

Let $\nu$ be the pushforward of Lebesgue measure on $(0,\infty)$ by $G'$. For $d>0$ write $B(a,d)=[a-d,a+d]$. We use the following condition at $a$ with some $C_0,d_0>0$ and $a-d_0>1/2$,
$$
 \frac{\nu(B(a,r))}{\nu(B(a,R))}\le C_0\frac rR
 \qquad (0<r\le R\le d_0).
 \tag{SL1}
$$

**Theorem 1. Author claim.** Every nonempty open subinterval of $(1/2,\infty)$ contains an $a$ satisfying (SL1). At every such $a$ there is a unique $\rho>0$ with $G'(\rho)=a$. The interior direction $\xi=(\rho,1)/(1+\rho)$ satisfies the strict quadratic support condition (PA1) of [17](../17-variance-power/proof.md). There are $s_0>0$, $c,C>0$, and $1/2<\beta<1$ such that
$$
 \frac{\ell_a(u)}{\ell_a(v)}\le C\sqrt{u/v}
 \quad(0<u\le v\le s_0),\qquad
 c(N/n)^{1/3}\le\frac{\Lambda(N)}{\Lambda(n)}
         \le C(N/n)^\beta\quad(N\ge n\ge1).
 \tag{SL2}
$$
For all integers $T\ge H\ge1$,
$$
 \begin{split}
 c(T/H)^{1/(1+2\beta)}\le w_T/w_H
                  &\le C(T/H)^{1/(2-\beta)},\\
 c(T/H)^{1/5}\le A_T/A_H
                  &\le C(T/H)^{\beta/(2-\beta)} .
 \end{split}
 \tag{SL3}
$$
The constants can depend on a compact interval of means, $C_0$ and $d_0$, with $d_0$ reduced if necessary. For every $0<\alpha<1/3$ all heights satisfy [the record condition (NY2)](../26-records/record-cost.md) with one $B$ depending also on $\alpha$.

The selection uses a stopping rule for nested intervals of means. The ordinary upper bounds come from [19, (TU1),(TU15),(TU21)](../19-tilts/STATUS.md) and [20, (PF2),(PF4)](../20-profile/proof.md). The input on the lower side is [26, (NY17)](../26-records/smooth.md), applied at a preceding maximum of the cost divided by a power of the width. We use it before knowing that every height is a record.

## Proof

**Step 1. Selection.** The axis bounds and continuous differentiability in [19, the start of Proposition 1](../19-tilts/basic.md) imply that $\nu$ is finite on every compact interval inside $(1/2,\infty)$ and positive on every nonempty open subinterval. Indeed all contact ratios over a compact interval of means stay in a compact subset of $(0,\infty)$ and the preimage of each open subinterval contains an open set.

Take $B_0=B(x_0,R_0)$ of positive radius inside the prescribed open interval. For $B_i=B(x_i,R_i)$ put $D_i=\nu(B_i)/R_i$. Choose $z_i\in B(x_i,R_i/8)$ with
$$
 \nu(B(z_i,r))\le100 D_i r\quad(0<r\le R_i/2).
 \tag{SL4}
$$
One can take the least such center. Indeed for each violating center take a violating ball. Its interior gives an open cover of the violating centers. For each finite family choose disjoint closed balls greedily in order of decreasing radius, discarding those that meet a chosen ball. Their triples cover the family. The sum of the chosen radii is at most $\nu(B_i)/(100D_i)=R_i/100$, since the balls lie in $B_i$. Thus the length covered by the family is at most $6R_i/100$, less than $R_i/4$. A finite subcover would be necessary if every center violated the test. The set of admissible centers is closed, since a strict violation at radius below $R_i/2$ persists after slightly increasing the radius and moving the center. The last radius cannot violate the bound.

Test the radii $R_i/8,R_i/16,\ldots$ at $z_i$. At the first radius $r$ with $\nu(B(z_i,r))< D_i r/2$, set $x_{i+1}=z_i$ and $R_{i+1}=r$. If there is no such radius, take $a=z_i$ and stop. For an infinite sequence take the unique point $a$ in all the nested balls. Thus $R_{i+1}\le R_i/8$, $D_{i+1}<D_i/2$, $|a-x_i|\le R_i/4$ and $|a-z_i|\le R_{i+1}/4$. At a last index use $R_{i+1}=0$ in these comparisons of locations.

For $R_{j+1}/2<r\le R_j/2$,
$$
 \nu(B(a,r))\le C D_j r .
 \tag{SL5}
$$
For $r\le R_j/4$ use (SL4) at radius $2r$. Otherwise use $B(a,r)\subset B_j$.

Conversely for $16 R_{i+1}<R\le16 R_i$,
$$
 \nu(B(a,R))\ge c D_i R .
 \tag{SL6}
$$
If $R\ge2R_i$, then $B(a,R)$ contains $B_i$. Otherwise choose the largest tested dyadic radius at most $\min(R/2,R_i/8)$, including the radii before the test stopped. It is at least $R/16$ and strictly larger than $R_{i+1}$, since $R>16 R_{i+1}$. Its ball centered at $z_i$ lies in $B(a,R)$ and the stopping rule gives the required lower bound.

Take $0<r\le R\le R_0/2$. For $r>R/32$ use monotonicity of the mass. Otherwise the indices of (SL5) and (SL6) obey $j\ge i$ since $r\le R_i/2$. Thus $D_j\le D_i$ gives (SL1). This proves existence with a uniform $C_0$.

**Step 2. From derivative to cost sublevels.** At every point satisfying (SL1) we have $\nu(B(a,r))\le C r$ at small radii. In particular $\nu(\{a\})=0$. The nonempty contact interval therefore consists of one ratio $\rho$. Since $G'$ is monotone, for $x$ close to $\rho$ the whole interval joining them maps into $B(a,|G'(x)-a|)$. This gives $|x-\rho|\le C|G'(x)-a|$. Integrating gives the strict quadratic lower bound for $\psi_a$ locally. At $u=x/(1+x)$ the deficit for $f(u)=g(u,1-u)$ is $(1-u)\psi_a(x)$. The change of variable has derivative bounded above and below near $\rho$. The two endpoints have strictly positive deficits by the axis gaps and compactness gives (PA1) on the rest of $[0,1]$.

Write $L_s=\ell_a(s)$. For small $s$ the sublevel lies strictly inside $(0,\infty)$ and $s/L_s\to0$ uniformly on compact intervals of means by uniform continuity of $G'$ near the contact ratios. In fact $[\rho-Ms,\rho+Ms]$ lies in the sublevel eventually for each fixed $M$. We have
$$
 \nu(B(a,s/(2L_s)))\le L_s,\qquad
 \nu(B(a,4s/L_s))\ge L_s/4.
 \tag{SL7}
$$
At the two endpoints of the sublevel the outward derivative of $\psi_a$ is at least $s/L_s$ by convexity. This gives the first bound. One side of the sublevel has length at least $L_s/2$. On its first half the outward derivative is at most $4s/L_s$ by the secant to its far endpoint, giving the second bound.

For $u\le v$ put $t=L_u/L_v$. If $4u/L_u>v/(2L_v)$, then $t<8u/v$. Otherwise (SL1) and (SL7) give
$$
 t/4\le \nu(B(a,4u/L_u))/\nu(B(a,v/(2L_v)))
 \le 8 C_0(u/v)/t .
$$
This proves the first bound in (SL2).

**Step 3. Width ratios and the records.** Fix the exponent $\beta$ from (TU21) and (PF2), increased into $(1/2,1)$ if necessary. Increasing it preserves the inequalities by $w_T/w_H\ge c$ from (TU1) and (TU15). For $T\ge H$ put $q=T/H$, $b=A_T/A_H$, $x=w_T/w_H$. We have
$$
 c\le b\le C x^\beta,\qquad x\le C \sqrt{q b}.
 \tag{SL8}
$$
The last inequality follows from $w_H\asymp H\ell_a(A_H/H)$ by (TU1) and Step 2 when $A_T/T\le A_H/H$ and $H$ is sufficiently large. For the reverse ordering use $x\le C q$ by (TU15) and $b>q$. To cover bounded $H$ compare first with a sufficiently large fixed height, since the costs and widths at bounded heights are bounded above and below. In particular $w_T\le C\sqrt{T A_T}$. Together with $A_T^2w_T\ge cT$ this implies $A_T\ge c w_T^{1/3}$ and $\Lambda(n)\ge c n^{1/3}$.

Fix $0<\alpha<1/3$. At a sufficiently large record $H$ of (NY2) with fixed $\alpha,B$ and every integer multiple $T=qH$, [26, (NY17)](../26-records/smooth.md) and [20, (PF16)](../20-profile/exits.md) give
$$
 c q w_H A_H^2\le\sum_j k_T(j)\le C w_T A_T^2 .
 \tag{SL9}
$$
The upper bound is summation of the stretched exponential in $|j|/w_T$. Thus $q\le C x b^2$. Inserting this into (SL8) gives $b\ge c x^{1/3}$.

For $N\ge1$ choose $r\le N$ maximizing $\Lambda(r)/r^\alpha$. The maximizing $r$ tends to infinity as $N\to\infty$ by the absolute lower bound just proved. Take $H=m(r,a)$ and $T=m(N,a)$. Then $w_H\asymp r$, $w_T\asymp N$, and $H$ is a record for a fixed $B$, by maximality up to $r$ and (PF2) between $r$ and $w_H$. The two heights are dyadic with $H\le T$, so (SL9) applies for large $N$. Hence
$$
 c(N/r)^{1/3}\le \Lambda(N)/\Lambda(r)\le(N/r)^\alpha .
$$
It follows that $r\ge c' N$, uniformly. Therefore $\Lambda(n)\le C (n/N)^\alpha\Lambda(N)$ at every $1\le n\le N$, by maximality and (PF2). Taking $N=w_H$ and using (PF4) gives (NY2) with a common $B$ at every height $H$.

**Step 4. The full powers.** We now have $q\le C x b^2$ also for general $T\ge H$. For a sufficiently large $H$ apply (SL9) with $\lfloor T/H\rfloor H$ in place of $T$, using comparability at heights within a factor two by (TU1),(TU14)–(TU15). For bounded $H$ use $A_T^2 w_T\ge cT$. This proves $b\ge c x^{1/3}$ in general. Apply it to $H=m(n,a)$ and $T=m(N,a)$ for the lower power in (SL2). The upper power is (PF2). Now $q\le C x b^2$ and $b\le C x^\beta$ give the lower power for $x$, and $x\le C\sqrt{q b}$ gives $q\le C q^{1/2} b^{5/2}$. The two upper bounds follow by inserting $b\le C x^\beta$ in (SL8). This proves (SL3). $\square$

