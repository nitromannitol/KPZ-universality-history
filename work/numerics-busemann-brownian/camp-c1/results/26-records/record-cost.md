# Ordinary passage at a record of the cost as a function of width

Use independent uniform weights on $[0,1]$ at a horizontal mean $a$ in a fixed compact interval $I$ in $(1/2,\infty)$, with the notation $G,\mathfrak b,\psi_a,\rho,A_H,w_H,R_i^H(d+i),a_H(d)$ of [19](../19-tilts/basic.md). Let $m(n)=m(n,a)$ and $\Lambda(n)=\Lambda_a(n)$ be as in [20, (PF1)](../20-profile/proof.md). We use $0<\beta<1$ from (TU21) on a slightly larger compact interval, increasing it if needed for the exponent in (PF2). Write $A=A_H$ and $W=w_H$. By (TU1) and (TU21), uniformly over the interval,
$$
 W\ge c H^{1/3},\qquad W\le C H,\qquad A/W\to0,\qquad A/H\to0 .
 \tag{NY1}
$$
Indeed $H\le C A^2 W$ and $A\le C W^\beta$. For every fixed $D>0$ the whole sublevel $H\psi_a\le D A$ eventually lies in a common compact subset of $(0,\infty)$, by the axis bounds at the beginning of [19](../19-tilts/basic.md). On it $|G'-a|\to0$ uniformly. For this, pass to a converging sequence of parameters and arguments and use continuity of $\psi$ and $G'$ at the limiting contact. This argument allows an interval of contacts.

Fix $0<\alpha<\min(\beta,1/3)$ and $B\ge1$. For an integer height $H$ put $A=A_H$, $W=w_H$. Call $H$ a **record** for these parameters when
$$
 \Lambda(r)\le B (r/W)^\alpha A\qquad (1\le r\le W).
 \tag{NY2}
$$
By (TU1), (TU15), (PF2), (PF4), each $h\in[H/2,H]$ has $w_h\asymp W$, $A_h\asymp A$ and satisfies (NY2) with a fixed larger constant if $H$ satisfies (NY2). At records $A\ge (4B)^{-1}W^\alpha$ by taking $r=1$, so $A$ tends to infinity there. The constants below can depend on $I,\alpha,B$.

**Proposition 1. Author claim.** At every sufficiently large record and each fixed $D\ge1$ one has
$$
 \begin{split}
 &H\psi_a(x)\le D A\quad\Longrightarrow\quad
     |G'(x)-a|\le C_D A/W,\\
 &H\psi_a(d/H)\le D A,\quad d\in\mathbb Z_{\ge0}
       \quad\Longrightarrow\quad a_H(d)\le C_D A .
 \end{split}
 \tag{NY3}
$$
For every interval $I$ of at most $W$ starting columns,
$$
 \mathbb P\{\text{some }i\in I,\ d\ge0:
       H\psi_a(d/H)\ge D A,\ R_i^H(i+d)\ge -D A/4\}
 \le C e^{-c D^{\,1-\beta}} .
 \tag{NY4}
$$
Here $c,C$ do not depend on $D$ and the lower bound required on $H$ may depend on $D$. For every $F>0$,
$$
 \mathbb P\{U_0^H\le-F A\}\ge p_F>0
 \tag{NY5}
$$
at all sufficiently large records.

The arguments use [19, (TU21)](../19-tilts/proof.md), the comparison to a nearby plane [20, (PF5)](../20-profile/proof.md), and [the negative event (NL6)](tails.md). A large change in slope over an interval with bounded shape cost would force the cost at an intermediate slope to be small. The negative event at the original slope precludes this.

## Proof

**Step 1. Arbitrarily low scores at height $H$.** We show (NY5). Take $K$ large and fixed, and set $M=\lfloor W/K\rfloor$. Choose $r\le M$ maximizing $\Lambda(r)/r^{\alpha/2}$ over $1,\ldots,M$. By (PF2), (PF4) and (NY2),
$$
 B(r/W)^\alpha A\ge\Lambda(r)\ge(r/M)^{\alpha/2}\Lambda(M)
       \ge c (r/M)^{\alpha/2}(M/W)^\beta A .
$$
Thus $r\ge c_K W$ and $r$ has the earlier-length comparison in (NL1) with exponent $\alpha/2$ and a constant independent of $K$, since by (PF11) the expected one-sided maximum there is comparable to $\Lambda$. By (NL6) there is $l\le m(r)$ with $w_l\asymp r$ and
$$
 \mathbb P\{\max_{i\in J} U_i^l\le-\zeta\Lambda(r)\}\ge p>0
 \quad\text{for }|J|\le c r
