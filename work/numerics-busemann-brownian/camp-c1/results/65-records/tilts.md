# Nearby directions at a sequence of larger scales

Keep the notation of [the record estimate](scales.md). Write $v(a)=\rho/(1+\rho)$ for the horizontal fraction (choose any contact) and let $\nu$ be the image of Lebesgue measure on $(0,\infty)$ by the continuous nonincreasing derivative $G'$. This is the measure of [27](../27-selection/selection.md). Write $B(z,r)=[z-r,z+r]$ in slope coordinates.

**Theorem 2.** At any sufficiently large record $H$ of (E2), put $R=w_H/H$ and $d_0=A_H/w_H$. There exist $c,C,\epsilon>0$ with the following properties. For each $\sigma\in\{-1,1\}$ there is a sequence $b_l$ of horizontal means, $l\ge1$, with unique contacts, such that for $q_l=\sigma(v(b_l)-v(a))$,
$$
 c R\le q_l\le C R,\qquad
 q_l-q_{l+1}\ge c 2^{-\epsilon l} R,\qquad
 w_{2^l H}(b_l)\le C 2^{-4\epsilon l} R\, 2^l H .
 \tag{E15}
$$
We may take $\epsilon<1/10$. In particular the discrepancy of a stationary path at $b_l$ over $2^l H$ layers, in units of the separating gap times that duration, has a stretched exponential tail at a scale decreasing exponentially in $l$. All constants depend only on the compact mean interval and the record parameters.

### Proof

For $z$ in the compact enlarged interval, write $\ell_z$ for its sublevel length. As in [27, (SL7)](../27-selection/selection.md), for $s$ small and $D=\ell_z(s)$,
$$
 \nu(B(z,s/(2D)))\le D,\qquad \nu(B(z,4s/D))\ge D/4 .
 \tag{E16}
$$
Indeed at each endpoint of the sublevel the outward derivative of the convex deficit is at least $s/D$. Its magnitude is at most $4s/D$ on the first half of the longer side, measured from a contact. The sublevel endpoints are interior for small $s$. Thus for some fixed $\gamma>0$,
$$
 \nu(B(a,10\gamma d_0))\le C R.
 \tag{E17}
$$
Use (E16) at $a$, $s=A_H/H$, and (E1). Reduce $\gamma$ as needed so (E1) compares $a$ to every $z\in B(a,4\gamma d_0)$ at all heights through $H$.

For every such $z$, $H$ is also a record at $z$ with the same exponent and a fixed larger constant. Indeed for $r\le w_H(z)$ use the first dyadic height at which the width at $z$ reaches $r$. If this is $\le H$, its width is between $r$ and $C r$ and its cost is comparable to the cost at $a$. The corresponding width at $a$ is also comparable to $r$. Use (E2) at $a$ with (PF2),(PF4) of 20. If the first dyadic height exceeds $H$ then $r\asymp w_H(z)$ by using the preceding dyadic height below or equal to $H$ and (E1), and (PF4) suffices. This proves the record claim.

Consequently for some finite $P$ and all $0<u\le\gamma$,
$$
 \nu(B(z,u d_0))\ge c u^P R .
 \tag{E18}
$$
Indeed $w_U(z)/w_H(z)\ge c(U/H)^{\eta_0}$ for $U\ge H$ by (E8). Hence
$$
 \frac{A_U(z)}{w_U(z)}
    \le C d_0 (U/H)^{-\eta_0(1-\beta)} .
$$
At $U$ of order $H (C'/u)^{1/(\eta_0(1-\beta))}$ the larger radius in (E16) at $z,s=A_U(z)/U$ is at most $u d_0$ by (E1), for $C'$ large. The length there is at least $c w_H(z)/U$, proving (E18).

Take a small parameter $\theta>0$ and on the desired side use the intervals of labels
$$
 z=a-\sigma r d_0,\qquad
  \gamma(1+2^{-\theta(l+1/4)})\le r\le
  \gamma(1+2^{-\theta(l-1/4)}),\qquad l\ge1 .
$$
Both the lengths and the intervening gaps are bounded below by $c_\theta 2^{-\theta l}d_0$. By (E17) one can choose $b_l$ in the indicated interval with
$$
 \nu(B(b_l,u))\le C_\theta 2^{\theta l}R\, u/d_0
           \qquad(0<u\le\gamma d_0).
 \tag{E19}
$$
Indeed if every point were covered by the interior of a centered interval violating this bound, take a finite subcover and then a disjoint subfamily by decreasing radius. The tripled intervals cover the original interval of labels. The sum of their original radii is at most $C R d_0/(C_\theta 2^{\theta l}R)$ by (E17), too small for large $C_\theta$. This also excludes a positive mass at $b_l$, giving uniqueness of the contact.

For two labels, the difference of their contact ratios is bounded above in absolute value by the mass of the closed intervening interval, and below by that of its interior. This follows directly from monotonicity of $G'$. On the compact contact range these estimates hold up to constants for the difference of their horizontal fractions. Hence (E17)–(E18) give $c R\le q_l\le C R$ and $q_l-q_{l+1}\ge c_\theta 2^{-P\theta l}R$ by using an interior subinterval of the gap. The sign uses the decrease of $G'$.

Finally put $U=2^l H$, $s=A_U(b_l)/U$, $D=\ell_{b_l}(s)$. By (E1), $s\le C 2^{-\eta l} R d_0$. If $4s/D>\gamma d_0$ then $D\le C 2^{-\eta l}R$. Otherwise (E16) and (E19) give $D^2\le C_\theta 2^{-(\eta-\theta) l} R^2$. By (E1), $w_U(b_l)\le C U D$. Choose $0<\epsilon<\min(1/10,\eta/16)$, then $\theta$ small enough that $P\theta\le\epsilon$ and $\theta\le\eta/2$. This proves (E15). The final statement follows from (PF16) in [20](../20-profile/exits.md). For an antidiagonal of layer distance $U$ the ray has reached it by its first entrance in row $U$, and the transverse coordinate relative to $v(b_l)$ is the discrepancy from slope $\rho(b_l)$ times $1/(1+\rho(b_l))$. One can also reflect the independent word to reverse the direction of time.