$$
on intervals of starts, with fixed $\zeta,p,c>0$ independent of $K$. This use of a preceding record keeps the constants in the threshold independent of the size of the required loss.

We have $m(r)\le H$ for large $K$ by taking the largest dyadic height at most $H$ and using (TU15). Since $w_{m(r)}\asymp r$, (TU15) also gives $l\le C(r/W)H$. Use $q=\lfloor c' W/r\rfloor$ successive slabs of height $l$ with fixed $c'$ small enough that $ql\le H/2$, starting at row zero. By (TU2) there is a decreasing event of probability at least $1/2$ on which every path from zero scoring above $-FA$ stays in the tube $|x-\rho s|\le L_F W$ until row $H$, including its first entrance. In the remaining $H-ql$ rows require scores at most $C A$ from all starts in this tube, with the constant allowed to depend on $F$. The event is decreasing and has probability at least $1/2$ by (TU2) at $H$ and a bounded cover of the entrance interval. Require also the preceding negative event for each of the $q$ slabs on the entire interval of starts in the tube, by covering with $C_{K,F}$ intervals of at most $cr$ columns. The joint probability is bounded below by a fixed positive constant by Harris's inequality for the decreasing events, using $q\le C_K$. For all confined paths the score is then at most
$$
 -q\zeta\Lambda(r)+C A\le[-c'' K^{1-\beta}+C]A ,
$$
by (PF2), (PF4). Choosing $K$ large after $F$ proves (NY5).

**Step 2. The comparison height for a tilt.** Let $b$ vary in a fixed compact interval of means containing $a$ in its interior. Write $\delta=|b-a|$, $L=\delta W/A$. We consider $\delta$ sufficiently small and $L\ge c_0>0$ with a fixed lower bound. Then there is $h\le H$ satisfying
$$
 A_h/w_h\asymp\delta,\qquad
 A_h(b)\asymp A_h,\qquad w_h(b)\asymp w_h .
 \tag{NY6}
$$
Indeed use the largest dyadic $h\le H$ with $\delta\le\epsilon_0 A_h/w_h$, where $\epsilon_0$ is from (PF5). The test holds at one for all sufficiently small $\delta$. If $2h\le H$ then bounded doubling in (TU6) and $A_h\le C A_{2h}$ give the reverse bound. If $2h>H$ use $A_h\asymp A$, $w_h\asymp W$ and $L\ge c_0$. Apply (PF5).

Put $u=A_h/A$. Then $w_h/W\asymp u/L$, $u\le C$, and (NY2), (PF4), (TU21) give
$$
 u\le C(1+L)^{-\alpha/(1-\alpha)},\qquad
 w_h/W\ge c(1+L)^{-1/(1-\beta)} .
 \tag{NY7}
$$
For the first bound use $u\le C(w_h/W)^\alpha$ if $w_h\le W$ and absorb bounded $L$. For the second use $u\ge c(w_h/W)^\beta$.

**Step 3. An intermediate slope.** For a point $x$ with $H\psi_a(x)\le D A$, let $b=(a+G'(x))/2$. We apply Step 2 whenever $L\ge c_0$. For fixed $D$ and $H$ large, $\delta$ is small by the compactness argument following (NY1). Let $\sigma$ be the sign of $x-\rho$, so $a-b=\sigma\delta$ when $\delta>0$. Choose a contact $\rho_b$ between $\rho$ and $x$. Convexity gives
$$
 0\le\psi_a(\rho_b)\le D A/H,\qquad
 \delta |x-\rho_b|\le D A/H .
$$
For every $z\ge0$,
$$
 \psi_b(z)=\psi_a(z)-\psi_a(\rho_b)-\sigma\delta(z-\rho_b)
       \ge \delta |z-\rho_b|-3D A/H .
 \tag{NY8}
$$
On the side $\sigma(z-\rho_b)\le0$ use $\psi_a(z)\ge0$. On the other side use the tangent to $\psi_a$ at $x$ of slope $2\sigma\delta$. In particular, writing $V=A_H(b)$, the width estimate (TU1) implies
$$
 w_H(b)\le C(V+D A)/\delta .
$$
Consequently (TU21) at $b$ and (NY6) imply
$$
 V\le C A_h^{1-\beta}(V+D A)^\beta .
$$
For $V>D A$ this gives $V\le C A_h$. For $V\le D A$ use (NY7) directly. Thus with $\nu=\alpha(1-\beta)/(1-\alpha)>0$,
$$
 V/A\le C D^\beta (1+L)^{-\nu},\qquad
 w_H(b)/W\ge c(1+L)^{-1/(1-\beta)} .
 \tag{NY9}
$$
The width lower bound follows from (TU1), (TU15) at $b$ and (NY6)–(NY7).

If the first bound of (NY3) fails, take a sequence at fixed $D$ with $L\to\infty$. Then $V/A\to0$. At the minimizing displacement $d_*=j_H(b)$ the ordinary reward at $b$ has absolute first moment at most $2V$ by comparison with the free maximum. By (NY8) and $H\psi_b(d_*/H)\le V$ we have $\delta |d_*-H\rho_b|\le V+3 D A$. Changing the reward back to $a$ costs at most $V+4D A$ by the identity in (NY8). Thus $U_0^H\ge-(4D+2)A$ with probability tending to one, contradicting (NY5).

For (NY4) use a boundary point $x$ with $H\psi_a(x)=D A$ on each side of $\rho$. For large $H$ at fixed $D$ both exist by the uniform strict gap at the axes. Convexity and (TU13) give
$$
 \delta\ge D A/(2H|x-\rho|)\ge c_0 A/W
$$
with a common $c_0>0$ since $D\ge1$. Also $\psi_a(x)-\psi_a(\rho_b)\le2\delta|x-\rho_b|$ by the tangent at $x$. Thus the increase in centered reward on changing from $a$ to $b$ at every displacement beyond that boundary, including equality, is at least
$$
 H\bigl(\psi_a(\rho_b)+\delta|x-\rho_b|\bigr)\ge D A/2 .
$$
Apply (TU2) at $b$ at threshold $D A/4$, covering the starting interval by at most $C(1+L)^{1/(1-\beta)}$ intervals of width $w_H(b)$ by (NY9). The bound on either side is
$$
 C(1+L)^{1/(1-\beta)}\exp[-cD^{1-\beta}(1+L)^\nu],
$$
which yields (NY4) with changed constants.

**Step 4. Mean cost at every displacement in the sublevel.** Fix $D$. For every $x$ with $H\psi_a(x)\le D A$, the entire interval of radius $\epsilon W/H$ around it lies in $H\psi_a\le(D+1) A$, with fixed $\epsilon>0$ by the first bound of (NY3) at level $D+1$ and the mean value theorem. We take $\epsilon$ small enough using $W/H\le C$ and the common distance of this sublevel from zero.

Suppose $x=d/H$ and $a_H(d)>M A$ for a constant $M$ to be taken large. Put $j=j_H$, $\sigma=\operatorname{sgn}(d-j)$, $b=a-\sigma L A/W$ for a large fixed $L$, and $x'=x+\sigma\epsilon W/H$. We have $d\ne j$, $|d-j|\le C_D W$ by (TU13). Since $A/W\to0$ by (TU21), this $b$ lies in the range of Step 2 at large $H$. For every integer $k\ge0$ with $\sigma(k-d)\le0$,
$$
 a_H^b(k)\ge H\psi_b(k/H)
 \ge (L A/W)\,\sigma(Hx'-k)-(D+1)A
 \ge [L\epsilon-(D+1)] A .
 \tag{NY10}
$$
Indeed $\psi_b(k/H)=\psi_a(k/H)+\psi_b(x')-\psi_a(x')+(b-a)(k/H-x')$.

Take $M\ge1+2 C_D L$. In the direction $\sigma$ the secant slope from $j$ to $d$ of $a_H^b$ is at least $L A/W$, since the change from $a_H$ subtracts $L A/W$ from this secant. By convexity the cost on $\sigma(k-d)>0$ is at least its value at $d$ plus $(L A/W)|k-d|$. Hence, for large $L$, $V=A_H(b)\ge c_D L A$ and all displacements of cost at most $2V$ lie within $C_D V W/(L A)$ of $d$ by the two bounds. Thus $w_H(b)\le C_D V W/(L A)$. Use (NY6) with $\delta=L A/W$ and (TU21) at $b$ to get
$$
 V/A_h(b)\le C_D \bigl(V/A_h(b)\bigr)^\beta .
$$
Since $A_h(b)\le C A$ this contradicts $V\ge c_D L A$ for sufficiently large fixed $L$. This proves the second estimate in (NY3). $\square$
